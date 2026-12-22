/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameWedgeBase
import TopologyByExample.Spaces.TinyBundle020
import Mathlib.Topology.UrysohnsLemma

/-!
# Pointed domination of a wedge summand

If the unit lies off the summand, modify the inclusion near the vertex to
send that vertex to the unit. A pointed contraction of an open neighbourhood
suffices for this step. The path extension argument is adapted from
`HSpaceTransfer`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWFrame.Wedge.Based

open Set Topology CWComplexes WedgeAt
open scoped unitInterval

variable (b c : Based)

private theorem cutoff {A U : Set b.X} (hA : IsClosed A) (hU : IsOpen U) (h : A ⊆ U) :
    ∃ f : C(b.X, I), (∀ x ∉ U, f x = 0) ∧ (∀ x ∈ A, f x = 1) := by
  obtain ⟨f, h0, h1, hf⟩ := exists_continuous_zero_one_of_isClosed hU.isClosed_compl hA
    (disjoint_left.mpr fun _ hx ha ↦ hx (h ha))
  exact ⟨⟨fun x ↦ ⟨f x, hf x⟩, f.continuous.subtype_mk _⟩,
    fun _ hx ↦ Subtype.ext (h0 hx), fun _ hx ↦ Subtype.ext (h1 hx)⟩

