/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# Wave 10B: P-points in Model 7a and CH Cardinal / Coarse / Selection Resolutions

This module resolves seven open set-theoretic topology problems:

1. `TBE-OP-0345` (`BoundingGtAlephOneImpliesExistsPPoint`, `consistent` under Model 7a
   `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂`): in Model 7a, `MA(σ-centred)` yields `𝔭 = 𝔟 = 𝔠 = ℵ₂ > ℵ₁`
   (making the antecedent genuinely non-vacuous) and implies `ExistsPPointUltrafilter`.
2. `TBE-OP-3396` (`BanakhProtasovCovMeagreLtDownUpCell`, refuted under CH): under CH,
   `downUpCellCard ≤ 𝔠 = ℵ₁ = covMeagre`.
3. `TBE-OP-3403` (`BanakhProtasovUpDownCellLtNonMeagre`, refuted under CH): an inductive
   construction of pairwise disjoint 2-element classes avoiding countably many finitary entourages
   yields `ℵ₁ ≤ upDownCellCard`, while `nonMeagre ≤ 𝔠 = ℵ₁` under CH.
4. `TBE-OP-2223` (`GomesDaSilvaPsiSpaceCardBelowDominatingHasPropertyA`, under CH): under CH,
   `#A < 𝔡 = ℵ₁` forces `A` to be countable; an injective enumeration of `A` builds a closed
   discrete subset of `ℕ ⊆ D` witnessing Matveev's property `(a)` in `Ψ(A)`.
5. `TBE-OP-3649` (`FiniteEvasionNumberEqualsNonMeagre`, under CH): diagonalization against a
   single finite predictor gives `eFin ≤ 𝔠 = ℵ₁`, while a diagonal finite predictor captures any
   countable family, giving `ℵ₁ ≤ eFin = nonMeagre`.
6. `TBE-OP-2174` (`MengerSubgroupOfIntPowNatOfCardD`, under CH): the additive subgroup
   `G = {x : ℕ → ℤ | ∃ C, ∀ n, |x n| ≤ C}` is `σ`-compact (hence Menger) of cardinality `𝔠 = 𝔡`.
7. `TBE-OP-1240` (`HindmanNumberEqualsMinBoundingSplitting`, under CH): Ellis's Lemma in
   `(βℕ \ ℕ, +)` produces a free idempotent ultrafilter `p + p = p`, yielding Hindman's finite-sums
   theorem simultaneously for any countable family of 2-colorings (`ℵ₁ ≤ 𝔥𝔦𝔫𝔡 ≤ 𝔠 = min(𝔟, 𝔰)`).
8. `TBE-OP-2526` (`HindmanNumberStrictlyGtPseudoIntersectionConsistent`, refuted under CH):
   under CH, `𝔥𝔦𝔫𝔡 ≤ 𝔠 = ℵ₁ = 𝔭`, refuting `𝔭 < 𝔥𝔦𝔫𝔡`.

## Attribution

