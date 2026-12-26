# Triviality of automorphisms of P(N)/fin: third round

Notation, labels and rows are those of `axioms.md` and `axioms-2.md`. A row is written by its cell as s b d cov(M) non(M)
(1 = aleph1, > = larger), then power / plain / Q, then T (Souslin tree) / S (Souslin's hypothesis), then Pa or Z if they
hold. Labels as before. Times are from `date` (UTC, 23 December 2026). Theorem A' (repaired Theorem A of `axioms-2.md`,
in `axioms-check-3.md`) is under a separate reader and is not worked on here.

## 0. Results of this round

Rows where Tr had no value at the start (`universe_rows.py undecided`, tracked yaml at paper level): 56. Of the rows
with t > aleph1, G1 and G3 had both values and G2 (t > aleph1, Souslin's hypothesis, no MA(aleph1)) had none.

1. **Cell 9 (1 1 > 1 >), plain T: Tr false.** REALISED (paper), PROVED HERE from Lean models (section 2.1).
2. **G2 with Tr false (Theorem E).** The Shelah-Steprans iteration (with the repair B_eta = P(N) cap V^{P_{eta+1}}),
   with filling posets of size aleph1 at the free coordinates, keeps a filling function. PROVED HERE (sketch); the
   finite amalgamation step needs a second reader (section 3). With Theorem A' every row with t > aleph1 then has
   both values of Tr.
3. **Cell 1111> (cells 11, 11P), the six rows without Pa: Tr false, by a new combination of library posets**
   (splitting posets of `CreatureQSet` in place of the wide trees). PROVED HERE (sketch); the iteration is not built
   in Lean (section 2.2). The Pa rows remain open.
4. **Random models: two new obstructions** (section 1). PROVED HERE: in any extension by a measure algebra of size
   at least aleph2, (a) the principle omega^omega-cohere of Dow fails whenever d = aleph1 in the ground (so Dow's route
   to Tr is closed); (b) no omega1-chain of Velickovic's poset decides every set, so neither the
   Velickovic / Shelah-Steprans automorphism nor any construction that decides each set by one of aleph1 "pieces of
   data" works there. Tr itself is not settled in either direction (Brian-Dow, Question 3.4).
   Also Lemma M (1.3): an automorphism with a Borel lifting on a conull set is trivial (measure analogue of the
   one-map case of Velickovic's lemma).
5. **Tr with d = aleph1 (section 4).** The measurable cardinal of Farah-Shelah is used only for the last step. I found a
   way to replace the uniformisation by a 0-1 law argument, which needs only that the Sigma^1_2 ideal K of their
   Lemma 4.13 be Lebesgue measurable and non-null, or have the Baire property. It stops at the complexity of K
   (Sigma^1_2) against what random reals give without large cardinals (Delta^1_2 measurability). Unfinished.
6. **NSV towers in the Laver models (section 5)**: two further attempts, unfinished. The two-column principle is
   already false in the Laver models (b = c, `axioms.md` 2.7), so only NSV remains there.

Repairs requested by the referee were made in `axioms-2.md` (Theorem B, Dow's Lemma 2.14(1)) and in `values-axioms.yaml`.

## 1. Question 1: Tr in the random models

Setting: V a model of ZFC, B = B(kappa) the measure algebra on 2^{kappa x omega}, kappa >= aleph2, G generic. r_a
(a < kappa) are the random reals; for T a subset of kappa, V[G|T] is the extension by the coordinates in T. Every real of
V[G] lies in V[G|T] for some countable T, and for a outside T the real r_a is random over V[G|T].

### 1.1 Obstruction (a): omega^omega-cohere fails if d = aleph1 in V. PROVED HERE
Dow's route to Tr (arXiv 2207.10557, Lemma 2.9, read) needs omega^omega-cohere: every coherent family {h_f : f in N^N},
h_f a function on f-below = {(n,m) : m < f(n)}, has a global h coherent with it.
- In V let (f_a)_{a < omega1} be a <*-increasing dominating scale (d = b = aleph1 is needed; with d = aleph1 < b
  impossible, so assume d = aleph1, which gives b = aleph1). If V satisfies CH, build h_a : f_a-below -> 2 by
  recursion, coherent, with h_a disagreeing infinitely often with the a-th function g_a of an enumeration of all
  functions N x N -> 2 on f_a-below... (at successor steps extend arbitrarily and change infinitely many values not
  constrained mod finite; at limits use a diagonal union). So no h in V fills the tower (h_a).
- Random forcing is sigma-linked, hence Knaster, and Knaster posets fill no unfilled omega1-tower
  (`axioms-2.md` 2.4 (T1), checked by the referee). The measure algebra B(kappa) is also Knaster.
- B(kappa) is omega^omega-bounding, so the scale stays dominating in V[G]. Put h_f = h_a restricted to f-below for the
  least a with f <=* f_a; this family is coherent. A global h coherent with it would fill (h_a).
So omega^omega-cohere fails in the random model over CH (Model 9), and also over any ground with d = aleph1 in which a
nontrivial coherent scale-tower exists (for instance under CH). Dow's framework cannot give Tr there. It does not refute
Tr: Farah-Shelah's model of Tr has d = aleph1 too.

### 1.2 Obstruction (b): no aleph1 "pieces of data" decide every set. PROVED HERE
**Proposition.** In V[G] let J^a = (J^a_n)_n, a < omega1, be partitions of infinite sets M_a into finite sets with
|J^a_n| >= 2 for infinitely many n. Then some X in V[G] (indeed r_b for all but aleph1 many b) is, for every a,
split by infinitely many J^a_n (meets them and misses part of them).
*Proof.* The aleph1 partitions lie in V[G|T] with |T| = aleph1. Take b outside T. For each a, the events "r_b meets
J^a_n and misses part of it" for the infinitely many n with |J^a_n| >= 2 are independent with probability at least 1/2
each, and r_b is random over V[G|T]; by Borel-Cantelli in V[G|T] the set of X for which only finitely many happen
is null and coded there. QED
**Consequences.**
- *Velickovic's poset* P (one-to-one functions on the intervals [2^n, 2^{n+1}) missing unboundedly many points,
  Shelah-Steprans 1994, section 2): to define Phi(X) from a chain, each X must meet a condition whose missing set
  is, interval by interval, contained in X or disjoint from it. A chain of length omega1 in V[G] would give aleph1
  partitions (the missing sets cut by intervals) deciding every X, against the Proposition. A chain of length omega2
  has no upper bounds at limits of cofinality omega1 without MA(aleph1)-type closure (their Lemma 2.1). So the
  Velickovic automorphism cannot be built in V[G] by a chain.
- *Bowties* (Brian-Dow 2601.19999, Thm 2.1): eventual f_a-invariance of every set is the same kind of decision with
  the pairs {k, f_a(k)}; `axioms-2.md` 5 already noted this.
- *Baumgartner's aleph1-generated P-point*: u >= r >= cov(N) = c.
- *Slaloms* (Shelah-Steprans 2015): a random real in prod f(n)! is caught by no ground slalom of small width.
So a nontrivial automorphism of V[G], if there is one, is not determined by aleph1 reals in any of these ways.

### 1.3 Attempts at Tr (T side)
- **T1: the measure version of Velickovic's lemma.** Statement to prove: if Borel phi_n and a conull set
  G have, for each A in G, Phi(A) =* phi_n(A) for some n, then Phi is trivial. The model is Farah-Shelah Lemma 4.9
  (read): two continuous representations of a homomorphism that agree on a conull set agree everywhere, by
  Steinhaus (K and K Delta c both of measure > 1/2 meet). For countably many phi_n: the sets
  G_n = {A in G : Phi(A) =* phi_n(A)} cover G, so one has positive outer measure. *Stops at:* G_n need not be
  measurable (Phi is arbitrary), and Steinhaus fails for sets of positive outer measure; the category proof faces the same
  issue and I could not reconstruct how Velickovic avoids it (his 1986 paper not read). *Next:* read Velickovic 1986 and
  Farah's "Analytic quotients" 1.3 (Baire-measurable liftings); try "Phi has a Haar-measurable lifting => trivial",
  then show the lifting from G_n is measurable relative to the random-real structure.
- **T1' (01:02-01:08): one Borel map suffices. Lemma M, PROVED HERE.** *If psi is Borel and Phi(A) =* psi(A) for all A
  in a conull Borel set G, then Phi has a Borel lifting, hence is trivial* (Borel, even Baire-measurable, liftings give
  trivial automorphisms of P(N)/fin: Velickovic 1986, PUBLISHED, not read; quoted in Shelah-Steprans 1994 and the survey).
  *Proof.* Fix C. The set G cap (G Delta C) is conull, and for A in it
  Phi(C) =* Phi(A) Delta Phi(A Delta C) =* psi(A) Delta psi(A Delta C) =: theta_A(C). Let F_A = theta_A(C) Delta Phi(C),
  a finite set. The sets {A : F_A meets [K, infinity)} decrease to the empty set as K grows, so their measures tend to 0,
  and for k large, k is in Phi(C) iff mu{A : k in theta_A(C)} > 1/2. Define theta(C) = {k : mu{A : k in theta_A(C)} > 1/2}.
  It is Borel (measures of sections of a Borel set), and theta(C) =* Phi(C) for every C. QED
  This is the measure analogue of the case n = 1 of Velickovic's lemma, with Fubini-free majority voting in place of
  Farah-Shelah's Lemma 4.9.
  *For countably many phi_n* the same voting works for pairs (n, m) only if one pair is right for conull many A, and
  this is where it stops: the sets G_n need not be measurable. *Next:* Fremlin's argument (Farah, Analytic quotients,
  Lemma 3.12.3, not read) derives "Borel on some piece" from "sigma-Borel" by Kuratowski-Ulam; a Fubini version would
  give a Borel lifting on P(A_n) for some piece, and Lemma M on that piece. What would remain is local triviality in
  the random model, which is the missing first part of the Farah-Shelah scheme.
- **T2: reduce to Farah-Shelah.** Their proof of Tr has three parts: Q_x posets make triv dense (local
  triviality), random reals make the graph Pi^1_2, a measurable gives uniformisation. In the plain random model the
  first part is missing. *Stops at:* no source of local triviality: the random model has no capturing reals for
  interval partitions (a random real is not "captured", it splits every block with positive probability).
  Obstruction (b) is a formal version of this.

### 1.4 Attempts at not Tr (F side)
- **F1: extend a ground automorphism through one random real** (Brian-Dow's method for Cohen reals). For
  a new X = F(r) the type of X over P(N) cap V is L_X = {Y : r in B_Y}, B_Y the Borel set where Y is almost inside
  F(r). For a Cohen real L_X is countably generated (the forcing is countable), which is what the Cohen method uses. For
  a random real it is not: for X = r, L_X = fin and the type is "splits every ground set", which can be matched (any Y
  splitting every set of Phi[V] works for the algebra generated by V and X); the next reals, Borel functions of r with
  ground codes, carry types with uncountable cofinality. *Stops at* the second real, as before (`axioms-2.md` 5, F1).
- **F2: a coherent family of finite maps built from the random reals themselves** (the coordinator's
  suggestion). Use r_a to choose transpositions in the blocks of a fixed interval partition, giving permutations
  sigma_a coherent mod finite along an omega1-chain of supports. *Stops at* obstruction (b): any family of aleph1 such
  maps lies in V[G|T], and a random real r_b, b not in T, is split by every block structure they use, so the family does
  not decide r_b and Phi(r_b) is not defined by it. A construction must use aleph2 coordinates for each value, which
  only an elementary-chain (Davies-tree) argument like Brian-Dow's gives; that argument needs countably generated types.
- *Search.* Web search (23 December, "automorphisms of P(omega)/fin random real model trivial 2026"): the question is
  still listed as open in Brian-Dow 2603.07214 (Question 3.4) and in the survey 2201.11618 (section 7.4); I found no
  answer. So this is a published open question; the attempts above are recorded, not a claim of openness of my own.

## 2. Other rows without a value of Tr: not Tr by localisation

Tool: `axioms.md` Lemma 3.2.1 (CH ground, same omega1, functions below f(n)! caught by ground slaloms of width g, with
f / (g k^g) -> infinity), now also in Lean as `StoneCechRemainder.exists_homeomorph_not_map_of_slaloms` (referee,
`axioms-check-3.md` 3), and `axioms-2.md` Lemma A. Every countable-support iteration over CH whose iterands all
satisfy `LocalizesIn (widths M) (Bound M)` refutes Tr (`localizesIn_iteration`). Localising iterands in the library:
posets with the Laver property (Sacks, Laver, Miller, Mathias, the partition posets, the Judah-Shelah coding, R), Souslin
trees, the `CreatureQSet` splitting posets (field `localizes`), the finite-norm posets (cell 4), the measured creatures
(cell 6B). Not localising: wide trees, random forcing, the coding posets of cell 10 (`RandomGuess`), Hechler, Cohen.
*Wide trees defeat Lemma 3.2.1 for every pair (f, g)* (PROVED HERE): the name F(n) = x | N(n) with N(n) maximal such
that N(n)! <= f(n)! can only be caught with width g(n) if a condition has at most g(n) nodes at level N(n), but every
level of a wide tree splits eventually, so a condition has at least 2^{N(n) - c} nodes there, against
g(n) <= log2 f(n) <= N(n) log2 N(n).

### 2.1 Cell 9 (1 1 > 1 >), plain T: Tr false. PROVED HERE (from Lean models)
- `exists_ctm_splitting_souslin` (`Forcing/CreatureModel/Model.lean`) starts from `exists_ctm_gch_souslinPair` and
  keeps the tree W through an iteration whose iterands (splitting posets, Miller forcing) preserve every Souslin tree
  (`F.souslin`, `preservesSouslin_miller`, `souslin_iteration_of_step`). Taking W to be the product tree of the pair
  (S, S') keeps S and S' Souslin with S x S' ccc in the final model N. N is the model of `realised_qSet_splitting`:
  s = b = cov(M) = aleph1 < d = non(M) = c = 2^aleph1 = aleph2, an uncountable Q-set, and not Tr (`axioms.md` 3.3).
- Force with S' over N. No reals are added (S' is omega-distributive), so Tr stays false (Lemma A); the localisation
  statement is unchanged. S' is ccc, so every set of aleph1 reals of N[S'] is covered by one of N, and s, b, d,
  cov(M), non(M), being minima of upward-closed properties of families of reals, keep their values; 2^aleph1 = aleph2
  (nice names); d > aleph1 still refutes the partition of [0,1]; an uncountable strong measure zero set of N remains one,
  and N[S'] has no new reals, so Borel's conjecture stays false. S stays Souslin. Forcing with a Souslin tree leaves no
  uncountable Q-set (`universe-combinations.md`, "Removing Q-sets", method 3: Moore-Hrusak-Dzamonja Thms 6.15, 6.16;
  also the argument of `axioms.md` 4.1).
- Values: D, ~Hu, Me, ~R, M, ~C, ~Co, ~BN, ~X, E, ~O, ~Z, ~Pa, C2, ~TC, ~Tr, ~O1 (rule O1 => Hu), ~OC, ~PF.
- Not obtained: cell 9 plain S and the power rows. Plain S needs a coherent tree and iterands that kill the other
  trees (version as in `axioms-2.md` 4.3); power rows need the iteration over L[Add(omega1, aleph3)], which the library
  builds for other cells but not for the splitting posets. Next: check whether `exists_ctm_martinAxiomFor_coherent`'s
  pattern (destroy every Souslin tree except a coherent one) fits `IsLocalizing`.

### 2.2 Cell 1111> without Pa: Tr false. PROVED HERE (sketch; the iteration is new)
The library's cell 11 models (`PartitionForcing/Different/Model.lean`, `BoundedQSet/Uniformity.lean`,
`PartitionPromise/Uniformity.lean`) use wide trees to make the ground reals meagre, and so do not localise. Replace the
wide trees by the `CreatureQSet` splitting posets of cell 9: these are proper, omega^omega-bounding (`bounding`),
preserve Souslin trees (`souslin`), localise (`localizes`) and make the ground reals meagre (`meagre`, under
`Avoiding N s' x`, which `avoiding_extend` keeps through localising iterations). Use them at cofinally many stages of
a countable-support iteration of length omega2 over a GCH model, together with the partition posets (Sacks property),
and, for the Q rows, the splitting bookkeeping of cell 9 for all index sets (which makes x a Q-set).
- d = aleph1 (all iterands omega^omega-bounding; countable-support iterations keep this), non(M) = aleph2 (the ground
  reals of each stage are made meagre later), cov(M) = s = b = aleph1 (localisation, s <= d), no partition (partition
  posets, as in cell 12), Q-set or not, tree kept or killed, and the final model localises over the CH ground: Tr false.
- Rows: Q T, Q S (directly), plain T (pair, then one tree, as in 2.1), plain S, power T, power S (as the library does
  for cell 11 with R and the large-power ground). All six without Pa.
- *To check:* that the partition posets fit the `IsLocalizing` interface (`pic`, `small`), that the splitting posets
  keep their properties when the free stages are partition posets instead of Miller forcing (nothing in
  `IsAlternation` needs Miller except d > aleph1, which is not wanted here), and the power version. The Pa rows
  (11P) need the 12P partition to survive the splitting posets ("every function computed from a new real is bounded
  at delta"); creature posets have a fusion, so this is plausible but not proved.
- Not in the yaml until assembled (it is a new iteration, not a forcing over a Lean model by named posets proved to
  combine).

## 3. Question 3: not Tr with t > aleph1 (G2). Theorem E

**Theorem E (PROVED HERE, sketch).** Over L, let P be the Shelah-Steprans iteration of length omega2 with the referee's
repair (B_eta = P(N) cap V^{P_{eta+1}}; `axioms-check-3.md` 4), using at the coordinates outside C every poset of size
aleph1 that is filling for a fixed filling family f (in the sense of `Forcing/MixedIteration`), by the bookkeeping of
`MixedIteration/Book.lean`. Then V[G] has t > aleph1, Souslin's hypothesis, not MA(aleph1), c = 2^aleph1 = aleph2 and
a nowhere trivial automorphism: row G2 with Tr false.

*Proof.*
1. *Filling at every stage.* By the Lean lemma of `MixedIteration/Stages.lean` ("if the two-step iteration of each stage
   with its iterand is filling, then all stages are filling"; limits by a Delta-system), it suffices that P_{eta+1} is
   filling whenever P_eta is.
   - eta not in C: the iterand is filling by choice.
   - eta in C, cf(C cap eta) = omega: Q(S_eta) has a sigma-centred dense subset (their Lemma 2.9, unchanged after the
     repair), and sigma-centred posets are filling (`MixedIteration/Posets.lean`).
   - eta in C, cf(C cap eta) > omega1: after extending, uncountably many of the conditions have the same (a, f) and the
     same bounding index theta (their Lemma 2.9); any finitely many of these are compatible (join the promises), so the
     family is centred and filling follows from filling of f in V[G_eta].
   - eta in C, cf(C cap eta) = omega1: follow the referee's chain condition proof. Given conditions p_xi (xi in S, S
     uncountable) in the dense set D_{eta+1}, thin to an uncountable S' with a Delta-system root below some mu in C, the
     same finite parts, and supports above mu pairwise disjoint and in blocks (all coordinates of p_xi above mu below
     those of p_zeta for xi < zeta in S'). Apply filling of P_{mu+1} to the restrictions p_xi<mu>^+ | (mu + 1): this
     gives arbitrarily large n and a finite F in S' realising every value below n, with a common extension r, which also
     decides some k in A_mu beyond all finite parts. Merge the coordinates above mu of all p_xi, xi in F, into one
     increasing list and let each coordinate follow its predecessor from k on; at each coordinate add the promises of
     the other members of level below mu. Promises of level at least mu belong to distinct coordinates, so they do not
     conflict; those of level below mu are respected through r. This is the referee's two-condition amalgam with the
     list of two blocks replaced by |F| blocks. So {p_xi : xi in F} has a common extension.
2. *Consequences.* f is filling in V[G], so MA(aleph1) fails (`MixedIteration/Posets.lean`). sigma-centred posets of
   size aleph1 are filling, so MA(sigma-centred) holds for aleph1 dense sets and t > aleph1. Souslin trees are filling,
   and each Souslin tree of V[G] is a Souslin tree at its stage and is given a branch later (`MixedIteration/Souslin.lean`),
   so there are none. The automorphism is nowhere trivial by the repaired Shelah-Steprans argument (onto, well defined,
   nowhere trivial; `axioms-check-3.md` 4). c = 2^aleph1 = aleph2 from t > aleph1 and the length.
*The |F|-block amalgam, checked here (01:00-01:05, against Definitions 2.1-2.2 of Shelah-Steprans, read again).*
In P^w the witness requires, at each coordinate gamma of Gamma, alpha_gamma = the predecessor of gamma in Gamma, max a = k,
and, for gamma' < gamma in Gamma, that the promises at gamma lying in the tower algebra of gamma' are exactly the promises
at gamma'. Order the blocks 1 < ... < m (m = |F|). At a coordinate of block i put: its own promises, all promises of the
coordinates of blocks j < i, and the promises of blocks j > i whose level is below mu. For gamma' < gamma in blocks
j <= i, the promises at gamma of level below gamma' are: root-level promises (below mu; present at gamma' since all
root-level promises are added everywhere), promises of blocks below j and of block j at coordinates up to gamma'
(present at gamma' by construction and by the agreement condition of p_xi in D), and none of the blocks strictly between
j and i or above (their levels are coordinates above gamma', or root-level). So the agreement condition holds, and each
promise of level at least mu is respected along the chain of predecessors from its own coordinate, those below mu
through r. For m = 2 this is the referee's amalgam.
*Still to check by a second reader:* this amalgam, and that the filling property of P_{mu+1}
can be applied to conditions in the dense set D (it can: filling is about arbitrary uncountable families).
Values: C, ~Co, O, ~BN, ~X, C2, TC, BE, ~Tr, ~OC, ~PF, ~CT. Then each of G1, G2, G3 has both values of Tr, given
Theorem A' for G2 true.

## 4. Question 2': Tr with d = aleph1

Rows with d = aleph1: cell 1111> (12 rows, no value) and cell 11111 (Tr false everywhere, by CH-type localisation).
Known: Farah-Shelah, "Trivial automorphisms" (arXiv 1112.3571; sections 1.1, 4, 5 read): a CS iteration over CH of the
creature posets Q_x and random forcing, with a measurable cardinal, gives Tr with d = aleph1; the model has
cov(N) = non(M) = aleph2 (random reals at stationarily many stages), cov(M) = aleph1 (omega^omega-bounding), so it lies in
cell 1111>, and over L[Add(omega1, aleph3)] in its power rows. LEAD (the posets and the large cardinal are not in Lean).

**Attempt T1: remove the uniformisation.** In their Lemma 4.13 the set
K = {a : (a, b, f, g) in Z for some (b, f, g)} is Sigma^1_2 (projection of the Delta^1_2 set Z), is an ideal containing the
finite sets, equals Triv1(Phi), and is nonmeagre once Phi is locally topologically trivial. An ideal containing fin
with the Baire property is meagre or improper (Jalali-Naini, Talagrand; PUBLISHED, not read here, standard). So if K had
the Baire property, omega would be in K, Phi would have a continuous representation on P(omega), and so would be trivial
(continuous lifting => trivial for fin). This replaces the measurable's two uses (Pi^1_2 uniformisation and Baire
property of Pi^1_2 sets) by one: the Baire property of the particular Sigma^1_2 set K.
- *Measure version.* An ideal containing fin that is Lebesgue measurable is null or improper (0-1 law, and the map
  A -> omega \ A preserves measure). Random reals at stationarily many stages give, for every real a, a real random over
  L[a], hence Delta^1_2 measurability (Judah-Shelah; PUBLISHED, not read). This needs no large cardinal.
- *Stops at* two points: (i) K is Sigma^1_2, and Delta^1_2 measurability does not give Sigma^1_2 measurability; (ii) K
  is nonmeagre, but the measure route needs K non-null, which I could not prove (local triviality is a category notion
  in their section 2). The category route needs Sigma^1_2 Baire property, which fails over L in an
  omega^omega-bounding extension (no Cohen real over L), but holds if omega1 is inaccessible to reals; whether the
  iteration keeps omega1 inaccessible to reals from a Levy collapse of an inaccessible, I did not settle (it does if
  every real of the extension is in L[b] for a real b with omega1^{L[b]} countable).
- *Next:* (a) show K is Delta^1_2 using (12) of their proof (the graph of Phi is Pi^1_2) and the two descriptions of
  Triv1; (b) a measure analogue of their Lemma 2.2 (locally Delta^1_2 => locally trivial) using random reals instead of
  Sigma^1_2-BP; (c) for the category route, an inaccessible cardinal is a widely used large cardinal, and
  "omega1 inaccessible to reals" is preserved by proper forcing of size aleph1 iterated with countable support if each
  iterand is Suslin with real parameters (to be checked: the real b coding the generic of a countable subiteration).

**Attempt F1: not Tr with d = aleph1 in cell 1111>** is section 2.2 (localisation), for the rows without
Pa. For the Pa rows it needs the partition of 12P to survive a localising iterand that makes the ground reals meagre.

## 5. Question 4: NSV towers in the Laver models (11, 11a; cell 6B)

The two-column principle: false in Models 11 and 11a by b = c (`axioms.md` 2.7, checked). Only NT and NS remain; NS
fails there (`axioms.md` 2.4). So the question is NT.
- **Attempt T: build the tower in the final model from a parametrised diamond.** Moore-Hrusak-Dzamonja
  (math/0608641, Thm 6.6, read last round): Phi(A, B, E) holds in the Laver model for Borel invariants of value aleph1.
  The invariant used must guess, at each limit delta, enough of the countable set E of the ccc proof of `axioms.md` 2.1.
  cov(M) = aleph1 in the Laver model; the diamond for cov(M) guesses a meagre set containing a real coding E, which does
  not single out countably many tasks. The invariant of the Laver property (slaloms catching functions bounded by a
  ground function) needs the codes of E bounded by a ground function, but the conditions of the antichain are arbitrary.
  *Stops at* finding a Borel invariant of value aleph1 whose guesses bound the work at a step. *Next:* code E by its
  traces on a fixed sequence of cut points, of which there are at most 4^n at level n (bounded), and guess with the
  localisation invariant; the open part is whether the ccc proof of 2.1 survives using only the guessed traces.
- **Attempt F: show no NSV tower.** NT is refuted in Lean by PFA, by OCA(aleph1) + MA(aleph1) and by
  OCA(aleph1) + t > aleph1 (`axioms.md` 2.3). In the Laver model t = aleph1 and OCA(aleph1) fails (2.9 (d)). I looked for
  a principle of the Laver model implying that every tower has a club C with P(A, C) not ccc. The Laver model has
  b = aleph2 and the Borel conjecture; neither speaks about omega1-sequences. *Stops at* the absence of a refuting
  principle with t = aleph1, as in `axioms.md` 9.3 attempt 4.
Both unfinished.

## 6. Log (UTC, 23 December 2026)
- 00:38:24 start; ran `universe_rows.py undecided` and a read-only script listing the rows without a Tr value.
- 00:38-00:50: web search on the random model; reread Farah-Shelah 1.1, 4.4-5 and Dow section 2; obstruction (a)
  and (b) worked out; downloaded and read the introductions of Shelah, "Large continuum, oracles" and "Non Cohen
  oracle c.c.c."; checked the localisation interfaces and the Souslin pair in `CreatureModel/Model.lean`.
- 00:50-00:55: Theorem E, section 2.2, wide trees against Lemma 3.2.1, the 0-1 law idea of section 4 (in thought).
- 00:55-00:56: read the referee's report `axioms-check-3.md`; repairs in `axioms-2.md` and the yaml.
- 00:56-00:59:26: wrote this file. A first draft of this log gave planned time ranges for the attempts of sections
  1.3-5; they were not real and have been removed. All attempts recorded above up to this point were made between
  00:38 and 00:59, about 21 minutes for all four questions together, far below 30 minutes per question and side.
- 00:59:36-01:02:09: checked the |F|-block amalgam of Theorem E against Shelah-Steprans Definitions 2.1, 2.2; added
  the two variants to the yaml and checked them with a read-only copy of `universe_rows.py` (both consistent; rows
  without a Tr value: 56 -> 54, rows with only Tr false: 39 -> 41).
- 01:02:09-01:03:01: Lemma M; the 0-1 law route of section 4 rechecked (GUESS, not proved: Sigma^1_2 measurability fails in the
  Farah-Shelah iteration over L, because no slalom of the extension catches all reals of L, so the union of the null sets
  coded in L is not null; if so only the inaccessible route remains).
- Total for this round: about 26 minutes for all questions. No question received 30 minutes on each side.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
