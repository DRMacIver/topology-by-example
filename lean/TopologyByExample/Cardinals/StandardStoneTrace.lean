/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneBeta
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.StandardStoneTrace`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardStoneUltra
section _Consolidated_001

/-!
# Cardinalities of ultrafilter bases

A uniform ultrafilter on an infinite set requires strictly more basic
sets than there are points. Given a proposed small basis, recursively
choose two fresh witnesses from each of its members. Both collections
of witnesses must belong to the ultrafilter, contradicting disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X : Type} (p : Ultrafilter X)

/-- The least size of an inclusion basis for an ultrafilter. -/
def ultraCharacter : Cardinal.{0} :=
  sInf {κ | ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
    (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = κ}

theorem ultraCharacter_le_iff {κ : Cardinal.{0}} :
    ultraCharacter p ≤ κ ↔ ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
      (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B ≤ κ := by
  constructor
  · intro h
    have he : ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
        (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = ultraCharacter p :=
      csInf_mem (s := {κ | ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
        (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = κ})
        ⟨_, {A | A ∈ p}, fun _ h ↦ h, fun A h ↦ ⟨A, h, Subset.rfl⟩, rfl⟩
    obtain ⟨B, hb, hs, heq⟩ := he
    exact ⟨B, hb, hs, heq.trans_le h⟩
  · rintro ⟨B, hb, hs, h⟩
    exact le_trans (b := #B) (csInf_le' ⟨B, hb, hs, rfl⟩) h

/-- The full filter gives a basis. -/
theorem ultraCharacter_le : ultraCharacter p ≤ 2 ^ #X := by
  rw [ultraCharacter_le_iff]
  exact ⟨{A | A ∈ p}, fun _ h ↦ h, fun A h ↦ ⟨A, h, Subset.rfl⟩,
    (mk_set_le _).trans_eq mk_set⟩

private theorem exists_representatives {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hi : ord #I = Ordinal.type ((· < ·) : I → I → Prop))
    (A : I → Set X) (ha : ∀ i, #I ≤ #(A i)) :
    ∃ f : I → X, Function.Injective f ∧ ∀ i, f i ∈ A i := by
  have he (i : I) (g : ∀ j, j < i → X) : ∃ x ∈ A i, ∀ j, ∀ h : j < i, x ≠ g j h := by
    by_contra! h
    have hs : A i ⊆ range (fun j : Iio i ↦ g j j.property) := by
      intro x hx
      obtain ⟨j, hj, he⟩ := h x hx
      exact ⟨⟨j, hj⟩, he.symm⟩
    exact (mk_Iio_lt i hi).not_ge ((ha i).trans ((mk_le_mk_of_subset hs).trans mk_range_le))
  let f : I → X := WellFounded.fix (wellFounded_lt (α := I))
    fun i rec ↦ (he i rec).choose
  have hf (i : I) : f i ∈ A i ∧ ∀ j, j < i → f i ≠ f j := by
    have h : f i = (he i fun j _ ↦ f j).choose := by
      dsimp only [f]
      rw [WellFounded.fix_eq]
    rw [h]
    exact (he i fun j _ ↦ f j).choose_spec
  refine ⟨f, ?_, fun i ↦ (hf i).1⟩
  intro i j h
  exact le_antisymm (le_of_not_gt fun hlt ↦ (hf i).2 j hlt h)
    (le_of_not_gt fun hlt ↦ (hf j).2 i hlt h.symm)

/-- A uniform ultrafilter on an infinite set has no basis as small as the set. -/
theorem mk_lt_ultraCharacter [Infinite X] (hp : ∀ A ∈ p, #X ≤ #A) :
    #X < ultraCharacter p := by
  classical
  by_contra! h
  obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff p).mp h
  obtain ⟨b, hB, -⟩ := hs _ Filter.univ_mem
  have : Nonempty B := ⟨⟨b, hB⟩⟩
  let I := (Cardinal.mk X).ord.ToType
  have hi : #I = #X := mk_ord_toType _
  have hle : #(B × Bool) ≤ #I := by
    rw [hi, mk_prod, lift_id, lift_id, mk_bool]
    have hx := aleph0_le_mk X
    have htwo : (2 : Cardinal.{0}) < ℵ₀ := by simp
    exact (mul_le_mul' hc (htwo.le.trans hx)).trans_eq (mul_eq_self hx)
  obtain ⟨e⟩ : Nonempty (B × Bool ↪ I) := hle
  let g := Function.invFun e
  have hg : Function.Surjective g := Function.invFun_surjective e.injective
  obtain ⟨f, hf, hm⟩ := exists_representatives (I := I) (by simp [I])
    (fun i ↦ (g i).1.val) (fun i ↦ hi.trans_le (hp _ (hb _ (g i).1.property)))
  let A (c : Bool) := f '' {i | (g i).2 = c}
  have ha (c : Bool) : A c ∈ p := by
    by_contra hn
    obtain ⟨b, hB, hsub⟩ := hs _ (Ultrafilter.compl_mem_iff_notMem.mpr hn)
    obtain ⟨i, hi⟩ := hg (⟨b, hB⟩, c)
    have hm' := hm i
    rw [hi] at hm'
    exact hsub hm' ⟨i, congrArg Prod.snd hi, rfl⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, j, hj, he⟩ := Ultrafilter.nonempty_of_mem
    (Filter.inter_mem (ha false) (ha true))
  obtain rfl := hf he
  exact Bool.false_ne_true (Eq.trans (Eq.symm hi) hj)

assert_standard_axioms mk_lt_ultraCharacter

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardStoneTrace
section _Consolidated_002

/-!
# Traces of bases on an ultrafilter subspace

At an open copy of the ultrafilter topology even local π-bases encode
an inclusion basis of the ultrafilter. At a limit point of a discrete
copy, neighbourhood bases encode such a basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

variable {X I : Type} [TopologicalSpace X] {p : Ultrafilter I} {x : X} {ι : I → X}
  {κ : Cardinal.{0}}

/-- A local base at a point inducing an ultrafilter on a distinguished set
gives a basis of the ultrafilter. -/
theorem ultraCharacter_le_character_of_trace (p : Ultrafilter I) (ι : I → X) (x : X)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → ι ⁻¹' V ∈ p)
    (hr : ∀ A ∈ p, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ι ⁻¹' V ⊆ A) :
    ultraCharacter p ≤ character X := by
  obtain ⟨B, hb, hs, hc⟩ := (character_le_iff (X := X) (aleph0_le_character _)).mp le_rfl x
  rw [ultraCharacter_le_iff]
  refine ⟨Set.preimage ι '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hV, rfl⟩
    exact hm _ (hb V hV).1 (hb V hV).2
  intro A hA
  obtain ⟨V, ho, hx, hr⟩ := hr A hA
  obtain ⟨b, hB, hsub⟩ := hs _ ho hx
  exact ⟨_, mem_image_of_mem _ hB, (preimage_mono hsub).trans hr⟩

/-- A local π-base in an open copy of the ultrafilter topology yields an
ultrafilter basis by deleting a single point from its members. -/
theorem ultraCharacter_le_piCharacter_of_trace [Nonempty I] (hp : (p : Filter I) ≤ cofinite)
    (hi : Function.Injective ι) (ho : ∀ A ∈ p, IsOpen (ι '' A))
    (hm : ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ range ι → ι ⁻¹' V ∈ p) :
    ultraCharacter p ≤ piCharacter X := by
  classical
  obtain ⟨o⟩ := ‹Nonempty I›
  obtain ⟨B, ⟨hb, hs⟩, hc⟩ := (piCharacter_le_iff (X := X)
    (aleph0_le_piCharacter _)).mp le_rfl (ι o)
  let g := fun V : Set X ↦ if V ⊆ range ι then (ι ⁻¹' V) ∩ {o}ᶜ else Set.univ
  rw [ultraCharacter_le_iff]
  refine ⟨g '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hV, rfl⟩
    by_cases h : V ⊆ range ι
    · simp only [g, ite_eq_left h]
      exact inter_mem (hm _ (hb V hV).1 (hb V hV).2 h)
        (hp (finite_singleton o).compl_mem_cofinite)
    simp only [g, ite_eq_right h]
    exact univ_mem
  intro A hA
  obtain ⟨V, hV, hsub⟩ := hs _ (ho (insert o A) (mem_of_superset hA (subset_insert _ _)))
    (mem_image_of_mem ι (mem_insert _ _))
  refine ⟨g V, mem_image_of_mem _ hV, ?_⟩
  simp only [g, ite_eq_left (hsub.trans (image_subset_range _ _))]
  intro i hi'
  have h : i ∈ ι ⁻¹' (ι '' insert o A) := hsub hi'.1
  rw [preimage_image_eq _ hi] at h
  exact h.resolve_left hi'.2

/-- A local bound at a point whose neighbourhoods are obtained by adjoining
the point to members of a given ultrafilter. -/
theorem local_base_of_trace (hp : ultraCharacter p ≤ κ)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → ι ⁻¹' V ∈ p)
    (ho : ∀ A ∈ p, IsOpen (insert x (ι '' A))) :
    ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ x ∈ b) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) ∧ #B ≤ κ := by
  obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff p).mp hp
  refine ⟨(fun A ↦ insert x (ι '' A)) '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨b, hB, rfl⟩
    exact ⟨ho b (hb _ hB), mem_insert _ _⟩
  intro U hU hx
  obtain ⟨b, hB, hsub⟩ := hs _ (hm _ hU hx)
  exact ⟨_, mem_image_of_mem _ hB, insert_subset hx (image_subset_iff.mpr hsub)⟩

/-- A cofinite neighbourhood filter on a countable T₁ space admits
a countable local base. -/
theorem local_base_of_cofinite [T1Space X] [Countable X] (hk : ℵ₀ ≤ κ)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → Vᶜ.Finite) :
    ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ x ∈ b) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) ∧ #B ≤ κ := by
  classical
  let g (s : Finset X) := ((↑s : Set X) \ {x})ᶜ
  refine ⟨range g, ?_, ?_, mk_range_le.trans (mk_le_aleph0.trans hk)⟩
  · rintro _ ⟨s, rfl⟩
    exact ⟨s.finite_toSet.sdiff.isClosed.isOpen_compl, fun h ↦ h.2 rfl⟩
  intro U hU hx
  refine ⟨_, mem_range_self (hm _ hU hx).toFinset, ?_⟩
  intro y hy
  by_contra hn
  exact hy ⟨(hm _ hU hx).mem_toFinset.mpr hn, fun h ↦ hn (mem_singleton_iff.mp h ▸ hx)⟩

assert_standard_axioms ultraCharacter_le_piCharacter_of_trace

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_002
