---
name: Knaster–Kuratowski quotient over countable discrete spaces is an $\aleph_0$-space
kind: transfer
operator: knaster-quotient
clauses:
  - [~arg1.countable, ~arg1.discrete, result.aleph-zero-space]
status: lean
lean: TopologyByExample.KnasterQuotient.alephZero_of_countable_discrete
lean_proof: "fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.KnasterQuotient.alephZero_of_countable_discrete"
---
## Statement

If $X$ is [countable](../properties/countable.md) and [discrete](../properties/discrete.md), then the [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md) over $X$ is an [$\aleph_0$-space](../properties/aleph-zero-space.md).

## Proof

Because $X$ is discrete, saturated open sets separating points and separating closed sets from points are built slice by slice from those in the [Knaster–Kuratowski fan](../spaces/knaster-kuratowski-fan/index.md): for a non-apex point $q(x, k)$ and a closed set $F$ not containing it, separate $k$ in the fan from the closed set $F_x \cup \{p\}$ (where $F_x = \{t : q(x, t) \in F\}$ and $p$ is the tip) and take the union with $(X \setminus \{x\}) \times K_{\mathrm{fan}}$ around $F$; for the collapsed tip $q(x, p)$ and a closed set $F$ not containing it, separate $p$ from each $F_y$ ($y \in X$) slice by slice. Note also that the same slice-by-slice separation separates distinct points, so the quotient is regular and Hausdorff.

For a countable basis $\mathcal{B}$ of the second countable Knaster–Kuratowski fan, the images $q(\{x\} \times B)$ ($x \in X$, $B \in \mathcal{B}$) form a countable family. Every compact subset $C$ of the quotient meets only finitely many non-apex slices (a choice of one non-apex point from infinitely many slices would form an infinite closed discrete subset of $C$), plus one slice containing the tip if the tip lies in $C$. On each slice $\{x\} \times K_{\mathrm{fan}}$, the map $t \mapsto q(x, t)$ is a closed embedding into the quotient (the retraction collapsing all other slices to the tip shows it is continuous with closed image), so the preimage $\{t : q(x, t) \in C\}$ is compact. Hence finitely many sets $q(\{x\} \times B)$ cover $C$ inside any open neighbourhood $U$. Thus the quotient has a countable $k$-network and, being [regular Hausdorff](regular-hausdorff-countable-k-network-implies-aleph-zero-space.md), is an $\aleph_0$-space. $\blacksquare$
