---
name: 'A compactly coherent $k$-Menger space with no groupable subcover under stationary escape'
kind: general
concerns:
  properties: [k1-space, k-menger, k-rothberger, omega-choose-groupable, strategically-menger]
status: lean
lean: TopologyByExample.LabelledLadders.StationaryEscape.counterexample
---
## Statement

Assume [stationary escape](stationary-escape-bounding.md) and
$\mathfrak b<\mathfrak d$, where $\mathfrak d$ is the
[dominating number](../axioms/dominating-number-aleph-one.md). There is a
[compactly coherent](../properties/k1-space.md)
[$k$-Menger](../properties/k-menger.md) space with an open
[$\omega$-cover having no groupable subcover](../properties/omega-choose-groupable.md).
In particular the space is not
[strategically Menger](../properties/strategically-menger.md).
For every sequence in the space the ideal of
[compact traces](compact-traces-analytic.md) is countably generated.
If the [covering number of category](../axioms/meagre-covering-aleph-one.md)
satisfies $\operatorname{cov}(\mathcal M)>\aleph_1$, the same space is
[$k$-Rothberger](../properties/k-rothberger.md).

## Proof

We modify the [labelled ladder construction](../spaces/labelled-ladders/index.md).
Two weaker requirements suffice. The labels need only form a filter
basis, and a ladder need only meet a prescribed set infinitely often.
The difficulty is to choose the ladder points and their common lower
label together.

### Finite approximations

Reserve disjoint stationary sets $S_x$ of countable limit ordinals,
one for each $x<\omega_1$, and another stationary set for empty ladders.
To do this, number the predecessors of each nonzero countable limit
$\alpha$ injectively by natural numbers. Each $\xi<\omega_1$ has
some number on stationarily many stages, since a countable intersection
of closed unbounded sets (clubs) is club. One number works for uncountably many $\xi$.
The corresponding stationary sets are pairwise disjoint.

At every $\alpha<\omega_1$ take increasing finite sets $A_\alpha(r)$
exhausting $\alpha$. At an active stage $\alpha\in S_x$ put
$p_\alpha=x$ and take a sequence $\beta_\alpha(m)$ increasing to
$\alpha$. Elsewhere choose $p_\alpha$ arbitrarily and use an empty
ladder. Choose starting bounds $c_\alpha$ so that for every finite
$s\subseteq\omega_1$ and $k\in\mathbb N$ some stage satisfies
$$
s\subseteq A_\alpha(c_\alpha),\qquad k\le c_\alpha.
$$
Indeed, assign every pair $(s,k)$ a distinct endpoint $x$ and use a
stage of $S_x$ above $s$.

We will choose nondecreasing functions $v_\alpha(m)\ge\max(m,c_\alpha)$.
Put $u_\alpha(m)=A_\alpha(v_\alpha(m))$. At active stages let
$$
L_\alpha(m)=\{i\in u_\alpha(m):i>\beta_\alpha(m)\},
$$
and elsewhere let $L_\alpha(m)=\emptyset$.

### Making predictions at the required times

For a rule $F(s,r)>r$ on finite sets of ordinals and natural numbers,
the observation times at stage $\alpha$ are
$$
e_0=0,\qquad e_{n+1}=F(u_\alpha(e_n),v_\alpha(e_n)).
$$
We claim that $v_\alpha$ can be fixed in advance so that for **every**
such rule, endpoint $x$, sequence of uncountable sets
$P_m\subseteq\omega_1$ and function $h\colon\mathbb N\to\mathbb N$,
some $\alpha\in S_x$ satisfies
$$
v_\alpha(m)>h(m),\qquad L_\alpha(m)\cap P_m\ne\emptyset
$$
simultaneously at infinitely many times $m=e_n$.

Choose $y(b,m)\in P_m$ above $b$. In the table of the
[stationary escape condition](stationary-escape-bounding.md) put
$t(s,m)=(y(\sup s,m),F(s,m),h(m))$, with $\sup\emptyset=0$.
At an active stage suppress $\alpha$ from the notation. Let $w(m)$
be the running maximum through $m$ of $h(j)$ and the first index
at which $y(\beta(j),j)$ appears in the exhaustion, using zero if
the point is outside $\alpha$. Let $H(r)$ be the running maximum of
$F(A(j),j)$ through $r$.

The rule $T_\alpha(t)(m)=w(H(w(m)))$ makes sense for arbitrary
tables by reading the first and last components at $(\{\beta(j)\},j)$
and the middle component at $(A(j),j)$. It reads only finitely many
entries below $\alpha$ for each value, even though their number depends
on earlier answers. Apply stationary escape on each $S_x$ to this rule.
Take $v_\alpha$ to be the running maximum of the resulting function,
increased to be at least the identity and $c_\alpha$. At inactive
stages use just $\max(m,c_\alpha)$.

For the specified table, pick an escaping stage in $S_x$ closed under
all maps $b\mapsto y(b,j)$, a countable collection of club conditions.
Indeed, closure points of a function on $\omega_1$ are closed under
increasing limits. Above any given ordinal repeatedly take a larger
countable ordinal strictly bounding the images of all predecessors
of the current ordinal. The supremum is a closure point.
Here $v\not\le^*w\circ H\circ w$ and $e_{n+1}\le H(v(e_n))$.
If $v(e_n)\le w(e_n)$ eventually, then for all large $m$ take
$e_n\le m<e_{n+1}$ to obtain
$$
v(m)\le v(e_{n+1})\le w(e_{n+1})
\le w(H(v(e_n)))\le w(H(w(m))).
$$
This is impossible. Whenever $v(e_n)>w(e_n)$, the chosen point above
the gate is in the pool and the bound $h(e_n)$ is exceeded.

