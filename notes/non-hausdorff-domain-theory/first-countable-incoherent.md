# First-countable locally compact Scott dcpos without coherence

Working note, 22 December 2026. **Status: open.** The propositions below are informal
and not formalised. Separate agents checked the propositions and the depth-two
calculations by hand, and this version includes their corrections. The section on what an
example needs is heuristic where it says so. No claim of novelty is made.

## The question

Four of the twelve remaining profiles of the
[domain theory study](../../content/slices/non-hausdorff-domain-theory.md) ask for a
first-countable, locally compact, incoherent, nonsober Scott dcpo. TBE-OP-6126 and 6127 are
equivalent to TBE-OP-6120 and 6121, so one construction or one sobriety theorem should
settle the group. This is He's Problem 4.6 (arXiv:2612.04077) outside the coherent case,
which is `TopologyByExample.FirstScott.soberSpace`. A second-countable example is impossible
(`TopologyByExample.SecondScott.soberSpace`).

Coherence enters the proof in `FirstScottFusion` only through greatest limits of ultrafilters
(`CoherentFirstLocal.directed_limits`). Ranks, and the choice of rows, do not use it.

## Proposition 1: first-countable nonsober Scott dcpos

*Let Z be an irreducible T₁ space with at least two points, and sets B_n(z) decreasing in n with
intersection {z}, forming a neighbourhood base at z, such that y ∈ B_{n+1}(z) implies
B_{n+1}(y) ⊆ B_n(z). Then Z embeds as a set of maximal points in a first-countable
nonsober Scott dcpo.*

For instance take Z = ℕ with the cofinite topology and B_n(z) = {z} ∪ [n,∞).

**Construction.** Build posets X_b for b < ω₁, with X_0 = Z an antichain and unions at limits,
and upper sets U_n(x) with U_n = B_n on Z. Given X_b, add a point (x,u,k) for all x ∈ X_b,
all sequences u in X_b with u_i ∈ U_i(x) for every i, and all k ∈ ℕ, omitting triples already present. Put

- (x,u,k) ≤ (x,u,j) for k ≤ j;
- (x,u,k) ≤ w for old w if x ≤ w or u_i ≤ w for some i ≥ k.

There are no other new relations. For old y, put (x,u,k) in U_n(y) exactly when k ≥ n and x
and all u_i with i ≥ k are in U_n(y). For a new point p = (x,u,k), let U_n(p) be the union of
{(x,u,j) : j ≥ k}, U_n(x) and all U_n(u_i) with i ≥ k, after extending the old sets.
This formula applies when p is added. At later stages U_n(p) grows by the rule for old points.
Let X be the union of the X_b.

**Invariants.** The U_n(z) are upper sets, decrease in n, and satisfy:

1. y ∈ U_{n+1}(z) implies U_{n+1}(y) ⊆ U_n(z);
2. the intersection of the U_n(z) is ↑z.

For (1), a new q in U_{n+1}(y) has index at least n+1 and its data in U_{n+1}(y) ⊆ U_n(z).
If z is old and y = (x,u,k) is new, then k ≥ n+1 and x and the u_i lie in U_{n+1}(z), so each
part of U_{n+1}(y) lies in U_n(z). If z = (x,u,k) is new, either y is in its
own family and U_{n+1}(y) ⊆ U_{n+1}(z), or the previous cases apply to x and the u_i.
For (2), the index excludes every new point from some U_n(z) with z old. For z = (x,u,k),
suppose w lies in every U_n(z) and is not some (x,u,j) with j ≥ k. If w ∈ U_n(x) for infinitely
many n, then x ≤ w. Otherwise w ∈ U_n(u_{i_n}) for large n. If some i repeats infinitely often then
u_i ≤ w. If not, i_n → ∞, and (1) gives w ∈ U_m(x) for every m, so x ≤ w.

