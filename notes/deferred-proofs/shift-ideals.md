# Increasing sequences of shift closures

Zelenyuk, *Fundamenta Mathematicae* **258** (2022), 225–235,
[DOI 10.4064/fm17-8-2021](https://doi.org/10.4064/fm17-8-2021),
answers the integer question. The publisher's abstract and Hart and van Mill,
[Problems on βℕ](https://arxiv.org/abs/2205.11204v5), p. 8, identify the result.
The argument below was developed from the statement, without access to the full
paper. See [ShiftIdeals](../../lean/TopologyByExample/Theorems/ShiftIdeals)
and the [three applications](../../lean/TopologyByExample/OpenProblems/Resolved/ShiftIdeals.lean).

Write $O(p)$ for the closure of the right translates of a free ultrafilter on
a countable group, written additively. Suppose these closures strictly increase
along $p_n$. Choose $A_n$ in $p_{n+1}$ missing every translate of $p_n$,
using clopens. Include the finite set $K_n$ in $A_n$, where the $K_n$ exhaust
the group, contain zero, increase and satisfy $K_n+K_n⊆K_{n+1}$.
Let $d_n(t)$ be the least $k$ with $(t+K_k)∩A_n$ nonempty. This tends to
infinity along $p_j$ for $j≤n$, since each bounded neighbourhood is covered
by finitely many translates. It stays bounded along each translate of $p_{n+1}$.
Translation by a fixed element changes all the distances by a uniformly bounded
amount, by the exhaustion rule applied also to its inverse.

Set $b_n=1/(n+1)$ and
$R_n=(b_n-b_{n+1})(√(1+d_n)-1)/(n+1)$.
For each $t$ start with zeros beyond its entry into the exhaustion and work
backwards by the rule

$$w_n=\min(w_{n+1}+2,\max(0,R_n-w_{n+1})).$$

For fixed $j$ and shift, along $p_j$ the change in every $R_n$ for $n≥j$
is at most $b_n-b_{n+1}$. The denominator handles large indices and growth of
the distances handles the finitely many remaining square roots. The rule is
1-Lipschitz in each variable, so the change of $w_j$ is at most $b_j≤1$.

If $w_{n+1}$ is bounded along $p_{n+1}$, a common bound plus one works
on every translate, hence along $p_n$ by clopenness. If it tends to infinity
it does so on each translate. There $R_n$ is bounded, so $w_n$ is zero
on a large set on every translate, hence along $p_n$. Either way each
$w_n$ is bounded along $p_n$. The first case now always applies, so
$w_n=w_{n+1}+2$ along $p_n$. Induction gives $w_n≥k$ along $p_n$
for every $k$ simultaneously in $n$, losing at most one to translation
at each step. This contradicts boundedness at zero.

Every point therefore lies in a maximal orbit closure. Two intersecting
closures are comparable, by separating any incomparable generators with
clopens and resolving collisions between their countably many translates
in enumeration order. This gives uniqueness. Inversion transports the order
to principal left ideals of the ultrafilter semigroup. In particular there
are no strictly increasing sequences of such ideals, nor of idempotents in
their natural order. The negative answers for TBE-OP-2114, TBE-OP-2594 and
TBE-OP-3735 follow for the integers. The previous award for the equivalence
of the two chain questions stands.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
