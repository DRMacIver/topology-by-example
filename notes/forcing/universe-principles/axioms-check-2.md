# Second referee report on `axioms.md`

Proofs were reconstructed on paper. Lean statements were read, not compiled; nothing was built, linted or tested. "Read" means read in the paper itself.
Verdicts: CORRECT, REPAIR (correct after the repair given here), GAP, FALSE. A value counts as *realised* if it holds in a model in Lean or in a forcing over one;
"paper" means that the value itself has only a paper proof. Everything marked NEW below was found for this report and has had no independent check.

## 1. Errors first

1. **9.2, "Model 8 with an (omega2,omega2)-gap": GAP, and one step is false as written.** The poset adding (f_g, h_g) between all earlier pairs is called sigma-centred. At a stage g of cofinality omega1 the
   earlier pairs form an (omega1,omega1)-pregap. If that pregap is a Hausdorff gap, no forcing that preserves omega1 fills it, so the poset is not even ccc. Nothing in the text excludes this: the Model 8 posets used in
   between are arbitrary ccc posets. Even without a Hausdorff gap, two conditions with one stem can be incompatible, since max f <= min h may fail at finitely many places beyond the stem.
   Missing lemma: *in the stage model at g the filling poset is ccc*. Literature reports, which I did not read in the originals, attribute MA with (c,c)-gaps to Kunen, so a construction of this kind should exist, but it is not the one written.
   The row value it was meant to give (OCA(aleph1) true, OCA false, NSV false, with MA(aleph1)) is realised anyway by 3.3.
2. **4.6, no uncountable Q-set: REPAIR of the definition of Y.** "The generic branch takes the first successor *at a fixed node*" does not work, because the branch need not pass that node. Put x_v into Y iff the branch, at its own
   node of level e(v), goes to the first successor. Then: some node s decides the code of the F_sigma set; take v with e(v) above the level of s, and a node t >= s of level e(v). t decides whether x_v is in the set and does not decide the successor.
3. **9.1, TC: the list of unknown rows is incomplete.** With b = aleph1 the rules give F only when cov(N) = c. The list omits cell 7 plain S, Q T, Q S; cell 9 Q T, Q S; cell 11P plain S, Q T, Q S. No value is proved for them in the text. (Cell 9 plain S is F: random reals.)
4. **Out of date.** 4.5 (all of L1-L10 are now in Lean), the "?" for Tr where Model 8a gives a value, the status LEAD in 3.3, 4.6, 9.1 and 9.2, and the row "Section 4 model" of 9.2. See section 5.
5. **The label GUESS on OCA(aleph1) => b > aleph1 can go: it is a theorem.** Proof in section 3. All entries F* of the table become F.
6. **11 and 11a, OCA(aleph1) = "?": the value is F** (section 4, NEW). It settles both models, and the hypothesis of section 4 settles 22 of the 36 cell rows with b > aleph1, without quoting Moore or the refutation of Tr.
7. **9.1, NSV: omissions, not errors.** T is also realised, by the proof already given (Knaster forcing over CH, with 2.6 for a final tree), in cell 1 plain T, cell 3 plain T and Q T, and cell 7 Q T; NSVs is F there. For cell 8 Q T use the
   paper version of the model (sigma-centred posets): the Lean version iterates a wider class of posets, for which Knaster has not been shown.
8. **The commission describes cell 2B as using random reals and Moore's theorem.** The manuscript uses these for cell 6 (power S, plain S) and the Laver property for cell 2B. Both were checked.

I found no wrong T or F in the table of section 1.

## 2. Verdicts

