---
name: 'Quasiconformal conjugacy throughout a stable region'
status: lean
lean: TopologyByExample.quasiconformallyConjugateJulia_of_isPreconnected
order: 45
---
## Statement

If $c,d$ belong to a connected subset of $\mathbb C\setminus\partial M$,
there is a quasiconformal homeomorphism $H$ of the plane with $H(J_c)=J_d$
and $H\circ f_c=f_d\circ H$ on $J_c$.

## Proof

This is an equivalence relation on parameters. Inverting the homeomorphism
reverses the conjugacy, and composing two of them composes the conjugacies.
The ring inequalities for the inverse have the same bound, and the bounds
multiply under composition. The [local plane motion](ambient-motion.md)
makes every class relatively open in the given connected set. The disjoint
classes cover it, so there can be only one. $\blacksquare$
