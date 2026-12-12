---
value: false
status: lean
lean: TopologyByExample.PengWu.not_omega
references:
  - {source: peng-wu-2018-lindelof-group, locator: "Theorem 9 and proof of Lemma 10, pp. 223–228"}
---
For every unbounded $X\subseteq\omega_1$ and every positive integer $p$ there is an unbounded $A\subseteq X$ and there are pairs $\beta,\delta$ in $X$ with both indices arbitrarily large such that
$$
\operatorname{osc}(\alpha,\delta)=\operatorname{osc}(\alpha,\beta)+p
\qquad(\alpha\in A,\ \alpha<\min(\beta,\delta)).
$$

The two column indices need no prescribed order. To see this, use the [reflection argument for oscillation counts](hereditarily-lindelof.md)
with one row and two columns, all entries drawn from $X$. Choose the
reflection ordinal also closed under the countably many choices in
Moore's oscillation chain construction. At this ordinal the chain
gives a row and $p+1$ columns whose initial counts increase by one
at each step. The last comparison in each initial trace is strict,
with the row value larger than the column value. Keep the first and
last columns. The same repetition argument applies without changing
these columns first, since their final comparisons already agree.
The common increment therefore preserves the prescribed difference.

Each $\theta_\alpha$ is irrational by the choice of the parameters. The subgroup $\theta_\alpha\mathbb Z+\mathbb Z$ is therefore dense in $\mathbb R$. Choose $p_\alpha>0$ integral such that the fractional part of $p_\alpha\theta_\alpha$ lies in $(3/8,5/8)$. Indeed, the coefficient of $\theta_\alpha$ in a subgroup element in this interval cannot vanish, and if it is negative we can replace the element $x$ by $1-x$.

There are only countably many pairs $(p_\alpha,\lfloor48\theta_\alpha\rfloor)$, so on some unbounded $X$ this pair is constant. Write $p$ for the common first entry and apply the oscillation property. For each resulting pair $\beta,\delta$ and each $\alpha\in A$ below both indices, the two arguments before taking fractional parts in the formulas for $w_\beta(\alpha)$ and $w_\delta(\alpha)$ differ by
$$p\theta_\alpha+\theta_\delta-\theta_\beta.$$
Since $|\theta_\delta-\theta_\beta|<1/48$, this difference lies in $(1/3,2/3)$ modulo integers. Thus at least one fractional part exceeds $1/3$. For $1/3<t<1$ we have $1<t^{-1}<3$ and $\sin(t^{-1})\ge\sin 3>0$, by the symmetry and monotonicity of sine on the two halves of $[0,\pi]$. Consequently at least one of the two generator values is at least $\sin 3$.

Now take the open sets
$$U_\alpha=\{x:x(\alpha)<\sin 3\},\qquad \alpha\in A.$$
Every finite set of group elements vanishes on a common final segment, so lies in some $U_\alpha$. For any countably many of these sets, choose one index for each and take a pair $\beta,\delta$ as above with both indices larger than all the chosen indices. None of the selected sets contains both $w_\beta$ and $w_\delta$. In particular every $U_\alpha$ is proper, and this $\omega$-cover admits no countable $\omega$-subcover. $\blacksquare$
