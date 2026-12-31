/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.Forcing.TightnessModels.UniformisingTower
import TopologyByExample.Forcing.Ambient.Ordinals
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Uniformising towers in a transitive model

We state the existence of an increasing `ω₁`-tower whose differences along clubs can be uniformised
in a transitive model of ZFC. We express it by a closed sentence of set theory, and we show that in
the universe of all sets it has its usual meaning.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set `W` agrees with the row `γ` of `h` at almost all points of `A δ \ A γ`, for all
consecutive points `γ < δ` of `C`. -/
@[expose] def UniformisesTowerIn (A C h W : ZFSet.{u}) : Prop :=
  ∀ γ ∈ C, ∀ δ ∈ C, γ ∈ δ → (∀ ξ ∈ C, γ ∈ ξ → ξ ∉ δ) →
    ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n → n ∈ apply A δ → n ∉ apply A γ →
      (n ∈ W ↔ ZFSet.pair γ n ∈ h)

/-- In the model `M` there is an increasing tower of length `ω₁` such that, for each club which does
not contain consecutive ordinals, all families of sets on the differences of the tower along the
club can be uniformised. -/
@[expose] def ExistsUniformisingTowerIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A ∈ M, IsIncOmega1TowerIn M A ∧ ∀ C ∈ M, IsClubIn M C →
    (∀ γ ∈ C, ∀ δ ∈ C, γ ∈ δ → ∃ ξ ∈ δ, γ ∈ ξ) → ∀ h ∈ M, ∃ W ∈ M, UniformisesTowerIn A C h W

section Syntax

open PureDelta0

private def UnifAt (T : Set ZFSet.{u}) (w A C h W : ZFSet.{u}) : Prop :=
  ∀ γ ∈ C, ∀ δ ∈ C, γ ∈ δ → (∀ ξ ∈ C, γ ∈ ξ → ξ ∉ δ) →
    ∀ a ∈ T, ZFSet.pair γ a ∈ A → ∀ b ∈ T, ZFSet.pair δ b ∈ A →
      ∃ m ∈ w, ∀ n ∈ w, m ⊆ n → n ∈ b → n ∉ a → (n ∈ W ↔ ZFSet.pair γ n ∈ h)

private theorem unifAt_def (w A C h W : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    UnifAt T (ρ w) (ρ A) (ρ C) (ρ h) (ρ W)) :=
  .ball C (.ball (C + 1) ((mem 1 0).toPureFormula.imp
    ((ball (C + 2) ((mem 2 0).imp (mem 0 1).not)).toPureFormula.imp
      (.all ((pair_mem 2 0 (A + 3)).toPureFormula.imp (.all ((pair_mem 2 0 (A + 4)).imp
        (bex (w + 4) (ball (w + 5) ((subset 1 0).imp ((mem 0 2).imp ((mem 0 3).not.imp
          ((mem 0 (W + 6)).iff (pair_mem 5 0 (h + 6))))))))).toPureFormula))))))

private def Statement (T : Set ZFSet.{u}) (_ w1 pw w : ZFSet.{u}) : Prop :=
  ∃ A ∈ T, Realize T (ZFFormula.isIncOmega1TowerF 3 2 1 0)
      (fun | 0 => A | 1 => w1 | 2 => pw | _ => w) ∧
    ∀ C ∈ T, ClubAt w1 C → (∀ γ ∈ C, ∀ δ ∈ C, γ ∈ δ → ∃ ξ ∈ δ, γ ∈ ξ) →
      ∀ h ∈ T, ∃ W ∈ T, UnifAt T w A C h W

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Statement T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have hT : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      Realize T (ZFFormula.isIncOmega1TowerF 3 2 1 0) ρ) := ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
  exact .ex ((hT.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4)).of_iff
      (fun T _ ρ _ ↦ by
        rw [show ρ ∘ (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4 : ℕ → ℕ) =
          (fun | 0 => ρ 0 | 1 => ρ 2 | 2 => ρ 3 | _ => ρ 4) from
            funext fun i ↦ by rcases i with _ | _ | _ | _ <;> rfl]) |>.and
    (.all ((clubAt 3 0).toPureFormula.imp
      ((ball 0 (ball 1 ((mem 1 0).imp (bex 0 (mem 2 0))))).toPureFormula.imp
        (.all (.ex (unifAt_def 7 3 2 1 0)))))))

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem unifAt_iff {A C h W : ZFSet.{u}} (ht : IsIncOmega1TowerIn M A)
    (hC : IsClubIn M C) : UnifAt M ZFSet.omega A C h W ↔ UniformisesTowerIn A C h W := by
  have hf := isFunction_of_isFunc ht.1
  have hp {α} (hα : α ∈ C) : ZFSet.pair α (apply A α) ∈ A :=
    pair_apply_mem hf ((dom_eq_of_isFunc ht.1).symm ▸ hC.1 hα)
  have hm {α} (hα : α ∈ C) : apply A α ∈ M :=
    trans (powersetIn_mem omega_mem) (apply_mem_codomain ht.1 (hC.1 hα))
  constructor
  · exact fun H γ hγ δ hδ h₁ h₂ ↦ H γ hγ δ hδ h₁ h₂ _ (hm hγ) (hp hγ) _ (hm hδ) (hp hδ)
  · intro H γ hγ δ hδ h₁ h₂ a _ ha b _ hb
    rw [← apply_eq_of_mem hf ha, ← apply_eq_of_mem hf hb]
    exact H γ hγ δ hδ h₁ h₂

