---
name: "Alexandrov, Injectively path connected implies Locally injectively path connected"
kind: implication
hypotheses: [alexandrov, injectively-path-connected]
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) [injectively path connected](../properties/injectively-path-connected.md) space is [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Let $X$ be an Alexandrov injectively path connected space, let $x \in X$, and let $V$ be
the least open neighbourhood of $x$. Every open set containing $x$ contains $V$, so it
is enough to show that $V$ is injectively path connected. Let $y$ and $z$ be distinct
points of $V$, and let $\gamma : [0,1] \to X$ be an injective path from $y$ to $z$. If
$\gamma$ stays in $V$, there is nothing to do, so suppose that $\gamma(t_0) \notin V$
for some $t_0$.

*If $y \ne x$, there is an injective path in $V$ from $y$ to $x$ whose other points all
lie in $\gamma([0, t_0))$ and differ from $x$.* The set
$$E = \gamma^{-1}(X \setminus V) \cup \gamma^{-1}(\{x\})$$
is closed, since its first part is closed and its second has at most one point. It
contains $t_0$ and not $0$, so it has a least element $\alpha$, and
$0 < \alpha \le t_0$. Put $\delta(s) = \gamma(\alpha s)$ for $0 \le s < 1$ and
$\delta(1) = x$. For $s < 1$ the point $\delta(s)$ lies in $V \setminus \{x\}$, so
$\delta$ is an injective map into $V$. Let $G$ be open in $X$. If $x \in G$, then
$V \subseteq G$ and $\delta^{-1}(G) = [0,1]$. If $x \notin G$, then $\delta^{-1}(G)$ is
the set of $s < 1$ with $\gamma(\alpha s) \in G$, which is open in $[0,1]$. So
$\delta$ is continuous.

*If $z \ne x$, there is an injective path in $V$ from $z$ to $x$ whose other points all
lie in $\gamma((t_0, 1])$ and differ from $x$.* Apply the previous paragraph to the
reversed path $t \mapsto \gamma(1 - t)$.

If $z = x$, the first path joins $y$ to $z$, and if $y = x$, the reverse of the second
does. If neither is $x$, follow the first path from $y$ to $x$ and then the second in
reverse from $x$ to $z$. The sets $\gamma([0, t_0))$ and $\gamma((t_0, 1])$ are disjoint
because $\gamma$ is injective, so the two paths meet only at $x$, and the
concatenation is an injective path in $V$ from $y$ to $z$. $\blacksquare$
