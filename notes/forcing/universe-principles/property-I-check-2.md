# Referee report on property-I-3.md, the Souslin remark of property-I-check.md, and values-I.yaml

I did not write the manuscript or the first report. Every proof below was reconstructed from the statement; nothing is checked in Lean. Notation as in
property-I-2.md and property-I-3.md. Z_sigma is the set of points extending sigma.

## 1. Verdicts

| Item | Verdict |
|---|---|
| Lemma 9'' and property (*) | **CORRECT**. In addition (*) is *necessary* (section 2) |
| Theorem C, and the remark that resolutions of points satisfy its condition | **CORRECT** |
| Corollary C' | **CORRECT AFTER REPAIR** (hypothesis "zero-dimensional" missing; the lift of the copy of 2^{omega1} written out; section 3) |
| Proposition D (a), (b), (c) | **CORRECT** |
| Proposition E | **CORRECT** |
| Proposition F | **CORRECT**; the sentence after it about Theorem A is loose (section 4) |
| Proposition G | **CORRECT** (T is to be a compact Hausdorff space, as in its use) |
| "No invariance under all substitutions" (not on my list) | **CORRECT** |
| Souslin tree at the end | **CORRECT AFTER REPAIR** for the conclusion "not I" (one step of the changed Lemma 8 was missing). But after Theorem A_Q it **destroys the Q-set**, so it must not be used for a Q-set row (section 5) |
| values-I.yaml, three entries | all three **RIGHT ROW** (section 6) |

No result is false and no gap remains in the listed items.
New here, needing an independent reader: the converse of Lemma 9'' (section 2), Proposition H and Proposition K (section 7), and the proof in section 5 that no uncountable Q-set survives.

## 2. Lemma 9'' and (*)

*Set-up.* D is a filter containing the cofinite sets. By compactness cov(F,S) holds iff w_F u a_S contains X minus {x}; so "not cov(F,S)" gives a point y != x outside w_F u a_S.
S. is forced into the countable union of the S_t, so some S_{t0} is stationary in the ground model.

*Case 1, J not D-positive.* A in D, A inside A0, contains no member of J. Every extension of (t0,A) has the form (t0 u s, B) with s inside A, and cov(F,S_{t0 u s}) holds: for s nonempty since s is not in J, for s empty by the choice of F.
For beta take finite S' in S_{t0 u s} with w_beta inside w_F u a_{S'}, and witnesses (t0 u s, B_gamma), gamma in S'. Then (t0 u s, B cap the B_gamma) forces S' inside S.. So (t0,A) <= (t*,A*) forces cov(F,S.).

*Case 2, J D-positive.* J' = {s in J : y_s not in W} is D-positive by (*). The sets J' cap [A]^{<omega}, A in D, are nonempty and closed under finite intersections, so U exists. (Partition regularity is not needed for this.)
z = U-lim y_s lies outside the open set W and outside the clopen set w_F, so z is in a_gamma for some gamma in S_{t0}. If (t0,A1) <= (t*,A*) forces gamma in S., then U-many s in J satisfy y_s in a_gamma and s inside A1 cap A0. As max t0 < min A0, (t0 u s, A1) is a condition below (t0,A1),
so gamma is in S_{t0 u s}, while y_s was chosen outside a_gamma. Contradiction. **CORRECT.**

**Converse (PROVED HERE).** If (*) fails for x, then M(D) adds a nontrivial sequence converging to x; so by Lemma 2 it does not force ScP_x. *Hence, if ScP_x holds, M(D) forces ScP_x if and only if (*) holds for x.*
*Proof.* Let J, (y_s) witness the failure: for every neighbourhood W of x some A_W in D contains no s in J with y_s not in W. Let m be the generic set. As J is D-positive, for each k there is s_k in J with s_k inside m minus k: given (t,A), take s in J inside A minus (k u (max t + 1)) and extend t by s.
m is almost contained in A_W, so s_k is inside A_W and y_{s_k} in W for almost all k. The complements of the old sets w_F still form a base at x. So y_{s_k} -> x, with y_{s_k} != x. QED
The same argument shows that the hypothesis of Lemma 9 on D ("no sequence of points != x has D-limit x") is necessary for L(D): along the generic function f the points y_{f(n)} converge to x.

*What it excludes.* In a construction for cell 3 with posets M(D), every D used while x is long must satisfy (*); no weaker requirement will do. The rest of 1.3 (one D with (*) and the Canjar property) is correctly marked as missing; I did not find such a D.

## 3. Theorem C and Corollary C'

