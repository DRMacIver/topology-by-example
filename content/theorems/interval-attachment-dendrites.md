---
name: Attaching an interval to a dendrite
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.ArcAttachment.dendriteSpace
references:
- source: nadler-continuum-theory
  locator: 10.35–10.37, pp. 180–182
---
## Statement

Let $X$ be a [dendrite](dendrite-hereditary-unicoherence.md) and $p\in X$.
The subspace
$$A_p(X)=\{(x,t)\in X\times I:t=0\text{ or }x=p\}$$
is a dendrite.

## Proof

Write $P = X \times \{0\}$ and $Q = \{p\} \times I$; these are closed subsets
of $A_p(X)$ homeomorphic to $X$ and $I$ respectively, with
$P \cap Q = \{(p, 0)\}$. Their union $A_p(X)$ is nonempty, compact, connected,
and metrizable. The natural map $X \sqcup I \to A_p(X)$ sending $x \in X$ to
$(x, 0)$ and $t \in I$ to $(p, t)$ is a continuous surjection from a compact
locally connected space onto a Hausdorff space, so $A_p(X)$ is
[locally connected](compact-locally-connected-image.md).

We show that $A_p(X)$ is hereditarily unicoherent. First, let
$C \subseteq A_p(X)$ be connected. If $C$ meets both $P$ and $Q$, then
$(p, 0) \in C$: otherwise $C \cap P$ and $C \cap Q$ would be disjoint nonempty
closed subsets covering $C$, contradicting connectedness. Moreover, $C \cap P$
is connected: if $C \cap P$ is empty or $(p, 0) \notin C$ (in which case
$C \cap P = C$), this holds immediately; if $(p, 0) \in C \cap P$ and
$C \cap P$ splits into disjoint closed sets $E$ and $F$ in $C \cap P$ with
$(p, 0) \in E$, then $E \cup (C \cap Q)$ and $F$ are disjoint closed subsets
covering $C$ (since $F \subseteq P \setminus \{(p, 0)\}$ misses $Q$), forcing
$F = \emptyset$. By the same argument, $C \cap Q$ is connected.

Now let $C, D \subseteq A_p(X)$ be compact and connected. Then $C \cap P$ and
$D \cap P$ are compact connected subsets of $P \cong X$, which is hereditarily
unicoherent, so $(C \cap D) \cap P$ is connected; similarly $(C \cap D) \cap Q$
is connected. If both intersections are nonempty, then both $C$ and $D$ meet
both $P$ and $Q$, so $(p, 0)$ belongs to both $(C \cap D) \cap P$ and
$(C \cap D) \cap Q$, making their union $C \cap D$ connected; if either
intersection is empty, $C \cap D$ equals the other and is connected. Thus
$A_p(X)$ is hereditarily unicoherent, hence a dendrite by the
[characterisation of dendrites](dendrite-hereditary-unicoherence.md).
$\blacksquare$
