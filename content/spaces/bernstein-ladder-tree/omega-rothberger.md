---
value: true
status: lean
lean: TopologyByExample.BernsteinLadderTree.omegaRothberger
---
Let $Z$ be the [ladder tree with countable exceptional sets](../countable-ladder-tree/index.md), built with the same
branches $b_\delta$, and let $D$ be its [Alexandroff duplicate](../../operators/alexandroff-duplicate.md). We construct a
continuous map from $D$ onto $X$.

*The map.* There are $\aleph_1$ countable limit ordinals $\delta>0$, so there is a bijection $g$ from the set of these
ordinals onto $\omega_1$. Let $f(x,0)=x$ for $x\in Z$. For the isolated points of $D$ let $f(t,1)=p_t$ for a node $t$ and
$f(b_\delta,1)=e_{g(\delta)}$. The map $f\colon D\to X$ is surjective.

*Continuity.* The points $(x,1)$ and the points $(b_\delta,0)$ have neighbourhoods on which there is nothing to check: the
former are isolated, and $\{(b_\delta,0),(b_\delta,1)\}$ is open, so $(b_\delta,0)$ is isolated as well. Let $t$ be a node
and $U\subseteq X$ an open set with $t\in U$. The set of all $\delta$ with $e_{g(\delta)}\notin U$ is
[countable](index.md), so it has an upper bound $\beta<\omega_1$. Let $W\subseteq Z$ consist of $t$ and of all points of
$Z$ in the sets $[t\alpha]$ with $\alpha>\beta$ and $[t\alpha]\subseteq U$. Only countably many $\alpha$ are excluded, so
$W$ is open in $Z$. We claim that $f$ maps every point of $D$ over $W$ other than $(t,1)$ into $U$. This is clear for
$(t,0)$. Let $x\in[t\alpha]$ with $\alpha$ as above. Then $f(x,0)=x\in U$. If $x$ is a node, then
$f(x,1)=p_x\in[t\alpha]\subseteq U$. If $x=b_\delta$, then $\alpha$ is a term of $b_\delta$, so $\delta>\alpha>\beta$ and
$f(x,1)=e_{g(\delta)}\in U$.

*Conclusion.* The space $Z$ is a [Lindelöf](../countable-ladder-tree/lindelof.md)
[P-space](../countable-ladder-tree/p-space.md), hence
[ω-Rothberger](../../theorems/lindelof-p-space-implies-omega-rothberger.md), and
[so is its duplicate](../../theorems/alexandroff-duplicate-selection-lift.md) $D$. Let $(\mathcal U_n)$ be ω-covers of $X$.
The families $\{f^{-1}(U):U\in\mathcal U_n\}$ are ω-covers of $D$. Choose $U_n\in\mathcal U_n$ such that the sets
$f^{-1}(U_n)$ form an ω-cover of $D$. Every finite subset of $X$ is the image of a finite subset of $D$, so the sets $U_n$
form an ω-cover of $X$. $\blacksquare$
