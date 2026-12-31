# Local networks and shrinking covers

[Longer arguments](README.md) · [Earlier notes on F063](../arguments/star.md#f063)

**Conditional on CH.** Fresh labels handle arbitrary covers under CH. A reduced argument for countable sets needs less.

**Required**  [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Shrinking](../../../content/properties/shrinking.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Productively Lindelöf](../../../content/properties/productively-lindelof.md)

## Review of the argument

The countable clopen neighbourhoods give local countable networks. For arbitrary covers the use of CH is at the fresh-label assignment, where only countably many cover members have been used at any earlier stage. The argument explains why the same assignment under ZFC for covers by countable sets leaves the general case unresolved.

## Working argument

### A ZFC construction and the remaining shrinking question

An uncountable locally countable space on a subset of the real line can be made to satisfy all the requirements except that the shrinking argument below is restricted to certain covers. Its topology refines the Euclidean topology. Write $E(A)$ for the closure of $A$ in the ordinary real line, and use an overline for closure in the constructed topology.

The construction will have two features.

1. Each point has a countable clopen neighbourhood $V$ with $E(V)$ countable.
2. For any sequence $(A_i)$ of countable subsets of the space, if $\bigcap_i E(A_i)$ is uncountable, then $\bigcap_i\overline{A_i}$ is nonempty.

#### Construction

Write $\mathfrak c$ for the continuum, regarded as an initial ordinal. Schedule all sequences of countable subsets of $\mathbb R$ in $\mathfrak c$ stages, each sequence occurring cofinally often. This is possible since there are only $\mathfrak c$ sequences and we may list each $\mathfrak c$ times. Every countable set of stages is bounded in $\mathfrak c$ by König's theorem, $\operatorname{cf}(2^{\aleph_0})>\aleph_0$.

Start with the rationals discrete. At every step the old space is an open subspace with its topology unchanged. At limits, including the final union, take the topology in which a set is open precisely when its intersection with each earlier space is open. Maintain a designated countable clopen support $V_x$ at each point $x$, with $E(V_x)$ countable, starting with singletons. All chosen basic clopens at $x$ will be subsets of $V_x$ and will remain clopen. The coordinate map into the real line will be continuous.

At the stage for $(A_i)$, do nothing unless all $A_i$ are subsets of the present space $S$ and $\bigcap_i E(A_i)$ is uncountable. Otherwise choose
$$
p\in \bigcap_i E(A_i)\setminus\bigcup_{x\in S} E(V_x).
$$
Indeed $|S|<\mathfrak c$ since we add at most one point per stage, and every uncountable closed subset of the real line has cardinality $\mathfrak c$.

Partition the positive integers into sets $B_i$ of positive asymptotic density, for instance by the exponent of 2 dividing each integer. Choose disjoint real open intervals $I_n$ with closures avoiding $p$, contained in $(p-1/n,p+1/n)$, and choose $x_n\in I_n\cap A_i$ for $n\in B_i$. At each step a neighbourhood of $p$ misses all preceding interval closures and meets each set. Take an old basic clopen $U_n$ at $x_n$ inside $I_n$.

Let $\mathcal I$ be the ideal of subsets of the positive integers of asymptotic density zero. Adjoin $p$ with the following basic neighbourhoods, retaining all old open sets.
$$
N_J=\{p\}\cup\bigcup_{n\notin J}U_n,\qquad J\in\mathcal I.
$$
These form a neighbourhood base since the ideal is closed under finite unions and their old parts are open. The complement of each $N_J$ is open in $S$. Indeed any old point has a real neighbourhood meeting only finitely many $I_n$, and the corresponding $U_n$ are clopen in $S$. Thus the new basic sets are clopen. Set $V_p=N_\varnothing$. It is countable and
$$
E(V_p)\subseteq\{p\}\cup\bigcup_n E(U_n),
$$
which is countable by the induction hypothesis and convergence of the intervals to $p$. Every old basic clopen is contained in some $V_x$, hence misses a Euclidean neighbourhood of $p$ and therefore some $N_J$ with $J$ finite. It remains clopen. The coordinate map is continuous at $p$ by the same finite omission argument. All these properties persist at limits by the definition of the topology and openness of every earlier stage.

Let $X$ be the final union. The constant sequence of sets $\mathbb Q$ adds a point at every occurrence so $|X|=\mathfrak c$. The rationals are dense by induction, since every new basic neighbourhood meets the old space. Property 1 holds by construction. For property 2, schedule the given sequence after all its points have appeared. Every basic neighbourhood of the point added then meets all the sets, since no $B_i$ has density zero. The topology on that stage never changes as a subspace, so the point remains in all the closures.

#### Sequences and covers

No sequence converges to a newly added $p$ without being eventually $p$. Indeed a sequence converging to $p$ is eventually in the open set $V_p$. If infinitely many terms differ from $p$, their block indices $n$ tend to infinity along those terms because finite sets of blocks can be omitted. Pass to a subsequence whose indices are strictly increasing with the $k$th at least $k^2$. Their set $J$ has density zero and $N_J$ misses the whole subsequence, a contradiction. The original rationals remain isolated. Thus $X$ is sequentially discrete.

Each $V_x$ is countable, so all its finite subsets form a countable $k$-network. The open cover by the $V_x$ has no countable subcover. Taking the other factor to be a singleton shows that $X$ is not productively Lindelöf. Since the rationals are dense, choosing a cover member for each rational witnesses weak Lindelöfness.

#### Normality and countable extent

If countably many closed sets $F_i$ have empty intersection, then $K=\bigcap_i E(F_i)$ is countable. Otherwise choose countable subsets of $F_i$ with the same respective real closures, using second countability of the line, and apply property 2.

There is a countable clopen $H$ containing $K\cap X$. Enumerate the latter set without repetition, and for its $n$th point choose a basic clopen about it of real diameter less than $1/n$, starting at $n=1$. Take their union as $H$. Every point outside $H$ has positive real distance from the closed set $K$ when $K$ is nonempty, so has a neighbourhood meeting only finitely many of the chosen clopens. This proves closedness, with the empty case immediate.

Consequently every countable open cover $X\setminus F_i$ shrinks. On $X\setminus H$ use a metric shrinking of the ordinary relatively open cover by the complements of $E(F_i)$. On $H$ cover by countably many clopens refining the cover and subtract earlier members in the enumeration to make a clopen partition. Group the pieces by assigned cover member. Since $H$ is clopen these shrinkings combine, proving in particular normality.

Every closed discrete subset $D$ is countable. Otherwise the set $P$ of real points every neighbourhood of which meets $D$ uncountably is uncountable, since $D\setminus P$ is countable by the countable real base. In each rational interval meeting $P$ choose two points of $D$, all choices distinct over the enumeration. The two resulting countable sets have real closures containing $P$, so by property 2 their closures in $X$ intersect. This contradicts that every subset of $D$ is closed in $X$.

#### Shrinking under CH

Fix any open cover $\mathcal U$. Write $\mathcal U_x$ for its members containing $x$. Let $L$ be the set of points with $\mathcal U_x$ countable. This set is closed. If $x\in\overline L$, every member containing $x$ meets the countable set $V_x\cap L$, so $\mathcal U_x$ is countable. Take a maximal subset $D\subseteq L$ whose distinct points never share a cover member, by Zorn's lemma. Every cover member contains at most one point of $D$, so $D$ is closed discrete since $X$ is $T_1$. Hence $D$ is countable and the countable family $\mathcal V=\bigcup_{d\in D}\mathcal U_d$ covers $L$ by maximality.

Shrink the countable cover consisting of $\mathcal V$ and $X\setminus L$. Keep the shrinkings for $\mathcal V$, which cover $L$. If $\mathfrak c=\aleph_1$, enumerate the remaining points in order type at most $\omega_1$. For each choose a fresh cover member containing it outside $\mathcal V$, possible because only countably many have been used so far. Take a clopen neighbourhood of this point inside that member as its shrinking. All unused members get the empty set. Thus CH gives the full example.

Without CH this last argument still handles covers by countable sets, by assigning labels in separate countable components for low stars and applying the following observation for the remaining points.

Indeed for each remaining point reserve an uncountable subfamily of its available labels of size $\aleph_1$. Form the bipartite graph of points and reserved labels with the reservation edges. Each vertex has degree at most $\aleph_1$, as each label itself is countable. Each connected component therefore has at most $\aleph_1$ vertices by induction on finite path lengths. Perform the fresh-label assignment independently in each component. The preliminary treatment of low stars above used just one countable family for all of them.

The gap in ZFC is that the original cover may contain large open sets. Passing to a refinement by countable sets and then grouping the resulting shrinkings may let the closure of a union escape its assigned open set.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
