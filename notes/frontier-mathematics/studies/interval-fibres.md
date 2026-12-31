# An open map onto an interval with interval fibres

[Longer arguments](README.md) · [Mathematical notes](../README.md)

**Proposed counterexample.** This is an informal note.

Suppose X is a compact metric space. There is a continuous open surjection p from X onto the closed unit interval such that every fibre p⁻¹(t) is homeomorphic to the closed unit interval. Must X be locally connected?

An open map sends every open subset of X to a relatively open subset of the interval. Local connectedness means having a basis of connected open sets. No local triviality is assumed.

## Review of the argument

A square with accumulating flaps gives a particularly concrete example. Attach each extra segment at the endpoint of the original fibre so that the fibre remains an arc. A local section through every point proves openness. Near the limiting corner the flaps give relatively clopen pieces, using the vanishing heights at their ends. The construction requires no local triviality.

## Working argument

**No.** A square can carry a sequence of flaps attached along its top edge. Each flap reaches down to the level of the bottom edge, and the flaps approach the square as they accumulate at one side.

Write $I=[0,1]$ and let $h(t)=\sin^2(\pi/t)$ for $0<t\le 1$. In $I^3$, with coordinates $(t,y,z)$, put

$$
A=\{(t,y,0):t,y\in I\},\qquad
B=\{(t,1-r,tr):0<t\le 1,\ 0\le r\le h(t)\}.
$$

Take $X=A\cup B$ with the Euclidean metric and $p(t,y,z)=t$. The set $X$ is closed in $I^3$. Indeed, on $t>0$ the two pieces are relatively closed by continuity of $h$, and as $t\to 0$ the bound $0\le z\le t$ forces every limit into $A$. Thus $X$ is compact.

The projection $p$ is a continuous surjection. Each fibre contains the vertical segment in $A$. At $t=0$ or when $h(t)=0$, this is the whole fibre. Otherwise the fibre also contains a second segment, which meets the first precisely at their common endpoint $(t,1,0)$. Traversing the first segment upwards and then the second outwards gives a homeomorphism from $I$ onto the fibre.

To see openness, every point lies on a continuous local section of $p$. For a point in $A$ use $u\mapsto (u,y,0)$. For a point $(t,1-r,tr)$ outside $A$, set $s=r/h(t)$ and use

$$
u\longmapsto (u,1-s h(u),u s h(u)),\qquad u\in (0,1].
$$

The domain is relatively open in $I$. For any open set in $X$ containing the chosen point, its preimage under this section is a neighbourhood of the projected point contained in the projection of the open set.

Finally, consider $x=(0,0,0)$ and the open neighbourhood $U=X\cap\{y<1/2\}$. For every integer $n\ge 1$ the set

$$
C_n=U\cap\{1/(n+1)<t<1/n,\ z>0\}
$$

is both open and closed in $U$. For closedness, it equals $U$ intersected with the compact portion of $B$ over $[1/(n+1),1/n]$. Indeed, $h$ vanishes at both endpoints, and each point of $B$ in $U$ has $r>1/2$, hence $z>0$.

With $t_n=1/(n+1/2)$ we have $h(t_n)=1$, so $(t_n,0,t_n)\in C_n$ and these points converge to $x$. A connected subset of $U$ containing $x$ must miss every $C_n$, since $x$ belongs to none of them. Such a subset cannot be a neighbourhood of $x$. Hence $X$ is not locally connected at $x$.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
