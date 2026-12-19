---
name: Simply connected neighbourhoods from open path components, abelian fundamental groups and trivial first homology
kind: implication
hypotheses: [abelian-fundamental-group, trivial-first-homology, open-path-components]
conclusion: weakly-locally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.weak_of_open_paths_abelian_trivial
---
## Statement

Every space with [open path components](../properties/open-path-components.md),
[abelian fundamental groups](../properties/abelian-fundamental-group.md)
and [trivial first homology](../properties/trivial-first-homology.md) is
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md).

## Proof

For any $x$ let $C$ be its path component. Every based loop at $x$ and every
based homotopy between such loops takes values in $C$. Thus $\pi_1(C,x)$ is
abelian. The map fixing $C$ and sending its complement to $x$ is a continuous
retraction since all path components are open. It follows that $H_1(C;\mathbb Z)$
injects into $H_1(X;\mathbb Z)=0$. Applying the
[path-connected criterion](path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected.md)
to the nonempty path component $C$ shows that it is a simply connected
neighbourhood of $x$. $\blacksquare$
