/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.Spaces.OmegaOne

/-!
# TBE-OP-0155: A non-Corson compactum with all iterated `C_{p,n}(X)` Lindelöf

This module disproves `CpTheoryAndFunctionSpaces.CompactIteratedCpLindelofImpliesCorson`
(Gul'ko's problem, van Mill–Reed 1990, Ch. 31, Problem 27, p. 610) in pure ZFC, formalizing
the construction and theorem of G. A. Sokolov (*Lindelöf property and the iterated continuous
function spaces*, Fund. Math. 143 (1993), 87–95).

## Proof Overview

1. Using an Ulam matrix on `OmegaOne`, construct a bistationary subset `statA` of limit ordinals
   in `OmegaOne` (`statA` and `statAᶜ` are both stationary) and prove Fodor's pressing-down lemma.
2. Fix a strictly increasing ladder of successor ordinals converging to each `α ∈ statA`,
   forming a locally compact Hausdorff space `YSpace` (`Succ(ω₁) ⊔ statA`) and its one-point
   compactification `KSpace := OnePoint YSpace` (compact Hausdorff, hence `T35Space`).
3. Fodor's lemma and countable-support pigeonhole show `¬ CorsonCompactSpace KSpace`.
4. Define Sokolov's class `InSokolovClass X`: spaces whose finite powers are Lindelöf and
   countably tight and which admit continuous retractions onto spaces with countable networks
   preserving any countable family of closed subsets of finite powers.
5. Prove Sokolov's theorem `InSokolovClass X → InSokolovClass (CpSpace X)` via dual retractions,
   Arhangel'skii–Pytkeev countable tightness, and countable networks.
6. Prove `InSokolovClass KSpace` via direct countable tightness at `∞`, Malykhin's compact
   product lemma, and clubness of the invariance set for the truncation retractions `truncRetract γ`
   intersected with stationary `statAᶜ`.
7. By induction and homeomorphism invariance of `InSokolovClass`, every iterated `C_p`-chain
   starting at `KSpace` consists entirely of Lindelöf spaces.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace Order
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0155

/-! ### 1. Clubs, stationary sets, Fodor's lemma, and bistationary set on `OmegaOne` -/

private def IsClub (C : Set OmegaOne) : Prop :=
  IsClosed C ∧ ¬ BddAbove C

private def IsStationary (S : Set OmegaOne) : Prop :=
  ∀ C : Set OmegaOne, IsClub C → (C ∩ S).Nonempty

private def IsSuccOrd (β : OmegaOne) : Prop :=
  ∃ γ : OmegaOne, β = Order.succ γ

private def IsLimOrd (α : OmegaOne) : Prop :=
  α ≠ ⊥ ∧ ∀ β < α, Order.succ β < α

private lemma not_isSuccOrd_of_isLimOrd {α : OmegaOne} (h : IsLimOrd α) : ¬ IsSuccOrd α := by
  rintro ⟨γ, rfl⟩
  exact lt_irrefl (Order.succ γ) (h.2 γ (Order.lt_succ γ))

private lemma isClub_Ioi (α : OmegaOne) : IsClub (Ioi α) := by
  refine ⟨?_, fun ⟨M, hM⟩ => ?_⟩
  · have heq : Ioi α = (Iic α)ᶜ := by ext x; simp
    rw [heq]
    exact (OmegaOne.isOpen_Iic α).isClosed_compl
  · obtain ⟨β, hβ⟩ := exists_gt (max α M)
    exact not_lt_of_ge (hM ((le_max_left α M).trans_lt hβ)) ((le_max_right α M).trans_lt hβ)

private lemma isClub_iInter_nat {C : ℕ → Set OmegaOne} (hC : ∀ n, IsClub (C n)) :
    IsClub (⋂ n : ℕ, C n) := by
  refine ⟨isClosed_iInter fun n => (hC n).1, ?_⟩
  rw [not_bddAbove_iff]
  intro α₀
  have hnext : ∀ (k : ℕ) (x : OmegaOne), ∃ y ∈ C (Nat.unpair k).1, x < y := fun k x =>
    not_bddAbove_iff.mp (hC (Nat.unpair k).1).2 x
  let seq : ℕ → OmegaOne := Nat.rec α₀ fun k prev => Classical.choose (hnext k prev)
  have hseq_gt : ∀ k, seq k < seq (k + 1) := fun k => (Classical.choose_spec (hnext k (seq k))).2
  have hseq_mem : ∀ k, seq (k + 1) ∈ C (Nat.unpair k).1 := fun k =>
    (Classical.choose_spec (hnext k (seq k))).1
  have hseq_mono : StrictMono seq := strictMono_nat_of_lt_succ hseq_gt
  have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
  let δ : OmegaOne := ⨆ k, seq k
  have hlim : Tendsto seq atTop (𝓝 δ) := tendsto_atTop_ciSup hseq_mono.monotone hbdd
  refine ⟨δ, mem_iInter.mpr fun n => ?_, ?_⟩
  · have hsub_atTop : Tendsto (fun j : ℕ => Nat.pair n j + 1) atTop atTop :=
      tendsto_atTop_atTop.mpr fun N => ⟨N, fun j hj => by
        have hle : j ≤ Nat.pair n j := Nat.right_le_pair n j
        omega⟩
    have hsub_tend : Tendsto (fun j => seq (Nat.pair n j + 1)) atTop (𝓝 δ) :=
      hlim.comp hsub_atTop
    refine (hC n).1.mem_of_tendsto hsub_tend (Eventually.of_forall fun j => ?_)
    have := hseq_mem (Nat.pair n j)
    simpa only [Nat.unpair_pair] using this
  · exact (hseq_gt 0).trans_le (le_ciSup hbdd 1)

private lemma isClub_inter {C₁ C₂ : Set OmegaOne} (h₁ : IsClub C₁) (h₂ : IsClub C₂) :
    IsClub (C₁ ∩ C₂) := by
  let F : ℕ → Set OmegaOne := fun n => if n = 0 then C₁ else C₂
  have heq : C₁ ∩ C₂ = ⋂ n, F n := by
    ext x
    simp only [mem_inter_iff, mem_iInter, F]
    constructor
    · rintro ⟨hx1, hx2⟩ n; split_ifs <;> assumption
    · intro h; exact ⟨by simpa using h 0, by simpa using h 1⟩
  rw [heq]
  exact isClub_iInter_nat fun n => by dsimp only [F]; split_ifs <;> assumption

private lemma isClub_countable_iInter {ι : Type} [Countable ι] {C : ι → Set OmegaOne}
    (hC : ∀ i, IsClub (C i)) : IsClub (⋂ i, C i) := by
  by_cases hne : Nonempty ι
  · rcases exists_surjective_nat ι with ⟨e, he⟩
    have heq : (⋂ i, C i) = ⋂ n : ℕ, C (e n) := by
      ext x
      simp only [mem_iInter]
      constructor
      · intro h n; exact h (e n)
      · intro h i; rcases he i with ⟨n, rfl⟩; exact h n
    rw [heq]
    exact isClub_iInter_nat fun n => hC (e n)
  · have heq : (⋂ i, C i) = univ := by
      ext x; simp only [mem_iInter, mem_univ, iff_true]
      intro i; exact False.elim (hne ⟨i⟩)
    rw [heq]
    refine ⟨isClosed_univ, fun ⟨M, hM⟩ => ?_⟩
    exact not_lt_of_ge (hM (mem_univ (Order.succ M))) (Order.lt_succ M)

