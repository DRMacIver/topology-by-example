---
value: false
status: lean
lean: TopologyByExample.CoherentContinuum.not_bihomogeneousSpace
---
The space is a [connected](connected.md) linearly ordered space, so every homeomorphism is strictly increasing or strictly
decreasing. A homeomorphism that exchanges two points is decreasing. We show that there is no decreasing homeomorphism
$h$.

*Points inside a node.* Let $z\in N_\delta$. Say that a cut $y$ lies *inside* $z$ at level $\delta$ if $y$ contains one but not all of the nodes that
agree with $z$ below $\delta$. We use three facts.

- (a) Let $y$ lie inside $z\in N_\delta$ and $y'$ inside $w\in N_\eta$, and suppose that for some $i<\min(\delta,\eta)$ the nodes $z,w$ agree below
  $i$ and $z(i)<w(i)$. Then $y<y'$. Indeed, each node that agrees with $z$ below $\delta$ is less than each node that agrees with $w$
  below $\eta$. Some node of the first kind is not in $y$, and some node of the second kind is in $y'$.
- (b) For every $\delta$ some $z\in N_\delta$ has the property that all points of some nonempty open interval lie inside $z$. Let
  $z\in N_\delta$, and let $z'$ agree with $z$ except that $z'(\delta)=1$. Consider a cut $y$ strictly between $\{x:x<z\}$ and $\{x:x<z'\}$.
  Then $z\in y$ and $z'\notin y$.
- (c) For every $\delta$ every nonempty open interval $(p,q)$ contains a point that lies inside some $z\in N_\delta$. Choose
  $a\in q\setminus p$ and $b\in q$ with $a<b$. By [step (1) of the proof of strong local
  homogeneity](strongly-locally-homogeneous.md) there are $\eta\ge\delta$ and $c\in N_\eta$ such that all functions that agree with $c$
  below $\eta$ lie strictly between $a$ and $b$. Let $c'$ agree with $c$ except that $c'(\eta)=1$. The cut $\{x:x<c'\}$ lies in
  $(p,q)$, and it contains $c$ and not $c'$. Both agree below $\delta$ with $z=c|\delta\in N_\delta$.

*Choices at each level.* Let $\delta<\omega_1$. By (b) there is an open interval all of whose points lie inside some
$z_\delta\in N_\delta$. Its image under $h$ is a nonempty open interval, and by (c) it contains a point inside some
$w_\delta\in N_\delta$. So there is a point $y_\delta$ inside $z_\delta$ such that $h(y_\delta)$ lies inside $w_\delta$.

*Pressing down.* Let $\delta$ be a limit ordinal. The nodes $z_\delta$ and $w_\delta$ differ at only finitely many places below $\delta$, so there
is $f(\delta)<\delta$ such that they agree at all $\xi$ with $f(\delta)<\xi<\delta$. By [Fodor's lemma](../../glossary/club-and-stationary-sets.md)
there are $\gamma<\omega_1$ and an uncountable set $S$ of limit ordinals with $f(\delta)=\gamma$ for all $\delta\in S$. All members of $S$ are greater than $\gamma+1$.
There are only countably many pairs in $N_{\gamma+1}\times N_{\gamma+1}$. So there is an uncountable set $F\subseteq S$ such that the pair
$(z_\alpha|(\gamma+1),w_\alpha|(\gamma+1))$ is the same for all $\alpha\in F$.

*Contradiction.* By [step (2) of the proof of strong local homogeneity](strongly-locally-homogeneous.md) there are $\alpha<\beta$ in $F$
such that the least place $i$ where $z_\alpha$ and $z_\beta$ differ is less than $\alpha$. By the choice of $F$ we have $i>\gamma$. The
functions $w_\alpha$ and $w_\beta$ agree at the places $\xi\le\gamma$ by the choice of $F$. At the places $\xi$ with $\gamma<\xi\le i$ we have
$w_\alpha(\xi)=z_\alpha(\xi)$ and $w_\beta(\xi)=z_\beta(\xi)$. So $i$ is also the least place where $w_\alpha$ and $w_\beta$ differ, and
$w_\alpha(i)<w_\beta(i)$ if and only if $z_\alpha(i)<z_\beta(i)$. By (a), $y_\alpha<y_\beta$ if and only if $h(y_\alpha)<h(y_\beta)$. As
$y_\alpha\ne y_\beta$ by (a), this contradicts the assumption that $h$ is decreasing. $\blacksquare$
