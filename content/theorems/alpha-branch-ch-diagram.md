---
name: 'Subspaces, continuous images and closed tests in the second $\alpha$ gap under CH'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, alpha-4, hurewicz]
  operators: [one-point-compactification]
axioms: [ch]
status: lean
lean: TopologyByExample.Alpha.Branch.hereditary_not_uniform
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). For a set of
paths $T\subseteq 2^{\mathbb N}$ let $K(T)$ be the compactified
[Ψ-space](../families/psi-spaces/index.md) of its branches.
There exists such a $T$ with all three properties below.

* For every $D\subseteq T$ and every continuous $g:D\to 2^{\mathbb N}$,
  $K(g[D])$ has [$\alpha_2$](../properties/alpha-2.md).
* Some [family on the integers](alpha-family-diagonal.md)
  parametrised by $T$ with closed memberships fails
  [$\alpha_4$](../properties/alpha-4.md).
* $K(T)$ has $\alpha_2$ and fails [$\alpha_{1.5}$](../properties/alpha-1-5.md).

## Proof

*The labels.* The [hereditarily Hurewicz construction](alpha-rich-hurewicz.md)
gives a set $S$ of reals all of whose subspaces are
[Hurewicz](../properties/hurewicz.md), together with a sequence
of clopen $\gamma$-covers witnessing failure of
[$S_1(\Gamma,\Gamma)$](selection-principles.md).

To embed $S$ in Cantor space, take a countable dense set $D$ of
reals. The Hurewicz property of $S\setminus D$ gives a
[$\sigma$-compact set between it and $\mathbb R\setminus D$](hurewicz-g-delta-hulls.md).
Each compact piece is nowhere dense as it misses $D$. Thus $S$
is meagre and its complement is dense by the
[Baire category theorem](completely-metrizable-implies-baire.md).
Take a countable dense subset of this complement. Intervals with
endpoints in it give a countable clopen base on $S$. Recording
membership in each basic set gives a continuous injection whose
inverse on the image $T$ is continuous, since the basic sets
correspond to coordinate conditions.

*The tests.* Hereditary Hurewicz selection and failure of
$S_1(\Gamma,\Gamma)$ pass to $T$ by the homeomorphism. The
[hereditary criterion](alpha-branch-hereditary.md) gives the
first assertion, in particular $\alpha_2$ on $K(T)$ by the
identity. The [closed membership criterion](alpha-gamma-closed-tests.md)
gives the second. If $K(T)$ had $\alpha_{1.5}$, the
[branch bound criterion](alpha-branch-borel.md) and the
[uniform Borel test](alpha-open-tests.md) would give $\alpha_1$
and hence $\alpha_4$ on all families with closed memberships.
$\blacksquare$

## Four examples under CH

Every row below occurs with $\alpha_2$ and without $\alpha_{1.5}$
on $K(T)$. The first three columns of tests ask whether $\alpha_2$
still holds for compactified branches after passing to the indicated
sets of labels. Images are continuous and take values in Cantor
space. [Closed tests](alpha-gamma-closed-tests.md) ask for
$\alpha_2$ on all families with closed memberships, equivalently
$S_1(\Gamma,\Gamma)$ on the parameter space. In the last two
columns $\alpha_4$ gives the same answer.

| Labels | All subspaces | All continuous images | Images of all subspaces | Closed tests | Closed tests on all subspaces |
| --- | --- | --- | --- | --- | --- |
| A tower with finite sets | No | Yes | No | Yes | No |
| A $\lambda'$-set with an unbounded image | Yes | No | No | No | No |
| A hereditary Hurewicz example | Yes | Yes | Yes | No | No |
| A hereditary $\gamma$-selection example | Yes | Yes | Yes | Yes | Yes |

Closed tests imply the continuous image test, also on each
subspace where they hold. The “All subspaces” column tests the
[$\lambda'$ condition](alpha-branch-deletions.md).

*First row.* CH gives
[$\mathfrak t=\aleph_1$](ch-implies-tower-number-aleph-one.md)
and [$\mathfrak b=\aleph_1$](ch-implies-bounding-number-aleph-one.md).
The [tower quotient example](alpha-branch-tower.md) passes the
closed tests but loses $\alpha_2$ after deleting countably many
labels.

*Second row.* The [Hausdorff gap construction](uncountable-lambda-prime-set.md)
gives a $\lambda'$-set of size at least $\mathfrak b$. Take the
member of the [homeomorphic pair](alpha-branch-twins.md) giving
the second gap. It is a $\lambda'$-set, but its homeomorphic
copy fails the branch test for $\alpha_2$.

*Third row.* Use the example proved above.

*Fourth row.* The [hereditary selection construction](alpha-rich-selective.md)
gives [labels passing closed tests on every subspace](alpha-branch-uniform-not-half.md)
while $K(T)$ fails $\alpha_{1.5}$. This suffices for all five
positive answers. In particular these labels are hereditarily
Hurewicz. Indeed every subspace is
[Lindelöf](second-countable-implies-lindelof.md). Given open
covers with no finite subcovers, take countable subcovers and
form the increasing sequences of finite initial unions. These
are $\gamma$-covers since the unions are proper and cover each
point eventually. Applying $S_1(\Gamma,\Gamma)$ gives the
required finite selections. $\blacksquare$
