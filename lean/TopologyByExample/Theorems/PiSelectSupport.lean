/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiSupports
import all TopologyByExample.Theorems.PiSupports
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Selecting supports with a closed shrinking

Smaller families of labels are handled by induction on cardinality.
Otherwise a recursion through all pairs of depth and rank bounds
finds a support using each label at most once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [LinearOrder ι] [WellFoundedLT ι] [Infinite ι]

private theorem distinct_support (W : X → ℕ → Set X) (f r : X → ι)
    (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop)) (hd : ∀ x, Antitone (W x))
    (x : X) (hx : x ∈ Support W f Set.univ)
    (h : ∀ J : Set ι, #J < #ι → x ∉ Support W f (r ⁻¹' J)) :
    ∃ S : Set X, x ∈ Support W f S ∧ InjOn r S := by
  classical
  obtain ⟨e⟩ : Nonempty (ι ≃ ι × ℕ) := Cardinal.eq.mp (by
    rw [mk_prod, lift_uzero, mk_nat, lift_aleph0, mk_mul_aleph0_eq])
  have step (a : ι) (old : ∀ b, b < a → X) :
      ∃ y, (e a).1 < f y ∧ x ∈ W y (e a).2 ∧ ∀ b (hb : b < a), r y ≠ r (old b hb) := by
    let J := range (fun b : Iio a ↦ r (old b.val b.property))
    have hj : #J < #ι := mk_range_le.trans_lt (mk_Iio_lt a he)
    have hn : ¬∀ n i, ∃ y ∈ r ⁻¹' J, i < f y ∧ x ∈ W y n := h J hj
    push Not at hn
    obtain ⟨n, i, hn⟩ := hn
    obtain ⟨y, _, hy, hw⟩ := hx (max n (e a).2) (max i (e a).1)
    refine ⟨y, (max_lt_iff.mp hy).2, hd y (le_max_right _ _) hw, fun b hb heq ↦ ?_⟩
    exact hn y ⟨⟨b,hb⟩, heq.symm⟩ (max_lt_iff.mp hy).1 (hd y (le_max_left _ _) hw)
  let q : ι → X := wellFounded_lt.fix fun a old ↦ (step a old).choose
  have hq (a : ι) : (e a).1 < f (q a) ∧ x ∈ W (q a) (e a).2 ∧ ∀ b < a, r (q a) ≠ r (q b) := by
    have hfix : q a = (step a (fun b _ ↦ q b)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [hfix]
    exact (step a (fun b _ ↦ q b)).choose_spec
  refine ⟨range q, ?_, ?_⟩
  · intro n i
    obtain ⟨a, ha⟩ := e.surjective (i,n)
    have hs := hq a
    rw [ha] at hs
    exact ⟨q a, mem_range_self _, hs.1, hs.2.1⟩
  · rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩ hab
    exact congrArg q (le_antisymm (le_of_not_gt fun h ↦ (hq a).2.2 b h hab)
      (le_of_not_gt fun h ↦ (hq b).2.2 a h hab.symm))

/-- Every supported point has a support admitting a closed shrinking,
provided covers with fewer labels shrink on closed subsets. -/
theorem select_support [TopologicalSpace X] (W : X → ℕ → Set X) (f r : X → ι)
    (U : ι → Set X) (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop))
    (ho : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hd : ∀ x, Antitone (W x))
    (hr : ∀ x y, y ∈ W x 0 → f y ≤ f x)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hsub : ∀ x, W x 0 ⊆ U (r x)) (hcl : ∀ x, closure (W x 1) ⊆ U (r x))
    (ih : ∀ J : Set ι, #J < #ι → ∀ C : Set X, IsClosed C → (∀ x ∈ C, ∃ i ∈ J, x ∈ U i) →
      ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧ ∀ x ∈ C, ∃ i, x ∈ F i) :
    ∀ x ∈ Support W f Set.univ, ∃ S, x ∈ Support W f S ∧
      ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧
        ∀ z ∈ Support W f S, ∃ i, z ∈ F i := by
  classical
  intro x hx
  by_cases h : ∃ J : Set ι, #J < #ι ∧ x ∈ Support W f (r ⁻¹' J)
  · obtain ⟨J, hj, hJ⟩ := h
    refine ⟨r ⁻¹' J, hJ, ih J hj _ (isClosed_support W f ho hr hcross _) ?_⟩
    intro z hz
    obtain ⟨y, hy, _, hyz⟩ := hz 0 (f x)
    exact ⟨r y, hy, hsub y hyz⟩
  push Not at h
  obtain ⟨S, hs, hinj⟩ := distinct_support W f r he hd x hx h
  let F (i : ι) := ⋃ y ∈ S, ⋃ (_ : r y = i), closure (W y 1)
  refine ⟨S, hs, F, ?_, ?_⟩
  · intro i
    by_cases hi : ∃ y ∈ S, r y = i
    · obtain ⟨y, hy, rfl⟩ := hi
      have heq : F (r y) = closure (W y 1) := by
        ext z
        constructor
        · intro hz
          obtain ⟨t, ht, hz'⟩ := mem_iUnion₂.mp hz
          obtain ⟨hty, hz''⟩ := mem_iUnion.mp hz'
          exact hinj ht hy hty ▸ hz''
        exact fun hz ↦ mem_iUnion₂.mpr ⟨y,hy,mem_iUnion.mpr ⟨rfl,hz⟩⟩
      rw [heq]
      exact ⟨isClosed_closure, hcl y⟩
    have heq : F i = ∅ := by
      refine eq_empty_of_forall_notMem fun z hz ↦ ?_
      obtain ⟨y, hy, hz'⟩ := mem_iUnion₂.mp hz
      obtain ⟨hyi, _⟩ := mem_iUnion.mp hz'
      exact hi ⟨y,hy,hyi⟩
    rw [heq]
    exact ⟨isClosed_empty, empty_subset _⟩
  · intro z hz
    obtain ⟨y, hy, _, hyz⟩ := hz 1 (f x)
    exact ⟨r y, mem_iUnion₂.mpr ⟨y,hy,mem_iUnion.mpr ⟨rfl,subset_closure hyz⟩⟩⟩

end TopologyByExample.MonotoneCover
