---
name: 'A space with a dense retract is cozero complemented if and only if the retract is'
kind: general
concerns:
  properties: [cozero-complemented]
status: lean
lean: TopologyByExample.BoundaryGerms.dense_retract_cozero
---
## Statement

Suppose $s:Y\to X$ and $r:X\to Y$ are continuous,
$rs=\mathrm{id}_Y$ and $s[Y]$ is dense in $X$.
Then $X$ is [cozero complemented](../properties/cozero-complemented.md)
if and only if $Y$ is.

## Proof

For open sets $U,V$ in $X$, disjointness is equivalent to
disjointness of $s^{-1}(U)$ and $s^{-1}(V)$. Indeed, every
nonempty open intersection meets $s[Y]$. Density of $U\cup V$
is also equivalent to density of its inverse image under $s$.
For one direction, every nonempty open set $W$ in $Y$ gives
a nonempty open set $r^{-1}(W)$ in $X$. If $U\cup V$ is dense,
its intersection with $r^{-1}(W)$ meets $s[Y]$, as required.
Conversely, the image under $s$ of a dense subset of $Y$ is
dense in $X$.

Cozero sets pull back to cozero sets under continuous maps.
If $X$ is cozero complemented, pull a cozero set in $Y$ back
along $r$, choose a cozero complement in $X$, then pull this
pair back along $s$. The preceding observations give the desired
pair in $Y$ since $rs=\mathrm{id}_Y$.

If $Y$ is cozero complemented, pull a cozero set in $X$ back
along $s$, choose a cozero complement in $Y$, then pull the
complement back along $r$. The resulting pair in $X$ pulls
back under $s$ to the pair in $Y$, so it too is disjoint
with dense union. $\blacksquare$
