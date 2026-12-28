/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.Cardinals.Inequalities

/-!
# Linearly Lindelöf spaces of size ℵ_ω under GCH

A linearly Lindelöf space has countable subcovers for covers of size at most ℵ_n, for
each natural number n. The same holds for its closed subsets. By GCH, the closures of
pieces of size ℵ_n have size at most ℵ_(n+2) in a Hausdorff space. At size ℵ_ω this gives
a countable cover by closed Lindelöf subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal Order

namespace TopologyByExample.OpenProblems.Resolved.AlephOmega

open CardinalInvariantsAndPartitions

variable {X : Type} [TopologicalSpace X]

private theorem small_cover (hl : LinearlyLindelofSpace X) {F : Set X} (hf : IsClosed F)
    {ι : Type} (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (n : ℕ) (A : Set ι)
    (ha : #A ≤ ℵ_ n) (hc : F ⊆ ⋃ i ∈ A, U i) :
    ∃ B : Set ι, B.Countable ∧ F ⊆ ⋃ i ∈ B, U i := by
  classical
  induction n generalizing A with
  | zero =>
    rw [Nat.cast_zero, aleph_zero] at ha
    exact ⟨A, le_aleph0_iff_set_countable.mp ha, hc⟩
  | succ n ih =>
    rw [Nat.cast_succ, ← succ_aleph] at ha
    let I := (succ (ℵ_ n : Cardinal.{0})).ord.ToType
    have hi : #I = succ (ℵ_ n) := mk_ord_toType _
    have hi' : ℵ₀ ≤ #I := (aleph0_le_aleph _).trans ((le_succ _).trans_eq hi.symm)
    have : Nonempty I := (aleph0_le_mk_iff.mp hi').nonempty
    obtain ⟨e⟩ : Nonempty (A ↪ I) := ha.trans_eq hi.symm
    let D (j : I) := Subtype.val '' (e ⁻¹' Iic j)
    have hd (j : I) : #(D j) ≤ ℵ_ n := by
      have hk : #(Iic j) ≤ ℵ_ n := lt_succ_iff.mp
        ((mk_Iic_lt j (by rw [hi, Ordinal.type_toType]) hi').trans_eq hi)
      refine mk_image_le.trans (le_trans ?_ hk)
      exact mk_le_of_injective (f := fun i : e ⁻¹' Iic j ↦
        (⟨e i.val, i.property⟩ : Iic j)) (fun _ _ h ↦ Subtype.ext (e.injective
          (congrArg Subtype.val h)))
    let V (j : I) := Fᶜ ∪ ⋃ i ∈ D j, U i
    have hvo (j : I) : IsOpen (V j) :=
      hf.isOpen_compl.union (isOpen_biUnion fun i _ ↦ ho i)
    have hvm : Monotone V := by
      intro j k hjk
      apply union_subset_union_right
      have hd' : D j ⊆ D k := image_mono (preimage_mono (Iic_subset_Iic.mpr hjk))
      intro x hx
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨i, hd' hi, hxi⟩
    have hvc : ⋃₀ range V = Set.univ := by
      rw [sUnion_range]
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ F
      · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc hx)
        let a : A := ⟨i, hi⟩
        exact mem_iUnion.mpr ⟨e a, Or.inr (mem_iUnion₂.mpr
          ⟨i, ⟨a, mem_Iic.mpr (le_refl (e a)), rfl⟩, hxi⟩)⟩
      exact mem_iUnion.mpr ⟨Classical.arbitrary I, Or.inl hx⟩
    have hchain : ∀ u ∈ range V, ∀ v ∈ range V, u ⊆ v ∨ v ⊆ u := by
      rintro _ ⟨j, rfl⟩ _ ⟨k, rfl⟩
      exact (le_total j k).imp (fun h ↦ hvm h) (fun h ↦ hvm h)
    obtain ⟨C, hs, hct, hcov⟩ := hl (range V) (forall_mem_range.mpr hvo) hvc hchain
    choose j hj using fun v : C ↦ hs v.property
    refine ih (⋃ v : C, D (j v)) ((mk_iUnion_le _).trans ?_) ?_
    · exact mul_le_of_le (aleph0_le_aleph _)
        ((le_aleph0_iff_set_countable.mpr hct).trans (aleph0_le_aleph _))
        (ciSup_le' fun v ↦ hd (j v))
    intro x hx
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hcov.symm.subset (mem_univ x))
    have hxj : x ∈ V (j ⟨v, hv⟩) := (hj ⟨v, hv⟩).symm ▸ hxv
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hxj.resolve_left (not_not.mpr hx))
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨⟨v, hv⟩, hi⟩, hxi⟩

private theorem closure_bound [T2Space X] (A : Set X) :
    #(closure A) ≤ 2 ^ ((2 : Cardinal.{0}) ^ #A) := by
  let f (x : closure A) := {B : Set A | x.val ∈ closure (Subtype.val '' B)}
  have hinj : Function.Injective f := by
    intro x y heq
    by_contra hne
    obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := t2_separation
      (show x.val ≠ y.val from fun h ↦ hne (Subtype.ext h))
    let B := (Subtype.val : A → X) ⁻¹' U
    have hx : B ∈ f x := by
      apply mem_closure_iff.mpr
      intro W hw hxw
      obtain ⟨z, ⟨hzw, hzu⟩, hza⟩ := mem_closure_iff.mp x.property _
        (hw.inter hu) ⟨hxw, hxu⟩
      exact ⟨z, hzw, ⟨z, hza⟩, hzu, rfl⟩
    have hy : B ∈ f y := heq ▸ hx
    obtain ⟨z, hz, a, ha, rfl⟩ := mem_closure_iff.mp hy V hv hyv
    exact disjoint_left.mp hd ha hz
  simpa only [mk_set] using mk_le_of_injective hinj

private theorem closed_lindelof [T2Space X] (g : Cardinals.GCH.{0}) (hl : LinearlyLindelofSpace X)
    {A : Set X} {n : ℕ} (h : #A ≤ ℵ_ n) : IsLindelof (closure A) := by
  have hc : #(closure A) ≤ ℵ_ (↑(n + 2 : ℕ)) := by
    refine (closure_bound A).trans ?_
    calc
      _ ≤ 2 ^ ((2 : Cardinal.{0}) ^ (ℵ_ n : Cardinal.{0})) :=
        power_le_power_left (by simp) (power_le_power_left (by simp) h)
      _ = _ := by
        rw [g _ (aleph0_le_aleph _), succ_aleph, g _ (aleph0_le_aleph _), succ_aleph,
          Nat.cast_succ, Nat.cast_succ]
  refine isLindelof_of_countable_subcover fun {ι} U ho hcov ↦ ?_
  choose i hi using fun x : closure A ↦ mem_iUnion.mp (hcov x.property)
  exact small_cover hl isClosed_closure U ho (n + 2) (range i) (mk_range_le.trans hc)
    (fun x hx ↦ mem_iUnion₂.mpr ⟨i ⟨x, hx⟩, mem_range_self _, hi ⟨x, hx⟩⟩)

/-- Under GCH there is no such linearly Lindelöf non-Lindelöf space (TBE-OP-4502). -/
public theorem of_gch (g : Cardinals.GCH.{0}) : ¬ LinearlyLindelofNonLindelofSizeAlephOmega := by
  classical
  rintro ⟨X, t, hr, ht, hl, hn, hsize⟩
  let L (n : ℕ) := (ℵ_ n : Cardinal.{0}).ord.ToType
  have h : #X ≤ #(Σ n, L n) := by
    rw [hsize, aleph_limit Ordinal.isSuccLimit_omega0]
    apply ciSup_le'
    intro a
    obtain ⟨n, he⟩ := Ordinal.lt_omega0.mp a.property
    have hi : Function.Injective (Sigma.mk n : L n → Σ n, L n) := sigma_mk_injective
    simpa only [L, mk_ord_toType, he] using mk_le_of_injective hi
  have : Nonempty X := (aleph0_le_mk_iff.mp (hsize.symm ▸ aleph0_le_aleph _)).nonempty
  obtain ⟨e⟩ : Nonempty (X ↪ Σ n, L n) := h
  let D (n : ℕ) := range (fun a : L n ↦ Function.invFun e ⟨n, a⟩)
  have hd (n : ℕ) : #(D n) ≤ ℵ_ n := mk_range_le.trans_eq (mk_ord_toType _)
  have hu : ⋃ n, closure (D n) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨(e x).1, subset_closure ?_⟩
    exact ⟨(e x).2, Function.leftInverse_invFun e.injective x⟩
  apply hn
  rw [← isLindelof_univ_iff, ← hu]
  exact isLindelof_iUnion fun n ↦ closed_lindelof g hl (hd n)

end TopologyByExample.OpenProblems.Resolved.AlephOmega
