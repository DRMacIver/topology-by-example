/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.OldRows

/-!
# A common cut for finitely many levels and nodes

Coherence bounds all differences between finitely many initial
segments and one reference path. We may simultaneously bound any
specified finite set of earlier ordinals.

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

/-- A common prefix height at which to lift a finite set of earlier tests. -/
theorem common_cut (hm : Merging D.T)
    {A W : Set ZFSet.{u}} (hA : A.Finite) (hW : W.Finite)
    (ha : ∀ α ∈ A, α ∈ Model.height V K) (hw : ∀ w ∈ W, w ∈ level D.T (Model.height V K))
    (ht : t ∈ level D.T (Model.height V K)) :
    ∃ β ∈ Model.height V K, (∀ α ∈ A, α ∈ β) ∧
      ∀ w ∈ W, ∃ v ∈ level D.T β, v ⊆ w ∧ w = replacePrefix v t := by
  have ht' := P.tree
  obtain ⟨α, hα, hu⟩ := bound_many N ht' hA (R := fun x i ↦ i = x) (by
    intro x hx
    obtain ⟨α, hα, h⟩ := above N (ha _ hx)
    exact ⟨α, hα, fun _ he ↦ he.symm ▸ h⟩)
  have hw' : ∀ w ∈ W, w ∈ V :=
    fun _ h ↦ trans (level_mem D.tree N.height_mem) (hw _ h)
  obtain ⟨U, _, _, hU⟩ := CohenSymmetry.realise_finite (M := V) hW hw'
  have hv : U ∈ b3FinSubsetsIn V (level D.T (Model.height V K)) :=
    (mem_finSubsetsIn_iff (level_mem D.tree N.height_mem)).mpr
      ⟨fun _ h ↦ hw _ ((hU _).mp h), hW.subset fun _ h ↦ (hU _).mp h⟩
  obtain ⟨γ, hγ, hd⟩ := (D.bare hm).differences N ht' hv ht
  have hb := union_mem_of_isOrdinal (isOrdinal_aleph1In.mem N.height_mem) hα hγ
  have hle := (isOrdinal_aleph1In.mem N.height_mem).isTransitive _ hb
  refine ⟨_, hb, fun x hx ↦ ZFSet.mem_union.mpr (.inl (hu x hx x rfl)), fun w h ↦ ?_⟩
  obtain ⟨hwt, he⟩ := ZFSet.mem_sep.mp (hw w h)
  obtain ⟨v, hv, hve, hvw⟩ := TreePoset.exists_restrict D.souslin hwt (ZFSet.mem_inter.mp hb).2
    (he.symm ▸ hle)
  refine ⟨v, ZFSet.mem_sep.mpr ⟨hv, hve⟩, hvw, (D.bare hm).recover hwt
    (ZFSet.mem_sep.mp ht).1 hv (he.trans (ZFSet.mem_sep.mp ht).2.symm) hvw ?_⟩
  rw [hve]
  exact fun i b hp hn ↦ ZFSet.mem_union.mpr (.inr (hd _ ((hU w).mpr h) i b hp hn))

/-- Simultaneous choice of prefixes for a finite list. -/
theorem list_cut {ι : Type (u + 1)} [Finite ι] (hm : Merging D.T)
    {a w : ι → ZFSet.{u}} (ha : ∀ i, a i ∈ Model.height V K)
    (hw : ∀ i, w i ∈ level D.T (Model.height V K)) (ht : t ∈ level D.T (Model.height V K)) :
    ∃ β ∈ Model.height V K, ∃ v : ι → ZFSet.{u},
      (∀ i, a i ∈ β) ∧ (∀ i, v i ∈ level D.T β) ∧ ∀ i, w i = replacePrefix (v i) t := by
  obtain ⟨β, hb, he, hp⟩ := P.common_cut N hm (Set.finite_univ.image a)
    (Set.finite_univ.image w) (by rintro _ ⟨i, -, rfl⟩; exact ha i)
    (by rintro _ ⟨i, -, rfl⟩; exact hw i) ht
  choose v hv h using fun i ↦ hp _ ⟨i, Set.mem_univ _, rfl⟩
  exact ⟨β, hb, v, fun i ↦ he _ ⟨i, Set.mem_univ _, rfl⟩, hv, fun i ↦ (h i).2⟩

end Prepared

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
