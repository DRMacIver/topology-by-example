/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTree
public import TopologyByExample.Forcing.TreePoset.Definable
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.KappaCCPreservation

/-!
# Space bounds and bridge reflection helpers for final Souslin-tree elimination

Provides the reusable helpers needed by `CaptureFinal.NoTreeElim`:

1. `size_of_aleph2CC`: any `ℵ₂`-cc forcing preserving `ℵ₁` preserves `CaptureHull.Size _ θ`
   for every regular `θ > ℵ₂`.
2. `mem_space_val`: forcing evaluation preserves membership in `space _ θ`.
3. `simple_mem_space`: every `CaptureSymmetry.Simple V x` lies in `space V θ` whenever
   `aleph2In V ∈ θ`.
4. `exists_mem_min_ord`: least element of a nonempty subset of an ordinal.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureFormula TreePoset ZFFormula

/-- Every nonempty predicate on an ordinal has an `∈`-least witness. -/
theorem exists_mem_min_ord {κ : ZFSet.{u}} (hκ : κ.IsOrdinal)
    {P : ZFSet.{u} → Prop} (hne : ∃ α ∈ κ, P α) :
    ∃ α ∈ κ, P α ∧ ∀ β ∈ α, ¬ P β := by
  by_contra hno
  push Not at hno
  have hall : ∀ α, α ∈ κ → ¬ P α := fun α ↦ by
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα hp
      obtain ⟨β, hβα, hβp⟩ := hno α hα hp
      exact ih β hβα (hκ.mem_trans hβα hα) hβp
  obtain ⟨α, hα, hp⟩ := hne
  exact hall α hα hp

