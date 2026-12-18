---
value: true
status: lean
lean: TopologyByExample.ConeLexicographicSquare.injectivelyPathConnectedSpace
---
For each $p \in L$, define the ray $\gamma_p : I \to K$ by $\gamma_p(t) = (p, t)$ for $t < 1$ and
$\gamma_p(1) = v$. This map is continuous: on $[0, 1)$ it is the continuous inclusion into
$Z = L \times [0, 1)$, and at $t = 1$ the preimage of every basic neighbourhood $H_r$ of $v$ is
$(r, 1]$. Moreover $h(\gamma_p(t)) = t$ for all $t \in I$, so $\gamma_p$ is injective.

For any point $(p, t_0) \in Z$, the reparametrised ray
$s \mapsto \gamma_p((1 - s)t_0 + s)$ is a continuous injection from the compact space $I$ into the
[Hausdorff](t2.md) space $K$, hence a topological embedding (an arc) from $(p, t_0)$ to $v$. Thus
every point of $Z$ is joined to the apex $v$ by an arc. Given any two distinct points of $K$,
either one of them is $v$ (in which case this ray segment or its reverse is an arc between them),
or both lie in $Z$ and
[joining their arcs to $v$](../../theorems/joining-arcs-in-hausdorff-spaces.md) gives an arc
between them. $\blacksquare$
