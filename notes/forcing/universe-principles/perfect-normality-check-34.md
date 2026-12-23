# Second reading of `perfect-normality-24.md`, 6.12 (Theorem E) and 6.15

E = no uncountable Q-set; Hu = b > aleph1; WB = `BorelGuessesMissed` (Lean, definition read). I did not open Miller's paper; the direction of his Proposition 7 that is used is proved in the manuscript in one sentence, and I checked that proof.

**Result.** Both CORRECT. The rule `~WB, Hu => ~E` is entered in `values-perfect-normality.yaml`, `checked: true`.

## 1. Theorem E: CORRECT
* *The definition.* Not WB gives Borel sets A_c (c < omega1) such that each g: omega1 -> 2 has a real b with g(c) = 1 iff b is in A_c, for *all* c. So no countable error has to be removed. The A_c are different, since some g separates each two of them; so codes are automatically different, and "made different by adding different reals" is not needed.
* *Proposition 1.* The set of codes X has size aleph1, and each subset is cut out by a section of the universal analytic set. Only the analytic half is used.
* *Proposition 7.* For x in X n A take a witness y_x. As b > aleph1 = |X|, one z dominates all y_x modulo finite; its countably many finite modifications z_n bound each y_x everywhere. The projection A_n of the compact set of the (x,y) in C with y <= z_n is closed and is contained in A. So X n A is the union of the X n A_n. Right.
* So each subset of X is relatively F_sigma, which is the Lean `IsQSubset`. No use of N, T or of the size of c.

**A shorter route, for Lean (PROVED HERE, no second reader).** No universal Borel set is needed. Write each A_c as the projection of a closed subset of 2^omega x omega^omega, given by a tree t_c; the t_c are different points of a Cantor space, as the A_c are different. Fix b. For the c with b in A_c take y_c with (b,y_c) in [t_c], and z_n as above. The set F_n of the trees t for which some y <= z_n has (b,y) in [t] is closed: by Koenig it says that for each k some s of length k below z_n has (b|k,s) in t, a condition on finitely many bits of t. If t_c is in F_n, then b is in A_c. So {t_c : g(c) = 1} is the trace of the union of the F_n.
In Lean: `MeasurableSet.analyticSet`, a closed representation of analytic sets, the definition of b with countably many modifications, and the compactness of {y <= z}.

## 2. Consequences listed in 6.12
1. Right: WB, ~O => ~N is in Lean, so N, ~O, Hu => ~E. With WB => E (Lean), Hu gives WB iff E.
2. Right: `selective-coideal-mathias-tree` and `coideal-laver-tree` get ~E from the rule.
3. Right: `miller-sigma3-tree` gets ~Hu from the rule; this agrees with the text.
4, 5. Remarks on what is left; I found no error. "Proposition 1's set need not be a Q-set" for b = aleph1 is supported by the model of Theorem A.

## 3. Proposition 6.15: CORRECT
* *E fails if WB_2 fails.* For an F_sigma code c the relation "b in A_c" is F_sigma in (b,c), as "b is in K_(c,m)" is closed. So the codes form an uncountable set all of whose subsets are relatively F_sigma. Again nothing has to be removed: "up to countably many c" is superfluous.
* *WB_2 fails if E fails.* Take aleph1 points x_c of a Q-set (subsets of Q-sets are Q-sets) and A_c = {b : x_c is in the F_sigma set coded by b}.
* The same for Sigma^0_alpha, 1 <= alpha < omega1, with the usual codes. The summary after it is right, relative to Theorems A and E.

## 4. Test (values files of ``)
No contradiction with a rule or a model at levels checked and paper (1414 and 1444 models). Combinations of the exact properties: 64608 before, 62448 after. `~WB, Hu, E` and `N, ~O, Hu, E` are now excluded; the latter had 2160 combinations.

Clock (`date`, UTC, 23 December 2026): 06:17:27-06:21:23, shared with `property-B-check-34.md`; the writing came after.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
