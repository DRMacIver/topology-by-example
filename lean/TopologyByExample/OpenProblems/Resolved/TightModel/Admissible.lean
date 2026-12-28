/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Settled

/-!
# Admissible labels and master choices

An admissible label has a node deciding the earlier memberships.
Its row avoids all earlier indexed basic opens. The chosen master
row satisfies the avoidance requirement.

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

variable (I₀ : Index V D.allRows)

/-- The earlier basic opens are avoided on the row. -/
def Clears (δ z : ZFSet.{u}) := ∀ w ∈ level D.T δ, ∀ i ∈ D.I, i ∈ δ → D.Miss w (apply z w) i

/-- Labels allowed independently of the tables of their children. -/
def allowed := ZFSet.sep (fun l ↦ D.CompleteAt I₀ (left l) (point l) ∧
  D.Clears (left l) (line l)) D.cards

/-- Definability of the avoidance requirement. -/
theorem clears_def : Definable2 V D.Clears := by
  have ht := D.tree
  have hi := D.opens
  have hr := D.incidences
  unfold Clears Miss Hit
  zfdef [D.def_level, Deck.def_apply (V := V)]
  all_goals first | exact fun _ ha ↦ D.level_at ha | exact fun _ ha _ hb ↦ apply_mem ha hb

/-- The permitted labels form a ground set. -/
theorem allowed_mem : D.allowed I₀ ∈ V := by
  apply sep_mem_of_definable _ D.cards_mem
  unfold line point
  zfdef [D.complete_def I₀, D.clears_def, Kit.fst_def (V := V), Kit.snd_def (V := V)]
  all_goals first | exact fun _ ha ↦ (closed ha).1 | exact fun _ ha ↦ (closed ha).2

/-- Label membership. -/
theorem mem_allowed : l ∈ D.allowed I₀ ↔ l ∈ D.cards ∧
    D.CompleteAt I₀ (left l) (point l) ∧ D.Clears (left l) (line l) :=
  ZFSet.mem_sep

/-- At least one card is available if there is a point. -/
theorem some_card (hy : y ∈ D.Y) : ∃ l, l ∈ D.cards := by
  have hz := D.ht_level D.root
  have hw := level_mem D.tree hz
  have hv := trans D.names hy
  obtain ⟨f, hf, hF, _⟩ := Singular.select_rel hw D.names
    (R := fun _ x ↦ x = y) (by zfdef) (fun _ _ ↦ ⟨_, hy, rfl⟩)
  exact ⟨_, D.card hz ((mem_funsIn hw D.names).mpr ⟨hf, hF⟩) (ZFSet.mem_sep.mp D.root).1⟩

/-- The index set of opens is inhabited. -/
theorem some_index (hs : D.Supplies) (hy : y ∈ D.Y) : ∃ i, i ∈ D.I := by
  obtain ⟨β, hb, h⟩ := hs y hy
  obtain ⟨t, ht⟩ := level_nonempty D.tree D.souslin hb
  obtain ⟨ht, he⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨i, hi, _⟩ := h t ht (by rw [he])
  exact ⟨i, hi⟩

namespace Filters

variable {D} (S : D.Filters)

/-- At least one table is available. -/
theorem some_table : ∃ p, p ∈ S.stock := by
  have h₀ := D.ht_level D.root
  have hr : Record D ∅ ∅ := by
    refine ⟨(mem_powersetIn (prod_mem D.tree (b3FinSubsetsIn_mem D.partials_mem))).mpr
      ⟨empty_mem _, ZFSet.empty_subset _⟩, fun _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨g, _, hg, _⟩ := S.chooses h₀ hr
  exact ⟨_, S.mem_stock.mpr ⟨∅, h₀, g, hg, rfl⟩⟩

/-- The master row passes the avoidance requirement of the label. -/
theorem clears (hm : Merging D.T) (N : Model V θ K)
    (hp : S.Prepared K) (hz : S.Master K z) : D.Clears (Model.height V K) z := by
  intro w hw i hi h
  have h₀ := zero_early N hp.tree
  exact S.avoids hm hz.1 h₀ hw hi (hz.2 _ h₀ w hw _ (S.escapes i hi)
    (hp.avoid i hi (ZFSet.mem_inter.mp h).1))

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
