# Second reader's report on section 5 of axioms-check-10.md (cell 9), and on Lemma X

23 December 2026. Labels as in axioms-check-10.md ("Report 10"). "Report 8" is axioms-check-8.md.

## 0. Errors and verdicts first

* **Section 5 of Report 10 is CORRECT.** b = s = cov(M) = aleph1 holds in the model with S*, random and Miller forcing, and R for the S row. No published preservation theorem is used. The points in section 3 below are small additions to the text, not gaps.
* **Lemma X (4.1 of Report 10) is CORRECT**, and cells 2B and 6B of Report 8 are withdrawn. The error was mine: S* is not `FinitelyDecisive` and has neither the Laver nor the Sacks property when |I_n| grows.
* **How independent this is.** I am the author of the faulty proof for cell 9, not of section 5. I read the rest of Report 10 first, and the headings and a few statement lines of section 5 (the name "good", the hypothesis of (N*), the shape of a "state", the open requirement for "fair"). I had not seen the definition of "good", nor the Miller step, when I made the reconstruction in section 2. So the outline was known to me, and the main definitions and the hardest step were not.

## 1. Lemma X

(a) x_xi | I_n is equal to a given function on I_n for infinitely many n: if f misses infinitely many I_n, it can be extended on one of them, beyond any k, and still misses infinitely many. This holds for each of the aleph1 given reals, by density. I may be any partition of V[G_eta], since a condition has countable support and E1 is unbounded, so by density some later stage in E1 has first coordinate I. So the sets [s_n] cover X infinitely often. As |I_n| >= l_n was arbitrary, X has strong measure zero; with l_n = n it is null.
(b) If b > aleph1, a family F of aleph1 functions has one bound g, and x codes a function which is equal infinitely often to each member of F. So cov(M) > aleph1 (Bartoszynski's characterisation).
Agreed. In particular the argument for S* and non(N) in Report 8, 4a, is wrong at "By the Sacks property of S*", and Proposition N, though correct, applies to no iteration with S*.

## 2. Reconstruction before comparison

*Which relation.* S* catches every bounded function infinitely often, so t must be unbounded over M. Sums over finitely many assignments, whose number c(j) is not bounded in advance, must be small, so tails must be small relative to a function of M. "For all j" is too much: after a Miller real t is below some function of M[G] infinitely often. This leads to:
**t is strong over M** if for all w : omega -> omega and all sequences (nu_i) of measures on omega in M, and each c, there are infinitely many j with w(j) times the sum over i >= j of (i+1)^c nu_i({t(i)}) less than 1.
It gives cov(M) = aleph1 (nu_i the point mass at y(i)) and b = aleph1 (a fixed nu with full supports: the function j -> 1/(tail of nu from j) is not dominated by any w in M[G]).

*Sequences of sequences.* For nu^j, j < omega, in M, the average of nu^0_i, ..., nu^i_i and the factor i+1 give: for infinitely many j, w(j) times the tail of nu^j from j is small.

*R, random forcing, S\*, two steps, limits*: as in Report 10. For random forcing one bounds w by a function of M up to small probability and uses means. For S* one takes the union of the finitely many interpretations with w(j) = their number, and adds the new interval at such a j. A requirement "w(j) times the tail is < 1" is settled once w(j) is decided, and is then protected by making later increments small.

*Miller forcing, the hard step.* Let s be the first splitting node of the j-th condition and nu^k the interpretations above its successors k. Passing to a subsequence, nu^k_i({v}) converges to Y_i(v), with total mass at most 1. The mass which escapes to infinity is the danger.
Thin out once more, with numbers m_n in M, such that nu^{k_n}_i, i < n, is close to Y_i on [0, m_n) and has almost no mass on [m_{n+1}, infinity). So for i < n an excess at t(i) needs t(i) in [m_n, m_{n+1}), and each i spoils at most one n. As t is strong, for infinitely many j' all t(i), i >= j', are above m_{2j'+5} (use measures nu_i with nu_i({v}) = 2^{-v-1}).
Among the j' + 2 numbers n from j' + 1 to 2j' + 2 at most j' are spoiled by the i < j', and none by i >= j'. So infinitely many n are not spoiled. For these the sum over i < n is at most that of Y plus a small error, and the sum over i >= n is small for all large n. Keep these successors. The set of them is not in M, but the trees above them are.

*s.* The property of a set a: for each sequence in M of measures on n-element sets beyond n there are infinitely many n for which the sets not split by a have small measure. It is an open requirement, so it passes to limits as in Lemma 2 (vi) of Report 8. For random forcing use means and Markov's inequality.

## 3. Comparison, line by line

*5.1.* The relation (G) lets nu and eps depend on t|n. It implies "strong" (take nu_{s,i} = nu_i, eps(s) = 1/w(|s|), after the usual averaging for the weights). Existence: with t(i) > g(t|i) for almost all i, the sum in (G) is below eps(t|n) times the sum of 2^{-i-1}, i >= n. Correct. The two consequences are correct: for "y does not dominate t", t(n) <= y(n) would give the term 1/(y(n)+1) > eps(t|n).
*(T).* Correct with eps(s) = delta/c(|s|).
*R.* Correct.
*Random forcing.* The mean of nu_i on p_j is nu*_i for i < j. The bound for (G) at n: at most 2^{-code(t|n)} for eps < eps' and at most 2^{-code(t|n)} by Markov's inequality; both are at most 2^{-n}. By Borel and Cantelli almost surely only finitely many of the chosen n fail. Correct.
  *Addition:* the means need not have finite support or rational values; round them in M to such measures at distance less than eps'(s) 2^{-code(s)-i-3}, as in the reductions, and take half of the bound.
*S\*.* c(j) = 2 to the size of F cup J_j, and J_j is chosen in M for every j before j is chosen by t. So (T) applies. Correct. The new intervals are different at each step, so the final f misses infinitely many.
  *Addition:* a requirement (array, k) must be treated for each k, so that (G) holds for infinitely many n; "n as large as we like" provides it. The total for one requirement is at most eps/4 (at the start) + eps/4 (increments) + eps/4 (rounding).
*Miller forcing.* k(s) exists since for each of the finitely many i < n the numbers nu^{j,k}_i({s(i)}) converge. The array nu_{s,i} = nu^{j,k(s)}_i is in M, and this is where the dependence on t|n is used. The sum is at most delta (1/3 + 1/4 + 1/3) = 11/12 delta. As k(t|n) >= n, infinitely many successors are kept. **Correct**, and simpler than my argument by counting intervals; the two agree in what they claim.
  The trees above the kept nodes are members of M, with their sequences, so the next step can be made above each. Each branch of the final tree passes infinitely many of the chosen splitting nodes, with errors delta 2^{-n}. The part of the tree above a node chosen at step n is below a member of the n-th dense set in M, and these nodes form a front. So q is M-generic.
*5.3.* Two steps: q(0) <= p_j(0) gives J >= j, and the second application with j_0 = j gives q(1) below p_j(1). Limits: the new conditions are chosen for all j in M[G_{gamma_n}] before j is chosen by t. Correct. (N*) for P with no names gives what 5.1 needs.
*5.4.* A Cohen real is fair: a finite condition says nothing about sets beyond it, so the mean of the bad mass at n is 2^{1-n} (or less) for large n. Correct. For S*, Miller forcing and R, the conditions of M which settle a requirement are dense in M, by fairness over M for an interpretation. Correct.
  Random forcing: by Fatou's lemma the event "infinitely many n with bad mass < eps" has probability at least 1 - eps' for each eps' < eps, so probability 1. Correct. (Again round the means to finite supports.) A splits each infinite x of M[G] by the point masses. Correct.
  b, cov(M) and s are treated by separate choices of M and of the generic condition. This is enough, as each value is a statement about single reals of V[G].
*5.5.* d >= aleph2 by Miller reals added cofinally often, non(M) >= cov(N) = aleph2 by random reals; d > aleph1 gives ~Pa; b = aleph1 gives ~Z. T and S rows as in the other cells. Correct.

*Attack: Lemma X against 5.1.* By Lemma X every bounded function of V is met infinitely often by a new real. t is not bounded by a function of M, but every y of M[G] is eventually different from it. The generic condition depends on t and M, so no contradiction arises: for the family of all t in V no single y works, and b = aleph1 prevents a common bound. Consistent with Lemma X (b).
*Attack: cof(N).* non(N) > aleph1 here and s = cov(M) = b = aleph1. No inequality of Cichon's diagram is violated.

## 4. Consequence for the data file

`tr-cell9-power-tree` and `tr-cell9-power-souslin` now have two readers and are marked `checked: true` in `values-Tr-2.yaml`, with the source changed. The plain rows of cells 1, 3, 5, 7, 8, 9, 11, 11P are added by Proposition C of Report 8, which Report 10 found correct. The entries for cells 1, 3, 5, 7, 8 there repeat, by another proof, plain rows that are already in `values-Tr.yaml`; MF is claimed only in that file.

No library theorem was rebuilt and nothing was built. No memory note was used.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
