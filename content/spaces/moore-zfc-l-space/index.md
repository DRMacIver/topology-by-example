---
name: Moore's ZFC L-space
aliases: [Moore L-space]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_nonempty}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: Moore's ZFC L-space
---
## Definition

Fix a $\mathbb Z$-linearly independent family $(z_\alpha)_{\alpha<\omega_1}$
in the additive circle $\mathbb R/\mathbb Z$, a coherent sequence of
finite-to-one functions on $\omega_1$, and the oscillation function
$\operatorname{osc}(\alpha,\beta)$ along lower traces of minimal walks
on $\omega_1$. **Moore's ZFC L-space** is $\omega_1$ with the topology
induced by the map $\beta\mapsto p_\beta$ into
$(\mathbb R/\mathbb Z)^{\omega_1}$ given by
$$
p_\beta(\alpha)=
\begin{cases}
(\operatorname{osc}(\alpha,\beta)+1)\,z_\alpha & \alpha<\beta,\\
0 & \beta\le\alpha.
\end{cases}
$$

## Description

Moore's L-space is [Hausdorff](t2.md), [hereditarily Lindelöf](hereditarily-lindelof.md)
and [nonseparable](separable.md). It is also [perfectly normal](perfectly-normal.md)
and [zero-dimensional](zero-dimensional.md).
