/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Prepared

/-!
# A common tuple in the submodel

On the reference cone, success for the finite family is dense and
persistent. A bound on the level where it is guaranteed can itself
be chosen in the model.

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

/-- Above some countable level the required tuples exist on the cone. -/
theorem bound (S : D.Filters) (ha : α ∈ aleph1In V)
    (hj : J ∈ b3FinSubsetsIn V (apply S.f α)) :
    ∃ β ∈ aleph1In V, ∀ t ∈ D.T, β ⊆ dom t → apply S.c α ⊆ t →
      ∃ z ∈ D.rows α, Passes J t z := by
  let b := apply S.c α
  let R (s : ZFSet.{u}) :=
    ∀ t ∈ D.T, s ⊆ t → b ⊆ t → ∃ z ∈ D.rows α, Passes J t z
  have hh := S.full ha
  have hv := trans (level_mem D.tree ha) (S.node ha)
  have hb : b ∈ V := hv
  have ht := D.tree
  have hr := D.rows_mem ha
  have hm := trans (b3FinSubsetsIn_mem hh.mem) hj
  have hd : Definable1 V R := by unfold R Passes; zfdef
  have hup (s) (_ : s ∈ D.T) (t) (_ : t ∈ D.T) (hst : s ⊆ t) (h : R s) : R t :=
    fun _ hd htd ↦ h _ hd fun _ h ↦ htd (hst h)
  have he (s) (hs : s ∈ D.T) : ∃ t ∈ D.T, s ⊆ t ∧ R t := by
    by_cases h : ∃ t ∈ D.T, s ⊆ t ∧ b ⊆ t
    · obtain ⟨t, ht, hst, hbt⟩ := h
      obtain ⟨d, hd, htd, z, hz, hp⟩ := D.full_frequent (level_mem D.tree ha) hv hh hj t ht hbt
      have hj' := ((mem_finSubsetsIn_iff hh.mem).mp hj).1
      exact ⟨d, hd, fun _ h ↦ htd (hst h), fun r hr hdr _ ↦
        ⟨z, hz, D.passes_up (fun _ h ↦ hh.sub (hj' h)) hd
          (fun _ h ↦ htd (hbt h)) hr hdr hz hp⟩⟩
    exact ⟨s, hs, fun _ h ↦ h, fun t ht hst hbt ↦ (h ⟨t, ht, hst, hbt⟩).elim⟩
  obtain ⟨β, hb, h⟩ := D.souslin.exists_level D.tree hd hup he
  exact ⟨β, hb, fun _ ht he ↦ h _ ht he _ ht (fun _ h ↦ h)⟩

namespace Prepared

variable {S} (P : S.Prepared K) (N : Model V θ K)
include P N

/-- A source at the model level admits a common tuple on an earlier prefix.
Both the prefix and the tuple belong to the submodel. -/
theorem common (ha : α ∈ Model.height V K)
    (hj : J ∈ b3FinSubsetsIn V (apply S.f α)) (hk : J ∈ K)
    (ht : t ∈ level D.T (Model.height V K)) (hbt : apply S.c α ⊆ t) :
    ∃ s ∈ D.T, s ⊆ t ∧ apply S.c α ⊆ s ∧ dom s ∈ Model.height V K ∧
      ∃ z ∈ D.rows α, z ∈ K ∧ Passes J s z := by
  have hT := P.tree
  have hn : ∃ x, x ∈ K := ⟨_, hT⟩
  have hb := P.node _ ha
  have hr := P.rows _ ha
  let R (β : ZFSet.{u}) := ∀ t ∈ D.T, β ⊆ dom t → apply S.c α ⊆ t →
    ∃ z ∈ D.rows α, Passes J t z
  have hd : BDef K (fun ρ ↦ R (ρ 0)) := by
    unfold R Passes
    simp only [dom_test]
    change BDef K (fun ρ ↦ ∀ t ∈ D.T,
      (∀ i ∈ ρ 0, ∃ p ∈ t, ∃ a ∈ p, ∃ y ∈ a, ZFSet.pair i y ∈ t) →
        (∀ p ∈ apply S.c α, p ∈ t) → ∃ z ∈ D.rows α, ∀ F ∈ J, ZFSet.pair t z ∈ F)
    bdef hn
  have hα := (ZFSet.mem_inter.mp ha).2
  obtain ⟨β, hbk, hb', h⟩ := pick_bounded N (N.aleph1 hT) (R := R) hd (bound S hα hj)
  have hu := union_mem_of_isOrdinal (isOrdinal_aleph1In.mem N.height_mem) ha
    (ZFSet.mem_inter.mpr ⟨hbk, hb'⟩)
  obtain ⟨ht', het⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨s, hs, he, hst⟩ := TreePoset.exists_restrict D.souslin ht'
    (ZFSet.mem_inter.mp hu).2 (by
      rw [het]; exact (isOrdinal_aleph1In.mem N.height_mem).isTransitive _ hu)
  have hbs := TreePoset.subset_of_dom (TreePoset.tree_isFunction D.souslin ht') hbt hst (by
    rw [(ZFSet.mem_sep.mp (S.node hα)).2, he]
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  have hu' : dom s ∈ Model.height V K := he.symm ▸ hu
  have hsk := P.early N hs hu'
  obtain ⟨z, hzk, hz, hp⟩ := pick_bounded N hr (R := Passes J s) (by unfold Passes; bdef hn)
    (h s hs (by rw [he]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hbs)
  exact ⟨s, hs, hst, hbs, hu', z, hz, hzk, hp⟩

end Prepared

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
