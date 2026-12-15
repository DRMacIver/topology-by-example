/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLargeFans
public import TopologyByExample.Cardinals.StandardBoundingStar
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Tightness of a product of sequential fans

The product of the countable fan with the fan of size continuum has
tightness 𝔟*. An unbounded family gives a test set for the lower bound.
For the upper bound, we use a sequence of points for each proposed eventual
bound to obtain a small set retaining the pair of vertices in its closure.

## References

* K. Eda, M. Kada and Y. Yuasa, *The tightness about sequential fans and
  combinatorial properties*, Theorem 2.2, https://doi.org/10.2969/jmsj/04910181.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace FanProduct

open Filter CardinalCharacteristics

private abbrev Y := CoreProductTransfers.ContinuumSequentialFan
private abbrev X := SequentialFan × Y
private abbrev vertex := (SequentialFan.vertex, CoreProductTransfers.ContinuumSequentialFan.vertex)
private abbrev left := SequentialFan.pt
private abbrev right := CoreProductTransfers.ContinuumSequentialFan.pt

private def Fits (p : X) (k m : ℕ) (a : ℕ → ℕ) (n : ℕ) : Prop :=
  (p.1 = vertex.1 ∨ p.1 = left k m) ∧ (p.2 = vertex.2 ∨ p.2 = right a n)

private theorem fits_pt {a b : ℕ → ℕ} {k m n r s t : ℕ}
    (h : Fits (left k m, right a n) r s b t) : k = r ∧ m = s ∧ a = b ∧ n = t := by
  obtain ⟨rfl, rfl⟩ :=
    SequentialFan.pt_inj.mp (h.1.resolve_left (SequentialFan.pt_ne_vertex k m))
  exact ⟨rfl, rfl, CoreProductTransfers.ContinuumSequentialFan.pt_inj.mp
    (h.2.resolve_left (CoreProductTransfers.ContinuumSequentialFan.pt_ne_vertex _ _))⟩

private theorem closure_iff {A : Set X} :
    vertex ∈ closure A ↔ ∀ (h : ℕ → ℕ) (H : (ℕ → ℕ) → ℕ),
      ∃ (p : X) (_ : p ∈ A) (k m : ℕ) (a : ℕ → ℕ) (n : ℕ),
        h k ≤ m ∧ H a ≤ n ∧ Fits p k m a n := by
  rw [mem_closure_iff]
  constructor
  · intro hc h H
    let U := {x | ∃ k m, h k ≤ m ∧ (x = vertex.1 ∨ x = left k m)}
    let V := {y | ∃ a n, H a ≤ n ∧ (y = vertex.2 ∨ y = right a n)}
    have hu : IsOpen U := SequentialFan.isOpen_iff.mpr fun _ k ↦
      (finite_Iio (h k)).subset fun m hm ↦ lt_of_not_ge fun he ↦
        hm ⟨k, m, he, Or.inr rfl⟩
    have hv : IsOpen V := CoreProductTransfers.ContinuumSequentialFan.isOpen_iff.mpr
      fun _ a ↦ (finite_Iio (H a)).subset fun n hn ↦ lt_of_not_ge fun he ↦
        hn ⟨a, n, he, Or.inr rfl⟩
    obtain ⟨p, ⟨⟨k, m, hm, hx⟩, a, n, hn, hy⟩, hp⟩ := hc _ (hu.prod hv)
      ⟨⟨0, h 0, le_rfl, Or.inl rfl⟩, 0, H 0, le_rfl, Or.inl rfl⟩
    exact ⟨p, hp, k, m, a, n, hm, hn, hx, hy⟩
  intro ht W hw hw'
  obtain ⟨U, V, hu, hv, hU, hV, hs⟩ := isOpen_prod_iff.mp hw _ _ hw'
  choose f hf using fun k ↦ (SequentialFan.isOpen_iff.mp hu hU k).bddAbove
  choose g hg using fun a ↦
    (CoreProductTransfers.ContinuumSequentialFan.isOpen_iff.mp hv hV a).bddAbove
  obtain ⟨p, hp, k, m, a, n, hm, hn, hx, hy⟩ := ht (fun k ↦ f k + 1) (fun a ↦ g a + 1)
  refine ⟨p, hs ⟨?_, ?_⟩, hp⟩
  · rcases hx with he | he
    · exact he.symm ▸ hU
    rw [he]
    exact of_not_not fun h ↦ Nat.not_le_of_gt hm (hf k h)
  rcases hy with he | he
  · exact he.symm ▸ hV
  rw [he]
  exact of_not_not fun h ↦ Nat.not_le_of_gt hn (hg a h)

