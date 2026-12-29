/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Arrows
public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Statement
public import TopologyByExample.Forcing.Principles.CantorTrees

/-!
# Realizing a countable set of directed edges

A list of requirements having no opposite pair can be realized by
putting ones at the corresponding positions and zeros on their
transposes. The resulting partial function has countable domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.DowkerFilter.Internal

open Set Function Cardinal TransitiveModel FarRelationRows CantorTree

/-- The universe in which the matrix is decoded. -/
abbrev V := (univ : Set ZFSet.{0})

variable {T I S : Type} {L X F : ZFSet.{0}}

theorem cnt_mem (c : UniverseCode T X) {A : Set T} (ha : A.Countable) :
    c.subsetCode A ∈ cntSubsetsIn V X :=
  (mem_cntSubsetsIn (mem_univ _)).mpr ⟨mem_univ _, c.subsetCode_subset A, c.countable_iff.mpr ha⟩

theorem decode_cnt (c : UniverseCode T X) {A : ZFSet.{0}} (ha : A ∈ cntSubsetsIn V X) :
    ∃ B : Set T, B.Countable ∧ c.subsetCode B = A := by
  obtain ⟨-, hs, hc⟩ := (mem_cntSubsetsIn (mem_univ _)).mp ha
  exact ⟨c.preim A, c.countable_iff.mp (by rwa [c.subsetCode_preim hs]), c.subsetCode_preim hs⟩

variable (c : UniverseCode I L) (r : UniverseCode S (aleph2In V))

/-- The code of a triple consisting of a label and the two endpoints. -/
abbrev slots : UniverseCode ((I × S) × S) (keys L (aleph2In V)) := (c.pairs r).pairs r

/-- The directed graphs on the vertex set. -/
def edge (F : ZFSet.{0}) (l : I × S) (x : S) := Fires F ((c.pairs r).enc l) (r.enc x)

theorem edge_iff {l : I × S} {x : S} :
    edge c r F l x ↔ ZFSet.pair ((slots c r).enc (l, x)) (zfNat 1) ∈ F ∧
      ZFSet.pair ((slots c r).enc (flip (l, x))) (zfNat 0) ∈ F := by
  unfold edge Fires
  change (_ ∧ ZFSet.pair (ZFSet.pair (ZFSet.pair (fst (ZFSet.pair _ _)) _)
    (snd (ZFSet.pair _ _))) _ ∈ F) ↔ _
  rw [fst_pair, snd_pair]
  rfl

theorem asymmetric (hf : IsFunction F) (i : I) (x y : S)
    (h : edge c r F (i, x) y) : ¬ edge c r F (i, y) x :=
  fun h' ↦ zfNat_one_ne_empty
    (hf.2 _ _ _ ((edge_iff c r).mp h').1 ((edge_iff c r).mp h).2)

theorem pattern {A E C : Set ((I × S) × S)} (ha : A.Countable)
    (hf : ∀ p ∈ A, flip p ∉ A ∧ Fresh E p ∧ Fresh C p) :
    ∃ q ∈ cntPartialFunsIn V (keys L (aleph2In V)) (zfNat 2),
      Avoids q ((slots c r).subsetCode E) ((slots c r).subsetCode C) ∧
      ∀ p ∈ A, edge c r q p.1 p.2 := by
  classical
  let k := slots c r
  let D := A ∪ flip '' A
  let f : (I × S) × S → Bool := fun p ↦ decide (p ∈ A)
  let q := restrict (k.graph alphabet f) (k.subsetCode D)
  have hq := k.isFunc_graph alphabet f
  have hq' : ZFSet.IsFunc (k.subsetCode D) (zfNat 2) q :=
    isFunc_restrict_of_subset hq (k.subsetCode_subset D)
  have hd := dom_eq_of_isFunc hq'
  refine ⟨q, (mem_cntPartialFunsIn (mem_univ _) (mem_univ _)).mpr
    ⟨mem_univ _, fun _ h ↦ hq.1 (mem_restrict.mp h).1, isFunction_of_isFunc hq', ?_⟩, ?_, ?_⟩
  · rw [hd]
    exact k.countable_iff.mpr (ha.union (ha.image flip))
  · intro z hz
    rw [hd] at hz
    obtain ⟨p, hp, rfl⟩ := k.mem_subsetCode.mp hz
    rw [k.enc_mem, k.enc_mem]
    rcases hp with hp | ⟨p, hp, rfl⟩
    · exact ⟨(hf p hp).2.1.1, (hf p hp).2.2.1⟩
    · exact ⟨(hf p hp).2.1.2, (hf p hp).2.2.2⟩
  · intro p hp
    apply (edge_iff c r).mpr
    refine ⟨pair_mem_restrict.mpr ⟨?_, k.enc_mem.mpr (.inl hp)⟩,
      pair_mem_restrict.mpr ⟨?_, k.enc_mem.mpr (.inr (mem_image_of_mem flip hp))⟩⟩
    · exact (k.pair_mem_graph alphabet (f := f) (a := p) (b := true)).mpr (by simp [f, hp])
    · exact (k.pair_mem_graph alphabet (f := f) (a := flip p) (b := false)).mpr
        (by simp [f, (hf p hp).1])

end TopologyByExample.Forcing.DowkerFilter.Internal
