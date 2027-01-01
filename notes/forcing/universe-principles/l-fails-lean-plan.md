# Lean plan: L fails without a Souslin tree (cells 11, 11P; power S, plain S, Q S)

Mathematics: `perfect-normality-9.md` ("9, x.y") and `-12.md` ("12, x.y") with the repairs of
`-check-12.md` and `-check-13.md`. DONE = compiled. CLAIM = my argument, no second reader, not in Lean.
Line numbers for work not done are estimates from the size of the comparable file named with them.

## 1. The principle   (in Lean, `lean/TopologyByExample/Forcing/CompactLSpaces/`)
**Form.** Not (O^m) itself, but what the last model has to satisfy. One object: nodes `t d n x` (d,x<w1, n<w, values
0/1, only x<=d counts). In the notation of 9, 2.1 the nodes at d are T_{d+1}; node n at d is *active* if t d n d=1,
and then t d n|d runs through T_d∩N_d. N_d need not be coded: by (M) it is the closure of T_d∩N_d.
`CompactLSpaceData t`:
- `coherent`: for e<d each node at d has, up to e, the values of a node at e;
- `active`: there is an active node at each d;
- `reading`: for e<w1 and u:w→[w1]^{<w} (a finite set for each node at e), for almost all d and all finite a there is N
  such that each active n at d has an active j<N and k<N with: node j extends node k of e, and n, j agree on a∩d and on
  u(k)∩[0,e]. This replaces (M) and the family G_e; by compactness it does not mention points of N_d;
- `linked`: (O) of part 8: an uncountable family of (active node, finite set) has members at c<d such that the later node
  agrees with the earlier one on its finite set and has a prescribed value at c.

`Principle.lean` (347 lines): `CompactLSpacePrinciple`, `nodeSpace t`, `CompactLSpaceData.perfectlyNormalSpace`,
`.not_separableSpace`, `CompactLSpacePrinciple.not_forall_separableSpace` (the negation of L, word for word).
The proof is shorter than 8, 2.3 and 9, 2.6: each closed set is determined by countably many coordinates; applied to
points, each point has countable support. So the whole space is not separable, and 9, 2.6 is not needed.
`Internal.lean` (306 lines): `IsLSpaceNodes T o w S`, `CompactLSpaceIn M`, `.exists_sentence`,
`.compactLSpacePrinciple` and `.not_forall_separableSpace` (in the universe).

**Why this is enough in the models (CLAIM).**
- `linked` from (O^1): apply (O^1) to the nodes q_d⌢i and the finite sets a_d∪{d}.
- `reading` in the ground: (M) of 9, 3.1, CH for the functions u, and compactness of N_d.
- `reading` in a bounding extension with the same w1: u is below some u' of the ground; the statement for u' and one
  (d,a) speaks of a natural number N and countable sets of the ground, so it is absolute. No Shoenfield theorem.
- `coherent`, `active` are absolute. So only `linked` needs preservation, and it is carried as (O^m) for all m.

## 2. Preservation at limits
There is **no general theorem** "a property kept at successors is kept at limits". The one that fits best is
`SubOstaszewski.isHitIn_limit` (`Forcing/HitSystems/Limit.lean`, 168 lines): countable supports, proper iterands, an
object of the ground, a named family, and tasks at points outside the countable model N. It uses exactly the tools which 9, 2.3
needs:
- `LabelFusion.Route.exists_route`, `LabelFusion.exists_fusion` (`Forcing/PartitionForcing/LabelFusion.lean`): general, no change;
- `csIter_reflect_stage`, `NoNewReals.model_extend`, `PartitionTight.quot_dense`: the set E* in V[G_a], general;
- `ProperIteration.stage_induction`, as used in `HitSystems/Iterate.lean` (72 lines).
Only the step "reflection of families at late points" (`reflect_family`) is to be replaced by 9, 2.2.
Checked and not suitable: `FanGuessing/LateStages` and `ConvergenceModels/SplittingDiamond` (guesses, not named uncountable sets);
`PartitionForcing/SouslinLimit` (one node decides a dense set; its proof is the same fusion, 310 lines).
Bounding at limits: the general theorem in `ProperPreservation/Covering`.
Successors: `PartitionForcing.Meeting` (`PartitionForcing/Meeting.lean`): countably many sets, dense in Q∩N but not in N, are
predense below one condition. **CLAIM:** each such poset preserves (O^m): for a task (E,t) the conditions of Q∩N which put
some o*→t into E, or below which no o of type t can be put into E, are dense in Q∩N by 9, 2.2. `Meeting` is in Lean for
Miller's poset (`meetsDense_miller`) and for all finitely decisive posets (`FinitelyDecisive.meeting`), so for the
poset with promises (`promisePoset_finitelyDecisive`), which destroys the partitions in cell 11. sigma-closed posets have it too (not in Lean).

