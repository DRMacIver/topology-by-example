---
name: 'Which middle gaps occur on completely normal compactified branches?'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, alpha-3, pseudonormal, completely-normal]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.completelyNormal_second_iff
---
## Statement

Consider the compactifications $K(T)$ of the
[Ψ-spaces](../families/psi-spaces/index.md) of branches of
$T\subseteq 2^{\mathbb N}$. Call a set of binary sequences *large*
here if it has size at least the
[bounding number](bounding-dominating-splitting-numbers.md) $\mathfrak b$.

There is a [completely normal](../properties/completely-normal.md)
$K(T)$ with [$\alpha_2$](../properties/alpha-2.md) and without
[$\alpha_{1.5}$](../properties/alpha-1-5.md) if and only if there
exist both a large [$\lambda'$-set](alpha-branch-lambda.md) and
a large [$Q$-set](psi-branches-normal.md).

## Proof

*Complete normality.* We first verify that $K(T)$ is completely
normal exactly when $T$ is a $Q$-set. This last condition means
[normality of the puncture](psi-branches-normal.md). It is
necessary by [inheritance to the puncture](one-point-compactification-completely-normal.md).

In the puncture any subset of tips is closed. Every other point
is an isolated node and there are only countably many nodes. Hence
every set is $F_\sigma$ and, by taking complements, $G_\delta$.
Normality therefore gives
[perfect normality](normal-gdelta-space-implies-perfectly-normal.md),
hence [complete normality](perfectly-normal-implies-completely-normal.md).
The puncture is Hausdorff since distinct branches have finite
intersection. Each tip together with its branch is a compact
neighbourhood. Complete normality thus
[passes to its compactification](one-point-compactification-completely-normal-of-t2.md).

*From the compactification to the two sets.* The labels form a
$Q$-set by the preceding criterion. In particular they form a
[$\lambda$-set](psi-branches-pseudonormal.md), so $\alpha_2$
[forces $\lambda'$](alpha-branch-lambda.md). They must be large,
since every label set of size below $\mathfrak b$ satisfies the
[Borel bound criterion](alpha-branch-borel.md).

*From the two sets to the compactification.* Apply the
[homeomorphic pair construction](alpha-branch-twins.md) to the
two sets, using the complete normality criterion above. The
first member of the pair has the desired properties. $\blacksquare$

## Related existence criteria

The second gap means $\alpha_2$ without $\alpha_{1.5}$. The third
means [$\alpha_3$](../properties/alpha-3.md) without $\alpha_2$.

| Restriction | Second gap | Third gap |
| --- | --- | --- |
| [Pseudonormal](../properties/pseudonormal.md) puncture | A large $\lambda'$-set exists | Always |
| Completely normal compactification | A large $\lambda'$-set and a large $Q$-set exist | A large $Q$-set exists |

*Second gap.* With a pseudonormal puncture the same necessity
argument gives a large $\lambda'$-set. The same pair construction
works without a $Q$-set if only pseudonormality of the puncture
is required.

*Third gap.* Again small sets satisfy the Borel bound criterion,
so complete normality in this gap requires a large $Q$-set.
For sufficiency take $\mathfrak b$ distinct labels $y_i$ in a
$Q$-set. For the version with a pseudonormal puncture instead
take the [$\lambda$-set of scale graphs](psi-bounding-number.md).
Pair the $y_i$ with the support codes of an
[unbounded scale](bounding-scales.md) of strictly increasing
functions, interleaving bits. The first projection is continuous
and injective on the resulting set, so pulling back relative
$G_\delta$ sets preserves the required $Q$ or $\lambda$ property.
Increasing enumeration of the second projection gives a continuous
unbounded image. By [homeomorphic relabelling](alpha-branch-relabelling.md)
one obtains a copy whose compactification fails $\alpha_2$.
The $Q$ or $\lambda$ property passes to the copy, and
[$\alpha_3$ always holds](alpha-branch-classification.md).
$\blacksquare$

All these constructions use exactly $\mathfrak b$ labels.
When $\mathfrak b=\aleph_1$, the
[Hausdorff gap construction](uncountable-lambda-prime-set.md)
supplies the large $\lambda'$-set.

Under $\mathfrak t=\mathfrak b$ or $\mathfrak b<\mathfrak d$,
a large $Q$-set also gives
[other compactified Ψ-spaces in both gaps](q-set-middle-alpha-gaps.md)
by varying the traces on the same set of labels.