private theorem statement_iff : Statement M (aleph2In M) (aleph1In M) (powersetIn M ZFSet.omega)
    ZFSet.omega ↔ ExistsUniformisingTowerIn M := by
  have hT {A : ZFSet.{u}} (hA : A ∈ M) : Realize M (ZFFormula.isIncOmega1TowerF 3 2 1 0)
      (fun | 0 => A | 1 => aleph1In M | 2 => powersetIn M ZFSet.omega | _ => ZFSet.omega) ↔
        IsIncOmega1TowerIn M A :=
    realize_isIncOmega1TowerF (w := 3) (pw := 2) (w1 := 1) (A := 0) rfl rfl rfl hA
  constructor
  · rintro ⟨A, hA, ht, H⟩
    have ht := (hT hA).mp ht
    refine ⟨A, hA, ht, fun C hC hc hn h hh ↦ ?_⟩
    obtain ⟨W, hW, hu⟩ := H C hC hc hn h hh
    exact ⟨W, hW, (unifAt_iff ht hc).mp hu⟩
  · rintro ⟨A, hA, ht, H⟩
    refine ⟨A, hA, (hT hA).mpr ht, fun C hC hc hn h hh ↦ ?_⟩
    obtain ⟨W, hW, hu⟩ := H C hC hc hn h hh
    exact ⟨W, hW, (unifAt_iff ht hc).mpr hu⟩

/-- A closed sentence expressing in every transitive model that there is an increasing `ω₁`-tower
whose differences along clubs can be uniformised. -/
theorem ExistsUniformisingTowerIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ ExistsUniformisingTowerIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 statement_def
  exact ⟨φ, h, fun M _ ↦ (hφ M).trans statement_iff⟩

end Syntax

section Universe

open Set OrdinalCombinatorics

private abbrev V := (Set.univ : Set ZFSet.{0})

private abbrev W₁ := TopologyByExample.OmegaOne

private theorem exists_tower {A : ZFSet.{0}} (h : IsIncOmega1TowerIn V A) :
    ∃ A', codeOmegaOneTower A' = A := by
  refine ⟨fun a ↦ decodeSetNat (apply A (spaceOmegaOneIso a : ZFSet.{0})), ?_⟩
  have hval (α : ZFSet.{0}) (hα : α ∈ aleph1In V) : codeSetNat (decodeSetNat (apply A
      (spaceOmegaOneIso (spaceOmegaOneIso.symm ⟨α, hα⟩) : ZFSet.{0}))) = apply A α := by
    rw [OrderIso.apply_symm_apply, codeSetNat_decodeSetNat (h.2.1 α hα).1]
  refine Eq.trans ?_ (funGraph_apply_eq h.1)
  exact congrArg (funGraph _) (funext fun x ↦ hval x.val x.property)

private theorem exists_club {C : ZFSet.{0}} (h : C ⊆ aleph1In V) : ∃ C', codeSpaceClub C' = C := by
  refine ⟨{a | (spaceOmegaOneIso a : ZFSet.{0}) ∈ C}, ?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq (codeSpaceClub_subset_aleph1In _ hx)
    exact spaceOmegaOneIso_mem_codeSpaceClub_iff.mp hx
  · intro hx
    obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq (h hx)
    exact spaceOmegaOneIso_mem_codeSpaceClub_iff.mpr hx

private theorem club_iff {C : Set W₁} {P : ZFSet.{0} → Prop} :
    (∀ ξ ∈ codeSpaceClub C, P ξ) ↔ ∀ ξ ∈ C, P (spaceOmegaOneIso ξ : ZFSet.{0}) := by
  refine ⟨fun h ξ hξ ↦ h _ (spaceOmegaOneIso_mem_codeSpaceClub_iff.mpr hξ), fun h ξ hξ ↦ ?_⟩
  obtain ⟨ξ, rfl⟩ := exists_spaceOmegaOneIso_eq (codeSpaceClub_subset_aleph1In _ hξ)
  exact h ξ (spaceOmegaOneIso_mem_codeSpaceClub_iff.mp hξ)