### Labels and ladders

By recursion put $B_\alpha=\{e_{n+1}:n\in\mathbb N\}$, using for
$F(s,r)$ the least integer above $r$ common to the labels indexed by
$s$. At a stage only earlier labels are consulted. Inductively the
earlier labels are infinite and decreasing modulo finite, so any finite
intersection is infinite. The new times increase strictly and eventually
belong to every earlier label by exhaustion. Thus the recursion works
and the final labels define a single rule $F$ for all stages.
The starting bounds ensure that some label lies inside any prescribed
finite intersection and avoids any prescribed finite initial segment.
The labels therefore form a basis of a proper filter containing the
cofinite sets.

At stage $\alpha$ put into the ladder $R_\alpha$ all points
$i\in L_\alpha(e_n)$ satisfying
$$
B_{p_\alpha}\cap[0,e_n]\subseteq B_i.
$$
Each bounded initial part of the ladder is finite by the gates.
Every label on the ladder contains $B_\alpha\cap B_{p_\alpha}$.
Indeed, for a point admitted at time $e_n$, the times $e_{j+1}$ with
$j<n$ in this intersection pass the displayed test. For $j\ge n$
the index $i$ belongs to $u_\alpha(e_j)$, so the rule forces
$e_{j+1}\in B_i$.

Write $[t]=\{i:t\subseteq B_i\}$ for finite $t$. If $S\cap[t]$ is
uncountable for every $t\subseteq B_x$ finite, apply prediction with
$P_m=S\cap[B_x\cap[0,m]]$ and $h=0$. A ladder with endpoint $x$
meets $S$ infinitely often, since the gates eventually pass each
earlier point.

### Compact covers

Declare $U$ open when $R_\alpha\setminus U$ is finite whenever
$p_\alpha\in U$. Every $[t]$ is open by the finite tests. Each
$K_\alpha=R_\alpha\cup\{p_\alpha,\alpha\}$ is compact, and testing
openness on these pieces gives compact coherence. For $x\in U$ open,
some finite $t\subseteq B_x$ has $[t]\setminus U$ countable. Otherwise
the prediction just proved gives a ladder meeting the complement
infinitely often with endpoint $x$.

The [compact set argument for labelled ladders](../spaces/labelled-ladders/k-rothberger.md)
uses only the finite bounded parts, the empty stages at closure points
and the common lower labels. It gives a compact set $K$ a common lower
label $B_x$ and covers $K$ by finitely many pieces. Further, at every
nonzero limit $\delta$ with empty ladder, $K\cap\delta$ lies in a
finite union of pieces indexed below $\delta$.

For a sequence $z$ choose such a $\delta$ above its entire range.
There are only countably many finite unions $H$ of pieces indexed
below $\delta$. Each $z^{-1}[H]$ belongs to the compact trace ideal,
and for each compact $K$ one of these sets contains $z^{-1}[K]$.
Thus these preimages generate the ideal by inclusion.

For a $k$-cover and finite $s\subseteq\omega_1$, put
$H_s=\bigcup_{\alpha\in s}K_\alpha$. For every finite $t$ choose, when
possible, one cover member $U_{s,t}$ containing $H_s$ with
$[t]\setminus U_{s,t}$ countable. Each $B_x$ contains an eligible $t$,
by applying the neighbourhood assertion to a member containing
$H_s\cup\{x\}$. Choose an empty limit stage $\delta$ containing all
the exceptional sets for $s\subseteq\delta$. Indeed, for each $\beta$
strictly bound the countably many exceptions for $s\subseteq\beta+1$
and all $t$, then take a closure point of these bounds in the reserved
stationary set.

The countably many choices with $s\subseteq\delta$ form a $k$-cover.
Given $K$, choose such an $s$ covering $K\cap\delta$ by $H_s$ and
an eligible $t$ inside its common lower label. Then $U_{s,t}$ contains
all of $K$. Thus the space is $k$-Lindelöf. The finite unions of pieces
are cofinal among compact sets and $\mathfrak b=\aleph_1<\mathfrak d$.
The [finite selection theorem](k-menger-small-compact-cofinality.md)
gives $k$-Menger, and the
[single selection theorem](k-rothberger-small-compact-cofinality.md)
gives $k$-Rothberger under the additional category bound.

### Failure of groupability

The sets $[\{i\}]$ form an $\omega$-cover by the filter and tail
conditions. Choose one representative coordinate for each distinct
set. Given a proposed grouping of a subcover, for each $n$ take a
block of index at least $n$ whose representatives are all at least $n$.
Only finitely many blocks are excluded. Write $f(n)$ for the largest
representative in this block.

Apply prediction with $P_m=\omega_1$ and $h(m)=f(m+1)$. Some stage
has $e_{j+1}>f(e_j+1)$ for arbitrarily large $j$. Its label misses
$[n,f(n)]$ for $n=e_j+1$, so the corresponding blocks miss this
point altogether. This contradicts groupability even for a singleton.
The [consequence for the Menger game](strategically-menger-implies-omega-choose-groupable.md)
follows. $\blacksquare$
