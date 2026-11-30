---
name: Disjoint closed sets have disjoint closures in $(\omega_1 + 1)^{\mathbb{N}}$
status: lean
lean: TopologyByExample.OmegaOnePower.exists_mem_inter_of_mem_closure
order: 1
---
## Statement

Let $K = \omega_1 \cup \{\omega_1\}$, ordered so that $\omega_1$ is its greatest
element, with its order topology, and regard $\omega_1^{\mathbb{N}}$ as a subset
of $K^{\mathbb{N}}$, which carries the product topology. Let $A$ and $B$ be closed
subsets of $\omega_1^{\mathbb{N}}$. If some point $p \in K^{\mathbb{N}}$ lies in
the closures of $A$ and of $B$ in $K^{\mathbb{N}}$, then $A$ and $B$ meet.

## Proof

*The open sets of $\omega_1$ are open in $K$.* A ray $\{s : s < \beta\}$ of
$\omega_1$ is a ray of $K$, and a ray $\{s : s > \alpha\}$ of $\omega_1$ is the
intersection of the rays $\{s : s > \alpha\}$ and $\{s : s < \omega_1\}$ of $K$.

The space $\omega_1$ is [first countable](../../omega-one/first-countable.md), so
for each $c \in \omega_1$ we may choose neighbourhoods
$V_c(0) \supseteq V_c(1) \supseteq \cdots$ of $c$ in $\omega_1$ forming a base at
$c$. For $n \in \mathbb{N}$ and $\delta \in \omega_1$ let $N(n, \delta)$ be the
set of $z \in K^{\mathbb{N}}$ such that for every $i < n$:
$z_i > \delta$ if $p_i = \omega_1$, and $z_i \in V_{p_i}(n)$ if $p_i \in \omega_1$.
It is a neighbourhood of $p$ in $K^{\mathbb{N}}$: it restricts finitely many
coordinates, each to a neighbourhood of $p_i$ in $K$ (the ray $\{s : s > \delta\}$
contains $\omega_1$, and $V_{p_i}(n)$ is a neighbourhood of $p_i$ in $K$ by the
first paragraph).

*Construction.* Let $\delta_0 = 0$. Given $\delta_n$, choose $x_n \in A$ if $n$ is
even and $x_n \in B$ if $n$ is odd with $x_n \in N(n, \delta_n)$; this is possible
because $p$ lies in the closures of $A$ and $B$. Then choose
$\delta_{n+1} \in \omega_1$ greater than $\delta_n$ and than every coordinate of
$x_n$: the countable set of these points has an upper bound $b$, since
[countable sets are bounded above](../../omega-one/results/countable-sets-bounded.md),
and $b + 1$ will do.

The sequence $(\delta_n)$ is strictly increasing and, again because countable sets
are bounded above, has a least upper bound $\sigma \in \omega_1$. Every
neighbourhood of $\sigma$ contains a set $\{s : \beta < s < \gamma\}$ with
$\beta < \sigma < \gamma$ (as $\sigma > \delta_0$ is not the least element and
$\omega_1$ has no greatest element), and $\delta_n > \beta$ for all large $n$, as
$\sigma$ is the least upper bound. Define $q \in \omega_1^{\mathbb{N}}$ by
$q_i = \sigma$ if $p_i = \omega_1$ and $q_i = p_i$ otherwise.

*Claim: $x_n \to q$ in $\omega_1^{\mathbb{N}}$.* It suffices to check each
coordinate $i$, for $n > i$.

- If $p_i = \omega_1$, then $\delta_n < (x_n)_i < \delta_{n+1} \le \sigma$, so
  $(x_n)_i$ lies in every set $\{s : \beta < s < \gamma\}$ as above for all large
  $n$, and $(x_n)_i \to \sigma = q_i$.
- If $p_i \in \omega_1$, then $(x_n)_i \in V_{p_i}(n)$, and the sets $V_{p_i}(n)$
  decrease and form a base at $p_i = q_i$, so $(x_n)_i \to q_i$.

The subsequence $(x_{2k})$ lies in $A$ and converges to $q$, and $A$ is closed, so
$q \in A$. Likewise $(x_{2k+1})$ lies in $B$, so $q \in B$. $\blacksquare$
