---
name: Path-connected scattered spaces are strongly connected
kind: implication
hypotheses: [path-connected, scattered]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_scatteredSpace
---
## Statement

Every [path-connected](../properties/path-connected.md) [scattered](../properties/scattered.md)
space is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $X$ be a path-connected scattered space, let $f : X \to \mathbb{R}$ be continuous, and let
$x, y \in X$. Choose a continuous path $\gamma : [0, 1] \to X$ from $x$ to $y$, and extend it to a
continuous map $g : \mathbb{R} \to X$ by clamping inputs to $[0, 1]$.

Let $U \subseteq X$ be the union of all open subsets $W \subseteq X$ with the property that
$f \circ g$ is constant on every closed interval $[a, b] \subseteq \mathbb{R}$ satisfying
$g([a, b]) \subseteq W$. Then $U$ is open, and $U$ itself has this property: if
$g([a, b]) \subseteq U$, then every point of $[a, b]$ lies in an open subinterval mapped into one
of the constituent open sets $W$, so $f \circ g$ is locally constant on the connected interval
$[a, b]$ and therefore constant on $[a, b]$.

Suppose for contradiction that $X \setminus U$ is nonempty. Because $X$ is scattered, there is a
point $p \in X \setminus U$ isolated in $X \setminus U$, so there is an open neighbourhood $V$ of
$p$ with $V \cap (X \setminus U) = \{p\}$. Then $W' = U \cup V = U \cup \{p\}$ is open. Let
$[a, b] \subseteq \mathbb{R}$ satisfy $g([a, b]) \subseteq W'$. For every $t \in (a, b)$ with
$g(t) \in U$, continuity of $g$ yields rational numbers $q_1 < t < q_2$ such that
$g([q_1, q_2]) \subseteq U$, whence $f(g(t)) = f(g(q_1))$. Every other point $t \in [a, b]$ either
equals $a$ or $b$ or satisfies $g(t) = p$, so $(f \circ g)([a, b])$ is contained in the countable
set $\{f(g(a)), f(g(b)), f(p)\} \cup \{f(g(q)) : q \in \mathbb{Q}\}$. On the other hand,
$(f \circ g)([a, b])$ is a connected subset of $\mathbb{R}$, and any connected subset of
$\mathbb{R}$ with at least two points contains a nontrivial closed interval and is therefore
uncountable. Hence $f \circ g$ is constant on $[a, b]$. Thus $W'$ belongs to the defining family
of $U$, giving $p \in U$, a contradiction.

Therefore $U = X$. Taking $[a, b] = [0, 1]$ gives $f(x) = f(g(0)) = f(g(1)) = f(y)$. $\blacksquare$
