---
name: 'Approximating a projection by homeomorphisms'
order: 36
status: lean
lean: TopologyByExample.Banach.isNearHomeomorphism_fst_lines
---
## Statement

Put $P=\mathbb R^{\mathbb N}$. For every open neighbourhood $U$ of
the diagonal in $P\times P$ there is a homeomorphism $h:P\times P\to P$
with $(x,h(x,y))\in U$ for every $x,y\in P$.

## Proof

We interleave the sequences after an initial block of $x$. The length
of that block must be allowed to depend on $x$.

*Varying the interleaving continuously.* For $n\ge0$ let $H_n$ retain
$x_0,\ldots,x_{n-1}$ and then interleave the rest of $x$ with
$(-1)^n y$, starting with $x_n$. These are homeomorphisms by rearranging
coordinates and changing signs. Keeping the entries through $x_n$ fixed,
rotate each subsequent pair
$((-1)^n y_i,x_{n+1+i})$ clockwise by a quarter turn. This gives a path
$H_{n,t}$ from $H_n$ to $H_{n+1}$ as the angle goes from $0$ to
$\pi/2$ with $0\le t\le1$. Both the map and the inverse vary continuously
with $t$, since each output coordinate uses only finitely many inputs.

*Choosing the block.* Let $\pi_n$ take the first $n$ entries. In
$\mathbb R^n$ let $G_n$ be the interior of the set of prefixes $s$
such that $(u,v)\in U$ whenever $\pi_n u=\pi_n v=s$. Each $x$ has
some $\pi_n x\in G_n$, since a basic neighbourhood $V$ of $x$ satisfies
$V\times V\subseteq U$ and uses only finitely many coordinates.
Let $a_n$ be distance to the complement of $G_n$, or the constant $1$
if that complement is empty. Set
$$
w_n(x)=2^n\sum_{i=0}^n a_i(\pi_i x).
$$
These continuous functions at least double at each step and eventually
exceed $1$ at every point. On the closed piece
$w_{n-1}(x)\le1\le w_n(x)$, with $w_{-1}=0$, use
$$
h(x,y)=H_{n,\max(0,2-w_n(x))}(x,y).
$$
Some $\pi_i x$ with $i\le n$ belongs to $G_i$. Those entries are
unchanged, so the required pair belongs to $U$.

*Gluing the maps and inverses.* The pieces cover and are locally finite,
since $w_n>1$ excludes all later pieces on an open neighbourhood.
Only consecutive pieces can meet. At their intersection $w_n=1$
and $w_{n+1}\ge2$, so both formulas give $H_{n+1}$. Thus $h$ is
continuous. On each piece the output has the same first $n$ entries
as $x$. The piece and parameter can therefore be read from the output,
and the inverse of the selected $H_{n,t}$ preserves the same prefix
in its first component. These inverse formulas agree on overlaps
and are continuous by the same pasting argument. $\blacksquare$
