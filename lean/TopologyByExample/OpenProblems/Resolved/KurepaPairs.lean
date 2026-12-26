/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.Forcing.Sacks.Luzin
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.OpenProblems.Resolved.ElementarySets

/-!
# Jensen's guessing of sets together with clubs

If every set is constructible, then each countable ordinal `δ` has a countable family of pairs of
subsets such that every subset `D` of `ω₁` has a club `C` for which the pair of `D ∩ δ` and `C ∩ δ`
belongs to the family of `δ` whenever `δ` is in `C`. This is a form of Jensen's principle
diamond-plus. The club consists of the ordinals `δ` which are traces on `ω₁` of increasing unions
of elementary subsets, containing `D`, of a level of the constructible hierarchy. The
isomorphism of such a union with a countable level transports the initial part of the club.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.KurepaPairs

open Forcing Set Order
open scoped Cardinal

/-- The countable ordinal `a` as a set. -/
noncomputable def ord (a : OmegaOne) : ZFSet.{0} := (spaceOmegaOneIso a : ZFSet.{0})

theorem ord_mem_iff {a b : OmegaOne} : ord a ∈ ord b ↔ a < b := spaceOmegaOneIso_mem_iff

theorem ord_mem_aleph (a : OmegaOne) : ord a ∈ aleph1In (univ : Set ZFSet.{0}) :=
  (spaceOmegaOneIso a).property

theorem exists_ord {x : ZFSet.{0}} (hx : x ∈ aleph1In (univ : Set ZFSet.{0})) : ∃ a, ord a = x :=
  exists_spaceOmegaOneIso_eq hx

theorem exists_ord_of_mem {x : ZFSet.{0}} {a : OmegaOne} (hx : x ∈ ord a) : ∃ b < a, ord b = x := by
  obtain ⟨b, rfl⟩ := exists_ord ((isOrdinal_aleph1In (M := univ)).isTransitive _
    (ord_mem_aleph a) hx)
  exact ⟨b, ord_mem_iff.mp hx, rfl⟩

/-- The limit ordinal `a` is approached by traces of elementary subsets of `T` containing the five
parameters. The second parameter plays the part of the first uncountable ordinal. -/
def Trace (T : Set ZFSet.{0}) (p : Fin 5 → ZFSet.{0}) (a : OmegaOne) : Prop :=
  IsSuccLimit a ∧ ∀ b < a, ∃ K, Elem K T ∧ (∀ i, p i ∈ K) ∧ (∀ c ≤ b, ord c ∈ K) ∧
    ∀ c, ord c ∈ p 1 → ord c ∈ K → c < a

/-- The parameters belonging to a subset of `ω₁`. -/
noncomputable def params (D : Set OmegaOne) : Fin 5 → ZFSet.{0} :=
  ![codeSpaceClub D, aleph1In univ, ZFSet.omega, codedFormulas, formOrder]

variable {lam : Ordinal.{0}} {D : Set OmegaOne}

