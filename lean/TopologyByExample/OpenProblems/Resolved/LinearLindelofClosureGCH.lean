/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Theorems.SparseTwin049

/-!
# Closure bounds from linear Lindelöf degree under GCH

Generalize the coding argument for TBE-OP-2580. On the closure of a set of
cardinality at most κ, the complements of the closures of its subsets separate points.
Each family of these sets covering a closed set has a subcover of size at most κ,
by applying the linear Lindelöf bound to partial unions of a κ⁺-enumeration.
Use a pseudo-base at each point to cover its complement by κ such closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order

namespace TopologyByExample.OpenProblems.Resolved.LinearLindelofClosureGCH

open QagtPartQ2

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- Increasing open covers have subcovers of size at most the linear Lindelöf degree. -/
private theorem chain (hl : topLinearLindelofDegree X ≤ κ)
    {ι : Type} [LinearOrder ι] [WellFoundedLT ι]
    (U : ι → Set X) (hm : Monotone U) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = Set.univ) :
    ∃ J : Set ι, #J ≤ κ ∧ ⋃ i ∈ J, U i = Set.univ := by
  let S := {μ : Cardinal.{0} | ∀ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I)
    (V : I → Set X), Monotone V → (∀ i, IsOpen (V i)) → ⋃ i, V i = Set.univ →
      ∃ J : Set I, #J ≤ μ ∧ ⋃ i ∈ J, V i = Set.univ}
  have hs : S.Nonempty := by
    refine ⟨#X, ?_⟩
    intro I _ _ V _ _ hv
    choose f hf using fun x : X ↦ mem_iUnion.mp (hv.symm.subset (mem_univ x))
    exact ⟨range f, mk_range_le,
      eq_univ_of_forall fun x ↦ mem_iUnion₂.mpr ⟨f x, mem_range_self x, hf x⟩⟩
  obtain ⟨J, hj, he⟩ := csInf_mem hs ι inferInstance inferInstance U hm ho hc
  exact ⟨J, hj.trans hl, he⟩

