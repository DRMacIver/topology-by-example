/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSupportHomotopy
import TopologyByExample.Theorems.RelativeSpecialization

/-!
# Homotopy classes of maps into finite support extensions

When the original space is totally separated, two maps are homotopic exactly when
their differing values involve only finitely many labels locally in the source.
Necessity uses the compact tracks of a homotopy and the open charts. For sufficiency,
replace two distinct values by the vertex indexed by the union of their supports.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.FiniteSupportExtension

open scoped unitInterval

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]


/-- Locally on the domain the disagreements use only a fixed finite set of labels. -/
@[expose] def LocallyFiniteChanges (f g : Y → FiniteSupportExtension X) : Prop :=
  ∀ y, ∃ A : Finset X, ∀ᶠ z in 𝓝 y, f z ≠ g z → support (f z) ⊆ A ∧ support (g z) ⊆ A

variable [TotallySeparatedSpace X]

private theorem supports_of_ne {C : Set (FiniteSupportExtension X)} (hc : IsPreconnected C)
    {A : Finset X} (ha : C ⊆ chart A) {u v : FiniteSupportExtension X}
    (hu : u ∈ C) (hv : v ∈ C) (hne : u ≠ v) : support u ⊆ A := by
  cases u with
  | base x =>
    exact Finset.singleton_subset_iff.mpr (by_contra fun hx ↦
      hne (eq_of_preconnected_in_chart hc ha hu hx hv).symm)
  | vertex F => exact vertex_mem_chart.mp (ha hu)

/-- A homotopy changes only finitely many labels near any point of the domain. -/
theorem changes_of_homotopic {f g : C(Y, FiniteSupportExtension X)} (h : f.Homotopic g) :
    LocallyFiniteChanges f g := by
  obtain ⟨H⟩ := h
  intro y
  obtain ⟨A, hA⟩ := exists_chart
    ((isCompact_univ.prod (isCompact_singleton (x := y))).image H.continuous)
  obtain ⟨U, V, -, hv, hu, hy, huv⟩ := generalized_tube_lemma isCompact_univ
    (isCompact_singleton (x := y)) ((isOpen_chart A).preimage H.continuous)
    (image_subset_iff.mp hA)
  refine ⟨A, ?_⟩
  filter_upwards [hv.mem_nhds (hy (mem_singleton y))] with z hz
  intro hne
  let p (t : I) := H (t, z)
  have hc : IsPreconnected (range p) :=
    isPreconnected_range (H.continuous.comp (continuous_id.prodMk continuous_const))
  have ha : range p ⊆ chart A := by
    rintro _ ⟨t, rfl⟩
    exact huv (show (t, z) ∈ U ×ˢ V from ⟨hu trivial, hz⟩)
  have hf : f z ∈ range p := ⟨0, H.apply_zero z⟩
  have hg : g z ∈ range p := ⟨1, H.apply_one z⟩
  exact ⟨supports_of_ne hc ha hf hg hne, supports_of_ne hc ha hg hf hne.symm⟩

private theorem eventually_subset (f : C(Y, FiniteSupportExtension X)) (y : Y) (A : Finset X) :
    ∀ᶠ z in 𝓝 y, support (f z) ⊆ A → support (f z) ⊆ support (f y) := by
  let B : Set X := (A : Set X) \ (support (f y) : Set X)
  have ho := isOpen_support_subset
    ((A.finite_toSet.subset (show B ⊆ (A : Set X) from sdiff_subset)).isClosed.isOpen_compl)
  have hm : (support (f y) : Set X) ⊆ Bᶜ := fun _ hx h ↦ h.2 hx
  filter_upwards [f.continuous.continuousAt.preimage_mem_nhds (ho.mem_nhds hm)] with z hz ha
  exact fun x hx ↦ by_contra fun he ↦ hz hx ⟨ha hx, he⟩

open scoped Classical in
private def merge (u v : FiniteSupportExtension X) : FiniteSupportExtension X :=
  if u = v then u else vertex (support u ∪ support v)

omit [TotallySeparatedSpace X] in
private theorem merge_left (u v : FiniteSupportExtension X) : u ⤳ merge u v := by
  classical
  unfold merge
  split
  · exact specializes_refl _
  · exact specializes_vertex Finset.subset_union_left

omit [TotallySeparatedSpace X] in
private theorem merge_right (u v : FiniteSupportExtension X) : v ⤳ merge u v := by
  classical
  unfold merge
  split
  · subst v
    exact specializes_refl _
  · exact specializes_vertex Finset.subset_union_right

