---
property: fixed-point-property
value: true
when: [even]
status: lean
lean: TopologyByExample.BlowUp.CP.fixed
lean_proof: TopologyByExample.BlowUp.CP.fixed h_even
---
For even $n$ the [Lefschetz number](../results/lefschetz.md)
$1+t+\cdots+t^n$ is positive. At $t=1$ it is $n+1$.
Otherwise $t^{n+1}-1$ and $t-1$ have the same sign, since $n+1$
is odd, and their quotient equals the sum. The Lefschetz fixed-point
theorem for [compact](compact.md) [CW complexes](cw.md) now gives
a fixed point. $\blacksquare$
