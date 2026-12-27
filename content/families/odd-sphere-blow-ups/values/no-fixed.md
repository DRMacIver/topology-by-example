---
property: fixed-point-property
value: false
status: lean
lean: TopologyByExample.BlowUp.Examples.Handled.noFixed
lean_proof: TopologyByExample.BlowUp.Examples.Handled.noFixed k r
---
The projection $C\to S^{d-3}$ through the second summand has
a section along the first axis. This axis avoids the
[open cylinder cell](../../../theorems/connected-sum-cylinder-ball.md)
so the section lifts through [blow-down](../../../theorems/blow-up-down.md).
Thus $T$ has a retraction $p:T\to S^{d-3}$ with section $s$.
The continuous map $x\mapsto s(-p(x))$ has no fixed point,
since a fixed point would project to its own antipode.
$\blacksquare$
