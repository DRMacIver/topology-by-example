/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.RunBack

/-!
# Simultaneous reflection of all insertions

Apply the finite induction with the open test for insertion
and then translate the positive earlier source back.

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

namespace Run

variable {D} {Λ : Kit V} {hτ : τ ∈ V} {I₀ : Index V D.allRows}
    {Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (U₀ : D.Run (Λ.deck hτ) q e α w d)
include U₀

/-- The finite list supplied by reflection has the old pattern and
all the new entries pass the neighbourhood tests. -/
theorem respond (R₀ : Rule S I₀ Λ) (H₀ : D.Request Λ hτ θ K r α b Q)
    (hc : Λ.Crown hτ K l m) (hr : Λ.Ready K) (hp : S.Equipped K)
    (he : (Λ.deck hτ).ht e = Model.height V K) (hf : (Λ.deck hτ).Fits m q)
    (hm : S.Master K (line ((Λ.deck hτ).label e)))
    (hpat : Copies.Pattern (Λ.deck hτ) r α q)
    (hbw : b ⊆ w) (hs : s ∈ D.T) (hws : w ⊆ s) (hq : Q q d) :
    ∃ p ∈ (Λ.deck hτ).lists, p ∈ K ∧ Copies.Pattern (Λ.deck hτ) r α p ∧ Q p s ∧
      ∀ i ∈ p, ¬ (Λ.deck hτ).ht i ⊆ α → (Λ.deck hτ).Accepts q e i := by
  let A := Λ.deck hτ
  obtain ⟨J, hj, hje, hji⟩ := U₀.toCut.gate U₀.merging U₀.display
  have hn := S.node U₀.small
  obtain ⟨ht, hwt⟩ := U₀.translate hn U₀.node U₀.low U₀.path
  have hw : w ∈ level D.T (Model.height V K) := he ▸ U₀.node
  have C₀ : S.Setting θ K α w (replacePrefix (apply S.c α) d) (line (A.label e)) J :=
    ⟨U₀.merging, H₀.model, hp, H₀.low, hw, ht, hwt, hm, hj, hje⟩
  have hfin : (upper A q α).Finite := (A.mem_lists.mp U₀.list).2.1.subset fun _ h ↦ h.1
  have hback := fun i hi X hx ↦ U₀.backward R₀ H₀.model hc hr H₀.tag he hf (i := i) hi
    (X := X) hx
  have hstart (X) (hx : X ∈ D.blocks α) (hu : ∀ i ∈ upper A q α, D.along A α d i ∈ X) :
      ZFSet.pair (replacePrefix (apply S.c α) d) X ∈ D.report Λ hτ r α b Q :=
    H₀.start U₀.merging hn U₀.source (fun _ h ↦ U₀.path (hbw h)) U₀.list hq hpat hx
      fun i hi h ↦ ⟨_, U₀.at_level hi, ZFSet.sep_subset, hu i ⟨hi, h⟩⟩
  obtain ⟨X, hx, hxk, hX, hh⟩ := C₀.reflect (height := A.ht) (row := D.along A α d)
    hfin (fun _ hi ↦ A.countable _ (U₀.entry hi)) (fun _ ↦ U₀.row) (fun _ hi _ hj ↦
      U₀.same hi hj) hback H₀.inside (H₀.record U₀.merging) hstart
  obtain ⟨p, hpc, hpk, hPat, hQ, hproj⟩ := H₀.finish U₀.merging hp.toPrepared hw hbw hs hws
    hx hxk hh
  refine ⟨p, hpc, hpk, hPat, hQ, fun i hi hn ↦ ?_⟩
  obtain ⟨v, hv, hvw, h⟩ := hproj i hi hn
  exact hji i (A.entry hpc hi) hn v hv hvw (hX _ h)

end Run

end Chart

end TopologyByExample.Forcing.LevelSelection