private lemma isClub_limOrd : IsClub {α : OmegaOne | IsLimOrd α} := by
  refine ⟨?_, ?_⟩
  · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro α hα
    simp only [mem_compl_iff, mem_ofPred_eq, IsLimOrd, not_and_or, not_not] at hα
    rcases hα with rfl | hnot
    · have hopen : IsOpen ({⊥} : Set OmegaOne) := by
        have : ({⊥} : Set OmegaOne) = Iic ⊥ := by ext x; simp
        rw [this]
        exact OmegaOne.isOpen_Iic ⊥
      refine Filter.mem_of_superset (hopen.mem_nhds rfl) ?_
      intro x hx
      rw [mem_singleton_iff.mp hx]
      simp [IsLimOrd]
    · push Not at hnot
      rcases hnot with ⟨β, hβα, hle⟩
      have heq : Order.succ β = α := le_antisymm (Order.succ_le_of_lt hβα) hle
      have hopen : IsOpen ({α} : Set OmegaOne) := by
        have hset : ({α} : Set OmegaOne) = Ioi β ∩ Iic α := by
          ext x
          simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic]
          constructor
          · rintro rfl; exact ⟨hβα, le_rfl⟩
          · rintro ⟨h1, h2⟩; exact le_antisymm h2 (heq ▸ Order.succ_le_of_lt h1)
        rw [hset]
        exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic α)
      refine Filter.mem_of_superset (hopen.mem_nhds rfl) ?_
      intro x hx
      rw [mem_singleton_iff.mp hx]
      intro hlim
      exact lt_irrefl α (heq ▸ hlim.2 β hβα)
  · rw [not_bddAbove_iff]
    intro α₀
    let seq : ℕ → OmegaOne := fun n => Order.succ^[n] α₀
    have hgt : ∀ n, seq n < seq (n + 1) := fun n => by
      simp only [seq, Function.iterate_succ_apply']
      exact Order.lt_succ _
    have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
    let δ : OmegaOne := ⨆ n, seq n
    have hα₀lt : α₀ < δ := (hgt 0).trans_le (le_ciSup hbdd 1)
    refine ⟨δ, ⟨ne_of_gt (bot_le.trans_lt hα₀lt), fun β hβ => ?_⟩, hα₀lt⟩
    have hlt : ∃ n, β < seq n := by
      by_contra hall
      push Not at hall
      exact not_lt_of_ge (ciSup_le hall) hβ
    rcases hlt with ⟨n, hn⟩
    exact (Order.succ_le_of_lt hn).trans_lt ((hgt n).trans_le (le_ciSup hbdd (n + 1)))

private lemma stationary_uncountable {S : Set OmegaOne} (hS : IsStationary S) : ¬ S.Countable := by
  intro hcnt
  obtain ⟨M, hM⟩ := OmegaOne.bddAbove_of_countable hcnt
  obtain ⟨x, hx1, hx2⟩ := hS (Ioi M) (isClub_Ioi M)
  exact not_lt_of_ge (hM hx2) hx1

/-- Fodor's pressing-down lemma on `OmegaOne`. -/
private lemma fodor_lemma {S : Set OmegaOne} (hS : IsStationary S) {g : OmegaOne → OmegaOne}
    (hreg : ∀ α ∈ S, g α < α) :
    ∃ β : OmegaOne, IsStationary {α ∈ S | g α = β} := by
  by_contra hnone
  push Not at hnone
  have hex : ∀ β : OmegaOne, ∃ C : Set OmegaOne, IsClub C ∧ Disjoint C {α ∈ S | g α = β} := by
    intro β
    have hns : ¬ IsStationary {α ∈ S | g α = β} := hnone β
    simp only [IsStationary, not_forall] at hns
    rcases hns with ⟨C, hC, hempty⟩
    exact ⟨C, hC, Set.disjoint_iff_inter_eq_empty.mpr (Set.not_nonempty_iff_eq_empty.mp hempty)⟩
  choose C hC hdisj using hex
  let Δ : Set OmegaOne := {α : OmegaOne | ∀ β < α, α ∈ C β}
  have hΔ : IsClub Δ := by
    refine ⟨?_, ?_⟩
    · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro α hα
      simp only [Δ, mem_compl_iff, mem_ofPred_eq] at hα
      push Not at hα
      rcases hα with ⟨β, hβα, hαC⟩
      have hopen : IsOpen ((C β)ᶜ ∩ Ioi β) := (hC β).1.isOpen_compl.inter isOpen_Ioi
      refine Filter.mem_of_superset (hopen.mem_nhds ⟨hαC, hβα⟩) ?_
      intro x ⟨hx1, hx2⟩ hxΔ
      exact hx1 (hxΔ β hx2)
    · rw [not_bddAbove_iff]
      intro α₀
      have hbelow : ∀ γ : OmegaOne, IsClub (⋂ β : Iio γ, C β.val) := fun γ => by
        have : Countable (Iio γ) := (OmegaOne.countable_Iio γ).to_subtype
        exact isClub_countable_iInter fun β => hC β.val
      have hstep : ∀ γ : OmegaOne, ∃ δ ∈ ⋂ β : Iio γ, C β.val, γ < δ := fun γ =>
        not_bddAbove_iff.mp (hbelow γ).2 γ
      let seq : ℕ → OmegaOne := Nat.rec (Order.succ α₀) fun _ prev => Classical.choose (hstep prev)
      have hgt : ∀ n, seq n < seq (n + 1) := fun n => (Classical.choose_spec (hstep (seq n))).2
      have hmem : ∀ n (β : OmegaOne), β < seq n → seq (n + 1) ∈ C β := fun n β hβ =>
        mem_iInter.mp (Classical.choose_spec (hstep (seq n))).1 ⟨β, hβ⟩
      have hmono : StrictMono seq := strictMono_nat_of_lt_succ hgt
      have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
      let δ : OmegaOne := ⨆ n, seq n
      have hlim : Tendsto seq atTop (𝓝 δ) := tendsto_atTop_ciSup hmono.monotone hbdd
      refine ⟨δ, ?_, (Order.lt_succ α₀).trans_le (le_ciSup hbdd 0)⟩
      intro β hβ
      have hexN : ∃ N, β < seq N := by
        by_contra hall
        push Not at hall
        exact not_lt_of_ge (ciSup_le hall) hβ
      rcases hexN with ⟨N, hN⟩
      have hsub_atTop : Tendsto (fun n : ℕ => n + N + 1) atTop atTop :=
        tendsto_atTop_atTop.mpr fun M => ⟨M, fun n hn => by omega⟩
      have hshift : Tendsto (fun n => seq (n + N + 1)) atTop (𝓝 δ) :=
        hlim.comp hsub_atTop
      refine (hC β).1.mem_of_tendsto hshift (Eventually.of_forall fun n => ?_)
      exact hmem (n + N) β (hN.trans_le (hmono.monotone (by omega)))
  rcases hS Δ hΔ with ⟨α, hαΔ, hαS⟩
  exact Set.disjoint_left.mp (hdisj (g α)) (hαΔ (g α) (hreg α hαS)) ⟨hαS, rfl⟩

/-- Ulam's theorem: there exist two disjoint stationary subsets of `OmegaOne`. -/
private lemma exists_disjoint_stationary :
    ∃ S₁ S₂ : Set OmegaOne, IsStationary S₁ ∧ IsStationary S₂ ∧ Disjoint S₁ S₂ := by
  have hinj : ∀ ξ : OmegaOne, ∃ f : Iio ξ → ℕ, Function.Injective f := fun ξ => by
    have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
    exact Countable.exists_injective_nat (Iio ξ)
  choose f hf using hinj
  let U : OmegaOne → ℕ → Set OmegaOne := fun α n =>
    {ξ : OmegaOne | ∃ h : α < ξ, f ξ ⟨α, h⟩ = n}
  have hstat : ∀ α : OmegaOne, ∃ n : ℕ, IsStationary (U α n) := by
    intro α
    by_contra hnone
    push Not at hnone
    have hex : ∀ n : ℕ, ∃ C : Set OmegaOne, IsClub C ∧ Disjoint C (U α n) := by
      intro n
      have hns := hnone n
      simp only [IsStationary, not_forall] at hns
      rcases hns with ⟨C, hC, hempty⟩
      exact ⟨C, hC, Set.disjoint_iff_inter_eq_empty.mpr (Set.not_nonempty_iff_eq_empty.mp hempty)⟩
    choose C hC hdisj using hex
    have hclub : IsClub (Ioi α ∩ ⋂ n : ℕ, C n) :=
      isClub_inter (isClub_Ioi α) (isClub_iInter_nat hC)
    rcases not_bddAbove_iff.mp hclub.2 α with ⟨ξ, ⟨hαξ, hξC⟩, _⟩
    exact Set.disjoint_left.mp (hdisj (f ξ ⟨α, hαξ⟩)) (mem_iInter.mp hξC _) ⟨hαξ, rfl⟩
  choose g hg using hstat
  have hnotinj : ¬ Function.Injective g := fun hinjg =>
    not_countable (α := OmegaOne) (Function.Injective.countable hinjg)
  simp only [Function.Injective, not_forall] at hnotinj
  rcases hnotinj with ⟨α₁, α₂, heqg, hne⟩
  refine ⟨U α₁ (g α₁), U α₂ (g α₂), hg α₁, hg α₂, Set.disjoint_left.mpr ?_⟩
  rintro ξ ⟨h1, hf1⟩ ⟨h2, hf2⟩
  have hsub : (⟨α₁, h1⟩ : Iio ξ) = ⟨α₂, h2⟩ := hf ξ (hf1.trans (heqg.trans hf2.symm))
  exact hne (congrArg Subtype.val hsub)

/-- Bistationary subset `statA` of limit ordinals in `OmegaOne`. -/
private def statA : Set OmegaOne :=
  (Classical.choose exists_disjoint_stationary) ∩ {α : OmegaOne | IsLimOrd α}

private lemma statA_subset_limOrd : statA ⊆ {α : OmegaOne | IsLimOrd α} :=
  inter_subset_right

private lemma isStationary_statA : IsStationary statA := by
  intro C hC
  have hS₁ : IsStationary (Classical.choose exists_disjoint_stationary) :=
    (Classical.choose_spec (Classical.choose_spec exists_disjoint_stationary)).1
  rcases hS₁ (C ∩ {α | IsLimOrd α}) (isClub_inter hC isClub_limOrd) with ⟨x, ⟨hxC, hxLim⟩, hxS₁⟩
  exact ⟨x, hxC, hxS₁, hxLim⟩

private lemma isStationary_statA_compl : IsStationary statAᶜ := by
  intro C hC
  have hspec := Classical.choose_spec (Classical.choose_spec exists_disjoint_stationary)
  rcases hspec.2.1 C hC with ⟨x, hxC, hxS₂⟩
  exact ⟨x, hxC, fun hxA => Set.disjoint_left.mp hspec.2.2 hxA.1 hxS₂⟩

/-! ### 2. Ladder system, `YSpace`, and Sokolov's compactum `KSpace := OnePoint YSpace` -/

private lemma exists_ladder {α : OmegaOne} (hα : IsLimOrd α) :
    ∃ f : ℕ → OmegaOne, StrictMono f ∧ (∀ n, IsSuccOrd (f n)) ∧ (∀ n, f n < α) ∧
      (∀ β < α, ∃ n, β < f n) := by
  have : Nonempty (Iio α) := ⟨⟨⊥, bot_le.trans_lt (lt_of_le_of_ne bot_le hα.1.symm)⟩⟩
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  rcases exists_surjective_nat (Iio α) with ⟨e, he⟩
  let f : ℕ → OmegaOne := Nat.rec (Order.succ (e 0).val)
    (fun n prev => Order.succ (max prev (e (n + 1)).val))
  have hlt : ∀ n, f n < α := by
    intro n
    induction n with
    | zero => exact hα.2 (e 0).val (e 0).property
    | succ n ih => exact hα.2 _ (max_lt ih (e (n + 1)).property)
  have hsucc : ∀ n, IsSuccOrd (f n) := by
    intro n
    cases n with
    | zero => exact ⟨(e 0).val, rfl⟩
    | succ n => exact ⟨max (f n) (e (n + 1)).val, rfl⟩
  have hgt : ∀ n, f n < f (n + 1) := fun n =>
    (le_max_left _ _).trans_lt (Order.lt_succ _)
  refine ⟨f, strictMono_nat_of_lt_succ hgt, hsucc, hlt, fun β hβ => ?_⟩
  rcases he ⟨β, hβ⟩ with ⟨k, hk⟩
  refine ⟨k, ?_⟩
  have hval : (e k).val = β := congrArg Subtype.val hk
  cases k with
  | zero => exact hval ▸ Order.lt_succ _
  | succ k => exact hval ▸ (le_max_right _ _).trans_lt (Order.lt_succ _)

private def ladder (α : OmegaOne) (hα : α ∈ statA) : ℕ → OmegaOne :=
  Classical.choose (exists_ladder (statA_subset_limOrd hα))

private lemma ladder_strictMono {α : OmegaOne} (hα : α ∈ statA) : StrictMono (ladder α hα) :=
  (Classical.choose_spec (exists_ladder (statA_subset_limOrd hα))).1

private lemma ladder_isSuccOrd {α : OmegaOne} (hα : α ∈ statA) (n : ℕ) :
    IsSuccOrd (ladder α hα n) :=
  (Classical.choose_spec (exists_ladder (statA_subset_limOrd hα))).2.1 n

private lemma ladder_lt {α : OmegaOne} (hα : α ∈ statA) (n : ℕ) : ladder α hα n < α :=
  (Classical.choose_spec (exists_ladder (statA_subset_limOrd hα))).2.2.1 n

private lemma ladder_cofinal {α : OmegaOne} (hα : α ∈ statA) {β : OmegaOne} (hβ : β < α) :
    ∃ n, β < ladder α hα n :=
  (Classical.choose_spec (exists_ladder (statA_subset_limOrd hα))).2.2.2 β hβ

/-- Underlying locally compact ladder-system space `Y_A = Succ(ω₁) ⊔ A`. -/
private structure YSpace : Type where
  val : OmegaOne
  prop : IsSuccOrd val ∨ val ∈ statA

private lemma YSpace.ext_iff {x y : YSpace} : x = y ↔ x.val = y.val := by
  cases x; cases y; simp

private def yLim {α : OmegaOne} (hα : α ∈ statA) : YSpace :=
  ⟨α, Or.inr hα⟩

private def ladderY (α : OmegaOne) (hα : α ∈ statA) (n : ℕ) : YSpace :=
  ⟨ladder α hα n, Or.inl (ladder_isSuccOrd hα n)⟩

private instance : TopologicalSpace YSpace where
  IsOpen U := ∀ (α : OmegaOne) (hα : α ∈ statA), yLim hα ∈ U →
    ∃ N : ℕ, ∀ n ≥ N, ladderY α hα n ∈ U
  isOpen_univ _ _ _ := ⟨0, fun _ _ => mem_univ _⟩
  isOpen_inter U V hU hV α hα hmem := by
    rcases hU α hα hmem.1 with ⟨N₁, hN₁⟩
    rcases hV α hα hmem.2 with ⟨N₂, hN₂⟩
    exact ⟨max N₁ N₂, fun n hn => ⟨hN₁ n ((le_max_left _ _).trans hn),
      hN₂ n ((le_max_right _ _).trans hn)⟩⟩
  isOpen_sUnion 𝒮 h𝒮 α hα hmem := by
    rcases mem_sUnion.mp hmem with ⟨U, hU𝒮, hUmem⟩
    rcases h𝒮 U hU𝒮 α hα hUmem with ⟨N, hN⟩
    exact ⟨N, fun n hn => mem_sUnion.mpr ⟨U, hU𝒮, hN n hn⟩⟩

private lemma isOpen_YSpace_iff {U : Set YSpace} :
    IsOpen U ↔ ∀ (α : OmegaOne) (hα : α ∈ statA), yLim hα ∈ U →
      ∃ N : ℕ, ∀ n ≥ N, ladderY α hα n ∈ U :=
  Iff.rfl

private def ladNbhd (α : OmegaOne) (hα : α ∈ statA) (N : ℕ) : Set YSpace :=
  {yLim hα} ∪ {y : YSpace | ∃ n ≥ N, y = ladderY α hα n}

private lemma mem_ladNbhd_self (α : OmegaOne) (hα : α ∈ statA) (N : ℕ) :
    yLim hα ∈ ladNbhd α hα N :=
  Or.inl rfl

private lemma ladNbhd_le {α : OmegaOne} {hα : α ∈ statA} {N : ℕ} {y : YSpace}
    (hy : y ∈ ladNbhd α hα N) : y.val ≤ α := by
  rcases hy with rfl | ⟨n, _, rfl⟩
  · exact le_rfl
  · exact le_of_lt (ladder_lt hα n)

private lemma isOpen_ladNbhd (α : OmegaOne) (hα : α ∈ statA) (N : ℕ) :
    IsOpen (ladNbhd α hα N) := by
  rw [isOpen_YSpace_iff]
  intro β hβ hmem
  rcases hmem with h1 | ⟨n, _, h2⟩
  · have hβα : β = α := congrArg YSpace.val h1
    subst hβα
    exact ⟨N, fun n hn => Or.inr ⟨n, hn, rfl⟩⟩
  · have hsucc : IsSuccOrd β := by
      have : β = ladder α hα n := congrArg YSpace.val h2
      rw [this]; exact ladder_isSuccOrd hα n
    exact False.elim (not_isSuccOrd_of_isLimOrd (statA_subset_limOrd hβ) hsucc)

private lemma isClosed_ladNbhd (α : OmegaOne) (hα : α ∈ statA) (N : ℕ) :
    IsClosed (ladNbhd α hα N) := by
  rw [← isOpen_compl_iff, isOpen_YSpace_iff]
  intro β hβ hmem
  have hβα : β ≠ α := fun heq => by
    subst heq; exact hmem (mem_ladNbhd_self β hβ N)
  rcases lt_or_gt_of_ne hβα with hlt | hgt
  · rcases ladder_cofinal hα hlt with ⟨M, hM⟩
    have hfin : {k : ℕ | ladder β hβ k ∈ ladder α hα '' Set.Iio M}.Finite := by
      refine Set.Finite.preimage (ladder_strictMono hβ).injective.injOn ?_
      exact (Set.finite_Iio M).image (ladder α hα)
    rcases hfin.bddAbove with ⟨K, hK⟩
    refine ⟨K + 1, fun n hn hbad => ?_⟩
    rcases hbad with h1 | ⟨m, _, h2⟩
    · have : ladder β hβ n = α := congrArg YSpace.val h1
      exact not_lt_of_ge (le_of_lt (ladder_lt hβ n)) (this ▸ hlt)
    · have hval : ladder β hβ n = ladder α hα m := congrArg YSpace.val h2
      have hmM : m < M := by
        by_contra hge
        push Not at hge
        have h1 : β < ladder α hα m := hM.trans_le ((ladder_strictMono hα).monotone hge)
        exact not_lt_of_ge (le_of_lt (ladder_lt hβ n)) (hval.symm ▸ h1)
      have hnK : n ≤ K := hK ⟨m, hmM, hval.symm⟩
      omega
  · rcases ladder_cofinal hβ hgt with ⟨M, hM⟩
    refine ⟨M, fun n hn hbad => ?_⟩
    have h1 : α < ladder β hβ n := hM.trans_le ((ladder_strictMono hβ).monotone hn)
    exact not_lt_of_ge (ladNbhd_le hbad) h1

private lemma isCompact_ladNbhd (α : OmegaOne) (hα : α ∈ statA) (N : ℕ) :
    IsCompact (ladNbhd α hα N) := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  rcases mem_iUnion.mp (hcov (mem_ladNbhd_self α hα N)) with ⟨i₀, hi₀⟩
  rcases (isOpen_YSpace_iff.mp (hU i₀)) α hα hi₀ with ⟨M, hM⟩
  have hpick : ∀ k : ℕ, k < M → ∃ i : ι, k ≥ N → ladderY α hα k ∈ U i := by
    intro k _
    by_cases hk : k ≥ N
    · rcases mem_iUnion.mp (hcov (Or.inr ⟨k, hk, rfl⟩)) with ⟨i, hi⟩
      exact ⟨i, fun _ => hi⟩
    · exact ⟨i₀, fun h => False.elim (hk h)⟩
  choose g hg using hpick
  let t : Finset ι := insert i₀ (Finset.univ.image fun k : Fin M => g k.val k.isLt)
  refine ⟨t, fun y hy => ?_⟩
  rcases hy with rfl | ⟨n, hnN, rfl⟩
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases hnM : n < M
    · refine mem_iUnion₂.mpr ⟨g n hnM, Finset.mem_insert_of_mem ?_, hg n hnM hnN⟩
      exact Finset.mem_image.mpr ⟨⟨n, hnM⟩, Finset.mem_univ _, rfl⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hM n (Nat.not_lt.mp hnM)⟩

private lemma countable_ladNbhd (α : OmegaOne) (hα : α ∈ statA) (N : ℕ) :
    (ladNbhd α hα N).Countable := by
  refine (countable_singleton (yLim hα)).union ?_
  refine (countable_range (ladderY α hα)).mono ?_
  rintro y ⟨n, _, rfl⟩
  exact ⟨n, rfl⟩

private lemma isOpen_singleton_succ {y : YSpace} (hy : IsSuccOrd y.val) :
    IsOpen ({y} : Set YSpace) := by
  rw [isOpen_YSpace_iff]
  intro α hα hmem
  have hval : α = y.val := congrArg YSpace.val hmem
  exact False.elim (not_isSuccOrd_of_isLimOrd (statA_subset_limOrd hα) (hval ▸ hy))

private lemma isClosed_singleton_YSpace (y : YSpace) :
    IsClosed ({y} : Set YSpace) := by
  rw [← isOpen_compl_iff, isOpen_YSpace_iff]
  intro α hα _
  by_cases hex : ∃ k, ladder α hα k = y.val
  · rcases hex with ⟨k, hk⟩
    refine ⟨k + 1, fun n hn hbad => ?_⟩
    have hval : ladder α hα n = y.val := congrArg YSpace.val hbad
    have hnk : n = k := (ladder_strictMono hα).injective (hval.trans hk.symm)
    omega
  · push Not at hex
    exact ⟨0, fun n _ hbad => hex n (congrArg YSpace.val hbad)⟩

private instance : T2Space YSpace where
  t2 x y hne := by
    rcases x.prop with hx | hx
    · exact ⟨{x}, {x}ᶜ, isOpen_singleton_succ hx, (isClosed_singleton_YSpace x).isOpen_compl,
        rfl, fun h => hne (mem_singleton_iff.mp h).symm, disjoint_compl_right⟩
    · rcases y.prop with hy | hy
      · exact ⟨{y}ᶜ, {y}, (isClosed_singleton_YSpace y).isOpen_compl, isOpen_singleton_succ hy,
          fun h => hne (mem_singleton_iff.mp h), rfl, disjoint_compl_left⟩
      · have hneval : x.val ≠ y.val := fun h => hne (YSpace.ext_iff.mpr h)
        have hx' : x = yLim hx := YSpace.ext_iff.mpr rfl
        have hynot : y ∉ ladNbhd x.val hx 0 := by
          intro hbad
          rcases hbad with h1 | ⟨n, _, h2⟩
          · exact hneval (congrArg YSpace.val h1).symm
          · exact not_isSuccOrd_of_isLimOrd (statA_subset_limOrd hy)
              ((congrArg YSpace.val h2) ▸ ladder_isSuccOrd hx n)
        exact ⟨ladNbhd x.val hx 0, (ladNbhd x.val hx 0)ᶜ,
          isOpen_ladNbhd x.val hx 0, (isClosed_ladNbhd x.val hx 0).isOpen_compl,
          Or.inl hx', hynot, disjoint_compl_right⟩

open Classical in
private def yBasis (x : YSpace) (N : ℕ) : Set YSpace :=
  if hx : x.val ∈ statA then ladNbhd x.val hx N else {x}

private lemma mem_yBasis (x : YSpace) (N : ℕ) : x ∈ yBasis x N := by
  unfold yBasis
  split_ifs with hx
  · exact Or.inl (YSpace.ext_iff.mpr rfl)
  · rfl

private lemma isOpen_yBasis (x : YSpace) (N : ℕ) : IsOpen (yBasis x N) := by
  unfold yBasis
  split_ifs with hx
  · exact isOpen_ladNbhd x.val hx N
  · exact isOpen_singleton_succ (x.prop.resolve_right hx)

private lemma isCompact_yBasis (x : YSpace) (N : ℕ) : IsCompact (yBasis x N) := by
  unfold yBasis
  split_ifs with hx
  · exact isCompact_ladNbhd x.val hx N
  · exact isCompact_singleton

private lemma yBasis_hasBasis (x : YSpace) :
    (𝓝 x).HasBasis (fun _ : ℕ => True) (yBasis x) := by
  rw [hasBasis_iff]
  intro s
  constructor
  · intro hs
    rcases mem_nhds_iff.mp hs with ⟨U, hUs, hUopen, hxU⟩
    by_cases hx : x.val ∈ statA
    · have hx' : yLim hx ∈ U := by
        have heq : yLim hx = x := YSpace.ext_iff.mpr rfl
        rw [heq]
        exact hxU
      rcases (isOpen_YSpace_iff.mp hUopen) x.val hx hx' with ⟨N, hN⟩
      refine ⟨N, trivial, fun y hy => hUs ?_⟩
      simp only [yBasis, hx, ↓reduceDIte] at hy
      rcases hy with rfl | ⟨n, hn, rfl⟩
      · exact hx'
      · exact hN n hn
    · refine ⟨0, trivial, fun y hy => hUs ?_⟩
      simp only [yBasis, hx, ↓reduceDIte] at hy
      rw [mem_singleton_iff.mp hy]
      exact hxU
  · rintro ⟨N, _, hsub⟩
    exact Filter.mem_of_superset ((isOpen_yBasis x N).mem_nhds (mem_yBasis x N)) hsub

private instance : LocallyCompactSpace YSpace :=
  LocallyCompactSpace.of_hasBasis yBasis_hasBasis (fun x N _ => isCompact_yBasis x N)

private lemma isCompact_YSpace_cover {K : Set YSpace} (hK : IsCompact K) :
    ∃ t : Finset YSpace, K ⊆ ⋃ y ∈ t, yBasis y 0 := by
  refine hK.elim_finite_subcover (fun y : YSpace => yBasis y 0) (fun y => isOpen_yBasis y 0) ?_
  intro y _
  exact mem_iUnion.mpr ⟨y, mem_yBasis y 0⟩

private lemma isCompact_YSpace_finite_statA {K : Set YSpace} (hK : IsCompact K) :
    {y : YSpace | y ∈ K ∧ y.val ∈ statA}.Finite := by
  rcases isCompact_YSpace_cover hK with ⟨t, ht⟩
  refine t.finite_toSet.subset ?_
  rintro y ⟨hyK, hyA⟩
  rcases mem_iUnion₂.mp (ht hyK) with ⟨z, hzt, hyz⟩
  have hyz_eq : y = z := by
    unfold yBasis at hyz
    split_ifs at hyz with hz
    · rcases hyz with h1 | ⟨n, _, h2⟩
      · exact h1.trans (YSpace.ext_iff.mpr rfl)
      · exact False.elim (not_isSuccOrd_of_isLimOrd (statA_subset_limOrd hyA)
          ((congrArg YSpace.val h2) ▸ ladder_isSuccOrd hz n))
    · exact mem_singleton_iff.mp hyz
  exact hyz_eq ▸ hzt

private lemma isCompact_YSpace_bddAbove {K : Set YSpace} (hK : IsCompact K) :
    ∃ δ : OmegaOne, ∀ y ∈ K, y.val < δ := by
  rcases isCompact_YSpace_cover hK with ⟨t, ht⟩
  have hcnt : K.Countable := by
    refine (t.countable_toSet.biUnion fun y _ => ?_).mono ht
    unfold yBasis
    split_ifs with hy
    · exact countable_ladNbhd y.val hy 0
    · exact countable_singleton y
  rcases OmegaOne.bddAbove_of_countable (hcnt.image YSpace.val) with ⟨M, hM⟩
  exact ⟨Order.succ M, fun y hy => (hM ⟨y, hy, rfl⟩).trans_lt (Order.lt_succ M)⟩

/-- Sokolov's compactum `K_A = OnePoint Y_A`. -/
private abbrev KSpace : Type := OnePoint YSpace

private lemma onePoint_cases (z : KSpace) :
    z = OnePoint.infty ∨ ∃ y : YSpace, z = OnePoint.some y := by
  induction z using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe y => exact Or.inr ⟨y, rfl⟩

private lemma mem_closure_infty_iff {T : Set YSpace} :
    (OnePoint.infty : KSpace) ∈ closure (OnePoint.some '' T) ↔
      ∀ K : Set YSpace, IsCompact K → ¬ T ⊆ K := by
  rw [mem_closure_iff]
  constructor
  · intro h K hK hsub
    have hopen : IsOpen ((OnePoint.some '' K)ᶜ : Set KSpace) :=
      OnePoint.isOpen_compl_image_coe.mpr ⟨hK.isClosed, hK⟩
    have hinf : (OnePoint.infty : KSpace) ∈ (OnePoint.some '' K)ᶜ := by
      rintro ⟨y, _, hy⟩; cases hy
    rcases h _ hopen hinf with ⟨z, hz1, y, hyT, rfl⟩
    exact hz1 ⟨y, hsub hyT, rfl⟩
  · intro h U hU hinf
    have hK := (OnePoint.isOpen_iff_of_mem hinf).mp hU
    have hnot : ¬ T ⊆ (OnePoint.some ⁻¹' U)ᶜ := h _ hK.2
    rw [not_subset] at hnot
    rcases hnot with ⟨y, hyT, hyU⟩
    rw [mem_compl_iff, not_not] at hyU
    exact ⟨OnePoint.some y, hyU, y, hyT, rfl⟩

/-! ### 3. Proof of `¬ CorsonCompactSpace KSpace` -/

private lemma not_corsonCompactSpace_KSpace : ¬ CorsonCompactSpace KSpace := by
  classical
  intro hCorson
  rcases hCorson.out with ⟨_, _, Γ, e, he, hsupp⟩
  let e' : KSpace → (Γ → ℝ) := fun x γ => e x γ - e OnePoint.infty γ
  have he'_cont : Continuous e' :=
    continuous_pi fun γ => ((continuous_apply γ).comp he.continuous).sub continuous_const
  have he'_inj : Function.Injective e' := by
    intro x y hxy
    apply he.injective
    funext γ
    have hγ := congrFun hxy γ
    dsimp only [e'] at hγ
    linarith
  have he'_inf : ∀ γ, e' OnePoint.infty γ = 0 := fun γ => sub_self _
  have he'_supp : ∀ x : KSpace, {γ : Γ | e' x γ ≠ 0}.Countable := by
    intro x
    refine ((hsupp x).union (hsupp OnePoint.infty)).mono ?_
    intro γ hγ
    by_contra hboth
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hboth
    have : e' x γ = 0 := by simp [e', hboth.1, hboth.2]
    exact hγ this
  have hpick : ∀ (α : OmegaOne) (hα : α ∈ statA),
      ∃ (γ : Γ) (N : ℕ), e' (OnePoint.some (yLim hα)) γ ≠ 0 ∧
        e' (OnePoint.some (ladderY α hα N)) γ ≠ 0 := by
    intro α hα
    have hne : e' (OnePoint.some (yLim hα)) ≠ e' OnePoint.infty := fun h => by
      have := he'_inj h; cases this
    have hexγ : ∃ γ : Γ, e' (OnePoint.some (yLim hα)) γ ≠ 0 := by
      by_contra hall
      push Not at hall
      apply hne
      funext γ
      rw [hall γ, he'_inf γ]
    rcases hexγ with ⟨γ, hγ⟩
    have hopen : IsOpen {y : YSpace | e' (OnePoint.some y) γ ≠ 0} := by
      have hcont : Continuous (fun y : YSpace => e' (OnePoint.some y) γ) :=
        (continuous_apply γ).comp (he'_cont.comp OnePoint.continuous_coe)
      exact isOpen_ne.preimage hcont
    rcases (isOpen_YSpace_iff.mp hopen) α hα hγ with ⟨N, hN⟩
    exact ⟨γ, N, hγ, hN N le_rfl⟩
  let γChoice : ∀ (α : OmegaOne) (hα : α ∈ statA), Γ := fun α hα =>
    Classical.choose (hpick α hα)
  let NChoice : ∀ (α : OmegaOne) (hα : α ∈ statA), ℕ := fun α hα =>
    Classical.choose (Classical.choose_spec (hpick α hα))
  have hγ_ne : ∀ (α : OmegaOne) (hα : α ∈ statA),
      e' (OnePoint.some (yLim hα)) (γChoice α hα) ≠ 0 := fun α hα =>
    (Classical.choose_spec (Classical.choose_spec (hpick α hα))).1
  have hN_ne : ∀ (α : OmegaOne) (hα : α ∈ statA),
      e' (OnePoint.some (ladderY α hα (NChoice α hα))) (γChoice α hα) ≠ 0 := fun α hα =>
    (Classical.choose_spec (Classical.choose_spec (hpick α hα))).2
  let g : OmegaOne → OmegaOne := fun α =>
    if hα : α ∈ statA then ladder α hα (NChoice α hα) else ⊥
  have hreg : ∀ α ∈ statA, g α < α := by
    intro α hα
    simp only [g, hα, ↓reduceDIte]
    exact ladder_lt hα (NChoice α hα)
  rcases fodor_lemma isStationary_statA hreg with ⟨βstar, hS1⟩
  let S1 : Set OmegaOne := {α ∈ statA | g α = βstar}
  have hS1_unc : ¬ S1.Countable := stationary_uncountable hS1
  have hS1_ne : S1.Nonempty := by
    by_contra hempty
    exact hS1_unc ((Set.not_nonempty_iff_eq_empty.mp hempty) ▸ countable_empty)
  rcases hS1_ne with ⟨α₀, hα₀A, hα₀eq⟩
  have hβstar_succ : IsSuccOrd βstar := by
    have : ladder α₀ hα₀A (NChoice α₀ hα₀A) = βstar := by
      simpa only [g, hα₀A, ↓reduceDIte] using hα₀eq
    rw [← this]
    exact ladder_isSuccOrd hα₀A (NChoice α₀ hα₀A)
  let ystar : KSpace := OnePoint.some ⟨βstar, Or.inl hβstar_succ⟩
  let suppStar : Set Γ := {γ : Γ | e' ystar γ ≠ 0}
  have hsuppStar_cnt : suppStar.Countable := he'_supp ystar
  have hS1_sub : S1 ⊆ ⋃ p : suppStar × ℕ,
      {α : OmegaOne | ∃ hα : α ∈ statA, α ∈ S1 ∧ γChoice α hα = p.1.val ∧
        (1 : ℝ) / ((p.2 : ℝ) + 1) < |e' (OnePoint.some (yLim hα)) p.1.val|} := by
    intro α hαS1
    have hαA : α ∈ statA := hαS1.1
    have hladeq : ladder α hαA (NChoice α hαA) = βstar := by
      simpa only [g, hαA, ↓reduceDIte] using hαS1.2
    have hys : OnePoint.some (ladderY α hαA (NChoice α hαA)) = ystar := by
      congr 1
      exact YSpace.ext_iff.mpr hladeq
    have hγmem : γChoice α hαA ∈ suppStar := by
      change e' ystar (γChoice α hαA) ≠ 0
      rw [← hys]
      exact hN_ne α hαA
    have hpos : 0 < |e' (OnePoint.some (yLim hαA)) (γChoice α hαA)| :=
      abs_pos.mpr (hγ_ne α hαA)
    rcases exists_nat_one_div_lt hpos with ⟨k, hk⟩
    exact mem_iUnion.mpr ⟨(⟨γChoice α hαA, hγmem⟩, k), hαA, hαS1, rfl, hk⟩
  have hcnt_idx : Countable (suppStar × ℕ) := by
    have : Countable suppStar := hsuppStar_cnt.to_subtype
    infer_instance
  have hex_p : ∃ p : suppStar × ℕ,
      ¬ ({α : OmegaOne | ∃ hα : α ∈ statA, α ∈ S1 ∧ γChoice α hα = p.1.val ∧
        (1 : ℝ) / ((p.2 : ℝ) + 1) < |e' (OnePoint.some (yLim hα)) p.1.val|}).Countable := by
    by_contra hall
    push Not at hall
    exact hS1_unc ((countable_iUnion hall).mono hS1_sub)
  rcases hex_p with ⟨⟨⟨γstar, _⟩, kstar⟩, hS2_unc⟩
  let S2 : Set OmegaOne := {α : OmegaOne | ∃ hα : α ∈ statA, α ∈ S1 ∧ γChoice α hα = γstar ∧
    (1 : ℝ) / ((kstar : ℝ) + 1) < |e' (OnePoint.some (yLim hα)) γstar|}
  let T : Set YSpace := {y : YSpace | y.val ∈ S2}
  have hT_inf : T.Infinite := by
    intro hfin
    apply hS2_unc
    change S2.Countable
    have himg : S2 = YSpace.val '' T := by
      ext α
      constructor
      · intro hα
        exact ⟨yLim hα.1, hα, rfl⟩
      · rintro ⟨y, hy, rfl⟩
        exact hy
    rw [himg]
    exact (hfin.image YSpace.val).countable
  have hinf_clos : (OnePoint.infty : KSpace) ∈ closure (OnePoint.some '' T) := by
    rw [mem_closure_infty_iff]
    intro K hK hsub
    have hT_sub : T ⊆ {y : YSpace | y ∈ K ∧ y.val ∈ statA} := fun y hy => ⟨hsub hy, hy.1⟩
    exact hT_inf ((isCompact_YSpace_finite_statA hK).subset hT_sub)
  have hopen_nbhd : IsOpen {x : KSpace | |e' x γstar| < (1 : ℝ) / ((kstar : ℝ) + 1)} := by
    have hcont : Continuous (fun x : KSpace => |e' x γstar|) :=
      continuous_abs.comp ((continuous_apply γstar).comp he'_cont)
    exact isOpen_Iio.preimage hcont
  have hinf_in : (OnePoint.infty : KSpace) ∈
      {x : KSpace | |e' x γstar| < (1 : ℝ) / ((kstar : ℝ) + 1)} := by
    simp only [mem_ofPred_eq, he'_inf, abs_zero]
    positivity
  rcases (mem_closure_iff.mp hinf_clos) _ hopen_nbhd hinf_in with ⟨_, hlt, y, hyT, rfl⟩
  rcases hyT with ⟨hαA, _, _, hgt⟩
  have hy_eq : y = yLim hαA := YSpace.ext_iff.mpr rfl
  rw [hy_eq] at hlt
  exact not_lt_of_ge (le_of_lt hgt) hlt

/-! ### 4. Sokolov's class `InSokolovClass` and preservation under `CpSpace` -/

private def HasCountableNetwork (X : Type) [TopologicalSpace X] : Prop :=
  ∃ 𝒩 : Set (Set X), 𝒩.Countable ∧
    ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ B ∈ 𝒩, x ∈ B ∧ B ⊆ U

private lemma hasCountableNetwork_of_countable (X : Type) [TopologicalSpace X] [Countable X] :
    HasCountableNetwork X := by
  refine ⟨range (fun x : X => ({x} : Set X)), countable_range _, fun U _ x hx => ?_⟩
  exact ⟨{x}, ⟨x, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩

private lemma hasCountableNetwork_of_continuous_surj {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : Continuous f) (hsurj : Function.Surjective f) (hX : HasCountableNetwork X) :
    HasCountableNetwork Y := by
  rcases hX with ⟨𝒩, h𝒩_cnt, h𝒩⟩
  refine ⟨(fun B => f '' B) '' 𝒩, h𝒩_cnt.image _, fun U hU y hy => ?_⟩
  rcases hsurj y with ⟨x, rfl⟩
  rcases h𝒩 (f ⁻¹' U) (hU.preimage hf) x hy with ⟨B, hB𝒩, hxB, hBU⟩
  exact ⟨f '' B, ⟨B, hB𝒩, rfl⟩, ⟨x, hxB, rfl⟩, image_subset_iff.mpr hBU⟩

private lemma hasCountableNetwork_pi_fin {X : Type} [TopologicalSpace X]
    (hX : HasCountableNetwork X) (m : ℕ) : HasCountableNetwork (Fin m → X) := by
  rcases hX with ⟨𝒩, h𝒩_cnt, h𝒩⟩
  have : Countable 𝒩 := h𝒩_cnt.to_subtype
  let mkSet : (Fin m → 𝒩) → Set (Fin m → X) := fun B => {x | ∀ i, x i ∈ (B i).val}
  refine ⟨range mkSet, countable_range mkSet, fun U hU x hx => ?_⟩
  rcases isOpen_pi_iff.mp hU x hx with ⟨I, t, ht, hsub⟩
  have hpick : ∀ i : Fin m, ∃ B : 𝒩, x i ∈ B.val ∧ (i ∈ I → B.val ⊆ t i) := by
    intro i
    by_cases hi : i ∈ I
    · rcases h𝒩 (t i) (ht i hi).1 (x i) (ht i hi).2 with ⟨B, hB𝒩, hxiB, hBV⟩
      exact ⟨⟨B, hB𝒩⟩, hxiB, fun _ => hBV⟩
    · rcases h𝒩 univ isOpen_univ (x i) trivial with ⟨B, hB𝒩, hxiB, _⟩
      exact ⟨⟨B, hB𝒩⟩, hxiB, fun h => False.elim (hi h)⟩
  choose B hB1 hB2 using hpick
  refine ⟨mkSet B, ⟨B, rfl⟩, hB1, fun y hy => hsub ?_⟩
  intro i hi
  exact hB2 i hi (hy i)

private lemma hasCountableNetwork_cpSpace {X : Type} [TopologicalSpace X]
    (hX : HasCountableNetwork X) : HasCountableNetwork (CpSpace X) := by
  classical
  rcases hX with ⟨𝒩, h𝒩_cnt, h𝒩⟩
  have : Countable 𝒩 := h𝒩_cnt.to_subtype
  let mkSet : Finset (𝒩 × (ℚ × ℚ)) → Set (CpSpace X) := fun L =>
    {f : CpSpace X | ∀ p ∈ L, f.val '' p.1.val ⊆ Ioo (p.2.1 : ℝ) (p.2.2 : ℝ)}
  refine ⟨range mkSet, countable_range mkSet, fun U hU f hf => ?_⟩
  rcases isOpen_induced_iff.mp hU with ⟨W, hWopen, hWU⟩
  have hfW : f.val ∈ W := by rw [← hWU] at hf; exact hf
  rcases isOpen_pi_iff.mp hWopen f.val hfW with ⟨S, t, ht, hsub⟩
  have hpick : ∀ x ∈ S, ∃ p : 𝒩 × (ℚ × ℚ),
      x ∈ p.1.val ∧ f.val '' p.1.val ⊆ Ioo (p.2.1 : ℝ) (p.2.2 : ℝ) ∧
        Ioo (p.2.1 : ℝ) (p.2.2 : ℝ) ⊆ t x := by
    intro x hxS
    rcases Metric.isOpen_iff.mp (ht x hxS).1 (f.val x) (ht x hxS).2 with ⟨ε, hε, hball⟩
    rcases exists_rat_btwn (sub_lt_self (f.val x) hε) with ⟨q₁, hq₁_lo, hq₁_hi⟩
    rcases exists_rat_btwn (lt_add_of_pos_right (f.val x) hε) with ⟨q₂, hq₂_lo, hq₂_hi⟩
    have hIoo_sub : Ioo (q₁ : ℝ) (q₂ : ℝ) ⊆ t x := fun r ⟨hr1, hr2⟩ => by
      apply hball
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith
    have hpre_open : IsOpen (f.val ⁻¹' Ioo (q₁ : ℝ) (q₂ : ℝ)) :=
      isOpen_Ioo.preimage f.property
    rcases h𝒩 _ hpre_open x ⟨hq₁_hi, hq₂_lo⟩ with ⟨B, hB𝒩, hxB, hBsub⟩
    exact ⟨(⟨B, hB𝒩⟩, (q₁, q₂)), hxB, image_subset_iff.mpr hBsub, hIoo_sub⟩
  let pickPair : X → 𝒩 × (ℚ × ℚ) := fun x =>
    if hx : x ∈ S then Classical.choose (hpick x hx)
    else (⟨Classical.choose (h𝒩 univ isOpen_univ x trivial),
      (Classical.choose_spec (h𝒩 univ isOpen_univ x trivial)).1⟩, (0, 0))
  let L : Finset (𝒩 × (ℚ × ℚ)) := S.image pickPair
  refine ⟨mkSet L, ⟨L, rfl⟩, ?_, ?_⟩
  · intro p hp
    rcases Finset.mem_image.mp hp with ⟨x, hxS, rfl⟩
    simp only [pickPair, hxS, ↓reduceDIte]
    exact (Classical.choose_spec (hpick x hxS)).2.1
  · intro g hg
    rw [← hWU]
    apply hsub
    intro x hxS
    have hxS' : x ∈ S := Finset.mem_coe.mp hxS
    have hpL : pickPair x ∈ L := Finset.mem_image.mpr ⟨x, hxS', rfl⟩
    have hspec := Classical.choose_spec (hpick x hxS')
    have hge := hg (pickPair x) hpL
    simp only [pickPair, hxS', ↓reduceDIte] at hge
    exact hspec.2.2 (hge ⟨x, hspec.1, rfl⟩)

private lemma isLindelof_of_hasCountableNetwork {X : Type} [TopologicalSpace X]
    (hX : HasCountableNetwork X) : LindelofSpace X := by
  refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U hU hcov
  rcases hX with ⟨𝒩, h𝒩_cnt, h𝒩⟩
  let 𝒩₀ : Set (Set X) := {B ∈ 𝒩 | ∃ i : ι, B ⊆ U i}
  have h𝒩₀_cnt : 𝒩₀.Countable := h𝒩_cnt.mono fun _ h => h.1
  let pickIdx : 𝒩₀ → ι := fun B => Classical.choose B.property.2
  have hpickIdx : ∀ B : 𝒩₀, B.val ⊆ U (pickIdx B) := fun B =>
    Classical.choose_spec B.property.2
  have : Countable 𝒩₀ := h𝒩₀_cnt.to_subtype
  refine ⟨range pickIdx, countable_range pickIdx, fun x _ => ?_⟩
  rcases mem_iUnion.mp (hcov (mem_univ x)) with ⟨i₀, hi₀⟩
  rcases h𝒩 (U i₀) (hU i₀) x hi₀ with ⟨B, hB𝒩, hxB, hBU⟩
  have hB0 : B ∈ 𝒩₀ := ⟨hB𝒩, i₀, hBU⟩
  exact mem_iUnion₂.mpr ⟨pickIdx ⟨B, hB0⟩, ⟨⟨B, hB0⟩, rfl⟩, hpickIdx ⟨B, hB0⟩ hxB⟩

private lemma lindelofSpace_of_continuous_surj {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : Continuous f) (hsurj : Function.Surjective f) [LindelofSpace X] :
    LindelofSpace Y := by
  refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U hU hcov
  have hcovX : (univ : Set X) ⊆ ⋃ i, f ⁻¹' U i := fun x _ => by
    rcases mem_iUnion.mp (hcov (mem_univ (f x))) with ⟨i, hi⟩
    exact mem_iUnion.mpr ⟨i, hi⟩
  rcases isLindelof_iff_countable_subcover.mp (isLindelof_univ (X := X))
    (fun i => f ⁻¹' U i) (fun i => (hU i).preimage hf) hcovX with ⟨s, hscnt, hscov⟩
  refine ⟨s, hscnt, fun y _ => ?_⟩
  rcases hsurj y with ⟨x, rfl⟩
  rcases mem_iUnion₂.mp (hscov (mem_univ x)) with ⟨i, his, hxi⟩
  exact mem_iUnion₂.mpr ⟨i, his, hxi⟩

private def HasCountableTightness (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (A : Set X) (x : X), x ∈ closure A → ∃ C : Set X, C ⊆ A ∧ C.Countable ∧ x ∈ closure C

private lemma hasCountableTightness_of_homeomorph {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) (hX : HasCountableTightness X) :
    HasCountableTightness Y := by
  intro A y hy
  have hx : e.symm y ∈ closure (e ⁻¹' A) := by
    have : e.symm '' closure A = closure (e.symm '' A) := e.symm.image_closure A
    have hmem : e.symm y ∈ closure (e.symm '' A) := this ▸ ⟨y, hy, rfl⟩
    have heq : e.symm '' A = e ⁻¹' A := by
      ext z
      simp only [mem_image, mem_preimage]
      constructor
      · rintro ⟨w, hw, rfl⟩; simpa using hw
      · intro hz; exact ⟨e z, hz, e.symm_apply_apply z⟩
    exact heq ▸ hmem
  rcases hX (e ⁻¹' A) (e.symm y) hx with ⟨C, hCA, hCcnt, hxC⟩
  refine ⟨e '' C, image_subset_iff.mpr hCA, hCcnt.image e, ?_⟩
  have hmem : e (e.symm y) ∈ e '' closure C := ⟨e.symm y, hxC, rfl⟩
  rw [e.apply_symm_apply, e.image_closure] at hmem
  exact hmem

/-- Sokolov's class of spaces preserved under `CpSpace`. -/
private structure InSokolovClass (X : Type) [TopologicalSpace X] : Prop where
  lindelof_pow : ∀ m : ℕ, LindelofSpace (Fin m → X)
  tight_pow : ∀ m : ℕ, HasCountableTightness (Fin m → X)
  exists_retraction : ∀ (d : ℕ → ℕ) (F : ∀ n : ℕ, Set (Fin (d n) → X)),
    (∀ n, IsClosed (F n)) →
    ∃ r : X → X, Continuous r ∧ (∀ x, r (r x) = r x) ∧
      HasCountableNetwork (range r) ∧
      ∀ n, ∀ x ∈ F n, (r ∘ x) ∈ F n

private lemma lindelofSpace_of_inSokolovClass {X : Type} [TopologicalSpace X]
    (hX : InSokolovClass X) : LindelofSpace X := by
  have : LindelofSpace (Fin 1 → X) := hX.lindelof_pow 1
  exact lindelofSpace_of_continuous_surj (Homeomorph.funUnique (Fin 1) X).continuous
    (Homeomorph.funUnique (Fin 1) X).surjective

private lemma inSokolovClass_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : InSokolovClass X) : InSokolovClass Y where
  lindelof_pow m := by
    have : LindelofSpace (Fin m → X) := hX.lindelof_pow m
    let em : (Fin m → X) ≃ₜ (Fin m → Y) := Homeomorph.piCongrRight fun _ => e
    exact lindelofSpace_of_continuous_surj em.continuous em.surjective
  tight_pow m := by
    let em : (Fin m → X) ≃ₜ (Fin m → Y) := Homeomorph.piCongrRight fun _ => e
    exact hasCountableTightness_of_homeomorph em (hX.tight_pow m)
  exists_retraction d F hF := by
    let F' : ∀ n : ℕ, Set (Fin (d n) → X) := fun n => (fun x => e ∘ x) ⁻¹' F n
    have hF' : ∀ n, IsClosed (F' n) := fun n =>
      (hF n).preimage (continuous_pi fun i => e.continuous.comp (continuous_apply i))
    rcases hX.exists_retraction d F' hF' with ⟨r, hr_cont, hr_idem, hr_net, hr_pres⟩
    let r' : Y → Y := fun y => e (r (e.symm y))
    have hr'_cont : Continuous r' := e.continuous.comp (hr_cont.comp e.symm.continuous)
    have hr'_idem : ∀ y, r' (r' y) = r' y := fun y => by
      simp only [r', e.symm_apply_apply, hr_idem]
    have hr'_net : HasCountableNetwork (range r') := by
      let φ : range r → range r' := fun z =>
        ⟨e z.val, by
          rcases z.property with ⟨x, hx⟩
          exact ⟨e x, by simp only [r', e.symm_apply_apply, hx]⟩⟩
      have hφ_cont : Continuous φ :=
        (e.continuous.comp continuous_subtypeVal).subtype_mk _
      have hφ_surj : Function.Surjective φ := by
        rintro ⟨_, y, rfl⟩
        exact ⟨⟨r (e.symm y), ⟨e.symm y, rfl⟩⟩, rfl⟩
      exact hasCountableNetwork_of_continuous_surj hφ_cont hφ_surj hr_net
    refine ⟨r', hr'_cont, hr'_idem, hr'_net, fun n y hy => ?_⟩
    have hy' : e.symm ∘ y ∈ F' n := by
      change e ∘ (e.symm ∘ y) ∈ F n
      have heq : e ∘ (e.symm ∘ y) = y := funext fun i => e.apply_symm_apply (y i)
      rw [heq]
      exact hy
    exact hr_pres n (e.symm ∘ y) hy'

/-- Basic rational box in `Fin m → CpSpace X`. -/
private def cpBox {X : Type} [TopologicalSpace X] {m d : ℕ}
    (x : Fin d → X) (I : Fin m → Fin d → ℚ × ℚ) : Set (Fin m → CpSpace X) :=
  {f | ∀ (j : Fin m) (l : Fin d), (f j).val (x l) ∈ Ioo ((I j l).1 : ℝ) ((I j l).2 : ℝ)}

private lemma isOpen_cpBox {X : Type} [TopologicalSpace X] {m d : ℕ}
    (x : Fin d → X) (I : Fin m → Fin d → ℚ × ℚ) : IsOpen (cpBox x I) := by
  have heq : cpBox x I = ⋂ j : Fin m, ⋂ l : Fin d,
      (fun f : Fin m → CpSpace X => (f j).val (x l)) ⁻¹' Ioo ((I j l).1 : ℝ) ((I j l).2 : ℝ) := by
    ext f; simp [cpBox]
  rw [heq]
  refine isOpen_iInter_of_finite fun j => isOpen_iInter_of_finite fun l => ?_
  have hcont : Continuous (fun f : Fin m → CpSpace X => (f j).val (x l)) :=
    (continuous_apply (x l)).comp (continuous_subtypeVal.comp (continuous_apply j))
  exact isOpen_Ioo.preimage hcont

private lemma exists_cpBox_subset {X : Type} [TopologicalSpace X] {m : ℕ}
    {U : Set (Fin m → CpSpace X)} (hU : IsOpen U) {f : Fin m → CpSpace X} (hf : f ∈ U) :
    ∃ (d : ℕ) (x : Fin d → X) (I : Fin m → Fin d → ℚ × ℚ), f ∈ cpBox x I ∧ cpBox x I ⊆ U := by
  classical
  rcases isOpen_pi_iff.mp hU f hf with ⟨J, t, ht, hsub⟩
  have hcoord : ∀ j : Fin m, ∃ (S : Finset X) (ε : ℝ), 0 < ε ∧
      ∀ g : CpSpace X, (∀ x ∈ S, |g.val x - (f j).val x| < ε) → (j ∈ J → g ∈ t j) := by
    intro j
    by_cases hj : j ∈ J
    · rcases isOpen_induced_iff.mp (ht j hj).1 with ⟨W, hWopen, hWt⟩
      have hfjW : (f j).val ∈ W := by
        have h := (ht j hj).2
        rw [← hWt] at h
        exact h
      rcases isOpen_pi_iff.mp hWopen (f j).val hfjW with ⟨S, u, hu, hKsub⟩
      have hKball : ∀ x ∈ S, ∃ ε : ℝ, 0 < ε ∧ Metric.ball ((f j).val x) ε ⊆ u x := fun x hx =>
        Metric.isOpen_iff.mp (hu x hx).1 ((f j).val x) (hu x hx).2
      by_cases hSne : S.Nonempty
      · let εf : X → ℝ := fun x => if hx : x ∈ S then Classical.choose (hKball x hx) else 1
        let ε : ℝ := S.inf' hSne εf
        have hε_pos : 0 < ε := by
          rw [Finset.lt_inf'_iff]
          intro x hxS
          simp only [εf, hxS, ↓reduceDIte]
          exact (Classical.choose_spec (hKball x hxS)).1
        refine ⟨S, ε, hε_pos, fun g hg _ => ?_⟩
        rw [← hWt]
        apply hKsub
        intro x hxS
        have hxS' : x ∈ S := Finset.mem_coe.mp hxS
        have hle : ε ≤ εf x := Finset.inf'_le εf hxS'
        have hspec := Classical.choose_spec (hKball x hxS')
        apply hspec.2
        rw [Metric.mem_ball, Real.dist_eq]
        have h1 : |g.val x - (f j).val x| < ε := hg x hxS'
        have h2 : εf x = Classical.choose (hKball x hxS') := by simp only [εf, hxS', ↓reduceDIte]
        linarith
      · refine ⟨∅, 1, zero_lt_one, fun g _ _ => ?_⟩
        rw [← hWt]
        apply hKsub
        intro x hxS
        exact False.elim (hSne ⟨x, Finset.mem_coe.mp hxS⟩)
    · exact ⟨∅, 1, zero_lt_one, fun _ _ h => False.elim (hj h)⟩
  choose S ε hε hS using hcoord
  let Sall : Finset X := Finset.univ.biUnion S
  let d : ℕ := Sall.card
  let x : Fin d → X := fun l => (Sall.equivFin.symm l).val
  have hI : ∀ (j : Fin m) (l : Fin d), ∃ q : ℚ × ℚ,
      (f j).val (x l) ∈ Ioo (q.1 : ℝ) (q.2 : ℝ) ∧
        ∀ r ∈ Ioo (q.1 : ℝ) (q.2 : ℝ), |r - (f j).val (x l)| < ε j := by
    intro j l
    rcases exists_rat_btwn (sub_lt_self ((f j).val (x l)) (hε j)) with ⟨q₁, hq₁_lo, hq₁_hi⟩
    rcases exists_rat_btwn (lt_add_of_pos_right ((f j).val (x l)) (hε j)) with ⟨q₂, hq₂_lo, hq₂_hi⟩
    refine ⟨(q₁, q₂), ⟨hq₁_hi, hq₂_lo⟩, fun r ⟨hr1, hr2⟩ => ?_⟩
    rw [abs_lt]
    constructor <;> linarith
  choose I hI_mem hI_lt using hI
  refine ⟨d, x, I, hI_mem, fun g hg => hsub fun j hj => ?_⟩
  refine hS j (g j) (fun y hyS => ?_) hj
  have hyAll : y ∈ Sall := Finset.mem_biUnion.mpr ⟨j, Finset.mem_univ j, hyS⟩
  let l : Fin d := Sall.equivFin ⟨y, hyAll⟩
  have hxl : x l = y := by
    dsimp only [x, l]
    simp
  rw [← hxl]
  exact hI_lt j l _ (hg j l)

private def dualRetract {X : Type} [TopologicalSpace X] (r : X → X) (hr : Continuous r) :
    CpSpace X → CpSpace X :=
  fun f => ⟨f.val ∘ r, f.property.comp hr⟩

private lemma continuous_dualRetract {X : Type} [TopologicalSpace X] (r : X → X)
    (hr : Continuous r) : Continuous (dualRetract r hr) := by
  refine Continuous.subtype_mk ?_ _
  exact continuous_pi fun x => (continuous_apply (r x)).comp continuous_subtypeVal

private lemma dualRetract_idem {X : Type} [TopologicalSpace X] {r : X → X}
    (hr : Continuous r) (hidem : ∀ x, r (r x) = r x) (f : CpSpace X) :
    dualRetract r hr (dualRetract r hr f) = dualRetract r hr f :=
  Subtype.ext (funext fun x => congrArg f.val (hidem x))

private lemma hasCountableNetwork_range_dualRetract {X : Type} [TopologicalSpace X]
    {r : X → X} (hr : Continuous r) (hidem : ∀ x, r (r x) = r x)
    (hnet : HasCountableNetwork (range r)) :
    HasCountableNetwork (range (dualRetract r hr)) := by
  have hcp_net : HasCountableNetwork (CpSpace (range r)) := hasCountableNetwork_cpSpace hnet
  let Φ : CpSpace (range r) → range (dualRetract r hr) := fun g =>
    ⟨⟨fun x => g.val ⟨r x, ⟨x, rfl⟩⟩, g.property.comp (hr.subtype_mk _)⟩, by
      refine ⟨⟨fun x => g.val ⟨r x, ⟨x, rfl⟩⟩, g.property.comp (hr.subtype_mk _)⟩, ?_⟩
      apply Subtype.ext
      funext x
      change g.val ⟨r (r x), _⟩ = g.val ⟨r x, _⟩
      exact congrArg g.val (Subtype.ext (hidem x))⟩
  have hΦ_cont : Continuous Φ := by
    refine Continuous.subtype_mk ?_ _
    refine Continuous.subtype_mk ?_ _
    exact continuous_pi fun x =>
      (continuous_apply (⟨r x, ⟨x, rfl⟩⟩ : range r)).comp continuous_subtypeVal
  have hΦ_surj : Function.Surjective Φ := by
    rintro ⟨_, f, rfl⟩
    refine ⟨⟨fun y => f.val y.val, f.property.comp continuous_subtypeVal⟩, ?_⟩
    apply Subtype.ext
    apply Subtype.ext
    funext x
    rfl
  exact hasCountableNetwork_of_continuous_surj hΦ_cont hΦ_surj hcp_net

/-- Arhangel'skii–Pytkeev countable tightness for finite powers of `CpSpace X`. -/
private lemma hasCountableTightness_pi_fin_cpSpace {X : Type} [TopologicalSpace X]
    (hX : InSokolovClass X) (m : ℕ) : HasCountableTightness (Fin m → CpSpace X) := by
  intro A f hf
  let U : ∀ (k n : ℕ), A → Set (Fin k → X) := fun k n g =>
    {x : Fin k → X | ∀ (j : Fin k) (i : Fin m),
      |(g.val i).val (x j) - (f i).val (x j)| < (1 : ℝ) / ((n : ℝ) + 1)}
  have hU_open : ∀ k n (g : A), IsOpen (U k n g) := by
    intro k n g
    have heq : U k n g = ⋂ j : Fin k, ⋂ i : Fin m,
        (fun x : Fin k → X => |(g.val i).val (x j) - (f i).val (x j)|) ⁻¹'
          Iio ((1 : ℝ) / ((n : ℝ) + 1)) := by
      ext x; simp [U]
    rw [heq]
    refine isOpen_iInter_of_finite fun j => isOpen_iInter_of_finite fun i => ?_
    have hcont : Continuous (fun x : Fin k → X => |(g.val i).val (x j) - (f i).val (x j)|) :=
      continuous_abs.comp (((g.val i).property.comp (continuous_apply j)).sub
        ((f i).property.comp (continuous_apply j)))
    exact isOpen_Iio.preimage hcont
  have hU_cov : ∀ k n, (univ : Set (Fin k → X)) ⊆ ⋃ g : A, U k n g := by
    intro k n x _
    let W : Set (Fin m → CpSpace X) :=
      {g | ∀ (j : Fin k) (i : Fin m),
        |(g i).val (x j) - (f i).val (x j)| < (1 : ℝ) / ((n : ℝ) + 1)}
    have hW_open : IsOpen W := by
      have heq : W = ⋂ j : Fin k, ⋂ i : Fin m,
          (fun g : Fin m → CpSpace X => |(g i).val (x j) - (f i).val (x j)|) ⁻¹'
            Iio ((1 : ℝ) / ((n : ℝ) + 1)) := by
        ext g; simp [W]
      rw [heq]
      refine isOpen_iInter_of_finite fun j => isOpen_iInter_of_finite fun i => ?_
      have h1 : Continuous (fun g : Fin m → CpSpace X => (g i).val (x j)) :=
        (continuous_apply (x j)).comp (continuous_subtypeVal.comp (continuous_apply i))
      have hcont : Continuous
          (fun g : Fin m → CpSpace X => |(g i).val (x j) - (f i).val (x j)|) :=
        continuous_abs.comp (h1.sub continuous_const)
      exact isOpen_Iio.preimage hcont
    have hfW : f ∈ W := fun j i => by
      simp only [sub_self, abs_zero]
      positivity
    rcases (mem_closure_iff.mp hf) W hW_open hfW with ⟨g, hgW, hgA⟩
    exact mem_iUnion.mpr ⟨⟨g, hgA⟩, hgW⟩
  have hsub : ∀ k n, ∃ s : Set A, s.Countable ∧ (univ : Set (Fin k → X)) ⊆ ⋃ g ∈ s, U k n g := by
    intro k n
    have : LindelofSpace (Fin k → X) := hX.lindelof_pow k
    exact isLindelof_iff_countable_subcover.mp isLindelof_univ (U k n) (hU_open k n) (hU_cov k n)
  choose s hscnt hscov using hsub
  let C : Set (Fin m → CpSpace X) := ⋃ k : ℕ, ⋃ n : ℕ, Subtype.val '' s k n
  refine ⟨C, ?_, ?_, ?_⟩
  · rintro g hg
    rcases mem_iUnion.mp hg with ⟨k, hk⟩
    rcases mem_iUnion.mp hk with ⟨n, g', _, rfl⟩
    exact g'.property
  · exact countable_iUnion fun k => countable_iUnion fun n => (hscnt k n).image Subtype.val
  · rw [mem_closure_iff]
    intro V hV hfV
    rcases exists_cpBox_subset hV hfV with ⟨k, x, I, hfBox, hBoxV⟩
    have hpos : ∀ (i : Fin m) (j : Fin k),
        0 < min ((f i).val (x j) - (I i j).1) ((I i j).2 - (f i).val (x j)) := fun i j =>
      lt_min (sub_pos.mpr (hfBox i j).1) (sub_pos.mpr (hfBox i j).2)
    have hε : ∃ ε : ℝ, 0 < ε ∧ ∀ (i : Fin m) (j : Fin k),
        ε ≤ min ((f i).val (x j) - (I i j).1) ((I i j).2 - (f i).val (x j)) := by
      by_cases hne : (Finset.univ : Finset (Fin m × Fin k)).Nonempty
      · refine ⟨Finset.univ.inf' hne (fun p =>
          min ((f p.1).val (x p.2) - (I p.1 p.2).1) ((I p.1 p.2).2 - (f p.1).val (x p.2))),
          ?_, fun i j => Finset.inf'_le _ (Finset.mem_univ (i, j))⟩
        rw [Finset.lt_inf'_iff]
        intro p _
        exact hpos p.1 p.2
      · refine ⟨1, zero_lt_one, fun i j =>
          False.elim (hne ⟨(i, j), Finset.mem_univ (i, j)⟩)⟩
    rcases hε with ⟨ε, hεpos, hεle⟩
    rcases exists_nat_one_div_lt hεpos with ⟨n, hn⟩
    rcases mem_iUnion₂.mp (hscov k n (mem_univ x)) with ⟨g, hgs, hgx⟩
    refine ⟨g.val, hBoxV fun i j => ?_, mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨n, ⟨g, hgs, rfl⟩⟩⟩⟩
    have hlt : |(g.val i).val (x j) - (f i).val (x j)| < ε := (hgx j i).trans hn
    have h1 := (hεle i j).trans (min_le_left _ _)
    have h2 := (hεle i j).trans (min_le_right _ _)
    rw [abs_lt] at hlt
    constructor <;> linarith

/-- Sokolov's preservation theorem: `InSokolovClass X → InSokolovClass (CpSpace X)`. -/
private lemma inSokolovClass_cpSpace {X : Type} [TopologicalSpace X]
    (hX : InSokolovClass X) : InSokolovClass (CpSpace X) := by
  have hret_cp : ∀ (d : ℕ → ℕ) (F : ∀ n : ℕ, Set (Fin (d n) → CpSpace X)),
      (∀ n, IsClosed (F n)) →
      ∃ r : CpSpace X → CpSpace X, Continuous r ∧ (∀ f, r (r f) = r f) ∧
        HasCountableNetwork (range r) ∧
        ∀ n, ∀ f ∈ F n, (r ∘ f) ∈ F n := by
    intro d F hF
    let Idx := Σ (n : ℕ) (k : ℕ), (Fin k → Fin (d n) → ℚ × ℚ)
    have : Countable Idx := inferInstance
    have : Nonempty Idx := ⟨⟨0, 0, Fin.elim0⟩⟩
    rcases exists_surjective_nat Idx with ⟨enum, henum⟩
    let Z : ∀ idx : Idx, Set (Fin idx.2.1 → X) := fun ⟨n, k, Q⟩ =>
      {x : Fin k → X | ∀ g ∈ F n, ∃ (j : Fin k) (i : Fin (d n)),
        (g i).val (x j) ∉ Ioo ((Q j i).1 : ℝ) ((Q j i).2 : ℝ)}
    have hZ_closed : ∀ idx : Idx, IsClosed (Z idx) := by
      rintro ⟨n, k, Q⟩
      rw [← isOpen_compl_iff]
      have heq : (Z ⟨n, k, Q⟩)ᶜ = ⋃ g ∈ F n,
          ⋂ j : Fin k, ⋂ i : Fin (d n),
            (fun x : Fin k → X => (g i).val (x j)) ⁻¹' Ioo ((Q j i).1 : ℝ) ((Q j i).2 : ℝ) := by
        ext x
        simp only [Z, mem_compl_iff, mem_ofPred_eq, mem_iUnion, mem_iInter, mem_preimage,
          exists_prop]
        push Not
        rfl
      rw [heq]
      refine isOpen_biUnion fun g _ => isOpen_iInter_of_finite fun j =>
        isOpen_iInter_of_finite fun i => ?_
      exact isOpen_Ioo.preimage ((g i).property.comp (continuous_apply j))
    rcases hX.exists_retraction (fun m => (enum m).2.1) (fun m => Z (enum m))
      (fun m => hZ_closed (enum m)) with ⟨r, hr_cont, hr_idem, hr_net, hr_pres⟩
    let rstar : CpSpace X → CpSpace X := dualRetract r hr_cont
    refine ⟨rstar, continuous_dualRetract r hr_cont, dualRetract_idem hr_cont hr_idem,
      hasCountableNetwork_range_dualRetract hr_cont hr_idem hr_net, ?_⟩
    intro n f hf
    rw [← (hF n).closure_eq, mem_closure_iff]
    intro U hU hrfU
    rcases exists_cpBox_subset hU hrfU with ⟨k, x, I, hrfBox, hBoxU⟩
    let Q : Fin k → Fin (d n) → ℚ × ℚ := fun j i => I i j
    rcases henum ⟨n, k, Q⟩ with ⟨m, hm⟩
    have hx_notZ : x ∉ Z ⟨n, k, Q⟩ := by
      intro hxZ
      have hrxZ : r ∘ x ∈ Z ⟨n, k, Q⟩ := by
        have hpres_m := hr_pres m
        rw [hm] at hpres_m
        exact hpres_m x hxZ
      rcases hrxZ f hf with ⟨j, i, hbad⟩
      exact hbad (hrfBox i j)
    simp only [Z, mem_ofPred_eq] at hx_notZ
    push Not at hx_notZ
    rcases hx_notZ with ⟨g, hgFn, hgQ⟩
    exact ⟨g, hBoxU (fun i j => hgQ j i), hgFn⟩
  refine ⟨?_, ?_, hret_cp⟩
  · -- (S1) LindelofSpace (Fin m → CpSpace X)
    intro m
    refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
    intro ι U hU hcov
    let Idx := Σ (d : ℕ), (Fin m → Fin d → ℚ × ℚ)
    have : Countable Idx := inferInstance
    have : Nonempty Idx := ⟨⟨0, fun _ => Fin.elim0⟩⟩
    rcases exists_surjective_nat Idx with ⟨enum, henum⟩
    let A : ∀ idx : Idx, Set (Fin idx.1 → X) := fun ⟨d, I⟩ =>
      {x : Fin d → X | ∃ i : ι, cpBox x I ⊆ U i}
    let F : ∀ idx : Idx, Set (Fin idx.1 → X) := fun idx => closure (A idx)
    rcases hX.exists_retraction (fun k => (enum k).1) (fun k => F (enum k))
      (fun _ => isClosed_closure) with ⟨r, hr_cont, hr_idem, hr_net, hr_pres⟩
    let rstar : CpSpace X → CpSpace X := dualRetract r hr_cont
    have hrstar_net : HasCountableNetwork (range rstar) :=
      hasCountableNetwork_range_dualRetract hr_cont hr_idem hr_net
    have hpow_net : HasCountableNetwork (Fin m → range rstar) :=
      hasCountableNetwork_pi_fin hrstar_net m
    have hpow_lind : LindelofSpace (Fin m → range rstar) :=
      isLindelof_of_hasCountableNetwork hpow_net
    let emb : (Fin m → range rstar) → (Fin m → CpSpace X) := fun f j => (f j).val
    have hemb_cont : Continuous emb :=
      continuous_pi fun j => continuous_subtypeVal.comp (continuous_apply j)
    let BoxIdx := Σ (idx : Idx), A idx
    let V : BoxIdx → Set (Fin m → range rstar) := fun b =>
      emb ⁻¹' cpBox b.2.val b.1.2
    have hV_open : ∀ b : BoxIdx, IsOpen (V b) := fun b =>
      (isOpen_cpBox b.2.val b.1.2).preimage hemb_cont
    have hV_cov : (univ : Set (Fin m → range rstar)) ⊆ ⋃ b : BoxIdx, V b := by
      intro f _
      rcases mem_iUnion.mp (hcov (mem_univ (emb f))) with ⟨i, hi⟩
      rcases exists_cpBox_subset (hU i) hi with ⟨d, x, I, hfBox, hBoxU⟩
      exact mem_iUnion.mpr ⟨⟨⟨d, I⟩, ⟨x, i, hBoxU⟩⟩, hfBox⟩
    rcases isLindelof_iff_countable_subcover.mp (isLindelof_univ (X := Fin m → range rstar))
      V hV_open hV_cov with ⟨S, hScnt, hScov⟩
    have hpickC : ∀ b : BoxIdx, ∃ C : Set (Fin b.1.1 → X),
        C ⊆ A b.1 ∧ C.Countable ∧ (r ∘ b.2.val) ∈ closure C := by
      intro b
      rcases henum b.1 with ⟨k, hk⟩
      have hrxF : r ∘ b.2.val ∈ F b.1 := by
        have hpres_k := hr_pres k
        rw [hk] at hpres_k
        exact hpres_k b.2.val (subset_closure b.2.property)
      exact hX.tight_pow b.1.1 (A b.1) (r ∘ b.2.val) hrxF
    choose C hCsub hCcnt hCclos using hpickC
    let pickU : ∀ (idx : Idx) (z : Fin idx.1 → X), z ∈ A idx → ι := fun _ _ hz =>
      Classical.choose hz
    have hpickU : ∀ (idx : Idx) (z : Fin idx.1 → X) (hz : z ∈ A idx),
        cpBox z idx.2 ⊆ U (pickU idx z hz) := fun _ _ hz => Classical.choose_spec hz
    let sub : Set ι := ⋃ b ∈ S, ⋃ z : C b, {pickU b.1 z.val (hCsub b z.property)}
    have hsub_cnt : sub.Countable := by
      refine hScnt.biUnion fun b _ => ?_
      have : Countable (C b) := (hCcnt b).to_subtype
      exact countable_iUnion fun _ => countable_singleton _
    refine ⟨sub, hsub_cnt, fun f _ => ?_⟩
    let rf : Fin m → range rstar := fun j => ⟨rstar (f j), ⟨f j, rfl⟩⟩
    rcases mem_iUnion₂.mp (hScov (mem_univ rf)) with ⟨b, hbS, hrfb⟩
    let W : Set (Fin b.1.1 → X) :=
      {z : Fin b.1.1 → X | ∀ (j : Fin m) (l : Fin b.1.1),
        (f j).val (z l) ∈ Ioo ((b.1.2 j l).1 : ℝ) ((b.1.2 j l).2 : ℝ)}
    have hW_open : IsOpen W := by
      have heq : W = ⋂ j : Fin m, ⋂ l : Fin b.1.1,
          (fun z : Fin b.1.1 → X => (f j).val (z l)) ⁻¹'
            Ioo ((b.1.2 j l).1 : ℝ) ((b.1.2 j l).2 : ℝ) := by
        ext z; simp [W]
      rw [heq]
      exact isOpen_iInter_of_finite fun j => isOpen_iInter_of_finite fun l =>
        isOpen_Ioo.preimage ((f j).property.comp (continuous_apply l))
    have hrxW : r ∘ b.2.val ∈ W := fun j l => hrfb j l
    rcases (mem_closure_iff.mp (hCclos b)) W hW_open hrxW with ⟨z, hzW, hzC⟩
    have hi_mem : pickU b.1 z (hCsub b hzC) ∈ sub :=
      mem_iUnion₂.mpr ⟨b, hbS, mem_iUnion.mpr ⟨⟨z, hzC⟩, rfl⟩⟩
    exact mem_iUnion₂.mpr ⟨pickU b.1 z (hCsub b hzC), hi_mem,
      hpickU b.1 z (hCsub b hzC) hzW⟩
  · exact hasCountableTightness_pi_fin_cpSpace hX

/-! ### 5. Proof of `InSokolovClass KSpace` -/

/-- Direct proof of countable tightness of `KSpace`. -/
private lemma hasCountableTightness_KSpace : HasCountableTightness KSpace := by
  classical
  intro S x hx
  induction x using OnePoint.rec with
  | infty =>
    by_cases hinf : (OnePoint.infty : KSpace) ∈ S
    · exact ⟨{OnePoint.infty}, singleton_subset_iff.mpr hinf, countable_singleton _,
        subset_closure rfl⟩
    · let T : Set YSpace := OnePoint.some ⁻¹' S
      have hST : OnePoint.some '' T = S := by
        ext z
        induction z using OnePoint.rec with
        | infty => simp [hinf]
        | coe y => simp [T]
      have hT_not_comp : ∀ K : Set YSpace, IsCompact K → ¬ T ⊆ K :=
        mem_closure_infty_iff.mp (hST.symm ▸ hx)
      by_cases hAinf : {y : YSpace | y ∈ T ∧ y.val ∈ statA}.Infinite
      · let emb := hAinf.natEmbedding
        let C_Y : Set YSpace := range (fun n => (emb n).val)
        refine ⟨OnePoint.some '' C_Y, ?_, (countable_range _).image _, ?_⟩
        · rintro _ ⟨y, ⟨n, rfl⟩, rfl⟩
          exact (emb n).property.1
        · rw [mem_closure_infty_iff]
          intro K hK hsub
          have hinfC : C_Y.Infinite :=
            Set.infinite_range_of_injective (Subtype.val_injective.comp emb.injective)
          have hsubA : C_Y ⊆ {y : YSpace | y ∈ K ∧ y.val ∈ statA} := by
            rintro _ ⟨n, rfl⟩
            exact ⟨hsub ⟨n, rfl⟩, (emb n).property.2⟩
          exact hinfC ((isCompact_YSpace_finite_statA hK).subset hsubA)
      · rw [Set.not_infinite] at hAinf
        let T' : Set YSpace := {y : YSpace | y ∈ T ∧ IsSuccOrd y.val}
        let E : Set OmegaOne :=
          {α : OmegaOne | ∃ hα : α ∈ statA, (T' ∩ ladNbhd α hα 0).Infinite}
        by_cases hEinf : E.Infinite
        · let emb := hEinf.natEmbedding
          let C_Y : Set YSpace :=
            ⋃ n : ℕ, T' ∩ ladNbhd (emb n).val (emb n).property.1 0
          refine ⟨OnePoint.some '' C_Y, ?_, ?_, ?_⟩
          · rintro _ ⟨y, hyC, rfl⟩
            rcases mem_iUnion.mp hyC with ⟨n, hyT', _⟩
            exact hyT'.1
          · refine (countable_iUnion fun n => ?_).image _
            exact (countable_ladNbhd _ _ 0).mono inter_subset_right
          · rw [mem_closure_infty_iff]
            intro K hK hsub
            have hE0_sub : range (fun n => yLim (emb n).property.1) ⊆
                {y : YSpace | y ∈ K ∧ y.val ∈ statA} := by
              rintro _ ⟨n, rfl⟩
              refine ⟨?_, (emb n).property.1⟩
              rw [← hK.isClosed.closure_eq, mem_closure_iff]
              intro U hU hmem
              rcases (isOpen_YSpace_iff.mp hU) (emb n).val (emb n).property.1 hmem with ⟨N, hN⟩
              have hdiff_fin : (ladNbhd (emb n).val (emb n).property.1 0 \
                  ladNbhd (emb n).val (emb n).property.1 N).Finite := by
                have hsub_fin : ladNbhd (emb n).val (emb n).property.1 0 \
                    ladNbhd (emb n).val (emb n).property.1 N ⊆
                    ladderY (emb n).val (emb n).property.1 '' Set.Iio N := by
                  rintro y ⟨hy0, hyN⟩
                  rcases hy0 with rfl | ⟨m, _, rfl⟩
                  · exact False.elim (hyN (mem_ladNbhd_self _ _ N))
                  · by_cases hm : m < N
                    · exact ⟨m, hm, rfl⟩
                    · exact False.elim (hyN (Or.inr ⟨m, Nat.not_lt.mp hm, rfl⟩))
                exact ((Set.finite_Iio N).image _).subset hsub_fin
              have hinfN : (T' ∩ ladNbhd (emb n).val (emb n).property.1 N).Infinite := by
                intro hfinN
                apply (emb n).property.2
                have hunion : T' ∩ ladNbhd (emb n).val (emb n).property.1 0 ⊆
                    (T' ∩ ladNbhd (emb n).val (emb n).property.1 N) ∪
                    (ladNbhd (emb n).val (emb n).property.1 0 \
                      ladNbhd (emb n).val (emb n).property.1 N) := by
                  rintro y ⟨hy1, hy2⟩
                  by_cases hyN : y ∈ ladNbhd (emb n).val (emb n).property.1 N
                  · exact Or.inl ⟨hy1, hyN⟩
                  · exact Or.inr ⟨hy2, hyN⟩
                exact (hfinN.union hdiff_fin).subset hunion
              rcases hinfN.nonempty with ⟨y, hyT', hyN⟩
              have hyU : y ∈ U := by
                rcases hyN with rfl | ⟨m, hm, rfl⟩
                · exact hmem
                · exact hN m hm
              have hyC : y ∈ C_Y := mem_iUnion.mpr ⟨n, hyT', by
                rcases hyN with rfl | ⟨m, _, rfl⟩
                · exact mem_ladNbhd_self _ _ 0
                · exact Or.inr ⟨m, Nat.zero_le m, rfl⟩⟩
              exact ⟨y, hyU, hsub hyC⟩
            have hE0_inf : (range (fun n => yLim (emb n).property.1)).Infinite := by
              refine Set.infinite_range_of_injective fun n₁ n₂ heq => ?_
              exact emb.injective (Subtype.ext (congrArg YSpace.val heq))
            exact hE0_inf ((isCompact_YSpace_finite_statA hK).subset hE0_sub)
        · rw [Set.not_infinite] at hEinf
          let K₀ : Set YSpace :=
            {y : YSpace | y ∈ T ∧ y.val ∈ statA} ∪
              ⋃ (α : OmegaOne) (hα : α ∈ E), ladNbhd α hα.1 0
          have hK₀_comp : IsCompact K₀ := by
            refine hAinf.isCompact.union ?_
            have heq : (⋃ (α : OmegaOne) (hα : α ∈ E), ladNbhd α hα.1 0) =
                ⋃ α ∈ hEinf.toFinset, if hα : α ∈ statA then ladNbhd α hα 0 else ∅ := by
              ext y
              simp only [mem_iUnion, Set.Finite.mem_toFinset]
              constructor
              · rintro ⟨α, hαE, hy⟩
                exact ⟨α, hαE, by simp only [hαE.1, ↓reduceDIte]; exact hy⟩
              · rintro ⟨α, hαE, hy⟩
                simp only [hαE.1, ↓reduceDIte] at hy
                exact ⟨α, hαE, hy⟩
            rw [heq]
            refine hEinf.toFinset.isCompact_biUnion fun α _ => ?_
            split_ifs with hα
            · exact isCompact_ladNbhd α hα 0
            · exact isCompact_empty
          let T'' : Set YSpace := T' \ K₀
          have hT''_inf : T''.Infinite := by
            intro hfin''
            apply hT_not_comp (K₀ ∪ T'') (hK₀_comp.union hfin''.isCompact)
            intro y hyT
            by_cases hyK : y ∈ K₀
            · exact Or.inl hyK
            · rcases y.prop with hsucc | hA
              · exact Or.inr ⟨⟨hyT, hsucc⟩, hyK⟩
              · exact Or.inl (Or.inl ⟨hyT, hA⟩)
          let emb := hT''_inf.natEmbedding
          let C_Y : Set YSpace := range (fun n => (emb n).val)
          refine ⟨OnePoint.some '' C_Y, ?_, (countable_range _).image _, ?_⟩
          · rintro _ ⟨y, ⟨n, rfl⟩, rfl⟩
            exact (emb n).property.1.1
          · rw [mem_closure_infty_iff]
            intro K hK hsub
            rcases isCompact_YSpace_cover hK with ⟨t, ht⟩
            have hC_fin : C_Y.Finite := by
              have hsub' : C_Y ⊆ ⋃ y ∈ t, C_Y ∩ yBasis y 0 := fun z hz => by
                rcases mem_iUnion₂.mp (ht (hsub hz)) with ⟨y, hyt, hzy⟩
                exact mem_iUnion₂.mpr ⟨y, hyt, hz, hzy⟩
              refine (t.finite_toSet.biUnion fun y _ => ?_).subset hsub'
              unfold yBasis
              split_ifs with hyA
              · by_cases hyE : y.val ∈ E
                · have hempty : C_Y ∩ ladNbhd y.val hyA 0 = ∅ := by
                    ext z
                    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
                    rintro ⟨n, rfl⟩ hz
                    exact (emb n).property.2 (Or.inr (mem_iUnion₂.mpr ⟨y.val, hyE, hz⟩))
                  rw [hempty]
                  exact finite_empty
                · have hfin_lad : (T' ∩ ladNbhd y.val hyA 0).Finite := by
                    by_contra hinf_lad
                    exact hyE ⟨hyA, hinf_lad⟩
                  refine hfin_lad.subset fun z ⟨hzC, hzL⟩ => ?_
                  rcases hzC with ⟨n, rfl⟩
                  exact ⟨(emb n).property.1, hzL⟩
              · exact (finite_singleton y).subset inter_subset_right
            exact Set.infinite_range_of_injective (Subtype.val_injective.comp emb.injective) hC_fin
  | coe y =>
    have hnbhd : ∀ n : ℕ, ∃ z ∈ S, z ∈ OnePoint.some '' yBasis y n := by
      intro n
      have hopen : IsOpen (OnePoint.some '' yBasis y n) :=
        OnePoint.isOpen_image_coe.mpr (isOpen_yBasis y n)
      have hmem : (OnePoint.some y : KSpace) ∈ OnePoint.some '' yBasis y n :=
        ⟨y, mem_yBasis y n, rfl⟩
      rcases (mem_closure_iff.mp hx) _ hopen hmem with ⟨z, hz1, hz2⟩
      exact ⟨z, hz2, hz1⟩
    choose seq hseqS hseqB using hnbhd
    refine ⟨range seq, range_subset_iff.mpr hseqS, countable_range seq, ?_⟩
    rw [mem_closure_iff]
    intro U hU hyU
    have hpre : OnePoint.some ⁻¹' U ∈ 𝓝 y :=
      (hU.preimage OnePoint.continuous_coe).mem_nhds hyU
    rcases (yBasis_hasBasis y).mem_iff.mp hpre with ⟨N, _, hNsub⟩
    rcases hseqB N with ⟨w, hw, hweq⟩
    exact ⟨seq N, hweq ▸ hNsub hw, ⟨N, rfl⟩⟩

/-- Malykhin's theorem: product of a countably tight space with a compact regular countably tight
space has countable tightness. -/
private lemma hasCountableTightness_prod_of_compact {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace Y] [RegularSpace Y]
    (hX : HasCountableTightness X) (hY : HasCountableTightness Y) :
    HasCountableTightness (X × Y) := by
  intro A p hp
  rcases p with ⟨x, y⟩
  let B : Set Y := {y' : Y | ∃ C : Set (X × Y), C ⊆ A ∧ C.Countable ∧ (x, y') ∈ closure C}
  have hyB : y ∈ closure B := by
    by_contra hy_not
    have hcompl : (closure B)ᶜ ∈ 𝓝 y := isClosed_closure.isOpen_compl.mem_nhds hy_not
    rcases exists_mem_nhds_isClosed_subset hcompl with ⟨K, hKnhds, hKclosed, hKsub⟩
    rcases mem_nhds_iff.mp hKnhds with ⟨V, hVK, hVopen, hyV⟩
    let A' : Set (X × Y) := A ∩ (univ ×ˢ V)
    let P : Set X := Prod.fst '' A'
    have hxP : x ∈ closure P := by
      rw [mem_closure_iff]
      intro U hU hxU
      rcases (mem_closure_iff.mp hp) (U ×ˢ V) (hU.prod hVopen) ⟨hxU, hyV⟩ with
        ⟨⟨x', y'⟩, ⟨hx'U, hy'V⟩, hA'⟩
      exact ⟨x', hx'U, ⟨(x', y'), ⟨hA', trivial, hy'V⟩, rfl⟩⟩
    rcases hX P x hxP with ⟨P₀, hP₀sub, hP₀cnt, hxP₀⟩
    have hlift : ∀ u : P₀, ∃ v : Y, (u.val, v) ∈ A' := fun u => by
      rcases hP₀sub u.property with ⟨⟨u', v⟩, hA', heq⟩
      exact ⟨v, heq ▸ hA'⟩
    choose q hq using hlift
    have : Countable P₀ := hP₀cnt.to_subtype
    let C : Set (X × Y) := range (fun u : P₀ => (u.val, q u))
    have hCsubA : C ⊆ A := by
      rintro _ ⟨u, rfl⟩
      exact (hq u).1
    have hCcnt : C.Countable := countable_range _
    have hCsubK : C ⊆ univ ×ˢ K := by
      rintro _ ⟨u, rfl⟩
      exact ⟨trivial, hVK (hq u).2.2⟩
    have hP₀_eq : Prod.fst '' C = P₀ := by
      ext u
      constructor
      · rintro ⟨_, ⟨v, rfl⟩, rfl⟩; exact v.property
      · intro hu; exact ⟨(u, q ⟨u, hu⟩), ⟨⟨u, hu⟩, rfl⟩, rfl⟩
    have hclosed_img : IsClosed (Prod.fst '' closure C) :=
      isClosedMap_fst_of_compactSpace _ isClosed_closure
    have hx_img : x ∈ Prod.fst '' closure C := by
      have hsub_img : P₀ ⊆ Prod.fst '' closure C := by
        rw [← hP₀_eq]
        exact image_mono subset_closure
      exact (hclosed_img.closure_subset_iff.mpr hsub_img) hxP₀
    rcases hx_img with ⟨⟨x', y'⟩, hclC, rfl⟩
    have hy'K : y' ∈ K :=
      ((isClosed_univ.prod hKclosed).closure_subset_iff.mpr hCsubK hclC).2
    have hy'B : y' ∈ B := ⟨C, hCsubA, hCcnt, hclC⟩
    exact hKsub hy'K (subset_closure hy'B)
  rcases hY B y hyB with ⟨D, hDB, hDcnt, hyD⟩
  have hpickC : ∀ d : D, ∃ C : Set (X × Y), C ⊆ A ∧ C.Countable ∧ (x, d.val) ∈ closure C :=
    fun d => hDB d.property
  choose Cd hCdsub hCdcnt hCdcl using hpickC
  have : Countable D := hDcnt.to_subtype
  let C : Set (X × Y) := ⋃ d : D, Cd d
  refine ⟨C, iUnion_subset hCdsub, countable_iUnion hCdcnt, ?_⟩
  have hmk : (x, y) ∈ closure (Prod.mk x '' D) := by
    have hcont : Continuous (Prod.mk x : Y → X × Y) := continuous_const.prodMk continuous_id
    exact image_closure_subset_closure_image hcont ⟨y, hyD, rfl⟩
  have hsub : Prod.mk x '' D ⊆ closure C := by
    rintro _ ⟨d, hdD, rfl⟩
    exact closure_mono (subset_iUnion Cd ⟨d, hdD⟩) (hCdcl ⟨d, hdD⟩)
  exact (isClosed_closure.closure_subset_iff.mpr hsub) hmk

private lemma hasCountableTightness_pi_fin_KSpace :
    ∀ m : ℕ, HasCountableTightness (Fin m → KSpace)
  | 0 => fun A x hx => by
      refine ⟨A, subset_rfl, ?_, hx⟩
      exact Set.to_countable A
  | m + 1 => by
      have ih : HasCountableTightness (Fin m → KSpace) := hasCountableTightness_pi_fin_KSpace m
      have hprod : HasCountableTightness ((Fin m → KSpace) × KSpace) :=
        hasCountableTightness_prod_of_compact ih hasCountableTightness_KSpace
      let e : ((Fin m → KSpace) × KSpace) ≃ₜ (Fin (m + 1) → KSpace) :=
        { toFun := fun p => Fin.snoc p.1 p.2
          invFun := fun f => (Fin.init f, f (Fin.last m))
          left_inv := fun ⟨g, a⟩ => by
            apply Prod.ext
            · funext i
              simp only [Fin.init, Fin.snoc_castSucc]
            · simp only [Fin.snoc_last]
          right_inv := fun f => Fin.snoc_init_self f
          continuous_toFun := continuous_pi fun i => by
            refine Fin.lastCases ?_ (fun j => ?_) i
            · simp only [Fin.snoc_last]; exact continuous_snd
            · simp only [Fin.snoc_castSucc]; exact (continuous_apply j).comp continuous_fst
          continuous_invFun :=
            (continuous_pi fun j => continuous_apply j.castSucc).prodMk
              (continuous_apply (Fin.last m)) }
      exact hasCountableTightness_of_homeomorph e hprod

open Classical in
/-- Truncation retraction `r_γ` on `KSpace`. -/
private def truncRetract (γ : OmegaOne) : KSpace → KSpace
  | OnePoint.infty => OnePoint.infty
  | OnePoint.some y => if y.val < γ then OnePoint.some y else OnePoint.infty

private lemma truncRetract_idem (γ : OmegaOne) (x : KSpace) :
    truncRetract γ (truncRetract γ x) = truncRetract γ x := by
  induction x using OnePoint.rec with
  | infty => rfl
  | coe y =>
    simp only [truncRetract]
    split_ifs with h
    · simp only [h, ↓reduceIte]
    · rfl

private lemma continuous_truncRetract {γ : OmegaOne} (hγ : γ ∉ statA) :
    Continuous (truncRetract γ) := by
  let Uγ : Set YSpace := {y : YSpace | y.val < γ}
  have hUγ_open : IsOpen Uγ := by
    rw [isOpen_YSpace_iff]
    intro α hα hmem
    exact ⟨0, fun n _ => (ladder_lt hα n).trans hmem⟩
  have hUγ_closed : IsClosed Uγ := by
    rw [← isOpen_compl_iff, isOpen_YSpace_iff]
    intro α hα hmem
    simp only [Uγ, mem_compl_iff, mem_ofPred_eq, not_lt] at hmem
    have hlt : γ < α := lt_of_le_of_ne hmem (fun heq => hγ (heq ▸ hα))
    rcases ladder_cofinal hα hlt with ⟨N, hN⟩
    refine ⟨N, fun n hn => ?_⟩
    simp only [Uγ, mem_compl_iff, mem_ofPred_eq, not_lt]
    exact le_of_lt (hN.trans_le ((ladder_strictMono hα).monotone hn))
  rw [continuous_def]
  intro V hV
  by_cases hinf : (OnePoint.infty : KSpace) ∈ V
  · have hVinf : (OnePoint.infty : KSpace) ∈ truncRetract γ ⁻¹' V := hinf
    rw [OnePoint.isOpen_iff_of_mem hVinf]
    have hK := (OnePoint.isOpen_iff_of_mem hinf).mp hV
    have heq : (OnePoint.some ⁻¹' (truncRetract γ ⁻¹' V))ᶜ =
        (OnePoint.some ⁻¹' V)ᶜ ∩ Uγ := by
      ext y
      simp only [mem_compl_iff, mem_preimage, mem_inter_iff, Uγ, mem_ofPred_eq, truncRetract]
      split_ifs with hy
      · simp [hy]
      · simp [hinf, hy]
    rw [heq]
    exact ⟨hK.1.inter hUγ_closed, hK.2.inter_right hUγ_closed⟩
  · have hVinf : (OnePoint.infty : KSpace) ∉ truncRetract γ ⁻¹' V := hinf
    rw [OnePoint.isOpen_iff_of_notMem hVinf]
    have hW := (OnePoint.isOpen_iff_of_notMem hinf).mp hV
    have heq : OnePoint.some ⁻¹' (truncRetract γ ⁻¹' V) =
        (OnePoint.some ⁻¹' V) ∩ Uγ := by
      ext y
      simp only [mem_preimage, mem_inter_iff, Uγ, mem_ofPred_eq, truncRetract]
      split_ifs with hy
      · simp [hy]
      · simp [hinf, hy]
    rw [heq]
    exact hW.inter hUγ_open

private lemma hasCountableNetwork_range_truncRetract (γ : OmegaOne) :
    HasCountableNetwork (range (truncRetract γ)) := by
  have hcnt_U : ({y : YSpace | y.val < γ}).Countable := by
    have hinj : Set.InjOn YSpace.val {y : YSpace | y.val < γ} := fun _ _ _ _ h =>
      YSpace.ext_iff.mpr h
    exact (OmegaOne.countable_Iio γ).preimage_of_injOn hinj
  have hcnt_rng : (range (truncRetract γ)).Countable := by
    refine ((countable_singleton OnePoint.infty).union (hcnt_U.image OnePoint.some)).mono ?_
    rintro _ ⟨x, rfl⟩
    induction x using OnePoint.rec with
    | infty => exact Or.inl rfl
    | coe y =>
      simp only [truncRetract]
      split_ifs with hy
      · exact Or.inr ⟨y, hy, rfl⟩
      · exact Or.inl rfl
  have : Countable (range (truncRetract γ)) := hcnt_rng.to_subtype
  exact hasCountableNetwork_of_countable _

private lemma isClub_truncRetract_preserves {d : ℕ} {F : Set (Fin d → KSpace)}
    (hF : IsClosed F) :
    IsClub {γ : OmegaOne | ∀ x ∈ F, (truncRetract γ ∘ x) ∈ F} := by
  classical
  refine ⟨?_, ?_⟩
  · -- Closed
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro γ hγ
    simp only [mem_compl_iff, mem_ofPred_eq] at hγ
    push Not at hγ
    rcases hγ with ⟨x, hxF, hrx_notF⟩
    let valOrBot : KSpace → OmegaOne := fun z =>
      OnePoint.rec ⊥ (fun y => y.val) z
    let S : Finset OmegaOne :=
      (Finset.univ.filter fun l : Fin d =>
        ∃ y : YSpace, x l = OnePoint.some y ∧ y.val < γ).image (fun l => valOrBot (x l))
    by_cases hSne : S.Nonempty
    · let β₀ : OmegaOne := S.max' hSne
      have hβ₀_lt : β₀ < γ := by
        rcases Finset.mem_image.mp (Finset.max'_mem S hSne) with ⟨l, hl, hleq⟩
        rcases (Finset.mem_filter.mp hl).2 with ⟨y, hxl, hylt⟩
        have hval : valOrBot (x l) = y.val := by rw [hxl]; rfl
        have hβeq : β₀ = y.val := hleq.symm.trans hval
        exact hβeq ▸ hylt
      have hopen : IsOpen (Ioi β₀ ∩ Iic γ) := isOpen_Ioi.inter (OmegaOne.isOpen_Iic γ)
      refine Filter.mem_of_superset (hopen.mem_nhds ⟨hβ₀_lt, mem_Iic.mpr le_rfl⟩) ?_
      intro γ' ⟨hγ'lo, hγ'hi⟩ hmem
      have heq : truncRetract γ' ∘ x = truncRetract γ ∘ x := by
        funext l
        change truncRetract γ' (x l) = truncRetract γ (x l)
        rcases onePoint_cases (x l) with hxl | ⟨y, hxl⟩
        · rw [hxl]; rfl
        · rw [hxl]
          simp only [truncRetract]
          have hiff : y.val < γ' ↔ y.val < γ := by
            constructor
            · exact fun h => h.trans_le hγ'hi
            · intro hylt
              have hyS : y.val ∈ S := by
                refine Finset.mem_image.mpr ⟨l, Finset.mem_filter.mpr
                  ⟨Finset.mem_univ l, y, hxl, hylt⟩, ?_⟩
                rw [hxl]; rfl
              exact (Finset.le_max' S y.val hyS).trans_lt hγ'lo
          simp only [hiff]
      exact hrx_notF (heq ▸ hmem x hxF)
    · refine Filter.mem_of_superset ((OmegaOne.isOpen_Iic γ).mem_nhds (mem_Iic.mpr le_rfl)) ?_
      intro γ' hγ'hi hmem
      have heq : truncRetract γ' ∘ x = truncRetract γ ∘ x := by
        funext l
        change truncRetract γ' (x l) = truncRetract γ (x l)
        rcases onePoint_cases (x l) with hxl | ⟨y, hxl⟩
        · rw [hxl]; rfl
        · rw [hxl]
          have hnotlt : ¬ y.val < γ := fun hylt => by
            apply hSne
            refine ⟨y.val, Finset.mem_image.mpr ⟨l, Finset.mem_filter.mpr
              ⟨Finset.mem_univ l, y, hxl, hylt⟩, ?_⟩⟩
            rw [hxl]; rfl
          have hnotlt' : ¬ y.val < γ' := fun h => hnotlt (h.trans_le hγ'hi)
          simp only [truncRetract, hnotlt, hnotlt', ↓reduceIte]
      exact hrx_notF (heq ▸ hmem x hxF)
  · -- Unbounded
    rw [not_bddAbove_iff]
    intro α₀
    have hδ : ∀ y : Fin d → KSpace, y ∉ F →
        ∃ δ : OmegaOne, ∀ (γ : OmegaOne), δ ≤ γ →
          ∀ x : Fin d → KSpace, truncRetract γ ∘ x = y → x ∉ F := by
      intro y hyF
      rcases isOpen_pi_iff.mp hF.isOpen_compl y hyF with ⟨I, W, hW, hsub⟩
      have hcoord : ∀ l : Fin d, ∃ δl : OmegaOne,
          l ∈ I → ∀ z : KSpace,
            (y l = OnePoint.infty → z = OnePoint.infty ∨
              ∃ u : YSpace, z = OnePoint.some u ∧ δl ≤ u.val) →
            (y l ≠ OnePoint.infty → z = y l) → z ∈ W l := by
        intro l
        by_cases hl : l ∈ I
        · rcases onePoint_cases (y l) with hyl | ⟨v, hyl⟩
          · have hK := (OnePoint.isOpen_iff_of_mem (hyl ▸ (hW l hl).2)).mp (hW l hl).1
            rcases isCompact_YSpace_bddAbove hK.2 with ⟨δl, hδl⟩
            refine ⟨δl, fun _ z hz _ => ?_⟩
            rcases hz hyl with rfl | ⟨u, rfl, hu⟩
            · exact hyl ▸ (hW l hl).2
            · by_contra hnotV
              exact not_lt_of_ge hu (hδl u hnotV)
          · refine ⟨⊥, fun _ z _ hzeq => ?_⟩
            have hne : y l ≠ OnePoint.infty := by rw [hyl]; intro h; cases h
            rw [hzeq hne]
            exact (hW l hl).2
        · exact ⟨⊥, fun h => False.elim (hl h)⟩
      choose δl hδl using hcoord
      refine ⟨Finset.univ.sup δl, fun γ hγ x hrx hxF => ?_⟩
      refine hsub (fun l hl => hδl l hl (x l) ?_ ?_) hxF
      · intro hyl
        have hxl_eq : truncRetract γ (x l) = OnePoint.infty :=
          (congrFun hrx l).trans hyl
        rcases onePoint_cases (x l) with hxl | ⟨u, hxl⟩
        · exact Or.inl hxl
        · rw [hxl] at hxl_eq
          simp only [truncRetract] at hxl_eq
          by_cases hu : u.val < γ
          · simp only [hu, ↓reduceIte] at hxl_eq
            cases hxl_eq
          · exact Or.inr ⟨u, hxl, (Finset.le_sup (f := δl) (Finset.mem_univ l)).trans
              (hγ.trans (not_lt.mp hu))⟩
      · intro hyl
        have hxl_eq : truncRetract γ (x l) = y l := congrFun hrx l
        rcases onePoint_cases (x l) with hxl | ⟨u, hxl⟩
        · rw [hxl] at hxl_eq
          exact False.elim (hyl hxl_eq.symm)
        · rw [hxl] at hxl_eq
          simp only [truncRetract] at hxl_eq
          split_ifs at hxl_eq with hu
          · exact hxl.trans hxl_eq
          · exact False.elim (hyl hxl_eq.symm)
    let δFun : (Fin d → KSpace) → OmegaOne := fun y =>
      if hy : y ∉ F then Classical.choose (hδ y hy) else ⊥
    have hδFun : ∀ y : Fin d → KSpace, y ∉ F → ∀ γ, δFun y ≤ γ →
        ∀ x : Fin d → KSpace, truncRetract γ ∘ x = y → x ∉ F := by
      intro y hy
      simp only [δFun, hy]
      exact Classical.choose_spec (hδ y hy)
    have hstep : ∀ β : OmegaOne, ∃ β' : OmegaOne, β < β' ∧
        ∀ y : Fin d → KSpace, (∀ l, y l ∈ range (truncRetract β)) → δFun y ≤ β' := by
      intro β
      have hcnt_rng : (range (truncRetract β)).Countable := by
        have hcnt_U : ({y : YSpace | y.val < β}).Countable :=
          (OmegaOne.countable_Iio β).preimage_of_injOn (fun _ _ _ _ h => YSpace.ext_iff.mpr h)
        refine ((countable_singleton OnePoint.infty).union (hcnt_U.image OnePoint.some)).mono ?_
        rintro _ ⟨x, rfl⟩
        induction x using OnePoint.rec with
        | infty => exact Or.inl rfl
        | coe y =>
          simp only [truncRetract]
          split_ifs with hy
          · exact Or.inr ⟨y, hy, rfl⟩
          · exact Or.inl rfl
      have : Countable (range (truncRetract β)) := hcnt_rng.to_subtype
      let R : Set (Fin d → KSpace) :=
        range (fun g : Fin d → range (truncRetract β) => fun l => (g l).val)
      have hR_cnt : R.Countable := countable_range _
      rcases OmegaOne.bddAbove_of_countable (hR_cnt.image δFun) with ⟨M, hM⟩
      refine ⟨Order.succ (max β M), (le_max_left β M).trans_lt (Order.lt_succ _), fun y hy => ?_⟩
      have hyR : y ∈ R := ⟨fun l => ⟨y l, hy l⟩, rfl⟩
      exact (hM ⟨y, hyR, rfl⟩).trans ((le_max_right β M).trans (le_of_lt (Order.lt_succ _)))
    let seq : ℕ → OmegaOne := Nat.rec (Order.succ α₀) fun _ prev => Classical.choose (hstep prev)
    have hgt : ∀ n, seq n < seq (n + 1) := fun n => (Classical.choose_spec (hstep (seq n))).1
    have hdom : ∀ n (y : Fin d → KSpace), (∀ l, y l ∈ range (truncRetract (seq n))) →
        δFun y ≤ seq (n + 1) := fun n => (Classical.choose_spec (hstep (seq n))).2
    have hmono : StrictMono seq := strictMono_nat_of_lt_succ hgt
    have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
    let γ : OmegaOne := ⨆ n, seq n
    refine ⟨γ, ?_, (Order.lt_succ α₀).trans_le (le_ciSup hbdd 0)⟩
    intro x hxF
    by_contra hy_notF
    let y : Fin d → KSpace := truncRetract γ ∘ x
    have hcoordN : ∀ l : Fin d, ∃ n : ℕ, y l ∈ range (truncRetract (seq n)) := by
      intro l
      rcases onePoint_cases (x l) with hxl | ⟨u, hxl⟩
      · exact ⟨0, OnePoint.infty, by simp only [y, Function.comp_apply, hxl, truncRetract]⟩
      · by_cases hu : u.val < γ
        · have hex : ∃ n : ℕ, u.val < seq n := by
            by_contra hall
            push Not at hall
            exact not_lt_of_ge (ciSup_le hall) hu
          rcases hex with ⟨n, hn⟩
          refine ⟨n, OnePoint.some u, ?_⟩
          simp only [y, Function.comp_apply, hxl, truncRetract, hu, hn, ↓reduceIte]
        · refine ⟨0, OnePoint.infty, ?_⟩
          simp only [y, Function.comp_apply, hxl, truncRetract, hu, ↓reduceIte]
    choose nCoord hnCoord using hcoordN
    let N : ℕ := Finset.univ.sup nCoord
    have hyN : ∀ l : Fin d, y l ∈ range (truncRetract (seq N)) := by
      intro l
      have hle : seq (nCoord l) ≤ seq N := hmono.monotone (Finset.le_sup (Finset.mem_univ l))
      have hmono_rng : ∀ {β₁ β₂ : OmegaOne}, β₁ ≤ β₂ →
          range (truncRetract β₁) ⊆ range (truncRetract β₂) := by
        intro β₁ β₂ hβ _ ⟨z, hz⟩
        subst hz
        induction z using OnePoint.rec with
        | infty => exact ⟨OnePoint.infty, rfl⟩
        | coe u =>
          by_cases hu : u.val < β₁
          · refine ⟨OnePoint.some u, ?_⟩
            have hu₂ : u.val < β₂ := hu.trans_le hβ
            simp only [truncRetract, hu, hu₂, ↓reduceIte]
          · exact ⟨OnePoint.infty, by simp only [truncRetract, hu, ↓reduceIte]⟩
      exact hmono_rng hle (hnCoord l)
    have hδle : δFun y ≤ γ := (hdom N y hyN).trans (le_ciSup hbdd (N + 1))
    exact hδFun y hy_notF γ hδle x rfl hxF

private lemma inSokolovClass_KSpace : InSokolovClass KSpace where
  lindelof_pow m := inferInstance
  tight_pow m := hasCountableTightness_pi_fin_KSpace m
  exists_retraction d F hF := by
    have hclub : IsClub (⋂ n : ℕ, {γ : OmegaOne | ∀ x ∈ F n, (truncRetract γ ∘ x) ∈ F n}) :=
      isClub_iInter_nat fun n => isClub_truncRetract_preserves (hF n)
    rcases isStationary_statA_compl _ hclub with ⟨γ, hγC, hγnotA⟩
    refine ⟨truncRetract γ, continuous_truncRetract hγnotA, truncRetract_idem γ,
      hasCountableNetwork_range_truncRetract γ, fun n => mem_iInter.mp hγC n⟩

/-! ### 6. Disproof of `CompactIteratedCpLindelofImpliesCorson` -/

/-- Disproof of `CpTheoryAndFunctionSpaces.CompactIteratedCpLindelofImpliesCorson` in pure ZFC,
formalizing Sokolov's 1993 non-Corson compactum `KSpace` whose entire iterated `C_p`-chain
consists of Lindelöf spaces. -/
theorem disproved : ¬ CompactIteratedCpLindelofImpliesCorson := by
  intro h
  have hCorson : CorsonCompactSpace KSpace := by
    refine h KSpace inferInstance inferInstance inferInstance ?_
    intro F _ hF0 hFstep
    have hIn : ∀ n : ℕ, InSokolovClass (F n) := by
      intro n
      induction n with
      | zero =>
        rcases hF0 with ⟨e⟩
        exact inSokolovClass_of_homeomorph e.symm inSokolovClass_KSpace
      | succ n ih =>
        rcases hFstep n with ⟨e⟩
        exact inSokolovClass_of_homeomorph e.symm (inSokolovClass_cpSpace ih)
    intro n
    exact lindelofSpace_of_inSokolovClass (hIn (n + 1))
  exact not_corsonCompactSpace_KSpace hCorson

end TopologyByExample.OpenProblems.Solutions.TbeOp0155
