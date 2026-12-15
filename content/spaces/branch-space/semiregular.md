---
value: true
status: lean
lean: instance
---
Every node $t$ is isolated, and $\{t\}$ is regular open: no other node lies in $\overline{\{t\}}$, and an open set containing an ordinal contains infinitely many nodes, so it does not lie in $\overline{\{t\}}$. It remains to treat an ordinal $a$ and an open set $W \ni a$. We find an open set $V$ with $a \in V$ and $\operatorname{int} \overline{V} \subseteq W$.

The ordinals $b \le a$ lie in $W$, and for each of them there is $m(b)$ with $b_k(b) \in W$ for all $k \ge m(b)$. List the countably many ordinals $b \le a$ without repetition as $\beta_0, \beta_1, \dots$ (a finite list if $a$ is finite). For $i \ne j$ let $s_{ij}$ be the first place at which $c(\beta_i)$ and $c(\beta_j)$ differ. Choose thresholds
$$e(\beta_i) = \max\Bigl(m(\beta_i),\ 2 + \max_{j < i} s_{ij}\Bigr)$$
(the inner maximum being $0$ when $i = 0$),
let $N = \{b_k(\beta) : \beta \le a,\ k \ge e(\beta)\}$, and put $V = \{\beta : \beta \le a\} \cup N$. Then $V$ is open and $a \in V \subseteq W$.

For $z \in \{0,1\}^{\mathbb{N}}$ write $z|_k$ for the string of its first $k$ places, so that $b_k(a) = c(a)|_k$.

*Tail lemma: if $z \in \{0,1\}^{\mathbb{N}}$ and some $k_0$ has $z|_k \in N$ for every $k \ge k_0$, then $z = c(\beta)$ for some $\beta \le a$.* For each $k \ge k_0$ choose $\beta(k) \le a$ with $e(\beta(k)) \le k$ and $z|_k = b_k(\beta(k))$. Then $c(\beta(k))$ and $c(\beta(k+1))$ both agree with $z$ in the first $k$ places. Suppose $\beta(k) = \beta_i$ and $\beta(k+1) = \beta_j$ with $i \ne j$; then $s_{ij} \ge k$. If $j < i$ this gives $e(\beta_i) \ge k + 2$, contradicting $e(\beta_i) \le k$; if $i < j$ it gives $e(\beta_j) \ge k + 2$, contradicting $e(\beta_j) \le k + 1$. So $\beta(k) = \beta$ is the same ordinal for all $k \ge k_0$, and $z$ agrees with $c(\beta)$ in the first $k$ places for every $k$, that is, $z = c(\beta)$.

*$\operatorname{int} \overline{V} \subseteq V$.* A node in $\overline{V}$ lies in $V$. Let $\gamma$ be an ordinal in the interior of $\overline{V}$. That interior is an open set containing $\gamma$, so it contains $b_k(\gamma)$ for all large $k$, and these nodes lie in $\overline{V}$, hence in $N$. By the tail lemma $c(\gamma) = c(\beta)$ for some $\beta \le a$, so $\gamma = \beta \le a$ since $c$ is injective, and $\gamma \in V$.

Hence $\operatorname{int} \overline{V} \subseteq V \subseteq W$, and the space is semiregular by the equivalent form on the [property page](../../properties/semiregular.md). $\blacksquare$
