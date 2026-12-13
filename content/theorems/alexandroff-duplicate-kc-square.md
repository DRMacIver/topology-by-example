---
name: KC square and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: kc-square
status: lean
lean: TopologyByExample.AlexandroffDuplicate.kcSquare_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has a
[KC square](../properties/kc-square.md) if and only if $X$ has a KC square.

## Proof

A space has a KC square if and only if every compact subset is closed and Hausdorff.

*If $X$ has a KC square.* Then $X$ is [KC](../properties/kc-space.md), so $D(X)$ is
[KC](alexandroff-duplicate-kc-space.md); in particular every compact subset $K \subseteq D(X)$
is closed. To see that $K$ is Hausdorff, let $a, b \in K$ be distinct. If $a = o(x)$, the
clopen singleton $\{o(x)\}$ and its complement separate $a$ and $b$ in $K$; similarly if
$b = o(y)$. If $a = i(x)$ and $b = i(y)$ with $x \ne y$, then $p[K]$ is compact in $X$,
hence Hausdorff, so $x$ and $y$ have disjoint open neighbourhoods in $p[K]$ whose
preimages under $p|_K : K \to p[K]$ separate $a$ and $b$ in $K$.

*If $D(X)$ has a KC square.* Let $K \subseteq X$ be compact. Then $i[K]$ is compact in
$D(X)$, hence closed and Hausdorff. Pulling back along the embedding $i : X \to D(X)$
shows that $K$ is closed and Hausdorff. $\blacksquare$
