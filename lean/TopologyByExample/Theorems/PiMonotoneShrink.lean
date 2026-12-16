/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiShrinkRemainder
public import TopologyByExample.Theorems.PiSelectSupport
public import TopologyByExample.Theorems.Refinements
import Mathlib.Topology.ShrinkingLemma

/-!
# Shrinking open covers of monotonically normal spaces

We induct on the cardinality of the cover. Closed supports of unbounded
ranks are handled first. The remaining points are covered using the
bounded-cut refinement theorem on a closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [MonotonicallyNormalSpace X]

private theorem infinite_cover [LinearOrder ι] [WellFoundedLT ι] [Infinite ι]
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop))
    (ih : ∀ J : Set ι, #J < #ι → ∀ C : Set X, IsClosed C → (∀ x ∈ C, ∃ i ∈ J, x ∈ U i) →
      ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧ ∀ x ∈ C, ∃ i, x ∈ F i) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ U i) ∧ ∀ x, ∃ i, x ∈ V i := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  have wf : WellFounded ((· < ·) : ι → ι → Prop) := (inferInstance : WellFoundedLT ι)
  let r (x : X) := wf.min {i | x ∈ U i} (hc x)
  have hm (x : X) : x ∈ U (r x) := wf.min_mem {i | x ∈ U i} (hc x)
  obtain ⟨m, hmo, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let W (x : X) : ℕ → Set X := Nat.rec (U (r x)) fun _ G ↦ m x G ∩ G
  have hw (x : X) (n : ℕ) : IsOpen (W x n) ∧ x ∈ W x n := by
    induction n with
    | zero => exact ⟨ho _, hm _⟩
    | succ n h =>
      have e := hmo _ _ h.1 h.2
      exact ⟨e.1.inter h.1, e.2, h.2⟩
  have ha (x : X) : Antitone (W x) := antitone_nat_of_succ_le fun _ ↦ inter_subset_right
  have hr (x y : X) (h : y ∈ W x 0) : r y ≤ r x :=
    le_of_not_gt (wf.not_lt_min _ (show r x ∈ {i | y ∈ U i} from h))
  have hcross (x y z : X) (n k : ℕ) (hy : x ∈ W y (n + 1)) (hz : x ∈ W z (k + 1)) :
      y ∈ W z k ∨ z ∈ W y n :=
    cross _ _ (hw y n).1 (hw y n).2 _ _ (hw z k).1 (hw z k).2 ⟨x, hy.1, hz.1⟩
  have hcl (x : X) : closure (W x 1) ⊆ U (r x) := by
    intro y hy
    by_cases h : y = x
    · exact h.symm ▸ hm x
    have e := hmo y _ (isClosed_singleton (X := X) (x := x)).isOpen_compl h
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy _ e.1 e.2
    exact (cross _ _ (ho _) (hm x) _ _ isClosed_singleton.isOpen_compl h
      ⟨z, hz'.1, hz⟩).resolve_left (fun hn ↦ hn rfl)
  have step (j : ℕ) (f : RankAt (ι := ι) W j) : ∃ F : Pieces U, ∀ x, ∃ n i, ∀ y,
      (∀ k, y ∉ F.val k) → x ∈ W y n → f.val y ≤ i := by
    let Y (x : X) (n : ℕ) := W x (j + n)
    have yo (x : X) (n : ℕ) : IsOpen (Y x n) ∧ x ∈ Y x n := hw x _
    have ya (x : X) : Antitone (Y x) := fun _ _ h ↦ ha x (Nat.add_le_add_left h _)
    have yc (x y z : X) (n k : ℕ) (hy : x ∈ Y y (n + 1)) (hz : x ∈ Y z (k + 1)) :
        y ∈ Y z k ∨ z ∈ Y y n := hcross x y z (j + n) (j + k) hy hz
    have hs := select_support Y f.val r U he yo ya f.property yc
      (fun x ↦ ha x (Nat.zero_le _)) (fun x ↦ (closure_mono
        (ha x (by omega : 1 ≤ j + 1))).trans (hcl x)) ih
    obtain ⟨F, hF, hb⟩ := close_supports Y f.val U yo ya f.property yc hs
    refine ⟨⟨F, hF⟩, fun x ↦ ?_⟩
    obtain ⟨n, i, hi⟩ := hb x
    exact ⟨j + n, i, hi⟩
  obtain ⟨F, R, hR, hcov, hb⟩ := residual U ho W r ha hcross hr step
  obtain ⟨G, hg⟩ := shrink_remainder U ho he ih W r ha hcross hr hw hm R hR hb
  let T : ℕ → Pieces U := fun n ↦ Nat.casesOn n G F
  apply shrink_countable U ho (fun n ↦ (T n).val) (fun n i ↦ ((T n).property i).1)
    (fun n i ↦ ((T n).property i).2)
  intro x
  by_cases h : x ∈ R
  · exact ⟨0, hg x h⟩
  obtain ⟨n, i, hi⟩ := hcov x h
  exact ⟨n + 1, i, hi⟩

private theorem indexed (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ U i) ∧ ∀ x, ∃ i, x ∈ V i := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  suffices aux : ∀ κ : Cardinal.{u}, ∀ I : Type u, #I = κ → ∀ A : I → Set X,
      (∀ i, IsOpen (A i)) → (∀ x, ∃ i, x ∈ A i) →
      ∃ V : I → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ A i) ∧ ∀ x, ∃ i, x ∈ V i from
    aux _ _ rfl U ho hc
  intro κ
  induction κ using (wellFounded_lt (α := Cardinal.{u})).induction with
  | h κ ih =>
    intro I he A ha hcov
    subst κ
    cases finite_or_infinite I with
    | inl hfin =>
      obtain ⟨V, hv, hvo, hvs⟩ := exists_iUnion_eq_closure_subset ha
        (locallyFinite_of_finite A).point_finite (iUnion_eq_univ_iff.mpr hcov)
      exact ⟨V, fun i ↦ ⟨hvo i, hvs i⟩, iUnion_eq_univ_iff.mp hv⟩
    | inr hinf =>
      obtain ⟨ord, wf, he⟩ := exists_ord_eq_type_lt I
      apply infinite_cover A ha hcov he
      intro J hJ C hC h
      rcases C.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
      · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨isClosed_empty, empty_subset _⟩, fun _ h ↦ h.elim⟩
      obtain ⟨j, hj, _⟩ := h x hx
      have h' (y : X) : ∃ i : J, y ∈ A i ∪ Cᶜ := by
        by_cases hy : y ∈ C
        · obtain ⟨i, hi, hi'⟩ := h y hy
          exact ⟨⟨i, hi⟩, .inl hi'⟩
        exact ⟨⟨j, hj⟩, .inr hy⟩
      obtain ⟨V, hv, hvc⟩ := ih _ hJ J rfl (fun i ↦ A i ∪ Cᶜ)
        (fun i ↦ (ha _).union hC.isOpen_compl) h'
      refine ⟨fun i ↦ if hi : i ∈ J then C ∩ closure (V ⟨i, hi⟩) else ∅, fun i ↦ ?_, ?_⟩
      · dsimp only
        split
        · exact ⟨hC.inter isClosed_closure, fun y hy ↦
            ((hv _).2 hy.2).resolve_right (fun hn ↦ hn hy.1)⟩
        exact ⟨isClosed_empty, empty_subset _⟩
      intro y hy
      obtain ⟨i, hi⟩ := hvc y
      exact ⟨i, by simp only [dite_eq_left i.property]; exact ⟨hy, subset_closure hi⟩⟩

/-- Every monotonically normal space has the shrinking property. -/
theorem shrinking : ShrinkingSpace X := by
  classical
  constructor
  intro U ho hc
  obtain ⟨V, hv, hcov⟩ := indexed (fun i : U ↦ i.val) (fun i ↦ ho _ i.property)
    (fun x ↦ by
      obtain ⟨u, hu, h⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ U)
      exact ⟨⟨u, hu⟩, h⟩)
  refine ⟨fun u ↦ if h : u ∈ U then V ⟨u, h⟩ else ∅, fun u hu ↦ ?_, fun x ↦ ?_⟩
  · simp only [dite_eq_left hu]
    exact hv _
  obtain ⟨i, hi⟩ := hcov x
  exact ⟨i, i.property, by simp only [dite_eq_left i.property]; exact hi⟩

end TopologyByExample.MonotoneCover
