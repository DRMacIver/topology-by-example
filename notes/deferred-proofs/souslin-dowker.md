# S18. A locally compact refinement of Rudin's first Dowker space

I checked M. E. Rudin, Countable paracompactness and Souslin's problem,
Canadian Journal of Mathematics 7 (1955), 543–547, doi:10.4153/CJM-1955-058-8.
Her construction allows arbitrary neighbourhood choices lower down.
The following modification keeps her two convergence requirements and makes the
neighbourhoods compact and clopen. The tree may be any splitting normal Souslin tree,
separated at limit levels. The binary tree given by the project is such a tree.
I also consulted A. Rinot and R. Shalev, A guessing principle from a Souslin tree,
arXiv:2104.09150, especially Sections 2.2, 3 and 4.3. Their ladder method does
not directly provide the first countability and local compactness sought here.

## Target and tree facts

Points are pairs (x,n) of nodes x and natural numbers n (the rank).
Each level of the tree is countable as an antichain. Countable subsets have bounded
height, so initial segments of the space through any given height are countable.
Every height occurs by normality. In particular the space has cardinality aleph-one.
A strict cone over s consists of the pairs (x,n) where x properly extends s.
Clopenness of initial segments and strict cones will be useful for both normality
and realcompactness.

## Local construction

Order the points by (height,rank) lexicographically, allowing ties.
For each point p we choose blocks B(p,i) for natural i. Define U(p,m) as p
together with all B(p,i) for i at least m. Require the following.

1. Each block is a finite union of U(q,k) with q earlier than p.
   All its points have height and rank no larger than those of p.
2. The U(p,m) eventually avoid U(q,0) for each q earlier than p and eventually
   lie in each strict cone containing p.
3. The U(p,m) contain a final interval of the same-rank predecessors of p
   (and p itself). If p has limit height and rank n+1, each U(p,m) also
   contains some point of that same height of rank n.
4. Points of nonlimit height have empty blocks.

With these properties on an initial segment, distinct centres have disjoint
neighbourhoods. If earlier, this follows from (2). In a tie of limit height,
use the disjoint cones after divergence, and in other ties use (4). Each U(q,k)
is clopen in the sense that around any p there is a U(p,m) either contained in
or disjoint from it. Indeed, for p distinct from q, a sufficiently late tail
is disjoint from some U(p,m). Removing the tail leaves finitely many blocks,
so use induction at their earlier centres.

To add a point p at limit height a choose a strictly increasing cofinal sequence
a_i below a. The target set for block i consists of the predecessors of p
in the height interval (a_i,a_{i+1}] at its own rank. If p has positive rank,
add to this a horizontal point at height a one rank lower. Choose its node to
have the same prefix at a_i but to differ from that of p by splitting immediately
after a_i and extending by normality. Every target is earlier than p and lies
in the strict cone determined by the a_i-th prefix of p. Each earlier U(q,0)
eventually misses these targets. This follows by height for q lower than a.
At a its rank is smaller, so its only possible intersection is at q itself
when the rank is one less than p's. The horizontal nodes eventually avoid each
fixed q because they differ from p but agree ever further along its branch.

Exhaust the countably many earlier centres by finite sets F_i. In block i avoid
all U(q,0) for q in F_i which miss the target set. For each point of the
target choose a basic neighbourhood avoiding this finite list and contained
in the prescribed strict cone by the clopenness and (2) above. Finitely many
suffice for the vertical interval. Start at its top. Its neighbourhood covers
a final interval by (3). Repeat on the remaining shorter interval by induction
on its top height. Add one for the horizontal point when present.

This defines all blocks by well-founded recursion. With U(p,m) as local bases
we have a Hausdorff, first-countable locally countable space. Every U(p,m)
is clopen and compact by induction. An open cover member containing p swallows
a tail, and the remaining finitely many blocks are compact by induction.
The strict cones are open by (2). Their complement is a union of other strict
cones at that level and the clopen initial segment through it.

## Normality and failure of countable paracompactness

A set of nodes Q is full above x if every extension of x has an extension
in Q. Every upward dense set contains, below every sufficiently high node,
one of its members, since its minimal elements form a countable antichain.
In particular above one sufficiently high level every cone is full for Q
or disjoint from Q. In applying this fact choose a common level for countably
many Q's at once.

If finitely or countably many Q's are full above x, there is a limit level
b above x such that every y at level b above x is approached along its branch
by each Q. Build a strictly increasing sequence of heights, each high enough
that every extension of x at that height has a predecessor in each chosen Q
above the preceding height. Take the supremum. The assertion follows by the
successive intervals. Therefore if the Q's are traces at fixed ranks of closed
sets, each (y,rank) belongs to the corresponding closed set by (3), and the
same is true for all higher ranks. For the latter assertion apply the horizontal
part of (3) with the neighbourhood also restricted to the strict cone of x.

For disjoint closed H,K choose a sufficiently high common level for all rank
traces of both. No cone at that level meets both by the preceding observation.
The disjoint strict cones separate the parts above this level. Below or at
the level we use normality of a countable regular clopen subspace. Hence the
whole space is normal. The closed sets D_n of points of rank at least n
have empty intersection. Any open enlargement has bounded complement,
since any high cone meeting this complement would also meet D_n. Thus any
sequence of open enlargements has nonempty intersection. This is Dowker's
criterion.

## Other properties

An ultrafilter on the clopen algebra with countable intersection property,
unless fixed, contains no countable initial segment. It must therefore choose
one strict cone at every level. The chosen roots give a branch through every
level, absurd because a sibling at each split gives an uncountable antichain.
This gives realcompactness via the corresponding criterion for real functions.
Conversely sigma-discreteness fails for this refinement. Apply simultaneous
fullness to a putative countable discrete cover restricted to rank zero.
At a limit level witnessing accumulation for all full colours, any point's
own colour approaches it from below, contradicting discreteness. This does not
settle variants asking also for sigma-discreteness.

## Strengthenings

The clopen countable initial segment is ultranormal, so a clopen separator there
combines with the union of strict cones at its boundary meeting the first set.
The realcompactness argument works verbatim for subspaces, by covering bounded
initial portions with clopen neighbourhoods of their countably many points
and then adjoining the countably many strict cones at that level.

In fact a discrete family of closed sets has disjoint open expansions. Encode
each nonempty member by a distinct subset of the natural numbers. At each
coordinate the unions of the two complementary subfamilies are closed and
disjoint, hence separated above some level by cones. Take a common higher level
for all the coordinates. Distinct members of the family can no longer meet
one strict cone at that level. Use collectionwise normality on the remaining
countable clopen subspace, and add the strict cones to the expansions.

The horizontal neighbourhood condition at rank one supplies a sequence in
rank zero converging to a point outside it. The existing product theorem
therefore gives nonnormality of the square, as well as nonnormality of the
product with the closed unit interval. The open-enlargement proof excludes
even countable metacompactness. Countable first-countable Hausdorff regular
neighbourhoods are metrizable, which gives the local metrization statement.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
