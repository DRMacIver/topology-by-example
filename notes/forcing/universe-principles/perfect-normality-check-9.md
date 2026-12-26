# Referee report on `perfect-normality-9b.md`, sections 7.1, 7.2 and 7.4

Read: 9b in full; `perfect-normality.md` sections 1-3, 11; `Definitions.lean`; `universe-combinations.md`; the rules and values with N, DP, CD, EG; in Lean `TowerQSet/{Narrow,Step,Book,Model}`, `HechlerQSet/{Poset,Step,Preserve,Separate,Model}`, `Mathias/{Model,Realised}`, `Universe/Realised`, `SouslinExtension/QSet`. Nothing was compiled.

## 1. Verdicts (errors first)

| Item | Verdict |
|---|---|
| 7.2, last sentence: "So N holds in a universe of the row 2B plain T" | **GAP.** Plain means "no uncountable Q-set" (E true). 9b never mentions this, and nothing in the proof gives it (section 2) |
| 7.2, first sentence: T Souslin, N, cov(M)=t=aleph1, b=s=c=aleph2, Borel's conjecture | CORRECT AFTER REPAIR (bookkeeping; section 4). So N holds in 2B plain T **or** in 2B Q T, and it is not known which |
| 7.4.2, use of the library | the citation is wrong for 5 Q T: the Lean theorem has a closed list of iterands. For 1 Q T the preservation theorem admits the new posets. Neither bookkeeping theorem admits them. Repaired in section 5 |
| 7.4.2, one step for L(v) | CORRECT AFTER REPAIR (two cases missing; section 5) |
| Theorem 7.4.2 (N in 1 Q T and in 5 Q T) | **CORRECT AFTER REPAIR** |
| Lemma 7.1, coding, M(H), destruction | CORRECT (two details added, section 3) |
| Lemma 7.4.1 (R) | CORRECT |
| Section 10, "44 to 41 rows" | should be 42 |

**Yaml entries (`values-perfect-normality.yaml`).**
* `filter-laver-tower-qset-tree` (1 Q T): may be marked checked, with this report as part of the source.
* `filter-laver-hechler-qset-tree` (5 Q T): the same.
* `selective-coideal-mathias-tree` (2B plain T): **may not be marked checked.** With `E` deleted from its values, and "cell 2B plain T" replaced by "cell 2B plain T or Q T", it may. It then realises N for no single row.

## 2. The gap in 7.2: uncountable Q-sets

E is `SmallNormalExtent`, with the exact form "no uncountable Q-set". The row 2B Q T has all the other values that 7.2 proves (the two rows differ only in E), and it occurs. So these values cannot give E.

*How the library gets E.* `realised_mathias` does not show that the iteration has no Q-set. It uses `realised_of_pair`: a second Souslin tree T1 is carried through the iteration and then forced with, and `souslinTree_not_existsQSetIn` applies. The other route is 2^{aleph1}>c followed by the collapse. Neither is available here as it stands.
* *Second tree.* Forcing with T1 adds no reals but adds new families v of size aleph1, hence perhaps new counterexamples to N. A T1-name for v needs one real B in V[G] and one t in T1 such that t forces B to be almost contained in each v_{a,n}. So B is almost contained in all values of v_{a,n} possible below t. For incompatible nodes these values may be disjoint. The tasks of 7.2 do not treat this.
* *Power row.* 9b says itself (7.3) that aleph2 stages do not treat 2^{aleph1}>aleph2 families.
* *Definability.* The argument for Suslin posets does not apply, since M(H(v)) has a parameter of size aleph1.
* *Laver property.* It gives nothing about closed sets. Given closed sets by trees S_k and f increasing to infinity, replace S_k at level f(n) by {s : s|g(n)∈S_k}, with g slow. The closed sets are the same, and at level f(n) only a few bits have been used. So every F_sigma set has a code captured by a small slalom of the ground model.

