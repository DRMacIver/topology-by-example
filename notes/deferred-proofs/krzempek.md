# An indecomposable arc-like continuum with a two-to-one map

TBE-OP-0495 is Heath's Question 7. The construction is a variant of J. Krzempek,
[*An exactly two-to-one map from an indecomposable chainable continuum*](https://doi.org/10.4064/ba52-3-13),
Bull. Polish Acad. Sci. Math. 52 (2004), 335–339, Example 2. An explicit
sequence of odd folds supplies the first ingredient.

On the interval $[-1,1]$ use $f_N(x)=x\cos(2\pi Nx)$. The continuous
map $a_N(x)=\max(x,0,-x-1/(2N))$ onto $[0,1]$ satisfies
$|f_N(x)-f_N(a_N(x))|\leq 1/(2N)$ by the change of sign of cosine.
Choose successive $N$ large enough that errors of $1/N$ at level $n$
produce errors below $1/(n+1)$ in all the earlier projections. The
inverse limit $C$ then has arbitrarily fine interval maps taking the
constant zero and constant one to opposite ends. Taking absolute
values of all coordinates identifies precisely each pair of opposite
threads, with only zero fixed. Oddness propagates equality or
opposition at any index to every earlier one.

Join a sequence of copies of $C$ end to end in $C^{\mathbb N}$.
A point of the row is a string of ones, one entry in $C$ and then
zeros, or the all-one limit. The absolute-value map $H$ applied
entrywise has two-point fibres except at the two ends. The last
nonzero entry determines the pair. The averages of the interval
maps on the initial segments are again fine interval maps $A_n$.
Indeed two strings of interval values are comparable coordinatewise,
so equal averages force equality of each summand. Choose an interval
parameter $t$ on the row through $H$ that takes the values zero and
one only at the corresponding ends.

Attach to each point $x$ of the row all backward threads $z$ of
the full three-branch tent starting at $t(x)$. At level $n$ replace
$t(x)$ by $A_n(x)$ in the chosen inverse branches to get an interval
map. Ambiguities are confined to the endpoints, where the two
parameters agree. Nonexpansion of the inverse branches and the small
fibres of $A_n$ give arbitrarily fine interval maps of the resulting
space. This proves arc-likeness and connectedness. Two proper
subcontinua would both miss values under a sufficiently fine map.
Apply one more inverse branch with the same $A_n$. Of two closed
intervals covering the unit interval, one contains an entire branch
interval. Mapping it forward gives a contradiction.

Finally put $s=z_0$ and $r=s(1-s)$. Use the coordinates
$$
 (r, rH(x), rz, ((1-2s)(z_i-1/2))_i).
$$
When $r>0$ they recover the thread and the value of $H$, leaving
precisely two choices for $x$. At the ends the last coordinates
identify each thread with its reflection at the opposite end. The
map onto its image is therefore exactly two-to-one.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
