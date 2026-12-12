/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Kulesza.Metrizable
public import TopologyByExample.Theorems.ClopenComposition

/-!
# Discontinuity of composition on Kulesza's space

After an initial segment of zeroes we can interchange zero and a successor
ordinal without affecting the codes for limit ordinals. This gives an orbit
escaping every compact set in every neighbourhood of each of its points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

private noncomputable def origin : KuleszaSpace :=
  ⟨fun _ ↦ ⊥, not_isSuccLimit_bot, fun _ hk ↦ (not_isSuccLimit_bot hk).elim⟩

open Classical in
private noncomputable def flip (b : OmegaOne) := Equiv.swap (⊥ : OmegaOne) (succ b)

private theorem continuous_flip (b : OmegaOne) : Continuous (flip b) := by
  classical
  rw [continuous_iff_continuousAt]
  intro y
  by_cases hy : y ∈ ({⊥, succ b} : Set OmegaOne)
  · have ho : IsOpen ({y} : Set OmegaOne) := by
      apply SuccOrder.isOpen_singleton_of_not_isSuccLimit
      rcases hy with rfl | hy
      · exact not_isSuccLimit_bot
      · rw [show y = succ b from hy]
        exact not_isSuccLimit_succ _
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp ho, tendsto_pure_left]
    exact fun _ h ↦ mem_of_mem_nhds h
  · apply continuousAt_id.congr
    filter_upwards [(isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds
      (show y ∈ ({⊥, succ b}ᶜ : Set OmegaOne) from hy)] with z hz
    exact (Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (Or.inl h)) (fun h ↦ hz (Or.inr h))).symm

private theorem flip_limit (b : OmegaOne) {t : OmegaOne} (ht : IsSuccLimit t) :
    flip b t = t := by
  classical
  apply Equiv.swap_apply_of_ne_of_ne
  · rintro rfl
    exact not_isSuccLimit_bot ht
  · rintro rfl
    exact not_isSuccLimit_succ _ ht

private theorem flip_twice (b t : OmegaOne) : flip b (flip b t) = t :=
  open Classical in DFunLike.congr_fun (Equiv.swap_swap (⊥ : OmegaOne) (succ b)) t

open Classical in
private noncomputable def raw (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) (i : ℕ) :=
  if x ∈ nbhd m origin ∧ i = m then flip b (x.val i) else x.val i

private theorem raw_limit (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) (i : ℕ) :
    IsSuccLimit (raw m b x i) ↔ IsSuccLimit (x.val i) := by
  unfold raw
  split
  · constructor
    · intro h
      rwa [← flip_limit b h, flip_twice] at h
    · intro h
      rwa [flip_limit b h]
  · rfl

private theorem raw_mem (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) : raw m b x ∈ kSet := by
  refine ⟨fun h ↦ x.property.1 ((raw_limit m b x 0).mp h), ?_⟩
  intro k h
  have hk := (raw_limit m b x k).mp h
  have eq (i : ℕ) (hi : k ≤ i) : raw m b x i = x.val i := by
    unfold raw
    split
    · next h =>
        obtain ⟨hx, rfl⟩ := h
        have hmk : i ≤ k := by
          by_contra! hlt
          rw [eq_of_mem_nbhd hx hlt not_isSuccLimit_bot] at hk
          exact not_isSuccLimit_bot hk
        obtain rfl := le_antisymm hi hmk
        exact flip_limit b hk
    · rfl
  obtain ⟨hu, hc, ht⟩ := x.property.2 k hk
  refine ⟨fun j hj ↦ hu j ((raw_limit m b x j).mp hj), ?_, fun i ↦ ?_⟩
  · rwa [eq _ (by omega), eq _ le_rfl]
  · rw [eq _ (by omega)]
    exact ht i

private noncomputable def act (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) : KuleszaSpace :=
  ⟨raw m b x, raw_mem m b x⟩

private theorem act_mem (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) :
    act m b x ∈ nbhd m origin ↔ x ∈ nbhd m origin := by
  have eq (i : ℕ) (hi : i < m) : (act m b x).val i = x.val i := by
    simp [act, raw, hi.ne]
  exact ⟨fun h ↦ mem_nbhd_of_eq h fun i hi ↦ (eq i hi).symm, fun h ↦ mem_nbhd_of_eq h eq⟩

private theorem act_twice (m : ℕ) (b : OmegaOne) : Function.Involutive (act m b) := by
  intro x
  apply Subtype.ext
  funext i
  change raw m b (act m b x) i = x.val i
  unfold raw
  rw [act_mem]
  split <;> rename_i h <;> simp [act, raw, h, flip_twice]

private theorem continuous_act (m : ℕ) (b : OmegaOne) : Continuous (act m b) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  rw [continuous_iff_continuousAt]
  intro x
  by_cases h : x ∈ nbhd m origin ∧ i = m
  · apply ((continuous_flip b).comp (continuous_coord i)).continuousAt.congr
    filter_upwards [(isClopen_nbhd m origin).isOpen.mem_nhds h.1] with y hy
    simp [raw, hy, h.2]
  · apply (continuous_coord i).continuousAt.congr
    by_cases hi : i = m
    · filter_upwards [(isClopen_nbhd m origin).isClosed.isOpen_compl.mem_nhds
        (show x ∈ (nbhd m origin)ᶜ from fun hx ↦ h ⟨hx, hi⟩)] with y hy
      simp [raw, show y ∉ nbhd m origin from hy]
    · filter_upwards with y
      simp [raw, hi]

private theorem escape_origin (K V : Set KuleszaSpace) (hK : IsCompact K) (hV : IsOpen V)
    (h : origin ∈ V) : ∃ e : KuleszaSpace ≃ₜ KuleszaSpace, e origin ∈ V ∧ e origin ∉ K := by
  obtain ⟨m, -, hm⟩ := (nhds_hasBasis_nbhd origin).mem_iff.mp (hV.mem_nhds h)
  obtain ⟨b, hb⟩ := (hK.image (continuous_coord m)).bddAbove
  let e : KuleszaSpace ≃ₜ KuleszaSpace :=
    ⟨⟨act m b, act m b, act_twice m b, act_twice m b⟩, continuous_act m b, continuous_act m b⟩
  refine ⟨e, hm ((act_mem m b origin).mpr (mem_nbhd_self m origin)), ?_⟩
  intro hk
  have hy : (e origin).val m ≤ b := hb (mem_image_of_mem _ hk)
  have hh : (e origin).val m = succ b := by
    change raw m b origin m = succ b
    rw [raw, ite_eq_left ⟨mem_nbhd_self m origin, rfl⟩]
    classical
    exact Equiv.swap_apply_left _ _
  rw [hh] at hy
  exact (lt_succ b).not_ge hy

/-- Composition is discontinuous on the compact-open homeomorphism group of Kulesza's space. -/
theorem not_compactOpen : ¬ CompactOpenHomeoGroup KuleszaSpace := by
  have : ZeroDimensionalSpace KuleszaSpace := zeroDimensionalSpace
  apply HomeoGroups.not_compactOpenHomeoGroup_of_escaping_orbit origin
  rintro _ ⟨f, rfl⟩ K V hK hV hz
  obtain ⟨e, he, hn⟩ := escape_origin (f ⁻¹' K) (f ⁻¹' V)
    (f.isCompact_preimage.mpr hK) (hV.preimage f.continuous) hz
  exact ⟨f (e origin), he, hn, e.trans f, rfl⟩

end TopologyByExample.OpenProblems.Solutions.Kulesza
