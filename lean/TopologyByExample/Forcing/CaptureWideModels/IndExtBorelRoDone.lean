/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTowerRo
public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanFinish
public import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Non-positive fiber avoidance and `towerRO_case2_borel_step`

Completes `TowerRO S'` for a Case 2 Borel-cone (`C_l ↾ B`) successor step
`S' : RemapStageData s c P_tag (insert δ δ)` over `S : RemapStageData s c P_tag δ`:

1. `IsCodeTree` and `hasEval_of_codeTree`: a purely `Δ₀`, extension-absolute
   syntactic well-foundedness witness `(D, α, r)` for a deterministic Cantor
   Borel code `C ⊆ codeBase (zfNat l)`, guaranteeing `HasEval` in every
   transitive model containing `(C, D, α, r)`.
2. `nonpos_fiber_false_of_padLeft`: every non-positive `Wₙ`-Cantor code `C_E`
   of arity `l > 0` (whose trace on `c.X^l` is non-positive) fails at
   `takeFirst l n z_{l+n}` using `HasPosExt.pos_ext_swap`,
   `hasEval_swapBlocksCode`, and `R.code_nonpos_false`.
3. `towerRO_case2_borel_step`: applies `towerRO_of_dense_roMap_tower` to
   `R.toReadTableTower.shift_borel l hq₀`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet CaptureFormula

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Syntactic code-tree witnesses and `hasEval_of_codeTree` -/

private theorem tag2_ne0_rd {i j b : ZFSet.{u}} :
    ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ≠ zfNat 0 := fun h ↦
  ZFSet.notMem_empty _ (h ▸ (show {zfNat.{u} 2} ∈ ZFSet.pair (zfNat 2) _ from ZFSet.mem_insert _ _))

private theorem tag2_ne1_rd {i j b : ZFSet.{u}} :
    ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ≠ zfNat 1 := fun h ↦ by
  have hm : {zfNat.{u} 2} ∈ (zfNat 1 : ZFSet.{u}) := h ▸ ZFSet.mem_insert _ _
  change {zfNat.{u} 2} ∈ ({∅} : ZFSet.{u}) at hm
  exact ZFSet.notMem_empty _ (ZFSet.mem_singleton.mp hm ▸ ZFSet.mem_singleton.mpr rfl)

private theorem codeLabel_mem_rd {V : Set ZFSet.{u}} [TransitiveModel V] (m : ℕ) :
    codeLabel (zfNat.{u} m) ∈ V := by
  have h0 : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hm : zfNat.{u} m ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
  have hpm := prod_mem (omega_mem (M := V)) (prod_mem hm (prod_mem omega_mem omega_mem))
  exact union_mem (insert_mem h0 (singleton_mem h1)) (sep_mem_of_definable (by zfdef) hpm)

