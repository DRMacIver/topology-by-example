# First-countable locally compact Scott dcpos without coherence

Working note, 22 December 2026. **Status: open.** The two propositions below are informal
and not formalised. A separate agent checked their proofs by hand. The section on what an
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
- Under CH we can try to index the stages by ω₁ and use He's finite-alphabet arrays.
  A difficulty found so far is that nearby points of one height may have
  unrelated rank markers, so the obvious neighbourhoods need not be open.

## Next steps

1. Change the construction in Proposition 1 to supply limits for sequences of added points while
   keeping (1) and (2). Try CH first. A CH example would leave the ZFC
   question open but show that no ZFC sobriety theorem exists.
2. If this fails, look for a proof under MA(ℵ₁) replacing the countable set of records in
   Proposition 2 by a ccc argument.
3. Groups B and C (coherent, and not first countable) are untouched. He's space itself fails
   coherence, so it is not a witness for group B.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
