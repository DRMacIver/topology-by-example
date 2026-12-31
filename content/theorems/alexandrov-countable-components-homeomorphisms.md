---
name: Counting pointed components of an Alexandrov space
kind: general
concerns:
  properties:
    - alexandrov
    - abelian-homeomorphism-group
    - countable-homeomorphism-group
    - cardinality-at-most-c
status: lean
lean: TopologyByExample.HomeoGroups.cardinality_of_countable_components
---
## Statement

Let $X$ be an [Alexandrov space](../properties/alexandrov.md) in which
every connected component is countable. If its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) or
[countable](../properties/countable-homeomorphism-group.md), then
$X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

The components are open since $X$ is
[locally path connected](alexandrov-implies-locally-path-connected.md).
For each component $C$, choose an injection $n_C\colon C\to\mathbb N$.
Record the [specialisation preorder](../glossary/specialisation-preorder.md)
by listing the numbers of the points in each singleton closure,
$$
R_C=\{(n_C(a),n_C(b)):a,b\in C,\ b\in\overline{\{a\}}\}.
$$
To $x\in C$ assign the pair $(R_C,n_C(x))$. There are at most
$\mathfrak c$ possible pairs, since $\mathbb N^2$ is countable.

Fix a pair and let $S$ be the set of points assigned that pair.
It meets each component at most once. Suppose $x,y\in S$ are distinct,
in components $C$ and $D$ respectively. The diagonal of $R_C$ records
exactly the numbers used in $C$, and $R_C=R_D$. Matching equal numbers
therefore gives a bijection $C\to D$ taking $x$ to $y$. It preserves
and reflects specialisation, so it is a homeomorphism. Indeed, in
an Alexandrov space the open sets are the upper sets for specialisation,
since each principal upper set is a least open neighbourhood.

Use this homeomorphism on $C$, its inverse on $D$ and the identity
elsewhere. Since the components are clopen, this gives an
autohomeomorphism of $X$ interchanging $x$ and $y$ and fixing the
rest of $S$.

If the group is countable, any nonempty $S$ lies in the countable
orbit of one of its points. If the group is abelian, $S$ has at most
two points. Indeed, given distinct $a,b,c\in S$, the extensions of
$(a\,b)$ and $(a\,c)$ would fail to commute, since their two composites
send $a$ to different points. In either case every pair accounts for at
most countably many points, giving $|X|\leq\mathfrak c\cdot\aleph_0=\mathfrak c$.
$\blacksquare$
