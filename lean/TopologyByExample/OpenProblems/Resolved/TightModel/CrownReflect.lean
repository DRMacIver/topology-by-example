/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.RespondList

/-!
# The reflection requirement at a master token

A label meeting the model tests yields the whole finite-list
reflection property, with the same token for all requests.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

variable {A₀ : Deck V} {S : D.Filters} {u₀ : ZFSet.{u}}

variable {D} {Λ : Kit V} {hτ : τ ∈ V} {I₀ : Index V D.allRows}

/-- Fixed requirements concerning the model, independent of its height. -/
structure Configured (S : D.Filters) (Λ : Kit V) (K : ZFSet.{u}) : Prop where
  /-- The rows and their witnesses. -/
  equipped : S.Equipped K
  /-- Array operations. -/
  ready : Λ.Ready K
  /-- Access to the label diagrams. -/
  informed : D.Informed K Λ.L
  /-- Access to the untagged parameters. -/
  aware : Λ.Aware K D.T

/-- These model requirements can be imposed by a single parameter. -/
theorem tagged_configured (S : D.Filters) (Λ : Kit V)
    (hl : l ∈ Λ.L) (hp : p ∈ Λ.U) : Tagged V (Configured S Λ) := by
  apply (((S.tagged_equipped.both (Λ.tagged_ready hl hp)).both
    (D.tagged_informed Λ.labels)).both (Λ.tagged_aware D.tree)).imp
  rintro θ K _ ⟨⟨⟨he, hr⟩, hi⟩, ha⟩
  exact ⟨he, hr, hi, ha⟩

/-- Operational reflection for the concrete comparison order. -/
theorem reflects (hm : Merging D.T) (R₀ : Rule S I₀ Λ)
    (hd : D.Display (Λ.deck hτ)) (N : Model V θ K) (hc : Λ.Crown hτ K l m)
    (hp : Configured S Λ K) (hk : τ ∈ K) (hl : (Λ.deck hτ).lists ∈ K)
    (hz : S.Master K (line l)) : (Λ.copies hτ).Reflects K m D.T := by
  intro Q hQ s hs hms t ht hst q hq hqt hf e he he' r hr
  let A := Λ.deck hτ
  have heq := (A.ht_eq he').trans hc.height
  have hδ : Model.height V K ⊆ dom s := by rwa [hc.height] at hms
  have hw := D.prefix_level hs N.height_mem hδ
  have hws : restrict s (Model.height V K) ⊆ s := ZFSet.sep_subset
  obtain ⟨α, hcut⟩ := D.cut_exists hm hd N hp.equipped.toPrepared hq he heq hw
  have ha : α ∈ Model.height V K := heq ▸ hcut.low
  have hα := (ZFSet.mem_inter.mp ha).2
  have hab : α ⊆ dom (restrict s (Model.height V K)) := by
    rw [(ZFSet.mem_sep.mp hw).2]
    exact (isOrdinal_aleph1In.mem N.height_mem).isTransitive _ ha
  obtain ⟨b, hb, hbe, hbw⟩ := TreePoset.exists_restrict D.souslin (ZFSet.mem_sep.mp hw).1 hα hab
  have hbk := hp.equipped.toPrepared.early N hb (hbe.symm ▸ ha)
  have H₀ : D.Request Λ hτ θ K r α b Q :=
    ⟨N, hp.aware, hp.informed, hk, hl, hQ, hr.list, hr.mem, ha, ZFSet.mem_sep.mpr ⟨hb, hbe⟩, hbk⟩
  obtain ⟨d, hd', htd, hlong⟩ := D.past A hq ht
  have U₀ : D.Run A q e α (restrict s (Model.height V K)) d :=
    ⟨hcut, hm, hd, hd', fun _ h ↦ htd (hst (hws h)), hlong⟩
  have hpat := hr.original (hc.height.symm ▸ ha) hq (hc.represents N hp.ready)
  have hm' : S.Master K (line (A.label e)) := by
    rw [he', hc.label]
    exact hz
  exact ⟨α, hc.height.symm ▸ ha, hcut.gap, U₀.respond R₀ H₀ hc hp.ready hp.equipped heq hf
    hm' hpat hbw hs hws (H₀.up hqt hd' htd)⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
