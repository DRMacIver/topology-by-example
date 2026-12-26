# Report on joint-values-1.md

Read: `joint-values-1.md` in full, `values-joint-1.yaml`, and the places it cites (`compact-convergence.md` 2.1, 2.4, 3.3, 3.4, 4.1, 4.3, 5.5, 10.3; `property-V.md` 1.1, 1.3 with Repair D; `property-B-proof-side-2.md` 2.2, 2.4; `j-and-t.md` Lemmas 6, 7 with `j-and-t-check.md`; `perfect-normality-2.md` 1, 2, 5; `axioms-12.md` 4, `axioms-check-23.md` 6).
Lean statements were read where named, nothing was compiled. Cited results already marked as checked were used, not proved again. Section 5 of the file (LEADs) was not refereed.

## 1. Errors, most important first

No claimed value is false, and all ten entries stand. Points to correct in the text:

**E1 (4.4).** The remark on ~A does not reach *every* entry `guess-qset-*`. The entry `guess-qset-large-splitting-no-compact-l-space` records no ~N, and its source (pn-2, 3.3) gives no countably compact space. It has to be left out. The other 51 entries are listed in section 4.

**E2 (section 3, bookkeeping).** "Treats every name for an order on omega1" must be "treats every name cofinally often". The aleph1 dense sets of an instance of Martin's axiom appear at some stage b, and the order must be used at a stage after b. There are aleph3 names and aleph3 stages, so this costs nothing.
The order is still ccc at that later stage: an uncountable antichain there would be one in V1[G], where the order is ccc.

**E3 (section 3, case (b)).** The Lean statement of model 6b does not contain 2^{aleph2} = aleph3. This is taken from its construction: L, then one Cohen real, a finite-support product, and an iteration of length omega2 of posets of size at most aleph1, all ccc with a dense set of size at most aleph2. So 2^{aleph2} = aleph3. The text should say that the construction is used, not the statement.

**E4 (3.3, a value left out).** ~I holds in both models of section 3: s = aleph2 < c = aleph3, so SL holds, and SL => ~I is a Lean rule. SL and ~I can be added to `martin-aleph3-V` and `nsv-martin-aleph3-V`. I have not added them.

**E5 (4.2).** "Up to finite changes" needs the form of jt Lemma 7 in which a place x uses one index if one of u_x n h(x), u_x minus h(x) is finite. With it the two posets are equal, not only similar: the conditions are defined modulo finite sets, the rows B_{c_x} occur in both cases and generate the same filter, and the union of the sets A'' of a place is almost u_x.

## 2. Verdicts

| Claim | Verdict |
|---|---|
| Section 3, the iteration, MA(aleph1), t = h = s = aleph2 | CORRECT AFTER REPAIR (E2, E3) |
| 3.1 (1), (2), (3) | CORRECT |
| 3.2, V | CORRECT |
| Claim 1, Claim 2 | CORRECT |
| 3.3 | CORRECT (E4: ~I may be added) |
| 4.1 | CORRECT |
| 4.2 | CORRECT (E5) |
| 4.3: UT, ~J, BL, ~Tr, ~N, ~K, ~L, ~T, ~I, the row | CORRECT |
| 4.3: a locally compact counterexample to N refutes A | CORRECT |
| 4.4 | CORRECT AFTER REPAIR (E1) |
| Section 2 (V, SC with A and B) | CORRECT, relative to what is cited for these models |
| Section 1 (four random models) | CORRECT |

So the twelve implications of section 0 are refuted.

## 3. What was checked

**3.1.** The support S_a contains the support of the name of the order and of the antichain which decides whether it is ccc, and is closed. So Q_a, with the trivial order in the bad case, is a P_{S_a}-name. The hull of a set S of size aleph1 is S with the S_b, b in S; it is closed after one step, as each S_b is closed.
All finite functions into omega1 are conditions, so the mixed function r u p|(k minus S) needs no names. The map u -> (u|S, u|T) preserves and reflects the order, by (1), and its range is dense. So the product statement over V1[G_R] holds.

**3.2.**
* *x and y_i.* They exist as in cc 3.3, as 2^{<c} = 2^{aleph2} = aleph3 = c. Otherwise each x outside {d_n} has an i such that no other point agrees with it on C_i, and x -> (i, L(x) n C_i) is injective into a set of size c.
* *i_v.* U_v is closed of size at most aleph2, and aleph2^omega = aleph2 in V1. So there are at most aleph2 reals to bound, each with countably many possible indices. The bound lies in V1 and below omega3.
* *Thinning.* aleph2^{aleph1} = aleph2 gives the Delta-system for sets of size aleph1. There are aleph2 order types and 2^{aleph1} = aleph2 structures on each. The isomorphisms preserve the order and the marked set R, so they are the identity on R. All S_v contain dom p*, so p* is in P_R.
* *Position of the root.* R is contained in S_w for the omitted least w, so in U_v for all later v. So the reals of V1[G_R] have indices below i_v. This is the point where aleph1 many supports of size aleph1 cause no trouble.
* *Claim 1.* The sets S_v minus R are disjoint and T has size aleph1, so S_v n T = R for all but aleph1 many v. The common extension is 3.1 (2).
* *The filter.* A*_p contains A_v for a v with p_v in G, and every A_v is in L(x). B*_p contains B_v, is a real of V1[G_R], and passes from L(y_{i_v}) to L(x). There are at most aleph1 sets, and p > aleph1.
* *Claim 2.* M has a name on a closed T of size aleph1, which may contain R. G_{S_v} is generic over V1[G_T] for P_{S_v}/G_R, and the dense sets are in V1[G_T]. "Almost all n in M are in A*_p" gives an n > j.

