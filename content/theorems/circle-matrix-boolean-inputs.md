---
name: 'Boolean groups with the Ramsey property are input groups for the circle matrix construction'
kind: general
concerns:
  properties: [admits-topological-group-structure, alpha-3]
status: lean
lean: TopologyByExample.Alpha.Torus.binary
---
## Statement

Suppose an infinite group $X$ with the
[Ramsey property](bisequential-ramsey.md) embeds as a topological
group in $(\mathbb Z/2\mathbb Z)^J$ with the product of discrete
topologies and $|J|\le\mathfrak c$. Then $X$ is homeomorphic to
an input group $G$ of the
[circle matrix family](../families/circle-matrix-groups/index.md).

## Proof

Embed the discrete two-element group in $\mathbb R/\mathbb Z$ as
$\{0,1/2\}$. Applying this embedding in each coordinate, then padding
with zeros, embeds $X$ as a subgroup $G$ of
$\mathbb T^{\omega_1\times\mathbb R}$. Its inverse onto $X$ is a
homeomorphism, so $G$ is infinite and
[Ramsey](ramsey-inducing.md). Choose any
[connected set of paired rows](circle-matrix-connected-rows.md)
to complete the parameters. $\blacksquare$
