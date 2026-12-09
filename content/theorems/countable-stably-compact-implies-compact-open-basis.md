---
name: "Countable stably compact spaces have a base of compact open sets"
kind: implication
hypotheses: [countable, sober, compact, locally-compact, coherent]
conclusion: compact-open-basis
status: lean
lean: TopologyByExample.prespectralSpace_of_countable_of_stablyCompact
---
## Statement

Every [countable](../properties/countable.md) [sober](../properties/sober.md) [compact](../properties/compact.md) [locally compact](../properties/locally-compact.md) [coherent](../properties/coherent.md) space has a [base of compact open sets](../properties/compact-open-basis.md).

## Proof

Let $U$ be open and $x \in U$. In a locally compact space, whenever a compact set $K$ is contained in an open set $W$, covering $K$ by finitely many open sets with compact saturated closures inside $W$ yields open $V'$ and compact saturated $K'$ with $K \subseteq V' \subseteq K' \subseteq W$. Iterating this interpolation builds open sets $V_q$ and compact saturated sets $K_q$ indexed by dyadic rationals $q \in [0, 1]$ with $x \in V_0$, $V_q \subseteq K_q \subseteq U$, $V_1 = U$, and $K_p \subseteq V_q$ whenever $p < q$. Define $f(y) = \inf\{q : y \in V_q\}$. Since $X$ is countable, there exists $r \in (0, 1) \setminus f(X)$. Then $W = \bigcup_{q < r} V_q$ equals $C = \bigcap_{r < q < 1} K_q$: the inclusion $W \subseteq C$ is immediate, while any $y \in C$ satisfies $f(y) \le r$, hence $f(y) < r$ since $r \notin f(X)$, and thus $y \in W$. Now $W$ is open, $C$ is compact by the Hofmann–Mislove theorem, and $x \in W \subseteq U$. $\blacksquare$
