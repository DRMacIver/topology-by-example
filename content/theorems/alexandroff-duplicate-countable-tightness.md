---
name: Countable tightness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.AlexandroffDuplicate.countablyTightSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has
[countable tightness](../properties/countable-tightness.md) if and only if $X$ has
countable tightness.

## Proof

*If $X$ has countable tightness.* Let $S \subseteq D(X)$ and $p \in \overline{S}$.
If $p = o(x)$ is an outer point, then $\{o(x)\}$ is open, so $o(x) \in S$ and $\{o(x)\}$
is a countable subset of $S$ whose closure contains $p$.

Now suppose $p = i(x)$ is an inner point. If $x \in \overline{i^{-1}(S)}$, choose a
countable subset $C \subseteq i^{-1}(S)$ with $x \in \overline{C}$; by continuity of $i$,
$i[C]$ is a countable subset of $S$ with $i(x) \in \overline{i[C]}$. Otherwise, there is
an open neighbourhood $U_0$ of $x$ disjoint from $i^{-1}(S)$. Write $B = o^{-1}(S)$. For
every finite set $F \subseteq X$ and every open neighbourhood $U$ of $x$, the basic open
neighbourhood $B(U \cap U_0, F)$ of $i(x)$ meets $S$, and cannot meet $S$ at an inner
point, so $(U \cap (B \setminus F))$ is nonempty; hence $x \in \overline{B \setminus F}$.
By countable tightness of $X$, choose for each finite $F \subseteq X$ a countable subset
$D(F) \subseteq B \setminus F$ with $x \in \overline{D(F)}$.

Define an increasing sequence of countable subsets of $B$ by $C_0 = \emptyset$ and
$$C_{n+1} = C_n \cup \bigcup \{D(F) : F \subseteq C_n,\ F \text{ finite}\},$$
and set $C = \bigcup_{n \in \mathbb{N}} C_n$. Then $C \subseteq B$ is countable, so
$o[C] \subseteq S$ is countable. For any open neighbourhood $U$ of $x$ and finite
$F \subseteq X$, the finite set $F' = F \cap C$ lies in $C_n$ for some $n$, so
$D(F') \subseteq C_{n+1} \subseteq C$ is disjoint from $F$. Since $x \in \overline{D(F')}$,
there is $y \in U \cap D(F')$, giving $o(y) \in B(U, F) \cap o[C]$. Thus
$i(x) \in \overline{o[C]}$.

*If $D(X)$ has countable tightness.* Let $A \subseteq X$ and $x \in \overline{A}$. Then
$i(x) \in \overline{i[A]}$, so there is a countable subset $C \subseteq i[A]$ with
$i(x) \in \overline{C}$. Its preimage $i^{-1}(C) \subseteq A$ is countable, and
$x = p(i(x)) \in p[\overline{C}] \subseteq \overline{p[C]} = \overline{i^{-1}(C)}$ by
continuity of the projection $p$. $\blacksquare$
