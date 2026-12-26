# Parcel menger-alpha, second note: Mp and Al in the unsettled rows

Continuation of menger-alpha.md (sections cited as "MA 2.7" and so on). Labels as in BRIEF.md. Times are UTC, from `date`.
Row counts from a copy of `tools/universe_rows.py undecided` run on the values files at level paper (2026-12-23 00:23):
Mp forced in 26 rows, both values seen in 1, only one value seen in 31 (30 F, 1 T), neither in 43. Al forced in 62, both seen in 3,
one value in 19 (7 T, 12 F), neither in 17.

## 1. Mp: what ZFC gives, from the literature

* Mp => r < d. PUBLISHED (read): Szewczak-Tsaban, arXiv 1603.03361, Theorems 2.7, 3.2, 3.3 (d <= r gives Menger sets with non-Menger product). Hence
  b, cov(M), cov(N) <= r < d. Since r < d gives r = u (Aubrey, PUBLISHED, not read), also u < d. A footnote there notes that r < d implies d regular.
* Mp => add(Menger) = d. PUBLISHED (read): Szewczak-Tsaban-Zdomskyy, arXiv 1903.03170, Theorem 2.14. Also b, g <= add(Menger) <= cf(d) (Zdomskyy,
  arXiv math/0412498; seen only in search excerpts, so PUBLISHED, not read).
* Mp => every Menger set of reals is Scheepers (1903.03170, Remark 2.4, read).
* ZFC (1603.03361 Theorem 2.7, read): if X inside [N]^infinity contains a kappa-unbounded set, kappa in {d, cf d}, then some d-concentrated Y has X x Y not Menger.
  So under Mp no Menger subset of [N]^infinity contains a d-unbounded set, and there is no d-Luzin set (Corollary 2.11 there). 1903.03170 Theorem 2.12 does the same for
  add(Menger)-unbounded sets.
* I found no source for "Mp implies g > aleph1 or u < g". Search (2026-12-23, terms "Menger productive" with "u < g", "groupwise density", "add(Menger)",
  "min{r,d}"): 1903.03170 Problems 4.3 and 4.4 ask whether u < g gives Mp and whether "d <= r or add(Menger) < d" is necessary for not Mp; Zdomskyy's Question 1.2
  in arXiv 1806.10385 is similar. So the implication is not known to me as a published result.
* A mistake I made and corrected (00:16): d-unbounded X gives Menger X u Fin (1603.03361 Corollary 2.4), but Theorem 2.7 there needs X itself Menger and inside
  [N]^infinity; X x Y is not closed in (X u Fin) x Y. No ZFC refutation of Mp results.

**Why rows remain open for Mp.** With c = aleph2, Mp fails in cells 1-8 except 4 (rules 'Hu, C2 => ~Mp', 'R, C2 => ~Mp'), and Mp fails whenever d = aleph1.
The rows do not fix c, so excluding Mp from a row with b > aleph1 or cov(M) > aleph1 needs "Mp => b = aleph1" (resp. cov(M) = aleph1) for every c.
Under Mp, b <= r < d, so b > aleph1 with Mp needs aleph1 < b <= r < d, hence c >= d >= aleph3. Search excerpts: the known models of u < g have c = aleph2;
Mildenberger (u < g with b large, Freiburg preprint, seen as excerpt only) gets aleph2 = b < g = u = c = aleph3 and says it is not known how to keep u small there.

## 1b. Blass's theorem and Todorcevic's question: what they say about the Mp rows

* PUBLISHED (read, as a statement in J. T. Moore, "What makes the continuum aleph2", Theorems 13.5, 13.7 and Question 13.6): u < g implies u = b < g = d = c
  (Blass, Laflamme), g <= b^+ always (Shelah), and Todorcevic asked whether u < g implies u = aleph1, equivalently c = aleph2. Moore lists it as open (Problem 14.12).
* Consequence for the rows. Every model of Mp known to me (Miller model, and the u < g models in cells 4 and 10 discussed in section 1c) proves Mp through u < g;
  1903.03170 Problem 4.3 asks whether u < g gives Mp. A model of Mp with b > aleph1 by such a method would be a model of u < g with u = b > aleph1, which answers Todorcevic's
  question negatively. Conversely a proof of "Mp => b = aleph1" would, together with a positive answer to Problem 4.3, answer it positively. Neither is a reduction of the
  row question to Todorcevic's question (Problem 4.3 is not known), but it shows that excluding or realising Mp in the rows with Hu true (16 of the 43 rows without values) touches
  that question. The rows with R true and Hu false (cov(M) > aleph1 = b) are in the same position: under Mp, cov(M) <= r = u < d, so cov(M) > aleph1 needs u >= aleph2 and c >= aleph3.
  Search: the terms "u < g" with "c > aleph2", "Todorcevic", "Menger productive" with "b > omega1" (2026-12-23 00:27-00:30) gave nothing beyond Moore's survey and
  arXiv 2503.17969 (b > omega1 is used there only for a product of a Hurewicz and a Menger set).

