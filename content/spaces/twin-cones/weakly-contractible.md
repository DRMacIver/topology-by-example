---
value: true
status: lean
lean: TopologyByExample.TwinCone.weak
---
## Proof

Let $g:Z\to F$ be continuous, with $Z$ second countable. Its projection
visits only countably many points of $L$. For each such $p$ choose a
parameter $z_p$ over $p$, a basic open arc $A_p$ about the direction
there containing no antipodal pair, and a basic neighbourhood $U_p$
of $z_p$ on which the direction at $p$ belongs to $A_p$. Use fixed
countable bases. Distinct $p,p'$ cannot share $(U_p,A_p)$, since the
directions from $p$ to $p'$ and back are opposite.

If $Z$ is also connected and $g$ meets $o$, then $g$ is constant.
Indeed $|\pi\circ g|$ has countable connected range containing zero.
In particular a path in $K$ that misses $v$ and meets the central
segment stays on it, by projecting onto $F$.

Given a map from a sphere to $X$, consider its two components in $K$.
In each, keep points on the central segment fixed. At time $s$ send
every other $q(x,t)$ to $q(x,(1-s)t)$. This is continuous as a homotopy
on the sphere. The inverse image of the central segment is closed,
and any point mapping to that segment away from the tip has a
connected neighbourhood avoiding the tip. By the preceding argument
the neighbourhood maps entirely into the segment. Thus on the
frontier the two formulas agree at the tip, and each formula separately
is continuous. For radial scaling this follows by taking the product
of the quotient map with the identity on the time interval, still a
quotient by compactness and Hausdorffness.

Both motions fix $b$, so together they stay in $X$. The image now
lies in the two central segments. Moving linearly along them to
$(b,b)$ finishes the contraction. $\blacksquare$