**Resolutions satisfy the condition.** Basic neighbourhoods of (x,y) are {x} x V together with the whole fibres over U cap f_x^{-1}(V). If a splits the fibres over infinitely many x_k, choose a point in each and let z be a limit point of these. Each neighbourhood of z contains one of them over some x_k different from the image of z,
hence the whole split fibre. So z is in the closure of a and of its complement, impossible for clopen a. Correct, also when all points are resolved at once.

**Theorem C, reconstructed.** A closed subspace K of a zero-dimensional compactum has a closed subspace mapping onto 2^tau iff some closed subspace carries tau independent clopen sets, and these extend to clopen sets of the space. Take zeta least. It is > 0 by the hypothesis on X^0.
* (i) By continuity each a_xi comes from an earlier stage. If cf(zeta) < tau use pigeonhole and regularity of tau; if cf(zeta) > tau the stages are bounded. The image of K in the earlier stage carries tau independent sets. Correct.
* (ii) One countable M serves for all xi in tau minus M. sigma is a finite partial function and lies in M, so dom sigma is inside M and xi is not in it.
  For x in M the closed set K cap f^{-1}(x) cap A_sigma lies in a fibre, so {a_i : i not in dom sigma} (tau many) is not independent on it: some finite extension of sigma gives the empty set, and by elementarity one in M. For x not in M and i in M, N_i is finite and in M, so it is inside M and x is not in it.
  Later extensions keep earlier exclusions. So a_xi splits no fibre meeting K cap A_sigma, the two images are disjoint and compact, and a clopen c_xi of X^eta separates them. M has countably many sigma and tau is regular uncountable, so tau many xi share one sigma; for a finite pattern rho on them K cap A_sigma cap A_rho is not empty, so the c_xi are independent on f(K cap A_sigma). Correct.
* (iii) delta < zeta since cf(zeta) = tau is uncountable, and by elementarity a_i, i in M, comes from a stage in M, below delta. In the successor step theta+1 of the claim a_i (i in M) is constant on every fibre over X^theta because theta >= delta. For each of the finitely many split fibres a new i in M with the value opposite to that constant excludes it.
  The induction hypothesis is applied to the separating clopen set of X^theta *and the enlarged sigma*; this is why the claim is stated for all sigma0. The hypothesis on fibres is not used here. Correct.

**Corollary C'.** *Repairs.* (1) Assume X^0 and all fibres zero-dimensional (then all stages are: for clopen U, V the set (U,V) of the resolution is clopen). Theorem C is stated and proved only for this case.
(2) *The lift.* Let K in X^zeta be a copy of 2^{omega1} and let u in K be resolved by f_u : X^zeta minus {u} -> Y_u. The Sigma-product around the point opposite to u does not contain u, is dense in K and C*-embedded, so f_u restricted to it extends to a continuous map on K, which agrees with f_u on K minus {u} by density. Let g(u) be its value at u.
Then h(u) = (u,g(u)) (h(u) = u for unresolved points) is continuous: if V is a neighbourhood of g(u), then for v in K near u, v != u, f_u(v) is in V, so the whole fibre over v, and with it h(v), is in the basic neighbourhood. h is injective. At limits the lifts are compatible by construction and define a continuous injection into the inverse limit.
So X contains 2^{omega1} and hence a nontrivial convergent sequence. (3) If no stage starts such a copy, Theorem C with tau = omega1 and Shapirovskii give a point of countable pi-character. With these additions **CORRECT**.

*What Theorem C and C' exclude.*
* If I is to be refuted by a transfinite chain of point resolutions (zero-dimensional), then X^0 or some fibre must map, on a closed subspace, onto 2^{omega1} *without containing 2^{omega1}*. In particular a metrizable, or any first countable, X^0 with such fibres is excluded, as are chains of simple extensions over 2^{omega1}.
* For tau = c regular the theorem works in favour of a construction: point resolutions never create a copy of beta N if the base and the fibres have no closed subspace mapping onto 2^c.
* *Not excluded:* steps in which one clopen set splits infinitely many fibres. This covers the towers of property-I.md, where a coordinate resolves a point of a countable subproduct, and the space of Theorem A.

## 4. Propositions D, E, F, G

**D.** (a) A nonempty regular open set with support in zeta meets every nonempty cylinder with support outside zeta, and the meet of two elements of RO is their intersection. So B^zeta and the outer coordinates generate a free product inside B; dualise. (b) The coordinate zeta_k is decided in stage zeta_k + 1 <= zeta, so "opposite value at zeta_k" makes sense for x in L_zeta and gives y^k != x; equality in X^{zeta_k} gives y^k -> x.
(c) If z is the only point over x, all cluster points of lifts z^k of y^k lie over x, so z^k -> z, z^k != z. Correct. Only (c) uses that X has no convergent sequences.
*Excludes:* constructions in which a countable limit stage needs no treatment at some point, or is treated only at some points. Every point of every L_zeta must get a fibre with more than one point.

