# Check of the R* plan: `IdealPrincipleIn`, H1, H2 (`r-star-lean-plan.md`)

Independent reading, 23 December 2026 (UTC). [18] = `property-B-check-18.md` (the manuscript), [21] = `property-B-check-21.md`. Labels: PROVED HERE (no second reader), READ (where), MEMORY. Nothing was built.
W = last model of the countable support iteration of length omega2, W_b = model at stage b, N = W with omega1 random reals. PI = `IdealPrincipleIn`. I_b = I n W_b. R*(V) = the poset for all good ideals of V.

## 0. Errors first
**E1. Parts 10 and 11: the stages at which R* is used are wrong if "alternate" is ported as it stands.** Part 10 finds I_b in W_b only at closure points b of cofinality omega1. These are limit ordinals. In the library `alternate A B` uses A at even stages, B at odd stages, and "limit ordinals are even" (READ, `ProperIteration/Alternate.lean`). `PartitionPromise/SouslinFree`, the file named as pattern for part 11, has the Souslin poset in place B, so only at successor stages; there "cofinally many stages" is enough, because a tree is a set of size aleph1. For ideals it is not enough for this proof: R* would never be used at a closure point. Repair U1.
**E2. Part 10: "every uncountable S in W_b has an infinite subset in I_b" cannot be got by closing off under the sets S.** W_b has at least aleph2 subsets of omega1, and new ones appear at stage b itself, also when cf(b) = omega1. The claim is true. Repair U2: close off under the *countable* sets.
**E3. Part 10: "I n W_a is in W_b for each a < b" does not give "I n W_b is in W_b".** One needs one name of I for all a. Repair U3.
**E4. [18] does not prove H1.** Theorem 3.6 of [18] treats only the ideals of names of trees. H1 (all good ideals of W) is an addition of the plan. It is true, by section 3, but [21] has not checked it.
No counterexample to any statement was found. E1 to E3 are gaps in the proof of H1; all three close.

| Statement | Verdict |
|---|---|
| `IdealPrincipleIn` against the text of H1 | CORRECT (section 1) |
| D1 (coordinates are the ideals), `IsPicIn` without the clause on the intersection | CORRECT |
| D2; parts 3-8: R* totally proper, pic, generic sets | CORRECT (section 2) |
| aleph2-chain condition, CH at the stages before omega2 | CORRECT, relative to the library's theorem on the pic |
| Part 10, reflection | CORRECT AFTER REPAIR (U1, U2, U3) |
| Part 11, H1 | CORRECT AFTER REPAIR (U1) |
| Risk 1, "way out" by ideals of trees | CORRECT AFTER REPAIR (U4): it does not give PI |
| H2 | CORRECT as a statement; proof only read in Lean (section 4) |
| Values in the six rows; b = aleph1, b > aleph1 | CORRECT, with the stages of U1 (section 5) |
| Consistency of PI with d = aleph1, towers, b > aleph1 | CORRECT (section 6) |

## 1. The Lean statement
* *Hypothesis on S.* The plan: no uncountable set is orthogonal to I. Lean: each uncountable S contains an infinite member of I. Equivalent, as I is closed under subsets: if x in I meets S in an infinite set, then x n S is in I.
* *Uncountable.* `IsCofinalAleph1In` means unbounded in omega1; the same, as omega1 is regular in V.
* *Union.* `IsDirectedIdeal` has finite unions as a clause. [18] 3.1 says "ideals", so it means the same. The clause is used: in T1 the set x_p|F u (A n K) must be in I_F. It does not follow from the other clauses. (Example: all countable x which are finite or do not contain 0.)
* *Conclusion.* All countable subsets, in V, of X are in I. As in the plan.
* *Absoluteness.* "Infinite" is meant outside V, which agrees with V, as V is transitive. "Countable" is meant in V, as it should be.
* PI is a statement on W. It is **not** claimed for N, and nothing in the plan needs it there.

