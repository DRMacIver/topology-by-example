---
name: 'A countable intersection describing a graph'
kind: general
concerns: {properties: [polish, second-countable]}
status: lean
lean: TopologyByExample.isGδ_graph_closure_of_open_hits
---
## Statement

Let $F$ assign to each point of a space $X$ a subset of a second
countable perfectly normal space $Y$. Suppose that
$H_V=\{x:F(x)\cap V\ne\varnothing\}$ is open for each open $V\subseteq Y$.
Then $\{(x,y):y\in\overline{F(x)}\}$ is a $G_\delta$ in $X\times Y$.

## Proof

Take a countable base $\mathcal B$ of $Y$. Membership in the graph
means that whenever $y$ belongs to a basic open set, $F(x)$ meets it.
Thus the graph is
$$
\bigcap_{V\in\mathcal B}\bigl((X\times(Y\setminus V))\cup(H_V\times Y)\bigr).
$$
The first set in each union is a $G_\delta$ by perfect normality of $Y$,
and the second is open. A finite union of $G_\delta$ sets is $G_\delta$. $\blacksquare$