/-- Syntactic well-foundedness witness `(D, α, r)` for a deterministic Borel
code `C ⊆ codeBase l` with ordinal bound `α ∈ κ`. -/
def IsCodeTree (κ l C D α r : ZFSet.{u}) : Prop :=
  C ⊆ codeBase l ∧ IsDetCode C ∧
  α.IsOrdinal ∧ α ∈ κ ∧
  ZFSet.IsFunc D α r ∧
  ∅ ∈ D ∧
  D ⊆ finSeqs ZFSet.omega.{u} ∧
  ∀ s ∈ D,
    (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∨
    (ZFSet.pair s (zfNat 0) ∈ C ∧ snocSeq s (zfNat 0) ∈ D ∧
      ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧ ZFSet.pair (snocSeq s (zfNat 0)) γ' ∈ r) ∨
    (ZFSet.pair s (zfNat 1) ∈ C ∧ ∀ k ∈ ZFSet.omega.{u}, snocSeq s k ∈ D ∧
      ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧ ZFSet.pair (snocSeq s k) γ' ∈ r)

set_option linter.longDeclaration false in
/-- Any syntactic `IsCodeTree` witness induces a unique `HasEval` on Cantor
space in every transitive model `W` containing `(C, D, α, r)`. -/
theorem hasEval_of_codeTree {W : Set ZFSet.{u}} [TransitiveModel W] {l : ℕ}
    {κ C D α r : ZFSet.{u}}
    (hCm : C ∈ W) (hDm : D ∈ W) (hαm : α ∈ W) (hrm : r ∈ W)
    (ht : IsCodeTree κ (zfNat l) C D α r) :
    ∃ E ∈ W, IsCodeEval W (cantorRealsIn W) (zfNat l) C E α r ∧
      dom E = D ∧ ∅ ∈ dom E ∧
      HasEval W (cantorRealsIn W) (zfNat l) C (apply E ∅) := by
  obtain ⟨hCsub, hdet, hαord, -, hrf, h0D, hDfs, hnode⟩ := ht
  have hcr : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hlw : zfNat.{u} l ∈ ZFSet.omega.{u} := zfNat_mem_omega l
  have hlm : zfNat.{u} l ∈ W := TransitiveModel.trans omega_mem hlw
  have hTl : tuples W (cantorRealsIn W) (zfNat l) ∈ W := tuples_mem _ hcr _ hlm
  have hPTl : powersetIn W (tuples W (cantorRealsIn W) (zfNat l)) ∈ W := powersetIn_mem hTl
  let pool := powersetIn W (ZFSet.prod D (powersetIn W (tuples W (cantorRealsIn W) (zfNat l))))
  have hpool_m : pool ∈ W := powersetIn_mem (prod_mem hDm hPTl)
  let D_lt (β : ZFSet.{u}) := ZFSet.sep (fun s ↦ ∃ γ ∈ β, ZFSet.pair s γ ∈ r) D
  have hDlt_m : ∀ β ∈ W, D_lt β ∈ W := fun β hβ ↦ by
    have _ := hrm; have _ := hβ; exact sep_mem_of_definable (by zfdef) hDm
  have hsn_eq : Definable3 W fun s' s k ↦ s' = snocSeq s k := def_snocSeq (V := W)
  let isNodeEq (E s A : ZFSet.{u}) : Prop :=
    (∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
      A = cylSet W (cantorRealsIn W) (zfNat l) i j b) ∨
    (ZFSet.pair s (zfNat 0) ∈ C ∧
      A = CaptureTraces.neg (tuples W (cantorRealsIn W) (zfNat l))
        (apply E (snocSeq s (zfNat 0)))) ∨
    (ZFSet.pair s (zfNat 1) ∈ C ∧
      A = ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply E (snocSeq s k))
        (tuples W (cantorRealsIn W) (zfNat l)))
  have hisNode_def : Definable3 W isNodeEq := by
    have _ := hCm; have _ := hlm; have _ := hTl; have _ := omega_mem (M := W)
    have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
    have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
    have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    have _ := finSeqs_mem_of_mem (M := W) omega_mem
    have hd : Definable3 W fun E s A ↦
        (∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
          ∀ t ∈ W, t ∈ A ↔ t ∈ tuples W (cantorRealsIn W) (zfNat l) ∧
            apply (apply t i) j = b) ∨
        (ZFSet.pair s (zfNat 0) ∈ C ∧
          ∃ s0 ∈ W, s0 = snocSeq s (zfNat 0) ∧
          ∀ t ∈ W, t ∈ A ↔ t ∈ tuples W (cantorRealsIn W) (zfNat l) ∧ t ∉ apply E s0) ∨
        (ZFSet.pair s (zfNat 1) ∈ C ∧
          ∀ t ∈ W, t ∈ A ↔ t ∈ tuples W (cantorRealsIn W) (zfNat l) ∧
            ∃ k ∈ ZFSet.omega.{u}, ∃ sk ∈ W, sk = snocSeq s k ∧ t ∈ apply E sk) := by
      zfdef [def_app, app_mem, hsn_eq]
    refine hd.of_iff fun ρ hρ ↦ ?_
    let E := ρ 0; let s := ρ 1; let A := ρ 2
    have hsm : s ∈ W := hρ 1; have hAm : A ∈ W := hρ 2
    change (_ ∨ _ ∨ _) ↔ isNodeEq E s A
    refine or_congr (exists_congr fun i ↦ and_congr_right fun _ ↦
      exists_congr fun j ↦ and_congr_right fun _ ↦
      exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_)
      (or_congr (and_congr_right fun _ ↦ ?_) (and_congr_right fun _ ↦ ?_))
    · exact ⟨fun h ↦ ZFSet.ext fun t ↦ by
        by_cases ht : t ∈ W
        · exact (h t ht).trans (by
            dsimp only [cylSet]; exact (ZFSet.mem_sep (p := fun u ↦ apply (apply u i) j = b)).symm)
        · exact ⟨fun ha ↦ (ht (TransitiveModel.trans hAm ha)).elim,
            fun hs ↦ (ht (TransitiveModel.trans hTl (ZFSet.mem_sep.mp hs).1)).elim⟩,
        fun he t _ ↦ by change t ∈ A ↔ _; rw [he]; dsimp only [cylSet]; exact ZFSet.mem_sep⟩
    · exact ⟨fun ⟨_, _, hs0, h⟩ ↦ ZFSet.ext fun t ↦ by
        rw [CaptureTraces.mem_neg]; subst hs0
        by_cases ht : t ∈ W
        · exact h t ht
        · exact ⟨fun ha ↦ (ht (TransitiveModel.trans hAm ha)).elim,
            fun hs ↦ (ht (TransitiveModel.trans hTl hs.1)).elim⟩,
        fun he ↦ ⟨snocSeq s (zfNat 0),
          snocSeq_mem hsm (TransitiveModel.trans omega_mem (zfNat_mem_omega 0)), rfl,
          fun t _ ↦ by change t ∈ A ↔ _; rw [he, CaptureTraces.mem_neg]⟩⟩
    · exact ⟨fun h ↦ ZFSet.ext fun t ↦ by
        rw [ZFSet.mem_sep]
        by_cases ht : t ∈ W
        · exact (h t ht).trans (and_congr_right fun _ ↦ exists_congr fun k ↦
            and_congr_right fun _ ↦ ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
              fun hm ↦ ⟨snocSeq s k, snocSeq_mem hsm (TransitiveModel.trans omega_mem ‹k ∈ _›),
                rfl, hm⟩⟩)
        · exact ⟨fun ha ↦ (ht (TransitiveModel.trans hAm ha)).elim,
            fun hs ↦ (ht (TransitiveModel.trans hTl hs.1)).elim⟩,
        fun he t _ ↦ by
          change t ∈ A ↔ _
          rw [he, ZFSet.mem_sep]
          exact and_congr_right fun _ ↦ exists_congr fun k ↦
            and_congr_right fun hk ↦ ⟨fun hm ↦ ⟨snocSeq s k,
                snocSeq_mem hsm (TransitiveModel.trans omega_mem hk), rfl, hm⟩,
              fun ⟨_, _, hse, hm⟩ ↦ hse ▸ hm⟩⟩
  let isPartial (β E : ZFSet.{u}) : Prop :=
    E ∈ pool ∧
    ZFSet.IsFunc (D_lt β) (powersetIn W (tuples W (cantorRealsIn W) (zfNat l))) E ∧
    ∀ s ∈ D_lt β, isNodeEq E s (apply E s)
  have hdef_part : Definable2 W isPartial := by
    have _ := hpool_m; have _ := hDm; have _ := hrm; have _ := hPTl
    have hd : Definable2 W fun β E ↦
        E ∈ pool ∧
        (∀ z ∈ E, ∃ s ∈ D, (∃ γ ∈ β, ZFSet.pair s γ ∈ r) ∧ ∃ A ∈ powersetIn W
          (tuples W (cantorRealsIn W) (zfNat l)), z = ZFSet.pair s A) ∧
        (∀ s ∈ D, (∃ γ ∈ β, ZFSet.pair s γ ∈ r) →
          ∃ A ∈ powersetIn W (tuples W (cantorRealsIn W) (zfNat l)),
            ZFSet.pair s A ∈ E ∧ ∀ A' ∈ W, ZFSet.pair s A' ∈ E → A' = A) ∧
        ∀ s ∈ D, (∃ γ ∈ β, ZFSet.pair s γ ∈ r) → isNodeEq E s (apply E s) := by
      zfdef [hisNode_def, def_app, app_mem]
    refine hd.of_iff fun ρ _ ↦ and_congr_right fun hEp ↦ ?_
    constructor
    · rintro ⟨hsub, htot, hnd⟩
      refine ⟨⟨fun z hz ↦ by
          obtain ⟨s, hs, hγ, A, hA, rfl⟩ := hsub z hz
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hs, hγ⟩, hA⟩,
        fun s hs ↦ by
          obtain ⟨hsD, hγ⟩ := ZFSet.mem_sep.mp hs
          obtain ⟨A, hA, hpair, hu⟩ := htot s hsD hγ
          refine ⟨A, hpair, fun A' hA' ↦ ?_⟩
          obtain ⟨_, _, _, A₁, hA₁, he⟩ := hsub _ hA'
          have hA'e := (ZFSet.pair_inj.mp he).2
          exact hu A' (TransitiveModel.trans hPTl (hA'e ▸ hA₁)) hA'⟩,
        fun s hs ↦ let ⟨hsD, hγ⟩ := ZFSet.mem_sep.mp hs; hnd s hsD hγ⟩
    · rintro ⟨hf, hnd⟩
      refine ⟨fun z hz ↦ by
          obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
          exact ⟨s, (ZFSet.mem_sep.mp hs).1, (ZFSet.mem_sep.mp hs).2, A, hA, rfl⟩,
        fun s hsD hγ ↦ by
          obtain ⟨A, hA, hu⟩ := hf.2 s (ZFSet.mem_sep.mpr ⟨hsD, hγ⟩)
          exact ⟨A, (ZFSet.pair_mem_prod.mp (hf.1 hA)).2, hA, fun A' _ hA' ↦ hu A' hA'⟩,
        fun s hsD hγ ↦ hnd s (ZFSet.mem_sep.mpr ⟨hsD, hγ⟩)⟩
  have hr_eq : ∀ {s γ₁ γ₂}, ZFSet.pair s γ₁ ∈ r → ZFSet.pair s γ₂ ∈ r → γ₁ = γ₂ :=
    fun h1 h2 ↦ (apply_eq_of_mem (isFunction_of_isFunc hrf) h1).symm.trans
      (apply_eq_of_mem (isFunction_of_isFunc hrf) h2)
  have hsn_in : ∀ {β s γ γ' k}, β.IsOrdinal → β ⊆ α → γ ∈ β → γ' ∈ γ →
      ZFSet.pair s γ ∈ r → ZFSet.pair (snocSeq s k) γ' ∈ r → snocSeq s k ∈ D →
      snocSeq s k ∈ D_lt β := fun hβo _ hγβ hγ'γ _ hsn_r hsnD ↦
    ZFSet.mem_sep.mpr ⟨hsnD, _, hβo.isTransitive _ hγβ hγ'γ, hsn_r⟩
  have hcyl_m : ∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
      cylSet W (cantorRealsIn W) (zfNat l) i j b ∈
        powersetIn W (tuples W (cantorRealsIn W) (zfNat l)) := fun i hi j hj b hb ↦ by
    have _ := hTl; have _ := TransitiveModel.trans hlm hi
    have _ := TransitiveModel.trans (omega_mem (M := W)) hj
    have _ := TransitiveModel.trans (omega_mem (M := W)) hb
    have h1 : cylSet W (cantorRealsIn W) (zfNat l) i j b ∈ W :=
      sep_mem_of_definable (by zfdef [def_app, app_mem] :
        Definable1 W fun t ↦ apply (apply t i) j = b) hTl
    exact (mem_powersetIn hTl).mpr ⟨h1, ZFSet.sep_subset⟩
  have hnode_uniq : ∀ {E s A₁ A₂}, isNodeEq E s A₁ → isNodeEq E s A₂ → A₁ = A₂ := by
    intro E s A₁ A₂ h1 h2
    rcases h1 with ⟨_, _, _, _, _, _, hC1, rfl⟩ | ⟨hC1, rfl⟩ | ⟨hC1, rfl⟩
    · rcases h2 with ⟨_, _, _, _, _, _, hC2, rfl⟩ | ⟨hC2, _⟩ | ⟨hC2, _⟩
      · have hp := ZFSet.pair_inj.mp (hdet s _ _ hC1 hC2)
        have hp1 := ZFSet.pair_inj.mp hp.2; have hp2 := ZFSet.pair_inj.mp hp1.2
        rw [hp1.1, hp2.1, hp2.2]
      · exact (tag2_ne0_rd (hdet s _ _ hC1 hC2)).elim
      · exact (tag2_ne1_rd (hdet s _ _ hC1 hC2)).elim
    · rcases h2 with ⟨_, _, _, _, _, _, hC2, _⟩ | ⟨_, rfl⟩ | ⟨hC2, _⟩
      · exact (tag2_ne0_rd (hdet s _ _ hC2 hC1)).elim
      · rfl
      · exact (zfNat_injective (hdet s _ _ hC1 hC2) |> Nat.noConfusion)
    · rcases h2 with ⟨_, _, _, _, _, _, hC2, _⟩ | ⟨hC2, _⟩ | ⟨_, rfl⟩
      · exact (tag2_ne1_rd (hdet s _ _ hC2 hC1)).elim
      · exact (zfNat_injective (hdet s _ _ hC2 hC1) |> Nat.noConfusion)
      · rfl
  have hagree : ∀ {β₁ β₂ E₁ E₂}, β₁.IsOrdinal → β₂.IsOrdinal → β₁ ⊆ α → β₂ ⊆ α →
      isPartial β₁ E₁ → isPartial β₂ E₂ →
      ∀ s ∈ D_lt β₁, s ∈ D_lt β₂ → apply E₁ s = apply E₂ s := by
    have hagree_aux : ∀ β₁ β₂ E₁ E₂, β₁.IsOrdinal → β₂.IsOrdinal → β₁ ⊆ α → β₂ ⊆ α →
      isPartial β₁ E₁ → isPartial β₂ E₂ →
      ∀ s ∈ D_lt β₁, s ∈ D_lt β₂ → apply E₁ s = apply E₂ s := by
      intro β₁ β₂ E₁ E₂ hβ₁o hβ₂o hβ₁s hβ₂s h1 h2 s hs1 hs2
      obtain ⟨hsD, γ, hγ1, hsγ⟩ := ZFSet.mem_sep.mp hs1
      have hsub : ∀ γ, ∀ s, s ∈ D_lt β₁ → s ∈ D_lt β₂ → ZFSet.pair s γ ∈ r →
          apply E₁ s = apply E₂ s := by
        intro γ; induction γ using ZFSet.inductionOn with
        | h γ ih =>
          intro s hs1 hs2 hsγ
          obtain ⟨hsD, γ₁, hγ1, hsγ1⟩ := ZFSet.mem_sep.mp hs1
          obtain ⟨_, γ₂, hγ2, hsγ2⟩ := ZFSet.mem_sep.mp hs2
          have := hr_eq hsγ1 hsγ; subst this
          have := hr_eq hsγ2 hsγ; subst this
          rcases hnode s hsD with ⟨i, hi, j, hj, b, hb, hC⟩ |
              ⟨hC, hsnD, γ', _, γ'', hlt, hs1', hsn1⟩ | ⟨hC, hsn⟩
          · exact (hnode_uniq (h1.2.2 s hs1) (.inl ⟨i, hi, j, hj, b, hb, hC, rfl⟩)).trans
              (hnode_uniq (h2.2.2 s hs2) (.inl ⟨i, hi, j, hj, b, hb, hC, rfl⟩)).symm
          · have := hr_eq hs1' hsγ; subst this
            have hsn1m := hsn_in hβ₁o hβ₁s hγ1 hlt hsγ hsn1 hsnD
            have hsn2m := hsn_in hβ₂o hβ₂s hγ2 hlt hsγ hsn1 hsnD
            rw [hnode_uniq (h1.2.2 s hs1) (.inr (.inl ⟨hC, rfl⟩)),
                hnode_uniq (h2.2.2 s hs2) (.inr (.inl ⟨hC, rfl⟩)),
                ih γ'' hlt _ hsn1m hsn2m hsn1]
          · rw [hnode_uniq (h1.2.2 s hs1) (.inr (.inr ⟨hC, rfl⟩)),
                hnode_uniq (h2.2.2 s hs2) (.inr (.inr ⟨hC, rfl⟩))]
            refine ZFSet.ext fun t ↦ ?_
            rw [ZFSet.mem_sep, ZFSet.mem_sep]
            refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
            obtain ⟨hsnD, γ', _, γ'', hlt, hs1', hsn1⟩ := hsn k hk
            have := hr_eq hs1' hsγ; subst this
            have hsn1m := hsn_in hβ₁o hβ₁s hγ1 hlt hsγ hsn1 hsnD
            have hsn2m := hsn_in hβ₂o hβ₂s hγ2 hlt hsγ hsn1 hsnD
            rw [ih γ'' hlt _ hsn1m hsn2m hsn1]
      exact hsub γ s hs1 hs2 hsγ
    intro β₁ β₂ E₁ E₂; exact hagree_aux β₁ β₂ E₁ E₂
  have hEx_layer : ∀ β ∈ α, ∀ E_lt ∈ pool, isPartial β E_lt →
      ∃ E ∈ pool, isPartial (insert β β) E := by
    intro β hβα E_lt hElt_p hElt
    have hβo := hαord.mem hβα
    have hβm : β ∈ W := TransitiveModel.trans hαm hβα
    have hDβ_m : ZFSet.sep (fun s ↦ ZFSet.pair s β ∈ r) D ∈ W := by
      have _ := hrm; have _ := hβm; exact sep_mem_of_definable (by zfdef) hDm
    have hElt_m : E_lt ∈ W := ((mem_powersetIn (prod_mem hDm hPTl)).mp hElt_p).1
    have hrel_def : Definable2 W fun s A ↦ isNodeEq E_lt s A := by
      have _ := hElt_m; zfdef [hisNode_def]
    have hrel_ex : ∀ s ∈ ZFSet.sep (fun s ↦ ZFSet.pair s β ∈ r) D,
        ∃ A ∈ powersetIn W (tuples W (cantorRealsIn W) (zfNat l)), isNodeEq E_lt s A := by
      intro s hs
      obtain ⟨hsD, _⟩ := ZFSet.mem_sep.mp hs
      rcases hnode s hsD with ⟨i, hi, j, hj, b, hb, hC⟩ | ⟨hC, _, _⟩ | ⟨hC, _⟩
      · exact ⟨_, hcyl_m i hi j hj b hb, .inl ⟨i, hi, j, hj, b, hb, hC, rfl⟩⟩
      · refine ⟨_, (mem_powersetIn hTl).mpr ?_, .inr (.inl ⟨hC, rfl⟩)⟩
        have h0m : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
        have _ := hTl; have _ := apply_mem hElt_m (snocSeq_mem (TransitiveModel.trans hDm hsD) h0m)
        exact ⟨sep_mem_of_definable (by zfdef) hTl, ZFSet.sep_subset⟩
      · refine ⟨_, (mem_powersetIn hTl).mpr ?_, .inr (.inr ⟨hC, rfl⟩)⟩
        have _ := hTl; have _ := hElt_m; have _ := omega_mem (M := W)
        have _ := TransitiveModel.trans hDm hsD
        have hsn_m : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
        exact ⟨sep_mem_of_definable (by zfdef [def_app, app_mem, hsn_eq, hsn_m]) hTl,
          ZFSet.sep_subset⟩
    let g := ZFSet.pairSep (isNodeEq E_lt) (ZFSet.sep (fun s ↦ ZFSet.pair s β ∈ r) D)
      (powersetIn W (tuples W (cantorRealsIn W) (zfNat l)))
    have hgm : g ∈ W := pairSep_mem hrel_def hDβ_m hPTl
    have hgf : ZFSet.IsFunc (ZFSet.sep (fun s ↦ ZFSet.pair s β ∈ r) D)
        (powersetIn W (tuples W (cantorRealsIn W) (zfNat l))) g :=
      ⟨Filling.pairSep_subset, fun s hs ↦ by
        obtain ⟨A, hAP, hA⟩ := hrel_ex s hs
        exact ⟨A, Filling.pair_mem_pairSep.mpr ⟨hs, hAP, hA⟩,
          fun _ hA' ↦ hnode_uniq (Filling.pair_mem_pairSep.mp hA').2.2 hA⟩⟩
    let E := E_lt ∪ g
    have hEm : E ∈ W := union_mem hElt_m hgm
    have hEsub : E ⊆ ZFSet.prod D (powersetIn W (tuples W (cantorRealsIn W) (zfNat l))) :=
      fun z hz ↦ (ZFSet.mem_union.mp hz).elim
        (((mem_powersetIn (prod_mem hDm hPTl)).mp hElt_p).2 ·)
        fun hzg ↦ by
          obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hzg)
          exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hs).1, hA⟩
    have hEf : ZFSet.IsFunc (D_lt (insert β β))
        (powersetIn W (tuples W (cantorRealsIn W) (zfNat l))) E := by
      refine ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim
          (fun h1 ↦ by
            obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hElt.2.1.1 h1)
            obtain ⟨hsD, γ, hγβ, hsγ⟩ := ZFSet.mem_sep.mp hs
            exact ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.mem_sep.mpr ⟨hsD, γ, ZFSet.mem_insert_of_mem _ hγβ, hsγ⟩, hA⟩)
          (fun h2 ↦ by
            obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 h2)
            obtain ⟨hsD, hsβ⟩ := ZFSet.mem_sep.mp hs
            exact ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.mem_sep.mpr ⟨hsD, β, ZFSet.mem_insert β β, hsβ⟩, hA⟩),
        fun s hs ↦ ?_⟩
      obtain ⟨hsD, γ, hγi, hsγ⟩ := ZFSet.mem_sep.mp hs
      rcases ZFSet.mem_insert_iff.mp hγi with heq | hγβ
      · obtain ⟨A, hA, hu⟩ := hgf.2 s (ZFSet.mem_sep.mpr ⟨hsD, heq ▸ hsγ⟩)
        refine ⟨A, ZFSet.mem_union.mpr (.inr hA), fun A' hA' ↦
          (ZFSet.mem_union.mp hA').elim (fun h1 ↦ by
            obtain ⟨_, γ', hγ'β, hsγ'⟩ := ZFSet.mem_sep.mp
              (ZFSet.pair_mem_prod.mp (hElt.2.1.1 h1)).1
            exact (ZFSet.mem_irrefl β (hr_eq hsγ' (heq ▸ hsγ) ▸ hγ'β)).elim) (hu A')⟩
      · have hs1 : s ∈ D_lt β := ZFSet.mem_sep.mpr ⟨hsD, γ, hγβ, hsγ⟩
        obtain ⟨A, hA, hu⟩ := hElt.2.1.2 s hs1
        refine ⟨A, ZFSet.mem_union.mpr (.inl hA), fun A' hA' ↦
          (ZFSet.mem_union.mp hA').elim (hu A') (fun h2 ↦ by
            obtain ⟨_, hsβ⟩ := ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hgf.1 h2)).1
            exact (ZFSet.mem_irrefl β (hr_eq hsγ hsβ ▸ hγβ)).elim)⟩
    have hE_eq_lt : ∀ {s}, s ∈ D_lt β → apply E s = apply E_lt s := fun {s} hs ↦
      apply_eq_of_mem (isFunction_of_isFunc hEf)
        (ZFSet.mem_union.mpr (.inl (pair_apply_mem (isFunction_of_isFunc hElt.2.1)
          ((dom_eq_of_isFunc hElt.2.1).symm ▸ hs))))
    refine ⟨E, (mem_powersetIn (prod_mem hDm hPTl)).mpr ⟨hEm, hEsub⟩,
      (mem_powersetIn (prod_mem hDm hPTl)).mpr ⟨hEm, hEsub⟩, hEf, fun s hs ↦ ?_⟩
    obtain ⟨hsD, γ, hγi, hsγ⟩ := ZFSet.mem_sep.mp hs
    rcases ZFSet.mem_insert_iff.mp hγi with heq | hγβ
    · have hsg : s ∈ ZFSet.sep (fun s ↦ ZFSet.pair s β ∈ r) D := ZFSet.mem_sep.mpr ⟨hsD, heq ▸ hsγ⟩
      have hpair_g := pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hsg)
      have hne := (Filling.pair_mem_pairSep.mp hpair_g).2.2
      have hEqs : apply E s = apply g s :=
        apply_eq_of_mem (isFunction_of_isFunc hEf) (ZFSet.mem_union.mpr (.inr hpair_g))
      rw [hEqs]
      rcases hne with ⟨i, hi, j, hj, b, hb, hC, hA⟩ | ⟨hC, hA⟩ | ⟨hC, hA⟩
      · exact .inl ⟨i, hi, j, hj, b, hb, hC, hA⟩
      · obtain ⟨_, hsnD, γ₁, _, γ', hlt, hs1', hsn1⟩ :=
          (hnode s hsD).elim (fun ⟨_, _, _, _, _, _, hC2⟩ ↦ (tag2_ne0_rd (hdet s _ _ hC2 hC)).elim)
            (fun h ↦ h.elim id (fun h1 ↦ (zfNat_injective (hdet s _ _ hC h1.1) |> Nat.noConfusion)))
        have hγe := hr_eq hs1' (heq ▸ hsγ); subst hγe
        have hsnm : snocSeq s (zfNat 0) ∈ D_lt γ := ZFSet.mem_sep.mpr ⟨hsnD, γ', heq ▸ hlt, hsn1⟩
        exact .inr (.inl ⟨hC, hA.trans (congrArg _ (hE_eq_lt (heq ▸ hsnm)).symm)⟩)
      · refine .inr (.inr ⟨hC, hA.trans (ZFSet.ext fun t ↦ ?_)⟩)
        rw [ZFSet.mem_sep, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
        obtain ⟨hsnD, γ₁, _, γ', hlt, hs1', hsn1⟩ :=
          ((hnode s hsD).elim
            (fun ⟨_, _, _, _, _, _, hC2⟩ ↦ (tag2_ne1_rd (hdet s _ _ hC2 hC)).elim)
            (fun h ↦ h.elim
              (fun h0 ↦ (zfNat_injective (hdet s _ _ h0.1 hC) |> Nat.noConfusion))
              id)).2 k hk
        have hγe := hr_eq hs1' (heq ▸ hsγ); subst hγe
        have hsnm : snocSeq s k ∈ D_lt γ := ZFSet.mem_sep.mpr ⟨hsnD, γ', heq ▸ hlt, hsn1⟩
        rw [hE_eq_lt (heq ▸ hsnm)]
    · have hs1 : s ∈ D_lt β := ZFSet.mem_sep.mpr ⟨hsD, γ, hγβ, hsγ⟩
      rw [hE_eq_lt hs1]
      rcases hElt.2.2 s hs1 with ⟨i, hi, j, hj, b, hb, hC, hA⟩ | ⟨hC, hA⟩ | ⟨hC, hA⟩
      · exact .inl ⟨i, hi, j, hj, b, hb, hC, hA⟩
      · obtain ⟨_, hsnD, γ₁, _, γ', hlt, hs1', hsn1⟩ :=
          (hnode s hsD).elim (fun ⟨_, _, _, _, _, _, hC2⟩ ↦ (tag2_ne0_rd (hdet s _ _ hC2 hC)).elim)
            (fun h ↦ h.elim id (fun h1 ↦ (zfNat_injective (hdet s _ _ hC h1.1) |> Nat.noConfusion)))
        have hγe := hr_eq hs1' hsγ; subst hγe
        have hsnm := hsn_in hβo (fun _ h ↦ hαord.isTransitive β hβα h) hγβ hlt hsγ hsn1 hsnD
        exact .inr (.inl ⟨hC, hA.trans (congrArg _ (hE_eq_lt hsnm).symm)⟩)
      · refine .inr (.inr ⟨hC, hA.trans (ZFSet.ext fun t ↦ ?_)⟩)
        rw [ZFSet.mem_sep, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
        obtain ⟨hsnD, γ₁, _, γ', hlt, hs1', hsn1⟩ :=
          ((hnode s hsD).elim
            (fun ⟨_, _, _, _, _, _, hC2⟩ ↦ (tag2_ne1_rd (hdet s _ _ hC2 hC)).elim)
            (fun h ↦ h.elim
              (fun h0 ↦ (zfNat_injective (hdet s _ _ h0.1 hC) |> Nat.noConfusion))
              id)).2 k hk
        have hγe := hr_eq hs1' hsγ; subst hγe
        have hsnm := hsn_in hβo (fun _ h ↦ hαord.isTransitive β hβα h) hγβ hlt hsγ hsn1 hsnD
        rw [hE_eq_lt hsnm]
  have hmk_lt : ∀ β, β.IsOrdinal → β ⊆ α → β ∈ W →
      (∀ γ ∈ β, ∃ E_γ ∈ pool, isPartial (insert γ γ) E_γ) →
      ∃ E_lt ∈ pool, isPartial β E_lt := by
    intro β hβo hβs hβm hprev
    let E_lt := ZFSet.sep (fun p ↦ ∃ γ ∈ β, ∃ E_γ ∈ pool,
      isPartial (insert γ γ) E_γ ∧ p ∈ E_γ) (ZFSet.prod D (powersetIn W
        (tuples W (cantorRealsIn W) (zfNat l))))
    have hElt_m : E_lt ∈ W := by
      have _ := hβm; have _ := hpool_m; have _ := hDm; have _ := hPTl
      have hdef_ins : Definable2 W fun y x ↦ y = insert x x := by
        have hd : Definable2 W fun y x ↦ (∀ z ∈ y, z ∈ x ∨ z = x) ∧
            x ∈ y ∧ ∀ z ∈ x, z ∈ y := by zfdef
        refine hd.of_iff fun ρ _ ↦ ?_
        constructor
        · rintro ⟨h1, h2, h3⟩; exact ZFSet.ext fun z ↦
            ⟨fun hz ↦ ZFSet.mem_insert_iff.mpr (h1 z hz).symm,
             fun hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ h2) (h3 z)⟩
        · intro h; change ρ 0 = insert (ρ 1) (ρ 1) at h; rw [h]
          exact ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).symm,
            ZFSet.mem_insert _ _, fun z hz ↦ ZFSet.mem_insert_of_mem _ hz⟩
      have h_ins_m : ∀ x ∈ W, insert x x ∈ W := fun x hx ↦ insert_mem hx hx
      exact sep_mem_of_definable (by zfdef [hdef_part, hdef_ins, h_ins_m]) (prod_mem hDm hPTl)
    have hElt_f : ZFSet.IsFunc (D_lt β)
        (powersetIn W (tuples W (cantorRealsIn W) (zfNat l))) E_lt := by
      refine ⟨fun z hz ↦ ?_, fun s hs ↦ ?_⟩
      · obtain ⟨_, γ, hγβ, E_γ, _, hEγ, hzE⟩ := ZFSet.mem_sep.mp hz
        obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hEγ.2.1.1 hzE)
        obtain ⟨hsD, γ', hγ'i, hsγ'⟩ := ZFSet.mem_sep.mp hs
        have hγ'β : γ' ∈ β := (ZFSet.mem_insert_iff.mp hγ'i).elim (· ▸ hγβ)
          (fun h ↦ hβo.isTransitive γ hγβ h)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hsD, γ', hγ'β, hsγ'⟩, hA⟩
      · obtain ⟨hsD, γ, hγβ, hsγ⟩ := ZFSet.mem_sep.mp hs
        have hγo := hβo.mem hγβ
        have hγss : insert γ γ ⊆ α := fun z hz ↦
          (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hβs hγβ)
            (fun h ↦ hβs (hβo.isTransitive γ hγβ h))
        obtain ⟨E_γ, hEγp, hEγ⟩ := hprev γ hγβ
        have hsi : s ∈ D_lt (insert γ γ) := ZFSet.mem_sep.mpr ⟨hsD, γ, ZFSet.mem_insert γ γ, hsγ⟩
        refine ⟨apply E_γ s, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hs).1, apply_mem_codomain hEγ.2.1 hsi⟩,
           γ, hγβ, E_γ, hEγp, hEγ,
           pair_apply_mem (isFunction_of_isFunc hEγ.2.1) ((dom_eq_of_isFunc hEγ.2.1).symm ▸ hsi)⟩,
          fun A hA ↦ ?_⟩
        obtain ⟨_, γ', hγ'β, E_γ', _, hEγ', hpair⟩ := ZFSet.mem_sep.mp hA
        have hγ'o := hβo.mem hγ'β
        have hγ's : insert γ' γ' ⊆ α := fun z hz ↦
          (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hβs hγ'β)
            (fun h ↦ hβs (hβo.isTransitive γ' hγ'β h))
        have hs' : s ∈ D_lt (insert γ' γ') :=
          (dom_eq_of_isFunc hEγ'.2.1) ▸ mem_dom.mpr ⟨A, hpair⟩
        exact (apply_eq_of_mem (isFunction_of_isFunc hEγ'.2.1) hpair).symm.trans
          (hagree (ZFSet.isOrdinal_succ hγ'o) (ZFSet.isOrdinal_succ hγo)
            hγ's hγss hEγ' hEγ s hs' hsi)
    have hElt_p : isPartial β E_lt := by
      refine ⟨(mem_powersetIn (prod_mem hDm hPTl)).mpr
        ⟨hElt_m, fun z hz ↦ by
          obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hElt_f.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hs).1, hA⟩⟩,
        hElt_f, fun s hs ↦ ?_⟩
      have hp := pair_apply_mem (isFunction_of_isFunc hElt_f)
        ((dom_eq_of_isFunc hElt_f).symm ▸ hs)
      obtain ⟨_, γ, hγβ, E_γ, _, hEγ, hmem⟩ := ZFSet.mem_sep.mp hp
      have hγo := hβo.mem hγβ
      have hsi : s ∈ D_lt (insert γ γ) := (dom_eq_of_isFunc hEγ.2.1) ▸ mem_dom.mpr ⟨_, hmem⟩
      have he : apply E_lt s = apply E_γ s :=
        (apply_eq_of_mem (isFunction_of_isFunc hEγ.2.1) hmem).symm
      have hchild : ∀ {k}, snocSeq s k ∈ D_lt (insert γ γ) →
          apply E_γ (snocSeq s k) = apply E_lt (snocSeq s k) := fun {k} hsk ↦ by
        obtain ⟨hskD, δ', hδ'i, hskδ'⟩ := ZFSet.mem_sep.mp hsk
        have hδ'β : δ' ∈ β := (ZFSet.mem_insert_iff.mp hδ'i).elim (· ▸ hγβ)
          (fun h ↦ hβo.isTransitive γ hγβ h)
        have hskβ : snocSeq s k ∈ D_lt β := ZFSet.mem_sep.mpr ⟨hskD, δ', hδ'β, hskδ'⟩
        have hmem' := pair_apply_mem (isFunction_of_isFunc hElt_f)
          ((dom_eq_of_isFunc hElt_f).symm ▸ hskβ)
        obtain ⟨_, γ₂, hγ₂β, E_γ₂, _, hEγ₂, hmem₂⟩ := ZFSet.mem_sep.mp hmem'
        have hsk₂ : snocSeq s k ∈ D_lt (insert γ₂ γ₂) :=
          (dom_eq_of_isFunc hEγ₂.2.1) ▸ mem_dom.mpr ⟨_, hmem₂⟩
        rw [← apply_eq_of_mem (isFunction_of_isFunc hEγ₂.2.1) hmem₂]
        exact hagree (ZFSet.isOrdinal_succ hγo) (ZFSet.isOrdinal_succ (hβo.mem hγ₂β))
          (fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hβs hγβ)
            (fun h ↦ hβs (hβo.isTransitive γ hγβ h)))
          (fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hβs hγ₂β)
            (fun h ↦ hβs (hβo.isTransitive γ₂ hγ₂β h)))
          hEγ hEγ₂ _ hsk hsk₂
      obtain ⟨hsD, γ₀, hγ₀i, hsγ₀⟩ := ZFSet.mem_sep.mp hs
      rcases hEγ.2.2 s hsi with ⟨i, hi, j, hj, b, hb, hC, hA⟩ | ⟨hC, hA⟩ | ⟨hC, hA⟩
      · exact .inl ⟨i, hi, j, hj, b, hb, hC, he.trans hA⟩
      · obtain ⟨_, hsnD, γ₁, _, γ', hlt, hs1', hsn1⟩ :=
          (hnode s hsD).elim (fun ⟨_, _, _, _, _, _, hC2⟩ ↦ (tag2_ne0_rd (hdet s _ _ hC2 hC)).elim)
            (fun h ↦ h.elim id (fun h1 ↦ (zfNat_injective (hdet s _ _ hC h1.1) |> Nat.noConfusion)))
        have hγe := hr_eq hs1' hsγ₀; subst hγe
        have hsk := hsn_in (ZFSet.isOrdinal_succ hγo)
          (fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hβs hγβ)
            (fun h ↦ hβs (hβo.isTransitive γ hγβ h)))
          (by
            obtain ⟨_, δ₀, hδ₀, hsδ₀⟩ := ZFSet.mem_sep.mp hsi
            exact hr_eq hsγ₀ hsδ₀ ▸ hδ₀) hlt hsγ₀ hsn1 hsnD
        exact .inr (.inl ⟨hC, he.trans (hA.trans (congrArg _ (hchild hsk)))⟩)
      · refine .inr (.inr ⟨hC, he.trans (hA.trans (ZFSet.ext fun t ↦ ?_))⟩)
        rw [ZFSet.mem_sep, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
        obtain ⟨hsnD, γ₁, _, γ', hlt, hs1', hsn1⟩ :=
          ((hnode s hsD).elim
            (fun ⟨_, _, _, _, _, _, hC2⟩ ↦ (tag2_ne1_rd (hdet s _ _ hC2 hC)).elim)
            (fun h ↦ h.elim
              (fun h0 ↦ (zfNat_injective (hdet s _ _ h0.1 hC) |> Nat.noConfusion))
              id)).2 k hk
        have hγe := hr_eq hs1' hsγ₀; subst hγe
        have hsk := hsn_in (ZFSet.isOrdinal_succ hγo)
          (fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hβs hγβ)
            (fun h ↦ hβs (hβo.isTransitive γ hγβ h)))
          (by
            obtain ⟨_, δ₀, hδ₀, hsδ₀⟩ := ZFSet.mem_sep.mp hsi
            exact hr_eq hsγ₀ hsδ₀ ▸ hδ₀) hlt hsγ₀ hsn1 hsnD
        rw [hchild hsk]
    exact ⟨E_lt, hElt_p.1, hElt_p⟩
  have hex_succ : ∀ β ∈ α, ∃ E_β ∈ pool, isPartial (insert β β) E_β := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβα
      obtain ⟨E_lt, hElt_p, hElt⟩ := hmk_lt β (hαord.mem hβα)
        (fun _ h ↦ hαord.isTransitive β hβα h) (TransitiveModel.trans hαm hβα)
        fun γ hγβ ↦ ih γ hγβ (hαord.isTransitive β hβα hγβ)
      exact hEx_layer β hβα E_lt hElt_p hElt
  obtain ⟨E, hEp, hE⟩ := hmk_lt α hαord (fun _ h ↦ h) hαm hex_succ
  have hdomE : dom E = D := by
    rw [dom_eq_of_isFunc hE.2.1]
    exact ZFSet.ext fun s ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).1, fun hs ↦ by
      obtain ⟨γ, hγ, _⟩ := hrf.2 s hs
      exact ZFSet.mem_sep.mpr ⟨hs, γ, (ZFSet.pair_mem_prod.mp (hrf.1 hγ)).2, hγ⟩⟩
  have hce : IsCodeEval W (cantorRealsIn W) (zfNat l) C E α r :=
    ⟨hαord, isFunction_of_isFunc hE.2.1, isFunction_of_isFunc hrf,
     (dom_eq_of_isFunc hrf).trans hdomE.symm,
     fun s hs ↦ by
       obtain ⟨γ, hγ, _⟩ := hrf.2 s (hdomE ▸ hs)
       rw [apply_eq_of_mem (isFunction_of_isFunc hrf) hγ]
       exact (ZFSet.pair_mem_prod.mp (hrf.1 hγ)).2,
     fun s hs ↦ by
       have hs' : s ∈ D_lt α := (dom_eq_of_isFunc hE.2.1) ▸ (hdomE ▸ hs)
       have hsD := hdomE ▸ hs
       rcases hE.2.2 s hs' with ⟨i, hi, j, hj, b, hb, hC, hA⟩ | ⟨hC, hA⟩ | ⟨hC, hA⟩
       · exact .inl ⟨i, hi, j, hj, b, hb, hC, hA⟩
       · obtain ⟨_, hsnD, γ₁, _, γ', hlt, hs1', hsn1⟩ :=
           (hnode s hsD).elim (fun ⟨_, _, _, _, _, _, hC2⟩ ↦
               (tag2_ne0_rd (hdet s _ _ hC2 hC)).elim)
             (fun h ↦ h.elim id (fun h1 ↦
               (zfNat_injective (hdet s _ _ hC h1.1) |> Nat.noConfusion)))
         refine .inr (.inl ⟨hC, hdomE.symm ▸ hsnD, ?_, hA⟩)
         rw [apply_eq_of_mem (isFunction_of_isFunc hrf) hsn1,
             apply_eq_of_mem (isFunction_of_isFunc hrf) hs1']
         exact hlt
       · refine .inr (.inr ⟨hC, fun k hk ↦ ?_, hA⟩)
         obtain ⟨hsnD, γ₁, _, γ', hlt, hs1', hsn1⟩ :=
           ((hnode s hsD).elim
             (fun ⟨_, _, _, _, _, _, hC2⟩ ↦ (tag2_ne1_rd (hdet s _ _ hC2 hC)).elim)
             (fun h ↦ h.elim
               (fun h0 ↦ (zfNat_injective (hdet s _ _ h0.1 hC) |> Nat.noConfusion))
               id)).2 k hk
         refine ⟨hdomE.symm ▸ hsnD, ?_⟩
         rw [apply_eq_of_mem (isFunction_of_isFunc hrf) hsn1,
             apply_eq_of_mem (isFunction_of_isFunc hrf) hs1']
         exact hlt⟩
  exact ⟨E, ((mem_powersetIn (prod_mem hDm hPTl)).mp hEp).1, hce, hdomE, hdomE.symm ▸ h0D,
    hCsub, hdet, E, ((mem_powersetIn (prod_mem hDm hPTl)).mp hEp).1, α, hαm, r, hrm, hce,
    hdomE.symm ▸ h0D, rfl⟩

/-! ### 2. `TreePoset.Uniform` formula for `IsCodeTree` + `D₀`-avoidance -/

private theorem u_bex_rd {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (a : ℕ) (hP : TreePoset.Uniform P) :
    TreePoset.Uniform fun V _ ρ ↦ ∃ x ∈ ρ a, P V (envCons x ρ) :=
  ((TreePoset.Uniform.bounded (.mem 0 (a + 1))).and hP).ex.of_iff fun _ _ _ hρ ↦
    ⟨fun ⟨x, _, hxa, hp⟩ ↦ ⟨x, hxa, hp⟩,
     fun ⟨x, hxa, hp⟩ ↦ ⟨x, TransitiveModel.trans (hρ a) hxa, hxa, hp⟩⟩

private theorem u_ball_rd {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (a : ℕ) (hP : TreePoset.Uniform P) :
    TreePoset.Uniform fun V _ ρ ↦ ∀ x ∈ ρ a, P V (envCons x ρ) :=
  (u_bex_rd a hP.not).not.of_iff fun _ _ _ _ ↦ by push Not; exact Iff.rfl

private theorem pd0_mem_dom_rd (x t : ℕ) :
    Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ x ∈ dom (ρ t) :=
  (Forcing.PureDelta0.bex t (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
    (Forcing.PureDelta0.isPair (x + 3) 0 2)))).of_iff fun ρ ↦ by
    constructor
    · rintro ⟨p, hpt, _, _, y, _, hp⟩; exact mem_dom.mpr ⟨y, hp ▸ hpt⟩
    · intro h
      obtain ⟨y, hy⟩ := mem_dom.mp h
      refine ⟨ZFSet.pair (ρ x) y, hy, {ρ x, y}, ?_, y, ?_, rfl⟩
      · unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)

private theorem pd0_pair_mem_rd (a b c : ℕ) :
    Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ a) (ρ b) ∈ ρ c :=
  (Forcing.PureDelta0.bex c (Forcing.PureDelta0.isPair (a + 1) (b + 1) 0)).of_iff fun _ ↦
    ⟨fun ⟨_, h1, h2⟩ ↦ h2 ▸ h1, fun h ↦ ⟨_, h, rfl⟩⟩

private theorem pd0_eq_empty_rd (a : ℕ) :
    Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ a = ∅ :=
  (Forcing.PureDelta0.ball a (Forcing.PureDelta0.mem 0 0)).of_iff fun _ ↦
    ⟨fun h ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ (ZFSet.mem_irrefl z (h z hz)).elim,
        fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩,
     fun h z hz ↦ (ZFSet.notMem_empty z (h ▸ hz)).elim⟩

private theorem pd0_eq_succ_rd (a b : ℕ) :
    Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ a = insert (ρ b) (ρ b) :=
  ((Forcing.PureDelta0.ball a ((Forcing.PureDelta0.mem 0 (b + 1)).or
      (Forcing.PureDelta0.eq 0 (b + 1)))).and
    ((Forcing.PureDelta0.mem b a).and
      (Forcing.PureDelta0.ball b (Forcing.PureDelta0.mem 0 (a + 1))))).of_iff fun ρ ↦ by
    constructor
    · rintro ⟨h1, h2, h3⟩; exact ZFSet.ext fun z ↦
        ⟨fun hz ↦ ZFSet.mem_insert_iff.mpr (h1 z hz).symm,
         fun hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ h2) (h3 z)⟩
    · intro he; refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp (he ▸ hz)).symm,
        he ▸ ZFSet.mem_insert _ _, fun z hz ↦ ?_⟩
      dsimp only [envCons_zero, envCons_succ]; exact he ▸ ZFSet.mem_insert_of_mem _ hz

private theorem uniform_isSnocSeq_rd (t' t m : ℕ) :
    TreePoset.Uniform fun _ _ ρ ↦ ρ t' = snocSeq (ρ t) (ρ m) := by
  have hdom : TreePoset.Uniform fun _ _ ρ ↦ ρ 0 = dom (ρ (t + 1)) :=
    TreePoset.Uniform.bounded
      (((Forcing.PureDelta0.ball 0 (pd0_mem_dom_rd 0 (t + 2))).and
        (Forcing.PureDelta0.ball (t + 1) (Forcing.PureDelta0.ball 0
          (Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.ball 1
            (Forcing.PureDelta0.imp (Forcing.PureDelta0.isPair 1 0 3)
              (Forcing.PureDelta0.mem 1 4))))))).of_iff fun ρ ↦ by
        constructor
        · rintro ⟨h1, h2⟩
          refine ZFSet.ext fun x ↦ ⟨h1 x, fun hx ↦ ?_⟩
          obtain ⟨y, hy⟩ := mem_dom.mp hx
          have hpair : {x, y} ∈ ZFSet.pair x y := by
            unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          exact h2 _ hy _ hpair x (ZFSet.mem_insert _ _) y
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)) rfl
        · rintro he
          refine ⟨fun _ hx ↦ he ▸ hx, fun p hpt _ _ a _ y _ hp ↦ ?_⟩
          dsimp only [envCons_zero, envCons_succ]
          exact he ▸ mem_dom.mpr ⟨y, (hp : p = ZFSet.pair a y) ▸ hpt⟩)
  have hbody : TreePoset.Uniform fun _ _ ρ ↦
      ρ 0 = dom (ρ (t + 1)) ∧ ρ (t' + 1) = insert (ZFSet.pair (ρ 0) (ρ (m + 1))) (ρ (t + 1)) :=
    hdom.and (TreePoset.Uniform.bounded
      (((Forcing.PureDelta0.ball (t' + 1)
          ((Forcing.PureDelta0.mem 0 (t + 2)).or (Forcing.PureDelta0.isPair 1 (m + 2) 0))).and
        ((Forcing.PureDelta0.bex (t' + 1) (Forcing.PureDelta0.isPair 1 (m + 2) 0)).and
          (Forcing.PureDelta0.ball (t + 1) (Forcing.PureDelta0.mem 0 (t' + 2))))).of_iff fun ρ ↦ by
        constructor
        · rintro ⟨h1, ⟨_, hq, hqp⟩, h2⟩
          change _ = ZFSet.pair (ρ 0) (ρ (m + 1)) at hqp
          refine ZFSet.ext fun z ↦ ⟨fun hz ↦ (h1 z hz).elim
              (fun h ↦ ZFSet.mem_insert_of_mem _ h)
              (fun hp ↦ by
                change z = ZFSet.pair (ρ 0) (ρ (m + 1)) at hp
                rw [hp]; exact ZFSet.mem_insert _ _),
            fun hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
              (fun he ↦ by rw [he, ← hqp]; exact hq) (h2 z)⟩
        · rintro he
          refine ⟨fun _ hz ↦ (ZFSet.mem_insert_iff.mp (he ▸ hz)).symm,
            ⟨_, he ▸ ZFSet.mem_insert _ _, rfl⟩, fun z hz ↦ ?_⟩
          change z ∈ ρ (t + 1) at hz
          change z ∈ ρ (t' + 1)
          rw [he]; exact ZFSet.mem_insert_of_mem _ hz))
  exact hbody.ex.of_iff fun _ _ ρ hρ ↦
    ⟨fun ⟨_, _, hd, he⟩ ↦ by dsimp only [envCons_zero, envCons_succ] at hd he; rw [he, hd]; rfl,
     fun he ↦ ⟨dom (ρ t), dom_mem (hρ t), rfl, he⟩⟩

private theorem uniform_isCodeTree_nonpos :
    TreePoset.Uniform.{u} fun W _ ρ ↦
      -- 0=C, 1=D, 2=α, 3=r, 4=κ, 5=l, 6=CB, 7=FS, 8=ω, 9=n0, 10=n1, 11=n2, 12=T_X, 13=D₀
      (ρ 0 ⊆ ρ 6 ∧ IsDetCode (ρ 0) ∧ (ρ 2).IsOrdinal ∧ ρ 2 ∈ ρ 4 ∧
        ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 3) ∧ ρ 9 ∈ ρ 1 ∧ ρ 1 ⊆ ρ 7 ∧
        ∀ s ∈ ρ 1,
          (∃ i ∈ ρ 5, ∃ j ∈ ρ 8, ∃ b ∈ ρ 8,
            ZFSet.pair s (ZFSet.pair (ρ 11) (ZFSet.pair i (ZFSet.pair j b))) ∈ ρ 0) ∨
          (ZFSet.pair s (ρ 9) ∈ ρ 0 ∧
            ∃ s' ∈ ρ 1, s' = snocSeq s (ρ 9) ∧
            ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 3 ∧ ZFSet.pair s' γ' ∈ ρ 3) ∨
          (ZFSet.pair s (ρ 10) ∈ ρ 0 ∧
            ∀ k ∈ ρ 8, ∃ s' ∈ ρ 1, s' = snocSeq s k ∧
            ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 3 ∧ ZFSet.pair s' γ' ∈ ρ 3)) ∧
      ∀ u ∈ ρ 12,
        (∀ i ∈ ρ 5, ∀ j ∈ ρ 5, ∀ a, ∀ b,
          ZFSet.pair i a ∈ u → ZFSet.pair j b ∈ u → a = b → i = j) →
        (∀ i ∈ ρ 5, ∀ a ∈ ρ 13, ZFSet.pair i a ∉ u) →
        IsPointwiseEvalRel W (ρ 0) (ρ 5) u (ρ 9) := by
  have hu_sub : ∀ a b, TreePoset.Uniform fun _ _ ρ ↦ ρ a ⊆ ρ b := fun a b ↦
    TreePoset.Uniform.bounded (Forcing.PureDelta0.ball a (Forcing.PureDelta0.mem 0 (b + 1)))
  have hu_det : TreePoset.Uniform fun _ _ ρ ↦ IsDetCode (ρ 0) :=
    (TreePoset.Uniform.bounded
      (Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.ball 1
        (Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.ball 1
          (Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.ball 2
            (Forcing.PureDelta0.ball 2
              (Forcing.PureDelta0.imp
                ((Forcing.PureDelta0.isPair 2 1 6).and (Forcing.PureDelta0.isPair 2 0 5))
                (Forcing.PureDelta0.eq 1 0)))))))))).of_iff fun _ _ ρ _ ↦ by
      constructor
      · intro h s v₁ v₂ h1 h2
        have hp1 : {s, v₁} ∈ ZFSet.pair s v₁ := by
          unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        have hp2 : {s, v₂} ∈ ZFSet.pair s v₂ := by
          unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        exact h _ h1 _ h2 _ hp1 _ hp2 s (ZFSet.mem_insert _ _) v₁
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
          v₂ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)) ⟨rfl, rfl⟩
      · rintro h p₁ hp₁ p₂ hp₂ _ _ _ _ s _ v₁ _ v₂ _ ⟨he1, he2⟩
        change p₁ = ZFSet.pair s v₁ at he1
        change p₂ = ZFSet.pair s v₂ at he2
        exact h s v₁ v₂ (he1 ▸ hp₁) (he2 ▸ hp₂)
  have hu_isFunc : ∀ (A B f : ℕ), TreePoset.Uniform fun _ _ ρ ↦
      ZFSet.IsFunc (ρ A) (ρ B) (ρ f) := fun A B f ↦ by
    have h1 : TreePoset.Uniform fun _ _ ρ ↦ ∀ p ∈ ρ f, ∃ a ∈ ρ A, ∃ b ∈ ρ B, p = ZFSet.pair a b :=
      TreePoset.Uniform.bounded (Forcing.PureDelta0.ball f
        (Forcing.PureDelta0.bex (A + 1) (Forcing.PureDelta0.bex (B + 2)
          (Forcing.PureDelta0.isPair 1 0 2))))
    have h2 : TreePoset.Uniform fun _ _ ρ ↦ ∀ a ∈ ρ A, ∃ b ∈ ρ B, ZFSet.pair a b ∈ ρ f ∧
        ∀ b' ∈ ρ B, ZFSet.pair a b' ∈ ρ f → b' = b :=
      TreePoset.Uniform.bounded (Forcing.PureDelta0.ball A
        (Forcing.PureDelta0.bex (B + 1)
          ((pd0_pair_mem_rd 1 0 (f + 2)).and
            (Forcing.PureDelta0.ball (B + 2)
              (Forcing.PureDelta0.imp (pd0_pair_mem_rd 2 0 (f + 3))
                (Forcing.PureDelta0.eq 0 1))))))
    exact (h1.and h2).of_iff fun _ _ ρ _ ↦ by
      constructor
      · rintro ⟨hsub, htot⟩
        refine ⟨fun p hp ↦ ?_, fun a ha ↦ ?_⟩
        · obtain ⟨a, ha, b, hb, he⟩ := hsub p hp
          change p = ZFSet.pair a b at he; rw [he]; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
        · obtain ⟨b, hb, hpair, hu⟩ := htot a ha
          exact ⟨b, hpair, fun b' hpair' ↦ by
            obtain ⟨a', _, b'', hb'', he⟩ := hsub _ hpair'
            change ZFSet.pair a b' = ZFSet.pair a' b'' at he
            exact hu b' ((ZFSet.pair_inj.mp he).2 ▸ hb'') hpair'⟩
      · intro hf
        refine ⟨fun p hp ↦ ?_, fun a ha ↦ ?_⟩
        · obtain ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp (hf.1 hp)
          exact ⟨a, ha, b, hb, he⟩
        · obtain ⟨b, hpair, hu⟩ := hf.2 a ha
          exact ⟨b, (ZFSet.pair_mem_prod.mp (hf.1 hpair)).2, hpair, fun b' _ hp' ↦ hu b' hp'⟩
  have hu_cyl_pair : TreePoset.Uniform fun _ _ ρ ↦
      -- 0=b, 1=j, 2=i, 3=s, 4=C, 5=l, ..., 15=n2
      ZFSet.pair (ρ 3) (ZFSet.pair (ρ 15) (ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)))) ∈ ρ 4 :=
    (TreePoset.Uniform.bounded (Forcing.PureDelta0.bex 4
      (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
        (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
          ((Forcing.PureDelta0.isPair 10 4 6).and
           ((Forcing.PureDelta0.isPair 22 2 4).and
            ((Forcing.PureDelta0.isPair 9 0 2).and
             (Forcing.PureDelta0.isPair 8 7 0)))))))))))).of_iff fun _ _ ρ _ ↦ by
      constructor
      · rintro ⟨_, hp, _, _, p1, _, _, _, p2, _, _, _, p3, _, h0, h1, h2, h3⟩
        dsimp only [envCons_zero, envCons_succ] at h0 h1 h2 h3 hp
        rw [h1, h2, h3] at h0; exact h0 ▸ hp
      · intro hp
        let p3 := ZFSet.pair (ρ 1) (ρ 0)
        let p2 := ZFSet.pair (ρ 2) p3
        let p1 := ZFSet.pair (ρ 15) p2
        let p0 := ZFSet.pair (ρ 3) p1
        have hm1 : {ρ 3, p1} ∈ p0 := by
          unfold p0 ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        have hmp1 : p1 ∈ {ρ 3, p1} := ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        have hm2 : {ρ 15, p2} ∈ p1 := by
          unfold p1 ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        have hmp2 : p2 ∈ {ρ 15, p2} := ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        have hm3 : {ρ 2, p3} ∈ p2 := by
          unfold p2 ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        have hmp3 : p3 ∈ {ρ 2, p3} := ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        exact ⟨p0, hp, {ρ 3, p1}, hm1, p1, hmp1, {ρ 15, p2}, hm2, p2, hmp2,
          {ρ 2, p3}, hm3, p3, hmp3, rfl, rfl, rfl, rfl⟩
  have hu_node : TreePoset.Uniform fun _ _ ρ ↦
      ∀ s ∈ ρ 1,
        (∃ i ∈ ρ 5, ∃ j ∈ ρ 8, ∃ b ∈ ρ 8,
          ZFSet.pair s (ZFSet.pair (ρ 11) (ZFSet.pair i (ZFSet.pair j b))) ∈ ρ 0) ∨
        (ZFSet.pair s (ρ 9) ∈ ρ 0 ∧
          ∃ s' ∈ ρ 1, s' = snocSeq s (ρ 9) ∧
          ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 3 ∧ ZFSet.pair s' γ' ∈ ρ 3) ∨
        (ZFSet.pair s (ρ 10) ∈ ρ 0 ∧
          ∀ k ∈ ρ 8, ∃ s' ∈ ρ 1, s' = snocSeq s k ∧
          ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 3 ∧ ZFSet.pair s' γ' ∈ ρ 3) := by
    have hb0 : TreePoset.Uniform fun _ _ ρ ↦
        ∃ i ∈ ρ 6, ∃ j ∈ ρ 9, ∃ b ∈ ρ 9,
          ZFSet.pair (ρ 0) (ZFSet.pair (ρ 12) (ZFSet.pair i (ZFSet.pair j b))) ∈ ρ 1 :=
      u_bex_rd 6 (u_bex_rd 10 (u_bex_rd 11 hu_cyl_pair))
    have hb1 : TreePoset.Uniform fun _ _ ρ ↦
        ZFSet.pair (ρ 0) (ρ 10) ∈ ρ 1 ∧
        ∃ s' ∈ ρ 2, s' = snocSeq (ρ 0) (ρ 10) ∧
        ∃ γ ∈ ρ 3, ∃ γ' ∈ γ, ZFSet.pair (ρ 0) γ ∈ ρ 4 ∧ ZFSet.pair s' γ' ∈ ρ 4 :=
      (TreePoset.Uniform.bounded (pd0_pair_mem_rd 0 10 1)).and
        (u_bex_rd 2 ((uniform_isSnocSeq_rd 0 1 11).and
          (u_bex_rd 4 (u_bex_rd 0 (TreePoset.Uniform.bounded
            ((pd0_pair_mem_rd 3 1 7).and (pd0_pair_mem_rd 2 0 7)))))))
    have hb2 : TreePoset.Uniform fun _ _ ρ ↦
        ZFSet.pair (ρ 0) (ρ 11) ∈ ρ 1 ∧
        ∀ k ∈ ρ 9, ∃ s' ∈ ρ 2, s' = snocSeq (ρ 0) k ∧
        ∃ γ ∈ ρ 3, ∃ γ' ∈ γ, ZFSet.pair (ρ 0) γ ∈ ρ 4 ∧ ZFSet.pair s' γ' ∈ ρ 4 :=
      (TreePoset.Uniform.bounded (pd0_pair_mem_rd 0 11 1)).and
        (u_ball_rd 9 (u_bex_rd 3 ((uniform_isSnocSeq_rd 0 2 1).and
          (u_bex_rd 5 (u_bex_rd 0 (TreePoset.Uniform.bounded
            ((pd0_pair_mem_rd 4 1 8).and (pd0_pair_mem_rd 2 0 8))))))))
    exact u_ball_rd 1 (hb0.or (hb1.or hb2))
  have hu_pe : TreePoset.Uniform fun W _ ρ ↦
      IsPointwiseEvalRel W (ρ 1) (ρ 6) (ρ 0) (ρ 10) := by
    obtain ⟨φ, hφ⟩ := uniform_isPointwiseEvalRel.{u}
    let idx : ℕ → ℕ := fun i ↦
      match i with | 0 => 1 | 1 => 6 | 2 => 0 | 3 => 10 | _ => 1
    refine ⟨φ.reindex idx, fun W _ ρ hρ ↦ ?_⟩
    rw [realize_reindex]
    exact hφ W (ρ ∘ idx) fun i ↦ hρ (idx i)
  have hu_dist : TreePoset.Uniform fun _ _ ρ ↦
      ∀ i ∈ ρ 6, ∀ j ∈ ρ 6, ∀ a, ∀ b,
        ZFSet.pair i a ∈ ρ 0 → ZFSet.pair j b ∈ ρ 0 → a = b → i = j :=
    (TreePoset.Uniform.bounded
      (Forcing.PureDelta0.ball 6 (Forcing.PureDelta0.ball 7
        (Forcing.PureDelta0.ball 2 (Forcing.PureDelta0.ball 3
          (Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.ball 1
            (Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.ball 1
              (Forcing.PureDelta0.imp
                ((Forcing.PureDelta0.isPair 7 1 5).and (Forcing.PureDelta0.isPair 6 0 4))
                (Forcing.PureDelta0.imp (Forcing.PureDelta0.eq 1 0)
                  (Forcing.PureDelta0.eq 7 6)))))))))))).of_iff fun _ _ ρ _ ↦ by
      constructor
      · intro h i hi j hj a b hia hjb hab
        have hpa : {i, a} ∈ ZFSet.pair i a := by
          unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        have hpb : {j, b} ∈ ZFSet.pair j b := by
          unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        exact h i hi j hj _ hia _ hjb _ hpa _ hpb a
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
          b (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)) ⟨rfl, rfl⟩ hab
      · rintro h i hi j hj p₁ hia p₂ hjb _ _ _ _ a _ b _ ⟨he1, he2⟩ hab
        change p₁ = ZFSet.pair i a at he1
        change p₂ = ZFSet.pair j b at he2
        exact h i hi j hj a b (he1 ▸ hia) (he2 ▸ hjb) hab
  have hu_avoids : TreePoset.Uniform fun _ _ ρ ↦
      ∀ i ∈ ρ 6, ∀ a ∈ ρ 14, ZFSet.pair i a ∉ ρ 0 :=
    TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 6 (Forcing.PureDelta0.ball 15
      (pd0_pair_mem_rd 1 0 2).not))
  have hu_tree : TreePoset.Uniform fun _ _ ρ ↦
      ρ 0 ⊆ ρ 6 ∧ IsDetCode (ρ 0) ∧ (ρ 2).IsOrdinal ∧ ρ 2 ∈ ρ 4 ∧
      ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 3) ∧ ρ 9 ∈ ρ 1 ∧ ρ 1 ⊆ ρ 7 ∧
      ∀ s ∈ ρ 1,
        (∃ i ∈ ρ 5, ∃ j ∈ ρ 8, ∃ b ∈ ρ 8,
          ZFSet.pair s (ZFSet.pair (ρ 11) (ZFSet.pair i (ZFSet.pair j b))) ∈ ρ 0) ∨
        (ZFSet.pair s (ρ 9) ∈ ρ 0 ∧
          ∃ s' ∈ ρ 1, s' = snocSeq s (ρ 9) ∧
          ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 3 ∧ ZFSet.pair s' γ' ∈ ρ 3) ∨
        (ZFSet.pair s (ρ 10) ∈ ρ 0 ∧
          ∀ k ∈ ρ 8, ∃ s' ∈ ρ 1, s' = snocSeq s k ∧
          ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 3 ∧ ZFSet.pair s' γ' ∈ ρ 3) :=
    (hu_sub 0 6).and (hu_det.and ((TreePoset.Uniform.bounded (.isOrdinal 2)).and
      ((TreePoset.Uniform.bounded (.mem 2 4)).and ((hu_isFunc 1 2 3).and
        ((TreePoset.Uniform.bounded (.mem 9 1)).and ((hu_sub 1 7).and hu_node))))))
  exact hu_tree.and ((u_ball_rd 12 ((hu_dist.and hu_avoids).not.or hu_pe
    |>.of_iff fun _ _ _ _ ↦ imp_iff_not_or.symm)).of_iff fun _ _ _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact forall₂_congr fun _ _ ↦ and_imp)

