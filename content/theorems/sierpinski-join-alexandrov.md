---
name: A Sierpiński join is Alexandrov iff both summands are
kind: transfer
operator: sierpinski-join
rule: iff-all
property: alexandrov
status: lean
lean: TopologyByExample.SierpinskiJoin.alexandrovDiscrete_iff
---
## Statement

$X \triangleleft Y$ is [Alexandrov](../properties/alexandrov.md) if and only if both $X$ and $Y$ are Alexandrov.

## Proof

*If $X$ and $Y$ are Alexandrov.* Let $\mathcal{W}$ be a family of open sets of $X \triangleleft Y$. The traces of $\bigcap \mathcal{W}$ on $X$ and on $Y$ are intersections of open sets in Alexandrov spaces, hence open. If $\bigcap \mathcal{W}$ meets $X$, then every member of $\mathcal{W}$ meets $X$ and hence contains $Y$, so $Y \subseteq \bigcap \mathcal{W}$. Hence $\bigcap \mathcal{W}$ is open.

*If $X \triangleleft Y$ is Alexandrov.* Every subspace of an Alexandrov space is Alexandrov, since the trace of an intersection is the intersection of the traces. $\blacksquare$