## 2. The poset (parts 3-8): CORRECT
I went through [18] 3.1-3.5 with T1, T2. Points tested:
* *3.2.* L_A = x_p|F u (A n K) is in the submodel, since A minus K is finite. q <= p' in D has x_q|F in some L in Y, against the choice of Y. Several coordinates change nothing, as F is finite.
* *3.3.* Only coordinates in F_n are controlled at step n. A coordinate j which enters at step n has x_{p_n}(j) in I_j, and later only points of K_j. So x_q(j) is in I_j, and the support of q is countable. A promise (F,Y) waits until F is in F_n; then one finite set is removed for good. So q is a condition, below every p_n, and it decides the generic filter on the submodel: this is `TotallyProper` (READ).
* *Pic without the clause.* If I and h(I) are both in K1, then h(I) = I (`IsoPair.apply_eq_self`, READ). If J is in K1 and J = h(I) with I in K1, then I = J. So no moved coordinate meets a coordinate of K1. On F and on h(F) the common condition r is x_q|F and its copy. For a moved j use a set in I_j n I_{h(j)} which almost contains the members in K1; it exists because both ideals have the same members in K1, K2 and are closed under subsets. For (h(F),h(Y)) apply (P) in I_{h(F)}. If v <= r and v <= a with a in K1, then some p_n is below a (the sequence meets the dense set of the conditions below a or incompatible with a), so r <= h(p_n) <= h(a). This is `Moves` (READ).
* *Parameters.* `IsPicIn` gives K1 only the set of conditions and the order. The set of good ideals is the union of the supports. It is not empty: the ideal of all countable sets is good.
* *Generic sets.* The bad points for one promise form a set orthogonal to I_j (`Room.finite_bad`), so a countable set, as I_j is good. A condition has countably many promises. T2 is right.
* *Chain condition.* Under CH take, for aleph2 conditions p_i, submodels with p_i in them. Two of them are isomorphic over the poset with p_i going to p_j, and `Moves` gives a common extension. The size of the poset (2^aleph1, aleph3 in the power rows) does not enter. In the iteration this is the library's theorem for `AllPic`; it gives CH at each stage b < omega2 and the aleph2-chain condition of the whole.

## 3. H1: reflection, written out (PROVED HERE)
**U1. Stages.** Let R* be used at each stage b < omega2 with cf(b) = omega1 (stationarily many would do), and the second iterand cofinally often. In the library: `alternate Rstar B`, R* in the *first* place. Then R* is used at all limit stages and B at the odd ones. For B = the poset with promises, `PromiseStages` asks only for a cofinal set E in the ground model (READ, `Catch.lean`), so take E = the odd stages. `promiseStages_alternate` is stated for the even stages, so it must be proved again from `PromiseStages.of_eq` and the second half of `exists_even_odd`. Sacks, Miller and Laver forcing also need only cofinal stages. A lemma on alternation with B fixed in the first place must be checked for this.

**Theorem.** *With these stages W satisfies PI.*
Let I be a good ideal of W. In the ground model M choose names e'_a (a < omega2) such that e'_a is a P_a-name for a map of omega1 onto the countable subsets of omega1 in W_a. This is possible, as W_a satisfies CH. The sequence of names is in M, so for each b the sequence (e_a : a < b) of the values is in W_b.

