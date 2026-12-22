---
value: true
status: lean
lean: TopologyByExample.EventualSigns.privateCompactOpen
---
Represent each point of $X$ by the sequence with positive eventual
sign. Write $z\le w$ if $z$ is obtained by erasing signs from $w$.
This is the [specialisation order](../eventual-signs/t0.md).

Fix a position $n$ and a sign $a$. Start with the sequence positive
at even positions and blank at odd ones. Make two points $p,q$ by
putting $a$ and a blank respectively at $n$. Then $w$ has sign $a$
at $n$ exactly when there exists a point $z$ with
$$
z\le w,\qquad z\le p,\qquad z\not\le q.
$$
Indeed, keep the indicated sign and a common tail of $w$ and $p$,
erasing everything else. Conversely, only the sign at $n$ can prevent
$z$ from lying below $q$.

Fixing these two points for each sign at each of finitely many
positions therefore preserves all entries at those positions.
Images in $X$ of finite sign prescriptions form an open basis.
Whether a representative satisfies a prescription up to reversal
depends only on the entries at the prescribed positions. Thus
every basic open set is invariant under the pointwise stabiliser
of some finite set.

Every homeomorphism of the extension preserves $X$, the set of
nonisolated points. The point of attachment of a leaf is the
greatest point of $X$ in its closure, hence is preserved under
projection of the action. In any family of homeomorphisms with
locally constant values at each leaf, the restrictions to $X$
therefore have locally constant values at each point. They act
jointly continuously on $X$. Indeed, for a member $f$ of the
family and an open neighbourhood $U$ of $f(x)$ in $X$, choose
a basic neighbourhood $V$ of $x$ inside $f^{-1}(U)$. Nearby
members $g$ agree with $f$ on the finite set for $V$, so
$f^{-1}g$ preserves $V$ and $g(V)\subseteq U$.

The restrictions consequently vary continuously in the compact-open
topology. Together with locally constant leaf images this gives
[compact-open continuity on the extension](../../theorems/private-extension-compact-open.md).
In the compact-open topology each leaf image is locally constant
since leaves are isolated. The same holds for composition by fixing
the two successive images, and for inversion by fixing the image
of the corresponding preimage. $\blacksquare$
