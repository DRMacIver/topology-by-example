/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Carry
public import TopologyByExample.OpenProblems.Resolved.TightModel.Protect

/-!
# Arithmetic and stationary transfer from actual prefixes

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageChoice

variable {ξ η z u v d e y α β γ Ω F U D : ZFSet.{u}} {φ : ZFFormula}

namespace Portfolio

variable {hΩ : Ω ∈ M.carrier} (d₀ : Portfolio φ hΩ) (t : Target M Ω)
  {i : StageChoice.Field} {g : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}


open StageReflection

variable (hc : GCHIn M.carrier) (hg : FinalGeneric (d₀.run t) G) (ha : α ∈ aleph2In M.carrier)

/-- PIC with the empty set indicated as an extra fixed parameter. -/
theorem picOn : AllPicOn (d₀.run t) ∅ :=
  ⟨empty_mem _, fun γ hγ K hk ↦ (d₀.pic t γ hγ K hk).on _⟩

include hc in
/-- The initial ordinals ω₁ and ω₂ agree in the ground and intermediate models. -/
theorem agrees :
    aleph1In (stage hg ha).carrier = aleph1In M.carrier ∧
      aleph2In (stage hg ha).carrier = aleph2In M.carrier := by
  refine ⟨iter_aleph1 (d₀.pic t).proper _ (generic_upTo hg ha), ?_⟩
  have hs := HighDiamond.two_mono (upTo_subset hg ha)
  have h₂ : aleph2In (M.extend _ hg).carrier = aleph2In M.carrier :=
    (d₀.pic t).alephNatIn_eq (gchIn_implies_chIn hc) hg 2
  rw [h₂] at hs
  exact ZFSet.ext fun i ↦ ⟨fun h ↦ hs h, fun h ↦ HighDiamond.two_mono (ground_subset hg ha) h⟩

include hc in
/-- Both arithmetic requirements of the candidate orders hold at every proper prefix. -/
theorem bounds :
    CHIn (stage hg ha).carrier ∧ PowBound (stage hg ha).carrier := by
  have hch := gchIn_implies_chIn hc
  refine ⟨csIter_ch_on _ hch (d₀.picOn t) ha (generic_upTo hg ha), ?_⟩
  unfold PowBound
  rw [(d₀.agrees t hc hg ha).1, (d₀.agrees t hc hg ha).2]
  have h := ZFSet.mem_insert_of_mem (aleph2In M.carrier) ha
  exact power_bound hc (csIter_stage_hasAleph2CC _ ((d₀.pic t).aleph2CC hch) h)
    (d₀.size t hc h) (generic_upTo hg ha)

include hc in
/-- Stationary sets are preserved from each intermediate model. -/
theorem lift : Lift (stage hg ha).carrier (M.extend _ hg).carrier := by
  have hp := (d₀.pic t).proper
  refine ⟨upTo_subset hg ha, (csIter_preserves_aleph1 _ hp hg).trans
    (d₀.agrees t hc hg ha).1.symm, fun _ hS hs ↦ ?_⟩
  have hcc := csIter_stage_hasAleph2CC _ ((d₀.pic t).aleph2CC (gchIn_implies_chIn hc))
    (ZFSet.mem_insert_of_mem _ ha)
  exact Prefix.stationary hp hcc hg hS hs

/-- The exact argument evaluated by the prefix generic. -/
def argument (G : Set ZFSet.{u}) (α : ZFSet.{u}) :=
  val (upTo (S := d₀.run t) α G) (t.pick α (csIterP M (d₀.run t) α))

/-- The actual guessed argument belongs to the intermediate model. -/
theorem argument_mem : d₀.argument t G α ∈ (stage hg ha).carrier := by
  let A := csIterPoset M (d₀.run t) (ZFSet.mem_insert_of_mem _ ha)
  obtain ⟨hm, _, hn⟩ := (mem_niceNamePool A.P_mem (check_mem (empty_mem _) hΩ)).mp
    (t.inside α (trans aleph2In_mem ha) A.P A.P_mem A.one_mem_P)
  exact ⟨_, hm, hn, rfl⟩

end Portfolio

end TopologyByExample.Forcing.TightIteration
