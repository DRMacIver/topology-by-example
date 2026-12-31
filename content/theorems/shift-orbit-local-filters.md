---
name: 'The punctured neighbourhood filters in every subspace of a lifted orbit map onto the chosen ultrafilter'
kind: general
concerns:
  properties: [homogeneous, discrete, has-isolated-point, countable]
status: lean
lean: TopologyByExample.ShiftOrbit.Action.recover
---
## Statement

Let $X_r$ be a [lifted orbit](shift-orbit-topology.md) and let $z$ be a
nonisolated point of a subspace $Z\subseteq X_r$. Some function
$u\colon Z\to\mathbb N$ maps the filter of punctured neighbourhoods of
$z$ in $Z$ onto $r$.

## Proof

Translate the point to the identity of $G$. For any other point $g$
of the translated subspace
let $u(g)$ be the first coordinate where its projection $T_gx$ differs
from $x$. Set $u$ arbitrarily at the identity itself.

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
