/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaStabilityProper
public import TopologyByExample.Cardinals.Basic

/-!
# Networks on images of domains of proper maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SigmaStability

open Cardinals

variable {F M Y Z : Type} [TopologicalSpace F] [TopologicalSpace M] [TopologicalSpace Y]
  [TopologicalSpace Z] {p : F → M} {g : F → Y} {i : Y → Z} {κ : Cardinal.{0}}

theorem network_prod (hk : ℵ₀ ≤ κ) (hm : networkWeight M ≤ κ) (hz : networkWeight Z ≤ κ) :
    networkWeight (M × Z) ≤ κ := by
  obtain ⟨B, hb, hc⟩ := (networkWeight_le_iff hk).mp hm
  obtain ⟨D, hd, he⟩ := (networkWeight_le_iff hk).mp hz
  let R (t : B × D) := t.1.val ×ˢ t.2.val
  refine (networkWeight_le_iff hk).mpr ⟨range R, ?_, mk_range_le.trans ?_⟩
  · rintro ⟨m, z⟩ U ho hu
    obtain ⟨V, W, hv, hx, hw, hy, hs⟩ := mem_nhds_prod_iff'.mp (ho.mem_nhds hu)
    obtain ⟨v, hvb, hmv, hvs⟩ := hb m V hv hx
    obtain ⟨w, hwd, hzw, hws⟩ := hd z W hw hy
    let t : B × D := (⟨v, hvb⟩, ⟨w, hwd⟩)
    exact ⟨R t, mem_range_self t, ⟨hmv, hzw⟩, (Set.prod_mono hvs hws).trans hs⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hc he).trans_eq (mul_eq_self hk)

/-- A family that refines every open set at all points of a given image. -/
def NetworkOn (g : F → Y) (B : Set (Set Y)) : Prop :=
  ∀ x : F, ∀ U : Set Y, IsOpen U → g x ∈ U → ∃ V ∈ B, g x ∈ V ∧ V ⊆ U

/-- An arbitrary injection into a Hausdorff space suffices when it
is continuous on the given presentation. -/
theorem network_on [T2Space Z] (hp : IsProperMap p) (hg : Continuous g)
    (hi : Function.Injective i) (hig : Continuous (i ∘ g))
    (hk : ℵ₀ ≤ κ) (hm : networkWeight M ≤ κ) (hz : networkWeight Z ≤ κ) :
    ∃ B : Set (Set Y), NetworkOn g B ∧ #B ≤ κ := by
  obtain ⟨B, hb, hc⟩ := (networkWeight_le_iff hk).mp (network_prod hk hm hz)
  let q (x : F) := (p x, i (g x))
  let N (V : Set (M × Z)) := g '' (q ⁻¹' V)
  refine ⟨N '' B, fun x U ho hu ↦ ?_, mk_image_le.trans hc⟩
  have hclosed : IsClosed (q '' (g ⁻¹' U)ᶜ) :=
    (paired hp hig).isClosedMap _ (ho.preimage hg).isClosed_compl
  have hx : q x ∈ (q '' (g ⁻¹' U)ᶜ)ᶜ := by
    rintro ⟨y, hy, he⟩
    have ey : g y = g x := hi (congrArg Prod.snd he)
    exact hy (show g y ∈ U by rwa [ey])
  obtain ⟨V, hv, hq, hs⟩ := hb _ _ hclosed.isOpen_compl hx
  refine ⟨N V, mem_image_of_mem _ hv, mem_image_of_mem g hq, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  by_contra hn
  exact hs hy ⟨y, hn, rfl⟩

end TopologyByExample.SigmaStability
