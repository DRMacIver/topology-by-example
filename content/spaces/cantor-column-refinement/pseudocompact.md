---
value: true
status: lean
lean: instance
---
## Proof

Let $f$ be a real-valued function that is continuous in the refined topology. We show that $f$ is continuous in the topology of the Cantor set. Since the Cantor set is compact, $f$ is then bounded.

*Claim: if $V$ is open in the refined topology and $x \in V$, there is an open subset $U \ni x$ of the Cantor set such that every point of $U \cap R$ lies in the refined closure of $V$.* Let $U$ be given by the [spreading of open sets](results/open-sets-spread.md) for $V$ and $x$. Let $r \in U \cap R$ and let $W \ni r$ be open in the refined topology. Since $r$ lies in no column, $W$ contains $A \setminus E$ for some open subset $A \ni r$ of the Cantor set and some small set $E$. The set $A$ meets $U$ in $r$, so $V$ meets $A \setminus E \subseteq W$. This proves the claim.

Let $x \in C$ and $\varepsilon > 0$. Applying the claim to $\{z : |f(z) - f(x)| < \varepsilon\}$ gives an open subset $U \ni x$ of the Cantor set with $|f(r) - f(x)| \le \varepsilon$ for all $r \in U \cap R$. Let $y \in U$. In the same way there is an open subset $U' \ni y$ of the Cantor set with $|f(r) - f(y)| \le \varepsilon$ for all $r \in U' \cap R$. The open set $U \cap U'$ contains $y$, so it meets the dense set $R$. A point $r$ in the intersection gives $|f(x) - f(y)| \le 2\varepsilon$. $\blacksquare$
