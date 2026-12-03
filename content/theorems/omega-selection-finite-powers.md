---
name: Omega selection and Rothberger finite powers
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.rothberger_finite_power_of_sOne_omega_omega
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
---
## Statement

If a space $X$ satisfies [$S_1(\Omega, \Omega)$](selection-principles.md), then every finite power $X^n$ ($n \in \mathbb{N}$, including $X^0$) is [Rothberger](selection-principles.md).

## Proof

If $X$ is empty, then $X^0$ is a one-point space and $X^n$ ($n \ge 1$) is empty; both are [Rothberger](countable-rothberger.md). Assume now that $X$ is nonempty. We prove two claims.

*Claim 1: Every space $Y$ satisfying $S_1(\Omega, \Omega)$ is Rothberger.* Let $(\mathcal{U}_k)_{k \in \mathbb{N}}$ be a sequence of open covers of $Y$. If $Y$ is empty, any choice (or none) covers $Y$; assume $Y$ is nonempty, so each $\mathcal{U}_k$ is nonempty. Partition $\mathbb{N}$ into pairwise disjoint infinite subsets $(J_m)_{m \in \mathbb{N}}$. For each $m \in \mathbb{N}$, let $\mathcal{V}_m$ be the family of all finite unions of the form $U_{k_1} \cup \dots \cup U_{k_r}$, where $k_1, \dots, k_r$ are pairwise distinct indices in $J_m$ and $U_{k_s} \in \mathcal{U}_{k_s}$ for each $s$. Every finite subset $F \subseteq Y$ is contained in some member of $\mathcal{V}_m$: injectively assign the points of $F$ to indices in $J_m$ and pick a cover member containing each assigned point.

If for some $m$ there is a member $V = U_{k_1} \cup \dots \cup U_{k_r} \in \mathcal{V}_m$ equal to $Y$, then choosing $U_{k_s} \in \mathcal{U}_{k_s}$ for $1 \le s \le r$ and an arbitrary member of $\mathcal{U}_k$ for all other $k \in \mathbb{N}$ yields a Rothberger selection. Otherwise $Y \notin \mathcal{V}_m$ for every $m$, so each $\mathcal{V}_m$ is an open $\omega$-cover of $Y$. Applying $S_1(\Omega, \Omega)$ selects $V_m \in \mathcal{V}_m$ ($m \in \mathbb{N}$) whose union covers $Y$. Writing each $V_m$ as a finite union of choices from distinct indices in $J_m$ and choosing arbitrarily at all unused indices gives a selection $W_k \in \mathcal{U}_k$ ($k \in \mathbb{N}$) covering $Y$, because the blocks $J_m$ are pairwise disjoint.

*Claim 2: For every $n \ge 1$, $X^n$ satisfies $S_1(\Omega, \Omega)$.* Let $\mathcal{U}$ be an open $\omega$-cover of $X^n$, and let
$$\mathcal{V}(\mathcal{U}) = \{V \subseteq X : V \text{ is open and } V^n \subseteq U \text{ for some } U \in \mathcal{U}\}.$$
We verify that $\mathcal{V}(\mathcal{U})$ is an open $\omega$-cover of $X$. No member $V \in \mathcal{V}(\mathcal{U})$ can equal $X$, because $V^n \subseteq U \subsetneq X^n$. Given a finite subset $F \subseteq X$, the finite power $F^n \subseteq X^n$ is finite, so some $U \in \mathcal{U}$ contains $F^n$. If $F = \emptyset$, then $V = \emptyset \in \mathcal{V}(\mathcal{U})$ contains $F$.

If $F \ne \emptyset$, then for each tuple $p = (p_1, \dots, p_n) \in F^n$, choose open neighbourhoods $W_{p, 1}, \dots, W_{p, n}$ of $p_1, \dots, p_n$ with $W_{p, 1} \times \dots \times W_{p, n} \subseteq U$. For each $x \in F$, put
$$V_x = \bigcap \{W_{p, k} : p \in F^n,\ 1 \le k \le n,\ p_k = x\},$$
which is a finite intersection of open neighbourhoods of $x$, hence an open neighbourhood of $x$. Set $V = \bigcup_{x \in F} V_x$. Then $F \subseteq V$, and for any $(z_1, \dots, z_n) \in V^n$ we can pick $p_k \in F$ with $z_k \in V_{p_k}$ for each $k$; setting $p = (p_1, \dots, p_n) \in F^n$ gives $z_k \in W_{p, k}$ for every $k$, so $(z_1, \dots, z_n) \in W_{p, 1} \times \dots \times W_{p, n} \subseteq U$. Thus $V^n \subseteq U$, so $V \in \mathcal{V}(\mathcal{U})$.

Now let $(\mathcal{U}_j)_{j \in \mathbb{N}}$ be a sequence of open $\omega$-covers of $X^n$. Applying $S_1(\Omega, \Omega)$ in $X$ to the sequence $(\mathcal{V}(\mathcal{U}_j))_{j \in \mathbb{N}}$ produces open sets $V_j \in \mathcal{V}(\mathcal{U}_j)$ such that $\{V_j : j \in \mathbb{N}\}$ is an $\omega$-cover of $X$. For each $j$, pick $U_j \in \mathcal{U}_j$ with $V_j^n \subseteq U_j$. Given any finite subset $A \subseteq X^n$, let $F \subseteq X$ be the finite set of all coordinates appearing in elements of $A$; some $V_j$ contains $F$, so $A \subseteq F^n \subseteq V_j^n \subseteq U_j$. Since each $U_j$ is a proper subset of $X^n$, $\{U_j : j \in \mathbb{N}\}$ is an $\omega$-cover of $X^n$.

Combining Claim 2 with Claim 1 shows that $X^n$ is Rothberger for every $n \ge 1$, while $X^0$ is a one-point space and is therefore [Rothberger](countable-rothberger.md). $\blacksquare$
