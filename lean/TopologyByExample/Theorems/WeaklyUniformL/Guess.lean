/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Labels

/-!
# Simultaneous guesses of finite responses

A query gives two finite sets of labels and a bound on heights. At a
correct stage, every query below that stage gets the right answer there,
and all its labels are below the stage as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof
open Cardinal Order

/-- Two finite sets followed by a bound on heights. -/
abbrev Query := (Packet × Packet) × Stage

/-- The two finite arguments of a query are contained in the given set. -/
def fits (q : Query) (S : Set Label) : Prop :=
  q.1.1.val ⊆ S ∧ q.1.2.val ⊆ S

theorem fits_countable {S : Set Label} {T : Set Stage}
    (hs : S.Countable) (ht : T.Countable) :
    {q : Query | fits q S ∧ q.2 ∈ T}.Countable := by
  have hp := packets_countable hs
  exact (hp.prod hp).prod ht

/-- Correctness at an initial segment. -/
def Correct (F G : Query → Packet) (a : Stage) : Prop :=
  (Iio a).Nonempty ∧ ∀ q, fits q (below a) → q.2 < a →
    F q = G q ∧ (F q).val ⊆ below a

theorem packet_size : #Packet ≤ ℵ₁ := by
  have hs : #Label = ℵ₁ := by
    rw [Label, ← mul_def, stages, mk_nat, mul_eq_left aleph0_lt_aleph_one.le
      aleph0_lt_aleph_one.le aleph0_pos.ne']
  have : Infinite Label := infinite_iff.mpr (aleph0_lt_aleph_one.le.trans_eq hs.symm)
  let e (s : Packet) := s.property.toFinset
  have hi : Function.Injective e := by
    intro s t he
    apply Subtype.ext
    apply Set.ext
    intro x
    simpa only [e, Set.Finite.mem_toFinset] using
      (congrArg (fun z : Finset Label ↦ x ∈ z) he).to_iff
  exact (mk_le_of_injective hi).trans_eq ((mk_finset_of_infinite _).trans hs)

theorem query_size : #Query ≤ ℵ₁ := by
  rw [Query, ← mul_def, ← mul_def, stages]
  have h := aleph0_lt_aleph_one.le
  exact mul_le_of_le h (mul_le_of_le h packet_size packet_size) le_rfl

theorem guess (h : DiamondOn (Set.univ : Set Stage)) :
    ∃ G : Stage → Query → Packet, ∀ F, ∃ a, Correct F (G a) a := by
  classical
  have : Nonempty Packet := ⟨⟨∅, finite_empty⟩⟩
  have : Nonempty Stage := mk_ne_zero_iff.mp (stages.trans_ne
    (aleph0_pos.trans aleph0_lt_aleph_one).ne')
  have : Nonempty Query := inferInstance
  obtain ⟨e⟩ : Nonempty (Query ↪ Stage) := query_size.trans_eq stages.symm
  obtain ⟨v⟩ : Nonempty (Packet ↪ Stage) := packet_size.trans_eq stages.symm
  obtain ⟨g, hg⟩ := h
  let G (a : Stage) (q : Query) := Function.invFun v
    (if h : e q < a then g a ⟨e q, h⟩ else e q)
  refine ⟨G, fun F ↦ ?_⟩
  let A (i : Stage) := {q : Query | fits q (through i) ∧ q.2 ∈ Iic i}
  let B i := ⋃ q ∈ A i, insert (e q) (Prod.fst '' (F q).val)
  have hb (i) : (B i).Countable :=
    (fits_countable (through_countable i) (countable_Iic i)).biUnion
      fun q _ ↦ ((F q).property.image _).countable.insert _
  obtain ⟨C, hc, he⟩ := DiamondCovers.Cover.closed_club B hb
  have hn : ℵ₀ < cof Stage := by rw [cof_stage]; exact aleph0_lt_aleph_one
  let b : Stage := Classical.arbitrary _
  let f (i : Stage) := v (F (Function.invFun e i))
  obtain ⟨a, ⟨_, ha⟩, haC, hba⟩ := hg f (hc.inter hn.ne' (isClub_Ioi b))
  have hne : (Iio a).Nonempty := ⟨b, hba⟩
  refine ⟨a, hne, fun q hq hqa ↦ ?_⟩
  obtain ⟨i, hi, hs⟩ := finite_bound (q.1.1.property.union q.1.2.property)
    (union_subset hq.1 hq.2) hne
  have hA : q ∈ A (max i q.2) := by
    have ht := hs.trans (through_mono (le_max_left i q.2))
    exact ⟨⟨subset_union_left.trans ht, subset_union_right.trans ht⟩, le_max_right i q.2⟩
  have hl (z) (hz : z ∈ insert (e q) (Prod.fst '' (F q).val)) : z < a :=
    he a haC _ (max_lt hi hqa) (mem_iUnion₂.mpr ⟨q, hA, hz⟩)
  have hidx := hl _ (mem_insert _ _)
  refine ⟨?_, fun p hp ↦ hl _ (.inr (mem_image_of_mem _ hp))⟩
  have heq : f (e q) = g a ⟨e q, hidx⟩ := ha ⟨e q, hidx⟩
  simp only [G, dite_eq_left hidx, ← heq, f, Function.leftInverse_invFun e.injective q,
    Function.leftInverse_invFun v.injective (F q)]

end TopologyByExample.WeaklyUniformL