The [ladder order](../../../lean/TopologyByExample/Forcing/CompactLSpaces/LadderTightness.lean)
preserves tightness when its index set is disjoint from a stationary set. The proof takes
the height of the elementary submodel in that stationary set. The
[σ-linked preservation theorem](../../../lean/TopologyByExample/Forcing/CompactLSpaces/LinkedTightness.lean)
takes a countable ordinal good for the possible objects in each linked piece.
For [one random real](../../../lean/TopologyByExample/Forcing/CompactLSpaces/RandomTightness.lean)
the compact L-space principle holds in the extension if the ground model has nodes as in
`IsGroundNodes`, since the extension is bounding. Both are also cases of the theorems for σ-bounded
posets in [SigmaBounded](../../../lean/TopologyByExample/Forcing/GenericLSpace/SigmaBounded.lean) and
[Random](../../../lean/TopologyByExample/Forcing/GenericLSpace/Random.lean), and a ground model with
such nodes is in [GroundModel](../../../lean/TopologyByExample/Forcing/GenericLSpace/GroundModel.lean).
For the countable support iterations of this plan, a proper iterand which eliminates Souslin trees
and preserves tightness is not yet in Lean.

## 3. Parts and lines
| part | content | comparable | lines |
|---|---|---|---|
| A | DONE: `Tuples` (261), `Transfer` (220), `Iteration` (94): sequences of nodes as an approximation system, `linked`, `reading` in bounding extensions | | 575 |
| B | ground: 9, 3.1 from diamond. Target for this plan: `CompactLSpaces.IsGroundNodes M S` (`Transfer.lean`): `nodes`, `twin`, `tight` for all b | `OstaszewskiFull/{Ground,Row,Split}` 816 | 1300 |
| C | DONE: `Approximation` (189), `ApproximationLimit` (209), `ApproximationSteps` (128): criterion, limits, iteration, last step | | 526 |
| D | DONE: `ApproximationMeets` (135), `ApproximationWide` (208): `Meeting`, finitely decisive, promises, Miller, wide trees. No random forcing | | 343 |
| E1 | 9, section 4: copies (4.3), by the proof of section 6 below. DONE | `IsCopyData.exists_copies` | 2149 |
| E2 | norms, filling, fusion for the simpler poset of section 7: DONE | `Wip/CompactLSpaces/{Systems,...,Fusion}` | - |
| E3 | proper and bounding: DONE (`Reflecting.lean`); keeps the system of S tight: OPEN | `exists_master`, `IsCopyData.exists_copies`, `isTight_extend` | 250 |
| E4 | OPEN: generic uncountable antichain in T, iterand, iteration theorem for one fixed system, no Souslin tree at the end | `BoundedQSet/{Tree,NoSouslin}`, `ApproximationSteps` | 700 |
| F | 12, 2.1-2.6: the poset 𝔸, pic, all trees of the model at once (power S) | `SouslinFree` | 900 |
| G | cell 11: the poset with promises: `supplies_promise_keepsTight` DONE (in C); replaces 12, 3.1-3.3 | | 0 |
| H | cell 11P: 12, 4.1-4.3, partition kept, limits included | `RandomExtension/Partition*`, `PartitionForcing/Slalom*` | 1600 |
| I | Q S: coding posets keep (O^m) and the partition: 12, 5.1-5.3, with repairs | `BoundedQSet/{Fusion,Souslin,Step}` | 1300 |
| J | the six rows | `OstaszewskiFull/WideRows`, `JointProfiles` | 450 |

Rows: 11 power S and plain S need A-G, J: about 7750 lines. 11P, the same two, add H: 1600 (and do not need G). Both Q S rows add I (and H for 11P).
All six: about 10650. "Plain S" costs nothing extra: `exists_withoutTree_of_power` and part C.
**Order:** A, C, D, E1, E2 are done, and E3 except tightness. Next the rest of E3, E4, then F, J with B; then H, I.

