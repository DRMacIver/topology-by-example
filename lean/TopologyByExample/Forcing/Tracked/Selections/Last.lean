/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Selections.Frees
public import TopologyByExample.Forcing.Tracked.Iteration.Preserve
import TopologyByExample.Forcing.Tracked.Selections.Outside
import TopologyByExample.Forcing.NoNewReals.Sequences
import TopologyByExample.Forcing.NoNewReals.Successor

/-!
# Free sequences for all splitting relations that allow thinning

The thinning test in the final model reflects to the first of the
two stages at which a given relation is listed. Its labels and sets
of natural numbers do not change between those models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Selections

open TransitiveModel ProperIteration StageReflect FarRelationRows CompactPoints.Cells
open NoNewReals (aleph1_stage)
open PointProduct.Single (aux_mem aux_name)

private theorem no_free_over {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {R : ZFSet.{u}} (hn : NoFree W R) (ho : aleph1In W = aleph1In V)
    (hr : realsIn W = realsIn V) : ¬ HasFreeSequenceOver V W R := by
  rintro ⟨A, hA, B, hB, hf⟩
  apply hn A hA B hB
  rwa [ho, hr]

variable {M : CTM.{u}} {T : Space.{u}} {b : ZFSet.{u}}
  (ht : T.Internal M.carrier) (hb : b ∈ M.carrier)

/-- If the compactification persists and has the closure property at
every stage, the final model satisfies the thinning principle. -/
theorem last (hCH : CHIn M.carrier) (hbook : PairBook M.carrier b)
    (hX : T.X = aleph1In M.carrier) (hL : Space.Stable M.carrier T.Good)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (iteration ht hb)) G)
    (hc : ∀ β (hβ : β ∈ aleph2In M.carrier), T.Close (stage hG hβ).carrier)
    (hcap : Captures (finalModel hG).carrier T.B) : Principle (finalModel hG).carrier := by
  let P := rule ht.b_mem hb
  have ha := (Schedule.pic ht hb P).chStages hCH
  have hi := subset_genericExtension _ hG.one_mem
  refine ⟨T.B, hi ht.b_mem, hcap, fun R hR hsub hF hS hthin hn ↦ ?_⟩
  have ho : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    aleph1_stage ha.proper _ hG
  have hr : realsIn (finalModel hG).carrier = realsIn M.carrier :=
    (Schedule.noNew ht hb P _).reals hG
  have hω (γ) (hγ : γ ∈ aleph2In M.carrier) :
      aleph1In (finalModel hG).carrier = aleph1In (stage hG hγ).carrier :=
    ho.trans (iter_aleph1 ha.proper _ (generic_upTo hG hγ)).symm
  have he (γ) (hγ : γ ∈ aleph2In M.carrier) :
      realsIn (finalModel hG).carrier = realsIn (stage hG hγ).carrier :=
    hr.trans ((Schedule.noNew ht hb P _).reals (generic_upTo hG hγ)).symm
  have hno (γ) (hγ : γ ∈ aleph2In M.carrier) : NoFree (stage hG hγ).carrier R := by
    intro A hA B hB hf
    have hf' : HasFreeSequenceOver (stage hG hγ).carrier (stage hG hγ).carrier R :=
      ⟨A, hA, B, hB, hf⟩
    exact no_free_over hn (hω γ hγ) (he γ hγ)
      (hf'.mono (fun _ h ↦ h) (stage_subset hG hγ) (fun _ h ↦ h))
  obtain ⟨β, hβ, -, hl, hv, hv'⟩ := occurs_final hb hCH hG hbook ha.aleph2CC
    (Schedule.small ht hb P hCH _ _) aleph1In_mem_aleph2In hR (hr ▸ hsub)
  have hK := generic_upTo hG hβ
  have hR' : R ∈ (stage hG hβ).carrier := by
    rw [← hv]
    exact ⟨_, aux_mem hb (trans aleph2In_mem hβ), aux_name _ _ _, rfl⟩
  have hno' := Schedule.noNew ht hb P (ZFSet.mem_insert_of_mem _ hβ)
  have hT := hL.stage ha.proper hno' hK
  have hL' := hL.mono (W := (stage hG hβ).carrier) (subset_genericExtension _ hK.one_mem)
    (iter_aleph1 ha.proper _ hK) (hno' _ hK)
  have H := hthin.reflect (stage_subset hG hβ) (hω β hβ) (he β hβ)
  obtain ⟨k, z, E, g⟩ := H.initial hT.b_mem (ha.ch hβ hK) ⟨hR', he β hβ ▸ hF⟩
    (he β hβ ▸ hS) (hno β hβ)
  have hs := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 _ hβ
  obtain ⟨k', I, E', J⟩ := prepares ht hb hCH hG hβ hl hs hv E g hT
    (hX.trans (iter_aleph1 ha.proper _ hK).symm) (hc _ hβ) hL' (hno _ hs)
  exact no_free_over hn (hω _ hs) (he _ hs)
    (frees ht hb hCH hG hβ hl hs hv' E' J (he _ hs ▸ hsub))

end TopologyByExample.Forcing.Tracked.Selections
