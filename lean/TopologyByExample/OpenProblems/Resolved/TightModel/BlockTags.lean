/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.DecideParts

/-!
# Elements of the submodel used in finite reflection

One parameter gives closure under shortening, taking a section,
and choosing a decisive table. The closure under individual entries
is a consequence of bounded elementarity.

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

/-- Tables are uniformly definable. -/
theorem def_tables : Definable2 V (fun U α ↦ U = S.tables α) := by
  have hf := S.families
  unfold tables
  zfdef [D.def_blocks, Deck.def_apply (V := V), def_funcs (V := V)]
  all_goals first
    | exact fun _ h ↦ D.blocks_mem h
    | exact fun _ ha _ hb ↦ apply_mem ha hb

/-- A decisive table for each earlier relation in the submodel. -/
theorem tagged_tables : Tagged V (fun K ↦
    ∀ α ∈ Model.height V K, ∀ R ∈ K, Record D α R → ∃ g ∈ K, S.Chooses α R g) := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hr := D.records_mem
  let L (p g : ZFSet.{u}) := ∃ α ∈ aleph1In V, ∃ R ∈ D.records,
      p = ZFSet.pair α R ∧ S.Chooses α R g
  have hd : Definable2 V L := by
    unfold L Chooses
    zfdef [S.def_tables, D.def_blocks, D.def_part, S.decision_def, Deck.def_apply (V := V)]
    all_goals first
      | exact fun _ ha ↦ D.blocks_mem ha
      | exact fun _ ha ↦ S.tables_mem ha
      | exact fun _ ha _ hb ↦ D.part_mem ha hb
      | exact fun _ ha _ hb ↦ apply_mem ha hb
  apply (Tagged.witness (prod_mem ho hr) hd).imp
  intro θ K N h α ha R hk hR
  obtain ⟨hak, hα⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨g, hg, he⟩ := S.chooses hα hR
  obtain ⟨f, hf, _, _, _, _, hp, h'⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hα, hR.1⟩)
    (N.pair hak hk) ⟨g, hg, α, hα, R, hR.1, rfl, he⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact ⟨f, hf, h'⟩

/-- Access to an entry at an argument in the submodel. -/
theorem table_entry (N : Model V θ K) (hf : f ∈ K) (hg : ZFSet.IsFunc X Y f)
    (hx : x ∈ X) (hk : x ∈ K) : apply f x ∈ K := by
  have hn : ∃ t, t ∈ K := ⟨f, hf⟩
  obtain ⟨p, hp, hp', y, e⟩ : ∃ p ∈ K, p ∈ f ∧ ∃ y, p = ZFSet.pair x y := by
    obtain ⟨p, hp, hp', _, _, y, _, he⟩ := pick_bounded N hf
      (R := fun p ↦ ∃ a ∈ p, ∃ y ∈ a, p = ZFSet.pair x y) (by bdef hn)
      ⟨_, CohenSymmetry.graph hg hx, _, ZFSet.mem_pair.mpr (.inr rfl),
        _, ZFSet.mem_pair.mpr (.inr rfl), rfl⟩
    exact ⟨p, hp, hp', y, he⟩
  subst p
  rw [apply_eq_of_mem (isFunction_of_isFunc hg) hp']
  exact (N.unpair hp).2

/-- Closure properties used to shorten a relation in the submodel. -/
structure Equipped (K : ZFSet.{u}) : Prop extends S.Prepared K where
  /-- The model contains countable witnesses for closure membership. -/
  supports : D.Supported K
  /-- Shortened relations belong to the model. -/
  shorter : ∀ α ∈ Model.height V K, ∀ R ∈ K, Record D α R → S.shorter α R ∈ K
  /-- Sections at finite sets in the model belong to it. -/
  part : ∀ α ∈ Model.height V K, ∀ R ∈ K, Record D α R →
    ∀ X ∈ D.blocks α, X ∈ K → D.part R X ∈ K
  /-- A decisive table can be chosen within the model. -/
  choose : ∀ α ∈ Model.height V K, ∀ R ∈ K, Record D α R → ∃ g ∈ K, S.Chooses α R g

/-- The entire package can be imposed by one tag. -/
theorem tagged_equipped : Tagged V S.Equipped := by
  have h₁ := Tagged.binary (aleph1In_mem (M := V)) D.records_mem S.def_shorter
  have h₂ := Tagged.binary D.records_mem (b3FinSubsetsIn_mem D.partials_mem) D.def_part
  apply ((((S.tagged_prepared.both D.tagged_supported).both h₁).both h₂).both S.tagged_tables).imp
  rintro θ K N ⟨⟨⟨⟨hp, hs⟩, h₁⟩, h₂⟩, hc⟩
  refine ⟨hp, hs, ?_, ?_, hc⟩
  · intro α ha R hk hr
    obtain ⟨hak, hα⟩ := ZFSet.mem_inter.mp ha
    exact h₁ _ hα hak _ hr.1 hk (S.shorter_mem (N.trans hak) (N.trans hk))
  intro α ha R hk hr X hx hxk
  exact h₂ _ hr.1 hk _ (D.block_sub (ZFSet.mem_inter.mp ha).2 hx) hxk
    (D.part_mem (N.trans hk) (N.trans hxk))

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
