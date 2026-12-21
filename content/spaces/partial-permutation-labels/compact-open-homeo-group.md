---
value: true
status: lean
lean: TopologyByExample.PartialPermutationLabels.compactOpen
---
The [basic principal upper sets](b-space.md) are compact, since any
open set containing the least point contains the entire upper set.
Local compactness gives continuity of composition.

The least point $a$ of each such set has finite closure. Indeed, in a
covering chart about a point of its closure we can lift that point
and $a$ together. Translate both lifts so that the lift of $a$ is a
fixed finite labelling. The other lift is one of its finitely many
restrictions.

Suppose $f^{-1}(x)\in U$ with $U$ open. Take a basic principal upper
set $\uparrow a$ containing $x$ inside $f[U]$. Require $y\in\uparrow a$
and $g(f^{-1}(a))\in\uparrow a$. This last condition is open in the
compact-open topology. The closure of $g(f^{-1}(a))$ contains the
closure of $a$, and the two have the same finite size. Hence $y$ lies
above $g(f^{-1}(a))$, so $g^{-1}(y)\in U$. This proves continuity of
inverse evaluation and thus of inversion. $\blacksquare$
