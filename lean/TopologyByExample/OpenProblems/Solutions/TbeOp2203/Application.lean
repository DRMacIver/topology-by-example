/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Solutions.TbeOp2653.Points
import TopologyByExample.Theorems.StoneCechRemainderCopies
import TopologyByExample.Theorems.CountableChainCondition

/-!
# The local factor obstruction to homogeneity

Farah’s local dependence theorem, applied to the first projection after a
homeomorphism, rules out moving a point whose first coordinate is a weak P-point
to one whose first coordinate is not. Dependence only on the other factor is
impossible because that factor has countable cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2203

open Set Topology Filter Cardinal StoneCechRemainder TbeOp2653

variable {Y : Type} [TopologicalSpace Y]

private theorem small_image (hY : topCellularity Y ≤ ℵ₀)
    {g : Y → StoneCechRemainder} (hg : Continuous g) {p : StoneCechRemainder}
    (hp : range g ∈ 𝓝 p) : False := by
  classical
  obtain ⟨_, ⟨A, rfl⟩, hpA, hA⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp hp
  have hA' := (basicSet_nonempty_iff A).mp ⟨p, hpA⟩
  let q : ℕ → ℕ := fun n ↦ hA'.natEmbedding A n
  have hq : Function.Injective q := Subtype.val_injective.comp (hA'.natEmbedding A).injective
  obtain ⟨r, hr⟩ := hq.hasLeftInverse
  have ht (u : StoneCechRemainder) : mapInjection q hr.injective u ∈ range g := by
    apply hA
    change q ⁻¹' A ∈ u.val
    exact univ_mem' fun n ↦ (hA'.natEmbedding A n).property
  have he : IsOpenEmbedding (fun u ↦ (⟨_, ht u⟩ : range g)) := by
    have h := isOpenEmbedding_mapInjection q r hr
    refine .of_continuous_injective_isOpenMap (h.continuous.subtype_mk ht) ?_
      (h.isOpenMap.subtype_mk ht)
    exact fun _ _ eq ↦ h.injective (congrArg Subtype.val eq)
  apply not_countableChainCondition
  refine ccc_of_isOpenEmbedding he
    (ccc_of_continuous_surjective hg.rangeFactorization rangeFactorization_surjective ?_)
  intro S hS hd
  apply Set.countable_coe_iff.mp
  apply mk_le_aleph0_iff.mp
  refine le_trans ?_ hY
  unfold topCellularity
  refine le_csSup ⟨#(Set Y), ?_⟩ ⟨S, hS, hd, rfl⟩
  rintro _ ⟨s, _, _, rfl⟩
  exact mk_set_le s

/-- Local dependence of the first coordinate of a homeomorphism on just one factor
forces preservation of the weak P-point property in that coordinate. -/
theorem weak_image (hY : topCellularity Y ≤ ℵ₀)
    (h : (StoneCechRemainder × Y) ≃ₜ (StoneCechRemainder × Y))
    {p : StoneCechRemainder} {y : Y} (hp : IsWeakPPoint p)
    (hdep : (∀ᶠ z in 𝓝 (p, y), (h z).1 = (h (z.1, y)).1) ∨
      (∀ᶠ z in 𝓝 (p, y), (h z).1 = (h (p, z.2)).1)) :
    IsWeakPPoint (h (p, y)).1 := by
  rcases hdep with hfst | hsnd
  · intro C hC hx hcl
    let e := h (p, y)
    let k (v : StoneCechRemainder) := h.symm (v, e.2)
    have hk : Continuous k := h.symm.continuous.comp (continuous_id.prodMk continuous_const)
    have he : k e.1 = (p, y) := h.symm_apply_apply _
    have ht : Tendsto k (𝓝 e.1) (𝓝 (p, y)) := he ▸ hk.tendsto e.1
    let D := {v | (h (k v)).1 = (h ((k v).1, y)).1}
    have hd : D ∈ 𝓝 e.1 := ht.eventually hfst
    have hc : e.1 ∈ closure (C ∩ D) := by
      apply mem_closure_iff_nhds.mpr
      intro s hs
      obtain ⟨z, ⟨hz, hzD⟩, hzC⟩ := mem_closure_iff_nhds.mp hcl _ (inter_mem hs hd)
      exact ⟨z, hz, hzC, hzD⟩
    have hmem := image_closure_subset_closure_image hk.fst (mem_image_of_mem _ hc)
    rw [show (k e.1).1 = p from congrArg Prod.fst he] at hmem
    refine hp _ ((hC.mono inter_subset_left).image _) ?_ hmem
    rintro ⟨v, ⟨hv, hv'⟩, heq⟩
    change (k v).1 = p at heq
    change (h (k v)).1 = (h ((k v).1, y)).1 at hv'
    rw [heq, show h (k v) = (v, e.2) from h.apply_symm_apply _] at hv'
    exact hx ((show v = (h (p, y)).1 from hv') ▸ hv)
  · exfalso
    let g (b : Y) := (h (p, b)).1
    have hg : Continuous g := (h.continuous.comp (continuous_const.prodMk continuous_id)).fst
    refine small_image hY hg (p := (h (p, y)).1) ?_
    have hopen : IsOpenMap (Prod.fst ∘ h) := isOpenMap_fst.comp h.isOpenMap
    refine mem_of_superset (hopen.image_mem_nhds hsnd) ?_
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨z.2, (show (h z).1 = (h (p, z.2)).1 from hz).symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2203
