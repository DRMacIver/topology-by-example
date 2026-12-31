/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Start
public import TopologyByExample.Forcing.RandomTreeIteration.LabelTail
public import TopologyByExample.Forcing.RandomTreeIteration.TraceLabels
import TopologyByExample.Forcing.Iteration.FiniteSupport.CountableTraces

/-!
# Books preserving labelled catching

An iteration over a Cohen extension may mix countable traces and linked colourings.
If only families with spines have to be preserved, we can also use clustered
colourings. This choice is independent of where the family first appears.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel IndependentSplitting

variable {M₀ M : CTM.{u}} {B : Book M} {G K : Set ZFSet.{u}}
  {d : EscapeData.{u}} {n : Bool} {α β I Z F r E : ZFSet.{u}}

/-- Apply countable trace preservation for labelled sets to a single stage. -/
theorem keepsLabels_of_traces (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K)
    (ht : CountableTraces (aleph1In M.carrier) (B.rel hβ K))
    (hI : I ∈ M.carrier) (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier)
    (hIF : IsCountableIn M.carrier (ZFSet.prod I F))
    (hr : r ∈ (M.extend _ hK).carrier) (hEI : ∀ e ∈ E, e ⊆ I)
    (h : CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hK).carrier) :
    KeepsLabels (M.extend _ hK).carrier (aleph1In M.carrier) Z F (B.rel hβ K) r E := by
  have hi := B.index_lt hβ
  have hm : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hcc := fsIter_hasCCC M B.mem B.func _ hi
  have h1 := ccc_aleph1In_eq M _ hcc hK
  have hc := (fsIter_isCCC_iff M B.mem B.func hi (name_mem hβ) hg.1 hcc).mp hg.2 _ hK
  rw [← h1] at ht h
  have htr := CountableTraces.hasCountableTraces (Q := fsStagePoset M B.mem B.func hi
    (name_mem hβ) hg.1 hK) h1.symm ht
  have hk := htr.keepsLabels hc (hm hI) (hm hZ) (hm hF) (hIF.in_larger_model hm) hr hEI h
  rw [h1] at hk
  exact hk

/-- A stage with countable traces or a linked colouring. If `n` holds we also
allow clustered colourings. -/
def LabelledStep (N : Set ZFSet.{u}) (d : EscapeData.{u}) (n : Bool) (W R : ZFSet.{u}) : Prop :=
  CountableTraces W R ∨ (∃ c ∈ N, ∃ e ∈ N, Linked d R c e) ∨
    (n ∧ ∃ c ∈ N, Clustered N W R c)

/-- Every active stage satisfies the criterion for labelled catching. -/
def LabelledSteps (B : Book M) (d : EscapeData.{u}) (n : Bool) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      LabelledStep (M.extend _ hK).carrier d n (aleph1In M.carrier) (B.rel hβ K)

namespace LabelledSteps

variable (hB : B.LabelledSteps d n) (h : CohenExtension M₀ M d)

include hB h

/-- The criterion at a successor stage. -/
theorem keepsLabels (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K)
    (hI : I ∈ M.carrier) (hIF : IsCountableIn M.carrier (ZFSet.prod I d.F))
    (hr : r ∈ (M.extend _ hK).carrier) (hEI : ∀ e ∈ E, e ⊆ I)
    (hs : n → Spined (M.extend _ hK).carrier (aleph1In M.carrier) I r E)
    (hc : CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hK).carrier) :
    KeepsLabels (M.extend _ hK).carrier (aleph1In M.carrier) d.Z d.F (B.rel hβ K) r E := by
  have hm : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
  let Q := fsStagePoset M B.mem B.func (B.index_lt hβ) (name_mem hβ) hg.1 hK
  rcases hB β hβ hg K hK with ht | ⟨c, hcm, e, he, hl⟩ | ⟨hn, c, hcm, hcl⟩
  · exact keepsLabels_of_traces hβ hg hK ht hI h.data.Z h.data.F hIF hr hEI hc
  · obtain ⟨j, hj, hJ⟩ := h.join
    rw [← h.index] at hc ⊢
    exact hl.keepsLabels (h.data.mono hm) (h.index.trans h1.symm) (hm hj) hJ Q.le_mem
      hcm he (h.index.symm ▸ Q.le_refl) hc
  · exact hcl.keepsLabels h1.symm (hm h.data.Z) hr Q.le_mem hcm (fun _ ↦ h.exists_bound)
      (fun y _ _ hk ↦ h.sdiff_mem hk y) Q.le_refl (fun _ _ _ hh hh' ↦ Q.le_trans hh hh')
      (hs hn) hc

/-- The criterion over an arbitrary tail. -/
theorem catches_from (hG : IsGeneric (B.poset B.index_top) G)
    (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier I)
    (hα : B.Index α) (hr : r ∈ St hG hα) (hE : E ∈ St hG hα) (hEI : ∀ e ∈ E, e ⊆ I)
    (hs : n → Spined (St hG hα) (aleph1In M.carrier) I r E)
    (hc : CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (St hG hα)) :
    CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (St hG B.index_top) := by
  have hIF := h.isCountableIn_prod_finite hI hIc
  refine catchesLabelled_from hG h.data.Z h.data.F hI hIF hα hr hE hEI hc
    (fun β hβ hg K hK hN ↦ .inl ?_) _ B.index_top
  exact hB.keepsLabels h hβ hg hK hI hIF (hN hr) hEI fun hn ↦ (hs hn).mono hN

/-- The criterion for a family from the ground model. -/
theorem catches (hG : IsGeneric (B.poset B.index_top) G)
    (hI : I ∈ M.carrier) (hIF : IsCountableIn M.carrier (ZFSet.prod I d.F))
    (hr : r ∈ M.carrier) (hE : E ∈ M.carrier) (hEI : ∀ e ∈ E, e ⊆ I)
    (hs : n → Spined M.carrier (aleph1In M.carrier) I r E)
    (hc : CatchesLabelled (aleph1In M.carrier) d.Z d.F r E M.carrier) :
    CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
  refine catchesLabelled_extend_kept h.data.Z h.data.F hI hIF (fun β hβ hg K hK ↦ .inl ?_)
    hr hE hEI hc _ B.index_top G hG
  have hm : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  exact hB.keepsLabels h hβ hg hK hI hIF (hm hr) hEI fun hn ↦ (hs hn).mono hm

end LabelledSteps

end TopologyByExample.Forcing.Book
