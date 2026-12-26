/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.FiniteRequests

/-!
# The countable list of model requests

An index records the old height, the node at the new level and
the earlier test. The requirement on an approximating row refers
only to an earlier positive answer on the translated path.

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

open PPointLimit ProperIteration ENS PartitionTight

namespace Filters

variable {D : Chart V} (S : D.Filters) {γ c : ZFSet.{u}}

/-- Codes of requests at δ arising from tests in K. -/
def requests (K δ : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ ∃ α ∈ δ, ∃ w ∈ level D.T δ, ∃ F ∈ K,
    p = ZFSet.pair α (ZFSet.pair w F) ∧ F ∈ apply S.f α)
    (ZFSet.prod δ (ZFSet.prod (level D.T δ) K))

/-- Unpacking a request. -/
theorem request_iff : p ∈ S.requests K δ ↔
    ∃ α ∈ δ, ∃ w ∈ level D.T δ, ∃ F ∈ K,
      p = ZFSet.pair α (ZFSet.pair w F) ∧ F ∈ apply S.f α := by
  refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, ?_⟩
  rintro ⟨α, ha, w, hw, F, hk, rfl, hf⟩
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hw, hk⟩⟩,
    α, ha, w, hw, F, hk, rfl, hf⟩

/-- The requests belong to the ground model. -/
theorem requests_mem (hk : K ∈ V) (hδ : δ ∈ aleph1In V) : S.requests K δ ∈ V := by
  have hl := level_mem D.tree hδ
  have hv := trans aleph1In_mem hδ
  have hf := S.families
  apply sep_mem_of_definable _ (prod_mem hv (prod_mem hl hk))
  zfdef [Deck.def_apply (V := V)]
  exact fun _ ha _ hb ↦ apply_mem ha hb

/-- The request codes form a countable set. -/
theorem requests_count (N : Model V θ K) :
    IsCountableIn V (S.requests K (Model.height V K)) := by
  have hδ := N.height_mem
  have hl := level_mem D.tree hδ
  have hv := trans aleph1In_mem hδ
  have hk := N.elem.1
  apply isCountableIn_of_subset (S.requests_mem hk hδ) (prod_mem hv (prod_mem hl hk)) _
    (isCountableIn_prod hv (prod_mem hl hk) (isCountableIn_of_mem_aleph1In hδ)
      (isCountableIn_prod hl hk (level_count D.tree D.souslin hδ) N.elem.2.1))
  exact ZFSet.sep_subset

/-- The projection of z belongs to the earlier set and succeeds below δ. -/
def Sample (K δ α w F z : ZFSet.{u}) :=
  D.view (level D.T α) w z ∈ K ∧
    S.Before δ α w F (D.view (level D.T α) w z)

/-- Reading a coded request. -/
def Ask (K δ p z : ZFSet.{u}) :=
  ∃ α ∈ δ, ∃ w ∈ level D.T δ, ∃ F ∈ K,
    p = ZFSet.pair α (ZFSet.pair w F) ∧ S.Sample K δ α w F z

/-- Reading the request is a definable relation. -/
theorem ask_def (hk : K ∈ V) (hδ : δ ∈ aleph1In V) : Definable2 V (S.Ask K δ) := by
  have ht := D.tree
  have hl := level_mem ht hδ
  have hv := trans aleph1In_mem hδ
  have hc := S.nodes
  unfold Ask Sample Before
  simp only [D.view_restrict]
  zfdef [D.def_level, D.def_view ht, def_subst (V := V), Deck.def_apply (V := V)]
  all_goals first
    | exact fun _ ha _ hb ↦ D.view_mem ht ha hb
    | exact fun _ ha _ hb ↦ subst_mem ha hb
    | exact fun _ ha _ hb ↦ apply_mem ha hb
    | exact fun _ ha ↦ D.level_at ha

/-- One witnessing sequence at the cut. -/
def Approximates (K δ f B : ZFSet.{u}) :=
  ∀ α ∈ δ, ∀ w ∈ level D.T δ, ∀ F ∈ apply S.f α, F ∈ K →
    ∃ n ∈ ZFSet.omega, ∀ k ∈ B, n ∈ k → S.Sample K δ α w F (apply f k)

/-- All requests of the countable model can be approximated simultaneously. -/
theorem master_row (hm : Merging D.T) (hy : y ∈ D.Y) (hcompact : D.Compact)
    (P : S.Prepared K) (N : Model V θ K) :
    ∃ f ∈ D.strings (level D.T (Model.height V K)), ∃ B ∈ Indices.pool V,
      ∃ z ∈ D.rows (Model.height V K), D.Joint (level D.T (Model.height V K)) f B z ∧
        S.Approximates K (Model.height V K) f B := by
  have hd := N.height_mem
  obtain ⟨f, hf, B, hb, z, hz, hl, h⟩ := D.eventual hcompact (level_mem D.tree hd)
    (level_count D.tree D.souslin hd) (S.requests_mem N.elem.1 hd) (S.requests_count N)
    (S.ask_def N.elem.1 hd) (by
      intro J hj he
      have : Finite J := hj.to_subtype
      choose a ha w hw F hk hp hu using fun i : J ↦ (S.request_iff.mp (he _ i.property))
      obtain ⟨z, hz, h⟩ := P.finite_requests N hm hy ha hw hu hk
      exact ⟨z, hz, fun _ h' ↦
        let i : J := ⟨_, h'⟩
        ⟨a i, ha i, w i, hw i, F i, hk i, hp i, h i⟩⟩)
  refine ⟨f, hf, B, hb, z, hz, hl, fun α ha w hw F hF hk ↦ ?_⟩
  obtain ⟨n, hn, h⟩ := h _ (S.request_iff.mpr ⟨α, ha, w, hw, F, hk, rfl, hF⟩)
  refine ⟨n, hn, fun k hk' hnk ↦ ?_⟩
  obtain ⟨_, _, _, _, _, _, he, hh⟩ := h _ hk' hnk
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact hh

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
