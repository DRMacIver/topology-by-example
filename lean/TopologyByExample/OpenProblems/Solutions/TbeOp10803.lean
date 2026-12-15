/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# A non-rigid space with the fixed point property that is not a d-space

Take two disjoint copies of `ℕ`, with no order relation between the copies, and add a top
element; give the result the topology whose open sets are its upper sets. Continuous self-maps
are the monotone ones. A monotone map `f` either fixes the top, or sends every element into
the set below `m := f ⊤`; since `m` has only finitely many elements below it, a minimal
`x ≤ m` with `f x ≤ x` is a fixed point. Exchanging the two copies is a nontrivial homeomorphism.
The first copy is directed and its only upper bound is the top, which does not lie in its closure
(the lower set it generates), so the space is not a d-space.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp10803.exists_fixed_of_monotone`
* `TopologyByExample.OpenProblems.Solutions.TbeOp10803.curated100Frontier10803`

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10803

open TopologyByExample.OpenProblems.FrontierMined

/-- A monotone self-map of a partial order with a top element, in which every element other than
the top has finitely many elements below it, has a fixed point. -/
theorem exists_fixed_of_monotone {α : Type*} [PartialOrder α] [OrderTop α]
    (hfin : ∀ x ≠ (⊤ : α), (Iic x).Finite) {f : α → α} (hf : Monotone f) : ∃ x, f x = x := by
  by_cases htop : f ⊤ = ⊤
  · exact ⟨⊤, htop⟩
  have hS : {x | x ≤ f ⊤ ∧ f x ≤ x}.Finite := (hfin _ htop).subset fun x hx ↦ hx.1
  obtain ⟨y, ⟨hym, hyf⟩, hmin⟩ := hS.exists_minimal ⟨f ⊤, le_rfl, hf le_top⟩
  exact ⟨y, (Minimal.eq_of_le ⟨⟨hym, hyf⟩, hmin⟩ ⟨hyf.trans hym, hf hyf⟩ hyf)⟩

/-- Two copies of `ℕ` side by side, with a top element added. -/
abbrev TwoChainsTop : Type := WithTop (ℕ ⊕ ℕ)

/-- Below a point of `TwoChainsTop` other than the top there are finitely many points. -/
theorem twoChainsTop_finite_Iic (x : TwoChainsTop) (hx : x ≠ ⊤) : (Iic x).Finite := by
  obtain ⟨y | y, rfl⟩ := WithTop.ne_top_iff_exists.1 hx
  · refine (((finite_Iic y).image Sum.inl).image WithTop.some).subset fun z hz ↦ ?_
    induction z with
    | top => exact absurd hz (by simp)
    | coe z =>
      have hz' := WithTop.coe_le_coe.1 hz
      cases z with
      | inl k => exact ⟨_, ⟨k, Sum.inl_le_inl_iff.1 hz', rfl⟩, rfl⟩
      | inr k => exact absurd hz' Sum.not_inr_le_inl
  · refine (((finite_Iic y).image Sum.inr).image WithTop.some).subset fun z hz ↦ ?_
    induction z with
    | top => exact absurd hz (by simp)
    | coe z =>
      have hz' := WithTop.coe_le_coe.1 hz
      cases z with
      | inr k => exact ⟨_, ⟨k, Sum.inr_le_inr_iff.1 hz', rfl⟩, rfl⟩
      | inl k => exact absurd hz' Sum.not_inl_le_inr

/-- Two side-by-side copies of `ℕ` with a top, in the upper set topology, have the fixed point
property, are not rigid and are not a d-space. -/
theorem curated100Frontier10803 : Curated100Frontier10803 := by
  let : TopologicalSpace TwoChainsTop := Topology.upperSet _
  have hspec : ∀ x y : TwoChainsTop, SpecLE x y ↔ x ≤ y := fun x y ↦
    specLE_iff_specializes.trans IsUpperSet.specializes_iff_le
  refine ⟨TwoChainsTop, inferInstance, ⟨fun f hf ↦ exists_fixed_of_monotone
    twoChainsTop_finite_Iic (IsUpperSet.monotone_iff_continuous.2 hf)⟩, fun hD ↦ ?_,
    fun hR ↦ ?_⟩
  · let D : Set TwoChainsTop := range fun n : ℕ ↦ ((Sum.inl n : ℕ ⊕ ℕ) : TwoChainsTop)
    have hdir : DirectedOn SpecLE D := by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
      refine ⟨_, ⟨max i j, rfl⟩, (hspec _ _).2 ?_, (hspec _ _).2 ?_⟩ <;>
        exact WithTop.coe_le_coe.2 (Sum.inl_le_inl_iff.2 (by omega))
    obtain ⟨s, hs, hcl⟩ := hD.exists_lub_and_mem_closure D ⟨_, 0, rfl⟩ hdir
    rw [IsUpperSet.closure_eq_lowerClosure] at hcl
    obtain ⟨_, ⟨n, rfl⟩, hsn⟩ := hcl
    have h := (hspec _ _).1 (hs.1 _ ⟨n + 1, rfl⟩)
    have := Sum.inl_le_inl_iff.1 (WithTop.coe_le_coe.1 (h.trans hsn))
    omega
  · have h := congrArg (fun h : TwoChainsTop ≃ₜ TwoChainsTop ↦ h ((Sum.inl 0 : ℕ ⊕ ℕ) :
      TwoChainsTop)) (hR.out
        { toEquiv := (OrderIso.sumComm ℕ ℕ).withTopCongr.toEquiv
          continuous_toFun :=
            IsUpperSet.monotone_iff_continuous.1 (OrderIso.sumComm ℕ ℕ).withTopCongr.monotone
          continuous_invFun :=
            IsUpperSet.monotone_iff_continuous.1
              (OrderIso.sumComm ℕ ℕ).withTopCongr.symm.monotone })
    simp at h

end TopologyByExample.OpenProblems.Solutions.TbeOp10803
