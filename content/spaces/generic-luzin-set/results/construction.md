---
name: Generic Luzin construction
status: lean
lean: TopologyByExample.GenericLuzinSpace.isLuzinSet
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md), the generic Luzin set $H$ is uncountable and meets every meagre subset of $\mathbb{R}$ in a countable set.

## Proof

We verify that the transfinite recursion defining $H$ can be carried out at every stage $\alpha < \omega_1$, and then deduce the Luzin property.

*Existence of the selection $\mathcal{U}_\alpha$.* At stage $\alpha < \omega_1$, the set $H_\alpha = D \cup \{x_\beta : \beta < \alpha\}$ is countable, so it has only countably many finite subsets. Enumerate all finite subsets of $H_\alpha$ as $(A_n)_{n \in \mathbb{N}}$ (with repetitions if needed). If every family $\mathcal{V}_{\alpha, n} = (V_{\alpha, n, k})_{k \in \mathbb{N}}$ is an $\omega$-cover of $H_\alpha$, choose $k(n) \in \mathbb{N}$ for each $n$ with $A_n \subseteq V_{\alpha, n, k(n)}$. Then $\mathcal{U}_\alpha = (V_{\alpha, n, k(n)})_{n \in \mathbb{N}}$ is an $\omega$-cover of $H_\alpha$. Otherwise $\mathcal{U}_\alpha$ is the constant sequence $\mathbb{R}$, which is again an $\omega$-cover of $H_\alpha$.

*Existence of the point $x_\alpha$.* Assume inductively that for every $\beta < \alpha$, the family $\mathcal{U}_\beta$ is an $\omega$-cover of $H_\gamma \cup \{x_\gamma\}$ for all $\gamma$ with $\beta \le \gamma < \alpha$. Then $\mathcal{U}_\beta$ is an $\omega$-cover of $H_\alpha$: any finite subset of $H_\alpha$ is contained in $H_\gamma \cup \{x_\gamma\}$ for some $\gamma$ with $\beta \le \gamma < \alpha$ (and $\mathcal{U}_\alpha$ is an $\omega$-cover of $H_\alpha$ by the step above). For each $\beta \le \alpha$ and each finite subset $A \subseteq H_\alpha$, set
$$W_{\beta, A} = \bigcup \{U \in \mathcal{U}_\beta : A \subseteq U\}.$$
Each $W_{\beta, A}$ is open in $\mathbb{R}$ and contains $H_\alpha$, because for every $y \in H_\alpha$, applying the $\omega$-cover property of $\mathcal{U}_\beta$ to $A \cup \{y\}$ yields a member of $\mathcal{U}_\beta$ containing both $A$ and $y$. Since $D = \mathbb{Q} \subseteq H_\alpha$ is dense in $\mathbb{R}$, every $W_{\beta, A}$ is open and dense in $\mathbb{R}$.

There are only countably many pairs $(\beta, A)$ with $\beta \le \alpha$ and $A \subseteq H_\alpha$ finite. Meanwhile, $M_\alpha = H_\alpha \cup \bigcup_{\beta \le \alpha} F_\beta$ is a countable union of singletons and closed nowhere-dense subsets of $\mathbb{R}$, hence meagre in $\mathbb{R}$. By the Baire category theorem for $\mathbb{R}$, the intersection $\bigl(\bigcap_{\beta, A} W_{\beta, A}\bigr) \setminus M_\alpha$ is nonempty. Choosing $x_\alpha$ in this intersection ensures that $x_\alpha \notin H_\alpha$, that $x_\alpha \notin F_\beta$ for all $\beta \le \alpha$, and that for every $\beta \le \alpha$ and every finite $A \subseteq H_\alpha$ there is $U \in \mathcal{U}_\beta$ containing $A \cup \{x_\alpha\}$; thus every $\mathcal{U}_\beta$ ($\beta \le \alpha$) remains an $\omega$-cover of $H_\alpha \cup \{x_\alpha\}$.

*The Luzin property.* Because $x_\alpha \notin H_\alpha$ for every $\alpha < \omega_1$, the points $x_\alpha$ are pairwise distinct, so $H$ is uncountable. For every closed nowhere-dense set $F_\beta \subseteq \mathbb{R}$, we have $x_\alpha \notin F_\beta$ whenever $\alpha \ge \beta$, so $H \cap F_\beta \subseteq H_\beta$ is countable. Since every meagre subset of $\mathbb{R}$ is contained in a countable union of closed nowhere-dense subsets of $\mathbb{R}$, $H$ meets every meagre subset of $\mathbb{R}$ in a countable set. $\blacksquare$
