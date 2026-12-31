/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Data.Finsupp.Encodable

/-!
# Products of discrete spaces are Moscow

At a closure point of an open set, each finite coordinate condition can
be met by a basic box in the open set. Close a countable set of coordinates
under adjoining these boxes and their finite supports. Agreement with the
point on the resulting coordinates ensures membership in the closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.MoscowInitial

open TopologicalSpace

/-- A countable set closed under adjoining countably many coordinates
for each finitely supported test. -/
theorem close_support {I T : Type} (s : T → Finset I)
    (hc : ∀ D : Set I, D.Countable → {t | (s t : Set I) ⊆ D}.Countable)
    (b : T → Set I) (hb : ∀ t, (b t).Countable) :
    ∃ D : Set I, D.Countable ∧ ∀ t, (s t : Set I) ⊆ D → b t ⊆ D := by
  let nextSet (D : Set I) := D ∪ ⋃ t ∈ {t | (s t : Set I) ⊆ D}, b t
  let A : ℕ → Set I := Nat.rec ∅ fun _ ↦ nextSet
  have hA (n : ℕ) : (A n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union ((hc _ ih).biUnion fun t _ ↦ hb t)
  have hm : Monotone A := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  refine ⟨⋃ n, A n, countable_iUnion hA, fun t ht ↦ ?_⟩
  obtain ⟨n, hn⟩ := hm.directed_le.exists_mem_subset_of_finset_subset_biUnion ht
  exact fun i hi ↦ mem_iUnion.mpr ⟨n + 1, .inr (mem_iUnion₂.mpr ⟨t, hn, hi⟩)⟩

private theorem countable_finsets {I : Type} (D : Set I) (hd : D.Countable) :
    {s : Finset I | (s : Set I) ⊆ D}.Countable := by
  refine countable_of_injective_of_countable_image Finset.coe_injective.injOn ?_
  refine (Set.countable_ofPred_finite_subset hd).mono ?_
  rintro _ ⟨s,hs,rfl⟩
  exact ⟨s.finite_toSet, hs⟩

variable {I Y : Type} [TopologicalSpace Y]

/-- Product neighbourhoods contain an agreement cylinder. -/
theorem finite_box {U : Set (I → Y)} (hu : IsOpen U) {x : I → Y} (hx : x ∈ U) :
    ∃ s : Finset I, ∀ y, (∀ i ∈ s, y i = x i) → y ∈ U := by
  obtain ⟨s,V,hv,hs⟩ := isOpen_pi_iff.mp hu x hx
  exact ⟨s, fun y hy ↦ hs fun i hi ↦ (hy i hi).symm ▸ (hv _ hi).2⟩

theorem moscow [DiscreteTopology Y] : IsMoscowSpace (I → Y) := by
  intro U hu x hx
  have chooseBox (s : Finset I) : ∃ (y : I → Y) (t : Finset I),
      (∀ i ∈ s, y i = x i) ∧ ∀ z, (∀ i ∈ t, z i = y i) → z ∈ U := by
    let V := ⋂ i ∈ s, {z : I → Y | z i = x i}
    have ho : IsOpen V := isOpen_biInter_finset fun i _ ↦
      (isOpen_discrete ({x i} : Set Y)).preimage (f := fun p : I → Y ↦ p i)
        (continuous_apply i)
    obtain ⟨y,hy,hy'⟩ := mem_closure_iff.mp hx V ho (mem_iInter₂.mpr fun _ _ ↦ rfl)
    obtain ⟨t,ht⟩ := finite_box hu hy'
    exact ⟨y,t,mem_iInter₂.mp hy,ht⟩
  choose y t he h using chooseBox
  obtain ⟨D,hd,hs⟩ := close_support id countable_finsets
    (fun s ↦ (t s : Set I)) (fun s ↦ (t s).countable_toSet)
  refine ⟨⋂ i ∈ D, {z : I → Y | z i = x i}, IsGδ.biInter_of_isOpen hd
    (fun i _ ↦
      (isOpen_discrete ({x i} : Set Y)).preimage (f := fun p : I → Y ↦ p i)
        (continuous_apply i)),
    mem_iInter₂.mpr (fun _ _ ↦ rfl), fun z hz ↦ mem_closure_iff.mpr ?_⟩
  intro V hv hV
  obtain ⟨a,ha⟩ := finite_box hv hV
  classical
  let s := a.filter (· ∈ D)
  have ht : (t s : Set I) ⊆ D := hs s fun _ hi ↦ (Finset.mem_filter.mp hi).2
  let w (i : I) := if i ∈ a then z i else y s i
  refine ⟨w, ha _ (fun i hi ↦ ite_eq_left hi), h s _ ?_⟩
  intro i hi
  unfold w
  split
  · exact (show z i = x i from mem_iInter₂.mp hz i (ht hi)).trans
      (he s i (Finset.mem_filter.mpr ⟨by assumption,ht hi⟩)).symm
  rfl

end TopologyByExample.OpenProblems.Resolved.MoscowInitial
