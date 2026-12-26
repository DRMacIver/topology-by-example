# Lean plan: ladder uniformisation (UL) in the rows of normality.md, Theorem 11

Sources: normality.md section 7 (Lemma 10, Theorems 11a, 11, 12-14), with the repairs of normality-check-3.md (section 3, 4)
and normality-check-4.md (section 3).

## 1. Which class do the posets belong to; why UL is consistent with 2^aleph1 > c

* U_E = countable-support product over ALL families f of the current model of the posets Q_f (countable approximations of a
  uniformising function). It is totally proper, so it adds no reals. It has 2^aleph1 conditions, not hereditarily countable.
* One stage treats all 2^aleph1 colourings of that stage at once. So omega2 stages suffice even when 2^aleph1 = aleph3 > c = aleph2.
  No conflict with weak diamond: 2^aleph1 > 2^aleph0 forbids uniformisation on all limit ordinals, but only for sets outside the
  ideal of small sets; here E is co-stationary and small.
* The isomorphism condition (`IsPicIn`) FAILS for U_E at submodels of height d in E: f and h(f) may agree below d and differ at d.
  It holds at heights outside E. So the library iteration theorem (`AllPic`) does not apply. Theorem 11a: properness of all
  iterands, plus the isomorphism condition at heights outside E only, still gives the aleph2-c.c. and CH at the stages < omega2.
* Single-colouring iterands Q_f (hereditarily countable conditions, full `IsPicIn`) with bookkeeping do not serve: they need
  2^aleph1 = aleph2 at the end, and then the absence of uncountable Q-sets has no checked proof. So plain rows are obtained from
  power rows by the collapse of 2^aleph1 (`exists_withTree_of_power`, `exists_withoutTree_of_power`), never by forcing with a
  Souslin tree (that gives F, Theorem C).

## 2. One general theorem

Yes: "mix U_E into the iteration of any library row whose iterands satisfy `IsPicIn`". What must be kept by U_E is only what every
totally proper poset keeps (slaloms, lines of a partition, bounding, P-points, rows), and for T rows Souslin trees (Lemma 10 (iii)).

* A. Iteration (Theorem 11a): `IsPicOff V E x Q`; `exists_coord`, `succ_step`, `exists_master` for a frame of height outside E;
  frames with height outside E; aleph2-c.c.; CH at stages. Result `Tame spec` (proper, aleph2-c.c., CH at stages) and the
  lemmas of ProperIteration/{Stages,Continuum,Souslin} for `Tame`.
* B. The poset. A condition is a countable set p of triples (f,(x,k)), f : omega1 x omega -> omega; for each f the pairs (x,k)
  form a function on a countable ordinal a, equal to f(d,n) at h_d(n) for almost all n, for each d <= a in E. Order: reverse
  inclusion. Parts: extension; total properness (closure under a club of "tasks" replaces the inner submodel of Lemma 10 (ii));
  the isomorphism condition off E; uniform definability, names, `Supplies`; the generic function.
* C. The last model: E stays stationary (properness), a colouring is caught at a stage, the next U_E treats it; the collapse
  adds no omega1-sequences.
* D. Rows.

## 3. Rows (Theorem 11), iterand A alternated with U_E (T rows) or with U_E and the poset destroying Souslin trees (S rows)

| cell | A | T rows (power, plain) | S rows (power, plain) |
|---|---|---|---|
| 1 | Mathias + Cohen | UL, LC, ~F, ~Hp | UL, ~F |
| 2B | Mathias | same | UL, ~F |
| 3 | big families + Cohen | same | UL, ~F |
| 4 | big families | same | UL, ~F |
| 5 | Hechler | same | UL, ~F |
| 6B | Laver | same | UL, ~F |
| 7 | narrow sets | same | UL, ~F |
| 8 | Cohen | same | UL, ~F |
| 10 | Miller | same | UL, ~F |
| 11 | promises + wide trees | same | UL, ~F |
| 11P | wide trees | same | UL, ~F |
| 12 | promises | same | UL, LC (slalom property), ~F, ~Hp |
| 12P | Sacks | same | UL, LC (slalom property), ~F, ~Hp |

and CH with a Souslin tree (U_E alone). Cells 2, 6, 9 are not covered on paper. LC in T rows comes from the Souslin tree, in S rows
only from the slalom property.

Order: (1) S rows of 12P and 12, power and plain: four rows with UL and the slalom property; no preservation of trees needed.
(2) the other S rows: `Tame` versions of ProperModels/Reals. (3) Lemma 10 (iii) and all T rows. (4) CH with a tree.

## 4. Size and integration

A about 900 lines (two thirds are copies of library proofs with a weaker hypothesis), B 900, C 200, D 200 per group.
At integration the copies should REPLACE the library proofs: weaken `AllPic` itself to "all iterands proper, and for some E with
stationary complement and some parameter x, `IsPicOff` at all stages". The consumers use `AllPic` only through `.proper`,
`.aleph2CC`, `.isProper_stage` and `csIter_ch`, so the row theorems then accept U_E as a partner without change.

## 5. Status

A, B, C are finished, and the S rows (power and plain) of cells 12P, 12, 11P, 8, 4 (`Wip/LadderRows/Rows.lean`).
All other S rows (10, 6B, 2B, 5, 7, 1, 3, 11) are finished in `Wip/LadderRows2` (second notebook section). Open: T rows. In the mixed iteration A is
used at limit stages, U_E at the other even stages and the tree poset at odd stages; cells 1, 3, 11 have two iterands in A and need another
set of stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
