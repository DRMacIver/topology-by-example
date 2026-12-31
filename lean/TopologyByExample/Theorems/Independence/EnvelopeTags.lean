/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.EnvelopeCategory
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Tag patterns near an original point

Around every original point, all sufficiently late choices for the
first positive tag occur. Dividing by parity gives disjoint open sets
whose closures both contain the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace CccEnvelope

variable {Y : Type} [TopologicalSpace Y] [UltranormalSpace Y] [Uncountable Y]

/-- The points whose first numerical tag is `n`. -/
def firstTag (n : ℕ) : Set (Space Y) :=
  tag n ∩ ⋂ k ∈ Finset.range n, (tag k)ᶜ

theorem open_firstTag (n : ℕ) : IsOpen (firstTag (Y := Y) n) :=
  (clopen_tag n).isOpen.inter
    (isOpen_biInter_finset fun k _ ↦ (clopen_tag k).isClosed.isOpen_compl)

theorem firstTag_unique {m n : ℕ} {x : Space Y} (hm : x ∈ firstTag m)
    (hn : x ∈ firstTag n) : m = n := by
  rcases lt_trichotomy m n with h | h | h
  · exact (mem_iInter₂.mp hn.2 m (Finset.mem_range.mpr h) hm.1).elim
  · exact h
  exact (mem_iInter₂.mp hm.2 n (Finset.mem_range.mpr h) hn.1).elim

/-- A neighbourhood at an original point meets every sufficiently late
first-tag level. -/
theorem first_tags {U : Set (Space Y)} (hu : IsOpen U) {y : Y} (hy : base y ∈ U) :
    ∃ b : ℕ, ∀ n > b, (U ∩ firstTag n).Nonempty := by
  classical
  obtain ⟨t, ht, hu'⟩ := cell_inside hu hy
  obtain ⟨s, p, H, _, hh, hp, he⟩ := good.pattern _ t ht
  obtain ⟨b, hb⟩ := (s.finite_toSet.preimage (f := Sum.inr) Sum.inr_injective.injOn).bddAbove
  refine ⟨b, fun n hn ↦ ?_⟩
  let q : Column Y → Bool := Sum.elim (fun j ↦ p (.inl j)) (fun k ↦ decide (k = n))
  let I := (Finset.range (n + 1)).image (Sum.inr : ℕ → Column Y)
  obtain ⟨d, hd, hm⟩ := realize (s ∪ I) q hh
  have htag (k : ℕ) (hk : k ≤ n) : extra d ∈ tag k ↔ k = n := by
    have hi : Sum.inr k ∈ I :=
      Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (by omega), rfl⟩
    change extra d ∈ side (.inr k) ↔ _
    rw [extra_side, hm _ (Finset.mem_union_right _ hi)]
    simp [pos, neg, q]
  refine ⟨extra d, hu' (he d hd ?_), (htag n le_rfl).mpr rfl, mem_iInter₂.mpr ?_⟩
  · intro j hj
    rw [hm j (Finset.mem_union_left _ hj)]
    cases j with
    | inl j => rfl
    | inr k =>
      have hk : k ≠ n := ne_of_lt (lt_of_le_of_lt (hb hj) hn)
      apply Bool.eq_iff_iff.mpr
      rw [hp _ hj]
      simp [q, hk, base_side, trace]
  intro k hk ht'
  exact (Finset.mem_range.mp hk).ne ((htag k (Finset.mem_range.mp hk).le).mp ht')

theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected (Space Y) := by
  intro h
  let V := ⋃ n : ℕ, firstTag (Y := Y) (2 * n)
  let y := Classical.arbitrary Y
  have hc : base y ∈ closure V := by
    refine mem_closure_iff.mpr fun U hu hy ↦ ?_
    obtain ⟨b, hb⟩ := first_tags hu hy
    obtain ⟨x, hx, hv⟩ := hb (2 * (b + 1)) (by omega)
    exact ⟨x, hx, mem_iUnion.mpr ⟨b + 1, hv⟩⟩
  have ho : IsOpen V := isOpen_iUnion fun _ ↦ open_firstTag _
  obtain ⟨b, hb⟩ := first_tags (h.open_closure _ ho) hc
  obtain ⟨x, hx, hv⟩ := hb (2 * b + 1) (by omega)
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hx _ (open_firstTag _) hv
  obtain ⟨n, hn⟩ := mem_iUnion.mp hz'
  have he := firstTag_unique hz hn
  omega

end CccEnvelope

end TopologyByExample.Independence
