---
name: 'A closed representation of the full group'
order: 19
status: lean
lean: TopologyByExample.PointwisePerm.Data.pair_closed
when: [full]
---
## Statement

The map $g\mapsto(g,g^{-1})$ embeds $\operatorname{Sym}(I)$
as a closed subspace of $I^I\times I^I$, with $I$ discrete.

## Proof

The map is continuous by continuity of inversion. Restricting
the first projection gives a continuous inverse. Its image consists
of the pairs $(u,v)$ with $v(u(x))=u(v(x))=x$ for every input $x$.
Either equality can fail only on an open set, since fixing the
two values involved preserves the failure. $\blacksquare$
