---
name: '$C$-spaces are basically disconnected'
kind: implication
hypotheses: [c-space]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.SatF.basicallyDisconnected_of_cSpace
---
## Statement

Every $C$-space is basically disconnected. In fact every cozero set of a $C$-space is clopen.

## Proof

Let $X$ be a $C$-space and $f : X \to \mathbb{R}$ continuous. If $y \in \overline{\{z\}}$, then
$f(y) \in \overline{\{f(z)\}} = \{f(z)\}$, so $f$ takes the same value at any two points comparable in
the specialisation order.

Fix $x \in X$. Applying the definition of a $C$-space to the open set $X$ gives $y$ with
$x \in \operatorname{int}(\uparrow y)$. Every point $z$ of $\uparrow y$ satisfies $y \in
\overline{\{z\}}$, hence $f(z) = f(y)$. So $f$ is constant on a neighbourhood of $x$, with value $f(x)$.
Thus every continuous real function on $X$ is locally constant.

If $U$ is a cozero set, say $U = \{f \neq 0\}$, then both $U$ and its complement $\{f = 0\}$ are open,
since $f$ is locally constant. So $U$ is clopen, and $\overline{U} = U$ is open. $\blacksquare$
