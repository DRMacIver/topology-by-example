/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.EmptyBlock

/-!
# Reflection for a block enlarged by one row

The actual last row certifies positivity for its section. After
reflecting the shorter relation, use the master's test on a new
section to obtain an earlier answer.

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

variable {F H J d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight

namespace Filters

variable {D : Chart V} (S : D.Filters) {γ c : ZFSet.{u}}

variable {Q : ZFSet.{u} → Prop}

/-- An actual high row is decisive at all the indicated earlier table entries. -/
def Back (K α t X x : ZFSet.{u}) :=
  ∀ g ∈ S.tables α, g ∈ K → ∀ A, S.Decision α A (apply g X) →
    ZFSet.pair t x ∈ A → S.Pos α A t

/-- The criterion in terms of a high label. -/
theorem back (hm : Merging D.T) (ha : α ∈ γ) (hw : w ∈ level D.T γ)
    (hz : z ∈ D.rows γ) (hx : X ∈ D.blocks α)
    (ht : t ∈ D.T) (hwt : replacePrefix (apply S.c α) w ⊆ t)
    (hs : ∀ g ∈ S.tables α, g ∈ K → ∃ U, S.Satisfied U γ α w (apply g X) z) :
    S.Back K α t X (D.view (level D.T α) w z) := by
  have hα := isOrdinal_aleph1In.isTransitive _ (D.ht_level hw) ha
  intro g hg hk A hd he
  obtain ⟨U, hu⟩ := hs g hg hk
  have hG := ((mem_funsIn (D.blocks_mem (trans aleph1In_mem hα)) (S.full hα).mem).mp hg).2
  exact D.positive_up (S.backwards hm hz ha hw (apply_mem_codomain hG hx) hu hd ht hwt he) hwt

/-- The conclusion for all earlier relations at once. -/
def Sends (K α w t : ZFSet.{u}) (Q : ZFSet.{u} → Prop) (X : ZFSet.{u}) :=
  ∀ R ∈ K, Record D α R → ZFSet.pair t X ∈ R →
    ∃ Y ∈ D.blocks α, Y ∈ K ∧ (∀ x ∈ Y, Q x) ∧ S.EarlierAt K α w R Y

/-- Data held fixed through the induction. -/
structure Setting (θ K α w t z : ZFSet.{u}) (Q : ZFSet.{u} → Prop) : Prop where
  /-- The tree is closed under merging. -/
  merging : Merging D.T
  /-- The submodel. -/
  model : Model V θ K
  /-- Its closure properties. -/
  ready : S.Equipped K
  /-- The source prefix height. -/
  low : α ∈ Model.height V K
  /-- The source at the model cut. -/
  node : w ∈ level D.T (Model.height V K)
  /-- The translated source above the model. -/
  high : t ∈ D.T
  /-- The translated source extends the chosen translated prefix. -/
  path : replacePrefix (apply S.c α) w ⊆ t
  /-- The row at the cut meets every earlier requirement. -/
  master : S.Master K z
  /-- Insertion is tested by an open condition. -/
  test : D.Near (level D.T α) Q
  /-- The distinguished entry passes. -/
  passes : Q (D.view (level D.T α) w z)

namespace Setting

variable {S} (C : S.Setting θ K α w t z Q)
include C

/-- The empty block reflects by the chain condition. -/
theorem empty : S.Sends K α w t Q ∅ := by
  intro R hr h he
  exact ⟨∅, D.empty_block (ZFSet.mem_inter.mp C.low).2,
    (ZFSet.mem_inter.mp (zero_early C.model hr)).1, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    S.earlier_empty C.merging C.model C.ready.toPrepared C.low C.node C.high C.path hr h he⟩

/-- The induction step. -/
theorem add (hx : X ∈ D.blocks α) (hy : y ∈ D.rows α)
    (h : S.Sends K α w t Q X) (hb : S.Back K α t X y) :
    S.Sends K α w t Q (insert y X) := by
  intro R hr hR hr'
  have ha := C.low
  have hα := (ZFSet.mem_inter.mp ha).2
  have hv := C.model.trans hr
  obtain ⟨g, hg, hgt, hd⟩ := C.ready.choose _ ha R hr hR
  have hp := hb g hgt hg _ (hd X hx) ((D.mem_part hα C.high hy).mpr hr')
  have hshort := S.shorter_record hα hv
  obtain ⟨Y, hy', hyk, hq, d, hdt, _, _, hdw, hdy⟩ :=
    h _ (C.ready.shorter _ ha R hr hR) hshort ((S.mem_shorter C.high hx).mpr hp)
  have hpos := (S.mem_shorter C.high hy').mp
    (hshort.2 d hdt t C.high (fun _ h ↦ C.path (hdw h)) Y hy' hdy)
  have hG := ((mem_funsIn (D.blocks_mem (trans aleph1In_mem hα)) (S.full hα).mem).mp hgt).2
  have hsat := C.master.2 α ha w C.node _ (apply_mem_codomain hG hy')
    (table_entry C.model hg hG hy' hyk)
  obtain ⟨x, hx', hxk, hqx, r, hrt, hrd, hbr, hrw, hpx⟩ :=
    S.forwards C.merging C.ready.toPrepared C.model C.ready.supports C.master.1 ha C.node hsat
      (hd Y hy') (D.part_rel hv (C.model.trans hyk)) (C.ready.part _ ha R hr hR Y hy' hyk)
      C.high C.path hpos C.test C.passes
  have hfin := ((mem_finSubsetsIn_iff (D.rows_mem hα)).mp hy').2
  have hsub := C.model.countable_subset hyk
    (isCountableIn_of_isFiniteIn (C.model.trans hyk) (CohenSymmetry.finite_in
      (C.model.trans hyk) hfin))
  refine ⟨_, D.insert_block hα hy' hx', ?_, ?_, r, hrt, hrd, hbr, hrw,
    (D.mem_part hα hrt hx').mp hpx⟩
  · refine C.model.finite_mem hxk ((hfin.insert x).subset fun _ h ↦ ZFSet.mem_insert_iff.mp h) ?_
    intro u hu
    rcases ZFSet.mem_insert_iff.mp hu with rfl | h
    · exact hxk
    exact hsub h
  intro u hu
  rcases ZFSet.mem_insert_iff.mp hu with rfl | h
  · exact hqx
  exact hq _ h

end Setting

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
