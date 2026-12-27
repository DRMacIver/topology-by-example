---
name: 'A splitting set of size $\aleph_1$'
status: lean
lean: TopologyByExample.SplitPower.minimal_card
order: 1
references:
  - source: hernandez-hrusak-van-mill-2014-lambda
    locator: 'Theorem 5.7, p. 169'
    note: 'The existence of the split compactum of weight aleph one.'
---
## Statement

There is an uncountable saturated $\lambda^\prime$-set
$Y\subseteq C$ of cardinality $\aleph_1$ all of whose points have
infinitely many zeros and ones. Fix such a set $Y_1$.

## Proof

*Obtaining a $\lambda^\prime$-set.* Identify a binary sequence with
the subset of $\mathbb N$ it indicates. Take a
[Hausdorff gap](../../../theorems/hausdorff-gap.md)
$(A_\alpha,B_\alpha)_{\alpha<\omega_1}$ with both sides infinite.
The sets $A_\alpha$ are distinct and have infinite complements.

For a countable family $D\subseteq C$ and each $d\in D$, choose
$\alpha$ for which $A_\alpha\setminus d$ or $d\cap B_\alpha$
is infinite. Such an index exists by the gap condition. Take a
[countable ordinal bounding the chosen indices](../../../spaces/omega-one/results/countable-sets-bounded.md)
and call it $\gamma$, using $0$ if $D$ is empty. By almost
inclusion the same alternative holds at $\gamma$ for every
$d\in D$.

For each $k$ take all $z$ that contain $A_\gamma$ and miss
$B_\gamma$ on $[k,\infty)$. These sets are closed and disjoint
from $D$. They cover $A_\alpha$ for $\alpha\geq\gamma$, since
$A_\gamma\setminus A_\alpha$ and $B_\gamma\cap A_\alpha$ are
finite. Add the individual singletons of earlier $A_\alpha$
outside $D$. This proves the $\lambda^\prime$ property.

*Closing under tail equivalence.* Take the saturation of the
left side of the gap. Each class is countable since there are
only countably many prefix replacements. Saturation preserves
the cardinality and the condition on zeros and ones.

To verify the $\lambda^\prime$ property, first saturate the
given countable $D$ to a countable $D'$. Use the closed sets just
constructed for $D'$ and take all their images under maps deleting
a fixed finite prefix length and prepending a fixed word.
The images are compact and avoid $D'$ by saturation. They cover
the saturated left side outside $D'$. Add the singletons of
$D'\setminus D$. $\blacksquare$
