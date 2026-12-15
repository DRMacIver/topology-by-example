---
name: 'Completely normal core-compact spaces are weakly locally compact'
kind: implication
hypotheses: [completely-normal, core-compact]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.SatQ.weaklyLocallyCompact_of_completelyNormal
---
## Statement

Every completely normal core-compact space is weakly locally compact. No separation axiom beyond complete
normality is assumed.

## Proof

Let $X$ be completely normal and core-compact, and let $a \in X$. Write $x \rightsquigarrow y$ when every open
set containing $y$ contains $x$, that is, when $y \in \overline{\{x\}}$.

*Points of $\overline{\{a\}}$ are comparable.* Let $b, c \in \overline{\{a\}}$ with neither $b \rightsquigarrow c$
nor $c \rightsquigarrow b$. Then $\{b\}$ and $\{c\}$ are separated sets, so they have disjoint open
neighbourhoods. Each neighbourhood contains $a$, which is absurd.

*Regularity modulo $\overline{\{a\}}$.* Let $U$ be an open set containing $a$, and put
$E = (X \setminus U) \setminus \overline{\{a\}}$. The sets $\{a\}$ and $E$ are separated, since
$\overline{E} \subseteq X \setminus U$. Take disjoint open sets around them, and let $O$ be the intersection
of the one around $a$ with $U$. Then $a \in O \subseteq U$ and $\overline{O}$ misses the open set around $E$, so
$\overline{O} \subseteq U \cup \overline{\{a\}}$.

*The compact neighbourhood.* Suppose first that some open $V_1 \ni a$ misses a point $m \in \overline{\{a\}}$;
fix such $V_1$ and $m$, and put $T = \{m\}$. Otherwise put $V_1 = X$ and $T = \varnothing$. Core-compactness
gives an open $V_2$ with $a \in V_2 \ll V_1$, and the previous step an open $O$ with $a \in O \subseteq V_2$ and
$\overline{O} \subseteq V_2 \cup \overline{\{a\}}$. Let $K = (\overline{O} \cap V_1) \cup T$; it contains
$O$, hence is a neighbourhood of $a$. Put $\Sigma = (\overline{O} \cap V_1) \setminus V_2$, which lies in
$\overline{\{a\}}$.

We claim every open set containing $T$ contains $\Sigma$. In the second case $V_2$ is an open set containing
$a$, hence contains $\overline{\{a\}}$, so $\Sigma = \varnothing$. In the first case let $\sigma \in \Sigma$. It is
comparable with $m$. If $m \rightsquigarrow \sigma$, then $\sigma \in V_1$ would force $m \in V_1$; so
$\sigma \rightsquigarrow m$, and every open set containing $m$ contains $\sigma$.

Now let $\mathcal{C}$ be an open cover of $K$. Finitely many members cover $T$; let $S$ be their union, an
open set, so $\Sigma \subseteq S$. The members of $\mathcal{C}$ together with the open set
$X \setminus \overline{O}$ cover $V_1$, and $V_2 \ll V_1$, so finitely many of them cover $V_2$. The members of
$\mathcal{C}$ among them cover $\overline{O} \cap V_2$. Every point of $K$ lies in $T$, in $\Sigma$, or in
$\overline{O} \cap V_2$, so these finitely many members of $\mathcal{C}$ cover $K$. Hence $K$ is a compact
neighbourhood of $a$. $\blacksquare$
