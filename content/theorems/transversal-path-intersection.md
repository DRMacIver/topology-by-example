---
name: 'Combining the two tests defeats the partial dichotomy'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Paths.obstruction
---
## Statement

Let $e:D\to Z$ be an injection from the
[grid of words and heights](transversal-path-tests.md) for a
positive scale as specified there.
Suppose $z\in Z$ is such that $e[A]$ converges to $z$ exactly when
$A$ passes both tests on $D$. Then the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
fails at $z$.

## Proof

For each finite word $p$, use the images of all the points $(p,m)$
as one row. Each row is countably infinite, and the rows are disjoint.
A cone of depth greater than $|p|$ misses the fibre, so each row
converges to $z$.

*Finding a partial transversal.* After arbitrary thinning choose one
remaining height $m(p)$ in each row. Put
$$
 g(n)=\max\{m(p):|p|=n\}.
$$
Some $f_i$ exceeds $g$ on an infinite set $N$, by unboundedness.
Use the words $p=b_i\restriction n$ for $n\in N$. The chosen points
over these words pass both tests. They avoid some cone at each path
different from $b_i$, since all their words are prefixes of $b_i$.
The path $b_i$ has infinite support and the height bound there holds
at every chosen point. The images therefore give a partial transversal
converging to $z$.

*Ruling out capture.* Let $B$ converge to $z$. The preimage $A=e^{-1}[B]$
passes both tests since $e[A]\subseteq B$. Suppose that $A$ meets
infinitely many fibres in infinite sets. Since there are only finitely
many words of each length, choose such words of lengths tending to
infinity. Extend them by zeroes and pass to a subsequence converging
in Cantor space to a path $w$.

Each cone at $w$ contains all points of each sufficiently late fibre
in the subsequence. Hence neither test can require avoidance at $w$.
It follows that $w=b_i$ for some $i$. On a cone at that path the
second test bounds the height at each word $p$ by $f_i(|p|)$.
The intersection of $A$ with each fibre there is finite,
a contradiction. $\blacksquare$
