/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInjective
public import TopologyByExample.Theorems.ExceptionalClosedPoints
public import TopologyByExample.Theorems.LeafBundle025
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.DoubleRecognition
import Mathlib.Tactic.TypeStar

/-!
# Moving a cut point in an abelian action

With no closed points, a compact space has a specialisation of
each point in a nonsingleton indistinguishability class. For an
Artinian space with no isolated points, it has such a generisation.
In either case every cut point is fixed by every homeomorphism if
the group is abelian.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AbelianHomeomorphismGroup

variable {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]

private theorem fixed {p : X} (hp : ¬ IsPreconnected ({p}ᶜ : Set X)) (f : X ≃ₜ X)
    (extend : f p ≠ p → ∀ U V : Set X, IsOpen U → IsOpen V → {p}ᶜ ⊆ U ∪ V →
      ({p}ᶜ ∩ (U ∩ V) : Set X) = ∅ → f p ∈ V → IsOpen (U \ {p}) ∧ IsOpen (V ∪ {p})) :
    f p = p := by
  by_contra hn
  have aux (U V : Set X) (hu : IsOpen U) (hv : IsOpen V) (hc : {p}ᶜ ⊆ U ∪ V)
      (hU : ({p}ᶜ ∩ U).Nonempty) (hV : ({p}ᶜ ∩ V).Nonempty) (hd : {p}ᶜ ∩ (U ∩ V) = ∅)
      (hf : f p ∈ V) : False := by
    obtain ⟨h₁, h₂⟩ := extend hn U V hu hv hc hd hf
    obtain ⟨x, hx, hxu⟩ := hU
    obtain ⟨y, -, hyv⟩ := hV
    have cov : univ ⊆ (U \ {p}) ∪ (V ∪ {p}) := by
      intro z _
      by_cases hz : z = p
      · exact Or.inr (Or.inr hz)
      exact (hc hz).imp (fun h ↦ ⟨h, hz⟩) Or.inl
    obtain ⟨z, -, ⟨hzu, hz⟩, hzv | hzp⟩ :=
      isPreconnected_univ _ _ h₁ h₂ cov ⟨x, trivial, hxu, hx⟩ ⟨y, trivial, Or.inl hyv⟩
    · exact (show z ∈ (∅ : Set X) from hd ▸ ⟨hz, hzu, hzv⟩)
    exact hz hzp
  unfold IsPreconnected at hp
  push Not at hp
  obtain ⟨U, V, hu, hv, hc, hU, hV, hd⟩ := hp
  rcases hc hn with h | h
  · exact aux V U hv hu (union_comm U V ▸ hc) hV hU (by rwa [inter_comm V U]) h
  exact aux U V hu hv hc hU hV hd h

omit [PreconnectedSpace X] in
private theorem pair [AbelianHomeomorphismGroup X] {x y : X}
    (hy : y ≠ x) (hxy : Inseparable x y) (f : X ≃ₜ X) : Inseparable (f x) x :=
  (DoubleRecognition.support hy hxy f).elim (fun he ↦ by rw [he])
    (fun he ↦ he.symm ▸ hxy.symm)

variable [AbelianHomeomorphismGroup X]

