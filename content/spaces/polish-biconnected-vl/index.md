---
name: Polish biconnected space without a dispersion point (V = L)
aliases: []
construction: base
requires: [vidnyanszky-coanalytic-induction]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.PolishBiconnectedVL.Space.nonempty required_pos_vidnyanszky_2d_coanalytic_2d_induction
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.PolishBiconnectedVL.Space.nontrivial required_pos_vidnyanszky_2d_coanalytic_2d_induction
lean:
  type: TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction
  module: TopologyByExample.Spaces.PolishBiconnectedVL
forms:
  subject: the Polish biconnected space without a dispersion point under V = L
references:
  - {source: rodrigues-2026-polish-biconnected-vl, locator: "Theorem 1", note: "constructs this Polish biconnected space without a dispersion point under V = L"}
  - {source: vidnyanszky-2014, locator: "Theorem 1.3", note: "coanalytic transfinite induction principle used to obtain the analytic carrier"}
  - {source: lipham-2016-dissertation, locator: "Section 2.2, Question 1", note: "asks whether a Polish biconnected space without a dispersion point exists"}
  - {source: miller-1937-biconnected, locator: "Theorem 8, p. 128", note: "separating-graph idea for biconnectedness"}
  - {source: dijkstra-lipham-2021, locator: "Section 5.1", note: "totally disconnected jump-strip construction"}
---
## Definition

Assume [Vidnyánszky's coanalytic induction principle](../../axioms/vidnyanszky-coanalytic-induction.md) (which holds in Gödel's constructible universe $V = L$). The space $X$ is constructed in four stages.

*Stage 1: the odometer suspension and marked core.* Let $C = \{0, 1\}^{\mathbb{N}}$ be the Cantor space equipped with the $2$-adic odometer $T : C \to C$, and let $K$ be the suspension of $(C, T)$, obtained from $C \times [0, 1]$ by identifying $(x, 1)$ with $(T(x), 0)$ for every $x \in C$. Then $K$ is a compact metrizable space whose path components (the *leaves* of $K$) are dense in $K$, and every connected subset of $K$ meeting two distinct leaves is dense in $K$. Fix a countable dense set $D = \{d_n : n \in \mathbb{N}\} \subseteq K$ whose points lie at dyadic rational heights in $(0, 1)$ and on pairwise distinct leaves of $K$, with a dense subset at every dyadic height. An *admissible pair* in $K$ is the union of two disjoint continuous graphs $g_0 < g_1 : U \to (0, 1)$ over a basic clopen cylinder $U \subseteq C$ such that $D$ is dense in each graph and every unmarked point on either graph has irrational height; every dense connected subset of $K$ meets every admissible pair.

