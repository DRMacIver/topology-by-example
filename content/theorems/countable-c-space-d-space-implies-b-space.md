---
name: "Countable continuous domains are algebraic"
kind: implication
hypotheses: [countable, c-space, d-space]
conclusion: b-space
status: lean
lean: TopologyByExample.bSpace_of_countable_of_cSpace_of_dSpace
---
## Statement

Every [countable](../properties/countable.md) [C-space](../properties/c-space.md) that is a [d-space](../properties/d-space.md) is a [B-space](../properties/b-space.md).

## Proof

Suppose for contradiction that some open set $U$ and $x_0 \in U$ admit no element $y \in U$ below $x_0$ with $\uparrow y$ open. Then no element $y \in P = \{y \in U : y \le x_0\}$ satisfies $y \in \operatorname{int}(\uparrow y)$. Writing $a \ll b$ for $b \in \operatorname{int}(\uparrow a)$, the C-space property gives $a_0 \in P$ with $a_0 \ll x_0$ and interpolates between any $a \ll b$ in $P$ by some $c \in P$ with $a \ll c \ll b$. Iterating this interpolation embeds the dyadic rationals in $[0, 1]$ into $P$ so that $p < q$ implies $f(p) \ll f(q)$. For each $r \in (0, 1)$, the dyadic lower cut $D_r = \{f(q) : q < r\}$ is directed and hence has a convergent supremum $s_r$ by the d-space property. If $r_1 < r_2$ and $s_{r_1} = s_{r_2}$, choosing dyadics $q_1 < q_2$ in $(r_1, r_2)$ yields $s_{r_1} = s_{r_2} \in \operatorname{int}(\uparrow f(q_1))$, so some $f(q) \in D_{r_1}$ satisfies $f(q_1) \le f(q)$, whence $f(q) \ll f(q_1) \le f(q)$ gives $f(q) \in \operatorname{int}(\uparrow f(q))$, a contradiction. Thus $r \mapsto s_r$ injects the uncountable interval $(0, 1)$ into $X$, contradicting countability. $\blacksquare$
