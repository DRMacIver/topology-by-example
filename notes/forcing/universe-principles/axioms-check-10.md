# Referee's report on Theorem T and section 4a of axioms-check-8.md

Finished 23 December 2026. Labels: PROVED HERE, LIBRARY (statement or proof read in the Lean sources, nothing built), PUBLISHED (read / not read).
"Report 8" is axioms-check-8.md. V, W = V[G_xi], S*, S*_I, R, (E), Tr are as there.

## 0. Errors first

1. **Cells 2B and 6B: FALSE.** The models built there do not lie in those cells. S* at cofinally many stages makes every set of aleph1 reals a null set of strong measure zero. So Borel's conjecture fails.
   Since b > aleph1 in these two models, also cov(M) > aleph1. Proof in section 4.1. The wrong step is "S* has the Laver property", used in Proposition N. The four entries `tr-cell2B-*`, `tr-cell6B-*` must be withdrawn.
2. **S* is not `FinitelyDecisive`, and has neither the Sacks nor the Laver property**, once |I_n| grows (section 2.3). This is claimed in Report 8 (sections 3.1 (iii), 4, 4a) and in axioms-check-6.md, section 5.
   What is true: countably many sets dense in Q cap M are predense below some q <= p, by finite pieces **without the bound 2^n** ("finitely meeting"). This is enough for Theorem T and for cells 1, 3, 5, 7, 8, 11, 11P, but the library lemmas `*_of_finitelyDecisive` cannot be quoted for S*.
3. **Cell 9: the proof fails at three places, and is repaired here.** "non(N) = aleph1" is false in the model (item 1), so both the bound for s and one of the two proofs of cov(M) = aleph1 fail. Proposition N does not apply to S*. Section 5 proves b = s = cov(M) = aleph1 directly. No published preservation theorem is needed any more.
4. *Section 3.3, start.* A condition q with first coordinate (I, f) which forces y' = Phi(x) exists only if the names are normalised so that the trivial condition forces what is used. Repair in 2.1.
5. *Laver forcing, (E).* If all fronts are {s}, the fusion never leaves the stem. Take each front beyond the first splitting level. Harmless; cell 6B is lost anyway.
6. The entries for cells 11, 11P leave out ~Z. It follows from ~Hu (`Z_imp_Hu`).

## 1. Verdicts

| Claim | Verdict |
|---|---|
| Fact 1; Lemma 2 (i), (ii), (iv), (v), (vi) | CORRECT |
| Lemma 2 (iii) | CORRECT for `FinitelyDecisive` posets; for S* CORRECT AFTER REPAIR (2.3) |
| Theorem T | **CORRECT AFTER REPAIR** (2.1, 2.3: both small) |
| Claims 1, 2, 3; section 3.4, Cohen and random | CORRECT |
| Proposition C | CORRECT |
| Cells 1, 3, 5, 7, 8, power T and S | CORRECT AFTER REPAIR (S* only, 2.3) |
| Cells 11, 11P, power T and S | CORRECT (S* is `Fusing`: no bound on the number of pieces is asked there) |
| Cell 9, power T and S | CORRECT AFTER REPAIR (section 5, a new preservation proof, needs its own reader) |
| Proposition N as stated | CORRECT, but it does not apply to any iteration with S* |
| Cells 2B, 6B | **FALSE** (values Z and ~R) |
| S* preserves randomness over countable models | **FALSE** |

No diamond, no definability and no large cardinal is used in the proof of Theorem T, as claimed. Farah and Shelah ask (Question 6.1 of arXiv 1112.3571, PUBLISHED, read) whether large cardinals are needed for their theorem on all Borel quotients. Theorem T concerns P(omega)/fin only. I make no statement about what is known since then.

## 2. Reconstruction of Theorem T

