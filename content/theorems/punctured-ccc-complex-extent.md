---
name: Puncturing the Corson compactum of an uncountable ccc complex destroys countable extent
kind: general
concerns: {properties: [countable-chain-condition, countable-extent, corson-compact]}
status: lean
lean: TopologyByExample.Independence.Punctured.corson_ccc_extent
---
## Statement

A *ccc complex* on $E$ is a collection $\mathcal C$ of finite subsets,
called faces, satisfying the following conditions.

* It contains the singletons and is closed under taking subsets.
* Any uncountable family of faces contains two distinct faces whose union is a face.
* Every subset of $E$ all of whose finite subsets are faces is countable.

The *support* of a point $x\in\{0,1\}^E$ is $\{i\in E:x_i=1\}$.
Write $K(\mathcal C)$ for the subspace of $\{0,1\}^E$ consisting of the points
all finite subsets of whose support are faces. This is a
[Corson compactum](../properties/corson-compact.md) satisfying the
[countable chain condition](../properties/countable-chain-condition.md).
The *punctured space* of $\mathcal C$ is
$X(\mathcal C)=K(\mathcal C)\setminus\{0\}$. When $E$ is uncountable,
$X(\mathcal C)$ does not have [countable extent](../properties/countable-extent.md).

## Proof

For each finite $F\notin\mathcal C$ the points with $x_i=0$ for some
$i\in F$ form a closed set, and $K(\mathcal C)$ is the intersection of
these sets. Hence it is compact. By the third condition every support is
countable, so $K(\mathcal C)$ is Corson compact.

Suppose that uncountably many pairwise disjoint nonempty open sets are
given. In each choose a point $x_a$ and a finite set $I_a$ of coordinates
such that every point agreeing with $x_a$ on $I_a$ lies in the open set.
Thin the family so that the $I_a$ form a Δ-system and the points $x_a$
agree on its root. Let $F_a$ be the face of all $i\in I_a$ in the support
of $x_a$. By the second condition, or because two of these faces
coincide, there are $a\ne b$ with $F_a\cup F_b$ a face. The point with
this support agrees with $x_a$ on $I_a$ and with $x_b$ on $I_b$, so it
lies in both open sets, a contradiction. This proves the countable chain
condition.

The first condition puts all singleton supports in $X(\mathcal C)$.
They have no accumulation point. Every point has a neighbourhood
requiring one chosen coordinate to be present, which meets at most one
singleton support. That point can itself be excluded from the
neighbourhood if it is different from the given point. When $E$ is
uncountable, this gives an uncountable set with no accumulation point. $\blacksquare$

Under [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md),
[ccc Corson compacta are metrizable](ma-aleph-one-corson-compact-ccc-implies-metrizable.md).
Every subspace of a compact metrizable space has countable extent, so in
that case every ccc complex has a countable vertex set.
