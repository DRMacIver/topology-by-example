/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SiteExtension
public import TopologyByExample.Theorems.CoreCube.Spine
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CoreCube.RowPattern
import TopologyByExample.Theorems.CoreCube.Tubes
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Data.Fintype.Card

/-!
# Recognising labelled leaves after attaching spaces

The number of strict predecessors of a leaf without branching live
successors is its branch height plus one. Openness of the original
subspace and the retraction preserve this count. Consequently
an autohomeomorphism carrying an original leaf to an original leaf fixes
it. A continuous real function takes only countably many values on
the new points in any Lindelöf subspace. Thus a homeomorphism cannot
move all active sites of a Lindelöf base into the attachments if
their closure maps onto an interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoreCube.SiteExtension

open Space CoreBase

variable {A : Design} {Y : Type} [TopologicalSpace Y] (L : SiteExtension A Y)

private theorem above {s : A.Index} {j : Option ℕ} {y : Y} (h : L.i (row s j) ⤳ y) :
    ∃ k, y = L.i (row s k) ∧ Below (A.code s) j k := by
  have hp := h.map L.cont
  rw [L.left] at hp
  obtain ⟨k, hk, hj⟩ := above_row hp
  exact ⟨k, L.row_unique hk, hj⟩

private theorem leaf_not_live (s : A.Index) : ¬ Live (L.i (row s none)) := by
  rintro ⟨f, h0, hf⟩
  have hs := (hf 0).1
  rw [h0] at hs
  obtain ⟨k, hk, h⟩ := L.above hs
  cases k with
  | none => exact (hf 0).2 (h0.trans hk.symm)
  | some => exact h

private theorem spine_step (s : A.Index) {m n : ℕ} (h : m ≤ n) :
    L.i (row s (some m)) ⤳ L.i (row s (some n)) :=
  L.emb.isEmbedding.isInducing.specializes_iff.mpr (row_specializes.mpr h)

private theorem row_not_rich (s : A.Index) (j : Option ℕ) : ¬ Rich (L.i (row s j)) := by
  have spine {x : Y} (hx : L.i (row s j) ⤳ x) (hl : Live x) :
      ∃ n, x = L.i (row s (some n)) := by
    obtain ⟨k, rfl, _⟩ := L.above hx
    cases k with
    | none => exact (L.leaf_not_live s hl).elim
    | some n => exact ⟨n, rfl⟩
  rintro ⟨x, y, hx, hy, hxy, hyx, lx, ly⟩
  obtain ⟨m, rfl⟩ := spine hx lx
  obtain ⟨n, rfl⟩ := spine hy ly
  rcases le_total m n with h | h
  · exact hxy (L.spine_step s h)
  · exact hyx (L.spine_step s h)

private theorem predecessor {s : A.Index} {y : Y} (h : y ⤳ L.i (row s none))
    (hne : y ≠ L.i (row s none)) (hn : ¬ Rich y) :
    ∃ n : Fin (A.code s + 1), y = L.i (row s (some n.val)) := by
  obtain ⟨x, rfl⟩ := h.mem_open L.emb.isOpen_range (mem_range_self _)
  have hs := L.emb.isEmbedding.isInducing.specializes_iff.mp h
  cases x with
  | base b =>
    have hb : (base b : Bare A) ⤳ base s.1.val :=
      (base_specializes.mp hs).map continuous_base
    obtain ⟨u, v, hu, hv, hr⟩ := site_rich (S := Empty) (T := Empty) s.1
    exact (hn (rich_map L.emb.isEmbedding ⟨u, v, hb.trans hu, hb.trans hv, hr⟩)).elim
  | row t i =>
    obtain ⟨j, he, hij⟩ := above_row hs
    obtain ⟨rfl, rfl⟩ := row.inj he
    cases i with
    | none => exact (hne rfl).elim
    | some m => exact ⟨⟨m, Nat.lt_succ_of_le hij⟩, rfl⟩
  | left x => exact x.elim
  | right x => exact x.elim

