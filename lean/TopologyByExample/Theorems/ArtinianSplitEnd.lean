/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianEnds
public import TopologyByExample.Theorems.ArtinianProductCovers
public import TopologyByExample.Theorems.Collectionwise
import Mathlib.Tactic.TypeStar

/-!
# An ordinal sum with two upper components

When there are two ultraconnected upper components, a finite open
cover reduces to two members. A countable component defeats
pseudonormality. If the lower summand admits a fixed-point-free map,
interchanging the upper components extends it to the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ArtinianEnds.End

variable {Z T S : Type*} [TopologicalSpace Z] [TopologicalSpace T] [TopologicalSpace S]

private theorem covers_one {A : Type*} {m : ℕ} (U : Fin m → Set (End Z (T ⊕ S)))
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    [TopologicalSpace A] [UltraconnectedSpace A] [Nonempty A]
    (f : A → T ⊕ S) (hf : Continuous f) : ∃ i, ∀ x, high (f x) ∈ U i :=
    UltraconnectedProduct.one_member
      (fun i ↦ f ⁻¹' high ⁻¹' U i)
      (fun i ↦ ((ho i).2.1).preimage hf) (fun x ↦ by
        change ∃ i, high (f x) ∈ U i
        exact mem_iUnion.mp (hc.symm ▸ mem_univ _))

/-- For this upper summand, two open sets suffice in any finite open cover. -/
theorem split_dimension [Nonempty T] [Nonempty S] [UltraconnectedSpace T]
    [UltraconnectedSpace S] : DimAtMostOneSpace (End Z (T ⊕ S)) := by
  classical
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨i, hi⟩ := covers_one U ho hc (Sum.inl : T → T ⊕ S) continuous_inl
  obtain ⟨j, hj⟩ := covers_one U ho hc (Sum.inr : S → T ⊕ S) continuous_inr
  let V (k : Fin m) := if k = i ∨ k = j then U k else ∅
  refine ⟨V, fun k ↦ ?_, fun k ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold V
    split <;> [exact ho k; exact isOpen_empty]
  · unfold V
    split <;> [exact subset_rfl; exact empty_subset _]
  · apply mem_iUnion.mpr
    rcases x with z | (x | y)
    · exact ⟨i, by simpa [V] using
        (across z _).mem_open (ho i) (hi (Classical.arbitrary T))⟩
    · exact ⟨i, by simpa [V] using hi x⟩
    exact ⟨j, by simpa [V] using hj y⟩
  · have hs : {k | x ∈ V k} ⊆ ({i, j} : Set (Fin m)) := by
      intro k hk
      by_contra hn
      simp only [mem_insert_iff, mem_singleton_iff] at hn
      simp [V, hn] at hk
    exact (ncard_le_ncard hs).trans (by simpa using ncard_insert_le i ({j} : Set (Fin m)))

/-- One countable upper component cannot be separated from the other. -/
theorem split_not_pseudo [Nonempty Z] [Nonempty T] [Nonempty S] [Countable S] :
    ¬PseudonormalSpace (End Z (T ⊕ S)) := by
  intro h
  let l : T → End Z (T ⊕ S) := high ∘ Sum.inl
  let r : S → End Z (T ⊕ S) := high ∘ Sum.inr
  have hl : IsClosedEmbedding l := high_closed.comp .inl
  have hr : IsClosedEmbedding r := high_closed.comp .inr
  have hd : Disjoint (range r) (range l) := by
    rw [disjoint_left]
    rintro _ ⟨x, rfl⟩ ⟨y, he⟩
    cases high.inj he
  obtain ⟨U, V, hu, hv, hi, hj, he⟩ := h.out (countable_range r)
    hr.isClosed_range hl.isClosed_range hd
  let z := Classical.arbitrary Z
  exact disjoint_left.mp he
    ((across z _).mem_open hu (hi (mem_range_self (Classical.arbitrary S))))
    ((across z _).mem_open hv (hj (mem_range_self (Classical.arbitrary T))))

/-- The lower summand and the two upper components can be moved separately. -/
theorem split_not_fixed [Nonempty T] [Nonempty S] (hn : ¬FixedPointProperty Z) :
    ¬FixedPointProperty (End Z (T ⊕ S)) := by
  intro h
  apply hn
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨t⟩ := (inferInstance : Nonempty T)
  obtain ⟨s⟩ := (inferInstance : Nonempty S)
  let g : T ⊕ S → T ⊕ S := Sum.elim (fun _ ↦ Sum.inr s) (fun _ ↦ Sum.inl t)
  have hg : Continuous g := continuous_sum_dom.mpr ⟨continuous_const, continuous_const⟩
  let k : End Z (T ⊕ S) → End Z (T ⊕ S)
    | low z => low (f z)
    | high u => high (g u)
  have hk : Continuous k :=
    continuous_def.mpr fun _ ho ↦ ⟨ho.1.preimage hf, ho.2.1.preimage hg,
      fun x hx z ↦ ho.2.2 (g x) hx (f z)⟩
  obtain ⟨z | (x | y), he⟩ := h.out k hk
  · exact ⟨z, low.inj he⟩
  · cases high.inj he
  cases high.inj he


private theorem closed_on_right [Nonempty S] (hn : ¬HasClosedPoint T)
    {x : End Z (T ⊕ S)} (hx : IsClosed ({x} : Set (End Z (T ⊕ S)))) :
    ∃ s : S, x = high (Sum.inr s) := by
  rcases x with z | (t | s)
  · have := (across z (Sum.inr (Classical.arbitrary S))).mem_closed hx (mem_singleton _)
    contradiction
  · have h := hx.preimage (high_closed.continuous.comp continuous_inl)
    rw [show ((high : T ⊕ S → End Z (T ⊕ S)) ∘ Sum.inl) ⁻¹' {high (Sum.inl t)} = {t}
      by ext; simp] at h
    exact (hn ⟨t, h⟩).elim
  · exact ⟨s, rfl⟩

/-- If one upper component has no closed point and the other is a singleton,
the space is collectionwise Hausdorff. -/
theorem split_collectionwise [Nonempty S] [Subsingleton S] (hn : ¬HasClosedPoint T) :
    CollectionwiseHausdorffSpace (End Z (T ⊕ S)) := by
  refine ⟨fun D hc hd ↦ ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ mem_univ _,
    fun i j hij ↦ ?_⟩⟩
  have h (d : D) := closed_on_right hn
    (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr d.property) hd hc)
  obtain ⟨s, hs⟩ := h i
  obtain ⟨t, ht⟩ := h j
  exact (hij (Subtype.ext (hs.trans ((congrArg (fun u ↦ high (Sum.inr u))
    (Subsingleton.elim s t)).trans ht.symm)))).elim

end TopologyByExample.ArtinianEnds.End
