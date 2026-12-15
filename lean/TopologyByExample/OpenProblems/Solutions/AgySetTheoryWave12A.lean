/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Spaces.OmegaOne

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
      ext w; simp [or_comm]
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
            _ = ℵ₀ := by simp).trans h2μ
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
      have heqi : (φ i).val = (prev β hβ).val := by simp [φ, hi]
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
            _ = ℵ₀ := by simp).trans h2μ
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
        have heqi : (φ i).val = (prev β hβ).val := by simp [φ, hi]
        exact heqi ▸ hxspec.1 i
      · obtain ⟨i, hi⟩ := hσ ⟨β, hβ⟩
        obtain ⟨j, hj⟩ := hσ ⟨γ, hγ⟩
        have heqi : (φ i).val = (prev β hβ).val := by simp [φ, hi]
        have heqj : (φ j).val = (prev γ hγ).val := by simp [φ, hj]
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
          _ = ℵ₀ := by simp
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
        ext w; simp [or_comm]
      rw [heq]
      exact Cardinal.mk_insert_le.trans ((add_le_add hle2 le_rfl).trans (by simp))
    have hHle : #H ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ]
      refine (Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_iUnion_le_sum_mk.trans ?_)
      refine (Cardinal.sum_le_sum _ (fun _ => ℵ₀) hseg).trans ?_
      simp only [Cardinal.sum_const, Cardinal.lift_id]
      exact (mul_le_mul' hS le_rfl).trans (by simp)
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
        have heq : Uprevᶜ = ⋂ j : Fin k, ((prev j.val j.isLt).2)ᶜ := by ext n; simp [Uprev]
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
      exact ⟨x, fun U hUo hxU => by simpa using hx U hUo hxU⟩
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
      by rw [hinter_eq, hKeq, hZ₀eq]; ext y; simp; tauto⟩,
    ⟨⟨x₁, hx₁K, hx₁Z₁⟩, hKc.inter hZ₁c, Set.inter_subset_left.trans hKP, interSeq W W₁,
      fun n => by dsimp only [interSeq]; split_ifs <;> [exact hWo _; exact hW₁o _],
      by rw [hinter_eq, hKeq, hZ₁eq]; ext y; simp; tauto⟩,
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
            simpa [hi] using h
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
        simpa [emb] using Set.ext_iff.mp h A
      refine (Cardinal.mk_le_of_injective hinj).trans ?_
      rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    rwa [hch] at hcard
  have hge : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ≤ sInf S := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨X, _, _, _, _, hno, rfl⟩
    exact two_pow_aleph_one_le_mk_of_compact_t2_no_conv_seq hno
  exact le_antisymm hle hge

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12A
