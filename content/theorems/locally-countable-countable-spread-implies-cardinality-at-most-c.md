---
name: Locally countable spaces of countable spread have at most 𝔠 points
kind: implication
hypotheses: [countable-spread, locally-countable]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SatN.mk_le_continuum_of_countableSpread
---
## Statement

Every [locally countable](../properties/locally-countable.md) space of [countable spread](../properties/countable-spread.md) has at most $\aleph_1$ points, and so [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md). No separation axiom is assumed.

## Proof

Fix a well-ordering $\prec$ of $X$ and, for each $x$, a countable open set $V_x \ni x$. Define a set $T \subseteq X$ by recursion along $\prec$: a point $y$ belongs to $T$ exactly when there is no $x \prec y$ in $T$ with $y \in V_x$.

*$T$ has more than $\aleph_1$ points.* If $|T| \le \aleph_1$, then $U = \bigcup_{x \in T} V_x$ has at most $\aleph_1$ points, being a union of at most $\aleph_1$ countable sets. A point $y \notin T$ lies in $V_x$ for some $x \in T$, so $y \in U$. Hence $X \subseteq U \cup T$ and $|X| \le \aleph_1$.

Now suppose $|X| > \aleph_1$. Let $C$ be a set of $\aleph_1$ colours. Colour the points of $X$ by recursion along $\prec$, giving $y$ a colour different from the colours of the points $x \prec y$ of $T$ with $x \in V_y$; these form a countable set, so a colour is available. If every colour class inside $T$ were countable, $T$ would be a union of $\aleph_1$ countable sets and would have at most $\aleph_1$ points. So some colour class $S \subseteq T$ is uncountable.

*$S$ is discrete.* Let $x \ne y$ in $S$; we show $y \notin V_x$, so that $V_x$ is an open set meeting $S$ in $x$ alone. If $x \prec y$, then $y \notin V_x$ by the definition of $T$, since $x \in T$ and $y \in T$. If $y \prec x$ and $y \in V_x$, then $y$ is an earlier point of $T$ in $V_x$, so the colours of $x$ and $y$ differ, contrary to $x, y \in S$.

An uncountable discrete subspace contradicts countable spread. Hence $|X| \le \aleph_1 \le \mathfrak c$. $\blacksquare$
