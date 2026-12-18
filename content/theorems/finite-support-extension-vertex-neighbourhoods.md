---
name: Neighbourhoods of vertices in finite support extensions
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.locally-connected, result.locally-connected]
  - [~arg1.locally-path-connected, result.locally-path-connected]
  - [~arg1.weakly-locally-compact, result.weakly-locally-compact]
  - [~arg1.locally-compact, result.locally-compact]
  - [~result.locally-compact, arg1.locally-compact]
status: lean
lean: TopologyByExample.FiniteSupportExtension.locallyConnected
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.locallyConnected,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.locallyPathConnected,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.weaklyLocallyCompact,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.locallyCompact,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.locallyCompact_of_extension⟩
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
preserves local connectedness, local path connectedness, weak local
compactness and local compactness. If the extension is locally compact,
so is $X$.

## Proof

Since [$X$ is open](finite-support-extension-open-embedding.md) in
$F(X)$, neighbourhoods at original points transfer directly. This
also proves the converse for local compactness.

Fix a vertex $v_A$. Every neighbourhood $U$ of $v_A$ contains
$$
H_A=A\cup\{v_B:B\subseteq A\}.
$$
For each $x\in A$, choose a neighbourhood $V_x$ of $x$ in $X$ lying
inside $U$. Then
$$
H_A\cup\bigcup_{x\in A}V_x
$$
is a neighbourhood of $v_A$ contained in $U$. Indeed, replacing
each $V_x$ by its interior in $X$ gives an open set in the extension,
since the resulting trace is open and every included vertex has all
the points it requires.

The finite set $H_A$ is path connected. For each $z\in H_A$ the path
taking the value $v_A$ at zero and $z$ at positive times is continuous,
since every neighbourhood of $v_A$ contains $z$. Thus choosing connected
or path connected $V_x$ gives a connected or path connected neighbourhood,
respectively, as each $V_x$ meets $H_A$ at $x$.

Choosing compact $V_x$ gives a compact neighbourhood by finiteness
of $A$ and $H_A$. For weak local compactness take $U=F(X)$.
For local compactness make these choices inside each prescribed $U$.
$\blacksquare$
