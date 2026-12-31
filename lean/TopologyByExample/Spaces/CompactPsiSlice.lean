/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPsiTest
public import TopologyByExample.Theorems.AlphaPsiFrechet
public import TopologyByExample.Spaces.PairAlphaSlice
public import TopologyByExample.Spaces.PsiExamples

/-!
# A compact Fréchet space with the fourth but not the third α-property

Use one label of a sliced maximal almost disjoint family for the tips
of a Ψ-space. The other label supplies both a selection principle and
an obstruction to stronger selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Alpha.Slice

open MADSlicing Orthogonal

/-- The zero-labelled almost disjoint family, indexed by its members. -/
def family : PsiPartitions.Data (part 0) where
  trace := Subtype.val
  infinite i := labelledFamily.maximal.infinite_members _ i.property.1
  finite := fun {i j} h ↦ labelledFamily.maximal.finite_inter i.property.1 j.property.1
    (fun he ↦ h (Subtype.ext he))

theorem family_range : range family.trace = part 0 := Subtype.range_val

/-- The Ψ-space before adding the point at infinity. -/
abbrev Ground := family.Space

/-- The two trace conditions ensure Fréchet selection at infinity. -/
theorem compact_frechet : FrechetUrysohnSpace (OnePoint Ground) := by
  change FrechetUrysohnSpace (OnePoint (PsiSpace (range family.trace)))
  rw [family_range]
  exact Psi.frechet_pair (by rw [← family_range]; exact family.almostDisjoint)
    (pair (n := 1) zero_ne_one)

/-- The compact space has the fourth α-property. -/
theorem compact_four : Space .four (OnePoint Ground) := by
  rw [Psi.space_iff family.almostDisjoint, family_range]
  exact four

/-- No converging set can meet infinitely many one-labelled rows infinitely. -/
theorem compact_not_three : ¬Space .three (OnePoint Ground) := by
  rw [Psi.space_iff family.almostDisjoint, family_range]
  exact not_three

/-- A one-labelled branch disproves maximality of the zero-labelled family. -/
theorem not_pseudocompact : ¬PseudocompactSpace Ground := by
  intro h
  have hm := family.pseudocompactSpace_iff.mp h
  rw [family_range] at hm
  have hp := pair (m := 0) (n := 1) zero_ne_one
  obtain ⟨b, hb⟩ := hp.many.nonempty
  obtain ⟨a, ha, hi⟩ := hm.meets_infinite b (hp.infinite b hb)
  exact hi (by rw [inter_comm]; exact hp.orthogonal b hb a ha)

/-- A positive set has uncountably many infinite traces of every label.
Removing an enumeration would give a positive pseudointersection missing
one label entirely. -/
theorem uncountable_trace {T : Set ℕ} (hT : Positive labelledFamily.family T) (m : ℕ) :
    ¬(trace (part m) T).Countable := by
  intro hc
  have hp : (trace (part m) T).Infinite := labelledFamily.captures m T (subset_univ _) hT
  obtain ⟨f, hf⟩ := hc.exists_eq_range hp.nonempty
  have hs (n) : f n ∈ trace (part m) T := hf.symm ▸ mem_range_self n
  let F (n : ℕ) := f '' Iic n
  let Q (n : ℕ) := T \ ⋃₀ F n
  have hq : Antitone Q := fun _ _ h ↦
    sdiff_subset_sdiff_right (sUnion_mono (image_mono (Iic_subset_Iic.mpr h)))
  have ha (n) : Positive labelledFamily.family (Q n) := by
    refine hT.sdiff_sUnion labelledFamily.maximal.toIsAlmostDisjointFamily
      ((finite_Iic n).image _) ?_
    rintro _ ⟨i, _, rfl⟩
    exact (hs i).1.1
  obtain ⟨S, hS, hpos, hSQ⟩ :=
    (positivePCollection_of_maximal labelledFamily.maximal).exists_subset_first hq ha
  obtain ⟨a, ha, hinf⟩ := (labelledFamily.captures m S (subset_univ _) hpos).nonempty
  have ht : a ∈ trace (part m) T := ⟨ha,
    hinf.mono (inter_subset_inter_right _ (hS.trans sdiff_subset))⟩
  obtain ⟨n, rfl⟩ := hf ▸ ht
  refine hinf ((hSQ n).subset fun x hx ↦ ⟨hx.2, fun hy ↦ hy.2 ?_⟩)
  exact ⟨f n, mem_image_of_mem f (show n ∈ Iic n from mem_Iic.mpr le_rfl), hx.1⟩

private theorem positive : Positive labelledFamily.family univ :=
  positive_univ labelledFamily.maximal.toIsAlmostDisjointFamily labelledFamily.infinite

/-- The uncountably many tips give a non-Lindelöf example. -/
theorem uncountable : Uncountable (part 0) := by
  refine ⟨fun h ↦ uncountable_trace positive 0 ?_⟩
  exact (countable_coe_iff.mp h).mono fun _ ha ↦ ha.1

/-- No countably infinite set of tips can be separated from its complement. -/
theorem not_pseudonormal : ¬PseudonormalSpace Ground := by
  intro h
  have := uncountable
  let f := Infinite.natEmbedding (part 0)
  obtain ⟨Z, hZ, hs⟩ := family.pseudonormalSpace_iff.mp h _ (countable_range f)
  have hi : (trace (part 0) Z).Infinite := by
    have hj : Function.Injective (family.trace ∘ f) := family.injective.comp f.injective
    refine (infinite_range_of_injective hj).mono ?_
    rintro _ ⟨n, rfl⟩
    exact ⟨(f n).property, (family.infinite _).inter_of_finite_sdiff
      (hZ _ (mem_range_self n))⟩
  have hp : Positive (part 0) Z := hi
  apply uncountable_trace (hp.family_mono fun _ ha ↦ ha.1) 0
  refine (countable_range (family.trace ∘ f)).mono ?_
  rintro a ⟨ha, haZ⟩
  have hm : (⟨a, ha⟩ : part 0) ∈ range f := by_contra fun hn ↦ haZ (hs _ hn)
  obtain ⟨n, hn⟩ := hm
  exact ⟨n, congrArg family.trace hn⟩

end TopologyByExample.Alpha.Slice
