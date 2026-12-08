# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    McCormack–Zelinsky Question 45 on the relative density of the weighted totient condition D1 among Euler forms

## Original statement

    Let $E$ be the set of positive integers of the form $q^s m^2$, where $q$ is prime, $q\equiv s\equiv 1\pmod 4$, $m$ is a positive integer, and $\gcd(q,m)=1$. Both parities of $m$ are allowed. For $x\ge 1$, let $E(x)$ count the elements of $E$ at most $x$, and let $E_{D_1}(x)$ count those that satisfy $D_1$. Each integer is counted once.
    
    A positive integer $n$ is pseudoperfect if a subset $S_0$ of its positive proper divisors sums to $n$. For a set $S$ of positive divisors of $n$, write $\varphi$ for Euler’s totient function and define
    
    $$
    A(S,n)=\sum_{d\in S}\frac{d}{2n}\log\varphi(d),\qquad
    C(S,n)=\log\!\left(\sum_{d\in S}\frac{\varphi(n/d)}{2d}\right).
    $$
    
    The condition $D_1$ holds for $n$ if $n$ is pseudoperfect and there exists a subset $S_1$ of its positive divisors with $\sum_{d\in S_1} d=2n$ and $A(S_1,n)\le C(S_1,n)$. The $S_1$ witness may include $n$ and may omit $1$, and closure under $d\mapsto n/d$ is optional.
    
    Is $D_1$ a strong property, a weak property, or neither? Here strong means $E_{D_1}(x)/E(x)\to 0$ as $x\to\infty$, and weak means the same ratio tends to $1$. The Lean target asks for the strong direction, with natural-number cutoffs. Taking floors gives the same limit for real cutoffs.

## Source or original work

    Tim McCormack and Joshua Zelinsky, Weighted Versions of the Arithmetic-Mean-Geometric Mean Inequality and Zaremba’s Function, arXiv:2312.11661v4 (14 September 2026), §4, Question 45, p. 19. The same question appears as Question 46 in v1 (18 December 2023). DOI: 10.48550/arXiv.2312.11661.

## Definitions and assumptions

    Use the Euler set and the two divisor-subset requirements specified in the statement. There are no extra hypotheses. The ratio is taken in the real numbers.