## 1c. Mp true in cell 4 (the big-family model) and in cell 10 with Souslin's hypothesis: what the Lean proof of MA* in the Miller model uses

Rows: cell 4 power and plain, T and S, with no uncountable Q-set (`realised_filterMiller*`, the countable-support iteration of the forcing with big families, Blass-Shelah style),
4 rows with no Mp value; cell 10 power S and plain S (Miller alternated with the tree poset R), 2 rows. In all of them MR and MG hold (values file), so MA\* would give Mp
(LEAN rule 'MR, MG, MB => Mp').
How `millerApproximationIn_miller` is proved (read in `Forcing/Miller/`: Approximation.lean, ApproximationStage.lean, Predict.lean, ApproxCone.lean, Cone.lean):
reflection gives a stage alpha closed under F; the Miller real at alpha gives one predictor d (Predict.lean, `exists_predictor`), which works for every real x that has, in the
stage model, finite families B(s) at the splitting nodes s and thresholds m(s) with "if the generic successor i of s exceeds m(s)(k), x agrees below k with a member of B(s)"
(a Laver-type lemma). This lemma is `stage_predictor`'s hypothesis `hsuccess`, and it is proved (Cone.lean `one_cone`, hypothesis `hw`) from a **bounded-width** property of the
tail: below each child of s some continuation, keeping the current fusion levels on finitely many coordinates, allows at most W values of x below i, with W fixed. In the Lean
proof W comes from counting protected splits of Miller trees (Width.lean), so it is specific to the Miller iteration.
* The tail matters. PROVED HERE, repaired after axioms-check-3.md section 8: the Laver-type lemma fails if the tail adds a Cohen real c over V[G_(alpha+1)]. Given B, m in the stage model, put
  e(s) = |s| + |B(s)|. The Miller real passes infinitely many splitting nodes s at which its next value exceeds m(s)(e(s)); let K be the closed set of the y which agree below e(s) with a member of B(s) at all
  these s. K is nowhere dense, since a string u with |u| <= |s| has at least 2^|B(s)| > |B(s)| extensions of length e(s). K is in V[r], so c is not in K. This concerns the lemma only: MA\* itself is not
  refuted, and **the conclusion drawn here, that a bounded-width property of the tail is needed, was too pessimistic: see menger-alpha-3.md, Theorems A and B.**
* Big-family forcing. Two ingredients hold. (i) PROVED HERE: bigness is partition regular: if Z = Z_1 u Z_2 and neither is big, witnessed by colourings chi_1, chi_2 and bounds N_1, N_2,
  then the product colouring and max(N_1, N_2) show that Z is not big. So finitely many colours on the steps above a node can be made constant on a big subfamily. (ii) LEAN (docstring
  of `Forcing/FilterMiller/Decide.lean`, statement not yet checked against the declaration): pure decision for two properties that are together dense, and diagonal lower bounds of
  decreasing sequences with one stem (the latter is `exists_diagonal` in `FilterMiller/Windows.lean`; statements checked by the referee). Missing: the bounded-width property for the countable-support iteration of big-family forcing (a counting argument like Width.lean,
  with infinite fronts), and the predictor at a big-family coordinate (dense that the generic passes a step whose minimum exceeds a ground threshold: true, as big families have members
  beyond every bound).
* Miller alternated with R. Missing: the bounded-width property for R. Its docstrings give total properness and fusion over countable elementary submodels, not fronts that can be counted,
  so the Width.lean argument does not transfer as it stands.
**Stops at** the bounded-width (fusion with finite decision) lemma for the tails. Superseded: Mp holds in these six rows by menger-alpha-3.md.

## 1d. Finite-support iterations do not give Mp

