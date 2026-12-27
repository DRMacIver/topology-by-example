---
name: 'Normality witnesses and finite test matrices'
kind: general
concerns:
  properties: [normal, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.FiniteTests.obstruction_iff
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Tall, Tall’s Questions, ch. 3, §D, pp. 26–27, Question D3'
    note: 'The question asks about the bounds 2^ℵ₁ and 𝔠. The matrix equivalence applies to both.'
---
## Statement

Let $Y\subseteq X$. A *basic function* on $Y$ assigns to each $y\in Y$
an open set $f(y)$ with $f(y)\cap Y=\{y\}$. It *witnesses* the cut
$A\subseteq Y$ if $f(y)$ and $f(z)$ are disjoint whenever $y\in A$
and $z\notin A$. Call $Y$ *separated* if its points have pairwise
disjoint open neighbourhoods.

For any cardinal $\lambda$ the following are equivalent.

* Some [normal](../properties/normal.md) [$T_1$](../properties/t1.md)
  space contains a closed discrete $Y$ of size $\aleph_1$ that
  is not separated, although a family of fewer than $\lambda$ basic
  functions witnesses all its cuts.
* Some [finite test system](../families/finite-tests/index.md) on
  $\aleph_1$ tips has fewer than $\lambda$ tests, reads each cut
  with one test and admits no simultaneous separation of all
  pairs by finite test sets.

## Proof

*From the matrix to the space.* Take the finite test space with
this matrix. Its [tips](../families/finite-tests/results/tips.md)
are closed and discrete. The
[single-test neighbourhoods](../families/finite-tests/results/witnesses.md)
witness every cut. This gives
[normality](../families/finite-tests/results/cuts.md), and the
[conflict criterion](../families/finite-tests/results/conflicts.md)
excludes a simultaneous separation.

*From the space to the matrix.* For each basic function $f$ in
the given family take as label
$$
p_f(y)=\{A\subseteq Y:y\in A\text{ and }f\text{ witnesses }A\}.
$$
If $f$ witnesses $A$, the label tells which side contains $y$.
In particular singleton cuts supply identifying tests.
Different labels imply disjoint $f$-neighbourhoods, since some
witnessed cut distinguishes the two points. A simultaneous
separation by finite sets $J_y$ of tests would thus give pairwise
disjoint open sets $\bigcap_{f\in J_y}f(y)$ about the points of
$Y$. $\blacksquare$
