---
name: 'Weak products preserve monotone κ-monolithicity'
kind: general
concerns: {properties: [t1, countable-network]}
status: lean
lean: TopologyByExample.WeakProduct.monolithic_at
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Theorem 4.8, p. 9'
---
## Statement

Let $\kappa$ be an infinite cardinal. A
[weak product](weak-products-normality.md) of
[monotonically $\kappa$-monolithic](monotone-monolithicity-finite-witnesses.md)
[T₁](../properties/t1.md) spaces is monotonically
$\kappa$-monolithic.

## Proof

Use the [finite witness criterion](monotone-monolithicity-finite-witnesses.md)
with families $\mathcal N_i$ on the factors. For a finite set
$F\subseteq\sigma_b$ let $D$ be the union of the supports of its
points. Use sets fixing every coordinate off $D$ at its central
value. At $i\in D$ allow the whole factor or any member of
$\mathcal N_i(E)$ for any $E\subseteq\pi_i(F)$. Taking these
choices independently gives countably many sets since $D$ and
each $\pi_i(F)$ are finite.

Suppose $|A|\le\kappa$ and $x\in\overline A$. Fix a basic
neighbourhood of $x$ testing a finite set of coordinates. Start
$F$ with a point of $A$ whose support contains that of $x$.
Such a point exists since keeping each noncentral entry of $x$
off the corresponding singleton is a neighbourhood condition.

For each tested $i$ we have $x_i\in\overline{\pi_i(A)}$ and
$|\pi_i(A)|\le\kappa$. Choose a finite $E_i\subseteq\pi_i(A)$
supplying a network member containing $x_i$ within the required
open set. Add to $F$ a lift in $A$ of each chosen value.
At tested coordinates in the resulting $D$ use the chosen
network members. At all other indices of $D$ use whole factors.
Off $D$ the fixed central entries already agree with $x$. The
resulting set contains $x$ and lies in the basic neighbourhood. $\blacksquare$
