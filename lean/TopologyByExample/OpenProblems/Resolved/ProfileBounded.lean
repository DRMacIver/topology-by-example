/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileSelections
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
import Mathlib.Tactic

/-!
# The ω-bounded group of observations

Adapt the Boolean group of TBE-OP-0677 to a matrix indexed by ω₂.
Every countable subset lies in a compact piece. The choice of small
witnesses now puts its tightness at most ℵ₁.

Adapted from the proof of TBE-OP-0677 written by Codex under the
direction of Deklan Webster. This file was written by Codex (OpenAI's
AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal TopologyByExample.PLotsSpace

namespace TopologyByExample.OpenProblems.Resolved.ProfileFunctional

local notation "Ω" => OmegaOne
local notation "Γ" => OmegaTwo

open Topology Solutions.TbeOp0434

variable (m : Γ → Col)

/-- The row of a single observation. -/
def values (t : Test) : Γ → ZMod 2 := fun b ↦ t.f (m b)

private theorem represented (f : Col →+ ZMod 2) {C : Set Γ} (hc : C.Countable)
    (h : ∀ u v, EqOn u v C → f u = f v) :
    (fun b ↦ f (m b)) ∈ range (values m) := by
  obtain ⟨a, ha⟩ := (hc.insert ⊥).exists_eq_range (insert_nonempty _ _)
  have hs : C ⊆ range a := ha ▸ subset_insert _ _
  exact ⟨⟨f, a, fun u v he ↦ h u v (he.mono hs)⟩, rfl⟩

/-- The values of countably supported observations form a subgroup. -/
def subgroup : AddSubgroup (Γ → ZMod 2) where
  carrier := range (values m)
  zero_mem' := ⟨⟨0, fun _ ↦ ⊥, fun _ _ _ ↦ rfl⟩, rfl⟩
  neg_mem' := by
    rintro _ ⟨t, rfl⟩
    exact represented m (-t.f) t.small fun u v h ↦ congrArg Neg.neg (t.agree u v h)
  add_mem' := by
    rintro _ _ ⟨t, rfl⟩ ⟨s, rfl⟩
    exact represented m (t.f + s.f) (t.small.union s.small) fun u v h ↦
      congrArg₂ (· + ·) (t.agree u v (h.mono subset_union_left))
        (s.agree u v (h.mono subset_union_right))

/-- The group as a space. -/
abbrev G := ↥(subgroup m)

/-- Observation as a group element. -/
def point (t : Test) : G m := ⟨values m t, mem_range_self t⟩

theorem omega_bounded (A : Set (G m)) (ha : A.Countable) : IsCompact (closure A) := by
  have : Countable A := ha
  choose t ht using fun x : A ↦ (show ∃ t, values m t = x.val.val from x.val.property)
  let C := ⋃ x : A, (t x).S
  have hc : C.Countable := countable_iUnion fun x ↦ (t x).small
  let D : Set (Col → ZMod 2) := {f | (∀ u v, f (u + v) = f u + f v) ∧
    ∀ u v, EqOn u v C → f u = f v}
  have hd : IsClosed D := by
    have he (x : Col) : Continuous (fun f : Col → ZMod 2 ↦ f x) := continuous_apply x
    simp only [D, ofPred_and, ofPred_forall]
    exact (isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
      isClosed_eq (he _) ((he _).add (he _))).inter (isClosed_iInter fun _ ↦
        isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_eq (he _) (he _))
  let ev (f : D) : G m := ⟨fun b ↦ f.val (m b),
    represented m (AddMonoidHom.mk' f.val f.property.1) hc f.property.2⟩
  have : CompactSpace D := isCompact_iff_compactSpace.mp hd.isCompact
  have he : Continuous ev := by
    have H : Continuous (fun f : D ↦ fun b ↦ f.val (m b)) :=
      continuous_pi fun b ↦ (continuous_apply (m b)).comp continuous_subtypeVal
    exact H.subtype_mk _
  have hs : A ⊆ range ev := by
    intro y hy
    let x : A := ⟨y, hy⟩
    have hx : ⇑(t x).f ∈ D := ⟨map_add _, fun u v he ↦ (t x).agree _ _
      (he.mono (subset_iUnion (fun z : A ↦ (t z).S) x))⟩
    exact ⟨⟨_, hx⟩, Subtype.ext (ht x)⟩
  have hk := isCompact_range he
  exact hk.of_isClosed_subset isClosed_closure (closure_minimal hs hk.isClosed)

theorem finite_test {U : Set (G m)} (hu : IsOpen U) {x : G m} (hx : x ∈ U) :
    ∃ F : Finset Γ, ∀ y : G m, EqOn y.val x.val F → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, u, h, hf⟩ := isOpen_pi_iff.mp hv x.val hx
  refine ⟨F, fun y hy ↦ hf ?_⟩
  intro j hj
  rw [hy hj]
  exact (h j hj).2

theorem tight (h : Cardinals.GCH.{0}) (hm : Generic m) : topTightness (G m) ≤ ℵ₁ := by
  apply topTightness_le_iff.mpr
  intro A x hx
  let D := (point m) ⁻¹' A
  have hd : Approximates m D x.val := by
    intro F
    let U (b : Γ) := {y : G m | y.val b = x.val b}
    have ho (b : Γ) : IsOpen (U b) := by
      have he : Continuous fun y : G m ↦ y.val b :=
        (continuous_apply b).comp continuous_subtypeVal
      exact (isOpen_discrete ({x.val b} : Set (ZMod 2))).preimage he
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ (isOpen_biInter_finset (s := F)
      fun b _ ↦ ho b) (mem_iInter₂.mpr fun _ _ ↦ rfl)
    obtain ⟨t, ht⟩ := (show ∃ t, values m t = y.val from y.property)
    have he : point m t = y := Subtype.ext ht
    subst y
    exact ⟨t, hy', fun b hb ↦ mem_iInter₂.mp hy b hb⟩
  obtain ⟨E, he, hl, ha⟩ := small_witness h hm hd
  refine ⟨point m '' E, image_subset_iff.mpr he, mk_image_le.trans hl,
    mem_closure_iff.mpr fun U hu hU ↦ ?_⟩
  obtain ⟨F, hf⟩ := finite_test m hu hU
  obtain ⟨t, ht, he⟩ := ha F
  exact ⟨point m t, hf _ (fun b hb ↦ he b hb), mem_image_of_mem _ ht⟩

end TopologyByExample.OpenProblems.Resolved.ProfileFunctional
