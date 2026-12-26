/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Selector

/-!
# Reflecting tables to the ground outer model

Use the countable chain condition of the pattern order to meet a
dense set in the lifted outer model, then reflect the table for the
resulting cone. This table belongs to the ground outer model even
though it was chosen for a specific pattern generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset
open NoNewReals (Base Suits MeetsDense Agree names mem_names Ev EvR evR_iff pureDelta0_evR)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C D E F H I K L N Q R T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

namespace Scope

variable (S : Scope P C θ θ' K N g)

include S

/-- A single table in the ground outer model serves this entire
pattern realization. -/
theorem table (hg : Suits P K N g G) (hπ : π ∈ names P K)
    (hp : val G π ∈ (S.order hg).P) (hj : IsGeneric (S.pat hg) J) :
    ∃ H ∈ N, IsFunction H ∧
      ∀ σ ∈ names P K, ∀ ζ ∈ names P K, val G σ ∈ (S.order hg).P →
        Holds (val G σ) (val G ζ) → ∃ b ∈ codes P K, ZFSet.pair (ZFSet.pair σ ζ) b ∈ H ∧
          ∃ s ∈ fins (world hg), Ev G b s ∧ Clear (val G σ) s ∧
            ∃ v ∈ J, Gives (val G ζ) v (Model.height M.carrier K) s := by
  obtain ⟨e, hen, he⟩ := S.evaluation hg
  have hN := S.larger hg
  have hpar := parameters hN hp (S.lifted hg (value hg hπ))
  have hB := hpar.order
  have hL := hpar.relation
  have hC : (S.order hg).P ∈ genericSubmodel P N G := S.lifted hg (S.points hg)
  have hA := hpar.finite
  have hD := S.outer.sub hg.generic S.codes_mem
  have hδ := S.outer.sub hg.generic S.height_mem
  have hT := S.outer.sub hg.generic S.tables
  let D := ZFSet.sep (fun q ↦ ∃ H ∈ tablesIn M.carrier K, S.works hg e H q) (S.pat hg).P
  have hd : D ∈ genericSubmodel P N G := by
    refine hN.sep hB (PureDelta0.bex 1 (pure_serves 3 4 5 6 7 8 9 0 1))
      [tablesIn M.carrier K, (S.pat hg).P, (S.pat hg).le, (S.order hg).P,
        fins (world hg), codes P K, Model.height M.carrier K, e] ?_ (fun _ _ ↦ Iff.rfl)
    simp [hT, hB, hL, hC, hA, hD, hδ, hen]
  have hd' : (S.pat hg).IsDense D := by
    intro q hq
    obtain ⟨u, hu, huq, hh⟩ := S.works_dense hg he (hN.trans hen) hq
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hu, hh⟩, huq⟩
  obtain ⟨q, hq, hqn, hqj⟩ := full_of_generic hN hB hL (S.sound _ hg.generic).ccc hj D hd
    (fun _ h ↦ (ZFSet.mem_sep.mp h).1) hd'
  obtain ⟨H, hHn, hH, hfun, hh⟩ := hN.witness hT (P := fun H ↦ S.works hg e H q)
    (pure_serves 1 2 3 4 5 6 7 0 8)
    [(S.pat hg).P, (S.pat hg).le, (S.order hg).P, fins (world hg), codes P K,
      Model.height M.carrier K, e, q] (by simp [hB, hL, hC, hA, hD, hδ, hen, hqn])
    (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp hq).2
  refine ⟨_, S.outer.ground hg.generic hg.second hHn S.tables hH, hfun,
    fun σ hσ ζ hζ hp hz ↦ ?_⟩
  obtain ⟨b, hb, hbH, s, hs, he', hc, hv⟩ := hh _ _ (he.pair.mpr ⟨hσ, rfl⟩)
    _ _ (he.pair.mpr ⟨hζ, rfl⟩) hp hz
  exact ⟨_, hb, hbH, _, hs, (S.eval_iff he hb).mp he', hc,
    hv.realize ((S.model hg).trans (value hg hζ)) (hN.trans hδ) (trans fins_mem hs) hj hqj⟩

end Scope

end TopologyByExample.Forcing.CaptureMarks
