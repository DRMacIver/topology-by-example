---
value: true
status: lean
lean: TopologyByExample.PengWu.hereditary
references:
  - {source: peng-wu-2018-lindelof-group, locator: "Theorem 7, Lemma 8, Lemma 10 and Proposition 11, pp. 221–227"}
---
Call a family of increasing tuples of countable ordinals *cofinal* if its
members can be chosen with every entry above any prescribed countable
ordinal. Write $a<b$ if every entry of $a$ is less than every entry of
$b$. We use two facts about the oscillation count.

* Given cofinal families $A,B$ of tuples of respective lengths $k,l$,
  with $l>0$, we may pass to cofinal subfamilies and fix integers $d_{ij}$
  such that, whenever $a\in A$, $b\in B$ and $a<b$,
  $$
  \operatorname{osc}(a_i,b_j)=\operatorname{osc}(a_i,b_0)+d_{ij}.
  $$
* Given a cofinal family $A$ of $k$-tuples, an unbounded set $C$ of
  countable ordinals and $N\in\mathbb N$, there are $a\in A$ and
  $c_0,\ldots,c_N\in C$ above all entries of $a$ such that
  $$
  \operatorname{osc}(a_i,c_m)=\operatorname{osc}(a_i,c_0)+m
  \qquad (i<k,\ 0\le m\le N).
  $$

### Why the differences are constant

Write $e_\beta(\xi)=\rho(\xi,\beta)$ and $L(\alpha,\beta)$ for the lower
trace. Each $e_\beta$ is finite-to-one below $\beta$. Indeed, for a bound
$n$ on the weight only the first $n+1$ ladder points are possible first
steps. For each such step use induction on the starting ordinal. Also,
for $\mu<\beta$ the functions $e_\mu$ and $e_\beta$ differ at only finitely
many arguments below $\mu$. For those arguments the first steps from
$\beta$ lie in the finite initial segment below $\mu$ or at the first
ladder point at least $\mu$. Compare the weight at each such step with
$e_\mu$ by induction below the smaller of the two ordinals. Discard the
step points themselves and the finitely many places where $e_\mu$ is
at most the size of that initial segment.

When $\alpha<\tau<\beta$ and $L(\tau,\beta)$ lies strictly below
$L(\alpha,\tau)$, the two lists concatenate to give $L(\alpha,\beta)$.
Indeed, the walk towards $\alpha$ initially follows the walk towards
$\tau$, since all the recorded maxima on this first part lie below $\alpha$.
At a limit $\tau$, the minimum of $L(\alpha,\tau)$ tends to $\tau$ as
$\alpha$ approaches $\tau$, by cofinality of the ladder. These trace properties
and coherence are the hypotheses of Moore's oscillation theorem, giving
the second fact.

For the first fact take a countable limit ordinal $\delta$ at which the
following choices can be repeated arbitrarily high. For tuples $a,b$
above $\delta$, choose $\gamma,\eta<\delta$ so that

* each $L(\delta,b_j)$ lies below $\gamma$ and $e_{b_j}=e_\delta$
  throughout $(\gamma,\delta)$,
* $L(\xi,\delta)$ lies above $\gamma$ for $\eta<\xi<\delta$.

We can ask for arbitrarily high rows with the same restrictions of
$e_{a_i}$ below $\gamma$. We can also repeat the column conditions
with $\delta,b$ replaced by arbitrarily high $\tau,b'$, keeping all
$L(\delta,b_j)$ and the restrictions of $e_{b_j}$ below $\gamma$
unchanged. To justify this choice of $\delta$, for bounded parameters
there are only countably many patterns of restrictions and traces,
by coherence and finiteness. Whenever the possible heights for a pattern
are bounded, record an upper bound. Take $\delta$ closed under these
bounds by iterating countably often and taking the supremum. Then a
pattern with parameters below $\delta$ realised at height $\delta$
cannot have bounded heights.

First repeat the column conditions once with $\tau>\delta$. The traces
from the new columns down to $\delta$ all end with the same nonempty
list $L(\delta,\tau)$, on which the column functions agree. Use these
new columns as the starting tuple and choose fresh bounds $\gamma,\eta$.
Repeat the row and column choices alternately, each time higher than all
previous entries. Thus if a repeated row precedes a repeated column
tuple, it lies below its associated cut $\tau$. Take all rows above
$\eta$. For each row entry the oscillation list now consists of the
preserved initial trace followed by the trace from $\tau$ to the entry.
The latter contributes the same number in every column. The comparison
at the end of the initial trace was also the same in every column, so
the crossing at the join contributes equally too. Subtracting column
zero leaves exactly the fixed differences of the initial counts.

### Simultaneous approximation

