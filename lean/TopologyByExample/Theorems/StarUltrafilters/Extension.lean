/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Dependence

/-!
# Continuous extensions from subspaces with full coordinate projections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {X Y K J : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace K] {e : X → K × (J → Bool)} {κ θ : Cardinal.{0}}

omit [TopologicalSpace X] in
theorem Full.dense (h : Full e κ) (hk : ℵ₀ ≤ κ) : DenseRange e := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨x, hx⟩ := h.hit hk ho hn
  exact ⟨e x, hx, mem_range_self _⟩

/-- The small projection of the subspace is the entire small product.
Lifting each point along this projection is sufficient, without a
continuous choice of lifts. -/
theorem Full.extend [T2Space Y] (h : Full e κ) (hi : IsInducing e)
    (hk : ℵ₀ ≤ κ) (hc : #K ≤ κ) (hy : Cardinals.weight Y ≤ κ)
    {f : X → Y} (hf : Continuous f) :
    ∃ g : K × (J → Bool) → Y, Continuous g ∧ g ∘ e = f ∧ range g = range f := by
  obtain ⟨F, hF, hdep⟩ := dependencies (h.dense hk) hi hk hc hy hf
  choose a ha hb using fun z : K × (J → Bool) ↦ h z.1 F hF z.2
  let g (z) := f (a z)
  have he : g ∘ e = f := funext fun x ↦ hdep _ _ (ha (e x)) (hb (e x))
  have hcont : Continuous g := by
    apply continuous_def.mpr
    intro V hv
    obtain ⟨O, ho, hO⟩ := lift_open hi hf hv
    have eq : g ⁻¹' V = saturate F O := by
      ext z
      constructor
      · intro hz
        exact ⟨_, show a z ∈ e ⁻¹' O by rw [hO]; exact hz, ha z, hb z⟩
      rintro ⟨w, hw, hwz, hwf⟩
      obtain ⟨G, hg, hs⟩ := window ho hw
      have hfg := (le_aleph0_iff_set_countable.mpr hg.countable).trans hk
      obtain ⟨x, hx, hb'⟩ := h w.1 (F ∪ G) ((mk_union_le _ _).trans (add_le_of_le hk hF hfg)) w.2
      have hm : x ∈ e ⁻¹' O := hs _ hx fun j hj ↦ hb' j (Or.inr hj)
      rw [hO] at hm
      change f (a z) ∈ V
      rw [← hdep x (a z) ((hx.trans hwz).trans (ha z).symm)
        (fun j hj ↦ ((hb' j (Or.inl hj)).trans (hwf j hj)).trans (hb z j hj).symm)]
      exact hm
    rw [eq]
    exact open_saturate F ho
  exact ⟨g, hcont, he, Subset.antisymm (range_comp_subset_range a f)
    (he ▸ range_comp_subset_range e g)⟩

theorem Full.extend_second_countable [T2Space Y] [SecondCountableTopology Y]
    (h : Full e κ) (hi : IsInducing e) (hk : ℵ₀ ≤ κ) (hc : #K ≤ κ)
    {f : X → Y} (hf : Continuous f) :
    ∃ g : K × (J → Bool) → Y, Continuous g ∧ g ∘ e = f ∧ range g = range f :=
  h.extend hi hk hc ((Cardinals.weight_eq_aleph0_iff.mpr inferInstance).trans_le hk) hf

end

end TopologyByExample.StarUltrafilters
