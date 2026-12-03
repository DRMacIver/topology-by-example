---
name: A strong S-space refinement of every aleph-one real set
kind: general
status: lean
axioms:
- bounding-number-aleph-one
lean: TopologyByExample.TodorcevicStrongS.exists_strong_refinement_real
references:
- source: todorcevic-1989-partition
  locator: Theorem 2.5, p. 26
---
## Statement

Assume [$\mathfrak{b} = \aleph_1$](../axioms/bounding-number-aleph-one.md). Every subset $A \subseteq \mathbb{R}$ of cardinality $\aleph_1$ admits a topology finer than its Euclidean subspace topology that is [first countable](../properties/first-countable.md), Hausdorff, [zero-dimensional](../properties/zero-dimensional.md), [locally compact](../properties/locally-compact.md) and locally countable, and whose every finite power is hereditarily separable and [perfectly normal](../properties/perfectly-normal.md).

## Proof

Enumerate $A$ as $(a_\alpha)_{\alpha < \omega_1}$. Fix a countable open base $(V_n)_{n \in \mathbb{N}}$ of the Euclidean subspace topology on $A$, and code each point $a_\alpha$ by its membership sequence $u_\alpha \in \{0, 1\}^{\mathbb{N}}$, defined by $u_\alpha(n) = 1$ if $a_\alpha \in V_n$ and $0$ otherwise. Because $A$ is Hausdorff, the map $\alpha \mapsto u_\alpha$ is injective.

As in the construction of [Todorčević's strong S-space](../spaces/todorcevic-strong-s-space/index.md), fix an [unbounded increasing scale](../spaces/todorcevic-strong-s-space/results/unbounded-scale.md) $(g_\alpha)_{\alpha < \omega_1}$ in $\mathbb{N}^{\mathbb{N}}$ and injective ordinal enumerations $q_\beta : \beta \to \mathbb{N}$ ($\beta < \omega_1$). For distinct $\alpha, \beta < \omega_1$, write $\Delta(u_\alpha, u_\beta)$ for the least $n \in \mathbb{N}$ with $u_\alpha(n) \ne u_\beta(n)$, and set
$$H_\beta = \{\alpha < \beta : q_\beta(\alpha) \le g_\beta(\Delta(u_\alpha, u_\beta))\}.$$
Form the recursive topology on $\omega_1$ with prefix neighbourhoods determined by the ambient code $u$ in the product space $\{0, 1\}^{\mathbb{N}}$. The [compact-clopen-base proof](../spaces/todorcevic-strong-s-space/results/compact-clopen-basis.md) uses only injectivity of the ambient code and finiteness of the code bounds on each fixed prefix, so it gives first countability, Hausdorffness, zero-dimensionality, local compactness and local countability here as well.

To verify the [bounded-strip closure comparison](../spaces/todorcevic-strong-s-space/results/closure-strips.md) for binary codes, reduce the earlier family of tuples to a countable subfamily and bound all its ordinal coordinates by some $c < \omega_1$. On a cofinal later subfamily of tuples, fix the restrictions of the ordinal codes $q_\beta$ to $c$, the eventually least coordinate of the scale tuples and its starting depth; the corresponding least-coordinate scale functions remain unbounded.

After fixing short initial prefixes of the binary codes, choose an evaluation coordinate $N$ beyond the requested prefix depth at which those scale functions are unbounded. Because only finitely many binary prefix tuples of length $N$ exist, one prefix tuple occurs with unbounded scale values at $N$. Realise that prefix tuple in the earlier family using closure in the product topology on $\{0, 1\}^{\mathbb{N}}$, and choose a later tuple with the same length-$N$ prefix tuple whose scale values at $N$ exceed all the fixed ordinal codes of the selected earlier tuple. Every first disagreement of the binary codes is at least $N$, so monotonicity of the scale functions gives the required meeting inequalities.

This establishes the [bounded-strip closure comparison](../spaces/todorcevic-strong-s-space/results/closure-strips.md). The finite-power inductions for [hereditary separability](../spaces/todorcevic-strong-s-space/results/finite-power-hereditary-separability.md) and [perfect normality](../spaces/todorcevic-strong-s-space/results/finite-power-perfect-normality.md) rely only on that comparison, a continuous injective code into a second-countable zero-dimensional space, and countable compact clopen neighbourhoods, so they apply unchanged.

Finally, transport the topology from $\omega_1$ to $A$ via the enumeration $\alpha \mapsto a_\alpha$. Each Euclidean basic open set $V_n$ is the preimage of the open coordinate condition $u(n) = 1$ in $\{0, 1\}^{\mathbb{N}}$, which is open in the new topology. Hence the transported topology is finer than the Euclidean subspace topology and has all the stated properties. $\blacksquare$
