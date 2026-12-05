---
name: A disjoint sum is hereditarily Lindelöf iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: hereditarily-lindelof
axioms: []
status: lean
lean: TopologyByExample.hereditarilyLindelofSpace_sum_iff
---
## Statement

The disjoint sum $X \sqcup Y$ is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) if and only if
$X$ and $Y$ are both hereditarily Lindelöf.

## Proof

*If $X$ and $Y$ are hereditarily Lindelöf.* Every subset $S \subseteq X \sqcup Y$
is the union of its traces in $X$ and $Y$, both of which are Lindelöf subspaces;
the union of two Lindelöf subspaces is Lindelöf.

*If $X \sqcup Y$ is hereditarily Lindelöf.* Every subset of $X$ or $Y$ embeds as
a subspace of $X \sqcup Y$, and is therefore Lindelöf. $\blacksquare$
