/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Before

/-!
# Simultaneous finite requests at a model level

Lift to the common cut, use the earlier common witness on the
translated source, and fill its class in a row at the model level.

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

namespace Prepared

variable {S} (P : S.Prepared K) (N : Model V θ K)

include P N

/-- Every finite list of requests from the model has a common row. -/
theorem finite_requests {ι : Type (u + 1)} [Finite ι] (hm : Merging D.T) (hy : y ∈ D.Y)
    {a w F : ι → ZFSet.{u}} (ha : ∀ i, a i ∈ Model.height V K)
    (hw : ∀ i, w i ∈ level D.T (Model.height V K))
    (hf : ∀ i, F i ∈ apply S.f (a i)) (hk : ∀ i, F i ∈ K) :
    ∃ z ∈ D.rows (Model.height V K), ∀ i,
      D.view (level D.T (a i)) (w i) z ∈ K ∧
      S.Before (Model.height V K) (a i) (w i) (F i) (D.view (level D.T (a i)) (w i) z) := by
  have hδ := N.height_mem
  obtain ⟨t, ht⟩ := level_nonempty D.tree D.souslin hδ
  obtain ⟨β, hb, v, hab, hv, he⟩ := P.list_cut N hm ha hw ht
  have hβ := (ZFSet.mem_inter.mp hb).2
  let G (i : ι) := D.pull (a i) β (apply S.c (a i)) (v i) (F i)
  have hg (i) : G i ∈ apply S.f β := S.coherent.pull β hβ _ (hab i) _ (hv i) _ (hf i)
  have hfin : Set.Finite {x | x ∈ ZFSet.range G} := by
    apply (Set.finite_univ.image G).subset
    intro x hx
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hx
    exact ⟨i, Set.mem_univ _, rfl⟩
  have hj : ZFSet.range G ∈ b3FinSubsetsIn V (apply S.f β) := by
    refine (mem_finSubsetsIn_iff (S.full hβ).mem).mpr ⟨?_, hfin⟩
    intro x hx
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hx
    exact hg i
  have hjk : ZFSet.range G ∈ K := by
    apply N.finite_mem P.tree hfin
    intro x hx
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hx
    exact P.lifted N (ha i) hb (hv i) (hf i) (hk i)
  have hle := (isOrdinal_aleph1In.mem hδ).isTransitive _ hb
  have ht' := D.change_level hm (S.node hβ) ht hle
  obtain ⟨d, hd, hdt, hbd, hdd, u, hu, huk, hp⟩ :=
    P.common N hb hj hjk ht' (prefix_sub _ _)
  obtain ⟨l, hl, -⟩ := D.constant_row hδ hy
  obtain ⟨z, hz, hx⟩ := D.fill hm hle (S.node hβ) ht' hu hl
  have hvz := (hx _ ht).1 rfl
  refine ⟨z, hz, fun i ↦ ?_⟩
  have hvk := P.early N (ZFSet.mem_sep.mp (hv i)).1 (by rw [(ZFSet.mem_sep.mp (hv i)).2]; exact hb)
  have h₁ := P.view _ (ha i) _ hβ _ (ZFSet.mem_sep.mp (hv i)).1 hvk _ hu huk
  have h₂ := S.before_of_pull hm (hab i) hb ht (hv i) hd hbd hdt hdd hu
    (F := F i) (hp _ (ZFSet.mem_range.mpr ⟨i, rfl⟩))
  have h₃ := D.view_view hm (ZFSet.mem_inter.mp (ha i)).2
    ((isOrdinal_aleph1In.mem hβ).isTransitive _ (hab i)) hle (hv i) ht hz
  rw [hvz] at h₃
  rw [he i, ← h₃]
  exact ⟨h₁, h₂⟩

end Prepared

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