/-- Every forcing extension by an `ℵ₂`-cc poset preserving `ℵ₁` preserves `Size _ θ` for
every regular cardinal `θ` with `aleph2In M.carrier ∈ θ`. -/
theorem size_of_aleph2CC (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    {θ : ZFSet.{u}} (hθ : Size M.carrier θ) (h2θ : aleph2In M.carrier ∈ θ) :
    Size (M.extend P hG).carrier θ := by
  let W := (M.extend P hG).carrier
  let : TransitiveModel W := (M.extend P hG).model
  have hsub := subset_genericExtension P hG.one_mem
  have hKcc : HasKappaCC M.carrier P (aleph2In M.carrier) :=
    fun A hA ha ↦ ⟨_, aleph1In_mem_aleph2In, hcc A hA ha⟩
  obtain ⟨h2reg, hW2⟩ := isRegularCardinalIn_cardSuccIn (M := M.carrier)
    aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  have hcard : IsCardinalIn W θ :=
    hasKappaCC_preserves_cardinals_ge M P aleph2In_mem h2reg hW2 hKcc hG
      hθ.mem hθ.regular.1 (hθ.regular.1.1.subset_of_mem h2θ)
  have hreg : IsRegularCardinalIn W θ := ⟨hcard, hθ.regular.2.1, fun α hα f hfW hff ↦ by
    have hαM : α ∈ M.carrier := TransitiveModel.trans hθ.mem hα
    obtain ⟨Φ, hΦM, hΦf, hΦd, hΦc, hΦm⟩ := hasKappaCC_approx M P aleph2In_mem hKcc hG
      hαM hθ.mem hfW hff
    have hUsub : ZFSet.sUnion (ran Φ) ⊆ θ := fun z hz ↦ by
      obtain ⟨B, hB, hzB⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨x, hx⟩ := mem_ran.mp hB
      have hxd : x ∈ α := hΦd ▸ mem_dom.mpr ⟨B, hx⟩
      exact (hΦc x hxd).1 ((apply_eq_of_mem hΦf hx).symm ▸ hzB)
    have hUM : ZFSet.sUnion (ran Φ) ∈ M.carrier := sUnion_mem (ran_mem hΦM)
    have hran_inj : HasInjectionIn M.carrier (ran Φ) α := by
      have hrm := ran_mem hΦM
      let g := ZFSet.pairSep (fun B ξ ↦
        ZFSet.pair ξ B ∈ Φ ∧ ∀ η ∈ ξ, ¬ ZFSet.pair η B ∈ Φ) (ran Φ) α
      have hgM : g ∈ M.carrier := pairSep_mem (by zfdef) hrm hαM
      have hαO : α.IsOrdinal := hθ.regular.1.1.mem hα
      refine ⟨g, hgM, ⟨Filling.pairSep_subset, fun B hB ↦ ?_⟩,
        fun B₁ _ B₂ _ ξ _ h₁ h₂ ↦
          hΦf.2 ξ _ _ (Filling.pair_mem_pairSep.mp h₁).2.2.1
            (Filling.pair_mem_pairSep.mp h₂).2.2.1⟩
      obtain ⟨ξ, hξα, hξB, hξmin⟩ := exists_mem_min_ord hαO
        (by
          obtain ⟨ξ, hξ⟩ := mem_ran.mp hB
          exact ⟨ξ, hΦd ▸ mem_dom.mpr ⟨B, hξ⟩, hξ⟩)
      exact ⟨ξ, Filling.pair_mem_pairSep.mpr ⟨hB, hξα, hξB, hξmin⟩, fun η hη ↦ by
        obtain ⟨hηB, hηmin⟩ := (Filling.pair_mem_pairSep.mp hη).2.2
        have hηα := (ZFSet.pair_mem_prod.mp (Filling.pairSep_subset hη)).2
        rcases (hαO.mem hηα).mem_trichotomous (hαO.mem hξα) with hlt | heq | hgt
        · exact (hξmin η hlt hηB).elim
        · exact heq
        · exact (hηmin ξ hgt hξB).elim⟩
    obtain ⟨μ, hμθ, hUμ⟩ := hasInjectionIn_sUnion_lt_of_regular hθ.mem hθ.regular hθ.omega
      (ran_mem hΦM) ⟨α, hα, hran_inj⟩ (fun B hB ↦ by
        obtain ⟨x, hx⟩ := mem_ran.mp hB
        have hxd : x ∈ α := hΦd ▸ mem_dom.mpr ⟨B, hx⟩
        obtain ⟨δ, hδ, hi⟩ := (hΦc x hxd).2
        rw [apply_eq_of_mem hΦf hx] at hi
        exact ⟨δ, hθ.regular.1.1.mem_trans hδ h2θ, hi⟩)
    rcases ZFSet.eq_empty_or_nonempty (ZFSet.sUnion (ran Φ)) with hUe | ⟨y₀, hy₀⟩
    · exact ⟨∅, hθ.regular.1.1.mem_trans (by simp) hθ.omega, fun x hx ↦
        (ZFSet.notMem_empty _ (hUe ▸ ZFSet.mem_sUnion.mpr
          ⟨apply Φ x, mem_ran.mpr ⟨x, pair_apply_mem hΦf (hΦd.symm ▸ hx)⟩, hΦm x hx⟩)).elim⟩
    · obtain ⟨s, hsM, hsf, hss⟩ :=
        hasSurjectionIn_of_hasInjectionIn hUM (TransitiveModel.trans hθ.mem hμθ) hy₀ hUμ
      have hsθ : ZFSet.IsFunc μ θ s := ⟨fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hUsub hb⟩, hsf.2⟩
      obtain ⟨β, hβθ, hβub⟩ := hθ.regular.2.2 μ hμθ s hsM hsθ
      refine ⟨β, hβθ, fun x hx ↦ ?_⟩
      obtain ⟨ξ, hξ, hξs⟩ := hss _ (ZFSet.mem_sUnion.mpr
        ⟨apply Φ x, mem_ran.mpr ⟨x, pair_apply_mem hΦf (hΦd.symm ▸ hx)⟩, hΦm x hx⟩)
      exact (apply_eq_of_mem (isFunction_of_isFunc hsθ) hξs).symm ▸ hβub ξ hξ⟩
  refine ⟨hsub hθ.mem, hreg, ?_⟩
  rw [h1]
  exact hθ.regular.1.1.mem_trans aleph1In_mem_aleph2In h2θ

/-- Forcing evaluation preserves membership in `space _ θ` when `θ` remains a regular
uncountable cardinal in the generic extension. -/
theorem mem_space_val (M : CTM.{u}) (P : ForcingPoset M.carrier) {θ : ZFSet.{u}}
    (hθM : Size M.carrier θ) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hθW : Size (M.extend P hG).carrier θ) (τ : ZFSet.{u}) :
    τ ∈ space M.carrier θ → IsName P.P τ → val G τ ∈ space (M.extend P hG).carrier θ := by
  let W := (M.extend P hG).carrier
  let : TransitiveModel W := (M.extend P hG).model
  have hsub : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  intro hτH hτN
  have hτM : τ ∈ M.carrier := hθM.sub hτH
  have hvalW : val G τ ∈ W := ⟨τ, hτM, hτN, rfl⟩
  have hdomM : dom τ ∈ M.carrier := dom_mem hτM
  obtain ⟨-, κ, hκθ, ⟨f₀, hf₀M, hf₀i⟩⟩ := (mem_heredCardLtIn hθM.mem hθM.regular.1).mp hτH
  have hκM : κ ∈ M.carrier := TransitiveModel.trans hθM.mem hκθ
  have hκO : κ.IsOrdinal := hθM.regular.1.1.mem hκθ
  have hdom_sub_tc : dom τ ⊆ tc τ := fun σ hσ ↦ by
    obtain ⟨p, hp⟩ := mem_dom.mp hσ
    exact mem_tc_iff.mpr (.inr ⟨ZFSet.pair σ p, hp,
      mem_tc_iff.mpr (.inr ⟨{σ}, ZFSet.mem_pair.mpr (.inl rfl),
        mem_tc_iff.mpr (.inl (ZFSet.mem_singleton.mpr rfl))⟩)⟩)
  obtain ⟨f, hfM, hfi⟩ := hasInjectionIn_trans hdomM (tc_mem hτM) hκM
    (hasInjectionIn_of_subset hdomM hdom_sub_tc) ⟨f₀, hf₀M, hf₀i⟩
  obtain ⟨E, hEM, hEN, hEVal⟩ := exists_evalGraph_name P hdomM
  let e := val G E
  have heW : e ∈ W := ⟨E, hEM, hEN, rfl⟩
  have hsubH : val G τ ⊆ heredCardLtIn W θ := fun y hy ↦ by
    obtain ⟨σ, p, hσp, -, rfl⟩ := mem_val.mp hy
    obtain ⟨σ', p', he, -, hσN⟩ := isName_iff.mp hτN _ hσp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hσ_dom : σ ∈ dom τ := mem_dom.mpr ⟨p, hσp⟩
    have hσH : σ ∈ space M.carrier θ := by
      have hp_mem : ZFSet.pair σ p ∈ space M.carrier θ := hθM.down hτH hσp
      have h1 : ({σ} : ZFSet.{u}) ∈ space M.carrier θ :=
        hθM.down hp_mem (ZFSet.mem_pair.mpr (.inl rfl))
      exact hθM.down h1 (ZFSet.mem_singleton.mpr rfl)
    have hlt : σ.rank < τ.rank := rank_lt_of_pair_mem_left hσp
    exact mem_space_val M P hθM hG hθW σ hσH hσN
  -- Map each `y ∈ val G τ` to the least `α ∈ κ` coding a name for `y` in `dom τ`.
  have hval_inj : HasInjectionIn W (val G τ) κ := by
    let pEx : ZFSet.{u} → ZFSet.{u} → Prop := fun y α ↦
      ∃ σ ∈ dom τ, ZFSet.pair σ y ∈ e ∧ ZFSet.pair σ α ∈ f
    let g := ZFSet.pairSep (fun y α ↦ pEx y α ∧ ∀ β ∈ α, ¬ pEx y β) (val G τ) κ
    have hgW : g ∈ W := by
      have h1 : Definable2 W pEx := by
        have := hsub hdomM; have := hsub hfM; zfdef
      have h2 : Definable2 W fun y α ↦ ∀ β ∈ α, ¬ pEx y β := by zfdef [h1]
      exact pairSep_mem (by zfdef [h1, h2]) hvalW (hsub hκM)
    refine ⟨g, hgW, ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩,
      fun y₁ _ y₂ _ α _ h₁ h₂ ↦ ?_⟩
    · have hne : ∃ α ∈ κ, pEx y α := by
        obtain ⟨σ, p, hσp, -, rfl⟩ := mem_val.mp hy
        obtain ⟨σ', p', he, -, hσN⟩ := isName_iff.mp hτN _ hσp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        have hσd : σ ∈ dom τ := mem_dom.mpr ⟨p, hσp⟩
        obtain ⟨α, hσα, -⟩ := hfi.1.2 σ hσd
        exact ⟨α, (ZFSet.pair_mem_prod.mp (hfi.1.1 hσα)).2, σ, hσd,
          (hEVal hG.one_mem _).mpr ⟨σ, hσd, hσN, rfl⟩, hσα⟩
      obtain ⟨α, hακ, hαP, hαmin⟩ := exists_mem_min_ord hκO hne
      exact ⟨α, Filling.pair_mem_pairSep.mpr ⟨hy, hακ, hαP, hαmin⟩, fun β hβ ↦ by
        obtain ⟨hβP, hβmin⟩ := (Filling.pair_mem_pairSep.mp hβ).2.2
        have hβκ := (ZFSet.pair_mem_prod.mp (Filling.pairSep_subset hβ)).2
        rcases (hκO.mem hβκ).mem_trichotomous (hκO.mem hακ) with hlt | heq | hgt
        · exact (hαmin β hlt hβP).elim
        · exact heq
        · exact (hβmin α hgt hαP).elim⟩
    · obtain ⟨σ₁, hσ₁, he₁, hf₁⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2.1
      obtain ⟨σ₂, hσ₂, he₂, hf₂⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2.1
      have hσeq : σ₁ = σ₂ := hfi.2 σ₁ hσ₁ σ₂ hσ₂ α
        (ZFSet.pair_mem_prod.mp (hfi.1.1 hf₁)).2 hf₁ hf₂
      subst hσeq
      obtain ⟨_, -, -, hv₁⟩ := (hEVal hG.one_mem _).mp he₁
      obtain ⟨_, -, -, hv₂⟩ := (hEVal hG.one_mem _).mp he₂
      have h1e := ZFSet.pair_inj.mp hv₁
      have h2e := ZFSet.pair_inj.mp hv₂
      exact h1e.2.trans (by rw [← h1e.1, h2e.1]; exact h2e.2.symm)
  exact mem_heredCardLtIn_of_subset hθW.mem hθW.regular hθW.omega hvalW hsubH ⟨κ, hκθ, hval_inj⟩
termination_by τ.rank
decreasing_by exact hlt

/-- Every `CaptureSymmetry.Simple V x` lies in `space V θ` whenever `aleph2In V ∈ θ`. -/
theorem simple_mem_space {V : Set ZFSet.{u}} [TransitiveModel V] {θ : ZFSet.{u}}
    (hθ : Size V θ) (h2θ : aleph2In V ∈ θ) {x : ZFSet.{u}} (hx : Simple V x) :
    x ∈ space V θ := by
  induction hx with
  | ordinal h =>
    exact ordinal_mem_heredCardLtIn hθ.mem hθ.regular.1
      (hθ.regular.1.1.mem_trans h h2θ)
  | small hxm hsz _ ih =>
    have h1θ : aleph1In V ∈ θ := hθ.regular.1.1.mem_trans aleph1In_mem_aleph2In h2θ
    exact mem_heredCardLtIn_of_subset hθ.mem hθ.regular hθ.omega hxm
      (fun y hy ↦ ih y hy) ⟨aleph1In V, h1θ, hsz⟩

end TopologyByExample.Forcing.CaptureFinal
