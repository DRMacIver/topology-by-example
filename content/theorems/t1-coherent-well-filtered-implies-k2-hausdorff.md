---
name: 'Coherent well-filtered T₁ spaces are $k_2$-Hausdorff'
kind: implication
hypotheses: [t1, coherent, well-filtered]
conclusion: k2-hausdorff
status: lean
lean: TopologyByExample.kTwoHausdorff_of_t1_coherent_wellFiltered
---
## Statement

Every [coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md) [$T_1$](../properties/t1.md)
space is [$k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

Let $f,g:K\to X$ be continuous maps from a compact Hausdorff space and
suppose $t$ is in the closure of $\{s:f(s)=g(s)\}$. For every closed
neighbourhood $N$ of $t$ the intersection $f(N)\cap g(N)$ is nonempty.
Both images are compact, and every subset of a $T_1$ space is saturated,
so coherence makes their intersection compact.

These intersections form a filtered family, since one can intersect
the neighbourhoods. By well-filteredness with the empty open set, there
is a point $z$ in every intersection. If $z\ne f(t)$ then the inverse
image of $X\setminus\{z\}$ under $f$ contains a closed neighbourhood of
$t$ by regularity of $K$. Its image misses $z$, a contradiction.
Thus $f(t)=z$, and the same argument gives $g(t)=z$. $\blacksquare$
