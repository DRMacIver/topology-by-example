/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AttachedLineParacompact
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Submetrizable
import all TopologyByExample.Theorems.CutPointExamples
import TopologyByExample.Theorems.LeafBundle031

/-!
# Separation and local π-bases after attaching real lines

Only the intersection of each line with the zero section needs to be
coordinated in a Gδ presentation. The punctured lines, meanwhile,
provide countable local π-bases even at points of the zero section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

/-- Attaching lines preserves and reflects perfect normality. -/
theorem perfectlyNormalSpace_iff :
    PerfectlyNormalSpace (AttachedLines X) ↔ PerfectlyNormalSpace X := by
  refine ⟨fun _ ↦ closedEmbedding.isInducing.perfectlyNormalSpace, fun _ ↦ ?_⟩
  have : NormalSpace (AttachedLines X) := normal
  refine ⟨fun F hf ↦ ?_⟩
  obtain ⟨W, hw, he⟩ :=
    isGδ_iff_eq_iInter_nat.mp (hf.preimage continuous_zeroSection).isGδ
  choose U hu heq using fun x ↦ isGδ_iff_eq_iInter_nat.mp
    (((hf.preimage (continuous_line x)).union (isClosed_singleton (x := 0))).isGδ)
  have hz (x n) : 0 ∈ U x n :=
    mem_iInter.mp ((heq x) ▸ (show 0 ∈ line x ⁻¹' F ∪ {0} from Or.inr rfl)) n
  let V (n : ℕ) := {p : AttachedLines X | p.height ∈ U p.base n ∧
    (p.height ≠ 0 ∨ p.base ∈ W n)}
  refine isGδ_iff_eq_iInter_nat.mpr ⟨V, ?_, ?_⟩
  · intro n
    refine open_iff.mpr ⟨?_, fun x ↦ ?_⟩
    · simpa [V, preimage, zeroSection, hz] using hw n
    by_cases h : x ∈ W n
    · simpa [V, preimage, line, h] using hu x n
    simpa [V, preimage, line, h, sdiff_eq, inter_def, compl_def] using
      (hu x n).sdiff (isClosed_singleton (x := 0))
  ext ⟨x, t⟩
  by_cases ht : t = 0
  · subst t
    change x ∈ zeroSection ⁻¹' F ↔ _
    rw [he]
    simp [V, hz]
  change t ∈ line x ⁻¹' F ↔ _
  have h : t ∈ line x ⁻¹' F ↔ t ∈ ⋂ n, U x n := by rw [← heq]; simp [ht]
  simpa [V, ht] using h

/-- A point is specified by its projection and its height. -/
theorem gdeltaPoints_iff :
    (∀ p : AttachedLines X, IsGδ ({p} : Set (AttachedLines X))) ↔
      ∀ x : X, IsGδ ({x} : Set X) := by
  constructor
  · intro h x
    simpa [preimage, zeroSection] using
      (h (zeroSection x)).preimage continuous_zeroSection
  rintro h ⟨x, t⟩
  have he : ({line x t} : Set (AttachedLines X)) = base ⁻¹' {x} ∩ height ⁻¹' {t} := by
    ext ⟨y, s⟩
    simp [line]
  rw [show (⟨x, t⟩ : AttachedLines X) = line x t from rfl, he]
  exact ((h x).preimage continuous_base).inter (isClosed_singleton.isGδ.preimage continuous_height)

private theorem via_metric {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [MetrizableSpace B] {f : A → B} (hf : Continuous f) (hi : Function.Injective f) :
    SubmetrizableSpace A := by
  refine ⟨_, continuous_iff_le_induced.mp hf, ?_⟩
  let : TopologicalSpace A := induced f inferInstance
  exact (IsEmbedding.induced hi).metrizableSpace

universe u

private theorem to_metric {A : Type u} [t : TopologicalSpace A] (h : SubmetrizableSpace A) :
    ∃ (B : Type u) (_ : TopologicalSpace B) (_ : MetrizableSpace B) (f : A → B),
      Continuous f ∧ Function.Injective f := by
  obtain ⟨s, hs, hm⟩ := h.exists_metrizable_le
  exact ⟨A, s, hm, id, @continuous_id_of_le A t s hs, Function.injective_id⟩

/-- Any coarser metrizable topology on the base gives one on the space with lines. -/
theorem submetrizableSpace_iff :
    SubmetrizableSpace (AttachedLines X) ↔ SubmetrizableSpace X := by
  constructor
  · intro h
    obtain ⟨B, t, hm, f, hf, hi⟩ := to_metric h
    exact via_metric (hf.comp continuous_zeroSection) (hi.comp closedEmbedding.injective)
  intro h
  obtain ⟨B, t, hm, f, hf, hi⟩ := to_metric h
  refine via_metric ((hf.comp continuous_base).prodMk continuous_height) ?_
  rintro ⟨x, s⟩ ⟨y, r⟩ he
  simpa [Function.comp_def, hi.eq_iff] using he

/-- Puncture the elements of a countable basis on the line through the point. -/
theorem countablePiCharacter : CountablePiCharacter (AttachedLines X) := by
  obtain ⟨B, hb, _, hB⟩ := exists_countable_basis ℝ
  constructor
  rintro ⟨x, t⟩
  let V (U : Set ℝ) := {p : AttachedLines X | p.base = x ∧ p.height ≠ 0} ∩ height ⁻¹' U
  let C := {U ∈ B | t ∈ U}
  refine ⟨V '' C, ⟨?_, ?_⟩, (hb.mono (show C ⊆ B from fun _ h ↦ h.1)).image _⟩
  · rintro _ ⟨U, ⟨hu, ht⟩, rfl⟩
    have ho := hB.isOpen hu
    refine ⟨(open_punctured x).inter (ho.preimage continuous_height), ?_⟩
    by_contra hn
    have hs : U = {0} := by
      have he (a : ℝ) (ha : a ∈ U) : a = 0 :=
        by_contra fun h ↦ hn ⟨line x a, ⟨rfl, h⟩, ha⟩
      exact eq_singleton_iff_unique_mem.mpr ⟨he t ht ▸ ht, he⟩
    exact not_isOpen_singleton _ (hs ▸ ho)
  intro U ho hu
  obtain ⟨W, hw, ht, hs⟩ := hB.exists_subset_of_mem_open
    (show t ∈ line x ⁻¹' U from hu) (ho.preimage (continuous_line x))
  refine ⟨V W, ⟨W, ⟨hw, ht⟩, rfl⟩, ?_⟩
  rintro ⟨y, a⟩ ⟨⟨rfl, _⟩, ha⟩
  exact hs ha

end TopologyByExample.AttachedLines
