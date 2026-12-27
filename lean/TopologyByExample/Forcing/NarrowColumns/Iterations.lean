/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.NarrowColumns.Projection
import TopologyByExample.Forcing.Cardinals.SmallSubsets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Compatibility traces in finite support iterations

An iteration of ccc orders on `ω₁` has at most `ℵ₁` distinct compatibility
traces on every countable set of conditions. The argument uses only projection
and amalgamation, including for a quotient after an initial stage.

At successors, group the conditions by their last value. At a limit, either
all the tests are bounded, or countably many coordinates in their supports are
cofinal. In the latter case every condition has empty tail at one of these
coordinates and we take a countable union of bounds from earlier stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel LargeMASplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Q P : ForcingPoset N}
  {α β ζ A T : ZFSet.{u}}

/-- Conditions at an earlier stage are read by restriction. Compatibility
reflects for bounded tests and for comparisons between conditions with the same tail. -/
structure Projects (Q P : ForcingPoset N) (β : ZFSet.{u}) : Prop where
  /-- Restriction to the earlier coordinates gives a condition. -/
  res : ∀ p ∈ Q.P, restrict p β ∈ P.P
  /-- Restriction preserves extension. -/
  mono : ∀ r ∈ Q.P, ∀ p ∈ Q.P, Q.Le r p → P.Le (restrict r β) (restrict p β)
  /-- Compatibility with a bounded test can be checked at the earlier stage. -/
  bounded : ∀ a ∈ Q.P, dom a ⊆ β → ∀ q ∈ Q.P,
    P.Compat (restrict a β) (restrict q β) → Q.Compat a q
  /-- Compatibility of restrictions suffices against the same tail. -/
  common : ∀ p ∈ Q.P, ∀ q ∈ Q.P, tail p β = tail q β →
    ∀ r ∈ Q.P, Q.Le r p → P.Compat (restrict r β) (restrict q β) → Q.Compat r q

/-- Projection and smallness data used at each proper initial stage. -/
structure Earlier (Q P : ForcingPoset N) (β : ZFSet.{u}) : Prop extends Projects Q P β where
  /-- The order at the earlier stage is ccc. -/
  ccc : HasCCC N P
  /-- The order at the earlier stage has few traces. -/
  few : FewTraces N P

/-- The finite support requirement for the stage indexed by `α`. -/
@[expose] def FiniteConditions (Q : ForcingPoset N) (α : ZFSet.{u}) : Prop :=
  ∀ p ∈ Q.P, p ⊆ ZFSet.prod α (aleph1In N) ∧ IsFunction p ∧ IsFiniteIn N (dom p)

/-- The support of a condition is contained in its stage. -/
theorem FiniteConditions.dom_subset (hc : FiniteConditions Q α) {p : ZFSet.{u}} (hp : p ∈ Q.P) :
    dom p ⊆ α := fun _ h ↦ by
  obtain ⟨_, hx⟩ := mem_dom.mp h
  exact (ZFSet.pair_mem_prod.mp ((hc p hp).1 hx)).1

private theorem small_common (he : Earlier Q P β) (hβ : β ∈ N) (hA : A ∈ N)
    (hc : IsCountableIn N A) (hT : T ∈ N) (hTQ : T ⊆ Q.P) (ht : DistinctOn Q A T)
    (h : ∀ p ∈ T, ∀ q ∈ T, tail p β = tail q β) : SmallIn N T := by
  refine ht.small_of_projection hA hc hT hTQ he.ccc he.few hβ he.res
    (fun r hr p hp ↦ he.mono r hr p (hTQ hp)) ?_
  intro a _ p hp q hq r hr hra hrp hh
  obtain ⟨s, hs, hsr, hsq⟩ := he.common _ (hTQ hp) _ (hTQ hq) (h p hp q hq) _ hr hrp hh
  exact ⟨s, hs, hsr.trans hra, hsq⟩

private theorem small_bounded (he : Earlier Q P β) (hβ : β ∈ N) (hA : A ∈ N)
    (hAQ : A ⊆ Q.P) (hc : IsCountableIn N A) (hT : T ∈ N) (hTQ : T ⊆ Q.P)
    (ht : DistinctOn Q A T) (h : ∀ a ∈ A, dom a ⊆ β) : SmallIn N T := by
  refine ht.small_of_projection hA hc hT hTQ he.ccc he.few hβ he.res
    (fun r hr p hp ↦ he.mono r hr p (hTQ hp)) ?_
  rintro a ha p _ q hq r hr hra _ ⟨s, hs, hsr, hsq⟩
  exact he.bounded _ (hAQ ha) (h a ha) _ (hTQ hq)
    ⟨s, hs, hsr.trans (he.mono _ hr _ (hAQ ha) hra), hsq⟩

