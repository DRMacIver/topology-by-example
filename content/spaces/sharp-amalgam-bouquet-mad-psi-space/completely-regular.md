---
value: true
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamPsi.completelyRegularSpace
---
## Proof

The $\Psi$-space is [zero-dimensional](../mad-psi-space/zero-dimensional.md), hence
[completely regular](../../theorems/zero-dimensional-implies-completely-regular.md). Let $x \in X$ and let $W$ be a
neighbourhood of $x$; we find a continuous $F \colon X \to [0, 1]$ with $F(x) = 1$ vanishing off $W$.

*$x = b \in B$.* Take a collar $C(U, V) \subseteq W$, a continuous $f$ on $B$ with $f(b) = 1$ vanishing
off $V$, and a continuous $g$ on $Y$ with $g(y_0) = 1$ whose support lies in a closed set contained in
$U$. Put $F(\iota_d(y)) = f(d)\,g(y)$. This is well defined because $g$ vanishes at every shared port,
and it vanishes on a neighbourhood $\pi^{-1}(O)$ of each shared port.

*$x = k \in K$.* Put $F = g \circ \pi$, where $g$ is a continuous function on $Y$ with $g(k) = 1$
vanishing off a neighbourhood $U$ of $k$ with $\pi^{-1}(U) \subseteq W$.

*$x = \iota_b(y)$, $y \notin P$.* Take a bump function $g$ at $y$ supported in a closed subset of $Y$
which misses $P$ and is carried by $\iota_b$ into $W$, let $F = g$ on the copy indexed by $b$, and let $F = 0$ elsewhere. $\blacksquare$
