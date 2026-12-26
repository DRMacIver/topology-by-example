# Selection principles and critical cardinalities

T26 from the literature integration plan, with the application to TBE-OP-0395.
The source is Tsaban, *Selection principles and special sets of reals*, §§2–3,
Figures 1–3 and Updates 1–3 (source id `tsaban-2011-selection-survey`, version 5).
The slalom and interval proofs also use Tsaban, *Menger's and Hurewicz's Problems:
Solutions from The Book and refinements*, arXiv 0909.5645v5, Theorems 4.4 and 5.5
and Lemma 5.6. The survey states the Fσδ counterexample under 𝔟 = 𝔡. The proof in
this parcel works with no such assumption.

## Proof modules

The endpoints of `Theorems/TsabanSelection` are BorelReductions, VoidCovers,
BorelCardinals, BorelCounterexample, BorelImages, DirectMenger, GammaExamples,
Hulls and RealField. `OpenProblems/Resolved/HurewiczSeparationSolution` applies
the Fσδ example to the original Borel separation statement.

## Coverage of the survey

* Figure 1 uses `SelectionPrinciples` in the existing SparseTwin006,
  TinyBundle002, TinyBundle005–007, TinyBundle014 and LeafBundle006. Its
  existing cardinal package is `bounding_dominating_critical_cardinals`.
  New `sOne_omega_omega_iff_finite_powers` and
  `sFinite_omega_omega_iff_finite_powers` give the Rothberger and Menger
  finite-power characterizations. The previously omitted large-cover class Λ
  and reductions are in GammaReductions, LargeCovers, LargeSingle, LargeFinite
  and VoidCovers. The impossibility results keep their T₁ and size hypotheses.
* BorelFamilies and BorelTransfer give the countable Borel cover classes and
  their equivalence to the corresponding open principles in every second
  countable auxiliary topology with Borel opens. BorelTails, BorelDiagram and
  BorelReductions give `borel_scheepers_diagram`, the Borel collapse of
  Problem 2.1, and the remaining reductions. FiniteImages and BorelImages give
  the Baire-image characterizations and `borel_menger_countability_iff` for
  Problem 3.4. There is no consistency claim.
* Figure 3 is completed by `critical_gerlitsNagy`, `critical_sOne_omega_omega`,
  `critical_rothberger`, and the eleven Borel critical equalities in
  BorelCardinals. The new lower bounds use pseudointersections and common
  matches. The upper bounds take real copies of witnessing families.
* In §2, `hurewicz_iff_sigmaCompact_between` gives the Gδ hull criterion in
  locally compact Hausdorff spaces. The negative Fσδ case is covered below.
* For §§3.1–3.2, `ScaleSets.exists_real_sOne_gamma_gamma_cardinal_tower`
  gives size 𝔱. The two-choice update is
  `exists_real_uTwo_gamma_gamma_cardinal_bounding`, of size 𝔟 with Hurewicz
  finite powers. `exists_real_sFinite_omega_omega_cardinal_cof` gives size
  cf(𝔡) with Menger finite powers. `exists_real_sOne_gamma_open_direct` gives
  a single direct construction of size 𝔡 with single γ-to-open selection,
  Menger and failure of Hurewicz. It has Menger finite powers when 𝔡 is regular.
  There is no unconditional assertion of size 𝔡 with Menger finite powers.
* The field and additive group examples are
  `ScaleSets.exists_real_hurewicz_subfield` and
  `ScaleSets.exists_real_hurewicz_subgroup`, each of size 𝔟, with Hurewicz
  finite powers, no nonempty perfect subset and failure of σ-compactness.
  The Mycielski embedding strengthens the existing binary-tree conclusion
  using the private level construction of Deklan Webster in BiconnectedGroups.
* No historical query was declared currently open. The negative consistency
  side of Update 2 and other forcing assertions are outside this task.

## An Fσδ set witnessing the failure of separation

This proves the negation of TBE-OP-0395. The result under 𝔟 = 𝔡 is attributed
to Banakh and Zdomskyy in Update 1 of the selection survey.

Here is a direct argument avoiding any extra hypothesis. Work in binary sequences,
partitioning the positions into infinitely many infinite rows. Let B consist of all
sequences with only finitely many ones in each row. This is Fσδ by imposing for
each row the existence of a bound beyond which all of its entries are zero.

For each index a < b fix a labeling ℓ_a of positions by ordinals below b. Whenever
a is countable every ordinal below a appears infinitely often in every row.
Fix an increasing unbounded b-scale f_a. Define K_a by two closed conditions:
  * labels ℓ_a(k) at occupied positions strictly decrease within each row,
  * at each occupied position k the number j of occupied positions below k satisfies
    k ≥ f_a(j).
Both conditions depend on finite tests. Each K_a is compact, and K_a ⊆ B by
well-foundedness. Take H = Fin ∪ ⋃_a K_a.

To prove Hurewicz, consider a continuous Baire image of H, taking increasing
majorants so every output is monotone. Use the finite-support prefix lemma for
a bound g(n) on the nth coordinate whenever there are at most n occupied positions
below g(n). Pick a with g(n)<f_a(n) infinitely often. On this infinite set every
point in Fin or any K_c for c≥a has the required sparse prefixes eventually, by
the second condition and the scale inequality. This gives an eventual bound on
that tail by monotonicity. Each earlier compact piece has a pointwise bound, so
fewer than b such bounds suffice, and they have a common eventual bound. Thus
every continuous Baire image is bounded.

Suppose K_n are compact subsets of B. Order pairs (n,F) with F a finite set of
positions by adjoining positions in row n, provided that F consists of occupied
positions in row n of some member of K_n. Regard larger sets as predecessors.
This relation is well-founded. An infinite strictly growing chain stays in one
row n and gives nested nonempty compact subsets of K_n requiring all the indicated
ones. Their common point would have infinitely many ones in row n. Extend the
relation to a well-order. Its type a is countable, so the ranks of all pairs may
be used as labels below a.

Given any starting bound N in row n, build a finite set F of occupied positions
in that row, successively adding a position k larger than all previous ones and at
least N and f_a(N+|F|). Use the label assigned to the current pair (n,F). As long
as F is contained in some member of K_n this is possible, and the rank strictly
decreases at the next step. Consequently the construction stops with F excluded
by K_n. Repeat for successive rows, each starting above all earlier positions.
At most N earlier positions precede a row starting at N, so the union of these
finite sets satisfies both conditions defining K_a. Its code misses every K_n.
Hence no σ-compact intermediate space exists. A Cantor embedding transfers the
example to ℝ, with Fσδ complexity preserved because the embedding has compact
domain and its range is closed.

The survey states the negative result under b=d. This argument does not use that
hypothesis. It concerns Fσδ supersets only. Gδ supersets still admit the hull
by the separately proved characterization.

Strengthening to all finite powers. Apply the sparse prefix argument to tuples, using
one tail for all coordinates of a tuple. Those tuples that are omitted have one
coordinate in one of fewer than b compact pieces. For a fixed such piece, optimize
each coordinate of the output over the whole compact factor. The coordinatewise
maximum is continuous in the remaining arguments by compactness. Apply the induction
hypothesis to this lower-dimensional function. There are fewer than b resulting
bounds, so one function bounds them all eventually. The real copy has the same
property by the product homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
