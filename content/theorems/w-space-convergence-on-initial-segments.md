---
name: Reflecting convergence below a closed cofinal set in a W-space
kind: general
concerns: {properties: [w-space, linearly-orderable]}
status: lean
lean: TopologyByExample.ChartWGroup.reflect_limit
---
## Statement

Let $L$ be a nonempty linear order without a greatest element, with
the [order topology](../properties/linearly-orderable.md). Suppose
that each nonempty set bounded above has a supremum and every
countable set is bounded above. Let $Y$ be a
[$W$-space](../properties/w-space.md).

Give each $m\in M$ two ranks $\lambda(m),\rho(m)\in L$ with
$\{m:\rho(m)<c\}$ countable for every $c$. Suppose $f:M\to Y$
converges to $y\in Y$ along $\lambda$. This means that for each
neighbourhood $U$ of $y$ there exists $b\in L$ such that
$\lambda(m)\ge b$ implies $f(m)\in U$.

There is a closed cofinal $C\subseteq L$ such that for every $c\in C$
and every neighbourhood $U$ of $y$ there is $b<c$ with
$$
\lambda(m)\ge b,\qquad \rho(m)<c
\quad\Longrightarrow\quad f(m)\in U.
$$

## Proof

Fix a winning neighbourhood strategy at $y$. For a finite sequence
$s$ of elements of $M$, let $V(s)$ be the neighbourhood played
after the corresponding sequence of $f$-values, or $Y$ if that
sequence is not a legal play. Choose $a(s)$ such
that $\lambda(m)\ge a(s)$ implies $f(m)\in V(s)$. Apply the
[lemma on finite sequences](finite-histories-closed-cofinal-cuts.md)
to the ranks $\rho$ and the bounds $a(s)$.

Fix $c\in C$ and suppose the conclusion fails for $U$.
Start from the empty history. At history $s$ with all $\rho$-ranks
below $c$, we have $a(s)<c$. Thus we can choose $m$ with
$\lambda(m)\ge a(s)$, $\rho(m)<c$ and $f(m)\notin U$. Playing
$f(m)$ is legal and preserves the condition on the ranks. These
moves avoid $U$ forever, contradicting the winning strategy. $\blacksquare$
