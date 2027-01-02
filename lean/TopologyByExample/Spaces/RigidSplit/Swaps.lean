/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidSplit.FanSwap
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Topology.Separation.Basic

/-!
# Spaces in which points are interchanged by homeomorphisms with small support

We consider spaces in which any two different points are interchanged by a homeomorphism that moves
only points of given neighbourhoods of the two points, and moves them from one neighbourhood to the
other. Such a space is strongly locally homogeneous and, if it is a T₁ space, strongly
2-homogeneous. If some point is the limit of a sequence of disjoint infinite clopen sets, then
there is a homeomorphism of infinite order that fixes this point. An isolated fixed point of a
homeomorphism can be removed without creating new fixed points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.FanSwap

/-- Any two different points are interchanged by a homeomorphism that moves only points of two given
neighbourhoods, from one of them to the other. -/
@[expose] def Swappable (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ p q : X, p ≠ q → ∀ U ∈ 𝓝 p, ∀ V ∈ 𝓝 q, ∃ h : X ≃ₜ X, h p = q ∧ h q = p ∧
    ∀ x, h x = x ∨ (x ∈ U ∧ h x ∈ V) ∨ (x ∈ V ∧ h x ∈ U)

variable {X : Type*} [TopologicalSpace X]

/-- A point can be moved to another one by a homeomorphism supported in an open set. -/
theorem Swappable.exists_move (hX : Swappable X) {W : Set X} (hW : IsOpen W) {p q : X}
    (hp : p ∈ W) (hq : q ∈ W) : ∃ h : X ≃ₜ X, h p = q ∧ ∀ x ∉ W, h x = x := by
  by_cases hpq : p = q
  · exact ⟨.refl _, hpq, fun _ _ ↦ rfl⟩
  obtain ⟨h, h1, -, h2⟩ := hX p q hpq W (hW.mem_nhds hp) W (hW.mem_nhds hq)
  exact ⟨h, h1, fun x hx ↦ (h2 x).resolve_right fun h ↦ h.elim (fun h ↦ hx h.1) fun h ↦ hx h.1⟩

/-- The space is strongly locally homogeneous. -/
theorem Swappable.stronglyLocallyHomogeneous (hX : Swappable X) :
    StronglyLocallyHomogeneousSpace X :=
  ⟨fun _ W hW hx ↦ ⟨W, hW, hx, subset_rfl, fun _ ha _ hb ↦ hX.exists_move hW ha hb⟩⟩

variable [T1Space X]

/-- The space is strongly 2-homogeneous. -/
theorem Swappable.stronglyTwoHomogeneous (hX : Swappable X) : StronglyTwoHomogeneousSpace X := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨h, h1, -⟩ := hX.exists_move isOpen_univ (mem_univ x₁) (mem_univ y₁)
  obtain ⟨k, h2, h3⟩ := hX.exists_move (isOpen_compl_singleton (x := y₁)) (p := h x₂) (q := y₂)
    (fun h4 ↦ hx (h.injective (h1.trans h4.symm))) hy.symm
  exact ⟨h.trans k, (congrArg k h1).trans (h3 _ fun h ↦ h rfl), h2⟩

omit [T1Space X] in
private theorem mem_of_support {W : Set X} {g : X ≃ₜ X} (hg : ∀ x ∉ W, g x = x) {x : X}
    (hx : x ∈ W) : g x ∈ W := by
  by_contra h
  exact h ((g.injective (hg _ h)).symm ▸ hx)

/-- For every number there is a homeomorphism supported in a given infinite open set that moves one
point along a path of this length without repetitions. -/
private theorem exists_path (hX : Swappable X) {W : Set X} (hW : IsOpen W) {x : ℕ → X}
    (hx : Injective x) (hxW : ∀ i, x i ∈ W) (n : ℕ) :
    ∃ g : X ≃ₜ X, (∀ y ∉ W, g y = y) ∧ ∀ i < n, g (x i) = x (i + 1) := by
  induction n with
  | zero => exact ⟨.refl _, fun _ _ ↦ rfl, fun i hi ↦ absurd hi (Nat.not_lt_zero i)⟩
  | succ n ih =>
    obtain ⟨g, h1, h2⟩ := ih
    let F : Set X := (fun i ↦ x (i + 1)) '' Iio n
    have hF : IsClosed F := ((finite_Iio n).image _).isClosed
    obtain ⟨k, h3, h4⟩ := hX.exists_move (hW.sdiff hF) (p := g (x n)) (q := x (n + 1))
      ⟨mem_of_support h1 (hxW n), by
        rintro ⟨i, hi, h⟩
        have h5 : x i = x n := g.injective ((h2 i hi).trans h)
        exact (ne_of_lt hi) (hx h5)⟩
      ⟨hxW _, by
        rintro ⟨i, hi, h⟩
        exact (ne_of_lt hi) (Nat.succ_injective (hx h))⟩
    refine ⟨g.trans k, fun y hy ↦ ?_, fun i hi ↦ ?_⟩
    · exact (congrArg k (h1 y hy)).trans (h4 y fun h ↦ hy h.1)
    · rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
      · exact (congrArg k (h2 i hi)).trans (h4 _ fun h ↦ h.2 ⟨i, hi, rfl⟩)
      · exact h3

omit [T1Space X] in
/-- Homeomorphisms supported in the members of a fan can be combined. -/
theorem Fan.exists_glue {p : X} {A : ℕ → Set X} (hA : Fan p A)
    (hsub : ∀ U ∈ 𝓝 p, ∃ m, insert p (⋃ n ≥ m, A n) ⊆ U) (g : ℕ → X ≃ₜ X)
    (hg : ∀ n, ∀ x ∉ A n, g n x = x) :
    ∃ h : X ≃ₜ X, h p = p ∧ ∀ n, ∀ x ∈ A n, h x = g n x := by
  classical
  have key (g : ℕ → X ≃ₜ X) (hg : ∀ n, ∀ x ∉ A n, g n x = x) :
      ∃ f : X → X, Continuous f ∧ (∀ n, ∀ x ∈ A n, f x = g n x) ∧
        ∀ x, (∀ n, x ∉ A n) → f x = x := by
    let f (x : X) : X := if h : ∃ n, x ∈ A n then g h.choose x else x
    have f1 : ∀ n, ∀ x ∈ A n, f x = g n x := fun n x hx ↦ by
      have h : ∃ n, x ∈ A n := ⟨n, hx⟩
      refine (dite_eq_left h).trans ?_
      rw [hA.disjoint _ _ _ h.choose_spec hx]
    have f2 : ∀ x, (∀ n, x ∉ A n) → f x = x := fun x hx ↦
      dite_eq_right fun ⟨n, h⟩ ↦ hx n h
    refine ⟨f, continuous_iff_continuousAt.2 fun x ↦ ?_, f1, f2⟩
    by_cases h : ∃ n, x ∈ A n
    · obtain ⟨n, hn⟩ := h
      exact (g n).continuous.continuousAt.congr
        (mem_of_superset ((hA.clopen n).isOpen.mem_nhds hn) fun y hy ↦ (f1 n y hy).symm)
    push Not at h
    by_cases hx : x = p
    · subst hx
      intro U hU
      rw [f2 x h] at hU
      obtain ⟨m, hm⟩ := hsub U hU
      refine mem_map.2 (mem_of_superset
        ((hA.tail m).isOpen.mem_nhds (mem_insert _ _)) fun y hy ↦ hm ?_)
      rcases hy with rfl | hy
      · exact (f2 _ h).symm ▸ mem_insert _ _
      · obtain ⟨n, hn, hy⟩ := mem_iUnion₂.1 hy
        rw [f1 n y hy]
        exact .inr (mem_iUnion₂.2 ⟨n, hn, mem_of_support (hg n) hy⟩)
    · refine continuousAt_id.congr (mem_of_superset
        ((hA.tail 0).compl.isOpen.mem_nhds fun h1 ↦ ?_) fun y hy ↦ (f2 y fun n hn ↦ ?_).symm)
      · rcases h1 with h1 | h1
        · exact hx h1
        · obtain ⟨n, -, hn⟩ := mem_iUnion₂.1 h1
          exact h n hn
      · exact hy (.inr (mem_iUnion₂.2 ⟨n, Nat.zero_le n, hn⟩))
  obtain ⟨f, hf, f1, f2⟩ := key g hg
  have hg' : ∀ n, ∀ x ∉ A n, (g n).symm x = x := fun n x hx ↦
    (g n).symm_apply_eq.2 (hg n x hx).symm
  obtain ⟨k, hk, k1, k2⟩ := key (fun n ↦ (g n).symm) hg'
  refine ⟨⟨⟨f, k, fun x ↦ ?_, fun x ↦ ?_⟩, hf, hk⟩, f2 p hA.notMem, f1⟩
  · by_cases h : ∃ n, x ∈ A n
    · obtain ⟨n, hn⟩ := h
      rw [f1 n x hn, k1 n _ (mem_of_support (hg n) hn), (g n).symm_apply_apply]
    · push Not at h
      rw [f2 x h, k2 x h]
  · by_cases h : ∃ n, x ∈ A n
    · obtain ⟨n, hn⟩ := h
      rw [k1 n x hn, f1 n _ (mem_of_support (hg' n) hn), (g n).apply_symm_apply]
    · push Not at h
      rw [k2 x h, f2 x h]

/-- If a point is the limit of a sequence of disjoint infinite clopen sets, then it is fixed by a
homeomorphism of infinite order. -/
theorem Swappable.exists_infiniteOrder (hX : Swappable X) {p : X} {A : ℕ → Set X} (hA : Fan p A)
    (hsub : ∀ U ∈ 𝓝 p, ∃ m, insert p (⋃ n ≥ m, A n) ⊆ U) (hinf : ∀ n, (A n).Infinite) :
    ∃ h : X ≃ₜ X, h p = p ∧ ∀ n, 0 < n → ∃ x, x ≠ p ∧ h^[n] x ≠ x := by
  let x (n i : ℕ) : X := (hinf n).natEmbedding _ i
  have hx (n : ℕ) : Injective (x n) :=
    Subtype.val_injective.comp ((hinf n).natEmbedding _).injective
  have hxA (n i : ℕ) : x n i ∈ A n := ((hinf n).natEmbedding _ i).property
  choose g h1 h2 using fun n ↦ exists_path hX (hA.clopen n).isOpen (hx n) (hxA n) n
  obtain ⟨h, h3, h4⟩ := hA.exists_glue hsub g h1
  refine ⟨h, h3, fun n hn ↦ ⟨x n 0, fun h ↦ hA.notMem n (h ▸ hxA n 0), fun h5 ↦ ?_⟩⟩
  have h6 (i : ℕ) (hi : i ≤ n) : h^[i] (x n 0) = x n i := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih (by omega), h4 n _ (hxA n i), h2 n i (by omega)]
  exact hn.ne' (hx n ((h6 n le_rfl).symm.trans h5))

/-- A fixed point of a homeomorphism can be removed without creating new fixed points, if some point
is not fixed. A second fixed point stays fixed. -/
theorem Swappable.exists_remove [T2Space X] (hX : Swappable X) {F : X ≃ₜ X} {b c o : X}
    (hb : F b = b) (hc : F c ≠ c) (ho : F o = o) (hob : o ≠ b) :
    ∃ H : X ≃ₜ X, H o = o ∧ ∀ x, H x = x → F x = x ∧ x ≠ b := by
  have hbc : b ≠ c := fun h ↦ hc (h ▸ hb)
  have hco : c ≠ o := fun h ↦ hc (h ▸ ho)
  obtain ⟨U, V, hU, hV, hbU, hcV, hUV⟩ := t2_separation hbc
  have hFc : F c ≠ b := fun h ↦ hbc (F.injective (hb.trans h.symm))
  obtain ⟨P, Q, hP, hQ, hbP, hcQ, hPQ⟩ := t2_separation hFc.symm
  have hU1 : (U ∩ F ⁻¹' U) ∩ (P ∩ {o}ᶜ) ∈ 𝓝 b := by
    refine inter_mem (inter_mem (hU.mem_nhds hbU) ((hU.preimage F.continuous).mem_nhds ?_))
      (inter_mem (hP.mem_nhds hbP) (isOpen_compl_singleton.mem_nhds hob.symm))
    rw [mem_preimage, hb]
    exact hbU
  have hV1 : (V ∩ F ⁻¹' Q) ∩ {o}ᶜ ∈ 𝓝 c :=
    inter_mem (inter_mem (hV.mem_nhds hcV) ((hQ.preimage F.continuous).mem_nhds hcQ))
      (isOpen_compl_singleton.mem_nhds hco)
  obtain ⟨s, h1, h2, h3⟩ := hX b c hbc _ hU1 _ hV1
  refine ⟨F.trans s, ?_, fun x hx ↦ ?_⟩
  · change s (F o) = o
    rw [ho]
    exact (h3 o).resolve_right fun h ↦ h.elim (fun h ↦ h.1.2.2 rfl) fun h ↦ h.1.2 rfl
  · change s (F x) = x at hx
    rcases h3 (F x) with h4 | ⟨h4, h5⟩ | ⟨h4, h5⟩
    · refine ⟨h4.symm.trans hx, ?_⟩
      rintro rfl
      rw [hb, h1] at hx
      exact hbc hx.symm
    · rw [hx] at h5
      exact (disjoint_left.1 hPQ h4.2.1 h5.1.2).elim
    · rw [hx] at h5
      exact (disjoint_left.1 hUV h5.1.2 h4.1.1).elim

end TopologyByExample.FanSwap
