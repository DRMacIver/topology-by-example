---
name: An open extension is $LC$ iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: lc
status: lean
lean: TopologyByExample.OpenExtension.locallyContractibleSpace_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ is
[$LC$](../properties/lc.md) if and only if $X$ is $LC$.

## Proof

*If $X^{\triangledown}$ is $LC$.* Because [$X$ is an open subspace of $X^{\triangledown}$](open-extension-open-subspace.md),
every neighbourhood $U$ of $x \in X$ is a neighbourhood of $x$ in $X^{\triangledown}$, so
a neighbourhood $S \subseteq U$ whose inclusion into $U$ is nullhomotopic lies inside $X$
and witnesses $LC$ in $X$.

*If $X$ is $LC$.* For $x \in X$ and a neighbourhood $U$ of $x$ in $X^{\triangledown}$,
choosing a neighbourhood $S \subseteq U \cap X$ of $x$ in $X$ whose inclusion into
$U \cap X$ is nullhomotopic yields a neighbourhood in $X^{\triangledown}$ whose inclusion
into $U$ is nullhomotopic. For the adjoined point $p$, its sole neighbourhood is
$X^{\triangledown}$ itself, which is [contractible](open-extension-contractible.md), so
the identity map on $X^{\triangledown}$ is nullhomotopic. $\blacksquare$
