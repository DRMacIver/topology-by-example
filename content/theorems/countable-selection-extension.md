---
name: Selection extension with a countable base relative to nearby values
kind: general
concerns:
  properties: [countable, zero-dimensional, t1]
status: lean
lean: TopologyByExample.CountableSelection.extend
---
## Statement

Let $Y$ be a [countable](../properties/countable.md)
[zero-dimensional](../properties/zero-dimensional.md)
[$T_1$](../properties/t1.md) space and $F:Y\to\mathcal P(X)$ a
[lower semicontinuous multifunction](countable-graph-open-projection.md)
with nonempty values. For each $y\in Y$ and $x\in F(y)$ suppose
there are neighbourhoods $B_i$ of $x$, $i\in\mathbb N$, such that
every neighbourhood $W$ of $x$ admits an index $i$ and a neighbourhood
$V$ of $y$ with
$$
                     B_i\cap F(z)\subseteq W\quad(z\in V).
$$
For closed $E\subseteq Y$ every continuous $p:E\to X$ with
$p(y)\in F(y)$ on $E$ extends to a continuous $s:Y\to X$ with
$s(y)\in F(y)$ throughout $Y$.

## Proof

The graph projects openly onto $Y$. At $(y,x)$ take the traces on
the graph of $Y\times B_i$. For any basic neighbourhood given by
$O\times W$, choose $i,V$ as above. The $i$th trace intersected with
the inverse image of $O\cap V$ lies in the basic neighbourhood.
Thus the [section extension theorem](countable-open-surjection-extend-section.md)
extends $y\mapsto(y,p(y))$ to a continuous section. Its second
coordinate is the required selection. $\blacksquare$
