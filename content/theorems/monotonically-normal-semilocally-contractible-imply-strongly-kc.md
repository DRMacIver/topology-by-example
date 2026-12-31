---
name: 'Semilocally contractible monotonically normal spaces are strongly KC'
kind: implication
hypotheses: [monotonically-normal, semilocally-contractible]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.MonotoneContraction.stronglyKC
---
## Statement

Every [semilocally contractible](../properties/semilocally-contractible.md)
[monotonically normal](../properties/monotonically-normal.md) space is
[strongly KC](../properties/strongly-kc.md).

## Proof

Let $m$ be a monotone normality operator on $X$. Suppose that $C$ is
[countably compact](../properties/countably-compact.md) and that
$p\in\overline C\setminus C$. Take an open neighbourhood $W$ of $p$
with a contraction in $X$,
$$
H:[0,1]\times W\longrightarrow X,\qquad H(0,x)=x,\quad H(1,x)=q.
$$
By regularity, intersecting $C$ with a closed neighbourhood of $p$
contained in $W$ gives a countably compact set still accumulating at
$p$. Work with this smaller $C$ in $W$.

**The path of $p$.** Let $L=H([0,1]\times\{p\})$. The set of times
at which $H(t,p)\ne p$ is open in $[0,1]$, hence a countable union of
compact sets. Taking their images writes $L\setminus\{p\}$ as a union
of compact sets $E_n$ missing $p$. These are closed in $X$.

Fix a dense sequence of times $t_n$ and write $f_n(x)=H(t_n,x)$.
For $x\in W\setminus L$, choose an open neighbourhood $U_x$ in $X$
with $\overline{U_x}\cap L=\varnothing$. For some $n$ we have
$$
f_n(x)\ne x,\qquad f_n(x)\in U_x\cap m(x,U_x).
$$
Indeed, the path from $x$ to $q\ne x$ must meet the indicated
neighbourhood away from $x$. Otherwise the inverse image of $\{x\}$
would be a nonempty proper clopen subset of $[0,1]$. The successful
times form a nonempty open set.

**Deciding fixed points.** Starting with $C_0=C$, construct decreasing
sets $C_n$ relatively closed in $C$, each with $p$ in its closure.
At stage $n$ the fixed point set $F_n$ of $f_n$ is closed in $W$.
If $p\in\overline{C_n\cap F_n}$, keep $C_n\cap F_n$. Otherwise
intersect $C_n$ with a closed neighbourhood of $p$ missing
$\overline{C_n\cap F_n}$. In both cases intersect further with a
closed neighbourhood of $p$ missing $E_n$ to obtain $C_{n+1}$.

Put $D=\bigcap_n C_n$. This set is countably compact and
$p\in\overline D$. Indeed, any neighbourhood of $p$ contains a closed
neighbourhood $K$ of $p$, and the decreasing nonempty relatively closed
sets $K\cap C_n$ have nonempty intersection by countable compactness.
Now $D$ misses $L$ and each $f_n$ either fixes all of $D$ or fixes no
point of $D$.

**A finite cover at each moving time.** Fix $f=f_n$ with no fixed
point on $D$. Let
$$
T=\{x\in D:f(x)\in U_x\cap m(x,U_x)\}.
$$
We claim that finitely many of the open sets $f^{-1}(U_x)$, $x\in T$,
cover $T$. Otherwise choose $x_i\in T$ successively so that
$f(x_j)\notin U_{x_i}$ for $i<j$. The sequence has a cluster point
$z\in D$. Choose disjoint open neighbourhoods $P$ of $z$ and $Q$ of
$f(z)$. By continuity some $x_i$ lies in $P$ with
$f(x_i)\in m(f(z),Q)$. Since $f(x_i)\in m(x_i,U_{x_i})$ and
$x_i\notin Q$, the operator forces $f(z)\in U_{x_i}$. Continuity now
gives $j>i$ with $f(x_j)\in U_{x_i}$, a contradiction.

The resulting countable family of open sets covers $D$, since each
point has a successful moving time. Every member has closure missing
$p$, because $f_n(p)\in L$ and each $\overline{U_x}$ misses $L$.
A finite subcover would therefore contradict $p\in\overline D$.
$\blacksquare$