The proof uses p > aleph1 once, and 2^{<c} = c > aleph2 for the bound and the Delta-system. It agrees with V => 2^t = c, and with cc 3.2.

**3.3.** ~T: h <= s = aleph2 and 2^{aleph2} = c, against cc 2.1. Case (b): the iteration is ccc over 6b, so cc 5.5 applies, and C, NS => NM => ~J. The Souslin tree of 6b does no harm; MA(aleph1) destroys it.

**4.1.** C is in N, so d = N n omega1 is in C and d = c_d. For x < d the place x is treated from some step on, since the H_n exhaust d.
At that step the finite set left out is finite because z_l is in B_{c_{x+1}} for l >= n_k, and u_x misses this set. The right values on u_x are in N since h(x) is. The result is a condition, as u_x misses B_{c_{x+1}}. After it only finitely many places of u_x are free, so the limit has finitely many wrong values on u_x.
For x >= d the set u_x is almost inside B_d = {z_l}, where q is undefined for l > n_0. So q is a condition. The assignments on the finite sets w(s) are allowed as finite changes. "In all classes" and the parameter from the tree change nothing here.

**4.3, UT.** In the Lean definition C has no consecutive ordinals, and W and h(c_x) agree on almost all of A_{c_{x+1}} minus A_{c_x}, which is u_x modulo finite sets. The differences are infinite, so (A_i) is an increasing omega1-tower in the sense of the library.
**BL.** `ProperIteration.AllPic.principles_of_slalom` has the hypotheses AllPic, CH in the ground and the slalom property over the ground. In the proof of `exists_qSet_noPartition_uniformisingTower` with first argument false these are the terms `hAll`, `hCH`, `hs`. So the second route is right, and BL with UT in this row needs only a stronger Lean statement.

**4.3, ~A.** Let X be locally compact Hausdorff, perfectly normal, countably compact, not compact, and D a discrete subspace. D is open in its closure, so it is an F_sigma of X. Each closed set inside D is closed and discrete, so finite. So D is countable.
A free sequence is discrete, and removing the added point changes nothing, so aX has no uncountable free sequence and is countably tight. X is sequentially closed in aX, as each sequence of X has a cluster point in X, and it is not closed. So aX is not sequential.

**Section 2.** pV 1.3 asks for (E) at each stage, CH before omega2, the aleph2-chain condition and c = 2^{aleph1} = aleph2. The tree posets and the posets of B2 2.2.1 are proper and add no reals, so (E) holds by (a); the three forcings with reals have (E) by (b). The theorem allows iterands which change from stage to stage: the tail and the names are coded by the reals t_i.
The dependence on pic, on Shapirovskii's theorem and on the published properness proofs is inherited from the recorded entries.

**Section 1.** c(V0) = aleph2 in all four grounds.
* *LS:* aleph3^omega = aleph3 and (aleph_{omega1})^omega = aleph_{omega1}, so cc 4.3 applies.
* *Power T:* the ground has 2^{aleph1} = aleph4 and c = aleph3 at the end, so X holds. *Power S:* cof(kappa) = omega1, so X holds.
* *Plain rows:* V0 is an extension of L by a poset with a dense set of size aleph2, so 2^{aleph2} = aleph3, and pV 1.1 applies with kappa = aleph3.
* *~K:* if the added point were a G_delta, X would be sigma-compact and countably compact, so compact.

## 4. ~A for recorded entries

In each of these 51 entries ~N is recorded, A is not recorded and not derivable, and the witness is a locally compact, perfectly normal, countably compact, noncompact space of the ground model (pn 7 and 12, or pn-2 5.1, or an Ostaszewski, full or measured space). So ~A can be added. `topology_by_example.universes` finds no contradiction at the levels checked and paper.

* `guess-qset-*` (5): large-splitting-tree, narrow-tree, narrow-no-compact-l-space, no-partition-tree, no-partition-uniformity-tree. **Not** large-splitting-no-compact-l-space (E1).
* `ostaszewski-*` (all 9): all-large-notree, hechler-notree, hechler-qset-notree, hechler-qset-tree, mathias-prikry-cohen-notree, nosouslin-cohen, qset-notree, tower-qset-notree, tower-qset-tree.
* `full-*` (all 37, `full-ch-notree` included).

These values are as good as the entries themselves: I checked which space is used, not again that it survives. I did not edit `values-perfect-normality.yaml`.

## 5. Entries

All ten entries of `values-joint-1.yaml` are set to `checked: true`. The values are unchanged. `topology_by_example.universes` gives no contradiction for them at the levels checked and paper.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
