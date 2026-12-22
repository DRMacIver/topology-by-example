---
name: "The full group of sheet permutations"
status: lean
order: 1
lean: TopologyByExample.MarkedSheets.MarkerTripleCut.sheet_action
---
## Statement

Let $S_3$ be the permutation group of $I$. The group of all homeomorphisms of $X$ is isomorphic to the group of locally constant maps $W\to S_3$ with pointwise multiplication. The map assigned to $g$ is the unique $\sigma_g$ satisfying
$$
 g(q(x,i))=q(x,\sigma_g(x)(i)).
$$

## Proof

Every homeomorphism $g$ [fixes $p$](../homeomorphism-fixed-point-property.md). For $i,j\in I$, consider the points of sheet $i$ sent to sheet $j$. Under the identification of each sheet with $W$, the restriction gives a homeomorphism $f:D\to R$ between clopen subsets of $W$. Indeed these sets are defined by testing the destination sheet for $g$ and $g^{-1}$, respectively.

The [rigidity argument for the marked tree](../../marker-tree-cut-rigid/rigid.md) shows that every homeomorphism of $W$ is the identity. If $A=D\setminus R$ were nonempty, then $A$ and $f(A)$ would be disjoint nonempty clopen subsets of $W$. The map equal to $f$ on $A$, to $f^{-1}$ on $f(A)$ and to the identity elsewhere would be a nontrivial homeomorphism. Hence $D\subseteq R$. Applying the same argument to $f^{-1}$ gives $R\subseteq D$. Extending $f$ by the identity outside $D$ now shows that $f$ is the identity.

Thus $g$ preserves each three-point fibre. The three destination indices are locally constant, so together they give a unique locally constant permutation $\sigma_g(x)$. Composition gives pointwise multiplication. Conversely any such assignment acts continuously on the puncture, and the inverse uses the locally constant inverse permutations. Both maps preserve the first coordinate $x$, hence both extend continuously by fixing $p$. $\blacksquare$
