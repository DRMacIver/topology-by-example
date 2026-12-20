/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.MixedPowersAlphabet
public import TopologyByExample.Theorems.MixedPowersGroup
public import TopologyByExample.Theorems.MixedPowersMatrix
import TopologyByExample.Theorems.SparseTwin088

/-!
# Detection and the tightness of mixed products

The same choice of alphabet and colouring works for all finite multiplicities.
An undetected letter can fill the zero part of a column off an arbitrary root,
without changing any of the additive observations defining a given mixed tuple.
Conversely, detecting maps give the row witnesses for maximal tightness.

The proof adapts the two estimates in PatternGroups, developed with Codex
(OpenAI's AI model) under the direction of Deklan Webster and David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.MixedPowers
open OpenProblems OpenProblems.Solutions.TbeOp0838

variable {I : Type} {V : I → Type} [∀ i, AddCommGroup (V i)]
  (q : unitInterval → ((i : I) → V i)) (c : Index → Index → unitInterval) (a : I → ℕ)

/-- The matrix visible to one observer. -/
def fields (i : I) (β α : Index) : V i := column q c β α i

private def observe
    (f : (i : I) → Fin (a i) → (Index → V i) →+ ZMod 2)
    (u : Index → (i : I) → V i) : Bits a :=
  fun i t ↦ f i t (fun α ↦ u α i)

/-- A single letter suffices on all tail rows off the root, even for discontinuous
additive observations depending on infinitely many rows. -/
private theorem replace_column (hd : ¬Detects a (range q))
    (f : (i : I) → Fin (a i) → (Index → V i) →+ ZMod 2)
    (β : Index) (R : Set Index) :
    ∃ y, EqOn y (column q c β) R ∧ (∀ α ∉ R, y α ∈ range q) ∧
      observe a f y = observe a f (column q c β) := by
  classical
  let Z := {α | α ∉ R ∧ ¬α < β}
  let lift (i : I) : V i →+ (Index → V i) :=
    AddMonoidHom.mk' (fun v α ↦ if α ∈ Z then v else 0) (by
      intro u v
      funext α
      by_cases h : α ∈ Z
      · simp only [Pi.add_apply, ite_eq_left h]
      · simp only [Pi.add_apply, ite_eq_right h, add_zero])
  let p (i : I) := (AddMonoidHom.pi (f i)).comp (lift i)
  have killed : ∃ v ∈ range q, ∀ i, p i (v i) = 0 := by
    by_contra! h
    exact hd ⟨p, h⟩
  obtain ⟨v, hv, hz⟩ := killed
  let y (α : Index) (i : I) := column q c β α i + lift i (v i) α
  have same (α : Index) (h : α ∉ Z) : y α = column q c β α := by
    funext i
    change column q c β α i + (if α ∈ Z then v i else 0) = _
    rw [ite_eq_right h, add_zero]
  refine ⟨y, fun {α} h ↦ same α (fun hz ↦ hz.1 h), ?_, ?_⟩
  · intro α h
    by_cases hlt : α < β
    · rw [same α (fun hz ↦ hz.2 hlt), column, ite_eq_left hlt]
      exact mem_range_self _
    · have hy : y α = v := by
        funext i
        change column q c β α i + (if α ∈ Z then v i else 0) = _
        rw [column, ite_eq_right hlt, ite_eq_left (show α ∈ Z from ⟨h, hlt⟩)]
        exact zero_add _
      exact hy.symm ▸ hv
  · funext i t
    change f i t ((fun α ↦ column q c β α i) + lift i (v i)) = _
    rw [map_add, show f i t (lift i (v i)) = 0 from congrFun (hz i) t, add_zero]
    rfl

variable [Finite I]

/-- Failure of detection ensures matching on any prescribed countable later tests. -/
theorem mixed_match [∀ i, Countable (V i)] (hc : Patterns c)
    (hd : ¬Detects a (range q)) (x : Index → Product (fields q c) a)
    (F : Index → Set Index) (hF : ∀ j, (F j).Countable) :
    ∃ j k, j < k ∧ EqOn (bits (fields q c) a (x j)) (bits (fields q c) a (x k)) (F k) := by
  choose H hH hx using fun j i t ↦ (show ∃ S : Set Index,
    S.Countable ∧ (x j i t).val ∈ piece (fields q c i) S from (x j i t).property)
  choose f hf hfx using hx
  let D (j : Index) := ⋃ i, ⋃ t, H j i t
  have hD (j : Index) : (D j).Countable :=
    countable_iUnion fun i ↦ countable_iUnion (hH j i)
  have hg (j : Index) (u v : Index → (i : I) → V i) (h : EqOn u v (D j)) :
      observe a (f j) u = observe a (f j) v := by
    funext i t
    apply hf j i t
    exact fun {_} hα ↦ congrFun (h (mem_iUnion₂.mpr ⟨i, t, hα⟩)) i
  obtain ⟨j, k, hjk, he⟩ := match_points q c hc _ (fun j ↦ replace_column q c a hd (f j))
    D hD hg F hF
  refine ⟨j, k, hjk, ?_⟩
  intro β hb
  funext i t
  exact (hfx j i t β).trans ((congrFun (congrFun (he β hb) i) t).trans (hfx k i t β).symm)

