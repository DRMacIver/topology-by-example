/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Constructible.DiamondStat.Model
public import TopologyByExample.Forcing.Proper.CountableCover
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Clubs
public import TopologyByExample.OpenProblems.Resolved.TightModel.ClubPullback
public import TopologyByExample.OpenProblems.Resolved.TightModel.Subsets

/-!
# Diamond on the stages of uncountable cofinality

The cuts are stationary by recursion of length ω₁. Properness
keeps the cuts of high cofinality high in the iteration extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection HighDiamond

variable {α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Guessing


/-- The cuts below ω₂ of cofinality ω₁. -/
def cuts (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep (HighLimit V) (aleph2In V)

/-- The cuts form a set in the model. -/
theorem cuts_mem (V : Set ZFSet.{u}) [TransitiveModel V] : cuts V ∈ V := by
  have hd : Definable1 V IsLimitOrdinal := (PureDelta0.isLimitOrdinal 0).toDefinablePred
  unfold cuts HighLimit
  exact sep_mem_of_definable (by zfdef [hd, definable1_isCountableIn (M := V)]) aleph2In_mem

/-- Every club contains one of the cuts. -/
theorem cuts_stat (V : Set ZFSet.{u}) [TransitiveModel V] :
    IsStationaryInAt V (aleph2In V) (cuts V) := by
  refine ⟨ZFSet.sep_subset, fun C hc hcl ↦ ?_⟩
  obtain ⟨δ, hd, hh, h⟩ := exists_closed (V := V) (R := fun x y ↦ x ∈ y ∧ y ∈ C)
    (by zfdef) (by
      intro a ha
      obtain ⟨b, hb, hab⟩ := hcl.2.1 _ ha
      exact ⟨b, hcl.1 hb, hab, hab, hb⟩)
  refine ⟨δ, ZFSet.mem_sep.mpr ⟨hd, hh⟩, hcl.2.2 _ hd hh.1.2.1 fun i hi ↦ ?_⟩
  obtain ⟨a, _, hia, b, hb, hab, hc⟩ := h _ hi
  exact ⟨b, hc, (hh.1.1.mem hb).isTransitive.mem_trans hia hab, hb⟩

/-- High cofinality persists after proper forcing. -/
theorem high_up (hp : IsProperIn M.carrier P) (hg : IsGeneric P G)
    (hd : δ ∈ M.carrier) (h : HighLimit M.carrier δ) :
    HighLimit (M.extend _ hg).carrier δ := by
  refine ⟨h.1, fun C hc hs hcount ↦ ?_⟩
  obtain ⟨B, hb, he, hs'⟩ := proper_countable_cover M P hp hg hd hc hs hcount
  have hm := inter_mem hb hd
  obtain ⟨β, hβ, hsub⟩ := h.2 _ hm (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    (isCountableIn_of_subset hm hb (fun _ h ↦ (ZFSet.mem_inter.mp h).1) he)
  exact ⟨β, hβ, fun _ h ↦ hsub (ZFSet.mem_inter.mpr ⟨hs' h, hs h⟩)⟩

/-- A diamond relation in the original model, on high cuts only. -/
structure Oracle (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- A binary relation. -/
  guesses : ZFSet.{u}
  /-- Ground membership. -/
  mem : guesses ∈ V
  /-- Stationarily many correct guesses. -/
  correct : ∀ A ∈ V, A ⊆ aleph2In V → ∀ C ∈ V, IsClubInAt (aleph2In V) C →
    ∃ a ∈ cuts V, a ∈ C ∧ ∀ y ∈ a, ZFSet.pair a y ∈ guesses ↔ y ∈ A

/-- Constructibility supplies the oracle. -/
theorem oracle (hl : Satisfies V axL.{u}) : Nonempty (Oracle V) := by
  obtain ⟨D, hd, hg⟩ := of_systems (aleph2In_mem (M := V)) (regular_two V)
    (diamondStatIn_of_satisfies_axL hl _ aleph2In_mem (regular_two V))
    _ (cuts_mem V) (cuts_stat V)
  exact ⟨D, hd, hg⟩

end Guessing

end TopologyByExample.Forcing.TightIteration
