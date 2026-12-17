---
value: true
status: lean
lean: TopologyByExample.FuzzyTower.card_eq
---
The map $c \mapsto c \cdot c_{\omega_1}$ injects $[0, 1]$ into $X$, giving $|X| \ge \mathfrak{c}$.
Conversely, for each $x \in X$ with base restriction $b = x|_{\mathbb{N}}$ and
$b^*(\alpha) = \sup_{n \in T_\alpha} b(n)$, the almost-decreasing property of the tower implies
$x(\alpha) = \max(b^*(\alpha), e_x(\alpha))$ where
$e_x(\alpha) = \sup\{x(\beta) : \beta \ge \alpha,\, x(\beta) > b^*(\beta)\}$ is antitone in
$\alpha < \omega_1$. Recording for each rational $q \in \mathbb{Q}$ the least $\alpha < \omega_1$
with $e_x(\alpha) \le q$ (or $\mathrm{none}$) determines $e_x$ completely, injecting $X$ into
$[0, 1]^{\mathbb{N}} \times (\omega_1 + 1)^{\mathbb{Q}}$, which has cardinality $\mathfrak{c}$.
$\blacksquare$
