---
name: 'A locally constant choice of centres'
order: 10
status: lean
lean: TopologyByExample.RankedP.countable_centres
---
## Statement

Give the set $X$ of all countable subsets of $W$ the topology
of agreement on countable sets. For any assignment $x\mapsto U_x$
of an open neighbourhood to each point, there is a locally constant
map $p:X\to X$ with $p^2=p$ and $x\in U_{p(x)}$ for each $x$.

## Proof

Choose a countable test $K(S)$ at each $S$ such that agreement
with $S$ on $K(S)$ implies membership in $U_S$.

Given $x$, run through the countable ordinals. At each stage
let $S$ consist of the elements recorded earlier. Inspect $K(S)$
and record all elements of $x\cap K(S)$. Let $p(x)$ consist of
all elements ever recorded.

Since $p(x)\subseteq x$ is countable, the first stages recording
its elements are bounded below $\omega_1$. From then on the test
is always $K(p(x))$. Thus the set $H$ of all inspected coordinates
is countable. On $H$ the sets $x$ and $p(x)$ agree, so in particular
$x\in U_{p(x)}$.

Any $y$ agreeing with $x$ on $H$ gives exactly the same tests and
records by induction. Hence $p$ is locally constant. Taking
$y=p(x)$ gives $p^2=p$. $\blacksquare$
