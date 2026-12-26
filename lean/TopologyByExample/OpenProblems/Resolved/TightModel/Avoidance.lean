/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.AvoidTest

/-!
# A coherent choice of families containing the avoidance tests

Finite noncoverage gives centredness of the initial requirements.
Their lifts constrain the row read at every higher level.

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

/-- Every finite set of basic opens can be avoided densely. -/
def Escapes :=
  ∀ t ∈ D.T, ∀ A ∈ b3FinSubsetsIn V D.I,
    ∃ d ∈ D.T, t ⊆ d ∧ ∃ x ∈ D.Y, ∀ i ∈ A, D.Miss d x i

/-- There must be a point if even the empty cover can be avoided. -/
theorem has_point (he : D.Escapes) : ∃ x, x ∈ D.Y := by
  have h : ∅ ∈ b3FinSubsetsIn V D.I := (mem_b3FinSubsetsIn D.opens).mpr
    ⟨empty_mem _, ZFSet.empty_subset _, isFiniteIn_empty⟩
  obtain ⟨_, _, _, x, hx, -⟩ := he _ (ZFSet.mem_sep.mp D.root).1 ∅ h
  exact ⟨x, hx⟩

/-- The ground graph of the tests indexed by basic opens. -/
theorem def_avoid : Definable2 V (fun F i ↦ F = D.avoid i) := by
  have ht := D.tree
  have hr := D.incidences
  have hz := D.rows_mem (D.ht_level D.root)
  have h : DefinablePred V (fun ρ ↦ ∀ p ∈ V, p ∈ ρ 0 ↔
      ∃ t ∈ D.T, ∃ z ∈ D.rows ∅, p = ZFSet.pair t z ∧ D.Miss t (apply z ∅) (ρ 1)) := by
    unfold Miss Hit
    zfdef [Deck.def_apply (V := V)]
    exact fun _ ha _ hb ↦ apply_mem ha hb
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← equal_ground (hv 0) (D.avoid_mem (hv 1))]
  refine forall_congr' fun p ↦ forall_congr' fun _ ↦ iff_congr Iff.rfl ?_
  unfold avoid relation
  refine ⟨?_, fun h ↦ (ZFSet.mem_sep.mp h).2⟩
  rintro ⟨t, ht, z, hz, rfl, h⟩
  exact mem_relation.mpr ⟨ht, hz, h⟩

/-- Maximality at the first level subject to finite avoidance. -/
theorem initial (he : D.Escapes) (hb : b ∈ V) :
    ∃ L, D.Full (level D.T ∅) b L ∧ ∀ i ∈ D.I, D.avoid i ∈ L := by
  have hl := level_mem D.tree (D.ht_level D.root)
  have ht := D.tests_mem hl hb
  have hi := D.opens
  let X := ZFSet.sep (fun F ↦ ∃ i ∈ D.I, F = D.avoid i) (D.tests (level D.T ∅) b)
  have hx : X ∈ V := sep_mem_of_definable (by zfdef [D.def_avoid]) ht
  have hs : Centered.Safe V (D.tests (level D.T ∅) b) (D.Frequent (level D.T ∅) b) X := by
    intro J hj hsub t ht' _
    let I := {x | x ∈ J}
    have : Finite I := ((mem_finSubsetsIn_iff ht).mp hj).2.to_subtype
    choose j hji hjx using fun x : I ↦ (ZFSet.mem_sep.mp (hsub x.property)).2
    have ha : ZFSet.range j ∈ b3FinSubsetsIn V D.I := by
      refine (mem_finSubsetsIn_iff hi).mpr ⟨?_, (Set.finite_univ.image j).subset ?_⟩
      · intro i h
        obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp h
        exact hji x
      intro i h
      obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp h
      exact ⟨x, Set.mem_univ _, rfl⟩
    obtain ⟨d, hd, htd, y, hy, hh⟩ := he _ ht' _ ha
    obtain ⟨z, hz, hg⟩ := D.constant_row (D.ht_level D.root) hy
    refine ⟨d, hd, htd, z, hz, fun F hf ↦ ?_⟩
    let i : I := ⟨F, hf⟩
    change ZFSet.pair d z ∈ i.val
    rw [hjx i, avoid, mem_relation, hg _ D.root]
    exact ⟨hd, hz, hh _ (ZFSet.mem_range.mpr ⟨i, rfl⟩)⟩
  obtain ⟨L, hsub, hh⟩ := D.full_exists hl hb hx ZFSet.sep_subset hs
  exact ⟨L, hh, fun i h ↦ hsub (ZFSet.mem_sep.mpr ⟨D.avoid_test h b, i, h, rfl⟩)⟩

/-- A choice of maximal families with all avoidance tests at the first level. -/
structure Filters where
  /-- Reference nodes. -/
  c : ZFSet.{u}
  /-- The sequence of families. -/
  f : ZFSet.{u}
  /-- The reference sequence belongs to the model. -/
  nodes : c ∈ V
  /-- The sequence of families belongs to the model. -/
  families : f ∈ V
  /-- Maximality and coherence hold up to the first uncountable ordinal. -/
  coherent : D.Earlier (aleph1In V) c f
  /-- Avoidance constraints. -/
  escapes : ∀ i ∈ D.I, D.avoid i ∈ apply f ∅

/-- Assemble all the level families, including the initial choice. -/
theorem filters (hm : Merging D.T) (he : D.Escapes) : Nonempty D.Filters := by
  obtain ⟨y, hy⟩ := D.has_point he
  obtain ⟨c, hc, hn⟩ := D.reference
  obtain ⟨L, hl, hi⟩ := D.initial he (apply_mem hc (empty_mem _))
  obtain ⟨f, hf, hh, heq⟩ := D.families hm hy hc hn hl
  exact ⟨c, f, hc, hf, hh, fun i h ↦ heq.symm ▸ hi i h⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
