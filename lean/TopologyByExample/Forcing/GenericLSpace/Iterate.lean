/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GenericLSpace.Traces
public import TopologyByExample.Forcing.GenericLSpace.UniformCatching

/-!
# Iterations with uniform traces keep families with spines caught

In a finite support iteration let each iterand have a clustered colouring, or uniform traces, or
settle all relations with values in a countable set `I`. If a set of rows catches a family of
subsets of `I` with spines at one stage, then it does so at all later stages.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : CTM.{u}}

namespace Book

variable {B : Book M}

/-- Apply uniform trace preservation to a single stage. -/
theorem keepsCatching_of_uniform {I β r E : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset (B.index_lt hβ)) K)
    (ht : UniformTraces (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K))
    (hr : r ∈ (M.extend _ hK).carrier) (hE : ∀ e ∈ E, e ⊆ I)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier) :
    KeepsCatching (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) r E := by
  have hi := B.index_lt hβ
  have hMK := subset_genericExtension _ hK.one_mem
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hi) hK
  let Q := fsStagePoset M B.mem B.func hi (name_mem hβ) hg.1 hK
  have hccc : HasCCC (M.extend _ hK).carrier Q := (fsIter_isCCC_iff M B.mem B.func hi
    (name_mem hβ) hg.1 (fsIter_hasCCC M B.mem B.func _ hi)).mp hg.2 _ hK
  rw [← h1] at ht h ⊢
  exact ht.keepsCatching Q h1.symm hccc (hMK hI) (hIc.imp fun _ h ↦ ⟨hMK h.1, h.2⟩) hr hE h

/-- An iterand with countable traces has uniform traces. -/
theorem uniformTraces_of_countable {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hg : B.Good β) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset (B.index_lt hβ)) K)
    (ht : CountableTraces (aleph1In M.carrier) (B.rel hβ K)) :
    UniformTraces (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) := by
  have hi := B.index_lt hβ
  rw [← ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hi) hK] at ht ⊢
  exact ht.uniform (fsStagePoset M B.mem B.func hi (name_mem hβ) hg.1 hK).le_mem

/-- Apply countable trace preservation to a single stage. -/
theorem keepsCatching_of_traces {I β r E : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset (B.index_lt hβ)) K)
    (ht : CountableTraces (aleph1In M.carrier) (B.rel hβ K))
    (hr : r ∈ (M.extend _ hK).carrier) (hE : ∀ e ∈ E, e ⊆ I)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier) :
    KeepsCatching (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) r E :=
  keepsCatching_of_uniform hI hIc hβ hg hK (uniformTraces_of_countable hβ hg hK ht) hr hE h

/-- The relation used at every stage has a clustered colouring, or uniform traces, or settles
relations with values in `I`. -/
@[expose] def Traced (B : Book M) (I : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (∃ c ∈ (M.extend _ hK).carrier,
        Clustered (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) c) ∨
      UniformTraces (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ K)

/-- If the rows of `r` catch a family `E` with spines in the extension by the stage `β₀`, then they
do so at all later stages. -/
theorem catches_extend_traced {I r E β₀ : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (hB : B.Traced I) (hE : ∀ e ∈ E, e ⊆ I)
    (hβ₀ : B.Index β₀) {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric (B.poset hβ₀) K₀)
    (hr : r ∈ (M.extend _ hK₀).carrier) (hEm : E ∈ (M.extend _ hK₀).carrier)
    (hs₀ : Spined (M.extend _ hK₀).carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK₀).carrier) (α : ZFSet.{u}) :
    β₀ ⊆ α → ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G, B.res G β₀ = K₀ →
      Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  refine catches_extend_kept hI hIc (fun β hβ hgood K hK ↦ ?_) hE hβ₀ hK₀ hr hEm hs₀ h α
  rcases hB β hβ hgood _ hK with ⟨c, hc, hcol⟩ | ht | hS
  · exact .inl fun r hr E _ hs h ↦ keepsCatching_of_clustered hβ hgood hK hc hcol hr hs h
  · exact .inl fun _ hr _ hE _ h ↦ keepsCatching_of_uniform hI hIc hβ hgood hK ht hr hE h
  · exact .inr hS

end Book

end TopologyByExample.Forcing
