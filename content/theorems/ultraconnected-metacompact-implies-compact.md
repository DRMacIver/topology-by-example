---
name: Ultraconnected metacompact spaces are compact
kind: implication
hypotheses: [ultraconnected, metacompact]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_ultraconnectedSpace_of_metacompactSpace
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md)
[metacompact](../properties/metacompact.md) space is compact.

## Proof

If $X$ is empty, then $X$ is compact. Suppose now that $X$ is nonempty. Because
[ultraconnected spaces are normal](ultraconnected-implies-normal.md), $X$ is normal.

*Claim 1: every point-finite open cover of a normal space admits a closed shrinking.*
Let $\{U_i\}_{i \in I}$ be a point-finite open cover of a normal space $X$. Consider pairs
$(D, f)$ where $D \subseteq I$ and $f = \{V_i\}_{i \in I}$ is an open cover of $X$ such that
$\overline{V_i} \subseteq U_i$ for every $i \in D$ and $V_i = U_i$ for every
$i \in I \setminus D$. Order such pairs by $(D, f) \le (D', f')$ when $D \subseteq D'$ and
$V'_i = V_i$ for all $i \in D$.

This poset is nonempty, as $(\emptyset, \{U_i\}_{i \in I})$ belongs to it. Let $\mathcal{C}$
be a nonempty chain in this poset, set $D^* = \bigcup_{(D, f) \in \mathcal{C}} D$, and define
$V^*_i = V_i$ if $i \in D$ for some $(D, f) \in \mathcal{C}$ (well-defined because $\mathcal{C}$
is a chain) and $V^*_i = U_i$ for $i \in I \setminus D^*$. Each $V^*_i$ is open and satisfies
$\overline{V^*_i} \subseteq U_i$ whenever $i \in D^*$. To see that $\{V^*_i\}_{i \in I}$ covers
$X$, let $x \in X$. If some $i \in I \setminus D^*$ satisfies $x \in U_i$, then
$x \in U_i = V^*_i$. Otherwise the set $S_x = \{i \in I : x \in U_i\}$ is contained in $D^*$;
since $S_x$ is finite and $\mathcal{C}$ is a nonempty chain, there exists
$(D, f) \in \mathcal{C}$ with $S_x \subseteq D$. Because $f$ covers $X$, there is some $i \in I$
with $x \in V_i$; if $i \notin D$, then $V_i = U_i$ and $i \in S_x \subseteq D$, a
contradiction. Hence $i \in D$, so $x \in V_i = V^*_i$. Thus $(D^*, \{V^*_i\}_{i \in I})$ is an
upper bound for $\mathcal{C}$.

By Zorn's lemma, there is a maximal pair $(D, \{V_i\}_{i \in I})$. We show that $D = I$.
Suppose instead that some $j \in I \setminus D$ exists, and set
$W = \bigcup_{i \in I \setminus \{j\}} V_i$. Then $W$ is open and its closed complement
$X \setminus W$ lies in $V_j = U_j$ because $\{V_i\}_{i \in I}$ covers $X$. By normality, there
is an open set $V'_j$ with $X \setminus W \subseteq V'_j$ and $\overline{V'_j} \subseteq U_j$.
Replacing $V_j$ by $V'_j$ and adjoining $j$ to $D$ yields a strictly larger pair in the poset,
contradicting maximality. Therefore $D = I$, and the sets $F_i = \overline{V_i}$ form a closed
cover of $X$ with $F_i \subseteq U_i$ for every $i \in I$.

*Claim 2: $X$ has a point whose only open neighbourhood is $X$.* Suppose for contradiction that
every point $x \in X$ has a proper open neighbourhood $U_x \subsetneq X$. Because $X$ is
metacompact, the open cover $\{U_x : x \in X\}$ has a point-finite open refinement
$\mathcal{V}$ covering $X$. Every $V \in \mathcal{V}$ is contained in some $U_x$, so
$V \ne X$. By Claim 1, there is a closed cover $\{F_V\}_{V \in \mathcal{V}}$ of $X$ with
$F_V \subseteq V$ for each $V \in \mathcal{V}$. Choose a point $x_0 \in X$, and pick
$V \in \mathcal{V}$ with $x_0 \in F_V$. Because $V \ne X$, there exists $y \in X \setminus V$.
The closures $\overline{\{x_0\}} \subseteq F_V \subseteq V$ and
$\overline{\{y\}} \subseteq X \setminus V$ are disjoint nonempty closed subsets of $X$,
contradicting ultraconnectedness.

Let $p \in X$ be a point whose only open neighbourhood is $X$. Given any open cover of $X$,
some member $U$ of the cover contains $p$, so $U = X$, and $\{U\}$ is a finite subcover. Hence
$X$ is compact. $\blacksquare$
