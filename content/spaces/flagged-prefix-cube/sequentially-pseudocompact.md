---
value: true
status: lean
lean: TopologyByExample.FlaggedCube.sequentiallyPseudocompact
---
For each nonempty open set $U_n$ in a sequence, choose a point
$(m_n,x_n,t_n)$ in it and a basic neighbourhood there contained
in $U_n$. Collect the finitely many positions mentioned by each
neighbourhood into one countable set. As in the
[almost P argument](almost-p-space.md), enlarge this to a countable
set $D$ containing all positions mentioned by the prescriptions
indexed by its members.

Set all flags outside $D$ to zero in every $t_n$, writing $s_n$
for the result. If $(m_n,z)\in Y$ and $z$ agrees with $x_n$ on
$D$, then $(m_n,z,s_n)$ is in $X$ and still belongs to $U_n$.
Pass to a subsequence for which $s_n$ converges to a flag
array $s$, by diagonalisation on $D$.

Let $F_n$ consist of the points of $Y$ at level $m_n$ agreeing
with $x_n$ on $D$. After further thinning, some $y\in Y$
has every neighbourhood meeting all sufficiently late $F_n$.
To see this, if infinitely many levels are $\infty$, take these
terms, set the entries outside $D$ to zero, and thin to convergence
on $D$. Otherwise discard the finitely many terms on that level.
Only countably many blocks meet $D$. The
[argument for the prefix cube](../binary-prefix-cube/sequentially-pseudocompact.md)
applies to these blocks. Indeed, only finitely many entries in each
block differ from the default at any finite level. Thin to convergence
on all the indicated blocks and to constant levels or levels tending
to infinity. At constant levels fill the other blocks with defaults.
For levels tending to infinity take zeros in the other blocks at
the limit. Each finite test on these zeros can be met on all late
levels, since finitely many distinct strings eventually have distinct
prefixes. Both choices leave all entries in $D$ unchanged at each
finite level.

Every product neighbourhood of $(y,s)$ now meets all sufficiently
late $U_n$ along the subsequence. Indeed, use a point of $F_n$
in the first factor and the flags $s_n$ in the second. Hence
$(y,s)$ lies in the [closed subspace](compact.md) $X$, and it
has the required neighbourhood property there. $\blacksquare$
