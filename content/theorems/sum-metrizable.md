---
name: A disjoint sum is metrizable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: metrizable
axioms: []
status: lean
lean: TopologyByExample.metrizableSpace_sum_iff
---
## Statement

$X \sqcup Y$ is metrizable if and only if $X$ and $Y$ are both metrizable.

## Proof

*If $X$ and $Y$ are metrizable.* Let $d_X$ and $d_Y$ be metrics inducing the
topologies of $X$ and $Y$. We may assume that $d_X$ and $d_Y$ are bounded by $1$.
Indeed, if $\rho$ is a metric, then so is $\min(\rho, 1)$. It is symmetric and
vanishes exactly where $\rho$ does. It satisfies
$\min(\rho(a, c), 1) \le \min(\rho(a, b), 1) + \min(\rho(b, c), 1)$: if
$\rho(a, b) \ge 1$ or $\rho(b, c) \ge 1$, the right-hand side is at least $1$;
otherwise it is $\rho(a, b) + \rho(b, c) \ge \rho(a, c)$. The two metrics have
the same balls of radius at most $1$. For any metric the balls of radius at most
$1$ form a base of its topology, since $B(x, r)$ contains $B(x, \min(r, 1))$, so
the two metrics induce the same topology.

Define $d$ on $X \sqcup Y$ to be $d_X$ on $X$, $d_Y$ on $Y$, and $2$ between a
point of $X$ and a point of $Y$. It is symmetric and vanishes exactly on equal
points. It satisfies the triangle inequality
$d(a, c) \le d(a, b) + d(b, c)$. If $a$, $b$ and $c$ lie in one summand, this is
the inequality of that summand. Otherwise $b$ lies in a different summand from
$a$ or from $c$, so the right-hand side is at least $2$, while every distance
is at most $2$.

It remains to show that $d$ induces the topology of $X \sqcup Y$. For $r \le 1$
the $d$-ball of radius $r$ about a point of $X$ is its $d_X$-ball, and likewise
for $Y$. The balls of radius at most $1$ form a base for the topology of $d$.
They also form a base for the sum topology, since the balls of radius at most
$1$ in $X$ form a base of $X$, those in $Y$ a base of $Y$, and $X$ and $Y$ are
open in $X \sqcup Y$. As the two topologies have a common base, $d$ induces the
sum topology.

*If $X \sqcup Y$ is metrizable.* The restriction to $X$ of a metric inducing the
topology of $X \sqcup Y$ induces the subspace topology on $X$, which is the
topology of $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$.
$\blacksquare$
