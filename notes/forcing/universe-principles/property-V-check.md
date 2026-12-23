# Referee's report on property-V.md

Read: property-V.md, BRIEF.md, compact-convergence.md section 3, compact-convergence-2.md section 1, universe-combinations.md, values-compactness.yaml, and the Lean files named below.
Lean paths are relative to `lean/TopologyByExample/Forcing/`. Nothing was built. The three files compact-convergence-check*.md were consulted only by their headings; the statements used from the two
earlier manuscripts were checked directly.

## Errors, most serious first

1. **2.5 and 2.9, "CH is used for the bookkeeping only": FALSE as a statement about the library.** The iteration `fsIterPoset` takes names of preorders *on omega1* (`fsNicePreorders`). Hechler forcing, the posets `small N B S` and the
   posets of narrow sets have size c. They enter as copies on omega1, and these exist by CH at every stage: `exists_isCopy (hCH : CHIn N)` and `exists_copy (hCH)` in `HechlerQSet/`, `HechlerSouslin/`;
   `exists_isCopy (hCH)`, `exists_clustered (hCH)`, `good_of_isCopy (hCH)` in `RandomTreeIteration/Copy.lean`, `Reals.lean`. Over a ground with c = aleph2 there is no such copy, as these posets have aleph2 inequivalent conditions, so the hypothesis `hbook` of `eventuallySplits_mixed` cannot be met at a Hechler stage.
   Rows 5 Q T, 5 Q S, 5 plain S, 7 Q T, 7 Q S therefore do not follow from the Lean statements. They do hold on paper, with iterands of size aleph2: Repair C.
2. **2.8, limit step: GAP.** "U contains an uncountable set from an earlier stage" is not justified at limits of cofinality omega1: there an uncountable U in omega1 can be new, and (c_u : u in U) is not a closed set or a real. Repair B.
3. **2.2: GAP.** The automorphism flipping c_u is said to fix p. But p says something about c_u, so its support may contain u. (For u in the support of p the argument says nothing, and there is no countable set of exceptions which works for all p.) Repair A.
4. **1.3(c): three small omissions**, repaired below (Repair D).
5. **11P plain S rests on a paper of which only the abstract was read**, by the author and by me. The article is not open access and I found no version or restatement with proof. The abstract is used correctly. By the standard of this project the value is a lead.
6. Citations: 9 plain S and 6 plain S of 1.5 need no argument about names with aleph1 coordinates. `randomPoset_keepingProfile` and `randomPoset_martinProfile` are stated for every ordinal kappa containing aleph2.
   The model `realised_noPartition` uses `spec M hb`, of which the library proves `spec_isoFixed` and `spec_finitelyDecisive`, but not `AllPic`; for Lean use `exists_noPartition_tree false`, which has the same 13 values.

No false value was found in the entries of values-compactness.yaml.

## Verdicts

| result | verdict |
|---|---|
| 1.1 random reals | CORRECT (the repair of the first version is sound) |
| 1.2 Souslin tree afterwards | CORRECT; if T is not in V0, replace V0 by V0[G_J] with T in V0[G_J], J of size aleph1 |
| 1.3 (a), (b) | CORRECT |
| 1.3 (c) and the theorem | CORRECT AFTER REPAIR D |
| 1.3.1 collapse | CORRECT |
| 1.3.2 last Souslin tree | CORRECT |
| 1.4 no partition | CORRECT |
| Corollary 1.2 of compact-convergence-2.md | CORRECT |
| 1.5, all rows except 11P plain S | CORRECT |
| 1.5, 11P plain S | CORRECT GIVEN Hirschorn's theorem (proof not read) |
| 2.1 both models | CORRECT |
| 2.2 | GAP, CORRECT AFTER REPAIR A |
| 2.3, 2.4, 2.7 | CORRECT |
| 2.5: 10, 11P, 12P plain T | CORRECT |
| 2.5: 5, 7 plain T | CORRECT AFTER REPAIR A |
| 2.5: 5 Q T, 5 Q S, 5 plain S | CORRECT AFTER REPAIR C, not from the Lean statements |
| 2.8 | GAP, CORRECT AFTER REPAIR B |
| 2.9: 8 plain S, 9 plain S | CORRECT |
| 2.9: 7 plain S | CORRECT AFTER REPAIR B |
| 2.9: 7 Q T, 7 Q S | CORRECT AFTER REPAIR C, not from the Lean statements |