/-- From `HasEval` and `¬ evalCodeOn`, construct an `IsPointwiseEvalRel` witness
evaluating to `zfNat 0`. -/
private theorem isPointwiseEvalRel_zero_of_not {W : Set ZFSet.{u}} [TransitiveModel W] {l : ℕ}
    {C A y : ZFSet.{u}}
    (hEv : HasEval W (cantorRealsIn W) (zfNat l) C A)
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat l))
    (hnot : ¬ evalCodeOn W l C y) :
    IsPointwiseEvalRel W C (zfNat l) y (zfNat 0) := by
  rw [isPointwiseEvalRel_iff hy]
  have hEv0 := hEv
  obtain ⟨_, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hEA⟩ := hEv
  have hyA : y ∉ A := fun h ↦ hnot ((evalCodeOn_iff_of_hasEval hEv0).mpr h)
  have hne01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by have := zfNat_injective h; omega
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
  let D := dom E
  have hDm : D ∈ W := dom_mem hEm
  have h2m : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  let f := ZFSet.pairSep (fun s b ↦ (b = zfNat 1 ∧ y ∈ apply E s) ∨ (b = zfNat 0 ∧ y ∉ apply E s))
    D (zfNat 2)
  have hfm : f ∈ W := by
    have _ := hEm; have _ := TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
      (TransitiveModel.trans omega_mem (zfNat_mem_omega l))) hy
    have _ : zfNat.{u} 0 ∈ W := empty_mem W
    have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
    exact pairSep_mem (by zfdef [def_app, app_mem]) hDm h2m
  have hff : ZFSet.IsFunc D (zfNat 2) f := ⟨Filling.pairSep_subset, fun s hs ↦ by
    by_cases hys : y ∈ apply E s
    · refine ⟨zfNat 1, Filling.pair_mem_pairSep.mpr ⟨hs, h12, .inl ⟨rfl, hys⟩⟩, fun b hb ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hb).2.2 with ⟨rfl, _⟩ | ⟨rfl, hno⟩
      · rfl
      · exact (hno hys).elim
    · refine ⟨zfNat 0, Filling.pair_mem_pairSep.mpr ⟨hs, h02, .inr ⟨rfl, hys⟩⟩, fun b hb ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hb).2.2 with ⟨rfl, hy'⟩ | ⟨rfl, _⟩
      · exact (hys hy').elim
      · rfl⟩
  have hrf : ZFSet.IsFunc D α r :=
    ⟨fun z hz ↦ by
        obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
        have ha : a ∈ dom E := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
        exact ZFSet.pair_mem_prod.mpr ⟨ha, apply_eq_of_mem hce.rFun hz ▸ hce.rank_mem a ha⟩,
     fun a ha ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp (hce.dom_eq.symm ▸ (show a ∈ dom E from ha))
        exact ⟨b, hb, fun b' hb' ↦ hce.rFun.2 a b' b hb' hb⟩⟩
  have hf1 : ∀ {s}, s ∈ D → (ZFSet.pair s (zfNat 1) ∈ f ↔ y ∈ apply E s) := fun hs ↦
    ⟨fun h ↦ (Filling.pair_mem_pairSep.mp h).2.2.elim (·.2) (fun ⟨he, _⟩ ↦ (hne01 he.symm).elim),
     fun h ↦ Filling.pair_mem_pairSep.mpr ⟨hs, h12, .inl ⟨rfl, h⟩⟩⟩
  have hf0 : ∀ {s}, s ∈ D → (ZFSet.pair s (zfNat 0) ∈ f ↔ y ∉ apply E s) := fun hs ↦
    ⟨fun h ↦ (Filling.pair_mem_pairSep.mp h).2.2.elim (fun ⟨he, _⟩ ↦ (hne01 he).elim) (·.2),
     fun h ↦ Filling.pair_mem_pairSep.mpr ⟨hs, h02, .inr ⟨rfl, h⟩⟩⟩
  refine ⟨D, hDm, α, hαm, f, hfm, r, hrm, hce.ord, hff, hrf, hd0,
    (hf0 hd0).mpr (hEA ▸ hyA), fun s hs ↦ ?_⟩
  rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hC, hEs⟩ |
      ⟨hC, hs0D, hr0, hEs⟩ | ⟨hC, hsn, hEs⟩
  · refine .inl ⟨i, hi, j, hj, b, hb, hC, ?_⟩
    by_cases hys : apply (apply y i) j = b
    · exact .inl ⟨hys, (hf1 hs).mpr (by rw [hEs, cylSet, ZFSet.mem_sep]; exact ⟨hy, hys⟩)⟩
    · exact .inr ⟨hys, (hf0 hs).mpr (by rw [hEs, cylSet, ZFSet.mem_sep]; exact fun h ↦ hys h.2)⟩
  · refine .inr (.inl ⟨hC, snocSeq s (zfNat 0), hs0D, rfl,
      ⟨apply r s, hce.rank_mem s hs, apply r (snocSeq s (zfNat 0)), hr0,
       pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
       pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs0D)⟩, ?_⟩)
    by_cases hy0 : y ∈ apply E (snocSeq s (zfNat 0))
    · exact .inr ⟨(hf0 hs).mpr (by rw [hEs, CaptureTraces.mem_neg]; exact fun h ↦ h.2 hy0),
        (hf1 hs0D).mpr hy0⟩
    · exact .inl ⟨(hf1 hs).mpr (by rw [hEs, CaptureTraces.mem_neg]; exact ⟨hy, hy0⟩),
        (hf0 hs0D).mpr hy0⟩
  · refine .inr (.inr ⟨hC, fun m hm ↦ ⟨snocSeq s m, (hsn m hm).1, rfl,
        apply r s, hce.rank_mem s hs, apply r (snocSeq s m), (hsn m hm).2,
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ (hsn m hm).1)⟩, ?_⟩)
    by_cases hex : ∃ m ∈ ZFSet.omega.{u}, y ∈ apply E (snocSeq s m)
    · obtain ⟨m, hm, hym⟩ := hex
      exact .inl ⟨(hf1 hs).mpr (by rw [hEs, ZFSet.mem_sep]; exact ⟨hy, m, hm, hym⟩),
        m, hm, (hf1 (hsn m hm).1).mpr hym⟩
    · push Not at hex
      exact .inr ⟨(hf0 hs).mpr (by
          rw [hEs, ZFSet.mem_sep]; rintro ⟨_, m, hm, hym⟩; exact hex m hm hym),
        fun m hm ↦ (hf0 (hsn m hm).1).mpr (hex m hm)⟩