private theorem code_le (e : Y ≃ₜ Y) {s t : A.Index}
    (he : e (L.i (row s none)) = L.i (row t none)) : A.code s ≤ A.code t := by
  have hp (n : Fin (A.code s + 1)) :
      ∃ m : Fin (A.code t + 1), e (L.i (row s (some n.val))) = L.i (row t (some m.val)) := by
    refine L.predecessor ?_ ?_ (mt (rich_iff e _).mp (L.row_not_rich _ _))
    · rw [← he]
      have hs : (row s (some n.val) : Bare A) ⤳ row s none :=
        row_specializes.mpr (Nat.le_of_lt_succ n.isLt)
      exact (hs.map L.emb.continuous).map e.continuous
    · intro h
      cases L.emb.injective (e.injective (h.trans he.symm))
  choose f hf using hp
  have hi : Injective f := by
    intro n m h
    have heq := hf n
    rw [h, ← hf m] at heq
    exact Fin.ext (Option.some.inj (row.inj (L.emb.injective (e.injective heq))).2)
  simpa only [Fintype.card_fin, Nat.succ_le_succ_iff] using Fintype.card_le_of_injective f hi

/-- Each orbit meets the set of original leaves at most once. -/
theorem index_eq_of_leaf_image (e : Y ≃ₜ Y) {s t : A.Index}
    (he : e (L.i (row s none)) = L.i (row t none)) : s = t :=
  A.code.injective (le_antisymm (L.code_le e he)
    (L.code_le e.symm (e.symm_apply_eq.mpr he.symm)))

include L

/-- Infinitely many original leaves lie in distinct orbits. -/
theorem not_finitelyManyOrbitsSpace : ¬ FinitelyManyOrbitsSpace Y := by
  intro h
  have := h.out
  refine @_root_.not_finite ℕ inferInstance ?_
  apply Finite.of_injective (fun n : ℕ ↦
    Quotient.mk (homeoOrbitSetoid Y) (L.i (row (A.p, n) none)))
  intro n m he
  obtain ⟨e, h⟩ := Quotient.exact he
  exact congrArg Prod.snd (L.index_eq_of_leaf_image e h)

/-- The leaf orbit omits the live root of its row. -/
theorem not_openOrbitsSpace : ¬ OpenOrbitsSpace Y := by
  intro h
  let s : A.Index := (A.p, 0)
  have hs : (row s (some 0) : Bare A) ⤳ row s none := row_specializes.mpr (Nat.zero_le _)
  obtain ⟨e, he⟩ := (hs.map L.emb.continuous).mem_open (h.out _) ⟨Homeomorph.refl _, rfl⟩
  exact L.leaf_not_live s ((live_iff e _).mp (he.symm ▸ live_map L.emb.isEmbedding (row_live s 0)))

variable (hoff : ∀ b ∉ A.D, (∀ y, b ⤳ y → b = y) ∨ Rich b)

include hoff

/-- If the spine is carried into the original space, its leaf is fixed. -/
theorem leaf_fixed_of_spine (e : Y ≃ₜ Y) (s : A.Index)
    (hold : ∀ n : ℕ, e (L.i (row s (some n))) ∈ range L.i) :
    e (L.i (row s none)) = L.i (row s none) := by
  choose f hf using hold
  have hl : Live (f 0) := by
    refine ⟨f, rfl, fun n ↦ ⟨L.emb.isEmbedding.isInducing.specializes_iff.mp ?_, ?_⟩⟩
    · rw [hf, hf]
      exact (L.spine_step s (Nat.le_succ n)).map e.continuous
    · intro he
      have h := hf n
      rw [he, hf] at h
      exact n.succ_ne_self (Option.some.inj (row.inj (L.emb.injective (e.injective h))).2)
  have hn : ¬ Rich (f 0) := by
    intro h
    have hr := rich_map L.emb.isEmbedding h
    rw [hf] at hr
    exact L.row_not_rich _ _ ((rich_iff e _).mp hr)
  have H : ChainData A Empty Empty := ⟨hoff, fun ⟨g, _⟩ ↦ (g 0).elim, fun ⟨g, _⟩ ↦ (g 0).elim⟩
  obtain ⟨t, m, he⟩ := (spine_iff H _).mp ⟨hl, hn⟩
  have hs : (row s (some 0) : Bare A) ⤳ row s none := row_specializes.mpr (Nat.zero_le _)
  have ht := (hs.map L.emb.continuous).map e.continuous
  rw [← hf, he] at ht
  obtain ⟨j, hj, _⟩ := L.above ht
  cases j with
  | none =>
    obtain rfl := L.index_eq_of_leaf_image e hj
    exact hj
  | some k =>
    have h := live_map L.emb.isEmbedding (row_live t k)
    rw [← hj] at h
    exact (L.leaf_not_live s ((live_iff e _).mp h)).elim

