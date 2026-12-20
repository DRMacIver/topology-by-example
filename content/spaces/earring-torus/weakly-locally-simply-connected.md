---
value: false
status: lean
lean: TopologyByExample.EarringTorus.Example.not_weak
---
Let $S$ be any neighbourhood of $b(0)$. We show that some loop in $S$
cannot contract there.

*The whole rim lies in $S$.* The loop $b$ projects under $p$ to $a$.
A contraction of $b$ in $S$ would contract $a$ in $K$.

*Some point $b(s)$ is missing.* Here $0<s<1$. Since $d(0,o)=b(0)$,
the set $\{z\in E:d(0,z)\in S\}$ is a neighbourhood of $o$.
It [contains a whole circle](../hawaiian-earring/results/circles-converge.md)
$C_n$. We construct a retraction of $X\setminus\{b(s)\}$ onto this
circle at time zero.

Identify $C_n$ with $\mathbb R\cup\{\infty\}$ by sending $o$ to $\infty$
and using the second coordinate of
[inversion](../hawaiian-earring/results/inversion.md) elsewhere.
Indeed inversion is its own inverse and carries $C_n\setminus\{o\}$
onto the vertical line with first coordinate $(n+1)/2$.
The compact circle therefore gives the one-point compactification of the line.

For $t<s$ and $z\in C_n\setminus\{o\}$ with coordinate $y$, send $d(t,z)$
to the point with coordinate
$$
y+\frac{t}{s-t}.
$$
Send every other point to $\infty$. This respects all the identifications
and fixes the chosen circle at time zero.

*Continuity.* The inverse image of $b(s)$ in the disjoint union consists
of $(1,s)$ on the collar and $(s,o)$ on the earring summand. It is closed,
so $X\setminus\{b(s)\}$ is open. Restriction over this open set preserves
the quotient map, so it suffices to check continuity on the summands.
On the first two summands the map is constant. On $I\times E$ the
finite values occur on the open set $[0,s)\times(C_n\setminus\{o\})$,
where the formula is continuous. Indeed the punctured circles are
open in $E$ since inversion separates them into parallel lines.

For a compact set $D\subseteq\mathbb R$ the inverse image in this
last summand is relatively closed. Up to the omitted point $(s,o)$ it
is the image of $[0,s]\times D$ under
$$
(t,w)\longmapsto \left(t,w-\frac{t}{s-t}\right)
$$
in the same coordinates, extended at $t=s$ by $(s,o)$. This extension
is continuous since the second coordinate tends to $-\infty$ uniformly
for $w$ in the bounded set $D$. The image is compact and hence closed
in $I\times E$. This proves continuity also at points mapped to $\infty$.

Restricting the retraction to $S$ shows that a contraction in $S$ of
the loop going once round the chosen circle would contract it in the
circle, contradicting its [fundamental group](../circle/finite-fundamental-group.md)
$\mathbb Z$. $\blacksquare$
