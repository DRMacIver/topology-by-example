/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Cardinals.Injection
import TopologyByExample.Forcing.Definability.Choice

/-!
# σ-centred posets inside a model

A set of conditions is centred if each of its finite subsets has a lower bound, and a poset is
σ-centred if countably many centred sets cover it.

* `isSigmaCentredIn_of_stems`: a poset is σ-centred if each condition has a stem from a countable
  set, and finitely many conditions with a common stem have a lower bound.
* `isSigmaCentredIn_iff_exists_colouring`: a poset is σ-centred if and only if it has a map to `ω`
  whose fibres are centred.
* `isSigmaCentredIn_implies_hasCCC`: a σ-centred poset has the countable chain condition.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A subset `C ⊆ poset.P` is centred in `M` if every finite subset `F ⊆ C` in `M` has a common
lower bound in `poset.P`. -/
def IsCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (C : ZFSet.{u}) : Prop :=
  C ⊆ poset.P ∧ ∀ F ∈ M, F ⊆ C → IsFiniteIn M F →
    ∃ q ∈ poset.P, ∀ p ∈ F, poset.Le q p

/-- A forcing poset `poset` is `σ`-centred in `M` if `poset.P` is covered by a countable family
`𝒞 ∈ M` of centred subsets of `poset.P`. -/
def IsSigmaCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∃ 𝒞 ∈ M, IsCountableIn M 𝒞 ∧ (∀ C ∈ 𝒞, IsCentredIn M poset C) ∧
    ∀ p ∈ poset.P, ∃ C ∈ 𝒞, p ∈ C

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M}

/-- A poset is `σ`-centred if each condition has a stem in a countable set `C` and finitely many
conditions with a common stem have a lower bound. -/
theorem isSigmaCentredIn_of_stems {C : ZFSet.{u}} (hC : C ∈ M) (hCc : IsCountableIn M C)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R) (hcov : ∀ p ∈ Q.P, ∃ s ∈ C, R s p)
    (h : ∀ s ∈ C, ∀ F ∈ finSubsetsIn M Q.P, (∀ p ∈ F, R s p) → ∃ q ∈ Q.P, ∀ p ∈ F, Q.Le q p) :
    IsSigmaCentredIn M Q := by
  have hP := Q.P_mem
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hC (powersetIn_mem hP)
    (P := fun s X ↦ X ⊆ Q.P ∧ ∀ p ∈ Q.P, p ∈ X ↔ R s p) (by zfdef [hR]) fun s hs ↦
      have hs := trans hC hs
      ⟨ZFSet.sep (R s) Q.P, (mem_powersetIn hP).mpr ⟨sep_mem_of_definable (by zfdef [hR]) hP,
        ZFSet.sep_subset⟩, ZFSet.sep_subset, fun p hp ↦ ZFSet.mem_sep.trans (and_iff_right hp)⟩
  have hval {X : ZFSet.{u}} (hX : X ∈ ran F) : ∃ s ∈ C, X ⊆ Q.P ∧ ∀ p ∈ Q.P, p ∈ X ↔ R s p := by
    obtain ⟨s, hs⟩ := mem_ran.mp hX
    have hsC := (ZFSet.pair_mem_prod.mp (hFf.1 hs)).1
    exact ⟨s, hsC, apply_eq_of_mem (isFunction_of_isFunc hFf) hs ▸ hFR s hsC⟩
  refine ⟨ran F, ran_mem hF, isCountableIn_of_hasInjectionIn (ran_mem hF) hC
    (hasInjectionIn_ran_of_func hC hF hFf) hCc, fun X hX ↦ ?_, fun p hp ↦ ?_⟩
  · obtain ⟨s, hs, hXP, hXR⟩ := hval hX
    exact ⟨hXP, fun A hA hAX hAf ↦ h s hs A ((mem_finSubsetsIn hP).mpr ⟨hA, hAX.trans hXP, hAf⟩)
      fun p hp ↦ (hXR p (hXP (hAX hp))).mp (hAX hp)⟩
  · obtain ⟨s, hs, hsp⟩ := hcov p hp
    exact ⟨_, mem_ran.mpr ⟨s, pair_apply_mem (isFunction_of_isFunc hFf)
      ((dom_eq_of_isFunc hFf).symm ▸ hs)⟩, ((hFR s hs).2 p hp).mpr hsp⟩

/-- A poset is `σ`-centred if each condition has a stem in a countable set `C` and two conditions
with a common stem have a common extension with the same stem. -/
theorem isSigmaCentredIn_of_directed_stems {C : ZFSet.{u}} (hC : C ∈ M) (hCc : IsCountableIn M C)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R) (hcov : ∀ p ∈ Q.P, ∃ s ∈ C, R s p)
    (h : ∀ s ∈ C, ∀ p ∈ Q.P, ∀ q ∈ Q.P, R s p → R s q →
      ∃ r ∈ Q.P, R s r ∧ Q.Le r p ∧ Q.Le r q) : IsSigmaCentredIn M Q := by
  refine isSigmaCentredIn_of_stems hC hCc hR hcov fun s hs F hF hFR ↦ ?_
  obtain ⟨-, hFP, hFf⟩ := (mem_finSubsetsIn Q.P_mem).mp hF
  rcases F.eq_empty_or_nonempty with rfl | ⟨p₀, hp₀⟩
  · exact ⟨Q.one, Q.one_mem_P, fun p hp ↦ (ZFSet.notMem_empty _ hp).elim⟩
  suffices ∃ r ∈ Q.P, R s r ∧ ∀ p ∈ {x | x ∈ F}, Q.Le r p from
    this.imp fun _ hr ↦ ⟨hr.1, hr.2.2⟩
  refine hFf.finite.induction_on_subset _ ⟨p₀, hFP hp₀, hFR p₀ hp₀, by simp⟩ ?_
  rintro p S hp - - ⟨r, hr, hsr, hrS⟩
  obtain ⟨q, hq, hsq, hqp, hqr⟩ := h s hs p (hFP hp) r hr (hFR p hp) hsr
  exact ⟨q, hq, hsq, Set.forall_mem_insert.mpr ⟨hqp, fun x hx ↦ Q.le_trans hqr (hrS x hx)⟩⟩

