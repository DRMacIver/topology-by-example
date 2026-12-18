/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart02`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgySetTheoryWave12A.lean
section _Consolidated_001

/-!
# Wave 12A: GCH Uniform Ultrafilter Character & CH Flagship Cardinal/Compact/Remainder Theorems

This module resolves six high-tier open set-theoretic topology problems (five A-tier, one B-tier):

1. `TBE-OP-0194` (`UncountableCardinalUniformUltrafilterSmallCharacter`, refuted under GCH):
   for every infinite `κ` and uniform `p ∈ U(κ)`, a transfinite disjoint-pair construction shows
   `(#κ)⁺ ≤ χ(p, βκ) ≤ 2^{#κ}`; under GCH (`2^{#κ} = (#κ)⁺`), no uniform ultrafilter has character
   `< 2^{#κ}`.
2. `TBE-OP-0734` (`HartVanMillUniformUltrafilterOmegaOneSmallChar`, refuted under GCH):
   immediate corollary of (1) at `κ = ω₁`.
3. `TBE-OP-2141` (`CharacterInversionUniformUltrafilters`, refuted under GCH):
   immediate corollary of (1), since under GCH `χ(p, βκ) = (#κ)⁺` is strictly monotone in `#κ`.
4. `TBE-OP-0518` (`HajnalJuhaszCountableSpreadT3CardLeExpAlephOne`, under CH):
   Hajnal–Juhász (1967) ZFC theorem `#X ≤ 2^{2^{ℵ₀}}` for every Hausdorff space of countable spread
   via a self-contained two-step closure proof of Erdős–Rado `(2^{2^{ℵ₀}})⁺ → (ℵ₁)³₄`, combined with
   CH (`2^{ℵ₀} = ℵ₁`).
5. `TBE-OP-0759` (`TightnessStrictlyLessThanCharacterBetaNatRemainder`, refuted under CH):
   for every `p ∈ ℕ*`, splitting on whether `p` is a P-point or lies in the closure of `ℕ* \ G` for
   a closed `G_δ` `G ∋ p` (and using the F-space separation of disjoint open `F_σ` sets on
   `interior G`) proves `ℵ₁ ≤ t(p, ℕ*)` in ZFC; under CH `χ(p, ℕ*) ≤ 𝔠 = ℵ₁`, forcing
   `t(p, ℕ*) = χ(p, ℕ*)`.
6. `TBE-OP-0595` (`PearlC55SmallestCompactNoConvSeqEqTwoPowSplitting`, under CH):
   every infinite compact `T₂` space without nontrivial convergent sequences contains a nonempty
   compact perfect subspace `P` in which every nonempty closed `G_δ` has at least two points; a
   Čech–Pospíšil `2^{<ω₁}` tree of closed `G_δ` subsets gives `2^{ℵ₁} ≤ #X`, matched by `βℕ`
   under CH.

## Attribution

Antigravity (Google's Gemini 4 Neon) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12A

private theorem mk_omegaOne : #(TopologyByExample.OmegaOne) = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #(TopologyByExample.OmegaOne) =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

private theorem exists_surj_of_le {α β : Type} [Nonempty α] (h : #α ≤ #β) :
    ∃ f : β → α, Surjective f := by
  obtain ⟨g⟩ := (Cardinal.le_def α β).mp h
  exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩

/-! ### Part 1: Uniform ultrafilter character under GCH (`TBE-OP-0194`, `0734`, `2141`) -/

/-- For any infinite type `κ` and uniform ultrafilter `p ∈ U(κ)`, `(#κ)⁺ ≤ χ(p, βκ)`. -/
private theorem succ_le_topCharacterAt_of_uniform {κ : Type} [Infinite κ] (p : Ultrafilter κ)
    (hunif : ∀ A : Set κ, A ∈ p → #A = #κ) :
    Order.succ #κ ≤ topCharacterAt (Ultrafilter κ) p := by
  have hbase_all : ∃ ℬ : Set (Set (Ultrafilter κ)),
      (∀ U ∈ ℬ, IsOpen U ∧ p ∈ U) ∧ (∀ U, IsOpen U → p ∈ U → ∃ V ∈ ℬ, V ⊆ U) := by
    refine ⟨Set.range (fun A : {A : Set κ // A ∈ p} => {u : Ultrafilter κ | A.val ∈ u}),
      ?_, ?_⟩
    · rintro _ ⟨A, rfl⟩
      exact ⟨ultrafilter_isOpen_basic A.val, A.property⟩
    · intro U hUo hpU
      obtain ⟨_, ⟨A, rfl⟩, hpA, hAU⟩ :=
        ultrafilterBasis_is_basis.exists_subset_of_mem_open hpU hUo
      exact ⟨{u | A ∈ u}, ⟨⟨A, hpA⟩, rfl⟩, hAU⟩
  obtain ⟨ℬ₀, hℬ₀1, hℬ₀2⟩ := hbase_all
  refine le_csInf ⟨#ℬ₀, ℬ₀, hℬ₀1, hℬ₀2, rfl⟩ ?_
  rintro μ ⟨ℬ, hℬo, hℬbase, rfl⟩
  by_contra hlt
  push Not at hlt
  have hℬle : #ℬ ≤ #κ := Order.lt_succ_iff.mp hlt
  have hℬne : ℬ.Nonempty := by
    obtain ⟨V, hV, _⟩ := hℬbase Set.univ isOpen_univ trivial
    exact ⟨V, hV⟩
  have : Nonempty ℬ := hℬne.to_subtype
  obtain ⟨e, he⟩ := exists_surj_of_le hℬle
  have hAex : ∀ U : ℬ, ∃ A : Set κ, A ∈ p ∧ {u : Ultrafilter κ | A ∈ u} ⊆ U.val := fun U => by
    obtain ⟨_, ⟨A, rfl⟩, hpA, hAU⟩ :=
      ultrafilterBasis_is_basis.exists_subset_of_mem_open (hℬo U.val U.property).2
        (hℬo U.val U.property).1
    exact ⟨A, hpA, hAU⟩
  choose Aof hAof_mem hAof_sub using hAex
  obtain ⟨r, hrwo, hrtype⟩ := Cardinal.exists_ord_eq κ
  have hκinf : ℵ₀ ≤ #κ := Cardinal.aleph0_le_mk κ
  have hinit_lt : ∀ α : κ, #{β : κ | r β α} < #κ := fun α => by
    have hlt_ord : Ordinal.typein r α < (#κ).ord := by
      rw [hrtype]
      exact Ordinal.typein_lt_type r α
    have hcard : #{β : κ | r β α} = (Ordinal.typein r α).card :=
      (Ordinal.card_typein (r := r) α).symm
    rw [hcard]
    exact Cardinal.lt_ord.mp hlt_ord
  have hstep : ∀ (α : κ) (prev : ∀ β : κ, r β α → κ × κ),
      ∃ q : κ × κ, q.1 ∈ Aof (e α) ∧ q.2 ∈ Aof (e α) ∧ q.1 ≠ q.2 ∧
        ∀ β (hβ : r β α), q.1 ≠ (prev β hβ).1 ∧ q.1 ≠ (prev β hβ).2 ∧
          q.2 ≠ (prev β hβ).1 ∧ q.2 ≠ (prev β hβ).2 := by
    intro α prev
    let Used : Set κ :=
      Set.range (fun β : {β : κ // r β α} => (prev β.val β.property).1) ∪
      Set.range (fun β : {β : κ // r β α} => (prev β.val β.property).2)
    have hUsed_lt : #Used < #κ := by
      refine (Cardinal.mk_union_le _ _).trans_lt ?_
      have h1 : #(Set.range (fun β : {β : κ // r β α} => (prev β.val β.property).1)) < #κ :=
        Cardinal.mk_range_le.trans_lt (hinit_lt α)
      have h2 : #(Set.range (fun β : {β : κ // r β α} => (prev β.val β.property).2)) < #κ :=
        Cardinal.mk_range_le.trans_lt (hinit_lt α)
      exact Cardinal.add_lt_of_lt hκinf h1 h2
    have hAcard : #(Aof (e α)) = #κ := hunif _ (hAof_mem (e α))
    have hdiff_ne : (Aof (e α) \ Used).Nonempty := by
      by_contra hemp
      have hsub : Aof (e α) ⊆ Used := Set.sdiff_eq_empty.mp (Set.not_nonempty_iff_eq_empty.mp hemp)
      exact not_lt_of_ge (hAcard ▸ Cardinal.mk_le_mk_of_subset hsub) hUsed_lt
    obtain ⟨x, hxA, hxU⟩ := hdiff_ne
    have hUsed2_lt : #((insert x Used : Set κ)) < #κ := by
      refine Cardinal.mk_insert_le.trans_lt ?_
      exact Cardinal.add_lt_of_lt hκinf hUsed_lt (lt_of_lt_of_le (Cardinal.one_lt_aleph0) hκinf)
    have hdiff2_ne : (Aof (e α) \ insert x Used).Nonempty := by
      by_contra hemp
      have hsub : Aof (e α) ⊆ insert x Used :=
        Set.sdiff_eq_empty.mp (Set.not_nonempty_iff_eq_empty.mp hemp)
      exact not_lt_of_ge (hAcard ▸ Cardinal.mk_le_mk_of_subset hsub) hUsed2_lt
    obtain ⟨y, hyA, hyU⟩ := hdiff2_ne
    refine ⟨(x, y), hxA, hyA, fun hxy => hyU (Or.inl hxy.symm), fun β hβ => ?_⟩
    exact ⟨fun h => hxU (Or.inl ⟨⟨β, hβ⟩, h.symm⟩),
      fun h => hxU (Or.inr ⟨⟨β, hβ⟩, h.symm⟩),
      fun h => hyU (Or.inr (Or.inl ⟨⟨β, hβ⟩, h.symm⟩)),
      fun h => hyU (Or.inr (Or.inr ⟨⟨β, hβ⟩, h.symm⟩))⟩
  let f : κ → κ × κ := hrwo.wf.fix fun α ih => Classical.choose (hstep α ih)
  have hf : ∀ α : κ, (f α).1 ∈ Aof (e α) ∧ (f α).2 ∈ Aof (e α) ∧ (f α).1 ≠ (f α).2 ∧
      ∀ β, r β α → (f α).1 ≠ (f β).1 ∧ (f α).1 ≠ (f β).2 ∧
        (f α).2 ≠ (f β).1 ∧ (f α).2 ≠ (f β).2 := fun α => by
    have hsp := Classical.choose_spec (hstep α (fun β _ => f β))
    have heq : f α = Classical.choose (hstep α (fun β _ => f β)) := by
      conv_lhs => unfold f
      rw [WellFounded.fix_eq]
    rw [heq]; exact hsp
  let X : Set κ := Set.range (fun α => (f α).1)
  have hdisj : ∀ α : κ, (f α).2 ∉ X := fun α ⟨β, hβ⟩ => by
    rcases trichotomous_of r α β with hlt | rfl | hgt
    · exact ((hf β).2.2.2 α hlt).2.1 hβ
    · exact (hf α).2.2.1 hβ
    · exact ((hf α).2.2.2 β hgt).2.2.1 hβ.symm
  rcases Ultrafilter.mem_or_compl_mem p X with hXp | hXcp
  · obtain ⟨U, hUℬ, hUsub⟩ :=
      hℬbase {u : Ultrafilter κ | X ∈ u} (ultrafilter_isOpen_basic X) hXp
    obtain ⟨α, hα⟩ := he ⟨U, hUℬ⟩
    have hmem : (pure (f α).2 : Ultrafilter κ) ∈ {u : Ultrafilter κ | X ∈ u} := by
      have h1 : (pure (f α).2 : Ultrafilter κ) ∈ {u : Ultrafilter κ | Aof (e α) ∈ u} :=
        Ultrafilter.mem_pure.mpr (hf α).2.1
      have h2 := hAof_sub (e α) h1
      rw [hα] at h2
      exact hUsub h2
    exact hdisj α (Ultrafilter.mem_pure.mp hmem)
  · obtain ⟨U, hUℬ, hUsub⟩ :=
      hℬbase {u : Ultrafilter κ | Xᶜ ∈ u} (ultrafilter_isOpen_basic Xᶜ) hXcp
    obtain ⟨α, hα⟩ := he ⟨U, hUℬ⟩
    have hmem : (pure (f α).1 : Ultrafilter κ) ∈ {u : Ultrafilter κ | Xᶜ ∈ u} := by
      have h1 : (pure (f α).1 : Ultrafilter κ) ∈ {u : Ultrafilter κ | Aof (e α) ∈ u} :=
        Ultrafilter.mem_pure.mpr (hf α).1
      have h2 := hAof_sub (e α) h1
      rw [hα] at h2
      exact hUsub h2
    exact (Ultrafilter.mem_pure.mp hmem) ⟨α, rfl⟩

private theorem topCharacterAt_ultrafilter_le {κ : Type} (p : Ultrafilter κ) :
    topCharacterAt (Ultrafilter κ) p ≤ (2 : Cardinal.{0}) ^ #κ := by
  let ℬ : Set (Set (Ultrafilter κ)) :=
    Set.range (fun A : {A : Set κ // A ∈ p} => {u : Ultrafilter κ | A.val ∈ u})
  have hmem : #ℬ ∈ {μ : Cardinal.{0} | ∃ ℬ' : Set (Set (Ultrafilter κ)),
      (∀ U ∈ ℬ', IsOpen U ∧ p ∈ U) ∧ (∀ U, IsOpen U → p ∈ U → ∃ V ∈ ℬ', V ⊆ U) ∧ #ℬ' = μ} := by
    refine ⟨ℬ, ?_, ?_, rfl⟩
    · rintro _ ⟨A, rfl⟩; exact ⟨ultrafilter_isOpen_basic A.val, A.property⟩
    · intro U hUo hpU
      obtain ⟨_, ⟨A, rfl⟩, hpA, hAU⟩ :=
        ultrafilterBasis_is_basis.exists_subset_of_mem_open hpU hUo
      exact ⟨{u | A ∈ u}, ⟨⟨A, hpA⟩, rfl⟩, hAU⟩
  refine (csInf_le' hmem).trans ?_
  refine Cardinal.mk_range_le.trans ?_
  refine (Cardinal.mk_subtype_le _).trans ?_
  rw [Cardinal.mk_set]

/-- Under GCH, no uncountable cardinal carries a uniform ultrafilter of character `< 2^κ`
(`TBE-OP-0194`). -/
theorem uncountableCardinalUniformUltrafilterSmallCharacter_not_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0}) :
    ¬ BetaNatAndUltrafilters.UncountableCardinalUniformUltrafilterSmallCharacter := by
  rintro ⟨κ, p, hunc, hunif, hlt⟩
  have hκinf : ℵ₀ ≤ #κ := by
    by_contra h
    exact hunc (Cardinal.mk_le_aleph0_iff.mp (le_of_not_ge h))
  have : Infinite κ := Cardinal.aleph0_le_mk_iff.mp hκinf
  have hge := succ_le_topCharacterAt_of_uniform p hunif
  rw [hgch #κ hκinf] at hlt
  exact not_lt_of_ge hge hlt

/-- Under GCH, no uniform ultrafilter on `ω₁` has character `< 2^{ℵ₁}` (`TBE-OP-0734`). -/
theorem hartVanMillUniformUltrafilterOmegaOneSmallChar_not_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0}) :
    ¬ Opit1SetTheoretic.HartVanMillUniformUltrafilterOmegaOneSmallChar := by
  rintro ⟨p, hunif, hlt⟩
  have hinf : Infinite TopologyByExample.OmegaOne :=
    Cardinal.aleph0_le_mk_iff.mp (by rw [mk_omegaOne]; exact Cardinal.aleph0_lt_aleph_one.le)
  have hunif' : ∀ A : Set TopologyByExample.OmegaOne, A ∈ p → #A = #TopologyByExample.OmegaOne :=
    fun A hA => (hunif A hA).trans mk_omegaOne.symm
  have hge := succ_le_topCharacterAt_of_uniform p hunif'
  rw [mk_omegaOne] at hge
  rw [hgch ℵ₁ Cardinal.aleph0_lt_aleph_one.le] at hlt
  exact not_lt_of_ge hge hlt

/-- Under GCH, uniform ultrafilter character `χ(p, βκ) = (#κ)⁺` is strictly monotone in `#κ`,
refuting character inversion (`TBE-OP-2141`). -/
theorem characterInversionUniformUltrafilters_not_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0}) :
    ¬ BetaNatAndUltrafilters.CharacterInversionUniformUltrafilters := by
  rintro ⟨κ, μ, p, q, hκinf, hμinf, hlt, hp, hq, hinv⟩
  have hκ0 : ℵ₀ ≤ #κ := Cardinal.aleph0_le_mk_iff.mpr hκinf
  have hp_le : topCharacterAt (Ultrafilter κ) p ≤ Order.succ #κ := by
    rw [← hgch #κ hκ0]
    exact topCharacterAt_ultrafilter_le p
  have hq_ge : Order.succ #μ ≤ topCharacterAt (Ultrafilter μ) q :=
    succ_le_topCharacterAt_of_uniform q hq
  have hsucc : Order.succ #κ ≤ #μ := Order.succ_le_of_lt hlt
  have hlt2 : Order.succ #κ < Order.succ #μ := lt_of_le_of_lt hsucc (Order.lt_succ #μ)
  exact not_lt_of_ge (hp_le.trans hlt2.le |>.trans hq_ge) hinv

/-! ### Part 2: Hajnal–Juhász countable spread bound under CH (`TBE-OP-0518`) -/

/-- Any subset of size `≤ μ` in a well-order of order type `(μ⁺).ord` has a strict upper bound. -/
private theorem exists_strict_upper_bound {I : Type} {r : I → I → Prop} (hrwo : IsWellOrder I r)
    (htype : (#I).ord = Ordinal.type r) (μ : Cardinal.{0}) (hμ : ℵ₀ ≤ μ)
    (hI : #I = Order.succ μ) {S : Set I} (hS : #S ≤ μ) :
    ∃ z : I, ∀ s ∈ S, r s z := by
  by_contra hnone
  push Not at hnone
  have hcov : (Set.univ : Set I) ⊆ ⋃ s : S, {w : I | r w s.val ∨ w = s.val} := fun z _ => by
    obtain ⟨s, hsS, hnot⟩ := hnone z
    refine Set.mem_iUnion.mpr ⟨⟨s, hsS⟩, ?_⟩
    rcases trichotomous_of r s z with hlt | heq | hgt
    · exact (hnot hlt).elim
    · exact Or.inr heq.symm
    · exact Or.inl hgt
  have hseg : ∀ s : S, #{w : I | r w s.val ∨ w = s.val} ≤ μ := fun s => by
    have hlt_ord : Ordinal.typein r s.val < (#I).ord := by
      rw [htype]; exact Ordinal.typein_lt_type r s.val
    have hcard : #{w : I | r w s.val} < Order.succ μ := by
      change #{w : I // r w s.val} < Order.succ μ
      rw [← hI, ← Ordinal.card_typein (r := r) s.val]
      exact Cardinal.lt_ord.mp hlt_ord
    have hle1 : #{w : I | r w s.val} ≤ μ := Order.lt_succ_iff.mp hcard
    have heq : {w : I | r w s.val ∨ w = s.val} = insert s.val {w : I | r w s.val} := by
      ext w; simp only [mem_ofPred_eq, mem_insert_iff, or_comm]
    rw [heq]
    refine Cardinal.mk_insert_le.trans ?_
    refine (add_le_add hle1 le_rfl).trans ?_
    rw [Cardinal.add_eq_left hμ (Cardinal.one_le_aleph0.trans hμ)]
  have hle : #I ≤ μ := by
    rw [← Cardinal.mk_univ]
    refine (Cardinal.mk_le_mk_of_subset hcov).trans ?_
    refine (Cardinal.mk_iUnion_le_sum_mk).trans ?_
    refine (Cardinal.sum_le_sum _ (fun _ => μ) hseg).trans ?_
    simp only [Cardinal.sum_const, Cardinal.lift_id]
    exact (mul_le_mul' hS le_rfl).trans (by rw [Cardinal.mul_eq_self hμ])
  exact not_lt_of_ge hle (hI ▸ Order.lt_succ μ)

/-- One-step end-homogeneity closure for a coloring of pairs on `(2^μ)⁺`. -/
private theorem erdos_rado_step_pairs (μ : Cardinal.{0}) (hμ : ℵ₀ ≤ μ)
    {K : Type} {rK : K → K → Prop} (hrK : IsWellOrder K rK) (htK : (#K).ord = Ordinal.type rK)
    (hK : #K = Order.succ ((2 : Cardinal.{0}) ^ μ)) (c : K → K → Fin 4) :
    ∃ (L : Type) (rL : L → L → Prop) (_ : IsWellOrder L rL),
      (#L).ord = Ordinal.type rL ∧ #L = Order.succ μ ∧
      ∃ (y : L → K) (col : L → Fin 4),
        (∀ α β, rL α β → rK (y α) (y β)) ∧
        ∀ α β, rL α β → c (y α) (y β) = col α := by
  let L := (Order.succ μ).out
  have hL : #L = Order.succ μ := Cardinal.mk_out _
  obtain ⟨rL, hrL, htL⟩ := Cardinal.exists_ord_eq L
  let M_idx := μ.out
  have hMidx : #M_idx = μ := Cardinal.mk_out _
  have h2μ : ℵ₀ ≤ (2 : Cardinal.{0}) ^ μ := hμ.trans (Cardinal.cantor μ).le
  have hK_ne : Nonempty K := Cardinal.mk_ne_zero_iff.mp
    (hK ▸ ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_pos h2μ) (Order.le_succ _)))
  classical
  let k₀ : K := Classical.choice hK_ne
  let stepCl (U : Set K) : Set K :=
    insert k₀ U ∪ Set.range fun p : (M_idx → U) × (M_idx → Fin 4) =>
      if h : ∃ x : K, (∀ i, rK (p.1 i).val x) ∧ (∀ i, c (p.1 i).val x = p.2 i)
      then Classical.choose h
      else k₀
  have hstep_card : ∀ U : Set K, #U ≤ (2 : Cardinal.{0}) ^ μ →
      #(stepCl U) ≤ (2 : Cardinal.{0}) ^ μ := fun U hU => by
    refine (Cardinal.mk_union_le _ _).trans ?_
    have hU' : #((insert k₀ U : Set K)) ≤ (2 : Cardinal.{0}) ^ μ :=
      Cardinal.mk_insert_le.trans ((add_le_add hU le_rfl).trans
        (by rw [Cardinal.add_eq_left h2μ (Cardinal.one_le_aleph0.trans h2μ)]))
    have hR : #(Set.range fun p : (M_idx → U) × (M_idx → Fin 4) =>
        if h : ∃ x : K, (∀ i, rK (p.1 i).val x) ∧ (∀ i, c (p.1 i).val x = p.2 i)
        then Classical.choose h
        else k₀) ≤ (2 : Cardinal.{0}) ^ μ := by
      refine Cardinal.mk_range_le.trans ?_
      simp only [Cardinal.mk_prod, Cardinal.mk_arrow, Cardinal.lift_id, hMidx, Cardinal.mk_fin]
      have h1 : #U ^ μ ≤ (2 : Cardinal.{0}) ^ μ := by
        refine (Cardinal.power_le_power_right hU).trans ?_
        rw [← Cardinal.power_mul, Cardinal.mul_eq_self hμ]
      have h2 : (4 : Cardinal.{0}) ^ μ ≤ (2 : Cardinal.{0}) ^ μ := by
        have h4le : (4 : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ μ :=
          (calc (4 : Cardinal.{0}) = 1 + 1 + 1 + 1 := by norm_num
            _ ≤ ℵ₀ + ℵ₀ + ℵ₀ + ℵ₀ := by gcongr <;> exact Cardinal.one_le_aleph0
            _ = ℵ₀ := by simp only [Cardinal.aleph0_add_aleph0]).trans h2μ
        refine (Cardinal.power_le_power_right h4le).trans ?_
        rw [← Cardinal.power_mul, Cardinal.mul_eq_self hμ]
      exact (mul_le_mul' h1 h2).trans (by rw [Cardinal.mul_eq_self h2μ])
    exact (add_le_add hU' hR).trans (by rw [Cardinal.add_eq_self h2μ])
  let M : L → Set K := hrL.wf.fix fun α ih => stepCl (⋃ β : {β : L // rL β α}, ih β.val β.property)
  have hM_eq : ∀ α : L, M α = stepCl (⋃ β : {β : L // rL β α}, M β.val) := fun α => by
    conv_lhs => unfold M; rw [WellFounded.fix_eq]
  have hM_card : ∀ α : L, #(M α) ≤ (2 : Cardinal.{0}) ^ μ := fun α => by
    induction α using hrL.wf.induction with
    | h α ih =>
      rw [hM_eq α]
      apply hstep_card
      refine Cardinal.mk_iUnion_le_sum_mk.trans ?_
      refine (Cardinal.sum_le_sum _ (fun _ => (2 : Cardinal.{0}) ^ μ)
        (fun β : {β : L // rL β α} => ih β.val β.property)).trans ?_
      simp only [Cardinal.sum_const, Cardinal.lift_id]
      have hleL : #{β : L // rL β α} ≤ (2 : Cardinal.{0}) ^ μ :=
        (Cardinal.mk_le_of_injective Subtype.val_injective).trans
          (hL ▸ Order.succ_le_of_lt (Cardinal.cantor μ))
      exact (mul_le_mul' hleL le_rfl).trans (by rw [Cardinal.mul_eq_self h2μ])
  let Mtot : Set K := ⋃ α : L, M α
  have hMtot_card : #Mtot ≤ (2 : Cardinal.{0}) ^ μ := by
    refine Cardinal.mk_iUnion_le_sum_mk.trans ?_
    refine (Cardinal.sum_le_sum _ (fun _ => (2 : Cardinal.{0}) ^ μ) hM_card).trans ?_
    simp only [Cardinal.sum_const, Cardinal.lift_id, hL]
    exact (mul_le_mul' (Order.succ_le_of_lt (Cardinal.cantor μ)) le_rfl).trans
      (by rw [Cardinal.mul_eq_self h2μ])
  have hk₀_in : k₀ ∈ Mtot := by
    obtain ⟨α₀⟩ := Cardinal.mk_ne_zero_iff.mp
      (hL ▸ ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_pos hμ) (Order.le_succ _)))
    exact Set.mem_iUnion.mpr ⟨α₀, by rw [hM_eq α₀]; exact Or.inl (Or.inl rfl)⟩
  obtain ⟨z, hz⟩ := exists_strict_upper_bound hrK htK ((2 : Cardinal.{0}) ^ μ) h2μ hK hMtot_card
  have hpick : ∀ (α : L) (prev : ∀ β, rL β α → {x : K // x ∈ Mtot}),
      ∃ x : {x : K // x ∈ Mtot},
        (∀ β (hβ : rL β α), rK (prev β hβ).val x.val ∧
          c (prev β hβ).val x.val = c (prev β hβ).val z) := by
    intro α prev
    by_cases hne : ({β : L | rL β α}).Nonempty
    · have hsub_lt : #{β : L // rL β α} ≤ μ := by
        have hlt_ord : Ordinal.typein rL α < (#L).ord := by
          rw [htL]; exact Ordinal.typein_lt_type rL α
        have : #{β : L // rL β α} < Order.succ μ := by
          rw [← hL, ← Ordinal.card_typein (r := rL) α]; exact Cardinal.lt_ord.mp hlt_ord
        exact Order.lt_succ_iff.mp this
      have : Nonempty {β : L // rL β α} := hne.to_subtype
      obtain ⟨σ, hσ⟩ := exists_surj_of_le (hMidx ▸ hsub_lt : #{β : L // rL β α} ≤ #M_idx)
      have hidx : ∀ β : {β : L // rL β α}, ∃ γ : L, (prev β.val β.property).val ∈ M γ := fun β =>
        Set.mem_iUnion.mp (prev β.val β.property).property
      choose γOf hγOf using hidx
      have hγ_le : #(Set.range γOf) ≤ μ := Cardinal.mk_range_le.trans hsub_lt
      obtain ⟨α₀, hα₀⟩ := exists_strict_upper_bound hrL htL μ hμ hL hγ_le
      let U := ⋃ β : {β : L // rL β α₀}, M β.val
      have hφ_in : ∀ i : M_idx, (prev (σ i).val (σ i).property).val ∈ U := fun i =>
        Set.mem_iUnion.mpr ⟨⟨γOf (σ i), hα₀ _ ⟨σ i, rfl⟩⟩, hγOf (σ i)⟩
      let φ : M_idx → U := fun i => ⟨(prev (σ i).val (σ i).property).val, hφ_in i⟩
      let ψ : M_idx → Fin 4 := fun i => c (φ i).val z
      have hex : ∃ x : K, (∀ i, rK (φ i).val x) ∧ (∀ i, c (φ i).val x = ψ i) :=
        ⟨z, fun i => hz _ (prev (σ i).val (σ i).property).property, fun _ => rfl⟩
      let x := Classical.choose hex
      have hxspec := Classical.choose_spec hex
      have hxM : x ∈ M α₀ := by
        rw [hM_eq α₀]
        refine Or.inr ⟨(φ, ψ), ?_⟩
        simp only [dite_eq_left hex, x]
      refine ⟨⟨x, Set.mem_iUnion.mpr ⟨α₀, hxM⟩⟩, fun β hβ => ?_⟩
      obtain ⟨i, hi⟩ := hσ ⟨β, hβ⟩
      have h1 := hxspec.1 i
      have h2 := hxspec.2 i
      have heqi : (φ i).val = (prev β hβ).val := by simp only [hi, φ]
      rw [heqi] at h1 h2
      exact ⟨h1, by simpa only [ψ, heqi] using h2⟩
    · exact ⟨⟨k₀, hk₀_in⟩, fun β hβ => (hne ⟨β, hβ⟩).elim⟩
  let ySub : L → {x : K // x ∈ Mtot} := hrL.wf.fix fun α ih => Classical.choose (hpick α ih)
  have hySub : ∀ α : L, ∀ β, rL β α →
      rK (ySub β).val (ySub α).val ∧ c (ySub β).val (ySub α).val = c (ySub β).val z := fun α => by
    have hsp := Classical.choose_spec (hpick α (fun β _ => ySub β))
    have heq : ySub α = Classical.choose (hpick α (fun β _ => ySub β)) := by
      conv_lhs => unfold ySub; rw [WellFounded.fix_eq]
    rw [heq]; exact hsp
  exact ⟨L, rL, hrL, htL, hL, fun α => (ySub α).val, fun α => c (ySub α).val z,
    fun α β h => (hySub β α h).1, fun α β h => (hySub β α h).2⟩

/-- One-step end-homogeneity closure for a coloring of triples on `(2^μ)⁺`. -/
private theorem erdos_rado_step_triples (μ : Cardinal.{0}) (hμ : ℵ₀ ≤ μ)
    {K : Type} {rK : K → K → Prop} (hrK : IsWellOrder K rK) (htK : (#K).ord = Ordinal.type rK)
    (hK : #K = Order.succ ((2 : Cardinal.{0}) ^ μ)) (f : K → K → K → Fin 4) :
    ∃ (L : Type) (rL : L → L → Prop) (_ : IsWellOrder L rL),
      (#L).ord = Ordinal.type rL ∧ #L = Order.succ μ ∧
      ∃ (y : L → K) (c : L → L → Fin 4),
        (∀ α β, rL α β → rK (y α) (y β)) ∧
        ∀ α β γ, rL α β → rL β γ → f (y α) (y β) (y γ) = c α β := by
  let L := (Order.succ μ).out
  have hL : #L = Order.succ μ := Cardinal.mk_out _
  obtain ⟨rL, hrL, htL⟩ := Cardinal.exists_ord_eq L
  let M_idx := μ.out
  have hMidx : #M_idx = μ := Cardinal.mk_out _
  have h2μ : ℵ₀ ≤ (2 : Cardinal.{0}) ^ μ := hμ.trans (Cardinal.cantor μ).le
  have hK_ne : Nonempty K := Cardinal.mk_ne_zero_iff.mp
    (hK ▸ ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_pos h2μ) (Order.le_succ _)))
  classical
  let k₀ : K := Classical.choice hK_ne
  let stepCl (U : Set K) : Set K :=
    insert k₀ U ∪ Set.range fun p : (M_idx → U) × (M_idx × M_idx → Fin 4) =>
      if h : ∃ x : K, (∀ i, rK (p.1 i).val x) ∧
          (∀ i j, rK (p.1 i).val (p.1 j).val → f (p.1 i).val (p.1 j).val x = p.2 (i, j))
      then Classical.choose h
      else k₀
  have hstep_card : ∀ U : Set K, #U ≤ (2 : Cardinal.{0}) ^ μ →
      #(stepCl U) ≤ (2 : Cardinal.{0}) ^ μ := fun U hU => by
    refine (Cardinal.mk_union_le _ _).trans ?_
    have hU' : #((insert k₀ U : Set K)) ≤ (2 : Cardinal.{0}) ^ μ :=
      Cardinal.mk_insert_le.trans ((add_le_add hU le_rfl).trans
        (by rw [Cardinal.add_eq_left h2μ (Cardinal.one_le_aleph0.trans h2μ)]))
    have hR : #(Set.range fun p : (M_idx → U) × (M_idx × M_idx → Fin 4) =>
        if h : ∃ x : K, (∀ i, rK (p.1 i).val x) ∧
            (∀ i j, rK (p.1 i).val (p.1 j).val → f (p.1 i).val (p.1 j).val x = p.2 (i, j))
        then Classical.choose h
        else k₀) ≤ (2 : Cardinal.{0}) ^ μ := by
      refine Cardinal.mk_range_le.trans ?_
      simp only [Cardinal.mk_prod, Cardinal.mk_arrow, Cardinal.lift_id, hMidx,
        Cardinal.mul_eq_self hμ, Cardinal.mk_fin]
      have h1 : #U ^ μ ≤ (2 : Cardinal.{0}) ^ μ := by
        refine (Cardinal.power_le_power_right hU).trans ?_
        rw [← Cardinal.power_mul, Cardinal.mul_eq_self hμ]
      have h2 : (4 : Cardinal.{0}) ^ μ ≤ (2 : Cardinal.{0}) ^ μ := by
        have h4le : (4 : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ μ :=
          (calc (4 : Cardinal.{0}) = 1 + 1 + 1 + 1 := by norm_num
            _ ≤ ℵ₀ + ℵ₀ + ℵ₀ + ℵ₀ := by gcongr <;> exact Cardinal.one_le_aleph0
            _ = ℵ₀ := by simp only [Cardinal.aleph0_add_aleph0]).trans h2μ
        refine (Cardinal.power_le_power_right h4le).trans ?_
        rw [← Cardinal.power_mul, Cardinal.mul_eq_self hμ]
      exact (mul_le_mul' h1 h2).trans (by rw [Cardinal.mul_eq_self h2μ])
    exact (add_le_add hU' hR).trans (by rw [Cardinal.add_eq_self h2μ])
  let M : L → Set K := hrL.wf.fix fun α ih => stepCl (⋃ β : {β : L // rL β α}, ih β.val β.property)
  have hM_eq : ∀ α : L, M α = stepCl (⋃ β : {β : L // rL β α}, M β.val) := fun α => by
    conv_lhs => unfold M; rw [WellFounded.fix_eq]
  have hM_card : ∀ α : L, #(M α) ≤ (2 : Cardinal.{0}) ^ μ := fun α => by
    induction α using hrL.wf.induction with
    | h α ih =>
      rw [hM_eq α]
      apply hstep_card
      refine Cardinal.mk_iUnion_le_sum_mk.trans ?_
      refine (Cardinal.sum_le_sum _ (fun _ => (2 : Cardinal.{0}) ^ μ)
        (fun β : {β : L // rL β α} => ih β.val β.property)).trans ?_
      simp only [Cardinal.sum_const, Cardinal.lift_id]
      have hleL : #{β : L // rL β α} ≤ (2 : Cardinal.{0}) ^ μ :=
        (Cardinal.mk_le_of_injective Subtype.val_injective).trans
          (hL ▸ Order.succ_le_of_lt (Cardinal.cantor μ))
      exact (mul_le_mul' hleL le_rfl).trans (by rw [Cardinal.mul_eq_self h2μ])
  let Mtot : Set K := ⋃ α : L, M α
  have hMtot_card : #Mtot ≤ (2 : Cardinal.{0}) ^ μ := by
    refine Cardinal.mk_iUnion_le_sum_mk.trans ?_
    refine (Cardinal.sum_le_sum _ (fun _ => (2 : Cardinal.{0}) ^ μ) hM_card).trans ?_
    simp only [Cardinal.sum_const, Cardinal.lift_id, hL]
    exact (mul_le_mul' (Order.succ_le_of_lt (Cardinal.cantor μ)) le_rfl).trans
      (by rw [Cardinal.mul_eq_self h2μ])
  have hk₀_in : k₀ ∈ Mtot := by
    obtain ⟨α₀⟩ := Cardinal.mk_ne_zero_iff.mp
      (hL ▸ ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_pos hμ) (Order.le_succ _)))
    exact Set.mem_iUnion.mpr ⟨α₀, by rw [hM_eq α₀]; exact Or.inl (Or.inl rfl)⟩
  obtain ⟨z, hz⟩ := exists_strict_upper_bound hrK htK ((2 : Cardinal.{0}) ^ μ) h2μ hK hMtot_card
  have hpick : ∀ (α : L) (prev : ∀ β, rL β α → {x : K // x ∈ Mtot}),
      ∃ x : {x : K // x ∈ Mtot},
        (∀ β (hβ : rL β α), rK (prev β hβ).val x.val) ∧
        (∀ β (hβ : rL β α) γ (hγ : rL γ α), rK (prev β hβ).val (prev γ hγ).val →
          f (prev β hβ).val (prev γ hγ).val x.val = f (prev β hβ).val (prev γ hγ).val z) := by
    intro α prev
    by_cases hne : ({β : L | rL β α}).Nonempty
    · have hsub_lt : #{β : L // rL β α} ≤ μ := by
        have hlt_ord : Ordinal.typein rL α < (#L).ord := by
          rw [htL]; exact Ordinal.typein_lt_type rL α
        have : #{β : L // rL β α} < Order.succ μ := by
          rw [← hL, ← Ordinal.card_typein (r := rL) α]; exact Cardinal.lt_ord.mp hlt_ord
        exact Order.lt_succ_iff.mp this
      have : Nonempty {β : L // rL β α} := hne.to_subtype
      obtain ⟨σ, hσ⟩ := exists_surj_of_le (hMidx ▸ hsub_lt : #{β : L // rL β α} ≤ #M_idx)
      have hidx : ∀ β : {β : L // rL β α}, ∃ γ : L, (prev β.val β.property).val ∈ M γ := fun β =>
        Set.mem_iUnion.mp (prev β.val β.property).property
      choose γOf hγOf using hidx
      have hγ_le : #(Set.range γOf) ≤ μ := Cardinal.mk_range_le.trans hsub_lt
      obtain ⟨α₀, hα₀⟩ := exists_strict_upper_bound hrL htL μ hμ hL hγ_le
      let U := ⋃ β : {β : L // rL β α₀}, M β.val
      have hφ_in : ∀ i : M_idx, (prev (σ i).val (σ i).property).val ∈ U := fun i =>
        Set.mem_iUnion.mpr ⟨⟨γOf (σ i), hα₀ _ ⟨σ i, rfl⟩⟩, hγOf (σ i)⟩
      let φ : M_idx → U := fun i => ⟨(prev (σ i).val (σ i).property).val, hφ_in i⟩
      let ψ : M_idx × M_idx → Fin 4 := fun q => f (φ q.1).val (φ q.2).val z
      have hex : ∃ x : K, (∀ i, rK (φ i).val x) ∧
          (∀ i j, rK (φ i).val (φ j).val → f (φ i).val (φ j).val x = ψ (i, j)) :=
        ⟨z, fun i => hz _ (prev (σ i).val (σ i).property).property, fun _ _ _ => rfl⟩
      let x := Classical.choose hex
      have hxspec := Classical.choose_spec hex
      have hxM : x ∈ M α₀ := by
        rw [hM_eq α₀]
        refine Or.inr ⟨(φ, ψ), ?_⟩
        simp only [dite_eq_left hex, x]
      refine ⟨⟨x, Set.mem_iUnion.mpr ⟨α₀, hxM⟩⟩, fun β hβ => ?_, fun β hβ γ hγ hlt => ?_⟩
      · obtain ⟨i, hi⟩ := hσ ⟨β, hβ⟩
        have heqi : (φ i).val = (prev β hβ).val := by simp only [hi, φ]
        exact heqi ▸ hxspec.1 i
      · obtain ⟨i, hi⟩ := hσ ⟨β, hβ⟩
        obtain ⟨j, hj⟩ := hσ ⟨γ, hγ⟩
        have heqi : (φ i).val = (prev β hβ).val := by simp only [hi, φ]
        have heqj : (φ j).val = (prev γ hγ).val := by simp only [hj, φ]
        have h := hxspec.2 i j (by rw [heqi, heqj]; exact hlt)
        simpa only [ψ, heqi, heqj] using h
    · exact ⟨⟨k₀, hk₀_in⟩, fun β hβ => (hne ⟨β, hβ⟩).elim, fun β hβ => (hne ⟨β, hβ⟩).elim⟩
  let ySub : L → {x : K // x ∈ Mtot} := hrL.wf.fix fun α ih => Classical.choose (hpick α ih)
  have hySub : ∀ α : L, (∀ β, rL β α → rK (ySub β).val (ySub α).val) ∧
      (∀ β, rL β α → ∀ γ, rL γ α → rK (ySub β).val (ySub γ).val →
        f (ySub β).val (ySub γ).val (ySub α).val = f (ySub β).val (ySub γ).val z) := fun α => by
    have hsp := Classical.choose_spec (hpick α (fun β _ => ySub β))
    have heq : ySub α = Classical.choose (hpick α (fun β _ => ySub β)) := by
      conv_lhs => unfold ySub; rw [WellFounded.fix_eq]
    rw [heq]; exact hsp
  have : IsWellOrder L rL := hrL
  exact ⟨L, rL, hrL, htL, hL, fun α => (ySub α).val, fun α β => f (ySub α).val (ySub β).val z,
    fun α β h => (hySub β).1 α h,
    fun α β γ hαβ hβγ => (hySub γ).2 α (trans_of rL hαβ hβγ) β hβγ ((hySub β).1 α hαβ)⟩

/-- Hajnal–Juhász (1967) in ZFC, specialized under CH (`𝔠 = ℵ₁`): every regular `T₁` space of
countable spread has cardinality `≤ 2^{2^{ℵ₀}} = 2^{ℵ₁}` (`TBE-OP-0518`). -/
theorem hajnalJuhaszCountableSpreadT3CardLeExpAlephOne_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    CardinalInvariantsAndPartitions.HajnalJuhaszCountableSpreadT3CardLeExpAlephOne := by
  intro X _ hReg hT1 hsp
  have hT2 : T2Space X := inferInstance
  rw [← hch, ← Cardinal.two_power_aleph0]
  by_contra hgt
  have hKle : Order.succ ((2 : Cardinal.{0}) ^ 𝔠) ≤ #X := by
    rw [Cardinal.two_power_aleph0] at hgt
    exact Order.succ_le_of_lt (lt_of_not_ge hgt)
  let K := (Order.succ ((2 : Cardinal.{0}) ^ 𝔠)).out
  have hK : #K = Order.succ ((2 : Cardinal.{0}) ^ 𝔠) := Cardinal.mk_out _
  obtain ⟨rK, hrK, htK⟩ := Cardinal.exists_ord_eq K
  obtain ⟨emb⟩ := (Cardinal.le_def K X).mp (hK.symm ▸ hKle)
  have : IsWellOrder K rK := hrK
  have hsep : ∀ a b : K, rK a b →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ emb a ∈ U ∧ emb b ∈ V ∧ Disjoint U V := fun a b hab =>
    t2_separation (fun h => irrefl_of rK a (emb.injective h ▸ hab))
  classical
  let Uof (a b : K) : Set X := if h : rK a b then Classical.choose (hsep a b h) else ∅
  let Vof (a b : K) : Set X :=
    if h : rK a b then Classical.choose (Classical.choose_spec (hsep a b h)) else ∅
  have hUV : ∀ a b : K, rK a b →
      IsOpen (Uof a b) ∧ IsOpen (Vof a b) ∧ emb a ∈ Uof a b ∧ emb b ∈ Vof a b ∧
        Disjoint (Uof a b) (Vof a b) := fun a b hab => by
    simp only [Uof, Vof, dite_eq_left hab]
    exact Classical.choose_spec (Classical.choose_spec (hsep a b hab))
  let col : K → K → K → Fin 4 := fun a b c =>
    if emb a ∈ Vof b c then (if emb c ∈ Uof a b then 3 else 2)
    else (if emb c ∈ Uof a b then 1 else 0)
  have h𝔠inf : ℵ₀ ≤ 𝔠 := Cardinal.aleph0_lt_continuum.le
  obtain ⟨L, rL, hrL, htL, hL, y₁, c₁, hy₁_mono, hy₁_col⟩ :=
    erdos_rado_step_triples 𝔠 h𝔠inf hrK htK hK col
  have hL' : #L = Order.succ ((2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0})) := by
    rw [hL, Cardinal.two_power_aleph0]
  obtain ⟨M, rM, hrM, htM, hM, y₂, c₂, hy₂_mono, hy₂_col⟩ :=
    erdos_rado_step_pairs ℵ₀ le_rfl hrL htL hL' c₁
  have hM_unc : ℵ₁ ≤ #M := by rw [hM, Cardinal.succ_aleph0]
  have hM_inf : ∃ k : Fin 4, ℵ₁ ≤ #{m : M | c₂ m = k} := by
    by_contra hall
    push Not at hall
    have hle0 : ∀ k : Fin 4, #{m : M | c₂ m = k} ≤ ℵ₀ := fun k =>
      Order.lt_succ_iff.mp (by rw [Cardinal.succ_aleph0]; exact hall k)
    have hcov : (Set.univ : Set M) ⊆ ⋃ k : Fin 4, {m : M | c₂ m = k} := fun m _ =>
      Set.mem_iUnion.mpr ⟨c₂ m, rfl⟩
    have hMle : #M ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ]
      refine (Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_iUnion_le_sum_mk.trans ?_)
      refine (Cardinal.sum_le_sum _ (fun _ => ℵ₀) hle0).trans ?_
      simp only [Cardinal.sum_const, Cardinal.lift_id, Cardinal.mk_fintype, Fintype.card_fin]
      have h4le : (4 : Cardinal.{0}) ≤ ℵ₀ := by
        calc (4 : Cardinal.{0}) = 1 + 1 + 1 + 1 := by norm_num
          _ ≤ ℵ₀ + ℵ₀ + ℵ₀ + ℵ₀ := by gcongr <;> exact Cardinal.one_le_aleph0
          _ = ℵ₀ := by simp only [Cardinal.aleph0_add_aleph0]
      exact (mul_le_mul' h4le le_rfl).trans (by rw [Cardinal.mul_eq_self le_rfl])
    exact not_lt_of_ge hMle (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one hM_unc)
  obtain ⟨k₀, hk₀⟩ := hM_inf
  let H := {m : M // c₂ m = k₀}
  let rH : H → H → Prop := fun a b => rM a.val b.val
  have : IsWellOrder M rM := hrM
  have : IsTrans H rH := ⟨fun _ _ _ h1 h2 => trans_of rM h1 h2⟩
  have hH_gt : ∀ S : Set H, #S ≤ ℵ₀ → ∃ z : H, ∀ s ∈ S, rH s z := fun S hS => by
    by_contra hnone
    push Not at hnone
    have hcov : (Set.univ : Set H) ⊆ ⋃ s : S, {w : H | rH w s.val ∨ w = s.val} := fun z _ => by
      obtain ⟨s, hsS, hnot⟩ := hnone z
      refine Set.mem_iUnion.mpr ⟨⟨s, hsS⟩, ?_⟩
      rcases trichotomous_of rM s.val z.val with hlt | heq | hgt
      · exact (hnot hlt).elim
      · exact Or.inr (Subtype.ext heq).symm
      · exact Or.inl hgt
    have hseg : ∀ s : S, #{w : H | rH w s.val ∨ w = s.val} ≤ ℵ₀ := fun s => by
      have hlt_ord : Ordinal.typein rM s.val.val < (#M).ord := by
        rw [htM]; exact Ordinal.typein_lt_type rM s.val.val
      have hcard : #{w : M | rM w s.val.val} < Order.succ ℵ₀ := by
        change #{w : M // rM w s.val.val} < Order.succ ℵ₀
        rw [← hM, ← Ordinal.card_typein (r := rM) s.val.val]; exact Cardinal.lt_ord.mp hlt_ord
      have hle1 : #{w : M | rM w s.val.val} ≤ ℵ₀ := Order.lt_succ_iff.mp hcard
      have hinj : Injective (fun w : {w : H | rH w s.val} =>
          (⟨w.val.val, w.property⟩ : {w : M | rM w s.val.val})) := fun a b h => by
        dsimp only at h
        exact Subtype.ext (Subtype.ext (Subtype.mk.inj h))
      have hle2 : #{w : H | rH w s.val} ≤ ℵ₀ := (Cardinal.mk_le_of_injective hinj).trans hle1
      have heq : {w : H | rH w s.val ∨ w = s.val} = insert s.val {w : H | rH w s.val} := by
        ext w; simp only [mem_ofPred_eq, mem_insert_iff, or_comm]
      rw [heq]
      exact Cardinal.mk_insert_le.trans ((add_le_add hle2 le_rfl).trans (by simp))
    have hHle : #H ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ]
      refine (Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_iUnion_le_sum_mk.trans ?_)
      refine (Cardinal.sum_le_sum _ (fun _ => ℵ₀) hseg).trans ?_
      simp only [Cardinal.sum_const, Cardinal.lift_id]
      exact (mul_le_mul' hS le_rfl).trans (by simp only [Std.le_refl, Cardinal.mul_aleph0_eq])
    exact not_lt_of_ge hHle (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one hk₀)
  -- Build a strictly increasing triple-sequence `(a_α < b_α < d_α)` in `H` for `α : OmegaOne`
  have hchain_step : ∀ (α : TopologyByExample.OmegaOne)
      (prev : ∀ β < α, H × H × H),
      ∃ t : H × H × H, rH t.1 t.2.1 ∧ rH t.2.1 t.2.2 ∧
        ∀ β (hβ : β < α), rH (prev β hβ).2.2 t.1 := by
    intro α prev
    have hIio := TopologyByExample.OmegaOne.countable_Iio α
    have : Countable (Set.Iio α) := hIio.to_subtype
    let S : Set H := Set.range fun β : Set.Iio α => (prev β.val β.property).2.2
    have hSc : #S ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr (Set.countable_range _)
    obtain ⟨a, ha⟩ := hH_gt S hSc
    obtain ⟨b, hb⟩ := hH_gt {a} (by simp)
    obtain ⟨d, hd⟩ := hH_gt {b} (by simp)
    exact ⟨(a, b, d), hb a rfl, hd b rfl, fun β hβ => ha _ ⟨⟨β, hβ⟩, rfl⟩⟩
  let tri : TopologyByExample.OmegaOne → H × H × H :=
    WellFoundedLT.fix fun α ih => Classical.choose (hchain_step α ih)
  have htri : ∀ α : TopologyByExample.OmegaOne,
      rH (tri α).1 (tri α).2.1 ∧ rH (tri α).2.1 (tri α).2.2 ∧
      ∀ β < α, rH (tri β).2.2 (tri α).1 := fun α => by
    have hsp := Classical.choose_spec (hchain_step α (fun β _ => tri β))
    have heq : tri α = Classical.choose (hchain_step α (fun β _ => tri β)) := by
      conv_lhs => unfold tri; rw [WellFoundedLT.fix_eq]
    rw [heq]; exact hsp
  let pt (h : H) : K := y₁ (y₂ h.val)
  have hpt_mono : ∀ u v : H, rH u v → rK (pt u) (pt v) := fun u v huv =>
    hy₁_mono _ _ (hy₂_mono _ _ huv)
  have hhom : ∀ u v w : H, rH u v → rH v w → col (pt u) (pt v) (pt w) = k₀ :=
    fun u v w huv hvw => by
    rw [hy₁_col _ _ _ (hy₂_mono _ _ huv) (hy₂_mono _ _ hvw), hy₂_col _ _ huv, u.property]
  let D : Set X := Set.range fun α : TopologyByExample.OmegaOne => emb (pt (tri α).2.1)
  have hD_inj : Injective (fun α : TopologyByExample.OmegaOne => emb (pt (tri α).2.1)) := by
    intro α β h
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · have h1 : rH (tri α).2.1 (tri β).2.1 :=
        trans_of rH (htri α).2.1 (trans_of rH ((htri β).2.2 α hlt) (htri β).1)
      exact (irrefl_of rK _ (emb.injective h ▸ hpt_mono _ _ h1)).elim
    · rfl
    · have h1 : rH (tri β).2.1 (tri α).2.1 :=
        trans_of rH (htri β).2.1 (trans_of rH ((htri α).2.2 β hgt) (htri α).1)
      exact (irrefl_of rK _ (emb.injective h.symm ▸ hpt_mono _ _ h1)).elim
  have hD_disc : IsDiscrete D := by
    rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, ⟨α, rfl⟩⟩
    let a := (tri α).1
    let b := (tri α).2.1
    let d := (tri α).2.2
    have hab : rH a b := (htri α).1
    have hbd : rH b d := (htri α).2.1
    have hW : ∃ W : Set X, IsOpen W ∧ emb (pt b) ∈ W ∧
        ∀ β : TopologyByExample.OmegaOne, β ≠ α → emb (pt (tri β).2.1) ∉ W := by
      let W := Vof (pt a) (pt b) ∩ Uof (pt b) (pt d)
      have hWo : IsOpen W := (hUV _ _ (hpt_mono _ _ hab)).2.1.inter (hUV _ _ (hpt_mono _ _ hbd)).1
      have hbW : emb (pt b) ∈ W :=
        ⟨(hUV _ _ (hpt_mono _ _ hab)).2.2.2.1, (hUV _ _ (hpt_mono _ _ hbd)).2.2.1⟩
      refine ⟨W, hWo, hbW, fun β hβα hmW => ?_⟩
      rcases lt_or_gt_of_ne hβα with hlt | hgt
      · have hβa : rH (tri β).2.1 a := trans_of rH (htri β).2.1 ((htri α).2.2 β hlt)
        have hβb : rH (tri β).2.1 b := trans_of rH hβa hab
        have hcol1 := hhom (tri β).2.1 a b hβa hab
        have hcol2 := hhom (tri β).2.1 b d hβb hbd
        have h1 : emb (pt (tri β).2.1) ∈ Vof (pt a) (pt b) := hmW.1
        have h2 : emb (pt (tri β).2.1) ∈ Uof (pt b) (pt d) := hmW.2
        have hnot2 : emb (pt (tri β).2.1) ∉ Vof (pt b) (pt d) := fun hv =>
          Set.disjoint_left.mp (hUV _ _ (hpt_mono _ _ hbd)).2.2.2.2 h2 hv
        dsimp only [col] at hcol1 hcol2
        simp only [h1, ↓reduceIte] at hcol1
        simp only [hnot2, ↓reduceIte] at hcol2
        split_ifs at hcol1 hcol2 <;> omega
      · have hdβ : rH d (tri β).2.1 := trans_of rH ((htri β).2.2 α hgt) (htri β).1
        have hbβ : rH b (tri β).2.1 := trans_of rH hbd hdβ
        have hcol1 := hhom b d (tri β).2.1 hbd hdβ
        have hcol2 := hhom a b (tri β).2.1 hab hbβ
        have h1 : emb (pt (tri β).2.1) ∈ Uof (pt b) (pt d) := hmW.2
        have h2 : emb (pt (tri β).2.1) ∈ Vof (pt a) (pt b) := hmW.1
        have hnot2 : emb (pt (tri β).2.1) ∉ Uof (pt a) (pt b) := fun hu =>
          Set.disjoint_left.mp (hUV _ _ (hpt_mono _ _ hab)).2.2.2.2 hu h2
        dsimp only [col] at hcol1 hcol2
        simp only [h1, ↓reduceIte] at hcol1
        simp only [hnot2, ↓reduceIte] at hcol2
        split_ifs at hcol1 hcol2 <;> omega
    obtain ⟨W, hWo, hbW, hWmiss⟩ := hW
    refine isOpen_induced_iff.mpr ⟨W, hWo, ?_⟩
    ext ⟨_, ⟨β, rfl⟩⟩
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · intro hm
      by_contra hne
      exact hWmiss β (fun h => hne (Subtype.ext (congrArg (fun γ => emb (pt (tri γ).2.1)) h))) hm
    · intro hEq
      have hval : emb (pt (tri β).2.1) = emb (pt (tri α).2.1) := congrArg Subtype.val hEq
      rwa [hval]
  have hD_card : #D = ℵ₁ := by
    rw [Cardinal.mk_range_eq _ hD_inj, mk_omegaOne]
  have hle : ℵ₁ ≤ topSpread X := by
    have hbdd : BddAbove {κ : Cardinal.{0} | ∃ D' : Set X, IsDiscrete D' ∧ #D' = κ} :=
      ⟨#X, by rintro κ ⟨D', _, rfl⟩; exact Cardinal.mk_le_of_injective Subtype.val_injective⟩
    exact le_csSup hbdd ⟨D, hD_disc, hD_card⟩
  exact not_lt_of_ge (hle.trans hsp) Cardinal.aleph0_lt_aleph_one

/-! ### Part 3: Local tightness of `ℕ*` under CH (`TBE-OP-0759`) -/

private theorem exists_free_ultrafilter_mem {A : Set ℕ} (hA : A.Infinite) :
    ∃ q : BetaNatRemainder, A ∈ q.val := by
  let F : Filter ℕ := Filter.cofinite ⊓ Filter.principal A
  have hne : F.NeBot := by
    rw [Filter.inf_principal_neBot_iff]
    intro s hs
    have hsc : sᶜ.Finite := Filter.mem_cofinite.mp hs
    obtain ⟨n, hnA, hns⟩ := (hA.sdiff hsc).nonempty
    exact ⟨n, by by_contra h; exact hns h, hnA⟩
  let u : Ultrafilter ℕ := Ultrafilter.of F
  have hu_free : SetTheory.IsFreeUltrafilter u :=
    (Ultrafilter.of_le F).trans inf_le_left
  refine ⟨⟨u, hu_free⟩, Ultrafilter.of_le F (Filter.mem_inf_of_right (Filter.mem_principal_self A))⟩

private theorem infinite_of_mem_free {p : BetaNatRemainder} {A : Set ℕ} (hA : A ∈ p.val) :
    A.Infinite := fun hfin => by
  have hcf : Aᶜ ∈ Filter.cofinite := by rw [Filter.mem_cofinite, compl_compl]; exact hfin
  exact Ultrafilter.compl_mem_iff_notMem.mp (p.property hcf) hA

/-- Every point `p ∈ ℕ*` has uncountable local tightness in `ℕ*` (ZFC). -/
private theorem aleph_one_le_local_tightness_betaNatRemainder (p : BetaNatRemainder) :
    ℵ₁ ≤ sInf {κ : Cardinal.{0} | ∀ A : Set BetaNatRemainder, p ∈ closure A →
      ∃ B ⊆ A, #B ≤ κ ∧ p ∈ closure B} := by
  have hne : ({κ : Cardinal.{0} | ∀ A : Set BetaNatRemainder, p ∈ closure A →
      ∃ B ⊆ A, #B ≤ κ ∧ p ∈ closure B}).Nonempty :=
    ⟨#BetaNatRemainder, fun A hA =>
      ⟨A, Subset.rfl, Cardinal.mk_le_of_injective Subtype.val_injective, hA⟩⟩
  refine le_csInf hne ?_
  intro κ hκ
  by_contra hlt
  push Not at hlt
  have hκ0 : κ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
  have hct : ∀ A : Set BetaNatRemainder, p ∈ closure A →
      ∃ B ⊆ A, B.Countable ∧ p ∈ closure B := fun A hA =>
    let ⟨B, hBA, hBcard, hpB⟩ := hκ A hA
    ⟨B, hBA, Cardinal.le_aleph0_iff_set_countable.mp (hBcard.trans hκ0), hpB⟩
  let clop (S : Set ℕ) : Set BetaNatRemainder := {u : BetaNatRemainder | S ∈ u.val}
  have hclop_open : ∀ S : Set ℕ, IsOpen (clop S) := fun S =>
    (ultrafilter_isOpen_basic S).preimage continuous_subtypeVal
  have hclop_closed : ∀ S : Set ℕ, IsClosed (clop S) := fun S =>
    (ultrafilter_isClosed_basic S).preimage continuous_subtypeVal
  have hclop_base : ∀ (u : BetaNatRemainder) (U : Set BetaNatRemainder), IsOpen U → u ∈ U →
      ∃ S ∈ u.val, clop S ⊆ U := fun u U hUo huU => by
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨_, ⟨S, rfl⟩, huS, hSW⟩ :=
      ultrafilterBasis_is_basis.exists_subset_of_mem_open huU hWo
    exact ⟨S, huS, fun v hv => hSW hv⟩
  by_cases hP : ∀ (f : ℕ → Set ℕ), (∀ n, f n ∈ p.val) →
      ∃ S ∈ p.val, clop S ⊆ ⋂ n, clop (f n)
  · -- Case 1: `p` is a P-point; `A = ℕ* \ {p}` has `p ∈ cl A`, `p ∉ cl B` for countable `B`.
    let A : Set BetaNatRemainder := {u | u ≠ p}
    have hpA : p ∈ closure A := by
      rw [mem_closure_iff]
      intro U hUo hpU
      obtain ⟨S, hSp, hSU⟩ := hclop_base p U hUo hpU
      have hSinf : S.Infinite := infinite_of_mem_free hSp
      let e := Nat.nth (· ∈ S)
      have he_mono : StrictMono e := Nat.nth_strictMono hSinf
      let S₀ : Set ℕ := Set.range (fun k => e (2 * k))
      let S₁ : Set ℕ := Set.range (fun k => e (2 * k + 1))
      have hS₀_inf : S₀.Infinite := Set.infinite_range_of_injective
        (fun a b h => by have := he_mono.injective h; omega)
      have hS₁_inf : S₁.Infinite := Set.infinite_range_of_injective
        (fun a b h => by have := he_mono.injective h; omega)
      have hS₀_sub : S₀ ⊆ S := by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hSinf _
      have hS₁_sub : S₁ ⊆ S := by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hSinf _
      have hdisj : Disjoint S₀ S₁ := Set.disjoint_left.mpr fun _ ⟨a, ha⟩ ⟨b, hb⟩ => by
        have := he_mono.injective (ha.trans hb.symm); omega
      by_cases h0 : S₀ ∈ p.val
      · obtain ⟨q, hq⟩ := exists_free_ultrafilter_mem hS₁_inf
        have hqne : q ≠ p := fun hEq => by
          rw [hEq] at hq
          obtain ⟨n, hn0, hn1⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem h0 hq)
          exact Set.disjoint_left.mp hdisj hn0 hn1
        exact ⟨q, hSU (Filter.mem_of_superset hq hS₁_sub), hqne⟩
      · obtain ⟨q, hq⟩ := exists_free_ultrafilter_mem hS₀_inf
        have hqne : q ≠ p := fun hEq => h0 (hEq ▸ hq)
        exact ⟨q, hSU (Filter.mem_of_superset hq hS₀_sub), hqne⟩
    obtain ⟨B, hBA, hBcnt, hpB⟩ := hct A hpA
    by_cases hBne : B.Nonempty
    · have : Countable B := hBcnt.to_subtype
      have : Nonempty B := hBne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat B
      have hsep : ∀ n : ℕ, ∃ S ∈ p.val, S ∉ (e n).val.val := fun n => by
        have hne_u : (e n).val.val ≠ p.val := fun h => hBA (e n).property (Subtype.ext h)
        by_contra hall; push Not at hall
        exact hne_u (Ultrafilter.ext fun S =>
          ⟨fun hS => by
            by_contra hnot
            exact Ultrafilter.compl_mem_iff_notMem.mp
              (hall Sᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hnot)) hS,
          fun hS => hall S hS⟩)
      choose f hf_in hf_out using hsep
      obtain ⟨S, hSp, hSsub⟩ := hP f hf_in
      obtain ⟨q, hqS, hqB⟩ := mem_closure_iff.mp hpB (clop S) (hclop_open S) hSp
      obtain ⟨n, hn⟩ := he ⟨q, hqB⟩
      have hqfn : f n ∈ q.val := Set.mem_iInter.mp (hSsub hqS) n
      have hEq : (e n).val = q := congrArg Subtype.val hn
      exact hf_out n (hEq ▸ hqfn)
    · rw [Set.not_nonempty_iff_eq_empty.mp hBne, closure_empty] at hpB
      exact hpB
  · -- Case 2: `p` is not a P-point; separate `A = int G` and `U = ℕ* \ G` (open `F_σ`).
    push Not at hP
    obtain ⟨f, hfp, hGnot⟩ := hP
    let G : Set BetaNatRemainder := ⋂ n, clop (f n)
    let U : Set BetaNatRemainder := ⋃ n, clop (f n)ᶜ
    have hpU : p ∈ closure U := by
      rw [mem_closure_iff]
      intro V hVo hpV
      obtain ⟨S, hSp, hSV⟩ := hclop_base p V hVo hpV
      have hnot_sub : ¬ clop S ⊆ G := hGnot S hSp
      rw [Set.not_subset] at hnot_sub
      obtain ⟨q, hqS, hqG⟩ := hnot_sub
      refine ⟨q, hSV hqS, ?_⟩
      simp only [G, mem_iInter] at hqG
      push Not at hqG
      obtain ⟨n, hn⟩ := hqG
      exact Set.mem_iUnion.mpr ⟨n, Ultrafilter.compl_mem_iff_notMem.mpr hn⟩
    let A : Set BetaNatRemainder := interior G
    have hpA : p ∈ closure A := by
      rw [mem_closure_iff]
      intro V hVo hpV
      obtain ⟨S, hSp, hSV⟩ := hclop_base p V hVo hpV
      have hpick : ∀ n : ℕ, ∃ d : ℕ, n ≤ d ∧ d ∈ S ∧ ∀ k ≤ n, d ∈ f k := fun n => by
        have hmem : S ∩ (⋂ k ∈ Finset.range (n + 1), f k) ∈ p.val := by
          refine Filter.inter_mem hSp ?_
          rw [Filter.biInter_finset_mem]
          exact fun k _ => hfp k
        have hinf : (S ∩ ⋂ k ∈ Finset.range (n + 1), f k).Infinite := infinite_of_mem_free hmem
        obtain ⟨d, hd, hdn⟩ := (hinf.sdiff (Set.finite_lt_nat n)).nonempty
        refine ⟨d, le_of_not_gt hdn, hd.1, fun k hk => ?_⟩
        exact Set.mem_iInter₂.mp hd.2 k (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))
      choose d hdge hdS hdf using hpick
      let D : Set ℕ := Set.range d
      have hDinf : D.Infinite := Set.infinite_of_forall_exists_gt fun m =>
        ⟨d (m + 1), ⟨m + 1, rfl⟩, Nat.lt_of_succ_le (hdge (m + 1))⟩
      have hDsub : clop D ⊆ clop S ∩ G := fun q hqD => by
        refine ⟨Filter.mem_of_superset hqD (by rintro _ ⟨n, rfl⟩; exact hdS n),
          Set.mem_iInter.mpr fun k => ?_⟩
        have hfin : (D \ f k).Finite := by
          refine ((Finset.range k).finite_toSet.image d).subset ?_
          rintro _ ⟨⟨n, rfl⟩, hnot⟩
          refine ⟨n, Finset.mem_coe.mpr (Finset.mem_range.mpr ?_), rfl⟩
          by_contra hge; exact hnot (hdf n k (le_of_not_gt hge))
        have hfc : (D \ f k)ᶜ ∈ q.val := by
          by_contra hnot
          have hmem : D \ f k ∈ q.val :=
            (Ultrafilter.mem_or_compl_mem q.val (D \ f k)).resolve_right hnot
          exact infinite_of_mem_free hmem hfin
        exact Filter.mem_of_superset (Filter.inter_mem hqD hfc) fun x ⟨hxD, hxn⟩ => by
          by_contra hx; exact hxn ⟨hxD, hx⟩
      obtain ⟨q, hqD⟩ := exists_free_ultrafilter_mem hDinf
      exact ⟨q, hSV (hDsub hqD).1,
        mem_interior.mpr ⟨clop D, fun u hu => (hDsub hu).2, hclop_open D, hqD⟩⟩
    obtain ⟨B, hBA, hBcnt, hpB⟩ := hct A hpA
    by_cases hBne : B.Nonempty
    · have : Countable B := hBcnt.to_subtype
      have : Nonempty B := hBne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat B
      have hEex : ∀ n : ℕ, ∃ E ∈ (e n).val.val, clop E ⊆ G := fun n => by
        obtain ⟨E, hEn, hEG⟩ := hclop_base (e n).val A isOpen_interior (hBA (e n).property)
        exact ⟨E, hEn, hEG.trans interior_subset⟩
      choose E hE_in hE_sub using hEex
      have hEF_fin : ∀ i j : ℕ, (E i ∩ (f j)ᶜ).Finite := fun i j => by
        by_contra hinf
        obtain ⟨q, hq⟩ := exists_free_ultrafilter_mem hinf
        have h1 : q ∈ G := hE_sub i (Filter.mem_of_superset hq Set.inter_subset_left)
        have h2 : f j ∈ q.val := Set.mem_iInter.mp h1 j
        have h3 : (f j)ᶜ ∈ q.val := Filter.mem_of_superset hq Set.inter_subset_right
        exact Ultrafilter.compl_mem_iff_notMem.mp h3 h2
      let E' (i : ℕ) : Set ℕ := E i \ ⋃ j ∈ Finset.range (i + 1), (f j)ᶜ
      let F' (j : ℕ) : Set ℕ := (f j)ᶜ \ ⋃ i ∈ Finset.range (j + 1), E i
      let S : Set ℕ := ⋃ i : ℕ, E' i
      have hBsub : B ⊆ clop S := fun q hqB => by
        obtain ⟨i, hi⟩ := he ⟨q, hqB⟩
        have hEq : (e i).val = q := congrArg Subtype.val hi
        have hEi : E i ∈ q.val := hEq ▸ hE_in i
        have hfin : (E i \ E' i).Finite := by
          have hsub : E i \ E' i ⊆ ⋃ j ∈ Finset.range (i + 1), E i ∩ (f j)ᶜ := by
            intro x ⟨hxE, hxn⟩
            have hmem : x ∈ ⋃ j ∈ Finset.range (i + 1), (f j)ᶜ := by
              by_contra hno; exact hxn ⟨hxE, hno⟩
            obtain ⟨j, hj, hxf⟩ := Set.mem_iUnion₂.mp hmem
            exact Set.mem_iUnion₂.mpr ⟨j, hj, hxE, hxf⟩
          exact ((Finset.range (i + 1)).finite_toSet.biUnion fun j _ => hEF_fin i j).subset hsub
        have hfc : (E i \ E' i)ᶜ ∈ q.val := by
          by_contra hnot
          exact infinite_of_mem_free
            ((Ultrafilter.mem_or_compl_mem q.val (E i \ E' i)).resolve_right hnot) hfin
        exact Filter.mem_of_superset (Filter.inter_mem hEi hfc) fun x ⟨hxE, hxn⟩ =>
          Set.mem_iUnion.mpr ⟨i, by by_contra hno; exact hxn ⟨hxE, hno⟩⟩
      have hUsub : U ⊆ clop Sᶜ := by
        intro q hqU
        obtain ⟨j, hqj⟩ := Set.mem_iUnion.mp hqU
        have hfin : ((f j)ᶜ \ F' j).Finite := by
          have hsub : (f j)ᶜ \ F' j ⊆ ⋃ i ∈ Finset.range (j + 1), E i ∩ (f j)ᶜ := by
            intro x ⟨hxf, hxn⟩
            have hmem : x ∈ ⋃ i ∈ Finset.range (j + 1), E i := by
              by_contra hno; exact hxn ⟨hxf, hno⟩
            obtain ⟨i, hi, hxE⟩ := Set.mem_iUnion₂.mp hmem
            exact Set.mem_iUnion₂.mpr ⟨i, hi, hxE, hxf⟩
          exact ((Finset.range (j + 1)).finite_toSet.biUnion fun i _ => hEF_fin i j).subset hsub
        have hfc : ((f j)ᶜ \ F' j)ᶜ ∈ q.val := by
          by_contra hnot
          exact infinite_of_mem_free
            ((Ultrafilter.mem_or_compl_mem q.val ((f j)ᶜ \ F' j)).resolve_right hnot) hfin
        have hF'sub : F' j ⊆ Sᶜ := fun x ⟨hxf, hxnotE⟩ hxS => by
          obtain ⟨i, hxE, hxnotf⟩ := Set.mem_iUnion.mp hxS
          rcases le_total i j with hij | hji
          · exact hxnotE (Set.mem_iUnion₂.mpr
              ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hij), hxE⟩)
          · exact hxnotf (Set.mem_iUnion₂.mpr
              ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hji), hxf⟩)
        exact Filter.mem_of_superset (Filter.inter_mem hqj hfc) fun x ⟨hxf, hxn⟩ =>
          hF'sub (by by_contra hno; exact hxn ⟨hxf, hno⟩)
      have hp_clS : p ∈ clop S := (hclop_closed S).closure_subset_iff.mpr hBsub hpB
      have hp_clSc : p ∈ clop Sᶜ := (hclop_closed Sᶜ).closure_subset_iff.mpr hUsub hpU
      exact Ultrafilter.compl_mem_iff_notMem.mp hp_clSc hp_clS
    · rw [Set.not_nonempty_iff_eq_empty.mp hBne, closure_empty] at hpB; exact hpB

/-- Under CH (`𝔠 = ℵ₁`), `t(p, ℕ*) = χ(p, ℕ*) = ℵ₁` for every `p ∈ ℕ*`, refuting
`∃ p ∈ ℕ*, t(p, ℕ*) < χ(p, ℕ*)` (`TBE-OP-0759`). -/
theorem tightnessStrictlyLessThanCharacterBetaNatRemainder_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ BetaNatAndUltrafilters.TightnessStrictlyLessThanCharacterBetaNatRemainder := by
  rintro ⟨p, hlt⟩
  have hge := aleph_one_le_local_tightness_betaNatRemainder p
  let ℬ : Set (Set BetaNatRemainder) :=
    Set.range (fun S : {S : Set ℕ // S ∈ p.val} => {u : BetaNatRemainder | S.val ∈ u.val})
  have hmem : #ℬ ∈ {κ : Cardinal.{0} | ∃ ℬ' : Set (Set BetaNatRemainder),
      (∀ U ∈ ℬ', IsOpen U ∧ p ∈ U) ∧ (∀ U, IsOpen U → p ∈ U → ∃ V ∈ ℬ', V ⊆ U) ∧ #ℬ' = κ} := by
    refine ⟨ℬ, ?_, ?_, rfl⟩
    · rintro _ ⟨S, rfl⟩
      exact ⟨(ultrafilter_isOpen_basic S.val).preimage continuous_subtypeVal, S.property⟩
    · intro U hUo hpU
      obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
      obtain ⟨_, ⟨S, rfl⟩, hpS, hSW⟩ :=
        ultrafilterBasis_is_basis.exists_subset_of_mem_open hpU hWo
      exact ⟨{u | S ∈ u.val}, ⟨⟨S, hpS⟩, rfl⟩, fun v hv => hSW hv⟩
  have hle : topCharacterAt BetaNatRemainder p ≤ ℵ₁ := by
    refine (csInf_le' hmem).trans ?_
    refine (Cardinal.mk_range_le.trans (Cardinal.mk_subtype_le _)).trans ?_
    rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0, hch]
  exact not_lt_of_ge (hle.trans hge) hlt

/-! ### Part 4: Smallest compact `T₂` space with no convergent sequences under CH (`TBE-OP-0595`) -/

/-- `Ultrafilter ℕ` has no nontrivial convergent sequences. -/
private theorem not_hasNontrivialConvergentSequence_ultrafilterNat :
    ¬ HasNontrivialConvergentSequence (Ultrafilter ℕ) := by
  rintro ⟨u, x, hinj, hconv⟩
  classical
  let k₀ : ℕ := if h : ∃ k : ℕ, u k = x then Classical.choose h + 1 else 0
  let v : ℕ → Ultrafilter ℕ := fun n => u (n + k₀)
  have hv_ne : ∀ n : ℕ, v n ≠ x := fun n hEq => by
    have hex : ∃ k : ℕ, u k = x := ⟨n + k₀, hEq⟩
    have hspec : u (Classical.choose hex) = x := Classical.choose_spec hex
    have hidx := hinj (hEq.trans hspec.symm)
    dsimp only [k₀] at hidx
    rw [dite_eq_left hex] at hidx
    omega
  have hv_conv : Tendsto v atTop (𝓝 x) :=
    hconv.comp (tendsto_add_atTop_nat k₀)
  have hdiff : ∀ w : Ultrafilter ℕ, w ≠ x → ∃ T : Set ℕ, T ∈ w ∧ T ∉ x := fun w hne => by
    by_contra hall; push Not at hall
    exact hne (Ultrafilter.ext fun T =>
      ⟨fun hT => hall T hT, fun hT => by
        by_contra hnot
        have hc := hall Tᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hnot)
        exact Ultrafilter.compl_mem_iff_notMem.mp hc hT⟩)
  have hstep : ∀ (k : ℕ) (prev : ∀ j < k, ℕ × Set ℕ),
      (∀ j (hj : j < k), (prev j hj).2 ∉ x) →
      ∃ p : ℕ × Set ℕ, (∀ j (hj : j < k), (prev j hj).1 < p.1) ∧
        p.2 ∈ v p.1 ∧ p.2 ∉ x ∧ ∀ j (hj : j < k), Disjoint p.2 (prev j hj).2 := by
    intro k prev hprev_not
    let Uprev : Set ℕ := ⋃ j : Fin k, (prev j.val j.isLt).2
    have hUprev_not : Uprev ∉ x := by
      have hUc : Uprevᶜ ∈ x := by
        have heq : Uprevᶜ = ⋂ j : Fin k, ((prev j.val j.isLt).2)ᶜ := by ext n; simp only [
            compl_iUnion, mem_iInter, mem_compl_iff, Uprev]
        rw [← Ultrafilter.mem_coe, heq, Filter.iInter_mem]
        intro j
        exact Ultrafilter.compl_mem_iff_notMem.mpr (hprev_not j.val j.isLt)
      exact Ultrafilter.compl_mem_iff_notMem.mp hUc
    have hUprev_c : Uprevᶜ ∈ x := Ultrafilter.compl_mem_iff_notMem.mpr hUprev_not
    have hev := (tendsto_nhds.mp hv_conv {w : Ultrafilter ℕ | Uprevᶜ ∈ w}
      (ultrafilter_isOpen_basic Uprevᶜ) hUprev_c)
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hev
    let M : ℕ := max N ((Finset.univ : Finset (Fin k)).sup (fun j => (prev j.val j.isLt).1) + 1)
    have hMUc : Uprevᶜ ∈ v M := hN M (le_max_left _ _)
    obtain ⟨T, hTv, hTx⟩ := hdiff (v M) (hv_ne M)
    refine ⟨(M, T \ Uprev), fun j hj => ?_, Filter.inter_mem hTv hMUc,
      fun hmem => hTx (Filter.mem_of_superset hmem Set.sdiff_subset), fun j hj => ?_⟩
    · exact lt_of_lt_of_le (Nat.lt_succ_of_le
        (Finset.le_sup (f := fun j : Fin k => (prev j.val j.isLt).1) (Finset.mem_univ ⟨j, hj⟩)))
        (le_max_right _ _)
    · exact Set.disjoint_left.mpr fun n ⟨_, hnU⟩ hnj =>
        hnU (Set.mem_iUnion.mpr ⟨⟨j, hj⟩, hnj⟩)
  let Node := {p : ℕ × Set ℕ // p.2 ∉ x}
  let recNode : ℕ → Node := WellFoundedLT.fix fun k ih =>
    let h := hstep k (fun j hj => (ih j hj).val) (fun j hj => (ih j hj).property)
    ⟨Classical.choose h, (Classical.choose_spec h).2.2.1⟩
  have hrec : ∀ k : ℕ, (∀ j < k, (recNode j).val.1 < (recNode k).val.1) ∧
      (recNode k).val.2 ∈ v (recNode k).val.1 ∧ (recNode k).val.2 ∉ x ∧
      ∀ j < k, Disjoint (recNode k).val.2 (recNode j).val.2 := fun k => by
    have hsp := Classical.choose_spec
      (hstep k (fun j _ => (recNode j).val) (fun j _ => (recNode j).property))
    have heq : (recNode k).val = Classical.choose
        (hstep k (fun j _ => (recNode j).val) (fun j _ => (recNode j).property)) := by
      conv_lhs => unfold recNode
      rw [WellFoundedLT.fix_eq]
    rw [heq]; exact hsp
  let m : ℕ → ℕ := fun k => (recNode k).val.1
  let S : ℕ → Set ℕ := fun k => (recNode k).val.2
  have hm_mono : StrictMono m :=
    strictMono_nat_of_lt_succ fun k => (hrec (k + 1)).1 k (Nat.lt_succ_self k)
  have hS_disj : ∀ i j, i ≠ j → Disjoint (S i) (S j) := fun i j hij => by
    rcases lt_or_gt_of_ne hij with hlt | hgt
    · exact ((hrec j).2.2.2 i hlt).symm
    · exact (hrec i).2.2.2 j hgt
  let E : Set ℕ := ⋃ k : ℕ, S (2 * k)
  rcases Ultrafilter.mem_or_compl_mem x E with hEx | hEcx
  · obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
      (tendsto_nhds.mp hv_conv {w : Ultrafilter ℕ | E ∈ w} (ultrafilter_isOpen_basic E) hEx)
    have hEv : E ∈ v (m (2 * N + 1)) :=
      hN (m (2 * N + 1)) (le_trans (show N ≤ 2 * N + 1 by omega) (hm_mono.id_le _))
    have hSv : S (2 * N + 1) ∈ v (m (2 * N + 1)) := (hrec (2 * N + 1)).2.1
    obtain ⟨n, hnE, hnS⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hEv hSv)
    obtain ⟨k, hnk⟩ := Set.mem_iUnion.mp hnE
    exact Set.disjoint_left.mp (hS_disj (2 * k) (2 * N + 1) (by omega)) hnk hnS
  · obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
      (tendsto_nhds.mp hv_conv {w : Ultrafilter ℕ | Eᶜ ∈ w} (ultrafilter_isOpen_basic Eᶜ) hEcx)
    have hEcv : Eᶜ ∈ v (m (2 * N)) :=
      hN (m (2 * N)) (le_trans (show N ≤ 2 * N by omega) (hm_mono.id_le _))
    have hEv : E ∈ v (m (2 * N)) :=
      Filter.mem_of_superset (hrec (2 * N)).2.1 (Set.subset_iUnion (fun k => S (2 * k)) N)
    exact Ultrafilter.compl_mem_iff_notMem.mp hEcv hEv

/-- In an infinite compact `T₂` space with no nontrivial convergent sequence, the perfect kernel
is nonempty, closed, and crowded. -/
private theorem exists_nonempty_closed_crowded_of_no_conv_seq
    {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Infinite X]
    (hno : ¬ HasNontrivialConvergentSequence X) :
    ∃ P : Set X, P.Nonempty ∧ IsClosed P ∧
      ∀ x ∈ P, ∀ U : Set X, IsOpen U → x ∈ U → (P ∩ U).Infinite := by
  let Crowded (S : Set X) : Prop := ∀ x ∈ S, ∀ U : Set X, IsOpen U → x ∈ U → (S ∩ U).Infinite
  let P : Set X := ⋃₀ {S : Set X | Crowded S}
  have hP_crowd : Crowded P := by
    intro x hx U hUo hxU
    obtain ⟨S, hSc, hxS⟩ := hx
    exact (hSc x hxS U hUo hxU).mono (Set.inter_subset_inter_left U (Set.subset_sUnion_of_mem hSc))
  have hP_closed : IsClosed P := by
    rw [← closure_subset_iff_isClosed]
    refine Set.subset_sUnion_of_mem ?_
    intro x hx U hUo hxU
    obtain ⟨y, hyU, hyP⟩ := mem_closure_iff.mp hx U hUo hxU
    exact (hP_crowd y hyP U hUo hyU).mono (Set.inter_subset_inter_left U subset_closure)
  have exists_acc : ∀ {S : Set X}, IsClosed S → S.Infinite →
      ∃ x ∈ S, ∀ U : Set X, IsOpen U → x ∈ U → (S ∩ U).Infinite := by
    intro S hSc hSinf
    by_contra hnone; push Not at hnone
    have hcov : S ⊆ ⋃ x : S, Classical.choose (hnone x.val x.property) := fun x hx =>
      Set.mem_iUnion.mpr ⟨⟨x, hx⟩, (Classical.choose_spec (hnone x hx)).2.1⟩
    obtain ⟨t, ht⟩ := hSc.isCompact.elim_finite_subcover
      (fun x : S => Classical.choose (hnone x.val x.property))
      (fun x => (Classical.choose_spec (hnone x.val x.property)).1) hcov
    have hfin : S.Finite := by
      refine (t.finite_toSet.biUnion fun x _ =>
        (Classical.choose_spec (hnone x.val x.property)).2.2).subset fun y hy => ?_
      obtain ⟨x, hxt, hyU⟩ := Set.mem_iUnion₂.mp (ht hy)
      exact Set.mem_iUnion₂.mpr ⟨x, hxt, hy, hyU⟩
    exact hSinf hfin
  have hP_ne : P.Nonempty := by
    by_contra hemp
    have hP0 : P = ∅ := Set.not_nonempty_iff_eq_empty.mp hemp
    let F : Set X := {x : X | ∀ U : Set X, IsOpen U → x ∈ U → U.Infinite}
    have hF_closed : IsClosed F := by
      rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro x hx
      simp only [F, mem_compl_iff, mem_ofPred_eq] at hx
      push Not at hx
      obtain ⟨U, hUo, hxU, hUfin⟩ := hx
      exact ⟨U, fun y hyU hyF => hyF U hUo hyU hUfin, hUo, hxU⟩
    have hF_ne : F.Nonempty := by
      obtain ⟨x, _, hx⟩ := exists_acc isClosed_univ Set.infinite_univ
      exact ⟨x, fun U hUo hxU => by simpa only [subset_univ, inf_of_le_right] using hx U hUo hxU⟩
    have hF_not_crowd : ¬ Crowded F := fun hFc => by
      obtain ⟨x, hx⟩ := hF_ne
      have : x ∈ P := Set.subset_sUnion_of_mem hFc hx
      rw [hP0] at this; exact this
    simp only [Crowded] at hF_not_crowd
    push Not at hF_not_crowd
    obtain ⟨x₀, hx₀F, U, hUo, hx₀U, hFU_fin⟩ := hF_not_crowd
    have hU'o : IsOpen (U \ ((F ∩ U) \ {x₀})) :=
      hUo.sdiff (hFU_fin.sdiff).isClosed
    have hx₀U' : x₀ ∈ U \ ((F ∩ U) \ {x₀}) := ⟨hx₀U, fun h => h.2 rfl⟩
    obtain ⟨K, hKnhds, hKc, hKU'⟩ := exists_mem_nhds_isClosed_subset (hU'o.mem_nhds hx₀U')
    obtain ⟨V, hVK, hVo, hx₀V⟩ := mem_nhds_iff.mp hKnhds
    have hKinf : K.Infinite := (hx₀F V hVo hx₀V).mono hVK
    have hK_only : ∀ y ∈ K, y ≠ x₀ → y ∉ F := fun y hyK hyne hyF =>
      (hKU' hyK).2 ⟨⟨hyF, (hKU' hyK).1⟩, hyne⟩
    have hdiff_inf : (K \ {x₀}).Infinite := hKinf.sdiff (Set.finite_singleton x₀)
    have : Infinite ↥(K \ {x₀}) := hdiff_inf.to_subtype
    let seq : ℕ ↪ ↥(K \ {x₀}) := Infinite.natEmbedding ↥(K \ {x₀})
    apply hno
    refine ⟨fun n => (seq n).val, x₀, fun m n h => seq.injective (Subtype.ext h), ?_⟩
    rw [tendsto_nhds]
    intro W hWo hx₀W
    have hrest_fin : (K \ W).Finite := by
      by_contra hrest_inf
      obtain ⟨z, hz, hzacc⟩ := exists_acc (hKc.sdiff hWo) hrest_inf
      have hzne : z ≠ x₀ := fun h => hz.2 (h ▸ hx₀W)
      exact hK_only z hz.1 hzne fun O hOo hzO => (hzacc O hOo hzO).mono Set.inter_subset_right
    have hbad : {n : ℕ | (seq n).val ∉ W}.Finite :=
      (hrest_fin.preimage fun m _ n _ hmn => seq.injective (Subtype.ext hmn)).subset
        fun n hn => ⟨(seq n).property.1, hn⟩
    obtain ⟨N, hN⟩ := hbad.bddAbove
    exact Filter.eventually_atTop.mpr ⟨N + 1, fun n hn => by
      by_contra hnu; exact absurd (hN hnu) (by omega)⟩
  exact ⟨P, hP_ne, hP_closed, hP_crowd⟩

/-- In a compact `T₂` space with no nontrivial convergent sequence, every nonempty closed `G_δ`
subset of a closed crowded set `P` splits into two disjoint nonempty closed `G_δ` subsets. -/
private theorem exists_disjoint_closed_gdelta_subsets
    {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hno : ¬ HasNontrivialConvergentSequence X)
    {P : Set X} (hP_closed : IsClosed P)
    (hP_crowd : ∀ x ∈ P, ∀ U : Set X, IsOpen U → x ∈ U → (P ∩ U).Infinite)
    {K : Set X} (hKne : K.Nonempty) (hKc : IsClosed K) (hKP : K ⊆ P)
    (hKg : ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ K = P ∩ ⋂ n, W n) :
    ∃ K₀ K₁ : Set X,
      (K₀.Nonempty ∧ IsClosed K₀ ∧ K₀ ⊆ P ∧
        ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ K₀ = P ∩ ⋂ n, W n) ∧
      (K₁.Nonempty ∧ IsClosed K₁ ∧ K₁ ⊆ P ∧
        ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ K₁ = P ∩ ⋂ n, W n) ∧
      K₀ ⊆ K ∧ K₁ ⊆ K ∧ Disjoint K₀ K₁ := by
  obtain ⟨x₀, hx₀K⟩ := hKne
  obtain ⟨W, hWo, hKeq⟩ := hKg
  have hclosed_gdelta_nbhd : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ Z : Set X, x ∈ Z ∧ IsClosed Z ∧ Z ⊆ U ∧
        ∃ W' : ℕ → Set X, (∀ n, IsOpen (W' n)) ∧ Z = ⋂ n, W' n := by
    intro x U hUo hxU
    have hstep : ∀ V : {V : Set X // IsOpen V ∧ x ∈ V},
        ∃ V' : {V' : Set X // IsOpen V' ∧ x ∈ V'}, closure V'.val ⊆ V.val := fun V => by
      obtain ⟨C, hCnhds, hCc, hCV⟩ :=
        exists_mem_nhds_isClosed_subset (V.property.1.mem_nhds V.property.2)
      obtain ⟨O, hOC, hOo, hxO⟩ := mem_nhds_iff.mp hCnhds
      exact ⟨⟨O, hOo, hxO⟩, (closure_minimal hOC hCc).trans hCV⟩
    let recV : ℕ → {V : Set X // IsOpen V ∧ x ∈ V} :=
      Nat.rec ⟨U, hUo, hxU⟩ fun _ cur => Classical.choose (hstep cur)
    have hcl : ∀ n, closure (recV (n + 1)).val ⊆ (recV n).val := fun n =>
      Classical.choose_spec (hstep (recV n))
    have heq : (⋂ n, (recV n).val) = ⋂ n, closure (recV n).val := by
      refine Set.Subset.antisymm (Set.iInter_mono fun n => subset_closure) ?_
      intro y hy
      exact Set.mem_iInter.mpr fun n => hcl n (Set.mem_iInter.mp hy (n + 1))
    refine ⟨⋂ n, (recV n).val, Set.mem_iInter.mpr fun n => (recV n).property.2,
      heq ▸ isClosed_iInter fun _ => isClosed_closure, Set.iInter_subset _ 0,
      fun n => (recV n).val, fun n => (recV n).property.1, rfl⟩
  have hex2 : ∃ x₁ ∈ K, x₁ ≠ x₀ := by
    by_contra huniq
    push Not at huniq
    have hsub_seq : ∀ n : ℕ, ∃ V : Set X, IsOpen V ∧ x₀ ∈ V ∧
        closure V ⊆ W n := fun n => by
      have hx₀W : x₀ ∈ W n := Set.mem_iInter.mp (hKeq ▸ hx₀K).2 n
      obtain ⟨C, hCnhds, hCc, hCW⟩ := exists_mem_nhds_isClosed_subset ((hWo n).mem_nhds hx₀W)
      obtain ⟨V, hVC, hVo, hx₀V⟩ := mem_nhds_iff.mp hCnhds
      exact ⟨V, hVo, hx₀V, (closure_minimal hVC hCc).trans hCW⟩
    choose V hVo hx₀V hVcl using hsub_seq
    let B (n : ℕ) : Set X := ⋂ k ∈ Finset.range (n + 1), V k
    have hBo : ∀ n, IsOpen (B n) := fun n => isOpen_biInter_finset fun k _ => hVo k
    have hx₀B : ∀ n, x₀ ∈ B n := fun n => Set.mem_iInter₂.mpr fun k _ => hx₀V k
    have hBbase : ∀ O : Set X, IsOpen O → x₀ ∈ O → ∃ n : ℕ, P ∩ B n ⊆ O := by
      intro O hOo hx₀O
      by_contra hnone; push Not at hnone
      have hne : ∀ n, ((P ∩ ⋂ k ∈ Finset.range (n + 1), closure (V k)) \ O).Nonempty := fun n => by
        obtain ⟨y, ⟨hyP, hyB⟩, hyO⟩ := Set.not_subset.mp (hnone n)
        exact ⟨y, ⟨hyP, Set.mem_iInter₂.mpr fun k hk =>
          subset_closure (Set.mem_iInter₂.mp hyB k hk)⟩, hyO⟩
      have hanti : ∀ n, ((P ∩ ⋂ k ∈ Finset.range (n + 2), closure (V k)) \ O) ⊆
          ((P ∩ ⋂ k ∈ Finset.range (n + 1), closure (V k)) \ O) := fun n y ⟨⟨hyP, hyI⟩, hyO⟩ =>
        ⟨⟨hyP, Set.mem_iInter₂.mpr fun k hk => Set.mem_iInter₂.mp hyI k
          (Finset.mem_range.mpr (Nat.lt_succ_of_lt (Finset.mem_range.mp hk)))⟩, hyO⟩
      have hcl : ∀ n, IsClosed ((P ∩ ⋂ k ∈ Finset.range (n + 1), closure (V k)) \ O) := fun n =>
        (hP_closed.inter (isClosed_biInter fun _ _ => isClosed_closure)).sdiff hOo
      obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
        _ hanti hne (hcl 0).isCompact hcl
      have hz0 := Set.mem_iInter.mp hz 0
      have hzK : z ∈ K := by
        rw [hKeq]
        refine ⟨hz0.1.1, Set.mem_iInter.mpr fun n => ?_⟩
        have hzn := Set.mem_iInter.mp hz n
        exact hVcl n (Set.mem_iInter₂.mp hzn.1.2 n (Finset.mem_range.mpr (Nat.lt_succ_self n)))
      have hzx₀ : z = x₀ := huniq z hzK
      exact hz0.2 (hzx₀ ▸ hx₀O)
    have hpick : ∀ (n : ℕ) (prev : ∀ j < n, X),
        ∃ y ∈ P ∩ B n, y ≠ x₀ ∧ ∀ j (hj : j < n), y ≠ prev j hj := fun n prev => by
      have hfin : ({x₀} ∪ Set.range fun j : Fin n => prev j.val j.isLt).Finite :=
        (Set.finite_singleton x₀).union (Set.finite_range _)
      obtain ⟨y, hyPB, hynot⟩ :=
        ((hP_crowd x₀ (hKP hx₀K) (B n) (hBo n) (hx₀B n)).sdiff hfin).nonempty
      exact ⟨y, hyPB, fun h => hynot (Or.inl h), fun j hj h => hynot (Or.inr ⟨⟨j, hj⟩, h.symm⟩)⟩
    let y : ℕ → X := WellFoundedLT.fix fun n ih => Classical.choose (hpick n ih)
    have hy : ∀ n, y n ∈ P ∩ B n ∧ y n ≠ x₀ ∧ ∀ j < n, y n ≠ y j := fun n => by
      have hsp := Classical.choose_spec (hpick n (fun j _ => y j))
      have heq : y n = Classical.choose (hpick n (fun j _ => y j)) := by
        conv_lhs => unfold y; rw [WellFoundedLT.fix_eq]
      rw [heq]; exact hsp
    apply hno
    refine ⟨y, x₀, fun i j hij => by
      rcases lt_trichotomy i j with hlt | rfl | hgt
      · exact ((hy j).2.2 i hlt hij.symm).elim
      · rfl
      · exact ((hy i).2.2 j hgt hij).elim, ?_⟩
    rw [tendsto_nhds]
    intro O hOo hx₀O
    obtain ⟨N, hN⟩ := hBbase O hOo hx₀O
    exact Filter.eventually_atTop.mpr ⟨N, fun n hn => hN ⟨(hy n).1.1,
      Set.mem_iInter₂.mpr fun k hk => Set.mem_iInter₂.mp (hy n).1.2 k
        (Finset.mem_range.mpr (lt_of_lt_of_le (Finset.mem_range.mp hk) (Nat.succ_le_succ hn)))⟩⟩
  obtain ⟨x₁, hx₁K, hx₁ne⟩ := hex2
  obtain ⟨U₀, U₁, hU₀o, hU₁o, hx₀U₀, hx₁U₁, hdisjU⟩ := t2_separation hx₁ne.symm
  obtain ⟨Z₀, hx₀Z₀, hZ₀c, hZ₀U₀, W₀, hW₀o, hZ₀eq⟩ := hclosed_gdelta_nbhd x₀ U₀ hU₀o hx₀U₀
  obtain ⟨Z₁, hx₁Z₁, hZ₁c, hZ₁U₁, W₁, hW₁o, hZ₁eq⟩ := hclosed_gdelta_nbhd x₁ U₁ hU₁o hx₁U₁
  let interSeq (A B : ℕ → Set X) : ℕ → Set X := fun n => if n % 2 = 0 then A (n / 2) else B (n / 2)
  have hinter_eq : ∀ (A B : ℕ → Set X), (⋂ n, interSeq A B n) = (⋂ n, A n) ∩ (⋂ n, B n) := by
    intro A B; ext y; simp only [interSeq, mem_iInter, mem_inter_iff]
    constructor
    · intro h
      exact ⟨fun k => by
          simpa [show (2 * k) % 2 = 0 by omega, show 2 * k / 2 = k by omega] using h (2 * k),
        fun k => by
          simpa [show (2 * k + 1) % 2 = 1 by omega, show (2 * k + 1) / 2 = k by omega] using
            h (2 * k + 1)⟩
    · rintro ⟨hA, hB⟩ n; split_ifs <;> [exact hA _; exact hB _]
  refine ⟨K ∩ Z₀, K ∩ Z₁,
    ⟨⟨x₀, hx₀K, hx₀Z₀⟩, hKc.inter hZ₀c, Set.inter_subset_left.trans hKP, interSeq W W₀,
      fun n => by dsimp only [interSeq]; split_ifs <;> [exact hWo _; exact hW₀o _],
      by rw [hinter_eq, hKeq, hZ₀eq]; ext y; simp only [mem_inter_iff, mem_iInter]; tauto⟩,
    ⟨⟨x₁, hx₁K, hx₁Z₁⟩, hKc.inter hZ₁c, Set.inter_subset_left.trans hKP, interSeq W W₁,
      fun n => by dsimp only [interSeq]; split_ifs <;> [exact hWo _; exact hW₁o _],
      by rw [hinter_eq, hKeq, hZ₁eq]; ext y; simp only [mem_inter_iff, mem_iInter]; tauto⟩,
    Set.inter_subset_left, Set.inter_subset_left,
    hdisjU.mono (Set.inter_subset_right.trans hZ₀U₀) (Set.inter_subset_right.trans hZ₁U₁)⟩

/-- Every infinite compact `T₂` space without nontrivial convergent sequences has cardinality
at least `2^{ℵ₁}` (Čech–Pospíšil `2^{<ω₁}` closed `G_δ` tree). -/
private theorem two_pow_aleph_one_le_mk_of_compact_t2_no_conv_seq
    {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Infinite X]
    (hno : ¬ HasNontrivialConvergentSequence X) :
    (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ≤ #X := by
  obtain ⟨P, hP_ne, hP_closed, hP_crowd⟩ := exists_nonempty_closed_crowded_of_no_conv_seq hno
  let IsCGD (K : Set X) : Prop :=
    K.Nonempty ∧ IsClosed K ∧ K ⊆ P ∧ ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ K = P ∩ ⋂ n, W n
  classical
  let child (K : Set X) (dir : Bool) : Set X :=
    if h : IsCGD K then
      let hs := exists_disjoint_closed_gdelta_subsets hno hP_closed hP_crowd
        h.1 h.2.1 h.2.2.1 h.2.2.2
      if dir then Classical.choose (Classical.choose_spec hs) else Classical.choose hs
    else ∅
  have hchild_prop : ∀ (K : Set X) (h : IsCGD K),
      IsCGD (child K false) ∧ IsCGD (child K true) ∧
      child K false ⊆ K ∧ child K true ⊆ K ∧ Disjoint (child K false) (child K true) :=
    fun K h => by
    simp only [child, dite_eq_left h, Bool.false_eq_true, ↓reduceIte]
    exact Classical.choose_spec (Classical.choose_spec
      (exists_disjoint_closed_gdelta_subsets hno hP_closed hP_crowd h.1 h.2.1 h.2.2.1 h.2.2.2))
  let node (b : TopologyByExample.OmegaOne → Bool) : TopologyByExample.OmegaOne → Set X :=
    WellFoundedLT.fix fun α ih =>
      P ∩ ⋂ β : Set.Iio α, child (ih β.val β.property) (b β.val)
  have hnode_eq : ∀ (b : TopologyByExample.OmegaOne → Bool) (α : TopologyByExample.OmegaOne),
      node b α = P ∩ ⋂ β : Set.Iio α, child (node b β.val) (b β.val) := fun b α => by
    conv_lhs => unfold node; rw [WellFoundedLT.fix_eq]
  have hnode_sub_child : ∀ b α β, β < α → node b α ⊆ child (node b β) (b β) := fun b α β hβα => by
    rw [hnode_eq b α]
    exact Set.inter_subset_right.trans
      (Set.iInter_subset (fun γ : Set.Iio α => child (node b γ.val) (b γ.val)) ⟨β, hβα⟩)
  have hnode_cgd : ∀ (b : TopologyByExample.OmegaOne → Bool) (α : TopologyByExample.OmegaOne),
      IsCGD (node b α) := fun b α => by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hch_cgd : ∀ β : Set.Iio α, IsCGD (child (node b β.val) (b β.val)) := fun β => by
        cases hb : b β.val
        · exact (hchild_prop _ (ih β.val β.property)).1
        · exact (hchild_prop _ (ih β.val β.property)).2.1
      have hch_sub : ∀ β : Set.Iio α, child (node b β.val) (b β.val) ⊆ node b β.val := fun β => by
        cases hb : b β.val
        · exact (hchild_prop _ (ih β.val β.property)).2.2.1
        · exact (hchild_prop _ (ih β.val β.property)).2.2.2.1
      have hne : (node b α).Nonempty := by
        rw [hnode_eq b α]
        by_cases hIio : (Set.Iio α).Nonempty
        · have : Nonempty (Set.Iio α) := hIio.to_subtype
          have hdir : Directed (· ⊇ ·) (fun β : Set.Iio α => child (node b β.val) (b β.val)) := by
            intro β₁ β₂
            rcases le_total β₁.val β₂.val with hle | hle
            · refine ⟨β₂, ?_, Subset.rfl⟩
              rcases lt_or_eq_of_le hle with hlt | hEq
              · exact (hch_sub β₂).trans (hnode_sub_child b β₂.val β₁.val hlt)
              · have : β₁ = β₂ := Subtype.ext hEq; subst this; exact Subset.rfl
            · refine ⟨β₁, Subset.rfl, ?_⟩
              rcases lt_or_eq_of_le hle with hlt | hEq
              · exact (hch_sub β₁).trans (hnode_sub_child b β₁.val β₂.val hlt)
              · have : β₂ = β₁ := Subtype.ext hEq; subst this; exact Subset.rfl
          obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
            (fun β : Set.Iio α => child (node b β.val) (b β.val)) hdir
            (fun β => (hch_cgd β).1) (fun β => (hch_cgd β).2.1.isCompact)
            (fun β => (hch_cgd β).2.1)
          obtain ⟨β₀, hβ₀⟩ := hIio
          exact ⟨z, (hch_cgd ⟨β₀, hβ₀⟩).2.2.1 (Set.mem_iInter.mp hz ⟨β₀, hβ₀⟩), hz⟩
        · have hI0 : (⋂ β : Set.Iio α, child (node b β.val) (b β.val)) = Set.univ := by
            ext x; simp only [mem_iInter, mem_univ, iff_true]
            intro β; exact (hIio ⟨β.val, β.property⟩).elim
          rw [hI0, Set.inter_univ]; exact hP_ne
      have hcl : IsClosed (node b α) := by
        rw [hnode_eq b α]
        exact hP_closed.inter (isClosed_iInter fun β => (hch_cgd β).2.1)
      have hPsub : node b α ⊆ P := by rw [hnode_eq b α]; exact Set.inter_subset_left
      have hgdelta : ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ node b α = P ∩ ⋂ n, W n := by
        by_cases hIio : (Set.Iio α).Nonempty
        · have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
          have : Nonempty (Set.Iio α) := hIio.to_subtype
          obtain ⟨e, he⟩ := exists_surjective_nat (Set.Iio α)
          have hWex : ∀ β : Set.Iio α, ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧
              child (node b β.val) (b β.val) = P ∩ ⋂ n, W n := fun β => (hch_cgd β).2.2.2
          choose Wof hWof_o hWof_eq using hWex
          let p := Nat.pairEquiv
          refine ⟨fun n => Wof (e (p.symm n).1) (p.symm n).2, fun n => hWof_o _ _, ?_⟩
          rw [hnode_eq b α]
          ext x
          simp only [mem_inter_iff, mem_iInter]
          constructor
          · rintro ⟨hxP, hall⟩
            refine ⟨hxP, fun n => ?_⟩
            have hx := hall (e (p.symm n).1)
            rw [hWof_eq] at hx
            exact Set.mem_iInter.mp hx.2 (p.symm n).2
          · rintro ⟨hxP, hall⟩
            refine ⟨hxP, fun β => ?_⟩
            rw [hWof_eq β]
            refine ⟨hxP, Set.mem_iInter.mpr fun k => ?_⟩
            obtain ⟨i, hi⟩ := he β
            have h := hall (p (i, k))
            simpa only [Equiv.symm_apply_apply, hi] using h
        · refine ⟨fun _ => Set.univ, fun _ => isOpen_univ, ?_⟩
          rw [hnode_eq b α]
          ext x
          simp only [mem_inter_iff, mem_iInter, mem_univ]
          exact ⟨fun h => ⟨h.1, fun _ => trivial⟩,
            fun h => ⟨h.1, fun β => (hIio ⟨β.val, β.property⟩).elim⟩⟩
      exact ⟨hne, hcl, hPsub, hgdelta⟩
  have hnode_agree : ∀ (b₁ b₂ : TopologyByExample.OmegaOne → Bool) (α : TopologyByExample.OmegaOne),
      (∀ β < α, b₁ β = b₂ β) → node b₁ α = node b₂ α := fun b₁ b₂ α => by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      intro hEq
      rw [hnode_eq b₁ α, hnode_eq b₂ α]
      congr 1
      refine Set.iInter_congr fun β => ?_
      rw [ih β.val β.property (fun γ hγ => hEq γ (hγ.trans β.property)), hEq β.val β.property]
  have hbranch_ne : ∀ b : TopologyByExample.OmegaOne → Bool,
      (⋂ α : TopologyByExample.OmegaOne, node b α).Nonempty := fun b => by
    have hdir : Directed (· ⊇ ·) (node b) := fun α₁ α₂ => by
      rcases le_total α₁ α₂ with hle | hle
      · refine ⟨α₂, ?_, Subset.rfl⟩
        rcases lt_or_eq_of_le hle with hlt | rfl
        · have hch_sub : child (node b α₁) (b α₁) ⊆ node b α₁ := by
            cases hb : b α₁
            · exact (hchild_prop _ (hnode_cgd b α₁)).2.2.1
            · exact (hchild_prop _ (hnode_cgd b α₁)).2.2.2.1
          exact (hnode_sub_child b α₂ α₁ hlt).trans hch_sub
        · exact Subset.rfl
      · refine ⟨α₁, Subset.rfl, ?_⟩
        rcases lt_or_eq_of_le hle with hlt | rfl
        · have hch_sub : child (node b α₂) (b α₂) ⊆ node b α₂ := by
            cases hb : b α₂
            · exact (hchild_prop _ (hnode_cgd b α₂)).2.2.1
            · exact (hchild_prop _ (hnode_cgd b α₂)).2.2.2.1
          exact (hnode_sub_child b α₁ α₂ hlt).trans hch_sub
        · exact Subset.rfl
    exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (node b) hdir (fun α => (hnode_cgd b α).1) (fun α => (hnode_cgd b α).2.1.isCompact)
      (fun α => (hnode_cgd b α).2.1)
  let pt : (TopologyByExample.OmegaOne → Bool) → X := fun b => Classical.choose (hbranch_ne b)
  have hpt_mem : ∀ b α, pt b ∈ node b α := fun b α =>
    Set.mem_iInter.mp (Classical.choose_spec (hbranch_ne b)) α
  have hex_gt : ∀ α : TopologyByExample.OmegaOne, ∃ α' : TopologyByExample.OmegaOne, α < α' := by
    intro α
    by_contra hnone; push Not at hnone
    have hsub : (Set.univ : Set TopologyByExample.OmegaOne) ⊆ Set.Iic α := fun β _ => hnone β
    have hcnt : (Set.univ : Set TopologyByExample.OmegaOne).Countable :=
      (TopologyByExample.OmegaOne.countable_Iic α).mono hsub
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ]; exact Cardinal.le_aleph0_iff_set_countable.mpr hcnt
    exact not_lt_of_ge (mk_omegaOne ▸ hle) Cardinal.aleph0_lt_aleph_one
  have hpt_inj : Injective pt := fun b₁ b₂ hEq => by
    funext α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      by_contra hα_ne
      have hagree : node b₁ α = node b₂ α := hnode_agree b₁ b₂ α ih
      obtain ⟨α', hα'⟩ := hex_gt α
      have h1 : pt b₁ ∈ child (node b₁ α) (b₁ α) := hnode_sub_child b₁ α' α hα' (hpt_mem b₁ α')
      have h2 : pt b₂ ∈ child (node b₁ α) (b₂ α) :=
        hagree ▸ hnode_sub_child b₂ α' α hα' (hpt_mem b₂ α')
      rw [hEq] at h1
      have hdisj := (hchild_prop (node b₁ α) (hnode_cgd b₁ α)).2.2.2.2
      cases hb1 : b₁ α <;> cases hb2 : b₂ α
      · exact hα_ne (hb1.trans hb2.symm)
      · rw [hb1] at h1; rw [hb2] at h2; exact Set.disjoint_left.mp hdisj h1 h2
      · rw [hb1] at h1; rw [hb2] at h2; exact Set.disjoint_left.mp hdisj h2 h1
      · exact hα_ne (hb1.trans hb2.symm)
  have hcard := Cardinal.mk_le_of_injective hpt_inj
  simpa only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool, mk_omegaOne] using hcard

/-- Under CH (`𝔠 = ℵ₁`), `sInf {#X | X infinite compact T₂, no nontrivial convergent seq} = 2^𝔰`
(`TBE-OP-0595`). -/
theorem pearlC55SmallestCompactNoConvSeqEqTwoPowSplitting_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings1.PearlC55SmallestCompactNoConvSeqEqTwoPowSplitting := by
  dsimp only [PearlTopologyProceedings1.PearlC55SmallestCompactNoConvSeqEqTwoPowSplitting]
  have hsp : OpenProblems.splittingNumber = ℵ₁ := by
    have heq : OpenProblems.splittingNumber = CardinalCharacteristics.splittingNumber := by
      dsimp only [OpenProblems.splittingNumber]
      refine le_antisymm ?_ ?_
      · obtain ⟨S, hS, hcard⟩ := CardinalCharacteristics.splittingNumber_exists_witness
        have hmem : #S ∈ {κ : Cardinal.{0} | ∃ T : Set (Set ℕ),
            CardinalCharacteristics.IsSplittingFamily T ∧ #T = κ} := ⟨S, hS, rfl⟩
        exact (csInf_le' hmem).trans hcard.le
      · obtain ⟨S, hS, _⟩ := CardinalCharacteristics.splittingNumber_exists_witness
        have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ T : Set (Set ℕ),
            CardinalCharacteristics.IsSplittingFamily T ∧ #T = κ} :=
          ⟨#S, Set.mem_ofPred_eq.mpr ⟨S, hS, rfl⟩⟩
        refine le_csInf hne ?_
        rintro κ ⟨T, hT, rfl⟩
        exact CardinalCharacteristics.splittingNumber_le_of_witness hT
    rw [heq]
    exact CardinalCharacteristics.splittingNumber_eq_aleph_one_of_ch hch
  rw [hsp]
  let S := {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ CompactSpace X ∧ T2Space X ∧ ¬ HasNontrivialConvergentSequence X ∧ #X = κ}
  have hinfU : Infinite (Ultrafilter ℕ) :=
    Infinite.of_injective (pure : ℕ → Ultrafilter ℕ) Ultrafilter.pure_injective
  have hw : #(Ultrafilter ℕ) ∈ S :=
    ⟨Ultrafilter ℕ, inferInstance, hinfU, inferInstance, inferInstance,
      not_hasNontrivialConvergentSequence_ultrafilterNat, rfl⟩
  have hle : sInf S ≤ (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) := by
    refine (csInf_le' hw).trans ?_
    have hcard : #(Ultrafilter ℕ) ≤ (2 : Cardinal.{0}) ^ 𝔠 := by
      let emb : Ultrafilter ℕ → Set (Set ℕ) := fun u => {A : Set ℕ | A ∈ u}
      have hinj : Injective emb := fun u v h => Ultrafilter.ext fun A => by
        simpa only [mem_ofPred_eq, emb] using Set.ext_iff.mp h A
      refine (Cardinal.mk_le_of_injective hinj).trans ?_
      rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    rwa [hch] at hcard
  have hge : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ≤ sInf S := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨X, _, _, _, _, hno, rfl⟩
    exact two_pow_aleph_one_le_mk_of_compact_t2_no_conv_seq hno
  exact le_antisymm hle hge

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12A

end
end _Consolidated_001

-- Source: AgySetTheoryWave12D1.lean
section _Consolidated_002

/-!
# Wave 12D1: Parovičenko's Theorem under CH and Three Flagship `ℕ*` Image Problems

This module proves Parovičenko's theorem under the Continuum Hypothesis (`𝔠 = ℵ₁`) — every
nonempty compact zero-dimensional Hausdorff space with at most `𝔠` clopen sets is a continuous
image of `ℕ*` — and uses it to resolve three A-tier open problems (270 pts):

1. `TBE-OP-0561` (`BellRectangleAlgebraStoneSpaceImageBetaNatRemainder`, A-tier, CH `consistent`):
   The rectangle Boolean algebra on `ℕ^ℕ` has cardinality at most `𝔠`, so its Stone space is
   compact, Hausdorff, zero-dimensional, and of weight at most `𝔠`, hence a continuous image of
   `ℕ*` under CH.
2. `TBE-OP-0760` (`BellExtremallyDisconnectedImageZeroSetNotImageBetaNatRemainder`, A-tier, CH
   `consistent_not`):
   Any nonempty compact Hausdorff extremally disconnected continuous image `K` of a zero-set
   `Z ⊆ ℕ*` is zero-dimensional and has at most `𝔠` clopen sets (via pullback to the compact
   subspace `Z`), hence is a continuous image of `ℕ*` under CH.
3. `TBE-OP-0130` (`DowExtremallyDisconnectedImageBetaNat`, A-tier, CH `consistent_not`):
   The Stone space of the Lebesgue measure algebra on `[0, 1]` is nonempty, compact, Hausdorff,
   extremally disconnected, non-separable, and has at most `𝔠` clopen sets, hence under CH is a
   non-separable extremally disconnected Hausdorff continuous image of `ℕ*`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Function MeasureTheory TopologicalSpace
open scoped Cardinal ENNReal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12D1

/-! ### Cardinality and `ω₁` helpers -/

private theorem mk_omegaOne : #TopologyByExample.OmegaOne = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #TopologyByExample.OmegaOne =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

private theorem infinite_of_mem_free {u : BetaNatRemainder} {A : Set ℕ} (hA : A ∈ u.val) :
    A.Infinite := fun hfin => by
  have hcf : Aᶜ ∈ Filter.cofinite := by rw [Filter.mem_cofinite, compl_compl]; exact hfin
  exact Ultrafilter.compl_mem_iff_notMem.mp (u.property hcf) hA

private theorem mem_free_of_sdiff_finite {u : BetaNatRemainder} {A B : Set ℕ}
    (hA : A ∈ u.val) (hAB : (A \ B).Finite) : B ∈ u.val := by
  have hcof : (A \ B)ᶜ ∈ u.val := u.property (by rw [Filter.mem_cofinite, compl_compl]; exact hAB)
  exact Filter.mem_of_superset (Filter.inter_mem hA hcof) fun x ⟨hxA, hxC⟩ => by
    by_contra hxB; exact hxC ⟨hxA, hxB⟩

/-! ### Section 1: Almost-inclusion and DuBois-Reymond countable separation -/

private def AlmostSub (A B : Set ℕ) : Prop := (A \ B).Finite

private def AlmostEq (A B : Set ℕ) : Prop := AlmostSub A B ∧ AlmostSub B A

private theorem almostSub_refl (A : Set ℕ) : AlmostSub A A := by
  simp only [AlmostSub, _root_.sdiff_self, bot_eq_empty, finite_empty]

private theorem almostSub_of_subset {A B : Set ℕ} (h : A ⊆ B) : AlmostSub A B := by
  simp only [AlmostSub, Set.sdiff_eq_empty.mpr h, finite_empty]

private theorem almostSub_trans {A B C : Set ℕ} (h1 : AlmostSub A B) (h2 : AlmostSub B C) :
    AlmostSub A C :=
  (h1.union h2).subset fun n ⟨hnA, hnC⟩ => by
    by_cases hnB : n ∈ B
    · exact Or.inr ⟨hnB, hnC⟩
    · exact Or.inl ⟨hnA, hnB⟩

private theorem almostSub_compl {A B : Set ℕ} (h : AlmostSub A B) : AlmostSub Bᶜ Aᶜ :=
  h.subset fun n ⟨hnB, hnA⟩ => ⟨by by_contra h'; exact hnA h', hnB⟩

private theorem almostSub_inter {A₁ A₂ B₁ B₂ : Set ℕ}
    (h1 : AlmostSub A₁ B₁) (h2 : AlmostSub A₂ B₂) : AlmostSub (A₁ ∩ A₂) (B₁ ∩ B₂) :=
  (h1.union h2).subset fun n ⟨⟨h1n, h2n⟩, hnot⟩ => by
    by_cases hb1 : n ∈ B₁
    · exact Or.inr ⟨h2n, fun hb2 => hnot ⟨hb1, hb2⟩⟩
    · exact Or.inl ⟨h1n, hb1⟩

private theorem almostSub_union {A₁ A₂ B₁ B₂ : Set ℕ}
    (h1 : AlmostSub A₁ B₁) (h2 : AlmostSub A₂ B₂) : AlmostSub (A₁ ∪ A₂) (B₁ ∪ B₂) :=
  (h1.union h2).subset fun n ⟨hn, hnot⟩ => by
    rcases hn with h | h
    · exact Or.inl ⟨h, fun hb => hnot (Or.inl hb)⟩
    · exact Or.inr ⟨h, fun hb => hnot (Or.inr hb)⟩

private theorem almostEq_refl (A : Set ℕ) : AlmostEq A A :=
  ⟨almostSub_refl A, almostSub_refl A⟩

private theorem almostEq_symm {A B : Set ℕ} (h : AlmostEq A B) : AlmostEq B A :=
  ⟨h.2, h.1⟩

private theorem almostEq_trans {A B C : Set ℕ} (h1 : AlmostEq A B) (h2 : AlmostEq B C) :
    AlmostEq A C :=
  ⟨almostSub_trans h1.1 h2.1, almostSub_trans h2.2 h1.2⟩

private theorem almostEq_compl {A B : Set ℕ} (h : AlmostEq A B) : AlmostEq Aᶜ Bᶜ :=
  ⟨almostSub_compl h.2, almostSub_compl h.1⟩

private theorem almostEq_inter {A₁ A₂ B₁ B₂ : Set ℕ}
    (h1 : AlmostEq A₁ B₁) (h2 : AlmostEq A₂ B₂) : AlmostEq (A₁ ∩ A₂) (B₁ ∩ B₂) :=
  ⟨almostSub_inter h1.1 h2.1, almostSub_inter h1.2 h2.2⟩

private theorem almostEq_union {A₁ A₂ B₁ B₂ : Set ℕ}
    (h1 : AlmostEq A₁ B₁) (h2 : AlmostEq A₂ B₂) : AlmostEq (A₁ ∪ A₂) (B₁ ∪ B₂) :=
  ⟨almostSub_union h1.1 h2.1, almostSub_union h1.2 h2.2⟩

private theorem infinite_of_almostSub {A B : Set ℕ} (hA : A.Infinite) (hAB : AlmostSub A B) :
    B.Infinite :=
  (hA.sdiff hAB).mono fun _ hn => by by_contra hB; exact hn.2 ⟨hn.1, hB⟩

/-- DuBois-Reymond countable separation in `𝒫(ℕ)/Fin`: any two countable sequences `A_i ⊆* B_j`
admit an interpolating set `C ⊆ ℕ` with `A_i ⊆* C ⊆* B_j` for all `i, j`. -/
private theorem dubois_reymond_sep (A B : ℕ → Set ℕ)
    (hAB : ∀ i j, AlmostSub (A i) (B j)) :
    ∃ C : Set ℕ, (∀ i, AlmostSub (A i) C) ∧ (∀ j, AlmostSub C (B j)) := by
  refine ⟨⋃ k : ℕ, A k ∩ ⋂ j ∈ Finset.range (k + 1), B j, ?_, ?_⟩
  · intro i
    have hsub : A i \ ⋃ k : ℕ, A k ∩ ⋂ j ∈ Finset.range (k + 1), B j ⊆
        ⋃ j ∈ Finset.range (i + 1), A i \ B j := by
      intro n ⟨hnA, hnC⟩
      simp only [mem_iUnion, mem_inter_iff, mem_iInter] at hnC
      push Not at hnC
      obtain ⟨j, hj, hnj⟩ := hnC i hnA
      exact mem_iUnion₂.mpr ⟨j, hj, hnA, hnj⟩
    exact ((Finset.range (i + 1)).finite_toSet.biUnion fun j _ => hAB i j).subset hsub
  · intro j
    have hsub : (⋃ k : ℕ, A k ∩ ⋂ l ∈ Finset.range (k + 1), B l) \ B j ⊆
        ⋃ k ∈ Finset.range j, A k \ B j := by
      intro n ⟨hnC, hnBj⟩
      simp only [mem_iUnion, mem_inter_iff, mem_iInter] at hnC
      obtain ⟨k, hnAk, hkB⟩ := hnC
      by_cases hkj : k < j
      · exact mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr hkj, hnAk, hnBj⟩
      · exfalso
        exact hnBj (hkB j (Finset.mem_range.mpr (by omega)))
    exact ((Finset.range j).finite_toSet.biUnion fun k _ => hAB k j).subset hsub

/-! ### Section 2: Parovičenko embedding of Boolean algebras of size `≤ ℵ₁` into `𝒫(ℕ)/Fin` -/

private structure IsSubalgModFin {B : Type} [BooleanAlgebra B]
    (S : Set B) (f : S → Set ℕ) : Prop where
  bot_mem : (⊥ : B) ∈ S
  compl_mem : ∀ {a}, a ∈ S → aᶜ ∈ S
  inf_mem : ∀ {a b}, a ∈ S → b ∈ S → a ⊓ b ∈ S
  map_bot : (f ⟨⊥, bot_mem⟩).Finite
  map_compl : ∀ a : S, AlmostEq (f ⟨a.valᶜ, compl_mem a.property⟩) (f a)ᶜ
  map_inf : ∀ a b : S, AlmostEq (f ⟨a.val ⊓ b.val, inf_mem a.property b.property⟩) (f a ∩ f b)
  map_inf_of_ne_bot : ∀ a : S, a.val ≠ ⊥ → (f a).Infinite

namespace IsSubalgModFin

variable {B : Type} [BooleanAlgebra B] {S : Set B} {f : S → Set ℕ}

private theorem top_mem (h : IsSubalgModFin S f) : (⊤ : B) ∈ S := by
  rw [← compl_bot]; exact h.compl_mem h.bot_mem

private theorem sup_mem (h : IsSubalgModFin S f) {a b : B} (ha : a ∈ S) (hb : b ∈ S) :
    a ⊔ b ∈ S := by
  have heq : a ⊔ b = (aᶜ ⊓ bᶜ)ᶜ := by simp only [compl_inf, compl_compl]
  rw [heq]; exact h.compl_mem (h.inf_mem (h.compl_mem ha) (h.compl_mem hb))

private theorem map_sup (h : IsSubalgModFin S f) (a b : S) :
    AlmostEq (f ⟨a.val ⊔ b.val, h.sup_mem a.property b.property⟩) (f a ∪ f b) := by
  have heq : (⟨a.val ⊔ b.val, h.sup_mem a.property b.property⟩ : S) =
      ⟨(a.valᶜ ⊓ b.valᶜ)ᶜ, h.compl_mem (h.inf_mem (h.compl_mem a.property)
        (h.compl_mem b.property))⟩ := by
    ext; simp only [compl_inf, compl_compl]
  rw [heq]
  have h1 := h.map_compl ⟨a.valᶜ ⊓ b.valᶜ, h.inf_mem (h.compl_mem a.property)
    (h.compl_mem b.property)⟩
  have h2 := almostEq_compl (h.map_inf ⟨a.valᶜ, h.compl_mem a.property⟩
    ⟨b.valᶜ, h.compl_mem b.property⟩)
  have h3 := almostEq_compl (almostEq_inter (h.map_compl a) (h.map_compl b))
  refine almostEq_trans h1 (almostEq_trans h2 (almostEq_trans h3 ?_))
  rw [compl_inter, compl_compl, compl_compl]
  exact almostEq_refl _

private theorem map_mono (h : IsSubalgModFin S f) {a b : S} (hle : a.val ≤ b.val) :
    AlmostSub (f a) (f b) := by
  have heq : (⟨a.val ⊓ b.val, h.inf_mem a.property b.property⟩ : S) = a := by
    ext; exact inf_eq_left.mpr hle
  have hinf := h.map_inf a b
  rw [heq] at hinf
  exact almostSub_trans hinf.1 (almostSub_of_subset inter_subset_right)

private theorem map_sdiff_infinite (h : IsSubalgModFin S f) {a b : S} (hne : a.val ⊓ b.valᶜ ≠ ⊥) :
    (f a \ f b).Infinite := by
  have h1 : (f ⟨a.val ⊓ b.valᶜ, h.inf_mem a.property (h.compl_mem b.property)⟩).Infinite :=
    h.map_inf_of_ne_bot _ hne
  have h2 := almostSub_trans (h.map_inf a ⟨b.valᶜ, h.compl_mem b.property⟩).1
    (almostSub_inter (almostSub_refl (f a)) (h.map_compl b).1)
  exact infinite_of_almostSub h1 h2

end IsSubalgModFin

private theorem split_upper_inter_infinite {B : Type} [BooleanAlgebra B]
    {S : Set B} {f : S → Set ℕ} (hf : IsSubalgModFin S f) (x : B)
    (eU : ℕ → {b : S | x ≤ b.val}) (p : S) (hp : p.val ⊓ x ≠ ⊥) (k : ℕ) :
    (f p ∩ ⋂ j ∈ Finset.range (k + 1), f (eU j).val).Infinite := by
  have hmeet : ∀ F : Finset ℕ, ∃ b : S, x ≤ b.val ∧
      AlmostSub (f b) (⋂ j ∈ F, f (eU j).val) := by
    intro F
    induction F using Finset.cons_induction with
    | empty => exact ⟨⟨⊤, hf.top_mem⟩, le_top, by simp [AlmostSub]⟩
    | cons j s hjs ih =>
      obtain ⟨b₀, hb₀, hsub₀⟩ := ih
      refine ⟨⟨(eU j).val.val ⊓ b₀.val, hf.inf_mem (eU j).val.property b₀.property⟩,
        le_inf (eU j).property hb₀, ?_⟩
      refine almostSub_trans (hf.map_inf (eU j).val b₀).1 ?_
      have h1 := almostSub_inter (almostSub_refl (f (eU j).val)) hsub₀
      exact almostSub_trans h1 (almostSub_of_subset (by
        intro n ⟨hnj, hns⟩; simp only [Finset.mem_cons, iInter_iInter_eq_or_left]
        exact ⟨hnj, hns⟩))
  obtain ⟨b, hb, hsub⟩ := hmeet (Finset.range (k + 1))
  have hne : p.val ⊓ b.val ≠ ⊥ := by
    intro hbot
    exact hp (le_bot_iff.mp ((inf_le_inf_left p.val hb).trans hbot.le))
  have hinf := hf.map_inf_of_ne_bot ⟨p.val ⊓ b.val, hf.inf_mem p.property b.property⟩ hne
  exact infinite_of_almostSub hinf
    (almostSub_trans (hf.map_inf p b).1 (almostSub_inter (almostSub_refl (f p)) hsub))

private theorem split_lower_sdiff_infinite {B : Type} [BooleanAlgebra B]
    {S : Set B} {f : S → Set ℕ} (hf : IsSubalgModFin S f) (x : B)
    (eL : ℕ → {a : S | a.val ≤ x}) (q : S) (hq : q.val ⊓ xᶜ ≠ ⊥) (k : ℕ) :
    (f q \ ⋃ i ∈ Finset.range (k + 1), f (eL i).val).Infinite := by
  have hjoin : ∀ F : Finset ℕ, ∃ a : S, a.val ≤ x ∧
      AlmostSub (⋃ i ∈ F, f (eL i).val) (f a) := by
    intro F
    induction F using Finset.cons_induction with
    | empty => exact ⟨⟨⊥, hf.bot_mem⟩, bot_le, by simp [AlmostSub]⟩
    | cons i s his ih =>
      obtain ⟨a₀, ha₀, hsub₀⟩ := ih
      refine ⟨⟨(eL i).val.val ⊔ a₀.val, hf.sup_mem (eL i).val.property a₀.property⟩,
        sup_le (eL i).property ha₀, ?_⟩
      refine almostSub_trans ?_ (hf.map_sup (eL i).val a₀).2
      have h1 := almostSub_union (almostSub_refl (f (eL i).val)) hsub₀
      exact almostSub_trans (almostSub_of_subset (by
        intro n hn; simp only [Finset.mem_cons, iUnion_iUnion_eq_or_left] at hn; exact hn)) h1
  obtain ⟨a, ha, hsub⟩ := hjoin (Finset.range (k + 1))
  have hne : q.val ⊓ a.valᶜ ≠ ⊥ := by
    intro hbot
    exact hq (le_bot_iff.mp ((inf_le_inf_left q.val (compl_le_compl ha)).trans hbot.le))
  have hinf := hf.map_sdiff_infinite hne
  exact infinite_of_almostSub hinf (hsub.subset fun n ⟨⟨hnq, hna⟩, hnot⟩ => by
    have hmem : n ∈ ⋃ i ∈ Finset.range (k + 1), f (eL i).val := by
      by_contra h'; exact hnot ⟨hnq, h'⟩
    exact ⟨hmem, hna⟩)

/-- Key one-step interpolation lemma for Parovičenko's embedding. -/
private theorem exists_split_element {B : Type} [BooleanAlgebra B]
    {S : Set B} (hScnt : S.Countable) {f : S → Set ℕ} (hf : IsSubalgModFin S f) (x : B) :
    ∃ C : Set ℕ,
      (∀ a : S, a.val ≤ x → AlmostSub (f a) C) ∧
      (∀ b : S, x ≤ b.val → AlmostSub C (f b)) ∧
      (∀ p : S, p.val ⊓ x ≠ ⊥ → (f p ∩ C).Infinite) ∧
      (∀ q : S, q.val ⊓ xᶜ ≠ ⊥ → (f q \ C).Infinite) := by
  classical
  have : Countable S := hScnt.to_subtype
  let L : Set S := {a : S | a.val ≤ x}
  let U : Set S := {b : S | x ≤ b.val}
  have hLne : L.Nonempty := ⟨⟨⊥, hf.bot_mem⟩, bot_le⟩
  have hUne : U.Nonempty := ⟨⟨⊤, hf.top_mem⟩, le_top⟩
  have : Nonempty L := hLne.to_subtype
  have : Nonempty U := hUne.to_subtype
  obtain ⟨eL, heL⟩ := exists_surjective_nat L
  obtain ⟨eU, heU⟩ := exists_surjective_nat U
  obtain ⟨C₀, hC₀L, hC₀U⟩ := dubois_reymond_sep (fun i => f (eL i).val) (fun j => f (eU j).val)
    fun i j => hf.map_mono ((eL i).property.trans (eU j).property)
  let P' : Set S := {p : S | p.val ⊓ x ≠ ⊥ ∧ ∀ a : S, a.val ≤ x → p.val ⊓ a.val = ⊥}
  let Q' : Set S := {q : S | q.val ⊓ xᶜ ≠ ⊥ ∧ ∀ b : S, x ≤ b.val → q.val ≤ b.val}
  let eP : ℕ → Option P' := fun n =>
    if h : P'.Nonempty then
      have : Nonempty P' := h.to_subtype
      some ((Classical.choose (exists_surjective_nat P')) (Nat.unpair n).1)
    else none
  let eQ : ℕ → Option Q' := fun n =>
    if h : Q'.Nonempty then
      have : Nonempty Q' := h.to_subtype
      some ((Classical.choose (exists_surjective_nat Q')) (Nat.unpair n).1)
    else none
  have hpickP : ∀ (k m : ℕ), ∃ u : ℕ, m ≤ u ∧
      ∀ p : P', eP k = some p → u ∈ f p.val ∩ ⋂ j ∈ Finset.range (k + 1), f (eU j).val := by
    intro k m
    cases h : eP k with
    | none => exact ⟨m, le_rfl, fun _ hp => by simp only [reduceCtorEq] at hp⟩
    | some p =>
      obtain ⟨u, hu, hum⟩ := (split_upper_inter_infinite hf x eU p.val p.property.1 k).exists_gt m
      exact ⟨u, hum.le, fun p' hp => by cases hp; exact hu⟩
  have hpickQ : ∀ (k m : ℕ), ∃ v : ℕ, m ≤ v ∧
      ∀ q : Q', eQ k = some q → v ∈ f q.val \ ⋃ i ∈ Finset.range (k + 1), f (eL i).val := by
    intro k m
    cases h : eQ k with
    | none => exact ⟨m, le_rfl, fun _ hq => by simp only [reduceCtorEq] at hq⟩
    | some q =>
      obtain ⟨v, hv, hvm⟩ := (split_lower_sdiff_infinite hf x eL q.val q.property.1 k).exists_gt m
      exact ⟨v, hvm.le, fun q' hq => by cases hq; exact hv⟩
  let uv : ℕ → ℕ × ℕ := Nat.rec
    (let u0 := Classical.choose (hpickP 0 0)
     let v0 := Classical.choose (hpickQ 0 (u0 + 1))
     (u0, v0))
    (fun k prev =>
     let uk := Classical.choose (hpickP (k + 1) (prev.2 + 1))
     let vk := Classical.choose (hpickQ (k + 1) (uk + 1))
     (uk, vk))
  have huv_lt : ∀ k : ℕ, (uv k).1 < (uv k).2 := by
    intro k
    cases k with
    | zero => exact Nat.succ_le_iff.mp (Classical.choose_spec (hpickQ 0 _)).1
    | succ k => exact Nat.succ_le_iff.mp (Classical.choose_spec (hpickQ (k + 1) _)).1
  have huv_step : ∀ k : ℕ, (uv k).2 < (uv (k + 1)).1 := fun k =>
    Nat.succ_le_iff.mp (Classical.choose_spec (hpickP (k + 1) ((uv k).2 + 1))).1
  have huv_mono2 : StrictMono (fun k => (uv k).2) :=
    strictMono_nat_of_lt_succ fun k => (huv_step k).trans (huv_lt (k + 1))
  have huv_mono1 : StrictMono (fun k => (uv k).1) :=
    strictMono_nat_of_lt_succ fun k => (huv_lt k).trans (huv_step k)
  have huv_disj : ∀ j k : ℕ, (uv j).1 ≠ (uv k).2 := by
    intro j k heq
    rcases le_or_gt j k with hjk | hkj
    · have := (huv_mono1.monotone hjk).trans_lt (huv_lt k); omega
    · have := (huv_mono2.monotone (Nat.le_pred_of_lt hkj)).trans_lt
        (by simpa [Nat.sub_add_cancel (Nat.zero_lt_of_lt hkj)] using huv_step (j - 1))
      omega
  have hu_spec : ∀ (k : ℕ) (p : P'), eP k = some p →
      (uv k).1 ∈ f p.val ∩ ⋂ j ∈ Finset.range (k + 1), f (eU j).val := by
    intro k p hp
    cases k with
    | zero => exact (Classical.choose_spec (hpickP 0 0)).2 p hp
    | succ k => exact (Classical.choose_spec (hpickP (k + 1) ((uv k).2 + 1))).2 p hp
  have hv_spec : ∀ (k : ℕ) (q : Q'), eQ k = some q →
      (uv k).2 ∈ f q.val \ ⋃ i ∈ Finset.range (k + 1), f (eL i).val := by
    intro k q hq
    cases k with
    | zero => exact (Classical.choose_spec (hpickQ 0 _)).2 q hq
    | succ k => exact (Classical.choose_spec (hpickQ (k + 1) _)).2 q hq
  let E₁ : Set ℕ := {n | ∃ k, (eP k).isSome ∧ n = (uv k).1}
  let E₂ : Set ℕ := {n | ∃ k, (eQ k).isSome ∧ n = (uv k).2}
  let C : Set ℕ := (C₀ ∪ E₁) \ E₂
  have hCL : ∀ a : S, a.val ≤ x → AlmostSub (f a) C := by
    intro a ha
    obtain ⟨i, hi⟩ := heL ⟨a, ha⟩
    have hE₂ : (f a ∩ E₂).Finite := by
      have hsub : f a ∩ E₂ ⊆ (Finset.range i).image (fun k => (uv k).2) := by
        rintro n ⟨hna, k, hk, rfl⟩
        rcases Option.isSome_iff_exists.mp hk with ⟨q, hq⟩
        by_contra hnot
        have hki : i ≤ k := by
          by_contra hlt
          exact hnot (Finset.mem_coe.mpr
            (Finset.mem_image_of_mem _ (Finset.mem_range.mpr (by omega))))
        exact (hv_spec k q hq).2 (mem_iUnion₂.mpr
          ⟨i, Finset.mem_range.mpr (by omega), by simpa only [hi] using hna⟩)
      exact ((Finset.range i).image (fun k => (uv k).2)).finite_toSet.subset hsub
    have hL₀ : AlmostSub (f a) C₀ := by simpa only [hi] using hC₀L i
    exact (hL₀.union hE₂).subset fun n ⟨hna, hnC⟩ => by
      by_cases hn2 : n ∈ E₂
      · exact Or.inr ⟨hna, hn2⟩
      · exact Or.inl ⟨hna, fun h0 => hnC ⟨Or.inl h0, hn2⟩⟩
  have hCU : ∀ b : S, x ≤ b.val → AlmostSub C (f b) := by
    intro b hb
    obtain ⟨j, hj⟩ := heU ⟨b, hb⟩
    have hE₁ : (E₁ \ f b).Finite := by
      have hsub : E₁ \ f b ⊆ (Finset.range j).image (fun k => (uv k).1) := by
        rintro n ⟨⟨k, hk, rfl⟩, hnb⟩
        rcases Option.isSome_iff_exists.mp hk with ⟨p, hp⟩
        by_contra hnot
        have hkj : j ≤ k := by
          by_contra hlt
          exact hnot (Finset.mem_coe.mpr
            (Finset.mem_image_of_mem _ (Finset.mem_range.mpr (by omega))))
        have hbj := mem_iInter₂.mp (hu_spec k p hp).2 j (Finset.mem_range.mpr (by omega))
        rw [hj] at hbj
        exact hnb hbj
      exact ((Finset.range j).image (fun k => (uv k).1)).finite_toSet.subset hsub
    have hU₀ : AlmostSub C₀ (f b) := by simpa only [hj] using hC₀U j
    exact (hU₀.union hE₁).subset fun n ⟨⟨hn01, _⟩, hnb⟩ => by
      rcases hn01 with h0 | h1
      · exact Or.inl ⟨h0, hnb⟩
      · exact Or.inr ⟨h1, hnb⟩
  refine ⟨C, hCL, hCU, ?_, ?_⟩
  · intro p hp
    by_cases hex : ∃ a : S, a.val ≤ x ∧ p.val ⊓ a.val ≠ ⊥
    · obtain ⟨a, hax, hpa⟩ := hex
      have hinf := hf.map_inf_of_ne_bot ⟨p.val ⊓ a.val, hf.inf_mem p.property a.property⟩ hpa
      exact infinite_of_almostSub hinf
        (almostSub_trans (hf.map_inf p a).1 (almostSub_inter (almostSub_refl (f p)) (hCL a hax)))
    · push Not at hex
      have hpP : p ∈ P' := ⟨hp, hex⟩
      have hPne : P'.Nonempty := ⟨p, hpP⟩
      have : Nonempty P' := hPne.to_subtype
      obtain ⟨m, hm⟩ := Classical.choose_spec (exists_surjective_nat P') ⟨p, hpP⟩
      have hinj : Injective (fun t : ℕ => (uv (Nat.pair m t)).1) :=
        huv_mono1.injective.comp fun t₁ t₂ ht => by
          have := congrArg Nat.unpair ht
          simp only [Nat.unpair_pair, Prod.mk.injEq] at this
          exact this.2
      refine (Set.infinite_range_of_injective hinj).mono ?_
      rintro _ ⟨t, rfl⟩
      have hePt : eP (Nat.pair m t) = some ⟨p, hpP⟩ := by
        simp only [eP, hPne, ↓reduceDIte, Nat.unpair_pair, hm]
      refine ⟨(hu_spec (Nat.pair m t) ⟨p, hpP⟩ hePt).1,
        Or.inr ⟨Nat.pair m t, by simp only [hePt, Option.isSome_some], rfl⟩, ?_⟩
      rintro ⟨k, _, heq⟩
      exact huv_disj (Nat.pair m t) k heq
  · intro q hq
    by_cases hex : ∃ b : S, x ≤ b.val ∧ q.val ⊓ b.valᶜ ≠ ⊥
    · obtain ⟨b, hxb, hqb⟩ := hex
      have hinf := hf.map_sdiff_infinite hqb
      exact infinite_of_almostSub hinf
        (almostSub_inter (almostSub_refl (f q)) (almostSub_compl (hCU b hxb)))
    · push Not at hex
      have hqQ : q ∈ Q' := ⟨hq, fun b hxb => by
        have h0 := hex b hxb
        rwa [← _root_.sdiff_eq, sdiff_eq_bot_iff] at h0⟩
      have hQne : Q'.Nonempty := ⟨q, hqQ⟩
      have : Nonempty Q' := hQne.to_subtype
      obtain ⟨m, hm⟩ := Classical.choose_spec (exists_surjective_nat Q') ⟨q, hqQ⟩
      have hinj : Injective (fun t : ℕ => (uv (Nat.pair m t)).2) :=
        huv_mono2.injective.comp fun t₁ t₂ ht => by
          have := congrArg Nat.unpair ht
          simp only [Nat.unpair_pair, Prod.mk.injEq] at this
          exact this.2
      refine (Set.infinite_range_of_injective hinj).mono ?_
      rintro _ ⟨t, rfl⟩
      have heQt : eQ (Nat.pair m t) = some ⟨q, hqQ⟩ := by
        simp only [eQ, hQne, ↓reduceDIte, Nat.unpair_pair, hm]
      exact ⟨(hv_spec (Nat.pair m t) ⟨q, hqQ⟩ heQt).1,
        fun hC => hC.2 ⟨Nat.pair m t, by simp only [heQt, Option.isSome_some], rfl⟩⟩

/-- Extend a mod-Fin embedding of a countable subalgebra `S ⊆ B` literally to the subalgebra
generated by `S ∪ {x}`. -/
private theorem extend_subalg_one {B : Type} [BooleanAlgebra B]
    {S : Set B} (hScnt : S.Countable) {f : S → Set ℕ} (hf : IsSubalgModFin S f) (x : B) :
    ∃ (S' : Set B) (f' : S' → Set ℕ) (hsub : S ⊆ S'),
      x ∈ S' ∧ S'.Countable ∧ IsSubalgModFin S' f' ∧
      ∀ (a : B) (ha : a ∈ S), f' ⟨a, hsub ha⟩ = f ⟨a, ha⟩ := by
  classical
  obtain ⟨C, hCL, hCU, hCP, hCQ⟩ := exists_split_element hScnt hf x
  let S' : Set B := {y : B | ∃ a b : S, y = (a.val ⊓ x) ⊔ (b.val ⊓ xᶜ)}
  have hsub : S ⊆ S' := fun a ha => ⟨⟨a, ha⟩, ⟨a, ha⟩, by
    rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]⟩
  have hxS' : x ∈ S' := ⟨⟨⊤, hf.top_mem⟩, ⟨⊥, hf.bot_mem⟩, by simp⟩
  have hS'cnt : S'.Countable := by
    have hprod : (Set.range fun p : S × S => (p.1.val ⊓ x) ⊔ (p.2.val ⊓ xᶜ)).Countable := by
      have : Countable S := hScnt.to_subtype
      exact Set.countable_range _
    exact hprod.mono fun y hy => by rcases hy with ⟨a, b, rfl⟩; exact ⟨(a, b), rfl⟩
  have hwell : ∀ a₁ b₁ a₂ b₂ : S,
      (a₁.val ⊓ x) ⊔ (b₁.val ⊓ xᶜ) = (a₂.val ⊓ x) ⊔ (b₂.val ⊓ xᶜ) →
      AlmostEq ((f a₁ ∩ C) ∪ (f b₁ \ C)) ((f a₂ ∩ C) ∪ (f b₂ \ C)) := by
    intro a₁ b₁ a₂ b₂ heq
    have hax : a₁.val ⊓ x = a₂.val ⊓ x := by
      have := congrArg (· ⊓ x) heq
      simp only [inf_sup_right, inf_assoc, inf_idem, compl_inf_self, inf_bot_eq, sup_bot_eq] at this
      exact this
    have hbx : b₁.val ⊓ xᶜ = b₂.val ⊓ xᶜ := by
      have := congrArg (· ⊓ xᶜ) heq
      simp only [inf_sup_right, inf_assoc, inf_idem, inf_compl_self, inf_bot_eq, bot_sup_eq] at this
      exact this
    have hsub1 : ∀ u v : S, u.val ⊓ x = v.val ⊓ x → AlmostSub (f u ∩ C) (f v ∩ C) := by
      intro u v huv
      have hle : x ≤ (u.val ⊓ v.valᶜ)ᶜ := by
        rw [le_compl_iff_disjoint_left, disjoint_iff]
        calc (u.val ⊓ v.valᶜ) ⊓ x = (u.val ⊓ x) ⊓ v.valᶜ := by ac_rfl
          _ = (v.val ⊓ x) ⊓ v.valᶜ := by rw [huv]
          _ = (v.val ⊓ v.valᶜ) ⊓ x := by ac_rfl
          _ = ⊥ := by simp only [inf_compl_self, bot_le, inf_of_le_left]
      have hCU' := hCU ⟨(u.val ⊓ v.valᶜ)ᶜ, hf.compl_mem (hf.inf_mem u.property
        (hf.compl_mem v.property))⟩ hle
      have hfeq := almostEq_trans (hf.map_compl ⟨u.val ⊓ v.valᶜ,
        hf.inf_mem u.property (hf.compl_mem v.property)⟩)
        (almostEq_compl (almostEq_trans (hf.map_inf u ⟨v.valᶜ, hf.compl_mem v.property⟩)
          (almostEq_inter (almostEq_refl (f u)) (hf.map_compl v))))
      have hCuv : AlmostSub C (f u ∩ (f v)ᶜ)ᶜ := almostSub_trans hCU' hfeq.1
      exact hCuv.subset fun n ⟨⟨hnu, hnC⟩, hnot⟩ =>
        ⟨hnC, fun h => h ⟨hnu, fun hnv => hnot ⟨hnv, hnC⟩⟩⟩
    have hsub2 : ∀ u v : S, u.val ⊓ xᶜ = v.val ⊓ xᶜ → AlmostSub (f u \ C) (f v \ C) := by
      intro u v huv
      have hle : u.val ⊓ v.valᶜ ≤ x := by
        rw [← sdiff_eq_bot_iff, _root_.sdiff_eq]
        calc (u.val ⊓ v.valᶜ) ⊓ xᶜ = (u.val ⊓ xᶜ) ⊓ v.valᶜ := by ac_rfl
          _ = (v.val ⊓ xᶜ) ⊓ v.valᶜ := by rw [huv]
          _ = (v.val ⊓ v.valᶜ) ⊓ xᶜ := by ac_rfl
          _ = ⊥ := by simp only [inf_compl_self, bot_le, inf_of_le_left]
      have hCL' := hCL ⟨u.val ⊓ v.valᶜ, hf.inf_mem u.property (hf.compl_mem v.property)⟩ hle
      have hfeq := almostEq_trans (hf.map_inf u ⟨v.valᶜ, hf.compl_mem v.property⟩)
        (almostEq_inter (almostEq_refl (f u)) (hf.map_compl v))
      have huvC : AlmostSub (f u ∩ (f v)ᶜ) C := almostSub_trans hfeq.2 hCL'
      exact huvC.subset fun n ⟨⟨hnu, hnC⟩, hnot⟩ =>
        ⟨⟨hnu, fun hnv => hnot ⟨hnv, hnC⟩⟩, hnC⟩
    exact ⟨almostSub_union (hsub1 a₁ a₂ hax) (hsub2 b₁ b₂ hbx),
      almostSub_union (hsub1 a₂ a₁ hax.symm) (hsub2 b₂ b₁ hbx.symm)⟩
  let f' : S' → Set ℕ := fun y =>
    if hy : y.val ∈ S then f ⟨y.val, hy⟩
    else
      let a := Classical.choose y.property
      let b := Classical.choose (Classical.choose_spec y.property)
      (f a ∩ C) ∪ (f b \ C)
  have hf'_eq : ∀ (y : S') (a b : S), y.val = (a.val ⊓ x) ⊔ (b.val ⊓ xᶜ) →
      AlmostEq (f' y) ((f a ∩ C) ∪ (f b \ C)) := by
    intro y a b hy
    dsimp only [f']
    split_ifs with hmem
    · have h1 := hwell ⟨y.val, hmem⟩ ⟨y.val, hmem⟩ a b (by
        rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]; exact hy)
      have hset : (f ⟨y.val, hmem⟩ ∩ C) ∪ (f ⟨y.val, hmem⟩ \ C) = f ⟨y.val, hmem⟩ := by
        ext n; by_cases h : n ∈ C <;> simp
      rwa [hset] at h1
    · let a₀ := Classical.choose y.property
      let b₀ := Classical.choose (Classical.choose_spec y.property)
      have hy₀ : y.val = (a₀.val ⊓ x) ⊔ (b₀.val ⊓ xᶜ) :=
        Classical.choose_spec (Classical.choose_spec y.property)
      exact hwell a₀ b₀ a b (hy₀.symm.trans hy)
  have hS'_bot : (⊥ : B) ∈ S' := hsub hf.bot_mem
  have hcompl_id : ∀ u v : B, ((u ⊓ x) ⊔ (v ⊓ xᶜ))ᶜ = (uᶜ ⊓ x) ⊔ (vᶜ ⊓ xᶜ) := by
    intro u v
    rw [compl_sup, compl_inf, compl_inf, compl_compl]
    apply le_antisymm
    · calc (uᶜ ⊔ xᶜ) ⊓ (vᶜ ⊔ x)
          = ((uᶜ ⊔ xᶜ) ⊓ vᶜ) ⊔ ((uᶜ ⊔ xᶜ) ⊓ x) := inf_sup_left _ _ _
        _ = ((uᶜ ⊓ vᶜ) ⊔ (xᶜ ⊓ vᶜ)) ⊔ ((uᶜ ⊓ x) ⊔ (xᶜ ⊓ x)) := by
            rw [inf_sup_right, inf_sup_right]
        _ = ((uᶜ ⊓ vᶜ) ⊔ (vᶜ ⊓ xᶜ)) ⊔ (uᶜ ⊓ x) := by simp only [inf_comm xᶜ vᶜ, compl_inf_self,
            bot_le, sup_of_le_left]
        _ ≤ (uᶜ ⊓ x) ⊔ (vᶜ ⊓ xᶜ) := by
            refine sup_le (sup_le ?_ le_sup_right) le_sup_left
            calc uᶜ ⊓ vᶜ = (uᶜ ⊓ vᶜ) ⊓ (x ⊔ xᶜ) := by simp only [sup_compl_eq_top, le_top,
                inf_of_le_left]
              _ = ((uᶜ ⊓ vᶜ) ⊓ x) ⊔ ((uᶜ ⊓ vᶜ) ⊓ xᶜ) := inf_sup_left _ _ _
              _ ≤ (uᶜ ⊓ x) ⊔ (vᶜ ⊓ xᶜ) :=
                sup_le_sup (inf_le_inf_right x inf_le_left) (inf_le_inf_right xᶜ inf_le_right)
    · refine sup_le ?_ ?_
      · exact le_inf (inf_le_left.trans le_sup_left) (inf_le_right.trans le_sup_right)
      · exact le_inf (inf_le_right.trans le_sup_right) (inf_le_left.trans le_sup_left)
  have hinf_id : ∀ u₁ v₁ u₂ v₂ : B,
      ((u₁ ⊓ x) ⊔ (v₁ ⊓ xᶜ)) ⊓ ((u₂ ⊓ x) ⊔ (v₂ ⊓ xᶜ)) =
      ((u₁ ⊓ u₂) ⊓ x) ⊔ ((v₁ ⊓ v₂) ⊓ xᶜ) := by
    intro u₁ v₁ u₂ v₂
    rw [inf_sup_left, inf_sup_right, inf_sup_right]
    have h1 : (u₁ ⊓ x) ⊓ (u₂ ⊓ x) = (u₁ ⊓ u₂) ⊓ x := by ac_rfl
    have h2 : (v₁ ⊓ xᶜ) ⊓ (u₂ ⊓ x) = ⊥ := by
      calc (v₁ ⊓ xᶜ) ⊓ (u₂ ⊓ x) = (v₁ ⊓ u₂) ⊓ (xᶜ ⊓ x) := by ac_rfl
        _ = ⊥ := by simp only [compl_inf_self, bot_le, inf_of_le_right]
    have h3 : (u₁ ⊓ x) ⊓ (v₂ ⊓ xᶜ) = ⊥ := by
      calc (u₁ ⊓ x) ⊓ (v₂ ⊓ xᶜ) = (u₁ ⊓ v₂) ⊓ (x ⊓ xᶜ) := by ac_rfl
        _ = ⊥ := by simp only [inf_compl_self, bot_le, inf_of_le_right]
    have h4 : (v₁ ⊓ xᶜ) ⊓ (v₂ ⊓ xᶜ) = (v₁ ⊓ v₂) ⊓ xᶜ := by ac_rfl
    rw [h1, h2, h3, h4, sup_bot_eq, bot_sup_eq]
  have hS'_compl : ∀ {y}, y ∈ S' → yᶜ ∈ S' := by
    rintro y ⟨a, b, rfl⟩
    exact ⟨⟨a.valᶜ, hf.compl_mem a.property⟩, ⟨b.valᶜ, hf.compl_mem b.property⟩,
      hcompl_id a.val b.val⟩
  have hS'_inf : ∀ {y z}, y ∈ S' → z ∈ S' → y ⊓ z ∈ S' := by
    rintro y z ⟨a₁, b₁, rfl⟩ ⟨a₂, b₂, rfl⟩
    exact ⟨⟨a₁.val ⊓ a₂.val, hf.inf_mem a₁.property a₂.property⟩,
      ⟨b₁.val ⊓ b₂.val, hf.inf_mem b₁.property b₂.property⟩, hinf_id a₁.val b₁.val a₂.val b₂.val⟩
  have hf'_ok : IsSubalgModFin S' f' :=
    { bot_mem := hS'_bot
      compl_mem := hS'_compl
      inf_mem := hS'_inf
      map_bot := by simp only [f', hf.bot_mem, ↓reduceDIte]; exact hf.map_bot
      map_compl := fun y => by
        rcases y.property with ⟨a, b, hy⟩
        have hc : y.valᶜ = (a.valᶜ ⊓ x) ⊔ (b.valᶜ ⊓ xᶜ) := by rw [hy]; exact hcompl_id a.val b.val
        have h1 := hf'_eq ⟨y.valᶜ, hS'_compl y.property⟩ ⟨a.valᶜ, hf.compl_mem a.property⟩
          ⟨b.valᶜ, hf.compl_mem b.property⟩ hc
        have h2 := almostEq_union (almostEq_inter (hf.map_compl a) (almostEq_refl C))
          (almostEq_inter (hf.map_compl b) (almostEq_refl Cᶜ))
        have h3 := almostEq_compl (hf'_eq y a b hy)
        refine almostEq_trans h1 (almostEq_trans h2 (almostEq_trans ?_ (almostEq_symm h3)))
        have hset : ((f a)ᶜ ∩ C) ∪ ((f b)ᶜ ∩ Cᶜ) = ((f a ∩ C) ∪ (f b \ C))ᶜ := by
          ext n; by_cases hn : n ∈ C <;> simp [hn]
        rw [hset]; exact almostEq_refl _
      map_inf := fun y z => by
        rcases y.property with ⟨a₁, b₁, hy⟩
        rcases z.property with ⟨a₂, b₂, hz⟩
        have hinf_eq : y.val ⊓ z.val = ((a₁.val ⊓ a₂.val) ⊓ x) ⊔ ((b₁.val ⊓ b₂.val) ⊓ xᶜ) := by
          rw [hy, hz]; exact hinf_id a₁.val b₁.val a₂.val b₂.val
        have h1 := hf'_eq ⟨y.val ⊓ z.val, hS'_inf y.property z.property⟩
          ⟨a₁.val ⊓ a₂.val, hf.inf_mem a₁.property a₂.property⟩
          ⟨b₁.val ⊓ b₂.val, hf.inf_mem b₁.property b₂.property⟩ hinf_eq
        have h2 := almostEq_union (almostEq_inter (hf.map_inf a₁ a₂) (almostEq_refl C))
          (almostEq_inter (hf.map_inf b₁ b₂) (almostEq_refl Cᶜ))
        have h3 := almostEq_inter (hf'_eq y a₁ b₁ hy) (hf'_eq z a₂ b₂ hz)
        refine almostEq_trans h1 (almostEq_trans h2 (almostEq_trans ?_ (almostEq_symm h3)))
        have hset : ((f a₁ ∩ f a₂) ∩ C) ∪ ((f b₁ ∩ f b₂) ∩ Cᶜ) =
            ((f a₁ ∩ C) ∪ (f b₁ \ C)) ∩ ((f a₂ ∩ C) ∪ (f b₂ \ C)) := by
          ext n; by_cases hn : n ∈ C <;> simp [hn]
        rw [hset]; exact almostEq_refl _
      map_inf_of_ne_bot := fun y hne => by
        rcases y.property with ⟨a, b, hy⟩
        have heq := hf'_eq y a b hy
        have hcase : a.val ⊓ x ≠ ⊥ ∨ b.val ⊓ xᶜ ≠ ⊥ := by
          by_contra h; push Not at h; exact hne (by rw [hy, h.1, h.2, bot_sup_eq])
        rcases hcase with ha | hb
        · exact infinite_of_almostSub ((hCP a ha).mono subset_union_left) heq.2
        · exact infinite_of_almostSub ((hCQ b hb).mono subset_union_right) heq.2 }
  exact ⟨S', f', hsub, hxS', hS'cnt, hf'_ok, fun a ha => by simp only [f', ha, ↓reduceDIte]⟩

private abbrev SubalgStage (B : Type) [BooleanAlgebra B] : Type :=
  {p : Set B × (B → Set ℕ) // p.1.Countable ∧ IsSubalgModFin p.1 (fun a => p.2 a.val)}

open Classical in
private noncomputable def baseSubalgStage (B : Type) [BooleanAlgebra B] [Nontrivial B] :
    SubalgStage B :=
  ⟨({⊥, ⊤}, fun a => if a = ⊥ then ∅ else univ),
    ((Set.finite_singleton (⊤ : B)).insert ⊥).countable,
    { bot_mem := Or.inl rfl
      compl_mem := by
        rintro a (rfl | rfl)
        · exact Or.inr compl_bot
        · exact Or.inl compl_top
      inf_mem := by
        rintro a b (rfl | rfl) (rfl | rfl) <;> simp
      map_bot := by simp only [↓reduceIte, finite_empty]
      map_compl := fun ⟨a, ha⟩ => by
        dsimp only
        rcases ha with rfl | rfl
        · simp only [compl_bot, top_ne_bot, ↓reduceIte, compl_empty]
          exact almostEq_refl _
        · simp only [compl_top, top_ne_bot, ↓reduceIte, compl_univ]
          exact almostEq_refl _
      map_inf := fun ⟨a, ha⟩ ⟨b, hb⟩ => by
        dsimp only
        rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
        · simp only [Std.le_refl, inf_of_le_left, ↓reduceIte, almostEq_refl]
        · simp only [le_top, inf_of_le_left, ↓reduceIte, top_ne_bot, subset_univ, almostEq_refl]
        · simp only [le_top, inf_of_le_right, ↓reduceIte, top_ne_bot, subset_univ, almostEq_refl]
        · simp only [Std.le_refl, inf_of_le_left, top_ne_bot, ↓reduceIte, almostEq_refl]
      map_inf_of_ne_bot := fun a hne => by
        simp only [hne, ↓reduceIte]; exact Set.infinite_univ }⟩

private theorem extend_coherent_stage {B : Type} [BooleanAlgebra B] [Nontrivial B]
    (α : TopologyByExample.OmegaOne) (x : B)
    (prev : ∀ β < α, SubalgStage B)
    (hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
      (prev β₁ h₁).val.1 ⊆ (prev β₂ h₂).val.1 ∧
      ∀ a ∈ (prev β₁ h₁).val.1, (prev β₂ h₂).val.2 a = (prev β₁ h₁).val.2 a) :
    ∃ st : SubalgStage B,
      x ∈ st.val.1 ∧
      (∀ β (hβ : β < α), (prev β hβ).val.1 ⊆ st.val.1) ∧
      (∀ β (hβ : β < α), ∀ a ∈ (prev β hβ).val.1, st.val.2 a = (prev β hβ).val.2 a) := by
  classical
  let base := baseSubalgStage B
  let S_prev : Set B := base.val.1 ∪ ⋃ β : Set.Iio α, (prev β.val β.property).val.1
  have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
  have hS_cnt : S_prev.Countable :=
    base.property.1.union (Set.countable_iUnion fun β => (prev β.val β.property).property.1)
  let f_prev : S_prev → Set ℕ := fun a =>
    if h : ∃ β : Set.Iio α, a.val ∈ (prev β.val β.property).val.1 then
      (prev (Classical.choose h).val (Classical.choose h).property).val.2 a.val
    else base.val.2 a.val
  have hf_agree : ∀ (β : TopologyByExample.OmegaOne) (hβ : β < α) (a : B)
      (ha : a ∈ (prev β hβ).val.1),
      f_prev ⟨a, Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, ha⟩)⟩ = (prev β hβ).val.2 a := by
    intro β hβ a ha
    have hex : ∃ γ : Set.Iio α, a ∈ (prev γ.val γ.property).val.1 := ⟨⟨β, hβ⟩, ha⟩
    simp only [f_prev, hex, ↓reduceDIte]
    set γ := Classical.choose hex
    have hγ : a ∈ (prev γ.val γ.property).val.1 := Classical.choose_spec hex
    rcases le_total γ.val β with hle | hle
    · exact ((hcoh γ.val γ.property β hβ hle).2 a hγ).symm
    · exact (hcoh β hβ γ.val γ.property hle).2 a ha
  have hS_bot : (⊥ : B) ∈ S_prev := Or.inl base.property.2.bot_mem
  have hS_compl : ∀ {a}, a ∈ S_prev → aᶜ ∈ S_prev := by
    rintro a (ha | ha)
    · exact Or.inl (base.property.2.compl_mem ha)
    · obtain ⟨β, hβ⟩ := Set.mem_iUnion.mp ha
      exact Or.inr (Set.mem_iUnion.mpr ⟨β, (prev β.val β.property).property.2.compl_mem hβ⟩)
  have hS_inf : ∀ {a b}, a ∈ S_prev → b ∈ S_prev → a ⊓ b ∈ S_prev := by
    rintro a b ha hb
    by_cases h1 : ∃ β : Set.Iio α, a ∈ (prev β.val β.property).val.1
    · obtain ⟨β₁, hβ₁⟩ := h1
      by_cases h2 : ∃ β : Set.Iio α, b ∈ (prev β.val β.property).val.1
      · obtain ⟨β₂, hβ₂⟩ := h2
        rcases le_total β₁.val β₂.val with hle | hle
        · exact Or.inr (Set.mem_iUnion.mpr ⟨β₂,
            (prev β₂.val β₂.property).property.2.inf_mem
              ((hcoh β₁.val β₁.property β₂.val β₂.property hle).1 hβ₁) hβ₂⟩)
        · exact Or.inr (Set.mem_iUnion.mpr ⟨β₁,
            (prev β₁.val β₁.property).property.2.inf_mem hβ₁
              ((hcoh β₂.val β₂.property β₁.val β₁.property hle).1 hβ₂)⟩)
      · rcases hb with hb | hb
        · rcases hb with rfl | rfl
          · exact Or.inl (by simp [base, baseSubalgStage])
          · exact Or.inr (Set.mem_iUnion.mpr ⟨β₁, by simpa only [le_top, inf_of_le_left] using hβ₁⟩)
        · exact (h2 (Set.mem_iUnion.mp hb)).elim
    · rcases ha with ha | ha
      · rcases ha with rfl | rfl
        · exact Or.inl (by simp [base, baseSubalgStage])
        · simpa only [le_top, inf_of_le_right] using hb
      · exact (h1 (Set.mem_iUnion.mp ha)).elim
  have hprev_ok : IsSubalgModFin S_prev f_prev :=
    { bot_mem := hS_bot
      compl_mem := hS_compl
      inf_mem := hS_inf
      map_bot := by
        by_cases hex : ∃ β : Set.Iio α, (⊥ : B) ∈ (prev β.val β.property).val.1
        · obtain ⟨β, hβ⟩ := hex
          rw [hf_agree β.val β.property ⊥ hβ]
          exact (prev β.val β.property).property.2.map_bot
        · simp only [f_prev, hex, ↓reduceDIte]; exact base.property.2.map_bot
      map_compl := fun a => by
        by_cases hex : ∃ β : Set.Iio α, a.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β, hβ⟩ := hex
          have hc : a.valᶜ ∈ (prev β.val β.property).val.1 :=
            (prev β.val β.property).property.2.compl_mem hβ
          rw [hf_agree β.val β.property a.val hβ, hf_agree β.val β.property a.valᶜ hc]
          exact (prev β.val β.property).property.2.map_compl ⟨a.val, hβ⟩
        · have ha0 : a.val ∈ base.val.1 :=
            a.property.resolve_right fun h => hex (Set.mem_iUnion.mp h)
          have hexc : ¬ ∃ β : Set.Iio α, a.valᶜ ∈ (prev β.val β.property).val.1 := by
            rintro ⟨β, hβ⟩
            exact hex ⟨β, by simpa using (prev β.val β.property).property.2.compl_mem hβ⟩
          simp only [f_prev, hex, hexc, ↓reduceDIte]
          exact base.property.2.map_compl ⟨a.val, ha0⟩
      map_inf := fun a b => by
        by_cases h1 : ∃ β : Set.Iio α, a.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β₁, hβ₁⟩ := h1
          by_cases h2 : ∃ β : Set.Iio α, b.val ∈ (prev β.val β.property).val.1
          · obtain ⟨β₂, hβ₂⟩ := h2
            rcases le_total β₁.val β₂.val with hle | hle
            · have ha₂ := (hcoh β₁.val β₁.property β₂.val β₂.property hle).1 hβ₁
              have hab := (prev β₂.val β₂.property).property.2.inf_mem ha₂ hβ₂
              rw [hf_agree β₂.val β₂.property a.val ha₂, hf_agree β₂.val β₂.property b.val hβ₂,
                hf_agree β₂.val β₂.property (a.val ⊓ b.val) hab]
              exact (prev β₂.val β₂.property).property.2.map_inf ⟨a.val, ha₂⟩ ⟨b.val, hβ₂⟩
            · have hb₁ := (hcoh β₂.val β₂.property β₁.val β₁.property hle).1 hβ₂
              have hab := (prev β₁.val β₁.property).property.2.inf_mem hβ₁ hb₁
              rw [hf_agree β₁.val β₁.property a.val hβ₁, hf_agree β₁.val β₁.property b.val hb₁,
                hf_agree β₁.val β₁.property (a.val ⊓ b.val) hab]
              exact (prev β₁.val β₁.property).property.2.map_inf ⟨a.val, hβ₁⟩ ⟨b.val, hb₁⟩
          · have hb0 : b.val ∈ base.val.1 :=
              b.property.resolve_right fun h => h2 (Set.mem_iUnion.mp h)
            rcases hb0 with hb0 | hb0
            · exact (h2 ⟨β₁, hb0 ▸ (prev β₁.val β₁.property).property.2.bot_mem⟩).elim
            · exact (h2 ⟨β₁, hb0 ▸ (prev β₁.val β₁.property).property.2.top_mem⟩).elim
        · have ha0 : a.val ∈ base.val.1 :=
            a.property.resolve_right fun h => h1 (Set.mem_iUnion.mp h)
          by_cases h2 : ∃ β : Set.Iio α, b.val ∈ (prev β.val β.property).val.1
          · obtain ⟨β₂, _⟩ := h2
            rcases ha0 with ha0 | ha0
            · exact (h1 ⟨β₂, ha0 ▸ (prev β₂.val β₂.property).property.2.bot_mem⟩).elim
            · exact (h1 ⟨β₂, ha0 ▸ (prev β₂.val β₂.property).property.2.top_mem⟩).elim
          · have hb0 : b.val ∈ base.val.1 :=
              b.property.resolve_right fun h => h2 (Set.mem_iUnion.mp h)
            have h12 : ¬ ∃ β : Set.Iio α, a.val ⊓ b.val ∈ (prev β.val β.property).val.1 := by
              rintro ⟨β, _⟩
              rcases ha0 with ha0 | ha0
              · exact h1 ⟨β, ha0 ▸ (prev β.val β.property).property.2.bot_mem⟩
              · exact h1 ⟨β, ha0 ▸ (prev β.val β.property).property.2.top_mem⟩
            simp only [f_prev, h1, h2, h12, ↓reduceDIte]
            exact base.property.2.map_inf ⟨a.val, ha0⟩ ⟨b.val, hb0⟩
      map_inf_of_ne_bot := fun a hne => by
        by_cases hex : ∃ β : Set.Iio α, a.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β, hβ⟩ := hex
          rw [hf_agree β.val β.property a.val hβ]
          exact (prev β.val β.property).property.2.map_inf_of_ne_bot ⟨a.val, hβ⟩ hne
        · have ha0 : a.val ∈ base.val.1 :=
            a.property.resolve_right fun h => hex (Set.mem_iUnion.mp h)
          simp only [f_prev, hex, ↓reduceDIte]
          exact base.property.2.map_inf_of_ne_bot ⟨a.val, ha0⟩ hne }
  obtain ⟨S', f', hsub, hx', hS'cnt, hf'ok, hf'ag⟩ := extend_subalg_one hS_cnt hprev_ok x
  let g' : B → Set ℕ := fun a => if ha : a ∈ S' then f' ⟨a, ha⟩ else ∅
  have hg'ok : IsSubalgModFin S' (fun a => g' a.val) := by
    convert hf'ok using 1; ext a; simp only [a.property, ↓reduceDIte, Subtype.coe_eta, g']
  refine ⟨⟨(S', g'), hS'cnt, hg'ok⟩, hx', ?_, ?_⟩
  · intro β hβ a ha
    exact hsub (Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, ha⟩))
  · intro β hβ a ha
    have hmem : a ∈ S_prev := Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, ha⟩)
    simp only [g', hsub hmem, ↓reduceDIte]
    rw [hf'ag a hmem, hf_agree β hβ a ha]

/-- Parovičenko's Boolean algebra embedding theorem: any Boolean algebra of cardinality at most
`ℵ₁` embeds into `𝒫(ℕ)/Fin`. -/
private theorem parovicenko_ba_embed_of_aleph1 {B : Type} [BooleanAlgebra B] [Nontrivial B]
    (hB : #B ≤ ℵ₁) :
    ∃ φ : B → Set ℕ,
      (φ ⊥).Finite ∧
      (∀ a, AlmostEq (φ aᶜ) (φ a)ᶜ) ∧
      (∀ a b, AlmostEq (φ (a ⊓ b)) (φ a ∩ φ b)) ∧
      (∀ a, a ≠ ⊥ → (φ a).Infinite) := by
  classical
  have hle : #B ≤ #TopologyByExample.OmegaOne := by rwa [mk_omegaOne]
  obtain ⟨emb⟩ := (Cardinal.le_def B TopologyByExample.OmegaOne).mp hle
  let e : TopologyByExample.OmegaOne → B := Function.invFun emb
  have he : Surjective e := Function.invFun_surjective emb.injective
  let recStep (α : TopologyByExample.OmegaOne)
      (prev : ∀ β < α, SubalgStage B) : SubalgStage B :=
    if hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
        (prev β₁ h₁).val.1 ⊆ (prev β₂ h₂).val.1 ∧
        ∀ a ∈ (prev β₁ h₁).val.1, (prev β₂ h₂).val.2 a = (prev β₁ h₁).val.2 a then
      Classical.choose (extend_coherent_stage α (e α) prev hcoh)
    else baseSubalgStage B
  let stages : TopologyByExample.OmegaOne → SubalgStage B := WellFoundedLT.fix recStep
  have hchain : ∀ α : TopologyByExample.OmegaOne,
      e α ∈ (stages α).val.1 ∧
      ∀ β ≤ α, (stages β).val.1 ⊆ (stages α).val.1 ∧
        ∀ a ∈ (stages β).val.1, (stages α).val.2 a = (stages β).val.2 a := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
          (stages β₁).val.1 ⊆ (stages β₂).val.1 ∧
          ∀ a ∈ (stages β₁).val.1, (stages β₂).val.2 a = (stages β₁).val.2 a :=
        fun β₁ _ β₂ h₂ hle => (ih β₂ h₂).2 β₁ hle
      have hfix : stages α = Classical.choose
          (extend_coherent_stage α (e α) (fun β _ => stages β) hcoh) := by
        change WellFoundedLT.fix recStep α = _
        rw [WellFoundedLT.fix_eq]
        dsimp only [recStep]
        split_ifs with h
        · rfl
        · exact (h hcoh).elim
      have hspec := Classical.choose_spec
        (extend_coherent_stage α (e α) (fun β _ => stages β) hcoh)
      rw [← hfix] at hspec
      refine ⟨hspec.1, fun β hle => ?_⟩
      rcases eq_or_lt_of_le hle with rfl | hlt
      · exact ⟨Subset.rfl, fun _ _ => rfl⟩
      · exact ⟨hspec.2.1 β hlt, hspec.2.2 β hlt⟩
  have hcover : ∀ a : B, ∃ α : TopologyByExample.OmegaOne, a ∈ (stages α).val.1 := fun a => by
    obtain ⟨α, rfl⟩ := he a
    exact ⟨α, (hchain α).1⟩
  let φ : B → Set ℕ := fun a => (stages (Classical.choose (hcover a))).val.2 a
  have hφ_eq : ∀ (α : TopologyByExample.OmegaOne) (a : B),
      a ∈ (stages α).val.1 → φ a = (stages α).val.2 a := by
    intro α a ha
    dsimp only [φ]
    set γ := Classical.choose (hcover a)
    have hγ : a ∈ (stages γ).val.1 := Classical.choose_spec (hcover a)
    rcases le_total γ α with hle | hle
    · exact ((hchain α).2 γ hle).2 a hγ |>.symm
    · exact ((hchain γ).2 α hle).2 a ha
  refine ⟨φ, ?_, ?_, ?_, ?_⟩
  · obtain ⟨α, hα⟩ := hcover ⊥
    rw [hφ_eq α ⊥ hα]
    exact (stages α).property.2.map_bot
  · intro a
    obtain ⟨α, hα⟩ := hcover a
    have hc : aᶜ ∈ (stages α).val.1 := (stages α).property.2.compl_mem hα
    rw [hφ_eq α a hα, hφ_eq α aᶜ hc]
    exact (stages α).property.2.map_compl ⟨a, hα⟩
  · intro a b
    obtain ⟨α₁, hα₁⟩ := hcover a
    obtain ⟨α₂, hα₂⟩ := hcover b
    let α := max α₁ α₂
    have ha : a ∈ (stages α).val.1 := ((hchain α).2 α₁ (le_max_left _ _)).1 hα₁
    have hb : b ∈ (stages α).val.1 := ((hchain α).2 α₂ (le_max_right _ _)).1 hα₂
    have hab : a ⊓ b ∈ (stages α).val.1 := (stages α).property.2.inf_mem ha hb
    rw [hφ_eq α a ha, hφ_eq α b hb, hφ_eq α (a ⊓ b) hab]
    exact (stages α).property.2.map_inf ⟨a, ha⟩ ⟨b, hb⟩
  · intro a hne
    obtain ⟨α, hα⟩ := hcover a
    rw [hφ_eq α a hα]
    exact (stages α).property.2.map_inf_of_ne_bot ⟨a, hα⟩ hne

/-! ### Section 3: Parovičenko's continuous surjection theorem under CH -/

private theorem mk_finset_le_max (α : Type) : #(Finset α) ≤ max #α ℵ₀ := by
  classical
  have hsurj : Surjective (fun l : List α => l.toFinset) := fun s =>
    ⟨s.toList, by ext x; simp only [Finset.toList_toFinset]⟩
  calc #(Finset α) ≤ #(List α) := Cardinal.mk_le_of_surjective hsurj
    _ ≤ max #α ℵ₀ := (Cardinal.mk_list_le_max α).trans_eq (max_comm _ _)

/-- In a compact space with a topological basis `ℬ` of size at most `κ` (`ℵ₀ ≤ κ`), there are at
most `κ` clopen sets (since every clopen set is a finite union of basic open sets). -/
private theorem mk_clopens_le_of_basis {X : Type} [TopologicalSpace X] [CompactSpace X]
    {ℬ : Set (Set X)} (hℬ : IsTopologicalBasis ℬ) {κ : Cardinal.{0}}
    (hκ0 : ℵ₀ ≤ κ) (hℬcard : #ℬ ≤ κ) :
    #(TopologicalSpace.Clopens X) ≤ κ := by
  classical
  have hex : ∀ C : TopologicalSpace.Clopens X,
      ∃ F : Finset ℬ, (C : Set X) = ⋃ U ∈ F, (U.val : Set X) := by
    intro C
    have hcomp : IsCompact (C : Set X) := C.isClopen'.isClosed.isCompact
    have hcov : ∀ x ∈ (C : Set X), ∃ U : ℬ, x ∈ U.val ∧ U.val ⊆ (C : Set X) := by
      intro x hx
      obtain ⟨U, hUℬ, hxU, hUC⟩ := hℬ.exists_subset_of_mem_open hx C.isClopen'.isOpen
      exact ⟨⟨U, hUℬ⟩, hxU, hUC⟩
    choose f hf using hcov
    have hopen : ∀ x : (C : Set X), IsOpen (f x.val x.property).val :=
      fun x => hℬ.isOpen (f x.val x.property).property
    have hsub : (C : Set X) ⊆ ⋃ x : (C : Set X), (f x.val x.property).val := fun x hx =>
      mem_iUnion.mpr ⟨⟨x, hx⟩, (hf x hx).1⟩
    obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover
      (fun x : (C : Set X) => (f x.val x.property).val) hopen hsub
    refine ⟨t.image (fun x => f x.val x.property), Subset.antisymm ?_ ?_⟩
    · intro y hy
      have hy' := ht hy
      simp only [mem_iUnion, exists_prop] at hy'
      obtain ⟨x, hxt, hyx⟩ := hy'
      exact mem_iUnion₂.mpr ⟨f x.val x.property, Finset.mem_image_of_mem _ hxt, hyx⟩
    · intro y hy
      simp only [mem_iUnion, exists_prop] at hy
      obtain ⟨U, hUF, hyU⟩ := hy
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hUF
      exact (hf x.val x.property).2 hyU
  choose g hg using hex
  have hinj : Injective g := by
    intro C₁ C₂ h
    ext x
    have := congrArg (fun F : Finset ℬ => x ∈ ⋃ U ∈ F, (U.val : Set X)) h
    simpa only [SetLike.mem_coe, ← hg C₁, ← hg C₂, eq_iff_iff] using this
  calc #(TopologicalSpace.Clopens X)
      ≤ #(Finset ℬ) := Cardinal.mk_le_of_injective hinj
    _ ≤ max #ℬ ℵ₀ := mk_finset_le_max ℬ
    _ ≤ κ := max_le hℬcard hκ0

/-- **Parovičenko's Theorem under CH**: every nonempty compact zero-dimensional Hausdorff space
with at most `𝔠` clopen sets is a continuous image of `ℕ*`. -/
private theorem parovicenko_surjection_of_clopens_le (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (X : Type) [TopologicalSpace X] [Nonempty X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X] (hcard : #(TopologicalSpace.Clopens X) ≤ 𝔠) :
    ∃ f : BetaNatRemainder → X, Continuous f ∧ Surjective f := by
  classical
  have : Nontrivial (TopologicalSpace.Clopens X) :=
    ⟨⊥, ⊤, fun h => by
      have := congrArg (fun C : TopologicalSpace.Clopens X => Classical.arbitrary X ∈ (C : Set X)) h
      simp at this⟩
  rw [hch] at hcard
  obtain ⟨φ, hφ_bot, hφ_compl, hφ_inf, hφ_ne⟩ := parovicenko_ba_embed_of_aleph1 hcard
  have hclop_sep : ∀ x y : X, x ≠ y → ∃ C : TopologicalSpace.Clopens X, x ∈ C ∧ y ∉ C := by
    intro x y hxy
    have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).mp inferInstance
    obtain ⟨U, hUcl, hxU, hUy⟩ := hbas.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set X) from hxy)
      isClosed_singleton.isOpen_compl
    exact ⟨⟨U, hUcl⟩, hxU, fun hyU => hUy hyU rfl⟩
  have hφ_fin_inter : ∀ (u : BetaNatRemainder) (F : Finset (TopologicalSpace.Clopens X)),
      (∀ C ∈ F, φ C ∈ u.val) → φ (F.inf id) ∈ u.val := by
    intro u F
    induction F using Finset.cons_induction with
    | empty =>
      intro _
      have htop : AlmostEq (φ (⊤ : TopologicalSpace.Clopens X)) univ := by
        have h1 : (⊤ : TopologicalSpace.Clopens X) = (⊥ : TopologicalSpace.Clopens X)ᶜ :=
          compl_bot.symm
        rw [h1]
        refine almostEq_trans (hφ_compl ⊥) ⟨almostSub_of_subset (subset_univ _), ?_⟩
        exact hφ_bot.subset fun n ⟨_, hn⟩ => by simpa only [mem_compl_iff,
            Decidable.not_not] using hn
      have huniv : (univ : Set ℕ) ∈ u.val := Filter.univ_mem
      simpa only [Finset.inf_empty] using mem_free_of_sdiff_finite huniv htop.2
    | cons C s hCs ih =>
      intro hmem
      have hC : φ C ∈ u.val := hmem C (Finset.mem_cons_self C s)
      have hs : φ (s.inf id) ∈ u.val := ih fun D hD => hmem D (Finset.mem_cons_of_mem hD)
      rw [Finset.inf_cons]
      exact mem_free_of_sdiff_finite (Filter.inter_mem hC hs) (hφ_inf C (s.inf id)).2
  have hex_pt : ∀ u : BetaNatRemainder,
      ∃ x : X, ∀ C : TopologicalSpace.Clopens X, φ C ∈ u.val → x ∈ (C : Set X) := by
    intro u
    let I := {C : TopologicalSpace.Clopens X // φ C ∈ u.val}
    have hclosed : ∀ i : I, IsClosed (i.val : Set X) := fun i => i.val.isClopen'.isClosed
    have hfip : ∀ t : Finset I, (univ ∩ ⋂ i ∈ t, (i.val : Set X)).Nonempty := by
      intro t
      let F : Finset (TopologicalSpace.Clopens X) := t.image Subtype.val
      have hF : ∀ C ∈ F, φ C ∈ u.val := by
        intro C hC
        obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hC
        exact i.property
      have hinf_mem : φ (F.inf id) ∈ u.val := hφ_fin_inter u F hF
      have hne_bot : F.inf id ≠ ⊥ := by
        intro hbot
        rw [hbot] at hinf_mem
        exact infinite_of_mem_free hinf_mem hφ_bot
      have hne_set : ((F.inf id : TopologicalSpace.Clopens X) : Set X).Nonempty := by
        by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        exact hne_bot (SetLike.ext' hempty)
      obtain ⟨x, hx⟩ := hne_set
      refine ⟨x, mem_univ x, mem_iInter₂.mpr fun i hit => ?_⟩
      have hle : F.inf id ≤ i.val :=
        Finset.inf_le (f := id) (Finset.mem_image_of_mem Subtype.val hit)
      exact hle hx
    have hnonempty : (univ ∩ ⋂ i : I, (i.val : Set X)).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty] at hempty
      obtain ⟨t, ht⟩ := (isCompact_iff_finite_subfamily_closed.mp isCompact_univ)
        (fun i : I => (i.val : Set X)) hclosed (Set.disjoint_iff_inter_eq_empty.mpr hempty)
      exact (hfip t).ne_empty (Set.disjoint_iff_inter_eq_empty.mp ht)
    obtain ⟨x, _, hx⟩ := hnonempty
    exact ⟨x, fun C hC => (mem_iInter.mp hx) ⟨C, hC⟩⟩
  let f : BetaNatRemainder → X := fun u => Classical.choose (hex_pt u)
  have hf_iff : ∀ (u : BetaNatRemainder) (C : TopologicalSpace.Clopens X),
      f u ∈ (C : Set X) ↔ φ C ∈ u.val := by
    intro u C
    constructor
    · intro hmem
      by_contra hnot
      have hc1 : (φ C)ᶜ ∈ u.val := Ultrafilter.compl_mem_iff_notMem.mpr hnot
      have hc2 : φ Cᶜ ∈ u.val := mem_free_of_sdiff_finite hc1 (hφ_compl C).2
      exact Classical.choose_spec (hex_pt u) Cᶜ hc2 hmem
    · exact Classical.choose_spec (hex_pt u) C
  refine ⟨f, ?_, ?_⟩
  · have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).mp inferInstance
    rw [hbas.continuous_iff]
    intro U hUcl
    have hpre : f ⁻¹' U = {u : BetaNatRemainder | φ ⟨U, hUcl⟩ ∈ u.val} := by
      ext u; exact hf_iff u ⟨U, hUcl⟩
    rw [hpre]
    exact (ultrafilter_isOpen_basic (φ ⟨U, hUcl⟩)).preimage continuous_subtypeVal
  · intro x
    let ℬx : Set (Set ℕ) := {S | ∃ C : TopologicalSpace.Clopens X, x ∈ (C : Set X) ∧ S = φ C}
    let F : Filter ℕ := cofinite ⊓ Filter.generate ℬx
    have hF_ne : NeBot F := by
      have hgen_inf : ∀ S ∈ Filter.generate ℬx, S.Infinite := by
        intro S hS
        rw [Filter.mem_generate_iff] at hS
        obtain ⟨t, htℬ, htfin, htS⟩ := hS
        have hch : ∀ A : t, ∃ C : TopologicalSpace.Clopens X, x ∈ (C : Set X) ∧ A.val = φ C :=
          fun A => htℬ A.property
        choose c hc using hch
        let Fcl : Finset (TopologicalSpace.Clopens X) := htfin.toFinset.attach.image
          (fun A => c ⟨A.val, htfin.mem_toFinset.mp A.property⟩)
        have hxF : x ∈ ((Fcl.inf id : TopologicalSpace.Clopens X) : Set X) := by
          have hall : ∀ D ∈ Fcl, x ∈ (D : Set X) := by
            intro D hD
            obtain ⟨A, _, rfl⟩ := Finset.mem_image.mp hD
            exact (hc ⟨A.val, htfin.mem_toFinset.mp A.property⟩).1
          revert hall
          induction Fcl using Finset.cons_induction with
          | empty => intro _; exact mem_univ x
          | cons D s hDs ih =>
            intro hall
            rw [Finset.inf_cons]
            exact ⟨hall D (Finset.mem_cons_self D s),
              ih fun E hE => hall E (Finset.mem_cons_of_mem hE)⟩
        have hne_bot : Fcl.inf id ≠ ⊥ := by
          intro hbot
          have : x ∈ (⊥ : TopologicalSpace.Clopens X) := hbot ▸ hxF
          exact this
        have hinf : (φ (Fcl.inf id)).Infinite := hφ_ne _ hne_bot
        have hsub : AlmostSub (φ (Fcl.inf id)) (⋂₀ t) := by
          have hfin_sub : ∀ A ∈ t, AlmostSub (φ (Fcl.inf id)) A := by
            intro A hAt
            have hmem : c ⟨A, hAt⟩ ∈ Fcl :=
              Finset.mem_image.mpr ⟨⟨A, htfin.mem_toFinset.mpr hAt⟩, Finset.mem_attach _ _, rfl⟩
            have hle : Fcl.inf id ≤ c ⟨A, hAt⟩ := Finset.inf_le (f := id) hmem
            have hinf_eq : (Fcl.inf id) ⊓ c ⟨A, hAt⟩ = Fcl.inf id := inf_eq_left.mpr hle
            have h1 := hφ_inf (Fcl.inf id) (c ⟨A, hAt⟩)
            rw [hinf_eq] at h1
            have hAeq : A = φ (c ⟨A, hAt⟩) := (hc ⟨A, hAt⟩).2
            rw [hAeq]
            exact almostSub_trans h1.1 (almostSub_of_subset inter_subset_right)
          have hsub' : φ (Fcl.inf id) \ ⋂₀ t ⊆ ⋃ A ∈ t, φ (Fcl.inf id) \ A := by
            intro n ⟨hn1, hn2⟩
            simp only [mem_sInter] at hn2
            push Not at hn2
            obtain ⟨A, hAt, hnA⟩ := hn2
            exact mem_iUnion₂.mpr ⟨A, hAt, hn1, hnA⟩
          exact (htfin.biUnion fun A hAt => hfin_sub A hAt).subset hsub'
        exact (infinite_of_almostSub hinf hsub).mono htS
      rw [Filter.inf_neBot_iff]
      intro U hU V hV
      have hUfin : Uᶜ.Finite := Filter.mem_cofinite.mp hU
      obtain ⟨n, hn⟩ := ((hgen_inf V hV).sdiff hUfin).nonempty
      exact ⟨n, by by_contra h; exact hn.2 h, hn.1⟩
    let u0 : Ultrafilter ℕ := Ultrafilter.of F
    have hu0_le : (u0 : Filter ℕ) ≤ F := Ultrafilter.of_le F
    have hfree : (u0 : Filter ℕ) ≤ cofinite := hu0_le.trans inf_le_left
    refine ⟨⟨u0, hfree⟩, ?_⟩
    by_contra hne
    obtain ⟨C, hxC, hfuC⟩ := hclop_sep x (f ⟨u0, hfree⟩) (Ne.symm hne)
    have hmem : φ C ∈ u0 :=
      hu0_le (Filter.mem_inf_of_right (Filter.GenerateSets.basic ⟨C, hxC, rfl⟩))
    exact hfuC ((hf_iff ⟨u0, hfree⟩ C).mpr hmem)

/-! ### Section 4: `TBE-OP-0561` (`BellRectangleAlgebraStoneSpaceImageBetaNatRemainder`) -/

private theorem mk_rectangleAlgebra_le_continuum :
    #{S : Set (ℕ → ℕ) // Opit2Ch01To17.InRectangleAlgebra S} ≤ (𝔠 : Cardinal.{0}) := by
  classical
  let G : Set (Set (ℕ → ℕ)) := Set.range (fun A : ℕ → Set ℕ => Set.pi univ A)
  have hG : #G ≤ (𝔠 : Cardinal.{0}) := by
    calc #G ≤ #(ℕ → Set ℕ) := Cardinal.mk_range_le
      _ = (𝔠 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) := by
          simp only [Cardinal.mk_pi, Cardinal.mk_set, Cardinal.mk_eq_aleph0,
              Cardinal.two_power_aleph0, Cardinal.prod_const, Cardinal.lift_eq_id, id_eq,
              Cardinal.continuum_power_aleph0]
      _ = 𝔠 := by
          rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  let step : Set (Set (ℕ → ℕ)) → Set (Set (ℕ → ℕ)) := fun 𝒜 =>
    𝒜 ∪ (Set.compl '' 𝒜) ∪ (Set.range fun p : 𝒜 × 𝒜 => p.1.val ∩ p.2.val)
  let seq : ℕ → Set (Set (ℕ → ℕ)) := Nat.rec G (fun _ 𝒜 => step 𝒜)
  have hseq_card : ∀ n : ℕ, #↥(seq n) ≤ (𝔠 : Cardinal.{0}) := by
    intro n
    induction n with
    | zero => exact hG
    | succ n ih =>
      have hc0 : ℵ₀ ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_le_continuum
      have h1 : #(Set.compl '' seq n) ≤ 𝔠 := (Cardinal.mk_image_le).trans ih
      have h2 : #(Set.range fun p : ↥(seq n) × ↥(seq n) => p.1.val ∩ p.2.val) ≤ 𝔠 := by
        calc _ ≤ #(↥(seq n) × ↥(seq n)) := Cardinal.mk_range_le
          _ = #↥(seq n) * #↥(seq n) := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, id_eq]
          _ ≤ 𝔠 * 𝔠 := mul_le_mul' ih ih
          _ = 𝔠 := Cardinal.mul_eq_self hc0
      calc #↥(step (seq n))
          ≤ #↥(seq n ∪ Set.compl '' seq n) +
              #(Set.range fun p : ↥(seq n) × ↥(seq n) => p.1.val ∩ p.2.val) :=
            Cardinal.mk_union_le _ _
        _ ≤ (#↥(seq n) + #(Set.compl '' seq n)) + 𝔠 :=
            add_le_add (Cardinal.mk_union_le _ _) h2
        _ ≤ (𝔠 + 𝔠) + 𝔠 := add_le_add (add_le_add ih h1) le_rfl
        _ = 𝔠 := by
            rw [Cardinal.add_eq_self hc0, Cardinal.add_eq_self hc0]
  let 𝒜 : Set (Set (ℕ → ℕ)) := ⋃ n : ℕ, seq n
  have hmono : Monotone seq := monotone_nat_of_le_succ fun n =>
    subset_union_left.trans subset_union_left
  have hsub : {S : Set (ℕ → ℕ) | Opit2Ch01To17.InRectangleAlgebra S} ⊆ 𝒜 := by
    intro S hS
    refine hS 𝒜 (fun A => mem_iUnion.mpr ⟨0, ⟨A, rfl⟩⟩) ?_ ?_
    · intro U hU
      obtain ⟨n, hn⟩ := mem_iUnion.mp hU
      exact mem_iUnion.mpr ⟨n + 1, Or.inl (Or.inr ⟨U, hn, rfl⟩)⟩
    · intro U hU V hV
      obtain ⟨n₁, hn₁⟩ := mem_iUnion.mp hU
      obtain ⟨n₂, hn₂⟩ := mem_iUnion.mp hV
      let n := max n₁ n₂
      exact mem_iUnion.mpr ⟨n + 1, Or.inr ⟨(⟨U, hmono (le_max_left _ _) hn₁⟩,
        ⟨V, hmono (le_max_right _ _) hn₂⟩), rfl⟩⟩
  calc #{S : Set (ℕ → ℕ) // Opit2Ch01To17.InRectangleAlgebra S}
      ≤ #𝒜 := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ #ℕ * ⨆ n : ℕ, #↥(seq n) := Cardinal.mk_iUnion_le seq
    _ ≤ ℵ₀ * 𝔠 := by
        rw [Cardinal.mk_nat]
        exact mul_le_mul' le_rfl (ciSup_le hseq_card)
    _ = 𝔠 := Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
        Cardinal.aleph0_ne_zero

/-- Helper: any closed subtype of `ι → Bool` (`#ι ≤ 𝔠`) is compact, `T₂`, zero-dimensional, and
has at most `𝔠` clopen sets. -/
private theorem stone_subspace_props {ι : Type} (hι : #ι ≤ (𝔠 : Cardinal.{0}))
    (P : Set (ι → Bool)) (hP : IsClosed P) :
    CompactSpace P ∧ T2Space P ∧ ZeroDimensionalSpace P ∧
    #(TopologicalSpace.Clopens P) ≤ (𝔠 : Cardinal.{0}) := by
  classical
  have : CompactSpace P := isCompact_iff_compactSpace.mp hP.isCompact
  have : T2Space P := inferInstance
  let cyl : Finset (ι × Bool) → Set (ι → Bool) := fun F => {u | ∀ p ∈ F, u p.1 = p.2}
  have hcyl_clop : ∀ F, IsClopen (cyl F) := by
    intro F
    have heq : cyl F = ⋂ p ∈ F, (fun u : ι → Bool => u p.1) ⁻¹' {p.2} := by
      ext u; simp only [Prod.forall, Bool.forall_bool, mem_ofPred_eq, mem_iInter, mem_preimage,
          mem_singleton_iff, cyl]
    rw [heq]
    exact isClopen_biInter_finset fun p _ =>
      (isClopen_discrete {p.2}).preimage (continuous_apply p.1)
  have hbas_pi : IsTopologicalBasis (Set.range cyl) := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ⟨F, hF⟩ => hF ▸ (hcyl_clop F).isOpen) ?_
    intro u U hu hUo
    rw [isOpen_pi_iff] at hUo
    obtain ⟨I, V, hV, hIU⟩ := hUo u hu
    let F : Finset (ι × Bool) := I.image fun i => (i, u i)
    refine ⟨cyl F, ⟨F, rfl⟩, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
      rfl
    · intro v hv
      refine hIU fun i hi => ?_
      have hvi : v i = u i := hv (i, u i) (Finset.mem_image_of_mem _ hi)
      rw [hvi]
      exact (hV i hi).2
  let ℬ : Set (Set P) := (fun S : Set (ι → Bool) => ((↑) : P → (ι → Bool)) ⁻¹' S) '' (Set.range cyl)
  have hℬ : IsTopologicalBasis ℬ := hbas_pi.induced ((↑) : P → (ι → Bool))
  have hℬ_clop : ∀ U ∈ ℬ, IsClopen U := by
    rintro _ ⟨_, ⟨F, rfl⟩, rfl⟩
    exact (hcyl_clop F).preimage continuous_subtypeVal
  have : ZeroDimensionalSpace P := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    exact isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) fun x U hx hUo => by
      obtain ⟨V, hVℬ, hxV, hVU⟩ := hℬ.exists_subset_of_mem_open hx hUo
      exact ⟨V, hℬ_clop V hVℬ, hxV, hVU⟩
  have hℬcard : #ℬ ≤ (𝔠 : Cardinal.{0}) := by
    have hprod : #(ι × Bool) ≤ (𝔠 : Cardinal.{0}) := by
      calc #(ι × Bool) = #ι * 2 := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, id_eq,
          Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat]
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' hι (le_trans (by norm_num) Cardinal.aleph0_le_continuum)
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    calc #ℬ ≤ #(Set.range cyl) := Cardinal.mk_image_le
      _ ≤ #(Finset (ι × Bool)) := Cardinal.mk_range_le
      _ ≤ max #(ι × Bool) ℵ₀ := mk_finset_le_max _
      _ ≤ 𝔠 := max_le hprod Cardinal.aleph0_le_continuum
  exact ⟨inferInstance, inferInstance, inferInstance,
    mk_clopens_le_of_basis hℬ Cardinal.aleph0_le_continuum hℬcard⟩

/-- Under CH (`𝔠 = ℵ₁`), the Stone space of the rectangle Boolean algebra on `ℕ^ℕ` is a continuous
image of `ℕ*` (`TBE-OP-0561`). -/
theorem bellRectangleAlgebraStoneSpaceImageBetaNatRemainder_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Opit2Ch01To17.BellRectangleAlgebraStoneSpaceImageBetaNatRemainder := by
  classical
  let ι := {S : Set (ℕ → ℕ) // Opit2Ch01To17.InRectangleAlgebra S}
  let P : Set (ι → Bool) := {u |
    (∀ S : ι, S.val = ∅ → u S = false) ∧
    (∀ S : ι, S.val = univ → u S = true) ∧
    (∀ S T : ι, T.val = S.valᶜ → u T = !u S) ∧
    (∀ S T W : ι, W.val = S.val ∩ T.val → u W = (u S && u T))}
  have hPclosed : IsClosed P := by
    have h1 : IsClosed {u : ι → Bool | ∀ S : ι, S.val = ∅ → u S = false} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun S => isClosed_iInter fun _ =>
        isClosed_eq (continuous_apply S) continuous_const
    have h2 : IsClosed {u : ι → Bool | ∀ S : ι, S.val = univ → u S = true} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun S => isClosed_iInter fun _ =>
        isClosed_eq (continuous_apply S) continuous_const
    have h3 : IsClosed {u : ι → Bool | ∀ S T : ι, T.val = S.valᶜ → u T = !u S} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun S => isClosed_iInter fun T => isClosed_iInter fun _ =>
        isClosed_eq (continuous_apply T)
          ((continuous_of_discreteTopology (f := fun b : Bool => !b)).comp (continuous_apply S))
    have h4 : IsClosed {u : ι → Bool | ∀ S T W : ι, W.val = S.val ∩ T.val →
        u W = (u S && u T)} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun S => isClosed_iInter fun T => isClosed_iInter fun W =>
        isClosed_iInter fun _ =>
          isClosed_eq (continuous_apply W)
            (show Continuous (fun u : ι → Bool => (fun p : Bool × Bool => p.1 && p.2) (u S, u T))
              from (continuous_of_discreteTopology (f := fun p : Bool × Bool => p.1 && p.2)).comp
                ((continuous_apply S).prodMk (continuous_apply T)))
    exact h1.inter (h2.inter (h3.inter h4))
  have : Nonempty Opit2Ch01To17.RectangleStoneSpace := by
    let x₀ : ℕ → ℕ := fun _ => 0
    refine ⟨⟨fun S => decide (x₀ ∈ S.val), ?_, ?_, ?_, ?_⟩⟩
    · intro S hS; simp only [hS, mem_empty_iff_false, decide_false]
    · intro S hS; simp only [hS, mem_univ, decide_true]
    · intro S T hT; by_cases hx : x₀ ∈ S.val <;> simp [hT, hx]
    · intro S T W hW; by_cases h1 : x₀ ∈ S.val <;> by_cases h2 : x₀ ∈ T.val <;> simp [hW, h1, h2]
  obtain ⟨hcomp, ht2, hzd, hclop⟩ :=
    stone_subspace_props mk_rectangleAlgebra_le_continuum P hPclosed
  exact parovicenko_surjection_of_clopens_le hch Opit2Ch01To17.RectangleStoneSpace hclop

/-! ### Section 5: `TBE-OP-0760` (`BellExtremallyDisconnectedImageZeroSet...`) -/

/-- Any compact Hausdorff extremally disconnected space is zero-dimensional. -/
private theorem zeroDimensional_of_compact_t2_ed (K : Type) [TopologicalSpace K]
    [CompactSpace K] [T2Space K] [ExtremallyDisconnected K] : ZeroDimensionalSpace K := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) ?_
  intro x U hx hUo
  obtain ⟨V, ⟨hVnhds, hVclosed⟩, hVU⟩ := (closed_nhds_basis x).mem_iff.mp (hUo.mem_nhds hx)
  let W := closure (interior V)
  have hWopen : IsOpen W := ExtremallyDisconnected.open_closure (interior V) isOpen_interior
  have hWclop : IsClopen W := ⟨isClosed_closure, hWopen⟩
  exact ⟨W, hWclop, subset_closure (mem_interior_iff_mem_nhds.mpr hVnhds),
    (hVclosed.closure_subset_iff.mpr interior_subset).trans hVU⟩

/-- `BetaNatRemainder` has a topological basis of cardinality at most `𝔠`. -/
private theorem betaNatRemainder_basis_card :
    ∃ ℬ : Set (Set BetaNatRemainder), IsTopologicalBasis ℬ ∧ #ℬ ≤ (𝔠 : Cardinal.{0}) := by
  let clop : Set ℕ → Set BetaNatRemainder := fun A => {u | A ∈ u.val}
  refine ⟨Set.range clop, ?_, ?_⟩
  · convert (ultrafilterBasis_is_basis (α := ℕ)).induced
      ((↑) : BetaNatRemainder → Ultrafilter ℕ) using 1
    ext S
    simp only [Set.mem_range, Set.mem_image, ultrafilterBasis]
    constructor
    · rintro ⟨A, rfl⟩; exact ⟨{u : Ultrafilter ℕ | A ∈ u}, ⟨A, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨A, rfl⟩, rfl⟩; exact ⟨A, rfl⟩
  · calc #(Set.range clop) ≤ #(Set ℕ) := Cardinal.mk_range_le
      _ = 𝔠 := by simp only [Cardinal.mk_set, Cardinal.mk_eq_aleph0, Cardinal.two_power_aleph0]

/-- Under CH (`𝔠 = ℵ₁`), every nonempty compact Hausdorff extremally disconnected continuous
image of a zero-set in `ℕ*` is a continuous image of `ℕ*` (`TBE-OP-0760`). -/
theorem bellExtremallyDisconnectedImageZeroSetNotImageBetaNatRemainder_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ Opit2Ch01To17.BellExtremallyDisconnectedImageZeroSetNotImageBetaNatRemainder := by
  rintro ⟨K, hTK, hne, hcomp, ht2, hed, ⟨Z, g, hZzero, hgcont, hgsurj⟩, hnot⟩
  let : TopologicalSpace K := hTK
  have : Nonempty K := hne
  have : CompactSpace K := hcomp
  have : T2Space K := ht2
  have : ExtremallyDisconnected K := hed
  have : ZeroDimensionalSpace K := zeroDimensional_of_compact_t2_ed K
  obtain ⟨fZ, hfZeq⟩ := hZzero
  have hZclosed : IsClosed Z := by
    rw [hfZeq]; exact isClosed_eq fZ.continuous continuous_const
  have : CompactSpace BetaNatRemainder := by
    have hcl : IsClosed {u : Ultrafilter ℕ | (u : Filter ℕ) ≤ cofinite} := by
      rw [← isOpen_compl_iff]
      have hcompl : ({u : Ultrafilter ℕ | (u : Filter ℕ) ≤ cofinite})ᶜ =
          ⋃ n : ℕ, {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
        ext u
        simp only [mem_compl_iff, mem_ofPred_eq, mem_iUnion]
        constructor
        · intro hnot
          rw [Filter.le_def] at hnot
          push Not at hnot
          obtain ⟨s, hs, hsu⟩ := hnot
          have hfin : sᶜ.Finite := Filter.mem_cofinite.mp hs
          have hcmem : sᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.mpr hsu
          have hbi : (⋃ n ∈ sᶜ, ({n} : Set ℕ)) ∈ u := by
            convert hcmem using 1; ext x; simp only [mem_compl_iff, mem_iUnion, mem_singleton_iff,
                exists_prop, exists_eq_right']
          obtain ⟨n, _, hsn⟩ := (Ultrafilter.finite_biUnion_mem_iff hfin).mp hbi
          exact ⟨n, hsn⟩
        · rintro ⟨n, hsn⟩ hle
          have hcof : ({n}ᶜ : Set ℕ) ∈ cofinite := by simp only [mem_cofinite, compl_compl,
              finite_singleton]
          exact Ultrafilter.compl_mem_iff_notMem.mp (hle hcof) hsn
      rw [hcompl]
      exact isOpen_iUnion fun n => ultrafilter_isOpen_basic {n}
    exact isCompact_iff_compactSpace.mp hcl.isCompact
  have : CompactSpace Z := isCompact_iff_compactSpace.mp hZclosed.isCompact
  obtain ⟨ℬ, hℬ, hℬcard⟩ := betaNatRemainder_basis_card
  let ℬZ : Set (Set Z) := (fun S : Set BetaNatRemainder => ((↑) : Z → BetaNatRemainder) ⁻¹' S) '' ℬ
  have hℬZ : IsTopologicalBasis ℬZ := hℬ.induced ((↑) : Z → BetaNatRemainder)
  have hℬZcard : #ℬZ ≤ (𝔠 : Cardinal.{0}) := (Cardinal.mk_image_le).trans hℬcard
  have hZclop : #(TopologicalSpace.Clopens Z) ≤ (𝔠 : Cardinal.{0}) :=
    mk_clopens_le_of_basis hℬZ Cardinal.aleph0_le_continuum hℬZcard
  let pull : TopologicalSpace.Clopens K → TopologicalSpace.Clopens Z :=
    fun C => ⟨g ⁻¹' (C : Set K), C.isClopen'.preimage hgcont⟩
  have hpull_inj : Injective pull := by
    intro C₁ C₂ h
    ext x
    obtain ⟨z, rfl⟩ := hgsurj x
    have := congrArg (fun D : TopologicalSpace.Clopens Z => z ∈ (D : Set Z)) h
    exact iff_of_eq this
  have hKclop : #(TopologicalSpace.Clopens K) ≤ (𝔠 : Cardinal.{0}) :=
    (Cardinal.mk_le_of_injective hpull_inj).trans hZclop
  exact hnot (parovicenko_surjection_of_clopens_le hch K hKclop)

/-! ### Section 6: `TBE-OP-0130` (`DowExtremallyDisconnectedImageBetaNat`) -/

private noncomputable def unitMeas : Measure ℝ := volume.restrict (Icc (0 : ℝ) 1)

private theorem unitMeas_univ : unitMeas univ = 1 := by
  simp only [unitMeas, MeasurableSet.univ, Measure.restrict_apply, subset_univ, inf_of_le_right,
      Real.volume_Icc, sub_zero, ENNReal.ofReal_one]

private theorem unitMeas_lt_top (A : Set ℝ) : unitMeas A < ∞ := by
  calc unitMeas A ≤ unitMeas univ := measure_mono (subset_univ A)
    _ = 1 := unitMeas_univ
    _ < ∞ := by norm_num

private abbrev MeasSet : Type := {A : Set ℝ // MeasurableSet A}

private def measRel (A B : MeasSet) : Prop := unitMeas (symmDiff A.val B.val) = 0

private def measSetoid : Setoid MeasSet where
  r := measRel
  iseqv :=
    { refl := fun A => by simp only [measRel, symmDiff_self, bot_eq_empty, measure_empty]
      symm := fun {A B} h => by simpa only [measRel, symmDiff_comm,
          measure_symmDiff_eq_zero_iff] using h
      trans := fun {A B C} h1 h2 => by
        have hsub : symmDiff A.val C.val ⊆ symmDiff A.val B.val ∪ symmDiff B.val C.val :=
          symmDiff_triangle A.val B.val C.val
        have hle : unitMeas (symmDiff A.val C.val) ≤
            unitMeas (symmDiff A.val B.val) + unitMeas (symmDiff B.val C.val) :=
          (measure_mono hsub).trans (measure_union_le _ _)
        rw [h1, h2, add_zero] at hle
        exact le_antisymm hle zero_le }

private abbrev MeasAlg : Type := Quotient measSetoid

private theorem measRel_iff_sdiff (A B : MeasSet) :
    measRel A B ↔ unitMeas (A.val \ B.val) = 0 ∧ unitMeas (B.val \ A.val) = 0 := by
  constructor
  · intro h
    exact ⟨le_antisymm ((measure_mono subset_union_left).trans h.le) zero_le,
      le_antisymm ((measure_mono subset_union_right).trans h.le) zero_le⟩
  · rintro ⟨h1, h2⟩
    have hle : unitMeas (symmDiff A.val B.val) ≤
        unitMeas (A.val \ B.val) + unitMeas (B.val \ A.val) :=
      measure_union_le _ _
    rw [h1, h2, add_zero] at hle
    exact le_antisymm hle zero_le

private theorem meas_eq_of_rel {A B : MeasSet} (h : measRel A B) :
    unitMeas A.val = unitMeas B.val := by
  classical
  obtain ⟨h1, h2⟩ := (measRel_iff_sdiff A B).mp h
  have hle : ∀ X Y : MeasSet, unitMeas (X.val \ Y.val) = 0 → unitMeas X.val ≤ unitMeas Y.val := by
    intro X Y hXY
    have hsub : X.val ⊆ Y.val ∪ (X.val \ Y.val) := fun x hx =>
      if hy : x ∈ Y.val then Or.inl hy else Or.inr ⟨hx, hy⟩
    calc unitMeas X.val ≤ unitMeas Y.val + unitMeas (X.val \ Y.val) :=
          (measure_mono hsub).trans (measure_union_le _ _)
      _ = unitMeas Y.val := by rw [hXY, add_zero]
  exact le_antisymm (hle A B h1) (hle B A h2)

private noncomputable def measAlgVal : MeasAlg → ℝ≥0∞ :=
  Quotient.lift (fun A : MeasSet => unitMeas A.val) (fun _ _ h => meas_eq_of_rel h)

private def measAlgLe : MeasAlg → MeasAlg → Prop :=
  Quotient.lift₂ (fun A B : MeasSet => unitMeas (A.val \ B.val) = 0) fun A₁ B₁ A₂ B₂ hA hB => by
    apply propext
    obtain ⟨hA1, hA2⟩ := (measRel_iff_sdiff A₁ A₂).mp hA
    obtain ⟨hB1, hB2⟩ := (measRel_iff_sdiff B₁ B₂).mp hB
    have hstep : ∀ X₁ Y₁ X₂ Y₂ : MeasSet,
        unitMeas (X₂.val \ X₁.val) = 0 → unitMeas (Y₁.val \ Y₂.val) = 0 →
        unitMeas (X₁.val \ Y₁.val) = 0 → unitMeas (X₂.val \ Y₂.val) = 0 := by
      intro X₁ Y₁ X₂ Y₂ hX hY hXY
      have hsub : X₂.val \ Y₂.val ⊆ (X₂.val \ X₁.val) ∪ (X₁.val \ Y₁.val) ∪ (Y₁.val \ Y₂.val) := by
        intro x ⟨hx2, hy2⟩
        by_cases hx1 : x ∈ X₁.val
        · by_cases hy1 : x ∈ Y₁.val
          · exact Or.inr ⟨hy1, hy2⟩
          · exact Or.inl (Or.inr ⟨hx1, hy1⟩)
        · exact Or.inl (Or.inl ⟨hx2, hx1⟩)
      have hle : unitMeas (X₂.val \ Y₂.val) ≤
          (unitMeas (X₂.val \ X₁.val) + unitMeas (X₁.val \ Y₁.val)) + unitMeas (Y₁.val \ Y₂.val) :=
        (measure_mono hsub).trans ((measure_union_le _ _).trans
          (add_le_add_left (measure_union_le _ _) _))
      rw [hX, hXY, hY, add_zero, add_zero] at hle
      exact le_antisymm hle zero_le
    exact ⟨hstep A₁ B₁ A₂ B₂ hA2 hB1, hstep A₂ B₂ A₁ B₁ hA1 hB2⟩

private def measAlgInf : MeasAlg → MeasAlg → MeasAlg :=
  Quotient.lift₂ (fun A B : MeasSet => ⟦⟨A.val ∩ B.val, A.property.inter B.property⟩⟧)
    fun A₁ B₁ A₂ B₂ hA hB => by
    apply Quotient.sound
    change unitMeas (symmDiff (A₁.val ∩ B₁.val) (A₂.val ∩ B₂.val)) = 0
    have hsub : symmDiff (A₁.val ∩ B₁.val) (A₂.val ∩ B₂.val) ⊆
        symmDiff A₁.val A₂.val ∪ symmDiff B₁.val B₂.val := by
      intro x hx
      rcases hx with ⟨⟨h1, h2⟩, hnot⟩ | ⟨⟨h1, h2⟩, hnot⟩
      · by_cases hA2 : x ∈ A₂.val
        · exact Or.inr (Or.inl ⟨h2, fun hB2 => hnot ⟨hA2, hB2⟩⟩)
        · exact Or.inl (Or.inl ⟨h1, hA2⟩)
      · by_cases hA1 : x ∈ A₁.val
        · exact Or.inr (Or.inr ⟨h2, fun hB1 => hnot ⟨hA1, hB1⟩⟩)
        · exact Or.inl (Or.inr ⟨h1, hA1⟩)
    have hle : unitMeas (symmDiff (A₁.val ∩ B₁.val) (A₂.val ∩ B₂.val)) ≤
        unitMeas (symmDiff A₁.val A₂.val) + unitMeas (symmDiff B₁.val B₂.val) :=
      (measure_mono hsub).trans (measure_union_le _ _)
    rw [show unitMeas (symmDiff A₁.val A₂.val) = 0 from hA,
      show unitMeas (symmDiff B₁.val B₂.val) = 0 from hB, add_zero] at hle
    exact le_antisymm hle zero_le

private def measAlgSup : MeasAlg → MeasAlg → MeasAlg :=
  Quotient.lift₂ (fun A B : MeasSet => ⟦⟨A.val ∪ B.val, A.property.union B.property⟩⟧)
    fun A₁ B₁ A₂ B₂ hA hB => by
    apply Quotient.sound
    change unitMeas (symmDiff (A₁.val ∪ B₁.val) (A₂.val ∪ B₂.val)) = 0
    have hsub : symmDiff (A₁.val ∪ B₁.val) (A₂.val ∪ B₂.val) ⊆
        symmDiff A₁.val A₂.val ∪ symmDiff B₁.val B₂.val := by
      intro x hx
      rcases hx with ⟨h12, hnot⟩ | ⟨h12, hnot⟩
      · rcases h12 with h1 | h2
        · exact Or.inl (Or.inl ⟨h1, fun h => hnot (Or.inl h)⟩)
        · exact Or.inr (Or.inl ⟨h2, fun h => hnot (Or.inr h)⟩)
      · rcases h12 with h1 | h2
        · exact Or.inl (Or.inr ⟨h1, fun h => hnot (Or.inl h)⟩)
        · exact Or.inr (Or.inr ⟨h2, fun h => hnot (Or.inr h)⟩)
    have hle : unitMeas (symmDiff (A₁.val ∪ B₁.val) (A₂.val ∪ B₂.val)) ≤
        unitMeas (symmDiff A₁.val A₂.val) + unitMeas (symmDiff B₁.val B₂.val) :=
      (measure_mono hsub).trans (measure_union_le _ _)
    rw [show unitMeas (symmDiff A₁.val A₂.val) = 0 from hA,
      show unitMeas (symmDiff B₁.val B₂.val) = 0 from hB, add_zero] at hle
    exact le_antisymm hle zero_le

private def measAlgCompl : MeasAlg → MeasAlg :=
  Quotient.lift (fun A : MeasSet => ⟦⟨A.valᶜ, A.property.compl⟩⟧) fun A₁ A₂ hA => by
    apply Quotient.sound
    change unitMeas (symmDiff A₁.valᶜ A₂.valᶜ) = 0
    have heq : symmDiff A₁.valᶜ A₂.valᶜ = symmDiff A₁.val A₂.val := by
      ext x; simp [symmDiff]; tauto
    rw [heq]; exact hA

private def measAlgSdiff : MeasAlg → MeasAlg → MeasAlg :=
  fun x y => measAlgInf x (measAlgCompl y)

private def measAlgHimp : MeasAlg → MeasAlg → MeasAlg :=
  fun x y => measAlgSup y (measAlgCompl x)

private instance (priority := high) instLEMeasAlg : LE MeasAlg := ⟨measAlgLe⟩
private instance (priority := high) instLTMeasAlg : LT MeasAlg :=
  ⟨fun a b => measAlgLe a b ∧ ¬ measAlgLe b a⟩

private instance (priority := high) instBooleanAlgebraMeasAlg : BooleanAlgebra MeasAlg where
  le := measAlgLe
  lt := fun a b => measAlgLe a b ∧ ¬ measAlgLe b a
  lt_iff_le_not_ge := fun _ _ => Iff.rfl
  le_refl := fun x => Quotient.inductionOn x fun A => by simp only [measAlgLe, Quotient.lift_mk,
      _root_.sdiff_self, bot_eq_empty, measure_empty]
  le_trans := fun x y z => Quotient.inductionOn₃ x y z fun A B C hAB hBC => by
    classical
    change unitMeas (A.val \ C.val) = 0
    have hsub : A.val \ C.val ⊆ (A.val \ B.val) ∪ (B.val \ C.val) := fun t ⟨htA, htC⟩ =>
      if htB : t ∈ B.val then Or.inr ⟨htB, htC⟩ else Or.inl ⟨htA, htB⟩
    have hle : unitMeas (A.val \ C.val) ≤ unitMeas (A.val \ B.val) + unitMeas (B.val \ C.val) :=
      (measure_mono hsub).trans (measure_union_le _ _)
    rw [show unitMeas (A.val \ B.val) = 0 from hAB, show unitMeas (B.val \ C.val) = 0 from hBC,
      add_zero] at hle
    exact le_antisymm hle zero_le
  le_antisymm := fun x y => Quotient.inductionOn₂ x y fun A B hAB hBA =>
    Quotient.sound ((measRel_iff_sdiff A B).mpr ⟨hAB, hBA⟩)
  inf := measAlgInf
  inf_le_left := fun x y => Quotient.inductionOn₂ x y fun A B => by
    change unitMeas ((A.val ∩ B.val) \ A.val) = 0
    rw [Set.sdiff_eq_empty.mpr inter_subset_left, measure_empty]
  inf_le_right := fun x y => Quotient.inductionOn₂ x y fun A B => by
    change unitMeas ((A.val ∩ B.val) \ B.val) = 0
    rw [Set.sdiff_eq_empty.mpr inter_subset_right, measure_empty]
  le_inf := fun x y z => Quotient.inductionOn₃ x y z fun A B C hAB hAC => by
    change unitMeas (A.val \ (B.val ∩ C.val)) = 0
    have hsub : A.val \ (B.val ∩ C.val) ⊆ (A.val \ B.val) ∪ (A.val \ C.val) := by
      intro t ⟨htA, hnot⟩
      by_cases htB : t ∈ B.val
      · exact Or.inr ⟨htA, fun htC => hnot ⟨htB, htC⟩⟩
      · exact Or.inl ⟨htA, htB⟩
    have hle : unitMeas (A.val \ (B.val ∩ C.val)) ≤
        unitMeas (A.val \ B.val) + unitMeas (A.val \ C.val) :=
      (measure_mono hsub).trans (measure_union_le _ _)
    rw [show unitMeas (A.val \ B.val) = 0 from hAB, show unitMeas (A.val \ C.val) = 0 from hAC,
      add_zero] at hle
    exact le_antisymm hle zero_le
  sup := measAlgSup
  le_sup_left := fun x y => Quotient.inductionOn₂ x y fun A B => by
    change unitMeas (A.val \ (A.val ∪ B.val)) = 0
    rw [Set.sdiff_eq_empty.mpr subset_union_left, measure_empty]
  le_sup_right := fun x y => Quotient.inductionOn₂ x y fun A B => by
    change unitMeas (B.val \ (A.val ∪ B.val)) = 0
    rw [Set.sdiff_eq_empty.mpr subset_union_right, measure_empty]
  sup_le := fun x y z => Quotient.inductionOn₃ x y z fun A B C hAC hBC => by
    change unitMeas ((A.val ∪ B.val) \ C.val) = 0
    have hsub : (A.val ∪ B.val) \ C.val ⊆ (A.val \ C.val) ∪ (B.val \ C.val) := by
      intro t ⟨hAB, htC⟩; rcases hAB with h | h
      · exact Or.inl ⟨h, htC⟩
      · exact Or.inr ⟨h, htC⟩
    have hle : unitMeas ((A.val ∪ B.val) \ C.val) ≤
        unitMeas (A.val \ C.val) + unitMeas (B.val \ C.val) :=
      (measure_mono hsub).trans (measure_union_le _ _)
    rw [show unitMeas (A.val \ C.val) = 0 from hAC, show unitMeas (B.val \ C.val) = 0 from hBC,
      add_zero] at hle
    exact le_antisymm hle zero_le
  le_sup_inf := fun x y z => Quotient.inductionOn₃ x y z fun A B C => by
    change unitMeas (((A.val ∪ B.val) ∩ (A.val ∪ C.val)) \ (A.val ∪ (B.val ∩ C.val))) = 0
    rw [← Set.union_inter_distrib_left, Set.sdiff_self, measure_empty]
  bot := ⟦⟨∅, MeasurableSet.empty⟩⟧
  bot_le := fun x => Quotient.inductionOn x fun A => by
    change unitMeas (∅ \ A.val) = 0; simp only [empty_sdiff, measure_empty]
  top := ⟦⟨univ, MeasurableSet.univ⟩⟧
  le_top := fun x => Quotient.inductionOn x fun A => by
    change unitMeas (A.val \ univ) = 0; simp only [sdiff_univ, measure_empty]
  compl := measAlgCompl
  sdiff := measAlgSdiff
  sdiff_eq := fun _ _ => rfl
  himp := measAlgHimp
  himp_eq := fun _ _ => rfl
  inf_compl_le_bot := fun x => Quotient.inductionOn x fun A => by
    change unitMeas ((A.val ∩ A.valᶜ) \ ∅) = 0; simp only [inf_compl_self, bot_eq_empty,
        _root_.sdiff_self, measure_empty]
  top_le_sup_compl := fun x => Quotient.inductionOn x fun A => by
    change unitMeas (univ \ (A.val ∪ A.valᶜ)) = 0; simp only [sup_compl_eq_top, top_eq_univ,
        _root_.sdiff_self, bot_eq_empty, measure_empty]

private instance (priority := high) instPreorderMeasAlg : Preorder MeasAlg :=
  instBooleanAlgebraMeasAlg.toPreorder

private instance (priority := high) instPartialOrderMeasAlg : PartialOrder MeasAlg :=
  instBooleanAlgebraMeasAlg.toPartialOrder

/-- Every subset `S ⊆ MeasAlg` has a least upper bound `b ∈ MeasAlg` (completeness). -/
private theorem measAlg_exists_sSup (S : Set MeasAlg) :
    ∃ b : MeasAlg, (∀ x ∈ S, x ≤ b) ∧ (∀ y : MeasAlg, (∀ x ∈ S, x ≤ y) → b ≤ y) := by
  classical
  let rep : MeasAlg → MeasSet := fun x => Quotient.out x
  have hrep : ∀ x : MeasAlg, (⟦rep x⟧ : MeasAlg) = x := Quotient.out_eq
  let Ufin : Finset S → Set ℝ := fun F => ⋃ x ∈ F, (rep x.val).val
  have hUfin_m : ∀ F : Finset S, MeasurableSet (Ufin F) := fun F =>
    F.measurableSet_biUnion fun x _ => (rep x.val).property
  let s : ℝ≥0∞ := ⨆ F : Finset S, unitMeas (Ufin F)
  have hs_le : s ≤ 1 := iSup_le fun F => by
    calc unitMeas (Ufin F) ≤ unitMeas univ := measure_mono (subset_univ _)
      _ = 1 := unitMeas_univ
  have hs_ne_top : s ≠ ∞ := (hs_le.trans_lt (by norm_num : (1 : ℝ≥0∞) < ∞)).ne
  have hpick : ∀ n : ℕ, ∃ F : Finset S, s ≤ unitMeas (Ufin F) + (1 / ((n : ℝ≥0∞) + 1)) := by
    intro n
    by_cases hs0 : s = 0
    · exact ⟨∅, by simp only [hs0, one_div, zero_le]⟩
    · have hpos : (0 : ℝ≥0∞) < 1 / ((n : ℝ≥0∞) + 1) := by
        rw [one_div]
        exact ENNReal.inv_pos.mpr
          (ENNReal.add_ne_top.mpr ⟨ENNReal.natCast_ne_top n, by norm_num⟩)
      have hlt : s - (1 / ((n : ℝ≥0∞) + 1)) < s := ENNReal.sub_lt_self hs_ne_top hs0 hpos.ne'
      obtain ⟨F, hF⟩ := lt_iSup_iff.mp hlt
      exact ⟨F, tsub_le_iff_right.mp hF.le⟩
  choose seqF hseqF using hpick
  let U : Set ℝ := ⋃ n : ℕ, Ufin (seqF n)
  have hUm : MeasurableSet U := MeasurableSet.iUnion fun n => hUfin_m (seqF n)
  let b : MeasAlg := ⟦⟨U, hUm⟩⟧
  refine ⟨b, ?_, ?_⟩
  · intro x hx
    rw [← hrep x]
    change unitMeas ((rep x).val \ U) = 0
    by_contra hne0
    have hlt_top : unitMeas ((rep x).val \ U) ≠ ∞ := (unitMeas_lt_top _).ne
    obtain ⟨n, hn⟩ : ∃ n : ℕ, (1 / ((n : ℝ≥0∞) + 1)) < unitMeas ((rep x).val \ U) := by
      obtain ⟨N, hN⟩ := exists_nat_gt ((unitMeas ((rep x).val \ U)).toReal⁻¹)
      refine ⟨N, ?_⟩
      have htr_pos : 0 < (unitMeas ((rep x).val \ U)).toReal := ENNReal.toReal_pos hne0 hlt_top
      have hinv_lt : (1 : ℝ) / ((N : ℝ) + 1) < (unitMeas ((rep x).val \ U)).toReal := by
        rw [div_lt_iff₀ (by positivity)]
        have h1 : (unitMeas ((rep x).val \ U)).toReal⁻¹ < (N : ℝ) + 1 := by linarith
        have := mul_lt_mul_of_pos_left h1 htr_pos
        rwa [mul_inv_cancel₀ htr_pos.ne'] at this
      have hcast : (1 / ((N : ℝ≥0∞) + 1)) = ENNReal.ofReal (1 / ((N : ℝ) + 1)) := by
        rw [ENNReal.ofReal_div_of_pos (by positivity), ENNReal.ofReal_one,
          ENNReal.ofReal_add (Nat.cast_nonneg N) zero_le_one,
          ENNReal.ofReal_natCast, ENNReal.ofReal_one]
      rw [hcast, ← ENNReal.ofReal_toReal hlt_top]
      exact (ENNReal.ofReal_lt_ofReal_iff htr_pos).mpr hinv_lt
    let F' : Finset S := insert ⟨x, hx⟩ (seqF n)
    have hdisj : Disjoint (Ufin (seqF n)) ((rep x).val \ U) :=
      Set.disjoint_left.mpr fun t ht1 ht2 => ht2.2 (mem_iUnion.mpr ⟨n, ht1⟩)
    have hsub : Ufin (seqF n) ∪ ((rep x).val \ U) ⊆ Ufin F' := by
      intro t ht
      rcases ht with ht | ht
      · simp only [Ufin, mem_iUnion] at ht ⊢
        obtain ⟨y, hy, hty⟩ := ht
        exact ⟨y, Finset.mem_insert_of_mem hy, hty⟩
      · exact mem_iUnion₂.mpr ⟨⟨x, hx⟩, Finset.mem_insert_self _ _, ht.1⟩
    have hsum_le : unitMeas (Ufin (seqF n)) + unitMeas ((rep x).val \ U) ≤ s := by
      calc unitMeas (Ufin (seqF n)) + unitMeas ((rep x).val \ U)
          = unitMeas (Ufin (seqF n) ∪ ((rep x).val \ U)) :=
            (measure_union hdisj ((rep x).property.diff hUm)).symm
        _ ≤ unitMeas (Ufin F') := measure_mono hsub
        _ ≤ s := le_iSup (fun F : Finset S => unitMeas (Ufin F)) F'
    have hstrict : s < unitMeas (Ufin (seqF n)) + unitMeas ((rep x).val \ U) :=
      (hseqF n).trans_lt (ENNReal.add_lt_add_left (unitMeas_lt_top _).ne hn)
    exact (hsum_le.trans_lt hstrict).false
  · intro y hy
    rw [← hrep y]
    change unitMeas (U \ (rep y).val) = 0
    have hsub : U \ (rep y).val ⊆ ⋃ n : ℕ, ⋃ x ∈ seqF n, (rep x.val).val \ (rep y).val := by
      intro t ⟨htU, hty⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp htU
      obtain ⟨x, hxF, htx⟩ := mem_iUnion₂.mp hn
      exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨x, hxF, htx, hty⟩⟩
    refine le_antisymm ((measure_mono hsub).trans ?_) zero_le
    refine (measure_iUnion_le _).trans ?_
    have hzero : ∀ n : ℕ, unitMeas (⋃ x ∈ seqF n, (rep x.val).val \ (rep y).val) = 0 := fun n => by
      refine le_antisymm ((measure_biUnion_finset_le _ _).trans ?_) zero_le
      exact le_of_eq (Finset.sum_eq_zero fun x _ => by
        have hle : x.val ≤ y := hy x.val x.property
        rw [← hrep x.val, ← hrep y] at hle
        exact hle)
    rw [show (fun n => unitMeas (⋃ x ∈ seqF n, (rep x.val).val \ (rep y).val)) = fun _ => 0 from
      funext hzero]
    simp only [tsum_zero, Std.le_refl]

/-- The Lebesgue measure algebra on `[0, 1]` has cardinality at most `𝔠` (every measurable set is
equal mod null to a `G_δ` set). -/
private theorem mk_measAlg_le_continuum : #MeasAlg ≤ (𝔠 : Cardinal.{0}) := by
  classical
  have hGδ : ∀ x : MeasAlg, ∃ U : ℕ → {V : Set ℝ // IsOpen V},
      x = ⟦⟨⋂ n, (U n).val, MeasurableSet.iInter fun n => (U n).property.measurableSet⟩⟧ := by
    intro x
    obtain ⟨A, rfl⟩ := Quotient.exists_rep x
    let A0 : Set ℝ := A.val ∩ Icc (0 : ℝ) 1
    have hA0m : MeasurableSet A0 := A.property.inter measurableSet_Icc
    have hA0lt : volume A0 ≠ ∞ := by
      have hle : volume A0 ≤ volume (Icc (0 : ℝ) 1) := measure_mono inter_subset_right
      rw [Real.volume_Icc] at hle
      exact (hle.trans_lt (by norm_num)).ne
    have hpick : ∀ n : ℕ, ∃ V : {V : Set ℝ // IsOpen V},
        A0 ⊆ V.val ∧ volume (V.val \ A0) < 1 / ((n : ℝ≥0∞) + 1) := by
      intro n
      have hpos : (1 / ((n : ℝ≥0∞) + 1)) ≠ 0 := by
        rw [one_div]; exact (ENNReal.inv_pos.mpr
          (ENNReal.add_ne_top.mpr ⟨ENNReal.natCast_ne_top n, by norm_num⟩)).ne'
      obtain ⟨V, hAV, hVo, _, hlt⟩ := hA0m.exists_isOpen_sdiff_lt hA0lt hpos
      exact ⟨⟨V, hVo⟩, hAV, hlt⟩
    choose U hU using hpick
    refine ⟨U, Quotient.sound ((measRel_iff_sdiff _ _).mpr ⟨?_, ?_⟩)⟩
    · change unitMeas (A.val \ ⋂ n, (U n).val) = 0
      rw [unitMeas, Measure.restrict_apply (A.property.diff
        (MeasurableSet.iInter fun n => (U n).property.measurableSet))]
      have hempty : (A.val \ ⋂ n, (U n).val) ∩ Icc (0 : ℝ) 1 = ∅ := by
        ext t; simp only [mem_inter_iff, Set.mem_sdiff, mem_empty_iff_false, iff_false]
        rintro ⟨⟨htA, hnot⟩, htI⟩
        exact hnot (mem_iInter.mpr fun n => (hU n).1 ⟨htA, htI⟩)
      rw [hempty, measure_empty]
    · change unitMeas ((⋂ n, (U n).val) \ A.val) = 0
      refine le_antisymm ?_ zero_le
      by_contra hpos
      push Not at hpos
      have hne0 : unitMeas ((⋂ n, (U n).val) \ A.val) ≠ 0 := hpos.ne'
      have hlt_top : unitMeas ((⋂ n, (U n).val) \ A.val) ≠ ∞ := (unitMeas_lt_top _).ne
      obtain ⟨N, hN⟩ := exists_nat_gt ((unitMeas ((⋂ n, (U n).val) \ A.val)).toReal⁻¹)
      have htr_pos : 0 < (unitMeas ((⋂ n, (U n).val) \ A.val)).toReal :=
        ENNReal.toReal_pos hne0 hlt_top
      have hinv_lt : (1 : ℝ) / ((N : ℝ) + 1) < (unitMeas ((⋂ n, (U n).val) \ A.val)).toReal := by
        rw [div_lt_iff₀ (by positivity)]
        have h1 : (unitMeas ((⋂ n, (U n).val) \ A.val)).toReal⁻¹ < (N : ℝ) + 1 := by linarith
        have := mul_lt_mul_of_pos_left h1 htr_pos
        rwa [mul_inv_cancel₀ htr_pos.ne'] at this
      have hcast : (1 / ((N : ℝ≥0∞) + 1)) = ENNReal.ofReal (1 / ((N : ℝ) + 1)) := by
        rw [ENNReal.ofReal_div_of_pos (by positivity), ENNReal.ofReal_one,
          ENNReal.ofReal_add (Nat.cast_nonneg N) zero_le_one,
          ENNReal.ofReal_natCast, ENNReal.ofReal_one]
      have hltN : 1 / ((N : ℝ≥0∞) + 1) < unitMeas ((⋂ n, (U n).val) \ A.val) := by
        rw [hcast, ← ENNReal.ofReal_toReal hlt_top]
        exact (ENNReal.ofReal_lt_ofReal_iff htr_pos).mpr hinv_lt
      have hleN : unitMeas ((⋂ n, (U n).val) \ A.val) ≤ volume ((U N).val \ A0) := by
        rw [unitMeas, Measure.restrict_apply
          ((MeasurableSet.iInter fun n => (U n).property.measurableSet).diff A.property)]
        refine measure_mono fun t ⟨⟨htU, htA⟩, htI⟩ =>
          ⟨mem_iInter.mp htU N, fun h => htA h.1⟩
      exact (hltN.trans (hleN.trans_lt (hU N).2)).false
  choose f hf using hGδ
  have hinj : Injective f := fun x y h => by rw [hf x, hf y, h]
  have hopen_card : #{V : Set ℝ // IsOpen V} ≤ (𝔠 : Cardinal.{0}) := by
    obtain ⟨ℬ, hℬcnt, _, hℬ⟩ := TopologicalSpace.exists_countable_basis ℝ
    have hsurj : ∀ V : {V : Set ℝ // IsOpen V}, ∃ S : Set ℬ, V.val = ⋃ B ∈ S, B.val := by
      intro V
      refine ⟨{B : ℬ | B.val ⊆ V.val}, Subset.antisymm ?_ ?_⟩
      · intro x hx
        obtain ⟨B, hBℬ, hxB, hBV⟩ := hℬ.exists_subset_of_mem_open hx V.property
        exact mem_iUnion₂.mpr ⟨⟨B, hBℬ⟩, hBV, hxB⟩
      · intro x hx
        obtain ⟨B, hBV, hxB⟩ := mem_iUnion₂.mp hx
        exact hBV hxB
    choose g hg using hsurj
    have hginj : Injective g := fun V₁ V₂ h => by
      ext x; have := congrArg (fun S : Set ℬ => x ∈ ⋃ B ∈ S, B.val) h
      simpa only [← hg V₁, ← hg V₂, eq_iff_iff] using this
    have hℬle : #ℬ ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hℬcnt
    calc #{V : Set ℝ // IsOpen V} ≤ #(Set ℬ) := Cardinal.mk_le_of_injective hginj
      _ = 2 ^ #ℬ := Cardinal.mk_set
      _ ≤ 2 ^ (ℵ₀ : Cardinal.{0}) := Cardinal.power_le_power_left (by norm_num) hℬle
      _ = 𝔠 := Cardinal.two_power_aleph0
  calc #MeasAlg ≤ #(ℕ → {V : Set ℝ // IsOpen V}) := Cardinal.mk_le_of_injective hinj
    _ = (#{V : Set ℝ // IsOpen V}) ^ (ℵ₀ : Cardinal.{0}) := by
        simp only [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_eq_id, id_eq,
            Cardinal.mk_eq_aleph0]
    _ ≤ (𝔠 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) := Cardinal.power_le_power_right hopen_card
    _ = 𝔠 := by
        rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]

/-- The Stone space of the Lebesgue measure algebra on `[0, 1]`. -/
private abbrev MeasStoneSpace : Type :=
  {u : MeasAlg → Bool //
    u ⊥ = false ∧ u ⊤ = true ∧
    (∀ a, u aᶜ = !u a) ∧ (∀ a b, u (a ⊓ b) = (u a && u b))}

private theorem exists_measStone_mem {a : MeasAlg} (ha : a ≠ ⊥) :
    ∃ u : MeasStoneSpace, u.val a = true := by
  classical
  let 𝒞 : Set (Set MeasAlg) := {ℱ |
    a ∈ ℱ ∧ (⊥ : MeasAlg) ∉ ℱ ∧
    (∀ x y, x ∈ ℱ → y ∈ ℱ → x ⊓ y ∈ ℱ) ∧
    (∀ x y, x ∈ ℱ → x ≤ y → y ∈ ℱ)}
  have hup_mem : {b : MeasAlg | a ≤ b} ∈ 𝒞 := by
    refine ⟨Set.mem_ofPred_eq.mpr le_rfl,
      fun h => ha (le_bot_iff.mp (Set.mem_ofPred_eq.mp h)),
      fun _ _ hx hy =>
        Set.mem_ofPred_eq.mpr (le_inf (Set.mem_ofPred_eq.mp hx) (Set.mem_ofPred_eq.mp hy)),
      fun _ _ hx hxy => Set.mem_ofPred_eq.mpr (le_trans (Set.mem_ofPred_eq.mp hx) hxy)⟩
  have hzorn : ∃ M ∈ 𝒞, ∀ ℱ ∈ 𝒞, M ⊆ ℱ → ℱ = M := by
    obtain ⟨M, hMmax⟩ := zorn_subset 𝒞 fun c hc hchain => by
      by_cases hce : c.Nonempty
      · refine ⟨⋃₀ c, ⟨?_, ?_, ?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
        · obtain ⟨s, hs⟩ := hce; exact mem_sUnion.mpr ⟨s, hs, (hc hs).1⟩
        · rintro ⟨s, hs, hbot⟩; exact (hc hs).2.1 hbot
        · rintro x y ⟨s₁, hs₁, hx⟩ ⟨s₂, hs₂, hy⟩
          rcases hchain.total hs₁ hs₂ with h12 | h21
          · exact mem_sUnion.mpr ⟨s₂, hs₂, (hc hs₂).2.2.1 x y (h12 hx) hy⟩
          · exact mem_sUnion.mpr ⟨s₁, hs₁, (hc hs₁).2.2.1 x y hx (h21 hy)⟩
        · rintro x y ⟨s, hs, hx⟩ hxy
          exact mem_sUnion.mpr ⟨s, hs, (hc hs).2.2.2 x y hx hxy⟩
      · refine ⟨{b | a ≤ b}, hup_mem, fun s hs => (hce ⟨s, hs⟩).elim⟩
    exact ⟨M, hMmax.prop, fun ℱ hℱ hsub => (hMmax.eq_of_subset hℱ hsub).symm⟩
  obtain ⟨M, hM, hMmax⟩ := hzorn
  have hMtop : (⊤ : MeasAlg) ∈ M := hM.2.2.2 a ⊤ hM.1 le_top
  have hMcompl : ∀ x : MeasAlg, x ∈ M ∨ xᶜ ∈ M := by
    intro x
    by_cases hx : x ∈ M
    · exact Or.inl hx
    · right
      by_contra hxc
      have hbad : ∃ m ∈ M, m ⊓ x = ⊥ := by
        by_contra hno; push Not at hno
        let M' : Set MeasAlg := {y | ∃ m ∈ M, m ⊓ x ≤ y}
        have hsub : M ⊆ M' := fun m hm => ⟨m, hm, inf_le_left⟩
        have hM' : M' ∈ 𝒞 :=
          ⟨hsub hM.1, fun ⟨m, hm, hle⟩ => hno m hm (le_bot_iff.mp hle),
            fun y₁ y₂ ⟨m₁, hm₁, h1⟩ ⟨m₂, hm₂, h2⟩ =>
              ⟨m₁ ⊓ m₂, hM.2.2.1 m₁ m₂ hm₁ hm₂,
                le_inf ((inf_le_inf_right x inf_le_left).trans h1)
                  ((inf_le_inf_right x inf_le_right).trans h2)⟩,
            fun y₁ y₂ ⟨m, hm, h1⟩ h12 => ⟨m, hm, h1.trans h12⟩⟩
        have heq := hMmax M' hM' hsub
        exact hx (heq ▸ ⟨⊤, hMtop, inf_le_right⟩)
      obtain ⟨m, hm, hmx⟩ := hbad
      have hle : m ≤ xᶜ := le_compl_iff_disjoint_right.mpr (disjoint_iff.mpr hmx)
      exact hxc (hM.2.2.2 m xᶜ hm hle)
  have hMnotboth : ∀ x : MeasAlg, ¬ (x ∈ M ∧ xᶜ ∈ M) := fun x ⟨h1, h2⟩ =>
    hM.2.1 (by simpa only [inf_compl_self] using hM.2.2.1 x xᶜ h1 h2)
  refine ⟨⟨fun x => decide (x ∈ M), ?_, ?_, ?_, ?_⟩, by simp only [hM.1, decide_true]⟩
  · simp only [hM.2.1, decide_false]
  · simp only [hMtop, decide_true]
  · intro x
    rcases hMcompl x with hx | hxc
    · have : xᶜ ∉ M := fun h => hMnotboth x ⟨hx, h⟩
      simp only [this, decide_false, hx, decide_true, Bool.not_true]
    · have : x ∉ M := fun h => hMnotboth x ⟨h, hxc⟩
      simp only [hxc, decide_true, this, decide_false, Bool.not_false]
  · intro x y
    by_cases hx : x ∈ M <;> by_cases hy : y ∈ M
    · simp only [hM.2.2.1 x y hx hy, decide_true, hx, hy, Bool.and_self]
    · have : x ⊓ y ∉ M := fun h => hy (hM.2.2.2 _ _ h inf_le_right)
      simp only [this, decide_false, hx, decide_true, hy, Bool.and_false]
    · have : x ⊓ y ∉ M := fun h => hx (hM.2.2.2 _ _ h inf_le_left)
      simp only [this, decide_false, hx, hy, decide_true, Bool.and_true]
    · have : x ⊓ y ∉ M := fun h => hx (hM.2.2.2 _ _ h inf_le_left)
      simp only [this, decide_false, hx, hy, Bool.and_self]

private theorem measStone_mono (u : MeasStoneSpace) {a b : MeasAlg} (hle : a ≤ b)
    (ha : u.val a = true) : u.val b = true := by
  have hinf : a ⊓ b = a := inf_eq_left.mpr hle
  have h := u.property.2.2.2 a b
  rw [hinf, ha] at h
  simpa only [Bool.true_and] using h.symm

private theorem measStone_sup (u : MeasStoneSpace) (a b : MeasAlg) :
    u.val (a ⊔ b) = (u.val a || u.val b) := by
  have heq : a ⊔ b = (aᶜ ⊓ bᶜ)ᶜ := by simp only [compl_inf, compl_compl]
  rw [heq, u.property.2.2.1, u.property.2.2.2, u.property.2.2.1, u.property.2.2.1]
  cases u.val a <;> cases u.val b <;> rfl

private theorem measStone_extremallyDisconnected : ExtremallyDisconnected MeasStoneSpace := by
  classical
  constructor
  intro U hUo
  let basic : MeasAlg → Set MeasStoneSpace := fun a => {u | u.val a = true}
  have hbasic_clop : ∀ a : MeasAlg, IsClopen (basic a) := fun a =>
    (isClopen_discrete {true}).preimage ((continuous_apply a).comp continuous_subtypeVal)
  have hbasic_nhds : ∀ (u : MeasStoneSpace) {V : Set MeasStoneSpace},
      IsOpen V → u ∈ V → ∃ a : MeasAlg, u ∈ basic a ∧ basic a ⊆ V := by
    intro u V hVo huV
    rw [isOpen_induced_iff] at hVo
    obtain ⟨W, hWo, rfl⟩ := hVo
    rw [isOpen_pi_iff] at hWo
    obtain ⟨I, T, hT, hIT⟩ := hWo u.val huV
    let a : MeasAlg := I.inf fun i => if u.val i then i else iᶜ
    have hua : u.val a = true := by
      change u.val (I.inf fun i => if u.val i then i else iᶜ) = true
      clear hIT hT
      induction I using Finset.cons_induction with
      | empty => exact u.property.2.1
      | cons i s his ih =>
        rw [Finset.inf_cons, u.property.2.2.2, ih, Bool.and_true]
        cases h : u.val i <;> simp [u.property.2.2.1, h]
    refine ⟨a, hua, fun v hv => hIT fun i hi => ?_⟩
    have hle : a ≤ (if u.val i then i else iᶜ) := Finset.inf_le hi
    have hvi := measStone_mono v hle hv
    have heq : v.val i = u.val i := by
      cases h : u.val i
      · simp only [h, Bool.false_eq_true, ↓reduceIte] at hvi
        rw [v.property.2.2.1, Bool.not_eq_true'] at hvi
        exact hvi
      · simpa only [h, ↓reduceIte] using hvi
    rw [heq]; exact (hT i hi).2
  let S : Set MeasAlg := {a | basic a ⊆ U}
  obtain ⟨b, hb_ub, hb_lub⟩ := measAlg_exists_sSup S
  have hcl_eq : closure U = basic b := by
    refine Subset.antisymm ?_ ?_
    · refine (hbasic_clop b).isClosed.closure_subset_iff.mpr fun u hu => ?_
      obtain ⟨a, hua, haU⟩ := hbasic_nhds u hUo hu
      exact measStone_mono u (hb_ub a haU) hua
    · intro u hub
      rw [mem_closure_iff]
      intro V hVo huV
      obtain ⟨c, huc, hcV⟩ := hbasic_nhds u hVo huV
      have hbc_ne : b ⊓ c ≠ ⊥ := by
        intro hbot
        have h1 : u.val (b ⊓ c) = true := by rw [u.property.2.2.2, hub, huc]; rfl
        rw [hbot, u.property.1] at h1
        exact Bool.false_ne_true h1
      have hex_a : ∃ a ∈ S, a ⊓ c ≠ ⊥ := by
        by_contra hall; push Not at hall
        have hle_cc : b ≤ cᶜ := hb_lub cᶜ fun a ha =>
          le_compl_iff_disjoint_right.mpr (disjoint_iff.mpr (hall a ha))
        exact hbc_ne (disjoint_iff.mp (le_compl_iff_disjoint_right.mp hle_cc))
      obtain ⟨a, haS, hac⟩ := hex_a
      obtain ⟨v, hvac⟩ := exists_measStone_mem hac
      have hva : v.val a = true := measStone_mono v inf_le_left hvac
      have hvc : v.val c = true := measStone_mono v inf_le_right hvac
      exact ⟨v, hcV hvc, haS hva⟩
  rw [hcl_eq]
  exact (hbasic_clop b).isOpen

private theorem measStone_not_separable : ¬ SeparableSpace MeasStoneSpace := by
  classical
  rintro ⟨⟨D, hDcnt, hDdense⟩⟩
  have htop_ne : (⊤ : MeasAlg) ≠ ⊥ := by
    intro h
    have h1 : measAlgVal (⊤ : MeasAlg) = measAlgVal (⊥ : MeasAlg) := congrArg measAlgVal h
    change unitMeas univ = unitMeas ∅ at h1
    rw [unitMeas_univ, measure_empty] at h1
    exact one_ne_zero h1
  have hne : Nonempty MeasStoneSpace := by
    obtain ⟨u, _⟩ := exists_measStone_mem htop_ne
    exact ⟨u⟩
  have hDne : D.Nonempty := hDdense.nonempty
  have : Countable D := hDcnt.to_subtype
  have : Nonempty D := hDne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat D
  let J (n : ℕ) (k : ℕ) : Set ℝ :=
    Icc ((k : ℝ) / (2 : ℝ) ^ (n + 2)) (((k : ℝ) + 1) / (2 : ℝ) ^ (n + 2))
  have hJm : ∀ n k, MeasurableSet (J n k) := fun _ _ => measurableSet_Icc
  have hcov : ∀ n : ℕ, (⊤ : MeasAlg) ≤ (Finset.range (2 ^ (n + 2))).sup
      fun k => (⟦⟨J n k, hJm n k⟩⟧ : MeasAlg) := by
    intro n
    have hsup_eq : ∀ m : ℕ, ((Finset.range m).sup fun k => (⟦⟨J n k, hJm n k⟩⟧ : MeasAlg)) =
        ⟦⟨⋃ k ∈ Finset.range m, J n k,
          (Finset.range m).measurableSet_biUnion fun k _ => hJm n k⟩⟧ := by
      intro m
      induction m with
      | zero => exact Quotient.sound (by simp)
      | succ m ih =>
        rw [Finset.range_add_one, Finset.sup_insert, ih]
        apply Quotient.sound
        change unitMeas (symmDiff (J n m ∪ ⋃ k ∈ Finset.range m, J n k)
          (⋃ k ∈ insert m (Finset.range m), J n k)) = 0
        have hset : J n m ∪ (⋃ k ∈ Finset.range m, J n k) =
            ⋃ k ∈ insert m (Finset.range m), J n k := by
          ext x; simp only [Finset.mem_range, mem_union, mem_iUnion, exists_prop,
              Finset.mem_insert, iUnion_iUnion_eq_or_left]
        rw [hset, symmDiff_self]; simp only [bot_eq_empty, measure_empty]
    rw [hsup_eq]
    change unitMeas (univ \ ⋃ k ∈ Finset.range (2 ^ (n + 2)), J n k) = 0
    have hsub : Icc (0 : ℝ) 1 ⊆ ⋃ k ∈ Finset.range (2 ^ (n + 2)), J n k := by
      intro x ⟨hx0, hx1⟩
      let N : ℕ := 2 ^ (n + 2)
      have hNpos : (0 : ℝ) < (N : ℝ) := by positivity
      by_cases hx1eq : x = 1
      · refine mem_iUnion₂.mpr ⟨N - 1, Finset.mem_range.mpr
            (Nat.sub_lt (by positivity) (by norm_num)), ?_⟩
        have hN1 : ((N - 1 : ℕ) : ℝ) + 1 = (N : ℝ) := by
          have : 1 ≤ N := Nat.one_le_pow _ _ (by norm_num)
          exact_mod_cast Nat.sub_add_cancel this
        simp only [J, hx1eq, mem_Icc]
        have hNcast : ((2 : ℝ) ^ (n + 2)) = (N : ℝ) := by simp only [Nat.cast_pow, Nat.cast_ofNat,
            N]
        rw [hNcast, hN1, div_self hNpos.ne']
        exact ⟨div_le_one_of_le₀ (by linarith) hNpos.le, le_rfl⟩
      · have hxlt : x < 1 := lt_of_le_of_ne hx1 hx1eq
        let k := Nat.floor (x * (N : ℝ))
        have hklt : k < N := by
          rw [Nat.floor_lt (mul_nonneg hx0 hNpos.le)]
          nlinarith
        refine mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr hklt, ?_⟩
        have hNcast : ((2 : ℝ) ^ (n + 2)) = (N : ℝ) := by simp only [Nat.cast_pow, Nat.cast_ofNat,
            N]
        simp only [J, mem_Icc, hNcast]
        refine ⟨(div_le_iff₀ hNpos).mpr (Nat.floor_le (mul_nonneg hx0 hNpos.le)),
          (le_div_iff₀ hNpos).mpr (Nat.lt_floor_add_one (x * (N : ℝ))).le⟩
    rw [unitMeas, Measure.restrict_apply (MeasurableSet.univ.diff
      ((Finset.range (2 ^ (n + 2))).measurableSet_biUnion fun k _ => hJm n k))]
    have hempty : (univ \ ⋃ k ∈ Finset.range (2 ^ (n + 2)), J n k) ∩ Icc (0 : ℝ) 1 = ∅ := by
      ext x; simp only [mem_inter_iff, Set.mem_sdiff, mem_univ, true_and, mem_empty_iff_false,
        iff_false]
      rintro ⟨hnot, hxI⟩; exact hnot (hsub hxI)
    rw [hempty, measure_empty]
  have hpick_k : ∀ n : ℕ, ∃ k : ℕ, k < 2 ^ (n + 2) ∧
      (e n).val.val (⟦⟨J n k, hJm n k⟩⟧) = true := by
    intro n
    have htop := measStone_mono (e n).val (hcov n) (e n).val.property.2.1
    have hsup_true : ∀ (F : Finset ℕ) (f : ℕ → MeasAlg),
        (e n).val.val (F.sup f) = true → ∃ k ∈ F, (e n).val.val (f k) = true := by
      intro F f
      induction F using Finset.cons_induction with
      | empty => simp only [Finset.sup_empty, (e n).val.property.1, Bool.false_eq_true,
          Finset.notMem_empty, false_and, exists_const, imp_self]
      | cons k s hks ih =>
        rw [Finset.sup_cons, measStone_sup]
        intro h
        rcases Bool.or_eq_true_iff.mp h with hk | hs
        · exact ⟨k, Finset.mem_cons_self k s, hk⟩
        · obtain ⟨j, hj, hjt⟩ := ih hs
          exact ⟨j, Finset.mem_cons_of_mem hj, hjt⟩
    obtain ⟨k, hk, hkt⟩ := hsup_true (Finset.range (2 ^ (n + 2))) _ htop
    exact ⟨k, Finset.mem_range.mp hk, hkt⟩
  choose kn hkn using hpick_k
  let U : Set ℝ := ⋃ n : ℕ, J n (kn n)
  have hUm : MeasurableSet U := MeasurableSet.iUnion fun n => hJm n (kn n)
  have hU_meas : unitMeas U ≤ (1 / 2 : ℝ≥0∞) := by
    have hterm : ∀ n : ℕ, unitMeas (J n (kn n)) ≤ ((1 / 2 : ℝ≥0∞)) ^ (n + 2) := fun n => by
      have hle : unitMeas (J n (kn n)) ≤ volume (J n (kn n)) := Measure.restrict_le_self _
      refine hle.trans ?_
      rw [Real.volume_Icc]
      have hsub : (((kn n : ℝ) + 1) / (2 : ℝ) ^ (n + 2)) - ((kn n : ℝ) / (2 : ℝ) ^ (n + 2)) =
          (1 / 2 : ℝ) ^ (n + 2) := by
        rw [← sub_div, add_sub_cancel_left, one_div, ← inv_pow, ← one_div]
      rw [hsub, ENNReal.ofReal_pow (by norm_num)]
      have hhalf : ENNReal.ofReal (1 / 2 : ℝ) = (1 / 2 : ℝ≥0∞) := by
        rw [ENNReal.ofReal_div_of_pos (by norm_num), ENNReal.ofReal_one, ENNReal.ofReal_ofNat]
      rw [hhalf]
    calc unitMeas U ≤ ∑' n : ℕ, unitMeas (J n (kn n)) := measure_iUnion_le _
      _ ≤ ∑' n : ℕ, ((1 / 2 : ℝ≥0∞)) ^ (n + 2) := tsum_le_tsum hterm
      _ = ((1 / 2 : ℝ≥0∞)) ^ 2 * ∑' n : ℕ, ((1 / 2 : ℝ≥0∞)) ^ n := by
          rw [← ENNReal.tsum_mul_left]; congr 1; ext n; rw [pow_add, mul_comm]
      _ = ((1 / 2 : ℝ≥0∞)) ^ 2 * (1 - (1 / 2 : ℝ≥0∞))⁻¹ := by rw [ENNReal.tsum_geometric]
      _ ≤ 1 / 2 := by
          have h12 : (1 : ℝ≥0∞) - 1 / 2 = 1 / 2 := by
            rw [ENNReal.sub_eq_of_eq_add (by norm_num)]
            simpa only [one_div] using (ENNReal.add_halves (1 : ℝ≥0∞)).symm
          rw [h12, sq, mul_assoc, ENNReal.mul_inv_cancel (by norm_num) (by norm_num), mul_one]
  let V : MeasAlg := ⟦⟨Uᶜ, hUm.compl⟩⟧
  have hV_ne : V ≠ ⊥ := by
    intro hbot
    have hV0 : unitMeas Uᶜ = 0 := by
      have h1 := congrArg measAlgVal hbot
      change unitMeas Uᶜ = unitMeas ∅ at h1
      simpa only [measure_empty] using h1
    have h1 : (1 : ℝ≥0∞) ≤ 1 / 2 := by
      calc (1 : ℝ≥0∞) = unitMeas univ := unitMeas_univ.symm
        _ = unitMeas (U ∪ Uᶜ) := by rw [union_compl_self]
        _ ≤ unitMeas U + unitMeas Uᶜ := measure_union_le _ _
        _ ≤ 1 / 2 + 0 := add_le_add hU_meas hV0.le
        _ = 1 / 2 := add_zero _
    have hlt : (1 / 2 : ℝ≥0∞) < 1 := ENNReal.half_lt_self one_ne_zero ENNReal.one_ne_top
    exact (h1.trans_lt hlt).false
  obtain ⟨u₀, hu₀⟩ := exists_measStone_mem hV_ne
  let O : Set MeasStoneSpace := {u | u.val V = true}
  have hOo : IsOpen O := by
    change IsOpen (((fun u : MeasAlg → Bool => u V) ∘ Subtype.val) ⁻¹' {true})
    exact (isOpen_discrete {true}).preimage ((continuous_apply V).comp continuous_subtypeVal)
  obtain ⟨d, hdO, hdD⟩ := (mem_closure_iff.mp (hDdense u₀)) O hOo hu₀
  obtain ⟨n, hn⟩ := he ⟨d, hdD⟩
  have hdn : (e n).val = d := congrArg Subtype.val hn
  have hle_U : (⟦⟨J n (kn n), hJm n (kn n)⟩⟧ : MeasAlg) ≤ Vᶜ := by
    change unitMeas (J n (kn n) \ Uᶜᶜ) = 0
    rw [compl_compl]
    have hsub : J n (kn n) ⊆ U := subset_iUnion (fun m => J m (kn m)) n
    simp only [Set.sdiff_eq_empty.mpr hsub, measure_empty]
  have hVc : d.val Vᶜ = true := by
    rw [← hdn]; exact measStone_mono (e n).val hle_U (hkn n).2
  rw [d.property.2.2.1] at hVc
  have hVd : d.val V = true := hdO
  rw [hVd] at hVc
  exact Bool.false_ne_true hVc

/-- Under CH (`𝔠 = ℵ₁`), there exists a non-separable extremally disconnected compact Hausdorff
continuous image of `ℕ*` (refuting `DowExtremallyDisconnectedImageBetaNat`, `TBE-OP-0130`). -/
theorem dowExtremallyDisconnectedImageBetaNat_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SetTheoreticFlagship.DowExtremallyDisconnectedImageBetaNat := by
  intro hDow
  let P : Set (MeasAlg → Bool) := {u |
    u ⊥ = false ∧ u ⊤ = true ∧
    (∀ a, u aᶜ = !u a) ∧ (∀ a b, u (a ⊓ b) = (u a && u b))}
  have hPclosed : IsClosed P := by
    have h1 : IsClosed {u : MeasAlg → Bool | u ⊥ = false} :=
      isClosed_eq (continuous_apply ⊥) continuous_const
    have h2 : IsClosed {u : MeasAlg → Bool | u ⊤ = true} :=
      isClosed_eq (continuous_apply ⊤) continuous_const
    have h3 : IsClosed {u : MeasAlg → Bool | ∀ a : MeasAlg, u aᶜ = !u a} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun a =>
        isClosed_eq (continuous_apply aᶜ)
          ((continuous_of_discreteTopology (f := fun b : Bool => !b)).comp (continuous_apply a))
    have h4 : IsClosed {u : MeasAlg → Bool | ∀ a b : MeasAlg, u (a ⊓ b) = (u a && u b)} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun a => isClosed_iInter fun b =>
        isClosed_eq (continuous_apply (a ⊓ b))
          (show Continuous (fun u : MeasAlg → Bool =>
            (fun p : Bool × Bool => p.1 && p.2) (u a, u b))
            from (continuous_of_discreteTopology (f := fun p : Bool × Bool => p.1 && p.2)).comp
              ((continuous_apply a).prodMk (continuous_apply b)))
    exact h1.inter (h2.inter (h3.inter h4))
  have : Nonempty MeasStoneSpace := by
    have htop_ne : (⊤ : MeasAlg) ≠ ⊥ := by
      intro h
      have h1 : measAlgVal (⊤ : MeasAlg) = measAlgVal (⊥ : MeasAlg) := congrArg measAlgVal h
      change unitMeas univ = unitMeas ∅ at h1
      rw [unitMeas_univ, measure_empty] at h1
      exact one_ne_zero h1
    obtain ⟨u, _⟩ := exists_measStone_mem htop_ne
    exact ⟨u⟩
  obtain ⟨hcomp, ht2, hzd, hclop⟩ := stone_subspace_props mk_measAlg_le_continuum P hPclosed
  have : ExtremallyDisconnected MeasStoneSpace := measStone_extremallyDisconnected
  have hsurj := parovicenko_surjection_of_clopens_le hch MeasStoneSpace hclop
  exact measStone_not_separable (hDow MeasStoneSpace inferInstance inferInstance hsurj)

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12D1

end
end _Consolidated_002

-- Source: AgySetTheoryWave4Katowice.lean
section _Consolidated_003

/-!
# Uniform Katowice Clopen-Counting and Knaster Property `(K)` Consistency Results

This module formalizes four genuine consistency resolutions (half-awards):

1. `TBE-OP-0070` (`UniformKatowiceProblem`, `consistent_not` under CH, paired with
   `TopologyByExample.Forcing.chIndependentOfZFC`): we prove in ZFC that for every infinite type
   `κ`, the compact space `U(κ)` of uniform ultrafilters on `κ` has exactly `2 ^ #κ` clopen sets
   (upper bound from compactness and finite-union closure of the standard clopen basis; lower
   bound by partitioning `κ` into `#κ` pieces of size `#κ` and extending the co-small filter on
   each piece). Since `ℕ* ≃ₜ U(ℕ)`, CH yields `2^{ℵ₀} = ℵ₁ < 2^{ℵ₁} ≤ 2^{#κ}` for every
   uncountable `κ`, refuting `ℕ* ≃ₜ U(κ)`.
2. `TBE-OP-0103` (`DistinctUniformUltrafilterSpacesHomeomorphic`, `consistent_not` under GCH,
   paired with `TopologyByExample.Cardinals.gchConsistentWithZFC`): under GCH, `κ ↦ 2 ^ κ` is
   strictly increasing on infinite cardinals, so `U(κ) ≃ₜ U(μ)` implies `#κ = #μ`.
3. `TBE-OP-0355` (`ProductiveCCCImpliesPropertyK`, `consistent` under `MA(ℵ₁)`, paired with
   `TopologyByExample.Forcing.martinAxiomAleph1IndependentOfZFC`): Kunen's theorem that `MA(ℵ₁)`
   implies every ccc forcing poset satisfies Knaster's property `K₂` (`HasPropertyK`).
4. `TBE-OP-0524` (`PropertyKImpliesTwoPowAlephZeroEqTwoPowAlephOne`, `consistent` under
   `SuslinLine.ExistsBinarySouslinTree`, paired with
   `TopologyByExample.Forcing.binarySouslinTreeIndependentOfZFC`): a binary `ω₁`-Suslin tree
   under the prefix extension order is ccc (every forcing antichain is a tree antichain) yet
   fails Knaster's property `K₂` (every pairwise compatible subset is a chain, hence countable).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave4Katowice

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.BetaNatAndUltrafilters
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-! ### 1. Cardinality of the clopen algebra of `U(κ)` (TBE-OP-0070, TBE-OP-0103) -/

/-- The subspace `U(κ)` of uniform ultrafilters on `κ`. -/
abbrev UniformU (κ : Type) : Type :=
  {U : Ultrafilter κ // ∀ A : Set κ, A ∈ U → #A = #κ}

private theorem isClosed_uniformU_set (κ : Type) :
    IsClosed {U : Ultrafilter κ | ∀ A : Set κ, A ∈ U → #A = #κ} := by
  rw [← isOpen_compl_iff]
  rw [isOpen_iff_forall_mem_open]
  intro U hU
  simp only [mem_compl_iff, mem_ofPred_eq, not_forall] at hU
  obtain ⟨A, hAU, hAne⟩ := hU
  refine ⟨{V : Ultrafilter κ | A ∈ V}, ?_, ultrafilter_isOpen_basic A, hAU⟩
  intro V hAV hVunif
  exact hAne (hVunif A hAV)

private theorem exists_mem_finset_of_biUnion_mem {α ι : Type*} {U : Ultrafilter α}
    (t : Finset ι) (A : ι → Set α) (hmem : (⋃ u ∈ t, A u) ∈ U) :
    ∃ u ∈ t, A u ∈ U := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty] at hmem
    exact (U.empty_notMem hmem).elim
  | @insert u s hus ih =>
    rw [Finset.set_biUnion_insert] at hmem
    rcases Ultrafilter.union_mem_iff.mp hmem with hu | hs
    · exact ⟨u, Finset.mem_insert_self u s, hu⟩
    · obtain ⟨w, hws, hw⟩ := ih hs
      exact ⟨w, Finset.mem_insert_of_mem hws, hw⟩

/-- For every infinite type `κ`, the uniform ultrafilter space `U(κ)` has exactly `2 ^ #κ`
clopen subsets. -/
theorem card_clopen_uniformU (κ : Type) [Infinite κ] :
    #{C : Set (UniformU κ) | IsClopen C} = (2 : Cardinal.{0}) ^ #κ := by
  classical
  have hcompU : CompactSpace (UniformU κ) :=
    isCompact_iff_compactSpace.mp (isClosed_uniformU_set κ).isCompact
  let clopenOf : Set κ → Set (UniformU κ) := fun A =>
    Subtype.val ⁻¹' {U : Ultrafilter κ | A ∈ U}
  have hclopenOf : ∀ A : Set κ, IsClopen (clopenOf A) := fun A =>
    ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
      (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩
  refine le_antisymm ?_ ?_
  · -- Upper bound: compactness and finite-union closure of `{clopenOf A}` make `clopenOf`
    -- surject onto all clopen subsets of `U(κ)`.
    have hsurj : ∀ C : Set (UniformU κ), IsClopen C → ∃ A : Set κ, clopenOf A = C := by
      intro C hC
      have hCcomp : IsCompact C := hC.1.isCompact
      have hcov : ∀ u : C, ∃ A : Set κ, u.val ∈ clopenOf A ∧ clopenOf A ⊆ C := by
        intro u
        have hopen : IsOpen C := hC.2
        obtain ⟨W, hWo, hWC⟩ := isOpen_induced_iff.mp hopen
        have huW : u.val.val ∈ W := by
          have : u.val ∈ Subtype.val ⁻¹' W := by rw [hWC]; exact u.property
          exact this
        obtain ⟨_, ⟨A, rfl⟩, huA, hAW⟩ :=
          ultrafilterBasis_is_basis.exists_subset_of_mem_open huW hWo
        refine ⟨A, huA, fun v hv => ?_⟩
        rw [← hWC]
        exact hAW hv
      choose A huA hAC using hcov
      obtain ⟨t, ht⟩ := hCcomp.elim_finite_subcover (fun u : C => clopenOf (A u))
        (fun u => (hclopenOf (A u)).2) (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, huA ⟨x, hx⟩⟩)
      refine ⟨⋃ u ∈ t, A u, ?_⟩
      ext v
      constructor
      · intro hv
        obtain ⟨u, _, hvu⟩ := exists_mem_finset_of_biUnion_mem t A hv
        exact hAC u hvu
      · intro hv
        obtain ⟨u, hut, hvu⟩ := mem_iUnion₂.mp (ht hv)
        exact Filter.mem_of_superset hvu (subset_biUnion_of_mem hut)
    let f : Set κ → {C : Set (UniformU κ) // IsClopen C} := fun A => ⟨clopenOf A, hclopenOf A⟩
    have hf_surj : Function.Surjective f := by
      rintro ⟨C, hC⟩
      obtain ⟨A, hA⟩ := hsurj C hC
      exact ⟨A, Subtype.ext hA⟩
    calc #{C : Set (UniformU κ) | IsClopen C}
        ≤ #(Set κ) := Cardinal.mk_le_of_surjective hf_surj
      _ = (2 : Cardinal.{0}) ^ #κ := Cardinal.mk_set
  · -- Lower bound: partition `κ` into `#κ` pairwise disjoint sets `P i` of size `#κ`.
    have hinfκ : ℵ₀ ≤ #κ := Cardinal.aleph0_le_mk κ
    have hprod : #(κ × κ) = #κ := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mul_eq_self hinfκ]
    obtain ⟨e⟩ := Cardinal.eq.mp hprod.symm
    let P : κ → Set κ := fun i => e.symm '' ({i} ×ˢ univ)
    have hPcard : ∀ i : κ, #(P i) = #κ := by
      intro i
      have hinj : Function.Injective (fun j : κ => e.symm (i, j)) :=
        fun j₁ j₂ h => (Prod.mk.inj (e.symm.injective h)).2
      have hEq : P i = range (fun j : κ => e.symm (i, j)) := by
        ext x
        simp only [P, mem_image, mem_prod, mem_singleton_iff, mem_univ, and_true, mem_range]
        constructor
        · rintro ⟨⟨_, j⟩, rfl, rfl⟩; exact ⟨j, rfl⟩
        · rintro ⟨j, rfl⟩; exact ⟨(i, j), rfl, rfl⟩
      rw [hEq, Cardinal.mk_range_eq _ hinj]
    have hPdisj : ∀ i j : κ, i ≠ j → Disjoint (P i) (P j) := by
      intro i j hij
      rw [disjoint_left]
      rintro _ ⟨⟨_, a⟩, ⟨rfl, _⟩, rfl⟩ ⟨⟨_, b⟩, ⟨rfl, _⟩, h⟩
      exact hij (Prod.mk.inj (e.symm.injective h)).1.symm
    let g : Set κ → {C : Set (UniformU κ) // IsClopen C} := fun S =>
      ⟨clopenOf (⋃ i ∈ S, P i), hclopenOf _⟩
    have hg_inj : Function.Injective g := by
      intro S₁ S₂ hEq
      by_contra hne
      have hdiff : (∃ i, i ∈ S₁ ∧ i ∉ S₂) ∨ (∃ i, i ∈ S₂ ∧ i ∉ S₁) := by
        by_contra h
        push Not at h
        exact hne (Set.ext fun i => ⟨h.1 i, h.2 i⟩)
      suffices hsep : ∀ T₁ T₂ : Set κ, (∃ i, i ∈ T₁ ∧ i ∉ T₂) →
          clopenOf (⋃ i ∈ T₁, P i) ≠ clopenOf (⋃ i ∈ T₂, P i) by
        rcases hdiff with h1 | h2
        · exact hsep S₁ S₂ h1 (congrArg Subtype.val hEq)
        · exact hsep S₂ S₁ h2 (congrArg Subtype.val hEq.symm)
      rintro T₁ T₂ ⟨i, hi1, hi2⟩ hclEq
      -- Build the proper filter `{B | #(P i \ B) < #κ}` and extend it to a uniform ultrafilter.
      let ℱ : Filter κ :=
        { sets := {B : Set κ | #(P i \ B : Set κ) < #κ}
          univ_sets := by
            simp only [mem_ofPred_eq, sdiff_univ, Cardinal.mk_eq_zero]
            exact Cardinal.aleph0_pos.trans_le hinfκ
          sets_of_superset := fun hB hBC =>
            lt_of_le_of_lt (Cardinal.mk_le_mk_of_subset (sdiff_subset_sdiff_right hBC)) hB
          inter_sets := fun {B C} hB hC => by
            have hsub : P i \ (B ∩ C) ⊆ (P i \ B) ∪ (P i \ C) := by
              intro x hx
              simp only [Set.mem_sdiff, mem_inter_iff, mem_union] at hx ⊢
              tauto
            calc #(P i \ (B ∩ C) : Set κ)
                ≤ #((P i \ B) ∪ (P i \ C) : Set κ) := Cardinal.mk_le_mk_of_subset hsub
              _ ≤ #(P i \ B : Set κ) + #(P i \ C : Set κ) := Cardinal.mk_union_le _ _
              _ < #κ := Cardinal.add_lt_of_lt hinfκ hB hC }
      have hneBot : NeBot ℱ := by
        rw [Filter.neBot_iff]
        intro hbot
        have hempty : (∅ : Set κ) ∈ ℱ := by rw [hbot]; trivial
        change #(P i \ ∅ : Set κ) < #κ at hempty
        rw [sdiff_empty, hPcard i] at hempty
        exact lt_irrefl _ hempty
      let U : Ultrafilter κ := Ultrafilter.of ℱ
      have hUle : (U : Filter κ) ≤ ℱ := Ultrafilter.of_le ℱ
      have hUunif : ∀ B : Set κ, B ∈ U → #B = #κ := by
        intro B hBU
        refine le_antisymm (Cardinal.mk_set_le B) ?_
        by_contra hlt
        have hBc : Bᶜ ∈ ℱ := by
          change #(P i \ Bᶜ : Set κ) < #κ
          have hsub : P i \ Bᶜ ⊆ B := fun x hx => not_not.mp hx.2
          exact lt_of_le_of_lt (Cardinal.mk_le_mk_of_subset hsub) (not_le.mp hlt)
        have hBcU : Bᶜ ∈ U := hUle hBc
        exact U.empty_notMem (by simpa using U.inter_mem hBU hBcU)
      let u : UniformU κ := ⟨U, hUunif⟩
      have hu1 : u ∈ clopenOf (⋃ j ∈ T₁, P j) := by
        refine hUle ?_
        change #(P i \ ⋃ j ∈ T₁, P j : Set κ) < #κ
        have hemp : P i \ ⋃ j ∈ T₁, P j = ∅ := by
          ext x
          simp only [Set.mem_sdiff, mem_empty_iff_false, iff_false, not_and, not_not]
          exact fun hx => subset_biUnion_of_mem hi1 hx
        rw [hemp, Cardinal.mk_eq_zero]
        exact Cardinal.aleph0_pos.trans_le hinfκ
      have hu2 : u ∉ clopenOf (⋃ j ∈ T₂, P j) := by
        intro hmem
        have hcompl : (⋃ j ∈ T₂, P j)ᶜ ∈ ℱ := by
          change #(P i \ (⋃ j ∈ T₂, P j)ᶜ : Set κ) < #κ
          have hemp : P i \ (⋃ j ∈ T₂, P j)ᶜ = ∅ := by
            ext x
            simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_iUnion₂, mem_empty_iff_false,
              iff_false, not_and, not_exists]
            intro hxi j hj hxPj
            exact disjoint_left.mp (hPdisj i j (fun h => hi2 (h ▸ hj))) hxi hxPj
          rw [hemp, Cardinal.mk_eq_zero]
          exact Cardinal.aleph0_pos.trans_le hinfκ
        have hint := U.inter_mem hmem (hUle hcompl)
        rw [inter_compl_self] at hint
        exact U.empty_notMem hint
      exact hu2 (hclEq ▸ hu1)
    calc (2 : Cardinal.{0}) ^ #κ
        = #(Set κ) := Cardinal.mk_set.symm
      _ ≤ #{C : Set (UniformU κ) | IsClopen C} := Cardinal.mk_le_of_injective hg_inj

/-- Homeomorphic spaces have the same number of clopen subsets. -/
private theorem card_clopen_congr {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) :
    #{C : Set X | IsClopen C} = #{D : Set Y | IsClopen D} := by
  refine Cardinal.eq.mpr ⟨{
    toFun := fun C => ⟨e.symm ⁻¹' C.val,
      ⟨C.property.1.preimage e.symm.continuous, C.property.2.preimage e.symm.continuous⟩⟩
    invFun := fun D => ⟨e ⁻¹' D.val,
      ⟨D.property.1.preimage e.continuous, D.property.2.preimage e.continuous⟩⟩
    left_inv := fun C => Subtype.ext (by ext x; simp)
    right_inv := fun D => Subtype.ext (by ext y; simp) }⟩

/-- The Stone–Čech remainder `ℕ*` is homeomorphic to `U(ℕ)`. -/
private def betaNatRemainderHomeoUniformNat : BetaNatRemainder ≃ₜ UniformU ℕ :=
  Homeomorph.setCongr
    (s := {U : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter U})
    (t := {U : Ultrafilter ℕ | ∀ A : Set ℕ, A ∈ U → #A = #ℕ}) <| by
    ext U
    change SetTheory.IsFreeUltrafilter U ↔ ∀ A : Set ℕ, A ∈ U → #A = #ℕ
    constructor
    · intro hfree A hAU
      refine le_antisymm (Cardinal.mk_set_le A) ?_
      rw [Cardinal.mk_nat, Cardinal.aleph0_le_mk_iff]
      by_contra hfin
      rw [not_infinite_iff_finite] at hfin
      have hAfin : A.Finite := Set.finite_coe_iff.mp hfin
      have hAc : Aᶜ ∈ U := hfree (by simpa only [mem_cofinite, compl_compl] using hAfin)
      have hint := U.inter_mem hAU hAc
      rw [inter_compl_self] at hint
      exact U.empty_notMem hint
    · intro hunif S hScof
      have hScfin : Sᶜ.Finite := hScof
      by_contra hSnot
      have hScU : Sᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.mpr hSnot
      have hcard := hunif Sᶜ hScU
      rw [Cardinal.mk_nat] at hcard
      exact (Cardinal.lt_aleph0_iff_finite.mpr hScfin.to_subtype).ne hcard

/-- Under CH (`𝔠 = ℵ₁`), `ℕ*` is not homeomorphic to `U(κ)` for any uncountable `κ`
(`TBE-OP-0070`). -/
theorem not_uniformKatowiceProblem_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ UniformKatowiceProblem := by
  rintro ⟨κ, hκunc, ⟨e⟩⟩
  have hκinf : Infinite κ := not_finite_iff_infinite.mp fun hfin => hκunc inferInstance
  have hcl : (2 : Cardinal.{0}) ^ ℵ₀ = (2 : Cardinal.{0}) ^ #κ := by
    have h1 := card_clopen_congr (betaNatRemainderHomeoUniformNat.symm.trans e)
    rw [card_clopen_uniformU ℕ, card_clopen_uniformU κ, Cardinal.mk_nat] at h1
    exact h1
  have hκge : ℵ₁ ≤ #κ := by
    by_contra hlt
    exact hκunc (Cardinal.mk_le_aleph0_iff.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt)))
  have hpow : (2 : Cardinal.{0}) ^ ℵ₁ ≤ (2 : Cardinal.{0}) ^ #κ :=
    Cardinal.power_le_power_left two_ne_zero hκge
  rw [← hcl, Cardinal.two_power_aleph0, hCH] at hpow
  exact (Cardinal.cantor ℵ₁).not_ge hpow

/-- Under GCH, distinct infinite cardinals have non-homeomorphic uniform ultrafilter spaces
(`TBE-OP-0103`). -/
theorem not_distinctUniformUltrafilterSpacesHomeomorphic_of_gch (hGCH : Cardinals.GCH.{0}) :
    ¬ DistinctUniformUltrafilterSpacesHomeomorphic := by
  rintro ⟨κ, μ, hκinf, hμinf, hne, ⟨e⟩⟩
  have hcl : (2 : Cardinal.{0}) ^ #κ = (2 : Cardinal.{0}) ^ #μ := by
    have h := card_clopen_congr e
    rw [card_clopen_uniformU κ, card_clopen_uniformU μ] at h
    exact h
  suffices hlt_contra : ∀ (α β : Type), Infinite α → Infinite β → #α < #β →
      (2 : Cardinal.{0}) ^ #α ≠ (2 : Cardinal.{0}) ^ #β by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact hlt_contra κ μ hκinf hμinf hlt hcl
    · exact hlt_contra μ κ hμinf hκinf hgt hcl.symm
  intro α β hα _ hlt heq
  have hle : Order.succ #α ≤ #β := Order.succ_le_of_lt hlt
  have hlt2 : (2 : Cardinal.{0}) ^ #α < (2 : Cardinal.{0}) ^ #β := by
    rw [hGCH #α (Cardinal.aleph0_le_mk α)]
    exact lt_of_le_of_lt hle (Cardinal.cantor #β)
  exact hlt2.ne heq

/-! ### 2. `MA(ℵ₁)` implies Knaster's property `(K)` for every ccc poset (TBE-OP-0355) -/

/-- Kunen's theorem: under `MA(ℵ₁)`, every ccc forcing poset satisfies Knaster's property `K₂`. -/
theorem hasPropertyK_of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    (P : Type) [Preorder P] (hccc : SetTheory.CCC P) : HasPropertyK P := by
  classical
  intro X hXunc
  -- Extract an injective `ω₁`-sequence `x : OmegaOne → P` inside `X`.
  have hXge : ℵ₁ ≤ #X := by
    by_contra hlt
    exact hXunc (Cardinal.le_aleph0_iff_set_countable.mp
      (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt)))
  have hω1card : #TopologyByExample.OmegaOne = ℵ₁ := TopologyByExample.OrdinalCardinalities.omegaOne
  obtain ⟨e⟩ : Nonempty (TopologyByExample.OmegaOne ↪ X) :=
    (Cardinal.le_def _ _).mp (hω1card ▸ hXge)
  let x : TopologyByExample.OmegaOne → P := fun α => (e α).val
  have hxmem : ∀ α, x α ∈ X := fun α => (e α).property
  have hxinj : Function.Injective x := fun α β h => e.injective (Subtype.ext h)
  -- Step 1: Find `p₀ : P` above which every condition is compatible with cofinally many `x β`.
  have hex_good : ∃ p₀ : P, ∀ q : P, p₀ ≤ q → ∀ α : TopologyByExample.OmegaOne,
      ∃ β : TopologyByExample.OmegaOne, α ≤ β ∧ SetTheory.Compatible q (x β) := by
    by_contra hbad
    push Not at hbad
    let W : Set P := {q : P | ∃ α : TopologyByExample.OmegaOne,
      ∀ β : TopologyByExample.OmegaOne, α ≤ β → ¬ SetTheory.Compatible q (x β)}
    have hW_cof : ∀ p : P, ∃ q ∈ W, p ≤ q := fun p => by
      obtain ⟨q, hpq, α, hα⟩ := hbad p
      exact ⟨q, ⟨α, hα⟩, hpq⟩
    -- Take a maximal forcing antichain `A ⊆ W` by Zorn's lemma.
    let AntiW : Set (Set P) := {A | A ⊆ W ∧ SetTheory.IsForcingAntichain A}
    obtain ⟨A, ⟨hAW, hAanti⟩, hAmax⟩ := zorn_subset AntiW fun c hc hchain => by
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
      · exact sUnion_subset fun s hs => (hc hs).1
      · rintro p ⟨s, hsc, hps⟩ q ⟨t, htc, hqt⟩ hpq
        rcases hchain.total hsc htc with hst | hts
        · exact (hc htc).2 p (hst hps) q hqt hpq
        · exact (hc hsc).2 p hps q (hts hqt) hpq
    have hAcount : A.Countable := hccc A hAanti
    have hα_of : ∀ q : A, ∃ α : TopologyByExample.OmegaOne,
        ∀ β : TopologyByExample.OmegaOne, α ≤ β → ¬ SetTheory.Compatible q.val (x β) :=
      fun q => hAW q.property
    choose αOf hαOf using hα_of
    -- Find `α* : OmegaOne` strictly above all `αOf q` for `q ∈ A` (using countability of `A`).
    have hbdd : ∃ αstar : TopologyByExample.OmegaOne, ∀ q : A, αOf q ≤ αstar := by
      let S : Set TopologyByExample.OmegaOne := ⋃ q : A, Iic (αOf q)
      have hScount : S.Countable := by
        have : Countable A := hAcount.to_subtype
        exact countable_iUnion fun q => OmegaOne.countable_Iic (αOf q)
      have hS_ne_univ : S ≠ univ := by
        intro huniv
        have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
          rw [← Cardinal.mk_univ, ← huniv]
          exact Cardinal.le_aleph0_iff_set_countable.mpr hScount
        rw [hω1card] at hle
        exact Cardinal.aleph0_lt_aleph_one.not_ge hle
      obtain ⟨αstar, hαnot⟩ : ∃ αstar : TopologyByExample.OmegaOne, αstar ∉ S := by
        by_contra h
        push Not at h
        exact hS_ne_univ (eq_univ_iff_forall.mpr h)
      refine ⟨αstar, fun q => ?_⟩
      by_contra hnot
      exact hαnot (mem_iUnion.mpr ⟨q, le_of_lt (not_le.mp hnot)⟩)
    obtain ⟨αstar, hαstar⟩ := hbdd
    obtain ⟨w, hwW, hxw⟩ := hW_cof (x αstar)
    -- By maximality of `A`, `w` must be compatible with some `q ∈ A`.
    have hcompat : ∃ q ∈ A, SetTheory.Compatible w q := by
      by_contra hno
      push Not at hno
      have hwin : insert w A ∈ AntiW := by
        refine ⟨insert_subset hwW hAW, ?_⟩
        intro a ha b hb hab
        rcases mem_insert_iff.mp ha with rfl | haA <;>
          rcases mem_insert_iff.mp hb with rfl | hbA
        · exact (hab rfl).elim
        · exact hno b hbA
        · rintro ⟨r, hbr, hwr⟩; exact hno a haA ⟨r, hwr, hbr⟩
        · exact hAanti a haA b hbA hab
      have heq : insert w A = A := le_antisymm (hAmax hwin (subset_insert w A)) (subset_insert w A)
      have hwA : w ∈ A := heq ▸ mem_insert w A
      exact hno w hwA ⟨w, le_rfl, le_rfl⟩
    obtain ⟨q, hqA, r, hwr, hqr⟩ := hcompat
    exact hαOf ⟨q, hqA⟩ αstar (hαstar ⟨q, hqA⟩) ⟨r, hqr, hxw.trans hwr⟩
  obtain ⟨p₀, hp₀⟩ := hex_good
  -- Step 2: Apply `MA(ℵ₁)` to the subposet `P' := {p : P // p₀ ≤ p}` with dense sets
  -- `D α := {p : P' | ∃ β ≥ α, x β ≤ p.val}`.
  let P' : Type := {p : P // p₀ ≤ p}
  have hP'ne : Nonempty P' := ⟨⟨p₀, le_rfl⟩⟩
  have hP'ccc : SetTheory.CCC P' := by
    intro A hA
    have himg : SetTheory.IsForcingAntichain (Subtype.val '' A) := by
      rintro _ ⟨a, haA, rfl⟩ _ ⟨b, hbA, rfl⟩ hab ⟨r, har, hbr⟩
      exact hA a haA b hbA (fun h => hab (congrArg Subtype.val h))
        ⟨⟨r, a.property.trans har⟩, har, hbr⟩
    exact ((hccc _ himg).preimage Subtype.val_injective).mono (subset_preimage_image _ _)
  let Dset : TopologyByExample.OmegaOne → Set P' :=
    fun α => {p : P' | ∃ β : TopologyByExample.OmegaOne, α ≤ β ∧ x β ≤ p.val}
  let 𝒟 : Set (Set P') := range Dset
  have h𝒟dense : ∀ d ∈ 𝒟, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨α, rfl⟩
    refine ⟨?_, ?_⟩
    · rintro p q hpq ⟨β, hαβ, hxβ⟩
      exact ⟨β, hαβ, hxβ.trans hpq⟩
    · intro p
      obtain ⟨β, hαβ, r, hpr, hxr⟩ := hp₀ p.val p.property α
      exact ⟨⟨r, p.property.trans hpr⟩, ⟨β, hαβ, hxr⟩, hpr⟩
  have h𝒟card : #𝒟 ≤ ℵ₁ := by
    calc #𝒟 ≤ #TopologyByExample.OmegaOne := Cardinal.mk_range_le
      _ = ℵ₁ := hω1card
  obtain ⟨G, hGfilt, hGmeet⟩ := hMA P' hP'ccc 𝒟 h𝒟dense h𝒟card
  let B : Set P := {y : P | ∃ β : TopologyByExample.OmegaOne, y = x β ∧ ∃ p ∈ G, x β ≤ p.val}
  refine ⟨B, ?_, ?_, ?_⟩
  · rintro _ ⟨β, rfl, _⟩; exact hxmem β
  · -- `B` is uncountable because `{β | x β ∈ B}` is cofinal in `OmegaOne`.
    intro hBcount
    let idx : Set TopologyByExample.OmegaOne := {β | x β ∈ B}
    have hidx_count : idx.Countable := hBcount.preimage hxinj
    have hScount : (⋃ β : idx, Iic β.val).Countable := by
      have : Countable idx := hidx_count.to_subtype
      exact countable_iUnion fun β => OmegaOne.countable_Iic β.val
    have huniv : (⋃ β : idx, Iic β.val) = univ := by
      apply eq_univ_iff_forall.mpr
      intro α
      obtain ⟨p, hpG, β, hαβ, hxp⟩ := hGmeet (Dset α) ⟨α, rfl⟩
      exact mem_iUnion.mpr ⟨⟨β, ⟨β, rfl, p, hpG, hxp⟩⟩, hαβ⟩
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ, ← huniv]
      exact Cardinal.le_aleph0_iff_set_countable.mpr hScount
    rw [hω1card] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  · -- Any two elements of `B` have a common upper bound via directedness of `G`.
    rintro _ ⟨β₁, rfl, p₁, hp₁G, hx₁p₁⟩ _ ⟨β₂, rfl, p₂, hp₂G, hx₂p₂⟩
    obtain ⟨q, _, hp₁q, hp₂q⟩ := hGfilt.2.1 p₁ hp₁G p₂ hp₂G
    exact ⟨q.val, hx₁p₁.trans hp₁q, hx₂p₂.trans hp₂q⟩

/-- Under `MA(ℵ₁)`, productive ccc vacuously implies Knaster's property `(K)` (`TBE-OP-0355`). -/
theorem productiveCCCImpliesPropertyK_of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    ProductiveCCCImpliesPropertyK :=
  fun _ P _ hccc => hasPropertyK_of_maAlephOne hMA P hccc

/-! ### 3. Suslin tree refutes property `(K)` for ccc posets (TBE-OP-0524) -/

/-- Under `ExistsBinarySouslinTree`, a normal binary `ω₁`-Suslin tree under prefix extension is a
ccc poset that fails Knaster's property `K₂`. -/
theorem exists_ccc_not_hasPropertyK_of_binarySouslinTree
    (h : SuslinLine.ExistsBinarySouslinTree) :
    ∃ (P : Type) (_ : Preorder P), SetTheory.CCC P ∧ ¬ HasPropertyK P := by
  classical
  obtain ⟨T⟩ := h
  let po : PartialOrder T.Node :=
    { le := T.Prefix
      lt := fun a b => T.Prefix a b ∧ ¬ T.Prefix b a
      le_refl := T.prefix_refl
      le_trans := fun _ _ _ => T.prefix_trans
      lt_iff_le_not_ge := fun _ _ => Iff.rfl
      le_antisymm := fun s t hst hts => by
        apply Subtype.ext
        funext a
        have hheq : T.height s = T.height t := le_antisymm hst.1 hts.1
        by_cases ha : a < T.height s
        · exact hst.2 a ha
        · rw [T.zero s a (not_lt.mp ha), T.zero t a (hheq ▸ not_lt.mp ha)] }
  have hcomp_iff : ∀ s t : T.Node,
      @SetTheory.Compatible T.Node po.toPreorder s t ↔ T.Prefix s t ∨ T.Prefix t s := by
    intro s t
    constructor
    · rintro ⟨r, hsr, htr⟩
      rcases le_total (T.height s) (T.height t) with hle | hle
      · left
        refine ⟨hle, fun a ha => (hsr.2 a ha).trans (htr.2 a (ha.trans_le hle)).symm⟩
      · right
        refine ⟨hle, fun a ha => (htr.2 a ha).trans (hsr.2 a (ha.trans_le hle)).symm⟩
    · rintro (hst | hts)
      · exact ⟨t, hst, T.prefix_refl t⟩
      · exact ⟨s, T.prefix_refl s, hts⟩
  refine ⟨T.Node, po.toPreorder, ?_, ?_⟩
  · -- Every forcing antichain is a tree antichain, hence countable.
    intro A hA
    refine T.antichains A fun s hs t ht hst hpre => ?_
    exact hA s hs t ht hst ((hcomp_iff s t).mpr (Or.inl hpre))
  · -- `T.Node` is uncountable, yet every pairwise compatible subset is a countable chain.
    intro hK
    have huniv_unc : ¬ (univ : Set T.Node).Countable := by
      intro hc
      obtain ⟨t₀⟩ := (inferInstance : Nonempty T.Node)
      have hsurj : Function.Surjective T.height := by
        intro α
        rcases le_total (T.height t₀) α with hle | hle
        · obtain ⟨x, hx, _⟩ := T.normal t₀ α hle; exact ⟨x, hx⟩
        · obtain ⟨x, hx, _⟩ := T.initial t₀ α hle; exact ⟨x, hx⟩
      have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
        calc #TopologyByExample.OmegaOne ≤ #T.Node := Cardinal.mk_le_of_surjective hsurj
          _ ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)
      rw [TopologyByExample.OrdinalCardinalities.omegaOne] at hle
      exact Cardinal.aleph0_lt_aleph_one.not_ge hle
    obtain ⟨C, -, hCunc, hCcomp⟩ := hK univ huniv_unc
    have hCchain : ∀ s ∈ C, ∀ t ∈ C, T.Prefix s t ∨ T.Prefix t s :=
      fun s hs t ht => (hcomp_iff s t).mp (hCcomp s hs t ht)
    -- Every `x ∈ C` has a strict successor `y ∈ C` above it.
    have hsucc : ∀ x ∈ C, ∃ y ∈ C, T.Prefix x y ∧ T.height x < T.height y := by
      intro x hx
      by_contra hno
      push Not at hno
      have hsub : C ⊆ {z : T.Node | T.height z ≤ T.height x} := by
        intro z hz
        rcases hCchain x hx z hz with hxz | hzx
        · exact hno z hz hxz
        · exact hzx.1
      have hinj : Function.Injective (fun z : C => T.height z.val) := by
        intro a b heq
        have heq' : T.height a.val = T.height b.val := heq
        rcases hCchain a.val a.property b.val b.property with hab | hba
        · exact Subtype.ext (po.le_antisymm a.val b.val hab
            ⟨heq'.ge, fun i hi => (hab.2 i (heq' ▸ hi)).symm⟩)
        · exact Subtype.ext (po.le_antisymm b.val a.val hba
            ⟨heq'.le, fun i hi => (hba.2 i (heq' ▸ hi)).symm⟩).symm
      have : Countable C := countable_univ_iff.mp
        (((OmegaOne.countable_Iic (T.height x)).preimage hinj).mono fun z _ => hsub z.property)
      exact hCunc (countable_coe_iff.mp inferInstance)
    -- Choose the off-chain child of each `x ∈ C`; these form an uncountable antichain.
    have hoff : ∀ x ∈ C, ∃ c : T.Node, T.height c = Order.succ (T.height x) ∧
        T.Prefix x c ∧ ∀ y ∈ C, ¬ T.Prefix c y := by
      intro x hx
      obtain ⟨y, hyC, hxy, hlt⟩ := hsucc x hx
      rcases T.binary y (T.height x) hlt with hneg | hpos
      · refine ⟨T.right x, T.height_right x, T.prefix_right x, fun z hzC hrz => ?_⟩
        have hzval : z.val (T.height x) = 1 := by
          have hh : T.height x < T.height (T.right x) := by
            rw [T.height_right]; exact Order.lt_succ _
          rw [← hrz.2 _ hh, T.right_value]
        rcases hCchain y hyC z hzC with hyz | hzy
        · have := hyz.2 (T.height x) hlt
          rw [hneg, hzval] at this; norm_num at this
        · have hxltz : T.height x < T.height z := by
            have hh : T.height x < T.height (T.right x) := by
              rw [T.height_right]; exact Order.lt_succ _
            exact hh.trans_le hrz.1
          have := hzy.2 (T.height x) hxltz
          rw [hzval, hneg] at this; norm_num at this
      · refine ⟨T.left x, T.height_left x, T.prefix_left x, fun z hzC hlz => ?_⟩
        have hzval : z.val (T.height x) = -1 := by
          have hh : T.height x < T.height (T.left x) := by
            rw [T.height_left]; exact Order.lt_succ _
          rw [← hlz.2 _ hh, T.left_value]
        rcases hCchain y hyC z hzC with hyz | hzy
        · have := hyz.2 (T.height x) hlt
          rw [hpos, hzval] at this; norm_num at this
        · have hxltz : T.height x < T.height z := by
            have hh : T.height x < T.height (T.left x) := by
              rw [T.height_left]; exact Order.lt_succ _
            exact hh.trans_le hlz.1
          have := hzy.2 (T.height x) hxltz
          rw [hzval, hpos] at this; norm_num at this
    choose off hoff_ht hoff_pre hoff_miss using hoff
    let A : Set T.Node := range fun x : C => off x.val x.property
    have hAanti : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ T.Prefix s t := by
      rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne hpre
      rcases hCchain x.val x.property y.val y.property with hxy | hyx
      · have hlt : T.height x.val < T.height y.val := by
          rcases eq_or_lt_of_le hxy.1 with heq | hlt
          · exfalso
            have hxyeq : x = y := Subtype.ext (po.le_antisymm x.val y.val hxy
              ⟨heq.ge, fun a ha => (hxy.2 a (heq ▸ ha)).symm⟩)
            exact hne (by subst hxyeq; rfl)
          · exact hlt
        have hle : T.height (off x.val x.property) ≤ T.height y.val := by
          rw [hoff_ht x.val x.property]; exact Order.succ_le_of_lt hlt
        refine hoff_miss x.val x.property y.val y.property ⟨hle, fun a ha => ?_⟩
        exact (hpre.2 a ha).trans ((hoff_pre y.val y.property).2 a (ha.trans_le hle)).symm
      · have hle : T.height (off y.val y.property) ≤ T.height (off x.val x.property) := by
          rw [hoff_ht y.val y.property, hoff_ht x.val x.property]
          exact Order.succ_le_succ hyx.1
        exact hne (po.le_antisymm (off x.val x.property) (off y.val y.property) hpre
          ⟨hle, fun a ha => (hpre.2 a (ha.trans_le hle)).symm⟩)
    have hoff_inj : Function.Injective (fun x : C => off x.val x.property) := by
      intro x y heq
      have hheq : T.height x.val = T.height y.val := by
        have h1 := congrArg T.height heq
        rw [hoff_ht x.val x.property, hoff_ht y.val y.property] at h1
        exact Order.succ_injective h1
      rcases hCchain x.val x.property y.val y.property with hxy | hyx
      · exact Subtype.ext (po.le_antisymm x.val y.val hxy
          ⟨hheq.ge, fun a ha => (hxy.2 a (hheq ▸ ha)).symm⟩)
      · exact Subtype.ext (po.le_antisymm y.val x.val hyx
          ⟨hheq.le, fun a ha => (hyx.2 a (hheq ▸ ha)).symm⟩).symm
    have : Countable C := countable_univ_iff.mp
      (((T.antichains A hAanti).preimage hoff_inj).mono
        (show univ ⊆ (fun x : C => off x.val x.property) ⁻¹' A from fun x _ => ⟨x, rfl⟩))
    exact hCunc (countable_coe_iff.mp inferInstance)

/-- Under `ExistsBinarySouslinTree`, statement `(K)` fails, so
`PropertyKImpliesTwoPowAlephZeroEqTwoPowAlephOne` holds vacuously (`TBE-OP-0524`). -/
theorem propertyKImpliesTwoPowAlephZeroEqTwoPowAlephOne_of_binarySouslinTree
    (h : SuslinLine.ExistsBinarySouslinTree) :
    PropertyKImpliesTwoPowAlephZeroEqTwoPowAlephOne := by
  intro hK
  obtain ⟨P, _, hccc, hnotK⟩ := exists_ccc_not_hasPropertyK_of_binarySouslinTree h
  exact (hnotK (hK P hccc)).elim

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave4Katowice

end
end _Consolidated_003
