---
name: 'Under CH, Lindelöf extremally disconnected spaces of cardinality at most $2^{\mathfrak{c}}$ satisfy the countable chain condition'
kind: implication
hypotheses: [lindelof, extremally-disconnected, cardinality-at-most-2-to-c]
conclusion: countable-chain-condition
axioms: [ch]
status: lean
lean: TopologyByExample.ccc_of_ch_lindelof_extremallyDisconnected_cardinality_2_to_c
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every
[Lindelöf](../properties/lindelof.md),
[extremally disconnected](../properties/extremally-disconnected.md) space of
[cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Suppose $X$ admits an uncountable pairwise disjoint family of nonempty open sets. Consider the
set $S$ of all triples $(C, F, \varphi)$ where $C \subseteq \omega_1$ is countable,
$F \subseteq \{0, 1\}^C$ is countable, and $\varphi : F \to \{0, 1\}$. Under the continuum
hypothesis, $\aleph_1^{\aleph_0} = \mathfrak{c}^{\aleph_0} = \mathfrak{c} = \aleph_1$ and
$2^{\aleph_0} = \aleph_1$, so $|S| \le \aleph_1$. We may therefore index a pairwise disjoint
family $(U_s)_{s \in S}$ of nonempty open sets by $S$, choosing a point $x_s \in U_s$ for each
$s \in S$.

Let $I = \{0, 1\}^{\omega_1}$, which has cardinality $2^{\aleph_1} = 2^{\mathfrak c}$ under the
continuum hypothesis. For each $g \in I$, set
$$
A_g = \{(C, F, \varphi) \in S : g\restriction C \in F \text{ and } \varphi(g\restriction C) = 1\}.
$$
The family $(A_g)_{g \in I}$ is countably independent: given any countable $G \subseteq I$ and
any $\varepsilon : I \to \{0, 1\}$, choose a countable set $C \subseteq \omega_1$ containing a
separating coordinate for every distinct pair in $G$, set $F = \{g\restriction C : g \in G\}$,
and define $\varphi(g\restriction C) = \varepsilon(g)$ for $g \in G$. Then
$s = (C, F, \varphi) \in S$ satisfies $s \in A_g \iff \varepsilon(g) = 1$ for all $g \in G$.

For each sign function $\varepsilon : I \to \{0, 1\}$ and each $g \in I$, let
$B(\varepsilon, g) = A_g$ if $\varepsilon(g) = 1$ and $B(\varepsilon, g) = S \setminus A_g$
otherwise, and set $W(\varepsilon, g) = \bigcup_{s \in B(\varepsilon, g)} U_s$. If
$\bigcap_{g \in I} \overline{W(\varepsilon, g)}$ were empty, then by the Lindelöf property some
countable $G \subseteq I$ would have $\bigcap_{g \in G} \overline{W(\varepsilon, g)} = \emptyset$,
contradicting $x_s \in \bigcap_{g \in G} W(\varepsilon, g)$ for the index $s$ matching
$\varepsilon$ on $G$. Pick $p(\varepsilon) \in \bigcap_{g \in I} \overline{W(\varepsilon, g)}$.

If $\varepsilon_1 \ne \varepsilon_2$, choose $g \in I$ with
$\varepsilon_1(g) \ne \varepsilon_2(g)$. Then $W(\varepsilon_1, g)$ and $W(\varepsilon_2, g)$
are disjoint open sets, so extremal disconnectedness makes their closures disjoint, whence
$p(\varepsilon_1) \ne p(\varepsilon_2)$. Thus $p$ is injective, giving
$|X| \ge 2^{|I|} = 2^{2^{\mathfrak c}} > 2^{\mathfrak c}$, a contradiction. $\blacksquare$
