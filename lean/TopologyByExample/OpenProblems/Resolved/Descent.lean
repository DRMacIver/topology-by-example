/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import all TopologyByExample.OpenProblems.Resolved.TripleCells
import all TopologyByExample.OpenProblems.Resolved.ExplicitCells
import TopologyByExample.OpenProblems.Resolved.Irreducible
import TopologyByExample.OpenProblems.Resolved.NoIrreducible
import TopologyByExample.OpenProblems.Resolved.GenericPoints
import Mathlib.Tactic

/-!
# Descent for symmetric products of dendrites

Let `X` and `Y` be dendrites, and let `m ≥ 2`. A homeomorphism of `F_{m+2}(X)` onto `F_{m+2}(Y)`
maps `F_m(X)` onto `F_m(Y)`: at a generic element of `F_m(X)` there are an irreducible cell and
another cell which does not contain it near the centre, and there are no such cells at the elements
of `F_{m+2}(Y)` with more than `m` points. Hence `F_m(X)` and `F_m(Y)` are homeomorphic
(`descent`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {m n : ℕ}

/-- The inclusion of symmetric products. -/
def incl (h : m ≤ n) (A : SymmetricProductSpace X m) : SymmetricProductSpace X n :=
  ⟨A.val, A.property.1, A.property.2.trans h⟩

theorem isEmbedding_incl (h : m ≤ n) : IsEmbedding (incl (X := X) h) :=
  IsEmbedding.of_comp ((continuous_subtypeVal).subtype_mk _) continuous_subtypeVal
    IsEmbedding.subtypeVal

theorem pts_incl (h : m ≤ n) (A : SymmetricProductSpace X m) : pts (incl h A) = pts A := rfl

theorem mem_range_incl (h : m ≤ n) {B : SymmetricProductSpace X n} :
    B ∈ range (incl (X := X) h) ↔ (pts B).ncard ≤ m :=
  ⟨fun ⟨A, hA⟩ ↦ hA ▸ pts_ncard A, fun hB ↦ ⟨⟨B.val, B.property.1, hB⟩, rfl⟩⟩

/-- The two cells which contain the triples in different arcs do not coincide near the centre. -/
theorem not_eventually_triCell [T1Space X] {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) {i j : Fin m} (hij : i ≠ j) :
    ¬ ∀ᶠ z in 𝓝 0, triCell J i z ∈ body (triCell J j) := by
  intro h1
  have h2 : Tendsto (fun t : ℝ ↦ (Pi.single 1 t : Fin (m + 2) → ℝ)) (𝓝[>] 0) (𝓝 0) := by
    have h3 := (continuous_single (A := fun _ : Fin (m + 2) ↦ ℝ) 1).tendsto 0
    rw [Pi.single_zero] at h3
    exact h3.mono_left nhdsWithin_le_nhds
  obtain ⟨t, ⟨w, -, hw⟩, ht⟩ := ((h2.eventually h1).and self_mem_nhdsWithin).exists
  have ht0 : (0 : ℝ) < t := ht
  have h3 := congrArg pts hw
  rw [triCell, triCell, pts_triple, pts_triple] at h3
  have h4 := congrFun (h.spread_injective h3) i
  rw [tripleSet_of_ne hij, tripleSet_self] at h4
  have h5 := (mid_mem_Ioo (x := (Pi.single 1 t : Fin (m + 2) → ℝ) 0)
    (y := (Pi.single 1 t : Fin (m + 2) → ℝ) 1) fun h ↦ by
      rw [Pi.single_eq_same] at h
      exact ht0.ne' h.1).1
  have h6 := h4.symm.subset (Or.inl rfl)
  have h7 := h4.symm.subset (Or.inr (Or.inl rfl))
  rw [mem_singleton_iff] at h6 h7
  linarith

/-- A generic element of `F_m(X)` is mapped to an element of `F_m(Y)`. -/
theorem ncard_le_of_generic (hX : DendriteSpace X) (hY : DendriteSpace Y) (hm : 2 ≤ m)
    (Φ : SymmetricProductSpace X (m + 2) ≃ₜ SymmetricProductSpace Y (m + 2)) {x : Fin m → X}
    (hxi : Function.Injective x) (hxv : ∀ j, ¬ IsVertex (x j))
    (hxJ : ∀ j, ∃ J : ℝ → X, IsArcAt J (x j)) {A : SymmetricProductSpace X (m + 2)}
    (hA : pts A = range x) : (pts (Φ A)).ncard ≤ m := by
  have := hX.2.1
  have := hY.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  obtain ⟨J, hJ⟩ := exists_isArcSystem hxi hxJ
  let i : Fin m := ⟨0, by omega⟩
  let j : Fin m := ⟨1, by omega⟩
  have hij : i ≠ j := fun h ↦ zero_ne_one (congrArg Fin.val h)
  have hf := (isIrr_triCell hX hJ hxv i hA).map Φ
  have hg := (isCell_triCell hJ j hA).map Φ
  have hfg : ¬ ∀ᶠ z in 𝓝 0, (Φ ∘ triCell J i) z ∈ body (Φ ∘ triCell J j) := fun h ↦
    not_eventually_triCell hJ hij (h.mono fun z hz ↦ by
      rw [body_map] at hz
      exact (Φ.injective.mem_set_image).1 hz)
  by_contra hcon
  -- the points of the image
  have hfin := pts_finite (Φ A)
  obtain ⟨c, hc⟩ : ∃ c, (pts (Φ A)).ncard = c := ⟨_, rfl⟩
  have := hfin.to_subtype
  obtain ⟨e⟩ : Nonempty (Fin c ≃ pts (Φ A)) :=
    ⟨(Finite.equivFinOfCardEq (by rw [Nat.card_coe_set_eq, hc])).symm⟩
  have hyi : Function.Injective fun l ↦ (e l : Y) := Subtype.val_injective.comp e.injective
  have hyr : range (fun l ↦ (e l : Y)) = pts (Φ A) := by
    rw [range_comp' Subtype.val e, e.range_eq_univ, image_univ, Subtype.range_coe]
  have hle := pts_ncard (Φ A)
  rw [hc] at hle hcon
  rcases hle.eq_or_lt with h1 | h1
  · subst h1
    by_cases hv : ∃ l, IsVertex (e l : Y)
    · obtain ⟨l, hl⟩ := hv
      exact not_isIrr_prod hY hyi hyr hl hf
    · push Not at hv
      exact hfg (eventually_mem_body hY hyi hyr hv hf.1 hg)
  · obtain rfl : c = m + 1 := by omega
    exact not_isIrr_dbl hY (by omega) hyi hyr hf

/-- A homeomorphism of symmetric products maps `F_m(X)` into `F_m(Y)`. -/
theorem ncard_le (hX : DendriteSpace X) (hY : DendriteSpace Y) [Nontrivial X] (hm : 2 ≤ m)
    (Φ : SymmetricProductSpace X (m + 2) ≃ₜ SymmetricProductSpace Y (m + 2))
    {A : SymmetricProductSpace X (m + 2)} (hA : (pts A).ncard ≤ m) : (pts (Φ A)).ncard ≤ m := by
  have := hX.1
  have := hY.1
  have := hX.2.1
  have := hY.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  let := metrizableSpaceMetric (SymmetricProductSpace Y (m + 2))
  have : NeZero m := ⟨by omega⟩
  have h2 : m ≤ m + 2 := by omega
  let D : Set (Fin m → X) := {x | Function.Injective x ∧ (∀ j, ¬ IsVertex (x j)) ∧
    ∀ j, ∃ J : ℝ → X, IsArcAt J (x j)}
  have hD : Dense D := by
    rw [dense_iff_inter_open]
    rintro U hU ⟨y, hy⟩
    obtain ⟨I, V, hV, hVU⟩ := isOpen_pi_iff.1 hU y hy
    -- choose the points one after the other
    have key : ∀ l ≤ m, ∃ x : Fin m → X, ∀ i : Fin m, (i : ℕ) < l →
        (i ∈ I → x i ∈ V i) ∧ (∀ i' : Fin m, i' < i → x i ≠ x i') ∧ ¬ IsVertex (x i) ∧
          ∃ J : ℝ → X, IsArcAt J (x i) := by
      intro l
      induction l with
      | zero => exact fun _ ↦ ⟨y, fun i hi ↦ absurd hi (Nat.not_lt_zero _)⟩
      | succ l ih =>
        intro hl
        obtain ⟨x, hx⟩ := ih (by omega)
        let k : Fin m := ⟨l, hl⟩
        obtain ⟨z, hz, hzx, hzv, hzJ⟩ := exists_generic hX (U := {z | k ∈ I → z ∈ V k}) (by
          by_cases hk : k ∈ I
          · have h5 : {z | k ∈ I → z ∈ V k} = V k := ext fun z ↦ ⟨fun h ↦ h hk, fun h _ ↦ h⟩
            rw [h5]
            exact (hV k hk).1
          · simp only [hk, false_imp_iff]
            exact isOpen_univ) ⟨y k, fun hk ↦ (hV k hk).2⟩ (countable_range x)
        refine ⟨Function.update x k z, fun i hi ↦ ?_⟩
        by_cases hik : i = k
        · subst hik
          rw [Function.update_self]
          refine ⟨hz, fun i' hi' ↦ ?_, hzv, hzJ⟩
          rw [Function.update_of_ne hi'.ne]
          exact fun h ↦ hzx ⟨i', h.symm⟩
        · have h3 : (i : ℕ) ≠ l := fun h ↦ hik (Fin.ext h)
          have h4 := hx i (by omega)
          rw [Function.update_of_ne hik]
          refine ⟨h4.1, fun i' hi' ↦ ?_, h4.2.2⟩
          have h5 : i' ≠ k := fun h ↦ by
            have h6 : (i' : ℕ) = l := congrArg Fin.val h
            have h7 : (i' : ℕ) < i := hi'
            omega
          rw [Function.update_of_ne h5]
          exact h4.2.1 i' hi'
    obtain ⟨x, hx⟩ := key m le_rfl
    refine ⟨x, hVU fun i hi ↦ (hx i i.isLt).1 hi, fun i i' h ↦ ?_, fun i ↦ (hx i i.isLt).2.2.1,
      fun i ↦ (hx i i.isLt).2.2.2⟩
    rcases lt_trichotomy i i' with h3 | h3 | h3
    · exact absurd h.symm ((hx i' i'.isLt).2.1 i h3)
    · exact h3
    · exact absurd h ((hx i i.isLt).2.1 i' h3)
  let T : (Fin m → X) → SymmetricProductSpace Y (m + 2) := fun x ↦ Φ (incl h2 (tuple x))
  have hT : Continuous T := Φ.continuous.comp ((isEmbedding_incl h2).continuous.comp
    continuous_tuple)
  have hcl : IsClosed (range (incl (X := Y) h2)) :=
    (isCompact_range (isEmbedding_incl h2).continuous).isClosed
  obtain ⟨B, hB⟩ := (mem_range_incl h2).2 hA
  obtain ⟨x, rfl⟩ := surjective_tuple B
  have h3 : T x ∈ range (incl (X := Y) h2) := by
    refine hcl.closure_subset_iff.2 ?_ (hT.range_subset_closure_image_dense hD (mem_range_self x))
    rintro _ ⟨z, hz, rfl⟩
    exact (mem_range_incl h2).2 (ncard_le_of_generic hX hY hm Φ hz.1 hz.2.1 hz.2.2 rfl)
  rw [← hB]
  exact (mem_range_incl h2).1 h3

/-- If the symmetric products `F_{m+2}` of two dendrites are homeomorphic, then so are the symmetric
products `F_m`. -/
public theorem descent (hX : DendriteSpace X) (hY : DendriteSpace Y) [Nontrivial X] [Nontrivial Y]
    (hm : 2 ≤ m)
    (h : Nonempty (SymmetricProductSpace X (m + 2) ≃ₜ SymmetricProductSpace Y (m + 2))) :
    Nonempty (SymmetricProductSpace X m ≃ₜ SymmetricProductSpace Y m) := by
  obtain ⟨Φ⟩ := h
  have h2 : m ≤ m + 2 := by omega
  have h3 : Φ '' range (incl (X := X) h2) = range (incl (X := Y) h2) := by
    ext B
    rw [Φ.image_eq_preimage_symm, mem_preimage, mem_range_incl, mem_range_incl]
    refine ⟨fun h ↦ ?_, ncard_le hY hX hm Φ.symm⟩
    have h4 := ncard_le hX hY hm Φ h
    rwa [Φ.apply_symm_apply] at h4
  exact ⟨((isEmbedding_incl h2).toHomeomorph.trans (Φ.image _)).trans
    ((Homeomorph.setCongr h3).trans (isEmbedding_incl h2).toHomeomorph.symm)⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
