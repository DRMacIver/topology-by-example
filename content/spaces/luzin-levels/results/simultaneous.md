---
name: Simultaneous closure on a higher level
order: 3
status: lean
lean: TopologyByExample.LuzinLevels.simultaneous
---
## Statement

Let $A_0,A_1$ be subsets of the [space of Luzin levels](../index.md),
and choose heights $n_0,n_1\le m$. Suppose there is a nonempty open
$W\subseteq\mathbb R$ such that for every nonempty basic set
$B_i\subseteq W$ and each $j\in\{0,1\}$, uncountably many points
of $A_j$ have height at most $n_j$ and label in $B_i$.
Then $\overline{A_0}\cap\overline{A_1}$ contains a point of height $m$.

## Proof

For each $\beta<\omega_1$ and each $i,j$ as above, choose such a
point $y\in A_j$ of rank above $\beta$, possible since all bounded
initial segments are countable. Choose $f(\beta)<\omega_1$ strictly
above all the ranks $r(y)$ and codes $c(j,y)$ chosen for this $\beta$.

The nonzero limit ordinals $\alpha$ such that $f(\beta)<\alpha$
for every $\beta<\alpha$ form a club. Indeed this condition is
preserved by suprema, and to obtain such an ordinal above any given
bound one may take the supremum of a strictly increasing sequence
whose next term exceeds all values of $f$ up to the current term.
By diamond choose such an $\alpha$ where
$$
D_\alpha=\{c(j,y):y\in A_j,\ j\in\{0,1\}\}\cap\alpha.
$$
Take a point $x$ of rank $\alpha$ and height $m$ with label in $W$.

Fix $j$. For each $\beta<\alpha$ every neighbourhood of $p(x)$
contains some basic set inside $W$. Its chosen point on side $j$
has rank between $\beta$ and $\alpha$, height at most $m$ and
code below $\alpha$, so belongs to the guess at $x$. Taking shrinking
neighbourhoods and a sequence of bounds cofinal in $\alpha$ produces
a suitable sequence inside the guess. Hence the sequence selected
in the definition has all its terms in that guess, which by injectivity
of $c$ lies in $A_j$. This selected sequence converges to $x$.
Thus $x$ belongs to both closures. $\blacksquare$
