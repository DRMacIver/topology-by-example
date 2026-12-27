---
property: omega-lindelof
value: true
when: [prepared, countable]
status: lean
lean: TopologyByExample.PowerRows.Prepared.omega_power
lean_proof: "TopologyByExample.PowerRows.Prepared.omega_power h_prepared A"
---
Every finite power of $X_M^A$ is again a countable power of $X_M$,
so is [hereditarily Lindelöf](hereditarily-lindelof.md). Now apply the
[finite-power criterion](../../../theorems/omega-lindelof-finite-powers.md). $\blacksquare$
