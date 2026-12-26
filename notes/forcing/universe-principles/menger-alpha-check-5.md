# Fifth referee report: menger-alpha-4.md

Scope: Lemmas 1-4, 5a, Theorem 5, Lemmas 6-10, Theorems 11 and 12, the table of section 4, the side claims of sections 4 and 5, the 23 new variants of
values-menger-alpha.yaml, and an order of lemmas for Lean. Proofs were reconstructed on paper. Lean files were read, nothing was built. The rules program
(`tools/universe_rows.py --level paper models`) was run. "MA 2.x" is menger-alpha.md; labels as in BRIEF.md.

## 1. Errors, largest first

1. **Lemma 7 is false as stated.** "Finitely many values on each interval" is automatic, since the intervals are finite; c(n) = n is a counterexample. It is correct if the
   number of values on the j-th interval is bounded by a number known at the node s (a ground-model function of the part of m up to the start of the interval). The proof
   does assume this, in passing. Repair in section 4. No value uses the lemma.
2. **Theorem 5, "adding Si at cofinally many stages", is not enough as a description of the bookkeeping.** In the Q rows the partner iterand is used only at the stages where the
   book has the value 0; these are known to be cofinal and nothing more. In the S rows `souslinFree A` uses A only at even stages. Alternation by parity may therefore lose Si, or lose
   Miller forcing (hence d = aleph2). Repair in section 3.1. The theorem and its 14 values stand.
3. **Lemma 9 (e), Laver forcing, is only a sketch, and the sketch hides a real point.** Fairness for two sequences gives infinitely many good indices for each, not a common one. So a node may
   carry only one promise at a time. With this the fusion works; written out in section 5.3.
4. **Theorem 12: "all values are proved in the library from CH and the one-step properties" is more than the library says.** The class of iterands there (`LaverAlternation.IsIterand`) is
   Laver forcing, the splitting posets, Souslin trees and the trivial poset; it does not contain R. And `exists_alternation_souslin`, `exists_alternation_noSouslin` assume GCH, so they give no power row. The mathematics is right;
   what has to be added is in section 7.
5. Lemma 6: monotonicity of e is not needed (section 4). Wording only.

**The error of normality-2.md, Theorem 5 (isomorphic models and names).** I looked for it in every step. *It does not occur here.* The isomorphism condition enters only as `IsPicIn`, for posets whose conditions
are hereditarily countable (Silver, Miller, Laver, Cohen, random, creature posets) or which are in the library already (R, trees). There the isomorphism h fixes each condition, and `isPicIn_of_countable` applies. It is used only for the
aleph2-chain condition and for CH at the earlier stages. No proof in the note compares names through h: s = aleph1, non(M) = aleph1, cov(M) = aleph1, the Souslin trees, the Q-sets and Borel's conjecture
all come from properties of single countable models, preserved step by step, or, for finite supports, from a countable set of tests.

## 2. Lemmas 1-4: CORRECT

* **Lemma 1.** Fusion and properness as written. *Laver property, slow widths.* For a width c(n) -> infinity choose k_0 < k_1 < ... with c(i) >= 2^n for i >= k_n and decide the name on [k_n, k_(n+1)) at the front of order n. This is possible as the name is bounded in the ground model.
  Conditions are hereditarily countable, so `isPicIn_of_countable` gives `IsPicIn`.
