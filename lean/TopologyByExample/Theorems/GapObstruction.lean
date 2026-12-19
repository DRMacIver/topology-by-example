/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Spaces.GapWedge
public import TopologyByExample.Theorems.GapRecovery
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A paired obstruction to countable tightness

The value at the tip pair is adherent to the matched values but belongs
to the closure of no countable subfamily if either coordinate can be
recovered continuously from the other coordinate and the paired value.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Adapted by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FrechetGap

open Wedge

variable {ι E : Type} {L R : ι → Set E} {M Z : Type*} [TopologicalSpace M] [TopologicalSpace Z]

/-- A gap with a single stage covering any countable set of labels. -/
structure IsGap (L R : ι → Set E) : Prop where
  /-- Opposite sides have finite intersections. -/
  cross : ∀ i j, (L i ∩ R j).Finite
  /-- Any countable set is captured by one stage. -/
  cover : ∀ C : Set E, C.Countable → ∃ i, C ⊆ L i ∪ R i
  /-- Sets orthogonal to the respective sides cannot cover the ground set. -/
  gap : ∀ S T : Set E, (∀ i, (R i ∩ S).Finite) → (∀ i, (L i ∩ T).Finite) →
    ∃ d, d ∉ S ∧ d ∉ T

/-- A continuous test at the tip pair takes its value there in the closure of the matched values. -/
theorem IsGap.adherent (h : IsGap L R) (f : Wedge L R × Wedge L R → Z)
    (hf : ContinuousAt f (tip, tip)) :
    f (tip, tip) ∈ closure (range (fun d ↦ f (left d, right d))) := by
  apply mem_closure_iff.mpr
  intro U hu hU
  have hu' : f ⁻¹' U ∈ 𝓝 (tip, tip) := hf (hu.mem_nhds hU)
  rw [nhds_prod_eq] at hu'
  obtain ⟨V, hv, W, hw, hsub⟩ := mem_prod_iff.mp hu'
  obtain ⟨V', hv', hvo, hvt⟩ := mem_nhds_iff.mp hv
  obtain ⟨W', hw', hwo, hwt⟩ := mem_nhds_iff.mp hw
  obtain ⟨d, hd, hd'⟩ := h.gap _ _ (hvo hvt).1 (hwo hwt).2
  exact ⟨_, hsub (a := (left d, right d)) ⟨hv' (not_not.mp hd), hw' (not_not.mp hd')⟩,
    mem_range_self d⟩

private theorem missed {e : Wedge L R → M} (he : IsEmbedding e)
    {q : E → Wedge L R} {S : Set E} (hc : IsClosed (q '' S)) (ht : tip ∉ q '' S) :
    e tip ∉ closure ((fun d ↦ e (q d)) '' S) := by
  have h : tip ∉ closure (q '' S) := by rwa [hc.closure_eq]
  rw [he.closure_eq_preimage_closure_image, image_image] at h
  exact h

/-- A paired test with continuous recovery in both directions forces uncountable tightness.
The ambient spaces need not satisfy any separation axiom. -/
theorem IsGap.obstruction (h : IsGap L R) {e : Wedge L R → M} (he : IsEmbedding e)
    (f : Wedge L R × Wedge L R → Z) (hf : ContinuousAt f (tip, tip))
    (g k : M × Z → M) (hg : ContinuousAt g (e tip, f (tip, tip)))
    (hk : ContinuousAt k (e tip, f (tip, tip)))
    (hg0 : g (e tip, f (tip, tip)) = e tip) (hk0 : k (e tip, f (tip, tip)) = e tip)
    (hg' : ∀ d, g (e (right d), f (left d, right d)) = e (left d))
    (hk' : ∀ d, k (e (left d), f (left d, right d)) = e (right d))
    (hm : ∀ d, f (tip, tip) ∉ closure ({f (left d, right d)} : Set Z)) :
    ¬ CountablyTightSpace Z := by
  intro ht
  let w (d : E) := f (left d, right d)
  obtain ⟨C, hC, hc, hc'⟩ := ht.out (range w) _ (h.adherent f hf)
  have pick (z : C) : ∃ d : E, w d = z.val := hC z.property
  choose d hd using pick
  have : Countable C := hc
  obtain ⟨i, hi⟩ := h.cover (range d) (countable_range d)
  have hsub : C ⊆ w '' L i ∪ w '' R i := by
    rw [← image_union]
    intro z hz
    exact ⟨d ⟨z, hz⟩, hi (mem_range_self _), hd ⟨z, hz⟩⟩
  have hc'' := closure_mono hsub hc'
  rw [closure_union] at hc''
  rcases hc'' with ha | hb
  · have hr := Test.converges (L := L) (R := R) (q := right) (F := L)
      (fun _ ho h' ↦ (ho h').2) i
    refine avoids (e ∘ right) w (e tip) _ (L i) hm
      ((he.continuous.tendsto tip).comp hr) g hg hg0 ?_ ha
    simp only [Function.comp_apply, w, hg']
    exact missed he (left_closed h.cross i) (by simp)
  · have hl := Test.converges (L := L) (R := R) (q := left) (F := R)
      (fun _ ho h' ↦ (ho h').1) i
    refine avoids (e ∘ left) w (e tip) _ (R i) hm
      ((he.continuous.tendsto tip).comp hl) k hk hk0 ?_ hb
    simp only [Function.comp_apply, w, hk']
    exact missed he (right_closed h.cross i) (by simp)

/-- The common point is genuinely nonisolated. -/
theorem IsGap.nonisolated (h : IsGap L R) : ¬ IsOpen ({tip} : Set (Wedge L R)) := by
  intro ho
  have hm := h.adherent id continuousAt_id
  obtain ⟨_, ⟨hx, _⟩, d, rfl⟩ := mem_closure_iff.mp hm _
    (ho.prod ho) (show (tip, tip) ∈ ({tip} : Set (Wedge L R)) ×ˢ {tip} from ⟨rfl, rfl⟩)
  cases (show left d = (tip : Wedge L R) from hx)

/-- The matched pairs witness failure of countable tightness in the square itself. -/
theorem IsGap.square (h : IsGap L R) : ¬ CountablyTightSpace (Wedge L R × Wedge L R) := by
  refine h.obstruction IsEmbedding.id id continuousAt_id (fun u ↦ u.2.1) (fun u ↦ u.2.2)
    continuous_snd.fst.continuousAt continuous_snd.snd.continuousAt rfl rfl
    (fun _ ↦ rfl) (fun _ ↦ rfl) ?_
  intro d
  rw [isClosed_singleton.closure_eq]
  simp

/-- No gap wedge embeds in a countably tight group, even without ambient separation. -/
theorem IsGap.no_embedding (h : IsGap L R) {G : Type*} [TopologicalSpace G] [Group G]
    [IsTopologicalGroup G] [CountablyTightSpace G] {e : Wedge L R → G} (he : IsEmbedding e) :
    False := by
  let f : Wedge L R × Wedge L R → G := fun u ↦ (e u.1)⁻¹ * e u.2
  have hf : Continuous f := (he.continuous.comp continuous_fst).inv.mul
    (he.continuous.comp continuous_snd)
  refine h.obstruction he f hf.continuousAt (fun u ↦ u.1 * u.2⁻¹) (fun u ↦ u.1 * u.2)
    (continuous_fst.mul continuous_snd.inv).continuousAt
    (continuous_fst.mul continuous_snd).continuousAt
    (by simp [f]) (by simp [f]) (by intro d; simp [f]) (by intro d; simp [f])
    ?_ inferInstance
  intro d
  have hne : left d ∉ closure ({right d} : Set (Wedge L R)) := by
    rw [isClosed_singleton.closure_eq]
    simp
  rw [he.closure_eq_preimage_closure_image, image_singleton] at hne
  exact avoids_singleton (fun z ↦ e (left d) * z) (continuous_const.mul continuous_id)
    (by simp [f]) (by simp [f]) hne

end TopologyByExample.FrechetGap
