---
name: Local injective path connectedness in connected collectionwise Hausdorff submetacompact T₀ spaces
kind: implication
hypotheses: [t0, submetacompact, collectionwise-hausdorff, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paths_submetacompact
---
## Statement

Every [connected](../properties/connected.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[submetacompact](../properties/submetacompact.md) [$T_0$](../properties/t0.md) space
that is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every point [specialises to a closed point](t0-submetacompact-nonempty-implies-has-closed-point.md)
by submetacompactness and $T_0$.

Call two points related if their pair belongs to the closure of the
diagonal. Related points have a common specialisation. Otherwise choose
a closed specialisation of each. They form a closed discrete pair,
so disjoint open neighbourhoods of them also separate the original
points, a contradiction.

Here is the splicing argument. It works for any symmetric relation
that relates points comparable by specialisation, gives a common
specialisation for related points, has closed sections, and is closed
when pulled back along any two paths to the parameter square. The
closure of the diagonal has all these properties here.

Suppose injective paths $\alpha,\beta$ run from $x$ to $w$ and from
$w$ to $y$, with $x\ne y$. If $x,y$ have a common specialisation,
any open injectively path connected neighbourhood of it contains
both. Otherwise we first arrange that neither endpoint is related
to a point on the opposite path.

Indeed, if $x$ is related to some $\beta(s)$, take the last such $s$
using closedness of the section. A common specialisation $z$ of $x$
and $\beta(s)$ cannot be related to $y$, since then $z,y$ would have
a common specialisation, also one of $x,y$. Take an open injectively
path connected neighbourhood of $z$ avoiding the closed section of
$y$. It contains $x$ and $\beta(s)$, hence also $\beta(s')$ for some
$s<s'<1$. Join $x$ to $\beta(s')$ inside it and retain the tail of
$\beta$. These paths have the desired property. The case of $y$
related to a point on the first path follows by reversal.

For these two paths choose the least $t$ for which $\alpha(t)$ is
related to some $\beta(s)$, then the greatest such $s$ for that $t$.
The set of parameter pairs is nonempty and compact, and $t>0$, $s<1$.
Follow $\alpha$ up to but excluding $t$, put a common specialisation
of the two values at the join, and follow $\beta$ after $s$, rescaling
the intervals. Continuity holds because every neighbourhood of the
inserted point contains both values. An intersection between the
retained pieces would give an earlier $t$. A repetition of the join
would give an earlier $t$ or a later $s$ by comparability.

Thus equality or joinability by an injective path is transitive.
Its equivalence classes are open by the local hypothesis, so
connectedness gives the result. $\blacksquare$