private theorem shrink :
    ∃ (H : C(I × b.X, b.X)) (s : C(b.X, I)), (∀ x, H (0, x) = x) ∧
      (∀ t, H (t, b.pt) = b.pt) ∧ s b.pt = 1 ∧ (∀ x, s x = 0 ∨ H (1, x) = b.pt) := by
  classical
  obtain ⟨A, ha, hA, hAU⟩ := exists_mem_nhds_isClosed_subset (b.opened.mem_nhds b.mem)
  obtain ⟨B, hb, hB, hBA⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr ha)
  obtain ⟨u, hu0, hu1⟩ := b.cutoff hB isOpen_interior hBA
  obtain ⟨s, hs0, hs1⟩ := b.cutoff isClosed_singleton isOpen_interior
    (singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr hb))
  let H (p : I × b.X) : b.X := if h : p.2 ∈ b.U then
    (b.contraction.map (σ (p.1 * u p.2), ⟨p.2, h⟩)).val else p.2
  have hH : Continuous H := by
    have hc : (Prod.snd ⁻¹' b.U : Set (I × b.X)) ∪ Prod.snd ⁻¹' Aᶜ = univ :=
      eq_univ_of_forall fun p ↦ or_iff_not_imp_right.mpr fun hp ↦ hAU (not_not.mp hp)
    rw [← continuousOn_univ, ← hc]
    refine ContinuousOn.union_of_isOpen ?_ ?_ (b.opened.preimage continuous_snd)
      (hA.isOpen_compl.preimage continuous_snd)
    · rw [continuousOn_iff_continuous_domRestrict]
      let V := (Prod.snd ⁻¹' b.U : Set (I × b.X))
      have hv : Continuous (fun p : V ↦ (⟨p.val.2, p.property⟩ : b.U)) :=
        (continuous_snd.comp continuous_subtypeVal).subtype_mk _
      have ht : Continuous (fun p : V ↦ σ (p.val.1 * u p.val.2)) := by fun_prop
      refine (continuous_subtypeVal.comp
        (b.contraction.map.continuous.comp (ht.prodMk hv))).congr ?_
      intro p
      simp only [domRestrict, H, dite_eq_left (show p.val.2 ∈ b.U from p.property)]
      rfl
    · refine continuous_snd.continuousOn.congr ?_
      intro p hp
      have hu : u p.2 = 0 := hu0 _ (fun h ↦ hp (interior_subset h))
      simp only [H, hu, mul_zero, unitInterval.symm_zero]
      split
      · rw [b.contraction.finish]
      · rfl
  refine ⟨⟨H, hH⟩, s, ?_, ?_, hs1 _ rfl, ?_⟩
  · intro x
    change H (0, x) = x
    simp only [H, zero_mul, unitInterval.symm_zero]
    split
    · rw [b.contraction.finish]
    · rfl
  · intro t
    change H (t, b.pt) = b.pt
    rw [show H (t, b.pt) = _ from dite_eq_left b.mem, b.contraction.fixed]
  · intro x
    by_cases h : x ∈ interior B
    · right
      have hb' : x ∈ B := interior_subset h
      have hx := hAU (interior_subset (hBA hb'))
      change H (1, x) = b.pt
      simp only [H, dite_eq_left hx, hu1 x hb', one_mul, unitInterval.symm_one, b.contraction.start]
    · exact Or.inl (hs0 x h)

/-- A path-connected second summand allows the inclusion of the first
to be deformed into a pointed homotopy section. -/
theorem wedge_noH {Y : Type} [TopologicalSpace Y] [PathConnectedSpace Y] (y₀ : Y)
    (hb : ¬AdmitsHSpaceStructure b.X) :
    ¬AdmitsHSpaceStructure (WedgeAt b.X Y b.pt y₀) := by
  classical
  intro h
  obtain ⟨m⟩ := h.out
  let r : C(WedgeAt b.X Y b.pt y₀, b.X) := ⟨retractLeft, continuous_retractLeft⟩
  let i : C(b.X, WedgeAt b.X Y b.pt y₀) := ⟨inl, WedgeAt.continuous_inl⟩
  have hi (x : b.X) : r (i x) = x := retractLeft_inl x
  apply hb
  by_cases he : i (r m.e) = m.e
  · refine hSpace_of_pointed_domination m r i (r m.e) rfl he ?_
    rw [show r.comp i = ContinuousMap.id b.X from ContinuousMap.ext hi]
    exact ContinuousMap.HomotopyRel.refl _ _
  have hm : m.e ∈ range i ∪ range (inr (x₀ := b.pt) (y₀ := y₀)) := by
    exact Set.eq_univ_iff_forall.mp (WedgeAt.range_inl_union_range_inr
      (x₀ := b.pt) (y₀ := y₀)) m.e
  obtain ⟨y, hy⟩ := hm.resolve_left (by
    rintro ⟨x, hx⟩
    apply he
    rw [← hx, hi])
  obtain ⟨p⟩ := PathConnectedSpace.joined y₀ y
  let γ : C(I, WedgeAt b.X Y b.pt y₀) :=
    ⟨fun t ↦ inr (p t), WedgeAt.continuous_inr.comp p.continuous⟩
  have hγ₀ : γ 0 = i b.pt := by
    change inr (p 0) = inl b.pt
    rw [p.source, inl_base, inr_base]
  have hγ₁ : γ 1 = m.e := by
    change inr (p 1) = m.e
    rw [p.target, hy]
  have hγr (t) : r (γ t) = b.pt := retractLeft_inr _
  obtain ⟨H, s, h0, hfix, hs, hps⟩ := b.shrink
  let q : C(b.X, b.X) := ⟨fun x ↦ H (1, x), by fun_prop⟩
  let j : C(b.X, WedgeAt b.X Y b.pt y₀) := ⟨fun x ↦ if s x = 0 then i (q x) else γ (s x), by
    have hcover : {x | s x = 0} ∪ {x | q x = b.pt} = univ := eq_univ_of_forall hps
    rw [← continuousOn_univ, ← hcover]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (isClosed_eq s.continuous continuous_const)
      (isClosed_eq q.continuous continuous_const)
    · exact (i.continuous.comp q.continuous).continuousOn.congr fun _ hx ↦ ite_eq_left hx
    · refine (γ.continuous.comp s.continuous).continuousOn.congr ?_
      intro x hx
      change q x = b.pt at hx
      change (if s x = 0 then i (q x) else γ (s x)) = γ (s x)
      split_ifs with h
      · rw [hx, h, hγ₀]
      · rfl⟩
  have hj : j b.pt = m.e := by simp [j, hs, hγ₁]
  have hrj : r.comp j = q := by
    ext x
    change r (if s x = 0 then i (q x) else γ (s x)) = q x
    split_ifs with k
    · rw [hi]
    · exact (hγr _).trans ((hps x).resolve_left k).symm
  refine hSpace_of_pointed_domination m r j b.pt (hγ₁ ▸ hγr 1) hj ?_
  rw [hrj]
  exact { toFun := H
          continuous_toFun := H.continuous
          map_zero_left := h0
          map_one_left := fun _ ↦ rfl
          prop' := fun t x hx ↦ by rw [show x = b.pt from hx]; exact hfix t }

/-- Apply pointed domination to a pair of based complexes. -/
theorem join_noH (hc : PathConnectedSpace c.X) (hb : ¬AdmitsHSpaceStructure b.X) :
    ¬AdmitsHSpaceStructure (b.join c).X :=
  b.wedge_noH c.pt hb

end TopologyByExample.CWFrame.Wedge.Based
