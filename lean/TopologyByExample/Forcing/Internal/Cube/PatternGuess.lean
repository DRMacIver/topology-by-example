/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.BinaryFailure
public import TopologyByExample.Forcing.Internal.Compacta.PatternClub
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Guessing which finite patterns meet a family of points

Code a support and a choice of bits by a single countable ordinal. A club of stages
is closed under this coding. At every diamond guess on the club, the positive
patterns are precisely those realized by a member of the given family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D π Γ Y δ F G : ZFSet.{u}}

/-- All potential finite supports together with their prescribed bits. -/
def patterns (M : Set ZFSet.{u}) [TransitiveModel M] (δ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (finSubsetsIn M δ) (finSubsetsIn M δ)

derive_zf patterns

theorem patterns_mem (hδ : δ ∈ M) : patterns M δ ∈ M := by in_model

theorem patterns_countable (hδ : δ ∈ aleph1In M) : IsCountableIn M (patterns M δ) := by
  have h := trans aleph1In_mem hδ
  have hc := isCountableIn_finSubsetsIn h (isCountableIn_of_mem_aleph1In hδ)
  exact isCountableIn_prod (finSubsetsIn_mem h) (finSubsetsIn_mem h) hc hc

private theorem patterns_small (M : Set ZFSet.{u}) [TransitiveModel M] :
    HasInjectionIn M (patterns M (aleph1In M)) (aleph1In M) := by
  have hW := aleph1In_mem (M := M)
  have hs := hasInjectionIn_finSubsetsIn hW hW isCardinalIn_aleph1In omega_subset_aleph1In
    (hasInjectionIn_refl hW)
  exact hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In omega_subset_aleph1In
    (finSubsetsIn_mem hW) (finSubsetsIn_mem hW) hs hs

/-- The family of points realizes the prescribed finite pattern. -/
def Hit (Y F G : ZFSet.{u}) : Prop := ∃ y ∈ Y, Agrees F y G

derive_zf Hit

/-- The guessed patterns at one stage agree exactly with the given family. -/
def Accurate (M : Set ZFSet.{u}) [TransitiveModel M] (Γ δ Y : ZFSet.{u}) : Prop :=
  ∀ F ∈ finSubsetsIn M δ, ∀ G ∈ finSubsetsIn M δ,
    ZFSet.pair δ (ZFSet.pair F G) ∈ Γ ↔ Hit Y F G

/-- A list of patterns guessing every family on a stationary set of stages. -/
def Predicts (M : Set ZFSet.{u}) [TransitiveModel M] (Γ : ZFSet.{u}) : Prop :=
  ∀ Y ∈ M, ∀ C ∈ M, IsClubIn M C → ∃ δ ∈ C, ZFSet.omega ⊆ δ ∧ Accurate M Γ δ Y

private def register (M : Set ZFSet.{u}) [TransitiveModel M] (D π : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ δ ∈ aleph1In M, ∃ p ∈ patterns M (aleph1In M),
    z = ZFSet.pair δ p ∧ apply π p ∈ apply D δ)
    (ZFSet.prod (aleph1In M) (patterns M (aleph1In M)))

private theorem mem_register (hδ : δ ∈ aleph1In M)
    (hF : F ∈ finSubsetsIn M (aleph1In M)) (hG : G ∈ finSubsetsIn M (aleph1In M)) :
    ZFSet.pair δ (ZFSet.pair F G) ∈ register M D π ↔ apply π (ZFSet.pair F G) ∈ apply D δ := by
  have hp : ZFSet.pair F G ∈ patterns M (aleph1In M) := ZFSet.pair_mem_prod.mpr ⟨hF, hG⟩
  refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hp⟩,
    δ, hδ, _, hp, rfl, h⟩⟩
  obtain ⟨-, δ', -, p, -, he, h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

/-- Decode the same diamond sequence both as guesses of real numbers and as
predictions of finite patterns. -/
theorem exists_predictions (hd : DiamondIn M) :
    ∃ D ∈ M, Guesses M D ∧ ∃ Γ ∈ M, Predicts M Γ := by
  obtain ⟨D, hD, -, -, hg⟩ := hd
  obtain ⟨π, hπ, hi⟩ := patterns_small M
  have hf (F) (hF : F ∈ finSubsetsIn M (aleph1In M))
      (G) (hG : G ∈ finSubsetsIn M (aleph1In M)) : ZFSet.pair F G ∈ patterns M (aleph1In M) :=
    ZFSet.pair_mem_prod.mpr ⟨hF, hG⟩
  obtain ⟨E, hE, hc, hcl⟩ := exists_pattern_club (M := M)
    (R := fun F G γ ↦ γ = apply π (ZFSet.pair F G)) (by in_model)
    fun F hF G hG ↦ ⟨_, apply_mem_codomain hi.1 (hf F hF G hG), rfl⟩
  refine ⟨D, hD, hg, register M D π, by unfold register; in_model, fun Y hY C hC hc' ↦ ?_⟩
  let Z := ZFSet.sep (fun γ ↦ ∃ F ∈ finSubsetsIn M (aleph1In M),
    ∃ G ∈ finSubsetsIn M (aleph1In M), γ = apply π (ZFSet.pair F G) ∧ Hit Y F G) (aleph1In M)
  have hz : Z ∈ powersetIn M (aleph1In M) :=
    (mem_powersetIn aleph1In_mem).mpr ⟨by unfold Z; in_model, ZFSet.sep_subset⟩
  have hs := (hg Z hz).above omega_mem_aleph1In
  obtain ⟨δ, hδ, hδ'⟩ := hs.2 _ (inter_mem hE hC) (isClubIn_inter hE hC hc hc')
  obtain ⟨hδE, hδC⟩ := ZFSet.mem_inter.mp hδ'
  obtain ⟨hδ, hw⟩ := ZFSet.mem_sep.mp hδ
  obtain ⟨hδ, he⟩ := ZFSet.mem_sep.mp hδ
  refine ⟨δ, hδC, (isOrdinal_aleph1In.mem hδ).subset_of_mem hw, fun F hF G hG ↦ ?_⟩
  obtain ⟨_, hγ, rfl⟩ := hcl δ hδE F hF G hG
  have hup := finSubsets_mono (trans aleph1In_mem hδ) aleph1In_mem
    (isOrdinal_aleph1In.subset_of_mem hδ)
  have hp := hf F (hup hF) G (hup hG)
  rw [mem_register hδ (hup hF) (hup hG), he, ZFSet.mem_inter, and_iff_left hγ]
  refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr ⟨apply_mem_codomain hi.1 hp,
    F, hup hF, G, hup hG, rfl, h⟩⟩
  obtain ⟨-, F', hF', G', hG', heq, h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hi.apply_inj hp (hf F' hF' G' hG') heq)
  exact h

end TopologyByExample.Forcing.InternalCube.Binary