| Item | Verdict |
|---|---|
| 2.4 a*(Z,x) < omega1; NSVs => d_cl(omega1) <= c; d_cl >= aleph2 | CORRECT |
| 2.4 coordinate swap, d_cl > c when 2^aleph1 > c | CORRECT; details in 2.1 below |
| 3.3 V^P over PFA: OCA(aleph1), MA(aleph1), c = 2^aleph1 = aleph2, not NSV, not Tr, not OCA | CORRECT; status is realised (paper), not LEAD |
| 9.3 Lemma A (sigma-closed) and Lemma B (sigma-centred) | CORRECT |
| 9.3 one Laver step keeps the tower | CORRECT given the quoted factorisation (not read) |
| 9.3 CS limits | not claimed; the stated obstruction is real |
| 2.1 Knaster forcing keeps NSV towers | CORRECT |
| 2.8 CH => not OCA(aleph1) | CORRECT; can be made entirely Lean, see 2.3 |
| 2.8 OCA(aleph1) => b > aleph1 | PROVED in section 3 |
| 3.2 CS iterations over CH with the Laver property refute Tr | CORRECT, and its use in the rows is CORRECT; see 2.4 |
| 9.1 OCA false, cell 6 power S and plain S (Moore Thm 2) | CORRECT; strengthened to OCA(aleph1) in section 4 |
| 9.1 OCA false, cells 2B and 6B, non-Q rows | CORRECT; strengthened likewise |
| 9.1 NSVs in cell 6 (plain S, power S, plain T) | CORRECT |
| 9.1 other OCA, NSV, NSVs and Tr entries | CORRECT with items 3 and 7 |
| 9.1 TC | REPAIR (item 3) |
| 9.2 Model 12, 3.3, Model 6, section 4 model | CORRECT; statuses change |
| 9.2 Model 8 with a gap | GAP (item 1) |
| 4.6 T stays Souslin; OCA, t = c = aleph2 with T | CORRECT |
| 4.6 forcing with T; pair of trees; coherent tree | CORRECT after item 2 |
| 5 rules | CORRECT |
| 9.4, 9.5, 9.6 | attempts only; I found no false statement in them |

