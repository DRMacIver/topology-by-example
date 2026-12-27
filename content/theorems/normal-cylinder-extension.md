---
name: Banach space extension from the base and sides of a cylinder
kind: general
concerns: {properties: [normal, compact, second-countable, t2, separable]}
status: lean
lean: TopologyByExample.NormalHomotopy.extend_banach
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$
and $p$ a point of a [compact](../properties/compact.md)
[second-countable](../properties/second-countable.md)
[Hausdorff](../properties/t2.md) space $K$. Every continuous map
$$
f:(A\times K)\cup(X\times\{p\})\longrightarrow E
$$
into a [separable](../properties/separable.md) real Banach space
extends continuously to $X\times K$.

## Proof

Equip $C(K,E)$ with the supremum norm. It is a separable Banach space.
Indeed, $K$ and $E$ have countable bases, and the compact-open
topology agrees with the norm topology. A countable subbasis is given
by requiring the image of the closure of a basic open set in $K$
to lie in a basic open set in $E$. Finite subcovers give these
conditions inside any prescribed compact-open neighbourhood.

The assignment $a\mapsto f(a,\cdot)$ defines a continuous map from
$A$ to $C(K,E)$ by compactness of $K$. By [Banach space extension](separable-banach-tietze.md)
it extends over $X$. Write $g(x,t)$ for the value at $t$ of the
extended map at $x$. Evaluation is continuous, so
$$
(x,t)\longmapsto g(x,t)-g(x,p)+f(x,p)
$$
is continuous. At $t=p$ this gives $f(x,p)$, and for $x\in A$
the correction vanishes. $\blacksquare$
