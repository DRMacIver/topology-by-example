---
value: true
status: lean
lean: TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
---
## Proof

Let $(x_k)$ be a sequence in $X$. Either infinitely many terms are natural
numbers, or all but finitely many are indices; in each case we find a
convergent subsequence.

*Infinitely many terms are natural numbers.* Pass to the subsequence $(v_k)$ of
those terms. If some natural number occurs infinitely often, those terms form a
constant, hence convergent, subsequence. Otherwise each value occurs only
finitely often. Then the set of values is infinite, so by property 4 some
$C_\alpha$ contains infinitely many values, and hence $v_k \in C_\alpha$ for
infinitely many $k$. Let $\mu$ be the least index such that $v_k \in C_\mu$ for
infinitely many $k$, and let $(u_j)$ be the subsequence of the terms $v_k$ lying
in $C_\mu$. We show that $u_j \to \mu$. Let $B(\gamma, \mu, F)$ be a basic
neighbourhood of $\mu$. A term $u_j$ lies in $C_\mu$, so it is outside
$B(\gamma, \mu, F)$ only if $u_j \in C_\gamma$ or $u_j \in F$. By the choice of
$\mu$, only finitely many terms $v_k$ lie in $C_\gamma$ (none if $\gamma = -1$),
and only finitely many lie in the finite set $F$, since each value occurs
finitely often. So all but finitely many $u_j$ lie in $B(\gamma, \mu, F)$.

*All but finitely many terms are indices.* Pass to the subsequence $(w_k)$ of
indices. It has a subsequence that is nondecreasing or strictly decreasing. Call
$n$ a *peak* if $w_m < w_n$ for all $m > n$. If there are infinitely many peaks,
they give a strictly decreasing subsequence; otherwise every $n$ beyond the last
peak has some $m > n$ with $w_m \ge w_n$, which gives a nondecreasing
subsequence. A strictly decreasing sequence of ordinals is impossible, so there
is a nondecreasing subsequence $(w'_j)$. Its set of terms is countable, so by
the theorem that
[every countable set of indices of a tower is bounded](../../theorems/tower-countable-sets-bounded.md)
it has an upper bound in $\tau$, and hence a least upper bound $\lambda < \tau$.
We show that $w'_j \to \lambda$. Let $B(\gamma, \lambda, F)$ be a basic
neighbourhood of $\lambda$. Since $\gamma < \lambda$, the index $\gamma$ is not
an upper bound of the terms (this is clear if $\gamma = -1$), so
$w'_{j_0} > \gamma$ for some $j_0$. For $j \ge j_0$ we then have
$\gamma < w'_{j_0} \le w'_j \le \lambda$, so $w'_j \in B(\gamma, \lambda, F)$.
$\blacksquare$
