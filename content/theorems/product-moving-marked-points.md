---
name: Moving marked points in a product with a long initial chain
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-isolated-point, has-closed-point,
    has-cut-point, collectionwise-hausdorff, pseudonormal, abelian-homeomorphism-group,
    torsion-homeomorphism-group, homeomorphism-fixed-point-property]
  operators: [product]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.product_tests
---
## Statement

Let $F$ be a finite T₀ space with at least four points and a proper
subset $P$ of marked points as in the
[finite construction with moving marks](moving-marked-indiscrete-fibres.md).
Thus some nonidentity homeomorphism preserves $P$ and moves every marked
point. There is a nonclosed isolated point, marked if possible, and
a pair of distinct closed points sharing a generisation, with a marked
member if any closed point is marked.

Let $R$ be an infinite [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space beginning with a chain of $|F|+2$ points below all its other
points, in the order $x\le y$ given by $y\in\overline{\{x\}}$.
For a homeomorphism $g$ of $R$ mark
\[
 M=\{(x,y)\in F\times R:x\in P\ \text{or}\ g(y)\ne y\}.
\]

This marking satisfies the hypotheses of the
[infinite construction](infinite-moving-marked-indiscrete-fibres.md)
for fibre sizes greater than two. The complement of $M$ is finite
exactly when $g$ has finitely many fixed points. There is no marked
cut point. There is a marked isolated point exactly when $F$ has
one. If $R$ has a closed point, the marked closed points correspond
to those of $F$, preserving which pairs share a generisation and
whether all closed points are marked. Otherwise the product has no
closed points.

For the two pseudonormality tests in the infinite construction we
have the following facts.

* If $g$ is the identity and no closed point of $F$ is marked, every
  product point specialises to an unmarked one.
* If some closed point of $F$ is marked and $R$ has a nonempty
  countable closed set, two product points with a common generisation
  have disjoint closures, one countable and entirely marked.

Suppose now that each fixed point of $g$ is fixed by every
homeomorphism of $R$. If the homeomorphism group of $R$ is not
torsion, the product has a homeomorphism of infinite order preserving
$M$. Also suppose that

* the homeomorphisms of $F$ preserving $P$ commute with one another
  and fix every point outside $P$,
* the homeomorphism group of $R$ is abelian, and
* $F$ is connected or $R$ is rigid.

Then the homeomorphisms of the product preserving $M$ likewise
commute with one another and fix every point outside $M$. Thus the
construction works for doubletons too.

## Proof

The least point of $R$ is its unique isolated point. Two distinct
closed points would share it as a generisation, precluding
collectionwise Hausdorffness. Thus the isolated point and any
closed point are fixed by $g$. Isolated and closed points in the
product are pairs of the corresponding kinds, giving the endpoint
tests since specialisation is coordinatewise. In particular we
still have a nonclosed isolated point, marked if possible.
The product of two nontrivial spaces has no cut point. Indeed if
the product is connected both factors are, and after removing one
point the remaining whole horizontal and vertical lines form a
connected cover.

Write $f$ for the motion in $F$. Then $f\times g$ preserves $M$
and moves every marked point. The complement of $M$ is
$(F\setminus P)\times\operatorname{Fix}(g)$, so is nonempty and
has the stated finiteness test.

Every point of $F$ specialises to a closed point by finiteness,
proving the first pseudonormality test. For the second take a
marked closed point $b$ sharing a generisation with a distinct
closed point $c$. For $t$ in a countable closed set of $R$, the
points $(b,t)$ and $(c,t)$ work, since their closures are
$\{b\}\times\overline{\{t\}}$ and $\{c\}\times\overline{\{t\}}$.

Under the extra fixed point hypothesis each symmetry of $R$
preserves $\operatorname{Fix}(g)$. An infinite order action on
the second coordinate therefore preserves $M$. For the last
assertion, [product symmetries](product-initial-chain-actions.md)
are of the form $h\times k$ when $F$ is connected or $R$ rigid.
If they preserve $M$, evaluating at the least point of $R$ shows
that $h$ preserves $P$. Commutativity follows in the two coordinates
separately and the description of the complement shows that every
point of it is fixed. $\blacksquare$
