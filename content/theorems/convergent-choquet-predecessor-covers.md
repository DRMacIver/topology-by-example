---
name: 'Convergent play from countable covers by upper cones'
kind: general
status: lean
lean: TopologyByExample.QuasiMartin.convergent_of_countable_predecessors
concerns:
  properties: [first-countable, locally-compact, sober, convergently-strongly-choquet]
---
## Statement

Let $X$ be a [first-countable](../properties/first-countable.md),
[locally compact](../properties/locally-compact.md)
[sober](../properties/sober.md) space. Suppose that whenever
$K\subseteq U$ with $K$ compact and $U$ open, every family
$(x_\alpha)_{\alpha<\omega_1}$ in $K$ is covered by the principal upper sets of
countably many points of $U$ in the
[specialisation order](../glossary/specialisation-preorder.md).
Then $X$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

*Choosing a neighbourhood.* Given $x\in U$ with $U$ open, take a compact
neighbourhood $P$ of $x$ inside $U$. Starting with $V_0=U$, choose a
compact saturated $L_n$ with $P\subseteq V_{n+1}=\operatorname{int} L_n$
and $L_n\subseteq V_n$. Use finitely many compact neighbourhoods of
points of $P$ and saturate their union. Write $K=\bigcap_n L_n$.
By [well-filteredness](sober-implies-well-filtered.md), each open set
containing $K$ contains some $L_n$, hence some $V_{n+1}$. Applying this
to the union of an open cover of $K$ proves compactness of $K$.

*Bases at minimal points.* Take any family $(a_\alpha)_{\alpha<\omega_1}$
of minimal points of $K$. For each $n$ choose a countable set
$C_n\subseteq V_n$ whose upper cones cover this family. Put together
countable open neighbourhood bases at all the points in $\bigcup_n C_n$.
This supplies a base at each $a_\alpha$. Indeed, for any open
neighbourhood $G$ of $a_\alpha$, minimality gives
$$K\subseteq G\cup(X\setminus\overline{\{a_\alpha\}}).$$
Some $V_n$ lies in this open set. A point of $C_n$ below $a_\alpha$
then belongs to $G$, and every neighbourhood of this point contains
$a_\alpha$.

By [reflection](first-countable-reflect-local-bases.md) a single
countable family supplies ambient bases at all minimal points of $K$.
For any $y\in K$ there is a minimal point $a\in K$ below it. Indeed,
for a chain of predecessors in $K$ the closures of their singletons have
the finite intersection property in $K$, so Zorn’s lemma applies.
Every neighbourhood of $a$ contains a member of the countable family
which is a neighbourhood of $a$ and therefore of $y$. This is the
[countable family criterion for convergent play](convergent-choquet-countable-tests.md). $\blacksquare$
