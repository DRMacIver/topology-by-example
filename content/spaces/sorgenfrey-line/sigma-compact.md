---
value: false
status: lean
lean: TopologyByExample.SorgenfreyLine.not_sigmaCompactSpace
---
## Proof

[Every compact subset of $\mathbb{S}$ is countable](results/compact-subsets-countable.md).
Since $\mathbb{R}$ is uncountable and a countable union of countable sets is countable,
$\mathbb{S}$ is therefore not a countable union of compact sets. $\blacksquare$

Since [compact spaces are σ-compact](../../theorems/compact-implies-sigma-compact.md),
the Sorgenfrey line is not compact. It is [Lindelöf](lindelof.md), so it is not
weakly locally compact, since
[weakly locally compact Lindelöf spaces are σ-compact](../../theorems/lindelof-weakly-locally-compact-implies-sigma-compact.md),
and not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).
