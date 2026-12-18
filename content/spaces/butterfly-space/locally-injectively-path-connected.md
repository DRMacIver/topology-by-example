---
value: true
status: lean
lean: TopologyByExample.Butterfly.locallyInjectivelyPathConnectedSpace
---
## Proof

At a point of the open upper half-plane $H$, small open discs in the [Euclidean upper half-plane](results/open-half-plane-euclidean.md) form a neighbourhood base of injectively path connected open sets.

At a point $(x, 0) \in L$, the open bow-ties $B_\varepsilon(x)$ ($\varepsilon > 0$) form a neighbourhood base. For any point $(a, b) \in B_\varepsilon(x) \setminus \{(x, 0)\}$, we have $(a, b) \in W_\varepsilon(x)$, so $0 \le b < \varepsilon |a - x|$ and therefore $a \ne x$. The [path in $B_\varepsilon(x)$](results/bow-ties-path-connected.md) from $(x, 0)$ to $(a, b)$ has first coordinate $x + t(a - x)$ ($t \in [0, 1]$), which is injective because $a \ne x$. Thus every point of $B_\varepsilon(x)$ different from $(x, 0)$ can be joined to $(x, 0)$ by an injective path in $B_\varepsilon(x)$. Since $X$ is Hausdorff, [joining arcs through a common point](../../theorems/joining-arcs-in-hausdorff-spaces.md) shows that every bow-tie $B_\varepsilon(x)$ is injectively path connected. $\blacksquare$
