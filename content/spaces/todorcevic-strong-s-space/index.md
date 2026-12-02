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

Assume [$\mathfrak b=\aleph_1$](../../axioms/bounding-number-aleph-one.md).
Fix [an unbounded scale](results/unbounded-scale.md) $(f_\alpha)_{\alpha<\omega_1}$ in $\mathbb N^{\mathbb N}$: each $f_\alpha$ is strictly increasing, and $f_\alpha(n)<f_\beta(n)$ eventually whenever $\alpha<\beta$.
Write $\Delta(f,g)$ for the least coordinate where two distinct functions differ, and put $\Delta(f,f)=\infty$.

Use the [coherent finite-to-one functions](../omega-one/results/coherent-sequence.md) $e_\beta:\beta\to\mathbb N$.
Set
$$r_\beta(\alpha)=|\{\gamma\leq\alpha:e_\beta(\gamma)=e_\beta(\alpha)\}|,\qquad
q_\beta(\alpha)=\langle e_\beta(\alpha),r_\beta(\alpha)\rangle,$$
where $\langle a,b\rangle=b^2+a$ for $a<b$, and $\langle a,b\rangle=a^2+a+b$ otherwise.
These [injective codes have countably many restrictions at each countable level](results/ordinal-codes.md).
For $\beta<\omega_1$, put
$$H_\beta=\{\alpha<\beta:q_\beta(\alpha)\leq f_\beta(\Delta(f_\alpha,f_\beta))\}.$$

Define $C_\beta$ by recursion. It contains $\beta$, and for each $\alpha\in H_\beta$ it contains those $\gamma\in C_\alpha$ for which $f_\alpha$ is the uniquely closest member of $\{f_\delta:\delta\in H_\beta\cup\{\beta\}\}$ to $f_\gamma$. Explicitly, this means
$$\Delta(f_\gamma,f_\alpha)>\Delta(f_\gamma,f_\delta)
\quad\text{for every }\delta\in(H_\beta\cup\{\beta\})\setminus\{\alpha\}.$$
Let
$$B(\beta,n)=\{\gamma\in C_\beta:f_\gamma\mathbin{\upharpoonright}n=f_\beta\mathbin{\upharpoonright}n\}.$$
These sets form a [neighbourhood basis](results/compact-clopen-basis.md) on $\omega_1$.
**Todorčević's strong S-space** is $\omega_1$ with this topology.

## Description

The space is [locally compact](locally-compact.md), [locally countable](results/local-countability.md), [first countable](first-countable.md), and [zero-dimensional](zero-dimensional.md).
[Every finite power is hereditarily separable](results/finite-power-hereditary-separability.md) and [perfectly normal](results/finite-power-perfect-normality.md).
It has [cardinality $\aleph_1$](results/cardinality.md) and is [not Lindelöf](lindelof.md).
It is also [scattered](scattered.md) and [submetrizable](submetrizable.md), but [not pseudocompact](pseudocompact.md).

The same method gives [a finer topology with the finite-power properties on every real set of cardinality $\aleph_1$](../../theorems/strong-s-refinement-of-real-sets.md).
