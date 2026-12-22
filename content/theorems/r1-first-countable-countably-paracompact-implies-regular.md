---
name: First countable, countably paracompact R₁ spaces are regular
kind: implication
hypotheses: [r1, first-countable, countably-paracompact]
conclusion: regular
status: lean
lean: TopologyByExample.regularSpace_of_r1Space_of_firstCountableTopology_of_countablyParacompactSpace
---
## Statement

Every [R₁](../properties/r1.md), [first countable](../properties/first-countable.md),
[countably paracompact](../properties/countably-paracompact.md) space is
[regular](../properties/regular.md). In particular every first countable, countably paracompact
Hausdorff space is regular, since [Hausdorff spaces are R₁](t2-implies-r1.md).

## Proof

Let $U$ be an open set containing a point $x$, and let $V_0 \supseteq V_1 \supseteq \cdots$
be a neighbourhood base at $x$. We find $m$ with $\overline{V_m} \subseteq U$.
This says that closed neighbourhoods form a base at each point, which is equivalent to
[regularity](../properties/regular.md).

The closed sets $F_n = \overline{V_n} \setminus U$ decrease, and their intersection is empty.
Indeed, let $y \notin U$. Then $x$ and $y$ are topologically distinguishable, so they have
disjoint neighbourhoods $A \ni x$ and $B \ni y$. Some $V_n$ lies in $A$ and hence misses $B$,
so $y \notin \overline{V_n}$.

By the theorem on
[decreasing closed sets in a countably paracompact space](countably-paracompact-decreasing-closed-sets.md),
there are open sets $G_n \supseteq F_n$ with $\bigcap_n \overline{G_n} = \emptyset$.
Choose $n$ with $x \notin \overline{G_n}$, and then $m \ge n$ with $V_m \cap G_n = \emptyset$.
Since $G_n$ is open, $\overline{V_m} \cap G_n = \emptyset$. But
$$\overline{V_m} \setminus U \subseteq \overline{V_n} \setminus U = F_n \subseteq G_n,$$
so $\overline{V_m} \setminus U$ is empty, that is, $\overline{V_m} \subseteq U$. $\blacksquare$
