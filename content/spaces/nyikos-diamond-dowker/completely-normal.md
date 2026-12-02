---
value: true
status: lean
lean: instance
references:
- {source: nyikos-1999-dowker, locator: "Section 1, pp. 264–271"}
---
## Proof

It suffices to show that every open subspace $U$ is normal.
By the [horizontal closure property](results/ladder-closure.md), the intersection
of $U$ with any horizontal line is countable or co-countable in that line.

If all these intersections are uncountable, $X\setminus U$ is countable.
The [countable clopen envelopes](results/countable-envelopes.md), together with
normality of $X$, imply that $U$ is normal: enclose $X\setminus U$ in a countable
clopen set $Z$. The part $U\cap Z$ is a countable locally compact Hausdorff space,
and $X\setminus Z$ is a closed subspace of a normal space. They are disjoint
clopen pieces of $U$.

Otherwise let $k$ be the first height where $U$ has countable intersection.
The complement on that line is uncountable. Its closure contains an upper-right
rectangle, so all points of $U$ at heights at least $k$ occur before some boundary
$\lambda$. The set $G_{\lambda,k}$ contains these points. Consequently
$U\cap G_{\lambda,k}$ is countable and clopen in $U$, while
$U\setminus G_{\lambda,k}$ is an open subspace of $H_k$ with countable complement
there. The latter complement is countable because each lower horizontal line
omits only countably many points and $G_{\lambda,k}$ is countable.
By [normality and countable clopen envelopes in $H_k$](results/finite-height-normality.md),
this second piece is normal by the preceding clopen decomposition argument.
The first piece is countable and locally compact Hausdorff, hence normal.
Their clopen union is normal. $\blacksquare$
