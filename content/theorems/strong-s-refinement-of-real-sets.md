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

Assume [$\mathfrak b=\aleph_1$](../axioms/bounding-number-aleph-one.md). Every $A\subseteq\mathbb R$ of cardinality $\aleph_1$ admits a topology finer than its usual subspace topology which is first countable, Hausdorff, zero-dimensional, locally compact and locally countable, and whose every finite power is hereditarily separable and perfectly normal.

## Proof

Enumerate $A$ by $\omega_1$. Fix a countable open basis $(V_n)$ of its original topology and code each point by its membership sequence $u_\alpha\in\{0,1\}^{\mathbb N}$. This code is injective. Let $(g_\alpha)$ be an [unbounded increasing scale](../spaces/todorcevic-strong-s-space/results/unbounded-scale.md). Use the same ordinal codes $q_\beta$, and define
$$H_\beta=\{\alpha<\beta:q_\beta(\alpha)\leq g_\beta(\Delta(u_\alpha,u_\beta))\}.$$
Construct the recursive sets and prefix neighbourhoods with $u$ as the ambient code. The [compact-clopen-basis proof](../spaces/todorcevic-strong-s-space/results/compact-clopen-basis.md) uses only injectivity of the ambient code and finiteness of the code bounds on each fixed prefix, so it gives the local properties here too.

The closure-meeting argument takes a simpler form for binary codes. Reduce the earlier tuple family to a countable one and bound all its ordinal coordinates by $c$. On a cofinal later family fix the restrictions of the ordinal codes, the eventually least coordinate of the scale tuples and its starting depth. Their least-coordinate scale functions remain unbounded. After fixing their short prefixes, choose an unbounded evaluation coordinate $N$ beyond the requested prefix depth. Only finitely many binary prefix tuples of length $N$ are possible, so one prefix tuple still occurs with unbounded scale values at $N$. Realise that prefix in the earlier family using ambient closure. Choose a later tuple with the same prefix and scale values at $N$ exceeding all the fixed ordinal codes of the selected earlier tuple. Every first disagreement of the binary codes is at least $N$; monotonicity of the scale functions gives the required meeting inequalities.

This proves the same [bounded-strip closure comparison](../spaces/todorcevic-strong-s-space/results/closure-strips.md). The finite-power inductions for [hereditary separability](../spaces/todorcevic-strong-s-space/results/finite-power-hereditary-separability.md) and [perfect normality](../spaces/todorcevic-strong-s-space/results/finite-power-perfect-normality.md) use precisely that comparison, a continuous injective code into a second-countable zero-dimensional space, and countable compact clopen neighbourhoods. They therefore apply unchanged.

Transport the topology along the enumeration to $A$. Each old basis set $V_n$ is the inverse image of the open binary-coordinate condition $u(n)=1$, and hence is open in the new topology. The transported topology is therefore finer than the original one, with all the stated properties. $\blacksquare$
