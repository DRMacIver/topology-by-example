---
name: Every pseudometrizable space embeds in a topological $W$-group
kind: implication
hypotheses:
- pseudometrizable
conclusion: embeds-in-w-group
status: lean
lean: TopologyByExample.PointGames.pseudometrizable_group
---
## Statement

Every pseudometrizable space embeds in a topological $W$-group.

## Proof

Fix a compatible pseudometric $d$. For nonempty $X$, fix $a\in X$ and map $x$ to $f_x\in\ell^\infty(X)$ with $f_x(b)=d(x,b)-d(a,b)$. The triangle inequality bounds $|f_x(b)|$ by $d(x,a)$ and $|f_x(b)-f_y(b)|$ by $d(x,y)$, with equality in the latter bound at $b=y$. Thus the map induces the topology of $X$.

To make the map injective, append the characteristic function of $\{x\}$ in the **indiscrete** additive group $\mathbb Z^X$. This changes no open sets. The product group is first countable and hence a $W$-space. The empty space embeds in the trivial group. $\blacksquare$