/-- At successors there are only `ℵ₁` possible tails. -/
theorem Earlier.fewTraces_succ (he : Earlier Q P β) (hβ : β ∈ N)
    (hcond : FiniteConditions Q (insert β β)) : FewTraces N Q := by
  refine fewTraces_of_distinct fun A hA _ hc T hT hTQ ht ↦ ?_
  have h1 : aleph1In N ∈ N := aleph1In_mem
  let R (ξ p : ZFSet.{u}) := (ξ = aleph1In N ∧ β ∉ dom p) ∨ ZFSet.pair β ξ ∈ p
  refine smallIn_of_cover (R := R) hT (insert_mem h1 h1)
    (card_insert_self_inj h1 omega_subset_aleph1In) (by unfold R; zfdef) ?_ ?_
  · intro p hp
    by_cases h : β ∈ dom p
    · obtain ⟨ξ, hξ⟩ := mem_dom.mp h
      exact ⟨ξ, ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mp
        ((hcond _ (hTQ hp)).1 hξ)).2, .inr hξ⟩
    · exact ⟨_, ZFSet.mem_insert _ _, .inl ⟨rfl, h⟩⟩
  · intro ξ _ U hU hUT hR
    have hUQ : U ⊆ Q.P := fun _ hp ↦ hTQ (hUT hp)
    refine small_common he hβ hA hc hU hUQ
      (fun p hp q hq ↦ ht p (hUT hp) q (hUT hq)) ?_
    have step {p q} (hp : p ∈ U) (hq : q ∈ U) : tail p β ⊆ tail q β := by
      intro z hz
      obtain ⟨γ, hγ, η, -, rfl⟩ := ZFSet.mem_prod.mp
        ((hcond p (hUQ hp)).1 (ZFSet.mem_sdiff.mp hz).1)
      obtain ⟨hγp, hγ'⟩ := pair_mem_tail.mp hz
      obtain rfl := (ZFSet.mem_insert_iff.mp hγ).resolve_right hγ'
      have hξp := (hR p hp).resolve_left fun h ↦ h.2 (mem_dom.mpr ⟨η, hγp⟩)
      have hx := (ZFSet.pair_mem_prod.mp ((hcond p (hUQ hp)).1 hξp)).2
      have hξq := (hR q hq).resolve_left fun h ↦ ZFSet.mem_irrefl _ (h.1 ▸ hx)
      obtain rfl := (hcond p (hUQ hp)).2.1.2 _ _ _ hγp hξp
      exact pair_mem_tail.mpr ⟨hξq, hγ'⟩
    exact fun p hp q hq ↦ ZFSet.ext fun _ ↦ ⟨fun h ↦ step hp hq h, fun h ↦ step hq hp h⟩

private theorem empty_tail (hcond : FiniteConditions Q α) {p} (hp : p ∈ Q.P)
    (h : dom p ⊆ β) : tail p β = ∅ := by
  refine tail_eq_empty fun z hz ↦ ?_
  obtain ⟨γ, -, ξ, -, rfl⟩ := ZFSet.mem_prod.mp ((hcond _ hp).1 hz)
  exact pair_mem_restrict.mpr ⟨hz, h (mem_dom.mpr ⟨ξ, hz⟩)⟩

private theorem sub_of_notMem (hα : ZFSet.IsOrdinal α) {γ : ZFSet.{u}} (hβ : β ∈ α)
    (hγ : γ ∈ α) (h : γ ∉ β) : β ⊆ γ := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (hα.mem hγ) (hα.mem hβ) with hg | rfl | hb
  · exact (h hg).elim
  · exact fun _ hx ↦ hx
  · exact (hα.mem hγ).isTransitive _ hb

