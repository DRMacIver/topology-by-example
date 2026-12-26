---
name: Asphericity of an open subspace with a contractible puncture
kind: general
status: lean
lean: TopologyByExample.ContractibleAttachment.aspherical_of_puncture
concerns:
  properties: [aspherical, contractible, t1]
---
## Statement

If $j:X\to Y$ is an open embedding in a [T₁](../properties/t1.md)
[aspherical](../properties/aspherical.md) space and $X\setminus\{p\}$
is [contractible](../properties/contractible.md) for some $p\in X$,
then $X$ is aspherical.

## Proof

The open sets $j(X)$ and $Y\setminus\{j(p)\}$ cover $Y$ and intersect
in a copy of $X\setminus\{p\}$. The
[injections on homotopy groups](contractible-overlap-homotopy.md)
embed each higher homotopy group of $X$ in a trivial group.
$\blacksquare$
