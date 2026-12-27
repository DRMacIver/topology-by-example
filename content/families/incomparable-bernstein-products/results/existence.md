---
name: 'A simultaneous splitting construction'
order: 1
status: lean
lean: TopologyByExample.BernsteinCross.exists_groups
---
## Statement

In every nontrivial separable real Banach space $V$ there are rational
vector subspaces $G_i$ indexed by $i\subseteq\mathbb R$, pairwise
incomparable under inclusion, which split every
[eligible closed relation](../../bernstein-colors/index.md) simultaneously.

## Proof

Use the [rational span construction](../../bernstein-colors/results/splitting-group.md)
with no prescribed generators. Include a stage for each eligible closed
relation and two extra stages for each real $r$, labelled $(r,0)$ and
$(r,1)$. At each extra stage use the whole relation $V^2$.
There are $\mathfrak c$ stages in all. Well-order them in the order
type of the initial ordinal of this cardinal.

At stage $\alpha$ let $L$ be the rational span of the earlier pairs'
coordinates. It has size less than $\mathfrak c$. Choose a pair $(x,y)$
in the assigned relation with $x\notin L$ and $y-qx\notin L$ for
every rational $q$. Thus the two new vectors are independent modulo
$L$, and all the chosen vectors together are rationally independent.

For $G_i$ take the rational span of the first coordinates from the
ordinary stages and from the extra stages $(r,\mathbf 1_i(r))$.
Each ordinary pair witnesses splitting for all the subspaces at once.
A real at which two indicators differ gives a generator in each
subspace outside the other, by independence. $\blacksquare$
