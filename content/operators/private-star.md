---
name: Private star
arity: 1
lean: TopologyByExample.PrivateStar {arg1}
notation: 'S({arg1})'
phrase: the private star of {arg1}
---
## Definition

The **private star** $S(X)$ adjoins a root $r$ to the
[private extension](private-extension.md) $P(X)$. Write $x_0,x_1$
for the leaves over $x\in X$ and put
$$
R=\{r\}\cup\{x_1:x\in X\}.
$$
A set is open when its trace on $P(X)$ is open and, if it contains
$r$, it contains $R$. These conditions are preserved by arbitrary
unions and finite intersections.

Thus $P(X)$ is an open subspace and $R$ is the least neighbourhood
of $r$. The original space $X$ is closed in $S(X)$, since its
complement is the union of $R$ and the open singletons $\{x_0\}$.

## Notes

The leaves $x_1$ [join the original points to the root](../theorems/private-star-paths.md).
The other leaves keep $R$ [regular open](../theorems/private-star-semiregular.md).
