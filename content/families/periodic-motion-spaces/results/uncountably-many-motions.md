---
name: There are uncountably many motions
order: 3
status: lean
lean: TopologyByExample.PeriodicMotion.Space.motions_uncountable
---
## Statement

The group $\Gamma$ of motions of $X$ is uncountable.

## Proof

*The basis is countable.* For $A\subseteq\mathbb N$ let
$\varphi_A(x)=\sum_{i\in A}x_{2i+1}$ and $g_A(x)=x+\varphi_A(x)e_0$. Since
$\varphi_A(e_0)=0$, the map $g_A$ is a linear bijection with inverse
$x\mapsto x-\varphi_A(x)e_0$. The displacements of the basis vectors are $0$ and
possibly $e_0$, and every $e_{2n}$ is fixed. So $g_A$ is a motion in both the
affine and the projective case. Since $g_A(e_{2i+1})=e_{2i+1}$ exactly when
$i\notin A$, different sets give different motions.

*The basis is uncountable.* The vectors $e_{(0,a)}$ with $a\in\mathbb R$, and
likewise the lines they span, are uncountably many points of $X$. The group acts
[transitively](double-transitivity.md) on $X$, so $g\mapsto gx$ maps it onto $X$
for a fixed point $x$. Hence it is uncountable. $\blacksquare$