omit hoff in
/-- A Lindelöf test sees only countably many real values in the attachments. -/
theorem countable_image_compl {f : Y → ℝ} (hf : Continuous f) {K : Set Y}
    (hk : IsLindelof K) : (f '' (K \ range L.i)).Countable := by
  refine ((L.small K hk).image (f ∘ L.sectionMap)).mono ?_
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨_, mem_image_of_mem _ hy, ((L.specializes_proj y).map hf).eq⟩

variable [LindelofSpace A.B]

omit hoff in
/-- Some active site must go to the original open subspace. -/
theorem active_site_in_range (h : RowPattern A) (e : Y ≃ₜ Y) :
    ∃ d ∈ A.active, e (L.sectionMap d.val) ∈ range L.i := by
  obtain ⟨t, ht, hi⟩ := h.interval
  let f := t ∘ L.proj ∘ e.symm
  have hf : Continuous f := ht.comp (L.continuous_proj.comp e.symm.continuous)
  let K := range (e ∘ L.sectionMap)
  have hk : IsLindelof K := isLindelof_range (e.continuous.comp L.continuous_sectionMap)
  have hn : ¬Ioo (0 : ℝ) 1 ⊆ f '' (K \ range L.i) := fun hs ↦
    zero_lt_one.not_ge (Cardinal.Real.Ioo_countable_iff.mp
      ((L.countable_image_compl hf hk).mono hs))
  obtain ⟨z, hz, hne⟩ := not_subset.mp hn
  obtain ⟨b, hb, he⟩ := hi hz
  have hm : e (L.sectionMap b) ∈ range L.i := by
    by_contra h
    apply hne
    refine ⟨_, ⟨mem_range_self b, h⟩, ?_⟩
    change t (L.proj (e.symm (e (L.sectionMap b)))) = z
    rw [e.symm_apply_apply, L.left_proj, he]
  obtain ⟨_, hy, d, hd, rfl⟩ := mem_closure_iff.mp hb _
    (L.emb.isOpen_range.preimage (e.continuous.comp L.continuous_sectionMap)) hm
  exact ⟨d, hd, hy⟩

/-- Every homeomorphism fixes all sufficiently late leaves at some active site.
In particular, there is no restriction on how many of the marks carry attachments. -/
theorem fixed_tail (h : RowPattern A) (e : Y ≃ₜ Y) :
    ∃ d ∈ A.active, ∃ n, ∀ j ≥ n, e (L.i (row (d, j) none)) = L.i (row (d, j) none) := by
  obtain ⟨d, hd, he⟩ := L.active_site_in_range h e
  obtain ⟨n, hn⟩ := has_tail
    (L.emb.isOpen_range.preimage (e.continuous.comp L.emb.continuous)) d hd he
  exact ⟨d, hd, n, fun j hj ↦ L.leaf_fixed_of_spine hoff e _ fun m ↦ hn j hj (some m)⟩

theorem homeomorphismFixedPointProperty (h : RowPattern A) :
    HomeomorphismFixedPointProperty Y := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨_, _, n, hn⟩ := L.fixed_tail hoff h e
  exact ⟨_, hn n le_rfl⟩

end TopologyByExample.CoreCube.SiteExtension