/-- At a trace there is an elementary subset with exactly this trace. -/
theorem Trace.exists_elem (hLim : IsSuccLimit lam) (hW : Ordinal.omega0 < lam) {δ : OmegaOne}
    (h : Trace {x | x ∈ lStage lam} (params D) δ) : ∃ H, Elem H {x | x ∈ lStage lam} ∧
      (∀ i, params D i ∈ H) ∧ ∀ c, ord c ∈ H ↔ c < δ := by
  let hull (b : OmegaOne) : Set ZFSet.{0} := ⋂₀ {K | Elem K {x | x ∈ lStage lam} ∧
    (∀ i, params D i ∈ K) ∧ ∀ c ≤ b, ord c ∈ K}
  have hne : (Iio δ).Nonempty := by
    obtain ⟨b, hb⟩ := not_isMin_iff.mp h.1.not_isMin
    exact ⟨b, hb⟩
  obtain ⟨f, hf⟩ := (OmegaOne.countable_Iio δ).exists_eq_range hne
  have hfδ (n : ℕ) : f n < δ := by
    have : f n ∈ Iio δ := hf ▸ mem_range_self n
    exact this
  let g (n : ℕ) : OmegaOne := (Finset.range (n + 1)).sup' Finset.nonempty_range_add_one f
  have hg : Monotone g := fun m n hmn ↦ Finset.sup'_mono _
    (Finset.range_mono (Nat.add_le_add_right hmn 1)) _
  have hgδ (n : ℕ) : g n < δ := (Finset.sup'_lt_iff _).mpr fun i _ ↦ hfδ i
  have hK (n : ℕ) := h.2 (g n) (hgδ n)
  refine ⟨⋃ n, hull (g n), .iUnion (fun m n hmn ↦ ?_) fun n ↦ ?_, fun i ↦ ?_, fun c ↦ ⟨fun hc ↦ ?_,
    fun hc ↦ ?_⟩⟩
  · exact sInter_subset_sInter fun K hK ↦ ⟨hK.1, hK.2.1, fun c hc ↦ hK.2.2 c (hc.trans (hg hmn))⟩
  · refine elem_sInter hLim hW ?_ fun K hK ↦ ⟨hK.1, hK.2.1 2, hK.2.1 3, hK.2.1 4⟩
    obtain ⟨K, h1, h2, h3, -⟩ := hK n
    exact ⟨K, h1, h2, h3⟩
  · exact mem_iUnion.mpr ⟨0, fun K hK ↦ hK.2.1 i⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hc
    obtain ⟨K, h1, h2, h3, h4⟩ := hK n
    exact h4 c (ord_mem_aleph c) (hn K ⟨h1, h2, h3⟩)
  · obtain ⟨n, rfl⟩ : c ∈ range f := hf ▸ hc
    exact mem_iUnion.mpr ⟨n, fun K hK ↦ hK.2.2 _ (Finset.le_sup' f (Finset.self_mem_range_succ n))⟩

/-- The collapse of an elementary subset transports smaller traces. -/
theorem trace_collapse_iff (hLim : IsSuccLimit lam) (hW : Ordinal.omega0 < lam) {δ : OmegaOne}
    {H : Set ZFSet.{0}} (hH : Elem H {x | x ∈ lStage lam}) (hp : ∀ i, params D i ∈ H)
    (hc : ∀ c, ord c ∈ H ↔ c < δ) {π : ZFSet.{0} → ZFSet.{0}} (hi : InjOn π H)
    (hm : ∀ x ∈ H, ∀ y ∈ H, π x ∈ π y ↔ x ∈ y) (hπ : ∀ c < δ, π (ord c) = ord c)
    {a : OmegaOne} (ha : a < δ) :
    Trace (π '' H) (π ∘ params D) a ↔ Trace {x | x ∈ lStage lam} (params D) a := by
  refine and_congr_right fun _ ↦ forall₂_congr fun b hb ↦ ⟨?_, ?_⟩
  · rintro ⟨K', h1, h2, h3, h4⟩
    have he : π '' (H ∩ π ⁻¹' K') = K' := by
      ext y
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact hx.2
      · intro hy
        obtain ⟨x, hx, rfl⟩ := h1.1 hy
        exact ⟨x, ⟨hx, hy⟩, rfl⟩
    rw [← he, elem_image_iff hi hm inter_subset_left] at h1
    refine ⟨_, h1.trans hH, fun i ↦ ⟨hp i, h2 i⟩, fun c hcb ↦ ?_, fun c hc1 hcK ↦ ?_⟩
    · have hcδ := (hcb.trans_lt hb).trans ha
      refine ⟨(hc c).mpr hcδ, ?_⟩
      rw [mem_preimage, hπ c hcδ]
      exact h3 c hcb
    · have hcδ := (hc c).mp hcK.1
      refine h4 c ?_ ?_
      · rw [← hπ c hcδ]
        exact (hm _ hcK.1 _ (hp 1)).mpr hc1
      · rw [← hπ c hcδ]
        exact hcK.2
  · rintro ⟨K, h1, h2, h3, h4⟩
    have hKH : Elem (K ∩ H) {x | x ∈ lStage lam} := by
      rw [← sInter_pair]
      refine elem_sInter hLim hW (insert_nonempty _ _) ?_
      rintro L (rfl | rfl)
      · exact ⟨h1, h2 2, h2 3, h2 4⟩
      · exact ⟨hH, hp 2, hp 3, hp 4⟩
    refine ⟨π '' (K ∩ H), (elem_image_iff hi hm inter_subset_right).mpr
      (hKH.of_subset hH inter_subset_right), fun i ↦ ⟨_, ⟨h2 i, hp i⟩, rfl⟩, fun c hcb ↦ ?_, ?_⟩
    · have hcδ := (hcb.trans_lt hb).trans ha
      exact ⟨_, ⟨h3 c hcb, (hc c).mpr hcδ⟩, hπ c hcδ⟩
    · rintro c hc1 ⟨x, ⟨hxK, hxH⟩, hx⟩
      obtain ⟨y, hy, hyx⟩ : ord c ∈ π '' H := ⟨x, hxH, hx⟩
      have hx1 : x ∈ aleph1In (univ : Set ZFSet.{0}) := by
        rw [← hx] at hc1
        exact (hm x hxH _ (hp 1)).mp hc1
      obtain ⟨d, rfl⟩ := exists_ord hx1
      rw [hπ d ((hc d).mp hxH)] at hx
      obtain rfl : d = c := spaceOmegaOneIso.injective (Subtype.ext hx)
      exact h4 d (ord_mem_aleph d) hxK

end TopologyByExample.OpenProblems.Resolved.KurepaPairs