/-- From `IsPointwiseEvalRel W C (zfNat l) y (zfNat 0)` and `HasEval`,
deduce `¬ evalCodeOn W l C y`. -/
private theorem not_evalCodeOn_of_pointwiseEvalRel_zero {W : Set ZFSet.{u}} [TransitiveModel W]
    {l : ℕ} {C A y : ZFSet.{u}}
    (hEv : HasEval W (cantorRealsIn W) (zfNat l) C A)
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat l))
    (hr0 : IsPointwiseEvalRel W C (zfNat l) y (zfNat 0)) :
    ¬ evalCodeOn W l C y := by
  rw [isPointwiseEvalRel_iff hy] at hr0
  have hEv0 := hEv
  obtain ⟨D, _, α', _, f, _, rk, _, hord, hff, hrf, hd0, hf0, hnode⟩ := hr0
  obtain ⟨_, hdet, E, _, α, _, r, _, hce, hE0, hEA⟩ := hEv
  have hne01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by have := zfNat_injective h; omega
  have haux : ∀ γ ∈ α, ∀ s ∈ dom E, apply r s = γ → s ∈ D →
      (ZFSet.pair s (zfNat 1) ∈ f → y ∈ apply E s) ∧
      (ZFSet.pair s (zfNat 0) ∈ f → y ∉ apply E s) := by
    intro γ; induction γ using ZFSet.inductionOn with
    | h γ ih =>
      intro hγα s hsE hsγ hsD
      rcases hce.node s hsE with ⟨i, hi, j, hj, b, hb, hC, hEs⟩ |
          ⟨hC, hs0E, hr0', hEs⟩ | ⟨hC, hsn, hEs⟩
      · rcases hnode s hsD with ⟨_, _, _, _, _, _, hC', hval⟩ | ⟨hC', _⟩ | ⟨hC', _⟩
        · have hp := ZFSet.pair_inj.mp (hdet s _ _ hC' hC)
          have hp1 := ZFSet.pair_inj.mp hp.2; have hp2 := ZFSet.pair_inj.mp hp1.2
          rw [hp1.1, hp2.1, hp2.2] at hval; rw [hEs, cylSet, ZFSet.mem_sep]
          rcases hval with ⟨h2, h1⟩ | ⟨h2, h0⟩
          · exact ⟨fun _ ↦ ⟨hy, h2⟩, fun h0' ↦
              (hne01 ((isFunction_of_isFunc hff).2 s _ _ h0' h1)).elim⟩
          · exact ⟨fun h1' ↦ (hne01 ((isFunction_of_isFunc hff).2 s _ _ h0 h1')).elim,
              fun _ h ↦ h2 h.2⟩
        · exact (tag2_ne0_rd (hdet s _ _ hC hC')).elim
        · exact (tag2_ne1_rd (hdet s _ _ hC hC')).elim
      · rcases hnode s hsD with ⟨_, _, _, _, _, _, hC', _⟩ | ⟨_, s', hs'D, rfl, _, hval⟩ | ⟨hC', _⟩
        · exact (tag2_ne0_rd (hdet s _ _ hC' hC)).elim
        · rw [hsγ] at hr0'
          obtain ⟨ih1, ih0⟩ := ih _ hr0' (hce.ord.isTransitive γ hγα hr0') _ hs0E rfl hs'D
          rw [hEs, CaptureTraces.mem_neg]
          rcases hval with ⟨h1, h0'⟩ | ⟨h0, h1'⟩
          · exact ⟨fun _ ↦ ⟨hy, ih0 h0'⟩, fun h0' ↦
              (hne01 ((isFunction_of_isFunc hff).2 s _ _ h0' h1)).elim⟩
          · exact ⟨fun h1' ↦ (hne01 ((isFunction_of_isFunc hff).2 s _ _ h0 h1')).elim,
              fun _ h ↦ h.2 (ih1 h1')⟩
        · exact (hne01 (hdet s _ _ hC hC')).elim
      · rcases hnode s hsD with ⟨_, _, _, _, _, _, hC', _⟩ | ⟨hC', _⟩ | ⟨_, hallD, hval⟩
        · exact (tag2_ne1_rd (hdet s _ _ hC' hC)).elim
        · exact (hne01 (hdet s _ _ hC' hC)).elim
        · rw [hEs, ZFSet.mem_sep]
          have hih : ∀ m ∈ ZFSet.omega.{u},
              (ZFSet.pair (snocSeq s m) (zfNat 1) ∈ f → y ∈ apply E (snocSeq s m)) ∧
              (ZFSet.pair (snocSeq s m) (zfNat 0) ∈ f → y ∉ apply E (snocSeq s m)) :=
            fun m hm ↦ by
              obtain ⟨hmE, hmlt⟩ := hsn m hm
              obtain ⟨s', hs'D, rfl, _⟩ := hallD m hm
              rw [hsγ] at hmlt
              exact ih _ hmlt (hce.ord.isTransitive γ hγα hmlt) _ hmE rfl hs'D
          rcases hval with ⟨h1, m, hm, hfm1⟩ | ⟨h0, hall0⟩
          · exact ⟨fun _ ↦ ⟨hy, m, hm, (hih m hm).1 hfm1⟩, fun h0' ↦
              (hne01 ((isFunction_of_isFunc hff).2 s _ _ h0' h1)).elim⟩
          · exact ⟨fun h1' ↦ (hne01 ((isFunction_of_isFunc hff).2 s _ _ h0 h1')).elim,
              fun _ ⟨_, m, hm, hym⟩ ↦ (hih m hm).2 (hall0 m hm) hym⟩
  intro hev
  exact (haux (apply r ∅) (hce.rank_mem ∅ hE0) ∅ hE0 rfl hd0).2 hf0
    (hEA.symm ▸ (evalCodeOn_iff_of_hasEval hEv0).mp hev)

set_option maxHeartbeats 800000 in
-- Raised heartbeat budget for heavy `RemapStageData` / `roPoset` unification in the proof.
set_option linter.longDeclaration false in
/-- Every `Wₙ`-Cantor code `C_E` of arity `l > 0` whose trace on `c.X^l` is
non-positive fails at `takeFirst l n (val G_ln (iterZName S (l + n)))`. -/
theorem nonpos_fiber_false_of_padLeft {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {l n : ℕ} (hl : 0 < l)
    {G₀ G_ln : Set ZFSet.{u}}
    (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    (hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln)
    (hproj₀ : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + n))) G_ln = G₀)
    (hpe : HasPosExt (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X)
    {f_read : ZFSet.{u}}
    (hf_m : f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hf_f : ZFSet.IsFunc (roPoset (S.iters n).poset).P
      (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
        (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ (roPoset (S.iters n).poset).P,
      ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
          (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
          (zfNat n) (apply f_read q) B)
    (hf_read_all : ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters n).poset) G₁,
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G₁ = G₀ →
      ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ G₁ ↔
        evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG₁).carrier n
          (apply f_read q) (val G₁ (iterZName S n)))
    {G_n : Set ZFSet.{u}} (hGn : IsGeneric (roPoset (S.iters n).poset) G_n)
    (hpr_n : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G_n = G₀)
    (hz_n_eq : val G_n (iterZName S n) = dropFirst l n (val G_ln (iterZName S (l + n))))
    (hf_read_ln : ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ G_n ↔
      evalCodeOn (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier n
        (apply f_read q) (dropFirst l n (val G_ln (iterZName S (l + n)))))
    {C_E A_E : ZFSet.{u}}
    (hCE_m : C_E ∈ (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier)
    (hCE_ev : HasEval (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
      (cantorRealsIn (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier)
      (zfNat l) C_E A_E)
    (hnp : ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
      c.X (zfNat l) (A_E ∩ tuples (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
        c.X (zfNat l))) :
    ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier l C_E
      (takeFirst l n (val G_ln (iterZName S (l + n)))) := by
  let M := s.middle
  let R₀ := roPoset (S.iters 0).poset
  let Rₙ := roPoset (S.iters n).poset
  let R_ln := roPoset (S.iters (l + n)).poset
  let W₀ := (M.extend R₀ hG₀).carrier
  let Wₙ := (M.extend Rₙ hGn).carrier
  let W_ln := (M.extend R_ln hG_ln).carrier
  have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension R₀ hG₀.one_mem
  have hMWₙ : M.carrier ⊆ Wₙ := subset_genericExtension Rₙ hGn.one_mem
  have hW₀_ln : W₀ ⊆ W_ln := by
    have hπ := R.toReadTableTower.proj 0 (l + n)
    have hGc : IsGeneric (roPoset (S.iters (0 + (l + n))).poset) G_ln := by
      simpa [Nat.zero_add] using hG_ln
    have hsub := projImage_ext_sub hπ hGc
    have h1 : (M.extend R₀ hG₀).carrier = (M.extend R₀ (projImage_generic hπ hGc)).carrier := by
      have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
          (a : IsGeneric R₀ H₁) (b : IsGeneric R₀ H₂),
          (M.extend R₀ a).carrier = (M.extend R₀ b).carrier := by rintro _ _ rfl _ _; rfl
      exact aux hproj₀.symm hG₀ (projImage_generic hπ hGc)
    have h2 : (M.extend (roPoset (S.iters (0 + (l + n))).poset) hGc).carrier = W_ln := by
      have aux : ∀ {a b : ℕ} (_ : a = b)
          (h1 : IsGeneric (roPoset (S.iters a).poset) G_ln)
          (h2 : IsGeneric (roPoset (S.iters b).poset) G_ln),
          (M.extend (roPoset (S.iters a).poset) h1).carrier =
          (M.extend (roPoset (S.iters b).poset) h2).carrier := by rintro _ _ rfl _ _; rfl
      exact aux (Nat.zero_add (l + n)) hGc hG_ln
    exact fun x hx ↦ h2 ▸ hsub (h1 ▸ hx)
  have hW₀_n : W₀ ⊆ Wₙ := by
    have hπ := R.toReadTableTower.proj 0 n
    have hGc : IsGeneric (roPoset (S.iters (0 + n)).poset) G_n := by simpa [Nat.zero_add] using hGn
    have hsub := projImage_ext_sub hπ hGc
    have h1 : W₀ = (M.extend R₀ (projImage_generic hπ hGc)).carrier := by
      have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
          (a : IsGeneric R₀ H₁) (b : IsGeneric R₀ H₂),
          (M.extend R₀ a).carrier = (M.extend R₀ b).carrier := by rintro _ _ rfl _ _; rfl
      exact aux hpr_n.symm hG₀ (projImage_generic hπ hGc)
    have h2 : (M.extend (roPoset (S.iters (0 + n)).poset) hGc).carrier = Wₙ := by
      have aux : ∀ {a b : ℕ} (_ : a = b)
          (h1 : IsGeneric (roPoset (S.iters a).poset) G_n)
          (h2 : IsGeneric (roPoset (S.iters b).poset) G_n),
          (M.extend (roPoset (S.iters a).poset) h1).carrier =
          (M.extend (roPoset (S.iters b).poset) h2).carrier := by rintro _ _ rfl _ _; rfl
      exact aux (Nat.zero_add n) hGc hGn
    exact fun x hx ↦ h2 ▸ hsub (h1 ▸ hx)
  have hx₀ : c.X ∈ W₀ := hMW₀ (s.ground_sub c.mem_X)
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀ :=
    (baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀)
  have hxₙ : c.X ∈ Wₙ := hMWₙ (s.ground_sub c.mem_X)
  have hXsubₙ : c.X ⊆ cantorRealsIn Wₙ :=
    (baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMWₙ)
  -- Easy case: `n = 0` follows directly from `R.code_nonpos_false 0 l`.
  cases n with
  | zero =>
    have hGeq : G_n = G₀ := by
      ext p; constructor
      · intro hp; rw [← hpr_n]
        exact ⟨hGn.subset hp, p, hp, by
          change R₀.Le (apply (roProjGraph (S.emb 0 0)) p) p
          rw [S.apply_roProj_zero 0 (hGn.subset hp)]; exact R₀.le_refl p (hGn.subset hp)⟩
      · intro hp; rw [← hpr_n] at hp
        obtain ⟨hpP, q, hq, hle⟩ := hp
        rw [S.apply_roProj_zero 0 (hGn.subset hq)] at hle
        exact hGn.upward hq hpP hle
    have hW_eq : Wₙ = W₀ := by
      have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
          (a : IsGeneric R₀ H₁) (b : IsGeneric R₀ H₂),
          (M.extend R₀ a).carrier = (M.extend R₀ b).carrier := by rintro _ _ rfl _ _; rfl
      exact aux hGeq hGn hG₀
    have hCE_0 : C_E ∈ W₀ := hW_eq ▸ hCE_m
    have hEv_0 : HasEval W₀ c.X (zfNat l) C_E (A_E ∩ tuples W₀ c.X (zfNat l)) := by
      have htr := hasEval_trace hxₙ hXsubₙ hCE_ev
      have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → HasEval V₁ c.X (zfNat l) C_E (A_E ∩ tuples V₁ c.X (zfNat l)) →
          HasEval V₂ c.X (zfNat l) C_E (A_E ∩ tuples V₂ c.X (zfNat l)) := by
        rintro _ _ _ _ rfl; exact id
      exact aux hW_eq htr
    have hnp_0 : ¬ Positive W₀ c.X (zfNat l) (A_E ∩ tuples W₀ c.X (zfNat l)) := fun hp ↦ hnp (by
      have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → Positive V₁ c.X (zfNat l) (A_E ∩ tuples V₁ c.X (zfNat l)) →
          Positive V₂ c.X (zfNat l) (A_E ∩ tuples V₂ c.X (zfNat l)) := by
        rintro _ _ _ _ rfl; exact id
      exact aux hW_eq.symm hp)
    have hGc : IsGeneric (roPoset (S.iters (0 + l)).poset) G_ln := by
      simpa [Nat.zero_add] using hG_ln
    have hproj_0l : projImage R₀ (roProjGraph (S.emb 0 l)) G_ln = G₀ := by
      have aux : ∀ {a b : ℕ} (_ : a = b),
          projImage R₀ (roProjGraph (S.emb 0 a)) G_ln =
          projImage R₀ (roProjGraph (S.emb 0 b)) G_ln := by rintro _ _ rfl; rfl
      exact (aux (Nat.add_zero l)).symm.trans hproj₀
    have hfalse := R.code_nonpos_false 0 l G₀ hG₀ C_E _ hCE_0 hEv_0 hnp_0 G_ln hGc hproj_0l
    intro hev
    apply hfalse
    have hz_ln := iterZName_mem_tuples S (l + 0) hG_ln
    have htf_eq : takeFirst l 0 (val G_ln (iterZName S (l + 0))) =
        dropFirst 0 l (val G_ln (iterZName S (0 + l))) := by
      have h1f := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + 0))).mp hz_ln
      have hz_eq : val G_ln (iterZName S (l + 0)) = val G_ln (iterZName S (0 + l)) := by
        have aux : ∀ {a b : ℕ} (_ : a = b),
            val G_ln (iterZName S a) = val G_ln (iterZName S b) := by rintro _ _ rfl; rfl
        exact aux (Nat.add_comm l 0)
      have htake_drop : ∀ z : ZFSet.{u}, ZFSet.IsFunc (zfNat (l + 0)) (cantorRealsIn W_ln) z →
          takeFirst l 0 z = dropFirst 0 l z := fun z hz ↦
        func_ext (tuple_func fun i ↦ apply_mem_codomain hz (index_mem ⟨i.val, by omega⟩))
          (tuple_func fun i ↦ apply_mem_codomain hz (index_mem ⟨0 + i.val, by omega⟩))
          fun idx hidx ↦ by
            obtain ⟨j, rfl⟩ := index_cases hidx
            rw [show apply (takeFirst l 0 z) (zfNat j.val) = apply z (zfNat j.val) from by
                  unfold takeFirst; exact tuple_apply _ j,
                apply_dropFirst, Nat.zero_add]
      rw [← hz_eq]
      exact htake_drop _ h1f
    rw [htf_eq] at hev
    have aux_e : ∀ {a b : ℕ} (_ : a = b)
        (h1 : IsGeneric (roPoset (S.iters a).poset) G_ln)
        (h2 : IsGeneric (roPoset (S.iters b).poset) G_ln),
        evalCodeOn (M.extend (roPoset (S.iters a).poset) h1).carrier l C_E
          (dropFirst 0 l (val G_ln (iterZName S (0 + l)))) →
        evalCodeOn (M.extend (roPoset (S.iters b).poset) h2).carrier l C_E
          (dropFirst 0 l (val G_ln (iterZName S (0 + l)))) := by
      rintro _ _ rfl _ _; exact id
    exact aux_e (Nat.add_comm l 0) hG_ln hGc hev
  | succ n' =>
    let n := n' + 1
    have hn : 0 < n := Nat.succ_pos n'
    let m := n + l
    have hm_pos : 0 < m := Nat.lt_of_lt_of_le hn (Nat.le_add_right n l)
    have hccc_n : HasCCC M.carrier Rₙ := R.toReadTableTower.ccc n
    -- 1. Extract countable cover `D₀ ∈ M.carrier` of `D_n` witnessing `hnp`.
    unfold Positive at hnp; push Not at hnp
    obtain ⟨D_n, hDn_m, hDn_X, hDn_c, hDn_no⟩ := hnp
    obtain ⟨D₀, hD₀_M, hD₀_X, hD₀_c, hDD₀⟩ :=
      ccc_covers_countable_subset Rₙ hccc_n hGn (s.ground_sub c.mem_X) hDn_m hDn_X hDn_c
    -- 2. Extract countable-rank `IsCodeTree` witness `(D, α, r)` for `C_E` in `Wₙ`.
    have hCsub : C_E ⊆ codeBase (zfNat l) := hCE_ev.1
    have hdet : IsDetCode C_E := hCE_ev.2.1
    obtain ⟨E, hEm, α, hαa1, r, hrm, hce, hd0, hEval⟩ := hasEval_countable_rank hCE_ev
    have ha1_eq : aleph1In Wₙ = aleph1In M.carrier := ccc_aleph1In_eq M Rₙ hccc_n hGn
    have hαa1M : α ∈ aleph1In M.carrier := ha1_eq ▸ hαa1
    have hD_fs : dom E ⊆ finSeqs ZFSet.omega.{u} := fun t ht ↦ by
      rcases hce.node t ht with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ <;>
        exact (ZFSet.pair_mem_prod.mp (hCsub h)).1
    have hrf_E : ZFSet.IsFunc (dom E) α r :=
      ⟨fun z hz ↦ by
          obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
          have ha : a ∈ dom E := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
          exact ZFSet.pair_mem_prod.mpr ⟨ha, apply_eq_of_mem hce.rFun hz ▸ hce.rank_mem a ha⟩,
       fun a ha ↦ by
          obtain ⟨b, hb⟩ := mem_dom.mp (hce.dom_eq.symm ▸ ha)
          exact ⟨b, hb, fun b' hb' ↦ hce.rFun.2 a b' b hb' hb⟩⟩
    have hCT : IsCodeTree (aleph1In M.carrier) (zfNat l) C_E (dom E) α r :=
      ⟨hCsub, hdet, hce.ord, hαa1M, hrf_E, hd0, hD_fs, fun t ht ↦ by
        rcases hce.node t ht with ⟨i, hi, j, hj, b, hb, hC', _⟩ |
            ⟨hC', hs0, hr0, _⟩ | ⟨hC', hsn, _⟩
        · exact .inl ⟨i, hi, j, hj, b, hb, hC'⟩
        · exact .inr (.inl ⟨hC', hs0, apply r t, hce.rank_mem t ht,
            apply r (snocSeq t (zfNat 0)), hr0,
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ht),
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs0)⟩)
        · exact .inr (.inr ⟨hC', fun k hk ↦ ⟨(hsn k hk).1, apply r t, hce.rank_mem t ht,
            apply r (snocSeq t k), (hsn k hk).2,
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ht),
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ (hsn k hk).1)⟩⟩)⟩
    -- 3. Take `Rₙ`-names `σ_C, σ_D, σ_α, σ_r` and pick `r₀ ∈ G_n` forcing `IsCodeTree`
    -- and `D₀`-avoidance.
    obtain ⟨σ_C, hσC_m, hσC_n, hσC_v⟩ := hCE_m
    obtain ⟨σ_D, hσD_m, hσD_n, hσD_v⟩ := dom_mem hEm
    obtain ⟨σ_α, hσα_m, hσα_n, hσα_v⟩ := TransitiveModel.trans (hMWₙ aleph1In_mem) hαa1M
    obtain ⟨σ_r, hσr_m, hσr_n, hσr_v⟩ := hrm
    have hT_XM : tuples M.carrier c.X (zfNat l) ∈ M.carrier :=
      tuples_mem _ (s.ground_sub c.mem_X) _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
    have hcb_lM : codeBase.{u} (zfNat l) ∈ M.carrier :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
    have hfsM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
    have hcl_lM : codeLabel (zfNat.{u} l) ∈ M.carrier := codeLabel_mem_rd l
    have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
    have h1w : zfNat.{u} 1 ∈ ZFSet.omega.{u} := zfNat_mem_omega 1
    have h2w : zfNat.{u} 2 ∈ ZFSet.omega.{u} := zfNat_mem_omega 2
    let ρ_list := [σ_C, σ_D, σ_α, σ_r, check Rₙ.one (aleph1In M.carrier),
      check Rₙ.one (zfNat l), check Rₙ.one (codeBase (zfNat l)), check Rₙ.one (finSeqs ZFSet.omega),
      check Rₙ.one ZFSet.omega, check Rₙ.one (zfNat 0), check Rₙ.one (zfNat 1),
      check Rₙ.one (zfNat 2), check Rₙ.one (tuples M.carrier c.X (zfNat l)), check Rₙ.one D₀]
    have hρ_M : ∀ i, envOfList ρ_list i ∈ M.carrier := fun i ↦ by
      cases i with | zero => exact hσC_m | succ i =>
      cases i with | zero => exact hσD_m | succ i =>
      cases i with | zero => exact hσα_m | succ i =>
      cases i with | zero => exact hσr_m | succ i =>
      cases i with | zero => exact check_mem Rₙ.one_mem aleph1In_mem | succ i =>
      cases i with
      | zero => exact check_mem Rₙ.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
      | succ i =>
      cases i with | zero => exact check_mem Rₙ.one_mem hcb_lM | succ i =>
      cases i with | zero => exact check_mem Rₙ.one_mem hfsM | succ i =>
      cases i with | zero => exact check_mem Rₙ.one_mem omega_mem | succ i =>
      cases i with
      | zero => exact check_mem Rₙ.one_mem (TransitiveModel.trans omega_mem h0w)
      | succ i =>
      cases i with
      | zero => exact check_mem Rₙ.one_mem (TransitiveModel.trans omega_mem h1w)
      | succ i =>
      cases i with
      | zero => exact check_mem Rₙ.one_mem (TransitiveModel.trans omega_mem h2w)
      | succ i =>
      cases i with | zero => exact check_mem Rₙ.one_mem hT_XM | succ i =>
      cases i with | zero => exact check_mem Rₙ.one_mem hD₀_M | succ _ => exact empty_mem M.carrier
    have hρ_N : ∀ i, IsName Rₙ.P (envOfList ρ_list i) := fun i ↦ by
      cases i with | zero => exact hσC_n | succ i =>
      cases i with | zero => exact hσD_n | succ i =>
      cases i with | zero => exact hσα_n | succ i =>
      cases i with | zero => exact hσr_n | succ i =>
      cases i with | zero => exact isName_check Rₙ.one_mem_P _ | succ i =>
      cases i with | zero => exact isName_check Rₙ.one_mem_P _ | succ i =>
      cases i with | zero => exact isName_check Rₙ.one_mem_P _ | succ i =>
      cases i with | zero => exact isName_check Rₙ.one_mem_P _ | succ i =>
      cases i with | zero => exact isName_check Rₙ.one_mem_P _ | succ i =>
      cases i with | zero => exact isName_check Rₙ.one_mem_P _ | succ i =>
      cases i with | zero => exact isName_check Rₙ.one_mem_P _ | succ i =>
      cases i with | zero => exact isName_check Rₙ.one_mem_P _ | succ i =>
      cases i with | zero => exact isName_check Rₙ.one_mem_P _ | succ i =>
      cases i with | zero => exact isName_check Rₙ.one_mem_P _ | succ _ => exact isName_empty Rₙ.P
    have hreal_n :
        Realize Wₙ uniform_isCodeTree_nonpos.{u}.choose (val G_n ∘ envOfList ρ_list) := by
      refine (uniform_isCodeTree_nonpos.{u}.choose_spec Wₙ _ fun i ↦
        (Name.mk (hρ_M i) (hρ_N i)).value hGn).mpr ?_
      have hck_v : ∀ x, val G_n (check Rₙ.one x) = x := fun x ↦ val_check hGn.one_mem x
      change (val G_n (envOfList ρ_list 0) ⊆ val G_n (envOfList ρ_list 6) ∧
          IsDetCode (val G_n (envOfList ρ_list 0)) ∧ (val G_n (envOfList ρ_list 2)).IsOrdinal ∧
          val G_n (envOfList ρ_list 2) ∈ val G_n (envOfList ρ_list 4) ∧
          ZFSet.IsFunc (val G_n (envOfList ρ_list 1)) (val G_n (envOfList ρ_list 2))
            (val G_n (envOfList ρ_list 3)) ∧
          val G_n (envOfList ρ_list 9) ∈ val G_n (envOfList ρ_list 1) ∧
          val G_n (envOfList ρ_list 1) ⊆ val G_n (envOfList ρ_list 7) ∧ _) ∧ _
      simp only [envOfList, List.getD_cons_zero, List.getD_cons_succ, hck_v,
        hσC_v, hσD_v, hσα_v, hσr_v, ρ_list]
      refine ⟨⟨hCT.1, hCT.2.1, hCT.2.2.1, hCT.2.2.2.1, hCT.2.2.2.2.1, hCT.2.2.2.2.2.1,
        hCT.2.2.2.2.2.2.1, fun t ht ↦ ?_⟩, fun u hu hd ha ↦ ?_⟩
      · rcases hCT.2.2.2.2.2.2.2 t ht with h2 | ⟨h0, hs0, hr⟩ | ⟨h1, hall⟩
        · exact .inl h2
        · exact .inr (.inl ⟨h0, snocSeq t (zfNat 0), hs0, rfl, hr⟩)
        · exact .inr (.inr ⟨h1, fun k hk ↦ ⟨snocSeq t k, (hall k hk).1, rfl, (hall k hk).2⟩⟩)
      · have hu_W : u ∈ tuples Wₙ c.X (zfNat l) :=
          tuples_sub_of_subset hMWₙ (s.ground_sub c.mem_X) (zfNat_mem_omega l) hu
        have huf := (mem_tuples (hMWₙ (s.ground_sub c.mem_X)) (zfNat_mem_omega l)).mp hu_W
        have hud : Distinct (zfNat l) u := fun i hi j hj hij ↦
          hd i hi j hj (apply u i) (apply u j)
            (pair_apply_mem (isFunction_of_isFunc huf) ((dom_eq_of_isFunc huf).symm ▸ hi))
            (pair_apply_mem (isFunction_of_isFunc huf) ((dom_eq_of_isFunc huf).symm ▸ hj)) hij
        have hua : CaptureVertices.Avoids (zfNat l) u D₀ := fun i hi hm ↦
          ha i hi (apply u i) hm
            (pair_apply_mem (isFunction_of_isFunc huf) ((dom_eq_of_isFunc huf).symm ▸ hi))
        have hu_no : u ∉ A_E := fun hAE ↦
          hDn_no u hu_W hud (fun i hi hm ↦ hua i hi (hDD₀ hm)) (ZFSet.mem_inter.mpr ⟨hAE, hu_W⟩)
        exact isPointwiseEvalRel_zero_of_not hCE_ev
          (tuples_sub_cantor hxₙ hXsubₙ _ (zfNat_mem_omega l) hu_W)
          fun hev ↦ hu_no ((evalCodeOn_iff_of_hasEval hCE_ev).mp hev)
    obtain ⟨r₀, hr₀G, hr₀_f⟩ := (truth_lemma hGn uniform_isCodeTree_nonpos.{u}.choose
      hρ_M hρ_N).mp hreal_n
    -- 4. Build `σ_flat ∈ M.carrier` encoding `(0, s) ↦ (lbl, β)` from `σ_C, σ_D, σ_r`.
    let K := ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})
    let L := ZFSet.prod (codeLabel (zfNat.{u} l)) (aleph1In M.carrier)
    have hKm : K ∈ M.carrier := prod_mem omega_mem hfsM
    have hLm : L ∈ M.carrier := prod_mem hcl_lM aleph1In_mem
    let σ_flat := ZFSet.sep (fun z ↦ ∃ s ∈ finSeqs ZFSet.omega.{u},
      ∃ lbl ∈ codeLabel (zfNat l), ∃ β ∈ aleph1In M.carrier, ∃ q ∈ Rₙ.P,
        Rₙ.Le q r₀ ∧
        ForcesMem Rₙ q (check Rₙ.one s) σ_D ∧
        ForcesMem Rₙ q (check Rₙ.one (ZFSet.pair s lbl)) σ_C ∧
        ForcesMem Rₙ q (check Rₙ.one (ZFSet.pair s β)) σ_r ∧
        z = ZFSet.pair (check Rₙ.one (ZFSet.pair (ZFSet.pair (zfNat 0) s) (ZFSet.pair lbl β))) q)
      (ZFSet.prod (dom (check Rₙ.one (ZFSet.prod K L))) Rₙ.P)
    have hσf_m : σ_flat ∈ M.carrier := by
      have _ := hfsM; have _ := hcl_lM; have _ := aleph1In_mem (M := M.carrier)
      have _ := Rₙ.P_mem; have _ := Rₙ.le_mem
      have _ := TransitiveModel.trans Rₙ.P_mem (hGn.subset hr₀G)
      have _ := hσC_m; have _ := hσD_m; have _ := hσr_m
      have _ : zfNat.{u} 0 ∈ M.carrier := TransitiveModel.trans omega_mem h0w
      have hfm := definable3_forcesMem Rₙ
      have hck := definable2_check (M := M.carrier) Rₙ.one_mem
      have hle := CapturePatterns.le_def Rₙ
      have hd : Definable1 M.carrier fun z ↦
          ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ lbl ∈ codeLabel (zfNat l),
          ∃ β ∈ aleph1In M.carrier, ∃ q ∈ Rₙ.P, Rₙ.Le q r₀ ∧
            (∃ cs ∈ M.carrier, cs = check Rₙ.one s ∧ ForcesMem Rₙ q cs σ_D) ∧
            (∃ csl ∈ M.carrier, csl = check Rₙ.one (ZFSet.pair s lbl) ∧ ForcesMem Rₙ q csl σ_C) ∧
            (∃ csb ∈ M.carrier, csb = check Rₙ.one (ZFSet.pair s β) ∧ ForcesMem Rₙ q csb σ_r) ∧
            ∃ cp ∈ M.carrier, cp = check Rₙ.one
              (ZFSet.pair (ZFSet.pair (zfNat 0) s) (ZFSet.pair lbl β)) ∧ z = ZFSet.pair cp q := by
        zfdef [hfm, hck, hle]
      exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
        exists_congr fun s ↦ and_congr_right fun hs ↦
        exists_congr fun lbl ↦ and_congr_right fun hlbl ↦
        exists_congr fun β ↦ and_congr_right fun hβ ↦
        exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
          have hsM := TransitiveModel.trans hfsM hs
          have hlM := TransitiveModel.trans hcl_lM hlbl
          have hβM := TransitiveModel.trans aleph1In_mem hβ
          have h0M : zfNat.{u} 0 ∈ M.carrier := TransitiveModel.trans omega_mem h0w
          exact ⟨fun ⟨⟨_, _, h1, f1⟩, ⟨_, _, h2, f2⟩, ⟨_, _, h3, f3⟩, _, _, h4, hz⟩ ↦
              ⟨h1 ▸ f1, h2 ▸ f2, h3 ▸ f3, h4 ▸ hz⟩,
            fun ⟨f1, f2, f3, hz⟩ ↦
              ⟨⟨_, check_mem Rₙ.one_mem hsM, rfl, f1⟩,
               ⟨_, check_mem Rₙ.one_mem (pair_mem hsM hlM), rfl, f2⟩,
               ⟨_, check_mem Rₙ.one_mem (pair_mem hsM hβM), rfl, f3⟩,
               _, check_mem Rₙ.one_mem (pair_mem (pair_mem h0M hsM) (pair_mem hlM hβM)), rfl, hz⟩⟩)
        (prod_mem (dom_mem (check_mem Rₙ.one_mem (prod_mem hKm hLm))) Rₙ.P_mem)
    have hσf_n : IsName Rₙ.P σ_flat := isName_iff.mpr fun z hz ↦ by
      obtain ⟨hm, _⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨cp, hcp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hm
      obtain ⟨x, hx⟩ := mem_dom.mp hcp
      obtain ⟨y, _, he'⟩ := mem_check.mp hx
      exact ⟨_, _, rfl, hq, (ZFSet.pair_inj.mp he').1 ▸ isName_check Rₙ.one_mem_P y⟩
    have hval_flat : ∀ G₁, ∀ _hG₁ : IsGeneric Rₙ G₁, r₀ ∈ G₁ →
        ∀ p, p ∈ val G₁ σ_flat ↔
          ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ lbl ∈ codeLabel (zfNat l), ∃ β ∈ aleph1In M.carrier,
            p = ZFSet.pair (ZFSet.pair (zfNat 0) s) (ZFSet.pair lbl β) ∧
            s ∈ val G₁ σ_D ∧ ZFSet.pair s lbl ∈ val G₁ σ_C ∧ ZFSet.pair s β ∈ val G₁ σ_r := by
      intro G₁ hG₁ hr₀₁ p; constructor
      · intro hp
        obtain ⟨cp, q, hcpq, hqG, rfl⟩ := Forcing.mem_val.mp hp
        obtain ⟨_, s, hs, lbl, hlbl, β, hβ, q', _, _, hfd, hfc, hfr, heq⟩ := ZFSet.mem_sep.mp hcpq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        have hsM := TransitiveModel.trans hfsM hs
        have hlM := TransitiveModel.trans hcl_lM hlbl
        have hβM := TransitiveModel.trans aleph1In_mem hβ
        refine ⟨s, hs, lbl, hlbl, β, hβ, val_check hG₁.one_mem _, ?_, ?_, ?_⟩
        · have := (truth_mem hG₁ (check_mem Rₙ.one_mem hsM) hσD_m
            (isName_check Rₙ.one_mem_P _) hσD_n).mpr ⟨q, hqG, hfd⟩
          rwa [val_check hG₁.one_mem] at this
        · have := (truth_mem hG₁ (check_mem Rₙ.one_mem (pair_mem hsM hlM)) hσC_m
            (isName_check Rₙ.one_mem_P _) hσC_n).mpr ⟨q, hqG, hfc⟩
          rwa [val_check hG₁.one_mem] at this
        · have := (truth_mem hG₁ (check_mem Rₙ.one_mem (pair_mem hsM hβM)) hσr_m
            (isName_check Rₙ.one_mem_P _) hσr_n).mpr ⟨q, hqG, hfr⟩
          rwa [val_check hG₁.one_mem] at this
      · rintro ⟨s, hs, lbl, hlbl, β, hβ, rfl, hsD, hsC, hsr⟩
        have hsM := TransitiveModel.trans hfsM hs
        have hlM := TransitiveModel.trans hcl_lM hlbl
        have hβM := TransitiveModel.trans aleph1In_mem hβ
        have h0M : zfNat.{u} 0 ∈ M.carrier := TransitiveModel.trans omega_mem h0w
        obtain ⟨q1, hq1, hfd⟩ := (truth_mem hG₁ (check_mem Rₙ.one_mem hsM) hσD_m
          (isName_check Rₙ.one_mem_P _) hσD_n).mp (by rwa [val_check hG₁.one_mem])
        obtain ⟨q2, hq2, hfc⟩ := (truth_mem hG₁ (check_mem Rₙ.one_mem (pair_mem hsM hlM)) hσC_m
          (isName_check Rₙ.one_mem_P _) hσC_n).mp (by rwa [val_check hG₁.one_mem])
        obtain ⟨q3, hq3, hfr⟩ := (truth_mem hG₁ (check_mem Rₙ.one_mem (pair_mem hsM hβM)) hσr_m
          (isName_check Rₙ.one_mem_P _) hσr_n).mp (by rwa [val_check hG₁.one_mem])
        obtain ⟨q12, hq12, h1, h2⟩ := hG₁.directed hq1 hq2
        obtain ⟨q123, hq123, h12, h3⟩ := hG₁.directed hq12 hq3
        obtain ⟨q, hqG, hq123', hq0⟩ := hG₁.directed hq123 hr₀₁
        have hmem_s : ZFSet.pair (check Rₙ.one
            (ZFSet.pair (ZFSet.pair (zfNat 0) s) (ZFSet.pair lbl β))) q ∈ σ_flat :=
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨mem_dom.mpr ⟨Rₙ.one, mem_check.mpr
                ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0w, hs⟩,
                  ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ⟩⟩, rfl⟩⟩, hG₁.subset hqG⟩,
            s, hs, lbl, hlbl, β, hβ, q, hG₁.subset hqG, hq0,
            hfd.mono ((hq123'.trans h12).trans h1),
            hfc.mono ((hq123'.trans h12).trans h2),
            hfr.mono (hq123'.trans h3), rfl⟩
        exact Forcing.mem_val.mpr ⟨_, q, hmem_s, hqG, val_check hG₁.one_mem _⟩
    -- 5. Build `(D_tab, Y_tab, E_tab)`, `H`, and `C_joint ∈ W₀`.
    obtain ⟨D_tab, hDM, Y_tab, hYM, E_tab, hEM, hDp, -, hEj, hDf, hDhit⟩ :=
      exists_flat_antichain_table hccc_n hKm hLm hσf_m hσf_n
    have hDP : ∀ x ∈ K, apply D_tab x ⊆ Rₙ.P :=
      fun x hx ↦ ((mem_powersetIn Rₙ.P_mem).mp (hDp x hx)).2
    have hcb_m : codeBase.{u} (zfNat m) ∈ W₀ :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
    have hcb_n : codeBase.{u} (zfNat n) ∈ W₀ :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have hα_m : aleph1In M.carrier ∈ W₀ := hMW₀ aleph1In_mem
    have h0m₀ : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans omega_mem h0w
    have hf_sub_m : ∀ q ∈ Rₙ.P, apply f_read q ⊆ codeBase (zfNat m) := fun q hq ↦
      ((mem_powersetIn hcb_n).mp (apply_mem_codomain hf_f hq)).2.trans (codeBase_mono_add n l)
    have hf_ev_m : ∀ q ∈ Rₙ.P, ∃ B ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat m) (apply f_read q) B := fun q hq ↦ by
      obtain ⟨B, -, hB⟩ := hf_ev q hq
      exact ⟨_, hasEval_mem_val (hasEval_padRight cantorRealsIn_mem l hB),
        hasEval_padRight cantorRealsIn_mem l hB⟩
    obtain ⟨H, hHm, hHf, hH_func, hH_ev, hH_eval⟩ :=
      exists_read_code_rec hn hl hMW₀ hα_m isOrdinal_aleph1In hf_m
        (hMW₀ hDM) (hMW₀ hYM) (hMW₀ hEM) hf_sub_m hf_ev_m hDP hEj
    let C_joint := childCode W₀ m f_read D_tab Y_tab E_tab H (aleph1In M.carrier) (zfNat 0) ∅
    have hx0K : ZFSet.pair (zfNat 0) ∅ ∈ K := ZFSet.pair_mem_prod.mpr ⟨h0w, empty_mem_finSeqs_omega⟩
    have hx0W₀ : ZFSet.pair (zfNat 0) ∅ ∈ W₀ := hMW₀ (TransitiveModel.trans hKm hx0K)
    have hsp := childCode_spec hm_pos hf_m
      (fun q hq ↦ hf_sub_m q (hDP _ hx0K hq)) (fun q hq ↦ hf_ev_m q (hDP _ hx0K hq))
      (apply_mem (hMW₀ hDM) hx0W₀) (apply_mem (hMW₀ hYM) hx0W₀) (apply_mem (hMW₀ hEM) hx0W₀)
      hHm hα_m h0m₀ (empty_mem W₀) (hEj _ hx0K)
      (fun β' hβ' ↦ ((mem_powersetIn hcb_m).mp (apply_mem_codomain (hH_func β' hβ') hx0K)).2)
      (fun β' hβ' ↦ hH_ev β' hβ' _ hx0K)
    obtain ⟨A_j, hAj_m, hAj_ev⟩ := hsp.2.2.1
    -- 6. Soundness of `C_joint` in EVERY `G₁` of `Rₙ` with `r₀ ∈ G₁` and `projImage R₀ G₁ = G₀`.
    have hcj_sound : ∀ G₁, ∀ hG₁ : IsGeneric Rₙ G₁,
        projImage R₀ (roProjGraph (S.emb 0 n)) G₁ = G₀ → r₀ ∈ G₁ →
        ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'],
          (M.extend Rₙ hG₁).carrier ⊆ W' →
          (∀ q ∈ Rₙ.P, ∀ y ∈ tuples W' (cantorRealsIn W') (zfNat l),
            q ∈ G₁ ↔ evalCodeOn W' m (apply f_read q)
              (concatTuple n l (val G₁ (iterZName S n)) y)) →
          ∀ y ∈ tuples W' (cantorRealsIn W') (zfNat l),
            evalCodeOn W' m C_joint (concatTuple n l (val G₁ (iterZName S n)) y) ↔
              evalCodeOn W' l (val G₁ σ_C) y := by
      intro G₁ hG₁ hpr₁ hr₀₁ W' _ hW₁W' hf_r1 y hy
      let W₁ := (M.extend Rₙ hG₁).carrier
      have hW₀₁ : W₀ ⊆ W₁ := by
        have hπ := R.toReadTableTower.proj 0 n
        have hGc : IsGeneric (roPoset (S.iters (0 + n)).poset) G₁ := by
          simpa [Nat.zero_add] using hG₁
        have h1 : W₀ = (M.extend R₀ (projImage_generic hπ hGc)).carrier := by
          have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
              (a : IsGeneric R₀ H₁) (b : IsGeneric R₀ H₂),
              (M.extend R₀ a).carrier = (M.extend R₀ b).carrier := by rintro _ _ rfl _ _; rfl
          exact aux hpr₁.symm hG₀ (projImage_generic hπ hGc)
        have h2 : (M.extend (roPoset (S.iters (0 + n)).poset) hGc).carrier = W₁ := by
          have aux : ∀ {a b : ℕ} (_ : a = b)
              (h1 : IsGeneric (roPoset (S.iters a).poset) G₁)
              (h2 : IsGeneric (roPoset (S.iters b).poset) G₁),
              (M.extend (roPoset (S.iters a).poset) h1).carrier =
              (M.extend (roPoset (S.iters b).poset) h2).carrier := by rintro _ _ rfl _ _; rfl
          exact aux (Nat.zero_add n) hGc hG₁
        exact fun x hx ↦ h2 ▸ projImage_ext_sub hπ hGc (h1 ▸ hx)
      have hrt₁ := (truth_lemma hG₁ uniform_isCodeTree_nonpos.{u}.choose hρ_M hρ_N).mpr
        ⟨r₀, hr₀₁, hr₀_f⟩
      have hct₁ := (uniform_isCodeTree_nonpos.{u}.choose_spec W₁ _ fun i ↦
        (Name.mk (hρ_M i) (hρ_N i)).value hG₁).mp hrt₁
      simp only [envOfList, List.getD_cons_zero, List.getD_cons_succ,
        val_check hG₁.one_mem, ρ_list] at hct₁
      have hCT₁ : IsCodeTree (aleph1In M.carrier) (zfNat l) (val G₁ σ_C) (val G₁ σ_D)
          (val G₁ σ_α) (val G₁ σ_r) :=
        ⟨hct₁.1.1, hct₁.1.2.1, hct₁.1.2.2.1, hct₁.1.2.2.2.1, hct₁.1.2.2.2.2.1,
         hct₁.1.2.2.2.2.2.1, hct₁.1.2.2.2.2.2.2.1, fun t ht ↦ by
           rcases hct₁.1.2.2.2.2.2.2.2 t ht with h2 | ⟨h0, s', hs', rfl, hr⟩ | ⟨h1, hall⟩
           · exact .inl h2
           · exact .inr (.inl ⟨h0, hs', hr⟩)
           · exact .inr (.inr ⟨h1, fun k hk ↦
               let ⟨s', hs', he, hr⟩ := hall k hk; ⟨he ▸ hs', he ▸ hr⟩⟩)⟩
      obtain ⟨E₁, hE₁m, hce₁, hdom₁, hd0₁, hEv₁⟩ := hasEval_of_codeTree
        ((Name.mk hσC_m hσC_n).value hG₁) ((Name.mk hσD_m hσD_n).value hG₁)
        ((Name.mk hσα_m hσα_n).value hG₁) ((Name.mk hσr_m hσr_n).value hG₁) hCT₁
      obtain ⟨B₁', -, hEv₁'⟩ := hasEval_cantor_lift hW₁W' ((Name.mk hσC_m hσC_n).value hG₁) hEv₁
      obtain ⟨_, _, E₁', hE₁'m, α₁', _, r₁', _, hce₁', hd0₁', hA₁'⟩ := hEv₁'
      have hF_uniq₁ : ∀ x ∈ K, ∀ y₁ ∈ L, ∀ y₂ ∈ L,
          ZFSet.pair x y₁ ∈ val G₁ σ_flat → ZFSet.pair x y₂ ∈ val G₁ σ_flat → y₁ = y₂ := by
        intro x _ y₁ _ y₂ _ h1 h2
        obtain ⟨s₁, _, l₁, _, β₁, _, he1, -, hC1, hr1⟩ := (hval_flat G₁ hG₁ hr₀₁ _).mp h1
        obtain ⟨s₂, _, l₂, _, β₂, _, he2, -, hC2, hr2⟩ := (hval_flat G₁ hG₁ hr₀₁ _).mp h2
        have hse := (ZFSet.pair_inj.mp ((ZFSet.pair_inj.mp he1).1.symm.trans
          (ZFSet.pair_inj.mp he2).1)).2; subst hse
        rw [(ZFSet.pair_inj.mp he1).2, (ZFSet.pair_inj.mp he2).2,
          hCT₁.2.1 s₁ l₁ l₂ hC1 hC2,
          (apply_eq_of_mem hce₁.rFun hr1).symm.trans (apply_eq_of_mem hce₁.rFun hr2)]
      have hsound₁ : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ q ∈ apply D_tab (ZFSet.pair (zfNat 0) t),
          q ∈ G₁ → ZFSet.pair (ZFSet.pair (zfNat 0) t)
            (apply (apply Y_tab (ZFSet.pair (zfNat 0) t)) q) ∈ val G₁ σ_flat := by
        intro t ht q hq hqG
        have hxK : ZFSet.pair (zfNat 0) t ∈ K := ZFSet.pair_mem_prod.mpr ⟨h0w, ht⟩
        have hxM := TransitiveModel.trans hKm hxK
        have hmem := (truth_mem hG₁ (check_mem Rₙ.one_mem (pair_mem hxM
          (apply_mem (apply_mem hYM hxM) (TransitiveModel.trans (apply_mem hDM hxM) hq))))
          hσf_m (isName_check Rₙ.one_mem_P _) hσf_n).mpr ⟨q, hqG, hDf _ hxK q hq⟩
        rwa [val_check hG₁.one_mem] at hmem
      have hget_lbl₁ : ∀ t ∈ val G₁ σ_D,
          ∃ lbl ∈ codeLabel (zfNat l), ZFSet.pair t lbl ∈ val G₁ σ_C := fun t ht ↦ by
        rcases hCT₁.2.2.2.2.2.2.2 t ht with ⟨i, hi, j, hj, b, hb, hC'⟩ | ⟨hC', _⟩ | ⟨hC', _⟩
        · exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨h2w,
              ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
             i, hi, j, hj, b, hb, rfl⟩)), hC'⟩
        · exact ⟨zfNat 0, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), hC'⟩
        · exact ⟨zfNat 1, ZFSet.mem_union.mpr
            (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))), hC'⟩
      have hrec : ∀ β ∈ aleph1In M.carrier, ∀ t ∈ dom E₁, t ∈ dom E₁' →
          ZFSet.pair t β ∈ val G₁ σ_r →
          (evalCodeOn W' m (apply (apply H β) (ZFSet.pair (zfNat 0) t))
            (concatTuple n l (val G₁ (iterZName S n)) y) ↔ y ∈ apply E₁' t) := by
        intro β; induction β using ZFSet.inductionOn with
        | h β ih =>
          intro hβ t htE htE' htr
          have htD : t ∈ val G₁ σ_D := hdom₁ ▸ htE
          have hsf : t ∈ finSeqs ZFSet.omega.{u} := hCT₁.2.2.2.2.2.2.1 htD
          have hxK : ZFSet.pair (zfNat 0) t ∈ K := ZFSet.pair_mem_prod.mpr ⟨h0w, hsf⟩
          have hcy : concatTuple n l (val G₁ (iterZName S n)) y ∈
              tuples W' (cantorRealsIn W') (zfNat m) :=
            concatTuple_mem_cantor (W := W')
              (cantor_tuples_sub hW₁W' n (iterZName_mem_tuples S n hG₁)) hy
          have hβ_eq : apply (val G₁ σ_r) t = β := apply_eq_of_mem hce₁.rFun htr
          have hch : ∀ t' ∈ finSeqs ZFSet.omega.{u}, t' ∈ dom E₁' →
              (∀ β', ZFSet.pair t' β' ∈ val G₁ σ_r → β' ∈ β) →
              (evalCodeOn W' m (childCode W₀ m f_read D_tab Y_tab E_tab (restrict H β) β
                (zfNat 0) t') (concatTuple n l (val G₁ (iterZName S n)) y) ↔
                t' ∈ dom E₁ ∧ y ∈ apply E₁' t') := fun t' ht'f ht'E' hlt ↦ by
            have hx'K : ZFSet.pair (zfNat 0) t' ∈ K := ZFSet.pair_mem_prod.mpr ⟨h0w, ht'f⟩
            have hx'W₀ : ZFSet.pair (zfNat 0) t' ∈ W₀ := hMW₀ (TransitiveModel.trans hKm hx'K)
            have hβm := TransitiveModel.trans hα_m hβ
            have hch_s := childCode_spec hm_pos hf_m
              (fun q hq ↦ hf_sub_m q (hDP _ hx'K hq)) (fun q hq ↦ hf_ev_m q (hDP _ hx'K hq))
              (apply_mem (hMW₀ hDM) hx'W₀) (apply_mem (hMW₀ hYM) hx'W₀) (apply_mem (hMW₀ hEM) hx'W₀)
              (restrict_mem hHm hβm) hβm h0m₀
              (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht'f)
              (hEj _ hx'K)
              (fun β' hβ' ↦ by
                have hβ'a := isOrdinal_aleph1In.isTransitive β hβ hβ'
                rw [apply_restrict (isFunction_of_isFunc hHf)
                      ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ']
                exact ((mem_powersetIn hcb_m).mp (apply_mem_codomain (hH_func β' hβ'a) hx'K)).2)
              (fun β' hβ' ↦ by
                have hβ'a := isOrdinal_aleph1In.isTransitive β hβ hβ'
                rw [apply_restrict (isFunction_of_isFunc hHf)
                      ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ']
                exact hH_ev β' hβ'a _ hx'K)
            rw [hch_s.2.2.2 W' (hW₀₁.trans hW₁W') _ hcy]
            constructor
            · rintro ⟨q, hqD, _, β', hβ'β, hYq, hfq, hHev⟩
              have hqG := (hf_r1 q (hDP _ hx'K hqD) y hy).mpr hfq
              have hmemF := hsound₁ t' ht'f q hqD hqG
              rw [hYq] at hmemF
              obtain ⟨_, _, _, _, _, _, heqF, ht'D', _, ht'r'⟩ := (hval_flat G₁ hG₁ hr₀₁ _).mp hmemF
              have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2; subst this
              have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).2; subst this
              have hβ'a := isOrdinal_aleph1In.isTransitive β hβ hβ'β
              rw [apply_restrict (isFunction_of_isFunc hHf)
                ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ'β] at hHev
              exact ⟨hdom₁.symm ▸ ht'D',
                (ih β' hβ'β hβ'a t' (hdom₁.symm ▸ ht'D') ht'E' ht'r').mp hHev⟩
            · rintro ⟨ht'E, hyt'⟩
              obtain ⟨β', ht'r'⟩ := mem_dom.mp (hce₁.dom_eq.symm ▸ ht'E)
              have hβ'β : β' ∈ β := hlt β' ht'r'
              have hβ'a := isOrdinal_aleph1In.isTransitive β hβ hβ'β
              obtain ⟨lbl, hlbl, hC'⟩ := hget_lbl₁ t' (hdom₁ ▸ ht'E)
              have hmemF :
                  ZFSet.pair (ZFSet.pair (zfNat 0) t') (ZFSet.pair lbl β') ∈ val G₁ σ_flat :=
                (hval_flat G₁ hG₁ hr₀₁ _).mpr
                  ⟨t', ht'f, lbl, hlbl, β', hβ'a, rfl, hdom₁ ▸ ht'E, hC', ht'r'⟩
              obtain ⟨q, hqD, hqG, hYq⟩ := hDhit _ hx'K G₁ hG₁ (hF_uniq₁ _ hx'K) _
                (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩) hmemF
              refine ⟨q, hqD, lbl, β', hβ'β, hYq, (hf_r1 q (hDP _ hx'K hqD) y hy).mp hqG, ?_⟩
              rw [apply_restrict (isFunction_of_isFunc hHf)
                ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ'β]
              exact (ih β' hβ'β hβ'a t' ht'E ht'E' ht'r').mpr hyt'
          have hget_q : ∀ lbl ∈ codeLabel (zfNat l), ZFSet.pair t lbl ∈ val G₁ σ_C →
              ∃ q ∈ apply D_tab (ZFSet.pair (zfNat 0) t), q ∈ G₁ ∧
                apply (apply Y_tab (ZFSet.pair (zfNat 0) t)) q = ZFSet.pair lbl β :=
            fun lbl hlbl hC' ↦ hDhit _ hxK G₁ hG₁ (hF_uniq₁ _ hxK) _
              (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ⟩)
              ((hval_flat G₁ hG₁ hr₀₁ _).mpr ⟨t, hsf, lbl, hlbl, β, hβ, rfl, htD, hC', htr⟩)
          rw [hH_eval W' (hW₀₁.trans hW₁W') β hβ (zfNat 0) h0w t hsf _ hcy]
          constructor
          · rintro ⟨q, hqD, hfq, hdisj⟩
            have hqG := (hf_r1 q (hDP _ hxK hqD) y hy).mpr hfq
            have hmemF := hsound₁ t hsf q hqD hqG
            rcases hdisj with ⟨hY0, hnot⟩ | ⟨hY1, j, hj, hevj⟩ | ⟨i, hil, j, b, hY2, hcyl⟩
            · rw [hY0] at hmemF
              obtain ⟨_, _, _, _, _, _, heqF, _, hC0, _⟩ := (hval_flat G₁ hG₁ hr₀₁ _).mp hmemF
              have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2; subst this
              have h0l := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).1
              rcases hce₁.node t htE with ⟨_, _, _, _, _, _, hC2, _⟩ | ⟨_, ht0E, hr0', _⟩ | ⟨hC1, _⟩
              · exact (tag2_ne0_rd (hCT₁.2.1 t _ _ hC2 (h0l ▸ hC0))).elim
              · rcases hce₁'.node t htE' with ⟨_, _, _, _, _, _, hC2', _⟩ |
                    ⟨_, ht0E', _, hEt'⟩ | ⟨hC1', _⟩
                · exact (tag2_ne0_rd (hCT₁.2.1 t _ _ hC2' (h0l ▸ hC0))).elim
                · rw [hEt', CaptureTraces.mem_neg]
                  exact ⟨hy, fun hy0 ↦ hnot ((hch _ (snocSeq_mem_finSeqs hsf h0w) ht0E'
                    fun β' hβ' ↦ by rw [← apply_eq_of_mem hce₁.rFun hβ', ← hβ_eq]; exact hr0').mpr
                    ⟨ht0E, hy0⟩)⟩
                · exact (zfNat_injective (hCT₁.2.1 t _ _ (h0l ▸ hC0) hC1') |> Nat.noConfusion)
              · exact (zfNat_injective (hCT₁.2.1 t _ _ (h0l ▸ hC0) hC1) |> Nat.noConfusion)
            · rw [hY1] at hmemF
              obtain ⟨_, _, _, _, _, _, heqF, _, hC1, _⟩ := (hval_flat G₁ hG₁ hr₀₁ _).mp hmemF
              have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2; subst this
              have h1l := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).1
              rcases hce₁.node t htE with ⟨_, _, _, _, _, _, hC2, _⟩ | ⟨hC0, _⟩ | ⟨_, hsn, _⟩
              · exact (tag2_ne1_rd (hCT₁.2.1 t _ _ hC2 (h1l ▸ hC1))).elim
              · exact (zfNat_injective (hCT₁.2.1 t _ _ hC0 (h1l ▸ hC1)) |> Nat.noConfusion)
              · rcases hce₁'.node t htE' with ⟨_, _, _, _, _, _, hC2', _⟩ |
                    ⟨hC0', _⟩ | ⟨_, hsn', hEt'⟩
                · exact (tag2_ne1_rd (hCT₁.2.1 t _ _ hC2' (h1l ▸ hC1))).elim
                · exact (zfNat_injective (hCT₁.2.1 t _ _ hC0' (h1l ▸ hC1)) |> Nat.noConfusion)
                · rw [hEt', ZFSet.mem_sep]
                  exact ⟨hy, j, hj, ((hch _ (snocSeq_mem_finSeqs hsf hj) (hsn' j hj).1
                    fun β' hβ' ↦ by
                      rw [← apply_eq_of_mem hce₁.rFun hβ', ← hβ_eq]; exact (hsn j hj).2).mp hevj).2⟩
            · rw [hY2] at hmemF
              obtain ⟨_, _, _, _, _, _, heqF, _, hC2, _⟩ := (hval_flat G₁ hG₁ hr₀₁ _).mp hmemF
              have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2; subst this
              have h2l := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).1
              rcases hce₁'.node t htE' with ⟨_, _, _, _, _, _, hC2', hEt'⟩ | ⟨hC0', _⟩ | ⟨hC1', _⟩
              · have hp := ZFSet.pair_inj.mp (hCT₁.2.1 t _ _ hC2' (h2l ▸ hC2))
                have hp1 := ZFSet.pair_inj.mp hp.2; have hp2 := ZFSet.pair_inj.mp hp1.2
                rw [hEt', cylSet, ZFSet.mem_sep, hp1.1, hp2.1, hp2.2]
                refine ⟨hy, ?_⟩
                rwa [apply_concatTuple_add' (l := n) (n := l) (z_l := val G₁ (iterZName S n))
                  (v := y) hil] at hcyl
              · exact (tag2_ne0_rd (hCT₁.2.1 t _ _ (h2l ▸ hC2) hC0')).elim
              · exact (tag2_ne1_rd (hCT₁.2.1 t _ _ (h2l ▸ hC2) hC1')).elim
          · intro hyt
            rcases hce₁.node t htE with ⟨i, hi, j, hj, b, hb, hC2, _⟩ |
                ⟨hC0, ht0E, hr0', _⟩ | ⟨hC1, hsn, _⟩
            · obtain ⟨i', rfl⟩ := index_cases hi
              obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
              obtain ⟨b', rfl⟩ := mem_omega_iff.mp hb
              have hlbl : ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i'.val)
                  (ZFSet.pair (zfNat j') (zfNat b'))) ∈ codeLabel (zfNat l) :=
                ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
                  ⟨ZFSet.pair_mem_prod.mpr ⟨h2w, ZFSet.pair_mem_prod.mpr
                    ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩, _, hi, _, hj, _, hb, rfl⟩))
              obtain ⟨q, hqD, hqG, hYq⟩ := hget_q _ hlbl hC2
              rcases hce₁'.node t htE' with ⟨_, _, _, _, _, _, hC2', hEt'⟩ | ⟨hC0', _⟩ | ⟨hC1', _⟩
              · have hp := ZFSet.pair_inj.mp (hCT₁.2.1 t _ _ hC2' hC2)
                have hp1 := ZFSet.pair_inj.mp hp.2; have hp2 := ZFSet.pair_inj.mp hp1.2
                rw [hEt', cylSet, ZFSet.mem_sep, hp1.1, hp2.1, hp2.2] at hyt
                exact ⟨q, hqD, (hf_r1 q (hDP _ hxK hqD) y hy).mp hqG,
                  .inr (.inr ⟨i'.val, i'.isLt, j', b', hYq, by
                    rw [apply_concatTuple_add' (l := n) (n := l) (z_l := val G₁ (iterZName S n))
                      (v := y) i'.isLt]; exact hyt.2⟩)⟩
              · exact (tag2_ne0_rd (hCT₁.2.1 t _ _ hC2 hC0')).elim
              · exact (tag2_ne1_rd (hCT₁.2.1 t _ _ hC2 hC1')).elim
            · have hlbl : zfNat.{u} 0 ∈ codeLabel (zfNat l) :=
                ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
              obtain ⟨q, hqD, hqG, hYq⟩ := hget_q _ hlbl hC0
              rcases hce₁'.node t htE' with ⟨_, _, _, _, _, _, hC2', _⟩ |
                  ⟨_, ht0E', _, hEt'⟩ | ⟨hC1', _⟩
              · exact (tag2_ne0_rd (hCT₁.2.1 t _ _ hC2' hC0)).elim
              · rw [hEt', CaptureTraces.mem_neg] at hyt
                exact ⟨q, hqD, (hf_r1 q (hDP _ hxK hqD) y hy).mp hqG,
                  .inl ⟨hYq, fun hch' ↦ hyt.2 ((hch _ (snocSeq_mem_finSeqs hsf h0w) ht0E'
                    fun β' hβ' ↦ by rw [← apply_eq_of_mem hce₁.rFun hβ', ← hβ_eq]; exact hr0').mp
                    hch').2⟩⟩
              · exact (zfNat_injective (hCT₁.2.1 t _ _ hC0 hC1') |> Nat.noConfusion)
            · have hlbl : zfNat.{u} 1 ∈ codeLabel (zfNat l) :=
                ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
              obtain ⟨q, hqD, hqG, hYq⟩ := hget_q _ hlbl hC1
              rcases hce₁'.node t htE' with ⟨_, _, _, _, _, _, hC2', _⟩ |
                  ⟨hC0', _⟩ | ⟨_, hsn', hEt'⟩
              · exact (tag2_ne1_rd (hCT₁.2.1 t _ _ hC2' hC1)).elim
              · exact (zfNat_injective (hCT₁.2.1 t _ _ hC0' hC1) |> Nat.noConfusion)
              · rw [hEt', ZFSet.mem_sep] at hyt
                obtain ⟨_, j, hj, hyj⟩ := hyt
                exact ⟨q, hqD, (hf_r1 q (hDP _ hxK hqD) y hy).mp hqG,
                  .inr (.inl ⟨hYq, j, hj, (hch _ (snocSeq_mem_finSeqs hsf hj) (hsn' j hj).1
                    fun β' hβ' ↦ by
                      rw [← apply_eq_of_mem hce₁.rFun hβ', ← hβ_eq]; exact (hsn j hj).2).mpr
                    ⟨(hsn j hj).1, hyj⟩⟩)⟩
      have hcy : concatTuple n l (val G₁ (iterZName S n)) y ∈
          tuples W' (cantorRealsIn W') (zfNat m) :=
        concatTuple_mem_cantor (W := W')
          (cantor_tuples_sub hW₁W' n (iterZName_mem_tuples S n hG₁)) hy
      rw [hsp.2.2.2 W' (hW₀₁.trans hW₁W') _ hcy,
          evalCodeOn_iff_of_hasEval ⟨hCT₁.1, hCT₁.2.1, E₁', hE₁'m, α₁',
            ‹α₁' ∈ W'›, r₁', ‹r₁' ∈ W'›, hce₁', hd0₁', hA₁'⟩]
      constructor
      · rintro ⟨q, hqD, _, β', hβ'a, hYq, hfq, hHev⟩
        have hqG := (hf_r1 q (hDP _ hx0K hqD) y hy).mpr hfq
        have hmemF := hsound₁ ∅ empty_mem_finSeqs_omega q hqD hqG
        rw [hYq] at hmemF
        obtain ⟨_, _, _, _, _, _, heqF, _, _, h0r⟩ := (hval_flat G₁ hG₁ hr₀₁ _).mp hmemF
        have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2; subst this
        have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).2; subst this
        exact hA₁' ▸ (hrec β' hβ'a ∅ hd0₁ hd0₁' h0r).mp hHev
      · intro hy'
        obtain ⟨β', h0β'⟩ := mem_dom.mp (hce₁.dom_eq.symm ▸ hd0₁)
        have hβ'a : β' ∈ aleph1In M.carrier :=
          isOrdinal_aleph1In.isTransitive _ hCT₁.2.2.2.1
            (apply_eq_of_mem hce₁.rFun h0β' ▸ hce₁.rank_mem ∅ hd0₁)
        obtain ⟨lbl, hlbl, hC0⟩ := hget_lbl₁ ∅ (hdom₁ ▸ hd0₁)
        have hmemF : ZFSet.pair (ZFSet.pair (zfNat 0) ∅) (ZFSet.pair lbl β') ∈ val G₁ σ_flat :=
          (hval_flat G₁ hG₁ hr₀₁ _).mpr
            ⟨∅, empty_mem_finSeqs_omega, lbl, hlbl, β', hβ'a, rfl, hdom₁ ▸ hd0₁, hC0, h0β'⟩
        obtain ⟨q, hqD, hqG, hYq⟩ := hDhit _ hx0K G₁ hG₁ (hF_uniq₁ _ hx0K) _
          (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩) hmemF
        exact ⟨q, hqD, lbl, β', hβ'a, hYq, (hf_r1 q (hDP _ hx0K hqD) y hy).mp hqG,
          (hrec β' hβ'a ∅ hd0₁ hd0₁' h0β').mpr (hA₁'.symm ▸ hy')⟩
    -- 7. Intersect `C_joint` with `padRight l (apply f_read r₀)` and prove non-positivity in `W₀`.
    obtain ⟨Br₀, -, hBr₀⟩ := hf_ev r₀ (hGn.subset hr₀G)
    have hCr_m : apply f_read r₀ ∈ W₀ :=
      apply_mem hf_m (hMW₀ (TransitiveModel.trans Rₙ.P_mem (hGn.subset hr₀G)))
    have hCr_p := hasEval_padRight cantorRealsIn_mem l hBr₀
    let C_tot := pairInterCode W₀ m C_joint (apply f_read r₀)
    have hCtot_m : C_tot ∈ W₀ := pairInterCode_mem_bcl hsp.1 hCr_m
    have hCtot_ev := hasEval_pairInterCode cantorRealsIn_mem hsp.1 hCr_m hAj_ev hCr_p
    have hCtot_X := hasEval_trace hx₀ hXsub₀ hCtot_ev
    have hnp_tot : ¬ Positive W₀ c.X (zfNat m)
        ((A_j ∩ (ZFSet.sep (fun u ↦ dropLast n u ∈ Br₀)
          (tuples W₀ (cantorRealsIn W₀) (zfNat m)))) ∩ tuples W₀ c.X (zfNat m)) := by
      intro hpos
      have hRQ_b : ((A_j ∩ _) ∩ tuples W₀ c.X (zfNat m)) ∈ borel W₀ c.X (zfNat (n + l)) :=
        HasEval.borel hx₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega (n + l))) hCtot_X
      obtain ⟨F₁, hF₁m, hF₁X, hF₁c, hsw⟩ := hpe.pos_ext_swap hx₀ n l hRQ_b
      obtain ⟨t, htt, htd, hta, htRQ⟩ := hpos (D₀ ∪ F₁)
        (union_mem (hMW₀ hD₀_M) hF₁m)
        (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hD₀_X ·) (hF₁X ·))
        (isCountableIn_union (hMW₀ hD₀_M) hF₁m
          (let ⟨fc, hfcm, hfcf⟩ := hD₀_c; ⟨fc, hMW₀ hfcm, hfcf⟩) hF₁c)
      let u := dropFirst n l t
      have hut : u ∈ tuples W₀ c.X (zfNat l) := dropFirst_mem_tuples hx₀ htt
      have hud : Distinct (zfNat l) u := fun i hi j hj hij ↦ by
        obtain ⟨i', rfl⟩ := index_cases hi; obtain ⟨j', rfl⟩ := index_cases hj
        rw [apply_dropFirst, apply_dropFirst] at hij
        have := zfNat_injective (htd _ (zfNat_mem_iff.mpr (by omega))
          _ (zfNat_mem_iff.mpr (by omega)) hij)
        congr 1; omega
      have hua : CaptureVertices.Avoids (zfNat l) u D₀ := fun i hi hm ↦ by
        obtain ⟨i', rfl⟩ := index_cases hi; rw [apply_dropFirst] at hm
        exact hta _ (zfNat_mem_iff.mpr (by omega)) (ZFSet.mem_union.mpr (.inl hm))
      have hSu_pos : Positive W₀ c.X (zfNat n)
          (ZFSet.sep (fun v ↦ concatTuple n l v u ∈
            ((A_j ∩ ZFSet.sep (fun w ↦ dropLast n w ∈ Br₀)
              (tuples W₀ (cantorRealsIn W₀) (zfNat m))) ∩ tuples W₀ c.X (zfNat m)))
            (tuples W₀ c.X (zfNat n))) := by
        refine (hsw u hut).mpr ⟨dropLast n t, dropLast_mem_tuples hx₀ htt, ?_, ?_, ?_,
          (concatTuple_drop hx₀ htt).symm ▸ htRQ⟩
        · intro i hi j hj hij
          obtain ⟨i', rfl⟩ := index_cases hi; obtain ⟨j', rfl⟩ := index_cases hj
          rw [apply_dropLast ((mem_tuples hx₀ (zfNat_mem_omega m)).mp htt)
                (zfNat_mem_iff.mpr i'.isLt),
              apply_dropLast ((mem_tuples hx₀ (zfNat_mem_omega m)).mp htt)
                (zfNat_mem_iff.mpr j'.isLt)] at hij
          exact htd _ (zfNat_mem_iff.mpr (by omega)) _ (zfNat_mem_iff.mpr (by omega)) hij
        · intro i hi hm
          obtain ⟨i', rfl⟩ := index_cases hi
          rw [apply_dropLast ((mem_tuples hx₀ (zfNat_mem_omega m)).mp htt)
                (zfNat_mem_iff.mpr i'.isLt)] at hm
          exact hta _ (zfNat_mem_iff.mpr (by omega)) (ZFSet.mem_union.mpr (.inr hm))
        · intro q' hq' i hi hij
          obtain ⟨q'', rfl⟩ := index_cases hq'; obtain ⟨i', rfl⟩ := index_cases hi
          rw [apply_dropFirst,
              apply_dropLast ((mem_tuples hx₀ (zfNat_mem_omega m)).mp htt)
                (zfNat_mem_iff.mpr i'.isLt)] at hij
          have := zfNat_injective (htd _ (zfNat_mem_iff.mpr (by omega))
            _ (zfNat_mem_iff.mpr (by omega)) hij)
          omega
      obtain ⟨C_u, hCum, _, ⟨A_u, _, hAu_ev⟩, hCu_eval⟩ :=
        exists_substConstTailCode hn hCtot_m hCtot_ev
          (tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega l) hut)
      have hCu_X := hasEval_trace hx₀ hXsub₀ hAu_ev
      have hCu_pos : Positive W₀ c.X (zfNat n) (A_u ∩ tuples W₀ c.X (zfNat n)) :=
        positive_mono hSu_pos fun v hv ↦ by
          obtain ⟨hvt, hcv⟩ := ZFSet.mem_sep.mp hv
          have hvcr := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega n) hvt
          refine ZFSet.mem_inter.mpr ⟨(evalCodeOn_iff_of_hasEval hAu_ev).mp
            ((hCu_eval W₀ (fun _ h ↦ h) v hvcr).mpr
              ((evalCodeOn_iff_of_hasEval hCtot_ev).mpr (ZFSet.mem_inter.mp hcv).1)), hvt⟩
      obtain ⟨rq, hrq, hhit⟩ := R.code_pos_mem_quotient 0 n G₀ hG₀ C_u _ hCum hCu_X hCu_pos
      obtain ⟨G₁, hG₁, hrq₁, hpr₁⟩ :=
        exists_generic_of_mem_quotient (R.toReadTableTower.proj 0 n) hG₀ hrq
      have hG₁n : IsGeneric Rₙ G₁ := by
        have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G₁ →
            IsGeneric (roPoset (S.iters b).poset) G₁ := by rintro _ _ rfl; exact id
        exact aux (Nat.zero_add n) hG₁
      have hpr₁n : projImage R₀ (roProjGraph (S.emb 0 n)) G₁ = G₀ := hpr₁
      have hW₀₁ : W₀ ⊆ (M.extend Rₙ hG₁n).carrier := by
        have h1 : W₀ =
            (M.extend R₀ (projImage_generic (R.toReadTableTower.proj 0 n) hG₁)).carrier := by
          have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
              (a : IsGeneric R₀ H₁) (b : IsGeneric R₀ H₂),
              (M.extend R₀ a).carrier = (M.extend R₀ b).carrier := by rintro _ _ rfl _ _; rfl
          exact aux hpr₁.symm hG₀ (projImage_generic (R.toReadTableTower.proj 0 n) hG₁)
        have h2 : (M.extend (roPoset (S.iters (0 + n)).poset) hG₁).carrier =
            (M.extend Rₙ hG₁n).carrier := by
          have aux : ∀ {a b : ℕ} (_ : a = b)
              (h1 : IsGeneric (roPoset (S.iters a).poset) G₁)
              (h2 : IsGeneric (roPoset (S.iters b).poset) G₁),
              (M.extend (roPoset (S.iters a).poset) h1).carrier =
              (M.extend (roPoset (S.iters b).poset) h2).carrier := by rintro _ _ rfl _ _; rfl
          exact aux (Nat.zero_add n) hG₁ hG₁n
        exact fun x hx ↦ h2 ▸ projImage_ext_sub (R.toReadTableTower.proj 0 n) hG₁ (h1 ▸ hx)
      have hcu_ev := hhit G₁ hG₁ hrq₁ hpr₁
      have hz₁_eq : dropFirst 0 n (val G₁ (iterZName S (0 + n))) = val G₁ (iterZName S n) := by
        have aux : ∀ {a b : ℕ} (_ : a = b),
            val G₁ (iterZName S a) = val G₁ (iterZName S b) := by rintro _ _ rfl; rfl
        have h1f := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (0 + n))).mp
          (iterZName_mem_tuples S (0 + n) hG₁)
        have h2f := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp
          (iterZName_mem_tuples S n hG₁n)
        refine (func_ext
          (tuple_func fun i ↦ apply_mem_codomain h1f (index_mem ⟨0 + i.val, by omega⟩))
          (by simpa only [Nat.zero_add] using h1f) fun idx hidx ↦ ?_).trans (aux (Nat.zero_add n))
        obtain ⟨j, rfl⟩ := index_cases hidx
        exact (tuple_apply _ j).trans (by simp only [Nat.zero_add])
      have hev_tot : evalCodeOn (M.extend Rₙ hG₁n).carrier m C_tot
          (concatTuple n l (val G₁ (iterZName S n)) u) := by
        have hcu' : evalCodeOn (M.extend Rₙ hG₁n).carrier n C_u (val G₁ (iterZName S n)) := by
          rw [← hz₁_eq]
          have aux : ∀ {a b : ℕ} (_ : a = b)
              (h1 : IsGeneric (roPoset (S.iters a).poset) G₁)
              (h2 : IsGeneric (roPoset (S.iters b).poset) G₁),
              evalCodeOn (M.extend (roPoset (S.iters a).poset) h1).carrier n C_u
                (dropFirst 0 n (val G₁ (iterZName S (0 + n)))) →
              evalCodeOn (M.extend (roPoset (S.iters b).poset) h2).carrier n C_u
                (dropFirst 0 n (val G₁ (iterZName S (0 + n)))) := by rintro _ _ rfl _ _; exact id
          exact aux (Nat.zero_add n) hG₁ hG₁n hcu_ev
        exact (hCu_eval _ hW₀₁ _ (iterZName_mem_tuples S n hG₁n)).mp hcu'
      have ⟨hj_ev, hr_ev_p⟩ :=
        (evalCodeOn_pairInterCode_sub hW₀₁ m hsp.1 hCr_m hAj_ev hCr_p).mp hev_tot
      obtain ⟨_, _, hBr₀_1⟩ := hasEval_cantor_lift hW₀₁ hCr_m hBr₀
      have hz₁_t := iterZName_mem_tuples S n hG₁n
      have hu_t1 :=
        cantor_tuples_sub hW₀₁ l (tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega l) hut)
      have hr_ev : evalCodeOn (M.extend Rₙ hG₁n).carrier n (apply f_read r₀)
          (val G₁ (iterZName S n)) := by
        rw [evalCodeOn_padRight l hBr₀_1 (concatTuple_mem_cantor hz₁_t hu_t1),
            dropLast_concatTuple cantorRealsIn_mem hz₁_t hu_t1] at hr_ev_p
        exact hr_ev_p
      have hr₀₁ : r₀ ∈ G₁ := (hf_read_all G₁ hG₁n hpr₁n r₀ (hGn.subset hr₀G)).mpr hr_ev
      have hcev₁ := (hcj_sound G₁ hG₁n hpr₁n hr₀₁ (M.extend Rₙ hG₁n).carrier (fun _ h ↦ h)
        (fun q hq y hy ↦ by
          obtain ⟨Bq, -, hBq⟩ := hf_ev q hq
          obtain ⟨_, _, hBq1⟩ := hasEval_cantor_lift hW₀₁
            (apply_mem hf_m (hMW₀ (TransitiveModel.trans Rₙ.P_mem hq))) hBq
          rw [evalCodeOn_padRight l hBq1 (concatTuple_mem_cantor hz₁_t hy),
              dropLast_concatTuple cantorRealsIn_mem hz₁_t hy]
          exact hf_read_all G₁ hG₁n hpr₁n q hq)
        u hu_t1).mp hj_ev
      have hrt₁ := (truth_lemma hG₁n uniform_isCodeTree_nonpos.{u}.choose hρ_M hρ_N).mpr
        ⟨r₀, hr₀₁, hr₀_f⟩
      have hct₁ := (uniform_isCodeTree_nonpos.{u}.choose_spec _ _ fun i ↦
        (Name.mk (hρ_M i) (hρ_N i)).value hG₁n).mp hrt₁
      simp only [envOfList, List.getD_cons_zero, List.getD_cons_succ,
        val_check hG₁n.one_mem, ρ_list] at hct₁
      have huf := (mem_tuples hx₀ (zfNat_mem_omega l)).mp hut
      have hu_M : u ∈ tuples M.carrier c.X (zfNat l) :=
        (mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega l)).mpr huf
      have hpe0 := hct₁.2 u hu_M
        (fun i hi j hj a b hia hjb hab ↦ hud i hi j hj
          ((apply_eq_of_mem (isFunction_of_isFunc huf) hia).trans
            (hab.trans (apply_eq_of_mem (isFunction_of_isFunc huf) hjb).symm)))
        (fun i hi a ha hia ↦ hua i hi (apply_eq_of_mem (isFunction_of_isFunc huf) hia ▸ ha))
      have hCT₁ : IsCodeTree (aleph1In M.carrier) (zfNat l) (val G₁ σ_C) (val G₁ σ_D)
          (val G₁ σ_α) (val G₁ σ_r) :=
        ⟨hct₁.1.1, hct₁.1.2.1, hct₁.1.2.2.1, hct₁.1.2.2.2.1, hct₁.1.2.2.2.2.1,
         hct₁.1.2.2.2.2.2.1, hct₁.1.2.2.2.2.2.2.1, fun t ht ↦ by
           rcases hct₁.1.2.2.2.2.2.2.2 t ht with h2 | ⟨h0, s', hs', rfl, hr⟩ | ⟨h1, hall⟩
           · exact .inl h2
           · exact .inr (.inl ⟨h0, hs', hr⟩)
           · exact .inr (.inr ⟨h1, fun k hk ↦
               let ⟨s', hs', he, hr⟩ := hall k hk; ⟨he ▸ hs', he ▸ hr⟩⟩)⟩
      obtain ⟨_, _, _, _, _, hEv₁⟩ := hasEval_of_codeTree
        ((Name.mk hσC_m hσC_n).value hG₁n) ((Name.mk hσD_m hσD_n).value hG₁n)
        ((Name.mk hσα_m hσα_n).value hG₁n) ((Name.mk hσr_m hσr_n).value hG₁n) hCT₁
      exact not_evalCodeOn_of_pointwiseEvalRel_zero hEv₁ hu_t1 hpe0 hcev₁
    -- 8. Swap `(n, l) ↦ (l, n)` and apply `R.code_nonpos_false 0 (l + n)`.
    let C_swap := swapBlocksCode n l C_tot
    have hCsw_m : C_swap ∈ W₀ := swapBlocksCode_mem hCtot_m
    obtain ⟨A_sw, _, hAsw_ev, hAsw_iff⟩ := hasEval_swapBlocksCode hCtot_m hCtot_ev
    have hnp_sw : ¬ Positive W₀ c.X (zfNat (l + n)) (A_sw ∩ tuples W₀ c.X (zfNat (l + n))) := by
      intro hpos; apply hnp_tot
      intro D hDm hDX hDc
      obtain ⟨t, htt, htd, hta, htA⟩ := hpos D hDm hDX hDc
      let x₀ := takeFirst l n t
      let y₀ := dropFirst l n t
      have hx₀t : x₀ ∈ tuples W₀ c.X (zfNat l) :=
        (mem_tuples hx₀ (zfNat_mem_omega l)).mpr (tuple_func fun i ↦
          apply_mem_codomain ((mem_tuples hx₀ (zfNat_mem_omega (l + n))).mp htt)
            (index_mem ⟨i.val, by omega⟩))
      have hy₀t := dropFirst_mem_tuples hx₀ htt
      have hct_eq := concatTuple_takeFirst_dropFirst hx₀ htt
      have hx₀cr := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega l) hx₀t
      have hy₀cr := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega n) hy₀t
      have hmem_tot := (hAsw_iff x₀ hx₀cr y₀ hy₀cr).mp (hct_eq.symm ▸ (ZFSet.mem_inter.mp htA).1)
      have hcyx := concatTuple_mem_tuples hx₀ hy₀t hx₀t
      have htf_app : ∀ {k : ℕ} (hk : k < l), apply x₀ (zfNat k) = apply t (zfNat k) :=
        fun {k} hk ↦ by unfold x₀ takeFirst; exact tuple_apply _ ⟨k, hk⟩
      have hidx_map : ∀ {k : ℕ} (hk : k < m),
          apply (concatTuple n l y₀ x₀) (zfNat k) =
            apply t (zfNat (if k < n then l + k else k - n)) := fun {k} hk ↦ by
        by_cases hkn : k < n
        · rw [ite_eq_left hkn, apply_concatTuple_lt' hkn]
          unfold y₀ dropFirst; exact tuple_apply _ ⟨k, hkn⟩
        · rw [ite_eq_right hkn]
          have hsub : k - n < l := by omega
          rw [show k = n + (k - n) by omega, apply_concatTuple_add' hsub,
              Nat.add_sub_cancel_left, htf_app hsub]
      refine ⟨concatTuple n l y₀ x₀, hcyx, ?_, ?_, ZFSet.mem_inter.mpr ⟨hmem_tot, hcyx⟩⟩
      · intro i hi j hj hij
        obtain ⟨i', rfl⟩ := index_cases hi; obtain ⟨j', rfl⟩ := index_cases hj
        rw [hidx_map i'.isLt, hidx_map j'.isLt] at hij
        have hlt_i : (if i'.val < n then l + i'.val else i'.val - n) < l + n := by
          split_ifs <;> omega
        have hlt_j : (if j'.val < n then l + j'.val else j'.val - n) < l + n := by
          split_ifs <;> omega
        have he := zfNat_injective (htd _ (zfNat_mem_iff.mpr hlt_i) _ (zfNat_mem_iff.mpr hlt_j) hij)
        congr 1; split_ifs at he <;> omega
      · intro i hi hm
        obtain ⟨i', rfl⟩ := index_cases hi
        rw [hidx_map i'.isLt] at hm
        have hlt_i : (if i'.val < n then l + i'.val else i'.val - n) < l + n := by
          split_ifs <;> omega
        exact hta _ (zfNat_mem_iff.mpr hlt_i) hm
    have hGc : IsGeneric (roPoset (S.iters (0 + (l + n))).poset) G_ln := by
      simpa [Nat.zero_add] using hG_ln
    have hfalse := R.code_nonpos_false 0 (l + n) G₀ hG₀ C_swap _ hCsw_m
      (hasEval_trace hx₀ hXsub₀ hAsw_ev) hnp_sw G_ln hGc hproj₀
    intro hev
    apply hfalse
    have hz_ln := iterZName_mem_tuples S (l + n) hG_ln
    have hz_n := dropFirst_mem_tuples cantorRealsIn_mem hz_ln
    have hu_l : takeFirst l n (val G_ln (iterZName S (l + n))) ∈
        tuples W_ln (cantorRealsIn W_ln) (zfNat l) :=
      (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mpr (tuple_func fun i ↦
        apply_mem_codomain ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp hz_ln)
          (index_mem ⟨i.val, by omega⟩))
    have hWₙ_ln : Wₙ ⊆ W_ln := by
      have hGset_m : genericSet Rₙ G_n ∈ W_ln := by
        have hcr_ln : cantorRealsIn W_ln ∈ W_ln := cantorRealsIn_mem
        have _ : Rₙ.P ∈ W_ln := hW₀_ln (hMW₀ Rₙ.P_mem)
        have _ : f_read ∈ W_ln := hW₀_ln hf_m
        have _ : zfNat.{u} n ∈ W_ln := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
        have _ : zfNat.{u} 1 ∈ W_ln := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
        have _ : dropFirst l n (val G_ln (iterZName S (l + n))) ∈ W_ln :=
          TransitiveModel.trans (tuples_mem _ hcr_ln _ (TransitiveModel.trans omega_mem
            (zfNat_mem_omega n))) hz_n
        have hdef_ev : Definable1 W_ln fun q ↦
            IsPointwiseEvalRel W_ln (apply f_read q) (zfNat n)
              (dropFirst l n (val G_ln (iterZName S (l + n)))) (zfNat 1) := by
          obtain ⟨φ, hφ⟩ := uniform_isPointwiseEvalRel.{u}
          let z_ln_n := dropFirst l n (val G_ln (iterZName S (l + n)))
          have hn_m : zfNat.{u} n ∈ W_ln := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
          have h1_m : zfNat.{u} 1 ∈ W_ln := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
          have hz_ln_n_m : z_ln_n ∈ W_ln := TransitiveModel.trans (tuples_mem _ hcr_ln _ hn_m) hz_n
          let idx : ℕ → ℕ := fun i ↦
            match i with | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 5 | _ => 1
          have hdef_f : Definable1 W_ln fun C ↦
              IsPointwiseEvalRel W_ln C (zfNat n) z_ln_n (zfNat 1) := by
            refine ⟨φ.reindex idx, envOfList [zfNat n, z_ln_n, zfNat 1],
              envOfList_forall (empty_mem W_ln) fun w hw ↦ by
                simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
                rcases hw with rfl | rfl | rfl <;> assumption,
              fun ρ hρ ↦ ?_⟩
            rw [Forcing.realize_reindex]
            have hcomp : ∀ i, interleave ρ (envOfList [zfNat n, z_ln_n, zfNat 1]) (idx i) ∈ W_ln :=
              fun i ↦ interleave_mem hρ (envOfList_forall (empty_mem W_ln) fun w hw ↦ by
                simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
                rcases hw with rfl | rfl | rfl <;> assumption) (idx i)
            have h0_eq : interleave ρ (envOfList [zfNat n, z_ln_n, zfNat 1]) 0 = ρ 0 := rfl
            have h1_eq : interleave ρ (envOfList [zfNat n, z_ln_n, zfNat 1]) 1 = zfNat n := rfl
            have h3_eq : interleave ρ (envOfList [zfNat n, z_ln_n, zfNat 1]) 3 = z_ln_n := rfl
            have h5_eq : interleave ρ (envOfList [zfNat n, z_ln_n, zfNat 1]) 5 = zfNat 1 := rfl
            have hres := (hφ W_ln _ hcomp).symm
            change IsPointwiseEvalRel W_ln
                (interleave ρ (envOfList [zfNat n, z_ln_n, zfNat 1]) 0)
                (interleave ρ (envOfList [zfNat n, z_ln_n, zfNat 1]) 1)
                (interleave ρ (envOfList [zfNat n, z_ln_n, zfNat 1]) 3)
                (interleave ρ (envOfList [zfNat n, z_ln_n, zfNat 1]) 5) ↔
              Realize W_ln φ (interleave ρ (envOfList [zfNat n, z_ln_n, zfNat 1]) ∘ idx) at hres
            rwa [h0_eq, h1_eq, h3_eq, h5_eq] at hres
          zfdef [hdef_f, def_app, app_mem]
        have hmem_s := sep_mem_of_definable hdef_ev (hW₀_ln (hMW₀ Rₙ.P_mem))
        convert hmem_s using 1
        ext q; rw [mem_genericSet hGn.subset, ZFSet.mem_sep]
        refine ⟨fun hqG ↦ ⟨hGn.subset hqG, ?_⟩, fun ⟨hqP, hpe⟩ ↦ ?_⟩
        · obtain ⟨Bq, -, hBq⟩ := hf_ev q (hGn.subset hqG)
          obtain ⟨_, _, hBq_ln⟩ := hasEval_cantor_lift hW₀_ln
            (apply_mem hf_m (hMW₀ (TransitiveModel.trans Rₙ.P_mem (hGn.subset hqG)))) hBq
          exact (isPointwiseEvalRel_iff hz_n).mpr
            ((evalCodeOn_iff_pointwiseEvalRk hBq_ln hz_n).mp
              ((hf_read_ln q (hGn.subset hqG)).mp hqG))
        · obtain ⟨Bq, -, hBq⟩ := hf_ev q hqP
          obtain ⟨_, _, hBq_ln⟩ := hasEval_cantor_lift hW₀_ln
            (apply_mem hf_m (hMW₀ (TransitiveModel.trans Rₙ.P_mem hqP))) hBq
          exact (hf_read_ln q hqP).mpr
            ((evalCodeOn_iff_pointwiseEvalRk hBq_ln hz_n).mpr
              ((isPointwiseEvalRel_iff hz_n).mp hpe))
      exact genericExtension_subset_of_mem Rₙ hGn.subset (hMW₀.trans hW₀_ln) hGset_m
    obtain ⟨_, _, hAsw_ln⟩ := hasEval_cantor_lift hW₀_ln hCsw_m hAsw_ev
    obtain ⟨_, _, hCtot_ln⟩ := hasEval_cantor_lift hW₀_ln hCtot_m hCtot_ev
    have htot_eval : evalCodeOn W_ln m C_tot
        (concatTuple n l (dropFirst l n (val G_ln (iterZName S (l + n))))
          (takeFirst l n (val G_ln (iterZName S (l + n))))) := by
      refine (evalCodeOn_pairInterCode_sub hW₀_ln m hsp.1 hCr_m hAj_ev hCr_p).mpr ⟨?_, ?_⟩
      · rw [← hz_n_eq]
        exact (hcj_sound G_n hGn hpr_n hr₀G W_ln hWₙ_ln
          (fun q hq y hy ↦ by
            obtain ⟨Bq, -, hBq⟩ := hf_ev q hq
            obtain ⟨_, _, hBq_ln⟩ := hasEval_cantor_lift hW₀_ln
              (apply_mem hf_m (hMW₀ (TransitiveModel.trans Rₙ.P_mem hq))) hBq
            rw [evalCodeOn_padRight l hBq_ln (concatTuple_mem_cantor (hz_n_eq ▸ hz_n) hy),
                dropLast_concatTuple cantorRealsIn_mem (hz_n_eq ▸ hz_n) hy, hz_n_eq]
            exact hf_read_ln q hq)
          _ hu_l).mpr (by rwa [hσC_v])
      · obtain ⟨_, _, hBr₀_ln⟩ := hasEval_cantor_lift hW₀_ln hCr_m hBr₀
        rw [evalCodeOn_padRight l hBr₀_ln (concatTuple_mem_cantor hz_n hu_l),
            dropLast_concatTuple cantorRealsIn_mem hz_n hu_l]
        exact (hf_read_ln r₀ (hGn.subset hr₀G)).mp hr₀G
    have hsw_eval : evalCodeOn W_ln (l + n) C_swap (val G_ln (iterZName S (l + n))) := by
      have heq := concatTuple_takeFirst_dropFirst cantorRealsIn_mem hz_ln
      obtain ⟨A_sw_ln, _, hAsw_ln', hAsw_iff_ln⟩ :=
        hasEval_swapBlocksCode (hW₀_ln hCtot_m) hCtot_ln
      rw [← heq]
      exact (evalCodeOn_iff_of_hasEval hAsw_ln').mpr
        ((hAsw_iff_ln _ hu_l _ hz_n).mpr ((evalCodeOn_iff_of_hasEval hCtot_ln).mp htot_eval))
    have hd0 : dropFirst 0 (l + n) (val G_ln (iterZName S (0 + (l + n)))) =
        val G_ln (iterZName S (l + n)) := by
      have aux : ∀ {a b : ℕ} (_ : a = b),
          val G_ln (iterZName S a) = val G_ln (iterZName S b) := by rintro _ _ rfl; rfl
      have h1f := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (0 + (l + n)))).mp
        (iterZName_mem_tuples S (0 + (l + n)) hGc)
      refine (func_ext (tuple_func fun i ↦ apply_mem_codomain h1f (index_mem ⟨0 + i.val, by omega⟩))
        (by simpa only [Nat.zero_add] using h1f) fun idx hidx ↦ ?_).trans
        (aux (Nat.zero_add (l + n)))
      obtain ⟨j, rfl⟩ := index_cases hidx
      exact (tuple_apply _ j).trans (by simp only [Nat.zero_add])
    rw [hd0]
    have aux_e : ∀ {a b : ℕ} (_ : a = b)
        (h1 : IsGeneric (roPoset (S.iters a).poset) G_ln)
        (h2 : IsGeneric (roPoset (S.iters b).poset) G_ln),
        evalCodeOn (M.extend (roPoset (S.iters a).poset) h1).carrier (l + n) C_swap
          (val G_ln (iterZName S (l + n))) →
        evalCodeOn (M.extend (roPoset (S.iters b).poset) h2).carrier (l + n) C_swap
          (val G_ln (iterZName S (l + n))) := by rintro _ _ rfl _ _; exact id
    exact aux_e (Nat.zero_add (l + n)).symm hG_ln hGc hsw_eval

end TopologyByExample.Forcing.CaptureWideModels