Antigravity (Google's Gemini 4 Neon) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.SelectionPrinciples
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave10B

/-! ### Shared meagre helpers on `ℝ` -/

private theorem isNowhereDense_singleton_real (x : ℝ) : IsNowhereDense ({x} : Set ℝ) := by
  rw [IsNowhereDense, isClosed_singleton.closure_eq]
  ext y
  simp only [mem_empty_iff_false, iff_false]
  intro hy
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior y hy
  have hyx : y = x := Set.mem_singleton_iff.mp (interior_subset hy)
  have hmem : y + ε / 2 ∈ Metric.ball y ε := by
    rw [Metric.mem_ball, Real.dist_eq]
    simp [abs_of_pos (half_pos hε), hε]
  have hEq : y + ε / 2 = x := Set.mem_singleton_iff.mp (interior_subset (hball hmem))
  linarith

private theorem isMeagre_sUnion_countable {ℱ : Set (Set ℝ)} (hℱc : ℱ.Countable)
    (hℱm : ∀ M ∈ ℱ, IsMeagre M) : IsMeagre (⋃₀ ℱ) := by
  rw [Set.sUnion_eq_iUnion]
  have : Countable ℱ := hℱc.to_subtype
  exact isMeagre_iUnion fun M => hℱm M.val M.property

private theorem isMeagre_of_countable_real {A : Set ℝ} (hAc : A.Countable) : IsMeagre A := by
  have heq : A = ⋃ x : A, ({x.val} : Set ℝ) := by
    ext y; simp
  rw [heq]
  have : Countable A := hAc.to_subtype
  exact isMeagre_iUnion fun x => (isNowhereDense_singleton_real x.val).isMeagre

private theorem not_isMeagre_univ_real : ¬ IsMeagre (Set.univ : Set ℝ) :=
  not_isMeagre_of_isOpen isOpen_univ Set.univ_nonempty

private theorem covMeagre_eq_aleph_one_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    covMeagre = ℵ₁ := by
  have hw : #ℝ ∈ {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ} :=
    ⟨Set.range (fun x : ℝ => ({x} : Set ℝ)),
      by rintro _ ⟨x, rfl⟩; exact (isNowhereDense_singleton_real x).isMeagre,
      by ext x; simp, Cardinal.mk_range_eq _ Set.singleton_injective⟩
  have hle : covMeagre ≤ ℵ₁ := (csInf_le' hw).trans (by rw [Cardinal.mk_real, hch])
  have hge : ℵ₁ ≤ covMeagre := by
    refine le_csInf ⟨#ℝ, hw⟩ ?_
    rintro κ ⟨ℱ, hℱm, hℱcov, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hmeag := isMeagre_sUnion_countable (Cardinal.le_aleph0_iff_set_countable.mp hle0) hℱm
    rw [hℱcov] at hmeag
    exact not_isMeagre_univ_real hmeag
  exact le_antisymm hle hge

private theorem nonMeagre_eq_aleph_one_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    nonMeagre = ℵ₁ := by
  have hw : #ℝ ∈ {κ : Cardinal.{0} | ∃ A : Set ℝ, ¬ IsMeagre A ∧ #A = κ} :=
    ⟨Set.univ, not_isMeagre_univ_real, Cardinal.mk_univ⟩
  have hle : nonMeagre ≤ ℵ₁ := (csInf_le' hw).trans (by rw [Cardinal.mk_real, hch])
  have hge : ℵ₁ ≤ nonMeagre := by
    refine le_csInf ⟨#ℝ, hw⟩ ?_
    rintro κ ⟨A, hA, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #A ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    exact hA (isMeagre_of_countable_real (Cardinal.le_aleph0_iff_set_countable.mp hle0))
  exact le_antisymm hle hge

/-! ### 1. `TBE-OP-0345`: `𝔟 > ℵ₁ → ∃ P-point` in Model 7a (`MA(σ-centred) + 𝔠 = ℵ₂`) -/

/-- In Model 7a (`ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂`), `𝔟 = 𝔠 = ℵ₂ > ℵ₁` holds non-vacuously
and a P-point ultrafilter on `ℕ` exists (`TBE-OP-0345`). -/
theorem boundingGtAlephOneImpliesExistsPPoint_of_model7a
    (h : SuslinLine.ExistsBinarySouslinTree ∧ SetTheory.MartinsAxiomSigmaCentredFull ∧
      ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2) :
    PorterWoodsMonkSetTheory.BoundingGtAlephOneImpliesExistsPPoint := by
  have hp : CardinalCharacteristics.pseudoIntersectionNumber = 𝔠 :=
    SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred h.2.1
  have hb : CardinalCharacteristics.boundingNumber = 𝔠 :=
    CardinalCharacteristics.boundingNumber_eq_continuum_of_p_eq_c hp
  have _hnonvac : ℵ₁ < CardinalCharacteristics.boundingNumber := by
    rw [hb, h.2.2.2]
    exact Cardinal.aleph_lt_aleph.mpr (by norm_num)
  intro _
  exact SetTheory.existsPPointUltrafilter_of_maSigmaCentred h.2.1

/-! ### 2 & 3. `TBE-OP-3396` & `TBE-OP-3403`: Banakh–Protasov coarse cardinals under CH -/

/-- Under CH (`𝔠 = ℵ₁`), `downUpCellCard ≤ 𝔠 = ℵ₁ = covMeagre`, refuting
`cov(ℳ) < ↓↑(ℰ^•_{<ω})` (`TBE-OP-3396`). -/
theorem banakhProtasovCovMeagreLtDownUpCell_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ QagtPartQ3.BanakhProtasovCovMeagreLtDownUpCell := by
  dsimp only [QagtPartQ3.BanakhProtasovCovMeagreLtDownUpCell]
  rw [covMeagre_eq_aleph_one_of_ch hch]
  let 𝒜₀ : Set (Set (ℕ × ℕ)) := {A | QagtPartQ3.IsNontrivialCellFinEnt A}
  have hw : #𝒜₀ ∈ {κ : Cardinal.{0} | ∃ 𝒜 : Set (Set (ℕ × ℕ)), #𝒜 = κ ∧
      (∀ A ∈ 𝒜, QagtPartQ3.IsNontrivialCellFinEnt A) ∧
      ∀ E : Set (ℕ × ℕ), QagtPartQ3.IsNontrivialCellFinEnt E →
        ∃ E' : Set (ℕ × ℕ), QagtPartQ3.IsNontrivialCellFinEnt E' ∧ ∃ A ∈ 𝒜, E ∪ A ⊆ E'} :=
    ⟨𝒜₀, rfl, fun _ hA => hA, fun E hE => ⟨E, hE, E, hE, by simp⟩⟩
  have hle : QagtPartQ3.downUpCellCard ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    refine (Cardinal.mk_subtype_le _).trans ?_
    rw [Cardinal.mk_set, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.mul_eq_self le_rfl, Cardinal.two_power_aleph0, hch]
  exact not_lt_of_ge hle

private theorem exists_nontrivialCellFinEnt :
    ∃ E : Set (ℕ × ℕ), QagtPartQ3.IsNontrivialCellFinEnt E := by
  let E₀ : Set (ℕ × ℕ) := {p | p.1 / 2 = p.2 / 2}
  refine ⟨E₀, ⟨2, fun x => ?_⟩,
    ⟨fun _ => rfl, fun _ _ h => h.symm, fun _ _ _ h1 h2 => h1.trans h2⟩, ?_⟩
  · have hsub : {y : ℕ | (x, y) ∈ E₀} ⊆ ({2 * (x / 2), 2 * (x / 2) + 1} : Finset ℕ) := by
      intro y hy
      simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
      dsimp only [E₀, mem_ofPred_eq] at hy
      omega
    have hF : {y : ℕ | (x, y) ∈ E₀}.Finite := (Finset.finite_toSet _).subset hsub
    have hC : {y : ℕ | (x, y) ∈ E₀}.ncard ≤ 2 :=
      (Set.ncard_le_ncard hsub (Finset.finite_toSet _)).trans
        (by rw [Set.ncard_coe_finset]; exact Finset.card_le_two)
    have hrev : {y : ℕ | (y, x) ∈ E₀} = {y : ℕ | (x, y) ∈ E₀} := by
      ext y; simp only [E₀, mem_ofPred_eq, eq_comm]
    rw [hrev]; exact ⟨hF, hC, hF, hC⟩
  · have hsub : Set.univ ⊆ {x : ℕ | ∃ y : ℕ, y ≠ x ∧ (x, y) ∈ E₀} := fun x _ =>
      if hx : x % 2 = 0 then ⟨x + 1, by omega, by dsimp [E₀]; omega⟩
      else ⟨x - 1, by omega, by dsimp [E₀]; omega⟩
    exact Set.infinite_univ.mono hsub

/-- Under CH (`𝔠 = ℵ₁`), `ℵ₁ ≤ upDownCellCard` and `nonMeagre = ℵ₁`, refuting
`↑↓(ℰ^•_{<ω}) < non(ℳ)` (`TBE-OP-3403`). -/
theorem banakhProtasovUpDownCellLtNonMeagre_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ QagtPartQ3.BanakhProtasovUpDownCellLtNonMeagre := by
  dsimp only [QagtPartQ3.BanakhProtasovUpDownCellLtNonMeagre]
  rw [nonMeagre_eq_aleph_one_of_ch hch]
  let 𝒜₀ : Set (Set (ℕ × ℕ)) := {A | QagtPartQ3.IsNontrivialCellFinEnt A}
  have hne : ({κ : Cardinal.{0} | ∃ 𝒜 : Set (Set (ℕ × ℕ)), #𝒜 = κ ∧
      (∀ A ∈ 𝒜, QagtPartQ3.IsNontrivialCellFinEnt A) ∧
      ∀ E : Set (ℕ × ℕ), QagtPartQ3.IsNontrivialCellFinEnt E →
        ∃ E' : Set (ℕ × ℕ), QagtPartQ3.IsNontrivialCellFinEnt E' ∧ ∃ A ∈ 𝒜, E' ⊆ E ∩ A}).Nonempty :=
    ⟨#𝒜₀, 𝒜₀, rfl, fun _ hA => hA, fun E hE => ⟨E, hE, E, hE, by simp⟩⟩
  have hge : ℵ₁ ≤ QagtPartQ3.upDownCellCard := by
    refine le_csInf hne ?_
    rintro κ ⟨𝒜, rfl, h𝒜, hcov⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #𝒜 ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have h𝒜c : 𝒜.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    by_cases h𝒜ne : 𝒜.Nonempty
    · have : Countable 𝒜 := h𝒜c.to_subtype
      have : Nonempty 𝒜 := h𝒜ne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat 𝒜
      have hstep : ∀ (k : ℕ) (prev : ∀ j < k, ℕ × ℕ),
          ∃ p : ℕ × ℕ, p.1 ≠ p.2 ∧
            (∀ j (hj : j < k), p.1 ≠ (prev j hj).1 ∧ p.1 ≠ (prev j hj).2 ∧
              p.2 ≠ (prev j hj).1 ∧ p.2 ≠ (prev j hj).2) ∧
            ∀ j ≤ k, (p.1, p.2) ∉ (e j).val := by
        intro k prev
        classical
        let used : Finset ℕ := (Finset.univ : Finset (Fin k)).biUnion fun j =>
          {(prev j.val j.isLt).1, (prev j.val j.isLt).2}
        let a : ℕ := used.sup id + 1
        have ha : a ∉ used := fun hm =>
          Nat.not_lt_of_ge (Finset.le_sup (f := id) hm) (Nat.lt_succ_self _)
        have hfin : (⋃ j ≤ k, {y : ℕ | (a, y) ∈ (e j).val}).Finite :=
          (Set.finite_le_nat k).biUnion fun j _ => ((h𝒜 (e j).val (e j).property).1.choose_spec a).1
        let bad : Finset ℕ := used ∪ {a} ∪ hfin.toFinset
        let b : ℕ := bad.sup id + 1
        have hb : b ∉ bad := fun hm =>
          Nat.not_lt_of_ge (Finset.le_sup (f := id) hm) (Nat.lt_succ_self _)
        refine ⟨(a, b), fun hab => hb (Finset.mem_union_left _ (Finset.mem_union_right _
            (Finset.mem_singleton.mpr hab.symm))), fun j hj => ?_, fun j hj hmem => ?_⟩
        · have h1 : (prev j hj).1 ∈ used :=
            Finset.mem_biUnion.mpr ⟨⟨j, hj⟩, Finset.mem_univ _, by simp⟩
          have h2 : (prev j hj).2 ∈ used :=
            Finset.mem_biUnion.mpr ⟨⟨j, hj⟩, Finset.mem_univ _, by simp⟩
          exact ⟨fun h => by dsimp only at h; exact ha (h ▸ h1),
            fun h => by dsimp only at h; exact ha (h ▸ h2),
            fun h => by
              dsimp only at h
              exact hb (Finset.mem_union_left _ (Finset.mem_union_left _ (h ▸ h1))),
            fun h => by
              dsimp only at h
              exact hb (Finset.mem_union_left _ (Finset.mem_union_left _ (h ▸ h2)))⟩
        · exact hb (Finset.mem_union_right _
            (hfin.mem_toFinset.mpr (Set.mem_iUnion₂.mpr ⟨j, hj, hmem⟩)))
      let pair : ℕ → ℕ × ℕ := WellFoundedLT.fix fun k ih => Classical.choose (hstep k ih)
      have hpair : ∀ k, (pair k).1 ≠ (pair k).2 ∧
          (∀ j < k, (pair k).1 ≠ (pair j).1 ∧ (pair k).1 ≠ (pair j).2 ∧
            (pair k).2 ≠ (pair j).1 ∧ (pair k).2 ≠ (pair j).2) ∧
          ∀ j ≤ k, ((pair k).1, (pair k).2) ∉ (e j).val := fun k => by
        have hsp := Classical.choose_spec (hstep k (fun j _ => pair j))
        have heq : pair k = Classical.choose (hstep k (fun j _ => pair j)) := by
          conv_lhs => unfold pair
          rw [WellFoundedLT.fix_eq]
        rw [heq]; exact hsp
      have hdisj : ∀ i j, i ≠ j →
          (pair i).1 ≠ (pair j).1 ∧ (pair i).1 ≠ (pair j).2 ∧
          (pair i).2 ≠ (pair j).1 ∧ (pair i).2 ≠ (pair j).2 := fun i j hij => by
        rcases lt_or_gt_of_ne hij with hlt | hgt
        · obtain ⟨h1, h2, h3, h4⟩ := (hpair j).2.1 i hlt
          exact ⟨h1.symm, h3.symm, h2.symm, h4.symm⟩
        · exact (hpair i).2.1 j hgt
      let E : Set (ℕ × ℕ) :=
        {p | p.1 = p.2 ∨ ∃ k : ℕ, (p.1 = (pair k).1 ∧ p.2 = (pair k).2) ∨
          (p.1 = (pair k).2 ∧ p.2 = (pair k).1)}
      have hE_fin : QagtPartQ3.IsFinitaryEntourage E := by
        refine ⟨2, fun x => ?_⟩
        have hsec : ∀ y, (x, y) ∈ E ↔ (y, x) ∈ E := fun y => by
          simp only [E, mem_ofPred_eq]
          constructor
          · rintro (h | ⟨k, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩)
            · exact Or.inl h.symm
            · exact Or.inr ⟨k, Or.inr ⟨h2, h1⟩⟩
            · exact Or.inr ⟨k, Or.inl ⟨h2, h1⟩⟩
          · rintro (h | ⟨k, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩)
            · exact Or.inl h.symm
            · exact Or.inr ⟨k, Or.inr ⟨h2, h1⟩⟩
            · exact Or.inr ⟨k, Or.inl ⟨h2, h1⟩⟩
        have hsub : ∃ s : Finset ℕ, s.card ≤ 2 ∧ {y : ℕ | (x, y) ∈ E} ⊆ (s : Set ℕ) := by
          by_cases hex : ∃ k : ℕ, x = (pair k).1 ∨ x = (pair k).2
          · obtain ⟨k, hk⟩ := hex
            refine ⟨{(pair k).1, (pair k).2}, Finset.card_le_two, fun y hy => ?_⟩
            dsimp only [E, mem_ofPred_eq] at hy
            rcases hy with rfl | ⟨j, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
            · rcases hk with rfl | rfl <;> simp
            · have hjk : j = k := by
                by_contra hne
                rcases hk with hx | hx
                · exact (hdisj j k hne).1 (h1.symm.trans hx)
                · exact (hdisj j k hne).2.1 (h1.symm.trans hx)
              subst hjk; simp [h2]
            · have hjk : j = k := by
                by_contra hne
                rcases hk with hx | hx
                · exact (hdisj j k hne).2.2.1 (h1.symm.trans hx)
                · exact (hdisj j k hne).2.2.2 (h1.symm.trans hx)
              subst hjk; simp [h2]
          · refine ⟨{x}, by simp, fun y hy => ?_⟩
            dsimp only [E, mem_ofPred_eq] at hy
            rcases hy with rfl | ⟨k, ⟨h1, _⟩ | ⟨h1, _⟩⟩
            · simp
            · exact (hex ⟨k, Or.inl h1⟩).elim
            · exact (hex ⟨k, Or.inr h1⟩).elim
        obtain ⟨s, hs, hsub⟩ := hsub
        have hF : {y : ℕ | (x, y) ∈ E}.Finite := s.finite_toSet.subset hsub
        have hC : {y : ℕ | (x, y) ∈ E}.ncard ≤ 2 :=
          (Set.ncard_le_ncard hsub s.finite_toSet).trans (by rw [Set.ncard_coe_finset]; exact hs)
        have heq_rev : {y : ℕ | (y, x) ∈ E} = {y : ℕ | (x, y) ∈ E} := by ext y; exact (hsec y).symm
        rw [heq_rev]
        exact ⟨hF, hC, hF, hC⟩
      have hE_cell : QagtPartQ3.IsCellularEntourage E := by
        refine ⟨fun x => Or.inl rfl, fun x y hxy => ?_, fun x y z hxy hyz => ?_⟩
        · dsimp only [E, mem_ofPred_eq] at hxy
          rcases hxy with rfl | ⟨k, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨k, Or.inr ⟨h2, h1⟩⟩
          · exact Or.inr ⟨k, Or.inl ⟨h2, h1⟩⟩
        · dsimp only [E, mem_ofPred_eq] at hxy hyz
          rcases hxy with rfl | ⟨k, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
          · exact hyz
          · rcases hyz with rfl | ⟨j, ⟨h3, h4⟩ | ⟨h3, h4⟩⟩
            · exact Or.inr ⟨k, Or.inl ⟨h1, h2⟩⟩
            · by_cases hjk : k = j
              · subst hjk; exact ((hpair k).1 (h3.symm.trans h2)).elim
              · exact ((hdisj k j hjk).2.2.1 (h2.symm.trans h3)).elim
            · by_cases hjk : k = j
              · subst hjk; exact Or.inl (h1.trans h4.symm)
              · exact ((hdisj k j hjk).2.2.2 (h2.symm.trans h3)).elim
          · rcases hyz with rfl | ⟨j, ⟨h3, h4⟩ | ⟨h3, h4⟩⟩
            · exact Or.inr ⟨k, Or.inr ⟨h1, h2⟩⟩
            · by_cases hjk : k = j
              · subst hjk; exact Or.inl (h1.trans h4.symm)
              · exact ((hdisj k j hjk).1 (h2.symm.trans h3)).elim
            · by_cases hjk : k = j
              · subst hjk; exact ((hpair k).1 (h2.symm.trans h3)).elim
              · exact ((hdisj k j hjk).2.1 (h2.symm.trans h3)).elim
      have hE_inf : {x : ℕ | ∃ y : ℕ, y ≠ x ∧ (x, y) ∈ E}.Infinite := by
        have hsub : Set.range (fun k => (pair k).1) ⊆ {x : ℕ | ∃ y : ℕ, y ≠ x ∧ (x, y) ∈ E} := by
          rintro _ ⟨k, rfl⟩
          exact ⟨(pair k).2, (hpair k).1.symm, Or.inr ⟨k, Or.inl ⟨rfl, rfl⟩⟩⟩
        have hinj : Injective (fun k => (pair k).1) := fun i j hij => by
          by_contra hne; exact (hdisj i j hne).1 hij
        exact (Set.infinite_range_of_injective hinj).mono hsub
      obtain ⟨E', hE', A, hA, hE'sub⟩ := hcov E ⟨hE_fin, hE_cell, hE_inf⟩
      obtain ⟨j, hj⟩ := he ⟨A, hA⟩
      have hAj : (e j).val = A := congrArg Subtype.val hj
      have hsub_fin : {x : ℕ | ∃ y : ℕ, y ≠ x ∧ (x, y) ∈ E'} ⊆
          ((Finset.range j).biUnion fun k => {(pair k).1, (pair k).2} : Set ℕ) := by
        intro x ⟨y, hyx, hxy'⟩
        have ⟨hxyE, hxyA⟩ := hE'sub hxy'
        dsimp only [E, mem_ofPred_eq] at hxyE
        rcases hxyE with heq | ⟨k, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
        · exact (hyx heq.symm).elim
        · have hkj : k < j := by
            by_contra hge
            push Not at hge
            have : ((pair k).1, (pair k).2) ∈ (e j).val := by rw [hAj, ← h1, ← h2]; exact hxyA
            exact (hpair k).2.2 j hge this
          exact Finset.mem_coe.mpr (Finset.mem_biUnion.mpr
            ⟨k, Finset.mem_range.mpr hkj, by simp [h1]⟩)
        · have hkj : k < j := by
            by_contra hge
            push Not at hge
            have hsym := (h𝒜 A hA).2.1.2.1 x y hxyA
            have : ((pair k).1, (pair k).2) ∈ (e j).val := by rw [hAj, ← h1, ← h2]; exact hsym
            exact (hpair k).2.2 j hge this
          exact Finset.mem_coe.mpr (Finset.mem_biUnion.mpr
            ⟨k, Finset.mem_range.mpr hkj, by simp [h1]⟩)
      exact hE'.2.2 ((Finset.finite_toSet _).subset hsub_fin)
    · obtain ⟨E₀, hE₀⟩ := exists_nontrivialCellFinEnt
      obtain ⟨_, _, A, hA, _⟩ := hcov E₀ hE₀
      exact h𝒜ne ⟨A, hA⟩
  exact not_lt_of_ge hge

/-! ### 4. `TBE-OP-2223`: `Ψ(A)` with `#A < 𝔡` has property `(a)` under CH -/

private theorem openProblems_dominatingNumber_eq_aleph_one_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    OpenProblems.dominatingNumber = ℵ₁ := by
  have hw : #(Set.univ : Set (ℕ → ℕ)) ∈ {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
      ∀ g : ℕ → ℕ, ∃ f ∈ F, EventuallyLeNat g f} :=
    ⟨Set.univ, rfl, fun g => ⟨g, trivial, 0, fun _ _ => le_rfl⟩⟩
  have hle : OpenProblems.dominatingNumber ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    simp only [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_power_aleph0, hch, le_rfl]
  have hge : ℵ₁ ≤ OpenProblems.dominatingNumber := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨F, rfl, hdom⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #F ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hFc : F.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    by_cases hne : F.Nonempty
    · have : Countable F := hFc.to_subtype
      have : Nonempty F := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat F
      let g : ℕ → ℕ := fun n => (Finset.range (n + 1)).sum (fun i => (e i).val n) + 1
      obtain ⟨f, hfF, N, hN⟩ := hdom g
      obtain ⟨i, hi⟩ := he ⟨f, hfF⟩
      let n : ℕ := max N i
      have h1 : g n ≤ f n := hN n (le_max_left N i)
      have h2 : f n ≤ (Finset.range (n + 1)).sum (fun j => (e j).val n) := by
        have hfe : (e i).val n = f n := congrFun (congrArg Subtype.val hi) n
        rw [← hfe]
        exact Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _)
          (Finset.mem_range.mpr (Nat.lt_succ_of_le (le_max_right N i)))
      dsimp only [g] at h1
      omega
    · obtain ⟨f, hfF, _⟩ := hdom (fun _ => 0)
      exact hne ⟨f, hfF⟩
  exact le_antisymm hle hge

private theorem openProblems_boundingNumber_eq_aleph_one_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    OpenProblems.boundingNumber = ℵ₁ := by
  have hw : #(Set.univ : Set (ℕ → ℕ)) ∈ {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
      ∀ g : ℕ → ℕ, ∃ f ∈ F, ¬ EventuallyLeNat f g} :=
    ⟨Set.univ, rfl, fun g => ⟨fun n => g n + 1, trivial, fun ⟨N, hN⟩ => by
      have h1 := hN N le_rfl; dsimp only at h1; omega⟩⟩
  have hle : OpenProblems.boundingNumber ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    simp only [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_power_aleph0, hch, le_rfl]
  have hge : ℵ₁ ≤ OpenProblems.boundingNumber := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨F, rfl, hunb⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #F ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hFc : F.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    by_cases hne : F.Nonempty
    · have : Countable F := hFc.to_subtype
      have : Nonempty F := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat F
      let g : ℕ → ℕ := fun n => (Finset.range (n + 1)).sum (fun i => (e i).val n)
      obtain ⟨f, hfF, hnot⟩ := hunb g
      obtain ⟨i, hi⟩ := he ⟨f, hfF⟩
      refine hnot ⟨i, fun n hn => ?_⟩
      have hfe : (e i).val n = f n := congrFun (congrArg Subtype.val hi) n
      rw [← hfe]
      exact Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _)
        (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))
    · obtain ⟨f, hfF, _⟩ := hunb (fun _ => 0)
      exact hne ⟨f, hfF⟩
  exact le_antisymm hle hge

private theorem openProblems_splittingNumber_eq_aleph_one_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    OpenProblems.splittingNumber = ℵ₁ := by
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

/-- Under CH (`𝔠 = ℵ₁`), `𝔡 = ℵ₁`, so `#A < 𝔡` makes `A` countable, and every countable
Mrówka–Isbell space `Ψ(A)` has Matveev's property `(a)` (`TBE-OP-2223`). -/
theorem gomesDaSilvaPsiSpaceCardBelowDominatingHasPropertyA_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Opit2Ch01To17.GomesDaSilvaPsiSpaceCardBelowDominatingHasPropertyA := by
  intro A hAD hcard
  rw [openProblems_dominatingNumber_eq_aleph_one_of_ch hch] at hcard
  have hle0 : #A ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
  have : Countable A := Cardinal.mk_le_aleph0_iff.mp hle0
  let : TopologicalSpace (ℕ ⊕ A) := Opit2Ch01To17.psiTopology A
  have hisOpen_inl : ∀ n : ℕ, IsOpen ({Sum.inl n} : Set (ℕ ⊕ A)) := fun n =>
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨n, rfl⟩)
  have hisOpen_basic : ∀ (a : A) (F : Finset ℕ),
      IsOpen ({Sum.inr a} ∪ {p : ℕ ⊕ A | ∃ n ∈ a.val, n ∉ F ∧ p = Sum.inl n}) := fun a F =>
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨a, F, rfl⟩)
  have hnhd_inr : ∀ (a : A) (U : Set (ℕ ⊕ A)), IsOpen U → Sum.inr a ∈ U →
      ∃ F : Finset ℕ, ∀ n ∈ a.val, n ∉ F → Sum.inl n ∈ U := by
    intro a U hUo haU
    induction hUo with
    | basic S hS =>
      rcases hS with ⟨n, rfl⟩ | ⟨b, F, rfl⟩
      · cases haU
      · rcases haU with hEq | ⟨_, _, _, hEq⟩
        · cases hEq
          exact ⟨F, fun n hna hnF => Or.inr ⟨n, hna, hnF, rfl⟩⟩
        · cases hEq
    | univ => exact ⟨∅, fun _ _ _ => trivial⟩
    | inter S T _ _ ihS ihT =>
      obtain ⟨F₁, hF₁⟩ := ihS haU.1
      obtain ⟨F₂, hF₂⟩ := ihT haU.2
      classical
      exact ⟨F₁ ∪ F₂, fun n hna hn =>
        ⟨hF₁ n hna (fun h => hn (Finset.mem_union_left _ h)),
          hF₂ n hna (fun h => hn (Finset.mem_union_right _ h))⟩⟩
    | sUnion 𝒮 _ ih =>
      obtain ⟨S, hS, haS⟩ := haU
      obtain ⟨F, hF⟩ := ih S hS haS
      exact ⟨F, fun n hna hnF => ⟨S, hS, hF n hna hnF⟩⟩
  intro 𝒰 h𝒰o h𝒰cov D hD
  have hD_inl : ∀ n : ℕ, Sum.inl n ∈ D := fun n => by
    obtain ⟨p, hp, hpD⟩ := hD.inter_open_nonempty {Sum.inl n} (hisOpen_inl n) ⟨Sum.inl n, rfl⟩
    cases hp; exact hpD
  have hcov_a : ∀ a : A, ∃ U ∈ 𝒰, Sum.inr a ∈ U := fun a =>
    Set.mem_sUnion.mp (h𝒰cov ▸ mem_univ (Sum.inr a))
  choose Ua hUa_mem hUa_in using hcov_a
  have hFa : ∀ a : A, ∃ F : Finset ℕ, ∀ n ∈ a.val, n ∉ F → Sum.inl n ∈ Ua a := fun a =>
    hnhd_inr a (Ua a) (h𝒰o (Ua a) (hUa_mem a)) (hUa_in a)
  choose Fa hFa_sub using hFa
  obtain ⟨rank, hrank⟩ := Countable.exists_injective_nat A
  have hpick : ∀ a : A, ∃ n ∈ a.val, n ∉ Fa a ∧ ∀ b : A, rank b < rank a → n ∉ b.val := by
    intro a
    have hprev_fin : ({b : A | rank b < rank a}).Finite :=
      (Set.finite_lt_nat (rank a)).preimage hrank.injOn
    have hbad_fin : ((Fa a : Set ℕ) ∪ ⋃ b ∈ {b : A | rank b < rank a}, a.val ∩ b.val).Finite :=
      (Fa a).finite_toSet.union (hprev_fin.biUnion fun b hb => by
        have hne : a.val ≠ b.val := fun hEq => by
          have : a = b := Subtype.ext hEq
          subst this
          exact lt_irrefl _ (Set.mem_ofPred_eq.mp hb)
        exact hAD.2 a.val a.property b.val b.property hne)
    obtain ⟨n, hna, hn_bad⟩ := ((hAD.1 a.val a.property).sdiff hbad_fin).nonempty
    refine ⟨n, hna, fun hF => hn_bad (Or.inl hF), fun b hb hnb =>
      hn_bad (Or.inr (Set.mem_iUnion₂.mpr ⟨b, hb, hna, hnb⟩))⟩
  choose na hna_mem hna_F hna_avoid using hpick
  let R : Set ℕ := {m : ℕ | ∀ a : A, Sum.inl m ∉ Ua a}
  let E : Set (ℕ ⊕ A) := (Sum.inl '' Set.range na) ∪ (Sum.inl '' R)
  refine ⟨E, ?_, ?_, ?_, ?_⟩
  · rintro _ (⟨n, _, rfl⟩ | ⟨n, _, rfl⟩) <;> exact hD_inl n
  · rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro p hp
    cases p with
    | inl n => exact ⟨{Sum.inl n}, Set.singleton_subset_iff.mpr hp, hisOpen_inl n, rfl⟩
    | inr a =>
      have hle_fin : ({b : A | rank b ≤ rank a}).Finite :=
        (Set.finite_le_nat (rank a)).preimage hrank.injOn
      have hbad : (na '' {b : A | rank b ≤ rank a}).Finite := hle_fin.image na
      classical
      let F : Finset ℕ := Fa a ∪ hbad.toFinset
      refine ⟨{Sum.inr a} ∪ {q : ℕ ⊕ A | ∃ n ∈ a.val, n ∉ F ∧ q = Sum.inl n}, ?_,
        hisOpen_basic a F, Or.inl rfl⟩
      rintro q (rfl | ⟨n, hna, hnF, rfl⟩)
      · exact hp
      · rintro (⟨_, ⟨b, rfl⟩, hEq⟩ | ⟨_, hmR, hEq⟩)
        · cases hEq
          have hble : rank b ≤ rank a := by
            by_contra hgt; push Not at hgt
            exact hna_avoid b a hgt hna
          exact hnF (Finset.mem_union_right _ (hbad.mem_toFinset.mpr ⟨b, hble, rfl⟩))
        · cases hEq
          exact hmR a (hFa_sub a n hna (fun h => hnF (Finset.mem_union_left _ h)))
  · rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, hp⟩
    rcases hp with ⟨n, _, rfl⟩ | ⟨n, _, rfl⟩
    · refine isOpen_induced_iff.mpr ⟨{Sum.inl n}, hisOpen_inl n, ?_⟩
      ext ⟨q, _⟩; exact ⟨fun h => Subtype.ext h, fun h => congrArg Subtype.val h⟩
    · refine isOpen_induced_iff.mpr ⟨{Sum.inl n}, hisOpen_inl n, ?_⟩
      ext ⟨q, _⟩; exact ⟨fun h => Subtype.ext h, fun h => congrArg Subtype.val h⟩
  · ext p
    simp only [starSet, mem_sUnion, mem_ofPred_eq, mem_univ, iff_true]
    cases p with
    | inr a =>
      refine ⟨Ua a, ⟨hUa_mem a, Sum.inl (na a), Or.inl ⟨na a, ⟨a, rfl⟩, rfl⟩,
        hFa_sub a (na a) (hna_mem a) (hna_F a)⟩, hUa_in a⟩
    | inl m =>
      by_cases hcovm : ∃ a : A, Sum.inl m ∈ Ua a
      · obtain ⟨a, hm⟩ := hcovm
        exact ⟨Ua a, ⟨hUa_mem a, Sum.inl (na a), Or.inl ⟨na a, ⟨a, rfl⟩, rfl⟩,
          hFa_sub a (na a) (hna_mem a) (hna_F a)⟩, hm⟩
      · push Not at hcovm
        obtain ⟨U, hU, hmU⟩ := Set.mem_sUnion.mp (h𝒰cov ▸ mem_univ (Sum.inl m))
        exact ⟨U, ⟨hU, Sum.inl m, Or.inr ⟨m, hcovm, rfl⟩, hmU⟩, hmU⟩

