---
name: The images of the two sides of a leaf
order: 2
status: lean
lean: TopologyByExample.TranscendentalSplitTorus.two_sides
---
## Statement

Let $f\colon X\to X$ be continuous, and let $g\colon X\to T$ be the composition of $f$ with the projection.

1. For every $z\in T$ there is a number $j\in\mathbb R$ with $g(z,-)=g(z,+)+v(j)$.
2. For $0<\varepsilon\le\frac14$ there is a nonempty open interval $I\subseteq\mathbb R$ such that for every $t\in I$ the number $j$ for $z=u(t)$ can be chosen with $|j|\le2\varepsilon$.

## Proof

We use the norm and the facts 1 and 2 in the [proof on leaves](leaves.md). The map $v$ is injective, because $\alpha$ is irrational.

*Claim A: for every $\varepsilon>0$ there is a finite set $Z\subseteq T$ such that $\|g(z,-)-g(z,+)\|<\varepsilon$ for every $z\in T$ that lies on none of the segments $\{y+v(s):|s|<1\}$ with $y\in Z$.* For every $y\in T$ choose $\delta\in(0,1)$ such that $g$ differs by less than
$\varepsilon/2$ from $g(y,+)$ on $B_\delta(y,+)$, and from $g(y,-)$ on $B_\delta(y,-)$. By fact 1 all points near $y$ have the form $z=y+v(s)+u(t)$ with $|s|,|t|<\delta$. If $t=0$, then $z$ lies on the segment of $y$. If $t\ne0$, then both sides of $z$ belong to the same one of the two sets, and
$\|g(z,-)-g(z,+)\|<\varepsilon$. Since $T$ is compact, finitely many points $y$ suffice.

*Claim B: statement 1 holds. Let $0<\varepsilon\le\frac14$, and let $Z$ be as in claim A. If one of the half-leaves $\{z+v(s):s\ge0\}$ and $\{z-v(s):s\ge0\}$ meets none of the segments of $Z$, then $j$ can be chosen with $|j|\le2\varepsilon$.* Let $d=1$ or $d=-1$. By the theorem on [leaves](leaves.md) there is a continuous function
$\eta\colon[0,\infty)\to\mathbb R$ with $\eta(0)=0$ such that for $e=g(z,-)-g(z,+)$
$$
e+v(\eta(s))=g(z+v(ds),-)-g(z+v(ds),+)\qquad(s\ge0).
$$
As $v$ is injective, the parameters at which a leaf lies on a given segment form a bounded set. So by claim A the right side tends to $0$ for $s\to\infty$.

Suppose that its norm is less than $\varepsilon\le\frac14$ for all $s\ge r$. Then $|\eta(s)-\eta(r)|<2\varepsilon$ for all $s\ge r$. Otherwise there is an $s\geq r$ with $|\eta(s)-\eta(r)|=2\varepsilon\le\frac12$. The first coordinate shows that
$\|v(\eta(s)-\eta(r))\|\ge2\varepsilon$. But this is the norm of the difference of two elements of norm less than $\varepsilon$.

It follows that $\eta(s)$ converges to a number $L$ for $s\to\infty$, and $e+v(L)=0$. So $j=-L$ satisfies statement 1. If the half-leaf for $d$ meets none of the segments, then we can take $r=0$, and $|L|=|L-\eta(0)|\le2\varepsilon$.

*Claim C: for every finite set $Z\subseteq T$ there is a nonempty open interval $I$ such that for every $t\in I$ one of the two half-leaves that start at $u(t)$ meets none of the segments of $Z$.* Suppose that both half-leaves for $u(t)$ meet segments. Then there are $y,y'\in Z$ and real numbers $r<1$ and $r'>-1$ with
$$
u(t)=y+v(r)=y'+v(r').
$$
Since $v$ is injective, $r-r'$ depends only on $y$ and $y'$. So $r$ belongs to a bounded interval that depends only on $y$ and $y'$. The first coordinate of $y+v(r)$ is $0$, and this leaves finitely many possibilities for $r$. So there are only finitely many such points $u(t)$. The corresponding numbers $t$ form
a closed countable set, and there is an interval in its complement.

Statement 2 follows from the claims. $\blacksquare$