### 2.1 Catching an automorphism at a stage
*Too many automorphisms.* There are 2^aleph1 > c automorphisms and none is guessed. S* and Cohen forcing do not depend on Phi. The stage xi depends on Phi only through a closed unbounded set.
*Names (repair of item 4).* Suppose some p forces that Phi is a lifting of a nontrivial automorphism. Mix names, so that 1 forces "Phi is a lifting of an automorphism" and p forces "nontrivial". For eta < omega2, CH at stage eta gives names (x^eta_i), i < omega1, in V for all reals of V[G_eta]. Let y^eta_i be names for Phi(x^eta_i).
By the aleph2-chain condition there is g(eta) < omega2 in V such that 1 forces all y^eta_i into V[G_{g(eta)}]; replace them by P_{g(eta)}-names. If xi has cofinality omega1 and is closed under g, then every real of W is some x^eta_i with eta < xi, and
Phi_xi = {(x^eta_i, y^eta_i) : eta < xi, i < omega1} evaluated by G_xi is in W, because the sequence of names is in V. In W the trivial condition of the tail forces that Phi extends Phi_xi. (It is not enough that each Phi | V[G_eta] is in W, since the union has uncountable length.)
Now in 3.3 take q <= ((I, empty), 1, 1, ...) arbitrary. In 3.4 the statement "for all a in triv(Phi_xi), h_a induces Phi on P(a)" is true in V[G], so some q in the generic filter forces it.
*Elementarity.* For club many such xi, (H(omega1)^W, Phi_xi) is an elementary submodel of (H(omega1)^{V[G]}, Phi). This settles the hard point stressed by Farah and Shelah after their Definition 4.12: a map can be trivial at a stage and be continued by another function. Here h_a itself continues to work, because the statement about h_a is reflected.
In Steprans's example of a sigma-linked iteration quoted there, triviality holds at cofinally many stages, not at club many. There is no conflict: that iteration has no S*.

### 2.2 (E), checked line by line
* *Fact 1.* e is in M since p, e' are. The case "undefined" counts as a refutation, so "p forces e'(j) = z(j)" is exactly the negation. Correct.
* *(i)* A name of a real is decided by a dense set of M. Correct for R (it destroys all Souslin trees of its stage at once and has the isomorphism condition, LIBRARY `isPicIn_treePoset`, so 2^aleph1 = aleph3 trees at a stage do no harm).
* *(ii)* z(j) is not refuted in C_n since r in C_n is compatible with each member; r refutes 1 - z(j). So e = z on A from k on. Only "linked" is used. Correct for random forcing.
* *(iv)* Two-step iteration of a sigma-closed and a sigma-centred poset. Correct.
* *(v)* I checked it against `Skeleton.lean`. `Step` puts d in R below (above t p), or needs that no member of D with stem t lies there. All stages of the run which are looked at are members of M, so reflection is needed only for p' in M, as the draft has it. D is closed under passing to the part above a node (`hcut`).
  Density: c not in D gives a bad p' in M above c with the same stem; every extension d of c deciding e'(j) has the same property with its own stem, so it does not refute. Hence c forces e' = z on A from k on. e is defined from p' alone, so it is in M; z(j) is not refuted since p' is bad, 1 - z(j) is refuted by c. **Correct.**
* *(vi)* The requirement "refute z for e_n at some j >= n in A" is met by one condition of M[G_{gamma_n}], that is, it is an open requirement. That is why the limit of cofinality omega is harmless: nothing has to be kept in balance. (A, z) escapes M[G_{gamma_n}] by the induction hypothesis; Fact 1 applies to the quotient;
  the filters G_{gamma_n} are M-generic, so M[G_{gamma_n}] is elementary. Cofinality omega1 and omega2 need no separate case, since sup(M cap gamma) has cofinality omega. **Correct.** Two forcing-equivalent posets have (E) together.

### 2.3 S*
**S* is not `FinitelyDecisive`.** Let |I_n| > n and let D_n be the set of conditions of S*_I in N whose domain contains I_n. Suppose A_n, a subset of D_n with at most 2^n members, is predense below q for every n. The domain of q misses some I_n. The 2^{|I_n|} > 2^n extensions of q by the functions I_n -> 2 are each compatible with a member of A_n, and for different functions these members differ. Contradiction.
The same q shows that x | I_n, a name bounded in the ground model, is in no ground slalom of width less than 2^{|I_n|}: neither the Laver nor the Sacks property holds. ("Free a new interval only when 2^n allows it" fails, because the set D_n may already fill the interval.)

