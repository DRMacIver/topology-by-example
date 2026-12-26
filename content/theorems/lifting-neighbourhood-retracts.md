---
name: Lifting neighbourhood retracts to a product
kind: general
concerns:
  operators: [product]
  properties: [weakly-locally-contractible, weakly-locally-simply-connected]
status: lean
lean: TopologyByExample.retract_nhds_prod
---
## Statement

Fix a space $A$. Let $p \in X$ and let $b$ be a least point of $Y$ in the
[specialisation preorder](../glossary/specialisation-preorder.md).
Suppose that every neighbourhood $U$ of $p$ admits continuous maps
$$
A \xrightarrow{i} U \xrightarrow{q} A,\qquad q i = \mathrm{id}_A,
$$
and a point $x \in U$ such that each $i(a)$ equals $x$ or lies above
$p$ in the specialisation preorder of $X$, with equality allowed.
Then every neighbourhood of $(p,b)$ in the
[product](../operators/product.md) $X \times Y$ contains a
[retract](../glossary/homotopy-and-retract.md) homeomorphic to $A$.

## Proof

Let $W$ be a neighbourhood of $(p,b)$ and take $U$ to be its projection
onto $X$. This is a neighbourhood of $p$ since projection is open.
Choose $i,q,x$ as in the hypothesis and take $y$ with $(x,y)\in W$.

The map $a\mapsto(i(a),y)$ takes values in $W$. Indeed, this holds
by the choice of $y$ when $i(a)=x$. Otherwise every basic open rectangle
about $(p,b)$ contains $(i(a),y)$, since its first side contains $i(a)$
and its second side is all of $Y$. The map is continuous and has the
continuous left inverse $(z,t)\mapsto q(z)$ on $W$. $\blacksquare$