/-- A cut point is fixed under an abelian action on a compact space
without closed points. -/
theorem fixed_no_closed [CompactSpace X] (hn : ¬ HasClosedPoint X)
    {p : X} (hp : ¬ IsPreconnected ({p}ᶜ : Set X)) (f : X ≃ₜ X) : f p = p := by
  have ho := (isClosed_or_isOpen_of_cut hp).resolve_left fun hc ↦ hn ⟨p, hc⟩
  apply fixed hp f
  intro hfp U V hu hv hc hd hf
  refine ⟨?_, hv.union ho⟩
  have eq : U \ {p} = U \ closure {p} := by
    refine Subset.antisymm (fun x hx ↦ ⟨hx.1, fun hxp ↦ ?_⟩)
      (sdiff_subset_sdiff_right subset_closure)
    obtain ⟨y, hy, hyc | ⟨z, hz, hyz⟩⟩ := ExceptionalClosedPoints.test
      (E := {y : X | ∃ z ≠ y, Inseparable y z})
      (fun _ b ha _ h ↦ by_contra fun hn ↦ ha ⟨b, Ne.symm hn, h⟩) x isClosed_closure.isCompact
    · exact hn ⟨y, hyc⟩
    have hxy := specializes_iff_mem_closure.mpr hy
    have hpy := (specializes_iff_mem_closure.mpr hxp).trans hxy
    have hy' : y ∈ ({p}ᶜ : Set X) := fun he ↦ hx.2 (hxy.mem_open ho he)
    have hyu : y ∈ U := (hc hy').resolve_right fun hyv ↦
      show x ∈ (∅ : Set X) from hd ▸ ⟨hx.2, hx.1, hxy.mem_open hv hyv⟩
    have hfy : f p ⤳ y := (hpy.map f.continuous).trans (pair hz hyz f).specializes
    exact (show f p ∈ (∅ : Set X) from hd ▸ ⟨hfp, hfy.mem_open hu hyu, hf⟩)
  rw [eq]
  exact hu.sdiff isClosed_closure

/-- A cut point is fixed under an abelian action on an Artinian space
without isolated points. -/
theorem fixed_no_isolated [ArtinianSpace X] (hn : ¬ HasIsolatedPoint X)
    {p : X} (hp : ¬ IsPreconnected ({p}ᶜ : Set X)) (f : X ≃ₜ X) : f p = p := by
  have hcl := (isClosed_or_isOpen_of_cut hp).resolve_right fun ho ↦ hn ⟨p, ho⟩
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  apply fixed hp f
  intro _ U V hu hv hc hd hf
  refine ⟨hu.sdiff hcl, ?_⟩
  have hsub : nhdsKer {p} ⊆ V ∪ {p} := by
    intro x hx
    by_contra h
    have hxp : x ∈ ({p}ᶜ : Set X) := fun he ↦ h (Or.inr he)
    have hxu := (hc hxp).resolve_right fun he ↦ h (Or.inl he)
    obtain ⟨W, hw, ho, ⟨y, hy⟩, hm⟩ := ArtinianSpace.exists_open_indiscrete
      ((hu.sdiff hcl).inter (isOpen_nhdsKer (s := {p}))) ⟨x, ⟨hxu, hxp⟩, hx⟩
    obtain ⟨z, hz, hzy⟩ : ∃ z ∈ W, z ≠ y := by
      by_contra! hs
      exact hn ⟨y, show IsOpen ({y} : Set X) from
        (Subset.antisymm (show W ⊆ {y} from fun z hz ↦ hs z hz) (singleton_subset_iff.mpr hy)) ▸ ho⟩
    have hyz : Inseparable y z :=
      (indiscrete_iff_forall_inseparable.mp hm ⟨y, hy⟩ ⟨z, hz⟩).map continuous_subtypeVal
    have hyp : y ⤳ p := mem_nhdsKer_singleton.mp (hw hy).2
    have hvy := ((pair hzy hyz f).symm.specializes.trans (hyp.map f.continuous)).mem_open hv hf
    exact (show y ∈ (∅ : Set X) from hd ▸ ⟨(hw hy).1.2, (hw hy).1.1, hvy⟩)
  rw [show V ∪ {p} = V ∪ nhdsKer {p} from
    Subset.antisymm (union_subset_union_right _ subset_nhdsKer)
      (union_subset subset_union_left hsub)]
  exact hv.union isOpen_nhdsKer

omit [PreconnectedSpace X] in
/-- For a compact space with no closed point, a cut forces fixed points. -/
theorem hfpp_no_closed [CompactSpace X] [h : HasCutPoint X] (hn : ¬ HasClosedPoint X) :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := h.exists_point
  exact ⟨fun f ↦ ⟨p, fixed_no_closed hn hp f⟩⟩

omit [PreconnectedSpace X] in
/-- For an Artinian space with no isolated point, a cut forces fixed points. -/
theorem hfpp_no_isolated [ArtinianSpace X] [h : HasCutPoint X] (hn : ¬ HasIsolatedPoint X) :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := h.exists_point
  exact ⟨fun f ↦ ⟨p, fixed_no_isolated hn hp f⟩⟩


omit [PreconnectedSpace X] in
/-- In an Artinian semiregular space without isolated points, an abelian
action preserves all open sets. In particular, closed points are fixed. -/
theorem fixed_closed [ArtinianSpace X] [SemiregularSpace X]
    (hn : ¬ HasIsolatedPoint X) (e : X ≃ₜ X) {p : X} (hp : IsClosed ({p} : Set X)) :
    e p = p := by
  by_contra he
  obtain ⟨U, hu, hu', heU⟩ :=
    SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open he hp.isOpen_compl
  have hw : IsOpen U := SemiregularSpace.isTopologicalBasis.isOpen hu
  have hs : e.symm '' U ⊆ closure U := by
    rintro _ ⟨x, hx, rfl⟩
    apply mem_closure_iff.mpr
    intro V hv hV
    obtain ⟨W, hW, ho, ⟨y, hy⟩, hm⟩ := ArtinianSpace.exists_open_indiscrete
      (hw.inter (hv.preimage e.symm.continuous)) ⟨x, hx, hV⟩
    obtain ⟨z, hz, hzy⟩ : ∃ z ∈ W, z ≠ y := by
      by_contra! hh
      have eq : W = {y} :=
        Subset.antisymm (fun z hz ↦ hh z hz) (singleton_subset_iff.mpr hy)
      exact hn ⟨y, eq ▸ ho⟩
    have hyz : Inseparable y z :=
      (indiscrete_iff_forall_inseparable.mp hm ⟨y, hy⟩ ⟨z, hz⟩).map continuous_subtypeVal
    exact ⟨e.symm y, (hW hy).2, ((pair hzy hyz e.symm).mem_open_iff hw).mpr (hW hy).1⟩
  have hh := interior_maximal hs (e.symm.isOpenMap U hw)
  rw [show interior (closure U) = U from hu] at hh
  exact heU (hh ⟨e p, hu', e.symm_apply_apply _⟩) rfl

omit [PreconnectedSpace X] in
/-- A closed point forces fixed points for abelian actions under these hypotheses. -/
theorem hfpp_semiregular [ArtinianSpace X] [SemiregularSpace X] [HasClosedPoint X]
    (hn : ¬ HasIsolatedPoint X) : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  exact ⟨fun e ↦ ⟨p, fixed_closed hn e hp⟩⟩

end TopologyByExample.AbelianHomeomorphismGroup
