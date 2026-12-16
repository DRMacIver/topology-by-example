/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcSubspaceTools
public import TopologyByExample.Spaces.RationalTangentDisc

/-!
# Local arcs in the tangent disc topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- An injectively path connected subset stays injectively path connected when a point is adjoined
that can be joined to it by an arc in the enlarged subspace. -/
theorem injectivelyPathConnectedSpace_insert_of_arcJoined {X : Type*} [TopologicalSpace X]
    [T2Space X]
    {D : Set X} (hD : InjectivelyPathConnectedSpace D) {x z : X} (hz : z ∈ D)
    (h : ArcJoined (⟨x, mem_insert x D⟩ : (insert x D : Set X)) ⟨z, mem_insert_of_mem _ hz⟩) :
    InjectivelyPathConnectedSpace (insert x D : Set X) := by
  let c : (insert x D : Set X) := ⟨z, mem_insert_of_mem _ hz⟩
  have hub (y : (insert x D : Set X)) : ArcJoined y c := by
    rcases y.property with hy | hy
    · exact (Subtype.ext hy : y = ⟨x, mem_insert _ _⟩) ▸ h
    · have hA : ArcJoined (⟨y.val, hy⟩ : D) ⟨z, hz⟩ := hD.exists_injective_path _ _
      exact hA.map (f := Set.inclusion (subset_insert x D)) (by fun_prop)
        (Set.inclusion_injective _)
  exact ⟨fun y w ↦ (hub y).trans (hub w).symm⟩

namespace Niemytzki

/-- Each open tangent disc is injectively path connected. -/
theorem injectivelyPathConnectedSpace_disc (x : ℝ) {r : ℝ}
    (hr : 0 < r) : InjectivelyPathConnectedSpace (disc x r) := by
  have he : disc x r = ofPlane '' planeDisc x r := by
    ext p
    refine ⟨fun hp ↦ ⟨p.toPlane, hp, ofPlane_toPlane p⟩, ?_⟩
    rintro ⟨q, hq, rfl⟩
    exact (ofPlane_mem_disc_iff (pos_of_mem_planeDisc hq hr.le).le).mpr hq
  rw [he]
  have hp (q) (hq : q ∈ planeDisc x r) := pos_of_mem_planeDisc hq hr.le
  apply injectivelyPathConnectedSpace_image_of_continuousOn (continuousOn_ofPlane hp)
  · intro z hz w hw h
    simpa only [toPlane_ofPlane (hp _ hz).le, toPlane_ofPlane (hp _ hw).le] using congrArg toPlane h
  · exact injectivelyPathConnectedSpace_of_starConvex (starConvex_planeDisc x r)

/-- Adding the point of tangency to a disc preserves its injective path connectedness. -/
theorem injectivelyPathConnectedSpace_insert_disc (x : ℝ) {r : ℝ} (hr : 0 < r) :
    InjectivelyPathConnectedSpace (insert (axisPt x) (disc x r) : Set Niemytzki) := by
  let S : Set Niemytzki := insert (axisPt x) (disc x r)
  have hc : ofPlane (x, r) ∈ disc x r := ofPlane_mem_disc hr (by linarith)
  apply injectivelyPathConnectedSpace_insert_of_arcJoined
      (injectivelyPathConnectedSpace_disc x hr) hc
  let f (t : unitInterval) := ofPlane (x, r * t)
  have hm (t : unitInterval) : f t ∈ S := by
    rcases t.property.1.eq_or_lt with ht | ht
    · left
      simp only [f, ← ht, mul_zero, axisPt]
    · right
      exact ofPlane_mem_disc (mul_pos hr ht) (by nlinarith [t.property.2])
  have hf : Continuous f := (continuous_ofPlane_vertical x).comp (by fun_prop)
  let γ : Path (⟨axisPt x, mem_insert _ _⟩ : S) ⟨ofPlane (x, r), mem_insert_of_mem _ hc⟩ :=
    { toFun := fun t ↦ ⟨f t, hm t⟩
      continuous_toFun := hf.subtype_mk _
      source' := Subtype.ext (by simp [f, axisPt])
      target' := Subtype.ext (by simp [f]) }
  intro _
  refine ⟨γ, fun s t h ↦ Subtype.ext ?_⟩
  have he := congrArg (fun w : S ↦ w.val.toPlane.2) h
  change (ofPlane (x, r * (s : ℝ))).toPlane.2 = (ofPlane (x, r * (t : ℝ))).toPlane.2 at he
  rw [toPlane_ofPlane (mul_nonneg hr.le s.property.1),
    toPlane_ofPlane (mul_nonneg hr.le t.property.1)] at he
  exact mul_left_cancel₀ hr.ne' he

/-- The Niemytzki plane is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Niemytzki := by
  refine ⟨fun p U hU hp ↦ ?_⟩
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨r, hr, hrs⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hp)
    exact ⟨_, isOpen_insert_disc x hr, mem_insert _ _, hrs,
        injectivelyPathConnectedSpace_insert_disc x hr⟩
  · let : LocallyInjectivelyPathConnectedSpace (ℝ × ℝ)
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
    let : LocallyInjectivelyPathConnectedSpace {q : ℝ × ℝ // 0 < q.2} :=
      locallyInjectivelyPathConnectedSpace_open (isOpen_lt continuous_const continuous_snd)
    let q : {q : ℝ × ℝ // 0 < q.2} := ⟨p.toPlane, p.snd_nonneg.lt_of_ne (Ne.symm h)⟩
    have he : ofUpper q = p := ofPlane_toPlane p
    exact he ▸ LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_ofUpper q hU
        (he ▸ hp)

end Niemytzki

namespace RationalTangentDisc

/-- The open upper half-plane together with the rational points of the axis is open
in the Niemytzki plane. -/
theorem isOpen_carrier : IsOpen carrier := by
  rw [isOpen_iff_mem_nhds]
  intro p hp
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨q, rfl⟩ := exists_rat_of_mem_carrier hp h
    exact Filter.mem_of_superset ((Niemytzki.hasBasis_nhds_axisPt q).mem_of_mem one_pos)
      (insert_disc_subset_carrier q 1)
  · exact Filter.mem_of_superset (Niemytzki.isOpen_compl_axis.mem_nhds h)
      fun z hz ↦ mem_carrier_of_pos (z.snd_nonneg.lt_of_ne (Ne.symm hz))

/-- The rational tangent disc space is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    RationalTangentDisc := by
  let := Niemytzki.locallyInjectivelyPathConnectedSpace
  exact locallyInjectivelyPathConnectedSpace_open isOpen_carrier

end RationalTangentDisc

end TopologyByExample
