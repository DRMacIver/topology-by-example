---
name: Todorčević's strong S-space
aliases:
- A[H]
construction: base
requires:
- bounding-number-aleph-one
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.TodorcevicStrongSSpace
  module: TopologyByExample.Spaces.TodorcevicStrongSResults
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26, Theorems 2.4–2.5
forms:
  subject: Todorčević's strong S-space
---
## Definition

Assume [$\mathfrak{b} = \aleph_1$](../../axioms/bounding-number-aleph-one.md). Give the *Baire space* $\mathbb{N}^{\mathbb{N}}$ the product topology of discrete $\mathbb{N}$, whose basic clopen sets are the *cylinders*
$$\operatorname{cyl}(g, n) = \{h \in \mathbb{N}^{\mathbb{N}} : h \mathbin{\upharpoonright} n = g \mathbin{\upharpoonright} n\} \qquad (g \in \mathbb{N}^{\mathbb{N}},\; n \in \mathbb{N}),$$
where $h \mathbin{\upharpoonright} n = g \mathbin{\upharpoonright} n$ means $h(k) = g(k)$ for all $k < n$. For $g, h \in \mathbb{N}^{\mathbb{N}}$, write $g <^* h$ if $g(n) < h(n)$ for all sufficiently large $n \in \mathbb{N}$, and write $\Delta(g, h)$ for the least $n \in \mathbb{N}$ with $g(n) \ne h(n)$ when $g \ne h$, with $\Delta(g, g) = \infty$ (where $\infty > k$ for every $k \in \mathbb{N}$).

By the [existence of an unbounded scale](results/unbounded-scale.md), fix an unbounded family $(f_\alpha)_{\alpha < \omega_1}$ in $\mathbb{N}^{\mathbb{N}}$ such that each $f_\alpha$ is strictly increasing and $f_\alpha <^* f_\beta$ whenever $\alpha < \beta$. Write $f : \omega_1 \to \mathbb{N}^{\mathbb{N}}$ for the map $f(\alpha) = f_\alpha$, which is injective because $f_\alpha <^* f_\beta$ for $\alpha < \beta$.

To attach convergent families of earlier ordinals to each $\beta < \omega_1$, let $(e_\beta : [0, \beta) \to \mathbb{N})_{\beta < \omega_1}$ be the [coherent sequence of finite-to-one functions](../omega-one/results/coherent-sequence.md) on $\omega_1$. Refine each $e_\beta$ to an injective code $q_\beta : [0, \beta) \to \mathbb{N}$ by pairing the value $e_\beta(\alpha)$ with the rank of $\alpha$ inside its fibre: set
$$r_\beta(\alpha) = |\{\gamma \le \alpha : e_\beta(\gamma) = e_\beta(\alpha)\}|, \qquad q_\beta(\alpha) = \langle e_\beta(\alpha), r_\beta(\alpha) \rangle,$$
where $\langle a, b \rangle = b^2 + a$ if $a < b$ and $\langle a, b \rangle = a^2 + a + b$ if $b \le a$ is a bijection $\mathbb{N} \times \mathbb{N} \to \mathbb{N}$. These codes $q_\beta$ are [injective on $[0, \beta)$ and have only countably many restrictions at each countable level](results/ordinal-codes.md). For each $\beta < \omega_1$, define the *meeting set*
$$H_\beta = \{\alpha < \beta : q_\beta(\alpha) \le f_\beta(\Delta(f_\alpha, f_\beta))\}.$$

Now define subsets $C_\beta \subseteq \omega_1$ by transfinite recursion on $\beta < \omega_1$: put $\beta \in C_\beta$, and for each $\alpha \in H_\beta$ include those $\gamma \in C_\alpha$ for which $f_\alpha$ is the uniquely closest point to $f_\gamma$ among $\{f_\delta : \delta \in H_\beta \cup \{\beta\}\}$, meaning
$$\Delta(f_\gamma, f_\alpha) > \Delta(f_\gamma, f_\delta) \quad \text{for every } \delta \in (H_\beta \cup \{\beta\}) \setminus \{\alpha\}.$$
For each $\beta < \omega_1$ and $n \in \mathbb{N}$, set
$$B(\beta, n) = \{\gamma \in C_\beta : f_\gamma \mathbin{\upharpoonright} n = f_\beta \mathbin{\upharpoonright} n\}.$$
The families $\{B(\beta, n) : n \in \mathbb{N}\}$ form a [neighbourhood base of countable compact clopen sets](results/compact-clopen-basis.md) at each $\beta < \omega_1$. **Todorčević's strong S-space** is the set $\omega_1$ equipped with this topology, denoted $X$.

## Description

Todorčević's strong S-space is [Hausdorff](t2.md), [locally compact](locally-compact.md), [locally countable](results/local-countability.md), [first countable](first-countable.md), [zero-dimensional](zero-dimensional.md), [scattered](scattered.md), and [submetrizable](submetrizable.md), with [cardinality $\aleph_1$](results/cardinality.md).

It is [separable](separable.md), [perfectly normal](perfectly-normal.md), and has [countable extent](countable-extent.md) — indeed, [every finite power $X^r$ is hereditarily separable](results/finite-power-hereditary-separability.md) and [perfectly normal](results/finite-power-perfect-normality.md) — yet it is [not Lindelöf](lindelof.md), [not fully T₄](fully-t4.md), and [not pseudocompact](pseudocompact.md). The same method produces [a finer topology with these finite-power properties on every subset of $\mathbb{R}$ of cardinality $\aleph_1$](../../theorems/strong-s-refinement-of-real-sets.md).
