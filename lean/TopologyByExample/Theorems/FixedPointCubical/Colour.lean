/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.RadialLimit
public import TopologyByExample.Theorems.FixedPointCubical.Heights

/-!
# Extending a choice of local side to a global colouring

Compute differences of the side indicator in a neighbourhood
of the wall, and zero elsewhere. At the edge of that neighbourhood
the two rules agree locally, so the sum along radial paths gives
a global colouring.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Seam
open scoped Topology

variable {S V Q T : Set Pt} {σ : Signs} {F : Pt → Bit} {x y a : Pt} {t : ℝ}

/-- A colouring which switches at a locally oriented wall. -/
structure Colour (S : Set Pt) (F : Pt → Bit) : Prop where
  flat ⦃x : Pt⦄ : x ∉ S → ∀ᶠ y in 𝓝 x, F y = F x
  switch ⦃x : Pt⦄ : x ∈ S → ∃ (f : Mask) (p : Bits) (b : Bit),
    f.Inc p ∧ Model id S x f.wall ∧
      ∀ᶠ y in 𝓝 x, F y = b + bit (Set.ofPred f.meets) (dir x y)

theorem Colour.constant (hf : Colour S F) (ht : IsPreconnected T)
    (hd : Disjoint T S) (hx : x ∈ T) (hy : y ∈ T) : F y = F x := by
  let U := {z | F z = F x}
  have h (a) (ha : a ∈ T) : ∀ᶠ z in 𝓝 a, F z = F a := hf.flat (disjoint_left.mp hd ha)
  have hu : T ⊆ interior U := by
    apply ht.subset_of_closure_inter_subset isOpen_interior
      ⟨x, hx, mem_interior_iff_mem_nhds.mpr (h _ hx)⟩
    rintro a ⟨ha, ha'⟩
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.mp ha _ (h a ha')
    have he : F a = F x := (show F z = F a from hz).symm.trans
      (show z ∈ U from interior_subset hz')
    exact mem_interior_iff_mem_nhds.mpr ((h a ha').mono fun _ hy ↦ hy.trans he)
  exact show y ∈ U from interior_subset (hu hy)

theorem bit_of_iff {α β : Type*} {U : Set α} {V : Set β} {x : α} {y : β}
    (he : x ∈ U ↔ y ∈ V) : bit U x = bit V y := by
  by_cases hx : x ∈ U
  · simp only [bit, hx, he.mp hx, ↓reduceIte]
  simp only [bit, hx, mt he.mpr hx, ↓reduceIte]

open Classical in
/-- The difference of the two nearby labels within the chosen neighbourhood. -/
def dye (Q V : Set Pt) (x y : Pt) : Bit :=
  if x ∈ Q then bit V x + bit V y else 0

theorem dye_law (ho : IsOpen Q) (hv : ∀ x ∈ frontier Q, Model id V x (fun _ ↦ x ∈ V))
    (x : Pt) : ∃ U ∈ 𝓝 x, Radial.Law (dye Q V) U := by
  by_cases hx : x ∈ Q
  · refine ⟨Q, ho.mem_nhds hx, fun a b c ha hb _ ↦ ?_⟩
    simp only [dye, ha, hb, ↓reduceIte, add_assoc, ← add_assoc (bit V b), bit_double, zero_add]
  by_cases hh : x ∈ closure Q
  · have hm := hv _ ⟨hh, fun ht ↦ hx (interior_subset ht)⟩
    let U := {y | y ∈ V ↔ x ∈ V}
    have hd (a b : Pt) (ha : a ∈ U) (hb : b ∈ U) : dye Q V a b = 0 := by
      change a ∈ V ↔ x ∈ V at ha
      change b ∈ V ↔ x ∈ V at hb
      rw [dye, bit_of_iff ha, bit_of_iff hb, bit_double, ite_self]
    exact ⟨U, hm, fun _ _ _ ha hb hc ↦ by
      rw [hd _ _ ha hb, hd _ _ hb hc, hd _ _ ha hc, zero_add]⟩
  refine ⟨(closure Q)ᶜ, isClosed_closure.isOpen_compl.mem_nhds hh, fun a b c ha hb _ ↦ ?_⟩
  have ha' : a ∉ Q := fun h ↦ ha (subset_closure h)
  have hb' : b ∉ Q := fun h ↦ hb (subset_closure h)
  simp only [dye, ha', hb', ↓reduceIte, zero_add]

theorem Sphere.colour (h : Sphere id S) : ∃ F, Colour S F := by
  obtain ⟨σ, V, hv⟩ := h.side id_sheet
  let E := {x | x ∉ S → Model id V x (fun _ ↦ x ∈ V)}
  have he : E ∈ 𝓝ˢ S := mem_nhdsSet_iff_forall.mpr fun _ hx ↦ hv.stable id_sheet hx
  obtain ⟨Q, ho, hs, hq⟩ := h.compact.exists_isOpen_closure_subset he
  have hw (x) (hx : x ∈ frontier Q) := hq hx.1 (fun hh ↦ hx.2 (ho.interior_eq.symm ▸ hs hh))
  obtain ⟨F, hf⟩ := Radial.potential (dye_law ho hw)
  refine ⟨F, ⟨?_, ?_⟩⟩
  · intro x hx
    by_cases hx' : x ∈ Q
    · have hm := hq (subset_closure hx') hx
      filter_upwards [hf x, hm] with y hy hm'
      rw [← hy, dye, ite_eq_left hx']
      rw [bit_of_iff hm', bit_double, add_zero]
    filter_upwards [hf x] with y hy
    rw [← hy, dye, ite_eq_right hx', add_zero]
  intro x hx
  obtain ⟨f, hi, hm, hb⟩ := hv x hx
  refine ⟨_, _, F x + bit V x, hi, hm, ?_⟩
  filter_upwards [hf x, hb] with y hy he'
  rw [← hy, dye, ite_eq_left (hs hx), ← add_assoc]
  congr 1
  apply bit_of_iff
  exact he'

end TopologyByExample.FixedPointIndex.Cubical
