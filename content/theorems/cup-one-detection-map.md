---
name: Transferring detection by the cup-one square
kind: general
concerns: {properties: [acyclic, torsion-free-homology], spaces: [suspended-complex-projective-plane]}
status: lean
lean: TopologyByExample.CWPower.sq_detect_of_map
---
## Statement

Use coefficients in $\mathbb F_2$. Let $p:X\to Y$ be continuous,
injective on $H_3$ and surjective on $H_5$. Suppose that for every
three-cocycle $b$ on $Y$,
$$
b\smile_1 b\text{ is a coboundary}
\quad\Longleftrightarrow\quad b\text{ is a coboundary}.
$$
Then the same equivalence holds for every three-cocycle on $X$.

## Proof

Let $a$ be a three-cocycle on $X$. Over a field a cohomology class
is a linear functional on homology. Extend the functional of $a$
from the image of $H_3(X)$ in $H_3(Y)$ to all of $H_3(Y)$, using
injectivity in degree three. A representative cocycle $b$ of the
extension satisfies $[a]=[p^*b]$.

The [cup-one square](../spaces/suspended-complex-projective-plane/fixed-point-property.md)
$Q(c)=c\smile_1 c$ takes cohomologous cocycles to cohomologous
cocycles and commutes with pullback. If $Q(a)$ is exact, so is
$p^*Q(b)$. Surjectivity on $H_5$ implies that $Q(b)$ vanishes
on homology, so it is exact. Hence $b$ is exact by hypothesis,
giving $[a]=0$. Conversely $[a]=0$ gives $[Q(a)]=[Q(0)]=0$.
$\blacksquare$
