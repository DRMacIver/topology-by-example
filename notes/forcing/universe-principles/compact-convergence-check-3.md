# Third referee report on `compact-convergence.md` and `values-compactness.yaml`

Version read: the file of 2026-12-22 23:59 UTC (md5 00838267...). I did not write either file. Proofs were reconstructed on paper; Lean statements and proofs were read, not run.
The row counts were recomputed with the functions of `tools/universe_rows.py`. Papers were not re-read: where a result rests on one, the verdict is conditional on the citation and says so.

## 1. Errors, most important first

**E1. 5.5, the lemma on proper forcing: FALSE as stated.** The lemma assumes an extension "in which every club contains a club of V (any proper extension)". The part in brackets is wrong, and the conclusion fails for proper forcing.
* *Counterexample.* Let V be model 6b, with a sigma-centred NSV tower A. Force with Add(omega1,1), countable partial functions from omega1 to 2. It is countably closed, hence proper; it adds no reals, keeps omega1 and forces CH.
  Under CH no increasing omega1-tower is a sigma-centred NSV tower. Proof: P(A,C) is sigma-centred iff some countable family Z of subsets of omega separates every condition. Given Z and x < omega1 there is b > x such that Z does not separate the pair (A_b \ A_x, A_{b+1} \ A_b).
  Otherwise one z in Z serves two values b < b'; then z almost contains A_{b+1} \ A_b, by the condition for b', and is disjoint from it, by the condition for b, although this set is infinite. Let a*(Z,x) be the least such b. List the countable families as Z_v (v < omega1).
  Choose a club C such that consecutive members c < c' satisfy c' > a*(Z_v,c) + 1 for all v < c. For each v some c in C above v gives a condition of P(A,C) that Z_v does not separate. So P(A,C) is not sigma-centred.
* *Where the proof breaks.* The new club C contains no club of V, so P(A,C) is not a suborder of any P(A,C0) with C0 in V.
* *Repair.* Replace "any proper extension" by "any ccc extension" (LEAN: `ccc_club_contains_ground_club`). The rest of the proof is correct. Every use in the manuscript (5.6 and the variant in 10.3) is a ccc iteration, so no value changes.

**E2. 5.6, the choice of X: the order of the first two steps matters, and as written the variant can fail.** The text adds the Cohen reals c_b and then says "Fix a set X of reals of size aleph1". If X is the set of all c_b, the construction destroys what it should preserve.
Every uncountable Q-set X is meagre in the reals: discard countably many points so that X is dense in itself, and take a countable dense D in X. X \ D is a countable union of relatively closed sets, each missing the dense set D, so nowhere dense. So {c_b} cannot be both contained in a Q-set and nonmeagre.
*Where the proof breaks.* For x in X depending on c_b, a finite set of requirements "[s] in U_n", "x not in U_n" is not decided to be consistent by finite information outside coordinate b, so the union of p and p' need not be a condition with the same information on c_b.
*Repair.* Fix X in model 6b, before the Cohen reals are added. This is what the cited note does ("Fix a set X ... First add aleph1 Cohen reals").

**E3. 5.6, cell 8 Q S: "word for word" is a GAP once the Souslin trees are added.** The argument needs that the coordinatewise union of two compatible conditions is a condition. At a stage that forces with a tree T, two compatible conditions have comparable nodes there, but the coordinatewise union need not decide this:
the order of T is a name that may depend on c_b. The statement "they add no reals, and keep the Cohen reals nonmeagre" is enough for one step, not for the later finite-support limits and later posets Q(A,C,S0,S1). Full repair in section 3 (R3). It also gives Q T.

**E4. 4.3, LS after forcing with a Souslin tree Q of the extension W: GAP.** The text computes H|d "from the tree order on d, and from the node of b at level d (an ordinal)". What is needed is the set of predecessors of that node, a cofinal branch of Q|d. For Q in W this set is not computed from G cap N_0, the tree order on d and an ordinal:
its support is the support of the relation of Q at an ordinal outside N_0. A tree in W may code reals c_t with |t| >= d into the branches extended at level d. So the club clause is unproved for reals c_t chosen without regard to Q.
*Repair (R4).* Absorb Q before choosing the c_t. Affected: `realised_cohen`, `realised_random`, `realised_random_cohen`, `realised_random_bounding`, `realised_random_martin`, `realised_random_keeping`, `realised_fsRandom` for A and B. All these values are correct after the repair.
(For A they also follow from 4.1, once the plain T step is treated there: see the note on 4.1 in section 2.)

