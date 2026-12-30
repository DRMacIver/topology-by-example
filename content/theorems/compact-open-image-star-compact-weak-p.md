---
name: Compact Hausdorff spaces as open images of star-compact weak P-spaces
kind: general
concerns: {properties: [compact, t2, star-compact, countable-sets-closed, tychonoff-space]}
status: lean
lean: TopologyByExample.StarUltrafilters.compact_image
---
## Statement

For every nonempty [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space $K$ there is an open continuous
surjection $p:X\to K$ where $X$ is [Tychonoff](../properties/tychonoff-space.md)
and [star-compact](../properties/star-compact.md), and
[every countable subset is closed](../properties/countable-sets-closed.md).
Moreover, $p^{-1}(C)$ is star-compact for every closed subset $C$ of $K$.

## Proof

Choose an uncountable regular cardinal $\kappa\ge |K|$, for instance
the successor of $\max(\aleph_0,|K|)$. Take $\lambda=2^{2^\kappa}$,
a set $A$ of size $2^\lambda$ and $J=A^\kappa\times A$, with the
[map](independent-columns-membership.md) $g:A\to K\times 2^J$ realizing
every pattern on at most $\lambda$ columns. Use the [space of good ultrafilters](good-ultrafilter-space-separation.md)
$X$ with $e(q)=\lim_q g$. The separating columns give both injectivity
and closedness of countable sets. This embeds $X$ in a compact Hausdorff
space, so $X$ is Tychonoff.

Every principal ultrafilter belongs to $X$. Hence $e(X)$ projects
onto $K$ together with any $\lambda$ or fewer bits. In particular
$p=\pi_K e$ is surjective and [open](open-projection-full-cube.md).
It is continuous by definition.

Fix a closed $C\subseteq K$ and put $Y=p^{-1}(C)$. We can suppose
$C$ is nonempty. The same projections of $e(Y)$ onto $C$ together
with at most $\lambda$ bits are full. We verify the
[disjoint support criterion](star-compact-disjoint-supports.md)
for $Y$ using each ultrafilter itself.

* **Supports.** Each point contains a set of size at most $\kappa$
  by definition.
* **Disjoint open sets.** Lift a disjoint family of nonempty open sets
  to open sets of $C\times 2^J$. The lifts are disjoint by density.
  At a fixed $c\in C$ at most countably many sections are nonempty,
  since the Boolean cube satisfies the countable chain condition.
  Indeed, from uncountably many basic boxes take an uncountable
  $\Delta$-system of finite supports and two boxes agreeing on the
  common root. These boxes meet. Summing over $C$ bounds the family by
  $\kappa$.
* **Stars on one support.** An ultrafilter containing $S$ is determined
  by its trace on $S$. For $|S|\le\kappa$ there are at most
  $2^{2^\kappa}=\lambda$ possibilities. Their points lie in a
  [finite star by compact projection](star-compact-projections.md).
* **Limits.** Let $q_i\in Y$ for $i<\kappa$ have pairwise disjoint
  supports of size at most $\kappa$. For any ultrafilter $r$ on
  $\kappa$ good for $\kappa$, the [sum](good-ultrafilter-disjoint-sum.md)
  $q$ of the $q_i$ along $r$ is good and contains the union of the
  supports. Thus $q\in X$. The $r$-limit of $e(q_i)$ is $e(q)$.
  Indeed, inside any open neighbourhood of $e(q)$ choose a closed
  neighbourhood $F$. Then $g^{-1}(F)\in q$, so for $r$-many $i$ it
  belongs to $q_i$, forcing $e(q_i)\in F$. Closedness of $C$ gives
  $q\in Y$.

The criterion proves star-compactness of $Y$. Taking $C=K$ gives
star-compactness of $X$ itself. $\blacksquare$