* **Lemma 2.** Between a_i and a_(i+1) take n < n' in A, both at least a_i and below a_(i+1), and a free point in (n, n']. No a_j is in (n, n'], so the parity at n' minus that at n depends only on points which have been given values.
* **Lemma 3.** The set of the i which some extension of the part sigma forces into W is in N, and it meets each row because W is forced to; pick i in H. Going on to the next sigma shrinks the condition only off the first n free points. Each name in N is treated once, at one front; that front is predense below q, which gives `IsPredenseBelow Q (choices Q D H) q`.
* **Lemma 4.** E is in N and dense, so t_n, which is generic over N as a branch of a Souslin tree of N, has a predecessor in E. The names D in N are treated by fusion against all pairs (D, t_n).

## 3. Lemma 5a: CORRECT. Theorem 5: CORRECT AFTER REPAIR of the bookkeeping

### 3.1 The repair
Let Z be the set of free stages: book value 0 for the Q rows, the even stages for the S rows with power or plain, all stages otherwise. Z is in the ground model and cofinal in omega2. Split it in the ground model into two cofinal sets Z_0, Z_1 (enumerate Z increasingly; take the even and the odd places).
Use Si on Z_0 and the old partner (Miller, or the unsplitting poset) on Z_1. For the S rows with power or plain, `limitMix` (Si at limits, the old poset at the other even stages) does this already: `Supplies.cofinally_limit`, `Supplies.cofinally_nonlimit`.
Then d = aleph2 by Z_1 and r = aleph2 by Z_0: aleph1 infinite sets lie in some V_alpha, and a later Silver real splits them all.

### 3.2 The rows
* **9, Q T and Q S.** Si satisfies the clauses of `IsPartner`: `pic` and `localizes` (Lemma 1), `rows` (`rowPreservingOn_intervals`, as Si is proper and bounding), `small` (`small_niceName`). `IsPartner.last_model` gives E false, cov(M) = b = s = aleph1, non(M) = c = aleph2, 2^aleph1 = c. The splitting posets and Miller forcing keep Souslin trees (LEAN),
  Si by Lemma 4, countable supports by `souslin_iteration_of_step`; in the S row the tagged stages force with the trees and are not touched.
* **4, Q T and Q S.** The same with `FiniteNorm.IsCompanion`; `almostBounding` for Si is `AlmostBounding.of_givesBounding`. The unsplitting posets stay cofinal, so s = aleph2.
* **4, power and plain.** `nonempty_unsplitIteration` holds over every countable transitive model, and `exists_params`, `boundingNumberEqAleph1In_iteration` need only CH. So the ground may have 2^aleph1 = aleph3. s = d = non(M) = aleph2, b = aleph1, cov(M) = aleph1 by the Laver property. R is totally proper and adds nothing to test.
* **10, power and plain.** non(M) = aleph1 by Lemma 3, `rowPreserving_miller` and `RowPreservingFor.on`; the rest as before.
* **Plain rows.** The collapse adds no reals and no subsets of omega1, so it keeps all cardinals of the row, r = c, the Souslin trees and the absence of uncountable Q-sets.
* **10, Q T and Q S.** By Lemma 5a, as `Companion` in RandomGuess: `pic`, `steps`, `small`.

Mp fails by d <= r (LEAN), MR by r = c > aleph1, Al by b = aleph1. No other value of a row changes.

### 3.3 Lemma 5a
Every clause of `OneStep` was checked against `Good`, `Interprets` and `KeepsAt`:
* State: a number l, a condition f_l and, for each part sigma of the front, interpretations of the names met so far, all in N, with one good selection r in V below l.
* Step: apply `avoid` to the pairs (l, m) -> g_(l,sigma)(e, m); this keeps agreement below l. The parts sigma are treated one after another, each by one use of `Good.select`, so no common index for two sequences is asked for. New rows have threshold l.
* `exists_merged` turns the 2^n parts into one sequence; agreement for all i >= k gives `Free` for g i i by `Free.of_agree`.
* `Interprets` asks for conditions below the first one only, not for a decreasing sequence, and only the clause `below` is used at the start; l -> infinity gives the second clause of `KeepsAt`. `trace` follows from genericity over N.

## 4. Lemma 6: CORRECT. Lemma 7: FALSE as stated, CORRECT with the added hypothesis

**Lemma 6.** For b in F(a) put B(t,n) = max of b(t,n,i) over i < 2^n, and let b'(n) be above n and all B(t,n), h(t,n,B(t,n)+1), t inside n+1. *Density.* Given C in U in V_alpha and a Miller condition T, take n in C above the last element of a splitting stem s, then a successor k of s above b'(n). Then m has no element in (n, k), so e(n) = k > b'(n) and
n is in C. As U generates an ultrafilter, {n : e(n) > b'(n)} is in it, and so meets {n : f(n) in S(n)}. At a common n, x|e(n) is in S(n), which agrees with some U_(s,n)-member below B(t,n)+1. This gives the claim of MA\*. Monotonicity of e plays no part.

**Lemma 7, corrected statement.** *In addition there is a function v in V_xi such that c takes at most v(m cap (m_j + 1)) values on the j-th interval.* Proof.
1. For a splitting node s with last element n, let the part above s^k decide the *partition* of [n, k) into the classes on which c is constant, as a function p_k from [n, k) to v(s) which numbers the classes by first appearance. (The values themselves may be unbounded in k, so they need not converge.)
2. Thin so that the p_k agree below b_k with one function p_s on [n, omega). It has at most v(s) values, so it is constant on some B_s in U.
3. Thin so that the intervals [b_k, k) are disjoint, and to every second k or to the others, so that some B'_s in U misses them all.
4. Take B in U almost inside all B_s, B'_s, with exceptions below h(s). This fixes h.
5. Thin again so that the [k, h(s^k)) are disjoint and missed by some B''_s in U; replace B by a member of U inside B, almost inside all B''_s; then keep at s only k beyond the new exception. The old bounds h still hold for the smaller set.

On the interval that begins at n = max s, the points of B below h(s) are excluded by 5, those above lie in B_s and outside [b_k, k), where p_k is p_s, which is constant on B_s. The claim fails at most on the first interval. QED

## 5. Lemmas 8-10: CORRECT, (e) to be written out

### 5.1 Lemma 8 and the normalisation
For disjoint supports the mu_k(x) are independent, and P(mu_k(x) >= 1/2) >= 1/2 by symmetry. Both halves hold with probability 1 for each of countably many sequences. Dirac measures give splitting. Passing to a subsequence, chosen in the extension, gives min supp mu_k >= k, and this is needed so that values decided by incompatible conditions escape.

### 5.2 Lemma 9 (a)-(d)
* (a) If limsup mu_k(x) < 1/2 on a positive set, some positive b from the countable list, up to a small relative error, has mean of mu_k(x) below some c'' < 1/2 for all k >= k_0. The mean measures escape, contradiction.
* (b), (c) As written.
* (d) `HechlerQSet/Poset.lean` has conditions (stem, promise), and "small" there is exactly the notion used: a finite union of small sets is small, conditions with one stem are compatible, and Hechler forcing is the case of the empty index set. If a set P is not small, some infinite D inside P has only finite intersections with small sets.
  *Rank:* if t had no rank, the successors with a rank would form a small set; remove them at t and go on; this gives a condition with stem t below which no stem has rank 0, impossible.
  *Limits:* z(t,k) = finite part + mass a at infinity. For i -> infinity in D the finite parts converge on each finite set, and the remainder of z(t^i,k) escapes. If a > 0, its normalised truncations form an escaping sequence, one for each (t,k), and x fair for it gives infinitely many i with value at least a/2 - small. Mass of z(t^i,k) at infinity counts 1/2 already.
  *Finite parts over k:* they live on [k, omega) by the normalisation, so they escape; for mass below eps the value is at least (1 - eps)/2. The losses eps 2^-(|t|+1) add up to at most eps along a branch, and rank falls, so the walk ends. E is countable: t, k, rational eps.

### 5.3 Lemma 9 (e), written out
Let x be fair for N and p a Laver condition in N. List the dense sets of N and all pairs (name mu of a normalised escaping sequence in N, m), each for x and for its complement. Build q <= p by choosing successors one at a time, so that each finite stage is in N.
1. *Values.* For a name mu and a pure extension p' in N of the part above t, p' may be taken so that for each k there is a front of p' whose nodes decide mu_k up to eps, and the z(t^i,k) converge along successors at each node below that front. (Pure decision for a compact space of values, diagonalised over k: at a node of length j treat only k <= j; fusion in N.)
2. *One promise.* Each node of q carries at most one promise: a name, a side (x or its complement), one index k and a loss. A free node t takes the next pair (mu, m) of its list; as in (d) there is k > m with value of z(t,k) >= 1/2 - 2 eps, by fairness for the finite parts. It gives k to its successors.
3. *Keeping it.* If z(t,k) has value v, the fairness of x for the escaping parts gives infinitely many successors i with value of z(t^i,k) at least v - eps 2^-(|t|+1). Keep only such i, and only finitely many are chosen at each stage of the construction. x is outside N, but the choice of each i is one step.
4. *End.* Below t the nodes at which mu_k is decided form a front, so the promise is met after finitely many steps on each branch; the node is then free again and also enters the next dense set of N, by a pure extension with a front of nodes in it.

Every branch of q meets each dense set of N and each promise, by the bookkeeping along branches. Two promises at one node could ask for disjoint sets of successors, which is why step 2 is needed.

### 5.4 Lemma 10
*Finite supports.* Successor: E is covered by countably many names, to each of which the lemma for the earlier stages is applied; "forced to be fair" composes. Cofinality omega: let a condition p force mu_k(x) < c' < 1/2 for k >= k_0, supp p inside gamma_n. In V[G_(gamma_n)], p in G, the sequence of decided values rho_k has, for some k >= k_0, rho_k(x) > c', and the condition deciding it has its part
below gamma_n in G, so it is compatible with p. Contradiction. Other cofinalities: a name of a sequence is a name of an earlier stage.
*Countable supports.* The limit carries no promises: at stage gamma_n one requirement is met by a choice of a tail condition in N[G_(gamma_n)], and x is fair for this model by the induction hypothesis. The successor step uses the lemma for the iterand over N[G_gamma], with x in V. Then every infinite set of the extension is split by a ground-model real, and there are aleph1 of these by CH.

## 6. Theorem 11: CORRECT

* **Power, plain.** Laver, Cohen, random forcing (and R) must each be used cofinally; three or four cofinal classes of stages. b = d = aleph2, cov(M) = cov(N) = aleph2 = c, non(M) = aleph2, s = aleph1, so t = aleph1. Al fails by MA 4.5, SH by cov(N) > aleph1, Mp by b = d. Borel's conjecture fails, as sets of size < cov(M) have strong measure zero. Laver, Cohen and random forcing keep Souslin trees; the limit is `souslin_iteration_of_step`. No uncountable Q-set in the power rows as 2^aleph1 > c, in the plain rows by the collapse.
* **Q rows.** The avoiding posets are sigma-centred, so in the T row the given tree is kept by them and by random forcing, and by the finite-support limit applied to the iteration times the tree. The Q-set: b_xi, xi not in A, is not small for A in any model, as the b_xi are almost disjoint; so inserted random stages do not matter. In the S row a Souslin tree used as an iterand adds no reals, case (c). cov(N) = c by the random stages, cov(M) = c by the Cohen reals at limits, b = c by the case of the empty index set.
  *Read:* Poset.lean and the statements of Preserve, Slim and Separate. *Not checked:* whether the Lean proofs of `existsQSetIn` and `not_existsBinarySouslinTreeIn` accept further iterands without change. The preservation theorem `eventuallySplits_mixed` does not extend to random forcing (MA 7.3 (1)) and has to be replaced by Lemmas 9 and 10.

So MA 7.3, first item, is settled for the S and Q rows.

## 7. Theorem 12: CORRECT, with two additions for the power and S rows

* *Read:* `splitting_and_borel` and `exists_isMeasured` need only CH. Borel's conjecture is proved from Laver stages used cofinally and the step property for points, with generic filters containing a given condition, not with isomorphisms.
* *Addition 1.* R as a further iterand. It is totally proper: the step for points is `oneStepR_point_pair` with the Laver property of totally proper posets, the step for values is `oneStepR_pair_of_totallyProper` (SuppliedRates/TotallyProper.lean).
* *Addition 2.* A simple alternation (Laver, the splitting poset for the empty index set, R) over CH and 2^aleph1 = aleph3 instead of the GCH bookkeeping. `AllPic` is all it needs for the chain condition.
* s = cov(M) = aleph1, b = d = aleph2 (Laver), non(M) = aleph2 (splitting posets). The T row keeps a Souslin tree of the ground: Laver forcing and the splitting posets keep it (LEAN). Each creature poset has a generic branch through a fixed finitely branching tree which can be thinned to any light set (`exists_thin`; MA 2.13), so SH and HS fail; as b = c, Al fails (MA 4.7).
* Plain S by the collapse, which adds no subsets of omega1.

## 8. The table of section 4 and the side claims

* **Rules: CORRECT.** Mp gives r = aleph1 < d = aleph2 (with c = aleph2), so b, cov(M), cov(N) are at most r: cells 4, 9, 10. Al gives b = d and cov(N) < b, so b = aleph2, cov(N) = aleph1, and s = aleph1 is MA3 3.2: cells 5, 6, 6B.
* **Pairs with a model: CORRECT, row by row.** (F, F) in 9 and 6 power and plain comes from the random models, in 6B Q from MA 2.13, in 4 Q from Theorem 5. The entry "no model of the row is known" for 6 Q and cell 2 agrees with notes/forcing/universe-combinations.md; it is a statement about our records only.
* **c >= aleph3.** Correct as far as stated. The first omega1 Cohen reals stay a splitting family in a finite-support iteration of tame posets, so the first attempt gives s = aleph1. "Sigma-centred posets of size aleph1 are tame over p > aleph1": correct; the pseudo-intersections of the countably many filter bases serve as tests.
* **Section 5.** The failure of light slaloms after a Laver real is correct: if S contains A_l, its weight on the level m(l) is at least 2^-l; but the weights of S on the levels tend to 0 at a rate of the ground model, and m dominates. The statements quoted from Bartoszynski-Judah were not checked.
* The log rightly says that the remaining sides may not be listed as open. I add no judgement on them.

## 9. values-menger-alpha.yaml, the 23 variants

| Variants | Verdict |
|---|---|
| silver_4 (6), silver_9_q (2), silver_10 (6) | values correct; may be marked checked once Theorem 5 states the bookkeeping of 3.1 |
| random_5 (6) | values correct; may be marked checked once 9 (e) contains the one-promise fusion (5.3) |
| measured_6B (3) | values correct; may be marked checked, with the two additions of section 7 in the text |

Each entry agrees with its cell in all thirteen properties, and ~MR, ~Mp, ~Al (and ~SH) are justified above. ~SH could not be added to the silver rows from this note alone. The program accepts all 23 at the level paper without a contradiction (exit code 0), and determines nothing against them.

## 10. Order of lemmas for Lean

**A. Silver forcing.**
1. `silverPoset V`: partial functions with infinite co-domain; free points, `<=_n`, fusion, basic step. Conditions are hereditarily countable: `isPicIn_of_countable`, `small_niceName`.
2. Proper; `GivesBounding`; `HasLaverProperty`; from it `Localizes.localizesIn`; `AlmostBounding.of_givesBounding`; `rowPreservingOn_intervals`.
3. Lemma 2 as "adds a set splitting all infinite sets of N", and for iterations with Si cofinal: the reaping number is not aleph1. Then `not_mengerProductive_of_dominatingNumber_le_reapingNumber`.
4. `PreservesSouslin N (silverPoset N.carrier)` (pattern: `preservesSouslin_miller`, `fkPoset_souslin`), then `souslin_iteration_of_step`.
5. `RowPreserving V (silverPoset V)` (pattern: `rowPreserving_miller`).

**B. Theorem 5.** 1. A splitting of a cofinal set of stages of the ground model into two cofinal sets, and `mix` over it; `limitMix` for `souslinFree`. 2. Cell 10, power and plain. 3. Cell 9 Q: `IsPartner`, `IsPartner.last_model`. 4. Cell 4 Q: `IsCompanion`, `IsCompanion.last_model`. 5. Cell 4, power and plain: `nonempty_unsplitIteration`, `exists_params`, `LastStep`.
6. Lemma 5a: `SystemSteps` for Si by `Good.select`, `exists_merged`, `Free.of_agree`; then `CodingGround.Companion` and `last_model` for cell 10 Q. This is the longest item.

**C. Fairness.** 1. Escaping sequences of finitely supported rational measures; `IsFair x N`; Lemma 8 (a counting argument on finite blocks avoids measure theory on 2^omega); fair sets split. 2. Test form "countable E" for ccc posets: (b), (c), then (d) for the posets of HechlerQSet (the rank argument, with [0,1]-valued limits along D), then (a). 3. Finite-support limit.
4. Q rows of cell 5: `existsQSetIn` with further iterands; Souslin trees. 5. Model form "fair for N gives a generic condition forcing fair for N[G]": from the test form for ccc posets, trivial for totally proper ones, countable-support limit, then 9 (e) for Laver forcing as in 5.3, last. 6. Power and plain rows of cell 5.

**D. Theorem 12.** 1. Extend `LaverAlternation.IsIterand` by totally proper posets (`oneStepR_pair_of_totallyProper`). 2. Alternation over CH without a book. 3. `splitting_and_borel`. 4. MA 2.13 from `exists_thin`, then MA 4.7. 5. `LastStep`.

Lemma 7 and Lemma 6 serve no value; I would not formalise them now.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