/-- Covering a closed set by at most κ⁺ open sets costs at most κ of them. -/
private theorem small_cover (hk : ℵ₀ ≤ κ) (hl : topLinearLindelofDegree X ≤ κ)
    {F : Set X} (hf : IsClosed F) {B : Set (Set X)}
    (ho : ∀ U ∈ B, IsOpen U) (hc : F ⊆ ⋃₀ B) (hb : #B ≤ succ κ) :
    ∃ C ⊆ B, #C ≤ κ ∧ F ⊆ ⋃₀ C := by
  let I := (succ κ).ord.ToType
  have hi : #I = succ κ := mk_ord_toType _
  have hi' : ℵ₀ ≤ #I := hi.symm ▸ hk.trans (le_succ κ)
  have : Nonempty I := (aleph0_le_mk_iff.mp hi').nonempty
  obtain ⟨e⟩ : Nonempty (B ↪ I) := hb.trans_eq hi.symm
  let A (i : I) := e ⁻¹' Iic i
  let U (i : I) := Fᶜ ∪ ⋃ b ∈ A i, b.val
  have hm : Monotone U := by
    intro i j h
    apply union_subset_union_right
    intro x hx
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨b, le_trans hb h, hxb⟩
  have hop (i) : IsOpen (U i) := hf.isOpen_compl.union
    (isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ ho b b.property)
  have hcov : ⋃ i, U i = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ F
    · obtain ⟨b, hb', hx'⟩ := mem_sUnion.mp (hc hx)
      have hi : (⟨b, hb'⟩ : B) ∈ A (e ⟨b, hb'⟩) := le_refl (e ⟨b, hb'⟩)
      exact mem_iUnion.mpr ⟨e ⟨b, hb'⟩, Or.inr (mem_iUnion₂.mpr ⟨⟨b, hb'⟩, hi, hx'⟩)⟩
    exact mem_iUnion.mpr ⟨Classical.arbitrary I, Or.inl hx⟩
  obtain ⟨J, hj, hu⟩ := chain hl U hm hop hcov
  refine ⟨Subtype.val '' (⋃ j : J, A j.val), by rintro _ ⟨b, _, rfl⟩; exact b.property,
    mk_image_le.trans ((mk_iUnion_le _).trans (mul_le_of_le hk hj (ciSup_le' ?_))), ?_⟩
  · intro j
    refine lt_succ_iff.mp (lt_of_lt_of_eq ?_ hi)
    exact (mk_le_of_injective (f := fun b : A j.val ↦
      (⟨e b, b.property⟩ : Iic j.val)) (fun _ _ he ↦
        Subtype.ext (e.injective (congrArg Subtype.val he)))).trans_lt
      (mk_Iic_lt _ (by rw [hi, Ordinal.type_toType]) hi')
  · intro x hx
    obtain ⟨j, hj', hmem⟩ := mem_iUnion₂.mp (hu.symm.subset (mem_univ x))
    obtain ⟨b, hb', hxb⟩ := mem_iUnion₂.mp (hmem.resolve_left (not_not.mpr hx))
    exact mem_sUnion.mpr ⟨_, ⟨b, mem_iUnion.mpr ⟨⟨j, hj'⟩, hb'⟩, rfl⟩, hxb⟩

/-- The positive consistency direction of TBE-OP-3395. -/
public theorem op3395 (h : Cardinals.GCH.{0}) :
    BellaHausdorffLinearLindelofPseudocharClosureCardBound := by
  intro X t κ ht hk hl hp A ha
  let B := (fun S : Set X ↦ (closure S)ᶜ) '' 𝒫 A
  have hb : #B ≤ 2 ^ κ := mk_image_le.trans (by
    rw [mk_powerset]
    exact power_le_power_left (by simp) ha)
  have code (x : closure A) : ∃ C : Set B, #C ≤ κ ∧
      ∀ y : closure A, y ≠ x ↔ ∃ V ∈ C, y.val ∈ V.val := by
    obtain ⟨P, ho, he, hc⟩ := Solutions.TbeOp0521.exists_pseudobase_le_topPseudocharacter x.val
    let D := {V ∈ B | x.val ∉ V}
    have hd : D ⊆ B := fun _ hv ↦ hv.1
    have hd' : ∀ V ∈ D, IsOpen V := by
      rintro _ ⟨⟨_, _, rfl⟩, _⟩
      exact isClosed_closure.isOpen_compl
    have cover (U : P) : closure A ∩ U.valᶜ ⊆ ⋃₀ D := by
      intro y hy
      have hne : x.val ≠ y := fun hxy ↦
        hy.2 (hxy ▸ mem_sInter.mp (he.symm ▸ mem_singleton x.val) _ U.property)
      obtain ⟨V, W, hv, hw, hxv, hyw, hvw⟩ := t2_separation hne
      have hx : x.val ∈ closure (V ∩ A) := by
        apply mem_closure_iff.mpr
        intro T hT hxT
        obtain ⟨z, ⟨hz, hz'⟩, hza⟩ := mem_closure_iff.mp x.property _
          (hT.inter hv) ⟨hxT, hxv⟩
        exact ⟨z, hz, hz', hza⟩
      refine mem_sUnion.mpr ⟨_, ⟨⟨V ∩ A, inter_subset_right, rfl⟩, not_not.mpr hx⟩, ?_⟩
      exact fun hy' ↦ (closure_minimal (show V ∩ A ⊆ Wᶜ from
        fun _ hz ↦ disjoint_left.mp hvw hz.1) hw.isClosed_compl hy') hyw
    choose C hC hs hcov using fun U : P ↦ small_cover hk hl
      (isClosed_closure.inter (ho U U.property).isClosed_compl) hd' (cover U)
      ((mk_le_mk_of_subset hd).trans (hb.trans_eq (h _ hk)))
    let E := ⋃ i, C i
    have hE : E ⊆ D := iUnion_subset hC
    refine ⟨Subtype.val ⁻¹' E, ?_, fun y ↦ ⟨?_, ?_⟩⟩
    · exact (mk_le_of_injective (f := fun V : (Subtype.val : B → Set X) ⁻¹' E ↦
        (⟨V.val.val, V.property⟩ : E)) (fun _ _ eq ↦ Subtype.ext
        (Subtype.ext (congrArg (fun x : E ↦ x.val) eq)))).trans
        ((mk_iUnion_le C).trans (mul_le_of_le hk (hc.trans hp) (ciSup_le' hs)))
    · intro hn
      have hy : y.val ∉ ⋂₀ P := he.symm ▸ (fun hxy ↦ hn (Subtype.ext hxy))
      rw [mem_sInter] at hy
      push Not at hy
      obtain ⟨U, hu, hyu⟩ := hy
      obtain ⟨V, hv, hyv⟩ := mem_sUnion.mp (hcov ⟨U, hu⟩ ⟨y.property, hyu⟩)
      exact ⟨⟨V, hd (hC _ hv)⟩, mem_iUnion.mpr ⟨_, hv⟩, hyv⟩
    · rintro ⟨V, hv, hy⟩ rfl
      exact (hE hv).2 hy
  choose C hc he using code
  let f : closure A → {S : Set B // #S ≤ κ} := fun x ↦ ⟨C x, hc x⟩
  have hf : Function.Injective f := by
    intro x y hxy
    by_contra hn
    have hx := (he x y).mp (Ne.symm hn)
    rw [show C x = C y from congrArg Subtype.val hxy] at hx
    exact (he y y).mpr hx rfl
  refine (mk_le_of_injective hf).trans ((mk_bounded_set_le B κ).trans
    ((power_le_power_right (max_le hb (hk.trans (cantor κ).le))).trans_eq ?_))
  rw [← power_mul, mul_eq_self hk]

end TopologyByExample.OpenProblems.Resolved.LinearLindelofClosureGCH
