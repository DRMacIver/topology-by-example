/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComponentHomology
public import TopologyByExample.Theorems.Develop
import all TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallCardinalities

/-!
# Homotopy and dimension of spaces with at most three points

Every path component of such a space is biconnected. A separate counting
argument applied to minimal subcovers bounds the covering dimension.
We also record the separation property forced by a development.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Symmetry of membership in stars makes specialisation symmetric. -/
theorem Develop.r0_homotopy [h : Develop.Developable X] : R0Space X := by
  obtain ⟨V, ho, hd⟩ := h.out
  refine ⟨⟨fun x y h ↦ specializes_iff_forall_open.mpr ?_⟩⟩
  intro U hU hx
  obtain ⟨n, hn⟩ := hd x U (hU.mem_nhds hx)
  exact hn y (h.mem_open (ho n y).1 (ho n y).2) (ho n y).2

namespace SmallHomotopy

/-- A connected space on at most three points cannot be split into two
nonsingleton connected sets. -/
theorem biconnected [PreconnectedSpace X] (h : ¬4 ≤ #X) : BiconnectedSpace X := by
  refine ⟨fun A B _ _ hd hu ↦ ?_⟩
  by_contra hn
  rw [not_or] at hn
  have ha : 2 ≤ #A := two_le_iff_one_lt.mpr
    (lt_of_not_ge (mt mk_le_one_iff_set_subsingleton.mp hn.1))
  have hb : 2 ≤ #B := two_le_iff_one_lt.mpr
    (lt_of_not_ge (mt mk_le_one_iff_set_subsingleton.mp hn.2))
  apply h
  rw [← mk_univ, ← hu, mk_union_of_disjoint hd]
  exact (by norm_num : (4 : Cardinal) = 2 + 2).le.trans (add_le_add ha hb)

/-- All positive homotopy groups are trivial for spaces with at most three points. -/
theorem trivial (h : ¬4 ≤ #X) (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  have : BiconnectedSpace (pathComponent x) :=
    biconnected (fun hx ↦ h (hx.trans (mk_set_le _)))
  let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  have hv (p : GenLoop (Fin n) X x) (t : Fin n → I) : p.val t ∈ pathComponent x := by
    let : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
    exact (isPathConnected_range p.val.continuous).subset_pathComponent
      ⟨0, p.property _ ⟨⟨0, hn⟩, Or.inl rfl⟩⟩ (mem_range_self t)
  let lift (p : GenLoop (Fin n) X x) : GenLoop (Fin n) (pathComponent x) y :=
    ⟨⟨fun t ↦ ⟨p.val t, hv p t⟩, p.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (p.property t ht)⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  have hh : GenLoop.Homotopic (lift p) (lift q) :=
    Quotient.exact ((BiconnectedSpace.subsingleton_homotopyGroup y n hn).elim ⟦lift p⟧ ⟦lift q⟧)
  obtain ⟨H⟩ := hh
  change p.val.HomotopicRel q.val (Cube.boundary (Fin n))
  exact ⟨{
    toFun := fun u ↦ (H u).val
    continuous_toFun := continuous_subtypeVal.comp H.continuous
    map_zero_left := fun t ↦ congrArg Subtype.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Subtype.val (H.apply_one t)
    prop' := fun s t ht ↦ congrArg Subtype.val (H.prop' s t ht)
  }⟩

private theorem pi1 (h : ¬4 ≤ #X) (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := trivial h x 1 Nat.one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).symm.injective.subsingleton

/-- Fundamental groups on at most three points are finite. -/
theorem finite (h : ¬4 ≤ #X) : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := pi1 h x; infer_instance⟩

/-- Fundamental groups on at most three points have no torsion. -/
theorem torsionFree (h : ¬4 ≤ #X) : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (pi1 h x).elim _ _⟩

/-- Higher homotopy groups on at most three points vanish. -/
theorem aspherical (h : ¬4 ≤ #X) : AsphericalSpace X :=
  ⟨fun x n hn ↦ trivial h x n (by omega)⟩

/-- A minimal subcover of a space on at most three points has multiplicity at most two. -/
theorem dimension (h : ¬4 ≤ #X) : DimAtMostOneSpace X := by
  classical
  have : Finite X := by_contra fun hf ↦ h (SmallCardinalities.four_of_not_finite hf)
  let := Fintype.ofFinite X
  have hcard : Fintype.card X < 4 := by
    rw [mk_fintype] at h
    exact_mod_cast lt_of_not_ge h
  refine ⟨fun m U ho hc ↦ ?_⟩
  let A := {J : Set (Fin m) | ∀ x, ∃ i ∈ J, x ∈ U i}
  have ha : Set.univ ∈ A := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, U i)
    exact ⟨i, mem_univ _, hi⟩
  obtain ⟨J, hj, hmin⟩ := (toFinite A).exists_minimal ⟨Set.univ, ha⟩
  let V (i : Fin m) := if i ∈ J then U i else ∅
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases hi : i ∈ J <;> simp [V, hi, ho i]
  · by_cases hi : i ∈ J <;> simp [V, hi]
  · obtain ⟨i, hi, hx⟩ := hj x
    exact mem_iUnion.mpr ⟨i, by simpa [V, hi] using hx⟩
  let S := {i | x ∈ V i}
  have hi (i : S) : i.val ∈ J ∧ x ∈ U i.val := by
    have h : x ∈ V i.val := i.property
    unfold V at h
    split_ifs at h with e
    · exact ⟨e, h⟩
    contradiction
  have priv (i : S) : ∃ y, y ∈ U i.val ∧ ∀ j : S, y ∈ U j.val → j = i := by
    have hd : J \ {i.val} ∉ A := fun habs ↦ (hmin habs sdiff_subset (hi i).1).2 rfl
    change ¬∀ y, ∃ j ∈ J \ {i.val}, y ∈ U j at hd
    push Not at hd
    obtain ⟨y, hy⟩ := hd
    have he (j : Fin m) (hj : j ∈ J) (hw : y ∈ U j) : j = i.val := by
      by_contra hne
      exact hy j ⟨hj, hne⟩ hw
    obtain ⟨k, hk, hw⟩ := hj y
    exact ⟨y, he k hk hw ▸ hw, fun j hu ↦ Subtype.ext (he _ (hi j).1 hu)⟩
  choose y hy hs using priv
  by_contra hn
  have ne (i : S) : y i ≠ x := by
    intro he
    have he' (j : S) : j = i := hs i j (he.symm ▸ (hi j).2)
    have hsub : S.Subsingleton := fun j hj k hk ↦
      congrArg Subtype.val ((he' ⟨j, hj⟩).trans (he' ⟨k, hk⟩).symm)
    exact (not_lt_of_ge ((ncard_le_one_iff_subsingleton.mpr hsub).trans (by decide)))
      (lt_of_not_ge hn)
  let f : Option S → X
    | none => x
    | some i => y i
  have hf : Function.Injective f := by
    rintro (_ | i) (_ | j) he
    · rfl
    · exact ((ne j) he.symm).elim
    · exact ((ne i) he).elim
    · exact congrArg some (hs j i ((show y i = y j from he) ▸ hy i))
  have hl := Fintype.card_le_of_injective f hf
  rw [Fintype.card_option, ← Nat.card_eq_fintype_card, Nat.card_coe_set_eq] at hl
  rw [not_le] at hn
  change 1 + 1 < S.ncard at hn
  omega

end SmallHomotopy

end TopologyByExample
