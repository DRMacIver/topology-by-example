---
value: false
status: lean
lean: TopologyByExample.FranklinRajagopalanPoint.not_semiregularSpace
---
We use the notation of the definition of $Z$: the tower is indexed by the ordinals
below $\tau$, the *indices*; $C_\alpha$ and the basic sets $B(\gamma, \alpha, F)$ are
those of the Franklin–Rajagopalan space $X$; and the sets $N(\alpha, F)$ form a
neighbourhood base at $\infty$.

We show that no regular open set $V$ satisfies $\infty \in V \subseteq N(0, \emptyset)$;
since $N(0, \emptyset)$ is an open neighbourhood of $\infty$, the regular open sets then
do not form a base, and $Z$ is not
[semiregular](../../properties/semiregular.md).

Suppose that $V$ is regular open with $\infty \in V \subseteq N(0, \emptyset)$. Being
open, $V$ contains some $N(\alpha', F)$. By the result that
[the closure of every neighbourhood of $\infty$ contains a final segment of the indices](results/closure-of-neighbourhood.md),
there is an index $\alpha$ such that every index above $\alpha$ lies in $\overline{V}$.
Let $\delta$ be the larger of $\alpha$ and $\alpha'$, and let $\beta > \delta$ be an index,
which exists since $\tau$ has no greatest element. The set
$G = F \cup (C_{\alpha'} \setminus C_\delta)$ is finite, by property 2 of the sets
$C_\alpha$, since $\alpha' \le \delta$. We show that the basic set $B(\delta, \beta, G)$,
an open neighbourhood of $\beta$ in $X$ and so in $Z$, lies in $\overline{V}$. Its indices
are above $\delta \ge \alpha$, so they lie in $\overline{V}$. A natural number $n$ in it
lies outside $C_\delta$ and outside $G$; hence $n \notin C_{\alpha'}$, since
$C_{\alpha'} \subseteq C_\delta \cup G$, and $n \notin F$. So $n \in N(\alpha', F) \subseteq V$.

Hence $\beta \in \operatorname{int} \overline{V} = V \subseteq N(0, \emptyset)$, which is
impossible, since $N(0, \emptyset)$ contains no index. $\blacksquare$
