---
name: Discrete line times closed middle-thirds intervals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DiscRealProdCantorIntervals.Space
  module: TopologyByExample.Spaces.FrontierSpaces4
forms:
  subject: the product of the discrete real line with the union of closed middle-thirds intervals
---
## Definition

Put $f_0(x)=x/3$ and $f_1(x)=(2+x)/3$. For finite binary words define
$f_{\varepsilon}$ to be the identity for the empty word and
$f_{uv}=f_u\circ f_v$. The interval $I_w=f_w([1/3,2/3])$ is the closure
of the open middle third removed from $f_w([0,1])$ in the Cantor
construction. Give $Y=\bigcup_{w\in\{0,1\}^*}I_w$ the subspace topology
from $\mathbb R$ and take $X=\mathbb R_{\mathrm{disc}}\times Y$ with the
product topology, where $\mathbb R_{\mathrm{disc}}$ is discrete.

## Description

This space is a [generalised ordered space](go-space.md) and admits a [separable metrizable compression](separable-compression.md), but is [not Lindelöf](lindelof.md) and does not admit an [H-space structure](h-space.md).