**E5. 4.2, the form of LS.** The clause "one can take E_{H|d} inside 2^{<d}" speaks of a choice of E_z, but E_z is introduced as one fixed set for each z. With a fixed function z -> E_z the proof in 4.3 does not give the club clause, since a set z has many supports.
*Repair.* Make E a relation: a set of pairs (z,E), E countable, such that every z has some E, the main clause holds for every pair, a pair (z',E) serves every z in L[z'], and for every H and club many d some pair (H|d,E) has E inside 2^{<d}. The proof of 4.2 uses exactly this.
The draft `lean/TopologyByExample/Wip/SplittingCompacta/Supports.lean` already has a relation of support, for the same reason.

**E6. Small points.**
* `values-compactness.yaml` has no `recorded` entries for DP, LS, NB, SC and NM, though section 9 states where they hold. Section 6 lists the entries that are proved.
* Rules missing from the file: `NM => NS` (by definition), `NS, C => NM` (t > aleph1 gives the restricted axiom), `Co, NT => NM`, `DP => D` (diamond of an invariant bounds it by aleph1).
* The model of 10.3 "6b, then all ccc posets of size aleph1, length aleph_{omega+1}" is proved and is missing from `variants`: Co, ~C2, ~TC, ~BN, ~X, NT, NS, NM, ~J, ~T, ~I.
* The proof of V for 13 and B uses the construction (countable support, length omega2, over L). The statement of `exists_ctm_model13_miller` does not mention it, so the entries are about the constructed model, not about every model with that theorem's properties.
* 5.3 is out of date: `O1 => J` is now in Lean (`O1_imp_J`, `lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/PrincipleRules.lean`). So are `E => J`, `X => ~V` and `TC => ~V` (`E_imp_J`, `X_imp_not_V`, `TC_imp_not_V`, `Rules.lean` in the same directory); the values file still has kind `paper` for all four.

No table value, no rule and no row count has to change. The two variants of 5.6 stand after E2 and E3.

## 2. Verdicts

### T
| Result | Verdict |
|---|---|
| 2.1 T => c < 2^h | CORRECT (LEAN by now: `ContinuumSizeSequences.lt_two_pow_distributivityNumber`) |
| 2.2 all four corollaries; rule `~X, ~Hu => ~T` | CORRECT |
| 2.3 T after a Souslin tree over t = c = 2^aleph1 = aleph2; `realised_all_large` | CORRECT |
| 2.3 T in the all-large model without a Souslin tree | CORRECT |
| 2.3 T in 7a, `realised_largeTowerNumber_tree`; T in 8a | CORRECT |
| 2.4 T fails in 10 | CORRECT |
| 2.6 rule `NB, C2, ~X => ~T` | CORRECT |
| 2.6 no omega2-towers after the iteration; Mathias, Cohen and no-new-real iterands | CORRECT, with the quoted facts on proper iterations |
| 2.7 (i), (ii); not T in `realised_mathias`, `realised_mathias_noTree` | CORRECT |
| variant `collapsed-mathias-cohen` | CORRECT |

* *All-large without a tree.* `CoherentTree.exists_ctm_noSouslin_noQSet` takes N from `exists_ctm_martinAxiomFor_coherent` with c = 2^aleph1 = aleph2 and Martin's axiom for posets whose product with S is ccc. The proof derives `MartinAxiomSigmaCentredIn` for N, so t = c there. It then forces once, with S. This is the situation of 2.3, and no later stage follows.
  In 2.3 the sets A_a stay in N because S adds no reals, and a pseudointersection of the aleph1 steps is forced into D_a by a dense set of nodes, so by S.
* *Collapses.* The collapse has conditions of size at most aleph1 and unions of increasing chains of length omega1. It adds no reals, so the matrix stays shattering. The tree p_f (f in 2^{omega1}) needs 2^aleph1 >= aleph3, which holds: c = aleph2 and 2^aleph1 > c. The map f -> a(f) < omega2 is constant on aleph3 many f, and two of these give different members of M_a, since a member of M_a determines the members of earlier levels.
  So |M_a| >= aleph3 > c, a contradiction. If h = aleph1 the first corollary of 2.2 is used instead. After the collapse c = aleph2 = 2^aleph1, so 2.2 applies.
