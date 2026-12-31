---
name: Connected pseudocompact groups from circle matrices
parameters: 'a family of paired rows and an infinite Ramsey subgroup $G$ of a product of circles'
conditions:
  - {id: small, statement: '$G$ is countable', lean: 'Countable b.group'}
  - {id: two, statement: '$G$ has $\alpha_2$ and fails $\alpha_{1.5}$', lean: 'b.Two'}
  - {id: three, statement: '$G$ fails $\alpha_2$', lean: 'b.Three'}
lean:
  binders: '(b : TopologyByExample.Alpha.Torus.Base)'
  space: b.Carrier
  module: TopologyByExample.Spaces.AlphaTwoTorusExamples
forms:
  subject: a connected pseudocompact group from a circle matrix
---
## Definition

Put $I=\omega_1\times\mathbb R$, $\mathbb T=\mathbb R/\mathbb Z$
and $K=\mathbb T^I$. Choose [paired rows](../../theorems/circle-matrix-connected-rows.md)
$r_i=(u_i,v_i)\in K\times K$ for $i\in I$ with the following properties.

- The set of rows is connected.
- For any countable $J\subseteq I$ and any $x,y\in K$, some $i\in I$
  satisfies $u_i|_J=x|_J$ and $v_i|_J=y|_J$.
- For all $i,j\in I$ we have $v_i(j)=v_j(i)$.

Choose an infinite subgroup $G\le K$ having the
[Ramsey property](../../theorems/bisequential-ramsey.md).
The space is the subgroup
$$
H=\left\{(g,0)+\sum_{i\in I}w(i)r_i:
          g\in G,\ w\in\mathbb Z^{(I)}\right\}
$$
of $K\times K$ with the subspace topology. Here $w$ has finite support.

## Description

The rows form a [dense connected subspace](values/connected.md).
Each nonempty fibre of the second projection is a
[closed, sequentially open copy](../../theorems/circle-matrix-sequential-copies.md)
of $G$. In particular, any sequence converging in $H$ has a tail
in the fibre of its limit. This transfers
[all five $\alpha$ properties](../../theorems/alpha-sequentially-open-copies.md)
and [Ramsey selection](results/ramsey.md).

The [sparse tower construction](../../theorems/circle-matrix-two-gap.md)
gives an input with $\alpha_2$ and without $\alpha_{1.5}$ if
$\mathfrak p=\mathfrak b$. The
[construction by characters](../../theorems/circle-matrix-three-gap.md)
gives an input without $\alpha_2$ if $\mathfrak p=\mathfrak c$.
In both cases $G$ can be countably infinite. Then each countable
set in $H$ has [countable closure](../../theorems/circle-matrix-countable-closure.md) and every
[compact subset is countable](values/small-compact-sets-countable.md).
The group $H$ itself is always [nonseparable](values/separable.md).
