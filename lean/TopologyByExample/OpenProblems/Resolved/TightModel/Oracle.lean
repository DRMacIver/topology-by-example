/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.HighCuts

/-!
# Combining reflection with a prescribed diamond guess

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


variable {U : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Successful pairs below a club of cuts in the final extension. -/
theorem close_pairs (hg : FinalGeneric I G)
    (he : aleph2In (M.extend _ hg).carrier = aleph2In M.carrier)
    (hr : Eventual hg U) :
    ∃ C ∈ (M.extend _ hg).carrier, IsClubInAt (aleph2In M.carrier) C ∧
      ∀ δ ∈ C, ∀ i ∈ δ, ∃ α ∈ δ, i ∈ α ∧ ∃ β ∈ δ, U α β := by
  let W := (M.extend _ hg).carrier
  let F (i _ β : ZFSet.{u}) := ∃ α ∈ β, i ∈ α ∧ U α β
  have hd : Definable3 W F := by unfold F; zfdef [hr.definable]
  obtain ⟨C, hc, hcl, h⟩ := club_witnesses (aleph2In_mem (M := W)) (regular_two W)
    aleph1In_mem_aleph2In aleph1In_mem aleph1In_mem_aleph2In
    (hasInjectionIn_refl aleph1In_mem) hd
  change aleph2In W = _ at he
  rw [he] at hcl h
  refine ⟨C, hc, hcl, fun δ hδ i hi ↦ ?_⟩
  have hi' := isOrdinal_aleph2In.isTransitive.mem_trans hi (hcl.1 hδ)
  have hl := isLimitOrdinal_aleph2In (M := M.carrier)
  have ha := hl.2.2 _ hi'
  obtain ⟨b, hb, hu⟩ := hr.later _ ha
  have hβ := union_mem_of_isOrdinal isOrdinal_aleph2In (hl.2.2 _ ha) hb
  obtain ⟨β, hβδ, α, hα, hiα, hU⟩ := (h δ hδ).2 i hi _ (omega_mem_aleph1In (M := W))
    ⟨_, hβ, _, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), ZFSet.mem_insert _ _,
      hu _ hβ (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩
  exact ⟨_, (isOrdinal_aleph2In.mem (hcl.1 hδ)).isTransitive.mem_trans hα hβδ,
    hiα, _, hβδ, hU⟩

/-- The ground diamond relation works simultaneously with any definable
eventual reflection requirement and any club of the final model. -/
theorem Oracle.reflect (O : Oracle M.carrier) (hg : FinalGeneric I G)
    (hp : AllPic I) (hc : CHIn M.carrier) (hr : Eventual hg U)
    (ha : A ∈ M.carrier) (hs : A ⊆ aleph2In M.carrier)
    (hm : C ∈ (M.extend _ hg).carrier) (hcl : IsClubInAt (aleph2In M.carrier) C) :
    ∃ δ ∈ C, Reflects hg δ U ∧ ∀ y ∈ δ, ZFSet.pair δ y ∈ O.guesses ↔ y ∈ A := by
  have he : aleph2In (M.extend _ hg).carrier = aleph2In M.carrier :=
    hp.alephNatIn_eq hc hg 2
  obtain ⟨B, hb, hB, h⟩ := close_pairs hg he hr
  obtain ⟨D, hd, hd', hdC⟩ := pullback _ (hp.aleph2CC hc) hg hm hcl
  obtain ⟨E, he, he', heB⟩ := pullback _ (hp.aleph2CC hc) hg hb hB
  obtain ⟨hf, hF⟩ := isClubInAt_inter aleph2In_mem (regular_two M.carrier) hd he hd' he'
  obtain ⟨δ, hδ, hδ', hguess⟩ := O.correct A ha hs _ hf hF
  obtain ⟨hδD, hδE⟩ := ZFSet.mem_inter.mp hδ'
  obtain ⟨hδκ, hlim⟩ := ZFSet.mem_sep.mp hδ
  exact ⟨δ, hdC hδD, ⟨hδκ, high_up (csIter_isProper I hp.proper) hg
    (trans aleph2In_mem hδκ) hlim, h δ (heB hδE)⟩, hguess⟩

end Guessing

end TopologyByExample.Forcing.TightIteration
