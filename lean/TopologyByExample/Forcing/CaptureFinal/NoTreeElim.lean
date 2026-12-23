/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeCut
import TopologyByExample.Forcing.CaptureHull.Formula
import TopologyByExample.Forcing.CaptureTargets.Targets
import TopologyByExample.Forcing.CaptureMarks.Destruction
import TopologyByExample.Forcing.CaptureTransition.Marking
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Final-cut elimination of binary Souslin trees

Provides the reusable infrastructure and main elimination theorem for the final model
`N₁[H_κ][J_κ]`:

1. `val_rank_le` and `ord_mem_ground`: forcing adds no new ordinals.
2. `powersetIn_inj_of_ext`: explicit size bound on `powersetIn` across any generic extension.
3. `phiTree` and `realize_phiTree_space_iff`: exact `ZFFormula` characterization of
   `IsBinarySouslinTreeIn` inside `space W θ`.
4. `exists_tree_name_below_cut`: bounds a putative final binary Souslin tree `T` below a
   proper cut `i_* < κ` with a `hor_{i_*}`-name `η_T`, a condition `r₀ ∈ (order_{i_*}).P`,
   and a condition `p₀ ∈ (hor_{i_*}).P`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-! ### Part 1: Forcing adds no new ordinals -/

/-- Forcing evaluation never increases rank. -/
theorem val_rank_le (G : Set ZFSet.{u}) (τ : ZFSet.{u}) :
    (val G τ).rank ≤ τ.rank := by
  rw [ZFSet.rank_le_iff]
  intro y hy
  obtain ⟨σ, p, hσp, -, rfl⟩ := mem_val.mp hy
  exact lt_of_le_of_lt (val_rank_le G σ) (rank_lt_of_pair_mem_left hσp)
termination_by τ.rank
decreasing_by exact rank_lt_of_pair_mem_left hσp

