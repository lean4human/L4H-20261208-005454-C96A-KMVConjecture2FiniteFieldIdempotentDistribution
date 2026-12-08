import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.FieldTheory.Finite.GaloisField
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs

private def NonzeroIdempotents {n : ℕ} {K : Type} [Field K]
    (A : Matrix (Fin n) (Fin n) K) :=
  {x : Fin n → K // x ≠ 0 ∧ A.mulVec (fun i => x i ^ 2) = x}

private noncomputable def uniformMass (α : Type) [Finite α] [Nonempty α]
    (event : α → Prop) : ℝ :=
  (Nat.card {a // event a} : ℝ) / (Nat.card α : ℝ)

private noncomputable def idempotentMass (n : ℕ) (K : Type) [Field K] [Finite K]
    (k : ℕ) : ℝ :=
  uniformMass (Matrix.GeneralLinearGroup (Fin n) K)
    (fun A => Nat.card (NonzeroIdempotents A.val) = k)

private noncomputable def permutationMass (n k : ℕ) : ℝ :=
  uniformMass (Equiv.Perm (Fin (2 ^ n - 1)))
    (fun σ => Nat.card {i // σ i = i} = k)

/-- The finite-field distribution clause of Kaygorodov–Martín González–Viruel,
arXiv:2610.22248v1, §2.3, Conjecture 2, with sampling from Remark 23. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n → ∀ (k : ℕ) (ε : ℝ), 0 < ε → ∃ Q : ℕ,
    ∀ (p : ℕ) [Fact p.Prime] (r : ℕ), 0 < r → Q ≤ Nat.card (GaloisField p r) →
      |idempotentMass n (GaloisField p r) k - permutationMass n k| < ε
