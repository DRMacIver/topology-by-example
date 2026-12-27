/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReportInput

/-!
# Recovering the reflected condition

Below the model height the translated source can be changed
back inside the model. The old request then supplies a condition
all of whose new entries read from the reflected block.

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

namespace Request

variable {D} {Λ : Kit V} {hτ : τ ∈ V} {Q : ZFSet.{u} → ZFSet.{u} → Prop}
  (H₀ : D.Request Λ hτ θ K r α b Q) {S : D.Filters}
include H₀

/-- Undo the translation, recover the set of labels, and recover
a witnessing list in the submodel. -/
theorem finish (hm : Merging D.T) (hp : S.Prepared K)
    (hw : w ∈ level D.T (Model.height V K)) (hbw : b ⊆ w) (hs : s ∈ D.T) (hws : w ⊆ s)
    (hx : X ∈ D.blocks α) (hxk : X ∈ K)
    (he : S.EarlierAt K α w (D.report Λ hτ r α b Q) X) :
    ∃ p ∈ (Λ.deck hτ).lists, p ∈ K ∧ Copies.Pattern (Λ.deck hτ) r α p ∧ Q p s ∧
      ∀ i ∈ p, ¬ (Λ.deck hτ).ht i ⊆ α →
        ∃ v ∈ level D.T ((Λ.deck hτ).ht i), v ⊆ w ∧
          D.view (level D.T α) v (line ((Λ.deck hτ).label i)) ∈ X := by
  obtain ⟨d, hd, hde, hcd, hdw, h⟩ := he
  obtain ⟨hb, hbe⟩ := ZFSet.mem_sep.mp H₀.node
  have ha := (ZFSet.mem_inter.mp H₀.low).2
  obtain ⟨hu, he, huw⟩ := H₀.undo hm (S.node ha) (ZFSet.mem_sep.mp hw).1 hbw hd hcd hdw
  have huk := hp.early H₀.model hu (he.symm ▸ hde)
  obtain ⟨Y, hy, _, hY, ht⟩ := H₀.informed.witness H₀.model H₀.prefix_mem H₀.projected
    H₀.low hm hb hd huk rfl hx hxk h
  obtain ⟨p, hpk, hp', hq, hm'⟩ := H₀.aware.witness H₀.model H₀.localSet H₀.tag
    (ZFSet.mem_inter.mp H₀.low).1 H₀.old H₀.lists huk hy hY
  obtain ⟨hpat, hg⟩ := (Λ.matches_iff hτ hp' H₀.lower).mp hm'
  refine ⟨p, hp', hpk, hpat, H₀.up hq hs (fun _ h ↦ hws (huw h)), ?_⟩
  simp only [Reads, left_pair, right_pair, hbe] at ht
  intro i hi hn
  obtain ⟨v, hv, hve, hvu, h⟩ := ht _ (hg i hi hn)
  have hie := Λ.ht_eq hτ ((Λ.deck hτ).entry hp' hi)
  exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, hve.trans hie.symm⟩, fun _ h ↦ huw (hvu h), h⟩

end Request

end Chart

end TopologyByExample.Forcing.LevelSelection
