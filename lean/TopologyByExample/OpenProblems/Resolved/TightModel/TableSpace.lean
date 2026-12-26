/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TableIso

/-!
# Coding tables together with their levels

The spaces are bounded by common powersets. At a cut only tables
whose level is strictly below the cut impose a constraint.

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

variable (I₀ : Index V D.allRows)

/-- One upper bound on all the tables, independent of level. -/
abbrev tableBound (D : Chart V) :=
  powersetIn V (ZFSet.prod (b3FinSubsetsIn V D.partials) D.relations)

/-- All admissible table codes. -/
def stock :=
  ZFSet.sep (fun p ↦ ∃ α ∈ aleph1In V, ∃ g ∈ S.tables α, p = ZFSet.pair α g)
    (ZFSet.prod (aleph1In V) (tableBound D))

/-- The table codes form a ground set. -/
theorem stock_mem : S.stock ∈ V := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  apply sep_mem_of_definable _
    (prod_mem ho (powersetIn_mem (prod_mem (b3FinSubsetsIn_mem D.partials_mem) D.relations_mem)))
  zfdef [S.def_tables]
  exact fun _ h ↦ S.tables_mem h

/-- The function property of a table. -/
theorem table_func (ha : α ∈ aleph1In V) (hg : g ∈ S.tables α) :
    ZFSet.IsFunc (D.blocks α) (apply S.f α) g :=
  ((mem_funsIn (D.blocks_mem (trans aleph1In_mem ha)) (S.full ha).mem).mp hg).2

/-- Membership of a coded table. -/
theorem mem_stock : p ∈ S.stock ↔
    ∃ α ∈ aleph1In V, ∃ g ∈ S.tables α, p = ZFSet.pair α g := by
  refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, ?_⟩
  rintro ⟨α, ha, g, hg, rfl⟩
  have hv := trans (S.tables_mem (trans aleph1In_mem ha)) hg
  have hsub : apply S.f α ⊆ D.relations :=
    ((mem_powersetIn D.relations_mem).mp (D.full_option ha (S.full ha))).2
  refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha,
    (mem_powersetIn (prod_mem (b3FinSubsetsIn_mem D.partials_mem) D.relations_mem)).mpr
      ⟨hv, fun p h ↦ ?_⟩⟩, α, ha, g, hg, rfl⟩
  obtain ⟨X, hx, F, hf, rfl⟩ := ZFSet.mem_prod.mp ((S.table_func ha hg).1 h)
  exact ZFSet.pair_mem_prod.mpr ⟨D.block_sub ha hx, hsub hf⟩

/-- Agreement of the low information in the first code with the second. -/
def CopiesTable (δ p q : ZFSet.{u}) :=
  ∀ α ∈ δ, ∀ f ∈ S.tables α, p = ZFSet.pair α f →
    ∃ g ∈ S.tables α, q = ZFSet.pair α g ∧ SameTable I₀ α δ f g

/-- Symmetric agreement on table codes. -/
def Related (δ p q : ZFSet.{u}) :=
  S.CopiesTable I₀ δ p q ∧ S.CopiesTable I₀ δ q p

/-- Requirement at the new row from one earlier table code. -/
def Demands (δ z p : ZFSet.{u}) :=
  ∀ α ∈ δ, ∀ g ∈ S.tables α, p = ZFSet.pair α g → S.Meets I₀ δ z α g

/-- Agreement is transitive in its directed form. -/
theorem copies_trans (hp : S.CopiesTable I₀ δ p q) (hq : S.CopiesTable I₀ δ q r) :
    S.CopiesTable I₀ δ p r := by
  intro α ha f hf h
  obtain ⟨g, hg, hq', hs⟩ := hp α ha f hf h
  obtain ⟨u, hu, hr, ht⟩ := hq α ha g hg hq'
  exact ⟨u, hu, hr, (same_equiv I₀ α δ).trans hs ht⟩

/-- Symmetric trace agreement is an equivalence on all codes. -/
theorem related_equiv (δ : ZFSet.{u}) : Equivalence (S.Related I₀ δ) := by
  have h (p) : S.CopiesTable I₀ δ p p := fun α _ f hf he ↦
    ⟨f, hf, he, (same_equiv I₀ α δ).refl f⟩
  exact ⟨fun p ↦ ⟨h p, h p⟩, fun a ↦ ⟨a.2, a.1⟩, fun a b ↦
    ⟨S.copies_trans I₀ a.1 b.1, S.copies_trans I₀ b.2 a.2⟩⟩

/-- Earlier cuts see only part of the information. -/
theorem copies_drop (h : γ ⊆ δ) (hp : S.CopiesTable I₀ δ p q) :
    S.CopiesTable I₀ γ p q := by
  intro α ha f hf he
  obtain ⟨g, hg, hq, hs⟩ := hp _ (h ha) _ hf he
  exact ⟨g, hg, hq, same_drop I₀ h hs⟩

/-- All demands of the first table are met if those of a matching table are. -/
theorem demands_of_copy (hd : δ ∈ aleph1In V)
    (hp : S.CopiesTable I₀ δ p q) (hq : S.Demands I₀ δ z q) :
    S.Demands I₀ δ z p := by
  intro α ha f hf he
  obtain ⟨g, hg, hq', hs⟩ := hp α ha f hf he
  exact S.transmit I₀ (isOrdinal_aleph1In.isTransitive _ hd ha)
    ((same_equiv I₀ α δ).symm hs) (hq α ha g hg hq')

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
