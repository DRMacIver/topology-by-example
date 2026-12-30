---
value: false
status: lean
lean: TopologyByExample.CofiniteTorus.not_countablyParacompact_punctured
---
Deleting $v_0$ leaves $q(0,1)$ in its section. To see the
obstruction directly, let
$$
U_n=X\setminus\{v_x:0<|x|\le 1/n\},\qquad n\ge 1,
$$
where $X$ is the punctured space. These form an increasing open
cover, since the removed points are the remaining trace of a
closed interval in the closed vertex copy.

Every neighbourhood of $q(0,1)$ contains $q(x,1)$ for all
sufficiently small nonzero $x$. Its closure then contains $v_x$
for those $x$, by hyperconnectedness of the surviving vertical
sections. Thus no such neighbourhood has closure in any $U_n$.
A locally finite open refinement would give exactly such a
neighbourhood, as in the
[general test](../../theorems/cofinite-mapping-torus-paracompact-subspaces.md). $\blacksquare$