private theorem uniformises_iff {A : W₁ → Set ℕ} {C : Set W₁} {h : ZFSet.{0}} {W : ZFSet.{0}} :
    UniformisesTowerIn (codeOmegaOneTower A) (codeSpaceClub C) h W ↔
      UniformisesTower A C (fun γ ↦ {n | ZFSet.pair (spaceOmegaOneIso γ : ZFSet.{0}) (zfNat n) ∈ h})
        {n | zfNat n ∈ W} := by
  unfold UniformisesTowerIn UniformisesTower
  rw [club_iff]
  refine forall₂_congr fun γ hγ ↦ ?_
  rw [club_iff]
  refine forall₂_congr fun δ hδ ↦ ?_
  rw [club_iff, spaceOmegaOneIso_mem_iff]
  simp only [spaceOmegaOneIso_mem_iff, apply_codeOmegaOneTower]
  refine imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ ?_
  rw [Filter.eventually_atTop]
  constructor
  · rintro ⟨m, hm, H⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨m, fun n hn h₁ h₂ ↦ H _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn) ?_ ?_⟩
    · exact zfNat_mem_codeSetNat_iff.mpr h₁
    · exact fun h ↦ h₂ (zfNat_mem_codeSetNat_iff.mp h)
  · rintro ⟨m, H⟩
    refine ⟨_, zfNat_mem_omega m, fun n hn hmn h₁ h₂ ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact H n (zfNat_subset_iff.mp hmn) (zfNat_mem_codeSetNat_iff.mp h₁)
      fun h ↦ h₂ (zfNat_mem_codeSetNat_iff.mpr h)

private theorem spread_iff {C : Set W₁} : (∀ γ ∈ codeSpaceClub C, ∀ δ ∈ codeSpaceClub C, γ ∈ δ →
    ∃ ξ ∈ δ, γ ∈ ξ) ↔ ∀ γ ∈ C, ∀ δ ∈ C, γ < δ → ∃ ξ, γ < ξ ∧ ξ < δ := by
  rw [club_iff]
  refine forall₂_congr fun γ hγ ↦ ?_
  rw [club_iff]
  refine forall₂_congr fun δ hδ ↦ ?_
  rw [spaceOmegaOneIso_mem_iff]
  refine imp_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨ξ, h₁, h₂⟩
    obtain ⟨ξ, rfl⟩ := exists_spaceOmegaOneIso_eq
      (isOrdinal_aleph1In.isTransitive _ (spaceOmegaOneIso δ).property h₁)
    exact ⟨ξ, spaceOmegaOneIso_mem_iff.mp h₂, spaceOmegaOneIso_mem_iff.mp h₁⟩
  · exact fun ⟨ξ, h₁, h₂⟩ ↦
      ⟨_, spaceOmegaOneIso_mem_iff.mpr h₂, spaceOmegaOneIso_mem_iff.mpr h₁⟩

/-- In the universe of all sets the internal principle has its usual meaning. -/
theorem existsUniformisingTowerIn_univ_iff :
    ExistsUniformisingTowerIn (Set.univ : Set ZFSet.{0}) ↔ ExistsUniformisingTower := by
  constructor
  · rintro ⟨A, _, hA, H⟩
    obtain ⟨A, rfl⟩ := exists_tower hA
    refine ⟨A, isIncOmega1TowerIn_codeOmegaOneTower_iff.mp hA, fun C hC hn h ↦ ?_⟩
    let h' : ZFSet.{0} := ZFSet.pairSep (fun γ n ↦ ∃ (ξ : W₁) (k : ℕ),
      γ = (spaceOmegaOneIso ξ : ZFSet.{0}) ∧ n = zfNat k ∧ k ∈ h ξ) (aleph1In V) ZFSet.omega
    have hh (γ : W₁) (n : ℕ) :
        ZFSet.pair (spaceOmegaOneIso γ : ZFSet.{0}) (zfNat n) ∈ h' ↔ n ∈ h γ := by
      constructor
      · intro h
        obtain ⟨_, -, _, -, he, ξ, k, rfl, rfl, h⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
        exact spaceOmegaOneIso.injective (Subtype.ext h₁) ▸ zfNat_injective h₂ ▸ h
      · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, (spaceOmegaOneIso γ).property, _,
          zfNat_mem_omega n, rfl, γ, n, rfl, rfl, h⟩
    obtain ⟨W, -, hW⟩ := H _ (mem_univ _) (isClubIn_univ_codeSpaceClub_iff.mpr hC)
      (spread_iff.mpr hn) h' (mem_univ _)
    have hW := uniformises_iff.mp hW
    simp only [hh, ofPred_mem_eq] at hW
    exact ⟨_, hW⟩
  · rintro ⟨A, hA, H⟩
    refine ⟨_, mem_univ _, isIncOmega1TowerIn_codeOmegaOneTower_iff.mpr hA, fun C _ hC hn h _ ↦ ?_⟩
    obtain ⟨C, rfl⟩ := exists_club hC.1
    obtain ⟨W, hW⟩ := H C (isClubIn_univ_codeSpaceClub_iff.mp hC) (spread_iff.mp hn)
      fun γ ↦ {n | ZFSet.pair (spaceOmegaOneIso γ : ZFSet.{0}) (zfNat n) ∈ h}
    refine ⟨codeSetNat W, mem_univ _, uniformises_iff.mpr ?_⟩
    convert hW using 1
    exact Set.ext fun n ↦ zfNat_mem_codeSetNat_iff

end Universe

end TopologyByExample.Forcing
