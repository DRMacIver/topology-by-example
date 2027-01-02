/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Step

/-!
# Explicit test sets for Hechler forcing

Let a name of a set of natural numbers for Hechler forcing be given. For a finite sequence `t`
consider the numbers that no condition with first coordinate `t` excludes, and for a number `m`
the further numbers that have this property for an immediate successor of `t` with last value at
least `m`. A set that meets the infinite ones among these sets in infinite sets also meets the
named set in an infinite set, if the named set is infinite. The argument is that of
`Hechler.exists_test_sets`; here the test sets are given explicitly.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hechler

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O e : ZFSet.{u}}

theorem open_iff {Neg t j : ZFSet.{u}} : Open N O e Neg t j ↔
    j ∈ ZFSet.omega.{u} ∧ ∀ ξ ∈ O, ∀ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u},
      ZFSet.pair ξ (ZFSet.pair t φ) ∈ e → ZFSet.pair j ξ ∉ Neg := Iff.rfl

/-- The number `j` is not excluded at an immediate successor of `t` with last value at least `m`,
but it is excluded at `t`. -/
@[expose] def GapFrom (N : Set ZFSet.{u}) [TransitiveModel N] (O e Neg t m j : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ Open N O e Neg (snoc t k) j ∧ ¬ Open N O e Neg t j

/-- A set that meets the infinite test sets in infinite sets contains arbitrarily large numbers
that a given condition does not exclude. -/
theorem exists_mem_of_meets (h : IsCopy N R O e) (hO : O ∈ N) (he : e ∈ N) {Neg Pos : ZFSet.{u}}
    (hn : Neg ∈ N)
    (hnm : ∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg)
    (hpm : ∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos)
    (hnp : ∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) (hRO : R ⊆ ZFSet.prod O O)
    {ξ₀ : ZFSet.{u}} (hex : ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos)
    {a : ZFSet.{u}} (haV : ∀ t ∈ natSeqs.{u}, Often (Open N O e Neg t) →
      Often fun j ↦ j ∈ a ∧ Open N O e Neg t j)
    (haW : ∀ t ∈ natSeqs.{u}, ∀ m ∈ ZFSet.omega.{u}, Often (GapFrom N O e Neg t m) →
      Often fun j ↦ j ∈ a ∧ GapFrom N O e Neg t m j)
    {ξ₁ : ZFSet.{u}} (hξ₁ : ZFSet.pair ξ₁ ξ₀ ∈ R) {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) :
    ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ₁ ∉ Neg := by
  by_contra hcon
  push Not at hcon
  have hle {ξ η : ZFSet.{u}} (h : ZFSet.pair ξ η ∈ R) := ZFSet.pair_mem_prod.mp (hRO h)
  obtain ⟨s, hs, φ, hφ, hc₁⟩ := h.total ξ₁ (hle hξ₁).1
  have hsn {t k : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hk : k ∈ ZFSet.omega.{u}) :=
    snoc_mem_finSeqs ht hk
  have hval {ψ t : ZFSet.{u}} (hψ : ψ ∈ funsIn N natSeqs ZFSet.omega.{u}) (ht : t ∈ natSeqs) :
      apply ψ t ∈ ZFSet.omega.{u} :=
    apply_mem_codomain ((mem_funsIn natSeqs_mem omega_mem).mp hψ).2 ht
  -- numbers open at a sequence allowed by `φ` avoid `a` from `m` on
  have hA {t j : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hal : HLe t φ s φ)
      (hj : Open N O e Neg t j) (hja : j ∈ a) (hmj : m ∈ j) : False := by
    obtain ⟨η, hη, hc⟩ := h.surj t ht φ hφ
    have hηξ := (h.le_iff η hη ξ₁ (hle hξ₁).1 t ht s hs φ hφ φ hφ hc hc₁).mpr hal
    exact hj.2 η hη φ hφ hc (hnm _ _ _ (hcon j hja hmj) hηξ)
  have hAo {t : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hal : HLe t φ s φ) :
      ¬ Often (Open N O e Neg t) := fun ho ↦ by
    obtain ⟨j, -, hmj, hja, hj⟩ := haV t ht ho m hm
    exact hA ht hal hj hja hmj
  -- a number open at infinitely many immediate successors is open
  have hB {t j : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hj : j ∈ ZFSet.omega.{u})
      (ho : ¬ Open N O e Neg t j) :
      ∃ b ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, b ⊆ k → ¬ Open N O e Neg (snoc t k) j := by
    have : ∃ ξ ∈ O, ∃ ψ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u},
        ZFSet.pair ξ (ZFSet.pair t ψ) ∈ e ∧ ZFSet.pair j ξ ∈ Neg := by
      by_contra hno
      push Not at hno
      exact ho ⟨hj, hno⟩
    obtain ⟨ξ, hξ, ψ, hψ, hc, hjξ⟩ := this
    refine ⟨_, hval hψ ht, fun k hk hψk ho' ↦ ?_⟩
    obtain ⟨η, hη, hc'⟩ := h.surj _ (hsn ht hk) ψ hψ
    exact ho'.2 η hη ψ hψ hc' (hnm _ _ _ hjξ ((h.le_iff η hη ξ hξ _ (hsn ht hk) t ht ψ hψ ψ hψ
      hc' hc).mpr (.step ht hk hψk)))
  have hG {t : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hal : HLe t φ s φ) :
      ∃ b ∈ ZFSet.omega.{u}, Good N O e Neg t b := by
    have hfin : ¬ Often (GapFrom N O e Neg t (apply φ t)) := fun ho ↦ by
      obtain ⟨j, hj, hmj, hja, k, hk, hkφ, h1, h2⟩ := haW t ht _ (hval hφ ht) ho m hm
      exact hA (hsn ht hk) ((HLe.step ht hk hkφ).trans hal (hsn ht hk) ht) h1 hja hmj
    obtain ⟨c, hc, hcb⟩ := not_often hfin
    obtain ⟨b, hb, hbb⟩ := uniform (P := fun j b ↦ ¬ Open N O e Neg t j →
      ∀ k ∈ ZFSet.omega.{u}, b ⊆ k → ¬ Open N O e Neg (snoc t k) j)
      (fun _ _ _ hbc h h1 k hk h2 ↦ h h1 k hk (hbc.trans h2)) hc fun j hj ↦ by
        by_cases ho : Open N O e Neg t j
        · exact ⟨∅, ZFSet.omega_zero, fun h ↦ (h ho).elim⟩
        · obtain ⟨b, hb, h⟩ := hB ht (isOrdinal_omega.isTransitive _ hc hj) ho
          exact ⟨b, hb, fun _ ↦ h⟩
    refine ⟨_, union_mem_omega (hval hφ ht) hb, fun k hk hbk j hj ↦ ?_⟩
    exact hbb j (hcb j hj.1.1 ⟨k, hk, fun _ h ↦ hbk (ZFSet.mem_union.mpr (.inl h)), hj.1, hj.2⟩)
      hj.2 k hk (fun _ h ↦ hbk (ZFSet.mem_union.mpr (.inr h))) hj.1
  obtain ⟨ψ, hψ, hψg⟩ := exists_bound hO he hn hφ
  have hal' {t : ZFSet.{u}} (hal : HLe t ψ s ψ) : HLe t φ s φ :=
    ⟨hal.1, fun _ _ _ h ↦ h, fun u hu k hk h1 h2 ↦ (hψg u hu).1.trans (hal.2.2 u hu k hk h1 h2)⟩
  have hD {t : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) :
      HLe t ψ s ψ → ∀ j, Open N O e Neg t j → Open N O e Neg s j := by
    generalize hd : dom t = d
    induction d using ZFSet.inductionOn generalizing t with
    | h d ih =>
      intro hal j hj
      rcases eq_empty_or_snoc ht with rfl | ⟨r, hr, k, hk, rfl⟩
      · rwa [(ZFSet.eq_empty s).mpr fun x hx ↦ ZFSet.notMem_empty x (hal.1 hx)]
      · rcases (subset_snoc_iff hs hr hk).mp hal.1 with rfl | hsr
        · exact hj
        · have hal₂ : HLe r ψ s ψ := ⟨hsr, fun _ _ _ h ↦ h, fun u hu k' hk' h1 h2 ↦
            hal.2.2 u hu k' hk' h1 (h2.trans (subset_snoc r k))⟩
          refine ih (dom r) (hd ▸ dom_snoc hr hk ▸ ZFSet.mem_insert _ _) hr rfl hal₂ j ?_
          by_contra hjr
          exact (hψg r hr).2 (hG hr (hal' hal₂)) k hk
            (hal.2.2 r hr k hk hsr fun _ h ↦ h) j ⟨hj, hjr⟩
  obtain ⟨c, hc, hcb⟩ := not_often (hAo hs .refl)
  obtain ⟨ζ, hζ, hcζ⟩ := h.surj s hs ψ hψ
  have hζ₁ : ZFSet.pair ζ ξ₁ ∈ R := (h.le_iff ζ hζ ξ₁ (hle hξ₁).1 s hs s hs ψ hψ φ hφ hcζ hc₁).mpr
    (.of_values fun u hu ↦ (hψg u hu).1)
  obtain ⟨η, hηζ, j, hj, hcj, hjη⟩ := hex ζ
    (h.trans hζ (hle hξ₁).1 (hle hξ₁).2 hζ₁ hξ₁) c hc
  have hη := (hle hηζ).1
  obtain ⟨t, ht, χ, hχ, hcη⟩ := h.total η hη
  have h1 := (h.le_iff η hη ζ hζ t ht s hs χ hχ ψ hψ hcη hcζ).mp hηζ
  refine ZFSet.mem_asymm hcj (hcb j hj (hD ht ⟨h1.1, fun _ _ _ h ↦ h, h1.2.2⟩ j
    ⟨hj, fun η' hη' χ' hχ' hc' hjn ↦ ?_⟩))
  obtain ⟨θ, hθ, hu⟩ := exists_upper hχ hχ'
  obtain ⟨ν, hν, hcν⟩ := h.surj t ht θ hθ
  exact hnp j ν (hnm _ _ _ hjn ((h.le_iff ν hν η' hη' t ht t ht θ hθ χ' hχ' hcν hc').mpr
    (.of_values fun u hu' ↦ (hu u hu').2))) (hpm _ _ _ hjη ((h.le_iff ν hν η hη t ht t ht θ hθ χ hχ
      hcν hcη).mpr (.of_values fun u hu' ↦ (hu u hu').1)))

end Hechler

end TopologyByExample.Forcing
