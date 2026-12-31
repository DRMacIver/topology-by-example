/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.FiniteUnion
public import TopologyByExample.Forcing.Combinatorics.Centred

/-!
# Representing codes by ultrafilters

Use all ultrafilters on the finite strings that contain every co-null set.
A non-null code together with the co-null sets is centred, hence belongs
to one of these ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T U : ZFSet.{u}}

/-- All complements of null sets in the model. -/
def full (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep (fun A ↦ Null (rndBinSeqs \ A)) (powersetIn V rndBinSeqs)

theorem full_mem : full V ∈ V := by
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  exact sep_mem_of_definable (by simp only [diff_eq]; zfdef [def_null]) (powersetIn_mem hb)

/-- The underlying set of the representation. -/
def points (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep (fun U ↦ CentredOn V rndBinSeqs U ∧ full V ⊆ U ∧
    ∀ T ∈ powersetIn V rndBinSeqs, T ∈ U ∨ rndBinSeqs \ T ∈ U)
    (powersetIn V (powersetIn V rndBinSeqs))

theorem points_mem : points V ∈ V := by
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  have hp := powersetIn_mem hb
  have hf : full V ∈ V := full_mem
  refine sep_mem_of_definable ?_ (powersetIn_mem hp)
  simp only [CentredOn, diff_eq]
  zfdef [definable1_isFiniteIn]

theorem mem_points : U ∈ points V ↔ DecidesOn V rndBinSeqs U ∧ full V ⊆ U := by
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  rw [points, ZFSet.mem_sep, mem_powersetIn (powersetIn_mem hb)]
  constructor
  · rintro ⟨⟨hm, hs⟩, hc, hf, hd⟩
    exact ⟨⟨hm, fun _ h ↦ ((mem_powersetIn hb).mp (hs h)).2, hc,
      fun _ ht h ↦ hd _ ((mem_powersetIn hb).mpr ⟨ht, h⟩)⟩, hf⟩
  · rintro ⟨h, hf⟩
    refine ⟨⟨h.mem, fun T ht ↦ (mem_powersetIn hb).mpr ⟨trans h.mem ht, h.sub T ht⟩⟩,
      h.centred, hf, fun T ht ↦ ?_⟩
    obtain ⟨hm, hs⟩ := (mem_powersetIn hb).mp ht
    exact h.decides T hm hs

theorem Code.has_point (ht : Code V T) (hp : ¬ Null T) : ∃ U ∈ points V, T ∈ U := by
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  have hc : CentredOn V rndBinSeqs (insert T (full V)) := by
    intro H _ hs hf
    by_contra h
    push Not at h
    have he : {A | A ∈ H ∧ A ≠ T}.Finite := hf.finite.subset fun _ h ↦ h.1
    refine hp (Null.cover (g := fun A ↦ rndBinSeqs \ A) he ?_ ?_)
    · intro A hA
      have ha := (ZFSet.mem_insert_iff.mp (hs hA.1)).resolve_left hA.2
      exact (ZFSet.mem_sep.mp ha).2
    intro s hs
    obtain ⟨A, ha, hn⟩ := h s (ht.sub hs)
    exact ⟨A, ⟨ha, fun he ↦ hn (he.symm ▸ hs)⟩, ZFSet.mem_sdiff.mpr ⟨ht.sub hs, hn⟩⟩
  have hs : ∀ A ∈ insert T (full V), A ⊆ rndBinSeqs := by
    intro A ha
    rcases ZFSet.mem_insert_iff.mp ha with rfl | h
    · exact ht.sub
    exact ((mem_powersetIn hb).mp (ZFSet.mem_sep.mp h).1).2
  obtain ⟨U, hu, h⟩ := hc.exists_decides hb (insert_mem ht.mem full_mem) hs
  exact ⟨U, mem_points.mpr ⟨hu, fun _ hx ↦ h (ZFSet.mem_insert_of_mem _ hx)⟩,
    h (ZFSet.mem_insert _ _)⟩

theorem point_positive (hu : U ∈ points V) (ht : T ∈ U) : ¬ Null T := by
  obtain ⟨hd, hf⟩ := mem_points.mp hu
  intro hn
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  have hc : rndBinSeqs \ T ∈ U := by
    refine hf (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hb).mpr ⟨sdiff_mem hb (trans hd.mem ht),
      fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩, hn.mono ?_⟩)
    intro s hs
    simp only [ZFSet.mem_sdiff] at hs
    tauto
  obtain ⟨s, _, h⟩ := hd.centred.exists_common hd.mem
    ((Set.finite_singleton T).insert (rndBinSeqs \ T)) fun A h ↦ by
      rcases h with rfl | h
      · exact hc
      exact (Set.mem_singleton_iff.mp h).symm ▸ ht
  exact (ZFSet.mem_sdiff.mp (h _ (.inl rfl))).2 (h _ (.inr rfl))

end TopologyByExample.Forcing.LabelCovers.Build
