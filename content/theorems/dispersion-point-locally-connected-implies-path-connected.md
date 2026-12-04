---
name: Locally connected spaces with a dispersion point are path connected
kind: implication
hypotheses: [has-dispersion-point, locally-connected]
conclusion: path-connected
status: lean
lean: TopologyByExample.pathConnectedSpace_of_hasDispersionPoint_locallyConnected
---
## Statement

Every [locally connected](../properties/locally-connected.md) space that
[has a dispersion point](../properties/has-dispersion-point.md) is
[path connected](../properties/path-connected.md).

## Proof

Let $X$ be a locally connected space with a dispersion point $p \in X$, so $X$ is connected and
$X \setminus \{p\}$ is totally disconnected.

We first show that every point $x \in X$ satisfies either $p \in \overline{\{x\}}$ or
$x \in \overline{\{p\}}$. This is immediate when $x = p$. Otherwise $x \ne p$, and since
$X \setminus \{p\}$ is totally disconnected, every connected subset of $X \setminus \{p\}$ is at
most a singleton. In particular, if $y \in \overline{\{x\}} \setminus \{p\}$, then $\{x, y\}$ is
connected and lies in $X \setminus \{p\}$, so $y = x$; hence $\overline{\{x\}} \subseteq \{x, p\}$.
If $p \notin \overline{\{x\}}$ and $x \notin \overline{\{p\}}$, then $\{x\}$ is closed in $X$ and
$V = X \setminus \overline{\{p\}}$ is an open neighbourhood of $x$ contained in
$X \setminus \{p\}$. Because $X$ is locally connected, the connected component $C$ of $x$ in $V$
is open in $X$, connected, and contained in $X \setminus \{p\}$, forcing $C = \{x\}$. Thus $\{x\}$
is a nonempty proper clopen subset of $X$, contradicting connectedness.

Now for any $x \in X$, if $p \in \overline{\{x\}}$, the map $\gamma : [0, 1] \to X$ sending
$1 \mapsto p$ and every $t \in [0, 1)$ to $x$ is continuous (the preimage of an open set
containing $p$ is $[0, 1]$ since it must also contain $x$, and otherwise is $[0, 1)$ or
$\emptyset$) and joins $x$ to $p$. Symmetrically, if $x \in \overline{\{p\}}$, reversing the
roles of $x$ and $p$ yields a continuous path from $p$ to $x$. Hence every point of $X$ is joined
by a path to $p$, and therefore any two points of $X$ are joined by a path. $\blacksquare$
