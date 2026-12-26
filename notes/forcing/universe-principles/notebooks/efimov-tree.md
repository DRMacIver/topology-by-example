# Notebook: the tree splitting principle (Wip/EfimovTree)

Source: `property-B-5.md` (3.1, 4.3, 4.4, 5.1, 5.3), refereed in `property-B-check-7.md`.

## Stage 1 (done, 23 Dec 2026)
Files in `lean/TopologyByExample/Wip/EfimovTree/`: `Principle`, `Compactum`, `Universe`, `Internal`, `Bridge`. Each builds with `--wfail`; axioms only propext, Classical.choice, Quot.sound. `lake lint` not run.

**The principle.** `TreeSplitting`: there is a `SplittingCompacta.System` S (one real per node of every countable length) which is `IsCohesive`:
* `earlier`: z_u|u = w_u|u for all u < omega1, no branch equals w_v for uncountably many v, F_u finite => w_v in N(z_u,F_u) for some v < u. (4.3 and 4.4 together. The one-branch exception of 4.3 is replaced by the condition on w.)
* `later`: all F_u below one countable d => z_v in N(z_u,F_u) for some u < v. (3.1)
* `separate`: y_n different from x for all n => some node of x has infinitely many y_n on the other side. (No convergent sequence.)

**Simplifications of 5.1 found on the way.** Neither HS, nor the maximal level l(z), nor the least-counterexample compactness argument is needed. If z_u in A and w_u in cl B agree below u for all u, `earlier` gives a branch x equal to w_u for uncountably many u. It lies in cl A and cl B, so in neither set; by `separate`, cl B has points y_u different from x agreeing with x below u; `earlier` for z and y gives the contradiction.

**Bridge.** Only "internal form in the universe => principle" is proved, as for FanGuessing. The set C of sides is carried along with I (indices) and R (reals), so that no recursion is needed in the sentence.

## Stage 2: aleph1 Cohen reals over any ground
Paper check that the principle, with one real per node, holds there. P = Fn(omega1 x omega, 2), V_e the stages, c_e the reals. index_a is in the ground. By recursion e(x|a) = least e with x|a in V_e and e > e(x|b) for all b < a; it exists because a is countable and P is ccc, and it is computed in V_e. The real of x|a is c_{e(x|a)}, Cohen over V_{e(x|a)}.
* `separate`. Let all y_n differ from x below b. The sequence of first differences is in some V_{e0}. Take a > b with e(x|a) >= e0 (e is strictly increasing in a, so cofinal). If the levels at x|a are bounded, some earlier node has infinitely many y_n on the other side (pigeonhole). If not, c_{e(x|a)} splits them.
* `earlier`. If some set {z_u|l0} is uncountable: 4.3(i). Otherwise, if the z_u|u are on one branch x for stationarily many u, then w_v is different from x for large v and 4.4 applies; if not, 4.3(ii). Closing F_u: go down from the highest level a, and decide a P_{e(z|a)}-name for z|a before treating lower levels, so that lower decisions do not lengthen the stem at e(z|a).
* `later`. Make F_u constant (countably many finite subsets of d), then 3.1 with the repair of Case 2. This is the hardest clause because of the absoluteness for branches of a countable tree; look for a direct argument for Cohen reals first.

Order proposed: `separate`, `earlier`, `later`. This is a paper check by the author of the referee report, not an independent one.

### Stage 2, second pass (written before the Lean for `later`)
Status of this section: my own proof, no independent reader. It replaces the paper proofs of 3.1, 4.3 and 4.4 for aleph1 Cohen reals.

**No absoluteness is needed in `later`.** The paper uses the closed set K of all branches of a countable tree that avoid the O_u, and must know in V_{e(y_u)} whether K meets infinitely many pieces. Use instead the *family itself*: for Y = {z_u|l} with every {z_u|b}, b < l, countable, the levels of Y at a node above z_u|l depend only on the countable tree {z_u|b : b < l} of nodes of Y, hence on a countable set, which lies in some V_{e0}. Nodes of stage >= e0 split these levels. Only nodes of stage < e0 are left (Case 1), and they are handled by a finite condition:

**(R) Reflection at one stage, a statement about a transitive model.** N a ctm (here V_e), H generic over N for Fn(omega1 x omega, 2), c its real number 0. Let f : omega1 -> N be in N[H]. Then in N there are an uncountable I and g on I such that for every set W in N of triples (u,v,n), if W has triples with u,v outside E and n >= m for all finite E in I and all m, then for each i there is (u,v,n) in W with f(u) = g(u), f(v) = g(v), c(n) = i.
*Proof.* Choose q_u forcing f(u) = g(u); I = Delta-system, equal on the root r; by density r in H. Below r' <= r: choose (u,v,n) in W with the parts of q_u, q_v outside the root disjoint from dom r', and n larger than all numbers in the part of r' and r at coordinate 0. Then r', q_u, q_v and c(n) = i are compatible. QED

**Main lemma.** Y = (y_u) different in 2^l, all {y_u|b}, b < l, countable. Then for all but countably many u, at every node x|a (a >= l) of every branch x through y_u the real splits the levels of Y, if these are infinite. *Proof.* Induction on the stage e of the node. If uncountably many u have bad nodes x_u of stage e, fix the value i and the bound n beyond which c_e omits i on the levels. Apply (R) in V_e to u -> x_u. The nodes g(u) are again of stage e, different at l after thinning, with countably many restrictions to each b < l (ccc). By the induction hypothesis for the family g(u)|l, for all but countably many u all nodes of g(u) in [l,a_u) split, so g(u) is a limit of the family at a_u and the levels are unbounded even without a finite set E. So (R) gives u, v with f = g at both and c_e = i at the level of y_v at x_u, beyond n. Contradiction. QED

*Consequences.* All but countably many y_u are limits of Y at all a >= l (`IsLimitAt.of_good`), so for every finite F some node of the countable tree of Y that leaves y_u at some d < l lies in N(z_u,F). That node belongs to some v < u, for u large, and to some v > u, after thinning. So the main lemma gives **both** `later` and case (i) of `earlier`. If all {z_u|b} are countable, `later` is trivial (two terms agree up to the bound).

**`earlier`, all {z_u|b} countable.** For club many u, each z_u|b (b < u) equals z_v|b = w_v|b and z_v'|b for two v, v' < u with w_v, w_v' different below u (w has countable fibres). So z_u is a limit at u of {w_v : v < u}. The restrictions {w_v|u : v < u} lie in V_u for club many u, and all nodes z_u|a with a >= u have stage >= a >= u. So they split and z_u is a limit at all later nodes. No case "all on one branch", no closure of F_u, no names.

**Form for the library.** `IsStaged S stage` (Wip/EfimovTree/Staged.lean): stage increases along branches; countable families split from some stage on; stationarily many d without exceptions (the clause of `IsSplitting`); reflection, i.e. (R) for families of nodes of one stage. ZFC proof: IsStaged => IsCohesive. What remains for the model: the recursion for stages and sides inside each V_e, and (R).

**Done in Lean (23 Dec 2026):** `Staged.lean`: `IsStaged.isCohesive`, `IsStaged.treeSplitting`; builds with `--wfail`, axioms propext, Classical.choice, Quot.sound. So `separate`, `earlier`, `later` are proved from the four clauses of `IsStaged`. **Not done:** that the extension by aleph1 Cohen reals has a staged system. Parts: (1) stages and reals in the final model and, by recursion inside each V_e, the levels at nodes of V_e; (2) the clauses `countable`, `stationary` (compare `Forcing/SplittingCompacta/{Extension,CohenOver}`); (3) (R) and from it `reflect` (thinning by ccc for `Apart` and `Thin`); (4) a sentence for `IsStaged` and its bridge, or directly `TreeSplittingIn`. No mathematical obstacle known; (3) has not been read by anybody else.

