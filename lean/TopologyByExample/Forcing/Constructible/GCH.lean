/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Constructible.CondensationHull
public import TopologyByExample.Forcing.Constructible.StageSize

/-!
# The generalized continuum hypothesis in `L`

Gödel's theorem: in a transitive model of the axiom of constructibility every subset of an infinite
cardinal `κ` belongs to `L_(κ⁺)`, and therefore the generalized continuum hypothesis holds.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Every infinite cardinal `κ ∈ M` has a limit ordinal rank (`Order.IsSuccLimit κ.rank`). -/
theorem isSuccLimit_rank_of_isCardinalIn {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    Order.IsSuccLimit κ.rank := by
  have h0lt : 0 < κ.rank := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, Ordinal.toZFSet_zero, hκCard.1.toZFSet_rank_eq]
    exact hWκ (zfNat_mem_omega 0)
  refine ⟨not_isMin_iff.mpr ⟨0, h0lt⟩, fun β hcov => ?_⟩
  have hEq : κ.rank = Order.succ β :=
    (le_antisymm (Order.succ_le_of_lt hcov.lt)
      (le_of_not_gt fun h => hcov.2 (Order.lt_succ β) h)).symm
  have hκEq : κ = insert β.toZFSet β.toZFSet := by
    rw [← hκCard.1.toZFSet_rank_eq, hEq, toZFSet_succ]
  have hβM : β.toZFSet ∈ M := TransitiveModel.trans hκM (hκEq ▸ ZFSet.mem_insert _ _)
  have hWβ : ZFSet.omega.{u} ⊆ β.toZFSet := by
    intro n hnW
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    have hk1 : zfNat.{u} (k + 1) ∈ insert β.toZFSet β.toZFSet :=
      hκEq ▸ hWκ (zfNat_mem_omega (k + 1))
    rcases ZFSet.mem_insert_iff.mp hk1 with heq | hmem
    · exact heq ▸ ZFSet.mem_insert (zfNat k) (zfNat k)
    · exact (ZFSet.isOrdinal_toZFSet β).isTransitive _ hmem (ZFSet.mem_insert _ _)
  have hinj : HasInjectionIn M κ β.toZFSet :=
    hκEq ▸ hasInjectionIn_insert_card hβM hWβ hβM
  exact hκCard.2 β.toZFSet (hκEq ▸ ZFSet.mem_insert _ _) hinj