### 2.1 The swap argument (2.4)
* (g, G) is generic for the ground forcing followed by P. The transposition of the two values at the single point (i, delta) is an automorphism of Add(omega1, I) that lies in V0, because both values are ordinals.
* After passing to its dense set, coded on an ordinal, P lies in V0[g|J]. So P and the name of d are not moved, V0[g'] = V0[g], and G is generic over it.
* A condition (q, p) in N cap (g*G) has q countable and q in N, so q is a subset of N and dom(q) on coordinate i lies below delta. It is therefore still in the new filter.
* The name of the club is reinterpreted; the two kinds of condition in step 6 give g'_i <= d on C' and delta in C'. The contradiction is at delta.
* Step 1 needs |I| >= aleph3 regular and preserved. The dense set of size aleph2 gives this. For 11a, 13a, B1 the dense set exists because each stage satisfies CH and has a dense set of size aleph1.

### 2.2 Lemma A and preservation
* In Lemma A let D be the closure of {alpha_v}. The limits of the alpha_u with u < w are forced into the club by p_w. A triple (x,a] in a_v misses the forced points alpha_u (u < v) and their limits,
  since a_v is forced to be a condition for the new club, and misses all later points since they exceed a. So a_v is in P(A,D). Incompatibility is absolute and the a_v are distinct. Both alpha_u and a_v are ground objects, as each is decided.
* Knaster: (Knaster) x (ccc) is ccc; the set P(A,C') is the same in the extension; and C' inside C makes P(A,C) a suborder with the same compatibility.
* NSVs in cell 6: a countable separating family for P(A,C') separates the suborder P(A,C). The ground models are Model 6 for the S rows and 6b for plain T. `randomPoset_martinProfile` needs only MA(aleph1) of the
  ground, so it applies to Model 6. `randomPoset_not_existsQSetIn` gives no Q-set over 6b. Random forcing is Knaster, so the Souslin tree of 6b survives.

### 2.3 CH => not OCA(aleph1)
Correct: under CH, OCA(aleph1) is OCA for all sets of reals. The published step b = aleph2 is not needed. OCA gives Tr (`trivial_autohomeo_of_oca`) and CH refutes Tr (`RemainderNontrivialUnderCH`). Both are in Lean.
Section 3 and section 4(a) give two further proofs.

### 2.4 The Laver property and Tr
Shelah-Steprans 2015, Lemma 4.1 and Corollary 4.2 (read with proof): if f(n)/(g(n) k^{g(n)}) tends to infinity for every k, and aleph1 slaloms of width g catch every member of the product of the f(n)!, then there is a nontrivial automorphism.
There is no hypothesis on d or on 2^aleph1. Their section 5 asserts d_{f!,g} = aleph1 for the Laver model. In general: take g(n) = n+1 and f(n) = (n+1)^{2n+2}; a function in the product of the f(n)! is bounded by a ground
function, so it lies in a ground slalom of width g; CH gives aleph1 of these.

| Rows | Construction | Check |
|---|---|---|
| 11, 11a, 6B plain S, power S | Laver, alternating with R | `hasLaverProperty_laver`, `hasLaverProperty_orderPoset`, `allLaver_alternate`, `AllLaver.localizes` (Lean). Holds |
| 13, 13a, 10 plain S, power S | Miller, with R | `hasLaverProperty_miller`. Holds |
| 2B, four non-Q rows | Mathias, with R | `hasLaverProperty_mathias`. Holds |
| 12, six rows | partition posets, one poset for all partitions, coding, R, trees | the Sacks property implies the Laver property; `codePoset_slalom` for the coding. For the partition posets I relied on the statement in `universe-combinations.md`. Holds |
| 12P, six rows | Sacks with R; the same coding | Holds. The power T and plain T witness must be B1, B and not the short partition iteration |
| plain rows obtained by collapse | adds no omega1-sequences | the slaloms still catch all reals. Holds |
| 4, four non-Q rows | aleph1-generated P-point | Baumgartner's theorem is quoted in the survey 2201.11618; original not read |

**Further rows where Tr fails (NEW): cells 2B, 4 and 9, Q T and Q S.**
* *Cells 4 and 9.* All iterands satisfy `LocalizesIn (widths M) (Bound M)`: `poset_localizes` for the creature poset, `FiniteNorm/Localize.lean` for the good families, the Laver property for Miller, and trees add no reals. With
  P(j) = 2^{k_j} take f(j) = 2^{P(j)} and g(j) = `Num.s' j` = 2^{k_j/4}. Then f(j)! is at most an exponential tower of fixed height over P(j), g is a permitted width, and f/(g k^g) tends to infinity. CH in M gives aleph1 slaloms.
* *Cell 2B.* `capturesTower` gives, over the stage V' = M[G_{xi+1}], slaloms of a width c from M for functions bounded by the next element of the generic set T. By density T has infinitely many elements k whose successor in T exceeds any given
  function of M at k. Restrict to such a set of k, which lies in V', choose f(k) = 2^{2^{c(k)}} (or larger) with f(k)! below the successor, and reindex. V' satisfies CH.

### 2.5 3.3 step by step
Lemmas 2.1, 2.2, 2.4 and Theorem 2.1 of math/9308214 were read and say what is claimed. Points that needed checking:
* Lemma 2.1 puts no condition on f' other than almost containing the chain, so a total bijection f' is allowed.
* Lemma 2.4 concerns limit points eta with f_eta generic. Choosing f_{v+1} in D_v at successors does not interfere.
* Densely many conditions of P(F) almost contain a given f_v: change f_v on finitely many whole intervals to agree with g.
* The members f_v are ground elements, as Col is countably closed. So aleph1 dense sets of Col * P(F) decide the whole chain and f'.
* A maximal antichain of P(F) reflects at a club of eta. At a correct guess it stays predense by Lemma 2.4, so it is countable.
The transfer uses only that H(omega2) is unchanged; clubs of omega1 are in it. OCA fails by the Lean theorem OCA => Tr.

### 2.6 4.6
* T adds no countable sequences. So in V[G_a][T] the list (W_v) is still complete, the sets E and Bad are the same, and the proof of 4.4, which uses only how Y was chosen, shows that the poset is still ccc. "X^a is still not sigma-K1" is not needed.
* For a pair S, T with ccc product use S x T in the same way: T is Souslin in V[S], so S x T adds no countable sequences.
* OCA after the last forcing: Farah, Lemma 1 (proof read) uses only ccc and no new reals. t = aleph1: Farah, Lemma 2, applies because t > aleph1 before forcing lets any Souslin tree be embedded in P(N)/fin with incomparable nodes almost disjoint.
* Coherent tree: all posets Q of size aleph1 with Q x S ccc are treated, and the posets of 4.4 belong to this class, so the argument of `CoherentTree/Models.lean` still gives Souslin's hypothesis after S.

## 3. OCA(aleph1) => b > aleph1: PROVED
This finishes 9.6. The theorem is Todorcevic's (Partition Problems, 8.5, not read). A. Rinot's blog post "Open coloring and the cardinal invariant b" (seen through a page summary) reports a proof that applies the axiom only to a set of size aleph1.

*Proof.* Suppose b = aleph1. Choose nondecreasing f_a in Baire space (a < omega1), strictly <*-increasing, with {f_a} unbounded. **Every uncountable subfamily is cofinal, hence unbounded.** Let {f,g} be in K0 iff f(n) < g(n) and g(m) < f(m) for some n, m. K0 is open and symmetric.

*A countable cover by K1-homogeneous sets.* Some piece Y is uncountable, and its members are pointwise comparable. By the <*-order, f_a <= f_b pointwise for a < b in Y. So at each coordinate the values are nondecreasing along omega1, hence eventually constant, hence bounded. So Y is bounded, a contradiction.

*An uncountable K0-homogeneous H.*
1. Let D be a countable dense subset of H. Take eta above all indices of D and put g = f_eta. So d <=* g for every d in D.
2. For h in H with index above eta, g <=* h. Hence there are n, a sequence t of length n, and an uncountable H1 inside H, all with index above eta, such that h|n = t and g(k) <= h(k) for all k >= n and h in H1.
3. H1 is unbounded, so its tree is not finitely branching above t. There is s extending t, of length m >= n, such that {h(m) : h in H1, s inside h} is infinite.
4. s is an initial segment of a member of H, so by density some d in D extends s. Let l > m with d(k) <= g(k) for all k >= l.
5. Choose h in H1 extending s with h(m) >= d(l). Then d <= h pointwise:
   - for k < m both are s(k);
   - for m <= k <= l, h(k) >= h(m) >= d(l) >= d(k);
   - for k >= l, h(k) >= g(k) >= d(k).
6. d and h have different indices, so they are different and pointwise comparable. This contradicts homogeneity. QED

*Where the attempt in 9.6 stopped.* It looked for xi in N whose first values lie below those of f_eta. The proof goes the other way: fix d first, with an unknown point l of agreement, then choose h large at m; monotonicity covers the interval from m to l.

**Consequences.** Rule OCA(aleph1) => Hu. OCA(aleph1) is F in all 60 rows of Cb1, so in models 3, 5b, 9-9c, 13, 13a, A, A1, B, B1. A second proof of CH => not OCA(aleph1).

## 4. A second refuting hypothesis (NEW)
**(MF)** There is an injection e from an uncountable set of reals to the reals with no uncountable monotone restriction.

**(a) MF => not OCA(aleph1).** Let X be a subset of size aleph1 of the graph of e, in the square of Cantor space with lexicographic order. Colour {(x,y),(x',y')} open iff the pair is increasing. This is open because x =/= x' and y =/= y'. The other pairs are decreasing. Either alternative gives an uncountable monotone set. QED

**(b) A Sierpinski set gives MF; so does CH.** Take an uncountable X in the plane that meets every null set in a countable set, thinned so that no two points share a coordinate (lines are null). A monotone set H has at most 2^{n+1} pairs (x|n, y|n), so its closure has measure at most 2^{n+1}/4^n for each n, that is 0.

**(c) MF for a fixed e is kept by**
* Knaster forcing: if p_v forces x_v into the monotone set, uncountably many p_v are pairwise compatible, and those x_v are pairwise monotone already in the ground;
* any forcing that keeps omega1 and adds no reals: the closure of a monotone subset of the graph is a closed set coded in the ground, and its trace on the graph is monotone;
* finite-support iterations of ccc posets each keeping it. At a limit take conditions p_v that force x_v into the set, with supports forming a Delta-system whose root lies below b. In the extension at b uncountably many p_v|b are in the filter. Their tails have disjoint supports, so they are compatible, and the x_v are monotone at stage b.

**(d) CH in V, and V[G] has the same omega1 and the Laver property over V => not OCA(aleph1) in V[G].**
Let X in V be as in (b), for the null sets of V. Let H in V[G] be a monotone subset of X. The map n -> H_n = {(x|2n, y|2n) : (x,y) in H} is bounded by a function of V, so there are in V sets S(n) of at most 2^n candidates with H_n in S(n). Discard the candidates that are not monotone. Then H lies in the closed set
{z : z|2n is in the union of S(n) for all n}, which is in V and has measure at most 2^n 2^{2n+1} / 4^{2n} for each n, so 0. Hence H lies in a countable set. QED
Only functions with an elementary bound are used, and it is enough to capture infinitely many n, with width c(n) and level L_n such that c(n)/2^{L_n} tends to 0.

**Rows of Cb2 where OCA(aleph1), and so OCA, is false. Realised (paper).**

| Rows | Reason |
|---|---|
| 1 power T, plain T (sigma-centred iteration, then a tree), Q T, Q S | (c) over CH |
| 5 power T, plain T, Q T, Q S | (c) over CH |
| 6 power T, plain T, power S, plain S | (b): the extension has a Sierpinski set, `randomPoset_existsSierpinskiSetIn` (Lean) |
| 6B power T, plain T, power S, plain S; 2B power T, plain T, power S, plain S | (d) |
| 2B Q T, Q S | (d) over the stage V' of 2.4, with `capturesTower`: code H at level L_k for infinitely many k in T, where c(k) <= 2^{L_k/2} and the codes lie below the next element of T |

These are 22 of the 36 rows. For full OCA this adds cells 1 Q S, 2B Q T, 2B Q S and 5 Q S to the manuscript's list.

**G2: OCA(aleph1) false is realised (paper).** Over L take a filling function f and an e as in (b). Iterate with finite supports, in omega2 steps, all ccc posets of size aleph1 that keep f filling and keep MF for e. Sigma-centred posets and Souslin trees qualify, by the mixed iteration for f and by (c) for e, and limits keep both. So t > aleph1, there
is no Souslin tree, f refutes MA(aleph1), and e refutes OCA(aleph1). This is a variant of the mixed iteration; it says nothing about the model now in Lean.

**Not settled for the value F**: 1 power S, 1 plain S; 5 power S, 5 plain S; cell 2; 6 Q T, Q S; 6B Q T, Q S.
What I tried:
* *1 and 5 power S (countable supports with Cohen, Mathias or Hechler steps).* Every single step keeps MF. For a sigma-centred step there are even countably many closed monotone sets of the ground which cover the ground points of a new one: one for each centred piece, as a limit along it. At a limit of cofinality omega, a point x outside the current
  approximation is excluded only by a level j(x), and the fusion fixes one level at each step for uncountably many x at once. It handles countably many x. Next: adapt the preservation of late splitting sets, which `universe-combinations.md` proves for 5 power S and which also treats all late members at once.
* *5 plain S and 1 plain S.* The posets that divide a tree into antichains are not Knaster. Countable traces give a closed ground set around the new one, but that set need not be monotone.
* *6B Q.* The preserved point is random over N[G] for one point for each N. That gives only that monotone sets are nonstationary in the enumeration, and an uncountable nonstationary homogeneous set is not excluded.

## 5. What Model 8a and the stated criterion upgrade

`exists_ctm_oca_ma_aleph1` (`Forcing/OCAZFC/Model.lean`) states OCA, MA(aleph1), c = aleph2, 2^aleph1 = c, and no NSV tower, for a forcing extension of a model of V = L. `ocaIndependentOfZFC` is in `Axioms/Independence/OCAFull.lean`;
`oca_consistent_and_trivial_autohomeo` in `OpenProblems/Resolved/RemainderTrivialUnderOCA.lean` gives OCA => Tr and the consistency of OCA.

| Entry | Old | New |
|---|---|---|
| Section 4 theorem; 9.2 "Section 4 model" (G3: OCA T, OCA(aleph1) T, NSV F, NSVs F, t = c, c = aleph2) | LEAD | REALISED-LEAN, without a large cardinal |
| Tr = T in G3 | Model 12 | also Model 8a: OCA in the model and OCA => Tr are both Lean; there is no internal sentence for Tr in the model |
| Table row for 8a | absent | Tr T; diamond, DS F; t = c T; c = aleph2 T; OCA, OCA(aleph1) T; PFA F (square in L, published, not read); NSV, NSVs F; TC F |
| 4.6 before the last tree (G1: OCA, OCA(aleph1), Tr T; NSV F) | LEAD | REALISED (paper): a forcing over L. Lean needs the tree-preservation clause for the good pairs |
| 4.6, cell 1 plain T and plain S (OCA, OCA(aleph1), Tr T) | LEAD | REALISED (paper), as above |
| 9.1 G1, OCA(aleph1) T | LEAD | REALISED (paper), by the same model |
| 3.3, V^P (G3: OCA(aleph1) T, OCA F, NSV F, Tr F) | LEAD | REALISED (paper): a forcing over Model 12, which is in Lean. Model 8a does not replace Model 12 here, because the distributivity of P uses PFA |
| 9.2 Model 8 with a gap | LEAD | GAP |
| "?" for OCA and Tr in Model 8 | ? | unchanged: the Lean statement of Model 8 does not decide them |

After this both values are realised in: G1 for OCA, OCA(aleph1) and NSV; G3 for OCA, OCA(aleph1), NSV, NSVs and Tr; cell 1 plain T for OCA and OCA(aleph1).

## 6. What to formalise first
1. **OCA(aleph1) => b > aleph1** (section 3). One page, no forcing. It settles 60 rows and every entry F* of the table.
2. **MF => not OCA(aleph1), and Sierpinski set => MF** (section 4 a, b). It settles the four non-Q rows of cell 6 and all random models, using `randomPoset_existsSierpinskiSetIn`.
3. **(d) for `Localizes`.** The pattern is `Localizes.exists_nowhereDense` (`ProperPreservation/Category.lean`), and `AllLaver.localizes` supplies the hypothesis. It settles 11, 11a and the non-Q rows of 2B and 6B; with `CapturesAlong` also the Q rows of 2B.
4. **Shelah-Steprans Corollary 4.2** (combinatorics, no forcing). With `Localizes` it gives not Tr in about 30 rows at once.
5. **The swap argument**: NSVs => d_cl(omega1) <= c is short; d_cl > c needs the ground forcing Add(omega1, kappa).
6. **OCA with a Souslin tree** (4.6), reusing `OCAZFC/Iteration.lean`: add "T forces the poset to be ccc" to the definition of a good pair.
7. (c) for finite-support iterations, then 3.3.

## 7. Citations
| Source | Status | Supports the use? |
|---|---|---|
| Shelah-Steprans 2015: Lemma 4.1, Cor. 4.2, 4.3, section 5 | read, proof of 4.1 read | Yes |
| Shelah-Steprans math/9308214: 2.1, 2.2, 2.4, Theorem 2.1 | read with proofs | Yes |
| Moore 2021: Theorem 2 with proof; Theorem 3 with Lemmas 1-4 | read | Yes. Theorem 2 needs OCA in the ground and a ccc poset adding a real and no dominating real. Random forcing over Model 12 qualifies |
| Farah, OCA and towers: Lemmas 1, 2, 4 and Claim | read with proofs | Yes |
| Rinot, blog post on open colouring and b | page summary only | agrees with section 3 |
| Todorcevic, Partition Problems; Baumgartner; Kunen on gaps; the factorisation of Laver forcing; Zapletal | not read | sections 3 and 4 avoid the first; the others are used as stated above |

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
