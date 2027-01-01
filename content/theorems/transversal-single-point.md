---
name: 'A Fréchet ideal is countably separated exactly when its one-point space is an $\aleph_0$-space'
kind: general
concerns:
  properties: [aleph-zero-space, countable-k-network, frechet-urysohn, countable]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Bipolar.single_iff_alephZero
references:
  - source: uzcategui-aylwin-2019-ideals
    locator: '§2, Theorem 9.2 and Question 9.23'
    note: 'The space of an ideal, the Fréchet criterion and the question on countable separation.'
---
## Statement

Let $\mathcal I$ be a [Fréchet ideal](transversal-single-ideal.md)
on a countable set $D$. Form the space $Z(\mathcal I)$ on
$D\cup\{\infty\}$ by adding a new point $\infty$ to the discrete
space $D$. A neighbourhood base at $\infty$ consists of the sets
$$
 \{\infty\}\cup(D\setminus A),\qquad A\in\mathcal I.
$$
These sets are closed under finite intersections because the ideal
is closed under finite unions.

Then $\mathcal I$ is [countably separated](transversal-single-ideal.md)
if and only if $Z(\mathcal I)$ is an
[$\aleph_0$-space](../properties/aleph-zero-space.md).

## Proof

*The topology at the added point.* The displayed basic sets are
clopen, since their complements consist of isolated points.
Each singleton in $D$ is clopen too, since $\mathcal I$ contains
all singletons. Any two distinct points are separated by one
such singleton and its complement. Thus $Z(\mathcal I)$ is
Hausdorff. It is [regular](../properties/regular.md) because every
neighbourhood contains a clopen neighbourhood of the same point.

For $B\subseteq D$, the point $\infty$ lies in $\overline B$ exactly
when $B\notin\mathcal I$. Indeed, missing a basic neighbourhood
means being contained in a member of the ideal. If $B\notin\mathcal I$,
bipolarity gives a $C\in\mathcal I^\perp$ with $B\cap C$ infinite.
A sequence of distinct points of $B\cap C$ tends to $\infty$,
since $C$ meets each $A\in\mathcal I$ finitely. At a point already
in the set, a constant sequence suffices. This proves that
$Z(\mathcal I)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

*From the ideal to the space.* On deleting $\infty$, the ideal of
sets missing a neighbourhood of $\infty$ is exactly $\mathcal I$.
For each $d\in D$, every subset of $Z(\mathcal I)\setminus\{d\}$
misses the neighbourhood $\{d\}$. The corresponding ideal is the
full power set, which is countably separated since there are no
sets outside it. If $\mathcal I$ is countably separated,
the [criterion at individual points](transversal-single-network.md)
gives a countable $k$-network on this countable space. Together with
regularity and Hausdorffness this gives the $\aleph_0$-space property.

*From the space to the ideal.* An $\aleph_0$-space has a
[countable $k$-network](../properties/aleph-zero-space.md). Applying
the [criterion at individual points](transversal-single-network.md)
at $\infty$ gives countable separation of $\mathcal I$. $\blacksquare$

By the [equivalence of network conditions on countable spaces](transversal-countable-networks.md),
either a countable $k$-network or countable $cs^*$-character on
$Z(\mathcal I)$ gives the same test. $\blacksquare$