/-- A poset is `σ`-centred if and only if it has a map to `ω` whose fibres are centred. -/
theorem isSigmaCentredIn_iff_exists_colouring : IsSigmaCentredIn M Q ↔
    ∃ f ∈ M, ZFSet.IsFunc Q.P ZFSet.omega f ∧ ∀ n ∈ ZFSet.omega, ∀ F ∈ finSubsetsIn M Q.P,
      (∀ p ∈ F, ZFSet.pair p n ∈ f) → ∃ r ∈ Q.P, ∀ p ∈ F, Q.Le r p := by
  have hP := Q.P_mem
  constructor
  · rintro ⟨𝒞, h𝒞, ⟨e, he, hei⟩, hcen, hcov⟩
    obtain ⟨f, hf, hff, hfR⟩ := exists_selector_of_definable hP omega_mem
      (P := fun p n ↦ ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ p ∈ C) (by zfdef) fun p hp ↦ by
        obtain ⟨C, hC, hpC⟩ := hcov p hp
        obtain ⟨n, hn, -⟩ := hei.1.2 C hC
        exact ⟨n, (ZFSet.pair_mem_prod.mp (hei.1.1 hn)).2, C, hC, hn, hpC⟩
    refine ⟨f, hf, hff, fun n hn F hF hFn ↦ ?_⟩
    obtain ⟨hFM, hFP, hFf⟩ := (mem_finSubsetsIn hP).mp hF
    have hC (p) (hp : p ∈ F) : ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ p ∈ C :=
      apply_eq_of_mem (isFunction_of_isFunc hff) (hFn p hp) ▸ hfR p (hFP hp)
    rcases F.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
    · exact ⟨Q.one, Q.one_mem_P, fun p hp ↦ (ZFSet.notMem_empty _ hp).elim⟩
    · obtain ⟨C, hC𝒞, hCn, -⟩ := hC p hp
      refine (hcen C hC𝒞).2 F hFM (fun q hq ↦ ?_) hFf
      obtain ⟨C', hC', hCn', hq⟩ := hC q hq
      exact hei.2 C hC𝒞 C' hC' n hn hCn hCn' ▸ hq
  · rintro ⟨f, hf, hff, h⟩
    exact isSigmaCentredIn_of_stems omega_mem (hasInjectionIn_refl omega_mem)
      (R := fun n p ↦ ZFSet.pair p n ∈ f) (by zfdef) (fun p hp ↦ ⟨_, apply_mem_codomain hff hp,
        pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hp)⟩) h

/-- Any countable forcing poset in `M` is `σ`-centred in `M` (partition into singletons). -/
theorem isSigmaCentredIn_of_isCountableIn (poset : ForcingPoset M)
    (hCnt : IsCountableIn M poset.P) : IsSigmaCentredIn M poset :=
  isSigmaCentredIn_of_stems poset.P_mem hCnt (R := fun s p ↦ p = s) (by zfdef)
    (fun p hp ↦ ⟨p, hp, rfl⟩) fun s hs _ _ h ↦ ⟨s, hs, fun p hp ↦ h p hp ▸ poset.le_refl s hs⟩

/-- Every `σ`-centred forcing poset has the countable chain condition in `M`. -/
theorem isSigmaCentredIn_implies_hasCCC (poset : ForcingPoset M)
    (hSC : IsSigmaCentredIn M poset) : HasCCC M poset := by
  obtain ⟨𝒞, h𝒞, h𝒞c, hcen, hcov⟩ := hSC
  intro A hA hAa
  refine isCountableIn_of_hasInjectionIn hA h𝒞 (hasInjectionIn_of_selector hA h𝒞
    (P := fun p C ↦ p ∈ C) (by zfdef) (fun p hp ↦ hcov p (hAa.1 hp)) fun p hp q hq C hC hpC hqC ↦
      by_contra fun hne ↦ ?_) h𝒞c
  have hpq := upair_mem (trans hA hp) (trans hA hq)
  obtain ⟨r, hr, h⟩ := (hcen C hC).2 {p, q} hpq
    (fun x hx ↦ (ZFSet.mem_pair.mp hx).elim (· ▸ hpC) (· ▸ hqC))
    (isFiniteIn_of_finite hpq ((Set.toFinite {p, q}).subset fun x hx ↦ ZFSet.mem_pair.mp hx))
  exact hAa.2 p hp q hq hne ⟨r, hr, h p (ZFSet.mem_pair.mpr (.inl rfl)),
    h q (ZFSet.mem_pair.mpr (.inr rfl))⟩

end TopologyByExample.Forcing
