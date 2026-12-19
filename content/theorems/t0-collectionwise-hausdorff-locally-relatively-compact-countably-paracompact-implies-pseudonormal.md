---
name: Closed point separation gives pseudonormality in locally relatively compact countably paracompact collectionwise Hausdorff T₀ spaces
kind: implication
hypotheses: [t0, collectionwise-hausdorff, locally-relatively-compact, countably-paracompact]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudonormal_of_t0
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[locally relatively compact](../properties/locally-relatively-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[$T_0$](../properties/t0.md) space is [pseudonormal](../properties/pseudonormal.md).

## Proof

Every point $x$ has a closed point in $\overline{\{x\}}$. Indeed,
this closure is closed in a compact neighbourhood closure, hence compact.
A minimal nonempty closed subset exists by compactness and Zorn's
lemma. Every point in it has that set as its closure, so it is a
singleton by $T_0$.

Let $A,B$ be disjoint closed sets with $A$ countable. For each $x\in A$
take a closed compact neighbourhood $K$. Given $y\in K\cap B$, choose
closed points in the closures of $x$ and $y$ respectively. These lie
in $A$ and $B$, so form a closed discrete pair. Disjoint open
neighbourhoods of the pair also contain $x$ and $y$ respectively.
By compactness, finitely many of the neighbourhoods on the $y$ side
cover $K\cap B$. Intersect the corresponding neighbourhoods of $x$
with one another and with the interior of $K$. The resulting open
neighbourhood $U_x$ has closure disjoint from $B$.

Take a locally finite open refinement of the countable cover consisting
of the $U_x$ and $X\setminus A$. The members meeting $A$ cover it,
and each has closure missing $B$. Local finiteness ensures that the
closure of their union still misses $B$, giving the required separation. $\blacksquare$
