/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.State

/-!
# Deciding a subset of `ℕ` in all point filters at once

This is Simon's Lemma 1.5, proved through a least fixed point. The sequences at which the set
`M` must be refused form the least set `R` containing those where `M` is incompatible with the
point filter, and containing every `φ` whose index filter is incompatible with the children
outside `R`. Putting the complement of `M` at the members of `R` and `M` elsewhere costs only
countably many columns.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

theorem indep_mono_filter {F G : Filter ℕ} {K : Set Index} (h : Independent mat F K)
    (hFG : F ≤ G) : Independent mat G K :=
  fun p hp ↦ (h p hp).mono (inf_le_inf_right _ hFG)

theorem exists_mem_inter_of_mem_inf {f : Filter ℕ} {L U : Set ℕ} (hU : U ∈ f ⊓ 𝓟 L) :
    ∃ F ∈ f, F ∩ L ⊆ U :=
  ⟨{x | x ∈ L → x ∈ U}, mem_inf_principal.mp hU, fun _ hx ↦ hx.1 hx.2⟩

/-- A subset of `ℕ` can be decided in every point filter, at a countable cost in columns. -/
theorem Inv.decide {s : State} {I K : Set Index} (h : Inv s I K) (M : Set ℕ) :
    ∃ t ≤ s, ∃ DI DK : Set Index, DI.Countable ∧ DK.Countable ∧ Inv t (I \ DI) (K \ DK) ∧
      ∀ φ, M ∈ t.1 φ ∨ Mᶜ ∈ t.1 φ := by
  classical
  let Ref0 : Set (List ℕ) := {φ | ¬ Independent mat (s.1 φ ⊓ 𝓟 M) I}
  let T : Set (List ℕ) →o Set (List ℕ) :=
    ⟨fun R ↦ Ref0 ∪ {φ | ¬ Independent mat (s.2 φ ⊓ 𝓟 {j | φ ++ [j] ∉ R}) K}, by
      intro R R' hRR' φ hφ
      rcases hφ with hφ | hφ
      · exact Or.inl hφ
      · refine Or.inr fun hind ↦ hφ (indep_mono_filter hind ?_)
        exact inf_le_inf_left _ (principal_mono.mpr fun j hj hjR ↦ hj (hRR' hjR))⟩
  let Ref := OrderHom.lfp T
  have hfix : T Ref = Ref := OrderHom.map_lfp T
  have hRef0 : Ref0 ⊆ Ref := fun φ hφ ↦ hfix ▸ Or.inl hφ
  -- the columns spent on the members of `Ref0`
  have hrej (φ : List ℕ) (hφ : φ ∈ Ref0) := (h.indepF φ).reject M hφ
  let dI (φ : List ℕ) : Finset Index := if hφ : φ ∈ Ref0 then (hrej φ hφ).choose_spec.choose else ∅
  let DI : Set Index := ⋃ φ, (dI φ : Set Index)
  have hDI : DI.Countable := countable_iUnion fun φ ↦ (dI φ).countable_toSet
  let Gd : Set (List ℕ) := {φ | Independent mat (s.1 φ ⊓ 𝓟 Mᶜ) (I \ DI)}
  have hRef0Gd : Ref0 ⊆ Gd := by
    intro φ hφ
    obtain ⟨hGF, -, hG, hMG⟩ := (hrej φ hφ).choose_spec.choose_spec
    set G := (hrej φ hφ).choose
    refine indep_mono_filter (hG.restrict ?_) (le_inf hGF (le_principal_iff.mpr hMG))
    intro x hx
    refine ⟨hx.1, fun hxd ↦ hx.2 (mem_iUnion.mpr ⟨φ, ?_⟩)⟩
    simpa [dI, hφ] using hxd
  -- the columns spent on the index filters
  let W : Set (List ℕ) :=
    {φ | ¬ Independent mat (s.2 φ ⊓ 𝓟 {j | φ ++ [j] ∉ Ref ∩ Gd}) K}
  have hrejW (φ : List ℕ) (hφ : φ ∈ W) := (h.indepG φ).reject _ hφ
  let dK (φ : List ℕ) : Finset Index := if hφ : φ ∈ W then (hrejW φ hφ).choose_spec.choose else ∅
  let DK : Set Index := ⋃ φ, (dK φ : Set Index)
  have hDK : DK.Countable := countable_iUnion fun φ ↦ (dK φ).countable_toSet
  have hW (φ : List ℕ) (hφ : φ ∈ W) :
      Independent mat (s.2 φ ⊓ 𝓟 {j | φ ++ [j] ∈ Ref ∩ Gd}) (K \ DK) := by
    obtain ⟨hGF, -, hG, hMG⟩ := (hrejW φ hφ).choose_spec.choose_spec
    set G := (hrejW φ hφ).choose
    refine indep_mono_filter (hG.restrict ?_) (le_inf hGF (le_principal_iff.mpr ?_))
    · intro x hx
      refine ⟨hx.1, fun hxd ↦ hx.2 (mem_iUnion.mpr ⟨φ, ?_⟩)⟩
      simpa [dK, hφ] using hxd
    · convert hMG using 1
      ext j
      simp
  -- every refused sequence accepts the complement
  have hRefGd : Ref ⊆ Gd := by
    have hle : T (Ref ∩ Gd) ≤ Ref ∩ Gd := by
      intro φ hφ
      refine ⟨hfix ▸ T.mono inter_subset_left hφ, ?_⟩
      rcases hφ with hφ | hφ
      · exact hRef0Gd hφ
      · intro q hq
        rw [inf_principal_neBot_iff]
        intro U hU
        obtain ⟨F, hF, hFU⟩ := exists_mem_inter_of_mem_inf hU
        have hne := (hW φ hφ).neBot
        rw [inf_principal_neBot_iff] at hne
        obtain ⟨j, hjF, -, hjG⟩ := hne _ (h.lim φ F hF)
        have hq' := hjG q hq
        rw [inf_principal_neBot_iff] at hq'
        obtain ⟨z, hz, hzq⟩ := hq' (F ∩ Mᶜ) (inter_mem_inf hjF (mem_principal_self _))
        exact ⟨z, hFU hz, hzq⟩
    exact fun φ hφ ↦ (OrderHom.lfp_le T hle hφ).2
  have hRG : Ref ∩ Gd = Ref := inter_eq_left.mpr hRefGd
  -- the new state
  let L (φ : List ℕ) : Set ℕ := if φ ∈ Ref then Mᶜ else M
  let J (φ : List ℕ) : Set ℕ := {j | φ ++ [j] ∈ Ref ↔ φ ∈ Ref}
  refine ⟨(fun φ ↦ s.1 φ ⊓ 𝓟 (L φ), fun φ ↦ s.2 φ ⊓ 𝓟 (J φ)),
    State.le_iff.mpr ⟨fun φ ↦ inf_le_left, fun φ ↦ inf_le_left⟩, DI, DK, hDI, hDK,
    ⟨?_, ?_, ?_⟩, ?_⟩
  · intro φ F' hF'
    obtain ⟨F, hF, hFF'⟩ := exists_mem_inter_of_mem_inf hF'
    refine mem_of_superset (inter_mem_inf (h.lim φ F hF) (mem_principal_self (J φ))) ?_
    rintro j ⟨hjF, hjJ⟩
    have hL : L (φ ++ [j]) = L φ := by simp only [L, show (φ ++ [j] ∈ Ref ↔ φ ∈ Ref) from hjJ]
    change F' ∈ s.1 (φ ++ [j]) ⊓ 𝓟 (L (φ ++ [j]))
    rw [hL]
    exact mem_of_superset (inter_mem_inf hjF (mem_principal_self _)) hFF'
  · intro φ
    by_cases hR : φ ∈ Ref
    · change Independent mat (s.1 φ ⊓ 𝓟 (L φ)) _
      rw [show L φ = Mᶜ by simp [L, hR]]
      exact hRefGd hR
    · have h0 : φ ∉ Ref0 := fun h0 ↦ hR (hRef0 h0)
      change Independent mat (s.1 φ ⊓ 𝓟 (L φ)) _
      rw [show L φ = M by simp [L, hR]]
      exact (not_not.mp h0).restrict sdiff_subset
  · intro φ
    by_cases hR : φ ∈ Ref
    · by_cases h0 : φ ∈ Ref0
      · have h0' := h0
        simp only [Ref0, Independent] at h0'
        push Not at h0'
        obtain ⟨p, hp, hbad⟩ := h0'
        replace hbad : (M ∩ p.realization mat)ᶜ ∈ s.1 φ := by
          rw [← inf_principal_eq_bot, ← inf_principal, ← inf_assoc]
          simpa using hbad
        have hsub : {j | (M ∩ p.realization mat)ᶜ ∈ s.1 (φ ++ [j])} ⊆ J φ := by
          intro j hj
          have : φ ++ [j] ∈ Ref0 := by
            intro hind
            have hb : s.1 (φ ++ [j]) ⊓ 𝓟 M ⊓ 𝓟 (p.realization mat) = ⊥ := by
              rw [inf_assoc, inf_principal, inf_principal_eq_bot]
              exact hj
            exact (hind p hp).ne hb
          exact iff_of_true (hRef0 this) hR
        have hJ : J φ ∈ s.2 φ := mem_of_superset (h.lim φ _ hbad) hsub
        change Independent mat (s.2 φ ⊓ 𝓟 (J φ)) _
        rw [inf_of_le_left (le_principal_iff.mpr hJ)]
        exact (h.indepG φ).restrict sdiff_subset
      · have hφ : φ ∈ T Ref := hfix.symm ▸ hR
        rcases hφ with hφ | hφ
        · exact absurd hφ h0
        · have hφW : φ ∈ W := by simpa [W, hRG] using hφ
          have := hW φ hφW
          rw [hRG] at this
          convert this using 3
          ext j
          simp [J, hR]
    · have hφ : φ ∉ T Ref := hfix.symm ▸ hR
      have hφ2 : Independent mat (s.2 φ ⊓ 𝓟 {j | φ ++ [j] ∉ Ref}) K := by
        by_contra hc
        exact hφ (Or.inr hc)
      convert hφ2.restrict sdiff_subset using 3
      ext j
      simp [J, hR]
  · intro φ
    by_cases hR : φ ∈ Ref
    · exact Or.inr (by simpa [L, hR] using mem_inf_of_right (mem_principal_self (L φ)))
    · exact Or.inl (by simpa [L, hR] using mem_inf_of_right (mem_principal_self (L φ)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
