---
name: 'Weak products preserve the Collins–Roscoe property'
kind: general
concerns: {properties: [t1, meta-lindelof]}
status: lean
lean: TopologyByExample.WeakProduct.collins_roscoe
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Definition 4.24, p. 14, and Theorem 4.29(b), p. 16'
---
## Statement

A space has the **Collins–Roscoe property** if each point $y$
can be assigned a countable family $\mathcal G(y)$ of subsets of
the space as follows. Whenever $x\in U$ with $U$ open there is an
open $V$ with $x\in V\subseteq U$ such that for each $y\in V$
some $P\in\mathcal G(y)$ satisfies $x\in P\subseteq U$.

Every [weak product](weak-products-normality.md) of
[T₁](../properties/t1.md) spaces with this property has it too.

## Proof

At $y\in\sigma_b$ fix all entries outside its support $S(y)$ at
their central values. In each of the remaining coordinates $i$
choose either the whole factor or a member of $\mathcal G_i(y_i)$.
All products of these choices form a countable family at $y$.

For $x\in U$ choose a basic cylinder inside $U$ about $x$. On
each tested coordinate apply the factor property at $x_i$. Use
the resulting smaller open sets to define $V$, further requiring
$y_i\ne b_i$ at every $i\in S(x)$. This is open by the T₁
assumption. For $y\in V$ one has $S(x)\subseteq S(y)$, so fixing
all coordinates off $S(y)$ still allows $x$. At the tested
coordinates in $S(y)$ use the sets supplied by the factor
property, and at the rest of $S(y)$ use whole factors. This gives
a member of the family at $y$ containing $x$ inside $U$. $\blacksquare$