**E.** f(.,n) is constant near p for each n; the intersection of these countably many neighbourhoods is a G_delta set and p is not a G_delta point, so there is q != p in it; f(p,n) = f(q,n), and f is continuous at (q,omega). Correct. P need not be zero-dimensional.
*Excludes:* splitting ((p,n))_n by resolving only the limit point (p,omega) when p is not a G_delta point. The split must reach other points (q,omega).

**F.** X is infinite, so some x is in the closure of a countable set not containing it. If chi(x,X) <= aleph1 < p a sequence from that set converges to x. So chi(x,X) > aleph1; in a compact space this means that {x} is not an intersection of aleph1 open sets. Every member of B has countable support, so {x} is the intersection of the preimages of the x|zeta, and some x|zeta is not a G_delta point.
The product with 2^omega is an image of X by D(a) (use the coordinates in [zeta,zeta+omega)), and a clopen partition of (X^zeta x 2^omega) minus {(p0,0)} restricts to one of (X^zeta x (omega+1)) minus {(p0,0)}. Correct.
*Loose sentence:* "In Theorem A every countable level is first countable." This is proved for the truncations of X_Gamma to nodes of length < delta. The X^zeta of section 3 are defined by supports in RO(2^{omega1}), after passing to an irreducible closed subspace, and for those it is not argued. Say "every truncation to a countable level".
*Excludes, under p > aleph1:* counterexamples (in RO form) in which all X^zeta are first countable, and splitting the sequence (p0,e_n) at the single point (p0,0).

**G.** Uncountably many points of R_{k-1} share a value of rho_k and lie in one set of diameter <= 2^{-k}, so the R_k exist. For k >= j the point y^k is in R_j, so rho_j(y^k) is constant from j on. (y^k) is Cauchy in the metrizable space 2^omega. The limit is in the closure of the graph, and the points are distinct. Correct. The topology of K_k plays no role.
*Excludes:* killing all convergent sequences of T^omega by adding countably many factors through index functions T^omega -> omega, continuous or not. Not excluded: uncountably many such functions.

**Substitutions.** Common values of i_nu and i_mu occur only at m with nu|m = mu|m, so at finitely many m; there all prescriptions are z(m). b and the interior of its complement meet every neighbourhood of a boundary point, because b is regular open. Correct. *Excludes* algebras closed under all injective substitutions that have one non-clopen member.

## 5. Souslin tree at the end

Let S be a Souslin tree of the ground model V, P the iteration, b generic for S over V[G]. S is Souslin in every V[G_alpha] (sigma-centred posets), so it adds no countable sequences to V[G_alpha], and V[G_alpha][b] = V[b][G_alpha]. The posets L(D), avoiding posets and Fn(omega,2) are the same whether computed in V[G_alpha] or V[G_alpha][b], and D stays an ultrafilter.
So P is over V[b] a finite-support iteration of sigma-centred posets, CH holds in V[b], and Lemmas 4, 5, 6, 7, 9 and 9' can be applied there. The Corollary to Lemma 9' uses only countable sets and Lemma 2, so the avoiding posets cause no difficulty. The nodes are countable, so Gamma is unchanged. New *long points* do appear, so ScP has to be proved for them; this is the purpose of the changed Lemma 8.

**Lemma 8 with S.** D must be built in V'[c], and must work for all long x and all y_j in V'[c][b].
* By Lemma 6 over V'[b], x is in V'[b], so it has an S-name; W_j has an S x P_{omega1}-name. S x P_{omega1} is ccc of size aleph1, so diamond in V' guesses initial segments of these names stationarily often, and the stationary set survives in V'[b][c].
  For club many delta every s in S_delta decides x|delta, and turns the names of W_j cap delta into P_delta-names W^s_j (the maximal antichains involved lie in (S|delta) x P_delta).