**Lemma A.** PROVED HERE (the idea is the footnote to Lemma 2.17 of 1903.03170, read). Let V' extend V, let X be a set of reals of V, and suppose that every continuous
f : X -> omega^omega of V' is coded in a model W with X subset W subset V' over which V' has an unbounded real. Then X is Menger in V'. Proof: f[X] lies in W, so it is not
dominating; by Hurewicz's characterisation (a set of reals is Menger iff no continuous image in omega^omega is dominating) X is Menger.
**Lemma B.** PROVED HERE. Let P be an iteration of length lambda, cf(lambda) > omega, such that every real of the extension appears at a stage below lambda and every intermediate model
V_xi has a real unbounded over it in the final model. Then add(Menger) <= cf(lambda). Proof: for xi < lambda, R_xi = [N]^infinity cap V_xi is Menger in V_lambda by Lemma A applied to the
tail (each continuous map is coded at some stage eta >= xi, and V_lambda has a real unbounded over V_eta). [N]^infinity is the union of the R_xi for xi in a cofinal set of size cf(lambda),
and it is not Menger (it is dominating).
**Theorem C.** PROVED HERE. A finite-support iteration of ccc posets of length lambda with cf(lambda) > omega, whose iterands are non-trivial (atomless) at cofinally many stages, does not force Mp. [2R, axioms-check-3.md section 7; the condition on the
iterands was missing: a trivial iteration over the Miller model forces Mp.] Proof: Cohen reals are added at the limit stages
of countable cofinality, cofinally often, so every V_xi has a Cohen, hence unbounded, real over it, and every real appears at a stage below lambda (ccc and cf(lambda) > omega);
fewer than cf(lambda) meagre sets are coded at one stage and are avoided by a later Cohen real, so cov(M) >= cf(lambda). If Mp held, then cov(M) <= r < d (1603.03361, section 1)
and d = add(Menger) (1903.03170 Theorem 2.14), so cf(lambda) <= cov(M) < d = add(Menger) <= cf(lambda) by Lemma B: contradiction.
* The same argument applies to any iteration in which the reals are an increasing union of length of cofinality kappa with unbounded reals over every stage and cov(M) >= kappa.
* Consequence for question 1: a model of Mp in a row with cov(M) > aleph1 or b > aleph1 (c >= aleph3 is needed there, section 1) cannot be a finite-support ccc iteration, and a
  countable-support iteration of length omega2 gives c <= aleph2. This rules out the two standard methods; it does not exclude the rows. Status: needs a second reader.

## 2. Models which vary one property with the thirteen fixed (question 4)

* **Mp varies in cell 10, plain T** (the row with E true, O false, that is, with a Souslin tree). Model 13 (Miller model): Mp true (LEAN, `menger_product_of_miller`).
  Blass-Shelah model with nu = aleph1, delta = aleph2 (MA 6.6, 3.2; 1903.03170 Theorem 2.16 and Lemma 2.17, read): Mp false. This is already the one row where the
  values files show both values of Mp (variant `blass_shelah_aleph1`, checked). Both have c = 2^aleph1 = aleph2 and s = b = cov(M) = non(M) = aleph1 < d = aleph2.
  The variant could also carry Z false (b = aleph1 gives an uncountable strong measure zero set: Rothberger; PUBLISHED, not read), but the rules already give it.
* **Al varies in cell 5, power T and plain T.** Hechler model and its plain variant: Al true (MA 6.1, [2R]). Hechler and random alternated with finite supports
  (MA 6.2): Al false; s = aleph1 there rests on Judah-Shelah (PUBLISHED, not read) or Bartoszynski arXiv math/9905115 (read by the referee only). `checked: false`.
* **Al varies in cell 6B, plain T.** Model 11 (Laver model): Al true (LEAN `twoOne_of_laver`). Model 11 plus aleph2 random reals (MA 6.4 as repaired after the third
  report): Al false; Borel's conjecture there rests on Judah-Shelah-Woodin (PUBLISHED, not read). `checked: false`.

## 3. Log

* 00:14:57-00:18:18, question 1, proof side ("Mp => b = aleph1"): reduced to finding, from b > aleph1 and r < d, a Menger subset of [N]^infinity which contains a
  d-unbounded set. **Stops at:** a d-unbounded set can be chosen non-dominating, but the Menger property needs all continuous images non-dominating; no mechanism uses b > aleph1.
* 00:21-00:24: rows recomputed (above).
* 00:27:06-00:30, question 1, literature (both sides): Blass's theorem and Todorcevic's question (1b).
* 00:28:21-00:33, question 2, proof side (Mp true in cells 4 and 10 S): read the Lean proof of MA\* in the Miller model; Cohen-tail counterexample to the lemma for arbitrary tails;
  partition regularity of bigness (1c). Stops at the bounded-width lemma.
* 00:33:43-00:36, question 1, model side, different in kind (which forcing constructions could give Mp with c >= aleph3): read Theorem 2.16 and
  Lemma 2.17 of 1903.03170; Theorem C (1d): no finite-support ccc iteration of uncountable cofinality forces Mp. Stops at: no construction of other kinds (template or
  matrix iterations without cofinal Cohen reals, or countable-support iterations of length > omega2) known to me that keeps cov(M) and r below d with c >= aleph3. 00:24-00:26: third referee report worked into menger-alpha.md and values-menger-alpha.yaml.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
