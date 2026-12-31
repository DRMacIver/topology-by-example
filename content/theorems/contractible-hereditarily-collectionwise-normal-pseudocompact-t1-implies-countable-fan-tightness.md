---
name: Contractible hereditarily collectionwise normal pseudocompact T₁ spaces have countable fan tightness
kind: implication
hypotheses:
  - contractible
  - hereditarily-collectionwise-normal
  - pseudocompact
  - t1
conclusion: countable-fan-tightness
status: lean
lean: TopologyByExample.countableFanTightness_of_contractible_hcwn_pseudocompact_tychonoff
---
## Statement

Every [contractible](../properties/contractible.md), [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md), [pseudocompact](../properties/pseudocompact.md), [T₁](../properties/t1.md) space has [countable fan tightness](../properties/countable-fan-tightness.md).

## Proof

Let $X$ be such a space. Then $X$ is [completely normal](hereditarily-collectionwise-normal-implies-completely-normal.md), hence [normal](completely-normal-implies-normal.md). Since $X$ is T₁, it is [R₀](t1-implies-r0.md), hence [completely regular](normal-r0-implies-completely-regular.md) and [regular](completely-regular-implies-regular.md). Being normal and pseudocompact, $X$ is [limit point compact](normal-pseudocompact-implies-limit-point-compact.md), and being T₁ it is [countably compact](t1-limit-point-compact-implies-countably-compact.md).

Suppose towards a contradiction that $X$ does not have countable fan tightness. Since [countably compact, regular, countably tight spaces have countable fan tightness](countably-compact-regular-countable-tightness-implies-countable-fan-tightness.md), $X$ is not countably tight. Let $H : [0, 1] \times X \to X$ be a contraction of $X$ to a point $c \in X$, with $H(0, z) = z$ and $H(1, z) = c$, extended to $\mathbb{R} \times X$ by clamping the first coordinate to $[0, 1]$. Write $h(t, z) = H(t, z)$.

*Constructing a free sequence avoiding $c$.* Because $X$ is not countably tight, there exist $A_0 \subseteq X$ and $p \in \overline{A_0}$ such that $p \notin \overline{C}$ for every countable $C \subseteq A_0$. Let $B_0 = \bigcup \{\overline{C} : C \subseteq A_0 \text{ countable}\}$. Then $p \in \overline{B_0} \setminus B_0$, and $B_0$ contains the closure of every countable subset of $B_0$. For any countable family of open neighbourhoods of $p$, their closures
have a common point in $B_0$. Indeed, exhaust the family by increasing
finite subfamilies. Choose a point of $B_0$ in the intersection of
each subfamily, using $p\in\overline{B_0}$. Countable compactness gives
a cluster point of the resulting sequence. It belongs to $B_0$ by the
countable closure property, and to each of the closed neighbourhoods
because each contains a tail.

By transfinite recursion over $\alpha < \omega_1$, choose points $x_\alpha \in B_0$ and open neighbourhoods $V_\alpha$ of $p$ such that $\overline{V_\alpha} \cap \overline{\{x_\beta : \beta < \alpha\}} = \emptyset$ and $x_\alpha \in \bigcap_{\beta \le \alpha} \overline{V_\beta}$. Then $(x_\alpha)_{\alpha < \omega_1}$ is a free sequence: $\overline{\{x_\beta : \beta < \alpha\}} \cap \overline{\{x_\gamma : \gamma \ge \alpha\}} = \emptyset$ for every $\alpha < \omega_1$. Passing to a tail above $\alpha_0$ if $c \in \overline{\{x_\beta : \beta < \alpha_0\}}$ for some $\alpha_0 < \omega_1$, we may additionally assume $c \notin \overline{\{x_\beta : \beta < \alpha\}}$ for all $\alpha < \omega_1$.

*Exit times on limit layers.* Set $A = \{x_\alpha : \alpha < \omega_1\}$, $K_\alpha = \overline{\{x_\beta : \beta < \alpha\}}$, $R_\alpha = \overline{\{x_\gamma : \gamma \ge \alpha\}}$, and for each nonzero limit ordinal $\mu < \omega_1$ define the limit layer $E_\mu = K_\mu \cap \bigcap_{\alpha < \mu} R_\alpha$. Each such layer is nonempty. For an increasing sequence of indices cofinal in $\mu$,
a cluster point of the corresponding $x_\beta$ lies in $K_\mu$ and in
each $R_\alpha$ for $\alpha<\mu$. For $z \in X$, define the exit time
$$t^*(z) = \inf\bigl(\{1\} \cup \{t \in [0, 1] : h(t, z) \notin \overline{A}\}\bigr) \in [0, 1].$$
For every $r \le 1$, the set $\{z \in X : t^*(z) \ge r\}$ is closed. For any limit ordinal $\mu < \omega_1$ and any $y \in E_\mu$:

