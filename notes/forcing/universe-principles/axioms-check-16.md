# Referee report on axioms-8.md: Tr in cells 2B and 6B

Subject: `axioms-8.md`, sections 2 to 4 (Lemma D, Theorem T', the values, Lemma S, the plain rows). "Report 8", "Report 10" are `axioms-check-8.md`, `axioms-check-10.md`.
Labels: PROVED HERE (in this report), LEAN (statement read, nothing rebuilt), PUBLISHED (read / not read). r <= q means that r is stronger. Triv = triv(Phi).

## 0. Errors first

1. **Proposition C does not mention Z.** The plain rows need that the collapse keeps Borel's conjecture. This is true; the argument is in 3.3. Without it the four plain entries were not proved as written.
2. **Step 1 of Theorem T' starts from "a condition with first coordinate f" and a name of Phi(x).** As in Report 10, 2.1, this needs normalised names (the trivial condition forces that Phi extends Phi_xi). The manuscript quotes 3.3 of Report 8 without this repair. Harmless.
3. **Letters.** In Step 1, A is the bad set, while in the Claims of Report 8 the letter A is Phi(a). Read B = Phi(a) in the Claims.
4. **Lemma S, Laver step: two estimates are only named.** The mass that escapes to infinity, and the cut to finite supports, are written out in 2.4. The first front must also lie beyond the first splitting node (the manuscript says so).
5. **A sentence to be careful with.** Section 3 says that Tr fails in every iteration whose iterands have the Laver property. This rests on Lemma 3.2.1 of `axioms.md` over a CH ground, and is correct for the iterations considered (same omega1, CH in V).

**No step is false, and no gap remains. The eight entries stand.** The old error does not come back: Lemma X of Report 10 needs blocks of growing length (4.1).

## 1. Verdicts

| Item | Verdict |
|---|---|
| Lemma D, (1) and (3) | CORRECT |
| Lemma D, (2), finitely many F_k suffice | CORRECT (2.1) |
| Theorem T', Step 1, density of Triv by Silver forcing | CORRECT AFTER REPAIR (error 2; 2.2) |
| Theorem T', Step 2, one function from random or Cohen reals | CORRECT (2.3) |
| Proposition N for the tail after a Laver or Mathias stage | CORRECT (3.1) |
| Z in 2B and 6B, with random and Silver iterands in the tail | CORRECT (3.1, 3.2) |
| Lemma S, all iterands except Laver | CORRECT (2.4) |
| Lemma S, Laver forcing | CORRECT AFTER REPAIR (error 4; 2.4) |
| Power T and power S, all 13 values, 2B and 6B | CORRECT (3.4) |
| Plain T and plain S by Proposition C | CORRECT AFTER REPAIR (error 1; 3.3) |
| Silver forcing can replace S* in all rows of Theorem T | YES (section 5) |

## 2. Reconstruction

### 2.1 Lemma D
F_k = {p : D_k in p, h_k(p) = phi(p)} is closed (it is an equaliser on the clopen set D_k*).
*(1)* If p is not in F_k, either D_k is not in p, and A_k = omega minus D_k serves, or there is X in phi(p) with X not in h_k(p), and A_k = Phi^(-1)(X) minus h_k^(-1)(X) serves. Finite intersections of the A_k are in p, so they are infinite and A exists. The set c is infinite and h_c is one-to-one, so Phi(c) is infinite. Correct.
*(2)* I looked for a failure at three places.
- *Is A_n in Triv?* The complement of F_0 cup ... cup F_n contains some A*, A infinite, and by density A can be shrunk into Triv. This is the only use of density here.
- *The choice of points.* Take distinct points. When a is assigned to n, for each k <= n exclude the finitely many a in A_n with h_k(a) = e_n(a); for each earlier a' (assigned to m) and k <= min(m, n) exclude h_k(a) = e_m(a') and e_n(a) = h_k(a'). Each condition excludes finitely many points since h_k and e_n are one-to-one. (Where h_k is undefined there is nothing to ask.)
  Now fix k, and a in A'_n, a' in A'_m with n, m >= k. Then h_k(a) != e_m(a'): if a = a' by the first demand, and otherwise by the second or third, made when the later of the two was chosen. So E_k is disjoint from h_k[union of the A'_n, n >= k]. The points assigned to n < k are left out on both sides, as they must be: nothing is asked of h_k there. This is why "all n >= k" is right.
