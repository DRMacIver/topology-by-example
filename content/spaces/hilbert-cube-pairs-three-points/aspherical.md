---
value: true
status: lean
lean: TopologyByExample.ThreePointPairs.aspherical
---
No sequence in $X$ converges to $c$. In a metrizable space
every sequence has a subsequence with countable closed range
or with countable closed range after adjoining its limit.
Indeed, if there is no convergent subsequence, the range has
no accumulation point. The complement of the resulting closed
countable set in $X$, together with $c$, excludes the subsequence.
Thus the inverse image of $c$ under any path is open, since a
sequence converging to $c$ must eventually avoid $p,q$.

For $a=p,q$ take the neighbourhood consisting of $a$ and
$\{x\in X:f(x)\notin L_a\}$. For each $s\in L_a$ the part
below $s$ is clopen in this neighbourhood. These parts cover
all of it except $a$. A path meeting $a$ therefore takes a
whole interval about that parameter to $a$, by connectedness.
Each new point also has closed inverse image, so a path meeting
any of them is constant.

Every sphere of dimension at least two is path connected, hence
its image lies in a singleton or in the [aspherical space $X$](../hilbert-cube-pairs/aspherical.md).
In either case each such based map is nullhomotopic there relative
to the basepoint. $\blacksquare$
