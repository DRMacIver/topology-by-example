---
name: Continuous maps into Hausdorff biconnected spaces
kind: general
concerns: {properties: [biconnected, t2, connected, locally-connected]}
status: lean
lean: TopologyByExample.BiconnectedSpace.eq_of_continuous
---
## Statement

If $D$ is [connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md), and $X$ is
[Hausdorff](../properties/t2.md) and [biconnected](../properties/biconnected.md),
then $f(x) = f(y)$ for every continuous map $f : D \to X$ and every $x, y \in D$.

## Proof

Suppose for a contradiction that $f : D \to X$ takes two distinct values $a = f(x)$ and $b = f(y)$. We claim that every open neighbourhood $U$ of $a$ contains a connected subset with at least two points. If not, then for every $z \in f^{-1}(\{a\})$, local connectedness of $D$ yields a connected open neighbourhood $W$ of $z$ inside $f^{-1}(U)$; its image $f(W)$ is a connected subset of $U$ containing $a$, so it must be $\{a\}$, giving $W \subseteq f^{-1}(\{a\})$. Hence $f^{-1}(\{a\})$ is open in $D$. Since $X$ is Hausdorff, $\{a\}$ is closed in $X$ and $f^{-1}(\{a\})$ is also closed in $D$. Because $x \in f^{-1}(\{a\})$ and $y \notin f^{-1}(\{a\})$, this contradicts the connectedness of $D$.

Exchanging the roles of $a$ and $b$ shows that every open neighbourhood of $b$ also contains a connected subset with at least two points. Since $X$ is Hausdorff, $a$ and $b$ have disjoint open neighbourhoods, which therefore contain disjoint connected subsets of $X$ each having at least two points. This contradicts the [disjoint-subset criterion for biconnectedness](disjoint-connected-subsets-of-biconnected.md). $\blacksquare$
