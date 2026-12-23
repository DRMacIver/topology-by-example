/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Principles
import Mathlib.Topology.DiscreteSubset

/-!
# Closed discrete sets of size `ℵ₁` under the separation principle

If the separation principle holds, then each closed discrete set of size at most `ℵ₁` in a normal
first countable `T₁` space can be separated by disjoint open sets.

The points are indexed by `ω₁`, and `E a i b j` says that the `i`-th neighbourhood of the point `a`
meets the `j`-th neighbourhood of the point `b`. Normality gives a function `p` for the set `A` of
the principle. The ordinals closed under the resulting function `h` cut `ω₁` into countable blocks.
A point has a neighbourhood missing the chosen neighbourhoods of all points in earlier blocks, and
the points of one block are separated by the usual argument for countable discrete sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.CoherentNormality

open OrdinalCombinatorics

private theorem countable_Iic (a : OmegaOne) : (Iic a).Countable := by
  rw [← insert_Iio]
  refine Countable.insert _ (MapsTo.countable_of_injOn
    (f := fun b ↦ (Ordinal.ToType.mk.symm b : Ordinal.{0})) (fun b hb ↦ ?_)
    (fun b _ c _ h ↦ Ordinal.ToType.mk.symm.injective (Subtype.ext h))
    (Cardinal.countable_Iio_of_lt_omega_one (o := Ordinal.ToType.mk.symm a) ?_))
  · exact Ordinal.ToType.mk.symm.lt_iff_lt.mpr hb
  · simpa using (Ordinal.ToType.mk.symm a).property