* Stage delta: the delta-th Cohen factor gives (s,d,t): a node s in the countable set S_delta, d as before (independent of s), and a coin t. Then k_j is computed from (x|delta,W^s_j).
* *Step missing in the remark.* Let (u,p) force D-lim y_j = x, delta in A, delta > dom p, and suppose (u',p') <= (u,p), u' of height > delta, forces that u_0, u_1 *computed for the node s = u'|delta* are both infinite. p' may already have picked another node s'. But this statement depends only on c|delta, d and s, and not on the pick.
  So change the pick in p' to s; the new condition is still below p, as delta is not in dom p, and still forces the statement. Extend u' to decide i = s_x(delta) (this extends S only) and put t = 1-i. Then D_delta is inside {j : y_j in a_delta}, a contradiction. Hence (u,p) forces that for the *true* node b cap S_delta one of u_0, u_1 is finite.
  If u_i were finite, then D_delta would be almost contained in {j : k_j = 1-i} for *every* pick, because D_delta is inside d; contradiction again. So u_{1-i} is finite, and the finite conditions (t_0,H), m of the original proof exist.
* Pressing down is done in V'[b][c], and ScP_x there is the induction hypothesis. The end of the proof is unchanged.
With this step the remark is **CORRECT**: in V[G][b] every long point satisfies ScP_x, all nodes are in Gamma, and X_Gamma (computed there) refutes I. The values of s, b, cov(M) and c are unchanged: S adds no reals, and by ccc a set of aleph1 reals in V[G][b] is contained in one of V[G].

**What it does to A_Q (PROVED HERE).** *In V[G][b] there is no uncountable Q-set.* Let r._xi (xi < omega1) be names for distinct reals. Choose increasing levels h(xi) such that every node of level h(xi) decides r_xi. Let Y be the set of xi such that b passes through the first of the immediate successors of its node at level h(xi) (S may be taken to split everywhere).
If {r_xi : xi in Y} were relatively F_sigma, some s1 would decide a code e. For h(xi) above the height of s1, a node s2 >= s1 of level h(xi) decides r_xi, hence whether r_xi is in the set coded by e; but both "xi in Y" and "xi not in Y" are still possible above s2. Contradiction. QED (Subsets of a Q-set are Q-sets, so size aleph1 suffices.)
So the last step turns the model of A_Q into one with 2^{aleph1} = c and no uncountable Q-set: the *plain* row, no longer the Q-set row. Over the ground with 2^{aleph1} = aleph3 one stays in the power row.
It does not reach a row without Souslin trees: with diamond in V choose S and S' with S x S' ccc; then S' is Souslin in V[b] and in V[G][b]. No row beyond the three of values-I.yaml is obtained.

## 6. values-I.yaml

All three models have c = aleph2, s = b = cov(M) = aleph2 and t = aleph1. So ~BN, ~D, ~C, Hu, R, and Me, M since d >= b and non(M) >= b. ~Co since t = aleph1 < c. ~Z, since with cov(M) > aleph1 every set of aleph1 reals has strong measure zero. ~O by the preserved tree. This is **cell 1** (D false, Hu, R, M true) with souslin: true.

| Entry | Row in universe-combinations.yaml | Check |
|---|---|---|
| efimov-tower-power-tree | cell 1, power, tree (`realised_all_large_power`) | X since 2^{aleph1} = aleph3 > c, hence no uncountable Q-set, E. **Right** |
| efimov-tower-plain-tree | cell 1, plain, tree (`realised_all_large`) | the collapse adds no subsets of omega1, so a set of aleph1 reals that was no Q-set stays none; ~X, E. **Right** |
| efimov-tower-qset-tree | cell 1, qset, tree (`realised_tower_qset_tree`) | Theorem A_Q gives ~E, hence ~X; tree kept by sigma-centredness, *without* a final S. **Right** |

* ~T is rightly claimed only in the last two: |X| = 2^{aleph1}, which is c there and > c in the first. An infinite compact space without nontrivial convergent sequences is not sequentially compact.
* Pa is not given. It is false (d > aleph1; the library uses this in `Universe/Realised.lean`), so nothing is lost.
* C2 is the principle c = aleph_2; correct in all three.
* The first and third models are not the library models with those rows; the entries are variants, as they should be. I read the A_Q proof again (the ideal of small sets is proper, b_xi is small for xi in A_nu and positive otherwise): correct.

## 7. A way round Corollary C', and how far it goes

C' leaves open bases that map onto 2^{omega1} without containing it. Such bases exist in ZFC.

