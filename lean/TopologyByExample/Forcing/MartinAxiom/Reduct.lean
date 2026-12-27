/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Centred

/-!
# Reducts of posets of an inner model

Let `Q₀` be a poset in an inner model `V`, and let `Q` be a poset in a larger model which consists
of conditions of `Q₀`, such that each condition `r` of `Q₀` has a reduction in `Q`, which is
below each condition of `Q` above `r`. Then conditions of `Q` are compatible in `Q` if and only if
they are compatible in `Q₀`, and if `Q₀` is `σ`-centred in `V` then `Q` is `σ`-centred.

* `IsReduct`: the relation between `Q₀` and `Q`.
* `IsReduct.isSigmaCentredIn`: reducts of `σ`-centred posets are `σ`-centred.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]

/-- The poset `Q` consists of conditions of `Q₀`, and each condition of `Q₀` has a reduction in `Q`.
-/
structure IsReduct (Q₀ : ForcingPoset V) (Q : ForcingPoset N) : Prop where
  subset : Q.P ⊆ Q₀.P
  le : ∀ p q, Q.Le p q → Q₀.Le p q
  reduce : ∀ r ∈ Q₀.P, ∃ r' ∈ Q.P, ∀ p ∈ Q.P, Q₀.Le r p → Q.Le r' p

variable {Q₀ : ForcingPoset V} {Q : ForcingPoset N}

/-- A reduct of a reduct of `Q₀` is a reduct of `Q₀`. -/
theorem IsReduct.trans {K : Set ZFSet.{u}} [TransitiveModel K] {Q' : ForcingPoset K}
    (h' : IsReduct Q Q') (h : IsReduct Q₀ Q) : IsReduct Q₀ Q' where
  subset := fun _ hp ↦ h.subset (h'.subset hp)
  le p q hpq := h.le p q (h'.le p q hpq)
  reduce r hr := by
    obtain ⟨s, hs, hrs⟩ := h.reduce r hr
    obtain ⟨t, ht, hst⟩ := h'.reduce s hs
    exact ⟨t, ht, fun p hp hrp ↦ hst p hp (hrs p (h'.subset hp) hrp)⟩

/-- A finite set of conditions with one colour has a lower bound in a reduct. -/
theorem IsReduct.exists_le (h : IsReduct Q₀ Q)
    {f n : ZFSet.{u}} (hc : ∀ F ∈ finSubsetsIn V Q₀.P, (∀ p ∈ F, ZFSet.pair p n ∈ f) →
      ∃ r ∈ Q₀.P, ∀ p ∈ F, Q₀.Le r p) {S : Set ZFSet.{u}} (hS : S.Finite)
    (hSQ : ∀ p ∈ S, p ∈ Q.P ∧ ZFSet.pair p n ∈ f) : ∃ r ∈ Q.P, ∀ p ∈ S, Q.Le r p := by
  obtain ⟨F, hF, hFf, hm⟩ := exists_isFiniteIn_of_finite hS fun p hp ↦
    TransitiveModel.trans Q₀.P_mem (h.subset (hSQ p hp).1)
  obtain ⟨r, hr, hrS⟩ := hc F ((mem_finSubsetsIn Q₀.P_mem).mpr
    ⟨hF, fun p hp ↦ h.subset (hSQ p ((hm p).mp hp)).1, hFf⟩) fun p hp ↦ (hSQ p ((hm p).mp hp)).2
  obtain ⟨r', hr', h'⟩ := h.reduce r hr
  exact ⟨r', hr', fun p hp ↦ h' p (hSQ p hp).1 (hrS p ((hm p).mpr hp))⟩

/-- Compatibility in a reduct is compatibility in the original poset. -/
theorem IsReduct.compat_iff (h : IsReduct Q₀ Q)
    {p q : ZFSet.{u}} (hp : p ∈ Q.P) (hq : q ∈ Q.P) : Q.Compat p q ↔ Q₀.Compat p q := by
  constructor
  · rintro ⟨r, hr, h1, h2⟩
    exact ⟨r, h.subset hr, h.le _ _ h1, h.le _ _ h2⟩
  · rintro ⟨r, hr, h1, h2⟩
    obtain ⟨r', hr', h'⟩ := h.reduce r hr
    exact ⟨r', hr', h' p hp h1, h' q hq h2⟩

/-- A reduct of a `σ`-centred poset is `σ`-centred. -/
theorem IsReduct.isSigmaCentredIn (hVN : V ⊆ N) (h : IsReduct Q₀ Q)
    (hc : IsSigmaCentredIn V Q₀) : IsSigmaCentredIn N Q := by
  obtain ⟨f, hf, hff, hfc⟩ := isSigmaCentredIn_iff_exists_colouring.mp hc
  have hfN := hVN hf
  refine isSigmaCentredIn_of_stems omega_mem (hasInjectionIn_refl omega_mem)
    (R := fun n p ↦ ZFSet.pair p n ∈ f) (by zfdef) (fun p hp ↦ ?_) fun n hn F hF hFn ↦ ?_
  · obtain ⟨n, hn, -⟩ := hff.2 p (h.subset hp)
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hff.1 hn)).2, hn⟩
  · obtain ⟨-, hFP, hFf⟩ := (mem_finSubsetsIn Q.P_mem).mp hF
    exact h.exists_le (hfc n hn) hFf.finite fun p hp ↦ ⟨hFP hp, hFn p hp⟩

end TopologyByExample.Forcing
