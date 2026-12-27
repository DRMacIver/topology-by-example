---
name: 'Removing a base point with a unique label'
kind: general
concerns: {properties: [has-cut-point, connected]}
status: lean
lean: TopologyByExample.IsMappingCylinder.isPreconnected_compl_base
---
## Statement

Let $q:[0,1]\times K\to X$ present a connected
[mapping cylinder](cylinder-deformation.md).
If $x=q(0,s)$ has just one label, $X\setminus\{x\}$ is connected.

## Proof

Any continuous map $f:X\setminus\{x\}\to\{0,1\}$ to the discrete
two-point space is constant on each surviving vertical interval,
including the half-open interval above $x$. Extend it to $x$ by
the value at $q(1,s)$. The extension pulls back along $q$ to
$(t,r)\mapsto f(q(1,r))$, which is continuous. The quotient property
makes the extension continuous on $X$, so it is constant.
The complement is nonempty since it contains $q(1,s)$. $\blacksquare$