/-- Undetectable alphabets give small hereditary density in the corresponding product. -/
theorem hereditary_density_le [∀ i, Countable (V i)] (hc : Patterns c)
    (hd : ¬Detects a (range q)) (A : Set (Product (fields q c) a)) :
    ∃ B ⊆ A, #B ≤ M ∧ A ⊆ closure B :=
  small_dense_set _ _ (fun x F ↦ mixed_match q c a hc hd x (fun j ↦ F j)
    (fun j ↦ (F j).countable_toSet)) A

/-- The small side of the dichotomy. -/
theorem tightness_le [∀ i, Countable (V i)] (hc : Patterns c)
    (hd : ¬Detects a (range q)) : topTightness (Product (fields q c) a) ≤ M := by
  apply csInf_le'
  intro A x hx
  obtain ⟨B, hB, hb, ha⟩ := hereditary_density_le q c a hc hd A
  exact ⟨B, hB, hb, closure_minimal ha isClosed_closure hx⟩

private def rows (p : (i : I) → V i →+ (Fin (a i) → ZMod 2))
    (α : Index) : Product (fields q c) a :=
  fun i t ↦ ⟨fun β ↦ p i (column q c β α i) t, {α}, countable_singleton _,
    ((Pi.evalAddMonoidHom (fun _ ↦ ZMod 2) t).comp (p i)).comp
      (Pi.evalAddMonoidHom (fun _ ↦ V i) α),
    fun _ _ h ↦ congrArg (fun v ↦ p i v t) (h (mem_singleton α)), fun _ ↦ rfl⟩

private theorem zero_mem (p : (i : I) → V i →+ (Fin (a i) → ZMod 2)) :
    (0 : Product (fields q c) a) ∈ closure (range (rows q c a p)) := by
  apply (closure_iff _ _).mpr
  intro F
  obtain ⟨α, ha⟩ := gt_countable F.countable_toSet
  refine ⟨rows q c a p α, mem_range_self α, ?_⟩
  intro β hb
  funext i
  change p i (column q c β α i) = 0
  rw [column, ite_eq_right (ha β hb).not_gt, Pi.zero_apply, map_zero]

/-- The large side uses only the triangular shape of the matrix. -/
theorem tightness_eq (hd : Detects a (range q)) :
    topTightness (Product (fields q c) a) = L := by
  refine le_antisymm (powerBound _ _) (Order.succ_le_iff.mpr ?_)
  apply lt_of_not_ge
  intro h
  obtain ⟨p, hp⟩ := hd
  obtain ⟨B, hb, hB, hz⟩ := Sapirovskii.isTightnessLE_topTightness _ _ (zero_mem q c a p)
  choose r hr using fun x : B ↦ (show ∃ α, rows q c a p α = x.val from hb x.property)
  obtain ⟨β, hβ⟩ := gt_small (κ := L) (S := range r)
    (mk_range_le.trans_lt (hB.trans_lt (h.trans_lt (Order.lt_succ M))))
  obtain ⟨x, hxb, hx⟩ := (closure_iff _ _).mp hz {β}
  let y : B := ⟨x, hxb⟩
  have he : bits (fields q c) a x β = 0 := hx (Finset.mem_singleton_self β)
  rw [← show rows q c a p (r y) = x from hr y] at he
  obtain ⟨i, hi⟩ := hp _ (mem_range_self (c (r y) β))
  apply hi
  have hh : p i (column q c β (r y) i) = 0 := congrFun he i
  rwa [column, ite_eq_left (hβ _ (mem_range_self y))] at hh

/-- Tightness reaches the ambient bound exactly when the alphabet is detectable. -/
theorem tightness_eq_iff [∀ i, Countable (V i)] (hc : Patterns c) :
    topTightness (Product (fields q c) a) = L ↔ Detects a (range q) := by
  refine ⟨fun h ↦ ?_, tightness_eq q c a⟩
  by_contra hd
  exact (Order.lt_succ M).not_ge (h.symm.trans_le (tightness_le q c a hc hd))

end TopologyByExample.MixedPowers
