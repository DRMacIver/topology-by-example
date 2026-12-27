/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsTightness
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Coherence of partial-row spaces

Compatible pairs form a closed set. On this set, taking the longer
prefix is continuous and sends pairs from compact saturated sets
onto their intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] {D : Set (L → Bool)}

private def pairs (D : Set (L → Bool)) : Set (Point D × Point D) :=
  {x | ∀ i, i < x.1.ht → i < x.2.ht → x.1.bit i = x.2.bit i}

private theorem pairs_closed : IsClosed (pairs D) := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  simp only [mem_compl_iff, pairs, mem_ofPred_eq] at hx
  push Not at hx
  obtain ⟨i, h₁, h₂, hn⟩ := hx
  have h (p : Point D) (hp : i < p.ht) : window D {i} p.bit ∈ 𝓝 p :=
    (window_open _ _).mem_nhds (self_mem (by simpa [Below]))
  refine Filter.mem_of_superset (prod_mem_nhds (h x.1 h₁) (h x.2 h₂)) fun y hy he ↦ ?_
  obtain ⟨hi, hi'⟩ := hy.1 i (Finset.mem_singleton_self _)
  obtain ⟨hj, hj'⟩ := hy.2 i (Finset.mem_singleton_self _)
  exact hn (hi'.symm.trans ((he i hi hj).trans hj'))

private def longerOf (x : Point D × Point D) : Point D :=
  if x.1.ht ≤ x.2.ht then x.2 else x.1

private theorem extends_both {x : Point D × Point D} (hx : x ∈ pairs D) :
    longerOf x ⤳ x.1 ∧ longerOf x ⤳ x.2 := by
  unfold longerOf
  split
  next h =>
    exact ⟨specializes_iff.mpr ⟨h, fun i hi ↦ (hx i hi (hi.trans_le h)).symm⟩,
      specializes_refl _⟩
  next h =>
    have hl := le_of_not_ge h
    exact ⟨specializes_refl _,
      specializes_iff.mpr ⟨hl, fun i hi ↦ hx i (hi.trans_le hl) hi⟩⟩

private theorem longer_continuous : ContinuousOn longerOf (pairs D) := by
  refine continuousOn_iff'.mpr fun U ho ↦
    ⟨Prod.fst ⁻¹' U ∪ Prod.snd ⁻¹' U,
      (ho.preimage continuous_fst).union (ho.preimage continuous_snd), ?_⟩
  ext x
  constructor
  · rintro ⟨hx, hp⟩
    change longerOf x ∈ U at hx
    unfold longerOf at hx
    split at hx
    · exact ⟨Or.inr hx, hp⟩
    exact ⟨Or.inl hx, hp⟩
  rintro ⟨h | h, hp⟩
  · exact ⟨(extends_both hp).1.mem_open ho h, hp⟩
  exact ⟨(extends_both hp).2.mem_open ho h, hp⟩

theorem coherent : CoherentSpace (Point D) where
  isCompact_inter K H hk sk hh sh := by
    have he : longerOf '' ((K ×ˢ H) ∩ pairs D) = K ∩ H := by
      ext p
      constructor
      · rintro ⟨x, ⟨⟨hx, hy⟩, hp⟩, rfl⟩
        obtain ⟨h₁, h₂⟩ := extends_both hp
        exact ⟨isSaturated_iff_forall_specLE.mp sk _ hx _ (specLE_iff_specializes.mpr h₁),
          isSaturated_iff_forall_specLE.mp sh _ hy _ (specLE_iff_specializes.mpr h₂)⟩
      rintro ⟨hp, hq⟩
      exact ⟨(p,p), ⟨⟨hp, hq⟩, fun _ _ _ ↦ rfl⟩, by simp [longerOf]⟩
    rw [← he]
    exact ((hk.prod hh).inter_right pairs_closed).image_of_continuousOn
      (longer_continuous.mono inter_subset_right)

/-- A whole branch has no upper bound for the specialisation order. -/
theorem not_dSpace [Nonempty L] [NoMaxOrder L] (hd : Dense D) :
    ¬ DSpace (Point D) := by
  intro h
  obtain ⟨v, hv⟩ := hd.nonempty
  let y : D := ⟨v, hv⟩
  let S := range (fun i : L ↦ truncate i y)
  have hle (a b : L) (hab : a ≤ b) : SpecLE (truncate a y) (truncate b y) :=
    specLE_iff_specializes.mpr (longer y hab)
  have hs : DirectedOn SpecLE S := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    exact ⟨_, mem_range_self (max a b), hle _ _ (le_max_left a b),
      hle _ _ (le_max_right a b)⟩
  obtain ⟨p, hp, _⟩ := h.exists_lub_and_mem_closure S (range_nonempty _) hs
  obtain ⟨a, ha⟩ := exists_gt p.ht
  exact ha.not_ge (specializes_iff.mp
    (specLE_iff_specializes.mp (hp.1 _ (mem_range_self a)))).1

end TopologyByExample.InitialRows
