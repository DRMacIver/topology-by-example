/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Intersection
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Martin
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Weiss

/-!
# Separability of perfectly normal compact spaces under Martin's axiom

We use the compact L-space exclusion argument of Juhász and Szentmiklóssy.
Given the descending family obtained from nonseparability, its intersection
is open. Remove all opens meeting some member only inside this intersection.
A countable subfamily suffices, so on the remaining nonempty closed set every
member is dense, while their intersection is empty. This contradicts Martin's
axiom. The argument works directly without a Hausdorff hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {X T A : ZFSet.{0}}

/-- Under MA(ℵ₁), a family of at most ℵ₁ opens in a perfectly normal compact space
with strict lower bounds in the family for countable subfamilies cannot have open intersection. -/
theorem no_open_intersection (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T)
    (hk : CompactIn M X T false) (hma : MartinAxiomAleph1In M)
    (ha : A ∈ M) (hao : A ⊆ T) (hi : HasInjectionIn M A (aleph1In M))
    (hd : DescendingIn M A) {W : ZFSet.{0}} (hw : W ∈ T)
    (he : ∀ p ∈ X, p ∈ W ↔ ∀ U ∈ A, p ∈ U) : False := by
  let R (Y V : ZFSet.{0}) : Prop := ∀ p ∈ Y, p ∈ V → p ∈ W
  have hr : Definable2 M R := DefinablePred.ball trans 0
    ((DefinablePred.mem nonempty 0 2).imp (DefinablePred.mem_const (trans ht hw) 0))
  let S := ZFSet.sep (fun Y ↦ ∃ V ∈ A, R Y V) T
  have hs : S ∈ M := by
    apply sep_mem_of_definable _ ht
    exact DefinablePred.bex_const trans ha (DefinablePred.reindex hr (fun | 0 => 1 | _ => 0))
  have hso : S ⊆ T := ZFSet.sep_subset
  obtain ⟨B, hm, hbs, hc, hcover⟩ := compact_subfamily hx ht hb hk hs hso
  obtain ⟨C, hcm, hca, hcc, hhit, _⟩ :=
    selectCountable hm ha hc hr (fun _ hy ↦ (ZFSet.mem_sep.mp (hbs hy)).2)
  obtain ⟨V, hv, hlow⟩ := hd C hcm hca hcc
  have hpiece : ∀ p ∈ ZFSet.sUnion S, p ∈ V → p ∈ W := by
    intro p hp hpv
    obtain ⟨Y, hy, hpy⟩ := ZFSet.mem_sUnion.mp (hcover hp)
    obtain ⟨Z, hz, hr'⟩ := hhit Y hy
    exact hr' p hpy ((hlow Z hz).1 hpv)
  have hne : ∃ p ∈ X, p ∉ ZFSet.sUnion S := by
    have hvM := trans ha hv
    have hsub : ({V} : ZFSet.{0}) ⊆ A := fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸ hv
    obtain ⟨U, hu, hu'⟩ := hd _ (singleton_mem hvM) hsub (isCountableIn_singleton hvM)
    obtain ⟨p, hpv, hpu⟩ := (hu' V (ZFSet.mem_singleton.mpr rfl)).2
    have hpx := hb.1.2.1 V (hao hv) hpv
    exact ⟨p, hpx, fun hp ↦ hpu ((he p hpx).mp (hpiece p hp hpv) U hu)⟩
  have hdense : ∀ U ∈ A, ∀ Y ∈ T, (∃ p ∈ Y, p ∉ ZFSet.sUnion S) →
      ∃ p ∈ Y, p ∉ ZFSet.sUnion S ∧ p ∈ U := by
    rintro U hu Y hy ⟨p, hpy, hps⟩
    have hsub : insert U {V} ⊆ A := by
      intro Z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hu
      · exact (ZFSet.mem_singleton.mp hz) ▸ hv
    have hum := trans ha hu
    have hvm := trans ha hv
    obtain ⟨Z, hz, hZ⟩ := hd _ (insert_mem hum (singleton_mem hvm)) hsub
      (isCountableIn_insert hum (singleton_mem hvm) (isCountableIn_singleton hvm))
    have hzu := (hZ U (ZFSet.mem_insert_iff.mpr (Or.inl rfl))).1
    have hzv := (hZ V (ZFSet.mem_insert_iff.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl)))).1
    by_contra h
    apply hps
    refine ZFSet.mem_sUnion.mpr ⟨Y, ZFSet.mem_sep.mpr ⟨hy, Z, hz, fun q hqy hqz ↦ ?_⟩, hpy⟩
    exact hpiece q (of_not_not fun hq ↦ h ⟨q, hqy, hq, hzu hqz⟩) (hzv hqz)
  obtain ⟨p, hp, hps, hpa⟩ := martin_intersection hx ht hb hk hma (union_open hb.1 hs hso)
    hne ha hao hi hdense
  exact hps (ZFSet.mem_sUnion.mpr ⟨W, ZFSet.mem_sep.mpr ⟨hw, V, hv, fun _ h _ ↦ h⟩,
    (he p hp).mpr hpa⟩)

/-- The model's compact perfectly normal spaces are separable under MA(ℵ₁). -/
theorem separable_of_ma (hma : MartinAxiomAleph1In M) (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (hk : CompactIn M X T false) : SeparableIn M X T := by
  by_contra hn
  obtain ⟨A, ha, hao, hi, hd⟩ := descending_opens hx ht hb.1 hn
  obtain ⟨W, hw, he⟩ := descending_intersection hx ht hb hk ha hao hd
  exact no_open_intersection hx ht hb hk hma ha hao hi hd hw he

/-- The Solovay–Tennenbaum model excludes both types of perfectly normal space. -/
theorem model4_joint :
    ∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4864 ∧ ¬ Satisfies N.carrier sentence4829 := by
  obtain ⟨N, hma, _, hn⟩ := model4_refutes_4864
  refine ⟨N, hn, ?_⟩
  rw [satisfies4829]
  rintro ⟨X, hx, T, ht, hb, hk, hns⟩
  exact hns (separable_of_ma hma hx ht hb hk)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
