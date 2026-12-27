---
name: Coordinate projections of uncountable subsets
order: 2
status: lean
lean: TopologyByExample.CountableDeletion.Moore.countable_bad
references:
  - source: moore-l-space-problem
    locator: 'Theorem 4.3 and Definition 7.7'
---
## Statement

If $B$ is an uncountable subset of Moore's $L$-space, then for all but
countably many $\alpha<\omega_1$ the set $\{p_\beta(\alpha):\beta\in B\}$
is dense in the circle $\mathbb R/\mathbb Z$.

## Proof

Suppose the exceptional coordinates form an uncountable set $E$. For
each $\alpha\in E$ take a nonempty open arc $V_\alpha$ missed by the
projection of $B$.

*Uniform bounds on rotations.* By linear independence $z_\alpha$ has
infinite order. Its nonnegative multiples are dense in the circle by
Kronecker's theorem. The translates $V_\alpha-mz_\alpha$ for $m\ge0$
therefore cover the circle. Compactness gives a bound $N_\alpha$ such
that for each $u$ some $u+mz_\alpha$ with $0\le m\le N_\alpha$ lies
in $V_\alpha$. On an uncountable subset $A\subseteq E$ the bound has
one fixed value $N$.

*Oscillations.* Apply the oscillation theorem to the families of
singletons from $A$ and $B$. There are $\alpha\in A$ and
$\beta_0,\ldots,\beta_N\in B$ above $\alpha$ such that
$$
\operatorname{osc}(\alpha,\beta_m)=
\operatorname{osc}(\alpha,\beta_0)+m\qquad(0\le m\le N).
$$
It follows that $p_{\beta_m}(\alpha)=p_{\beta_0}(\alpha)+mz_\alpha$.
One of these values must lie in $V_\alpha$, a contradiction.
$\blacksquare$
