---
property: meta-lindelof
value: false
when: [supported, contains, uncountable]
status: lean
lean: TopologyByExample.PointwisePerm.Data.restricted_not_meta
lean_proof: 'TopologyByExample.PointwisePerm.Data.restricted_not_meta d h_supported h_contains h_uncountable'
---
A closed subspace would inherit the meta-Lindelöf property. The
[closed countably compact subspace](../results/obstruction.md)
would then be [compact](../../../theorems/countably-compact-meta-lindelof-implies-compact.md),
a contradiction. $\blacksquare$
