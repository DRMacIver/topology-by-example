---
name: 'An interval from a quotient of the circle'
status: lean
lean: TopologyByExample.filledJuliaSet_neg_two
order: 4
---
## Statement

$K_{-2}$ is the real interval $[-2,2]$ in the complex plane.

## Proof

Every $z$ can be written as $q(w)=w+1/w$ with $|w|\ge 1$,
since the roots of $w^2-zw+1$ have product $1$. Now
$f_{-2}(q(w))=q(w^2)$. For $|w|>1$ the terms $w^{2^n}$ tend to infinity
in modulus while their reciprocals tend to zero. For $|w|=1$ all iterates
lie in $q(S^1)$, which is $[-2,2]$ since $q(e^{it})=2\cos t$. $\blacksquare$
