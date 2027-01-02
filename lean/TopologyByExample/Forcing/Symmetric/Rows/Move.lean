/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Transport

/-!
# Moving a row away from a finite set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric.RowForcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {D f B : ZFSet.{u}} {R : RowForcing M}

open PosetAutomorphism

variable (R : RowForcing M) {i j l x p t : ZFSet.{u}}
  {μ ν : PosetAutomorphism R.poset} {A C F : Set ZFSet.{u}}

/-- An external finite set of distinguished names fits in one ground support. -/
theorem cover_finite (hF : F.Finite) :
    ∃ a ∈ R.system.basis.sets, ∀ x ∈ F, x ∈ R.names → x ∈ a := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨∅, R.system.basis.empty, by simp⟩
  | @insert y F _ _ ih =>
    obtain ⟨a, ha, h⟩ := ih
    by_cases hy : y ∈ R.names
    · refine ⟨{y} ∪ a, R.system.basis.union (R.system.basis.single hy) ha, ?_⟩
      rintro x (rfl | hx) hn
      · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))
      exact ZFSet.mem_union.mpr (.inr (h _ hx hn))
    refine ⟨a, ha, ?_⟩
    rintro x (rfl | hx) hn
    exacts [(hy hn).elim, h _ hx hn]

theorem fresh_name (hG : IsGeneric R.poset G) (hF : F.Finite) (hp : p ∈ R.poset.P)
    (hi : i ∈ R.I) :
    ∃ l ∈ R.I, R.row l ∉ F ∧ l ∉ dom (dom p) := by
  obtain ⟨a, ha, h⟩ := R.cover_finite hF
  obtain ⟨l, hl, _, hn, hs⟩ := R.fresh hG ha hp hi
  exact ⟨l, hl, fun hf ↦ hn (h _ hf (R.mem_names.mpr ⟨_, hl, rfl⟩)), hs⟩

/-- Postcompose a permutation with one swap while retaining its values
on a specified set of other names. -/
theorem redirect (hμ : R.system.Preserves μ) (hx : x ∈ R.names)
    (hi : i ∈ R.I) (he : μ.autName x = R.row i) (hl : l ∈ R.I)
    (hF : F ⊆ {y | y ∈ R.names}) (hn : x ∉ F) (hf : R.row l ∉ μ.autName '' F) :
    ∃ σ : PosetAutomorphism R.poset, R.system.Preserves σ ∧ σ.autName x = R.row l ∧
      (∀ y ∈ F, σ.autName y = μ.autName y) ∧
      ∀ t ∈ R.poset.P, apply σ.fn t = permute i l (apply μ.fn t) := by
  obtain ⟨α, hs⟩ := R.exists_swap hi hl
  refine ⟨α.comp μ, (R.swap_preserves hs hi hl).comp hμ, ?_, ?_, ?_⟩
  · rw [comp_autName, he, R.swap_row hs hi, exchange_left]
  · intro y hy
    have hy' : y ∈ R.names := hF hy
    obtain ⟨k, hk, hk'⟩ := R.mem_names.mp (hμ.1 _ hy')
    have hki : k ≠ i := by
      rintro rfl
      have h := congrArg μ.symm.autName (hk'.trans he.symm)
      rw [μ.autName_symm_autName (R.system.name hy'),
        μ.autName_symm_autName (R.system.name hx)] at h
      exact hn (h ▸ hy)
    have hkl : k ≠ l := fun e ↦ hf ⟨y, hy, e ▸ hk'⟩
    rw [comp_autName, hk', R.swap_row hs hk]
    simp [exchange, hki, hkl]
  · intro t ht
    rw [apply_comp _ _ ht, hs _ (μ.apply_mem_P ht)]

/-- Copying the image under a second permutation to the same fresh row
adds no further restrictions to a common extension. -/
theorem copy_row (hp : p ∈ R.poset.P) (ht : t ∈ R.poset.P)
    (h₀ : R.poset.Le t (apply μ.fn p)) (h₁ : R.poset.Le t (apply ν.fn p))
    (hx : x ∈ R.names) (hi : i ∈ R.I) (hj : j ∈ R.I)
    (he : μ.autName x = R.row i) (he' : ν.autName x = R.row j)
    (hl : l ∈ R.I) (hn : l ∉ dom (dom t)) :
    ∃ r ∈ R.poset.P, R.poset.Le r t ∧
      R.poset.Le r (permute i l (apply μ.fn p)) ∧
      R.poset.Le r (permute j l (apply ν.fn p)) := by
  obtain ⟨r, hr, hm, hk⟩ := R.swap_compat hi hl ht hn
  refine ⟨r, hr, hk, R.le_iff.mpr ⟨hr, R.permute_condition hi hl (μ.apply_mem_P hp), ?_⟩,
    R.le_iff.mpr ⟨hr, R.permute_condition hj hl (ν.apply_mem_P hp), ?_⟩⟩
  · intro z hz
    obtain ⟨w, hw, rfl⟩ := mem_imageOf.mp hz
    exact (R.le_iff.mp hm).2.2 (mem_imageOf.mpr ⟨w, (R.le_iff.mp h₀).2.2 hw, rfl⟩)
  · intro z hz
    obtain ⟨k, n, b, hw, rfl⟩ := (R.mem_permute (ν.apply_mem_P hp)).mp hz
    by_cases e : k = j
    · subst k
      have hc := R.transport hp hx hj hi he' he hw
      exact (R.le_iff.mp hm).2.2 ((R.mem_permute ht).mpr
        ⟨i, n, b, (R.le_iff.mp h₀).2.2 hc, by rw [exchange_left, exchange_left]⟩)
    have ht' := (R.le_iff.mp h₁).2.2 hw
    have hkl : k ≠ l := fun h ↦ hn (h ▸ mem_dom.mpr ⟨n, mem_dom.mpr ⟨_, ht'⟩⟩)
    rw [show exchange j l k = k by simp [exchange, e, hkl]]
    exact (R.le_iff.mp hk).2.2 ht'


end TopologyByExample.Forcing.Symmetric.RowForcing
