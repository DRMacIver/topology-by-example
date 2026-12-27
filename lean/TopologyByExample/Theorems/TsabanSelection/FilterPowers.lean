/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.CofinalScale

/-!
# Bounding continuous images of finite powers modulo a filter

Add all finite supports to the range codes of a cofinal scale for a free filter.
On a tail, continuous Baire images are bounded by sparsity. The remaining points are
covered by fewer than the cofinality many lower-dimensional slices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set Filter Function Topology

namespace TopologyByExample.CardinalCharacteristics.FilterScale

open ScaleSets SelectionPrinciples

variable {J : Type} [LinearOrder J] {L : Filter ℕ} {f : J → ℕ → ℕ}

/-- A scale cofinal modulo a free filter is unbounded under eventual domination. -/
theorem IsScale.unbounded (h : IsScale L f) : IsUnbounded (range f) := by
  have := h.proper
  rintro ⟨b, hb⟩
  obtain ⟨a, ha⟩ := h.cofinal b
  obtain ⟨n, hn, hn'⟩ := (ha.and ((hb _ (mem_range_self a)).filter_mono h.free)).exists
  exact hn.not_ge hn'

/-- In particular 𝔟 ≤ cf(𝔡). -/
theorem boundingNumber_le_cof_dominatingNumber : boundingNumber ≤ dominatingNumber.ord.cof := by
  obtain ⟨J, _, _, _, hJ, _, h⟩ := exists_scale
  exact h.unbounded.boundingNumber_le.trans (mk_range_le.trans hJ.le)

/-- The coded family together with the finite sequences has the size of the scale. -/
theorem IsScale.cardinal (h : IsScale L f) : #(withFiniteSupport f) = #J := by
  have := h.proper
  have hi : Injective f := by
    refine injective_of_no_later_eventually_le f fun a b hab he ↦ ?_
    obtain ⟨n, hn, hn'⟩ := ((h.increasing a b hab).and (he.filter_mono h.free)).exists
    exact hn.not_ge hn'
  have hc := mk_range_eq _ (injective_scale_codes f h.strict hi)
  apply le_antisymm
  · exact (mk_union_le _ _).trans ((add_le_add
      (le_aleph0_iff_set_countable.mpr countable_finiteSupport) hc.le).trans
      (Cardinal.add_eq_right h.infinite h.infinite).le)
  · exact hc.ge.trans (mk_le_mk_of_subset subset_union_right)

/-- Open neighborhoods of the finite sequences contain a tail of the coded family. -/
theorem IsScale.concentrated (h : IsScale L f) :
    ConcentratedOn (withFiniteSupport f) finiteSupport (#J) := by
  have := h.proper
  intro U ho hs
  have hdis : Disjoint Uᶜ finiteSupport := disjoint_left.mpr fun _ hx hx' ↦ hx (hs hx')
  obtain ⟨g, hg⟩ := exists_bound_of_compact_disjoint_finiteSupport
    ho.isClosed_compl.isCompact hdis
  obtain ⟨a, ha⟩ := h.tail g
  have hsub : withFiniteSupport f \ U ⊆ range (fun b : Iio a ↦ rangeCode (f b.val)) := by
    rintro x ⟨hx, hn⟩
    rcases hx with he | ⟨b, rfl⟩
    · exact (hn (hs he)).elim
    · have hba : b < a := by
        by_contra! hab
        obtain ⟨n, hlt⟩ := (ha b hab).exists
        exact hlt.not_ge (hg _ (h.strict b) hn n)
      exact ⟨⟨b, hba⟩, rfl⟩
  exact (mk_le_mk_of_subset hsub).trans_lt (mk_range_le.trans_lt (h.small a))

private theorem bound_tail (h : IsScale L f) {ι : Type} [Finite ι]
    {P : (ι → withFiniteSupport f) → ℕ → ℕ} (hp : Continuous P) :
    ∃ (a : J) (g : ℕ → ℕ), ∀ x, (∀ i, ∀ b < a, (x i).val ≠ rangeCode (f b)) →
      P x ≤ᶠ[L] g := by
  obtain ⟨g, hg⟩ := exists_sparse_prefix_control (finiteSupport_subset_withFiniteSupport f) P hp
  obtain ⟨a, ha⟩ := h.tail g
  refine ⟨a, g, fun x hx ↦ ?_⟩
  have he (i : ι) : ∀ᶠ n in L,
      ((Finset.range (g n)).filter fun k ↦ (x i).val k = true).card ≤ n := by
    rcases (x i).property with hfin | ⟨b, hb⟩
    · exact (finiteSupport_sparse_eventually hfin g).filter_mono h.free
    · have hab : a ≤ b := le_of_not_gt fun hba ↦ hx i b hba hb.symm
      rw [← hb]
      exact (ha b hab).mono fun _ hn ↦ rangeCode_sparse_prefix (h.strict b) hn
  exact (eventually_all.mpr he).mono fun n hn ↦ hg x n hn