/-- At a limit either the tests are bounded or their supports provide a countable
cofinal family. -/
theorem fewTraces_limit (hα : α ∈ N) (ho : ZFSet.IsOrdinal α)
    (hl : ∀ β ∈ α, insert β β ∈ α) (hζ : ζ ∈ α) (hcond : FiniteConditions Q α)
    (he : ∀ β ∈ α, ζ ⊆ β → ∃ P, Earlier Q P β) : FewTraces N Q := by
  refine fewTraces_of_distinct fun A hA hAQ hc T hT hTQ ht ↦ ?_
  have hζN := trans hα hζ
  let R (a p : ZFSet.{u}) := ∃ γ ∈ dom a, ζ ⊆ γ ∧ dom p ⊆ γ
  by_cases hall : ∀ p ∈ T, ∃ a ∈ A, R a p
  · refine smallIn_of_cover hT hA (smallIn_of_isCountableIn hA hc)
      (by unfold R; zfdef) hall fun a ha U hU hUT hR ↦ ?_
    have hd := dom_mem (trans hA ha)
    refine smallIn_of_cover (R := fun γ p ↦ ζ ⊆ γ ∧ dom p ⊆ γ)
      hU hd (smallIn_of_isCountableIn hd (isCountableIn_of_isFiniteIn hd
        (hcond _ (hAQ ha)).2.2)) (by zfdef) hR fun γ hγ V hV hVU hVγ ↦ ?_
    rcases ZFSet.eq_empty_or_nonempty V with rfl | ⟨p, hp⟩
    · exact hasInjectionIn_of_subset hV (ZFSet.empty_subset _)
    have hγα := hcond.dom_subset (hAQ ha) hγ
    obtain ⟨P, hP⟩ := he γ hγα (hVγ p hp).1
    have hVT : V ⊆ T := fun _ hx ↦ hUT (hVU hx)
    have hVQ : V ⊆ Q.P := fun _ hx ↦ hTQ (hVT hx)
    exact small_common hP (trans hα hγα) hA hc hV hVQ
      (fun p hp q hq ↦ ht p (hVT hp) q (hVT hq)) fun p hp q hq ↦
        (empty_tail hcond (hVQ hp) (hVγ p hp).2).trans
          (empty_tail hcond (hVQ hq) (hVγ q hq).2).symm
  · push Not at hall
    obtain ⟨p, hp, hno⟩ := hall
    have hs : insert ζ (dom p) ⊆ α := fun _ hx ↦
      (ZFSet.mem_insert_iff.mp hx).elim (fun e ↦ e ▸ hζ) fun hd ↦ hcond.dom_subset (hTQ hp) hd
    obtain ⟨β, hβ, hb⟩ := exists_bound_finite_subset_limit ho
      (fun h ↦ ZFSet.notMem_empty ζ (h ▸ hζ)) hl hs
      (isFiniteIn_insert hζN (dom_mem (trans hT hp)) (hcond _ (hTQ hp)).2.2)
    have hζβ := (ho.mem hβ).isTransitive _ (hb (ZFSet.mem_insert _ _))
    obtain ⟨P, hP⟩ := he β hβ hζβ
    refine small_bounded hP (trans hα hβ) hA hAQ hc hT hTQ ht fun a ha γ hγ ↦ ?_
    by_contra hn
    have hβγ := sub_of_notMem ho hβ (hcond.dom_subset (hAQ ha) hγ) hn
    exact hno a ha ⟨γ, hγ, fun _ h ↦ hβγ (hζβ h),
      fun _ h ↦ hβγ (hb (ZFSet.mem_insert_of_mem _ h))⟩

/-- The trace bound holds at every stage of a finite support iteration,
including in quotients where the first stage is a directed order. -/
theorem fewTraces_iteration (R : ZFSet.{u} → ForcingPoset N → Prop)
    (hbase : ∀ Q, R ζ Q → ∀ a ∈ Q.P, ∀ b ∈ Q.P, Q.Compat a b)
    (hstage : ∀ α Q, R α Q → α ∈ N ∧ ZFSet.IsOrdinal α ∧ (ζ = α ∨ ζ ∈ α) ∧
      HasCCC N Q ∧ FiniteConditions Q α)
    (hproj : ∀ α Q, R α Q → ∀ β ∈ α, ζ ⊆ β → ∃ P, R β P ∧ Projects Q P β)
    (hs : R α Q) : FewTraces N Q := by
  induction α using ZFSet.inductionOn generalizing Q with
  | h α ih =>
  obtain ⟨hm, ho, hζ, -, hc⟩ := hstage _ _ hs
  rcases hζ with rfl | hζ
  · have h := singleton_mem Q.one_mem
    refine fun A _ hA _ ↦ ⟨_, h, fun _ hp ↦ ZFSet.mem_singleton.mp hp ▸ Q.one_mem_P,
      smallIn_of_isCountableIn h (isCountableIn_singleton Q.one_mem),
      fun p hp ↦ ⟨Q.one, ZFSet.mem_singleton.mpr rfl, fun a ha ↦ ?_⟩⟩
    exact iff_of_true (hbase _ hs _ (hA ha) _ hp) (hbase _ hs _ (hA ha) _ Q.one_mem_P)
  have he (β) (hβ : β ∈ α) (hζβ : ζ ⊆ β) : ∃ P, Earlier Q P β := by
    obtain ⟨P, hP, hp⟩ := hproj _ _ hs _ hβ hζβ
    exact ⟨P, hp, (hstage _ _ hP).2.2.2.1, ih _ hβ hP⟩
  by_cases hl : ∀ β ∈ α, insert β β ∈ α
  · exact fewTraces_limit hm ho hl hζ hc he
  · push Not at hl
    obtain ⟨β, hβ, hβ'⟩ := hl
    have heq : α = insert β β := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_insert_self (ho.mem hβ)) ho
        with h | h | h
      · exact (hβ' h).elim
      · exact h.symm
      · rcases ZFSet.mem_insert_iff.mp h with rfl | h
        · exact (ZFSet.mem_irrefl _ hβ).elim
        · exact (ZFSet.mem_irrefl _ (ho.isTransitive _ hβ h)).elim
    have hζβ : ζ ⊆ β := by
      rw [heq] at hζ
      rcases ZFSet.mem_insert_iff.mp hζ with rfl | h
      · exact fun _ hx ↦ hx
      · exact (ho.mem hβ).isTransitive _ h
    obtain ⟨P, hP⟩ := he _ hβ hζβ
    exact hP.fewTraces_succ (trans hm hβ) (heq ▸ hc)

end TopologyByExample.Forcing.SplittingColumns