private theorem escapes {F : Set (ℕ → ℕ)} (h : IsUnbounded F) (f : ℕ → ℕ) :
    ∃ g ∈ F, ∀ m, ∃ n ≥ m, f n < g n := by
  by_contra! hn
  apply h
  refine ⟨f, fun g hg ↦ ?_⟩
  obtain ⟨m, hm⟩ := hn g hg
  exact eventually_atTop.mpr ⟨m, hm⟩

private theorem lower : boundingStar ≤ tightness X := by
  apply boundingStar_le
  intro F hf
  let A : Set X := {p | ∃ f ∈ F, ∃ k, p = (left k (f k), right f k)}
  have hv : vertex ∈ closure A := by
    rw [closure_iff]
    intro h H
    obtain ⟨f, hF, he⟩ := escapes hf h
    obtain ⟨k, hk, hle⟩ := he (H f)
    exact ⟨_, ⟨f, hF, k, rfl⟩, k, f k, f, k, hle.le, hk, Or.inr rfl, Or.inr rfl⟩
  obtain ⟨B, hB, hb, hvB⟩ := (tightness_le_iff (aleph0_le_tightness X)).mp le_rfl A _ hv
  choose f hf' k he using fun p : B ↦ show ∃ f ∈ F, ∃ k,
    p.val = (left k (f k), right f k) from hB p.property
  refine ⟨range f, range_subset_iff.mpr hf', ?_, mk_range_le.trans hb⟩
  rintro ⟨g, hg⟩
  have hcut (a : ℕ → ℕ) : ∃ N, ∀ n ≥ N, a ∈ range f → a n ≤ g n := by
    by_cases ha : a ∈ range f
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (hg a ha)
      exact ⟨N, fun n hn _ ↦ hN n hn⟩
    exact ⟨0, fun _ _ h ↦ (ha h).elim⟩
  choose H hH using hcut
  obtain ⟨p, hp, i, m, a, n, hm, hn, hfit⟩ :=
    closure_iff.mp hvB (fun i ↦ g i + 1) H
  let b : B := ⟨p, hp⟩
  have he' : p = (left (k b) (f b (k b)), right (f b) (k b)) := he b
  rw [he'] at hfit
  obtain ⟨rfl, rfl, rfl, rfl⟩ := fits_pt hfit
  exact Nat.not_le_of_gt hm (hH _ _ hn (mem_range_self _))

/-! For the reverse bound a point with one isolated coordinate is immediate. -/

private theorem isolated_left {U V : Type} [TopologicalSpace U] [TopologicalSpace V]
    {x : U} {y : V} {A : Set (U × V)} (hx : IsOpen ({x} : Set U))
    (ht : tightness V ≤ ℵ₀) (ha : (x, y) ∈ closure A) :
    ∃ B ⊆ A, #B ≤ boundingStar ∧ (x, y) ∈ closure B := by
  have hc : y ∈ closure {z | (x, z) ∈ A} := by
    rw [mem_closure_iff]
    intro W hw hy
    obtain ⟨⟨u, v⟩, ⟨hu, hv⟩, hp⟩ := mem_closure_iff.mp ha _ (hx.prod hw)
      ⟨mem_singleton x, hy⟩
    change u = x at hu
    subst u
    exact ⟨v, hv, hp⟩
  obtain ⟨D, hd, hb, hc'⟩ := (tightness_le_iff le_rfl).mp ht _ _ hc
  refine ⟨Prod.mk x '' D, image_subset_iff.mpr hd,
    mk_image_le.trans (hb.trans (aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar)), ?_⟩
  exact image_closure_subset_closure_image (continuous_const.prodMk continuous_id)
    (mem_image_of_mem (Prod.mk x) hc')

private theorem isolated_right {x : SequentialFan} {y : Y} {A : Set X}
    (hy : IsOpen ({y} : Set Y)) (ha : (x, y) ∈ closure A) :
    ∃ B ⊆ A, #B ≤ boundingStar ∧ (x, y) ∈ closure B := by
  let B := A ∩ Prod.snd ⁻¹' {y}
  have hs : B ⊆ range (fun z : SequentialFan ↦ (z, y)) := by
    rintro ⟨u, v⟩ h
    exact ⟨u, Prod.ext rfl (mem_singleton_iff.mp h.2).symm⟩
  refine ⟨B, inter_subset_left, (mk_le_mk_of_subset hs).trans (mk_range_le.trans
    (mk_le_aleph0.trans (aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar))), ?_⟩
  rw [mem_closure_iff]
  intro W hw hp
  obtain ⟨p, ⟨h, h'⟩, hA⟩ := mem_closure_iff.mp ha _ (hw.inter (hy.preimage continuous_snd))
    ⟨hp, mem_singleton y⟩
  exact ⟨p, h, hA, h'⟩

private def Escaping (A : Set X) (h : ℕ → ℕ) (a : ℕ → ℕ) : Prop :=
  ∀ i : ℕ, ∃ (p : X) (_ : p ∈ A) (k m n : ℕ), i ≤ k ∧ i ≤ n ∧ h k < m ∧ Fits p k m a n

/-- Unless a single first spoke gives a countable witness, points with both
spoke index on the left and height on the right arbitrarily large can be
found at a common label on the right. -/
private theorem select {A : Set X} (ha : vertex ∈ closure A) :
    (∃ B ⊆ A, #B ≤ boundingStar ∧ vertex ∈ closure B) ∨
      ∀ h, ∃ a, Escaping A h a := by
  by_cases he : ∃ k, ∀ M : ℕ, ∃ a, ∀ N : ℕ, ∃ (p : X) (_ : p ∈ A) (m n : ℕ),
      M ≤ m ∧ N ≤ n ∧ Fits p k m a n
  · left
    obtain ⟨k, hk⟩ := he
    choose a p hp m n hm hn hf using hk
    let g := fun q : ℕ × ℕ ↦ p q.1 q.2
    refine ⟨range g, range_subset_iff.mpr fun q ↦ hp _ _, mk_range_le.trans
      (mk_le_aleph0.trans (aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar)), ?_⟩
    rw [closure_iff]
    intro h H
    let M := h k
    let N := H (a M)
    exact ⟨_, mem_range_self (f := g) (M, N), k, _, a M, _, hm M N, hn M N, hf M N⟩
  right
  push Not at he
  choose M N he' using he
  intro h
  by_contra! hn
  unfold Escaping at hn
  push Not at hn
  choose i hi using hn
  let H (a : ℕ → ℕ) := max (i a) ((Finset.range (i a)).sup fun k ↦ N k a)
  obtain ⟨p, hp, k, m, a, n, hm, hN, hf⟩ := closure_iff.mp ha
    (fun k ↦ max (M k) (h k + 1)) H
  rcases le_or_gt (i a) k with hk | hk
  · exact hi a p hp k m n hk ((le_max_left _ _).trans hN)
      ((le_max_right _ _).trans hm) hf
  have hle : N k a ≤ H a := (Finset.le_sup (f := fun k ↦ N k a)
    (Finset.mem_range.mpr hk)).trans (le_max_right _ _)
  exact he' k a p hp m n ((le_max_left _ _).trans hm) (hle.trans hN) hf

private def stages (k : ℕ → ℕ) (j : ℕ) : Finset ℕ :=
  (Finset.range (j + 1)).filter fun i ↦ k i = j

/-- Each function records the highest left value visited at each left spoke. -/
private def codes (A : Set X) : Set (ℕ → ℕ) :=
  {f | ∃ (a : ℕ → ℕ) (p : ℕ → X) (k m n : ℕ → ℕ), (∀ i, p i ∈ A) ∧
    (∀ i, i ≤ n i) ∧ (∀ i, Fits (p i) (k i) (m i) a (n i)) ∧
    ∀ j, f j = (stages k j).sup m}

private theorem unbounded {A : Set X} (h : ∀ g, ∃ a, Escaping A g a) :
    IsUnbounded (codes A) := by
  rintro ⟨g, hg⟩
  obtain ⟨a, ha⟩ := h g
  unfold Escaping at ha
  choose p hp k m n hk hn hm hf using ha
  let f (j : ℕ) := (stages k j).sup m
  obtain ⟨i, hi⟩ := eventually_atTop.mp
    (hg f ⟨a, p, k, m, n, hp, hn, hf, fun _ ↦ rfl⟩)
  have hs : i ∈ stages k (k i) := Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hk i)), rfl⟩
  exact (hm i).not_ge ((Finset.le_sup (f := m) hs).trans (hi _ (hk i)))

private theorem upper : tightness X ≤ boundingStar := by
  have hk := aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar
  rw [tightness_le_iff hk]
  rintro A ⟨x, y⟩ ha
  by_cases hx : x = vertex.1
  · by_cases hy : y = vertex.2
    · subst x y
      rcases select ha with hs | hs
      · exact hs
      obtain ⟨G, hG, hu, hb⟩ := exists_unbounded_subset (unbounded hs)
      have hc (f : G) : f.val ∈ codes A := hG f.property
      unfold codes at hc
      simp only [mem_ofPred_eq] at hc
      choose a p k m n hp hn hf he using hc
      let D := range (fun t : G × ℕ ↦ p t.1 t.2)
      refine ⟨D, range_subset_iff.mpr (fun t ↦ hp _ _), mk_range_le.trans ?_, ?_⟩
      · rw [mk_prod, lift_id, lift_id, mk_nat]
        exact (mul_le_mul' hb hk).trans_eq (mul_eq_self hk)
      rw [closure_iff]
      intro h H
      obtain ⟨g, hg, hg'⟩ := escapes hu h
      let f : G := ⟨g, hg⟩
      obtain ⟨j, hj, hj'⟩ := hg' ((Finset.range (H (a f))).sup (k f) + 1)
      change h j < f.val j at hj'
      rw [he f j] at hj'
      obtain ⟨i, hi, hm⟩ := Finset.lt_sup_iff.mp hj'
      have hki := (Finset.mem_filter.mp hi).2
      have hle : H (a f) ≤ i := by
        by_contra! hlt
        have h' := Finset.le_sup (f := k f) (Finset.mem_range.mpr hlt)
        exact Nat.not_le_of_gt hj (hki ▸ h')
      refine ⟨p f i, mem_range_self (f := fun t : G × ℕ ↦ p t.1 t.2) (f, i), k f i,
        m f i, a f, n f i, ?_, hle.trans (hn f i), hf f i⟩
      rw [hki]
      exact hm.le
    obtain ⟨r, b, he⟩ := (LargeFans.seq.cases y).resolve_left (by
      intro h
      apply hy
      rw [h]
      rfl)
    exact isolated_right (he.symm ▸ LargeFans.seq.isolated r b) ha
  exact isolated_left (SequentialFan.isOpen_singleton_of_ne hx) LargeFans.seq.tightness_bound ha

/-- The Eda–Kada–Yuasa formula for the countable fan times the continuum fan. -/
theorem tightness_eq : tightness (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) =
    boundingStar :=
  le_antisymm upper lower

assert_standard_axioms tightness_eq

end FanProduct

end TopologyByExample.Cardinals.Standard
