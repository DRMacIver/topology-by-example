---
value: true
status: lean
lean: TopologyByExample.SumOfEuclideanSpaces.stronglyLocallyHomogeneousSpace
---
## Proof

We first show that for every $n \ge 1$, the Euclidean space $\mathbb{R}^n$ (with the $\ell^\infty$ norm) is strongly locally homogeneous.

*Radial push on the closed unit ball.* Let $a \in \mathbb{R}^n$ with $\|a\| < 1$, and define $\varphi : \mathbb{R}^n \to \mathbb{R}^n$ by $\varphi(x) = x + \max(1 - \|x\|, 0) a$. Then $\varphi$ is continuous, $\varphi(0) = a$, and $\varphi(x) = x$ whenever $\|x\| \ge 1$. If $\varphi(x) = \varphi(y)$, then $\|x - y\| = |\max(1 - \|y\|, 0) - \max(1 - \|x\|, 0)| \, \|a\| \le \|x - y\| \, \|a\|$, which forces $x = y$ since $\|a\| < 1$. Moreover, $\varphi$ maps the closed unit ball $\overline{B}(0, 1)$ into itself; for any $y \in \overline{B}(0, 1)$, the continuous function $h(t) = t - \|y - (1 - t) a\|$ satisfies $h(0) \le 0 \le h(1)$, so by the intermediate value theorem there is $t \in [0, 1]$ with $\|y - (1 - t) a\| = t$, giving $x = y - (1 - t) a \in \overline{B}(0, 1)$ with $\varphi(x) = y$. Since $\overline{B}(0, 1)$ is compact Hausdorff, $\varphi$ restricts to a homeomorphism of $\overline{B}(0, 1)$ fixing the unit sphere, and pasting its inverse with the identity on $\{y : \|y\| \ge 1\}$ shows that $\varphi$ is a homeomorphism of $\mathbb{R}^n$.

*Strong local homogeneity of $\mathbb{R}^n$.* Given $x \in W$ with $W \subseteq \mathbb{R}^n$ open, choose $r > 0$ with $B(x, r) \subseteq W$. Conjugating the radial push by the affine homeomorphism $y \mapsto x + r y$ yields, for any $a \in B(x, r)$, a homeomorphism $f_a$ of $\mathbb{R}^n$ fixing $\mathbb{R}^n \setminus B(x, r)$ with $f_a(x) = a$. Then $f_b \circ f_a^{-1}$ fixes $\mathbb{R}^n \setminus B(x, r)$ and sends $a$ to $b$.

*Lifting to $\Sigma$.* Given a point in the $n$-th summand and an open neighbourhood $W$ of it in $\Sigma$, apply the above to $W \cap \mathbb{R}^n$ and extend each homeomorphism of $\mathbb{R}^n$ by the identity on all other summands. $\blacksquare$
