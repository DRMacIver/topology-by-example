---
name: 'Separate times on the chord sections'
status: lean
lean: TopologyByExample.escapeTriangleSection_large
order: 20
---
## Statement

On the [section at time $n$](chords.md) every other sum
$p_i=z_i+z_{i+1}$ has modulus greater than one.

## Proof

Keep the notation of the [section](chords.md). All the terms up
to time $n$ lie within $4$ of $b$, so the earlier sums have
modulus at least $2|b|-8>1$. The first later sum is
$p(p+2)-2(p+1)b$, whose modulus exceeds one by the choice of $R$.

Any term of modulus greater than $4|b|$ is already in the region
where moduli more than double. There and subsequently adjacent
sums have modulus greater than one. If $|f_c^2(b)|\le4|b|$,
its sum with $f_c^3(b)$ still has modulus greater than $4|b|$.
This covers the remaining case since $|f_c^3(b)|>8|b|$. $\blacksquare$
