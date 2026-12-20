---
value: true
status: lean
lean: TopologyByExample.RankedSupports.lindelof
---
We use twice the fact that a rule assigning a countable set of
labels to each finite set admits a countable set closed under the
rule. Start with the empty set and at each step adjoin what the rule
assigns to every finite subset of the current set. After countably
many steps each finite subset of the union has already occurred at
some step.

**Approximating tuples.** Fix a bound $\rho\leq\omega_1$ and a
family $F$ of $m$-tuples of admitted labels of rank less than
$\rho$. We find a countable set $C$ of labels with the following
property. Suppose $F$ has a tuple entirely outside $C$ and $a$ is
admitted with
$$
r(d)<r(a)\qquad(d\in C,\ r(d)<\rho).
$$
Then $F$ has a tuple entirely inside $C$ and avoiding $S(a)$.

First take a countable $H$ closed under supports and the following
choices. For each finite $K\subseteq H$ consider the tuples $t\in F$
avoiding $K$. For each pattern $(x_{t_j}|_K)_{j<m}$ they realize,
put the entries of one realizing tuple in $H$.

If every tuple meets $H$, take $C=H$. Otherwise choose a tuple $t$
avoiding $H$. For each $j$ take an admitted label $b_j$ of the
same rank as $t_j$ with support $S(t_j)\cap H$. Put
$C=H\cup\{b_j:j<m\}$. Given $a$ as above, all $b_j$ have rank
less than $r(a)$. For each $j$ there is a finite set of coordinates
such that only finitely many $d\in S(a)$ have $x_d$ agreeing with
$x_{b_j}$ on those coordinates. Let $K$ contain all these coordinates
and all the exceptional labels, with $K$ finite. By the choices for
$K\cap H$ there is a tuple $u\in F$ in $H$ avoiding $K$ with
$x_{u_j}$ agreeing with $x_{b_j}$ on $K\cap H$ for every $j$.
Both points vanish off $H$, so the agreement holds on $K$.
Consequently none of the $u_j$ belongs to $S(a)$.

**Reducing the cover.** Fix an open cover. Write $X_\rho$ for the
points represented by an admitted label of rank at most $\rho$,
and $[P,N]$ for the cylinder prescribing ones on $P$ and zeros on
$N$. For finite $P,N$, a bound $\rho\leq\omega_1$ and $m<\omega$,
consider all $m$-tuples $t$ of admitted labels of rank less than
$\rho$ for which
$$
X_\rho\cap[P,N\cup\{t_j:j<m\}]
$$
lies in a single cover member. Choose $C$ for this family as above.

Take a countable set $M$ containing each such $C$ whenever
$P,N\subseteq M$ and $\rho$ is either $\omega_1$ or at most the
rank of some label in $M$. The closure rule applies because each
finite set supplies only countably many choices of $P,N,m,\rho$.
For these parameters, whenever $X_\rho\cap[P,N]$ lies in a single
cover member, select one such member. Only countably many have
been selected.

Consider an admitted $a$. Take $\rho=r(a)$ if this is one of the
allowed bounds, and $\rho=\omega_1$ otherwise. In either case
every $d\in M$ of rank less than $\rho$ has rank less than $r(a)$.
Represent $S(a)\cap M$ by an admitted label of rank $r(a)$.
Around its point choose a basic cylinder refining the cover.
On $X_\rho$ discard negative tests on unadmitted labels and on
labels of rank at least $\rho$, since these coordinates always
vanish there. The positive tests $P$ all lie in $S(a)\cap M$.
Write the remaining negative tests as $N\subseteq M$ and a tuple
$t$ outside $M$. In particular $N$ misses $S(a)$.

The tuple $t$ belongs to the family above and avoids its chosen
$C\subseteq M$. Replace it by a tuple $u$ in $C$ avoiding $S(a)$.
The cylinder with negative tests $N\cup\{u_j:j<m\}$ now contains
$x_a$, and its trace on $X_\rho$ was included in a selected
cover member. This proves that the selected members cover $X$.
$\blacksquare$