/-! ### 5. `TBE-OP-3649`: Finite evasion number equals `non(ℳ)` under CH -/

/-- Under CH (`𝔠 = ℵ₁`), `𝔢_fin = ℵ₁ = non(ℳ)` (`TBE-OP-3649`). -/
theorem finiteEvasionNumberEqualsNonMeagre_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.FiniteEvasionNumberEqualsNonMeagre := by
  dsimp only [PorterWoodsMonkSetTheory.FiniteEvasionNumberEqualsNonMeagre]
  rw [nonMeagre_eq_aleph_one_of_ch hch]
  let S := {κ : Cardinal.{0} | ∃ ℱ : Set (ℕ → ℕ), #ℱ = κ ∧
    ∀ π : List ℕ → Finset ℕ, ∃ f ∈ ℱ, ∃ N : ℕ, ∀ n ≥ N, f n ∉ π ((List.range n).map f)}
  have hw : #(Set.univ : Set (ℕ → ℕ)) ∈ S := by
    refine ⟨Set.univ, rfl, fun π => ?_⟩
    let f : ℕ → ℕ := WellFoundedLT.fix fun n ih =>
      (π ((List.range n).pmap (fun k hk => ih k (List.mem_range.mp hk)) (fun _ h => h))).sup id + 1
    have hf_eq : ∀ n, f n = (π ((List.range n).map f)).sup id + 1 := fun n => by
      have hpmap : ∀ l : List ℕ, (hl : ∀ k ∈ l, k < n) →
          l.pmap (fun k _ => f k) hl = l.map f := fun l hl => by
        induction l with
        | nil => rfl
        | cons a t ih => simp [ih]
      have h1 : f n = (π ((List.range n).pmap (fun k hk => f k)
          (fun _ h => List.mem_range.mp h))).sup id + 1 := by
        conv_lhs => unfold f
        rw [WellFoundedLT.fix_eq]
        congr 3
        exact List.pmap_congr_left (List.range n) fun k _ _ _ => rfl
      rw [h1, hpmap]
    refine ⟨f, trivial, 0, fun n _ hmem => ?_⟩
    have hle := Finset.le_sup (f := id) hmem
    rw [hf_eq n] at hle
    exact Nat.not_succ_le_self _ hle
  have hle : sInf S ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    rw [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_power_aleph0, hch]
  have hge : ℵ₁ ≤ sInf S := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨ℱ, rfl, hevade⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hℱc : ℱ.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    by_cases hne : ℱ.Nonempty
    · have : Countable ℱ := hℱc.to_subtype
      have : Nonempty ℱ := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat ℱ
      classical
      let π : List ℕ → Finset ℕ := fun l =>
        (Finset.range (l.length + 1)).image fun i => (e i).val l.length
      obtain ⟨f, hfℱ, N, hN⟩ := hevade π
      obtain ⟨i, hi⟩ := he ⟨f, hfℱ⟩
      let n : ℕ := max N i
      have hmem : f n ∈ π ((List.range n).map f) := by
        simp only [π, List.length_map, List.length_range, Finset.mem_image, Finset.mem_range]
        refine ⟨i, Nat.lt_succ_of_le (le_max_right N i), ?_⟩
        exact congrFun (congrArg Subtype.val hi) n
      exact hN n (le_max_left N i) hmem
    · obtain ⟨f, hfℱ, _⟩ := hevade (fun _ => ∅)
      exact hne ⟨f, hfℱ⟩
  exact le_antisymm hle hge