**Repair: S* is finitely meeting.** Let D_n, n < omega, be dense in S*_I cap N. Given f_n in N and finitely many intervals J_0, ..., J_{n-1} missed by f_n, run through the finitely many functions sigma on their union. For each extend the present f cup sigma into D_n inside N, and add the new values off the J_i. After this choose J_n among the intervals missed by f_{n+1}. Let f be the union.
It misses all J_i. If r extends f, extend r to a full function on J_0, ..., J_{n-1}; then r extends a member of D_n. QED
From this, with no bound on the number of pieces:
* *(E)*: the sets D(e', k) of Lemma 2 (iii) are dense in S*_I cap M. PROVED.
* *Proper and omega^omega-bounding*: finitely many pieces for each n.
* *`RowPreserving`*: the proof of `rowPreserving_of_finitelyDecisive` uses only the conclusion of `exists_meets`, which is the statement above. LIBRARY, proof read.
* *Souslin trees*: the proof of `FinitelyDecisive.exists_bounded` uses properness and that each A_n is predense; the bound does not occur. LIBRARY, proof read.
* *Isomorphism condition*: under CH S* is proper of size aleph1.
So the values of cells 1, 3, 5, 7, 8 stand. The same repair is needed for Theorem P of axioms-check-6.md.

### 2.4 Section 3.3
*Claim 1.* (A, Phi(b)) is a pair of W, M[x] is elementary in H(theta)^{W[x]} since x is generic over W and f1 is M-generic, and the tail and the rest of q are in M[x]. (E) for the tail gives one condition below the rest of q for which (A, Phi(b)) escapes, but y cap A =* Phi(b). **Correct.** (E) is used for one good condition only.
*Claim 2.* I checked: an interval missed by f1 cup chi_b cup h lies in c = D \ a, so S(c) is the right poset, although D may contain parts of intervals. If Phi(b) is not almost a member of N'[b], then (A, Phi(b)) escapes N'[b], since A is in N'[b]. For S(c) the filter on N'[b] is read off from x | c, by the density argument in 3.3.
The filter on M is {f' in M : f' inside x}, so it is in N'[b][x | c]; a name in M collapses to a name in N, and N is in N'. The assertion gives a condition below (I, f1 cup chi_b) which forces what Claim 1 forbids. **Correct.** This is the new idea of the proof: Phi(b) is a real of W, and one name must produce it for all b.
*Claim 3.* The Kuratowski-Ulam step is right: for u in a comeagre set the relation holds for almost all r and r', so one r_0 serves almost all u. The set of r which violate the relation for the chosen b_n is Borel and not meagre, hence comeagre in some [t_{n+1}]. **Correct.** Section 7 has an elementary proof, needed for Lean.
*Unfilled at countable cofinality.* There is no tower in this proof. What must survive limits is "(A, z) escapes M[G]", and that is (vi).

### 2.5 Section 3.4
triv(Phi_xi) is not meagre in W, by elementarity. Both pairs, (B, h_a[x cap a]) and (a, h_a^{-1}[x cap B]), are in W[x], where the tail begins. In the Cohen case s decides i, i', m. If s forces x(l) = x(l') with l, l' >= |s|, then l = l'. So h is a one-to-one function, using e_i for one direction and e_{i'} for the other.
A set of which almost all of each a in Z is a subset is cofinite, as Z is not meagre. h =* h_d on d for d in triv: two one-to-one functions which induce the same map on P(a cap d) agree almost everywhere. For random forcing 9/10 + 9/10 - 1 = 8/10 > 1/2. The names need not be defined below q(xi) only: the Boolean values are taken in the whole algebra. The end is right; h has cofinite range since Phi is onto. **Correct.**

## 3. Does it prove too much?

| Test | Result |
|---|---|
| CH | c = aleph2 is part of the hypotheses. With length omega1 there is no stage of cofinality omega1 before the end. No conflict |
| LB, BL (`exists_not_isTrivial_of_oneBoundLocalization`) | LB fails after S*: if 2^{|I_n|} >= b(n), x codes a function below b which leaves every old slalom infinitely often. By reflection each family of aleph1 slaloms is old at some stage in E1. No conflict |
| CN (cof(N) = aleph1) | false after S*, by 4.1 |
| Cohen model over CH | no S*; 3.3 is not available. In 3.4 the set triv may be meagre. No conflict |
| Sacks, Silver, Miller, Laver, Mathias models | BL holds there, so ~Tr. They contain no reals generic for S*_I with |I_n| growing. Silver forcing is S*_I for one-point intervals; 3.3 then gives only that Phi is trivial on some infinite set |
| MA with a nontrivial automorphism (sigma-linked iterands, all with (E), and Cohen reals) | no S*. This shows that 3.3 is indispensable and that (E) with Cohen reals alone proves nothing |

**A sharper test.** Suppose cof(N) = aleph1, so that aleph1 slaloms of slow width catch all reals. Take intervals J_n growing fast. Build permutations sigma_zeta of the J_n, zeta < omega1, such that sigma_{zeta+1} agrees with sigma_zeta on the few subsets of J_n in the zeta-th slalom, and differs from each of the few candidates h | J_n in that slalom at a point of J_n; the next slalom contains these points.
The resulting automorphism is trivial on no set containing infinitely many J_n, so triv is meagre. If S* had the Sacks property, as Report 8 says, an iteration of S* alone would have cof(N) = aleph1, and 3.3 would contradict this construction. This is how I found error 2. With the true properties of S* there is no conflict. (Sketch; it is used only as a test.)

## 4. Section 4a

### 4.1 Cells 2B and 6B are false
**Lemma X (PROVED HERE).** Let P be as in Theorem T. In V[G]:
(a) every set of aleph1 reals has strong measure zero, and is null; so Borel's conjecture fails and non(N) > aleph1;
(b) if b > aleph1, then cov(M) > aleph1.
*Proof.* Let X be a set of aleph1 reals and l_n natural numbers. They are in some V[G_eta]. Choose an interval partition I in V[G_eta] with |I_n| >= l_n. A condition of P has countable support, so by density some stage xi > eta in E1 has a generic condition with first coordinate I. Copy 2^{|I_n|} to the functions on I_n.
For z in X, a condition (I, f) and k there is n >= k such that f misses I_n, and f can be extended by the copy of z | |I_n|. So z | |I_n| is the copy of x_xi | I_n for infinitely many n. Thus the sets [s_n], s_n the first l_n digits of the word coded by x_xi | I_n, cover X (each point infinitely often). Taking l_n = n gives a null set.
(b) Let F be a set of aleph1 functions. Some g dominates it. F and g are in some V[G_eta]; take I with 2^{|I_n|} > g(n). As before, x_xi codes a function y with y(n) = f(n) for infinitely many n, for each f in F. So no family of aleph1 functions contains for each y a function eventually different from y. By Bartoszynski's characterisation cov(M) > aleph1. QED

In cells 2B and 6B b > aleph1 by the Mathias or Laver reals. So these models have ~Z and R. The first one is a model of cell 1, already listed. The argument for Borel's conjecture in 4a breaks at "By Proposition N for the rest of the iteration": the rest contains S*. The one-step parts for Laver and Mathias forcing seem right, but have no use here.
*Consequence.* No iteration as in Theorem T can reach a row with Z, or one with b > aleph1 = cov(M). So cells 2, 2B, 6, 6B are out of reach of this method. Nothing is proved here about Tr in those cells. This is unfinished work, not a candidate for the list of open problems.

### 4.2 Cell 11
S*, random forcing, the promise poset and R are proper and omega^omega-bounding, so d = aleph1 and s = b = cov(M) = aleph1. non(M) >= cov(N) > aleph1 by random reals at the stages in E2. The promise poset is `FinitelyDecisive` and has the isomorphism condition (LIBRARY), treats all partitions of its stage at once, and its new point avoids the closed sets of each. ~Z from b = aleph1. **Correct.**

### 4.3 Cell 11P
LIBRARY `PartitionTight.Fusing`: the field `fin` asks for a finite set of pieces and no bound, so error 2 does no harm.
* *S\**: the pieces of q at step n are its extensions by functions on the first n free intervals; the indices are finite functions, a countable set which is a subset of the submodel, as `preservesLines_of_fusing` requires. Limits: the first n free intervals of f_n stay free. Correct.
* *Random forcing*: m(K) = lim m(K_k) >= sup e_i > e_i. The order of the pairs ignores e, so a set D which is open downwards contains (K_j, e) for all e as soon as it contains one. So the pieces K' cap c with a uniformly chosen e are in D. Correct. The pairs are a dense presentation of random forcing, so (E) and 3.4 apply.
non(M) > aleph1 by random reals; d = aleph1. The promise poset is not used. **Correct**, over any model of CH with the cardinal arithmetic.

### 4.4 Cell 9
(E) for Miller forcing: the tree above each successor of a splitting node is replaced by a member of M in the given set dense in Q cap M. Correct. So Tr holds. d > aleph1 by Miller reals, non(M) > aleph1 by random reals, Souslin trees by LIBRARY `miller_souslinDecides`, the Knaster property and 2.3. The other three values need section 5.

## 5. Repair of cell 9 (PROVED HERE)

Iterands: S*, random forcing, Miller forcing, and R for the S row. M is always a countable elementary submodel. "Measure" means probability measure with finite support and rational values, on omega or on a countable set.

### 5.1 The relation
Let t : omega -> omega. **t is good over M** if for each array (nu_{s,i}) in M of measures on omega, s in omega^{<omega}, i < omega, and each eps in M from omega^{<omega} to the positive rationals there are infinitely many n with

(G) the sum over i >= n of nu_{t|n, i}({t(i)}) is less than eps(t|n).

*Good functions exist.* Choose t such that t(i) > g(t|i) for almost all i, for each g in M (M is countable). Given nu and eps, let g(u) be so large that for each initial segment s of u, nu_{s,|u|} gives the set [g(u), infinity) measure less than eps(s) 2^{-|u|-1}. Then (G) holds for all large n.
*Consequences.* If t is good over M[G] and y is a function in M[G], then
* t is eventually different from y: take nu_{s,i} the point mass at y(i) and eps = 1/2;
* y does not dominate t: take nu_{s,i} uniform on {0, ..., y(i)} and eps(s) = 1/(y(|s|) + 2); then t(n) > y(n) for infinitely many n.

So if for each countable M in V, each t in V good over M and each p in M there is an M-generic q <= p forcing that t is good over M[G], then b = aleph1 (V cap omega^omega is unbounded and CH holds in V), and omega^omega is covered by the aleph1 closed nowhere dense sets {y : y(i) != t(i) for all i >= n}, so cov(M) = aleph1.

### 5.2 The one-step property
**(N\*)** for Q: let Q be in M, t good over M; let nu^1, ..., nu^L in M be names of sequences of measures, n_l numbers, and (p_j) in M a decreasing sequence such that p_j decides nu^l_i to be nu*^l_i for i < j; let delta > 0 and j_0 be given.
Then there are j >= j_0 and an M-generic q <= p_j forcing that t is good over M[G], and that the sum over i >= n_l of nu^l_i({t(i)}) is at most the same sum for nu*^l plus delta, for each l.

*Reductions.* Names of measures or of eps with real values may be rounded: replace nu_{s,i} by a measure with finite support and rational values at distance less than eps(s) 2^{-i-3}. So each value is decided by one condition. Finitely many sequences are replaced by their average, with delta/L.
If S(j) in M is a sequence of measures (mu^j_i)_i for each j, and c is a function in M, then by goodness there are infinitely many j with: the sum over i >= j of mu^j_i({t(i)}) is less than delta/c(j). Call this (T). (Take nu_{s,i} = mu^{|s|}_i.)

**R.** For each j choose r_j <= p_j in M deciding the whole sequence. Use (T) for these decided sequences, which agree with nu* below j. An M-generic q <= r_j adds no reals to M.

**Random forcing.** Let mu^j_i be the mean of nu_i on p_j. By (T) the mean on p_j of the sum over i >= j is as small as we like for infinitely many j. By Markov's inequality it is at most delta on a part of p_j of relative measure at least 1/2.
*t stays good.* Let nu, eps be names in M, u -> code(u) an enumeration of the finite sequences with code(u) >= |u|. In M there is a positive function eps' such that eps(s) < eps'(s) has probability less than 2^{-code(s)}. Apply goodness to the means of nu_{s,i} and to eps'(s) 2^{-code(s)}. For infinitely many n the event that (G) fails at n has probability at most 2 * 2^{-n}. So almost surely (G) holds for infinitely many n.

**S\*.** A state consists of a condition r in M, a finite set F of intervals missed by r, and a sequence (r_j) in M below r, all missing F, such that for each function tau on the union of F the condition r_j cup tau decides nu_i for i < j; call the decided sequence z_tau. The sums for z_tau are below the current bound.
(At the start F is empty. The first coordinate I has been chosen by some p_j.)
*Step.* A dense set D of M is given. In M choose for each j an interval J_j missed by r_j and not in F, extend r_j off F cup {J_j} so that it is in D together with each function (tau, sigma) on F cup {J_j}, and choose below it a sequence which decides nu for each (tau, sigma). This gives sequences z^j_{tau,sigma}, equal to z_tau below j. Their number c(j) depends on j only.
Let mu^j be their average. By (T) with delta/c(j) there are infinitely many j such that for all (tau, sigma) the sum over i >= j of z^j_{tau,sigma,i}({t(i)}) is less than delta. Take one such j and add J_j to F.
*New names.* If (nu_{s,i}), eps is an array of names, first pass to a sequence interpreting it for each tau. Apply goodness to the average over tau and to the least of the eps^tau(s), divided by four times the number of the tau. This gives n as large as we like for which (G) holds with eps/4 for all tau. Decide eps(t|n), and add the one sequence (nu_{t|n,i})_{i >= n} to the active names. The later increments together stay below eps/4.
After all steps the union f of the conditions misses the intervals of all sets F. Below f each finite part of an active sum is a part of an interpreted sum of a late state. So the bounds hold. QED

**Miller forcing.** A state is a Miller tree r in M with a sequence (r_j) in M below r which interprets the active names.
*Step.* Let D be a dense set of M. In M choose for each j a tree d_j <= r_j in D, with first splitting node s_j, and for each immediate successor of s_j, numbered by k, a sequence in M below the part of d_j above it which interprets nu; call the result nu^{j,k}. It agrees with nu* below j. Thin out the successors in M so that for all i, v the numbers nu^{j,k}_i({v}) converge to some Y^j_i(v) as k grows. The sum over v of Y^j_i(v) is at most 1.
Complete Y^j_i to a measure by giving the missing mass to the point 0 (real values are harmless by rounding). By (T) there is j >= j_0 such that the sum over i >= j of Y^j_i(t(i)) is less than delta/3. Fix it.
For s in omega^n let k(s) >= n be the least k with |nu^{j,k}_i({s(i)}) - Y^j_i(s(i))| < delta 2^{-i-3} for all i < n. Apply goodness to nu_{s,i} = nu^{j,k(s)}_i and eps = delta/3. For infinitely many n, with k = k(t|n):
the sum over i >= j of nu^{j,k}_i({t(i)}) is at most delta/3 (the values Y, i < n) + delta/4 (the differences, i < n) + delta/3 (i >= n), so less than delta. As k(t|n) >= n, this holds for infinitely many k. Keep exactly these successors of s_j.
The new set of successors depends on t and need not be in M, but the tree above each of them is in M, with its interpreting sequence. So the construction goes on above each of them, with new names added as for S*. In the end we get a Miller tree q with stem s_j, since each step passes one splitting node with infinitely many successors. It is M-generic and has the bounds. QED

*Why Miller and S\* do not spoil each other.* After a Miller real t is not dominating, so S*_I can meet a bounded function infinitely often. But (G) with uniform measures on finite sets of size c(j) gives infinitely many j such that no value of the 2^{|F-part|} possible sequences equals t(i), i >= j. The interval is chosen at such a j.

### 5.3 Iterations
Two steps and limits are as in the proof of Proposition N in Report 8, with "good" for "escapes" and (T) as above:
*Two steps.* Let J be the supremum of the j with p_j(0) in G_0; in M[G_0] the p_j(1), j <= J, continued below p_J(1) if J is finite, interpret nu as some nu+, which p_j(0) forces to agree with nu* below j. Use (N*) for the first poset and nu+ with delta/2, then for the second over M[G_0], where t is good, with j_0 the j obtained.
*Limits.* Let gamma_n be cofinal in sup(M cap gamma). At stage n there are in M[G_{gamma_n}] a condition p_n and a sequence below it which interprets the active names. For each j choose a member of the n-th dense set below the j-th condition and a new sequence below it; these agree with the old interpretation below j. By (T), as t is good over M[G_{gamma_n}], for some large j the sums grow by at most delta 2^{-n-3}.
Decide the names up to n. Then use the induction hypothesis for the part from gamma_n to gamma_{n+1} with delta 2^{-n-3}. New arrays are added as for S*, one at a time. In the end every finite part of an active sum is a part of an interpreted sum of a late stage. QED

### 5.4 s = aleph1
A subset a of omega is *fair* over M if for each sequence (mu_n) in M, mu_n a measure on the finite subsets of [n, infinity) with at least n elements, and each eps > 0 there are infinitely many n with mu_n{u : u cap a is empty or u is inside a} < eps.
* A Cohen real a over M is fair: for a random choice of a on the support of mu_n the mean of the bad mass is at most 2^{1-n}, so some finite condition makes it small.
* If a is fair over M[G], it splits each infinite x in M[G]: take point masses at n-element subsets of x \ n.
* *Posets.* The requirement (mu, eps, k): "for some n >= k, mu_n is decided and its bad mass is less than eps" is met by one condition of M below any given one, since a is fair with respect to an interpretation of mu in M. So S* (for each tau separately), Miller forcing, R, and all limits keep fairness, exactly as in Lemma 2 (iii), (vi).
* *Random forcing.* Let rho_n be the mean of mu_n on p in M. For infinitely many n the bad mass of rho_n is less than eps^2, and then mu_n has bad mass less than eps with probability at least 1 - eps on p. So "infinitely many n with bad mass < eps" has probability at least 1 - eps. These events decrease with eps, so each has probability 1.
Under CH the aleph1 reals of V are then a splitting family in V[G]. So s = aleph1.

### 5.5 Values
D, ~Hu, ~R by 5.1 to 5.4; Me by Miller reals; M by random reals; ~Z from ~Hu; ~Pa since d > aleph1; X, C2, E, ~TC, ~C, ~Co from c = aleph2 < 2^aleph1; ~O or O as in cell 8. So the two entries `tr-cell9-*` keep their values, with a new source, and need no published preservation theorem.
*Lead for cell 4.* (N*) for the forcing with big families would give Tr in the power rows of cell 4: s > aleph1 by its unsplit reals, b = cov(M) = aleph1 by 5.1. The successor step needs a substitute for the convergence as k grows. Not attempted.

## 6. All thirteen values

c = aleph2 < 2^aleph1 gives in every row ~BN, X, E, ~C, ~Co (and C2, ~TC). S rows: a Souslin tree of V[G] is Souslin at an earlier stage, where a later R destroys it, so O. T rows: S*, Cohen, random, Hechler, narrow, Mathias, big families and Miller keep Souslin trees, and so do limits (Report 8, section 2, item 9, correct), so ~O.

| Cell | D (s = aleph1) | Hu (b >) | Me (d >) | R (cov >) | M (non >) | Z | Pa | Checked |
|---|---|---|---|---|---|---|---|---|
| 1 | no, Mathias | yes | yes | yes, Cohen | yes | no, by R | no | yes |
| 3 | no, big families | no, `fmPoset_rowPreservingOn` | yes | yes | yes, s <= non(M) | no | no | yes |
| 5 | yes, `tailRows` | yes | yes | yes | yes | no | no | yes |
| 7 | yes | no, `supplies_narrow_rowPreservingOn` | yes | yes | yes | no | no | yes |
| 8 | yes | no | yes | yes | no, `RowPreserving` | no | no | yes |
| 9 | yes, 5.4 | no, 5.1 | yes | no, 5.1 | yes | no | no | after repair |
| 11 | yes, s <= d | no | no | no | yes | no, by ~Hu | no | yes |
| 11P | yes | no | no | no | yes | no | yes | yes |
| 2B | no | yes | yes | claimed no, **is yes** | yes | claimed yes, **is no** | no | false |
| 6B | not determined here | yes | yes | claimed no, **is yes** | yes | claimed yes, **is no** | no | false |

Lemma X is consistent with the other rows: b = aleph1 or cov(M) > aleph1 in each of them, and Z is false in each.
*Data file.* In `values-Tr-2.yaml` withdraw the entries of cells 2B and 6B. The entries of cells 3, 7, 8, 11, 11P and those of cells 1, 5 (power S) now have two readers. Those of cell 9 have a new proof with one author. I changed no data file.
Proposition C is correct (the chain has length omega2, only its proper initial segments need lower bounds). So the plain rows follow for cells 1, 3, 5, 7, 8, 9, 11, 11P, and not for 2B, 6B.

## 7. Cost of formalisation, compared with Theorem A'

**Theorem T is shorter**, and gives 14 power rows (16 with section 5) and, by Proposition C and `PowerCollapse`, the plain rows. Theorem A' is still the only route to the Q rows and to t > aleph1 (G1, G2), since there 2^aleph1 = c.

| | Theorem T | Theorem A' |
|---|---|---|
| Guessing | none | diamond on S21 (`Forcing/TrivialAutomorphisms/Diamond.lean`, done), coding of names for (Phi, tower): missing |
| New posets | S* | T_lambda, a tower of length omega1 with sealing and ccc; ADF |
| Kept property | (E), one open requirement; model: `catchesRows_iterate_on` | towers stay unfilled in four kinds of steps |
| ZFC lemmas | none beyond what is below | Dow's 2.9 and 2.4, two cohering principles |
| Done | modules `TrivialAutomorphisms{Cubes,Trace,Induced,Tuples,Principle}`, usable for both | the same, and `Towers`, `Killing`; `Wip/TrivialAutomorphisms/Stage.lean` |
| Rows | the seven `realised_*_noTree_power` constructions, with two more iterands | new finite-support iterations |

*A trap in the order of Report 8, section 6.* Its step 5 quotes `mem_Jsigma_of_baireMeasurable`, `mem_Jcont_of_Jsigma_partition`, `Jcont_subset_Jca`. These are theorems about the universe. Claim 3 is needed inside the model W, a countable transitive model, where they do not apply (the notebook records the same obstacle for A'). The following replacement uses the finished modules.

**Claim 3, elementary proof (PROVED HERE).** Let N' be the collapse of M' with a, I, Phi_xi in M'. Suppose that for each b inside a, Cohen over N', Phi(b) is almost equal to a member of N'[b].
(1) *Countably many functions.* Let b be Cohen over N' and b' Cohen over N'[b]. Then b, b', b cap b', b cup b' are Cohen over N', so their images are given by four names Y_0, ..., Y_3 in N'. Some condition forces the relations "Phi of the intersection is the intersection, of the union the union" above some m.
By `exists_trace`, which allows four different names (here for the poset of finite functions and E = a), almost every j in Phi(a) is either decided by a finite part of b, or is in Y_0[b] iff h(j) is in b, for a partial function h in N'. If the set K of j of the first kind is infinite, then, since Phi^{-1} is available in M', b agrees almost everywhere on the infinite set Phi^{-1}(K) of N' with a set of N', which is false for a Cohen real. So Phi(b) =* h^{-1}[b]. There are countably many h in N'; call them h_n.
(2) *Diagonal argument.* Let a be the disjoint union of a_n, n < omega, each containing infinitely many I_k. Suppose no a_n is in triv. Build b_n inside a_n, finite conditions t_n on the rest, and countable models N_0 = N', N_{n+1} containing N_n, b_n and Phi(b_n). Let v = b_0 cup ... cup b_{n-1}. Ask whether for all u in [t_n], inside a_n, Cohen over N_n, and all r on the rest, Cohen over N_n[u] and in [t_n],
Phi(u) =* h_n^{-1}[v cup u cup r] cap Phi(a_n). If so, comparing two r shows that h_n^{-1}[r] cap Phi(a_n) is finite for all r, and comparing u with u symdiff d (for u Cohen over N_n[d]) gives Phi(d) =* h_n^{-1}[d] cap Phi(a_n) for all d inside a_n, up to a finite change of u. So a_n is in triv, a contradiction.
Hence there is a failure (u, r). Put b_n = u. If h_n^{-1}[rest] cap Phi(a_n) is finite, the failure does not depend on r. If it is infinite, each r Cohen over N_{n+1} fails, because N_{n+1} contains Phi(u). So require the rest to be Cohen over N_{n+1}, and let t_{n+1} meet the next dense sets of N_0, ..., N_{n+1}. The union b is Cohen over N', and Phi(b) =* h_n^{-1}[b] for no n, against (1). QED

**Order of lemmas for Theorem T**
1. `FinitelyMeeting` (the conclusion of `exists_meets`, without 2^n); derive properness, bounding, `RowPreserving`, Souslin trees from it; `FinitelyDecisive` implies it. The proofs exist and need only a weaker hypothesis.
2. S* as a poset on reals: `FinitelyMeeting`, the isomorphism condition, "the filter is {f : f inside x}".
3. `Escapes N A z`, Fact 1, and (E) as a property of a poset. Instances: `FinitelyMeeting`, sigma-linked, no new reals. Then the skeleton instance (big families) last.
4. (E) for countable-support iterations and for tails, after `ProperPreservation/{Step,Limit,Iterate,ClosedFamily}.lean`.
5. The local step in W: Claims 1 and 2 for a one-step poset followed by a poset with (E); Claim 3 by the proof above, with `exists_trace`.
6. The criterion for meagre hereditary families in W, only in the direction used: a meagre one has an interval partition as in 3.3.
7. 3.4 for Cohen forcing, with Phi and its inverse. Short.
8. Reflection: names for the reals of each stage, the club of 2.1, elementarity only for the three statements used ("h induces Phi on P(a)", "triv is meagre with partition I", "Phi is trivial"). Then `AutomorphismsInduced` in the last model and `Principle.lean`.
9. Rows: S* and Cohen forcing at two disjoint stationary sets, first cell 8 S and cell 5 S, then 1, 3, 7. Random forcing in 3.4, then 11 and 11P. Section 5 last.
Items 3, 4 and 7 are independent of 5 and 6 and can go in parallel. The main risk is item 8, since the iteration has to be cut at a stage and the tail treated as an iteration over W.

## 8. What was not checked
* The proofs of the library theorems, except those named as read. Nothing was built.
* The published sources for Miller, Laver and random forcing quoted from memory in Report 8. After section 5 none is used.
* Cell 5's and 7's values at limits, beyond the hypotheses of `csIter_splittingNumberEqAleph1In` and `catchesRows_iterate_on`, which I read.
* Sections 1, 2, 5 of Report 8 except items 9 and 11 of section 2.
PUBLISHED, read in part: Farah and Shelah, arXiv 1112.3571 (section 4.5, concluding remarks; 6.1 there notes that S*_I with |I_n| = n is the "infinitely equal" forcing, which agrees with Lemma X). No memory note was used.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