private theorem bound_aux (h : IsScale L f) (hJ : Order.cof J = #J) (k : ℕ) :
    ∀ (ι : Type) [Fintype ι], Fintype.card ι = k →
      ∀ P : (ι → withFiniteSupport f) → ℕ → ℕ, Continuous P →
      ∃ g : ℕ → ℕ, ∀ x, P x ≤ᶠ[L] g := by
  classical
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    intro ι _ hι P hp
    obtain ⟨a, g, hg⟩ := bound_tail h hp
    let A := withFiniteSupport f
    let I := ι × Iio a
    let D (p : I) := {i : ι // i ≠ p.1}
    let e (p : I) : A := ⟨rangeCode (f p.2.val), Or.inr (mem_range_self _)⟩
    let s (p : I) (y : D p → A) := (Homeomorph.funSplitAt A p.1).symm (e p, y)
    have hsmall (p : I) : Fintype.card (D p) < k := by
      rw [← hι]
      exact Fintype.card_subtype_lt (x := p.1) (not_not_intro rfl)
    have hs (p) : Continuous (s p) :=
      (Homeomorph.funSplitAt A p.1).symm.continuous.comp (continuous_const.prodMk continuous_id)
    choose b hb using fun p ↦ ih _ (hsmall p) (D p) rfl (P ∘ s p) (hp.comp (hs p))
    have hI : #I < #J := by
      change #(ι × Iio a) < #J
      rw [mk_prod, lift_id, lift_id]
      exact Cardinal.mul_lt_of_lt h.infinite
        ((mk_lt_aleph0_iff.mpr inferInstance).trans_le h.infinite) (h.small a)
    obtain ⟨c, hc⟩ := h.bound hJ hI b
    refine ⟨fun n ↦ max (g n) (c n), fun x ↦ ?_⟩
    by_cases ht : ∀ i, ∀ b < a, (x i).val ≠ rangeCode (f b)
    · exact (hg x ht).mono fun _ hn ↦ hn.trans (le_max_left _ _)
    push Not at ht
    obtain ⟨i, j, hj, hx⟩ := ht
    let p : I := (i, ⟨j, hj⟩)
    let y : D p → A := fun r ↦ x r.val
    have hy : s p y = x := by
      have he : (Homeomorph.funSplitAt A i) x = (e p, y) := Prod.ext (Subtype.ext hx) rfl
      exact (congrArg (Homeomorph.funSplitAt A i).symm he).symm.trans
        ((Homeomorph.funSplitAt A i).symm_apply_apply x)
    have hpc : P (s p y) ≤ᶠ[L] c := (hb p y).trans (hc p)
    rw [hy] at hpc
    exact hpc.mono fun _ hn ↦ hn.trans (le_max_right _ _)

/-- At regular length, continuous images of finite powers have bounds modulo the same filter. -/
theorem IsScale.bound_image (h : IsScale L f) (hJ : Order.cof J = #J)
    {ι : Type} [Finite ι]
    {P : (ι → withFiniteSupport f) → ℕ → ℕ} (hp : Continuous P) :
    ∃ g : ℕ → ℕ, ∀ x, P x ≤ᶠ[L] g := by
  let : Fintype ι := Fintype.ofFinite _
  exact bound_aux h hJ _ ι rfl P hp

/-- At regular length, all finite powers of the scale with finite supports are Menger. -/
theorem IsScale.menger_power (h : IsScale L f) (hJ : Order.cof J = #J)
    {ι : Type} [Finite ι] :
    Menger (ι → withFiniteSupport f) := by
  let : ZeroDimensionalSpace (withFiniteSupport f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  have := h.proper
  apply menger_of_continuous_images_not_dominating
  intro P hp hd
  obtain ⟨g, hg⟩ := h.bound_image hJ hp
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hd (fun n ↦ g n + 1)
  obtain ⟨n, h1, h2⟩ := ((hg x).and (hx.filter_mono h.free)).exists
  exact Nat.not_succ_le_self _ (h2.trans h1)

end TopologyByExample.CardinalCharacteristics.FilterScale