/-! ### 6. `TBE-OP-2174`: `σ`-compact Menger subgroup of `ℤ^ℕ` of cardinality `𝔡` under CH -/

/-- Under CH (`𝔠 = ℵ₁ = 𝔡`), the bounded sequences `G = {x : ℕ → ℤ | ∃ C, ∀ n, |x n| ≤ C}` form
a `σ`-compact (hence Menger) additive subgroup of `ℤ^ℕ` of cardinality `𝔡` (`TBE-OP-2174`). -/
theorem mengerSubgroupOfIntPowNatOfCardD_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SelectionAndReals.MengerSubgroupOfIntPowNatOfCardD := by
  let G : Set (ℕ → ℤ) := {x | ∃ C : ℕ, ∀ n, |x n| ≤ (C : ℤ)}
  refine ⟨G, ⟨⟨0, fun _ => by simp⟩, ?_, ?_⟩, ?_, ?_⟩
  · rintro x ⟨C₁, hC₁⟩ y ⟨C₂, hC₂⟩
    refine ⟨C₁ + C₂, fun n => ?_⟩
    calc |x n + y n| ≤ |x n| + |y n| := abs_add_le _ _
      _ ≤ (C₁ : ℤ) + (C₂ : ℤ) := add_le_add (hC₁ n) (hC₂ n)
      _ = ((C₁ + C₂ : ℕ) : ℤ) := by push_cast; rfl
  · rintro x ⟨C, hC⟩
    exact ⟨C, fun n => by simpa [abs_neg] using hC n⟩
  · rw [CardinalCharacteristics.dominatingNumber_eq_aleph_one_of_ch hch, ← hch]
    have hle : #G ≤ 𝔠 := by
      refine (Cardinal.mk_subtype_le _).trans ?_
      simp only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_int, Cardinal.mk_nat,
        Cardinal.aleph0_power_aleph0, le_rfl]
    have hge : 𝔠 ≤ #G := by
      let emb : (ℕ → Bool) → G := fun b =>
        ⟨fun n => if b n then 1 else 0, 1, fun n => by cases h : b n <;> simp [h]⟩
      have hinj : Injective emb := fun b₁ b₂ h => by
        funext n
        have hn := congrFun (congrArg Subtype.val h) n
        dsimp only [emb] at hn
        cases h1 : b₁ n <;> cases h2 : b₂ n <;> simp [h1, h2] at hn ⊢
      have hcard := Cardinal.mk_le_of_injective hinj
      simpa only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool, Cardinal.mk_nat,
        Cardinal.two_power_aleph0] using hcard
    exact le_antisymm hle hge
  · intro 𝒰 h𝒰
    let K (C : ℕ) : Set ↥G := {x : ↥G | ∀ n, |x.val n| ≤ (C : ℤ)}
    have hKcomp : ∀ C : ℕ, IsCompact (K C) := fun C => by
      let box : Set (ℕ → ℤ) := Set.univ.pi fun _ => Set.Icc (-(C : ℤ)) (C : ℤ)
      have hbox : IsCompact box :=
        isCompact_univ_pi fun _ => (Set.finite_Icc (-(C : ℤ)) (C : ℤ)).isCompact
      have hpre : K C = ((↑) : ↥G → ℕ → ℤ) ⁻¹' box := by
        ext x; simp only [K, box, mem_ofPred_eq, mem_preimage, mem_univ_pi, mem_Icc, abs_le]
      have hsub : box ⊆ G := fun x hx => ⟨C, fun n => abs_le.mpr (hx n trivial)⟩
      rw [hpre]
      exact (Topology.IsInducing.subtypeVal.isCompact_iff).mpr
        (by rwa [Set.image_preimage_eq_iff.mpr (by simpa [Subtype.range_coe] using hsub)])
    have hfin : ∀ C : ℕ, ∃ ℱ : Set (Set ↥G), ℱ.Finite ∧ ℱ ⊆ 𝒰 C ∧ K C ⊆ ⋃₀ ℱ := fun C => by
      have hcov : K C ⊆ ⋃ U ∈ 𝒰 C, U := fun x _ =>
        let ⟨U, hU, hxU⟩ := (h𝒰 C).covers x; Set.mem_iUnion₂.mpr ⟨U, hU, hxU⟩
      obtain ⟨t, ht_sub, ht_fin, ht_cov⟩ :=
        (hKcomp C).elim_finite_subcover_image (fun U hU => (h𝒰 C).isOpen U hU) hcov
      refine ⟨t, ht_fin, ht_sub, ?_⟩
      simpa only [Set.sUnion_eq_biUnion] using ht_cov
    choose ℱ hℱfin hℱsub hℱcov using hfin
    refine ⟨ℱ, fun C => ⟨hℱfin C, hℱsub C⟩, ⟨⟨?_, ?_, ?_⟩, ?_⟩⟩
    · have h0 : (⟨0, ⟨0, fun _ => by simp⟩⟩ : ↥G) ∈ K 0 := fun _ => by simp
      obtain ⟨U, hU, _⟩ := Set.mem_sUnion.mp (hℱcov 0 h0)
      exact ⟨U, Set.mem_iUnion.mpr ⟨0, hU⟩⟩
    · intro x
      obtain ⟨C, hC⟩ := x.property
      obtain ⟨U, hU, hxU⟩ := Set.mem_sUnion.mp (hℱcov C hC)
      exact ⟨U, Set.mem_iUnion.mpr ⟨C, hU⟩, hxU⟩
    · intro huniv
      obtain ⟨C, hC⟩ := Set.mem_iUnion.mp huniv
      exact (h𝒰 C).not_univ (hℱsub C hC)
    · intro U hU
      obtain ⟨C, hC⟩ := Set.mem_iUnion.mp hU
      exact (h𝒰 C).isOpen U (hℱsub C hC)

