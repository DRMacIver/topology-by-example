---
name: Gluing the fortissimo space and Sierpiński space
status: lean
lean: TopologyByExample.FortissimoSierpinski.isQuotientMap_glue_and_glue_eq_glue_iff
order: 1
---
## Statement

Let $F = \omega_1 \cup \{p_F\}$ be the [fortissimo space](../../../families/fortissimo-spaces/index.md)
on $\omega_1$, with new point $p_F$, and let $S = \{0, 1\}$ be the
[Sierpiński space](../../sierpinski-space/index.md), with open point $1$. Let
$g \colon F \sqcup S \to X$ be the identity on $\omega_1$, send $p_F$ and $0$ to $p$, and send $1$
to $q$. Then $g$ is a quotient map, and two distinct points of $F \sqcup S$ have the same image
under $g$ only if they are $p_F$ and $0$.

## Proof

The map $g$ is onto, and the only distinct points with the same image are $p_F$ and $0$. We show
that a set $U \subseteq X$ is open exactly when $g^{-1}(U)$ is open in $F \sqcup S$, that is, when
$g^{-1}(U) \cap F$ is open in $F$ and $g^{-1}(U) \cap S$ is open in $S$.

The set $g^{-1}(U) \cap F$ consists of $U \cap \omega_1$, together with $p_F$ if $p \in U$. It is
open in $F$ exactly when, if $p \in U$, all but countably many elements of $\omega_1$ lie in $U$.
The set $g^{-1}(U) \cap S$ contains $0$ exactly when $p \in U$, and $1$ exactly when $q \in U$; the
open sets of $S$ are the sets that contain $1$ whenever they contain $0$, so it is open exactly
when, if $p \in U$, also $q \in U$. Together these two conditions say exactly that $U$ is open in
$X$. $\blacksquare$