* *2.6, limit step.* The point is that T stays a tower in N[G_{w_n}], so that the decided set C' has infinitely many members outside T_d. This is right: elementarity gives x < d with C' \ T_x infinite, and T_d is almost contained in T_x, so C' \ T_d is infinite.
* *Values of the variant.* ~BN, ~X, ~D, ~C, Hu, Me, R, M, E, ~Z, ~Co, O, ~Pa are the profile of `realised_mathias_cohen_noTree_power` with `power` changed, by `realised_withoutTree_of_power`; ~T is proved for that very model. They hold together.

### V
| Result | Verdict |
|---|---|
| 3.1 the compactum with 2^t points; `X => ~V`, `TC => ~V` | CORRECT |
| 3.2 | CORRECT |
| 3.3 V in models 2 and 3; SC in 2 and 3; `SC => V` | CORRECT |
| 3.4 (*) for Sacks and Miller forcing | CORRECT |
| 3.4 (*) for countable-support iterations | CORRECT |
| 3.4 V and SC in 13 and B | CORRECT |

* *3.3.* The three delicate points hold. The sets B*_p lie in W, and R is covered by the S_w with w below the least index used, so B*_p has index below i_v and passes from L(y_{i_v}) to L(x). The filter L(x) contains the cofinite sets, so the countably many sets have an infinite pseudointersection.
  For M in V[G] all but countably many S_v \ R miss a support of M, and the copy there is generic over W[M]. The proof does not need the names i_v to be isomorphic. In model 3 only aleph2 indices are used, bounded below the regular c.
* *3.4, Miller.* The splitting nodes of q are the first splitting nodes of the chosen trees; each keeps all its successors. Every condition below q has a node through the front of level j, so q forces G to meet D_j.
* *3.4, iteration.* I checked D[w,r] in both cases. At a successor one first applies the induction hypothesis from w to u, then the step from u to u+1. At a limit the d found in D_n is below rho_n, and rho_{n+1}|w_{n+1} is in N.
* *3.4, theorem.* The genericity step is right: i in T is decided in V[G_i], so q'|i forces it, and the support of q lies below i. Therefore the condition given by (*) for the tail can be put after q'|i. This is used twice, once for "unboundedly many i with the copy of p in G" and once for M.
  C_i, the reals of V[G_i], has size aleph1 and 2^aleph1 = c, as the choice of x needs.
* Only CH and 2^aleph1 = aleph2 in the ground are used, so V also holds in the Sacks and Miller iterations over any such ground.