The [measure-or-avoidance dichotomy](../../../lean/TopologyByExample/Theorems/CompactLSpaces/FiniteWeights.lean)
formalises the alternatives used in part 12, 1.2. The
[topological steps](../../../lean/TopologyByExample/Theorems/CompactLSpaces/TopologicalSteps.lean)
give a non-Lindelöf colour class from a separating colouring and identify the closure of a
family of points with the union of its initial closures under the countable bound hypothesis.
The forcing steps for both alternatives and the iteration assembling a model of `L` are not yet in Lean.
For the chained-level construction of part 26, the
[scale bound](../../../lean/TopologyByExample/Forcing/CompactLSpaces/ScaleEscape.lean) isolates
the countability argument of 1.5. The ground construction and the finite-norm preservation
argument are not yet in Lean.
The [collapse theorem](../../../lean/TopologyByExample/Forcing/CompactLSpaces/Collapse.lean)
transfers a compact L-space from a power row with continuum `ℵ₂` to its companion row.
It uses the original nodes and produces the changed profile and the compact L-space in one extension.

## 4. Points to settle before the parts are given out
1. *The poset of the library which destroys Souslin trees cannot be used*: it is totally proper of the kind of 8, 3.3, which
   destroys this space. The iterations with a generic branch for each tree (`BoundedQSet/NoSouslin`) fail for S=T: a branch
   through T refutes (O). So E1-E4 cannot be avoided, at least for T.
2. *non(M)>aleph1*: the library gets it from wide trees (`wideSpec`), not from random forcing. 9, 2.5 does not literally cover
   wide trees, as replacing a part of the tree may cost width. I found no countable support iterand for random forcing.
   Part D includes one. **Settled:** wide trees keep (O^m) (5.6, `supplies_wide_keepsTight`), so random forcing is not needed. That H may be replaced by the slalom property is not checked, nor for Q_S.
3. *Size.* Q_S must have size aleph1 under CH for the bookkeeping, as `BoundedQSet.IsBackdrop` asks.

