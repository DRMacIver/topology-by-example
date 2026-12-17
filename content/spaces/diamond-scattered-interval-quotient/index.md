---
name: Diamond scattered interval single-fibre quotient
aliases: []
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond
  module: TopologyByExample.Spaces.DiamondScatteredInterval
forms:
  subject: the diamond scattered interval single-fibre quotient
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Since the diamond principle implies the continuum hypothesis, fix a bijection $r : \omega_1 \to [0, 1]$ enumerating the closed unit interval. Define the base set
$$
X = \{(\alpha, \xi, n) \in \omega_1 \times \omega_1 \times \mathbb{N} : \xi \le \alpha\}
$$
with projection $\pi : X \to [0, 1]$ given by $\pi(\alpha, \xi, n) = r(\xi)$. For each $\alpha < \omega_1$, write $X_{<\alpha} = \{(\beta, \xi, n) \in X : \beta < \alpha\}$ and $L_\alpha = \{(\alpha, \xi, n) \in X : \xi \le \alpha,\ n \in \mathbb{N}\}$. Since $|X| = \aleph_1$ and every $X_{<\alpha}$ is countable, the diamond principle provides a sequence $(A_\gamma)_{\gamma < \omega_1}$ with $A_\gamma \subseteq X_{<\gamma}$ such that for every $S \subseteq X$ the set $\{\gamma < \omega_1 : A_\gamma = S \cap X_{<\gamma}\}$ is stationary in $\omega_1$.

Construct basic neighbourhoods $N(p, k) \subseteq X_{<\alpha} \cup \{p\}$ for $p \in L_\alpha$ and $k \in \mathbb{N}$ by transfinite recursion on $\alpha < \omega_1$. For $\alpha = 0$, set $N(p, k) = \{p\}$. For $\alpha > 0$, given the locally compact, Hausdorff, zero-dimensional topology on $X_{<\alpha}$ with compact clopen basic neighbourhoods $N(q, m)$ ($q \in X_{<\alpha}$, $m \in \mathbb{N}$), enumerate $X_{<\alpha}$ as $(w_r)_{r \in \mathbb{N}}$ and form the compact clopen exhaustion $C_m = \bigcup_{r < m} N(w_r, 0)$. For each $\gamma \le \alpha$, let $F_\gamma^{(\alpha)}$ be the closure of $A_\gamma$ in $X_{<\alpha}$; say that $F_\gamma^{(\alpha)}$ is *non-compact near $t \in [0, 1]$ in $X_{<\alpha}$* if for every finite union $C$ of basic sets $N(w, 0)$ ($w \in X_{<\alpha}$) and every $k \in \mathbb{N}$ there is $a \in F_\gamma^{(\alpha)} \setminus C$ with $|\pi(a) - t| < \frac{1}{k + 1}$. Enumerate $L_\alpha$ as $(z_i)_{i \in \mathbb{N}}$ and $\{\gamma : \gamma \le \alpha\}$ as $(\gamma_q)_{q \in \mathbb{N}}$. Proceeding by recursion over pairs $(i, j) \in \mathbb{N}^2$ (ordered by a pairing bijection), whenever $F_{\gamma_{j_1}}^{(\alpha)}$ (where $j$ decodes to $(j_1, j_2)$) is non-compact near $\pi(z_i)$ in $X_{<\alpha}$, choose a basic neighbourhood $U_{i, j} = N(a_{i, j}, k_{i, j}) \subseteq X_{<\alpha}$ of a point $a_{i, j} \in F_{\gamma_{j_1}}^{(\alpha)}$ lying outside the current exhaustion stage $C_{b}$ and inside $\pi^{-1}\bigl((\pi(z_i) - \frac{1}{j + 1}, \pi(z_i) + \frac{1}{j + 1})\bigr)$, then advance the exhaustion bound past $U_{i, j}$ and the step index; otherwise set $U_{i, j} = \emptyset$. Define
$$
N(z_i, k) = \{z_i\} \cup \bigcup_{j \ge k} U_{i, j} \qquad (k \in \mathbb{N}).
$$
Give $X$ the topology in which $U \subseteq X$ is open if and only if every $p \in U$ satisfies $N(p, k) \subseteq U$ for some $k \in \mathbb{N}$. Then $X$ is locally compact, Hausdorff, zero-dimensional, and scattered, $\pi : X \to [0, 1]$ is continuous, every countable closed subset of $X$ is compact, every closed subset $F \subseteq X$ agrees with $\pi^{-1}(K)$ outside $X_{<\alpha}$ for some closed $K \subseteq [0, 1]$ and some $\alpha < \omega_1$, $X$ is perfectly normal, and the closed fibres $A = \pi^{-1}(\{0\})$ and $B = \pi^{-1}(\{1\})$ cannot be separated by any clopen subset of $X$.

The **diamond scattered interval single-fibre quotient** is the quotient space $Y = X / A$ obtained by identifying the closed fibre $A = \pi^{-1}(\{0\})$ to a single point $p_0$, with quotient map $q : X \to Y$.

## Description

The diamond scattered interval single-fibre quotient is [Hausdorff](t2.md), [perfectly normal](perfectly-normal.md), [totally separated](totally-separated.md), and [scattered](scattered.md), while it is [not zero-dimensional](zero-dimensional.md). Being perfectly normal and Hausdorff, it is completely normal, normal, completely regular, regular, Urysohn, functionally Hausdorff, T₁, T₀, and countably metacompact. Being scattered and T₁, it is totally disconnected and totally path disconnected; being nontrivial and totally disconnected, it is not connected, path connected, injectively path connected, biconnected, strongly connected, or possessing a dispersion point. Because it is scattered and not zero-dimensional, it is neither discrete nor metrizable (hence not completely metrizable), and being totally disconnected and not discrete, it is not locally connected, locally path connected, or locally injectively path connected.
