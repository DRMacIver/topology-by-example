---
value: false
status: lean
lean: TopologyByExample.SigmaPseudoArc.not_locallyCompactSpace
---
Suppose for contradiction that $\Sigma(\mathbb{R}, P)$ is locally compact. Then the constant basepoint $e_{\mathrm{const}}$ has a compact neighbourhood $K$, which contains a basic open neighbourhood $U = \{x \in \Sigma(\mathbb{R}, P) : \forall r \in F,\, x(r) \in W_r\}$ determined by a finite set $F \subseteq \mathbb{R}$ and open neighbourhoods $W_r \subseteq P$ of $e$. Since $P$ has at least two points, choose $m \in P$ with $m \ne e$, and define $z \in P^{\mathbb{R}}$ by $z(r) = e$ for $r \in F$ and $z(r) = m$ for $r \notin F$. Every finite truncation of $z$ lies in $U \subseteq K$, so $z$ lies in the closure of $K$ in $P^{\mathbb{R}}$. Because $P^{\mathbb{R}}$ is Hausdorff and $K$ is compact, $K$ is closed in $P^{\mathbb{R}}$, forcing $z \in K \subseteq \Sigma(\mathbb{R}, P)$. Yet $\operatorname{supp}(z) = \mathbb{R} \setminus F$ is uncountable, a contradiction. $\blacksquare$
