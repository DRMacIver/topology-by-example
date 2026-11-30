---
value: false
status: lean
lean: TopologyByExample.Appert.not_extremallyDisconnected
---
Let $E$ and $O$ be the sets of even and of odd numbers. We first show that
neither has density zero, then that the closure of the open set $O$ is not open.

*Neither $E$ nor $O$ has density zero.* If $A$ has density zero, so does
$A + 1 = \{a + 1 : a \in A\}$, since $N(n, A + 1) \le N(n, A)$. Now
$O \subseteq E + 1$ and $E \subseteq \{0\} \cup (O + 1)$. So if $E$ has density
zero, so does $O$; and if $O$ has density zero, so does $E$. Both cannot have
density zero, since their union $\mathbb{N}$ does not. Hence neither does.

*The closure of $O$ contains $p$.* The set $O$ does not contain $p = 0$, so it is
open. A neighbourhood of $p$ contains an open set $U \ni p$ of density one. If
$U$ missed $O$, then $O \subseteq \mathbb{N} \setminus U$ would have density
zero. So every neighbourhood of $p$ meets $O$.

*The closure of $O$ contains no positive even number.* Such a number $n$ is
isolated, and $\{n\}$ misses $O$.

So $\overline{O}$ contains $p$, and its complement contains the positive even
numbers. If $\overline{O}$ were open, its complement would have density zero,
and so would the set $E$ of all even numbers, contained in the union of that
complement and $\{0\}$. This is impossible, so $\overline{O}$ is not open.
$\blacksquare$
