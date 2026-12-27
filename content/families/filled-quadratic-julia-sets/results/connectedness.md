---
name: 'The connectedness locus of the filled sets'
status: lean
lean: TopologyByExample.isConnected_filledJuliaSet_iff
order: 1
---
## Statement

$K_c$ is connected if and only if $c\in M$.

## Proof

Put $R=\max(2,|c|)$. Every point of modulus greater than $R$ escapes,
so $K_c$ is the intersection of the nested compact sets
$D_n=(f_c^n)^{-1}(\overline B(0,R))$.

If $c\in M$, each $D_n$ contains the critical value $c=f_c(0)$.
For a connected set $D$ containing $c$, its inverse image is connected.
Indeed, $f_c$ is open and proper, so in any separation of $f_c^{-1}(D)$
both sides would have images open and closed in $D$. Both images would
therefore contain $c$, whose fibre consists only of $0$.
Induction from the closed disc now gives a nested sequence of continua,
so its intersection is connected.

If $c\notin M$, the [binary coding](shift.md) gives a separation
according to the first digit. $\blacksquare$
