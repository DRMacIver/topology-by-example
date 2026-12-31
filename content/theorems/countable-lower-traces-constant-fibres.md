---
name: Continuous maps are constant on almost all fibres under a trace condition
kind: general
concerns: {properties: [second-countable, urysohn, submetrizable]}
status: lean
lean: TopologyByExample.RudinDiagonal.SmallIntersections.constant
---
## Statement

Let $J=(0,1)$ and let $p:J\times J\to X$ be any function.
For $S\subseteq X$ let
$$
L_S=\overline{\{x\in J:p(x,t)\in S\text{ for some }t\in J\}},
$$
with closure in $J$. Suppose that $L_S\cap L_T$ is countable for all
disjoint closed sets $S,T$ in $X$.

For every continuous map $f:X\to Y$ to a [second countable](../properties/second-countable.md)
[Urysohn](../properties/urysohn.md) space, the map $t\mapsto f(p(x,t))$
is constant for all but countably many $x\in J$.

## Proof

Take a countable base $\mathcal B$ of $Y$. For $U,V\in\mathcal B$ with
disjoint closures, the set
$$
L_{f^{-1}(\overline U)}\cap L_{f^{-1}(\overline V)}
$$
is countable. If $f(p(x,s))\ne f(p(x,t))$, these points have open
neighbourhoods with disjoint closures. Choose basic neighbourhoods
$U,V$ inside them. The displayed set then contains $x$. The union over
the countably many such pairs accounts for every exceptional $x$. $\blacksquare$