/-- Every ordinal in a generic extension already belongs to the ground model. -/
theorem ord_mem_ground (V : CTM.{u}) (P : ForcingPoset V.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {α : ZFSet.{u}}
    (hαW : α ∈ (V.extend P hG).carrier) (hαO : α.IsOrdinal) :
    α ∈ V.carrier := by
  let : TransitiveModel V.carrier := V.model
  obtain ⟨τ, hτV, -, rfl⟩ := hαW
  have hle : (val G τ).rank ≤ τ.rank := val_rank_le G τ
  have hrkV : τ.rank.toZFSet ∈ V.carrier := rank_toZFSet_mem hτV
  have hsub : val G τ ⊆ τ.rank.toZFSet := fun x hx ↦ by
    have hxo : x.IsOrdinal := hαO.mem hx
    have hxlt : x.rank < τ.rank := lt_of_lt_of_le (ZFSet.rank_lt_of_mem hx) hle
    rw [← hxo.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
    exact ⟨x.rank, hxlt, rfl⟩
  rcases (hαO.subset_iff_eq_or_mem (ZFSet.isOrdinal_toZFSet _)).mp hsub with heq | hlt
  · exact heq ▸ hrkV
  · exact memT' hrkV hlt

/-! ### Part 2: Power-set size bounds across forcing extensions -/

/-- Image of `powersetIn W Y` into `powersetIn W B` along an injection `ι : Y ↪ B`. -/
private theorem powersetIn_inj_of_inj {W : Set ZFSet.{u}} [TransitiveModel W]
    {Y B : ZFSet.{u}} (hYW : Y ∈ W) (hBW : B ∈ W) (hinj : HasInjectionIn W Y B) :
    HasInjectionIn W (powersetIn W Y) (powersetIn W B) := by
  obtain ⟨ι, hιW, hι⟩ := hinj
  let g := ZFSet.pairSep (fun S T ↦
    ∀ b ∈ B, b ∈ T ↔ ∃ y ∈ S, ZFSet.pair y b ∈ ι) (powersetIn W Y) (powersetIn W B)
  have hgW : g ∈ W := pairSep_mem (by have := hBW; have := hιW; zfdef)
    (powersetIn_mem hYW) (powersetIn_mem hBW)
  refine ⟨g, hgW, ⟨Filling.pairSep_subset, fun S hS ↦ ?_⟩,
    fun S₁ hS₁ S₂ hS₂ T _ h₁' h₂' ↦ ?_⟩
  · obtain ⟨hSW, _⟩ := (mem_powersetIn hYW).mp hS
    let T := ZFSet.sep (fun b ↦ ∃ y ∈ S, ZFSet.pair y b ∈ ι) B
    have hTW : T ∈ W := sep_mem_of_definable (by have := hSW; have := hιW; zfdef) hBW
    have hTP : T ∈ powersetIn W B := (mem_powersetIn hBW).mpr ⟨hTW, ZFSet.sep_subset⟩
    refine ⟨T, Filling.pair_mem_pairSep.mpr ⟨hS, hTP, fun _ hb ↦ by
      rw [ZFSet.mem_sep]; exact and_iff_right hb⟩, fun T' hT' ↦ ?_⟩
    obtain ⟨_, hT'B⟩ := (mem_powersetIn hBW).mp (Filling.pair_mem_pairSep.mp hT').2.1
    have hiff := (Filling.pair_mem_pairSep.mp hT').2.2
    ext b; by_cases hb : b ∈ B
    · rw [hiff b hb, ZFSet.mem_sep]; exact (and_iff_right hb).symm
    · exact ⟨fun h ↦ (hb (hT'B h)).elim, fun h ↦ (hb (ZFSet.sep_subset h)).elim⟩
  · have hiff₁ := (Filling.pair_mem_pairSep.mp h₁').2.2
    have hiff₂ := (Filling.pair_mem_pairSep.mp h₂').2.2
    have hS₁Y := ((mem_powersetIn hYW).mp hS₁).2
    have hS₂Y := ((mem_powersetIn hYW).mp hS₂).2
    ext y; constructor
    · intro hy
      obtain ⟨b, hyb, -⟩ := hι.1.2 y (hS₁Y hy)
      have hbB := (ZFSet.pair_mem_prod.mp (hι.1.1 hyb)).2
      obtain ⟨y', hy'S₂, hy'b⟩ := (hiff₂ b hbB).mp ((hiff₁ b hbB).mpr ⟨y, hy, hyb⟩)
      exact (hι.2 y (hS₁Y hy) y' (hS₂Y hy'S₂) b hbB hyb hy'b) ▸ hy'S₂
    · intro hy
      obtain ⟨b, hyb, -⟩ := hι.1.2 y (hS₂Y hy)
      have hbB := (ZFSet.pair_mem_prod.mp (hι.1.1 hyb)).2
      obtain ⟨y', hy'S₁, hy'b⟩ := (hiff₁ b hbB).mp ((hiff₂ b hbB).mpr ⟨y, hy, hyb⟩)
      exact (hι.2 y (hS₂Y hy) y' (hS₁Y hy'S₁) b hbB hyb hy'b) ▸ hy'S₁

/-- If `Y` embeds into `B` in `V[G]` and `P.P` embeds into `B` in `V`, then `powersetIn V[G] Y`
embeds into `powersetIn V (prod B B)` in `V[G]`. -/
theorem powersetIn_inj_of_ext (V : CTM.{u}) (P : ForcingPoset V.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {B Y : ZFSet.{u}} (hBV : B ∈ V.carrier)
    (hP_inj : HasInjectionIn V.carrier P.P B)
    (hYW : Y ∈ (V.extend P hG).carrier)
    (hY_inj : HasInjectionIn (V.extend P hG).carrier Y B) :
    HasInjectionIn (V.extend P hG).carrier (powersetIn (V.extend P hG).carrier Y)
      (powersetIn V.carrier (ZFSet.prod B B)) := by
  let W := (V.extend P hG).carrier
  let : TransitiveModel V.carrier := V.model
  let : TransitiveModel W := (V.extend P hG).model
  have hsub : V.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hPW : powersetIn W Y ∈ W := powersetIn_mem hYW
  have hBBV : ZFSet.prod B B ∈ V.carrier := prod_mem hBV hBV
  have hPBBV : powersetIn V.carrier (ZFSet.prod B B) ∈ V.carrier := powersetIn_mem hBBV
  have h1 := powersetIn_inj_of_inj hYW (hsub hBV) hY_inj
  let pool := powersetIn V.carrier (ZFSet.prod B P.P)
  have hpoolV : pool ∈ V.carrier := powersetIn_mem (prod_mem hBV P.P_mem)
  let gW_set := genericSet P G
  have hgW_mem : gW_set ∈ W := genericSet_mem_genericExtension P hG.toIsFilter
  let surj := ZFSet.pairSep (fun τ' T ↦
    ∀ b ∈ B, b ∈ T ↔ ∃ p ∈ gW_set, ZFSet.pair b p ∈ τ') pool (powersetIn W B)
  have hsurj : HasSurjectionIn W pool (powersetIn W B) := by
    refine ⟨surj, pairSep_mem (by have := hsub hBV; have := hgW_mem; zfdef)
        (hsub hpoolV) (powersetIn_mem (hsub hBV)),
      ⟨Filling.pairSep_subset, fun τ' hτ' ↦ ?_⟩, fun T hT ↦ ?_⟩
    · let T := ZFSet.sep (fun b ↦ ∃ p ∈ gW_set, ZFSet.pair b p ∈ τ') B
      have hτ'W : τ' ∈ W := memT' (hsub hpoolV) hτ'
      have hTW : T ∈ W := sep_mem_of_definable (by have := hgW_mem; have := hτ'W; zfdef) (hsub hBV)
      have hTP : T ∈ powersetIn W B := (mem_powersetIn (hsub hBV)).mpr ⟨hTW, ZFSet.sep_subset⟩
      refine ⟨T, Filling.pair_mem_pairSep.mpr ⟨hτ', hTP, fun _ hb ↦ by
        rw [ZFSet.mem_sep]; exact and_iff_right hb⟩, fun T' hT' ↦ ?_⟩
      obtain ⟨_, hT'B⟩ := (mem_powersetIn (hsub hBV)).mp (Filling.pair_mem_pairSep.mp hT').2.1
      have hiff := (Filling.pair_mem_pairSep.mp hT').2.2
      ext b; by_cases hb : b ∈ B
      · rw [hiff b hb, ZFSet.mem_sep]; exact (and_iff_right hb).symm
      · exact ⟨fun h ↦ (hb (hT'B h)).elim, fun h ↦ (hb (ZFSet.sep_subset h)).elim⟩
    · obtain ⟨hTW, _⟩ := (mem_powersetIn (hsub hBV)).mp hT
      obtain ⟨σ, hσV, hσN, hσVal⟩ := hTW
      have hOneV : P.one ∈ V.carrier := memT' P.P_mem P.one_mem_P
      let τ' := ZFSet.sep (fun pr ↦ ∃ b ∈ B, ∃ p ∈ P.P,
          pr = ZFSet.pair b p ∧ ForcesMem P p (check P.one b) σ) (ZFSet.prod B P.P)
      have hck : Definable2 V.carrier (fun b c ↦ c = check P.one b) := definable2_check hOneV
      have hFM := definable3_forcesMem P
      have hτ'V : τ' ∈ V.carrier := by
        have hd : Definable1 V.carrier (fun pr ↦ ∃ b ∈ B, ∃ p ∈ P.P,
            pr = ZFSet.pair b p ∧ ∃ c ∈ V.carrier, c = check P.one b ∧
              ForcesMem P p c σ) := by
          have := hBV; have := P.P_mem; have := hσV; zfdef [hck, hFM]
        exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
          exists_congr fun b ↦ and_congr_right fun hb ↦
            exists_congr fun p ↦ and_congr_right fun _ ↦
              and_congr_right fun _ ↦
                ⟨fun ⟨_, _, he, hF⟩ ↦ he ▸ hF,
                 fun hF ↦ ⟨check P.one b, check_mem hOneV (memT' hBV hb), rfl, hF⟩⟩)
          (prod_mem hBV P.P_mem)
      have hτ'P : τ' ∈ pool := (mem_powersetIn (prod_mem hBV P.P_mem)).mpr ⟨hτ'V, ZFSet.sep_subset⟩
      refine ⟨τ', hτ'P, Filling.pair_mem_pairSep.mpr ⟨hτ'P, hT, fun b hb ↦ ?_⟩⟩
      have hmem_iff := truth_lemma hG (.mem 0 1)
        (ρ := fun | 0 => check P.one b | _ => σ)
        (fun i ↦ by cases i <;> [exact check_mem hOneV (memT' hBV hb); exact hσV])
        (fun i ↦ by cases i <;> [exact isName_check P.one_mem_P _; exact hσN])
      change val G (check P.one b) ∈ val G σ ↔ _ at hmem_iff
      rw [val_check hG.one_mem, hσVal] at hmem_iff
      rw [hmem_iff]
      constructor
      · rintro ⟨p, hpG, hF⟩
        exact ⟨p, (mem_genericSet hG.subset).mpr hpG,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hG.subset hpG⟩,
            b, hb, p, hG.subset hpG, rfl, hF⟩⟩
      · rintro ⟨p, hpG, h⟩
        obtain ⟨_, _, _, _, _, he, hF⟩ := ZFSet.mem_sep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨p, (mem_genericSet hG.subset).mp hpG, hF⟩
  have h2 : HasInjectionIn W (powersetIn W B) pool :=
    hasInjectionIn_of_hasSurjectionIn (powersetIn_mem (hsub hBV)) (hsub hpoolV) hsurj
  have h3V : HasInjectionIn V.carrier pool (powersetIn V.carrier (ZFSet.prod B B)) := by
    obtain ⟨eP, hePV, heP⟩ := hP_inj
    let prodInj := ZFSet.pairSep (fun z w ↦
      ∃ a ∈ B, ∃ p ∈ P.P, ∃ b ∈ B, z = ZFSet.pair a p ∧ w = ZFSet.pair a b ∧ ZFSet.pair p b ∈ eP)
      (ZFSet.prod B P.P) (ZFSet.prod B B)
    have hprodInj : HasInjectionIn V.carrier (ZFSet.prod B P.P) (ZFSet.prod B B) := by
      refine ⟨prodInj, pairSep_mem (by have := hBV; have := P.P_mem; have := hePV; zfdef)
          (prod_mem hBV P.P_mem) hBBV,
        ⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ _ z₂ _ w _ h₁' h₂' ↦ ?_⟩
      · obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨b, hpb, hbu⟩ := heP.1.2 p hp
        have hbB := (ZFSet.pair_mem_prod.mp (heP.1.1 hpb)).2
        refine ⟨ZFSet.pair a b, Filling.pair_mem_pairSep.mpr
          ⟨hz, ZFSet.pair_mem_prod.mpr ⟨ha, hbB⟩, a, ha, p, hp, b, hbB, rfl, rfl, hpb⟩,
          fun w' hw' ↦ ?_⟩
        obtain ⟨a', _, p', _, b', _, he1, rfl, hpb'⟩ := (Filling.pair_mem_pairSep.mp hw').2.2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
        rw [hbu b' hpb']
      · obtain ⟨a₁, _, p₁, hp₁, b₁, hb₁, rfl, rfl, hpb₁⟩ := (Filling.pair_mem_pairSep.mp h₁').2.2
        obtain ⟨a₂, _, p₂, hp₂, b₂, _, rfl, hew, hpb₂⟩ := (Filling.pair_mem_pairSep.mp h₂').2.2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hew
        exact congrArg (ZFSet.pair a₁) (heP.2 p₁ hp₁ p₂ hp₂ b₁ hb₁ hpb₁ hpb₂)
    exact powersetIn_inj_of_inj (prod_mem hBV P.P_mem) hBBV hprodInj
  exact hasInjectionIn_trans hPW (powersetIn_mem (hsub hBV)) (hsub hPBBV) h1
    (hasInjectionIn_trans (powersetIn_mem (hsub hBV)) (hsub hpoolV) (hsub hPBBV) h2
      (h3V.in_larger_model hsub))

/-! ### Part 3: Exact `H(θ)` formula for `IsBinarySouslinTreeIn` -/

/-- `PureFormula` characterizing `IsBinarySouslinTreeIn` with variables
`[ω, ω₁, zfNat 2, T]` inside any `space W θ` containing `P(binPairs W)` and
`P(binPairs W × ω)`. -/
theorem pfTree : PureFormula.{u} fun U ρ ↦
    (∀ t ∈ ρ 3, ∃ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t) ∧
    (∃ t ∈ ρ 3, t = t) ∧
    (∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∃ b ∈ ρ 2, ZFSet.pair β b ∈ t) →
      ∃ s ∈ ρ 3, (∀ p ∈ s, p ∈ t ∧ ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) ∧
        (∀ p ∈ t, (∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) → p ∈ s)) ∧
    (∀ t ∈ ρ 3, ∀ b ∈ ρ 2, ∀ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t →
      ∃ s ∈ ρ 3, (∀ p ∈ t, p ∈ s) ∧ (∃ q ∈ s, q = ZFSet.pair α b) ∧
        (∀ q ∈ s, q ∈ t ∨ q = ZFSet.pair α b)) ∧
    (∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∀ p ∈ t, ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) →
      ∃ s ∈ ρ 3, ZFSet.IsFunc β (ρ 2) s ∧ t ⊆ s) ∧
    (∀ A ∈ U, A ⊆ ρ 3 → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) →
      ∃ f ∈ U, IsInjection A (ρ 0) f) := by
  have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∀ t ∈ ρ 3, ∃ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t :=
    PureDelta0.ball 3 (PureDelta0.bex 2 (PureDelta0.isFunc 0 4 1))
  have h2 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ t ∈ ρ 3, t = t :=
    PureDelta0.bex 3 (PureDelta0.eq 0 0)
  have h3 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∃ b ∈ ρ 2, ZFSet.pair β b ∈ t) →
        ∃ s ∈ ρ 3, (∀ p ∈ s, p ∈ t ∧ ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) ∧
          (∀ p ∈ t, (∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) → p ∈ s) :=
    PureDelta0.ball 3 (PureDelta0.ball 2
      ((PureDelta0.bex 4 (PureDelta0.pair_mem 1 0 2)).imp
        (PureDelta0.bex 5
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
              (PureDelta0.bex 2 (PureDelta0.bex 7 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 2 ((PureDelta0.bex 2 (PureDelta0.bex 7
              (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))
  have h4 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ t ∈ ρ 3, ∀ b ∈ ρ 2, ∀ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t →
        ∃ s ∈ ρ 3, (∀ p ∈ t, p ∈ s) ∧ (∃ q ∈ s, q = ZFSet.pair α b) ∧
          (∀ q ∈ s, q ∈ t ∨ q = ZFSet.pair α b) :=
    (PureDelta0.ball 3 (PureDelta0.ball 3 (PureDelta0.ball 3
      ((PureDelta0.isFunc 0 5 2).imp
        (PureDelta0.bex 6
          ((PureDelta0.subset 3 0).and
           ((PureDelta0.bex 0 (PureDelta0.isPair 2 3 0)).and
            (PureDelta0.ball 0 ((PureDelta0.mem 0 4).or (PureDelta0.isPair 2 3 0)))))))))).of_iff
      fun _ ↦ by
        simp only [envCons_zero, envCons_succ]; rfl
  have h5 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∀ p ∈ t, ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) →
        ∃ s ∈ ρ 3, ZFSet.IsFunc β (ρ 2) s ∧ t ⊆ s :=
    (PureDelta0.ball 3 (PureDelta0.ball 2
      ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2)))).imp
        (PureDelta0.bex 5 ((PureDelta0.isFunc 1 5 0).and (PureDelta0.subset 2 0)))))).of_iff
      fun _ ↦ by
        simp only [envCons_zero, envCons_succ]
  have hInj : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ 1) (ρ 2) (ρ 0) :=
    ((PureDelta0.isFunc 1 2 0).and
      (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 2 0 3).imp
          ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1))))))).of_iff fun _ ↦ by
      simp only [envCons_zero, envCons_succ, IsInjection]
  have h6 : PureFormula.{u} fun U ρ ↦
      ∀ A ∈ U, A ⊆ ρ 3 → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) →
        ∃ f ∈ U, IsInjection A (ρ 0) f :=
    PureFormula.all ((PureDelta0.subset 0 4).toPureFormula.imp
      ((PureDelta0.ball 0 (PureDelta0.ball 1
          ((PureDelta0.eq 1 0).not.imp (PureDelta0.subset 1 0).not))).toPureFormula.imp
        (PureFormula.ex hInj.toPureFormula)))
  exact ((h1.and (h2.and (h3.and (h4.and h5)))).toPureFormula.and h6).of_iff fun _ _ _ _ ↦ by
    simp only [and_assoc]

/-- `phiTree` exists as a `ZFFormula` satisfying `pfTree`. -/
theorem exists_phiTree : ∃ φ : ZFFormula,
    ∀ (U : Set ZFSet.{u}), IsTransitiveClass U → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ U) →
      (Realize U φ ρ ↔
        (∀ t ∈ ρ 3, ∃ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t) ∧
        (∃ t ∈ ρ 3, t = t) ∧
        (∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∃ b ∈ ρ 2, ZFSet.pair β b ∈ t) →
          ∃ s ∈ ρ 3, (∀ p ∈ s, p ∈ t ∧ ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) ∧
            (∀ p ∈ t, (∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) → p ∈ s)) ∧
        (∀ t ∈ ρ 3, ∀ b ∈ ρ 2, ∀ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t →
          ∃ s ∈ ρ 3, (∀ p ∈ t, p ∈ s) ∧ (∃ q ∈ s, q = ZFSet.pair α b) ∧
            (∀ q ∈ s, q ∈ t ∨ q = ZFSet.pair α b)) ∧
        (∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∀ p ∈ t, ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) →
          ∃ s ∈ ρ 3, ZFSet.IsFunc β (ρ 2) s ∧ t ⊆ s) ∧
        (∀ A ∈ U, A ⊆ ρ 3 → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) →
          ∃ f ∈ U, IsInjection A (ρ 0) f)) :=
  let ⟨φ, hφ⟩ := pfTree.{u}; ⟨φ, hφ⟩

/-- A `ZFFormula` expressing `IsBinarySouslinTreeIn W T` inside `space W θ` once
`powersetIn W (binPairs W)` and `powersetIn W (prod (binPairs W) ω)` lie in `space W θ`. -/
def phiTree.{v} : ZFFormula := exists_phiTree.{v}.choose

/-- Exact equivalence between `Realize (space W θ) phiTree [ω, ω₁, 2, T]` and
`IsBinarySouslinTreeIn W T` once `space W θ` contains `P(binPairs W)` and
`P(binPairs W × ω)`. -/
theorem realize_phiTree_space_iff {W : Set ZFSet.{u}} [TransitiveModel W]
    {θ T : ZFSet.{u}} (hθ : Size W θ) (h1θ : aleph1In W ∈ θ)
    (hPT : powersetIn W (binPairs W) ∈ space W θ)
    (hPf : powersetIn W (ZFSet.prod (binPairs W) ZFSet.omega) ∈ space W θ)
    (hTH : T ∈ space W θ) (hTsub : T ⊆ binPairs W) :
    Realize { z | z ∈ space W θ } phiTree.{u}
        (envOfList [ZFSet.omega.{u}, aleph1In W, zfNat.{u} 2, T]) ↔
      IsBinarySouslinTreeIn W T := by
  have h1H : aleph1In W ∈ space W θ :=
    ordinal_mem_heredCardLtIn hθ.mem hθ.regular.1 h1θ
  have hωH : ZFSet.omega.{u} ∈ space W θ := hθ.down h1H omega_mem_aleph1In
  have h2H : zfNat.{u} 2 ∈ space W θ := hθ.down hωH (zfNat_mem_omega 2)
  have h0H : (∅ : ZFSet.{u}) ∈ space W θ := hθ.down hωH ZFSet.omega_zero
  have hρH : ∀ i, envOfList [ZFSet.omega.{u}, aleph1In W, zfNat.{u} 2, T] i ∈ space W θ := by
    intro i; rcases i with _ | _ | _ | _ | _
    exacts [hωH, h1H, h2H, hTH, h0H]
  have hspec := exists_phiTree.{u}.choose_spec { z | z ∈ space W θ }
    (fun _ _ ha hb ↦ hθ.down ha hb) _ hρH
  rw [phiTree, hspec]
  simp only [envOfList, List.getD_cons_zero, List.getD_cons_succ, IsBinarySouslinTreeIn]
  have hsub_in {A : ZFSet.{u}} (hAW : A ∈ W) (hAT : A ⊆ T) : A ∈ space W θ :=
    hθ.down hPT ((mem_powersetIn binPairs_mem).mpr ⟨hAW, fun _ hx ↦ hTsub (hAT hx)⟩)
  have hinj_in {A f : ZFSet.{u}} (hAT : A ⊆ T) (hfW : f ∈ W)
      (hfi : IsInjection A ZFSet.omega.{u} f) : f ∈ space W θ :=
    hθ.down hPf ((mem_powersetIn (prod_mem binPairs_mem omega_mem)).mpr ⟨hfW, fun z hz ↦ by
      obtain ⟨a, ha, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hTsub (hAT ha), hn⟩⟩)
  have hpf_dom {t α : ZFSet.{u}} (hf : ZFSet.IsFunc α (zfNat.{u} 2) t) :
      dom t = α := dom_eq_of_isFunc hf
  have hpf_pair {t α β : ZFSet.{u}} (hf : ZFSet.IsFunc α (zfNat.{u} 2) t) (hβ : β ∈ α) :
      ∃ b ∈ zfNat.{u} 2, ZFSet.pair β b ∈ t := by
    obtain ⟨b, hb, -⟩ := hf.2 β hβ
    exact ⟨b, (ZFSet.pair_mem_prod.mp (hf.1 hb)).2, hb⟩
  have hres_eq {t β s : ZFSet.{u}}
      (h1 : ∀ p ∈ s, p ∈ t ∧ ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b)
      (h2 : ∀ p ∈ t, (∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) → p ∈ s) :
      s = ZFSet.sep (fun p ↦ ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) t :=
    ZFSet.ext fun p ↦ ⟨fun h ↦ ZFSet.mem_sep.mpr (h1 p h),
      fun h ↦ h2 p (ZFSet.mem_sep.mp h).1 (ZFSet.mem_sep.mp h).2⟩
  have hins_eq {t α b s : ZFSet.{u}}
      (h1 : ∀ p ∈ t, p ∈ s) (h2 : ∃ q ∈ s, q = ZFSet.pair α b)
      (h3 : ∀ q ∈ s, q ∈ t ∨ q = ZFSet.pair α b) :
      s = insert (ZFSet.pair α b) t :=
    ZFSet.ext fun q ↦ by
      rw [ZFSet.mem_insert_iff]
      exact ⟨fun h ↦ (h3 q h).symm,
        fun h ↦ h.elim (fun he ↦ let ⟨r, hr, hre⟩ := h2; he ▸ hre ▸ hr) (h1 q)⟩
  constructor
  · rintro ⟨c1, c2, c3, c4, c5, c6⟩
    refine ⟨c1, ?_, ?_, ?_, ?_, ?_⟩
    · rintro rfl; obtain ⟨t, ht, -⟩ := c2; exact ZFSet.notMem_empty t ht
    · intro t ht β hβ
      obtain ⟨α, hα1, hf⟩ := c1 t ht
      have hβα : β ∈ α := hpf_dom hf ▸ hβ
      obtain ⟨s, hs, h1, h2⟩ := c3 t ht β (isOrdinal_aleph1In.mem_trans hβα hα1) (hpf_pair hf hβα)
      exact hres_eq h1 h2 ▸ hs
    · intro t ht b hb
      obtain ⟨α, hα1, hf⟩ := c1 t ht
      obtain ⟨s, hs, h1, h2, h3⟩ := c4 t ht b hb α hα1 hf
      exact hpf_dom hf ▸ hins_eq h1 h2 h3 ▸ hs
    · intro t ht β hβ hsub
      obtain ⟨α, hα1, hf⟩ := c1 t ht
      have ht_sub : ∀ p ∈ t, ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b := fun p hp ↦ by
        obtain ⟨γ, hγ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
        exact ⟨γ, hsub (hpf_dom hf ▸ hγ), b, hb, rfl⟩
      obtain ⟨s, hs, hsf, hts⟩ := c5 t ht β hβ ht_sub
      exact ⟨s, hs, hpf_dom hsf, hts⟩
    · intro A hAW hAT hanti
      obtain ⟨f, hfH, hfi⟩ := c6 A (hsub_in hAW hAT) hAT hanti
      exact ⟨f, hθ.sub hfH, hfi⟩
  · rintro ⟨c1, c2, c3, c4, c5, c6⟩
    refine ⟨c1, ?_, ?_, ?_, ?_, ?_⟩
    · obtain ⟨t, ht⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left c2; exact ⟨t, ht, trivial⟩
    · intro t ht β _ ⟨b, _, hβb⟩
      exact ⟨_, c3 t ht β (mem_dom.mpr ⟨b, hβb⟩),
        fun _ h ↦ ZFSet.mem_sep.mp h, fun _ hp he ↦ ZFSet.mem_sep.mpr ⟨hp, he⟩⟩
    · intro t ht b hb α _ hf
      exact ⟨_, hpf_dom hf ▸ c4 t ht b hb,
        fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
        ⟨ZFSet.pair α b, ZFSet.mem_insert _ _, rfl⟩,
        fun _ h ↦ (ZFSet.mem_insert_iff.mp h).symm⟩
    · intro t ht β hβ hsub_p
      obtain ⟨α, _, hf⟩ := c1 t ht
      have hdom_sub : dom t ⊆ β := fun γ hγ ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp hγ
        obtain ⟨γ', hγ', b', _, he⟩ := hsub_p (ZFSet.pair γ b) hb
        exact (ZFSet.pair_inj.mp he).1 ▸ hγ'
      obtain ⟨s, hs, hds, hts⟩ := c5 t ht β hβ hdom_sub
      obtain ⟨α', _, hfs⟩ := c1 s hs
      have hα'β : α' = β := (hpf_dom hfs).symm.trans hds
      exact ⟨s, hs, hα'β ▸ hfs, hts⟩
    · intro A hAH hAT hanti
      obtain ⟨f, hfW, hfi⟩ := c6 A (hθ.sub hAH) hAT hanti
      exact ⟨f, hinj_in hAT hfW hfi, hfi⟩

/-! ### Part 4: Bounding a putative final binary Souslin tree below a proper cut -/

/-- Every element of `val G τ` has a `P`-name inside `tc τ`. -/
theorem exists_name_in_tc_of_mem_val {P : ZFSet.{u}} {G : Set ZFSet.{u}}
    {τ x : ZFSet.{u}} (hτN : IsName P τ) (hx : x ∈ val G τ) :
    ∃ σ ∈ tc τ, IsName P σ ∧ val G σ = x := by
  obtain ⟨σ, p, hσp, -, rfl⟩ := mem_val.mp hx
  obtain ⟨_, _, he, -, hσN⟩ := isName_iff.mp hτN _ hσp
  have hσ_tc : σ ∈ tc τ := mem_tc_iff.mpr (.inr ⟨ZFSet.pair σ p, hσp,
    mem_tc_iff.mpr (.inr ⟨{σ}, ZFSet.mem_pair.mpr (.inl rfl),
      mem_tc_iff.mpr (.inl (ZFSet.mem_singleton.mpr rfl))⟩)⟩)
  exact ⟨σ, hσ_tc, (ZFSet.pair_inj.mp he).1 ▸ hσN, rfl⟩

/-- Transitivity of `tc`. -/
theorem tc_mem_trans {x y z : ZFSet.{u}} (hy : y ∈ tc x) (hz : z ∈ tc y) : z ∈ tc x := by
  induction x using ZFSet.inductionOn generalizing y z with
  | h x ih =>
    rcases mem_tc_iff.mp hy with hyx | ⟨w, hwx, hyw⟩
    · exact mem_tc_iff.mpr (.inr ⟨y, hyx, hz⟩)
    · exact mem_tc_iff.mpr (.inr ⟨w, hwx, ih w hwx hyw hz⟩)

/-- Every condition in `P.P` has a name inside `tc τ` whenever `val G τ = record P`. -/
theorem exists_cond_name_in_tc_of_record {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ZFSet.{u}} {G : Set ZFSet.{u}} {P : ForcingPoset V} {τ r : ZFSet.{u}}
    (hτN : IsName Q τ) (hval : val G τ = record P) (hr : r ∈ P.P) :
    ∃ ν ∈ tc τ, IsName Q ν ∧ val G ν = r := by
  have h1 : ({P.P} : ZFSet.{u}) ∈ record P := ZFSet.mem_pair.mpr (.inl rfl)
  obtain ⟨σ₁, hσ₁tc, hσ₁N, hσ₁v⟩ := exists_name_in_tc_of_mem_val hτN (hval.symm ▸ h1)
  obtain ⟨σ₂, hσ₂tc, hσ₂N, hσ₂v⟩ :=
    exists_name_in_tc_of_mem_val hσ₁N (hσ₁v.symm ▸ ZFSet.mem_singleton.mpr rfl)
  obtain ⟨ν, hνtc, hνN, hνv⟩ := exists_name_in_tc_of_mem_val hσ₂N (hσ₂v.symm ▸ hr)
  exact ⟨ν, tc_mem_trans hσ₁tc (tc_mem_trans hσ₂tc hνtc), hνN, hνv⟩

/-- Every subset of `(d.horPoset hκδ).P` of size `≤ ℵ₁` is contained in `(d.horPoset hj).P`
for some proper cut `j ∈ d.κ`. -/
theorem exists_hor_cut_of_small_subset {N : CTM.{u}} (d : CaptureHorizontal.ChainData N)
    (hκ : d.κ = aleph2In N.carrier) {U : ZFSet.{u}}
    (hUN : U ∈ N.carrier)
    (hUsub : U ⊆ (d.horPoset (ZFSet.mem_insert d.κ d.κ)).P)
    (hUsz : HasInjectionIn N.carrier U (aleph1In N.carrier)) :
    ∃ j, ∃ hj : j ∈ d.κ,
      U ⊆ (d.horPoset (d.δ_ord.mem_trans hj (ZFSet.mem_insert d.κ d.κ))).P := by
  have hEmem : d.E_table ∈ N.carrier := d.toLayout.horizontal
  have hdef : Definable2 N.carrier fun p j ↦
      j ∈ d.κ ∧ ∃ r ∈ N.carrier, ZFSet.pair j r ∈ d.E_table ∧
        ∃ P' q', r = ZFSet.pair P' q' ∧ p ∈ P' := by
    have := d.κ_mem; have := hEmem
    have hd : Definable2 N.carrier fun p j ↦
        j ∈ d.κ ∧ ∃ r ∈ N.carrier, ZFSet.pair j r ∈ d.E_table ∧
          ∃ P' ∈ N.carrier, ∃ q' ∈ N.carrier, r = ZFSet.pair P' q' ∧ p ∈ P' := by zfdef
    refine hd.of_iff fun _ _ ↦ and_congr_right fun _ ↦ exists_congr fun r ↦
      and_congr_right fun hr ↦ and_congr_right fun _ ↦
        ⟨fun ⟨P', _, q', _, h1, h2⟩ ↦ ⟨P', q', h1, h2⟩,
         fun ⟨P', q', h1, h2⟩ ↦
           ⟨P', memT' (memT' (h1 ▸ hr) (ZFSet.mem_pair.mpr (.inl rfl)))
              (ZFSet.mem_singleton.mpr rfl),
            q', memT' (memT' (h1 ▸ hr) (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_pair.mpr (.inr rfl)), h1, h2⟩⟩
  have hE_iff {j r : ZFSet.{u}} : ZFSet.pair j r ∈ d.E_table ↔
      ∃ hjδ : j ∈ d.δ, r = record (d.horPoset hjδ) := by
    change ZFSet.pair j r ∈ ZFSet.pairSep _ d.δ _ ↔ _
    rw [Filling.pair_mem_pairSep]
    exact ⟨fun h ↦ h.2.2, fun ⟨hjδ, hr⟩ ↦ ⟨hjδ, ZFSet.mem_range.mpr ⟨⟨j, hjδ⟩, hr.symm⟩, hjδ, hr⟩⟩
  have hcov : ∀ p ∈ U, ∃ j ∈ N.carrier, j ∈ d.κ ∧ ∃ r ∈ N.carrier,
      ZFSet.pair j r ∈ d.E_table ∧ ∃ P' q', r = ZFSet.pair P' q' ∧ p ∈ P' := fun p hp ↦ by
    obtain ⟨j, hj, hpj⟩ := exists_hor_cut_below d hκ (hUsub hp)
    have hjδ := d.δ_ord.mem_trans hj (ZFSet.mem_insert d.κ d.κ)
    exact ⟨j, memT' d.κ_mem hj, hj, record (d.horPoset hjδ),
      pair_mem (d.horPoset hjδ).P_mem (pair_mem (d.horPoset hjδ).le_mem
        (memT' (d.horPoset hjδ).P_mem (d.horPoset hjδ).one_mem_P)),
      hE_iff.mpr ⟨hjδ, rfl⟩, _, _, rfl, hpj⟩
  obtain ⟨B, hBM, hBcov⟩ := collection_of_definable hdef hUN hcov
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hUN hBM hdef hBcov
  have hran_sub : ran f ⊆ aleph2In N.carrier := fun j hj ↦ by
    obtain ⟨p, hp⟩ := mem_ran.mp hj
    have hpd := (ZFSet.pair_mem_prod.mp (hff.1 hp)).1
    exact hκ ▸ (apply_eq_of_mem (isFunction_of_isFunc hff) hp ▸ (hfr p hpd).1)
  have hran_sz : HasInjectionIn N.carrier (ran f) (aleph1In N.carrier) :=
    hasInjectionIn_trans (ran_mem hfm) hUN aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hfm) hUN
        ⟨f, hfm, ⟨fun z hz ↦ by
            obtain ⟨p, hp, j, _, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩, hff.2⟩,
          fun j hj ↦ let ⟨p, hp⟩ := mem_ran.mp hj
            ⟨p, (ZFSet.pair_mem_prod.mp (hff.1 hp)).1, hp⟩⟩)
      hUsz
  obtain ⟨β, hβκ, hβsub⟩ := bounded_below_aleph2_mem (ran_mem hfm) hran_sub hran_sz
  have hβd : β ∈ d.κ := hκ ▸ hβκ
  refine ⟨β, hβd, fun p hp ↦ ?_⟩
  obtain ⟨hjk, r, -, hEr, P', q', rfl, hpP'⟩ := hfr p hp
  obtain ⟨hjδ, heq⟩ := hE_iff.mp hEr
  have hjβ : apply f p ∈ β := hβsub (mem_ran.mpr ⟨p, pair_apply_mem (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ hp)⟩)
  have hpj : p ∈ (d.horPoset hjδ).P := (ZFSet.pair_inj.mp heq).1 ▸ hpP'
  exact (d.hor_cut hjδ (d.δ_ord.mem_trans hβd (ZFSet.mem_insert d.κ d.κ))
    ((d.δ_ord.mem (d.δ_ord.mem_trans hβd (ZFSet.mem_insert d.κ d.κ))).subset_of_mem hjβ)).sub hpj

/-- Every subset of `(L.order hH).P` (at the final cut `κ`) of size `≤ ℵ₁` is contained in
`(L.order hH_j).P` for some proper cut `j ∈ κ`. -/
theorem exists_ord_cut_of_small_subset {N : CTM.{u}} {L : Layout N}
    (hκ : aleph2In N.carrier ∈ L.δ) (hκlim : Limit (aleph2In N.carrier))
    {H : Set ZFSet.{u}} (hH : IsGeneric (L.hor hκ) H)
    (h1 : aleph1In (L.world hH).carrier = aleph1In N.carrier)
    (h2 : aleph2In (L.world hH).carrier = aleph2In N.carrier)
    {U : ZFSet.{u}} (hUW : U ∈ (L.world hH).carrier)
    (hUsub : U ⊆ (L.order hH).P)
    (hUsz : HasInjectionIn (L.world hH).carrier U (aleph1In (L.world hH).carrier)) :
    ∃ j, ∃ hj : j ∈ aleph2In N.carrier,
      U ⊆ (L.order ((L.cut (L.ord.mem_trans hj hκ) hκ
        ((L.ord.mem hκ).subset_of_mem hj)).generic hH)).P := by
  let W := (L.world hH).carrier
  let : TransitiveModel W := (L.world hH).model
  let Tprev := val H (L.previousNames (aleph2In N.carrier))
  have hTprevW : Tprev ∈ W := ⟨L.previousNames (aleph2In N.carrier),
    CaptureStages.pack_mem (memT' L.mem hκ)
      (table_mem L.recipe L.horizontal L.patterns (memT' L.mem hκ)),
    (L.previous_name hκ).isName, rfl⟩
  have hκW : aleph2In N.carrier ∈ W := h2 ▸ aleph2In_mem
  have hprev_iff {j r : ZFSet.{u}} : ZFSet.pair j r ∈ Tprev ↔
      ∃ hj : j ∈ aleph2In N.carrier,
        r = record (L.old hH (L.ord.mem_trans hj hκ) ((L.ord.mem hκ).subset_of_mem hj)) := by
    rw [mem_values (L.empty hH)]
    constructor
    · rintro ⟨k, hk, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨hk, ?_⟩
      rw [table_apply L.recipe L.horizontal L.patterns hk]
      exact (L.old_live hH _ _).code
    · rintro ⟨hj, hr⟩
      refine ⟨j, hj, ?_⟩
      rw [hr, table_apply L.recipe L.horizontal L.patterns hj]
      exact congrArg (ZFSet.pair j) (L.old_live hH _ _).code.symm
  have hdef : Definable2 W fun p j ↦
      j ∈ aleph2In N.carrier ∧ ∃ r ∈ W, ZFSet.pair j r ∈ Tprev ∧
        ∃ P' q', r = ZFSet.pair P' q' ∧ p ∈ P' := by
    have hd : Definable2 W fun p j ↦
        j ∈ aleph2In N.carrier ∧ ∃ r ∈ W, ZFSet.pair j r ∈ Tprev ∧
          ∃ P' ∈ W, ∃ q' ∈ W, r = ZFSet.pair P' q' ∧ p ∈ P' := by zfdef
    refine hd.of_iff fun _ _ ↦ and_congr_right fun _ ↦ exists_congr fun r ↦
      and_congr_right fun hr ↦ and_congr_right fun _ ↦
        ⟨fun ⟨P', _, q', _, h1', h2'⟩ ↦ ⟨P', q', h1', h2'⟩,
         fun ⟨P', q', h1', h2'⟩ ↦
           ⟨P', memT' (memT' (h1' ▸ hr) (ZFSet.mem_pair.mpr (.inl rfl)))
              (ZFSet.mem_singleton.mpr rfl),
            q', memT' (memT' (h1' ▸ hr) (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_pair.mpr (.inr rfl)), h1', h2'⟩⟩
  have hcov : ∀ p ∈ U, ∃ j ∈ W, j ∈ aleph2In N.carrier ∧ ∃ r ∈ W,
      ZFSet.pair j r ∈ Tprev ∧ ∃ P' q', r = ZFSet.pair P' q' ∧ p ∈ P' := fun p hp ↦ by
    obtain ⟨j, hj, hpj⟩ := exists_ord_cut_below hκ hκlim hH h1 h2 (hUsub hp)
    let Q := L.old hH (L.ord.mem_trans hj hκ) ((L.ord.mem hκ).subset_of_mem hj)
    exact ⟨j, memT' hκW hj, hj, record Q,
      pair_mem Q.P_mem (pair_mem Q.le_mem (memT' Q.P_mem Q.one_mem_P)),
      hprev_iff.mpr ⟨hj, rfl⟩, _, _, rfl, hpj⟩
  obtain ⟨B, hBM, hBcov⟩ := collection_of_definable hdef hUW hcov
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hUW hBM hdef hBcov
  have hran_sub : ran f ⊆ aleph2In W := fun j hj ↦ by
    obtain ⟨p, hp⟩ := mem_ran.mp hj
    have hpd := (ZFSet.pair_mem_prod.mp (hff.1 hp)).1
    exact h2.symm ▸ (apply_eq_of_mem (isFunction_of_isFunc hff) hp ▸ (hfr p hpd).1)
  have hran_sz : HasInjectionIn W (ran f) (aleph1In W) :=
    hasInjectionIn_trans (ran_mem hfm) hUW aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hfm) hUW
        ⟨f, hfm, ⟨fun z hz ↦ by
            obtain ⟨p, hp, j, _, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩, hff.2⟩,
          fun j hj ↦ let ⟨p, hp⟩ := mem_ran.mp hj
            ⟨p, (ZFSet.pair_mem_prod.mp (hff.1 hp)).1, hp⟩⟩)
      hUsz
  obtain ⟨β, hβW, hβsub⟩ := bounded_below_aleph2_mem (ran_mem hfm) hran_sub hran_sz
  have hβκ : β ∈ aleph2In N.carrier := h2 ▸ hβW
  refine ⟨β, hβκ, fun p hp ↦ ?_⟩
  obtain ⟨hjk, r, -, hTr, P', q', rfl, hpP'⟩ := hfr p hp
  obtain ⟨hj, heq⟩ := hprev_iff.mp hTr
  have hjβ : apply f p ∈ β := hβsub (mem_ran.mpr ⟨p, pair_apply_mem (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ hp)⟩)
  have hpj : p ∈ (L.old hH (L.ord.mem_trans hj hκ)
      ((L.ord.mem hκ).subset_of_mem hj)).P := (ZFSet.pair_inj.mp heq).1 ▸ hpP'
  let s := L.earlier hH fun _ _ ↦ L.valid _
  have h1s : s.order hj = L.old hH (L.ord.mem_trans hj hκ) ((L.ord.mem hκ).subset_of_mem hj) :=
    record_inj (((s.code hj).symm.trans (L.previous_value (L.empty hH) hj)).trans
      (L.old_live hH _ _).code)
  have h2s : s.order hβκ = L.old hH (L.ord.mem_trans hβκ hκ) ((L.ord.mem hκ).subset_of_mem hβκ) :=
    record_inj (((s.code hβκ).symm.trans (L.previous_value (L.empty hH) hβκ)).trans
      (L.old_live hH _ _).code)
  have hpβ : p ∈ (L.old hH (L.ord.mem_trans hβκ hκ) ((L.ord.mem hκ).subset_of_mem hβκ)).P :=
    h2s ▸ (s.chain hj hβκ ((L.ord.mem (L.ord.mem_trans hβκ hκ)).subset_of_mem hjβ)
      (s.order hj) (s.order hβκ) (s.code hj) (s.code hβκ)).sub (h1s.symm ▸ hpj)
  rw [L.old_eq hH (L.ord.mem_trans hβκ hκ) ((L.ord.mem hκ).subset_of_mem hβκ)] at hpβ
  exact hpβ

end TopologyByExample.Forcing.CaptureFinal
