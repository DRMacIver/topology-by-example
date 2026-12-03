---
name: Countable compact clopen neighbourhood bases
status: lean
lean: TopologyByExample.TodorcevicStrongS.compact_clopen_basis
order: 3
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

Under [$\mathfrak{b} = \aleph_1$](../../../axioms/bounding-number-aleph-one.md), for each $\beta < \omega_1$ the sets $B(\beta, n)$ ($n \in \mathbb{N}$) form a neighbourhood base at $\beta$ for the topology of $X$, and every $B(\beta, n)$ is countable, compact, and clopen.

## Proof

*Convergence of the meeting sets.* Fix $\beta < \omega_1$ and $n \in \mathbb{N}$. If $\alpha \in H_\beta$ satisfies $f_\alpha \notin \operatorname{cyl}(f_\beta, n)$, then $\Delta(f_\alpha, f_\beta) < n$, so the definition of $H_\beta$ yields
$$q_\beta(\alpha) \le f_\beta(\Delta(f_\alpha, f_\beta)) \le \max_{k < n} f_\beta(k).$$
Since $q_\beta$ is [injective on $[0, \beta)$](ordinal-codes.md), only finitely many $\alpha \in H_\beta$ lie outside $\operatorname{cyl}(f_\beta, n)$. Hence the distinct points $f_\alpha$ ($\alpha \in H_\beta$) converge cofinitely to $f_\beta$ in $\mathbb{N}^{\mathbb{N}}$, and for every subset $S \subseteq H_\beta$ the set $\{f_\beta\} \cup \{f_\alpha : \alpha \in S\}$ is compact and therefore closed in $\mathbb{N}^{\mathbb{N}}$.

*Isolating cylinders and the uniquely closest condition.* For each $\alpha \in H_\beta$, the set $K_{\beta, \alpha} = \{f_\beta\} \cup \{f_\delta : \delta \in H_\beta \setminus \{\alpha\}\}$ is closed in $\mathbb{N}^{\mathbb{N}}$ and does not contain $f_\alpha$ (as $f$ is injective). Let $d(\beta, \alpha) \in \mathbb{N}$ be the least depth for which the cylinder $P_{\beta, \alpha} = \operatorname{cyl}(f_\alpha, d(\beta, \alpha))$ is disjoint from $K_{\beta, \alpha}$.

We verify that $g \in P_{\beta, \alpha}$ if and only if $f_\alpha$ is uniquely closest to $g$ in $\{f_\delta : \delta \in H_\beta \cup \{\beta\}\}$. If $g = f_\alpha$, both hold. For $g \ne f_\alpha$: if $g \in P_{\beta, \alpha}$, then $\Delta(g, f_\alpha) \ge d(\beta, \alpha) > \Delta(f_\alpha, h)$ for every $h \in K_{\beta, \alpha}$, so $g$ agrees with $f_\alpha$ past $\Delta(f_\alpha, h)$ and hence $\Delta(g, h) = \Delta(f_\alpha, h) < \Delta(g, f_\alpha)$. Conversely, if $\Delta(g, f_\alpha) < d(\beta, \alpha)$, then by minimality of $d(\beta, \alpha)$ some $h \in K_{\beta, \alpha}$ agrees with $f_\alpha$ (and hence with $g$) up to $\Delta(g, f_\alpha)$, giving $\Delta(g, h) \ge \Delta(g, f_\alpha)$. Therefore the clopen cylinders $P_{\beta, \alpha}$ ($\alpha \in H_\beta$) are pairwise disjoint and the defining recursion reads
$$C_\beta = \{\beta\} \cup \bigcup_{\alpha \in H_\beta} \bigl(C_\alpha \cap f^{-1}(P_{\beta, \alpha})\bigr).$$

*Neighbourhood base and Hausdorffness.* Transfinite induction on $\beta$ gives $C_\beta \subseteq [0, \beta]$, so every $C_\beta$ and $B(\beta, n) \subseteq C_\beta$ is countable. We show by transfinite induction on $\beta$ that every $\gamma \in C_\beta$ admits $m \in \mathbb{N}$ with $B(\gamma, m) \subseteq C_\beta$. If $\gamma = \beta$, then $B(\beta, 0) = C_\beta$ works. Otherwise $\gamma \in C_\alpha \cap f^{-1}(P_{\beta, \alpha})$ for some $\alpha \in H_\beta$; the induction hypothesis supplies $m_0$ with $B(\gamma, m_0) \subseteq C_\alpha$, and putting $m = \max(m_0, d(\beta, \alpha))$ ensures that every $\eta \in B(\gamma, m)$ lies in $C_\alpha$ and satisfies $f_\eta \mathbin{\upharpoonright} d(\beta, \alpha) = f_\gamma \mathbin{\upharpoonright} d(\beta, \alpha) = f_\alpha \mathbin{\upharpoonright} d(\beta, \alpha)$, so $f_\eta \in P_{\beta, \alpha}$ and $\eta \in C_\beta$.

Consequently, if $\gamma \in B(\beta, n)$, then $B(\gamma, \max(m, n)) \subseteq B(\beta, n)$. Since $B(\gamma, m_1) \cap B(\gamma, m_2) = B(\gamma, \max(m_1, m_2))$, the sets $B(\beta, n)$ form a base for a topology on $\omega_1$, with $\{B(\beta, n) : n \in \mathbb{N}\}$ a neighbourhood base at each $\beta$. In this topology, $f : X \to \mathbb{N}^{\mathbb{N}}$ is continuous (as $f(B(\beta, n)) \subseteq \operatorname{cyl}(f_\beta, n)$) and injective; because $\mathbb{N}^{\mathbb{N}}$ is Hausdorff, $X$ is Hausdorff.

*Compactness and clopenness.* We prove by transfinite induction on $\beta$ that $C_\beta$ is compact. Let $\mathcal{U}$ be an open cover of $C_\beta$, choose $U_0 \in \mathcal{U}$ containing $\beta$, and pick $n \in \mathbb{N}$ with $B(\beta, n) \subseteq U_0$. By cofinite convergence of $H_\beta$, all but finitely many $\alpha \in H_\beta$ satisfy $f_\alpha \in \operatorname{cyl}(f_\beta, n)$. For every such $\alpha$, $\Delta(f_\alpha, f_\beta) \ge n$; since $f_\beta \notin P_{\beta, \alpha}$, we have $d(\beta, \alpha) > \Delta(f_\alpha, f_\beta) \ge n$, whence $P_{\beta, \alpha} \subseteq \operatorname{cyl}(f_\beta, n)$ and therefore $C_\alpha \cap f^{-1}(P_{\beta, \alpha}) \subseteq B(\beta, n) \subseteq U_0$.

For each of the finitely many remaining $\alpha \in H_\beta$, $P_{\beta, \alpha}$ is closed in $\mathbb{N}^{\mathbb{N}}$, so $C_\alpha \cap f^{-1}(P_{\beta, \alpha})$ is a closed subset of the compact set $C_\alpha$ (by the induction hypothesis) and thus compact, admitting a finite subcover from $\mathcal{U}$. Together with $U_0$, these form a finite subcover of $C_\beta$. Finally, $B(\beta, n) = C_\beta \cap f^{-1}(\operatorname{cyl}(f_\beta, n))$ is a closed subset of the compact set $C_\beta$, hence compact; since $X$ is Hausdorff, $B(\beta, n)$ is closed as well as open, i.e. clopen. $\blacksquare$
