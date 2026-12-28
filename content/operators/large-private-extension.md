---
name: Large private extension
arity: 1
lean: 'TopologyByExample.LargePrivateExtension.Space {arg1}'
notation: 'L_{\mathfrak c}({arg1})'
phrase: the large private extension of {arg1}
---
## Definition

The **large private extension** $L_{\mathfrak c}(X)$ consists of a copy
$i(X)$ of $X$ and isolated points $d(x,r,A)$, called leaves, for
$x\in X$, $r\in\mathbb R$ and $A\subseteq\mathbb R$.
A set $U$ is open if $i^{-1}(U)$ is open in $X$ and for every
$i(x)\in U$ at most $\mathfrak c$ leaves over $x$ lie outside $U$.

The map $\pi$ sending $i(x)$ and all its leaves to $x$ is continuous
since the inverse image of an open set contains all the leaves over
each of its original points. Thus $i$ embeds $X$ as a closed subspace,
with continuous inverse given by the restriction of $\pi$.
Any set of at most $\mathfrak c$ leaves is clopen.