*Stage 2: an analytic carrier $M_0 \subseteq K$.* Each binary colouring $c : \mathbb{N} \to \{0, 1\}$ and finite set $F \subseteq \mathbb{N}$ can be paired with an admissible pair $J$ whose points in $D$ are monochromatic for $c$, while encoding the pair $(c, J)$ into the irrational heights of unmarked points of $J$ so that each unmarked point determines only countably many possible stage codes. Applying [Vidnyánszky's coanalytic induction principle](../../axioms/vidnyanszky-coanalytic-induction.md) yields an analytic set $M_0 \subseteq K$ containing all dyadic horizontal circles $C \times \mathcal{D}$ such that:

1. for every finite $F \subseteq \mathbb{N}$ and every colouring $c : \mathbb{N} \to \{0, 1\}$ taking both values outside $F$, the closures of $\{d_m : m \notin F,\, c(m) = 0\}$ and $\{d_n : n \notin F,\, c(n) = 1\}$ meet at a point of $M_0 \setminus \{d_i : i \in F\}$;
2. for every colouring $c : \mathbb{N} \to \{0, 1\}$, there is an admissible pair $J$ such that $J \cap M_0 = J \cap D$ and $c$ is constant on $\{r \in \mathbb{N} : d_r \in J\}$.

*Stage 3: the jump strip and Polish test family.* Construct a totally disconnected Polish jump strip $Z \subseteq C \times \mathbb{R}$ with continuous projection $\operatorname{proj}_Z : Z \to C$ and a countable closed discrete set $P^* = \{e_m : m \in \mathbb{N}\} \subseteq Z$ projecting bijectively onto a countable dense set $B_0 \subseteq C$, such that deleting any finite set $E \subseteq Z$ leaves every continuous $2$-colouring of $Z \setminus E$ detected on the surviving points of $P^* \setminus E$, and every non-constant $2$-colouring of $B_0$ with a two-colour limit point in $C \setminus B_0$ is obstructed by some Cantor homeomorphism of $Z$. Using the analyticity of $M_0$ and countable dense homogeneity of $C$, parametrize a zero-dimensional Polish index space $\Lambda = \mathbb{N}^{\mathbb{N}} \times \mathbb{N}$ with a jointly continuous family of embeddings $h_\lambda : C \hookrightarrow M_0$ and continuous label maps $\ell_\lambda : \mathbb{N} \to \mathbb{N}$ such that $h_\lambda^{-1}(D) = B_0$, $h_\lambda(\operatorname{proj}_Z(e_m)) = d_{\ell_\lambda(m)}$, and for every finite $F \subseteq \mathbb{N}$ and non-constant $c : \mathbb{N} \setminus F \to \{0, 1\}$ there are infinitely many $\lambda \in \Lambda$ avoiding $F$ for which no continuous $g : Z \to \{0, 1\}$ agrees with $c \circ \ell_\lambda$ on $P^*$.

*Stage 4: metric identification.* Set $Y = \Lambda \times Z$ and $A = \Lambda \times P^*$, partitioned into the pairwise disjoint closed sets $A_d = \{(\lambda, e_m) \in A : \ell_\lambda(m) = d\}$ for $d \in \mathbb{N}$. Fix a complete metric $\delta_0$ on $Y$ and a metric $\rho_K \le 1$ on $K$, and define continuous functions $v_d : Y \to [0, 1]$ separating $A_d$ from $A \setminus A_d$ by
$$v_d(y) = \max\!\left(0,\, \frac{\operatorname{dist}_{\delta_0}(y, A \setminus A_d) - 2\,\operatorname{dist}_{\delta_0}(y, A_d)}{\operatorname{dist}_{\delta_0}(y, A \setminus A_d) + \operatorname{dist}_{\delta_0}(y, A_d)}\right).$$
Equip $Y$ with the compatible metric
$$\delta(y_1, y_2) = \min\!\Bigl(1,\; \delta_0(y_1, y_2) + \rho_K(u(y_1), u(y_2)) + \sup_{d \in \mathbb{N}} |v_d(y_1) - v_d(y_2)|\Bigr),$$
where $u(\lambda, z) = h_\lambda(\operatorname{proj}_Z(z))$, so that distinct sets $A_d$ lie at $\delta$-distance $1$. Collapse each $A_d$ to a single point $p_d$, forming $X = (Y \setminus A) \sqcup D_X$ with $D_X = \{p_d : d \in \mathbb{N}\}$, equipped with the quotient chain metric
$$d_X(x_1, x_2) = \begin{cases} 0 & x_1 = x_2, \\ 1 & x_1 = p_{d_1},\, x_2 = p_{d_2},\, d_1 \neq d_2, \\ \inf_{z \in A_d} \delta(y, z) & \{x_1, x_2\} = \{y, p_d\},\, y \in Y \setminus A, \\ \min\!\Bigl(\delta(y_1, y_2),\, \inf_{d \in \mathbb{N}} \bigl(d_X(y_1, p_d) + d_X(p_d, y_2)\bigr)\Bigr) & x_1 = y_1,\, x_2 = y_2 \in Y \setminus A. \end{cases}$$

## Description

Assuming [Vidnyánszky's coanalytic induction principle](../../axioms/vidnyanszky-coanalytic-induction.md), this space is a nondegenerate [completely metrizable](completely-metrizable.md), [separable](separable.md) (hence Polish), [biconnected](biconnected.md) space that [has no dispersion point](has-dispersion-point.md) and [has a countable dispersion set](has-countable-dispersion-set.md); indeed, the complement of every finite subset of $X$ remains connected.

Because it is completely metrizable and separable, it is [metrizable](../../theorems/completely-metrizable-implies-metrizable.md), [second countable](../../theorems/metrizable-separable-implies-second-countable.md), [Lindelöf](../../theorems/second-countable-implies-lindelof.md), [paracompact](../../theorems/metrizable-implies-paracompact.md), [perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md), and [Baire](../../theorems/completely-metrizable-implies-baire.md). Being nondegenerate, Hausdorff, and biconnected, it is [connected](../../theorems/biconnected-implies-connected.md), [totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md), and not locally connected (by [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)).
