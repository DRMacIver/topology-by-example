---
value: true
status: proved
---
## Proof

*Each $[0, \beta]$ is compact.* Let $\mathcal{U}$ be an open cover of
$[0, \beta]$ and suppose that no finite subfamily covers it. Let $\gamma$ be the
least $\gamma \le \beta$ such that $[0, \gamma]$ is not covered by finitely
many members of $\mathcal{U}$. Then $\gamma > 0$, since $\{0\}$ is covered by a
single member. Choose $U \in \mathcal{U}$ with $\gamma \in U$. The set $U$
contains a basic open set around $\gamma$, which contains an interval
$(\delta, \gamma] = \{s : \delta < s \le \gamma\}$ with $\delta < \gamma$: a ray
$\{s : s < b\}$ with $b > \gamma$ contains $(0, \gamma]$ (take $\delta = 0$ if
$\gamma > 0$), and a ray $\{s : s > a\}$ or an interval $(a, b)$ with
$a < \gamma$ contains $(a, \gamma]$. By the choice of $\gamma$, the set
$[0, \delta]$ is covered by finitely many members of $\mathcal{U}$, and adding
$U$ covers $[0, \gamma] = [0, \delta] \cup (\delta, \gamma]$, a contradiction.

*Countable sets have compact closure.* Let $A \subseteq \omega_1$ be countable
and $\beta = \sup A < \omega_1$. The set $[0, \beta]$ contains $A$ and is
closed, its complement being the ray $\{s : s > \beta\}$, so
$\overline{A} \subseteq [0, \beta]$ is a closed subset of a compact set, and
hence compact. $\blacksquare$

Consequently the space is countably compact, since
[ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md).