- Let $s = \inf(\{1\} \cup \{t \in [0, 1] : h(t, y) \notin K_\mu\})$. Since $h(1, y) = c \notin K_\mu$, we have $s < 1$ and $h(t, y) \in K_\mu$ for all $t \in [0, s]$. Because $K_\mu \cap R_\mu = \emptyset$, $h(s, y) \notin R_\mu$, so there is an open interval around $s$ on which $h(\cdot, y)$ avoids $R_\mu$. Since $\overline{A} = K_\mu \cup R_\mu$, arbitrarily close to $s$ on the right there are times $t$ with $h(t, y) \notin \overline{A}$. Thus $t^*(y) = s < 1$, and for every $\varepsilon > 0$ there exists $t \in (t^*(y), \min(1, t^*(y) + \varepsilon))$ with $h(t, y) \notin \overline{A}$.
- For every $\alpha < \mu$, the connected path $h([0, t^*(y)], y) \subseteq K_\mu \subseteq \overline{A} = K_\alpha \cup R_\alpha$ begins at $y \in R_\alpha$ and cannot cross the clopen partition $\{K_\alpha, R_\alpha\}$ of $\overline{A}$, so $h(t, y) \in R_\alpha$ for all $t \in [0, t^*(y)]$. Hence $h(t, y) \in E_\mu$ for all $t \in [0, t^*(y)]$.

*Stabilising the exit time.* Let $m$ be the infimum of all $r \in [0, 1]$ for which there exists $\alpha < \omega_1$ with $t^*(y) < r$ for every limit $\mu > \alpha$ and every $y \in E_\mu$. Taking a countable sequence of witnesses approaching $m$ from above yields $\alpha^* < \omega_1$ such that $t^*(y) \le m$ whenever $\mu > \alpha^*$ is a limit and $y \in E_\mu$. Conversely, for every $\beta < \omega_1$ there is a limit $\mu > \beta$ and $y \in E_\mu$ with $t^*(y) \ge m$: if $m = 0$ this is automatic; if $m > 0$, choose an increasing sequence of limits $\mu_n > \beta$ and points $y_n \in E_{\mu_n}$ with $t^*(y_n) \ge m - 1/(n+1)$, set $\mu = \sup_n \mu_n$, and take a cluster point $y$ of $(y_n)$ by countable compactness.
All $y_n$ lie in $K_\mu$, and each $R_\alpha$ with $\alpha<\mu$ contains
a tail, so closedness gives $y\in E_\mu$. For each $k$ the closed set
$\{z:t^*(z)\ge m-1/(k+1)\}$ also contains a tail. Hence $t^*(y)\ge m$.
Since every point on a limit layer has exit time less than one, $m<1$.

Recursively choose limit ordinals $(\lambda_\beta)_{\beta < \omega_1}$ with $\sigma_\beta = \sup(\{\alpha^*\} \cup \{\lambda_\gamma : \gamma < \beta\}) < \lambda_\beta$ and points $w_\beta \in E_{\lambda_\beta}$ with $t^*(w_\beta) = m$, and set $u_\beta = h(m, w_\beta) \in E_{\lambda_\beta}$. Write $A' = \{u_\beta : \beta < \omega_1\}$ and $E'_\nu = \overline{\{w_\gamma : \gamma < \nu\}} \cap \bigcap_{\gamma < \nu} \overline{\{w_\delta : \delta \ge \gamma\}}$ for limit $\nu < \omega_1$, and set $E' = \bigcup_{\nu < \omega_1 \text{ limit}} E'_\nu$.

For $z\in E'_\nu$ put $\mu(\nu)=\sup_{\gamma<\nu}\lambda_\gamma$.
Every $w_\gamma$ with $\gamma<\nu$ belongs to $K_{\mu(\nu)}$, and for
each $\alpha<\mu(\nu)$ there is $\gamma<\nu$ such that $R_\alpha$
contains all $w_\delta$ with $\delta\ge\gamma$. Closedness gives
$z\in E_{\mu(\nu)}$. Also $\{t^*\ge m\}$ is closed and contains all the
$w_\gamma$, so $t^*(z)\ge m$. As $\mu(\nu)>\alpha^*$, the eventual upper
bound gives equality. Thus $h(m,z)\in E_{\mu(\nu)}$, and $h(\cdot,z)$
escapes $\overline A$ arbitrarily soon after $m$.