*The method can code subsets.* **Proposition.** *Assume CH. There is an uncountable X⊆2^w such that for every Y⊆X there is a family v for which H(v) has (0), (P), (Q) and M(H(v)) makes Y both F_sigma and G_delta relative to X.*
Proof. Let (N_g : g<w1) be a continuous chain of countable elementary submodels covering the reals, with (N_h : h<=g)∈N_{g+1}, and let x_g∈N_{g+1} be Cohen over N_g. X={x_g}. Then for g<=g_1<...<g_k the tuple (x_{g_1},...,x_{g_k}) is Cohen over N_g. Let D be the countable set of clopen subsets of 2^w, and for x∈X let v_x={C∈D : x∈C iff x∈Y}. With enumerations e_a:w→a of the infinite a<w1 let v_{a,n} be the intersection of v_{x_{e_a(i)}}, i<n, without the first n members of D. Then A∈H(v) iff for each finite e⊆X infinitely many C∈A agree with Y on e; as v generates a filter, (0) holds.
(P) and (Q) together: let A_n decrease in H(v), or let A_n=A with a partition of A into finite sets. Choose g with these data and Y∩{x_h : h<g} in N_g. For a finite e0⊆{x_h : h<g} and labels z∈2^k let W(e0,z) be the set of tuples u for which, for every n, infinitely many C∈A_n agree with Y on e0 and give u_i the label z_i. It is a G_delta coded in N_g and contains each tuple of later points with labels z. This tuple is Cohen, so W(e0,z) is comeagre in some basic box around it. In N_g choose C_n∈A_n, distinct and in different pieces, so that for all e0, z, all boxes b in which W(e0,z) is comeagre and all boxes b'⊆b, infinitely many C_n agree with Y on e0 and give the label z somewhere in b'. Then the set of u∈b which have label z for infinitely many of these C_n is comeagre in b and coded in N_g, so it contains the tuple. Hence {C_n}∈H(v).
The generic B is almost contained in each v_x. So for x∈X: x∈Y iff x lies in almost all C∈B, iff x lies in infinitely many C∈B. QED

This does not show that the model of 7.2 has a Q-set: after a Mathias real X no longer has strong measure zero, and this particular v need not stay selective. It shows that "H(v) is a selective coideal" does not prevent coding of subsets of an uncountable set, which is the point where a proof of E must do some work. Restricting the tasks to families from actual spaces does not help by itself: I found no property of such v which excludes coding.

*What would close the gap:* a property "Y is not F_sigma in X", for Y⊆X generic over an intermediate model, which M(H(v)) and countable supports preserve; or a treatment of T1-names. A definite value could also come from the row 2B Q T, by adding M(H(v)) to `Forcing/CreatureTower`; then one must prove that M(H(v)) keeps the points of X outside narrow sets. I did neither.

## 3. Lemma 7.1, reconstructed

*Exact statement.* N quantifies over all spaces in `Type`, with `PerfectlyNormalSpace` and no separation axiom. The T0 quotient is T6, and all three properties pass both ways. Sizes and weights do not matter: from any counterexample one takes only the countable D and the aleph1 sets v_{a,n}=V_{a,n}∩D, a family of aleph1 subsets of w.

*Data.* Part 1, section 1 (a)-(c), gives countable spread, Y={y_a} HS, D⊆Y countable, Z=cl(D)⊆∪U_a and Z\U_a nonempty. Points are G_delta and X is regular and countably compact, so X is first countable.
* (0) clear. H is also closed under finite changes, since D⊆U_c; this is needed for sequences decreasing modulo finite sets, that is, for (H,⊆*) to be sigma-closed.
* (P) E\U_a is nonempty by countable compactness. A type w1 sequence in E outside larger and larger U_a is right-separated, so HS; {e_i} is dense in it and cl{e_i} lies in no U_a. As e_i∉D and X is T1, W^i_n∩A_n is infinite. So the choice works and A\A_n is finite.
* (Q), (R) correct: E_i converges to e_i, so C has every e_i in its closure.
* *Coding* correct. The V_{a,n} are taken decreasing in n. The finite intersections of the v_{a,n} contain some v_{b,m}, so F(v)-positive means "in H(v)".
* *M(H).* D\v_{a,n} is not in H, so by (0) the generic U contains every v_{a,n}. U is Ramsey by (P), (Q) and because no reals are added. Pure decision and the fusion for Ramsey ultrafilters give at most 2^n values for the n-th value of a bounded name, hence the Laver property.
* *Destruction.* Nothing about the space has to be reflected: if a real B of the **final** model is infinite and almost contained in each v_{a,n}, then the space of the final model is not countably compact there. This answers the question whether destruction at a stage reaches the last model. It does, because v is the family of the last space.

## 4. Theorem 7.2, the part that is correct

*Reflection.* What is reflected is not "X is a counterexample" but "(0), (P), (Q) hold for H(v) in V_a". Membership in H(v) is absolute. For an object of V_a (a sequence, or a set with a partition) 7.1 in V[G] gives a solution, a real. V_a satisfies CH for a<w2, so the solutions for objects of V_b appear before some b'<w2, and closing off gives a club C_v; for a∈C_v of cofinality w1 the reals of V_a are those of earlier stages. So (0), (P), (Q) hold in V_a. At cofinality w this would fail, so cofinality w1 is needed.

