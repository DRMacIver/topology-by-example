/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Stability

/-!
# Changing the source chain across a closed cover

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace

variable {X : Type*} [MetricSpace X] {n : ℕ} {C E : Fin n → Set X}
  {F P Q K : Set X} {R S : Set (X × X)}

/-- Apply both constraints on the common boundary. -/
def join (P Q : Set X) (R S : Set (X × X)) : Set (X × X) :=
  {z | (z.1 ∈ P → z ∈ R) ∧ (z.1 ∈ Q → z ∈ S)}

theorem isOpen_join (hp : IsClosed P) (hq : IsClosed Q) (hr : IsOpen R) (hs : IsOpen S) :
    IsOpen (join P Q R S) := by
  have e : join P Q R S = ((Prod.fst ⁻¹' P)ᶜ ∪ R) ∩ ((Prod.fst ⁻¹' Q)ᶜ ∪ S) := by
    ext z
    simp only [join, mem_ofPred_eq, mem_inter_iff, mem_union, mem_compl_iff, mem_preimage]
    tauto
  rw [e]
  exact ((hp.preimage continuous_fst).isOpen_compl.union hr).inter
    ((hq.preimage continuous_fst).isOpen_compl.union hs)

/-- A point where one can change from one source chain to the other. -/
def overlap (C E : Fin n → Set X) : Set X :=
  {a | (∃ i, a ∈ C i ∧ a ∈ E i) ∧ ∀ i j, a ∈ closure (C i ∪ E i) →
    a ∈ closure (C j ∪ E j) → i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1}

theorem isOpen_overlap (hc : ∀ i, IsOpen (C i)) (he : ∀ i, IsOpen (E i)) :
    IsOpen (overlap C E) := by
  refine isOpen_iff_mem_nhds.mpr fun a ha ↦ ?_
  obtain ⟨⟨k, hk, hk'⟩, h⟩ := ha
  have hh : ∀ᶠ x in 𝓝 a, ∀ i, x ∈ closure (C i ∪ E i) → a ∈ closure (C i ∪ E i) := by
    refine eventually_all.mpr fun i ↦ ?_
    by_cases hi : a ∈ closure (C i ∪ E i)
    · exact Eventually.of_forall fun _ _ ↦ hi
    · filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hi] with x hx h'
      exact (hx h').elim
  filter_upwards [(hc k).mem_nhds hk, (he k).mem_nhds hk', hh] with x hx hx' hh'
  exact ⟨⟨k, hx, hx'⟩, fun i j hi hj ↦ h i j (hh' _ hi) (hh' _ hj)⟩

/-- Both end regions of both sources are represented on the same set. -/
def Hits (K : Set X) (C E : Fin n → Set X) : Prop :=
  ∀ k, k = 0 ∨ k = n - 1 → (K ∩ tip C k).Nonempty ∧ (K ∩ tip E k).Nonempty

/-- Splice two sources. The connected set witnesses the two end regions on one pure side. -/
theorem splice (hc : Links F C) (he : Links F E) (hp : IsClosed P) (hq : IsClosed Q)
    (hpq : ∀ x, x ∈ P ∨ x ∈ Q)
    (ho : ∀ x ∈ F, x ∈ P → x ∈ Q → x ∈ overlap C E)
    (hk : IsPreconnected K) (hs : K ⊆ F) (ha : ∀ x ∈ K, x ∈ P → x ∉ Q)
    (hh : Hits K C E) :
    ∃ L : Fin n → Set X, Links F L ∧
      ∀ i, ∀ x ∈ L i, (x ∈ P → x ∈ C i) ∧ (x ∈ Q → x ∈ E i) := by
  let L (i) := (Pᶜ ∪ C i) ∩ (Qᶜ ∪ E i)
  have hl (i) : L i ⊆ C i ∪ E i := by
    rintro x ⟨h, h'⟩
    rcases hpq x with hP | hQ
    · exact Or.inl (h.resolve_left (fun hn ↦ hn hP))
    · exact Or.inr (h'.resolve_left (fun hn ↦ hn hQ))
  have left (i) (x) (hx : x ∉ Q) (hi : x ∈ closure (L i)) : x ∈ closure (C i) := by
    have hs' : L i ⊆ C i ∪ Q := fun y hy ↦ (hpq y).imp_left
      fun h ↦ hy.1.resolve_left (fun hn ↦ hn h)
    have := closure_mono hs' hi
    rw [closure_union, hq.closure_eq] at this
    exact this.resolve_right hx
  have right (i) (x) (hx : x ∉ P) (hi : x ∈ closure (L i)) : x ∈ closure (E i) := by
    have hs' : L i ⊆ P ∪ E i := fun y hy ↦ (hpq y).imp_right
      fun h ↦ hy.2.resolve_left (fun hn ↦ hn h)
    have := closure_mono hs' hi
    rw [closure_union, hp.closure_eq] at this
    exact this.resolve_left hx
  refine ⟨L, ⟨fun i ↦ (hp.isOpen_compl.union (hc.opened i)).inter
    (hq.isOpen_compl.union (he.opened i)), ?_, ?_, ?_⟩, ?_⟩
  · intro x hx
    by_cases hP : x ∈ P
    · by_cases hQ : x ∈ Q
      · obtain ⟨i, hi, hi'⟩ := (ho x hx hP hQ).1
        exact ⟨i, Or.inr hi, Or.inr hi'⟩
      · obtain ⟨i, hi⟩ := hc.cover x hx
        exact ⟨i, Or.inr hi, Or.inl hQ⟩
    · obtain ⟨i, hi⟩ := he.cover x hx
      exact ⟨i, Or.inl hP, Or.inr hi⟩
  · intro x hx i j hi hj
    by_cases hP : x ∈ P
    · by_cases hQ : x ∈ Q
      · exact (ho x hx hP hQ).2 i j (closure_mono (hl _) hi) (closure_mono (hl _) hj)
      · exact hc.taut x hx i j (left _ _ hQ hi) (left _ _ hQ hj)
    · exact he.taut x hx i j (right _ _ hP hi) (right _ _ hP hj)
  · intro k h
    have hdis : K ∩ (P ∩ Q) = ∅ :=
      eq_empty_of_forall_notMem fun x hx ↦ ha x hx.1 hx.2.1 hx.2.2
    rcases isPreconnected_iff_subset_of_disjoint_closed.mp hk P Q hp hq
        (fun x _ ↦ hpq x) hdis with l | r
    · obtain ⟨x, hx, ht⟩ := (hh k h).1
      exact ⟨x, hs hx, fun i hi ↦ ht i (left i x (ha x hx (l hx)) hi)⟩
    · obtain ⟨x, hx, ht⟩ := (hh k h).2
      exact ⟨x, hs hx, fun i hi ↦ ht i (right i x (fun p ↦ ha x hx p (r hx)) hi)⟩
  · exact fun _ _ h ↦ ⟨fun p ↦ h.1.resolve_left (fun n ↦ n p),
      fun q ↦ h.2.resolve_left (fun n ↦ n q)⟩

end TopologyByExample.FibreInterpolation