omit [TopologicalSpace X] [TotallySeparatedSpace X] in
private theorem pinned {x : X} {z : FiniteSupportExtension X}
    (hz : z ∈ range base) (hs : support z ⊆ support (base x)) : z = base x := by
  obtain ⟨u, rfl⟩ := hz
  exact congrArg base (Finset.mem_singleton.mp (hs (Finset.mem_singleton_self _)))

private theorem continuous_merge {f g : C(Y, FiniteSupportExtension X)}
    (h : LocallyFiniteChanges f g) : Continuous fun y ↦ merge (f y) (g y) := by
  classical
  refine continuous_def.mpr fun U ho ↦ isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  change merge (f y) (g y) ∈ U at hy
  obtain ⟨A, ha⟩ := h y
  have hf := (merge_left (f y) (g y)).mem_open ho hy
  by_cases hb : ∃ x, merge (f y) (g y) = base x
  · obtain ⟨x, he⟩ := hb
    have hfg : f y = g y := by
      unfold merge at he
      split at he
      · assumption
      · contradiction
    have hx : f y = base x := by simpa [merge, ← hfg] using he
    have hr : IsOpen (range (base : X → _)) := isOpenEmbedding_base.isOpen_range
    filter_upwards [ha, eventually_subset f y A, eventually_subset g y A,
      f.continuous.continuousAt.preimage_mem_nhds (hr.mem_nhds ⟨x, hx.symm⟩),
      g.continuous.continuousAt.preimage_mem_nhds (hr.mem_nhds ⟨x, hx.symm.trans hfg⟩),
      f.continuous.continuousAt.preimage_mem_nhds (ho.mem_nhds hf)] with z hz hu hv hu' hv' hz'
    have heq : f z = g z := by
      by_contra hn
      rw [← hfg, hx] at hv
      rw [hx] at hu
      exact hn ((pinned hu' (hu (hz hn).1)).trans (pinned hv' (hv (hz hn).2)).symm)
    simpa only [mem_preimage, merge, ite_eq_left heq] using hz'
  have hvis : vertex (support (f y) ∪ support (g y)) ∈ U := by
    by_cases he : f y = g y
    · rw [← he] at hy hb ⊢
      simp only [merge, ite_true] at hy hb
      cases hu : f y with
      | base x => exact (hb ⟨x, hu⟩).elim
      | vertex F => simpa [hu] using hy
    simpa [merge, he] using hy
  filter_upwards [ha, eventually_subset f y A, eventually_subset g y A,
    f.continuous.continuousAt.preimage_mem_nhds (ho.mem_nhds hf)] with z hz hu hv hz'
  change merge (f z) (g z) ∈ U
  unfold merge
  split
  · exact hz'
  · rename_i hn
    exact (isOpen_iff.mp ho).2 _ hvis _ (Finset.union_subset_union
      (hu (hz hn).1) (hv (hz hn).2))

/-- The finite changes condition gives a homotopy fixing any set of coincidences. -/
theorem homotopicRel_of_changes {f g : C(Y, FiniteSupportExtension X)}
    (h : LocallyFiniteChanges f g) {S : Set Y} (he : EqOn f g S) : f.HomotopicRel g S := by
  let u : C(Y, FiniteSupportExtension X) := ⟨_, continuous_merge h⟩
  have hf : EqOn f u S := by
    intro y hy
    change f y = merge (f y) (g y)
    simp [merge, he hy]
  exact (SpecializationContractions.homotopicRel_of_specializes
    (fun y ↦ merge_left (f y) (g y)) hf).trans
    (SpecializationContractions.homotopicRel_of_specializes
      (fun y ↦ merge_right (f y) (g y)) (he.symm.trans hf)).symm

/-- A local classification of unbased homotopy classes, for arbitrary domains. -/
theorem homotopic_iff (f g : C(Y, FiniteSupportExtension X)) :
    f.Homotopic g ↔ LocallyFiniteChanges f g :=
  ⟨changes_of_homotopic, fun h ↦ (homotopicRel_of_changes h (S := ∅) (by simp)).homotopic⟩

/-- Relative homotopy of maps into the extension only adds the condition of agreement. -/
theorem homotopicRel_iff (f g : C(Y, FiniteSupportExtension X)) (S : Set Y) :
    f.HomotopicRel g S ↔ f.Homotopic g ∧ EqOn f g S :=
  ⟨fun h ↦ ⟨h.homotopic, fun _ hx ↦ h.fst_eq_snd hx⟩,
    fun h ↦ homotopicRel_of_changes (changes_of_homotopic h.1) h.2⟩

end TopologyByExample.FiniteSupportExtension
