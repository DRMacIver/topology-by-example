---
name: T₀ normal locally connected spaces with a dispersion point are completely normal
kind: implication
hypotheses: [t0, normal, has-dispersion-point, locally-connected]
conclusion: completely-normal
status: lean
lean: TopologyByExample.completelyNormalSpace_of_t0_normal_hasDispersionPoint_locallyConnected
---
## Statement

Every [T₀](../properties/t0.md), [normal](../properties/normal.md),
[locally connected](../properties/locally-connected.md) space that
[has a dispersion point](../properties/has-dispersion-point.md) is
[completely normal](../properties/completely-normal.md).

## Proof

Let $X$ be a T₀, normal, locally connected space with a dispersion point $p \in X$. For every
$q \in \overline{\{p\}} \setminus \{p\}$, we have $\overline{\{q\}} \subseteq \{q, p\}$ because
$X \setminus \{p\}$ is totally disconnected; moreover $p \notin \overline{\{q\}}$, for otherwise
$p$ and $q$ would have identical closures, contradicting T₀. Hence $\{q\}$ is closed in $X$. If
there were two distinct points $q_1, q_2 \in \overline{\{p\}} \setminus \{p\}$, normality would
yield disjoint open neighbourhoods $U_1 \ni q_1$ and $U_2 \ni q_2$; since $q_1, q_2 \in
\overline{\{p\}}$, both $U_1$ and $U_2$ would contain $p$, a contradiction. Therefore
$\overline{\{p\}} \setminus \{p\}$ has at most one point.

Furthermore, for any $x \notin \overline{\{p\}}$, the connected component of $x$ in the open set
$X \setminus \overline{\{p\}} \subseteq X \setminus \{p\}$ is open (by local connectedness) and a
singleton (by total disconnectedness of $X \setminus \{p\}$), so $\{x\}$ is open in $X$. Thus
every subset of $X$ disjoint from $\overline{\{p\}}$ is open.

Now let $A, B \subseteq X$ be separated sets ($\overline{A} \cap B = \emptyset$ and
$A \cap \overline{B} = \emptyset$). They cannot both meet $\overline{\{p\}}$: if
$a \in A \cap \overline{\{p\}}$ and $b \in B \cap \overline{\{p\}}$, then $a \ne b$ since
$A \cap B = \emptyset$; if $a = p$ then $b \in \overline{\{p\}} \subseteq \overline{A}$,
contradicting $\overline{A} \cap B = \emptyset$; symmetrically $b \ne p$; and then $a$ and $b$
would be distinct points of $\overline{\{p\}} \setminus \{p\}$, which is impossible. Without loss
of generality $A \cap \overline{\{p\}} = \emptyset$. Then $A$ is open, $X \setminus \overline{A}$
is an open neighbourhood of $B$ since $\overline{A} \cap B = \emptyset$, and $A$ is disjoint from
$X \setminus \overline{A}$. Hence $X$ is completely normal. $\blacksquare$