*Repair of the bookkeeping.* "aleph2 sets, one for each name" must be defined before the iteration. In V fix a partition of {a<w2 : cf a=w1} into stationary sets S_{b,i}, b,i<w2, and let S_{b,i} treat, at a>b, the i-th P_b-name of a family v. There are aleph2 nice P_b-names since 2^{aleph1}=aleph2. By the aleph2-chain condition C_v contains a club of V, and S_{b,i} meets it.

*Values.* The iterands have size aleph1 under CH and are proper, so the iteration has the aleph2-chain condition and CH holds before w2. Laver property over V: the aleph1 meagre sets coded in V cover the reals, so cov(M)=aleph1 and t<=add(M)<=cov(M). Mathias reals are unsplit and dominating. Borel's conjecture: a set of aleph1 reals lies in some V_a, a later Mathias stage exists, and the tail has the Laver property.
*The tree.* A sigma-closed poset keeps T Souslin: for a countable elementary N and d=N∩w1 build a decreasing sequence deciding, for each name of a maximal antichain in N and each of the countably many nodes of level d, a member below that node. A sigma-centred poset keeps T ccc. The limit step is in Lean (`PartitionForcing.Different.souslin_iteration_of_step`, see `axioms-check-9.md`), so Miyamoto's paper is not needed.

## 5. Theorem 7.4.2, repaired

**What the library admits.**
* `Tower.narrow_iteration`: every stage must be good (ccc) and have an iterand with `CountableTraces` or, if the sequence is narrow at the stage, `Robust`. `Robust` is an abstract one-step property, so L(v) is admitted once it is proved robust.
* `Avoid.eventuallySplits_mixed`: the iterands must have countable traces or be copies of Hechler forcing or of `small` posets. **L(v) is not on the list.** The proof does extend: `avoid_step` uses the special poset only through `exists_test_sets` and trivial facts on copies. So the theorem holds for any ccc iterand with the following property.
  > (TS) For each name of an infinite set and each condition there are countably many infinite sets in V_a such that, if a set c meets each of them in an infinite set, then no stronger condition forces the named set to be almost disjoint from c.

  `Narrow.robust_of_test` derives `Robust` from (TS) as well. So one lemma serves both rows.
* `exists_tower_book` and the book of `HechlerQSet` have no clause for L(v). The clause for a first-order property treats names which have the property at *all* late stages. L(v) is computed anew at each stage and (P), (R) hold only on a club at cofinality w1, so this clause does not apply. A new book is needed: on the stationary sets S_{b,i} of section 4 take a name for L(v) if H(v) has (0), (P), (R) at the stage, and Hechler forcing otherwise; the other stages remain cofinal and do the old tasks.
* `existsQSetIn` holds for every book in which the avoiding posets occur after each stage for each nontrivial name. `not_bounding_and_not_meagreCovering` and `not_splittingNumberEqAleph1In` need only cofinally many Hechler, respectively Laver-Prikry, stages (and, for the latter, narrowness at the stages). So extra stages do no harm.