## 1. V true: reconstruction

**1.1.** Notation as in the manuscript. *Reduction.* For i in C of cofinality omega1, F_i(x) = L(x) cap W_i is in W_i, because the Boolean values of "A in L(x)", for names A with support below i, have countable supports, and C is closed under them.
If Rule(x,i) and Rule(y,i) hold, F_i(x) = F_i(y) and x is not y, take f separating them. The sequence f(d_n) = E_n(r^i) has a cluster point g along F_i(x) in L^1, and f(x) = g(r^i) = f(y). So |X \ D| <= kappa * 2^{<kappa} = c.
*Uniform names.* All choices are made in V0. For i in S_0 = C cap cof(omega1) the countable support S_i of (f_i(d_n))_n meets i in a bounded set, and so does the support of the name g_i. Fodor and |beta|^omega < kappa give one R and one stationary S in V0;
thinning gives S_i contained in i' for i < i' in S. We take min S > beta, so the sets S_i \ i are pairwise disjoint and disjoint from R. There are fewer than kappa isomorphism types, so E, g do not depend on i. R is enlarged to contain the support of p.
The case distinction "{E_n} is relatively compact" is a statement about E in V0[G_R], hence the same for all i.
*Step 3.* M has a countable support T in V0. The sets S_i \ i are disjoint, so all but countably many are disjoint from T. A sequence i_0, i_1, ... of such i is chosen in V0; so the r_{i_k} are independent random reals over V0[G_{R cup T}]. The set K of convergence along M is coded there and contains
every r_{i_k}, so it has measure 1. The E_n are bounded by 1, so convergence almost everywhere gives convergence in L^1, against the choice of M_0.
*Step 4, the point of the first version.* S'' is chosen in V1 and need not be a set of independent coordinates. This does no harm: only finite sets A, B contained in S'' are used at any time; these are in V0, and r_i, i in B, is random over N = V0[G_{R cup U}], as S_i \ i is disjoint from R cup U. H is in N, since A is finite. The
subsequence n_k is chosen in N. So each finite intersection is nonempty. The compact set of all z in the intersection of the P_i cup Q_i maps continuously onto 2^{S''}, |S''| = kappa = c >= s, and 2^s is not sequentially compact. The repair is sound.
*Arithmetic.* For kappa = aleph3, c <= aleph2 and 2^{aleph2} = aleph3: lambda^omega <= aleph2 for lambda <= aleph2, and 2^{<kappa} = kappa. For kappa = aleph2 over CH: 2^{aleph1} = aleph2 is needed.

**1.2.** T adds no countable sequences, so Borel sets, their measures and the algebra are the same in V0 and V0[T], and G is generic over V0[T] by the product lemma, since T is ccc in V1. V0[T] has the same c, and 2^{<kappa} = kappa there.

