---
name: Global orderability of noncompact connected regular locally orderable spaces
kind: implication
hypotheses: [locally-orderable, regular, connected, ~compact]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.OrderedRecognition.noncompact
references:
- {source: pikul-2020-locally-ordered, locator: "Corollary 3.9"}
---
## Statement

Every noncompact [connected](../properties/connected.md),
[regular](../properties/regular.md),
[locally orderable](../properties/locally-orderable.md) space is
[linearly orderable](../properties/linearly-orderable.md).

## Proof

The space $X$ is [Hausdorff](locally-orderable-regular-implies-tychonoff-space.md),
[locally connected](locally-orderable-regular-connected-implies-locally-connected.md)
and [locally compact](locally-orderable-locally-connected-implies-locally-compact.md).
It has a basis of compact connected neighbourhoods, obtained by closing
small connected open sets. Any two points belong to a common compact
connected subset, since the relation of belonging to such a subset is
an equivalence relation with open classes.

We claim that every nondegenerate compact connected subset $K$ is
linearly orderable. It inherits local orderability by taking compact
neighbourhoods inside ordered charts. Hence it too is locally connected.
Every boundary point of $K$ is a local endpoint in $K$. Indeed, a small
connected open neighbourhood in $K$ is convex in an ordered chart of $X$.
If it extended to both sides of the point, the point would be interior
to $K$ in $X$. Deleting a local endpoint cannot disconnect a connected
space, since a punctured connected ordered neighbourhood at that
endpoint is still connected and meets both sides of any separation.

Since $K$ is proper, it has a boundary point $p$. Choose a non-cut
point $q$ of $K$ distinct from $p$, using the theorem that a
nondegenerate compact connected Hausdorff space has at least two
non-cut points. By Zorn's lemma there is a minimal compact connected
subset $A$ of $K$ containing $p,q$, since intersections of nested
continua are connected. Each other point of $A$ is a cut point of
$A$. Otherwise its complement in $A$ would be connected, locally
connected and locally compact, so would contain a smaller continuum
joining $p$ and $q$.

It follows that $A$ is a neighbourhood in $K$ of all its points except
possibly $p,q$, since any relative boundary point would be a local
endpoint of $A$. It is also a neighbourhood of $p$, since a small
nondegenerate connected neighbourhood in $A$ contains an initial
interval in the endpoint chart of $K$ at $p$. Thus $A\setminus\{q\}$
is nonempty and clopen in the connected space $K\setminus\{q\}$.
This gives $A=K$. The orderability form of Moore's theorem now applies
to $K$, which has at most two non-cut points.

Finally, the nonempty compact connected subsets are directed by
inclusion, since we can join any two of them by another such subset.
Choose a compatible linear order on each, and an ultrafilter on this
directed set containing each final segment. Declare $x\le y$ if the
collection of all $K$ containing $x,y$ with $x\le_K y$ belongs to the
ultrafilter. This gives a linear order, since any finite list of
comparisons holds simultaneously in some common larger set whenever
each holds on a member of the ultrafilter. Every compact connected
subset is convex in the resulting order, as it is convex in every
larger ordered continuum. These sets form neighbourhood bases, so $X$
is a [connected generalised ordered space](go-space-connected-implies-linearly-orderable.md)
and therefore linearly orderable. $\blacksquare$
