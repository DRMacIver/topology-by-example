# Tr in the rows with one value or none (axioms-9)

Commission: list the rows in which Tr (all automorphisms of P(omega)/fin trivial) still has one value or none on paper,
group them by the question they depend on, take the largest group that Theorem T' (axioms-8.md 3) might reach, then cell 4
power and plain. Rows of cells 2 and 6 not known to be realised are left alone.

Labels: PROVED HERE (an argument written here, one author, no second reader), PUBLISHED (read / not read), LIBRARY
(a Lean declaration whose statement I read; nothing rebuilt), LEAD or GUESS.

## 0. Errors and results first

* **Tool error (not mine to fix).** `uv run python tools/universe_rows.py undecided --level paper` cannot be run on the
  work/ copies: (a) the variant id `cohen-over-sigma-centred` occurs in both `values-compactness.yaml` and
  `values-convergence-models.yaml` (the tool stops with "two models are called ..."); (b) a `recorded` entry names the
  model `realised_cohen_noTree`, which no profile defines. I renamed the duplicate and dropped the unknown name in a
  scratch copy only. The tracked copies in notes/ run, and give the older counts: Tr forced 2, both 29, one 58, neither 12.
* **Counts with work/ files and the eight entries of axioms-8.md:** of 101 rows, Tr is forced in 2, has both values in 40,
  one value in 47, none in 12.
