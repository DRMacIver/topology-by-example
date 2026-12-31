---
name: 'A Tychonoff space is realcompact if it has a realcompact open subspace omitting at most one point'
kind: general
concerns:
  properties: [realcompact, tychonoff-space]
status: lean
lean: TopologyByExample.Alpha.realcompact_one_extension
---
## Statement

Let $Y$ be a [Tychonoff](../properties/tychonoff-space.md) space
with a [realcompact](../properties/realcompact.md) open subspace
$X$ whose complement has at most one point. Then $Y$ is realcompact.

## Proof

By the [evaluation criterion](realcompact-evaluation-criterion.md),
it suffices to show that every
[ultrafilter](../glossary/filter-and-ultrafilter.md) $p$ on $Y$
along which all continuous real functions have finite limits
converges in $Y$. Indeed, the continuous real functions embed the
Tychonoff space $Y$ into their product of real lines, and each
point of the closure of the image is the limit of the image of
such an ultrafilter.

If $Y=X$ there is nothing to prove. Suppose $Y\setminus X=\{w\}$
and $p$ does not converge to $w$. Choose an open neighbourhood $U$
of $w$ outside $p$. There is a continuous $h:Y\to[0,1]$ with
$h(w)=0$ and $h=1$ on $Y\setminus U$. Then
$g=\max(2h-1,0)$ vanishes on a neighbourhood of $w$ and is $1$
on $Y\setminus U$.

For each continuous $f:X\to\mathbb R$, the function $gf$ extends
continuously to $Y$ by zero at $w$. It agrees with $f$ on
$Y\setminus U\in p$. Thus every continuous real function on $X$
has a finite limit along the restriction of $p$ to $X$. The
evaluation image of $X$ is closed by realcompactness, so these
coordinate limits give a limit of the restricted ultrafilter in
$X$. This is also a limit of $p$ in $Y$. $\blacksquare$
