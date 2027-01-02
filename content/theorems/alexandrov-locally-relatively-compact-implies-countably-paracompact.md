---
name: "Alexandrov, Locally relatively compact implies Countably paracompact"
kind: implication
hypotheses: [alexandrov, locally-relatively-compact]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) [locally relatively compact](../properties/locally-relatively-compact.md) space is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $X$ be an Alexandrov locally relatively compact space with a countable open cover. If
the cover is empty, then $X$ is empty and there is nothing to prove. Otherwise list the
cover as $G_0, G_1, G_2, \dots$, with repetitions if it is finite. For $x \in X$ let
$U_x$ be the least open neighbourhood of $x$, and let $n(x)$ be the least $n$ with
$x \in G_n$. Put
$$V_n = \bigcup \{U_x : n(x) = n\}.$$
Each $V_n$ is open, and $V_n \subseteq G_n$ because $U_x \subseteq G_{n(x)}$. The sets
$V_n$ cover $X$, since $x \in U_x \subseteq V_{n(x)}$. So they form an open refinement
of the cover.

*The family is locally finite.* Let $z \in X$, and let $W$ be an open set containing $z$
with $\overline{W}$ compact. There is an $N$ with
$\overline{W} \subseteq G_0 \cup \dots \cup G_{N-1}$. Suppose that $V_m$ meets $W$, and let
$y \in V_m \cap W$. Then $y \in U_x$ for some $x$ with $n(x) = m$. Every open set
containing $x$ contains $U_x$, hence contains the point $y$ of $W$. So
$x \in \overline{W}$, and therefore $x \in G_j$ for some $j < N$, which gives
$m = n(x) < N$. So $W$ meets only finitely many of the sets $V_m$. $\blacksquare$