### A and B
| Result | Verdict |
|---|---|
| 4.1 `DP => ~A`, `DP => ~N` | CORRECT, given MHD 5.2 |
| 4.1 not A in 2, 3, 5b, 9, 9a-9e | CORRECT, given MHD 6.1 |
| 4.1 not A in Laver (11, 11a), Miller (13, 13a), Sacks (B, B1) | CORRECT, given MHD 6.6 and, for Laver, non(N) = aleph1 (Judah-Shelah) |
| 4.1 not A in A, A1 | CORRECT, given completeness of Suslin ccc subiterations |
| 4.2 LS gives the compactum; `LS => ~A`, `LS => ~B`, `LS => D` | CORRECT AFTER REPAIR (E5, wording only) |
| 4.3 LS in 2, 5b, 9, 9a-9e, A, A1 and the power models | CORRECT |
| 4.3 LS in 3 | CORRECT, given ADS at aleph_omega in L |
| 4.3 LS after a Souslin tree (the plain realised models) | CORRECT AFTER REPAIR (E4, R4) |
| 4.4 lemma; not A in 7b | CORRECT, given Theorem G of the perfect-normality parcel (its power T case was passed by that parcel's referee) |
| 4.5 the reduction under p > aleph1 | CORRECT |
| 6 `A, J => B` | CORRECT (LEAN) |
| 11.1 | CORRECT, given Dow's Corollary 2.3 |

* *4.1, Laver, Miller, Sacks.* MHD 6.6 needs a proper countable-support iteration of length omega2 of Borel posets, each equivalent to its product with P(2)+, and the invariant at most aleph1. Each of the three posets has a dense set of conditions which decides a two-way split of the first splitting information (left or right for Sacks; parity of the first value for Miller and Laver), and both halves are copies of the poset.
  So the product condition holds. The theorem needs no CH, so it covers 11a, 13a and B1, whose ground has 2^aleph1 > aleph2. The invariant s^omega is at most non(N): a random partition into infinitely many pieces has every piece splitting a given infinite set. For 13, 13a, B, B1 use non(M) = aleph1.
  The evaluation of diamond(s^omega) on the function F(d, B|d, D cap d) is a Borel one. So A fails in all six.
* *4.1 for models followed by a tree.* The manuscript derives not A in the plain realised models from LS only. That is enough after R4.
* *4.2.* I checked (a)-(f) line by line. The remark that g_s(x) depends only on s and o(x,s) is right: for b < o the node b is passed, at b = o it fails, and for b > o the value is c_{s|b}(g_{s|b}(x|b)). In (d) the set F is p^{-1}(p(F)) with countably many points removed. In (e), case 2, both subcases give o(y_w,y) < d for w < d <= x, so y|d is not in Y_d|d.
  In (f) the case y|g* = p'|g* uses that members of H0 u D0 u P0 have distinct restrictions and that p' is outside H0 and D0.
* *4.3, model 3.* If W_d were not the union of the earlier W_e for stationarily many d, the indices i_d would be distinct, since i_d is in W_d and not in W_e for e < d. After making the a_{i_d} disjoint and pressing down twice, two of them share a point. Correct.
* *4.5.* For x in the closure of a countable C and not in C, the sets U cap C with U in a base of size below p have infinite finite intersections; a pseudointersection D converges to x. A separable compactum has weight at most c. So where p = c a counterexample to A contains a separable closed subspace with a point of character exactly c, and in model 10 one with a point of character at least aleph2.

### J, I
| Result | Verdict |
|---|---|
| 5.1, 5.2, `E => J` | CORRECT |
| 5.3 `O1 => J`; J in 8 and 8a | CORRECT |
| 5.5 the lemma | FALSE for proper forcing (E1); CORRECT for ccc forcing |
| 5.5 `NM => ~J` | CORRECT |
| 5.6 cell 8 Q T | CORRECT AFTER REPAIR (E2) |
| 5.6 cell 8 Q S | CORRECT AFTER REPAIR (E2, E3, R3) |
| 10.3 not J with MA(aleph1) and c = aleph_{omega+1} | CORRECT |
| 7.1 I fails in 10 | CORRECT (LEAN by now: `SL => ~I`, model 10 recorded) |

* *`NM => ~J`.* In `completelyNormalSpace_gammaN_of_maSigmaCentred` the axiom is used once: `hMA1` is applied to Q, the conditions of `nsvPoset A C` with triples from S0 and S1, and at most aleph1 cofinal sets D0(a), D1(b). C is the common closure of the two sets, a club when both are unbounded; the bounded case uses no axiom.
  The filter gives open sets that separate them. So gamma(A) is completely normal, and by 5.1 its one-point compactification refutes J. NM needs no clause "not CH": it implies NS, which refutes CH, and an uncountable Q-set, hence 2^aleph1 = c.
* *5.6, NM at the end.* C, S0, S1 and aleph1 dense subsets of Q are subsets of sets of size aleph1, so they appear at a stage below omega2. Q is the same set later and stays sigma-centred, because the iteration is ccc and A keeps its property by the repaired 5.5. Correct.
* *5.6, values.* non(M) = aleph1 gives s = b = t = aleph1, so D, ~Hu, ~C, ~M, ~Co. Cohen reals at cofinally many stages give R and Me. 2^aleph1 = c = aleph2 gives ~X and C2, and with ~Hu gives ~T. D and ~BN give ~I. X is a Q-set, so ~E. For Q T the tree of 6b survives since each iterand is sigma-centred. For Q S a Souslin tree of the last model is one at some stage and is given a branch later.
  All these hold in one model. The closure under the rules is consistent.

### Table, rules, rows
* Every value of section 1 agrees with the Lean theorem or construction of the model. The tool loads all values files at level paper without a conflict.
* Section 12: recomputed (forced, both, one, neither): T 86, 2, 5, 8; A 0, 0, 23, 78; B 0, 0, 16, 85; J 66, 2, 2, 31; V 34, 0, 6, 61; I 68, 0, 1, 32. These are the printed numbers.
* Section 10: 10.1 attempt 1-3 and 10.2 attempt 1 argue correctly as far as they go. In 10.2 the example p_n = 1/log(n+2) does have all sums of p_n^k infinite, and every infinite set has an infinite subset on which the sum is finite.
* Leads and heuristics were not refereed.

## 3. Repairs in full

**R3. Cell 8 Q S (and Q T).** Let V0 be model 6b, A its tower and X in V0 a set of aleph1 reals. Add Cohen reals c_b (b < omega1), then iterate with finite supports for omega2 steps, using by bookkeeping: (i) the posets making a subset Y of X relatively G_delta, Y from the current model; (ii) Cohen forcing; (iii) the posets Q(A,C,S0,S1); (iv) Souslin trees.
*Codes.* A code is a set z of pairs (v,s), v and s finite binary sequences. For y in 2^omega let O(z,y) be the union of the sets [v] with (v,s) in z and s an initial segment of y.
*Property Esc of an extension V1 of V0[(c_b)].* For every code z in V1, for all but countably many b: c_b is in O(z,y) for every y in V0 cap 2^omega with O(z,y) dense.
With z a code not using s, Esc says that every closed nowhere dense set of V1 contains only countably many c_b. So non(M) = aleph1 in V1. (This is the property `EscapeData.Escapes` of `Forcing/QSetIteration/Escape.lean`, there with V0 a model of GCH.)
1. *Start.* z has a countable support S. For b outside S, c_b is Cohen over V0[z], which contains every O(z,y), y in V0.
2. *Souslin trees.* No new reals, so no new codes.
3. *Posets (i)-(iii).* Each is a subset Q of a set Q0 in V0 of finite sets, and there is a relation R0 in V0 on Q0 such that for p, q in Q: p and q are compatible iff R0(p,q). For (i): finite sets of requirements "[s] in U_n" and "x not in U_n" with x in X; here X in V0 is needed. For (iii): pairs of finite sets of triples, with the disjointness condition on the basic sets, which depends on A only. For (ii) this is clear.
   Let z' be a Q-name for a code. For each (v,s) take a maximal antichain of Q deciding "(v,s) in z'". Q is ccc, so the union Sigma of these antichains is countable. V1 is a ccc extension of V0, so Sigma is contained in a set {q_n : n < omega} enumerated in V0. For q in Q let e(q) in 2^omega be the set of n with R0(q,q_n); e(q) is in V0.
   Let z be the code, in V1, of all (v,(s,t)) for which there is n with q_n in Sigma, t(n) = 1 and q_n forcing (v,s) into z'. (Pairs of reals are coded by reals in the usual way, so that finite information about the pair is finite information about its code.) Take b outside the countable set of exceptions for z.
   Suppose q in Q and y in V0 are such that q forces O(z',y) dense and c_b outside O(z',y). Then O(z,(y,e(q))) is dense: for a basic u some extension of q decides (v,s) in z' with [v] inside u and s an initial segment of y, and it is compatible with a member of Sigma that forces this, which is compatible with q. So c_b is in some [v] with (v,s) in z' forced by a q_n compatible with q, and s an initial segment of y.
   A common extension forces c_b into O(z',y). Contradiction. So Esc holds in V1[H].
4. *Limits of cofinality omega.* Let z' be a code in V1 = V0[G_l] and l_n cofinal in l. In V0[G_{l_n}] let z_n be the set of (v,s) which some condition of the tail forces into z'. Let b be outside the exceptions of all z_n. If c_b is outside O(z',y), y in V0, and O(z',y) is dense, this is forced by some p in G_l, whose support is finite and so below some l_n. Then O(z_n,y) is dense, so c_b is in [v] for some (v,s) in z_n with s an initial segment of y.
   A condition of the tail forces (v,s) into z', and it is compatible with p. Contradiction.
5. *Limits of uncountable cofinality* add no new codes.
So Esc holds at the end, and the c_b are not meagre. Every stage is ccc, so A stays a sigma-centred NSV tower by the repaired 5.5, NM holds, and J fails. X is a Q-set, because every subset of X, including those added by the trees, appears at a stage and is treated later. All Souslin trees are destroyed. QED
The same proof without (iv) gives Q T.

**R4. LS after a Souslin tree.** Let W = V[G] be the Cohen or random extension by k coordinates, and Q in W a Souslin tree on omega1. The relation of Q has a support J of size aleph1. Put V' = V[G restricted to J]. Then W is the extension of V' by the remaining k coordinates, k^omega = k holds in V', and k >= c of V'. So LS can be constructed in W over V' as in 4.3, and Q is in V'.
Now the set of predecessors of a node of level d is an object of V', given the ordinal of the node. The relation {(q,e,v) : q forces H(e) = v} restricted to N is computed from G and N_0 over V'. So H|d is computed from G cap N_0 and objects of V', and has a support in N_0. The rest of 4.3 applies: Q adds no countable sequences, so the main clause and the hereditarily countable sets do not change.
For the finite-support iteration of random forcing, Q is in V[G_a] for some a < omega2, by the countable chain condition. Take V' = V[G_a]; it satisfies CH, and the tail is the same iteration of length omega2 over V'. QED
(The trees used by `SouslinPairIn.exists_extension` are only known to exist in W. If they are decoded from the ground tree of `exists_ctm_gch_souslinPair`, they are in V and J is empty.)

## 4. Order of lemmas for Lean

Listed by value for effort. "Rows" are counted from the recomputed table. Items marked * have a draft or a finished theorem in the repository.

1. **`~X, ~Hu => ~T`** *(two lines)*. `distributivityNumber_le_boundingNumber` (`Wip/UniverseRulesMore/DistributivityBounds.lean`) and `ContinuumSizeSequences.lt_two_pow_distributivityNumber` (`Theorems/DistributivityCompactum.lean`): b = aleph1 gives h = aleph1 with `aleph0_lt_distributivityNumber`, so c < 2^aleph1. Settles T in the plain and Q rows of cells 3 and 4, and puts all 86 decided rows for T in Lean.
2. **4.5** *(short)*. (a) For x in the closure of a countable C, x not in C, with a base in cl C of size below `pseudoIntersectionNumber`: apply `exists_eventually_of_lt_pseudoIntersectionNumber` (`Theorems/PseudoIntersectionCompactness.lean`) with D = C and P_i(y) = "y in U_i" to get a sequence of C converging to x. (b) Countable tightness reduces the closure of any set to this. (c) Conclude `FrechetUrysohnSpace`.
3. **T after a Souslin tree (2.3)** *(medium)*. (a) In a ground with t > aleph1: for a tree S and a name for an open dense family of infinite sets, a dense family of ground sets forced into it; recursion of length omega1 with `souslinTree_sequence_mem`. (b) t = c gives a decreasing sequence through c such families. (c) Compactness. (d) Apply to the models of `realised_all_large` and `CoherentTree.exists_ctm_martinAxiomFor_coherent`.
   T needs a sentence for models (`Axioms/Independence/TopologicalAlternatives.lean` is the pattern). Gives T with ~X, ~C in two rows, where only this argument gives `+`.
4. **`NM => ~J`** *(short)*. Restate the last part of `completelyNormalSpace_gammaN_of_maSigmaCentred` with the hypothesis "for all clubs C and all S0, S1 the poset Q(A,C,S0,S1) has filters meeting aleph1 cofinal sets"; then `completelyNormalSpace_onePoint_gammaN...` or directly `not_separableCompletelyNormalTightness_iff` (`Theorems/CompletelyNormalTightness.lean`). The existing theorem becomes a corollary through `martinsAxiomSigmaCentred_iff_cofinal`.
5. **Variants of 5.6** *(long, but on an existing frame)*. (a) `ccc_club_contains_ground_club` and `nsvPoset_isSigmaCentredIn_of_separating_seq` for the repaired 5.5. (b) In `Forcing/QSetIteration/Step.lean` the class `Linked` asks for one label that makes compatibility with every condition of the poset open. I see no such label for Q(A,C,S0,S1). Replace it by the weaker form of R3: for each countable set of conditions there is a label in Z,
   and prove `escapes_succ` from it; `escapes_limit` and the tree case `no_new_settles` are unchanged. The class `Linked` implies the weaker one. (c) `Book.exists_nice` and `cardinals` assume GCH, but 6b has c = aleph2. Either weaken this to c = 2^aleph1 = aleph2, or start from the model M1 = L[c] of `exists_ctm_model6b_st_ma_sigma_centred_nsv` and use the factors of `nsvProdPoset` as iterands (their conditions are finite sets with compatibility decided in M1).
   (d) (4) gives not J, and `Book.Ready.isQSetIn` the Q-set. The two rows are the only Q rows, apart from the special ones, with a value for J.
6. **LS** *. `Wip/SplittingCompacta` has the space, complete normality, hereditary separability and `op1340_of_splittingPrinciple`, `op1343_of_splittingPrinciple`. `Wip/SplittingCompacta/Cohen.lean` and the files beside it work on the Cohen models (another worker's draft; I did not check how far it has got). The support lemma is the main step in every model. Do the Cohen product first, then the measure algebra, then R4 for the plain rows, and the finite-support iteration last. This one principle gives not A and not B in 14 rows, the largest gain of the file.
7. **V in the Cohen, Sacks and Miller models.** Model 2 is in Lean through the two-column principle. For 13 and B: (a) property (*) for one step, from `Sacks/Fusion.lean` (`sacks_keep_pieces`, `sacks_fusion`) and `Miller/Fusion.lean` (`miller_fusion`); (b) the iteration lemma, by the route of `ProperIteration.extension` (`Forcing/ProperIteration/Extension.lean`), whose set W of extra requirements fits "meets every member of F_w";
   (c) `csIter_ch` and `csIter_hasAleph2CC`; (d) coding N_i by a real and pressing down; (e) SC as a statement, and `SC => V` from the counting step `similar` in `Theorems/Consolidated/GeneralLayer025.lean`. (b) and (d) are the long parts. Three rows (cells 8, 10, 12P plain T) are the only ones with V.
8. **2.6 and 2.7** *(long)*. (a) `NB, C2, ~X => ~T` from the matrix of `DistributivityCompactum.lean`. (b) Keeping omega1-towers: the limit step with the same extension theorem as in 7(b); Cohen step; Mathias step with `Mathias/Decide.lean`. (c) Reflection with `csIter_ch` and `csIter_hasAleph2CC`. (d) No branch after a Souslin tree or after the collapse (`PowerCollapse/Sequences.lean`). Gives not T in three rows.
9. **4.1** needs parametrized diamonds in countable-support iterations (MHD 6.6), which the library does not have. For Laver, Miller and Sacks it is the only proof of not A in the file. MHD 5.2 itself (the space) can be shared with `Wip/SubOstaszewski`.

**Most for the least:** 1, 2 and 4 are short; 6 has the largest number of rows and is under way; 3 gives two rows with moderate work; 7(b) and 8(b) share one extension lemma, so do them together.

## 5. Statements to change in the manuscript
* 5.5: "(any proper extension)" -> "(any ccc extension)"; add the counterexample of E1 as a warning.
* 5.6: fix X in 6b before the Cohen reals; replace "applies word for word" and "as in the cited note" by R3.
* 4.2 and `LS` in the yaml: E as a relation (E5). 4.3: the tree step by R4.
* 5.3: LEAN.

## 6. Entries for `values-compactness.yaml`
Proved in the manuscript, or in this report, and absent from the file:
```yaml
rules:
- {rule: 'NM => NS', kind: ordinary, source: 'definition'}
- {rule: 'NS, C => NM', kind: ordinary, source: 'martinsAxiomSigmaCentred_of_lt_pseudoIntersectionNumber'}
- {rule: 'Co, NT => NM', kind: ordinary, source: 'Co, NT => NS and the previous rule'}
- {rule: 'DP => D', kind: ordinary, source: 'a diamond sequence evaluates the invariant by aleph1'}
recorded:
- {property: DP, holds: ['2', '3', 5b, '9', 9a, 9b, 9c, 9d, 9e, '11', 11a, '13', 13a, A, A1, B, B1], kind: paper, checked: true, source: 'section 4.1'}
- {property: LS, holds: ['2', '3', 5b, '9', 9a, 9b, 9c, 9d, 9e, A, A1], kind: paper, checked: true, source: 'section 4.3'}
- {property: SC, holds: ['2', '3', '13', B], kind: paper, checked: true, source: 'sections 3.3, 3.4'}
variants:
- {id: nsv-ma-large-continuum, values: 'Co, ~C2, ~TC, ~BN, ~X, NT, NS, NM, ~J, ~T, ~I', kind: paper, checked: true, source: 'section 10.3'}
```
The two variants `nsv-qset-cohen-tree` and `nsv-qset-cohen-noTree` and the rule `NM => ~J` can be marked `checked: true` once E1-E3 are worked in. The proof R3 is new in this report and has had no reader but its author; Q T also has the shorter argument of the manuscript, which I checked.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
