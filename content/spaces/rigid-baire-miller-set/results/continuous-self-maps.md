---
name: Every continuous self-map is constant or the identity
order: 1
status: lean
axioms: [ch]
lean: TopologyByExample.RigidBaireMillerSet.continuous_eq_const_or_id
---
## Statement

Assume the [continuum hypothesis](../../../axioms/ch.md). Every continuous map $f \colon R \to R$ is constant or the
identity.

## Proof

Let $f \colon R \to R$ be continuous, and let $g \colon D \to K$ be its restriction to $D$. Choose
$\alpha < \omega_1$ with $g_\alpha = g$. We show that stage $\alpha$ has outcome (S), deduce that
outside a countable set every value of $f$ lies in a fixed countable set or is a fixed point, and
conclude with a connectedness argument.

*Step 1: at every $z \in R$, $g$ has limit $f(z)$.* Let $V$ be an open neighbourhood of $f(z)$ in
$K$. Then $f^{-1}(V \cap R)$ is open in $R$ and contains $z$, so it equals $U \cap R$ for some open
$U \subseteq K$ containing $z$, and $g(U \cap D) \subseteq V$ because $D \subseteq R$.

*Step 2: stage $\alpha$ has outcome (S).* The point $z_{\alpha, 0}$ lies in $R$, so by Step 1 the
map $g$ has a limit at $z_{\alpha, 0}$, and outcome (i) is impossible. Suppose outcome (ii)
occurred. Then by Step 1 the excluded point $b_\alpha$ equals $f(z_{\alpha, 0})$ and lies in $R$.
But $b_\alpha \notin D$; it lies in no $P_\beta$ with $\beta \le \alpha$; and for $\gamma > \alpha$
the points of $P_\gamma$ lie outside $\kappa(b_\alpha)$, which contains $b_\alpha$, because
$b_\alpha$ is an avoided point of stage $\alpha$. So $b_\alpha \notin R$, a contradiction. Hence
(S) holds: there is a countable set $Q_\alpha \subseteq K$ such that at every point $z \in K$
outside
$$F = D \cup \bigcup_{\beta < \alpha} J_\beta \cup \bigcup_{r \in Q_\alpha} \kappa(r)$$
the limit of $g$ lies in $D \cup Q_\alpha$ or equals $z$.

*Step 3: the countable sets.* Put $Q = D \cup Q_\alpha$, which is countable, and $E = R \cap F$.
The set $E$ is countable. Indeed, $R \cap D = D$ is countable. For $\beta < \alpha$, the points of
$P_\gamma$ for $\gamma > \beta$ lie outside $J_\beta$, so $R \cap J_\beta$ lies in $D$ together
with the countable sets $P_\gamma$, $\gamma \le \beta$, of which there are countably many; and
there are countably many $\beta < \alpha$. Finally $R$ meets every composant of $K$ in a countable
set (shown in the proof that [$R$ is biconnected](../biconnected.md)), and $Q_\alpha$ is
countable. For $z \in R \setminus E$, Steps 1 and 2 give $f(z) \in Q$ or $f(z) = z$.

*Step 4: conclusion.* Let $\Phi = \{z \in R : f(z) = z\}$ be the set of fixed points, which is closed
because $R$ is Hausdorff, and let $Z = R \setminus \Phi$. By Step 3,
$f(Z) \subseteq Q \cup f(E)$, so $f(Z)$ is countable. Write $d$ for the Euclidean metric. The space
$R$ is [biconnected](../biconnected.md), so it is connected, and every connected subset of $R$ with
at least two points is dense in $R$ (shown in the same proof). A countable connected metric space
$S$ has at most one point: for $s \in S$, the image of $S$ under $d(s, \cdot)$ is a countable
connected subset of $\mathbb{R}$ containing $0$, so it is $\{0\}$.

- *Case $\Phi = \emptyset$.* Then $f(R) = f(Z)$ is countable and connected, so it has at most one
  point, and $f$ is constant.
- *Case $Z = \emptyset$.* Then $f$ is the identity.
- *Case $\Phi \ne \emptyset$ and $Z \ne \emptyset$.* We show first that $f(Z) \subseteq \Phi$.
  Suppose $w \in f(Z) \setminus \Phi$, say $w = f(z_0)$ with $z_0 \in Z$. Since $\Phi$ is closed
  and nonempty, $\varepsilon = d(w, \Phi)$ is positive. The sets
  $\{x \in R : d(w, x) = r\}$ for $0 < r < \varepsilon / 2$ are pairwise disjoint and uncountably
  many, so one of them, for some $r$, misses the countable set $f(Z)$. Let
  $W = Z \cap f^{-1}(B(w, r))$. It is open, and it contains $z_0$. It misses $\Phi$, so
  $W \ne R$. It is closed: if $x \in \overline{W}$, then $d(w, f(x)) \le r$ by continuity; if $x$
  were in $\Phi$, then $d(w, x) = d(w, f(x)) \le r < \varepsilon$, which is impossible; so
  $x \in Z$, hence $f(x) \in f(Z)$ and $d(w, f(x)) \ne r$, so $d(w, f(x)) < r$ and $x \in W$. Thus
  $W$ is a nonempty proper subset of $R$ that is open and closed, contradicting connectedness.

  Hence $f(R) = f(\Phi) \cup f(Z) \subseteq \Phi$, and $\Phi = f(\Phi) \subseteq f(R)$, so
  $\Phi = f(R)$ is connected. If $\Phi$ has one point, then $f$ is constant. Otherwise $\Phi$ is a
  connected subset of $R$ with at least two points, so it is dense; being closed, it equals $R$,
  contradicting $Z \ne \emptyset$. $\blacksquare$

More generally, the argument of Step 4 shows: if $X$ is a connected metric space in which every
connected subset with at least two points is dense, and $f \colon X \to X$ is a continuous map
such that, for some countable sets $Q, E \subseteq X$, every $z \notin E$ satisfies $f(z) \in Q$ or
$f(z) = z$, then $f$ is constant or the identity.
