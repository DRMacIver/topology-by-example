/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Reports

/-!
# Recording the original condition

Use the finite set of labels above the common cut. Repeated
entries of the same height do not affect the record.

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

/-- The original condition gives an entry at the translated source. -/
theorem start (hm : Merging D.T) (hc : c ∈ level D.T α)
    (hd : d ∈ D.T) (hbd : b ⊆ d)
    (hq : q ∈ (Λ.deck hτ).lists) (h : Q q d)
    (hpat : Copies.Pattern (Λ.deck hτ) r α q)
    (hx : X ∈ D.blocks α)
    (hp : ∀ i ∈ q, ¬ (Λ.deck hτ).ht i ⊆ α →
      ∃ v ∈ level D.T ((Λ.deck hτ).ht i), v ⊆ d ∧
        D.view (level D.T α) v (line ((Λ.deck hτ).label i)) ∈ X) :
    ZFSet.pair (replacePrefix c d) X ∈ D.report Λ hτ r α b Q := by
  let A := Λ.deck hτ
  let R := {i | i ∈ q ∧ ¬ A.ht i ⊆ α}
  have hf : R.Finite := (A.mem_lists.mp hq).2.1.subset fun _ h ↦ h.1
  have hu : ∀ i ∈ R, A.label i ∈ Λ.L := fun _ h ↦ Λ.deck_member hτ (A.entry hq h.1)
  obtain ⟨Y, hy, _, he⟩ := CohenSymmetry.realise_finite (M := V) (hf.image A.label)
    (by rintro _ ⟨i, hi, rfl⟩; exact trans Λ.labels (hu i hi))
  have hY : Y ∈ powersetIn V Λ.L := by
    refine (mem_powersetIn Λ.labels).mpr ⟨hy, fun l hl ↦ ?_⟩
    obtain ⟨i, hi, rfl⟩ := (he l).mp hl
    exact hu i hi
  obtain ⟨hb, hbe⟩ := ZFSet.mem_sep.mp H₀.node
  obtain ⟨hc, hce⟩ := ZFSet.mem_sep.mp hc
  have hl : dom c ⊆ dom d := (hce.trans hbe.symm).symm ▸ dom_sub hbd
  have ht := (D.bare hm).shifted hc hd hl
  have hdt := (D.bare hm).shift_dom hc hd hl
  have heq := (D.bare hm).switch hc hb hd (hce.trans hbe.symm) hbd
  apply (D.mem_probe hm hb ht (ZFSet.mem_inter.mp H₀.low).2 hx).mpr
  rw [← heq]
  refine ⟨hdt.symm ▸ dom_sub hbd, Y, hY, mem_relation.mpr ⟨hd, hY, q, hq, h,
    (Λ.matches_iff hτ hq H₀.lower).mpr ⟨hpat, fun i hi h ↦
      (he _).mpr ⟨i, ⟨hi, h⟩, rfl⟩⟩⟩, ?_⟩
  simp only [Reads, left_pair, right_pair, hbe]
  intro l h
  obtain ⟨i, hi, rfl⟩ := (he l).mp h
  obtain ⟨v, hv, hvd, hX⟩ := hp i hi.1 hi.2
  obtain ⟨hv, he⟩ := ZFSet.mem_sep.mp hv
  exact ⟨v, hv, he.trans (Λ.ht_eq hτ (A.entry hq hi.1)), hvd, hX⟩

/-- Return from a translated prefix to the original branch. -/
theorem undo (hm : Merging D.T) (hc : c ∈ level D.T α)
    (hw : w ∈ D.T) (hbw : b ⊆ w) (hd : d ∈ D.T) (hcd : c ⊆ d)
    (hdw : d ⊆ replacePrefix c w) :
    replacePrefix b d ∈ D.T ∧ dom (replacePrefix b d) = dom d ∧ replacePrefix b d ⊆ w := by
  obtain ⟨hb, hbe⟩ := ZFSet.mem_sep.mp H₀.node
  obtain ⟨hc, hce⟩ := ZFSet.mem_sep.mp hc
  have he := hce.trans hbe.symm
  have hbd : dom b ⊆ dom d := he ▸ dom_sub hcd
  refine ⟨(D.bare hm).shifted hb hd hbd, (D.bare hm).shift_dom hb hd hbd, ?_⟩
  have ht := (D.bare hm).shifted hc hw (he.symm ▸ dom_sub hbw)
  have h := (D.bare hm).shift_mono hd ht hdw hb hbd
  rwa [← (D.bare hm).switch hc hb hw he hbw] at h

end Request

end Chart

end TopologyByExample.Forcing.LevelSelection