**Proposition H (PROVED HERE, ZFC).** The functions g_sigma (all nodes sigma) can be chosen so that X_Gamma, Gamma = all nodes, contains no copy of the Cantor set, hence none of 2^{omega1}. By Lemmas 1 and 3 it is compact, zero-dimensional, of character <= aleph1, maps onto 2^{omega1} and has no point of countable pi-character. If CH fails it contains no beta N.
*Proof.* Let X^delta (delta countable, infinite) be the truncation to (s,r)|delta, a first countable compactum of size c, determined by the g_sigma with |sigma| < delta; its points are the nodes of length delta. X^delta has at most c subspaces homeomorphic to 2^omega (each is the closure of a countable set). List them as Q_alpha, alpha < c, and choose distinct p_alpha in Q_alpha, which is possible since |Q_alpha| = c.
For sigma = p_alpha take q_m -> sigma in Q_alpha, q_m != sigma. n_sigma(q_m) -> infinity, so g_sigma can be chosen to take both values infinitely often on (n_sigma(q_m))_m. The other g_sigma are arbitrary.
Let M in X_Gamma be a copy of 2^omega. Countably many of the generating clopen sets separate its points, so for some delta truncation is one-to-one on M, and its image is some Q_alpha. Let x in M lie over sigma = p_alpha and x_m in M over q_m. Then x_m -> x. But x_m is in b_sigma iff g_sigma(n_sigma(q_m)) = 1, which holds for infinitely many m and fails for infinitely many. Contradiction. QED

*Use.* Let c be regular and > aleph1, and X^0 the space of Proposition H. By Theorem C with tau = c every chain of point resolutions over X^0 with, say, two-point fibres gives a space without beta N which maps onto 2^{omega1}. **It refutes I iff it has no nontrivial convergent sequence.** So C' is no obstruction here; the question is only whether resolving points can kill the sequences. The next result says that the first round never does so under p > aleph1.

**Proposition K (PROVED HERE).** Let p > aleph1, X = X_Gamma with Gamma = all nodes and *any* g_sigma. Let y_j -> z, y_j != z. There is an infinite J such that no clopen partition of X minus {z} splits (y_j : j in J) into two infinite parts.
*Proof.* Take delta0 < omega1 with y_j|delta0 != z|delta0 for all j. For delta in [delta0,omega1) let y_j^delta agree with y_j below delta, with special bits 0 and free bits 1 - r_z(eta) at eta >= delta (all pairs (s,r) are points). Let U be a nonprincipal ultrafilter and z_delta = U-lim y_j^delta. Then z_delta|delta = z|delta, but the free bits at delta differ, so z_delta != z.
z_delta has character <= aleph1. So only aleph1 members of U are needed to express that y_j^delta -> z_delta along U for all delta, and p > aleph1 gives an infinite J with y_j^delta -> z_delta (j in J) for every delta.
Let V be a clopen subset of X minus {z}. Near y_j V is constant on a basic clopen set, which contains all points extending y_j|delta_j for some delta_j < omega1 (Lemma 1(c)). Let delta be above delta0 and all delta_j. Then y_j^delta is in V iff y_j is. As z_delta != z, V is constant near z_delta, so it contains almost all or almost none of the y_j^delta, j in J, and the same holds for the y_j. QED

*Consequences.*
1. Under p > aleph1, resolving any set of points of X_Gamma simultaneously into zero-dimensional fibres leaves a nontrivial convergent sequence: f_z(y_j) (j in J) converges in the fibre Y_z, and lifts of y_j converge to the corresponding point over z.
2. *Transfinite chains.* Let R be the set of points of X^0 = X_Gamma that lie under a point resolved at some stage. If y_j -> z in X^0 with no y_j in R and z_delta not in R for uncountably many delta (z_delta as above), then the final space has a nontrivial convergent sequence. (Off R the fibres are points, so each clopen set of the final space is locally the preimage of a clopen set of X^0 there, and the proof of K applies.)
   So the chain has to resolve points that are dense in this sense, not only the limits of the sequences.
3. K and Proposition E have the same reason: a sequence converging to a point has shifted copies converging to other points of the same G_delta cell, and a single set must split these too.

*Where the attempt stops.* After the first round the points y_j themselves are resolved. A partition at a point over z may then split the fibre over each y_j, and the step "y_j^delta in V iff y_j in V" fails. I found neither a second round that kills all sequences nor an extension of K to it. So chains over the base of Proposition H are not excluded by Theorem C, C' or K.
What would continue it: decide whether, in the space with every point doubled once, two sets of choices from the fibres over (y_j)_j can be separated at every point over the cell of z.

## 8. Other remarks
* The "diagonal" fact in the log of section 4 (proof side, (a)) is correct as written: both kinds of pairs exist cofinally below club many delta, and the two cluster points lie over the same point. The other log entries were read but not refereed.
* Section 1.2: the implication in brackets (T preserving ScP_x gives one F for all S^s) is correct.
* The manuscript's list of what is not settled (Lemma Pi, MA, b = c, PFA, Models 4, 6, 6b, 7a, 7b, 8, 12) is unaffected by this check. Proposition K uses p > aleph1 only and gives no value in those models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
