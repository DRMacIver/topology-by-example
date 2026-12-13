---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_coherentSpace
---
## Proof

In the Alexandrov upper-set topology on $X$, every principal upper set $\uparrow u$ is open (hence saturated) and compact (any open set containing $u$ already contains $\uparrow u$). Take $x = (0, 0)$ and $y = (1, -1)$; we show that $K = \uparrow x \cap \uparrow y$ is not compact. Consider the open cover $\{\uparrow w : w \in K\}$ of $K$, and suppose for a contradiction that finitely many sets $\uparrow w_1, \dots, \uparrow w_k$ cover $K$. Let $N = \max(1, n_1, \dots, n_k) + 1$, where $w_i = (n_i, r_i)$, and set $z = (N, -1 + c(N - 1))$. Direct calculation using $c(k) = -(k - 1) - \frac{(k - 1)(k - 2)}{2}\sqrt{2}$ gives $x \le z$ and $y \le z$, so $z \in K$. Hence $w_i \le z$ for some $i$. Since $n_i < N$, we have $r_i + c(N - n_i) \le -1 + c(N - 1)$. If $n_i = 1$, then $x \le w_i$ yields $r_i \ge c(1) = 0$, contradicting $r_i + c(N - 1) \le -1 + c(N - 1)$. If $n_i > 1$, then $y \le w_i$ yields $r_i \ge -1 + c(n_i - 1)$, whence $c(n_i - 1) + c(N - n_i) \le c(N - 1)$, contradicting the strict subadditivity $c(i + j) < c(i) + c(j)$ for $i, j > 0$. Thus $K$ is not compact, so $X$ is not coherent. $\blacksquare$
