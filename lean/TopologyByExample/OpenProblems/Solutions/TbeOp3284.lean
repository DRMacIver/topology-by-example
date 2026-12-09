/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Solutions.KorovinOrbits.Korovin
public import TopologyByExample.OpenProblems.Solutions.KorovinOrbits.KorovinExists
public import TopologyByExample.OpenProblems.Solutions.KorovinOrbits.BetaAvoid
public import TopologyByExample.OpenProblems.Solutions.KorovinOrbits.BetaPair
public import TopologyByExample.OpenProblems.Solutions.KorovinOrbits.Product

/-!
# Two pseudocompact quasitopological groups with a non-pseudocompact product

Problem TBE-OP-3284 (Arhangel'skii–Hušek) asks whether the product of two pseudocompact
Tychonoff quasitopological groups is pseudocompact. The answer is no, in ZFC: this is Example 8 of

C. Hernández, M. Tkachenko, *Three examples of pseudocompact quasitopological groups*,
Topology Appl. 153 (2006) 3615–3620, doi:10.1016/j.topol.2006.03.023,

which answers in the negative Question 8 of A. V. Arhangel'skii, M. Hušek, *Extensions of
topological and semitopological groups and the product operation*, Comment. Math. Univ. Carolin.
42 (2001) 173–186. That question asks whether products of pseudocompact semitopological groups
are pseudocompact (all spaces Tychonoff); two quasitopological factors answer it.

## The construction

Take subspaces `X`, `Y` of `βℕ` containing `ℕ`, meeting only in `ℕ`, with `X^ℕ` and `Y^ℕ`
countably compact; take a Boolean group `G` and Korovin mappings `f_X : G → X`, `f_Y : G → Y`.
The two Korovin groups (`G` with the topologies induced by the orbit maps) are pseudocompact
Tychonoff quasitopological groups, and their product maps continuously onto `X × Y`, which is
not pseudocompact. This is the plan of Example 8.

## What follows the paper and what does not

* The overall plan and the final step (`KorovinOrbits/Product.lean`) follow Example 8.
* The pair `X`, `Y` (`KorovinOrbits/BetaAvoid.lean`, `KorovinOrbits/BetaPair.lean`) is built by
  an ultrafilter-limit variant of the paper's Lemma 4 and a single recursion of length `2 ^ 𝔠`
  in place of its Lemma 5; this arrangement is our own, not the paper's.
* Existence of Korovin mappings (`KorovinOrbits/KorovinExists.lean`) is Korovin's theorem, cited
  as Theorem 2 of the paper from A. V. Korovin, Comment. Math. Univ. Carolin. 33 (1992) 335–343.
  Korovin's paper was not read; the proof here is a reconstruction by transfinite recursion, for
  a group of cardinality `2 ^ 𝔠` instead of `𝔠`.
* Pseudocompactness of the Korovin groups (`KorovinOrbits/Feeble.lean`,
  `KorovinOrbits/Korovin.lean`) is proved directly through feeble compactness. The paper instead
  uses a Gleason-type factorization theorem (its Theorem 1, proved in M. G. Tkachenko, Comment.
  Math. Univ. Carolin. 22 (1981) 819–841, which was not read).

Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3284

open TopologyByExample.OpenProblems.Solutions.KorovinOrbits TopologyByExample.OpenProblems

/-- The free Boolean group used for both factors. -/
abbrev Grp : Type := FreeBoolean (2 ^ 𝔠 : Cardinal.{0}).ord.ToType

/-- A Korovin group over a subspace of `βℕ` that contains `ℕ` and has a countably compact
countable power is a pseudocompact Tychonoff quasitopological group, and evaluation at the
identity maps it continuously onto the subspace. -/
theorem korovin_factor {Z : Set (Ultrafilter ℕ)} (hZ : range pure ⊆ Z)
    (hc : CountablyCompactSpace (ℕ → Z)) :
    ∃ f : Grp → Z, IsQuasitopologicalGroup (KorovinGroup f) ∧ T35Space (KorovinGroup f) ∧
      PseudocompactSpace (KorovinGroup f) ∧
      Continuous (fun a : KorovinGroup f ↦ f (KorovinGroup.toGroup f a)) ∧
      Function.Surjective f := by
  have : Nonempty Z := ⟨⟨pure 0, hZ ⟨0, rfl⟩⟩⟩
  have hcard : #Z ≤ 2 ^ 𝔠 := by
    calc #Z ≤ #(Ultrafilter ℕ) := mk_subtype_le _
      _ = 2 ^ 𝔠 := by rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  obtain ⟨f, hf⟩ := exists_isKorovin_freeBoolean hcard
  have hne : (⟨pure 0, hZ ⟨0, rfl⟩⟩ : Z) ≠ ⟨pure 1, hZ ⟨1, rfl⟩⟩ := fun h ↦
    absurd (Ultrafilter.pure_injective (congrArg Subtype.val h)) (by decide)
  have : T35Space (Grp → Z) :=
    (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal).t35Space
  exact ⟨f, KorovinGroup.isQuasitopologicalGroup f FreeBoolean.mul_self,
    KorovinGroup.t35Space hf hne, KorovinGroup.pseudocompactSpace hf hc,
    KorovinGroup.continuous_eval f, KorovinGroup.surjective_of_isKorovin hf⟩

/-- **TBE-OP-3284 is answered negatively** (Hernández–Tkachenko, Example 8): there are two
pseudocompact Tychonoff quasitopological groups whose product is not pseudocompact. -/
theorem disproved :
    ¬ RecentProgress2.ArhangelskiiHusekProductPseudocompactQuasitopologicalGroups := by
  intro hP
  obtain ⟨X, Y, hX, hY, hXY, hcX, hcY⟩ := exists_pair_of_avoid exists_mapClusterPt_avoiding
  obtain ⟨fX, hqX, htX, hpX, hevX, hsX⟩ := korovin_factor hX hcX
  obtain ⟨fY, hqY, htY, hpY, hevY, hsY⟩ := korovin_factor hY hcY
  have hprod := hP (KorovinGroup fX) (KorovinGroup fY) hqX htX hpX hqY htY hpY
  refine not_pseudocompactSpace_prod hX hY hXY ?_
  exact PseudocompactSpace.of_surjective
    (f := fun z : KorovinGroup fX × KorovinGroup fY ↦
      (fX (KorovinGroup.toGroup fX z.1), fY (KorovinGroup.toGroup fY z.2)))
    ((hevX.comp continuous_fst).prodMk (hevY.comp continuous_snd))
    (fun w ↦ by
      obtain ⟨a, ha⟩ := hsX w.1
      obtain ⟨b, hb⟩ := hsY w.2
      exact ⟨((KorovinGroup.toGroup fX).symm a, (KorovinGroup.toGroup fY).symm b),
        Prod.ext (by simpa using ha) (by simpa using hb)⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp3284
