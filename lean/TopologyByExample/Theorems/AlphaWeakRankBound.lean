/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakRankTrace
public import TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Countable extent in finite rank when ℵ₁ < 𝔟

The inverse images of pointwise bounds on the weak base indices are
closed and discrete. If the bounding number exceeds ℵ₁, countability
of all these sets forces countability of their union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.RadialMore.Weak

open CardinalCharacteristics

universe u

variable {X : Type u} {D : Type*}

/-- An eventual bound gives countably many pointwise bounds by taking
the maximum with each natural number. -/
theorem countable_of_countable_bounds [Countable D] (hb : ¬ boundingNumber = aleph 1)
    (f : X → D → ℕ) (hf : ∀ g, {x | f x ≤ g}.Countable) : Countable X := by
  by_contra hn
  let I := (aleph.{u} 1).ord.ToType
  have hi : #I = aleph 1 := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨e⟩ : Nonempty (I ↪ X) := by
    apply (Cardinal.le_def _ _).mp
    rw [hi, aleph_one_le_iff, ← not_le, mk_le_aleph0_iff]
    exact hn
  obtain ⟨i, hi'⟩ := Countable.exists_injective_nat D
  let F (a : I) := Function.extend i (f (e a)) (fun _ ↦ 0)
  have hsmall : #(range F) < boundingNumber := by
    apply Cardinal.lift_lt.{0, u}.mp
    refine mk_range_le_lift.trans_lt ?_
    rw [Cardinal.lift_uzero, hi]
    have hlt := Cardinal.lift_lt.{0, u}.mpr (aleph_one_le_boundingNumber.lt_of_ne' hb)
    simpa using hlt
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hsmall
  have hc : (range e).Countable := by
    refine (countable_iUnion fun n : ℕ ↦ hf fun d ↦ max n (g (i d))).mono ?_
    rintro _ ⟨a, rfl⟩
    obtain ⟨k, hk⟩ := eventually_atTop.1 (hg _ (mem_range_self a))
    obtain ⟨n, hn⟩ := ((finite_Iio k).image (F a)).bddAbove
    refine mem_iUnion.mpr ⟨n, fun d ↦ ?_⟩
    have he : F a (i d) = f (e a) d := hi'.extend_apply _ _ _
    rw [← he]
    rcases lt_or_ge (i d) k with h | h
    · exact le_max_of_le_left (hn (mem_image_of_mem _ h))
    exact le_max_of_le_right (hk _ h)
  have hcount : Countable I := countable_univ_iff.mp
    ((hc.preimage e.injective).mono fun a _ ↦ show e a ∈ range e from mem_range_self a)
  exact aleph0_lt_aleph_one.not_ge (hi ▸ mk_le_aleph0_iff.mpr hcount)

variable [TopologicalSpace X] [Weak X] [T1Space X]

/-- Countable extent bounds the fibres over each pointwise bound. -/
theorem countable_isolated_bounds (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    {S : Set X} (hs : IsClosed S) :
    ∃ f : ((S ∩ univ) \ cbDerivedSet S : Set X) → (cbDerivedSet S ∩ univ : Set X) → ℕ,
      ∀ g, {z | f z ≤ g}.Countable := by
  obtain ⟨f, hf⟩ := isolated_bounds hs isOpen_univ
  refine ⟨f, fun g ↦ ?_⟩
  let A := {z | f z ≤ g}
  have hc : (Subtype.val '' A).Countable := by
    by_contra hn
    obtain ⟨x, hx⟩ := he _ hn
    let B := {z ∈ A | z.val ≠ x}
    have ho := hf g B (fun _ hz ↦ hz.1)
    have hu : x ∈ univ \ (Subtype.val '' B) := by
      refine ⟨mem_univ _, ?_⟩
      rintro ⟨z, hz, he⟩
      exact hz.2 he
    obtain ⟨y, ⟨hy, z, hz, rfl⟩, hn⟩ := accPt_iff_nhds.mp hx _ (ho.mem_nhds hu)
    exact hy.2 ⟨z, ⟨hz, hn⟩, rfl⟩
  exact (hc.preimage Subtype.val_injective).mono fun z hz ↦
    show z.val ∈ Subtype.val '' A from mem_image_of_mem _ hz

/-- Countability follows down through every layer. -/
theorem countable_of_extent [FiniteCantorBendixsonRankSpace X]
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    (hb : ¬ boundingNumber = aleph 1) : Countable X := by
  apply countable_univ_iff.mp
  refine finite_rank_induction Set.Countable countable_empty ?_
  intro S hs hd
  obtain ⟨f, hf⟩ := countable_isolated_bounds he hs
  have := (hd.mono (inter_subset_left (t := (univ : Set X)))).to_subtype
  have hc := countable_coe_iff.mp (countable_of_countable_bounds hb f hf)
  exact (hc.union hd).mono fun x hx ↦
    or_iff_not_imp_right.mpr fun hn ↦ ⟨⟨hx, mem_univ x⟩, hn⟩

end TopologyByExample.RadialMore.Weak
