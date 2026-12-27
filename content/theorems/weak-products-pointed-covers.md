---
name: 'Weak products preserve dense point-countable pointed open covers'
kind: general
concerns: {properties: [t1, meta-lindelof]}
status: lean
lean: TopologyByExample.WeakProduct.pointed
---
## Statement

A [weak product](weak-products-normality.md) of
[T₁](../properties/t1.md) spaces admitting
[dense point-countable pointed open covers](pointed-covers-countable-labels.md)
also admits such a cover.

## Proof

Take the [countable sets of labels](pointed-covers-countable-labels.md)
$T_i$ in the factors. At $y$ allow as labels all tuples equal to
the centre $b$ off the support $S(y)$ and having entries in
$\{b_i\}\cup T_i(y_i)$ on $S(y)$. There are only countably many
choices since $S(y)$ is finite.

Take a basic cylinder about $x$ inside a given open neighbourhood.
For every $i\in S(x)$ choose a label $d_i$ in the prescribed open
set, using the whole factor at an unrestricted coordinate. Choose
an open neighbourhood of $x_i$ on which $d_i$ belongs to every
set of labels. Fill in $d_i=b_i$ off $S(x)$, obtaining a tuple
in the cylinder.

Restrict $y$ to the chosen neighbourhoods on $S(x)$, and also
require $y_i\ne b_i$ there. These are open conditions by the
T₁ assumption. Now $S(x)\subseteq S(y)$, so the tuple $d$ is
a label at every such $y$, as required. $\blacksquare$