## 5. Paper proofs for parts A, C, D   (in Lean; (Kept) is `IsTight`)
**5.1 Approximation systems.** V a model, w1=w1^V. Data in V: a countable set I; a set O; triples L,R⊆O×w1×I; C⊆w1×O with countable
sections C_g. Write o→(b,t) for L ("approximates") and o∋(b,t) for R ("passes through"). Conditions:
(low) o→(b,t) implies o∈C_g for some g<b;
(mono) for b'<b and t there is t' such that o∋(b,t) implies o∋(b',t'), and o→(b',t') implies o→(b,t).
b is *good* for E⊆O if for each t: some o∈E passes through (b,t) ⟹ some o∈E approximates (b,t). By (mono) each larger b is good too.
**(Kept)** *each E⊆O has a good b<w1.*
*Example.* Objects o=(d,f,a), f a finite sequence of nodes at d which are distinct up to b0, a⊆d+1 finite; o→(b,t) if d<b and t_i, f_i agree on a;
o∋(b,t) if b<=d and t_i=f_i up to b. (Kept) for all b0 is (O^m) for all m: if no b is good for E, choose bad (b,o_b), thin so that
ht(o_b)<b' for b<b', and apply (O^m). Conversely (O^m) follows with b good and o∈E of height >=b.
**5.2 Reflection.** *N countable elementary, data and E in N, d=N∩w1. If (Kept) holds and some o∈E passes through (d,t), some o*∈E∩N approximates
(d,t).* Take a good b∈N and t' for (b,d,t). Then o∋(b,t'), so some o*∈E has o*→(b,t'), hence o*→(d,t); by (low) o*∈C_g, g∈N, C_g countable. QED
**5.3 Criterion.** For a table D (pairs (r,o): r puts o into the set named) let q *settle* b if for each t and r<=q: if r puts some o∋(b,t), then
some s<=r puts some o→(b,t). If below every p some q settles some b, (Kept) holds in the extension.
**5.4 MeetsDense keeps (Kept).** Let p,D∈N, d=N∩w1. For t∈I let D_t be the set of s∈Q∩N such that s puts some o→(d,t), or no r<=s puts an o∋(d,t).
*D_t is dense in Q∩N:* for r∈Q∩N let E_r∈N be the set of o which some s<=r puts. If some o∈E_r passes through (d,t), 5.2 gives o*∈E_r∩N with
o*→(d,t), and by elementarity s<=r in N which puts o*. Otherwise r∈D_t. Let q<=p be such that each D_t, t∈I, is predense below q. *q settles d:*
let r<=q put o∋(d,t). r has a common extension s with some a∈D_t. s puts o, so a is not of the second kind; so a, hence s, puts some o*→(d,t). QED
Finitely decisive posets have `MeetsDense`; so do Miller's poset and the poset with promises.
**5.5 Limits.** The fusion of `isHitIn_limit` with the same D_t. Step from stage k: s∈N∩P, s|k∈G_k, t given. In V[G_k] let W be the set of o which some
r<=s with r|k∈G_k puts. Let b∈N be good for W, t' for (b,d,t). The set of r<=s in P which put some o∋(b,t'), or below which nothing puts an o∋(b,t'), is dense
and in N; take such an r∈N with r|k∈G_k. In the second case r∈D_t by (mono). In the first W has an o∋(b,t'), so some o*∈W, o*→(b,t'),
o*→(d,t), o*∈N, and some r'∈N, r'<=s, r'|k∈G_k puts it. QED
**5.6 Wide trees keep (Kept)** (so random forcing is not needed). S∈N a tree, k a width. For w∈S let E_w be the set of o which some wide r⊆S^w with
splitting >=k above w puts. S is countable, so some b∈N is good for all E_w. For t let t' belong to (b,d,t), and let D be the set of trees which put some
o→(b,t'), or below which nothing puts an o∋(b,t'). D∈N, D is contained in the analogue of D_t. *Each wide R⊆S has nodes, arbitrarily high, which are good for D:*
if some r⊆R puts o∋(b,t'), take w∈r so high that r^w splits >=k; o∈E_w, so some o*∈E_w approximates (b,t'), and its tree shows that w is good.
Otherwise R∈D. So S can be reduced to D at a finite level (`exists_reduced`), and the fusion `exists_model_fusion` applies. QED

## 6. E1: the copies without forcing
My own proof, no second reader on paper; the Lean proof is complete. It replaces 9, 4.1-4.3 (no posets of boxes, no ultrafilters, (T7) not used).
Files in `Wip/CompactLSpaces`: `Incomparable`, `Families`, `Splitting`, `Boxes`, `Copies`, `CommonPoints`.
**Hypotheses** (`IsCopyData V S T R`). *Nodes* (`IsSplittingNodes`): `coherent`; `extend`: each node at e has an extension at each larger d < w1; `split`: for each e there is
e' > e such that for d > e', a node n at d and a finite a there is a node at d which agrees with n up to e and on a, but not up to e'. *Tight* for all b.
*Tree* (`IsThinTree`): any set with a reflexive tree order, countable sets of predecessors, no uncountable chain. The former field `bar` is gone: it was false for
2^{<w} with a node above each of aleph1 branches. `extend` and `split` are not in `IsGroundNodes`: the ground model must supply them.
**Trees.** A family Y of finite sets is wide if for each countable Q it has a member disjoint from Q. One of two parts of a wide family is wide. `exists_decision`, with the wide
subfamilies of a wide Y as conditions (sizes <= n) and the questions "is s comparable with an element of a?", gives Z <= T, such that any finitely many answers are obeyed by a wide subfamily.
Z has no antichain with n+1 elements (a member avoiding the predecessors has an element above each of them, two of them the same), so Z is countable. Finite sets off Z are incomparable
with all members of a wide subfamily (`exists_off`). By induction finitely many wide families have pairwise incomparable members (`exists_free`).
**Common points.** Let F be a wide family of pairs (o,rho) over a stem, |rho| <= n. Some c* in F is such that the c in F with rho_c, rho_c* incomparable and o_c, o_c* with a common point form a
wide family (`exists_linked`): let c avoid K. By `split` there are n+1 points of c with all nodes separated up to some e in K. For each of them the members with a common point with a small box
there form a wide family (reflect the box to K). Take pairwise incomparable members c_j with points there, at one ordinal, and join the n+1 points to one sequence over e.
Reflect "there are n+1 pairwise incomparable members, one below each part" to K. One of the n+1 members in K is incomparable with rho_c, since elements below elements of K are in K.
By induction on k there are k pairwise incomparable members with a common point (`exists_common`).
**Result** (`exists_copies`). For each b there is a finite list of sets such that for K containing it, of height d, F in K, (o,rho) in F with rho disjoint from K and o through (d,t), and each k:
k members (o_j,rho_j) of F in K, all o_j approximate (d,t), the rho_j pairwise incomparable; if |rho| < k, one rho_j is incomparable with rho. The sizes of the rho in F need no bound.
A Souslin tree with inclusion satisfies `IsThinTree`: done, `isThinTree_of_souslin` in `Forcing/CompactLSpaces/SouslinThin.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
The last paragraph of section 2 and those at the end of section 3 were added by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.

## 7. E2-E4: a simpler poset (files in `lean/TopologyByExample/Wip/CompactLSpaces/`)

Only "no Souslin trees at the end" is needed, so the poset adds an uncountable antichain to a tree (T,R)
instead of specialising it. T is a thin tree with *room*: for finite F and countable Q some x in T\Q is
incomparable with all of F. (`SouslinThin`, DONE: for a Souslin tree take the nodes with value 1 at a finite place.)

**Conditions** are systems p of nodes (j,E,a), j in omega the level, a an antichain, a <= E, E finite in T:
one root; finite levels; every node has a predecessor on the level before ((E,a) <= (E',a') if E <= E' and a' & E = a);
different nodes of a level are incompatible; the norms of the successors tend to infinity and are never empty;
D(p) = union of the E is closed downwards, and each of its elements lies in all E of some level.
*Norm >= n at s=(E,a)*: for all y_1..y_n in T some successor (E',a') has no element of a'\E below some y_i.
*q <= p*: D(p) <= D(q), and (E & D(p), a & D(p)) is a node of p for each node (E,a) of q. No names, no projections.

**Operations.** (Grow) From a node s of p on: skip levels, omit the a which have an element outside E_s below an
element of a finite antichain rho disjoint from D(p) and free from a_s, add rho to all a and new elements to the E.
Costs |rho| of the norm; for rho empty nothing. (Graft) Keep the levels <= h, continue the nodes of level h+1 by given
conditions with these roots; also used with h=0 for the join. (Limit) of p_i with p_{i+1} = p_i on levels <= i+1.
(Thin) Omit nodes, if the norms stay large.

**Main lemma.** K countable elementary; task i: a set A_i in K of pairs (r,o), closed under stronger r, sets Big_i, Sm_i with
the copy property: if F in K is a set of pairs (o,rho), (o,rho) in F, o in Big_i, rho finite and disjoint from K, then some
(o',rho') in F & K has o' in Sm_i and rho' free from rho. Then below each p in K there is q with finite sets G_i in K of
conditions r such that (r,o) in A_i for some o in Sm_i, and each r <= q with (r,o) in A_i, o in Big_i, is compatible with
a member of G_i.
Proof. Good_i(p,w), w a node of p: some p* in K, p* <= p, has root w, all norms >= M_i, and a finite G in K of settled
conditions is predense below p*. (a) *If the successors w' of w with Good_i(p',w'), p' <= p, have norm >= M_i, then
Good_i(p,w)*: join. (b) *If r <= p with all norms >= M_i, root (E,a), E & D(p) = E_w, a & D(p) = a_w, (a\a_w) disjoint from K,
(r,o) in A_i, o in Big_i, then Good_i(p,w)*: choose one after the other r_1..r_{M_i+1} in K of the same kind, with o_k in Sm_i,
the new part rho_k of the root free from rho := a\a_w and from the earlier rho_j, and disjoint from D(r_j), j<k. This is
possible since (o,rho) has these properties for the r_j already chosen. If rho is empty one r_1 is enough. Put all later
rho_k into the root sets E of the r_j; so the roots are incompatible. Join.
Fusion as in 5.5: p_{i+1} uses p* at the good nodes of level i+1. Finally omit from q all w on a level > i+1 with
Good_i(p,w) which are above a node s of level i+1 with not Good_i(p,s). A node has fewer than M_i "steps" of
this kind by (a), so the norm left is at least M_j - (M_0+...+M_{j-1}). No closure ranks are needed.