/-! ### 7. `TBE-OP-1240`: Hindman number equals `min(𝔟, 𝔰)` under CH via Ellis's Lemma -/

/-- Addition on `Ultrafilter ℕ`: `s ∈ p ⊕ q ↔ {x | {y | x + y ∈ s} ∈ q} ∈ p`. -/
private def uadd (p q : Ultrafilter ℕ) : Ultrafilter ℕ :=
  p.bind fun x => q.map (fun y => x + y)

private theorem mem_uadd_iff (p q : Ultrafilter ℕ) (s : Set ℕ) :
    s ∈ uadd p q ↔ {x : ℕ | {y : ℕ | x + y ∈ s} ∈ q} ∈ p :=
  Iff.rfl

private theorem uadd_assoc (p q r : Ultrafilter ℕ) :
    uadd (uadd p q) r = uadd p (uadd q r) := by
  ext s
  simp only [mem_uadd_iff, mem_ofPred_eq, add_assoc]

private theorem continuous_uadd_left (q : Ultrafilter ℕ) :
    Continuous (fun p : Ultrafilter ℕ => uadd p q) := by
  refine ultrafilterBasis_is_basis.continuous_iff.mpr ?_
  rintro _ ⟨s, rfl⟩
  have hpre : (fun p : Ultrafilter ℕ => uadd p q) ⁻¹' {u | s ∈ u} =
      {p : Ultrafilter ℕ | {x : ℕ | {y : ℕ | x + y ∈ s} ∈ q} ∈ p} := by
    ext p; exact mem_uadd_iff p q s
  rw [hpre]
  exact ultrafilter_isOpen_basic _

