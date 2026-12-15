/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Data.Fintype.Sum
public import TopologyByExample.Cardinals.LargePowerPeakTrace
public import TopologyByExample.Cardinals.SpacesCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Bounds for the space of finite unions of delayed paths

A single finite prefix can be recorded in isolation by delaying the
start until its length, then stopping immediately. Further paths started
late enough can supply any finite list of marks. Thus disjoint basic
opens have disjoint ordinary tests. Each point has finitely many marks,
giving both the lower bound for density and the upper bound for weight.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

open Cardinal

variable {I L : Type}

/-- The word stops immediately after t. -/
private def stop (t : Test I) (n : ℕ) : OnePoint I :=
  if h : n < t.1 then (t.2 ⟨n, h⟩ : OnePoint I) else OnePoint.infty

private theorem passes_stop (t v : Test I) :
    passes t.1 (stop t) v ↔ t = v := by
  constructor
  · rintro ⟨hle, h⟩
    have he : t.1 = v.1 := by
      refine hle.eq_or_lt.resolve_right fun hlt => ?_
      have h' := h ⟨t.1, hlt⟩
      simp only [stop, lt_self_iff_false, dite_false] at h'
      exact OnePoint.infty_ne_coe _ h'
    obtain ⟨n, t⟩ := t
    obtain ⟨m, v⟩ := v
    change n = m at he
    subst m
    refine congrArg (Sigma.mk n) (funext fun k => OnePoint.coe_injective ?_)
    simpa only [stop, k.isLt, dite_true, Fin.eta] using h k
  · rintro rfl
    exact ⟨le_rfl, fun k => by simp [stop, k.isLt]⟩

/-- Every ordinary open set meets every prescribed finite list of marks. -/
theorem meets (b : L → ℕ → I) {V : Set (Test I → Bool)} (hv : IsOpen V) (hn : V.Nonempty)
    {F : Set L} (hF : F.Finite) : ∃ y : Point b, y.val ∈ V ∧ F ⊆ marks b y.val := by
  classical
  obtain ⟨a, ha⟩ := hn
  obtain ⟨T, W, hw, hsub⟩ := isOpen_pi_iff.mp hv a ha
  obtain ⟨N, hN⟩ := (T.finite_toSet.image (fun t : Test I => t.1)).bddAbove
  let P := {t : Test I | t ∈ T ∧ a t = true}
  have hp : P.Finite := T.finite_toSet.subset fun _ h => h.1
  let instP := hp.fintype
  let instF := hF.fintype
  let s : P ⊕ F → ℕ := Sum.elim (fun t => t.val.1) (fun _ => N+1)
  let x : P ⊕ F → Word I := Sum.elim (fun t => stop t.val) (fun α => plain (b α.val))
  refine ⟨pointOf b s x, hsub (fun t ht => ?_), fun α hα =>
    mem_marks_merge.mpr ⟨Sum.inr ⟨α, hα⟩, rfl⟩⟩
  have he : merge s x t = a t := by
    rw [Bool.eq_iff_iff, merge_eq_true]
    constructor
    · rintro ⟨p | α, h⟩
      · have hpt := (passes_stop p.val t).mp h
        exact hpt ▸ p.property.2
      · exact ((Nat.not_succ_le_self N) (le_trans h.1 (hN (mem_image_of_mem _ ht)))).elim
    · intro h
      exact ⟨Sum.inl ⟨t, ht, h⟩, (passes_stop t t).mpr rfl⟩
  rw [pointOf_val, he]
  exact (hw t ht).2

variable {b : L → ℕ → I}

private theorem mk_test [Infinite I] : #(Test I) = #I := by
  have h := aleph0_le_mk I
  refine le_antisymm ?_ (mk_le_of_injective (f := fun i => (⟨1, fun _ => i⟩ : Test I)) ?_)
  · calc
      #(Test I) = Cardinal.sum (fun n : ℕ => #(Fin n → I)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ => #I) := by
        refine Cardinal.sum_le_sum _ _ fun n => ?_
        rw [mk_arrow, lift_id, lift_id, mk_fintype (Fin n), Fintype.card_fin]
        exact Cardinal.power_nat_le h
      _ = ℵ₀ * #I := by rw [Cardinal.sum_const, lift_id, lift_id, mk_nat]
      _ = #I := (Cardinal.mul_eq_max le_rfl h).trans (max_eq_right h)
  · intro i j he
    exact congrFun (eq_of_heq (Sigma.mk.inj he).2) 0

private theorem cube_weight [Infinite I] : weight (Test I → Bool) = #I := by
  have ht : ℵ₀ ≤ #(Test I) := (mk_test (I := I)).symm ▸ aleph0_le_mk I
  have e : (Test I → Bool) ≃ₜ CantorCube (#(Test I)) :=
    Homeomorph.piCongrLeft (Y := fun _ => Bool) Cardinal.outMkEquiv.symm
  exact (weight_homeomorph e).trans ((CantorCube.weight_eq ht).trans mk_test)

theorem card_le [Infinite I] (b : L → ℕ → I) : card (Point b) ≤ 2 ^ #I := by
  apply (card_le_iff ((aleph0_le_mk I).trans (cantor _).le)).mpr
  refine (mk_le_of_injective (f := Point.val) (fun _ _ => Point.ext)).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_test]

