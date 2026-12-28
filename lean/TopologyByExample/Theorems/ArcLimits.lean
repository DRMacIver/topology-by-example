/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ContinuumArcs
public import TopologyByExample.Theorems.PolishTreesClosed
import Mathlib.Analysis.Convex.PathConnected

/-!
# Limiting arcs and contractibility

The arcs vary lower semicontinuously in the two endpoints in a contractible
Hausdorff space without a circle. The limiting set of arcs from a point to
nearby points measures failure of small arcs. Compactness of the parameter
interval of a contraction controls the arcs even in noncompact spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.ContinuumArcs

open unitInterval

variable {X : Type*} [TopologicalSpace X] {x z : X}

/-- Points approached by arcs from `x` to points approaching `x`. -/
def detour (x : X) : Set X :=
  {z | (x, z) ∈ closure {p : X × X | p.2 ∈ arc x p.1}}

theorem isClosed_detour (x : X) : IsClosed (detour x) :=
  isClosed_closure.preimage (continuous_const.prodMk continuous_id)

theorem self_mem (x : X) : x ∈ detour x :=
  subset_closure (show (x, x) ∈ {p : X × X | p.2 ∈ arc x p.1} from left x x)

theorem mem_detour :
    z ∈ detour x ↔ ∀ U ∈ 𝓝 x, ∀ V ∈ 𝓝 z, ∃ y ∈ U, ∃ w ∈ V, w ∈ arc x y := by
  constructor
  · intro h U hU V hV
    obtain ⟨⟨y, w⟩, ⟨hy, hw⟩, he⟩ := mem_closure_iff_nhds.mp h _
      (prod_mem_nhds hU hV)
    exact ⟨y, hy, w, hw, he⟩
  · intro h
    apply mem_closure_iff_nhds.mpr
    intro W hW
    obtain ⟨U, hU, V, hV, hsub⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨y, hy, w, hw, he⟩ := h U hU V hV
    exact ⟨(y, w), hsub ⟨hy, hw⟩, he⟩

theorem map_detour (e : X ≃ₜ X) (h : z ∈ detour x) : e z ∈ detour (e x) := by
  refine mem_detour.mpr fun U hU V hV ↦ ?_
  obtain ⟨y, hy, w, hw, he⟩ := mem_detour.mp h _ (e.continuous.continuousAt hU)
    _ (e.continuous.continuousAt hV)
  exact ⟨e y, hy, e w, hw, map_mem e he⟩

theorem eventually_avoids (h : z ∉ detour x) : ∀ᶠ y in 𝓝 x, z ∉ arc x y := by
  have hc : IsClosed {y | (y, z) ∈ closure {p : X × X | p.2 ∈ arc x p.1}} :=
    isClosed_closure.preimage (continuous_id.prodMk continuous_const)
  filter_upwards [hc.isOpen_compl.mem_nhds h] with y hy
  exact fun h' ↦ hy (subset_closure h')

private local instance : PathConnectedSpace I :=
  isPathConnected_iff_pathConnectedSpace.mp ((convex_Icc (0 : ℝ) 1).isPathConnected
    ⟨0, le_rfl, zero_le_one⟩)

variable [ContractibleSpace X]

/-- An open set containing all the limiting points contains every arc with
one endpoint fixed and the other sufficiently close to it. -/
theorem eventually_subset {U : Set X} (ho : IsOpen U) (h : detour x ⊆ U) :
    ∀ᶠ y in 𝓝 x, arc x y ⊆ U := by
  obtain ⟨r, hr⟩ := id_nullhomotopic X
  have hg : (ContinuousMap.const X x).Homotopic (ContinuousMap.const X r) :=
    hr.comp (.refl (ContinuousMap.const X x))
  obtain ⟨H⟩ := hr.trans hg.symm
  let W := closure {p : X × X | p.2 ∈ arc x p.1}
  let R : I × X → X × X := fun p ↦ (p.2, H p)
  have hOpen : IsOpen ((H ⁻¹' U) ∪ (R ⁻¹' Wᶜ)) :=
    (ho.preimage H.continuous).union
      (isClosed_closure.isOpen_compl.preimage (continuous_snd.prodMk H.continuous))
  have hsub : (univ : Set I) ×ˢ {x} ⊆ (H ⁻¹' U) ∪ (R ⁻¹' Wᶜ) := by
    rintro ⟨t, y⟩ ⟨-, he⟩
    change y = x at he
    subst y
    exact or_iff_not_imp_left.mpr fun hn hz ↦ hn (h hz)
  obtain ⟨A, B, -, hb, ha, hxb, hs⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton hOpen hsub
  filter_upwards [hb.mem_nhds (hxb rfl)] with y hy
  intro w hw
  let p := H.evalAt y
  obtain ⟨t, rfl⟩ := hw _ (isPathConnected_range p.continuous)
    p.target_mem_range p.source_mem_range
  exact (hs (show (t, y) ∈ A ×ˢ B from ⟨ha trivial, hy⟩)).resolve_right
    (fun hn ↦ hn (subset_closure hw))

variable [T2Space X] (hu : NoSimpleClosedCurve X)

include hu

/-- The arc meets a given open set on an open set of pairs of endpoints. -/
theorem isOpen_hit {U : Set X} (ho : IsOpen U) :
    IsOpen {p : X × X | (arc p.1 p.2 ∩ U).Nonempty} := by
  convert! (hu.isClosed_joinedIn ho.isClosed_compl).isOpen_compl using 1
  ext ⟨x, y⟩
  constructor
  · rintro ⟨z, hz, hz'⟩ (hj : JoinedIn Uᶜ x y)
    exact range_subset_iff.mpr hj.somePath_mem
      (hz _ (isPathConnected_range hj.somePath.continuous) hj.somePath.source_mem_range
        hj.somePath.target_mem_range) hz'
  · intro hj
    by_contra hn
    exact hj (((connected hu x y).joinedIn _ (left _ _) _ (right _ _)).mono
      (fun w hw hwu ↦ hn ⟨w, hw, hwu⟩))

end TopologyByExample.ContinuumArcs
