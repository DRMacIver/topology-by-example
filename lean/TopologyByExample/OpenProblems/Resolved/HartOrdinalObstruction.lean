/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.SparseTwin012

/-!
# The ordinal obstruction to a cardinal threshold in Hart's question

Hart points out the obstruction from compact ordinals. We formalize it for
TBE-OP-3445, which asks specifically about a cardinality bound. This leaves open
which structural conditions on a compactum could force the dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Topology OnePoint Cardinal

namespace TopologyByExample.OpenProblems.Resolved.HartOrdinalObstruction

variable {X : Type} [LinearOrder X] [WellFoundedLT X] [TopologicalSpace X] [OrderTopology X]

private theorem initialOpen (p : X) : IsOpen (Iic p) := by
  by_cases h : (Ioi p).Nonempty
  · obtain ⟨q, hpq, hq⟩ := wellFounded_lt.has_min (Ioi p) h
    have : Iic p = Iio q := by
      ext x
      exact ⟨fun hx ↦ lt_of_le_of_lt hx hpq, fun hx ↦ le_of_not_gt fun h ↦ hq x h hx⟩
    rw [this]
    exact isOpen_Iio
  · rw [← compl_Ioi, not_nonempty_iff_eq_empty.mp h, compl_empty]
    exact isOpen_univ

private theorem countable_discrete {D : Type} [TopologicalSpace D] [DiscreteTopology D]
    (f : OnePoint D → X) (hf : IsEmbedding f) : Countable D := by
  let p := f ∞
  let g : D → X := fun d ↦ f d
  have ht : Tendsto g cofinite (𝓝 p) :=
    (continuous_iff_from_discrete f).mp hf.continuous
  have ha : (g ⁻¹' Iic p)ᶜ.Finite := ht ((initialOpen p).mem_nhds le_rfl)
  let L : D → Set D := fun d ↦ g ⁻¹' Iic (g d)
  have hlt (x : D) (hx : x ∈ g ⁻¹' Iic p) : g x < p :=
    lt_of_le_of_ne hx (fun e ↦ coe_ne_infty x (hf.injective e))
  have hfin (x : D) (hx : x ∈ g ⁻¹' Iic p) : (L x).Finite := by
    have h : (g ⁻¹' Ioi (g x))ᶜ.Finite :=
      ht (isOpen_Ioi.mem_nhds (hlt x hx))
    exact h.subset fun y hy ↦ not_lt_of_ge hy
  have hstrict (x y : D) (hy : y ∈ g ⁻¹' Iic p) (hxy : g x < g y) :
      (L x).ncard < (L y).ncard := by
    refine ncard_lt_ncard ⟨fun z hz ↦ le_trans hz hxy.le, fun h ↦ ?_⟩ (hfin y hy)
    exact hxy.not_ge (h (show y ∈ L y from le_rfl))
  have hc : (g ⁻¹' Iic p).Countable := by
    refine countable_iff_exists_injOn.mpr ⟨fun x ↦ (L x).ncard, ?_⟩
    intro x hx y hy he
    rcases lt_trichotomy (g x) (g y) with h | h | h
    · exact ((hstrict x y hy h).ne he).elim
    · exact coe_injective (hf.injective h)
    · exact ((hstrict y x hx h).ne he.symm).elim
  exact countable_univ_iff.mp (by simpa using hc.union ha.countable)

/-- Cardinality alone cannot force the alternative in TBE-OP-3445. -/
theorem no_threshold : ¬ CompactaAndHomogeneity.HartEfimovUncountableKappaDichotomy := by
  intro h
  let : TopologicalSpace ℝ := ⊥
  have hd : DiscreteTopology ℝ := ⟨rfl⟩
  obtain ⟨μ, hm⟩ := h ℝ hd not_countable
  let W := μ.ord.ToType
  let : TopologicalSpace W := Preorder.topology W
  have : OrderTopology W := ⟨rfl⟩
  have hc := compactSpace_withTop_of_wellFoundedLT (W := W)
  have hsize : μ ≤ #(WithTop W) := by
    have heq : #W = μ := mk_ord_toType μ
    exact heq.ge.trans (mk_le_of_injective (WithTop.coe_injective (α := W)))
  rcases hm (WithTop W) hc inferInstance hsize with ⟨f, hf⟩ | ⟨g, hg⟩
  · exact not_countable (countable_discrete f hf)
  · apply not_scatteredSpace_ultrafilter ℝ
    refine scatteredSpace_iff_exists_isolated.mpr fun S hS ↦ ?_
    obtain ⟨_, ⟨x, hx, rfl⟩, hmin⟩ := wellFounded_lt.has_min (g '' S) (hS.image g)
    refine ⟨x, hx, g ⁻¹' Iic (g x),
      ((initialOpen _).preimage hg.continuous).mem_nhds (le_refl (g x)), fun y hy ↦ ?_⟩
    exact hg.injective (eq_of_le_of_not_lt hy.1 (hmin _ ⟨y, hy.2, rfl⟩))

end TopologyByExample.OpenProblems.Resolved.HartOrdinalObstruction