theorem cellularity_eq [LinearOrder I] [LinearOrder L] (hb : Increasing b) :
    cellularity (Point b) = ℵ₀ := by
  refine le_antisymm ((cellularity_le_iff le_rfl).mpr ?_) (aleph0_le_cellularity _)
  intro S ho hd
  have h (U : S) : ∃ (x : Point b) (V : Set (Test I → Bool)), IsOpen V ∧ x.val ∈ V ∧
      ∀ y : Point b, marks b x.val ⊆ marks b y.val → y.val ∈ V → y ∈ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    exact ⟨x, isOpen_iff.mp (ho _ U.property).1 x hx⟩
  choose x V hv hx hs using h
  have hdisj {U W : S} (hne : U ≠ W) : Disjoint (V U) (V W) := by
    refine disjoint_left.mpr fun z hz hz' => ?_
    obtain ⟨y, hy, hyF⟩ := meets b ((hv U).inter (hv W)) ⟨z, hz, hz'⟩
      ((marks_finite hb (x U)).union (marks_finite hb (x W)))
    have h₁ := hs U y (subset_union_left.trans hyF) hy.1
    have h₂ := hs W y (subset_union_right.trans hyF) hy.2
    exact disjoint_left.mp (hd U.property W.property (fun he => hne (Subtype.ext he))) h₁ h₂
  have hinj : Injective V := by
    intro U W he
    by_contra hne
    exact disjoint_left.mp (hdisj hne) (hx U) (he ▸ hx U)
  have e : (Test I → Bool) ≃ₜ CantorCube (#(Test I)) :=
    Homeomorph.piCongrLeft (Y := fun _ => Bool) Cardinal.outMkEquiv.symm
  have hcc := (cellularity_homeomorph e).trans (CantorCube.cellularity_eq _)
  rw [← mk_range_eq V hinj]
  refine (cellularity_le_iff le_rfl).mp hcc.le (range V) ?_ ?_
  · rintro _ ⟨U, rfl⟩
    exact ⟨hv U, (x U).val, hx U⟩
  · rintro _ ⟨U, rfl⟩ _ ⟨W, rfl⟩ hne
    exact hdisj (fun h => hne (congrArg V h))

theorem character_le [Infinite I] (b : L → ℕ → I) : character (Point b) ≤ #I := by
  refine (character_le_iff (aleph0_le_mk I)).mpr fun x => ?_
  have hr := (character_le_weight (Test I → Bool)).trans_eq cube_weight
  obtain ⟨B, ho, hb, hc⟩ := (character_le_iff (aleph0_le_mk I)).mp hr x.val
  let cut := cone b (marks b x.val)
  refine ⟨cut '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact ⟨isOpen_cone _ _ (ho v hv).1, Subset.rfl, (ho v hv).2⟩
  · intro U hU hxU
    obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp hU x hxU
    obtain ⟨v, hv', hvv⟩ := hb V hv hxv
    exact ⟨cut v, mem_image_of_mem cut hv', fun y hy => hs y hy.1 (hvv hy.2)⟩

theorem weight_le [LinearOrder I] [LinearOrder L] [Infinite I] (hb : Increasing b) (hIL : #I ≤ #L) :
    weight (Point b) ≤ #L := by
  have hL := (aleph0_le_mk I).trans hIL
  have : Infinite L := aleph0_le_mk_iff.mp hL
  obtain ⟨B, hbasis, hm⟩ := (weight_le_iff (aleph0_le_mk I)).mp cube_weight.le
  let basic (p : B × Finset L) := cone b (p.2 : Set L) p.1.val
  refine (weight_le_iff hL).mpr ⟨range basic, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨p, rfl⟩
      exact isOpen_cone _ _ (hbasis.isOpen p.1.property)
    · intro x U hx hU
      obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp hU _ hx
      obtain ⟨W, hw, hxw, hwv⟩ := hbasis.exists_subset_of_mem_open hxv hv
      let p : B × Finset L := (⟨W, hw⟩, (marks_finite hb x).toFinset)
      refine ⟨_, mem_range_self p, ?_, ?_⟩
      · exact ⟨(marks_finite hb x).coe_toFinset.subset, hxw⟩
      · exact fun y hy => hs y ((marks_finite hb x).coe_toFinset.ge.trans hy.1) (hwv hy.2)
  · refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite]
    exact (mul_le_mul' (hm.trans hIL) le_rfl).trans_eq (Cardinal.mul_eq_self hL)

theorem le_density [LinearOrder I] [LinearOrder L] (hb : Increasing b) :
    #L ≤ density (Point b) := by
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density (Point b)
  have hcov : (univ : Set L) ⊆ ⋃ x : D, marks b x.val.val := by
    intro a _
    obtain ⟨p, hp, hpa⟩ := meets b isOpen_univ univ_nonempty (finite_singleton a)
    obtain ⟨y, hy, hyD⟩ := dense_iff_inter_open.mp hd _ (isOpen_cone b {a} isOpen_univ)
      ⟨p, hpa, hp⟩
    exact mem_iUnion.mpr ⟨⟨y, hyD⟩, hy.1 (mem_singleton a)⟩
  calc
    #L = #(univ : Set L) := mk_univ.symm
    _ ≤ #(⋃ x : D, marks b x.val.val) := mk_le_mk_of_subset hcov
    _ ≤ #D * ℵ₀ := (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun x => by
        have : Finite (marks b x.val.val) := marks_finite hb x.val
        exact (lt_aleph0_of_finite _).le))
    _ ≤ density (Point b) * ℵ₀ := mul_le_mul' hc le_rfl
    _ = density (Point b) := Cardinal.mul_eq_left (aleph0_le_density _)
      (aleph0_le_density _) aleph0_ne_zero

assert_standard_axioms cellularity_eq
assert_standard_axioms le_density

end ScaleCone

end TopologyByExample.Cardinals
