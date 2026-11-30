---
name: Two unbounded sets interleave below a limit
status: lean
lean: TopologyByExample.OmegaOne.exists_isSuccLimit_of_not_bddAbove
order: 9
---
## Statement

Let $A, B \subseteq \omega_1$ be sets with no upper bound in $\omega_1$. Then there is a
limit ordinal $\mu < \omega_1$ such that for every $\beta < \mu$ there are $a \in A$ and
$b \in B$ with $\beta < a < \mu$ and $\beta < b < \mu$.

## Proof

Choose $t_0 = 0$ and, given $t_n$, choose $a_n \in A$ with $a_n > t_n$ and then
$t_{n+1} \in B$ with $t_{n+1} > a_n$; this is possible since neither set is bounded.
The sequence $t_0 < a_0 < t_1 < a_1 < \cdots$ is strictly increasing, and its terms have
a least upper bound $\mu$, since
[every countable subset of $\omega_1$ is bounded above](countable-sets-bounded.md). No
term equals $\mu$, since each is below the next. So $\mu > 0$, and $\mu$ is not a
successor: if $\mu = \gamma + 1$, then every term is at most $\gamma$, contradicting the
choice of $\mu$. So $\mu$ is a limit. If $\beta < \mu$, then $\beta$ is not an upper
bound, so $\beta < t_n$ for some $n$, and then $\beta < a_n < \mu$ with $a_n \in A$, and
$\beta < t_{n+1} < \mu$ with $t_{n+1} \in B$. $\blacksquare$