* **Settled here (PROVED HERE, relative to the library and Theorem T'):** Tr holds in **cell 11, Q T and Q S** and in
  **cell 11P, Q T and Q S** (section 2). Four proposed entries in section 6. Each of these rows had only ~Tr before.
* **Not settled:** the Q rows of cells 9, 4, 2B, 6B (and 10, 12, 12P, which also need non(M) = aleph1). Section 3 has
  the obstruction (Lemma R) for the library's codings and a lead which avoids it. Cell 4 power and plain: section 4, a
  plan with one unproved step.

## 1. The rows and their groups

Script: imports `tools/universe_rows.py` with the values directory pointed to a scratch copy of work/ (plus the eight
entries of axioms-8.md), workarounds as in section 0.

*Only ~Tr (34 rows).*
* Q rows (18): cells 4, 2B, 11, 11P, 10, 9, 6B, 12, 12P, each Q T and Q S.
* Other (16): cell 4 power/plain x T/S (the `realised_filterMiller*` models); cell 10 (Miller, 4 rows); cell 12
  (`realised_noPartition*`, 4 rows); cell 12P (Sacks, 4 rows).

*Only Tr (13 rows):* cell 1 Q T, Q S, power S; cell 3 plain S, power S; cell 5 Q T, Q S, plain S, power S; cell 7 power S;
cell 8 Q T, Q S, power S.

*Neither (12 rows):* cell 2 (6 rows) and cell 6 Q T, Q S: no model known, left alone. Cell 6 power/plain x T/S (4 rows):
realised by random models.

*Groups by the question they depend on.*

| group | rows | question |
|---|---|---|
| G1 | cells 10, 12, 12P: 12 non-Q + 6 Q rows | Theorem T' needs Cohen or random reals on a stationary set; Cohen gives cov(M) > aleph1, random gives non(M) > aleph1. A substitute for Step 2 with non(M) = cov(M) = aleph1 is needed. |
| G2 | Q rows of cells 11, 11P, 9, 4, 2B, 6B: 12 rows | random reals at E2 are allowed; which coding poset for the Q-set lives with them? |
| G3 | cell 4 power/plain: 4 rows | (E) for the forcing with good families (section 4). |
| G4 | the 13 rows with only Tr | a nontrivial automorphism (axioms-6.md 5, axioms-7.md). |
| G5 | cell 6 power/plain: 4 rows | random models: either value (axioms-4.md 4, axioms-6.md 5.4). |

G2 is the largest group within reach of T', as the commission guessed. Section 2 settles 4 of its 12 rows.

## 2. Cells 11 and 11P with a Q-set: Tr (PROVED HERE)

**Theorem 9.1.** Let V satisfy GCH (for the tree rows: and have a Souslin tree, as L does). There is a countable-support
iteration of length omega2 forcing an uncountable Q-set, d = aleph1, non(M) = cov(N) = aleph2 = c = 2^aleph1 and Tr.
Adding Souslin trees as iterands (one at a time, by bookkeeping) kills all Souslin trees. Using the promise poset for the
point-countable closed families gives ~Pa (cell 11). Using the coding posets with codes (`PartitionQSet.withCodes`) and
no partition-killing poset keeps a partition (cell 11P).

*Iteration.* Take the Judah-Shelah coding posets C_Y of `BoundedQSet` (LIBRARY `Coding.lean`, `Tasks.lean`) for cell 11,
and their versions with codes from `PartitionQSet` for cell 11P, at the task stages. Fix disjoint stationary sets
E1, E2 inside S^2_1 with no task on them. Use Silver forcing on E1 and random forcing on E2. For cell 11, use the promise
poset at cofinally many other stages. For the S rows, use the tree poset R at tagged stages.

*Backdrop.* `IsBackdrop` (LIBRARY, `BoundedQSet/Backdrop.lean`) needs the isomorphism condition, bounding and small
names. Silver, random, the promise poset and R are proper and omega^omega-bounding, have conditions of size aleph1 under
CH, and have the isomorphism condition. These facts were used in the same way in axioms-check-8.md (cell 11 power) and
axioms-8.md. Then the tower B_i keeps its gap property, since every new function is dominated by an old one (LIBRARY
`Separate.lean` header), and the codings work as in the library models. The library's own instance of the theorem with
another backdrop is `exists_ctm_qSet_uniformity` (wide trees).

*Values.* Q-set (LIBRARY). That gives ~E, and c = 2^aleph1, so ~X. Bounding gives d = aleph1, hence s = b = cov(M) =
aleph1: D, ~Hu, ~Me, ~R, ~Z. Random reals at cofinally many stages of cofinality omega1 give cov(N) = aleph2 <= non(M): M.
For cell 11, ~Pa comes from the promise poset (as in axioms-check-8.md, cell 11 power) or from the library's task posets.
For cell 11P, Pa comes from line preservation: the codes preserve lines (LIBRARY `withCodes_preservesLines`); Silver and
random are `Fusing` by the argument of axioms-check-8.md 4a for S* (one-point blocks); R adds no reals
(`supplies_treePoset_preservesLines`). The Souslin tree survives Silver, random, the codings and the promise poset
(LIBRARY for each, limits as in axioms-check-8.md 2, item 9); in the S rows, R kills each tree.

*Tr.* All the hypotheses of Theorem T' hold: CS, proper, aleph2-c.c., CH at earlier stages, Silver on E1 and random on
E2. It remains to check (E) for each iterand:
* Silver, the promise poset: `FinitelyDecisive` (LIBRARY `silver_finitelyDecisive`; Lemma 2 (iii) of axioms-check-8.md).
* random: sigma-linked (Lemma 2 (ii)). R: no new reals (Lemma 2 (i)).
* **C_Y and the coded version (PROVED HERE).** Let p be in C_Y cap M, F a finite set of points free for p, (e', k) a
  requirement. List the 2^|F| assignments sigma_1, ... on F. Put p_0 = p. Given p_{i-1} in M, free on F, apply Fact 1 of
  axioms-check-8.md to p_{i-1} cup sigma_i. This gives r in M below it, refuting z at some j_i >= k in A. Let p_i be r
  without its values on F. It is still a condition, since removing finitely many points from the domain keeps the domain
  almost disjoint from a B_i and keeps the constraints on the A_j, which hold modulo finite sets. Then p_i cup sigma_i =
  r. Openness of refutation keeps the earlier assignments refuting. So below p_{2^|F|}, every completion of F refutes z,
  at one of finitely many j_i.
  This is the "finitely meeting" form that the fusion uses. The fusion of C_Y (LIBRARY `BoundedQSet.fusion`) then gives q,
  below which the requirement sets are predense, and the dense sets of M are met as for properness.
  *Caveat (Lean).* The library's hypothesis `Meets` asks for a single set D in N which serves every pattern w of new
  values below every m. Our D, the union of the finitely many sets "refutes value z(j_i) at j_i", depends on w. The
  mathematics allows this: D is used only to show that every completion lies in a member meeting requirement n. But a
  formalisation must weaken `Meets` to "for every m and w there are D in N and r", or prove the step directly.
  The same argument works for the coded version, whose conditions are partial functions of the same kind with z_n kept
  outside the domain.

So Theorem T' gives Tr; triv(Phi) stays dense, since Step 1 uses only the Silver stage and (E) of the rest. QED

## 3. The other Q rows (cells 9, 4, 2B, 6B; also 10, 12, 12P): not reached

In these rows cov(M) = aleph1 and d > aleph1 or b > aleph1. So the backdrop cannot be bounding, and the library codes
the Q-set with creature or tree posets (`CreatureModel` for 9, `CreatureTower` for 2B, `MeasuredQSet` for 6B,
`FiniteNorm` for 4, `RandomGuess` for 10 Q). They all rely on localisation along the whole iteration (`LocalizesIn`,
`Avoiding.extend`, catching). Random reals at E2 destroy it, in the following precise sense.

**Lemma R (PROVED HERE).** Let x_l (l < omega1) be ground reals in prod_m P(m) with each x_l, l >= alpha, random over a
countable elementary submodel containing x_{<alpha} (the CH construction can be done this way). Let a CS iteration add
random reals u_n, viewed in prod_m P(m), at stages alpha_n increasing to gamma. In V[G_gamma] put S(m) = {u_n(m) : n <= m},
a slalom of width m + 1. Then x_l(m) is in S(m) for infinitely many m, for uncountably many l. So `Avoiding` for any width
s >= m + 1 (in the library s' = P^(1/4)) fails, and the creature posets become trivial (`Valid` fails).
*Proof.* Given p and beta, take N containing p with l >= N cap omega1 and l > beta. Then x_l is random over N[G_{alpha_n}]
for each n (u_n is random over a model containing x_l, so the pair is random for the product). Fix n and a positive
condition p(n). The sets V_m = {v : p(n) cap [u(m) = v] is positive} have missing densities d_m with finite sum, because
the coordinates u(m) are independent and the measure of p(n) is at most a product of the (1 - d_m) over m. So x_l(m) is
in V_m for almost all m, and some q(n) <= p(n) forces u_n(m) = x_l(m) for some m >= n. Doing this for every n inside the
fusion of the iteration gives q <= p forcing infinitely many hits. Density in beta gives uncountably many l. QED
Since E2 is stationary, limits of cofinality omega of random stages cannot be avoided. Lemma R is a limit of the
method, not a proof of ~Tr.

**What does survive (PROVED HERE).** One random step keeps `Avoiding` for a *ground* family, with a loss of j^2 in the
width. Given a name S of width w, let mu_j(v) be the probability of v in S(j). Ground reals x outside the slalom
T_j = {v : mu_j(v) >= j^-2} (width w j^2) have finite sum of mu_j(x(j)). By Borel-Cantelli, the set of random r with
x(j) in S[r](j) infinitely often is null and coded in a model containing x, so a random real avoids it. The same holds
for the measure version, which composes with steps having the Laver property. Lemma R shows that this property does not
pass through limits.

**LEAD: families inside a tower of slaloms.** Lemma R needs x_l to be random over the submodels. Under CH one can instead
choose slaloms K^alpha (alpha < omega1), decreasing modulo finite with |K^(alpha+1)_m| / |K^alpha_m| summable and
|K^alpha_m| always far above P(m)^(1/2), and choose x_l in K^alpha for all alpha < l, avoiding the ground slaloms of
width P^(1/2). For every attack of Lemma R's form, the slaloms used lie in N, so they come from some alpha* < N cap omega1.
The defender then takes the condition forcing u_n(m) outside K^(alpha*+1)_m beyond n + c. That condition has positive
measure, and x_l lies in K^(alpha*+1) for l >= N cap omega1. So these attacks are blocked. Whether `Avoiding` then
survives CS limits of iterations of random and localising posets is open here. It needs a preservation theorem of
Goldstern type with the "interpretation" clause, not only the weak successor step above.

**Cell 9 with the Judah-Shelah coding C_Y (obstruction, PROVED HERE as a diagnosis).** With b = aleph1 < d one would like
to use C_Y with Miller forcing, random forcing and Silver forcing. The library's properness proof (`Extend.lean`) needs
the gaps of B_delta to be longer than every function of N. In an unbounded extension only infinitely many gaps are long.
The fusion then has to define points of B_delta lying in short gaps, infinitely often. The final q is a condition only if
some later B_i is almost disjoint from those points. Nothing in an almost bounding iteration ensures that. This is
presumably why the library uses creatures for cell 9.

G1 (cells 10, 12, 12P): no progress beyond axioms-8.md. Silver or S* at E2 gives information about triv on infinitely many
blocks only, while a poset with all blocks free makes the ground reals meagre (LEAD only).

## 4. Cell 4, power and plain (second question): plan, one step open

Iteration over L[Add(omega1, omega3)]: Silver on E1, random on E2, and the forcing with good families
(`FiniteNorm.fkPoset`) cofinally often; R for the S rows. Plain rows by Proposition C (collapse).

* s > aleph1: fkPoset adds unsplit reals (LIBRARY). b = aleph1: Silver, random and R are bounding, fkPoset is almost
  bounding (LIBRARY `Bounding.lean`), so ground reals stay unbounded (LIBRARY `Unbounded.lean`). non(M) > aleph1 by
  random reals; d > aleph1; ~Z from b = aleph1; ~Pa from d > aleph1.
* **cov(M) = aleph1, Proposition N' (sketch, PROVED HERE, unchecked).** Replace the weights (m+1)^c of Proposition N by
  P(j)^e, e < 1 rational. Say t in prod 2^(k_j) escapes M if sum_j P(j)^e nu_j({t(j)}) < infinity for all e < 1 and all
  nu in M. Localisation by fkPoset with width P^eta (LIBRARY `Localize.lean`) raises e by eta. Random steps work by taking
  means, Laver-property steps as before, and limits as in Proposition N. *To check:* that the decreasing conditions in M
  decide the finitely many exceptional places.
* **(E) for fkPoset: density proved, reflection open.** For p in M with stem t and a requirement (e', k), call p *bad* if
  no extension of p with stem t refutes z at a j >= k in A. This is absolute between M and V, since j and z(j) are
  numbers. Let E be the open set of refuting conditions.
  By the Dichotomy of `FiniteNorm/Souslin.lean`, either p has an extension with stem t all of whose parts above longer
  nodes lie in E, or p has an extension c with stem t which has no extension in E. In the second case c forces
  e'(j) = z(j) for all j >= k in A. If p is bad, no extension with stem t forces e'(j) = 1 - z(j). So e(j) = "the unique v
  forced for e'(j) by some extension of p with stem t" is in M and captures z, a contradiction.
  Hence every p in M has an extension with the same stem whose parts above longer nodes refute z (in V). *Open:* the parts
  above the successor nodes must be replaced by refuting conditions **of M** (each one exists by absoluteness) and
  amalgamated into one condition below which they are predense. For Souslin trees the library does the analogous step
  (`exists_bounded`, "a node at the height of the submodel is treated like its restrictions"). For refutations of z, the
  j's are unbounded across the parts. I have not checked that the amalgamation (`Merge.lean`, `exists_treat`) allows it.
  If it does, Theorem T' gives Tr in cell 4 power T/S and, by Proposition C, plain T/S.

## 5. Stopping points for the next session

1. Theorem 9.1: an independent check of the (E) argument for C_Y, and of whether `Meets` can be weakened in Lean.
2. Section 4: the amalgamation step for fkPoset. If it holds, four more rows.
3. Section 3, LEAD: a limit theorem for `Avoiding` of a family inside a tower of slaloms, in iterations of random and
   localising posets. That would reach the Q rows of 9, 4, 2B, 6B together.

## 6. Proposed entries (not written to a data file; one author, no second reader)

```yaml
variants:
- {id: tr-silver-cell11-qset-tree, values: '~BN, D, ~Hu, ~Me, ~R, M, ~C, ~Co, ~Pa, C2, ~TC, Tr, ~OC, ~PF, ~O1, ~X, ~E, ~O, ~Z', kind: paper, source: 'axioms-9.md 2 (Theorem 9.1 with Theorem T prime): Judah-Shelah coding over a backdrop of Silver, random and the promise poset'}
- {id: tr-silver-cell11-qset-souslin, values: '~BN, D, ~Hu, ~Me, ~R, M, ~C, ~Co, ~Pa, C2, ~TC, Tr, ~OC, ~PF, ~O1, ~X, ~E, O, ~Z', kind: paper, source: 'axioms-9.md 2 (Theorem 9.1 with Theorem T prime): as tr-silver-cell11-qset-tree, with the tree poset R'}
- {id: tr-silver-cell11P-qset-tree, values: '~BN, D, ~Hu, ~Me, ~R, M, ~C, ~Co, ~Z, Pa, C2, ~TC, Tr, ~OC, ~PF, ~O1, ~X, ~E, ~O', kind: paper, source: 'axioms-9.md 2 (Theorem 9.1 with Theorem T prime): coding with codes (PartitionQSet) over Silver and random forcing; line preservation'}
- {id: tr-silver-cell11P-qset-souslin, values: '~BN, D, ~Hu, ~Me, ~R, M, ~C, ~Co, ~Z, Pa, C2, ~TC, Tr, ~OC, ~PF, ~O1, ~X, ~E, O', kind: paper, source: 'axioms-9.md 2 (Theorem 9.1 with Theorem T prime): as tr-silver-cell11P-qset-tree, with the tree poset R'}
```

The value strings are those of the `axioms3-cell11-qset-*-not-tr` and `axioms6-cell11P-qset-*-not-tr` entries with ~Tr
replaced by Tr (and ~Z added in cell 11, which follows from d = aleph1). Checked by script: the four strings parse and give no conflict under the 306 rules of notes/forcing and
work/ (03:37:57). The ids are new.

## 7. Log

* 03:06:35 start; row list 03:06:51 - 03:07:26.
* Q rows: 03:07:41 - 03:13:57 (library reading, 11/11P, Lemma R); 03:21:07 - 03:36:37 (CreatureQSet, the coding fusion,
  Lemma R hypotheses, the tower-of-slaloms lead, C_Y in cell 9; one web search, nothing found). About 22 clock minutes in
  all, less than the 30 asked. The `date` timestamps advanced slowly compared with the work done, and I did not wait to
  fill time.
* Cell 4: 03:13:57 - 03:21:07 (FiniteNorm reading); the argument of section 4 was written afterwards.
* End: 03:37:57 (entries checked).
* No Lean, lint or tests run. No memory notes used. No file changed except this one.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
