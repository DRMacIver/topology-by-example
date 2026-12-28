---
name: 'When nowhere dense sets are closed'
order: 16
status: lean
lean: TopologyByExample.ThinDeletion.nodec_iff
when: [hereditarily-lindelof]
---
## Statement

For hereditarily Lindelöf $X$, the refinement is
[nodec](../../../properties/nodec.md) if and only if every
nowhere dense subset of $X$ has size at most $\lambda$.

## Proof

*The size bound suffices.* The
[nowhere dense sets](nowhere-dense.md) are unchanged and
every one is an [allowed deletion](closed-discrete.md).

*The size bound is necessary.* Given a larger nowhere dense
set $F$, choose $p\in F$ with [large traces](condensation.md)
for $\mu=\lambda$. The punctured set $F\setminus\{p\}$ is
still nowhere dense, yet $p$ belongs to its
[refined closure](closure.md). $\blacksquare$
