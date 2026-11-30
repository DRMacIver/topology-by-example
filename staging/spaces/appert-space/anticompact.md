---
value: true
status: lean
lean: TopologyByExample.Appert.anticompactSpace
---
We show that every compact set $K \subseteq X$ is finite.

*Every infinite set $A \subseteq \mathbb{N}$ has an infinite subset of density
zero.* List $A$ in increasing order as $a_0 < a_1 < \dots$; then $a_k \ge k$ for
every $k$. Let $B = \{a_{k^2} : k \in \mathbb{N}\}$, an infinite subset of $A$.
If $a_{k^2} < n$, then $k^2 \le a_{k^2} < n$, so $k \le \sqrt{n}$. Hence
$N(n, B) \le \sqrt{n} + 1$ and
$$\frac{N(n, B)}{n} \le \frac{1}{\sqrt{n}} + \frac{1}{n} \to 0.$$

Now suppose that $K$ is infinite. Then $K \setminus \{p\}$ is infinite; let
$B \subseteq K \setminus \{p\}$ be an infinite subset of density zero. It does
not contain $p$ and has density zero, so it is closed, and $B = K \cap B$ is a
closed subset of the compact set $K$, so compact. Every point of $B$ is
isolated, so the open sets $\{b\}$, $b \in B$, cover $B$, and a finite subcover
covers only finitely many points of the infinite set $B$. This contradiction
shows that $K$ is finite. $\blacksquare$