**Directed suprema.** Going up the order never increases the stage at which a point was added.
So a directed set has a cofinal part of one stage. In Z this part is a singleton, and otherwise
it lies in one family (x,u,·). If it has no last member its supremum is x. Indeed an upper bound
w is above x, or above u_i for arbitrarily large i, and in the latter case w lies in every U_m(x).

**Topology.** Call V open if each y ∈ V has some U_n(y) ⊆ V. By (1) the set
{w : U_m(w) ⊆ U_n(y) for some m} is open, so the U_n(y) form a neighbourhood base at y. Open sets are Scott open since u_i ∈ U_i(x) puts (x,u,k) in U_n(x)
for k ≥ n. Conversely let V be Scott open and x ∈ V, and suppose U_n(x) ⊄ V for every n. Choose
u_n ∈ U_n(x) \ V. Countably many points occur in a common stage, so all (x,u,k) are in X. Their
supremum x is in V, so some (x,u,k) ∈ V, whence u_k ∈ V, a contradiction.

**Nonsobriety.** Each point is below a point of Z, and Z has its original topology as a subspace.
Hence nonempty open sets meet Z in nonempty open sets and X is irreducible. A generic point
would be greatest, but the points of Z are maximal and there are at least two. ∎

**Incoherence** depends on Z. Let Z = {a,b} ∪ S ∪ T with S = {s_i} and T = {t_i} infinite. Put
B_n(t) = {t} ∪ T_{≥n}, B_n(s) = {s} ∪ T_{≥n}, B_n(a) = {a} ∪ S_{≥n} ∪ T_{≥n}, and similarly for b.
The hypotheses hold. The points (a,s,0) and (b,s,0) have compact upper sets whose intersection
is S, an infinite discrete subspace. So X is incoherent for this Z.