**1.3, Repair D.** (i) The pairs (x,O) occurring in the induction may satisfy density only below a condition p' of N. Replace x by the name x' in N which is x if p' is in G and otherwise a constant a in N with a in O (O is nonempty; take a eventually zero). Then D(x',O) is dense in Q cap N.
(ii) In "d|w is in D(y,O')": d|w forces s into y, but the real is a code of y as a subset of omega^{<omega}, so d|w must first be extended in N to a condition which decides the code of y up to the index of s. This is possible in N, as D(y,O') asks only for some condition below c.
(iii) (N,P_w)-genericity of q_w must be part of the induction hypothesis; the author's "Detail" does this, and it must be placed before the use of N[G_w] cap V = N.
With this: *successor*, w' = w+1. Given q_w generic for N and for F_w, in V[G_w] the model N[G_w] is elementary and, by the second item in (c), all the quotient sets D/G_w are dense below r(w) in Q_w cap N[G_w]; (E) in V[G_w] gives a name q(w). *Limit*, cof omega: w_n increasing to the supremum of N cap w,
enumerate the pairs; at stage n take a name r_{n+1} in P_{w'} cap N below r_n with r_{n+1}|w_n in G and r_{n+1} in the n-th set D; continue with q|w_{n+1} below r_{n+1}|w_{n+1}, generic for N and for the reflected pairs. Then q forces every r_n into G. The support is countable. This proves (c).
The theorem follows as in 3.4 of compact-convergence.md: the sets of p which force some n > j of M into A_i are of the form D(A_i,O).

**1.3.1.** The descending sequence (h_i), i < omega2, exists in V[G]: h_{i+1} makes aleph1 decisions (C_i, and the C_{i'} for i' <= i, have size at most aleph1), and unions of chains of length at most aleph1 of conditions of size at most aleph1 are conditions.
L is a filter, as any two of its members lie in one C_i. The filter L_i generated by L cap C_i and B_i satisfies L_i cap C_i = L cap C_i, because h_{i+1} puts these sets into L(y_i) and forces L(y_i) cap C_i = L(x) cap C_i. SC in V[G] applies to L, A_i, B_i.
For the set M_0 it gives and an infinite M in M_0 on which (d_n) is decided to converge, some A_i and B_i with disjoint closures both meet M in infinite sets, a contradiction. The library's version is `LastStep.smallTestsIn`.

**1.3.2.** b is the branch of g of length e = N_i cap omega1. It is a node of S, hence in V, and it is generic for S over N_i, because S is ccc and so the empty condition is (N_i,S)-generic. For M in M_0 the set of p' in P cap N_i, such that for some s in b (p',s) forces some n > j of M into A_i, is dense: otherwise the genericity of b over
N_i[..] would give p in N_i and s in b which bound A*_p cap M, against the choice of M_0. As b is in V, this is a set in V[G_i], and (*) applies to it. S must be in V[G_h] for some h < omega2; in the row used it is in V.

**1.4.** Let P be the probability of the tail. For fixed A, s, e and y at most 1/e indices u satisfy P(y in K_u) >= e. Hence for a dense countable set of y only countably many u are possibly bad, and closing off omega times gives A such that every u bad for A has a name for K_u with coordinates in A: here
martingale convergence shows that a u bad for A, s, e on a positive set is bad for some A_n, s, e/2. Then the probability is 0 or 1 and F cap [s] is contained in K_u, against the choice of F. The sets C_{u,e} are closed: if f_k -> f in measure, pass to an almost everywhere convergent subsequence; K_u is closed, so limsup of the events
{f_k in K_u} is contained in {f in K_u}. They are nowhere dense: u is not bad, so near a given f, on finitely many clopen pieces of small diameter, f may be replaced by a point y of F close to f(G) with P(y in K_u | G_A) < e. This uses only that Phi is Polish without isolated points, and the Cantor scheme gives K with all C_{u,1/m} nowhere dense in K.
The family is point-countable. `Avoiding` in `PartitionForcing/Avoid.lean` has exactly this hypothesis, after transfer of K to 2^omega. If the partition exists only below a condition, use the normalised measure below it. CORRECT.

**1.5, facts.** Random forcing is omega^omega-bounding, so b > aleph1 and d > aleph1 are as in V0 (LEAN `randomPoset_boundingNumberEqAleph1In_iff`, `..dominating..`). cov(M) = s = aleph1 by a Sierpinski set; non(M) > aleph1 (LEAN `randomPoset_not_meagreUniformityEqAleph1In`). No uncountable Q-set: a code for a relative F_sigma has countable support T,
and for i+u outside T the bit of the real i+u is independent of W_i[G_T] (LEAN `randomPoset_not_existsQSetIn`, any kappa).

## 2. V false: reconstruction and repairs

**Corollary 1.2 of compact-convergence-2.md.** In W there is a tower-tree algebra which gives a separable sequentially compact compactum of size 2^c > c with c = aleph2 levels. In an extension with the same cardinals and c = aleph2 it stays a compactum of size > c; it is separable. Theorem 1.1 there gives sequential compactness, which only needs an inner model with t = c. I checked both
in full. t = c in the *extension* is not needed. For all extensions of section 2 the forcing is ccc of size aleph2, so the hypotheses on cardinals hold.

**2.1.** `realised_all_large` is built from `exists_ctm_sigmaCentred_souslinPair` and `realised_of_pair`; `realised_all_large_noTree` is built from `CoherentTree.exists_ctm_noSouslin_noQSet`, i.e. from `exists_ctm_martinAxiomFor_coherent` and forcing with S. So the author's condition "if built as in" is satisfied. A Souslin tree adds no reals and is ccc of size aleph1.

### Repair A (Lemma 2.2)

*Hypothesis to add:* every iterand is a Suslin ccc poset which is the union of countably many linked pieces, all with codes in W1. This holds for Cohen forcing, Hechler forcing (stems) and random forcing (closed sets of relative measure > 1/2 in a fixed clopen set).
*Proof.* Conditions are coded by reals, so the name x has a countable support, closed under the supports of the names in it. Let u be outside it. Suppose that p forces x \ k to be contained in c_u; the case of the complement is the same. By induction on the length of the iteration the conditions p such that, for each v in the finite support, p|v
decides the index of the linked piece containing p(v), are dense; take p of this kind. Let l be greater than k and all places in the domain of the Cohen part of p at u. Let a be the automorphism which changes the bits of c_u at all places >= l. It extends to the iteration, as the iterands have definitions with parameters in W1. It fixes the
name x, the Cohen part of p, and the indices of the pieces. Hence p and a(p) are compatible: if r|v is below both restrictions, it forces p(v) and a(p)(v) into the same linked piece, so there is a common lower bound at v. A common extension forces x \ l to be contained in c_u and in its complement. So x is finite, a contradiction. QED
The conclusion is only for u outside a countable set depending on x, which is what s = aleph1 needs. It says nothing about the c_u being Cohen over later models, which is false after Hechler forcing.

### Repair B (limits in Lemma 2.8)

Let lambda be a limit and let p force that U, k, b are a counterexample. If cof(lambda) > omega1, U is in an earlier model. In general (cof omega and cof omega1 together): for uncountably many u choose p_u <= p forcing u into U. By the Delta-system lemma assume that the supports form a system with root below alpha < lambda, and that p has
support below alpha. By the ccc of P_alpha some condition below p forces U_1 = {u : p_u|alpha in G_alpha} to be uncountable. Work in V[G_alpha], where (c_u) has long runs. Every uncountable U' contained in U_1 has some n >= k such that for all m some u in U' is constantly b on [n,m]. Claim: for one n, for each m there are *infinitely many* such u in U_1.
Otherwise for each n there are m_n and a finite set Z_n containing all u in U_1 constantly b on [n,m_n]; remove the countable union of the Z_n from U_1; the rest contradicts long runs. Fix this n. A condition q of the tail, below p, decides m such that no u in U is constantly b on [n,m]; q has finite support, and the supports of the p_u, u in U_1, are disjoint above
alpha. So for one of the infinitely many u which are constantly b on [n,m] the tail of p_u is compatible with q. This forces u into U, a contradiction. QED
(In Lean the same limit step is `RandomTreeIteration/Step.lean` and, with labels, `catchesLabelled_limit`.)

The steps for random forcing and for Souslin trees are correct. For random forcing: with U_e uncountable, choose u_m in U_e for m; the event "u_m in U for infinitely many m" has measure at least e, and on it n works for all m. This gives the conclusion on a set of positive measure below any condition, which suffices.

### Repair C (iterands of size aleph2)

Let W1 be the ground, after the aleph1 Cohen reals c_u, with c = 2^aleph1 = aleph2. Use finite supports, length omega2, and as iterands the posets themselves, of size at most c = aleph2, without copies on omega1.
*Size and bookkeeping.* P_alpha is ccc with a dense subset of size aleph2, so aleph2^{aleph1} = aleph2 gives c = 2^aleph1 = aleph2 at each stage and at the end. The tasks are the subsets of X (|X| = aleph1), the Souslin trees, and for 5 plain S the posets on omega1 with countable traces whose product with S is ccc. For a subset A of X the iterand is the poset for A computed at that stage. At each stage there are at most 2^aleph1 = aleph2 of them, and each
object of size aleph1 of the last model is in an earlier one. So one bookkeeping function on omega2 meets all of them cofinally often. Hechler forcing, or the poset of narrow sets, is used at cofinally many further stages.

*Cell 5: eventually splitting sequences.* (c_u) is eventually splitting over M0 by 2.2 without later forcing: x in M0[c] has a countable support. It is preserved by:
(1) *The avoiding posets of `HechlerQSet/Poset.lean`, over any model.* Let b_u, u < omega1, be infinite sets and A a set of indices. A set c is small if each infinite subset of c meets some b_u, u in A, in an infinite set. Conditions are pairs (s,f), s a finite sequence and f a map from finite sequences to small sets; an extension of t by the value k is allowed if k is not in f(t).
For A empty the small sets are the finite sets, and this is the form of Hechler forcing with promises on finite sequences; its generic function dominates. If c is not small, it has an infinite subset D which meets every small set in a finite set. Let x be a name of an infinite set. Let F(t) be the set of j which no condition with stem t excludes from x.
If j is not in F(t), the set of k with j in F(t^k) is small. Let K(t) be the set of k such that F(t^k) is not contained in F(t), and m(t,k) the least new element. If K(t) is not small, take D(t) in K(t) as above; m(t,.) is finite-to-one on D(t). The countably many *test sets* are the infinite ones among F(t) and m(t,D(t)).
Suppose that a meets every test set in an infinite set, and that (s,f) forces the intersection of a and x to be contained in n. If t is allowed by (s,f), then the intersection of a and F(t) is contained in n; so F(t) is finite. If K(t) were not small, then infinitely many k in D(t) would be allowed, and some m(t,k) > n would be in a and in F(t^k), a contradiction.
So all these K(t) are small. Add them to f. Then F(t) is contained in F(s) for each t allowed by the new condition. But some extension, with stem t, forces some j > max F(s) into x, and then j is in F(t). Contradiction. So c_u and its complement meet x in infinite sets as soon as they do so for the test sets, i.e. for all large u. QED (LEAN for copies on omega1: `HechlerQSet.exists_test_sets`.)
(2) *Souslin trees* add no reals; they also have countable traces. (3) *Ccc posets on omega1 with countable traces.* By `exists_trace_cover` (`HechlerSouslin/Traces.lean`, no CH) there are countably many sets E_n containing x, in the old model, such that each old set disjoint from x is disjoint from some E_n. If c_u met x only below k, then c_u \ k would be disjoint from an infinite E_n; this fails for large u. (4) *Limits:* `eventuallySplits_mixed`; no CH.
Result: s = aleph1. b > aleph1 and cov(M) > aleph1 by the dominating reals and the Cohen reals at cofinally many stages. The avoiding posets for the subsets of X make X a Q-set, X coded by almost disjoint sets (`HechlerQSet/Separate.lean`). They have size c, not aleph1, and there are 2^aleph1 = aleph2 of them at each stage.
 - *5 Q T:* all posets are sigma-centred, so the tree of M0 remains Souslin. *5 Q S:* all Souslin trees are used. X is a Q-set in both.
 - *5 plain S:* over M0' the coherent tree S survives the Cohen reals and Hechler forcing (sigma-centred), and the other tasks by their definition; coherence is absolute. In the last model `MartinAxiomTraces` holds, and `not_existsBinarySouslinTreeIn` (`HechlerSouslin/Trees.lean`) uses only this and the coherence of S. S adds no reals and is ccc of size aleph1, so b, s, cov(M), non(M), d, c and 2^aleph1 are kept.

*Cell 7, Q rows.* Take X in M0 of size aleph1, and as set of labels a set Z_0 in M0 of size aleph1 which contains X and the empty set and is closed under the continuous pairing of `IsJoin`; finite sets of points of X are then coded by labels (in the library all reals of M0 are labels, which needs CH in M0: field `Ready` of the book). Let N be the poset of pairs (s,Y), Y narrow. The colour of (s,Y) is (s, width of Y). A sequence (s,Y_j) of one colour has the cluster point (s, lim_U Y_j), U an ultrafilter; this uses no CH and no copy.
 - *Start.* In M0[c] let Z be an uncountable set of pairs (u,y), y in Z_0, the set of labels. Choose p_u forcing (u,y_u) into Z; thin out to a Delta system with one root and one finite sequence s = p_u(u). All but countably many y_u are condensation points of the labels chosen. So for one (u,y) in Z, each neighbourhood O of y and each t extending s, some (u',y') in Z has y' in O and c_{u'} extending t. This is the labelled form of long runs.
 - *Step for N.* Let Y be a name of an unbounded set of labelled indices. For some colour the set of pairs forced into Y by conditions of this colour is unbounded, and it lies in the current model. Apply the property there: this gives n. For each m and each neighbourhood from a countable base take a condition of the colour which forces a suitable pair into Y; a cluster point of this sequence forces infinitely many of them. So the poset has the property.
 - *Coding posets for subsets of X, Souslin trees, limits:* `Linked.exists_covers_or_bounds`, `catchesLabelled_limit`, or Repair B with labels; no CH in these arguments.
 N makes the reals of the current model meagre and adds a Cohen real, so cov(M), non(M) > aleph1. Long runs give b = s = aleph1 (`HasRuns.boundingNumberEqAleph1In`, `.splittingNumberEqAleph1In`). For 7 Q T all posets are sigma-centred (N: conditions with one s are compatible), so the tree survives.

### The remaining results

**2.3.** Correct. In (a) a countable set of witnesses in the ccc extension is covered by a countable set of the ground, which has a bound in H. **2.4.** e_x(n) is a continuous function outside C_n. The last n at which e_x(n) > f(n) exists or does not, since f dominates e_x for x in R_b; so the K_{m,v} cover R_b \ union C_n, are closed and disjoint, and miss a dense countable set. For R_a = M0[H_a][random part] a countable sequence of
codes is one real, hence in some R_b. **2.7.** Correct, also at limits of cofinality omega1, because a closed set is one real. It must be started below a condition. In the rows, X of size aleph1 appears before the end and a later tree gives Y.

**2.9, 8 plain S.** The Cohen reals are a Luzin set, trees add no closed sets, limits as in 2.7. All tasks have size aleph1: no CH. **2.9, 9 plain S.** `exists_keepingMartinAxiom` has the hypothesis GCH, but all its iterands are preorders on omega1; GCH serves only for the count of tasks, for which 2^aleph1 = aleph2 suffices. `exists_family` uses CH to build B. Here instead: the Cohen functions c_u are unbounded in M0[c], and recursively let
f_a bound c_a and all f_b, b < a, modulo finite; (f_a) is increasing and unbounded. The restricted axiom implies cov(M) > aleph1, so d > aleph1; b = aleph1 is witnessed by (f_a). Then `randomPoset_keepingProfile` applies as it stands: its hypotheses are B, `KeepingMartinAxiomIn`, b = aleph1 < cov(M), and not GCH. c = 2^aleph1 = aleph2 by `randomAleph2_continuum`, `randomAleph2_power_iff`.

## 3. Rows and all 13 values

Order: BN X D C Hu Me R M E Z Co O Pa (+ true, - false). In every row BN, X, C, Z, Co are - and D is + : c > aleph1, 2^aleph1 = c, s = t = aleph1; Z fails by b = aleph1 or by cov(M) > aleph1, and for 6 plain by `randomPoset_not_borelIn`; Co fails with s = aleph1.

| row | Hu Me R M E O Pa | V | hypotheses of the constructions over the ground used |
|---|---|---|---|
| 6 pl T | + + - + + - - | + | `exists_random_souslinPair` wants c = aleph2 or CH; for aleph3 reals use `randomPoset_*` for general kappa and `randomPoset_preserves_binarySouslinTree` |
| 6 pl S | + + - + + + - | + | `randomPoset_martinProfile`: MA(aleph1), kappa >= aleph2 |
| 8 pl S | - + + - + + - | + | `exists_cohen_noTree false` |
| 9 pl T | - + - + + - - | + | general kappa, as 6 pl T |
| 9 pl S | - + - + + + - | + | `randomPoset_keepingProfile`, kappa >= aleph2 |
| 10 pl S | - + - - + + - | + | `realised_miller_noTree` |
| 11 pl T | - - - + + - - | + | 1.4 over `exists_ctm_avoiding`; GCH ground, so 2^{aleph2} = aleph3 |
| 11P pl T | - - - + + - + | + | `realised_random` |
| 11P pl S | - - - + + + + | + | Hirschorn; d = aleph1 and the partition from CH (`randomAleph2_closedPartitionIn`) |
| 12 pl T, S | - - - - + -,+ - | + | `exists_noPartition_tree`, `exists_noPartition_noTree` |
| 12P pl S | - - - - + + + | + | `realised_sacks_noTree` |
| 1 pl T, S | in Lean, D - | - | see 2.1 |
| 5 pl T | + + + + + - - | - | sigma-centred iteration, Repair A |
| 5 pl S; 5 Q T; 5 Q S | + + + + (+;-;-) (+;-;+) - | - | Lean hypotheses NOT met; Repair C |
| 7 pl T | - + + + + - - | - | 2.3(a), Repair A |
| 7 pl S | - + + + + + - | - | Repair B |
| 7 Q T, S | - + + + - -,+ - | - | Lean hypotheses NOT met; Repair C |
| 8 pl S | - + + - + + - | - | tasks of size aleph1 |
| 9 pl S | - + - + + + - | - | tasks of size aleph1; `randomPoset_keepingProfile` |
| 10 pl T | - + - - + - - | - | 2.3(b) |
| 11P pl T | - - - + + - + | - | 2.4 |
| 12P pl T | - - - - + - + | - | 2.4 |

(The entries "1 pl" have the 13 values of `realised_all_large` and `realised_all_large_noTree`.) "Built over L" may be replaced by "over a model of GCH": then 2^{aleph2} = aleph3 after a ccc forcing of size aleph2. This matters, as `exists_ctm_sigmaCentred_souslinPair` is stated only as an existence theorem, over `exists_ctm_gch_souslinPair`; the value of 2^{aleph2} has to be read off its proof.

**Hirschorn.** J. Hirschorn, Random trees under CH, Israel J. Math. 157 (2007) 123-153. PUBLISHED (not read; abstract only): it is consistent with CH that Souslin's hypothesis holds in every forcing extension by a measure algebra. This gives exactly what the row needs, for the algebra of aleph2 random reals.
If 2^aleph1 > aleph2 in that model, collapse it by partial functions of size at most aleph1. This adds no omega1-sequences; a name for a tree on omega1 uses aleph1 coordinates and is, up to a permutation of coordinates, a name of the old model; so the property and CH persist. The author's remark is right.

**Entries of values-compactness.yaml from property-V.md** (five lines for listed models and the variants from `random-hirschorn-11P-plain-S` to `narrow-qset-over-sigma-centred-7-Q-S`): model, value and row are right in each. ~C2 is right for the aleph3 models, C2 for the others; TT holds in the V-false models since the tower tree is in the ground.
Changes needed are in the sources only: the entries for 5 plain S, 5 Q, 7 plain S, 7 Q should cite Repairs B, C of this file; `random-hirschorn-11P-plain-S` should be marked as conditional on a paper not read; the entry for `realised_noPartition` is a paper value (1.3.2), whereas the same row is within reach of the library by `exists_noPartition_tree`.

## 4. Order of lemmas for Lean

`SC_imp_V` and `SplittingColumns.separableSeqCompactCardinality` give V from SC. `SplittingColumnsIn.exists_sentence` transfers the internal form.

**Part A, rows which the present machinery covers.** SC is in Lean for the rows 8 plain T, 10 plain T, S and 12P plain T, S (`ConvergenceModels/CohenModels.lean`, `IterationModels.lean`). Further rows with no new forcing:
1. `FinitelyDecisive V Q -> RowHitting.MeetsTraces V Q`, directly from `PartitionPromise.exists_meets`. Then `IndexedRows.rowPreserving_of_meetsTraces`. (The existing `rowPreserving_of_finitelyDecisive` is for the other notion, `RowHitting.RowPreserving`.)
2. `Supplies (promiseSpec ..) IndexedRows.RowPreserving`, from 1 and `supplies_promise_finitelyDecisive`.
3. `Supplies (cohenSpec ..) IndexedRows.RowPreserving`, from `IndexedRows.rowPreserving_of_countable`, as in the proof of `supplies_cohen_rowPreserving`.
4. **8 plain S:** `exists_cohen_noTree false`, `smallTestsIn_souslinFree` with `supplies_cohen_isPicIn` and 3, then `LastStep.splittingColumnsIn`.
5. **12 plain T:** `exists_noPartition_tree false`, `smallTestsIn_iteration` with `supplies_promise_isPicIn` and 2, then `LastStep.splittingColumnsIn`.
6. **12 plain S:** `exists_noPartition_noTree false`, `smallTestsIn_souslinFree` with 2, then `LastStep.splittingColumnsIn`.
So the machinery covers all V-true rows with non(M) = aleph1 in the manuscript. It cannot cover the rows with non(M) > aleph1 (6, 9, 11, 11P): row preservation keeps the ground reals nonmeagre.

**Part B, random reals.** 1. Names of reals and of filters with countable supports; club C (from `randomPoset_hasCCC`). 2. Pressing down with countable supports. 3. The tail of the random algebra as a random algebra over the intermediate model, and measurable E_n with f(d_n) = E_n(r). 4. L^1 compactness: Step 3. 5. Step 4: finite intersections; the map onto 2^c; `2^s` is not sequentially compact.
6. Row 11P plain T from `realised_random`, with `ccc` tree step 1.2. 7. For the aleph3 rows: the ground theorems with 2^{aleph2} = aleph3 in their conclusions; then `randomPoset_martinProfile` (6 plain S), `randomPoset_keepingProfile` (9 plain S), `randomPoset_preserves_binarySouslinTree` (6, 9 plain T). 8. Lemma 1.4 from `Avoiding`, `not_closedPartitionIn_of_avoiding` as a pattern, and `exists_ctm_avoiding` (11 plain T).

**Part C, V false.** 1. The tower-tree algebra from t = c in an inner model and its sequential compactness in extensions (Theorem 1.1 and Corollary 1.2 of compact-convergence-2.md). 2. The two models of 2.1: `realised_all_large`, `realised_all_large_noTree`. These need no new forcing. 3. Replace `hGCH` by c = 2^aleph1 = aleph2 in the bookkeeping for preorders on omega1 (`exists_book_default`, `ccc_aleph2_poset_cardinal_bounds`): this gives
8 plain S (2.7, Luzin set) and 9 plain S (family (f_a) without CH, `exists_keepingMartinAxiom`, `randomPoset_keepingProfile`). 4. A finite-support iteration with iterands on omega2 in place of omega1, i.e. a version of `fsNicePreorders` and `fsIterPoset` for preorders on aleph2; its ccc, size and cofinality lemmas. 5. With 4: Hechler and random iterations; Repair A or, simpler, eventual splitting (`eventuallySplits_mixed` restated for iterands on omega2);
rows 5 plain T, 5 Q, 5 plain S. 6. `Clustered` and `catchesLabelled_extend` restated for iterands on omega2, labels in a set of size aleph1: rows 7. 7. Lemmas 2.3 and 2.4 and iterations of length omega1: rows 10, 11P, 12P plain T.

## 5. Changes to make in property-V.md

* 2.2: add the hypothesis on linked pieces and replace the proof by Repair A.
* 2.5, last two paragraphs, and 2.9, last row: delete "only to have such a sequence and a bookkeeping" and "for the bookkeeping only"; insert Repair C.
* 2.8: replace the sentence on limits by Repair B.
* 1.3(c): insert the three points of Repair D.
* 1.5: call 11P plain S conditional on the published theorem; cite the theorems for general kappa; in the row 12 plain T name `exists_noPartition_tree`.
* 1.2: say that T may be taken from V0[G_J].

## Not checked

The proof in Hirschorn's paper. The Lean files were read, not built, and their long proofs were read only at the places where CH, GCH or the size of the iterands enters. In Repair C, `exists_trace_cover` and the step for the linked coding posets in cell 7 are taken from the Lean proofs quoted there; only their hypotheses and their use of omega1 were checked.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
