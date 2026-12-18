---
value: false
status: lean
lean: TopologyByExample.AsymmetricBaireMillerSet.not_homogeneousSpace
lean_proof: TopologyByExample.AsymmetricBaireMillerSet.not_homogeneousSpace required_pos_ch
---
## Proof

We show that no homeomorphism of $M$ onto itself carries $s_0$ to $s_1$. Both points lie in
$D \subseteq M$, so $M$ is not homogeneous.

Suppose that $h \colon M \to M$ is a homeomorphism with $h(s_0) = s_1$. Its restriction to $D$ is a
map $D \to K$, equal to $g_\alpha$ for some $\alpha < \omega_1$.

*At every $z \in M$, the map $g_\alpha$ has limit $h(z)$.* Let $V$ be a neighbourhood of $h(z)$ in
$K$. Then $V \cap M$ is a neighbourhood of $h(z)$ in $M$, so by continuity of $h$ there is a
neighbourhood $U$ of $z$ in $K$ with $h(U \cap M) \subseteq V$. Since $D \subseteq M$, this gives
$g_\alpha(U \cap D) \subseteq V$. As limits along $D$ are unique, $h(z)$ is the only limit of
$g_\alpha$ at $z$.

The points $z_{\alpha, n}$ lie in $P_\alpha \subseteq M$. We go through the four alternatives of
condition 6 at stage $\alpha$.

- *(i).* The map $g_\alpha$ has a limit at $z_{\alpha, 0} \in M$, so (i) fails.
- *(ii).* Here $b_\alpha$ is the limit of $g_\alpha$ at $z_{\alpha, 0}$, which is
  $h(z_{\alpha, 0}) \in M$. But $b_\alpha \notin M$. It is not in $D$, and it is not a point of a
  stage $\beta \le \alpha$, by condition 5. It is not a point of a stage $\gamma > \alpha$ either:
  by condition 4 such points lie outside the composant of the avoided point $b_\alpha$ of stage
  $\alpha$, and $b_\alpha \in \kappa(b_\alpha)$. So (ii) fails.
- *(iii).* Here $z_{\alpha, 0} \ne z_{\alpha, 1}$, and the limits $h(z_{\alpha, 0})$ and
  $h(z_{\alpha, 1})$ of $g_\alpha$ at these points are equal, which contradicts the injectivity of
  $h$.
- *(iv).* Here each $z_{\alpha, n}$ lies in the open square of side $2/(n + 1)$ centred at $s_0$, so
  $z_{\alpha, n} \to s_0$ in $M$, and $h(z_{\alpha, n}) = z_{\alpha, n}$ for every $n$. By continuity
  of $h$, $z_{\alpha, n} = h(z_{\alpha, n}) \to h(s_0) = s_1$. Limits of sequences in the Hausdorff
  space $M$ are unique, so $s_0 = s_1$, a contradiction.

Every alternative fails, which contradicts condition 6. $\blacksquare$
