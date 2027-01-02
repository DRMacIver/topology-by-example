---
name: 'Using every tag on the diagonal defeats the partial dichotomy'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.FiniteCutoffs.Model.not_partial_at
---
## Statement

Let $X$ be the [grid with $k$ tags](transversal-cutoff-grid.md),
$K=\{0,\ldots,k-1\}$ and $o$ its nonisolated point. Then $X^K$
[fails the partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
at the constant tuple $\bar o$ with value $o$.

## Proof

As in the [obstruction from two tests on words](transversal-path-intersection.md),
we use one row for each finite binary word. Here the coordinates
of a tuple carry all the tags at once. Define
$$
 \delta:D\to X^K,\qquad \delta(p,m)_j=(j,p,m).
$$
For $A\subseteq D$, the image $\delta[A]$ converges to $\bar o$
exactly when each copy $\{(j,p,m):(p,m)\in A\}$ is good.
Necessity follows by projection and the
[convergence criterion](transversal-cutoff-grid.md). For sufficiency,
each coordinate map on the diagonal is injective. Thus the finitely
many exceptions in each coordinate of a basic neighbourhood exclude
only finitely many tuples.

Take the rows $S_p=\{\delta(p,m):m\in\mathbb N\}$ in any enumeration
of the finite binary words without repetitions. These are pairwise
disjoint countably infinite sets. Every copy of a single fibre is
good, so $S_p$ converges to $\bar o$.

*Every thinning admits a converging partial transversal.* Choose
one remaining height $m(p)$ for every $p$ and put
$$
 g(n)=\max\{m(p):|p|=n\}.
$$
Each level is finite and nonempty. By unboundedness of the scale
there is a $\xi$ with $g(n)\le f_\xi(n)$ on an infinite set $N$.
Choose a path $z$ of colour $\sigma_\xi$, which exists by the
[colouring condition](transversal-cutoff-colouring.md) applied to
the identity.

Take the chosen point in row $z\restriction n$ for each $n\in N$.
In every coordinate these points satisfy the height bound at $z$.
At any other path $w$ a cone of depth past a differing bit contains
none of their words, since they are all prefixes of $z$. Thus the
chosen points converge to $\bar o$.

*No converging set captures infinitely many rows.* Let $B$ converge
to $\bar o$ and put $A=\delta^{-1}[B]$. Since $\delta[A]\subseteq B$,
every tagged copy of $A$ is good. Suppose infinitely many words
$p$ have infinitely many heights in $A$. Choose such words of
lengths tending to infinity, extend them by zeroes, and pass to a
subsequence converging in $2^{\mathbb N}$ to a path $z$.

Every cone at $z$ contains the entire fibre over each sufficiently
late word of the subsequence. If $\chi(z)=\tau_a$, goodness in
coordinate $a$ requires that $A$ miss some cone at $z$. If
$\chi(z)=\sigma_\xi$, goodness in any coordinate requires that on
some cone at $z$ every height over each $p$ be at most $f_\xi(|p|)$.
Both cases contradict the choice of the words. Thus $B$ meets only
finitely many rows in infinite sets, and both alternatives of the
dichotomy fail. $\blacksquare$
