/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorFan
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Recognising the poles by local countability

A pole is the entire fibre of the closed height map. Its neighbourhoods
therefore have a countable base. All other levels contain an embedded
Cantor cube, nowhere first countable when the index set is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.CantorFan

open Filter

variable (J : Type) [Uncountable J] (s : Bool)

theorem cube_not_first (b : J → Bool) : ¬(𝓝 b).IsCountablyGenerated := by
  classical
  intro h
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens b).exists_antitone_subbasis
  choose F A hf hsub using fun n ↦ isOpen_pi_iff.mp (hu n).2 b (hu n).1
  have hc : (⋃ n, (F n : Set J)).Countable :=
    countable_iUnion fun n ↦ (F n).finite_toSet.countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ n, (F n : Set J) := by
    by_contra! hn
    exact not_countable (α := J) (countable_univ_iff.mp (hc.mono fun x _ ↦ hn x))
  let V := {z : J → Bool | z i = b i}
  have ho : IsOpen V := (isOpen_discrete ({b i} : Set Bool)).preimage
    (show Continuous (fun z : J → Bool ↦ z i) from continuous_apply i)
  have hv : V ∈ 𝓝 b := ho.mem_nhds rfl
  obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp hv
  let c := Function.update b i (!b i)
  have hu' : c ∈ U n := by
    apply hsub n
    intro j hj
    have hji : j ≠ i := fun h ↦ hi (mem_iUnion.mpr ⟨n, h ▸ hj⟩)
    simpa only [c, Function.update_of_ne hji] using (hf n j hj).2
  have he : c i = b i := hn hu'
  simp [c] at he

omit [Uncountable J] in
theorem first_at_pole (x : Space J s) (hx : width s (height J s x) = 0) :
    (𝓝 x).IsCountablyGenerated := by
  have he : height J s ⁻¹' {height J s x} = {x} := by
    ext y
    obtain ⟨⟨b, t⟩, rfl⟩ := surjective J s x
    obtain ⟨⟨c, r⟩, rfl⟩ := surjective J s y
    constructor
    · intro h
      have hr : r = t := h
      subst r
      exact collapse J s c b hx
    intro h
    exact congrArg (height J s) h
  have hf := (continuous_height J s).isClosedMap.comap_nhds_eq
    (continuous_height J s) (height J s x)
  rw [he, nhdsSet_singleton] at hf
  rw [← hf]
  infer_instance

theorem first_iff (x : Space J s) :
    (𝓝 x).IsCountablyGenerated ↔ width s (height J s x) = 0 := by
  refine ⟨fun h ↦ ?_, first_at_pole J s x⟩
  obtain ⟨⟨b, t⟩, rfl⟩ := surjective J s x
  rw [height_join]
  by_contra ht
  apply cube_not_first J b
  rw [(embeds_slice J s ht).isInducing.nhds_eq_comap b]
  infer_instance

/-- The intrinsically defined poles are the points with countable local bases. -/
def poles := {x : Space J s | (𝓝 x).IsCountablyGenerated}

theorem finite_poles : (poles J s).Finite := by
  refine (((finite_singleton (axis J s 0)).insert (axis J s 1))).subset ?_
  intro x hx
  obtain ⟨⟨b, t⟩, rfl⟩ := surjective J s x
  have ht : width s t = 0 := (first_iff J s _).mp hx
  rcases (width_zero _ _).mp ht with rfl | ⟨-, rfl⟩
  · exact Or.inr (collapse J s b _ ht)
  exact Or.inl (collapse J s b _ ht)

omit [Uncountable J] in
theorem apex_pole : axis J s 0 ∈ poles J s :=
  first_at_pole _ _ _ ((width_zero _ _).mpr (Or.inl rfl))

omit [Uncountable J] in
theorem preserves (h : Space J s ≃ₜ Space J s) : MapsTo h (poles J s) (poles J s) := by
  intro x hx
  have : (𝓝 x).IsCountablyGenerated := hx
  change (𝓝 (h x)).IsCountablyGenerated
  rw [← h.map_nhds_eq]
  infer_instance

theorem fixed : HomeomorphismFixedPointProperty (Space J false) := by
  constructor
  intro h
  let x := axis J false 0
  refine ⟨x, ?_⟩
  have hp := preserves J false h (apex_pole J false)
  obtain ⟨⟨b, t⟩, ht⟩ := surjective J false (h x)
  have hs : width false t = 0 := by
    rw [← height_join J false b t, ht]
    exact (first_iff J false _).mp hp
  have hz : t = 0 := ((width_zero _ _).mp hs).resolve_right fun e ↦ Bool.false_ne_true e.1
  subst t
  exact ht.symm.trans (collapse J false b _ hs)

theorem not_metrizable : ¬MetrizableSpace (Space J s) := by
  intro h
  exact middle_ne s ((first_iff J s (axis J s middle)).mp inferInstance)

theorem not_open : ¬OpenOrbitsSpace (Space J s) := by
  intro h
  let x := axis J s 0
  have hi := infinite_of_mem_nhds x ((h.out x).mem_nhds ⟨Homeomorph.refl _, rfl⟩)
  apply hi
  apply (finite_poles J s).subset
  rintro _ ⟨g, rfl⟩
  exact preserves J s g (apex_pole J s)

theorem not_cdh [SeparableSpace (Space J s)] : ¬CountableDenseHomogeneousSpace (Space J s) := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (Space J s)
  let W := D \ poles J s
  have hw : Dense W := hd.sdiff_finite (finite_poles J s)
  have hc' : W.Countable := hc.mono sdiff_subset
  let x := axis J s 0
  obtain ⟨g, hg⟩ := h.out (insert x W) W (hc'.insert x) (hw.mono (subset_insert _ _)) hc' hw
  have hm : g x ∈ W := hg ▸ mem_image_of_mem g (mem_insert x W)
  exact hm.2 (preserves J s g (apex_pole J s))

end TopologyByExample.CantorFan
