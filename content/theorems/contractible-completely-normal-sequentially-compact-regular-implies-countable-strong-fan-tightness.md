---
name: Contractible completely normal sequentially compact regular spaces have countable strong fan tightness
kind: implication
hypotheses:
  - contractible
  - completely-normal
  - sequentially-compact
  - regular
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.countableStrongFanTightness_of_contractible_completelyNormal_seqCompact_regular_t2
---
## Statement

Every [contractible](../properties/contractible.md), [completely normal](../properties/completely-normal.md), [sequentially compact](../properties/sequentially-compact.md), [regular](../properties/regular.md) space has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Since every [regular, sequentially compact, countably tight space has countable strong fan tightness](regular-sequentially-compact-countable-tightness-implies-countable-strong-fan-tightness.md), it suffices to show that $X$ is countably tight. Suppose towards a contradiction that $X$ is not countably tight.

*Constructing a free sequence and its level map.* As $X$ is not countably tight, there exist $A \subseteq X$ and $p \in \overline{A}$ with $p \notin \overline{C}$ for every countable $C \subseteq A$. Set $F = \bigcup\{\overline{C} : C \subseteq A \text{ countable}\}$; then $p \in \overline{F} \setminus F$, $F$ contains the closure of each of its countable subsets, and in particular $F$ is sequentially closed. At stage $\alpha<\omega_1$ the closure $L_\alpha$ of the earlier
points lies in $F$, so regularity gives a closed neighbourhood $K_\alpha$
of $p$ disjoint from $L_\alpha$. To choose $x_\alpha$, list the countably
many $K_\beta$ for $\beta\le\alpha$, repeating terms if necessary.
Every finite intersection of their interiors meets $F$. For each positive
integer $n$ choose a point of $F$ in the first $n$ interiors. A subsequential
limit lies in $F$ since the range is countable, and it belongs to every
$K_\beta$ in the list since each contains a tail. Take this limit as
$x_\alpha$.

Thus $(x_\alpha)_{\alpha < \omega_1}$ is a free sequence: setting $L_\alpha = \overline{\{x_\beta : \beta < \alpha\}}$ and $R_\alpha = \overline{\{x_\gamma : \gamma \ge \alpha\}}$, we have $L_\alpha \cap R_\alpha = \emptyset$ and $L = \overline{\{x_\alpha : \alpha < \omega_1\}} = L_\alpha \cup R_\alpha$ for every $\alpha < \omega_1$.

Set $M = \bigcup_{\alpha < \omega_1} L_\alpha \subseteq L$. Any convergent sequence in $M$ lies in $L_\beta$ for some $\beta < \omega_1$, so $M$ is sequentially closed in $X$. Define $\pi : M \to \omega_1$ by letting $\pi(z)$ be the least ordinal $\alpha < \omega_1$ with $z \in L_\alpha$. For each $\alpha < \omega_1$, we have $\pi^{-1}((\alpha, \omega_1)) = M \setminus L_\alpha$ and $\pi^{-1}([0, \alpha)) = M \cap \bigcup_{\beta < \alpha} (X \setminus R_\beta)$, so $\pi$ is continuous. Because $X$ is sequentially compact, $M$ is sequentially closed, and $\omega_1$ is first countable and Hausdorff, $\pi$ is a closed map. Moreover, $\pi(x_\alpha) = \alpha + 1$ for every $\alpha < \omega_1$.

*Stay times under a contraction.* Let $H:[0,1]\times X\to X$ be a contraction to $c$ with $H(0,z)=z$
and $H(1,z)=c$. Extend to real times by clamping the first coordinate
to $[0,1]$. Put $\alpha_0=\pi(c)$ if $c\in M$ and $\alpha_0=0$ otherwise.
Then $M'=M\cap R_{\alpha_0}$ is closed in $M$. For each $z\in M'$ there
is a cut $L_\gamma$ containing exactly one of $z,c$. Indeed, if $c\in M$
take $\gamma=\alpha_0$, so $c\in L_\gamma$ and $z\in R_\gamma$.
If $c\notin M$ take $\gamma=\pi(z)$, so $z\in L_\gamma$ and
$c\notin L_\gamma$.

