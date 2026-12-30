/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartDiagonal.Fibres
public import TopologyByExample.Theorems.FibreContraction
public import TopologyByExample.Spaces.ChartDiagonal.Translation
import all TopologyByExample.Theorems.FibreEscape

/-!
# Obstructions to contraction and multiplication on the twisted ray manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChartDiagonal

noncomputable section

open NormalSurface SpecialAronszajn FibreHomotopy
open scoped Cardinal unitInterval

variable (h : (𝔠 : Cardinal.{0}) = ℵ₁)

namespace Ray

/-- Landing inside the chart makes the observed point determine
the original bundle point uniquely. -/
theorem unique (k : Stage) (p q : Space h) (he : observe h k q = observe h k p)
    (hp : (show Total Point from p).base ∈ ((seed h).row k).domain) : p = q := by
  let _ := (seed h).space
  let A := family h
  let _ := (A.bundle rfl).space
  have : T2Space (Total Point) := A.hausdorff rfl rfl
  have hc : (show Total Point from p) ∈ closure ({q} : Set (Total Point)) :=
    projection_early (A.embedding rfl rfl k) hp (subset_closure ⟨q, rfl, he⟩)
  exact (show IsClosed ({q} : Set (Total Point)) from isClosed_singleton).closure_eq.subset hc

/-- A path is carried by a single chart. Only countably many rays
have appeared by that stage. -/
theorem thin (k : Stage) : Thin (observe h k) := by
  intro γ
  let _ := (seed h).space
  let A := family h
  let b := A.bundle rfl
  let _ := b.space
  have hb : Continuous (fun t ↦ (show Total Point from γ t).base) :=
    (b.continuous_base rfl).comp γ.continuous
  obtain ⟨j, hj⟩ := (seed h).bounded_domain rfl (isLindelof_range hb)
  refine ⟨edgeValue h '' Iic j, (countable_ini j).image _, ?_⟩
  intro t z he hn
  let p : Total Point := γ t
  have hk : p.base ∉ ((seed h).row k).domain :=
    fun hp ↦ hn (unique h k (γ t) z he hp).symm
  have hm : p.base ∈ ((seed h).row j).domain := hj (mem_range_self t)
  rw [((seed h).entry k).domain] at hk
  rw [((seed h).entry j).domain] at hm
  have hy : 0 ≤ p.base.y := le_of_not_gt fun hneg ↦ hk (Or.inl hneg)
  exact ⟨(seed h).rank p.base.x, Or.resolve_left hm hy.not_gt,
    (late h k (γ t) hy (lt_of_not_ge fun hle ↦ hk (Or.inr hle))).symm⟩

/-- The nonsingleton fibres, their sparsity along paths and the closed set test. -/
theorem late_fibres (k : Stage) :
    (∀ p q : Space h, p ≠ q → observe h k p = observe h k q →
      ∃ i, k < i ∧ observe h k p = edgeValue h i) ∧
    (∀ i, k < i → (observe h k ⁻¹' {edgeValue h i}).Nontrivial ∧
      ∀ p : Space h, observe h k p = edgeValue h i ↔
        0 ≤ (show Total Point from p).base.y ∧
          (seed h).rank (show Total Point from p).base.x = i) ∧
    Thin (observe h k) ∧
    Saturated (fun i ↦ observe h k ⁻¹' {edgeValue h i}) atTop := by
  refine ⟨fun p q hne he ↦ ?_, fun i hi ↦ ⟨nontrivial_fibre h k i hi, fun p ↦
    ⟨fibre h k i p, fun ⟨hy, hx⟩ ↦
      (late h k p hy (hx.symm ▸ hi)).trans (congrArg _ hx)⟩⟩, thin h k, closed_test h k⟩
  let _ := (seed h).space
  have hk : (show Total Point from p).base ∉ ((seed h).row k).domain :=
    fun hp ↦ hne (unique h k p q he.symm hp)
  rw [((seed h).entry k).domain] at hk
  have hy := le_of_not_gt fun hn ↦ hk (Or.inl hn)
  have hi := lt_of_not_ge fun hle ↦ hk (Or.inr hle)
  exact ⟨_, hi, late h k p hy hi⟩

/-- Countably many bounds are still bounded below the first uncountable ordinal. -/
theorem countable_inter (k : Stage) : CountableInterFilter (atTop : Filter Stage) where
  countable_sInter_mem S hS hs := by
    have : Nonempty Stage := ⟨k⟩
    choose f hf using fun s : S ↦ mem_atTop_sets.mp (hs s s.property)
    have := hS.to_subtype
    obtain ⟨a, ha⟩ := CountableStages.bounded (countable_range f)
    exact mem_atTop_sets.mpr ⟨a, fun b hb s h ↦ hf ⟨s, h⟩ b
      ((show f ⟨s, h⟩ < a from ha (mem_range_self (⟨s, h⟩ : S))).le.trans hb)⟩

theorem different (i : Stage) : ∀ᶠ j in atTop, edgeValue h i ≠ edgeValue h j :=
  (eventually_gt_atTop i).mono fun _ hlt ↦ (edgeValue_injective h).ne hlt.ne

end Ray

/-- No contraction can move the late fibres to a single point. -/
theorem not_contractible : ¬ ContractibleSpace (Space h) := by
  have := hausdorff h
  have : Nonempty Stage := ⟨(seed h).rank 0⟩
  let k := (seed h).rank 0
  have := Ray.countable_inter k
  exact no_contraction ((closure_test h).1 k) (Ray.thin h k) (Ray.closed_test h k)
    (Ray.large h k) (Ray.different h)

/-- Each translation of a hypothetical H-space would be homotopic to the identity. -/
theorem no_hspace : ¬ AdmitsHSpaceStructure (Space h) := by
  have := hausdorff h
  have := paths h
  have := (hereditary h).out univ
  have : SeparableSpace (Space h) :=
    (Equiv.Set.univ (Space h)).surjective.denseRange.separableSpace continuous_subtypeVal
  have : Nonempty Stage := ⟨(seed h).rank 0⟩
  let k := (seed h).rank 0
  have := Ray.countable_inter k
  exact FibreHomotopy.no_hspace ((closure_test h).1 k) (Ray.thin h k) (Ray.closed_test h k)
    (Ray.large h k) (Ray.different h)

end

end TopologyByExample.ChartDiagonal
