# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kaygorodov–Martín González–Viruel Conjecture 2 on the finite-field distribution of nonzero idempotents

## Original statement

    Fix a positive dimension $n$. For each finite field $\mathbb F_q$, sample the structure matrix $A$ of a perfect evolution algebra uniformly from $\mathrm{GL}_n(\mathbb F_q)$ in a fixed natural basis. Let $I_{n,q}$ count the nonzero vectors $x$ satisfying $A x^{[2]}=x$, where $x^{[2]}$ is the coordinatewise square. Let $F_n$ count the fixed letters of a uniformly random permutation of $2^n-1$ letters.
    
    Is it true that for every $n\ge 1$, every integer $k\ge 0$, and every real $\varepsilon>0$, there exists $Q\in\mathbb N$ such that for every prime $p$ and positive integer $r$ with $q=p^r\ge Q$,
    $$
    \left|\Pr(I_{n,q}=k)-\Pr(F_n=k)\right|<\varepsilon?
    $$

## Source or original work

    Ivan Kaygorodov, Cándido Martín González and Antonio Viruel, Evolution algebras: a survey of results and a list of open problems, arXiv:2610.22248v1 (2026), §2.3, Conjecture 2 (Generic Galois group of idempotents), p. 27. The finite-field distribution clause ends at the semicolon. Remark 23 specifies the sampling model.

## Definitions and assumptions

    The columns of $A$ are the coordinate vectors of the squares of the natural basis elements. Products of distinct basis elements vanish. The columns therefore span the product space, so invertibility of $A$ is equivalent to perfectness. Each probability is the event cardinality divided by the cardinality of its uniform sample space. The threshold is uniform over all primes and positive exponents, as the limit is over finite-field orders.