Let $A,B$ be as in the first fact. Fix integers $n_j$ with $n_0\ne0$
and nonempty open sets $U_i\subseteq\mathbb R$. We claim that some
$a\in A$, $b\in B$ satisfy $a<b$ and
$$
\sum_{j<l}n_j w_{b_j}(a_i)\in U_i\qquad(i<k).
$$

Pass to the subfamilies given by the first fact. Write
$\theta(a)=(\theta_{a_i})_{i<k}$, and similarly for $b$.
Choose $a^*\in A$ such that every neighbourhood of $\theta(a^*)$
contains $\theta(a)$ for a cofinal family of $a\in A$. Indeed, for each
member of a countable base failing this condition there is an ordinal
bound beyond which no tuple lands in that member. Take $a^*$ above all
these bounds. In the same way choose $b^*\in B$ above $a^*$ with the
corresponding property. Put $\sigma=\theta(a^*)$, $\eta=\theta(b^*)$.

Fix $i$. For $s_j=\sigma_i d_{ij}+\eta_j$, consider the periodic function
$$
x\longmapsto\sum_{j<l}n_j f(\{x+s_j\}).
$$
At $x=-s_0$ all terms except the first are continuous. Indeed,
$s_j-s_0$ cannot be integral for $j>0$, since the choice of the
parameters excludes any rational relation between $1$ and finitely
many distinct parameters. The first term takes every real value in
every sufficiently short interval immediately to the right of $-s_0$.
To see this, $u\sin u$ takes arbitrarily large positive and negative
values as $u$ increases, so use the intermediate value theorem and
put $u=1/(x+s_0)$.

Choose the first term to give a prescribed point of $U_i$ when added to
the other terms evaluated at $-s_0$. We can do this so close to $-s_0$
that the actual sum still lies in $U_i$ and none of the arguments is
integral. By continuity in all variables and periodicity, there is a
nonempty open set $O_i$ of phases modulo one such that
$$
\sum_{j<l}n_j f(\{x+y_i d_{ij}+z_j\})\in U_i
$$
whenever $x$ modulo one lies in $O_i$ and $y,z$ lie sufficiently close
to $\sigma,\eta$ respectively. Intersect these finitely many neighbourhoods
and restrict $A,B$ so that $\theta(a),\theta(b)$ lie in them. Both
families remain cofinal.

For each $a\in A$ the nonnegative multiples of $\theta(a)$ are dense
modulo one in the $k$-torus by Kronecker's theorem. Thus from any
starting point a bounded number of steps by $\theta(a)$ suffices to
reach $\prod_i O_i$, by compactness of the torus. The bound $N$ can
be made constant on a cofinal subfamily, since a countable union of
families that are not cofinal cannot be cofinal.

Apply the second fact with $C=\{b_0:b\in B\}$ and this $N$. Starting
from the point with coordinates
$\theta_{a_i}\operatorname{osc}(a_i,c_0)$ modulo one, choose $m\le N$
reaching $\prod_i O_i$. Take $b\in B$ with $b_0=c_m$. The two oscillation
identities now give the claimed approximation.

### Excluding a right-separated sequence

If some subspace were not Lindelöf, an open cover with no countable
subcover would give points $x_\xi$ and open neighbourhoods $U_\xi$
for $\xi<\omega_1$ such that $x_\eta\notin U_\xi$ whenever $\xi<\eta$.
At each step choose a point outside the earlier cover members and a
cover member containing it. Shrink to basic neighbourhoods in the group.

For each $\xi$ let $G_\xi$ be a finite set containing $\xi$, the
indices of the generators in a word for $x_\xi$, and the coordinates
tested by $U_\xi$. There are uncountably many distinct such sets, since
their union is uncountable. By the $\Delta$-system lemma pass to
uncountably many whose pairwise intersections are the same set $R$.
Thin again to make the integer coefficients on $R$ constant, counting
missing terms as zero. Translate the points and neighbourhoods by the
negative of this common part of the words.

Now the generators used for $x_\xi$ have indices in the disjoint sets
$D_\xi=G_\xi\setminus R$. Discard the at most one zero word. We may
make the sets $D_\xi$ successive in index order, since only countably
many meet any bounded initial segment. Refine all the coordinate tests
to members of a fixed countable base for the line, adding tests at
unused coordinates of $G_\xi$ if necessary. Pass to uncountably many
indices for which the following are fixed.

* The tests on $R$.
* The length and ordered list of tests on $D_\xi$.
* The length and ordered list of nonzero coefficients in the remaining word.

Take $A$ to consist of the increasing enumerations of $D_\xi$ and $B$
of the increasing enumerations of the remaining generator indices.
Both families are cofinal. Apply simultaneous approximation to the
fixed coefficients and tests on $D_\xi$. The condition $a<b$ forces
the chosen word to come from a later index than the chosen tests,
since each word uses a nonempty subset of its own $D_\xi$. This later
point passes the earlier tests off $R$ by approximation and those on
$R$ because they are fixed. This contradicts right separation. $\blacksquare$
