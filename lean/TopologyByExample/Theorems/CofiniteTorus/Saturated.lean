/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteTorus.Obstruction
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Paracompactness
import Mathlib.Topology.LocalAtTarget
import Mathlib.Topology.NoetherianSpace

/-!
# Paracompactness for unions of vertical sections

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

universe u v

variable {X : Type u} [TopologicalSpace X] {g : X ≃ₜ X} {ι : Type v}
  {S : Set (Space g ι)}

/-- For a union of full vertical sections, paracompactness reduces exactly to
paracompactness of the surviving labels. -/
theorem paracompact_saturated (hs : Saturated S) :
    ParacompactSpace S ↔ ParacompactSpace (full S) := by
  constructor
  · intro
    have he : full S = (fun x ↦ fold g ι (x, start)) ⁻¹' S :=
      Set.ext fun x ↦ ⟨fun hx ↦ hx start, hs x start⟩
    rw [he]
    exact paracompact_preimage ((section_closed g ι start).isProperMap.restrictPreimage S)
  intro h
  let T := fold g ι ⁻¹' S
  have : ParacompactSpace T := by
    have he : T = Prod.fst ⁻¹' full S :=
      Set.ext fun p ↦ ⟨hs p.1 p.2, fun hp ↦ hp p.2⟩
    rw [he]
    exact paracompact_preimage (isProperMap_fst_of_compactSpace.restrictPreimage (full S))
  let a (p : T) : T := ⟨(g.symm p.val.1, stop), by
    change fold g ι (g.symm p.val.1, stop) ∈ S
    rw [fold_stop, g.apply_symm_apply]
    exact hs _ _ p.property start⟩
  let b (p : T) : T := ⟨(g p.val.1, start), hs _ _ p.property stop⟩
  have ca : Continuous a := (((g.symm.continuous.comp continuous_fst).comp
    continuous_subtypeVal).prodMk continuous_const).subtype_mk _
  have cb : Continuous b := (((g.continuous.comp continuous_fst).comp
    continuous_subtypeVal).prodMk continuous_const).subtype_mk _
  let : TopologicalSpace (Option Bool) := ⊥
  have : DiscreteTopology (Option Bool) := ⟨rfl⟩
  let f (p : Option Bool × T) : T := p.1.elim p.2 (fun c ↦ if c then a p.2 else b p.2)
  have cf : Continuous f := by
    apply continuous_prod_of_discrete_left.mpr
    rintro (_ | (_ | _))
    exacts [continuous_id, cb, ca]
  refine (paracompact_iff_of_family ((proper_fold g ι).restrictPreimage S)
    (S.restrictPreimage_surjective (surjective_fold g ι)) cf ?_).mp inferInstance
  intro x z he
  rcases (fold_eq g ι x.val z.val).mp (congrArg Subtype.val he) with h | ⟨_, h⟩ | ⟨_, h⟩
  exacts [⟨none, Subtype.ext h⟩, ⟨some true, Subtype.ext h⟩, ⟨some false, Subtype.ext h⟩]

/-- For dense families of full sections over a hereditarily paracompact
base with countable closed pseudocharacter, countable paracompactness and
paracompactness are both equivalent to saturation. -/
theorem paracompact_criterion [Infinite ι] [HereditarilyParacompactSpace X]
    (hc : CountableClosedPseudocharacter X) (hd : Dense (full S)) :
    (CountablyParacompactSpace S ↔ Saturated S) ∧ (ParacompactSpace S ↔ Saturated S) := by
  have h (hs : Saturated S) : ParacompactSpace S :=
    (paracompact_saturated hs).mpr (HereditarilyParacompactSpace.out _)
  exact ⟨⟨fun _ ↦ saturated_of_countablyParacompact hc hd,
    fun hs ↦ have := h hs; inferInstance⟩,
    ⟨fun _ ↦ saturated_of_countablyParacompact hc hd, h⟩⟩

/-- All except the labels in the projection of a compact set survive in full.
This gives density as soon as the base is nowhere locally compact. -/
theorem full_dense [NowhereLocallyCompactSpace X] {K : Set (Space g ι)} (hk : IsCompact K) :
    Dense (full Kᶜ) := by
  let A := Prod.fst '' (fold g ι ⁻¹' K)
  have ha : IsCompact A := ((proper_fold g ι).isCompact_preimage hk).image continuous_fst
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  by_contra hn
  have hs : U ⊆ A := by
    intro x hx
    by_contra hm
    exact hn ⟨x, hx, fun t ht ↦ hm ⟨(x, t), ht, rfl⟩⟩
  obtain ⟨x, hx⟩ := hu
  have hi : x ∈ interior A := interior_maximal hs ho hx
  rwa [NowhereLocallyCompactSpace.out _ ha] at hi

end TopologyByExample.CofiniteTorus
