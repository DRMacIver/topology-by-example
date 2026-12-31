---
name: Every subspace is ω-Rothberger
status: lean
lean: TopologyByExample.LuzinBoolean.hereditary_omegaRothberger
order: 7
---
## Statement

For every $A\subseteq G$, the subspace $A$ is
[ω-Rothberger](../../../properties/omega-rothberger.md).

## Proof

Every finite power $A^n$ is a subspace of $G^n$, hence
[Rothberger](rothberger-powers.md). Apply the
[finite power criterion](../../../theorems/rothberger-finite-powers-imply-omega-rothberger.md).
$\blacksquare$