For each $z \in M$, define the stay time
$$r(z) = \sup\bigl\{t \in [0, 1] : \forall s \in [0, t],\ H(s, z) \in L\bigr\} \in [0, 1].$$
By closedness of $L$ and continuity of $H$, we have $H(s, z) \in L$ for all $s \in [0, r(z)]$. Since no connected subset of $L$ can meet both $L_\alpha$ and $R_\alpha$, the path $s \mapsto H(s, z)$ on $[0, r(z)]$ remains inside $M$ at constant $\pi$-level: $\pi(H(t, z)) = \pi(z)$ for all $t \in [0, r(z)]$. In particular, for $z \in M'$ we must have $r(z) < 1$ (otherwise $z$ and $c$ would lie on the same side of $L_\gamma$ for every $\gamma$), and for every $\varepsilon > 0$ there is $t \in (r(z), \min(1, r(z) + \varepsilon))$ with $H(t, z) \notin L$.

*Finding the critical club.* For $q \in [0, 1]$, set $D_q = \{z \in M' : r(z) \ge q\}$ and $C_q = \pi(D_q)$. Since $D_q = M' \cap \bigcap_{s \in [0, q]} \{z \in M : H(s, z) \in L\}$, each $D_q$ is closed in $M$, so $C_q$ is closed in $\omega_1$. Moreover $C_0$ is unbounded because $\alpha + 1 = \pi(x_\alpha) \in C_0$ for all $\alpha \ge \alpha_0$. Set $q^* = \sup\{q \in [0, 1] : C_q \text{ is unbounded}\}$. Choose $q_n\uparrow q^*$ with $C_{q_n}$ unbounded, allowing a constant
sequence if the supremum is attained. The countable intersection of these
closed unbounded sets is unbounded. Indeed, above any prescribed ordinal,
choose a strictly increasing sequence visiting each set infinitely often.
Its supremum lies in all of them.

For a level $\lambda$ in this intersection, the nested closed sets
$D_{q_n}\cap\pi^{-1}(\{\lambda\})$ in $M$ are nonempty. Choose a point
in each. Sequential compactness of $M$ gives a subsequential limit
belonging to all of them, so its stay time is at least $q^*$.
Thus $C_{q^*}$ is unbounded. Since stay times on $M'$ are strictly less
than $1$, this also gives $q^*<1$.

By definition of $q^*$, each $C_{\min(1, q^* + 1/(n+1))}$ is bounded above in $\omega_1$; taking a common upper bound $\beta^* < \omega_1$ ensures $r(z) \le q^*$ for all $z \in M'$ with $\pi(z) > \beta^*$.

Set $C_{\mathrm{club}} = C_{q^*} \cap (\beta^*, \omega_1)$, let $F_C$ be the set of limit points of $C_{\mathrm{club}}$ in $\omega_1$, and let $S_C = C_{\mathrm{club}} \setminus F_C$. Then $F_C$ is closed and unbounded in $\omega_1$, and $S_C$ is unbounded in $\omega_1$ (the least element of $C_{\mathrm{club}}$ above any $\gamma_0 < \omega_1$ lies in $S_C$).

*Separating escape points from isolated club points.* Put $K_F = \{z \in D_{q^*} : \pi(z) \in F_C\}$, $Y = \overline{K_F}$, and $P_F = \pi^{-1}(F_C) \subseteq M$. By continuity of $H(q^*, \cdot)$ and level preservation on $D_{q^*}$, we have $H(q^*, y) \in \overline{P_F}$ for every $y \in Y$. For each $\gamma \in S_C$, pick $w_\gamma \in D_{q^*}$ with $\pi(w_\gamma) = \gamma$, and put $p_\gamma = H(q^*, w_\gamma) \in M$; then $\pi(p_\gamma) = \gamma \notin F_C$, so $p_\gamma \notin \overline{P_F}$ because $\pi^{-1}(\omega_1 \setminus F_C)$ is open in $M$.

For each $n \in \mathbb{N}$, define $E_n = \overline{H([q^*, q^* + 1/(n+1)] \times Y)}$. For each $\gamma \in S_C$, regularity gives a closed neighbourhood $W$ of $p_\gamma$ disjoint from $\overline{P_F}$, and sequential compactness of $Y$ forces $H([q^*, q^* + 1/(n+1)] \times Y)$ to miss $W$ for some $n$, whence $p_\gamma \notin E_n$. Since $S_C$ is unbounded in $\omega_1$, there exists a fixed $N \in \mathbb{N}$ such that $\{\gamma \in S_C : p_\gamma \notin E_N\}$ is unbounded in $\omega_1$.

Set $A_{\mathrm{sep}} = E_N \setminus L$ and $B_{\mathrm{sep}} = \{p_\gamma : \gamma \in S_C,\ p_\gamma \notin E_N\}$. Since $E_N$ and $L$ are closed and $B_{\mathrm{sep}} \subseteq L$, we have $\overline{A_{\mathrm{sep}}} \cap B_{\mathrm{sep}} = \emptyset$ and $A_{\mathrm{sep}} \cap \overline{B_{\mathrm{sep}}} = \emptyset$. By complete normality, choose disjoint open sets $U \supseteq A_{\mathrm{sep}}$ and $V \supseteq B_{\mathrm{sep}}$.

*Deriving a contradiction via club tails.* For each $m \in \mathbb{N}$, set
$$G_m = \bigl\{z \in M : \exists t \in (q^*, \min(1, q^* + 1/(m+1))),\ H(t, z) \in U\bigr\}, \qquad W_m = \omega_1 \setminus \pi(D_{q^*} \setminus G_m).$$
Each $G_m$ is open in $M$, and since $\pi$ is a closed map, each $W_m$ is open in $\omega_1$. For every $k \in \mathbb{N}$ and every $l \in F_C$, any $z \in D_{q^*}$ with $\pi(z) = l$ satisfies $r(z) = q^*$ (as $l > \beta^*$), so $H(\cdot, z)$ escapes $L$ at some time $t \in (q^*, \min(1, q^* + 1/(N+k+1)))$; since $z \in K_F \subseteq Y$ and $t \le q^* + 1/(N+1)$, we obtain $H(t, z) \in E_N \setminus L = A_{\mathrm{sep}} \subseteq U$, hence $z \in G_{N+k}$. Thus $F_C \subseteq W_{N+k}$ for all $k \in \mathbb{N}$.

Because an open subset of $\omega_1$ containing a closed unbounded set contains a tail $(\beta, \omega_1)$, for each $k$ choose $\beta_k < \omega_1$ with $(\beta_k, \omega_1) \subseteq W_{N+k}$, and let $b < \omega_1$ bound all $\beta_k$. Pick $\gamma \in S_C$ with $\gamma > b$ and $p_\gamma \notin E_N$. Then $H(q^*, w_\gamma) = p_\gamma \in V$, so by continuity of $t \mapsto H(t, w_\gamma)$ there is $\delta > 0$ such that $H(t, w_\gamma) \in V$ whenever $|t - q^*| < \delta$. Choose $k$ with $1/(k+1) < \delta$. Since $\gamma > b \ge \beta_k$, we have $\gamma \in W_{N+k}$ and thus $w_\gamma \in G_{N+k}$, supplying $t \in (q^*, q^* + 1/(N+k+1)) \subseteq (q^*, q^* + \delta)$ with $H(t, w_\gamma) \in U$. Yet $H(t, w_\gamma) \in V$, contradicting $U \cap V = \emptyset$. $\blacksquare$
