---
name: 'Dense point-countable pointed covers and countable sets of labels'
kind: general
concerns: {properties: [meta-lindelof]}
status: lean
lean: TopologyByExample.WeakProduct.pointed_iff
references:
  - source: vural-cardinal-point-countable-base
    locator: 'Definition 2.1, p. 54'
    note: 'For the definition of a dense point-countable pointed open cover.'
---
## Statement

A **dense point-countable pointed open cover** of $Y$ is a set
$\mathcal P$ of pairs $(d,V)$, where $d\in Y$ and $V$ is open in
$Y$, satisfying three conditions.

- The sets $V$ cover $Y$.
- For each $y\in Y$ there are only countably many pairs with $y\in V$.
- Each $y$ lies in the closure of the set of labels $d$ of those pairs.

The label $d$ need not belong to $V$.

Such a cover exists if and only if each $y$ can be assigned a
countable set $T(y)\subseteq Y$ with the following property.
Whenever $x\in U$ with $U$ open there is a $d\in U$ belonging to
$T(y)$ for all $y$ in some neighbourhood of $x$.

## Proof

*From labels to a cover.* For each $d$ take the pair
$$
\left(d,\operatorname{int}\{y:d\in T(y)\}\right).
$$
At $x$ these pairs provide a label in each neighbourhood of $x$,
in particular they cover $Y$. All their labels at $x$ belong to
$T(x)$, so there are only countably many pairs there.

*From a cover to labels.* Take $T(y)$ to be the set of labels of
pairs at $y$. Given $x\in U$ as above, choose a pair $(d,V)$ with
$x\in V$ and $d\in U$. Then $V$ is the required neighbourhood. $\blacksquare$