/-- Each point is below an ordinal closed under a given function. -/
private theorem exists_closed (h : OmegaOne → OmegaOne) (g : OmegaOne) :
    ∃ d, g < d ∧ ∀ b < d, h b < d := by
  have hb (x : OmegaOne) : ∃ y, x < y ∧ ∀ b ≤ x, h b < y := by
    obtain ⟨y, hy⟩ := exists_bound_of_countable (((countable_Iic x).image h).insert x)
    exact ⟨y, hy (mem_insert _ _), fun b hb ↦ hy (mem_insert_of_mem _ (mem_image_of_mem h hb))⟩
  choose s hs hs' using hb
  let f (n : ℕ) : OmegaOne := s^[n] g
  have hf (n : ℕ) : f (n + 1) = s (f n) := Function.iterate_succ_apply' s n g
  have hne : {x | ∀ n, f n ≤ x}.Nonempty := by
    obtain ⟨y, hy⟩ := exists_bound_of_countable (countable_range f)
    exact ⟨y, fun n ↦ (hy (mem_range_self n)).le⟩
  have hmem := wellFounded_lt.min_mem _ hne
  have hlt (n : ℕ) : f n < wellFounded_lt.min _ hne :=
    (hs _).trans_le (hf n ▸ hmem (n + 1))
  refine ⟨_, hlt 0, fun b hb ↦ ?_⟩
  have := mt (fun h ↦ wellFounded_lt.not_lt_min _ (x := b) h) (not_not.mpr hb)
  simp only [mem_ofPred_eq, not_forall, not_le] at this
  obtain ⟨n, hn⟩ := this
  exact ((hs' _ b hn.le).trans_le (hf n).ge).trans (hlt _)

/-- Under the separation principle, a closed discrete set of size at most `ℵ₁` in a normal first
countable space can be separated by disjoint open sets. -/
theorem SeparationPrinciple.exists_disjoint_open (hP : SeparationPrinciple) {X : Type}
    [TopologicalSpace X] [NormalSpace X] [FirstCountableTopology X] {D : Set X}
    (hD : IsClosed D) (hd : IsDiscrete D) (hc : #D ≤ (ℵ₁ : Cardinal.{0})) :
    ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
      Pairwise (fun x y ↦ Disjoint (U x) (U y)) := by
  classical
  obtain ⟨e⟩ : Nonempty (D ↪ OmegaOne) := by
    rw [← Cardinal.le_def]
    exact hc.trans (by simp [Cardinal.mk_toType])
  choose N hN using fun x : D ↦ (𝓝 x.val).exists_antitone_basis
  let E (a : OmegaOne) (i : ℕ) (b : OmegaOne) (j : ℕ) : Prop :=
    ∃ x y, e x = a ∧ e y = b ∧ (N x i ∩ N y j).Nonempty
  have key {x y : D} {i j : ℕ} (h : ¬ E (e x) i (e y) j) : Disjoint (N x i) (N y j) :=
    disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp fun h' ↦ h ⟨x, y, rfl, rfl, h'⟩)
  -- disjoint open sets around a part of `D` and the rest
  have hsep (A : Set D) : ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ (∀ x ∈ A, x.val ∈ U) ∧
      (∀ x ∉ A, x.val ∈ V) ∧ Disjoint U V := by
    have hcl (B : Set D) : IsClosed (Subtype.val '' B) :=
      isClosed_of_subset_discrete_closed (Subtype.coe_image_subset _ _) hd hD
    obtain ⟨U, V, hU, hV, hAU, hAV, h⟩ := normal_separation (hcl A) (hcl Aᶜ)
      (disjoint_image_of_injective Subtype.val_injective disjoint_compl_right)
    exact ⟨U, V, hU, hV, fun x hx ↦ hAU (mem_image_of_mem _ hx),
      fun x hx ↦ hAV (mem_image_of_mem _ hx), h⟩
  obtain ⟨A, hA⟩ := hP E fun a i b j i' j' hi hj ⟨x, y, hx, hy, h⟩ ↦
    ⟨x, y, hx, hy, h.mono (inter_subset_inter ((hN x).antitone hi) ((hN y).antitone hj))⟩
  obtain ⟨U, V, hU, hV, hAU, hAV, hUV⟩ := hsep (e ⁻¹' A)
  have hq (x : D) : ∃ i, (x ∈ e ⁻¹' A → N x i ⊆ U) ∧ (x ∉ e ⁻¹' A → N x i ⊆ V) := by
    by_cases hx : x ∈ e ⁻¹' A
    · obtain ⟨i, -, hi⟩ := (hN x).toHasBasis.mem_iff.mp (hU.mem_nhds (hAU x hx))
      exact ⟨i, fun _ ↦ hi, fun h ↦ (h hx).elim⟩
    · obtain ⟨i, -, hi⟩ := (hN x).toHasBasis.mem_iff.mp (hV.mem_nhds (hAV x hx))
      exact ⟨i, fun h ↦ (hx h).elim, fun _ ↦ hi⟩
  choose q hqU hqV using hq
  let p (a : OmegaOne) : ℕ := if h : ∃ x, e x = a then q h.choose else 0
  have hp (x : D) : p (e x) = q x := by
    have h : ∃ y, e y = e x := ⟨x, rfl⟩
    simp only [p, dite_eq_left h, e.injective h.choose_spec]
  obtain ⟨h, hh⟩ := hA p fun a ha b hb ↦ by
    constructor
    · rintro ⟨x, y, rfl, rfl, hxy⟩
      rw [hp, hp] at hxy
      exact (hUV.mono (hqU x ha) (hqV y hb)).le_bot hxy.some_mem
    · rintro ⟨y, x, rfl, rfl, hxy⟩
      rw [hp, hp] at hxy
      exact (hUV.mono (hqU x ha) (hqV y hb)).le_bot hxy.some_mem.symm
  -- a neighbourhood missing those chosen for the earlier blocks
  have hj (g : OmegaOne) : ∃ j, ∀ c ≤ g, (∀ b < c, h b < c) → ∀ b < c, ¬ E b (p b) g j := by
    have hne : {x | ∀ c ≤ g, (∀ b < c, h b < c) → c ≤ x}.Nonempty := ⟨g, fun c hc _ ↦ hc⟩
    have hmem := wellFounded_lt.min_mem _ hne
    obtain ⟨j, hj⟩ := hh (wellFounded_lt.min _ hne) (fun b hb ↦ by
      have := mt (fun h ↦ wellFounded_lt.not_lt_min _ (x := b) h) (not_not.mpr hb)
      simp only [mem_ofPred_eq, not_forall, not_le] at this
      obtain ⟨c, hc, hc', hbc⟩ := this
      exact (hc' b hbc).trans_le (hmem c hc hc')) g
      (not_lt.mp (wellFounded_lt.not_lt_min _ fun c hc _ ↦ hc))
    exact ⟨j, fun c hc hc' b hb ↦ hj b (hb.trans_le (hmem c hc hc'))⟩
  choose j hj using hj
  choose S T hS hT hxS hxT hST using fun x : D ↦ hsep {x}
  have hν (c : OmegaOne) : ∃ ν : OmegaOne → ℕ, InjOn ν (Iic c) :=
    countable_iff_exists_injOn.mp (countable_Iic c)
  choose ν hν using hν
  have hne (g : OmegaOne) : {d | g < d ∧ ∀ b < d, h b < d}.Nonempty := exists_closed h g
  let t (g : OmegaOne) : OmegaOne := wellFounded_lt.min _ (hne g)
  have ht (g : OmegaOne) : g < t g ∧ ∀ b < t g, h b < t g := wellFounded_lt.min_mem _ (hne g)
  let F (x : D) : Set D := {y | e y < t (e x) ∧ ν (t (e x)) (e y) < ν (t (e x)) (e x)}
  have hF (x : D) : (F x).Finite := by
    refine Finite.of_finite_image ((finite_Iio (ν (t (e x)) (e x))).subset ?_)
      (f := ν (t (e x)) ∘ e) fun y hy z hz hyz ↦ e.injective (hν _ hy.1.le hz.1.le hyz)
    rintro _ ⟨y, hy, rfl⟩
    exact hy.2
  let O (x : D) : Set X :=
    interior (N x (max (p (e x)) (j (e x)))) ∩ S x ∩ ⋂ y ∈ F x, T y
  refine ⟨O, fun x ↦ ⟨(isOpen_interior.inter (hS x)).inter ((hF x).isOpen_biInter fun y _ ↦ hT y),
    ⟨mem_interior_iff_mem_nhds.mpr ((hN x).mem _), hxS x x rfl⟩, mem_iInter₂.mpr fun y hy ↦
      hxT y x fun h ↦ (mem_singleton_iff.mp h ▸ hy.2).false⟩, ?_⟩
  -- the case of two points in increasing order
  have main {x y : D} (hxy : e x < e y) : Disjoint (O x) (O y) := by
    by_cases hb : t (e x) ≤ e y
    · refine (key (hj (e y) _ hb (ht _).2 (e x) (ht _).1)).mono ?_ ?_
      · exact fun z hz ↦ (hN x).antitone (le_max_left _ _) (interior_subset hz.1.1)
      · exact fun z hz ↦ (hN y).antitone (le_max_right _ _) (interior_subset hz.1.1)
    · have hyt := not_le.mp hb
      have hte : t (e x) = t (e y) := le_antisymm
        (not_lt.mp (wellFounded_lt.not_lt_min _
          (show _ ∧ _ from ⟨hxy.trans (ht (e y)).1, (ht (e y)).2⟩)))
        (not_lt.mp (wellFounded_lt.not_lt_min _ (show _ ∧ _ from ⟨hyt, (ht (e x)).2⟩)))
      have hyT {a : D} {z : X} {b : D} (hz : z ∈ O a) (hb : b ∈ F a) : z ∈ T b :=
        mem_iInter₂.mp hz.2 b hb
      rcases lt_trichotomy (ν (t (e x)) (e x)) (ν (t (e x)) (e y)) with hlt | heq | hlt
      · refine (hST x).mono (fun z hz ↦ hz.1.2) fun z hz ↦ hyT hz ?_
        exact ⟨hte ▸ (ht _).1, hte ▸ hlt⟩
      · exact (hxy.ne (hν _ (ht _).1.le hyt.le heq)).elim
      · refine ((hST y).mono (fun z hz ↦ hz.1.2) fun z hz ↦ hyT hz ?_).symm
        exact ⟨hyt, hlt⟩
  intro x y hxy
  rcases lt_trichotomy (e x) (e y) with h | h | h
  · exact main h
  · exact (hxy (e.injective h)).elim
  · exact (main h).symm

end TopologyByExample.CoherentNormality