### Rows
* After aleph1 Cohen reals non(M) = aleph1, so D, ~M, ~Hu, ~C, ~Co, ~BN; there is a Souslin tree (Shelah, published, not read here), so ~O always: **no row without a Souslin tree**, and ~K then follows already from `~O => ~K`.
* Ground with cov(M) > aleph1: Cohen cells, plain and power. ~A, ~B, ~K already at level lean (`realised_cohen_splitting`, `realised_cohen_power_splitting`, `exists_cohen_separation`). Not new.
* Ground with d > aleph1 = cov(M): expected Miller cell; FG refutes A and B there at level lean.
* Ground with d = aleph1 < c: cells ~Me ~R E ~Z ~O with Pa or with ~Pa. The only candidates for something new; I have no argument deciding Pa after aleph1 Cohen reals, nor E in the plain case (E follows from X in the power case).
* Q-set cells: an uncountable ground Q-set does not survive (a generic subset is not a relative F_sigma); not reached.

## Stage 3: clause analysis for finite-support iterations of length omega2 (23 Dec 2026)
Status: my own proofs, written in one go, **no independent reader**. Nothing of this section is in Lean.

### 3.0 The target model has to be a different one
The model of `TowerPowerRow` is *not* an iteration of sigma-centred posets. Its reals are those of `lmaIterPoset`, the iteration for full MA(aleph1) with all ccc iterands of size aleph1, followed by one Cohen real. (a) Arbitrary ccc iterands do not have property K, which every reflection below uses. (b) In the extension by the iteration and the Cohen real, t > aleph1 (`hD.not_towerNumberEqAleph1In`), so p > aleph1, every point of character aleph1 is a limit of a sequence, and `separate` fails there for *every* system. After the additional subsets of omega1 I know neither ~B nor B.
Usable from that work: `exists_powerExtension_souslinTree`, for any ccc poset over a model of CH. So we need a new iteration P and can then get 2^aleph1 > c from it.

**The iteration.** Length omega2 over CH, finite supports. At even e: Fn(omega1,2), giving reals c^e_i (i < omega1); c_e = c^e_0 is the real used for splitting. At e+1: Laver-Prikry forcing L(D) for an ultrafilter D of V_{e+1} chosen as in 3.5. All iterands are sigma-centred. L(D) gives s > aleph1 and b > aleph1, the Cohen reals give cov(M) > aleph1.
**The system.** stage(x|a) = least even e with x|a in V_e and e > stage(x|b) for all b < a. It exists, since countable sets of ordinals < omega2 are bounded. The real of the node is c_{stage}. Stages are now ordinals < omega2, so `IsStaged` must be generalised: stage : OmegaOne -> Branch -> L, L a well-order. Along one branch the stages have a supremum g < omega2 of cofinality omega1.

### 3.1 `congr`, `strict`
As before; only the type of stages changes. Dow: the set E of Theorem 31. Library: `Forcing/SmallSplitting/CohenStages`, `IterationData.Lawful.restrict/extension_subset`. New: the recursion for the levels inside V_e.

### 3.2 `countable`
Unchanged: a countable set of reals is in some V_{e0}, and nodes of stage >= e0 split its levels. Dow: Lemma 30 in part. Library: support lemmas of `IterationData`, `Forcing/SplittingCompacta/Extension`.
**What breaks:** in `Staged.lean` the exceptional set was a union over e < e0, countable because e0 < omega1. Now e0 may have aleph1 predecessors. The main lemma needs a second case, 3.3 (b).

### 3.3 `reflect`, two cases
Statement to prove by induction on e < omega2: for every thin, apart family Y, all but countably many members have no exceptional node of stage < e above them. Cofinality omega: countable union.
**(a) Successor, all bad nodes x_u of one stage e.** Fix n, i: *for all u, w: if the level of y_w at x_u is >= n, then c_e omits i there.* Work in V_e. Choose q_u in the tail deciding x_u = x'_u in V_e; by property K uncountably many are pairwise compatible and have the same finite part psi at c_e. So psi alone forces the relation for all pairs of the family x' in V_e. By the induction hypothesis for x' the levels are unbounded; lengthen psi. Contradiction. (This also proves the clause `reflect` as now stated: if the original family has a good pair take x' = x, otherwise this x'.)
**(b) Cofinality omega1, stages cofinal in e.** Thin out: stages e_u strictly increasing with supremum e. The relation is absolute for V_e, where all x_u live; property K of the tail gives such a family x' *in V_e*, with stages still cofinal (carry a fixed cofinal sequence along). Its countable tree of nodes is in some V_{e'}, e' < e. For large u: nodes above y'_u of stage < e' are good by the induction hypothesis, those of stage >= e' by `countable`. So x'_u is not bad. Contradiction.
Manuscript: 2.1 and both cases of 3.1, without its absoluteness for branches. Dow has nothing corresponding. Library: `exists_uncountable_delta_system`; no property K for tails found.