- *The limit.* For n >= k, e_n[A'_n] is in phi(p_n) (as A'_n is inside A_n, a member of Triv) and is inside E_k. So E_k is in phi(p), and the union of the A'_n, n >= k, is in p. If p were in F_k, h_k(p) = phi(p) would contain two disjoint sets. This works for each k with the same p. Correct.

*(3)* For k, j in K the partial injection h_j^(-1) h_k maps p to p, so its fixed points are a set in p (Katetov). F_j is closed, so p has a neighbourhood A* missing the F_j, j not in K. For q in A* some k <= n has q in F_k, hence k in K. So phi = h on A* for one injection h, and A is in Triv. By compactness omega is a finite union of members of the ideal Triv. The injection for omega has cofinite range since Phi is onto, so Phi is trivial. Correct.

### 2.2 Step 1
*Reflection.* "A has no infinite subset in Triv" is a statement about (H(omega1), Phi). So it passes to W = V[G_xi] for club many xi of cofinality omega1; E1 is stationary. With the names of Report 10, 2.1, the trivial condition of the tail forces that Phi extends Phi_xi, so q = (f, 1, 1, ...) below a condition with y' = Phi(x) exists for the f of the manuscript (domain omega minus A; the values are irrelevant).
*Claim 1.* f1 is M-generic and extends f, D = omega minus dom f1 is an infinite subset of A, a is inside D with D minus a infinite. f1 cup chi_b is a Silver condition, stronger than f1, so it is M-generic. If (Phi(a), Phi(b)) escaped M[x], then (E) of the tail, applied in M[x] to the rest of q, would give a condition forcing that it escapes M[x][G'], which contains Phi(x), and Phi(x) cap Phi(a) =* Phi(b). Correct.
*Reading off the filter.* Let h be a condition compatible with f' as a function. If h cup f' has a co-infinite domain, extend h to it. Otherwise dom f' minus dom h is infinite, since omega minus dom h is, and h can be extended by one value against f'. So the conditions which contain f' or contradict it are dense. This is the one-point form of the argument for S*. Correct.
*Claim 2.* The conditions extending f1 cup chi_b are the f1 cup chi_b cup h with h a Silver condition on c = D minus a, which is infinite. The fusion for this poset over the countable transitive model N'[b], done in W, meets the dense sets of N'[b] and refutes the names of N'[b] by Fact 1. As M is in M', the names in M collapse to members of N'. Correct.
*Claim 3.* a is split into infinitely many infinite sets a_n, and some a_n is in Triv(Phi_xi). Nothing in the proof uses intervals. But a_n is an infinite subset of A. Contradiction. So Triv is dense.

### 2.3 Step 2
Let xi be in E2 in the club, x the random real, q in the generic filter forcing "y' = Phi(x), y'' = Phi^(-1)(x), and for each a in Triv(Phi_xi) h_a induces Phi on P(a)". The last clause is true in V[G] by reflection, so one q serves for all a. M is one countable model containing q, y', y''.
Let a be any member of Triv(Phi_xi), B = h_a[a]. Neither a nor h_a is in M; (E) allows this. If (B, h_a[x cap a]) escaped M[x], the rest of the iteration would have a condition below the rest of q forcing that it escapes M[x][G'], which contains Phi(x). In the same way for (a, h_a^(-1)[x cap B]) and y''. So some i, i', m and a set of positive measure force (1) of Report 8, 3.4. **No assumption on category was used**: one a at a time is treated.
By Lebesgue's theorem there is s such that (1) holds on more than 9/10 of [s]. The relation h of (s, i, i') is one-to-one and a function (8/10 > 1/2) on arguments and values beyond |s|, and h contains h_a up to finitely many points. The tuples are countably many, they and the values of the Boolean expressions are in W, so the family of the h is a countable family in W.
In Report 8 non-meagreness was used only afterwards, to find one h for all a. Lemma D in W replaces that. For Cohen forcing the same with "s forces". Correct.

### 2.4 Lemma S
*Relation, Cohen reals, splitting.* Correct. For x in M[G] use point masses at a point of x beyond k; sigma = 1 gives infinitely many points of x outside a, sigma = -1 inside a.
*Openness.* A requirement (nu, sigma, delta, m) is met by one condition of M: choose p_j in M deciding nu_k for k <= j, then k >= m by neutrality for the interpreted sequence, then p_k. So Silver forcing (countably many sets dense in Q cap M), Miller forcing, posets without new reals and limits keep neutrality. The sets of conditions meeting a requirement need not be in M; `FinitelyDecisive` (LEAN) asks only that the sequence is in V.
*Random forcing.* With m(C cap r) > (1 - eta/2) m(r) and mean of f on r below delta/3 for some k >= m: if P(f <= delta) < eta on r, the mean is at least delta(1 - eta) - eta = delta - delta^2/3 - delta/3 >= delta/3, as delta <= 1. So P(f <= delta) >= eta, and this part of r meets C. Correct. The cut of the means is absorbed by asking for delta/6 at first and taking k large.

*Laver forcing (written out, PROVED HERE).* Fix k. Rank 0: some condition with stem t below p^t decides nu_k. If a node had no rank, all but finitely many of its successors would have none, and these nodes would form a condition below which no stem decides nu_k; that is false. So all nodes above s have ranks, computed in M.
In M define Z^t_k on omega cup {infinity}: at rank 0 the decided measure, with its missing mass put at infinity; at positive rank a limit, in the compact space omega cup {infinity}, along an infinite set H_t of successors of smaller rank. All parts on omega live on [k, infinity) and have mass at most 1. The sequence (Z^s_k restricted to omega), k < omega, is in M. After cuts by at most 2^(-k), neutrality gives k >= m with sigma * integral of chi by Z^s_k < delta/2, chi(infinity) = 0. Fix k.
*Claim.* If t has positive rank and e > 0 is rational, infinitely many t' in H_t have I(t') <= I(t) + e, where I(t) is sigma * integral of chi by Z^t_k.
For j < omega choose in M distinct t'_j in H_t with |Z^{t'_j}({i}) - Z^t({i})| <= 2^(-j)/(j+1) for i < j. Let rho_j be Z^{t'_j} restricted to [j, infinity), cut to a finite support with error at most 2^(-j). This is a sequence in M of the kind in the definition. So for infinitely many j sigma * integral of chi by rho_j is at most e/4. For these j
I(t'_j) <= (sigma * integral of chi by Z^t on [0, j)) + 2^(-j) + 2^(-j) + e/4 <= I(t) + Z^t([j, infinity)) + 2^(1-j) + e/4,
which is below I(t) + e for large j. QED
Keep at t these successors, with e = delta 2^(-|t|-3). Along a branch the ranks decrease, so a node t* of rank 0 is reached, with I(t*) < delta/2 + delta/4. There a condition of M with stem t* below p^{t*} decides nu_k as Z^{t*}_k, and the requirement is met. The tree built so far is in V, its stem is s, all its nodes below the front have infinitely many successors, and above the front it consists of members of M.
*Fusion.* At step n treat the n-th task (a requirement or a dense set of M; for the latter the same ranks without measures) for the part above each immediate successor of the front reached before. These parts are members of M, so the step can be repeated. The front moves up, so the limit is a Laver condition q with stem s. Each task has a front of q above which q is below members of M that settle it. So q is M-generic and forces that a is neutral over M[G]. QED

The iteration theorem is the one for (E): one open requirement at a time. So in cell 6B the aleph1 reals of V split all reals of V[G], and s = aleph1. Neutrality and (E) are preserved by different generic conditions. This does no harm, as s = aleph1 and Tr are separate statements about V[G].

## 3. The values

### 3.1 Proposition N in the tail
Let r be the Laver or Mathias real at a stage eta, X of size aleph1 in V[G_eta], g a name with g(n) in 2^(r(n)). M is countable elementary with p, X, g in M, and x in X minus M (X is uncountable).
*Is Proposition N applied to a legitimate situation?* Its proof uses a function t such that S_c(nu, t) is finite for all nu, c in the countable model, and preserves this step by step. It uses neither that t is random nor the sizes 2^m. Only finiteness of the sets, with a bound in the model, is used (by the Laver property). Here the model is M[r], the sets are 2^(r(n)), t(n) = x|r(n). The bound n -> 2^(r(n)) is in M[r]. Legitimate.
*The iterands of the tail.* Silver: Laver property (LEAN `supplies_silver_hasLaverProperty`). Laver, Mathias: LEAN. R: no new reals. Random: means on p_j and Markov's inequality; t enters only through values of measures in the model at t(n). No other iterand occurs, in particular no S* and no Cohen real.
*Limits and two steps:* the later interpretations agree with the earlier ones below j, so the sums grow by at most the tail from j, which is small by (T) for the function t over the intermediate model. Read again; correct.

*Laver stage.* At a node t of length n beyond the stem, r(n) = k on the successor t^k, and nu_n then has finitely many possible values (round the measures on 2^k). Pure decision gives nu^{t,k} with a sequence of pure extensions in M. After thinning in M they converge weakly to a measure mu on 2^omega in M. mu has countably many atoms, all in M, so mu({x}) = 0.
For given e choose l with mu([x|l]) < e; for large k the mass of nu^{t,k} at x|k is at most its mass at [x|l], so below 2e. So only finitely many successors are dropped. The point x is not in M, but each kept tree above a successor is. Hence q forces nu_n({x|r(n)}) <= 2^(-n) for almost all n, for each name nu in M, so all sums S_c are finite. Correct.
*Mathias stage.* The set B is almost contained in each B_i, every infinite subset of B is generic over M (PUBLISHED, Mathias; standard), and B is thinned so that the next element is large enough for the finitely many s and names considered. Correct.
*End.* At the end nu_n = the point mass at g(n) gives g(n) = x|r(n) for only finitely many n. If X had strong measure zero, one could cover it along infinitely many disjoint infinite sets of indices, and get g with infinitely many equalities for every x in X. Correct.

### 3.2 Do random and Silver reals leave Borel's conjecture intact?
Attack: a real of the tail that gives a cover of X by sets [g(n)], |g(n)| = r(n).
- *Random reals.* Let g be read from a random real z, g(n) in 2^(r(n)). For fixed z-names in the model the probabilities P(g(n) = u) form a measure nu_n in M[r], and nu_n({x|r(n)}) <= 2^(-n) by the choice of r. By Borel and Cantelli almost surely only finitely many n succeed. For slow lengths, |g(n)| about log n, random reals do cover all old reals infinitely often. This does not matter: strong measure zero asks for all sequences of lengths, and r is the bad one.
- *Silver reals.* A Silver real gives 2^n possibilities for the n-th value, so g(n) is one of n+1 (after a change of the index) candidates in the model. The average of the candidates is again a measure of the model.
- *Lemma X does not return.* It used that x_xi restricted to I_n is an arbitrary function on I_n, for infinitely many n, against each old function, with |I_n| growing. For Silver forcing and any interval partition in the model, a condition has an extension that misses at most one point in each interval. Then x | I_n is one of two functions known to the model. So the density argument fails. This matches the Laver property.
- *New sets.* A set X that contains reals of the tail is no problem: each set of aleph1 reals is in some V[G_eta] with a Laver or Mathias stage at eta, by the aleph2-chain condition.
- *A second check.* Z => ~R (LEAN `R_imp_not_Z`), and ~R is proved separately by Proposition N over V. Consistent. Also Z => Hu.
For Laver and random forcing alternately the manuscript cites a published remark; I have not read it and it is not needed.

### 3.3 Plain rows
Force with K, the <omega2-closed collapse of 2^aleph1 to c = aleph2. No new reals and no new omega1-sequences are added.
- Tr: Proposition C, confirmed in Report 10. It uses only c = aleph2 and lower bounds for sequences of length at most omega1.
- *Z (PROVED HERE).* Let X in V[G][K] be an uncountable set of reals. It has a subset X' of size aleph1; X' is in V[G]. As Z holds there, some sequence of lengths has no cover of X' in V[G]. A cover is a sequence of finite 0-1 sequences, that is, a real. No new one appears. So X' and hence X do not have strong measure zero.
- s, b, d, cov(M), non(M), t: families of aleph1 reals and the reals are the same. ~Pa: a partition into aleph1 closed sets is coded by an omega1-sequence of reals. E: a Q-set of size aleph1 with the codes of its subsets is old. Souslin trees: subsets of omega1 are the same. ~X, C2: clear.

### 3.4 All values

| Code | 2B | 6B | Why |
|---|---|---|---|
| ~BN, C2 | yes | yes | CH before omega2, aleph2-chain condition (isomorphism condition for all iterands, R included), length omega2 |
| X / ~X | power / plain | the same | 2^aleph1 = aleph3 in the ground / collapse |
| Hu, Me, M | yes | yes | Mathias or Laver reals dominate; b <= d, b <= non(M) |
| ~R | yes | yes | Proposition N over V; also from Z |
| D | no: Mathias reals are not split by the stage | yes: Lemma S | |
| ~C, ~Co, ~TC | yes | yes | t <= add(M) <= cov(M) = aleph1 (needs no cardinal arithmetic) |
| E | yes | yes | power rows: c < 2^aleph1; plain rows: the collapse adds no Q-set (3.3) |
| Z | yes | yes | 3.1 |
| ~Pa | yes | yes | from Me (LEAN `Pa_imp_not_Me`) |
| ~O / O | T / S | T / S | Silver, random, Mathias (LEAN `mathias_souslinDecides`), Laver (LEAN `laver_souslinDecides`) keep the ground tree, limits by Report 8, 2, item 9; in the S rows R destroys each tree at a later stage |
| BE, ~CT | yes | yes | b = c = aleph2; BE => ~CT |
| Tr, ~PF | yes | yes | Theorem T'; PF => Co |

(E) of the iterands: Silver by `FinitelyDecisive`, random as sigma-linked, Mathias as a two-step iteration, R trivially, Laver by the ranks of Report 8, 4a. I went through the last one again: c forces z on A from k on, and the function e is read from p alone, so it is in M. Correct.
OC, O1 and MF are not claimed in the entries, and Tr does not give them.

## 4. Does it prove too much?

1. *Mathias, Laver, Silver and Sacks models (Tr false).* Step 2 needs a stage whose generic real has countably many large pieces with any two bits independent. Silver, Laver and Mathias conditions with the relevant property are not countably many, and a condition may tie two bits together. So Step 2 has no stage, as it must.
   Step 1 does hold in the Silver model and says that every automorphism has a dense Triv there. No conflict: the automorphisms built from slaloms (permutations of blocks J_n) are trivial on each set that meets each J_n in at most one point, because a slalom catches the point and the later permutations respect it. So Triv is dense, and what fails in Lemma D is the countable family.
   The automorphisms of Brian and Dow in models with the Laver property are trivial on each set of the dual ideal of a nowhere dense P-filter (PUBLISHED, arXiv 2601.19999, introduction read): the same picture.
2. *The Cohen model.* There Tr fails, and by the main theorem of Brian and Dow (PUBLISHED, arXiv 2603.07214, statement and introduction read) **every** automorphism of the ground model extends to the aleph2-Cohen model. Take a nontrivial Phi_0 in V with dense Triv. Does its extension contradict Step 2? No. Step 2 assumes that the h_a, a in Triv(Phi_xi), still induce Phi on the new subsets of a.
   This comes from reflection, for Phi of the last model and club many xi. An arbitrary extension of Phi_0 may use other images for the new subsets of a. What follows is that in the Cohen model a nontrivial automorphism has a Triv that is not dense. In the construction described there, the images of new reals are taken from fresh Cohen reals, which agrees with this. This was the strongest test I found; it shows that the reflection in Step 2 cannot be dropped.
3. *The random model.* Step 2 applies to it as well and gives only: an automorphism with dense Triv is trivial. A P-point with a base of size aleph1 does not exist there (cov(N) > aleph1), so Theorem U gives no counterexample.
4. *CH.* Lemma D is a theorem of ZFC. Under CH there are nontrivial automorphisms with dense Triv; the family of the h_a is then not countably generated. No conflict.
5. *Rules.* BN, BL, LB => ~Tr. BL and LB fail: the random reals leave every old slalom of small width below a fast bound. No rule excludes one of the eight entries (section 6).
6. *Lemma S for Mathias forcing* would be false. Its proof does not apply: a name decided on a Mathias condition gives no convergent recursion on single successors that can be thinned without leaving the ultrafilter, and `FinitelyDecisive` fails. The first step, P(omega)/fin, does keep neutrality, and the second, the poset for the ultrafilter, is not in the list. Correct.

*Independence.* With the checked entries for `realised_mathias*` and `realised_laver*` (Tr false), Tr is not decided by the 13 values in the power and plain rows of 2B and 6B. The Q rows are not touched.

## 5. Silver forcing in place of S* in all rows of Theorem T

**Yes.** Theorem T' has the same hypotheses on the other iterands as Theorem T, so only the preservation facts for S* have to be available for Silver forcing. They are, and are stronger, because Silver forcing is `FinitelyDecisive` (LEAN `silver_finitelyDecisive`), which S* is not.

| Rows | E2 | What is needed of Silver forcing | Available |
|---|---|---|---|
| 1 | Cohen | (E), Souslin trees, isomorphism condition | LEAN `supplies_silver_preservesSouslin`, `isPicIn_silver` |
| 3, 5, 7, 8 | Cohen | also `RowPreserving` | LEAN `supplies_silver_rowPreserving` |
| 9 | random | cov(M), s, b = aleph1 | cov(M): Proposition N now applies (Miller: LEAN `hasLaverProperty_miller`). s: Lemma S. b: the step for S* in Report 10, 5.2, word for word with one-point intervals |
| 11 | random | omega^omega-bounding | LEAN `supplies_silver_givesBounding` |
| 11P | random | `Fusing` | PROVED HERE, below |
| 2B, 6B | random | Laver property | LEAN `supplies_silver_hasLaverProperty`; here S* is impossible |

*`Fusing` for Silver forcing.* q <=_n p if q <= p and the first n points missed by dom p are missed by dom q. This is reflexive and transitive. In a fusion sequence the first n missed points of p_n stay missed, so the union misses infinitely many points. Given D open dense, p and n, run through the 2^n functions tau on the first n missed points and extend the rest each time so that the union with tau is in D. The pieces q cup tau are finitely many, indexed by finite functions, and predense below q.

*Advantages for Lean.* (i) No new poset: `SilverModels` has properness, the isomorphism condition, bounding, the Laver property, rows and Souslin trees. (ii) No `FinitelyMeeting` and no repair of `*_of_finitelyDecisive`. (iii) The meagreness criterion (item 6 of Report 10, section 7) is not needed. (iv) Lemma D is new, but it is a ZFC statement; its proof should be stated for a countable family of injections. It is needed inside the model W, so either prove it for sets in a transitive model, or in a form without ultrafilters.
*Caution.* (E) for Silver forcing, Claims 1 to 3 and the tail argument are still to be done, as for S*. S* is no longer needed for any row.

## 6. Entries

The eight entries of `axioms-8.md` stand. I have added them to `values-Tr-2.yaml` with `checked: true`; the sources name this report, and the header there now says that the entries for 2B and 6B are new and have another proof.
Unit propagation under all 533 listed rules (235 different clauses) of `universe-*.yaml` and `values-*.yaml`: no conflict for any of the eight. This tests the bookkeeping only.

## 7. What was not checked
- Claims 1 to 3 of Report 8 and the limit step of (E) have two earlier readers; I went through them for one-point intervals only. Claim 3's lemma on Borel liftings was taken from there.
- Proposition N over V and Proposition C were confirmed in Report 10; I reread the parts used in the tail.
- Standard facts used without proof: pure decision for Laver and Mathias forcing, subsets of Mathias reals, Lebesgue's density theorem, t <= add(M), BE => ~CT (rule of the project).
- Lean statements were read, not rebuilt. lake, lint and pytest were not run. No literature search beyond the two papers named; nothing is claimed to be new. No memory note was used.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
