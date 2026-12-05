---
value: true
status: lean
lean: instance
---
Suppose that $G$ is partitioned into two nonempty relatively closed sets $A$
and $B$. Let $P$ and $Q$ be their projections onto the real line, and put
$$M=\overline P\cap\overline Q,$$
where the closures are taken in the Euclidean topology. Since $P\cup Q=\mathbb R$
and both sets are nonempty, connectedness of $\mathbb R$ implies $M\ne\varnothing$.
At each irrational number $x$, [continuity of $g$](results/continuity-points.md)
and relative closedness of $A$ and $B$ prevent $x$ from belonging to both closures.
Thus $M$ is a countable closed subset of $\mathbb R$.

The Baire theorem gives an isolated point $t$ of $M$: otherwise its singletons
would be closed nowhere dense sets covering the nonempty complete space $M$.
Choose $\varepsilon>0$ so that $(t-\varepsilon,t+\varepsilon)\cap M=\{t\}$.
Exchanging the roles of $A$ and $B$ if necessary, suppose $(t,g(t))\in A$.
The [bilateral approach to each graph point](results/bilateral-approach.md) and
relative openness of $A$ give $a<t<b$ within this interval with
$(a,g(a)),(b,g(b))\in A$.

The closed sets $\overline P$ and $\overline Q$ cover $[a,b]$ and meet there
only at $t$. Connectedness of $[a,t)$ and $(t,b]$, with the chosen endpoints
in $P$, implies $[a,b]\subseteq\overline P$. Therefore no point of
$(a,b)\setminus\{t\}$ belongs to $Q$, since it would also belong to $M$.
The point $t$ does not belong to $Q$ either. This contradicts
$t\in\overline Q$. Hence $G$ is connected. $\blacksquare$
