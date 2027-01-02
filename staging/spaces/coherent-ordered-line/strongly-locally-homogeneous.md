---
value: true
status: lean
lean: TopologyByExample.CoherentContinuum.stronglyLocallyHomogeneousSpace
---
We show that for any $q,r$ in an open interval $(l,u)$ of $X$ there is a homeomorphism that takes $q$ to $r$ and fixes all points
outside $(l,u)$. The space has no end points: a cut $p$ contains some $x$ and misses some $y$, and the cuts below $x$ and below a
node greater than $y$ lie on the two sides of $p$. So the open intervals form a base.

*(1) Between nodes.* Let $a<b$ in $B$ and $\delta<\omega_1$. There are $\eta\ge\delta$ and $c\in N_\eta$ such that every function that agrees with
$c$ below $\eta$ lies strictly between $a$ and $b$. Let $i$ be the least place where $a$ and $b$ differ. One of the two is a node of a level greater than
$i$, since otherwise $a(i)=b(i)=0$. So their common restriction to $i$ differs from $e_i$ only finitely often. Choose a rational number $s$
with $a(i)<s<b(i)$ and some $\eta\geq\delta$ with $\eta>i$. Let $c$ agree with $a$ below $i$, let $c(i)=s$, let $c$ agree with $e_\eta$ between $i$ and
$\eta$, and let $c$ vanish from $\eta$ on. By coherence $c\in N_\eta$.

*(2) Splitting.* Let $F\subseteq\omega_1$ be unbounded and $z_\alpha\in N_\alpha$ for $\alpha\in F$. There are $\alpha<\beta$ in $F$ such that the least
place where $z_\alpha$ and $z_\beta$ differ is less than $\alpha$. Otherwise $z_\beta$ agrees with $z_\alpha$ below $\alpha$ for all $\alpha<\beta$ in $F$, and
there is a function $b:\omega_1\to\mathbb Q$ that agrees with $z_\alpha$ below $\alpha$ for all $\alpha\in F$. By coherence, $b$ differs from
$e_\delta$ at only finitely many places below $\delta$, for every $\delta$. Some rational number $s$ is the value of $b$ at uncountably
many places, so there is $\delta<\omega_1$ with $b(\xi)=s$ for infinitely many $\xi<\delta$. Then $e_\delta(\xi)=s$ for infinitely many
$\xi<\delta$, a contradiction.

*(3) Resolved cuts.* Say that a cut $p$ is *resolved* at $\delta$ if for all nodes $a$ of level at least $\delta$ we have $a\in p$ if and only if
$a|\delta\in p$. Then two nodes of level at least $\delta$ that agree below $\delta$ are both in $p$ or both outside $p$. So $p$ is also resolved at all
$\eta\ge\delta$.

Every cut $p$ is resolved at some $\delta$. Otherwise for every $\delta$ there is $z_\delta\in N_\delta$ such that $p$ contains one but not all of
the nodes that agree with $z_\delta$ below $\delta$. Take $\alpha<\beta$ and $i<\alpha$ from (2), where $z_\alpha$ and $z_\beta$ agree below $i$ and differ at
$i$. Suppose that $z_\alpha(i)<z_\beta(i)$. Then every node that agrees with $z_\alpha$ below $\alpha$ is less than every node that agrees with
$z_\beta$ below $\beta$. As $p$ contains a node of the second kind, it contains all nodes of the first kind, a contradiction. The case
$z_\alpha(i)>z_\beta(i)$ is the same with $\alpha$ and $\beta$ exchanged.

*(4) Action of automorphisms.* Let $\sigma$ be an automorphism of the ordered set $N_\delta$, and let $B_\delta$ be the set of nodes of
level at least $\delta$. For $a\in B_\delta$ let $\sigma(a)$ agree with $\sigma(a|\delta)$ below $\delta$ and with $a$ from $\delta$ on. By coherence
$\sigma(a)\in B_\delta$. This defines an automorphism of $B_\delta$, whose inverse is given by $\sigma^{-1}$: let $a<b$ in $B_\delta$. If $a|\delta=b|\delta$, then
$\sigma(a)$ and $\sigma(b)$ agree below $\delta$ and keep the order of $a$ and $b$. Otherwise $a|\delta<b|\delta$, and
$\sigma(a|\delta)<\sigma(b|\delta)$ differ first at a place below $\delta$.

By (1) the set $B_\delta$ meets every open interval of $B$. So a cut is determined by its trace on $B_\delta$, and the automorphism $\sigma$ of
$B_\delta$ induces an automorphism $\hat\sigma$ of the ordered set $X$, given by
$\hat\sigma(p)=\{x\in B:x\le\sigma(a)\text{ for some }a\in p\cap B_\delta\}$. It satisfies
$$
\sigma(a)\in\hat\sigma(p)\iff a\in p\qquad(a\in B_\delta).
$$

*(5) Moving $q$ to $r$.* By (3) there is $\delta$ such that $l,u,q,r$ are resolved at $\delta$. Let $L,U,Q,R$ be their traces on
$N_{\delta+1}$. These are lower sets. As membership of a node in one of them does not depend on its value at $\delta$, none of them
has a greatest element and none of the complements has a least element. By (1) and the resolution at $\delta+1$ we get
$L\subsetneq Q\subsetneq U$ and $L\subsetneq R\subsetneq U$. So $Q\setminus L$, $R\setminus L$, $U\setminus Q$ and $U\setminus R$ are nonempty countable
dense orders without end points. By Cantor's theorem there are order isomorphisms $Q\setminus L\to R\setminus L$ and
$U\setminus Q\to U\setminus R$. Together with the identity outside $U\setminus L$ they form an automorphism $\sigma$ of $N_{\delta+1}$ that maps $Q$
onto $R$.

For $a\in B_{\delta+1}$ we have $a\in q$ if and only if $a|(\delta+1)\in Q$, if and only if $\sigma(a|(\delta+1))\in R$, if and only if
$\sigma(a)\in r$. So $\hat\sigma(q)=r$. Let $x\in X$ lie outside $(l,u)$. We show that $a\in x$ if and only if $\sigma(a)\in x$ for
$a\in B_{\delta+1}$, so that $\hat\sigma(x)=x$. This is clear if $\sigma(a)=a$. Otherwise $a|(\delta+1)$ and its image belong to $U\setminus L$, so $a$
and $\sigma(a)$ belong to $u$ and not to $l$. If $x\le l$, then neither belongs to $x$. If $x\ge u$, then both belong to $x$.
An automorphism of the order is a homeomorphism. $\blacksquare$
