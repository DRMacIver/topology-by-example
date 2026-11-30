---
name: Regular weakly locally compact spaces are completely regular
kind: implication
hypotheses: [regular, weakly-locally-compact]
conclusion: completely-regular
status: lean
lean: TopologyByExample.completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
---
## Statement

Every [regular](../properties/regular.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space is
[completely regular](../properties/completely-regular.md).

## Proof

Let $F$ be closed and $x \notin F$, and let $K$ be a compact neighbourhood of
$x$. By the [equivalent form of regularity](../properties/regular.md), the neighbourhood $\operatorname{int} K \setminus F$ of $x$
contains a closed neighbourhood $D$ of $x$. Then $D$ is a closed subset of the
compact set $K$, so it is compact, and $D \cap F = \emptyset$.

*$D$ is normal.* As a subspace of a regular space, $D$ is
[regular](subspace-regular.md). Let $A$ and $B$ be disjoint closed subsets of
$D$. For each $a \in A$ there are disjoint sets $U_a \ni a$ and $V_a \supseteq B$
open in $D$. The set $A$ is compact, as a closed subset of $D$, so finitely many
$U_{a_1}, \dots, U_{a_m}$ cover it, and $U_{a_1} \cup \dots \cup U_{a_m}$ and
$V_{a_1} \cap \dots \cap V_{a_m}$ (or $D$ if $A$ is empty) separate $A$ and $B$
in $D$.

*The function.* Since [regular spaces are R₀](regular-implies-r0.md), the open
set $\operatorname{int} D$, which contains $x$, contains $\overline{\{x\}}$ (the
[equivalent form of the R₀ property](../properties/r0.md)). So
$\overline{\{x\}}$ and $D \setminus \operatorname{int} D$ are disjoint closed
subsets of $D$, and [Urysohn's lemma](urysohns-lemma.md) gives a continuous
$g : D \to [0, 1]$ that is $0$ on $\overline{\{x\}}$ and $1$ on
$D \setminus \operatorname{int} D$. Define $f : X \to [0, 1]$ by $f = g$ on $D$
and $f = 1$ on $X \setminus \operatorname{int} D$; the two definitions agree on
$D \setminus \operatorname{int} D$. The sets $D$ and $X \setminus \operatorname{int} D$
are closed and cover $X$, and $f$ is continuous on each, so $f$ is continuous.
Finally $f(x) = 0$, and $f = 1$ on $F$, because $F$ does not meet $D$.
$\blacksquare$
