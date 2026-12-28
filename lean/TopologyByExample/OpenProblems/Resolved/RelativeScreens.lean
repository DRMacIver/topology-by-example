/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.ClopenSelections
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.Choose

/-!
# Property C relative to the ambient space

Keep all refinements open in the ambient space throughout the induction.
This makes countable unions and pasting over a clopen partition immediate,
without any extension assumption on the space or on the pieces.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.StarInd

open QagtPartQ1

variable {X : Type} [TopologicalSpace X]

/-- A disjoint open refinement, allowed to cover only a portion of X. -/
def Row (U V : Set (Set X)) : Prop :=
  (∀ v ∈ V, IsOpen v ∧ ∃ u ∈ U, v ⊆ u) ∧ V.PairwiseDisjoint id

/-- The ambient open refinements together cover the designated set. -/
def Selects (S : Set X) : Prop :=
  ∀ U : ℕ → Set (Set X), (∀ n, (∀ u ∈ U n, IsOpen u) ∧ ⋃₀ U n = univ) →
    ∃ V : ℕ → Set (Set X), (∀ n, Row (U n) (V n)) ∧ S ⊆ ⋃ n, ⋃₀ V n

/-- Empty rows suffice for the empty set. -/
theorem selects_empty : Selects (∅ : Set X) := by
  intro U _
  exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp, pairwiseDisjoint_empty⟩, empty_subset _⟩

/-- Countably many infinite blocks of indices deal with countably many pieces. -/
theorem selects_union {S : ℕ → Set X} (h : ∀ n, Selects (S n)) : Selects (⋃ n, S n) := by
  intro U hu
  let e := Nat.pairEquiv
  choose V hv hc using fun n ↦ h n (fun k ↦ U (e (n, k))) fun k ↦ hu _
  refine ⟨fun i ↦ V (e.symm i).1 (e.symm i).2, fun i ↦ ?_, fun x hx ↦ ?_⟩
  · have hi := hv (e.symm i).1 (e.symm i).2
    change Row (U (e (e.symm i))) (V (e.symm i).1 (e.symm i).2) at hi
    rwa [e.apply_symm_apply] at hi
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hc n hn)
  exact mem_iUnion.mpr ⟨e (n, k), by simpa only [e.symm_apply_apply] using hk⟩

/-- Use separate refinements on the clopen fibers of the label. -/
theorem selects_paste {L : X → Set X} (hl : IsLocallyConstant L)
    (S : Set X → Set X) (h : ∀ v ∈ range L, Selects (S v)) :
    Selects {x | x ∈ S (L x)} := by
  intro U hu
  choose V hv hc using fun v : range L ↦ h _ v.property U hu
  let F (v : range L) := {x | L x = v.val}
  let W (n : ℕ) := {z | ∃ v : range L, ∃ w ∈ V v n, z = F v ∩ w}
  refine ⟨W, fun n ↦ ⟨?_, ?_⟩, fun x hx ↦ ?_⟩
  · rintro _ ⟨v, w, hw, rfl⟩
    obtain ⟨ho, u, hu', hs⟩ := (hv v n).1 w hw
    exact ⟨(hl {v.val}).inter ho, u, hu', inter_subset_right.trans hs⟩
  · rintro _ ⟨v, w, hw, rfl⟩ _ ⟨v', w', hw', rfl⟩ hn
    apply disjoint_left.mpr
    rintro x ⟨h₁, hx⟩ ⟨h₂, hx'⟩
    have he : v = v' := Subtype.ext ((show L x = v.val from h₁).symm.trans h₂)
    subst v'
    have hd : w ≠ w' := fun he ↦ hn (congrArg (fun z ↦ F v ∩ z) he)
    exact disjoint_left.mp ((hv v n).2 hw hw' hd) hx hx'
  · let v : range L := ⟨L x, mem_range_self _⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc v hx)
    obtain ⟨w, hw, hx'⟩ := mem_sUnion.mp hn
    exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨_, ⟨v, w, hw, rfl⟩, rfl, hx'⟩⟩

/-- A disjoint open cover of a closed subspace can be expanded to
a disjoint open refinement in the whole space. -/
theorem expand {F : Set X} (hc : IsCollectionwiseNormal X) (hf : IsClosed F)
    {U : Set (Set X)} (hu : ∀ u ∈ U, IsOpen u) {I : Type}
    (P : I → Set X) (ho : ∀ i, IsOpen (P i))
    (hr : ∀ i, ∃ u ∈ U, P i ⊆ u) (hp : F ⊆ ⋃ i, P i)
    (hd : ∀ x ∈ F, ∀ i j, x ∈ P i → x ∈ P j → i = j) :
    ∃ V, Row U V ∧ F ⊆ ⋃₀ V := by
  classical
  let C (i : I) := F ∩ P i
  have hclosed (i : I) : IsClosed (C i) := by
    have he : C i = F \ ⋃ j ∈ ({i}ᶜ : Set I), P j := by
      ext x
      constructor
      · rintro ⟨hx, hxi⟩
        refine ⟨hx, fun h ↦ ?_⟩
        obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
        exact hj (hd x hx j i hxj hxi)
      · rintro ⟨hx, hn⟩
        obtain ⟨j, hxj⟩ := mem_iUnion.mp (hp hx)
        have he : j = i := by
          by_contra h
          exact hn (mem_iUnion₂.mpr ⟨j, h, hxj⟩)
        exact ⟨hx, he ▸ hxj⟩
    rw [he]
    exact hf.sdiff (isOpen_biUnion fun j _ ↦ ho j)
  have hdisc : OpenProblems.IsDiscreteFamily C := by
    intro x
    by_cases hx : x ∈ F
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hp hx)
      refine ⟨P i, ho i, hi, ?_⟩
      rintro j k ⟨y, hy, hyf, hyj⟩ ⟨z, hz, hzf, hzk⟩
      exact (hd y hyf j i hyj hy).trans (hd z hzf i k hz hzk)
    · refine ⟨Fᶜ, hf.isOpen_compl, hx, ?_⟩
      rintro _ _ ⟨_, h, h', _⟩
      exact (h h').elim
  obtain ⟨G, hg, hgg⟩ := hc I C hclosed hdisc
  choose u hU hs using hr
  let V (i : I) := G i ∩ u i
  refine ⟨range V, ⟨?_, ?_⟩, fun x hx ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨(hg i).1.inter (hu _ (hU i)), u i, hU i, inter_subset_right⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
    exact (hgg (fun he : i = j ↦ hn (congrArg V he))).mono inter_subset_left inter_subset_left
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hp hx)
    exact mem_sUnion.mpr ⟨_, mem_range_self i, (hg i).2 ⟨hx, hi⟩, hs i hi⟩

end TopologyByExample.OpenProblems.Resolved.StarInd