Furthermore, for every open set $G \supseteq E'$, the set $\{\beta < \omega_1 : w_\beta \notin G\}$ is countable. Otherwise choose strictly increasing indices $\beta_n$ with
$w_{\beta_n}\notin G$ and put $\nu=\sup_n\beta_n$. By countable compactness
the points $w_{\beta_n}$ have a cluster point in $X\setminus G$. It belongs
to $E'_\nu$, since all the indices lie below $\nu$ and every tail above
$\gamma<\nu$ contains all sufficiently late terms. This contradicts $E'\subseteq G$.

*Separating $A'$ from escape points.* Set $W'_\beta = X \setminus (K_{\sigma_\beta} \cup R_{\lambda_\beta})$. Each $W'_\beta$ is an open set with $W'_\beta \cap A' = \{u_\beta\}$ and $W'_\beta \cap E_{\mu(\nu)} = \emptyset$ for every limit $\nu < \omega_1$. Thus the singletons $\{\{u_\beta\} : \beta < \omega_1\}$ form a discrete closed family in the open subspace $O = \bigcup_{\beta < \omega_1} W'_\beta$. By hereditary collectionwise normality, choose pairwise disjoint open subsets $P_\beta \subseteq O$ with $u_\beta \in P_\beta$. By regularity, choose open neighbourhoods $Q_\beta$ of $u_\beta$ with $\overline{Q_\beta} \subseteq P_\beta \cap W'_\beta$, and put $Q = \bigcup_{\beta < \omega_1} Q_\beta$ and $B = X \setminus (\overline{A'} \cup Q)$. Then $A'$ and $B$ are separated (since $A' \subseteq Q$), so by complete normality there exist disjoint open sets $U \supseteq A'$ and $W \supseteq B$.

We claim that for every $z \in E'$ and every $\varepsilon > 0$, there is $t \in (m, \min(1, m + \varepsilon))$ with $h(t, z) \in B \subseteq W$. Choose $\nu$ with $z\in E'_\nu$. Then choose $t_1 \in (m, \min(1, m + \varepsilon))$ with $h(t_1, z) \notin \overline{A} \supseteq \overline{A'}$. If $h(t_1, z) \notin Q$, then $h(t_1, z) \in B$ already. Otherwise $h(t_1, z) \in Q_\beta$ for some $\beta$; let $s = \inf\{t \in [m, t_1] : h(t, z) \in Q_\beta\}$. Then $h(s, z) \in \overline{Q_\beta} \subseteq P_\beta \cap W'_\beta$. Since $h(m, z) \in E_{\mu(\nu)}$ and $W'_\beta \cap E_{\mu(\nu)} = \emptyset$, we have $m < s \le t_1$. Because $Q_\beta$ is open and $s$ is the infimum, $h(s, z) \notin Q_\beta$. Since $h(s, z) \in W'_\beta$ and $W'_\beta \cap A' = \{u_\beta\}$ with $u_\beta \in Q_\beta$, we have $h(s, z) \notin \overline{A'}$. Since the sets $P_\gamma$ are pairwise disjoint and $h(s, z) \in \overline{Q_\beta} \subseteq P_\beta$, we have $h(s, z) \notin Q_\gamma$ for all $\gamma \ne \beta$. Hence $h(s, z) \in B$.

Finally, for each $n \in \mathbb{N}$ let $G_n = \{y \in X : \exists t \in (m, \min(1, m + 1/(n+1))),\ h(t, y) \in W\}$. Each $G_n$ is open and contains $E'$, so $\{\beta < \omega_1 : w_\beta \notin G_n\}$ is countable for every $n$. Since $\omega_1$ is uncountable, there exists $\beta < \omega_1$ with $w_\beta \in \bigcap_{n \in \mathbb{N}} G_n$. Choosing $t_n \in (m, \min(1, m + 1/(n+1)))$ with $h(t_n, w_\beta) \in W$ gives $t_n \to m$, so $h(t_n, w_\beta) \to h(m, w_\beta) = u_\beta \in U$, contradicting $U \cap W = \emptyset$. $\blacksquare$