**U3. One name.** Let A = {(a,i) in omega2 x omega1 : e_a(i) in I}, a set in W. Take in M a map F which sends (a,i) to an antichain of P_{omega2}, such that (a,i) is in A if and only if F(a,i) meets G. Antichains have size at most aleph1, so for each a there is f(a) < omega2 with all F(a',i), a' <= a, i < omega1, contained in P_{f(a)}. If b is closed under f, then A n (b x omega1) = {(a,i) : a < b, F(a,i) meets G_b}, a set in W_b. (Lean: `ccc_nice_antichain_map` for the set omega2 x omega1, then `mem_of_nice_support`, both as used in `exists_stage_of_subset`. That theorem itself is not enough: it gives some stage after b, not b.)

**U2. Closure.** Work in W. For a < omega2 let g(a) < omega2 be so large that
(i) each countable family C in W_a of members of I has a bound (mod finite) in I n W_{g(a)};
(ii) each countable s in W_a, s contained in omega1, which has an infinite subset in I has one in I n W_{g(a)}.
W_a has only aleph1 such C and s, by CH in W_a, and each countable set of W is in some W_c, c < omega2. So g exists.
Let b be closed under f and g, cf(b) = omega1. As omega2 is regular in W, there are stationarily many such b. Each countable subset of omega1 in W_b, and each countable family of such sets, is in some W_a, a < b, since the iteration is proper and cf(b) = omega1 (below an N-generic condition a name of a countable set of ordinals is decided at the stage sup(N n b) < b).

*I_b is in W_b:* it is the set of the e_a(i) with (a,i) in A n (b x omega1).
*I_b is a good ideal of W_b.* Finite sets, unions, subsets, countability: clear; omega1 is the same. Directed: (i). Let S in W_b be uncountable. I is good in W, so there is an infinite x in I with x contained in S. x is countable, so x is contained in S n d for some d < omega1. Now S n d is a *countable* set in W_b, so it is in some W_a, a < b. By (ii) it has an infinite subset in I n W_{g(a)}, which is contained in I_b. This subset lies in S.

*End.* I_b is a coordinate of R*(W_b). So W_{b+1} has an uncountable X, all of whose countable subsets in W_{b+1} are in I_b. Let s in W be a countable subset of X; it may be new. s is contained in X n d for some d < omega1; X n d is in W_{b+1}, so in I_b, so in I. I is closed under subsets in W, so s is in I. X is unbounded in omega1, which is the same in W. QED

**Why a successor stage does not serve in this proof.** Let b be a closure point and let the other iterand at b add reals. Whether the new countable sets of W_{b+1} are in I is decided only at stage f(b+1), so I n W_{b+1} need not be in W_{b+1}. One may take in W_{b+1} the ideal generated by I_b. It is directed, by properness, but the other iterand may have added an uncountable set orthogonal to it, and then it is no coordinate of R*(W_{b+1}). I do not claim that PI fails if R* is used at the odd stages only; I have no proof of it.

**U4. The way out by trees.** For the ideal I_T of a tree with a B(omega1)-name T in W_a, *each* later stage c with R* serves: T is still forced to be Souslin over W_c (a witness against it in W_c stays one in W, as omega1 is the same), so I_T of W_c is good there; "almost surely finite" is absolute between W_c and W; the end is as above. So cofinal stages suffice. But this gives PI only for the ideals I_T. `NoTree.lean` has PI as its hypothesis. It applies PI only to `treeIdeal P p0 E`, so one would restate H2 with PI for these ideals. U1 to U3 seem the shorter way.

## 4. H2
The statement in `NoTree.lean` agrees with H2: any ccc poset with a `MeasureRep`, and `randomPoset` for each kappa containing omega. "Any number" in the plan should read "any infinite number"; finitely many random reals are the same as one, and this is not needed. The mathematics of [9] 4.4 and of the last step (points of X with n predecessors in X, two of them related) is right. The file has no `sorry`; I read it and did not build it.

## 5. Values
R* adds no reals and is proper with the pic, so it is neutral for each of the following, at limit stages as well as at odd ones.
* *12:* the promise poset and R* have the slalom property, so cof(N) = aleph1 in W; hence d = non(M) = b = aleph1. ~Pa from `PromiseStages.avoiding`, whose hypotheses are CH, `AllPic` and cofinal stages (READ).
* *12P:* Sacks forcing in place of the promise poset; lines are preserved by each totally proper poset; [18] 4.1 with T4.
* *10:* Miller reals cofinally, so d = aleph2, so ~Pa; non(M) = aleph1 by row preservation, so b = aleph1. No value of d is destroyed by R*.
* *Laver rows (by-product):* Laver reals cofinally, so b = d = aleph2 in W; R* does not touch them. H1 holds there by the same proof, since only CH before omega2, the pic and U1 are used.
* *c and 2^aleph1:* c = aleph2, as the second iterand adds reals. In the plain rows R* has size aleph2 at each stage before omega2 and 2^aleph1 = aleph2. In the power rows a dense set of size aleph3 gives 2^aleph1 = aleph3.
* *From W to N:* random forcing is bounding, so b and d stay; non(M) = aleph1 stays by [18] 5.2 (exactly omega1 coordinates); cov(M) <= non(N) = aleph1; DP by [18] 1.1, which uses only the ccc and countable supports of names. I agree with these proofs as repaired by [21].
* *Not checked:* E, C2, LS and the rules between the letters.

## 6. Is the principle consistent with these values?
Yes; the proof of section 3 is a proof, and I looked for contradictions.
* *With CH:* PI is a weakening of one alternative of the dichotomy of Abraham and Todorcevic, which is consistent with CH (MEMORY), where b = d = aleph1 and there are towers of length omega1. So PI alone proves none of b > aleph1, d > aleph1, "no omega1-tower".
* *Towers in W:* if d = aleph1 there is a tower of length omega1 in W. R* adds no subset of omega, so it fills no tower and no gap in the reals.
* *Souslin trees:* PI refutes them (their ideal I_T is good). The iterations of Borel posets of length omega2 with small invariants usually have Souslin trees, by the parametrized diamonds (MEMORY). R* is not Borel, so this does not apply to W. It would be a contradiction if diamond(non(M)) were claimed for W or N; the plan claims only DP, for N.
* *DP and PI:* DP is claimed only for N, PI only for W.

## 7. To be entered in the plan
Part 10: replace "for some stage b of the set E" by "for stationarily many b of cofinality omega1; E contains all of them", and use U2, U3. Part 11: R* in the first place of `alternate`, a version of `promiseStages_alternate` for the odd stages. Section 0, H1: note that it is stronger than [18] 3.6.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