**Local compactness fails** at every x ∈ Z. A compact neighbourhood would contain some U_n(x),
hence the infinite set Q of all points (x,u,n) added at a fixed stage. But each y has
some U_L(y) meeting Q in a finite set. For y of that stage or earlier this follows from the index
rule. For later y = (x',u',k') use induction: if U_l(x') works then (1) puts U_{l+1}(u'_i) inside
U_l(x') for i ≥ l+1, leaving finitely many i. Thus Q has no accumulation point, and the
construction itself must change to give a locally compact example.

## Proposition 2: where an example cannot live

*Let X be a Scott dcpo, A ⊆ X closed, and (K_i) compact with nonempty L_i = K_i ∩ A
and L_{i+1} ⊆ int K_i. Let M_i be the set of minimal points of L_i. If some countable
family 𝔅 of open sets contains a neighbourhood base at every point of every M_i, then the
L_i have a common point.*

This is the argument for second-countable spaces in
[the published proof](../../content/theorems/second-countable-locally-compact-scott-d-space-implies-sober.md)
with two changes. For x ∈ M_i ∩ B, the required finite cover of L_i \ B by members of 𝔅 missing x
exists because each z ∈ L_i \ B is above some m ∈ M_i. Then m ∉ B, and m ≰ x by minimality, so a
member of 𝔅 contains m, hence z, and misses x. In the limiting step let m_r be a minimal
point below the cluster point z_r. For B ∈ 𝔅, if m_r ∈ B then z_r ∈ B and the record is positive.
If the record is positive but m_r ∉ B, some member of the finite cover contains m_r, hence z_r,
although late entries avoid it. So m_r ∈ B exactly when late entries are in B, which gives
m_r ≤ m_{r+1}. The supremum of the m_r is in A, and in each int K_i since open sets are upper.

A first-countable locally compact nonsober Scott dcpo does have such sequences with empty
intersection. Take a closed irreducible A that is not directed, and x, y ∈ A with no common upper
bound in A. Choose K_i inside the i-th members of countable bases at x and y, with
K_{i+1} ⊆ int K_i and int K_i meeting A. For every such sequence the sets M_i have no countable
outer base as in the proposition. In particular infinitely many M_i are uncountable, since
countably many points have countable bases.

## What an example needs

These remarks guide the search and are not theorems about all examples. One plan is to index
the minimal points x_h of a compact neighbourhood continuously by a compact metrizable space P.
Then {h : x_h ≤ z} is automatically closed for every z, so the strict upper sets E_h must be
chosen to respect this.

- In a construction by stages, each E_h must be complete before x_h is added, although every
  point near x, including those added late, needs a lower bound among the x_h.
- A closed relation on a compact space with arbitrarily long finite chains has an infinite chain.
  So the order between successive families of parameters cannot be a closed relation
  if ranks are to prevent infinite chains through the layers.
- He's finite-alphabet arrays can control the ranks. A difficulty is that nearby points of one height may have
  unrelated rank markers, so the obvious neighbourhoods need not be open.

## The CH attempt

The attempt gave no example. It gave an obstruction to the most direct plan, a way to handle ranks
that does not need CH, and a list of missing steps.

### Proposition 3: open families of parameters force a common point

*Let X be a d-space. For each n let P_n be a nonempty compact metrizable space, e_n : P_n → X
continuous and K_n = ↑e_n(P_n), with K_{n+1} ⊆ K_n. Suppose that ↑e_n(N) ∩ K_{n+1} is open in
K_{n+1} for every open N ⊆ P_n. Then the K_n have a common point.*

**Proof.** For h ∈ P_{n+1} put A_n(h) = {h' ∈ P_n : e_n(h') ≤ e_{n+1}(h)}. This is nonempty since
K_{n+1} ⊆ K_n. It is closed, being the preimage under e_n of the closure of e_{n+1}(h). The openness
hypothesis says that {h : A_n(h) ∩ N ≠ ∅} is open for every open N, so A_n is lower
semicontinuous. For n ≥ 1 let
π_n : C_n → P_n be a continuous surjection from a nonempty closed subset of the Cantor set. Michael's zero-dimensional selection
theorem gives a continuous f_n : C_{n+1} → P_n with f_n(c) ∈ A_n(π_{n+1}(c)). Put

    L = {(c_n)_{n≥1} ∈ ∏ C_n : π_n(c_n) = f_n(c_{n+1}) for all n ≥ 1}.

Finitely many of these equations can be solved: choose the last coordinate freely and work
downwards using surjectivity. By compactness L is nonempty. A member gives h_n = π_n(c_n) ∈ P_n
with e_n(h_n) ≤ e_{n+1}(h_{n+1}) for n ≥ 1. The supremum of this increasing sequence lies in every K_n,
since these are decreasing upper sets. ∎

The Scott topology and first countability are not used. So if the nested compact sets of a
nonsober example are parametrised in this way, openness must fail infinitely often. In particular,
one cannot let every point near z inherit lower bounds near those of z.
A stronger openness condition also rules out countably many families for the whole space. If each
↑e_n(N) is open in X, and each x in an open V lies above some e_n(h) ∈ V, then the sets ↑e_n(N),
for N in countable bases, are a countable base of X, which is excluded for locally
compact Scott dcpos that are not sober. The parameter spaces should therefore vary with the point x.

### Ranks do not need CH

Suppose each lower bound d carries a tag g in a compact space, each point z has a closed set C_z of
tags, and z is kept above d only if g ∈ C_z. Ranks strictly drop from d to z if the tag g
bounds the ranks of all z with g ∈ C_z. Then no tag lies in C_z for points z of unbounded rank, so by
compactness the sets C_z cannot all have the finite intersection property. We only need this:

> for each x and each sequence (u_i), some tag lies in C_x and in C_{u_i} for infinitely many i.

He's arrays provide it in ZFC. Fix c with 2ε < c < δ. Take tags to be arrays g of exponent c, and let C_z consist of
those containing the marker array of the rank of z. The ranks covered by a fixed g are bounded, by the
choice of κ. Given x and (u_i), pass to a subsequence whose marker arrays converge coordinatewise,
fast enough that at each coordinate i the number of exceptional terms is at most a prescribed slowly
growing function of the weight w_i. The union with the markers of x and with the limit array then
fits in exponent c. Countable stages, the reason for assuming CH, are not needed here.

### The missing step

For each x use lower bounds d = (x, u, k, g), where u_i lies in the i-th compact neighbourhood of x
and only the u_i with i ≥ k and g ∈ C_{u_i} are kept above d. With x fixed, a compact parameter space
is a product of these neighbourhoods and the space of tags. Points z near x occur as the coordinate
u_k. Limits cause the trouble:

- Suppose d_r → d and the coordinate u_i of d_r tends to z, but the limiting tag is not in C_z. Then z
  must be dropped above d. This is allowed, and is the failure of openness needed by Proposition 3.
- Neighbourhoods of d still depend on z, and z may have larger rank than d. Hence the points cannot
  simply be built by recursion on rank. They have to be defined simultaneously, for instance as
  infinite trees of parameters.
- Since X is not Hausdorff, coordinates also converge to every point below their limits. This
  forces a coordinatewise order between lower bounds with the same x, k and g. We have not
  shown that this order has directed suprema, or that basic neighbourhoods of d intersect in ↑d.

An example would need a consistent simultaneous definition with these two properties, the
closedness of {d : d ≤ z} for each z, the convergence argument of Proposition 1, and **nonsobriety**.
The last is a separate requirement, as the irreducibility argument of Proposition 1 depends on
the neighbourhoods chosen in Z. None of this is established.

## The depth-two test

**Outcome.** With a corrected order, both properties tested (directed suprema, and separation of d
from every point not above it) hold at every finite depth. The model still does not lead to an example
as it stands. It is not irreducible, and Proposition 4 excludes its extensions under the
conditions stated there.

### The model

Let M be a compact metric space, with a rank below κ assigned to each point. For z ∈ M let Λ(z) be
the marker array of its rank. Put X_0 = M. Given X_n with a compact metrizable topology e, let D_{n+1}
consist of all d = (x, u, k, g) with x ∈ X_n, u_i in the closed e-ball of radius 2^{-i} about x, k ∈ ℕ
and g an array of exponent c_{n+1}, where the c_n increase strictly below a fixed c < δ. Fix a
metric for e at each stage, and take D_{n+1} disjoint from X_n even when the data repeat. Let
X_{n+1} = X_n ∪ D_{n+1}. On D_{n+1} use coordinatewise convergence for fixed k, and let d_r → y ∈ X_n if
k(d_r) → ∞ and x(d_r) → y. This is compact metrizable, and X_n is closed in it.

Let b(g) be a strict upper bound for the ranks whose markers g contains. For d ∈ D_{n+1} let its rank be b(g),
and let Λ(d) be the union of g and the markers of rank b(g). The children of d are x and the u_i with i ≥ k.

**First order tried.** Besides the order within a block described below, put d < w if w is reached from d through children, kept or dropped, and Λ(w) ⊆ g.
Directed suprema fail at depth two. Let h be empty and let x = (y, v, 0, h) ∈ D_1 drop its child w = v_0, so Λ(w) ⊄ h.
Let u be constantly x and take g containing Λ(x) and Λ(w). The increasing sequence (x, u, k, g), k ∈ ℕ, has the
upper bounds x and w. Its only possible supremum is x, and x ≰ w.

**Corrected order.** Define d ≤ w for d = (x, u, k, g) recursively, if one of these holds:

- some child c of d satisfies c ≤ w, and Λ(w) ⊆ g;
- w = (x, u, k', g) with k' ≥ k, and either k' = k or Λ(x) ⊆ g.

The child c need not itself lie above d. On M the order is equality.

### What holds at depth two, and at every finite depth

1. **It is a partial order.** If d ≤ w ≤ v then Λ(v) ⊆ Λ(w), and c ≤ w ≤ v for the child c. In the
   first case the rank drops strictly.
2. **{d : d ≤ w} is e-closed for each w.** Let d_r → d with d_r ≤ w by the first clause, through children c_r.
   If the indices of the c_r are bounded and k is constant, pass to a limit child c. Then c ≤ w by induction on depth,
   and Λ(w) ⊆ g since this is a closed condition. If the indices or the k(d_r) tend to infinity, then
   c_r → x, so x ≤ w. This makes d ≤ w, or gives the claim directly if the limit is x. For
   fixed w the second clause adds only finitely many points.
3. **Directed suprema exist.** By the drop in rank, a directed set without a greatest member has a
   cofinal part (x, u, k, g) for infinitely many k, with Λ(x) ⊆ g. An upper bound w outside the block is
   above x or above u_i for arbitrarily large i. By (2), x ≤ w. So x is the supremum, and it is an e-limit.
4. **Separation.** The e-open upper sets form a T₀ topology whose specialisation order is ≤, since the
   complement of {d : d ≤ w} is one of them. So the open neighbourhoods of d intersect in ↑d.

### What fails

- **Irreducibility.** For e-open O ⊆ M let V(O) ∩ M = O, and recursively put (x, u, k, g) in V(O) if x and all
  u_i with i ≥ k are in V(O). These are e-open upper sets, V(∅) = ∅ and V(O) ∩ V(O') = V(O ∩ O').
  So disjoint nonempty O, O' give disjoint nonempty open sets, at every finite depth.
  The e-balls must be replaced by neighbourhoods from an irreducible topology, or
  nonsobriety must come from some other closed set.
- **The Scott topology.** At finite depth N ≥ 1 it is not the topology of e-open upper sets. Every set of
  points of D_N with k = 0 is Scott closed, but not all are e-closed.
- First countability and local compactness were not tested.

### Proposition 4: no single second-countable parameter topology

*Let X be a topological space with topology τ, and e a second-countable topology on X with τ ⊆ e. Suppose that
for every x in a τ-open V there is an e-compact B ⊆ V with ↑B a τ-neighbourhood of x. Then τ is second
countable.*

**Proof.** Let 𝒩 be the family of finite unions of members of a countable base for e, and consider
the τ-interiors of ↑N for N ∈ 𝒩. Given x ∈ V choose B as above. Since V is e-open and B is
e-compact, some N ∈ 𝒩 satisfies B ⊆ N ⊆ V. As V is an upper set, ↑N ⊆ V, and the interior of ↑N contains x. ∎

The same proof works for X = ⋃ X_n with a second-countable topology e_n on each X_n, if V ∩ X_n is
e_n-open for every τ-open V and each B is an e_n-compact subset of some X_n. It says nothing about unions
of uncountably many stages.

By `TopologyByExample.SecondScott.soberSpace`, a locally compact nonsober Scott dcpo admits no such topologies.
CH does not affect this. The hypothesis τ ⊆ e is essential and, as shown above, already fails
for the Scott topology at finite depth.

There is also a direct objection to iterating the model with the compact sets first intended, namely ↑B for
B = {(x, u, m, g) : u, g arbitrary} at one stage. Later stages contain sequences (x, u', k, g') with
supremum x, which enter every Scott neighbourhood of x but do not lie in ↑B. A compact neighbourhood
of x must have generators from unboundedly many stages.

### Consequence

An example must avoid the hypotheses of Proposition 4. There are at least three ways: no second-countable e
refines τ; or one does, but small neighbourhoods are not generated by e-compact sets; or the space needs
uncountably many stages with no common topology of this kind. The parameters of He's space include
membership bits for uncountably many points. Heuristically these are what cost it
first countability, though that has not been proved.

## Next steps

1. Look for a sobriety theorem. Must a sequence (K_i) with A as in Proposition 2 have a common point
   whenever X is a first-countable locally compact Scott dcpo, without the hypothesis on 𝔅? Start with
   the case where each M_i is compact Hausdorff in its subspace topology.
2. For an example, look for compact parameter spaces that are first countable but not metrizable,
   such as versions of the double arrow space, and start from an irreducible space.
3. Groups B and C (coherent, and not first countable) are untouched. He's space itself fails
   coherence, so it is not a witness for group B.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
