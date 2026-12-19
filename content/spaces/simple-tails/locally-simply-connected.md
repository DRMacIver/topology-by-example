---
value: true
status: lean
lean: TopologyByExample.SimpleTails.localSimple
---
In the open subspace $Y$ the usual basic open boxes are convex and
therefore simply connected. We show that every open neighbourhood
$U$ of $p$ is simply connected by deforming paths in $U$ to $p$.

*Heights near $p$.* If a sequence converges to $p$, then for each
real $c$ all sufficiently late terms either equal $p$ or have height
greater than $c$. Otherwise take a subsequence in $Y$ of heights
at most $c$ and consider its projections onto $E$. If these have
a convergent subsequence, take $D$ to consist of the terms of
that projected subsequence and its limit. Otherwise take $D$ to
be the set of all the projections. In the second case $D$ is
closed, since a point in its closure outside $D$ would be the
limit of a subsequence by metrizability. In either case $D$ is
closed and countable. Thus $X\setminus(D\times(-\infty,c])$ is
an open neighbourhood of $p$ missing infinitely many terms, a
contradiction.

*Changing the tail of a sequence.* Choose an exceptional set $K$
for $U$. For each $n\in\mathbb{N}$ choose a nonzero real $v_n$
outside the countable set $\{x_n:x\in K\}$. For $0\le s\le1$
put
$$
w_n(s)=\min(1,ns),\qquad
F_s(x)_n=(1-w_n(s))x_n+w_n(s)v_n.
$$
The map $(s,x)\mapsto F_s(x)$ is continuous in each output
coordinate, hence continuous into $E$. We have $F_0(x)=x$.
For $s>0$ the sequence $F_s(x)$ agrees with $v$ from some index
onwards, so it lies outside both $B$ and $K$.

*Deforming a path.* For a continuous path $\gamma\colon[0,1]\to U$,
set $H(s,t)=p$ if $s=1$ or $\gamma(t)=p$. For $s<1$ and
$\gamma(t)=(x,h)$ put
$$
H(s,t)=\left(F_s(x),h+\frac{s}{1-s}\right).
$$
At $s=0$ this gives $\gamma(t)$. For $0<s<1$ the displayed point
lies in $U$ because $F_s(x)\notin K$.

Continuity follows from the formula wherever $s<1$ and
$\gamma(t)\in Y$. At the remaining points test along a sequence
$(s_i,t_i)\to(s,t)$ in the square. Terms giving $H(s_i,t_i)=p$
already have the required value. If $\gamma(t)=p$, the terms with
$s_i=0$ converge to $p$ by continuity of $\gamma$. For terms with
$0<s_i<1$ and $\gamma(t_i)\in Y$, the original heights tend to
positive infinity by the first step, and the deformation only
increases them. If instead $\gamma(t)\in Y$ and $s=1$, the original
heights converge to a finite value, while $s_i/(1-s_i)$ tends to
positive infinity along terms with $s_i<1$. In both cases the
deformed points with $0<s_i<1$ in $Y$ have projections outside
$B$ and heights tending to positive infinity. The second
neighbourhood condition gives convergence to $p$.

Applying this deformation to constant paths gives paths from each
point of $U$ to $p$. Applying it to loops based at $p$ contracts
them while fixing both endpoints. Thus $U$ is path connected
with trivial fundamental group at $p$, hence simply connected.
$\blacksquare$
