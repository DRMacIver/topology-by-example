---
name: Compact metrizable homotopy tests imply homology isomorphisms
kind: general
concerns: {properties: [compact, metrizable, acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.singularHomologyMap_isIso_of_metrizable_tests
---
## Statement

Let $f:X\to Y$ be continuous. Suppose composition with $f$ induces
a bijection $[A,X]\to[A,Y]$ for every [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space $A$, where brackets
denote [homotopy classes](../glossary/homotopy-and-retract.md)
of continuous maps without basepoints. Then for every commutative
ring $R$ and every $n\geq0$, the induced map
$$
 f_*:H_n(X;R)\longrightarrow H_n(Y;R)
$$
on [singular homology](../glossary/singular-homology.md)
is an isomorphism.

## Proof

*Surjectivity.* Apply the [compact metrizable diagram theorem](compact-metrizable-homology-diagram.md)
to the identity of $Y$. It gives a compact metrizable $A$, a map
$i:A\to Y$ and a class $w$ with $i_*w$ equal to the prescribed
class. By hypothesis $i$ is homotopic to $fg$ for some $g:A\to X$.
By [homotopy invariance](homotopy-on-singular-simplices.md),
$i_*w=f_*g_*w$.

*Injectivity.* Given $v\in H_n(X;R)$ with $f_*v=0$, apply the same
theorem to $f$. Obtain $i:A\to X$, $j:B\to Y$, $r:A\to B$ between
the indicated spaces, with compact metrizable $A,B$ and a class
$w$ satisfying
$$
 fi=jr,\qquad i_*w=v,\qquad r_*w=0.
$$
Choose $k:B\to X$ with $fk\simeq j$. Then $fkr\simeq fi$, so
injectivity on homotopy classes from $A$ gives $kr\simeq i$.
It follows that $v=k_*r_*w=0$. $\blacksquare$
