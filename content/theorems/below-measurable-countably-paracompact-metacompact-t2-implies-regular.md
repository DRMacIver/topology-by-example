---
name: Small countably paracompact metacompact Hausdorff spaces are regular
kind: implication
hypotheses: [t2, countably-paracompact, metacompact, below-measurable]
conclusion: regular
status: lean
lean: TopologyByExample.regularSpace_of_metacompactSpace_of_belowMeasurable
---
## Statement

Every [Hausdorff](../properties/t2.md), [countably paracompact](../properties/countably-paracompact.md)
and [metacompact](../properties/metacompact.md) space whose
[cardinality is below every measurable cardinal](../properties/below-measurable.md) is
[regular](../properties/regular.md).

## Proof

Let $X$ be such a space, let $F$ be a closed subset of $X$ and let $x \in X \setminus F$. A set $E \subseteq X$ is called
*separated* here if it has an open superset $O$ with $x \notin \overline{O}$. Subsets and finite
unions of separated sets are separated. We show that $F$ is separated.

*Claim 1: a closed set $E$ covered by countably many separated sets is separated.* Let
$O_0, O_1, \dots$ be open sets that cover $E$ with $x \notin \overline{O_n}$ for all $n$. The cover
$\{X \setminus E\} \cup \{O_n : n \in \mathbb{N}\}$ has a locally finite open refinement
$\mathcal{W}$. Let $O$ be the union of the members of $\mathcal{W}$ that meet $E$. Then
$E \subseteq O$. Each of these members lies in some $O_n$, so its closure misses $x$. The closure of
a locally finite union is the union of the closures, so $x \notin \overline{O}$.

*Claim 2: if $E_0 \supseteq E_1 \supseteq \cdots$ are closed sets with empty intersection, then some
$E_n$ is separated.* The cover $\{X \setminus E_n : n \in \mathbb{N}\}$ has a locally finite open
refinement $\mathcal{W}$, and $x$ has a neighbourhood $N$ that meets only finitely many members of
$\mathcal{W}$. Since the sets $X \setminus E_n$ increase, there is an $n$ such that all these members
lie in $X \setminus E_n$. The union of the members of $\mathcal{W}$ that meet $E_n$ is an open
superset of $E_n$ disjoint from $N$.

*Claim 3: let a closed set $G$ be partitioned into separated sets $G_i$, $i \in I$, such that
$G_A = \bigcup_{i \in A} G_i$ is closed for every $A \subseteq I$. Then $G$ is separated.* Discard
the empty sets $G_i$. Choosing a point in each of the others gives an injection of $I$ into $X$, so
every countably complete ultrafilter on $I$ is principal. Suppose that $G$ is not separated.

There is a set $B \subseteq I$ such that $G_B$ is not separated and, for each $C \subseteq B$, one of
$G_C$ and $G_{B \setminus C}$ is separated. Otherwise put $B_0 = I$ and choose successively
$C_n \subseteq B_n$ such that neither $G_{C_n}$ nor $G_{B_{n+1}}$ is separated, where
$B_{n+1} = B_n \setminus C_n$. The sets $C_n$ are pairwise disjoint, so the closed sets
$E_n = \bigcup_{m \ge n} G_{C_m}$ decrease and have empty intersection. By Claim 2 some $E_n$ is
separated, and hence so is its subset $G_{C_n}$, a contradiction.

Let $\mathcal{U}$ be the family of all $S \subseteq I$ for which $G_{B \setminus S}$ is separated. It
contains the supersets of its members, and by Claim 1 it is closed under countable intersections. For
each $S \subseteq I$, at least one of $S$ and $I \setminus S$ belongs to $\mathcal{U}$ by the choice
of $B$, and not both do, since $G_B$ is not separated. So $\mathcal{U}$ is a countably complete
ultrafilter. It is therefore principal, and $\{i\} \in \mathcal{U}$ for some $i$. Then
$G_{B \setminus \{i\}}$ is separated, and so is $G_i$, so $G_B$ is separated, a contradiction.

*Conclusion.* By the Hausdorff property each $y \in F$ has an open neighbourhood whose closure misses
$x$. By metacompactness the cover of $X$ by these neighbourhoods and $X \setminus F$ has a
point-finite open refinement $\mathcal{V}$. Every member of $\mathcal{V}$ that meets $F$ is
separated. For $y \in X$ let $m(y)$ be the finite set of the members of $\mathcal{V}$ that contain
$y$. All points $z$ of the neighbourhood $\bigcap m(y)$ of $y$ satisfy $m(z) \supseteq m(y)$. Hence
the sets $F_n = \{y \in F : |m(y)| \le n\}$ are closed.

We show by induction that each $F_n$ is separated. The set $F_0$ is empty. Let $O$ be an open
superset of $F_n$ with $x \notin \overline{O}$, and let $G = F_{n+1} \setminus O$. This set is closed,
and $|m(y)| = n + 1$ for all $y \in G$. If $y, z \in G$ and $z \in \bigcap m(y)$, then
$m(y) \subseteq m(z)$, and the two sets are equal because they have the same finite size. So $m$ is
locally constant on $G$, and the union of any family of its fibres in $G$ is closed. Each fibre is
contained in a member of $\mathcal{V}$ that meets $F$, so it is separated. By Claim 3 the set $G$ is
separated, and hence so is $F_{n+1} \subseteq O \cup G$.

Since $F = \bigcup_n F_n$, Claim 1 shows that $F$ is separated. An open superset $O$ of $F$ with
$x \notin \overline{O}$ and the open set $X \setminus \overline{O}$ separate $F$ and $x$.
$\blacksquare$