**(TS) for L(v).** Let H=H(v) have (0), (P), (R) in V_a, and let x name an infinite set, below a condition (s0,f0). For a stem t let F(t) be the set of j such that no condition with stem t forces j∉x. Conditions with one stem are compatible.
*Case 1:* F(t) is infinite. Put F(t) on the list.
*Case 2:* F(t) is finite and B={n : F(t⌢n) is not contained in F(t)} is in H. For n∈B let h(n)=min(F(t⌢n)\F(t)). If {n : h(n)=j} were positive, every condition with stem t could be extended to one forcing j∈x, so j∈F(t), a contradiction. By (0) all sets {n∈B : h(n)>k} are positive. By (P) there is B'⊆B in H on which h is finite-to-one. Take E_i⊆B' from (R), and put all h[E_i] on the list. They are infinite.
*Some such t is always reachable.* Let (s,f)<=(s0,f0), and suppose that all t reachable from s along f are in neither case. Then F(t) is finite and {n : F(t⌢n)⊆F(t)} contains a member of F(v), since its complement is not positive. Shrink f accordingly. All reachable t then have F(t)⊆F(s), and the new condition forces x⊆F(s), a contradiction. (9b omits Case 1 and this step. It is needed because (s,f) is arbitrary, not in the countable model.)
*Conclusion.* Let c meet each listed set in an infinite set, let (s,f)<=(s0,f0) and m<w. Take t as above, reachable from (s,f). In Case 1 some j∈F(t)∩c is larger than m, and an extension of (t,f) forces j∈x. In Case 2, {n∈B' : h(n)∈c} meets each E_i in an infinite set, since h is finite-to-one. So it is in H by (R) and meets f(t) in an infinite set. Choose n there with h(n)>m. Then j=h(n)∈F(t⌢n)∩c, and an extension of (t⌢n,f) forces j∈x. QED

For 1 Q T use c=w\T_ξ, for 5 Q T use c=a_ξ and c=w\a_ξ, for ξ beyond the indices of the countably many listed sets.

**Rest of the proof.** Reflection as in section 4; the solution for (R) is the sequence (E_i), a real, and the clause "every C⊆B" passes down from V[G] to V_a. FS iterations of ccc posets of size aleph1 satisfy CH before w2 and add no reals at cofinality w1. L(v) is sigma-centred, has size aleph1 and adds an infinite range almost contained in each v_{a,n}. T stays Souslin (`fsIter_sigmaCentred_preserves_binarySouslinTree`).
*Values in the entries.* The Q-set gives ~E, and 2^{aleph1}=c gives ~X. Cohen reals give R, so ~Z. b>aleph1 gives Hu, Me, M, ~Pa. T gives ~O, ~L, ~K, ~Co. The kept tower gives ~C in 1; s=aleph1 gives D and ~C in 5; the Laver-Prikry reals of the library give ~D in 1. All 13 values of both rows are determined.

## 6. Does the method prove too much?

* **CH and T refute N** (`BN, ~O => ~N`): consistent. CH fails at the end, and each space is destroyed only later.
* **DP => ~N, CD => ~N, EG => ~N**: rules for one universe. The theorems imply that DP, CD, EG fail in the new models. DP => D excludes nothing in 5 Q T, where D is true; there DP must fail because N holds. No recorded entry with ~O and DP, CD or EG is one of these models.
* **Theorem G and section 11 of part 1** (FS iterations with property K over a model with aleph3 generic subsets of w1; the Mathias iteration over diamond): there N fails since some space is never treated. The new theorems need 2^{aleph1}=aleph2 below and treat all families. They do not extend to the power rows, as 9b says.
* **Section 3 of part 1**: posets with property K keep an old sub-Ostaszewski space. L(v) keeps it too, but not countably compact. So K fails and N holds, as entered.
* **A tower must not be destroyed in 1 Q T.** Let v be given by a tower (T_ξ). (R) fails: otherwise for each ξ some E_i is almost contained in T_ξ (if not, remove T_ξ from each E_i), so one E_i works for uncountably many ξ and is a pseudo-intersection. For the v of a space there is no such contradiction, since i depends on (a,n). So (R) separates the two cases, and "(P) alone" would not be enough for t=aleph1 in this row.
* **b=aleph1, d=aleph1**: L(v) and M(H) add dominating reals, so the method says nothing there. b=aleph1 or a Souslin tree refutes K (`not_perfectlyNormal_of_boundingNumber_eq`, `~O => ~K`). I found no source which gets a counterexample to N from either alone, and 7.4.2 shows that a Souslin tree with t=aleph1 does not give one.
* **C => N**: t=aleph1 in the new models, so they also show that the converse fails with a Souslin tree.

## 7. Does b=aleph1 with a Souslin tree refute N?

Not settled; I spent little time on it, and it must not be listed as open on this basis. One search found no statement either way.
* *Against N.* Section 8 of 9b stops at a guess for "not dominated" along w1. I have no replacement; b=aleph1 gives an unbounded family but no guess at stationarily many levels.
* *For N.* One needs a real almost contained in all v_{a,n} which does not make the old reals bounded. For Mathias forcing with a filter F⊇F(v) this is the question whether F(v) lies in a Canjar filter. The natural attempt needs (P) for finite subsets of D. For a sequence of families of finite sets, compactness bounds the search for each v_{a,n} separately, and the aleph1 bounds may form a dominating family under CH. This is the failure 9b names in 7.3, and I could not remove it.

## 8. Changes wanted in 9b
1. 7.2: replace the last sentence by "So N holds in a universe of the row 2B plain T or of the row 2B Q T"; state the missing proof of E as in 7.4, "1 plain T, 5 plain T", where the same point is seen.
2. 7.2: the bookkeeping of section 4.
3. 7.4.2: the lemma (TS), the extension of `eventuallySplits_mixed`, the new book.
4. Section 10: 42 rows; the summary line without 2B plain T.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
