---
name: Convergence
status: lean
lean: TopologyByExample.LeftRay.tendsto_nhds_iff
order: 4
---
## Statement

Let $\mathcal{F}$ be a filter on a set $S$, let $f : S \to X$ and let $a \in X$.
Then $f$ converges to $a$ along $\mathcal{F}$ if and only if
$\{t \in S : f(t) \le a\} \in \mathcal{F}$. In particular a sequence $(x_n)$ in
$X$ converges to $a$ if and only if $x_n \le a$ for all sufficiently large $n$.

## Proof

The set $\{s : s \le a\}$ is open, being a lower set, and it is contained in every
open set containing $a$, every such set being a lower set. So it is the smallest
neighbourhood of $a$, and $f$ converges to $a$ along $\mathcal{F}$ if and only if
$f^{-1}(\{s : s \le a\}) \in \mathcal{F}$. For a sequence, take $\mathcal{F}$ to be
the filter of sets of natural numbers with finite complement. $\blacksquare$

Since [every countable subset of $\omega_1$ is bounded above](../../omega-one/results/countable-sets-bounded.md),
every sequence in $X$ has an upper bound $a$, and then converges to $a$.