/-- **Key GCH Containment in `L`**: under `SatisfiesAxLProp M`, every subset of an infinite
cardinal `κ ∈ M` that lies in `M` belongs to `lStage (cardSuccIn M κ).rank`. -/
theorem powersetIn_subset_lStage_cardSucc (hAx : SatisfiesAxLProp M) {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) :
    TransitiveModel.powersetIn M κ ⊆ lStage (cardSuccIn M κ).rank := by
  intro y hyP
  have hyM : y ∈ M := TransitiveModel.trans (TransitiveModel.powersetIn_mem hκM) hyP
  have hySub : y ⊆ κ := ((TransitiveModel.mem_powersetIn hκM).mp hyP).2
  obtain ⟨α, hαM, hyLα⟩ := (condensation_class TransitiveModel.trans hAx).2.2.2.2.2 y |>.mp hyM
  -- Pick a limit ordinal `lam > max α (max κ.rank ω)` in `M` via `cardSuccIn`.
  let baseOrd := max α (max κ.rank Ordinal.omega0.{u})
  let base := baseOrd.toZFSet
  have hBaseM : base ∈ M := by
    dsimp only [base, baseOrd]
    rcases le_total α (max κ.rank Ordinal.omega0.{u}) with h1 | h1
    · rw [max_eq_right h1]
      rcases le_total κ.rank Ordinal.omega0.{u} with h2 | h2
      · rw [max_eq_right h2, omega0_toZFSet_eq_omega]; exact TransitiveModel.omega_mem
      · rw [max_eq_left h2, hκCard.1.toZFSet_rank_eq]; exact hκM
    · rw [max_eq_left h1]; exact hαM
  have hBaseOrd : ZFSet.IsOrdinal base := ZFSet.isOrdinal_toZFSet baseOrd
  let lamZ := cardSuccIn M base
  have hLamZM : lamZ ∈ M := cardSuccIn_mem hBaseM
  have hLamCard : IsCardinalIn M lamZ := isCardinalIn_cardSuccIn hBaseM
  have hBaseLt : base ∈ lamZ := mem_cardSuccIn_of_isOrdinal hBaseM hBaseOrd
  let lam := lamZ.rank
  have hBaseLtOrd : baseOrd < lam := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hLamCard.1.toZFSet_rank_eq]; exact hBaseLt
  have hOmLt : Ordinal.omega0.{u} < lam :=
    lt_of_le_of_lt (le_trans (le_max_right _ _) (le_max_right _ _)) hBaseLtOrd
  have hαLt : α < lam := lt_of_le_of_lt (le_max_left _ _) hBaseLtOrd
  have hκLt : κ.rank < lam :=
    lt_of_le_of_lt (le_trans (le_max_left _ _) (le_max_right _ _)) hBaseLtOrd
  have hWlam : ZFSet.omega.{u} ⊆ lamZ := by
    rw [← omega0_toZFSet_eq_omega, ← hLamCard.1.toZFSet_rank_eq]
    exact (ZFSet.isOrdinal_toZFSet lam).isTransitive _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hOmLt)
  have hLamLim : Order.IsSuccLimit lam := isSuccLimit_rank_of_isCardinalIn hLamZM hLamCard hWlam
  have hXSub : insert y κ ⊆ lStage lam := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzκ
    · exact lStage_mono (le_of_lt hαLt) hyLα
    · have hzOrd := hκCard.1.mem hzκ
      have hzLt : z.rank < lam := lt_trans
        (by rw [← Ordinal.toZFSet_mem_toZFSet_iff, hzOrd.toZFSet_rank_eq, hκCard.1.toZFSet_rank_eq];
            exact hzκ) hκLt
      rw [← hzOrd.toZFSet_rank_eq]
      exact toZFSet_mem_lStage_of_lt hzLt
  obtain ⟨_, hXH, _, β, _, _, _, _, hβSucc, _, hFunc, hPair, _, _, _⟩ :=
    condensation_skolemHull hAx hLamLim hOmLt (hLamCard.1.toZFSet_rank_eq.symm ▸ hLamZM)
      hκM hκCard hWκ (TransitiveModel.insert_mem hyM hκM) hXSub ⟨y, ZFSet.mem_insert _ _⟩
      (hasInjectionIn_insert_card hκM hWκ hyM)
  let H := skolemHull (lStage lam) (lOrder lam) (insert y κ)
  have hκH : κ ⊆ H := fun z hz => hXH (ZFSet.mem_insert_of_mem _ hz)
  have hyH : y ∈ H := hXH (ZFSet.mem_insert _ _)
  have hFixκ : ∀ z ∈ κ, mostowskiCollapse { w : ZFSet.{u} | w ∈ H } z = z :=
    mostowskiCollapse_eq_self_of_transitive hκH hκCard.1.isTransitive
  have hFixY : mostowskiCollapse { w : ZFSet.{u} | w ∈ H } y = y := by
    ext z; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, _, hwy, rfl⟩; rwa [hFixκ w (hySub hwy)]
    · intro hzy; exact ⟨z, hκH (hySub hzy), hzy, hFixκ z (hySub hzy)⟩
  have hyLβ : y ∈ lStage β := by
    have hπy : mostowskiCollapse { w : ZFSet.{u} | w ∈ H } y ∈ lStage β :=
      (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair y hyH))).2
    rwa [hFixY] at hπy
  have hβLt : β < (cardSuccIn M κ).rank := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_cardSuccIn hκM).toZFSet_rank_eq]
    exact hβSucc
  exact lStage_mono (le_of_lt hβLt) hyLβ

/-- **Gödel's GCH Theorem in `L`**: every `[TransitiveModel M]` satisfying `axL` satisfies
`GCHIn M`. -/
theorem gchIn_of_satisfies_axL (hAx : Satisfies M axL.{u}) : GCHIn M := by
  have hProp : SatisfiesAxLProp M :=
    (satisfies_axL_iff TransitiveModel.trans (TransitiveModel.empty_mem M)).mp hAx
  intro κ hκM hκCard hWκ
  have hκpM : cardSuccIn M κ ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M (cardSuccIn M κ) := isCardinalIn_cardSuccIn hκM
  have hWκp : ZFSet.omega.{u} ⊆ cardSuccIn M κ := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ hz)
  have hStageM : lStage (cardSuccIn M κ).rank ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 (cardSuccIn M κ).rank
      (hκpCard.1.toZFSet_rank_eq.symm ▸ hκpM)).2.1
  have hPowSub : TransitiveModel.powersetIn M κ ⊆ lStage (cardSuccIn M κ).rank :=
    powersetIn_subset_lStage_cardSucc hProp hκM hκCard hWκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hκM) hStageM hκpM
    (hasInjectionIn_of_subset (TransitiveModel.powersetIn_mem hκM) hPowSub)
    (hasInjectionIn_lStage_card hProp hκpM hκpCard hWκp hκpM hκpCard.1 (hasInjectionIn_refl hκpM))

end TopologyByExample.Forcing