/-- Ellis's Lemma in `(βℕ \ ℕ, +)`: there exists a free idempotent ultrafilter `p + p = p`. -/
private theorem exists_free_idempotent_ultrafilter :
    ∃ p : Ultrafilter ℕ, (∀ N : ℕ, Set.Ici N ∈ p) ∧ uadd p p = p := by
  let Free : Set (Ultrafilter ℕ) := {u | ∀ N : ℕ, Set.Ici N ∈ u}
  have hFree_closed : IsClosed Free := by
    have heq : Free = ⋂ N : ℕ, {u : Ultrafilter ℕ | Set.Ici N ∈ u} := by ext u; simp [Free]
    rw [heq]
    exact isClosed_iInter fun N => ultrafilter_isClosed_basic (Set.Ici N)
  have hFree_ne : Free.Nonempty := by
    refine ⟨Ultrafilter.of atTop, fun N => ?_⟩
    exact Ultrafilter.of_le atTop (Filter.mem_atTop N)
  have hFree_mul : ∀ p ∈ Free, ∀ q ∈ Free, uadd p q ∈ Free := fun p hp q _ N => by
    rw [mem_uadd_iff]
    exact Filter.mem_of_superset (hp N) fun x hx =>
      Filter.mem_of_superset (q.univ_sets) fun y _ => le_trans hx (Nat.le_add_right x y)
  let 𝒮 : Set (Set (Ultrafilter ℕ)) :=
    {K | K.Nonempty ∧ IsClosed K ∧ K ⊆ Free ∧ ∀ p ∈ K, ∀ q ∈ K, uadd p q ∈ K}
  have hFree_mem : Free ∈ 𝒮 := ⟨hFree_ne, hFree_closed, Subset.rfl, hFree_mul⟩
  have hzorn : ∃ K ∈ 𝒮, ∀ L ∈ 𝒮, L ⊆ K → L = K := by
    have hchain : ∀ C ⊆ 𝒮, IsChain (· ⊆ ·) C → C.Nonempty →
        ∃ lb ∈ 𝒮, ∀ K ∈ C, lb ⊆ K := fun C hC hCh hCne => by
      refine ⟨⋂₀ C, ⟨?_, isClosed_sInter fun K hKC => (hC hKC).2.1, ?_, ?_⟩,
        fun K hKC => Set.sInter_subset_of_mem hKC⟩
      · have : Nonempty C := hCne.to_subtype
        refine IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
          ?_ (fun K hKC => (hC hKC).1) (fun K hKC => (hC hKC).2.1.isCompact)
          (fun K hKC => (hC hKC).2.1)
        intro K₁ hK₁ K₂ hK₂
        rcases hCh.total hK₁ hK₂ with h12 | h21
        · exact ⟨K₁, hK₁, Subset.rfl, h12⟩
        · exact ⟨K₂, hK₂, h21, Subset.rfl⟩
      · obtain ⟨K₀, hK₀⟩ := hCne
        exact (Set.sInter_subset_of_mem hK₀).trans (hC hK₀).2.2.1
      · intro p hp q hq
        exact Set.mem_sInter.mpr fun K hKC =>
          (hC hKC).2.2.2 p (Set.mem_sInter.mp hp K hKC) q (Set.mem_sInter.mp hq K hKC)
    obtain ⟨K, _, hK, hmin⟩ := zorn_superset_nonempty 𝒮 hchain Free hFree_mem
    exact ⟨K, hK, fun L hL hLK => Set.Subset.antisymm hLK (hmin hL hLK)⟩
  obtain ⟨K, hK, hKmin⟩ := hzorn
  obtain ⟨p, hpK⟩ := hK.1
  let Kp : Set (Ultrafilter ℕ) := (fun q => uadd q p) '' K
  have hKp_mem : Kp ∈ 𝒮 := by
    refine ⟨⟨uadd p p, p, hpK, rfl⟩,
      (hK.2.1.isCompact.image (continuous_uadd_left p)).isClosed, ?_, ?_⟩
    · rintro _ ⟨q, hqK, rfl⟩
      exact hK.2.2.1 (hK.2.2.2 q hqK p hpK)
    · rintro _ ⟨q₁, hq₁, rfl⟩ _ ⟨q₂, hq₂, rfl⟩
      refine ⟨uadd (uadd q₁ p) q₂, hK.2.2.2 _ (hK.2.2.2 q₁ hq₁ p hpK) q₂ hq₂, ?_⟩
      exact uadd_assoc _ _ _
  have hKp_sub : Kp ⊆ K := by
    rintro _ ⟨q, hqK, rfl⟩; exact hK.2.2.2 q hqK p hpK
  have hKp_eq : Kp = K := hKmin Kp hKp_mem hKp_sub
  let L : Set (Ultrafilter ℕ) := {q ∈ K | uadd q p = p}
  have hL_ne : L.Nonempty := by
    have hpKp : p ∈ Kp := hKp_eq.symm ▸ hpK
    obtain ⟨q, hqK, hqp⟩ := hpKp
    exact ⟨q, hqK, hqp⟩
  have hL_closed : IsClosed L :=
    hK.2.1.inter (isClosed_singleton.preimage (continuous_uadd_left p))
  have hL_mem : L ∈ 𝒮 := by
    refine ⟨hL_ne, hL_closed, (fun _ h => hK.2.2.1 h.1), fun q₁ hq₁ q₂ hq₂ => ?_⟩
    exact ⟨hK.2.2.2 q₁ hq₁.1 q₂ hq₂.1, by rw [uadd_assoc, hq₂.2, hq₁.2]⟩
  have hL_eq : L = K := hKmin L hL_mem (fun _ h => h.1)
  have hpL : p ∈ L := hL_eq.symm ▸ hpK
  exact ⟨p, hK.2.2.1 hpK, hpL.2⟩