### 3.4 `stationary`
**False as stated for omega2:** z_u|a with a >= u may have a stage far below the one at which {w_v : v < u} appears. It is used only in `earlier`, for thin z. Replace it by a reflection for stationary sets, with the same induction ("nonstationary" for "countable"; pressing down in case (b)):
* (i) stationarily many z_u|u lie on one branch x. Then w_v leaves x at D_v >= v, the relation for v < u concerns only (x_u, D_v), and these are in V_e. Reflect with a stationary set of pairwise compatible conditions.
* (ii) Otherwise use z_v|v in place of w_v for pairs v < u with z_v|v not an initial segment of z_u. Choose the q_u below a condition forcing "not (i)". Then the reflected family has no stationary part on one branch either, since a stationary part would by ccc be realised in an extension. So x'_u is a limit of the incomparable x'_v, v < u, for club many u.
Manuscript: 4.3 (ii), 4.4. Dow: nothing corresponding (his Lemma 30 presses down for one name). This is the clause where I trust the write-up least.

### 3.5 `separate`: no diamond needed
The side of y_n at x|a depends only on D_n, the first difference of x and y_n. So `separate` says, for one x: **SEP(x)**: every infinite countable H in omega1 has infinite intersection with some A_a = {d < a : a branch leaving x at d is on the wrong side at x|a}, (a constant sequence D_n = d is separated at a = d). Equivalently Y_x (omega1 with the A_a clopen, initial segments open) is countably compact. This takes the place of Dow's stationary covering property.
* *At first.* Let g = supremum of the stages of x. Property K adds no new branches with all restrictions old, so x is in V_g. As cf(g) = omega1, a countable H in V_g has appeared before some stage(x|a), which splits it. So SEP(x) holds in V_g. It remains to preserve it at all later stages.
* **(CO).** In every later model: C, Z uncountable => d in A_a for some d in C, a in Z. *Proof.* Otherwise property K gives in V_g pairs (d_u,a_u), d_u < a_u < d_v for u < v, with d_u not in A_{a_v}. For club many v the set {d_u : u < v} is in V_{stage(x|a_v)}, and its levels at x|a_v are unbounded, so some d_u is in A_{a_v}. QED So for uncountable Z the set Y_x \ U{A_a : a in Z} is countable and closed, hence compact by SEP(x), hence inside a finite union O of sets A_b.
* *Limits of cofinality omega, and Fn(omega1,2).* If H meets every A_a in a finite set, uncountably many a have the same bound m and conditions in one earlier stage (or one condition). There H* = {d : not excluded} meets A_a inside m for these a, so by (CO) and SEP it is almost inside O. Then H meets O in an infinite set. Contradiction. Library: the pattern of `narrow_iteration`; larger cofinality is trivial.
* **L(D) at stage e+1, for x with all stages <= e.** Property needed: **(G)** every f : omega -> omega1 has its D-limit in Y_x (constant on a member of D, or mapped into one A_a). Suppose p forces that H = {h_j} meets all A_a in finite sets. Fix uncountable Z, a stem t and n such that (t,phi_a) forces h_j not in A_a for all j >= n, a in Z. Let O be as in (CO). For a stem t' let e_j(t') in Y_x be the iterated D-limit of the values of h_j along the rank of t'. *Claim:* some (t,phi) allows only t' with e_j(t') in O for all j >= n. Otherwise t is ranked over the set of t' having some e_j(t') outside O. Iterated limits of these points along the rank give a point r of Y_x outside O. For each a in Z the points allowed by phi_a are outside A_a, and D-many successors are allowed, so r is not in A_a. So r is in Y_x \ U A_a, a subset of O. Contradiction. So (t,phi) forces h_j in O for all j >= n, and O is a finite union of sets A_b. Contradiction. QED
* **Existence of D with (G), for all x with stages <= e at once, from CH in V_{e+1}.** List in type omega1 all pairs (x|d, f : omega -> d), and build a tower B_xi. At one step f is injective on B. Follow the sides from x|d on: as long as almost all of B goes to one side, the node is determined. This cannot go on through omega1 nodes of stage <= e, by SEP for the resulting branch. So after countably many steps either a node of stage > e is reached (take this B), or B is divided into two infinite parts. Repeat along 2^{<omega}: nodes s_sigma, sets B_sigma, all in V_e[c^e_i : i < k] for some k < omega1. For r = c^e_k the node s_r = U s_{r|m} computes r, so it is not in V_e and has stage > e. A pseudo-intersection B_r of the B_{r|m} is the next set. Every x with stages <= e leaves s_r at some b, and almost all of f(B_r) is then in A_b. QED
Dow: Theorem 24 (diamond) and Theorem 31, Claims 1 and 2. The point where diamond disappears: new countable nodes are not yet split, and aleph1 Cohen reals at stage e give one that ends each sequence. The property (G) speaks of countable objects of V_{e+1} only, so it also serves branches x that appear when subsets of omega1 are added to the ground: the argument can be run over the ground with 2^aleph1 > c.
Library: `Forcing/TowerQSet/{Ultrafilter,Poset,Step,Narrow}` for *one* increasing sequence of the ground; `Narrow` and `Good` do not apply literally (the A_a are not increasing modulo finite sets, and there are many x), but poset, copies on omega1, sigma-centredness and `Splitting` can be used. `IterationData.thinIn_limit` concerns antichains of a product with a fixed poset and is not needed for a clause; it is one way to keep Souslin trees, and the power extension already gives one.

### 3.6 Bookkeeping and the row
D depends on the system up to e, so the name of L(D) is chosen by recursion: `IsIterationOrder.exists_dynamic_book` (a definable choice from the order of the stage), not `exists_tower_book`. Values: ~D, Hu, Me, R, M; SEP gives t = aleph1, so ~C; Souslin tree and X from the power extension.

### 3.7 Estimate (lines of Lean)
| part | lines |
|---|---|
| `Staged` for a general order of stages, both cases of 3.3, 3.4, abstract CO/SEP | 700-900 |
| system and stages in the iteration, `congr`, `strict`, `countable` | 800-1000 |
| property K of tails, reflections 3.3, 3.4 | 800-1100 |
| `separate`: CO, limits, Cohen step | 500-700 |
| L(D) step (ranks, iterated limits) | 500-700 |
| ultrafilter (G) | 500-700 |
| dynamic bookkeeping | 400-600 |
| sentence, bridge, values, row | 500-700 |
| total | 4700-6400 |
These are guesses by comparison with TowerQSet (2389 lines) and SmallSplitting.

### 3.8 For the reader
* (R): section "Stage 2, second pass", paragraph "(R) Reflection at one stage", with "Main lemma" after it. For the iteration it is replaced by 3.3 (a), (b).
* Most in need of attack: 3.5, the L(D) step and the existence of D; then 3.4 (ii).

## Stage 3, first remark
`separate` cannot be proved by splitting levels at a later node when the iteration has length omega2: a branch has only omega1 nodes, and the y_n may appear after all their stages. There the stationary covering property is needed.

## Stage 4: `IsStaged` for any well-order of stages (23 Dec 2026)

Proved in Lean, built with --wfail, axioms propext, Classical.choice, Quot.sound:
`IsStaged S stage -> IsCohesive S` for `stage : OmegaOne -> Branch -> L`, L any well-order.
Files: Stages (definition, index lemmas), StagedThin (thin families, 3.3 in both cases), StagedStationary
(stationary sets and `Recurrent` families), Staged (`later`, `earlier`, `separates`, final theorem).
No cofinality hypothesis on L, no aleph1 Cohen reals: the omega1 version is replaced.

NOT proved: that any model has a system with `IsStaged`. The clauses are the exact targets. `congr` and
`countable` were not needed and are dropped.

- `strict`: stages increase along branches.
- `reflect` (3.3, constant stage e): thin apart family, all pairs bad (n, v) -> such a family with levels < m.
  From Fn(omega1,2) or L(D) at stage e and property K of the tail.
- `climb` (3.3, stages with countable initial parts): -> family x' with a stage e at which `range x'` is known,
  e at most some old stage, only countably many new stages < e, still all pairs bad.
- `reflect_stat`, `climb_stat` (3.4): the same for stationary A; pairs counted by `drops A x D u`; hypothesis
  `Recurrent A x D`: for each stationary T in A and each xi some u in T has a drop >= xi inside T.
  `Recurrent` is this weak form so that it survives the passage to V_e (property K, then Fodor).
  Both modes of 3.4 are the one clause: mode A has D constant, mode B has D_v = first difference from the branch, >= v.
- `separate` (3.5): for injective D : N -> omega1 some node a on x has infinitely many D n < a on the other side.
  `exists_frequently_of_goodOn` gives this from goodness along the set.

### Property K of tails: what the library has
No `IsKnaster` found. The nearest is `Forcing/IndependentSplitting`, an iteration of length omega2 with sigma-centred
iterands, the finite partial functions omega1 -> 2 at limits: `IsGenExt` (quotients V_alpha over V_zeta), `HasSupports.exists_spread`,
`exists_reflect` (press down the part of the support below gamma: stationarily many conditions with late supports),
`IsBook.centredAt`, `mem_of_linked`. For stationary families this can take the place of property K; for uncountable
thin families a delta-system argument is still needed (`Forcing/CohenSymmetry/Delta.countable_delta_system` uses CH).
It assumes diamond in the ground, for its own guessing; which lemmas need only CH has to be checked.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

## Stage 5: one clause, and its proof in the iteration of Forcing/IndependentSplitting

Comparison with the reader's report (efimov-check-1.md): his repairs of 3.3-3.5 agree with this plan. Correction: "3.4
False as stated" above should read "not proved there, and not needed".

**System.** Node system of the independent splitting iteration restricted to r = empty. Level of a node = least limit
stage a with the node in V_a; real of a node (s, b) of level a = block b of the Cohen function added at stage a.
`separate` follows from the covering property.

**One clause (Refl)** replaces reflect, climb, reflect_stat, climb_stat. A family: A stationary, x_u, D(u), lam(u) <= u,
a_u >= lam(u). Drop(u) = places d < lam(u) where some w in A, w < u, leaves x_u. Rec: on every stationary T of A some u has
Drop_T(u) cofinal in lam(u) (nonempty). Admissible nodes b >= lam(u): lam(u) = u, or b <= gamma where A is above gamma.
Bad(n,v): at a_u the real omits v at the levels >= n of Drop(u).
Conclusion: a stationary A1 of A and sets H(u) between Drop_{A1}(u) and lam(u), still bad at a_u, such that every
admissible b <= a_u either has level < level of (x_w,a_w) for some w < u in A, or is good for H(u).
Type side: induction on the level e ("almost all u have no bad node of level < e, for all families and all H"). No
lexicographic stage, no `Recurrent` for a changed family: the recurrence condition stays with the ORIGINAL branches x_u,
so nothing has to be passed down to V_e. This answers the question on `Recurrent`.

**Forcing.** Codes t in omega_1 for members; F = a set of pairs (u,t) (multi-valued!), f0(u) in F_u the given family.
Lambda least with stationarily many levels < Lambda.
(RL) F in V_alpha, all pairs (w,s),(u,t) in F with w,s < u satisfy R, R in V_zeta, zeta < alpha: then there are F' in V_zeta
with the same property and a stationary A1 with f0(u) in F'_u. One step: F' = the pairs forced by a condition with late
support (limit) or in one centred piece (successor), below p0 which has no extension forcing a violation. Then induct on
alpha. No thinning, no selection, no ccc.
(G) y a branch of V_rho, node (y,b) of level rho, K in V_rho a set of pairs (p,d), p not mentioning block b: if the
levels of {d : (p,d) in K, p in the generic} are infinite, block b splits them. Uses finite dependence of levels on reals.
Last step at Lambda: Lambda = l+1: write F in V_l[c] with conditions p_u = p0 + (part above u). Lambda limit: F below u
is in V_mu for mu = sup of finitely/countably many supports below u.

### Check: `Book.IsStemmed.existsHitSystemIn` (Wip/SouslinCompactum2) and the row 1 Q T
READ: the library's models of 1 Q T (`Tower.exists_stems_extension False`; `exists_ctm_independentSplitting_qSet`) use, besides
Hechler and avoiding posets, the Laver-Prikry posets `dual U` of ultrafilters (needed for s > aleph1), the second one also Fn(w1,2).
`IsStemCopy` is proved only for Hechler and avoiding posets. So the theorem does NOT apply as it stands. The field `exclude` asks
for an arbitrary infinite D for an excludable infinite part; for `dual U` with D in U an excludable part (not in U) says nothing
about D. Not only a matter of proof: if some sequence y_k leaves every Cov c along U, the new real gives a set without limits.
REPAIR (paper sketch, not formalised, not read by anyone else): choose U such that each sequence w -> w1 of the stage converges in the
space on some D in U. Convergence is inherited by infinite subsets, as is `Tame`, so one recursion under CH handles both (the space
is first countable and countably compact, hence sequentially compact). Then `exists_lim` holds with "U-many" for "infinitely
many": if U-many successors of s have limits x_k not in Cov c, then x_k -> x on some D in U, x is not in Cov c (open), x is a limit at s.
Needs a new book (property of U with T as parameter). It gives ~A only. The method of this file gives ~A, ~B, ~K for
`exists_ctm_independentSplitting_qSet` without a new iteration.

### Kind of iterand as a hypothesis (request from b-rows-lean-plan.md)
`Reflect.exists_realises`: any generic extension; a table Y with E at COMPATIBLE conditions. `Realises.exists_pair`: the form for ccc
orders. `Descend.StepAt`: the successor step as a hypothesis of `exists_reflects`; `stepAt_of_centredAt` for centred iterands.
Limits: `StepAt` says "all pairs obey E", which is false for the colouring posets; there the induction hypothesis itself changes.

### Stage 5: the clause for stationary families is proved

- `LimitCase.lean` (levels cofinal in a limit), `SuccCase.lean` (constant level), `Refl.lean`
  (`exists_isRefinement`, `IsBook.exists_isNodeModel`) build with `--wfail`, without `sorry`.
- The single clause is meant to replace `reflect`, `climb`, `reflect_stat`, `climb_stat`. NOT yet formalised: that the
  type side works with the single clause (paper sketch only, not independently checked).
- Next: internal sentence and bridge; persistence under the collapse (power = false), which adds no new
  omega_1-sequences; type side; `separate` from the covering property; rows.

### Stage 5: the space from the single clause
Full proof in efimov-space.md (own proof, no independent reader yet). `earlier`, `later` from (Refl), `separate` from exists_often.

### Stage 6: the space in Lean, up to the rows (Wip/EfimovSpace, all built with --wfail, no sorry, standard axioms)

- `EfimovTree/Refl.lean`: `exists_isNumbering`, `IsBook.exists_isNodeModel` now name the numbering (`Tr I b c n <-> ((b,c),n) in S.e`).
- `Separate`: `IsBook.stationaryCoveringIn_dataSet` ((SC) for `S.e` and `dataSet M S.d S.c`), `trace_sep`, `IsBook.exists_often_sep` ((P) in the model).
- `Internal`: `RefinedSplittingIn` ((Refl), (P), stages as a set L) and `exists_sentence`. `Model`: `IsBook.refinedSplittingIn` (CH, diamond).
- `Persist`: `of_noNewAleph1Sequences`. `Bridge`: `RefinedSplittingIn.treeSplitting` at `Set.univ`.
- `Frames`: filter `clubs`; `IsRefined`; `good_aux` = Claim(e), one statement for cases I-III (parameters Delta, l u; hypothesis `Starts` = 4.2);
  `exists_hood`, `exists_isDiff_hood` = 4.4. `Space`: `IsRefined.isCohesive`.
- `Rows`: `exists_ctm_refinedSplitting_tree (power)`, `exists_ctm_refinedSplitting_qSet`, `exists_sentence_refutes`.
- (P) is proved in the model and is in the sentence; (SC) itself is not in the sentence, so section 6 is not done on the type side.
- Not done: lake lint, pytest, move out of Wip, yaml entries, independent reading of the Lean statements.

## Task 8: other rows (Wip/EfimovSpace2)

Done (built with --wfail, no sorry, standard axioms): `General.lean`, `Avoiding.lean`, `HechlerRow.lean`.
- `IsNodeBook S B`: every stage `Good`, iterands centred, Cohen order at limits. `Covers S hG`: covering property
  for stationary sets along (s, ∅) in the last model. `IsNodeBook.refinedSplittingIn hCH hG hcov`: no diamond,
  no size condition beyond relations on ω₁.
- `StepsCover S hG`: the property passes q → q+1 for successor q; `IsNodeBook.covers` does limits + Cohen steps.
- `IsAvoidingBook`: Cohen at limits, `Avoid.small` copies at ALL successors; needs only CH.
- Row 5 Q T: `exists_ctm_refinedSplitting_hechler_qSet`, `exists_sentence_refutes_hechler_qSet`.

Not done: 8 Q T (`realised_qset_tree`), 7 Q T (`realised_qset_narrow_tree`), nsv-qset-cohen-tree-dow-space.
`StepsCover` is false-or-unprovable as stated for the posets R(Y): a side is a real, uncountably many per stem.
Replace the property by (paper check only, not in Lean):
  SC_M(N): for every stationary S ∈ N and r ∈ N, r : S → P(ω) ∩ M (GROUND reals), there are δ ∈ S and finite F
  such that for every n, `Works N e h {γ ∈ S : r(γ)∩n = r(δ)∩n} F`.
  False for arbitrary reals r of N, and false if F is to serve all stationary subsets (property-B-6.md 3.1).
Steps: R(Y) and Cohen conditions = countable stem + ground real side, compatible finite sets of conditions with equal
stem and near sides; new data at limits: press down so that F is constant, then a typical δ. Variants with r needed
of LimitStep, NewData/Cohen, NewBranch, CohenStep. Book: Cohen at limits, else a formula (as in Avoiding.lean), with
labels as in Forcing/QSetIteration. Row 7 also needs finitely many traces at once (SC*, property-B-8.md 3.1-3.3):
state the property with finite L ⊆ ω₁ from the start.

## Task 9: ~A and ~B in rows with a Souslin tree (cells 5, 7, 8 excluded). Stopped at the wrap-up; no Lean written.

Lean theorems which exist and are not registered in notes/forcing/universe-theorems.yaml (statements read, not rebuilt):
- ~A by CD: 9 Q T `exists_qSet_splitting_tree_compactDenseSystem` (Forcing/HitSystems/CreatureRows), 4 Q T
  `exists_qSet_unsplit_tree_compactDenseSystem` (GoodRows), 10 Q T `exists_qSet_coding_tree_compactDenseSystem`
  (CodingRows), 1 Q T `exists_qSet_mathias_compactDenseSystem false` (Wip/HitSystems5/MathiasRows).
- ~B: 6B plain and power T by LS, `exists_random_laver_supportedSplitting` (Wip/RandomSplitting2/Rows); 1 plain and
  power T by `exists_ctm_refinedSplitting_tree` + `exists_sentence_refutes` (EfimovSpace/Rows), 1 Q T by `_qSet`.
Open: 2B Q T, 6B Q T (measured systems; Wip/RefutingRowsS); 3 Q T (weak guess, perfect-normality-4
4.1(4)); t > aleph1 T (property-B-3.md 4.2); ~B: 11P Q T (property-B-12.md 20-22, 26), 12 plain/power T (fan guessing).
