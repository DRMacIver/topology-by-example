---
name: 'Recovering a free ultrafilter in every nondiscrete subspace'
kind: general
concerns:
  properties: [homogeneous, discrete, has-isolated-point, countable]
status: lean
lean: TopologyByExample.ShiftOrbit.Action.recover
---
## Statement

Let $X_r$ be a [lifted orbit](shift-orbit-topology.md).
If $z$ is a nonisolated point of any subspace $Z\subseteq X_r$,
some function $u\colon Z\to\mathbb N$ carries the punctured
neighbourhood filter of $z$ onto $r$.

## Proof

Translate the point to the identity label. For any other point
read the first coordinate where its projection differs from the
starting branch $x$. Set $u$ arbitrarily at the identity itself.

For $B\in r$ let $U_B$ be the union of the shells around $x$
indexed by $B$. The trace $U_B^*$ contains the identity by the
[shell prescription](branch-shell-ultrafilters.md). If another
point lies in the trace, its projection belongs to
$\overline{U_B}$. Its shell is an open neighbourhood meeting
$U_B$, so its index belongs to $B$.

Consequently $u^{-1}(B)$ contains a punctured neighbourhood in
the subspace. The image filter contains every member of $r$ and
is proper because the point is nonisolated. Maximality of the
ultrafilter gives equality. $\blacksquare$