/-- Simultaneous Hindman finite-sums theorem for a countable family of 2-colorings. -/
private theorem countable_hindman (c : ℕ → ℕ → Bool) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ j : ℕ, ∃ (b : Bool) (N : ℕ),
      ∀ m ∈ {m : ℕ | ∃ F : Finset ℕ, F.Nonempty ∧ (↑F : Set ℕ) ⊆ A \ Set.Iio N ∧ F.sum id = m},
        c j m = b := by
  obtain ⟨p, hpFree, hpIdem⟩ := exists_free_idempotent_ultrafilter
  have hcol : ∀ j : ℕ, ∃ b : Bool, {m : ℕ | c j m = b} ∈ p := fun j => by
    have hunion : {m : ℕ | c j m = true} ∪ {m : ℕ | c j m = false} = Set.univ := by
      ext m; simp only [mem_union, mem_ofPred_eq, mem_univ, iff_true]
      cases c j m <;> simp
    rcases (Ultrafilter.union_mem_iff.mp (hunion ▸ p.univ_sets)) with ht | hf
    · exact ⟨true, ht⟩
    · exact ⟨false, hf⟩
  choose b hb using hcol
  let S (j : ℕ) : Set ℕ := {m : ℕ | c j m = b j}
  have hstar : ∀ D : Set ℕ, D ∈ p → {x ∈ D | {y : ℕ | x + y ∈ D} ∈ p} ∈ p := fun D hD => by
    have hD2 : {x : ℕ | {y : ℕ | x + y ∈ D} ∈ p} ∈ p := by
      rw [← mem_uadd_iff, hpIdem]; exact hD
    exact Filter.inter_mem hD hD2
  have hpick_gt : ∀ (M : ℕ) (D : Set ℕ), D ∈ p → ∃ a ∈ D, M < a := fun M D hD => by
    have hmem : D ∩ Set.Ici (M + 1) ∈ p := Filter.inter_mem hD (hpFree (M + 1))
    obtain ⟨a, haD, haM⟩ := Ultrafilter.nonempty_of_mem hmem
    exact ⟨a, haD, Nat.lt_of_succ_le haM⟩
  let GoodState (k : ℕ) :=
    {st : ℕ × Set ℕ // st.2 ∈ p ∧ st.2 ⊆ S k ∧ st.1 ∈ st.2 ∧ {y : ℕ | st.1 + y ∈ st.2} ∈ p}
  let g0 : GoodState 0 :=
    let h0 := hpick_gt 0 {x ∈ S 0 | {y | x + y ∈ S 0} ∈ p} (hstar (S 0) (hb 0))
    let a0 := Classical.choose h0
    let ha0 := (Classical.choose_spec h0).1
    ⟨(a0, S 0), hb 0, Subset.rfl, ha0.1, ha0.2⟩
  let gstep : ∀ k : ℕ, GoodState k → GoodState (k + 1) := fun k st =>
    let Dnext := st.val.2 ∩ {y : ℕ | st.val.1 + y ∈ st.val.2} ∩ S (k + 1)
    have hDnext : Dnext ∈ p := Filter.inter_mem (Filter.inter_mem st.property.1 st.property.2.2.2)
      (hb (k + 1))
    let hnext := hpick_gt st.val.1 {x ∈ Dnext | {y | x + y ∈ Dnext} ∈ p} (hstar Dnext hDnext)
    let anext := Classical.choose hnext
    let hanext := (Classical.choose_spec hnext).1
    ⟨(anext, Dnext), hDnext, fun _ hx => hx.2, hanext.1, hanext.2⟩
  let g : ∀ k : ℕ, GoodState k := Nat.rec g0 gstep
  let a : ℕ → ℕ := fun k => (g k).val.1
  let D : ℕ → Set ℕ := fun k => (g k).val.2
  have ha_mono : StrictMono a := strictMono_nat_of_lt_succ fun k => by
    change (g k).val.1 < (gstep k (g k)).val.1
    dsimp only [gstep]
    exact (Classical.choose_spec (hpick_gt (g k).val.1 _ (hstar _
      (Filter.inter_mem (Filter.inter_mem (g k).property.1 (g k).property.2.2.2) (hb (k + 1)))))).2
  have hD_succ : ∀ k, D (k + 1) = D k ∩ {y : ℕ | a k + y ∈ D k} ∩ S (k + 1) := fun _ => rfl
  have hD_anti : ∀ i j, i ≤ j → D j ⊆ D i := fun i j hij => by
    induction hij with
    | refl => exact Subset.rfl
    | @step m _ ih =>
      intro x hx
      rw [hD_succ m] at hx
      exact ih hx.1.1
  have hsum_mem : ∀ (F : Finset ℕ), F.Nonempty → ∀ j : ℕ, (∀ i ∈ F, j ≤ i) →
      F.sum a ∈ D j := by
    intro F
    induction F using Finset.strongInduction with
    | H F ih =>
      intro hFne j hFj
      let i := F.min' hFne
      have hiF : i ∈ F := Finset.min'_mem F hFne
      have hji : j ≤ i := hFj i hiF
      let F' := F.erase i
      by_cases hF'ne : F'.Nonempty
      · have hF'lt : F' ⊂ F := Finset.erase_ssubset hiF
        have hF'ge : ∀ t ∈ F', i + 1 ≤ t := fun t ht => by
          have htF : t ∈ F := Finset.mem_of_mem_erase ht
          have hne : t ≠ i := Finset.ne_of_mem_erase ht
          have hle : i ≤ t := Finset.min'_le F t htF
          omega
        have hsum' : F'.sum a ∈ D (i + 1) := ih F' hF'lt hF'ne (i + 1) hF'ge
        have hsum_add : a i + F'.sum a ∈ D i := by
          rw [hD_succ i] at hsum'
          exact hsum'.1.2
        have hFeq : F.sum a = a i + F'.sum a := (Finset.add_sum_erase F a hiF).symm
        rw [hFeq]
        exact hD_anti j i hji hsum_add
      · have hF'emp : F' = ∅ := Finset.not_nonempty_iff_eq_empty.mp hF'ne
        have hFeq : F = {i} := by
          ext t
          simp only [Finset.mem_singleton]
          constructor
          · intro ht
            by_contra hne
            have : t ∈ F' := Finset.mem_erase.mpr ⟨hne, ht⟩
            rw [hF'emp] at this; exact Finset.notMem_empty _ this
          · rintro rfl; exact hiF
        rw [hFeq, Finset.sum_singleton]
        exact hD_anti j i hji (g i).property.2.2.1
  refine ⟨Set.range a, Set.infinite_range_of_injective ha_mono.injective, fun j =>
    ⟨b j, a j, ?_⟩⟩
  rintro m ⟨F, hFne, hFsub, rfl⟩
  classical
  have hpre : ∀ x ∈ F, ∃ i : ℕ, a i = x := fun x hx => (hFsub hx).1
  let idx : F → ℕ := fun x => Classical.choose (hpre x.val x.property)
  have hidx_eq : ∀ x : F, a (idx x) = x.val := fun x =>
    Classical.choose_spec (hpre x.val x.property)
  have hidx_inj : Injective idx := fun x y hxy =>
    Subtype.ext (by rw [← hidx_eq x, ← hidx_eq y, hxy])
  let I : Finset ℕ := F.attach.image idx
  have hIne : I.Nonempty := by
    obtain ⟨x, hx⟩ := hFne
    exact ⟨idx ⟨x, hx⟩, Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩⟩
  have hIge : ∀ i ∈ I, j ≤ i := fun i hi => by
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hi
    have hnotlt : ¬ a (idx x) < a j := by
      rw [hidx_eq x]; exact (hFsub x.property).2
    exact le_of_not_gt fun hlt => hnotlt (ha_mono hlt)
  have hsum_eq : F.sum id = I.sum a := by
    rw [Finset.sum_image (fun x _ y _ h => hidx_inj h)]
    calc F.sum id = F.attach.sum (fun x => x.val) := (Finset.sum_attach F id).symm
      _ = F.attach.sum (fun x => a (idx x)) := Finset.sum_congr rfl fun x _ => (hidx_eq x).symm
  rw [hsum_eq]
  exact (g j).property.2.1 (hsum_mem I hIne j hIge)

private theorem hindmanNumber_eq_aleph_one_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    let finiteSums (A : Set ℕ) : Set ℕ :=
      {m : ℕ | ∃ F : Finset ℕ, F.Nonempty ∧ (↑F : Set ℕ) ⊆ A ∧ F.sum id = m}
    sInf {κ : Cardinal.{0} | ∃ 𝒞 : Set (ℕ → Bool), #𝒞 = κ ∧
      ¬ ∃ A : Set ℕ, A.Infinite ∧ ∀ c ∈ 𝒞, ∃ (b : Bool) (N : ℕ),
        ∀ m ∈ finiteSums (A \ Set.Iio N), c m = b} = ℵ₁ := by
  dsimp only
  let finiteSums (A : Set ℕ) : Set ℕ :=
    {m : ℕ | ∃ F : Finset ℕ, F.Nonempty ∧ (↑F : Set ℕ) ⊆ A ∧ F.sum id = m}
  let S := {κ : Cardinal.{0} | ∃ 𝒞 : Set (ℕ → Bool), #𝒞 = κ ∧
    ¬ ∃ A : Set ℕ, A.Infinite ∧ ∀ c ∈ 𝒞, ∃ (b : Bool) (N : ℕ),
      ∀ m ∈ finiteSums (A \ Set.Iio N), c m = b}
  have hw : #(Set.univ : Set (ℕ → Bool)) ∈ S := by
    refine ⟨Set.univ, rfl, ?_⟩
    rintro ⟨A, hAinf, hall⟩
    let a : ℕ → ℕ := Nat.nth (· ∈ A)
    have ha_mono : StrictMono a := Nat.nth_strictMono hAinf
    have ha_mem : ∀ k, a k ∈ A := fun k => Nat.nth_mem_of_infinite hAinf k
    classical
    let c : ℕ → Bool := fun m => decide (∃ k : ℕ, m = a (2 * k))
    obtain ⟨b, N, hN⟩ := hall c trivial
    have h1 : a (2 * N) ∈ finiteSums (A \ Set.Iio N) :=
      ⟨{a (2 * N)}, Finset.singleton_nonempty _,
        (by
          rw [Finset.coe_singleton]
          exact Set.singleton_subset_iff.mpr
            ⟨ha_mem _, not_lt_of_ge (le_trans (show N ≤ 2 * N by omega) (ha_mono.id_le _))⟩),
        by simp⟩
    have h2 : a (2 * N + 1) ∈ finiteSums (A \ Set.Iio N) :=
      ⟨{a (2 * N + 1)}, Finset.singleton_nonempty _,
        (by
          rw [Finset.coe_singleton]
          exact Set.singleton_subset_iff.mpr
            ⟨ha_mem _, not_lt_of_ge (le_trans (show N ≤ 2 * N + 1 by omega) (ha_mono.id_le _))⟩),
        by simp⟩
    have hc1 : c (a (2 * N)) = true := decide_eq_true ⟨N, rfl⟩
    have hc2 : c (a (2 * N + 1)) = false := by
      simp only [c, decide_eq_false_iff_not]
      rintro ⟨k, hk⟩
      have := ha_mono.injective hk
      omega
    have htb : true = b := hc1.symm.trans (hN _ h1)
    have hfb : false = b := hc2.symm.trans (hN _ h2)
    exact Bool.noConfusion (htb.trans hfb.symm)
  have hle : sInf S ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    simp only [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool,
      Cardinal.mk_nat, Cardinal.two_power_aleph0, hch, le_rfl]
  have hge : ℵ₁ ≤ sInf S := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨𝒞, rfl, hnot⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #𝒞 ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have h𝒞c : 𝒞.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    by_cases hne : 𝒞.Nonempty
    · have : Countable 𝒞 := h𝒞c.to_subtype
      have : Nonempty 𝒞 := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat 𝒞
      obtain ⟨A, hAinf, hAcol⟩ := countable_hindman (fun j => (e j).val)
      refine hnot ⟨A, hAinf, fun c hc => ?_⟩
      obtain ⟨j, hj⟩ := he ⟨c, hc⟩
      have hce : (e j).val = c := congrArg Subtype.val hj
      simpa only [hce] using hAcol j
    · exact hnot ⟨Set.univ, Set.infinite_univ, fun c hc => (hne ⟨c, hc⟩).elim⟩
  exact le_antisymm hle hge

/-- Under CH (`𝔠 = ℵ₁`), `𝔥𝔦𝔫𝔡 = ℵ₁ = min(𝔟, 𝔰)` (`TBE-OP-1240`). -/
theorem hindmanNumberEqualsMinBoundingSplitting_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.HindmanNumberEqualsMinBoundingSplitting := by
  dsimp only [PorterWoodsMonkSetTheory.HindmanNumberEqualsMinBoundingSplitting]
  rw [openProblems_boundingNumber_eq_aleph_one_of_ch hch,
    openProblems_splittingNumber_eq_aleph_one_of_ch hch, min_self]
  exact hindmanNumber_eq_aleph_one_of_ch hch

/-- Under CH (`𝔠 = ℵ₁`), `𝔭 = ℵ₁ = 𝔥𝔦𝔫𝔡`, refuting `𝔭 < 𝔥𝔦𝔫𝔡` (`TBE-OP-2526`). -/
theorem hindmanNumberStrictlyGtPseudoIntersectionConsistent_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ PorterWoodsMonkSetTheory.HindmanNumberStrictlyGtPseudoIntersectionConsistent := by
  dsimp only [PorterWoodsMonkSetTheory.HindmanNumberStrictlyGtPseudoIntersectionConsistent]
  rw [CardinalCharacteristics.pseudoIntersectionNumber_eq_aleph_one_of_ch hch,
    hindmanNumber_eq_aleph_one_of_ch hch]
  exact lt_irrefl _

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave10B
