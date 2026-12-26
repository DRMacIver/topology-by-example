/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Comparisons

/-!
# An array presentation of the finite conditions

The ground relation of compatibility implements precisely the
comparison by children and traces.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
variable {h l c d e v w γ L E F : ZFSet.{u}}

open Parts

namespace Kit

variable (B : Kit V)

/-- Every valid token carries the prescribed tag. -/
theorem to_tagged (hx : x ∈ B.tokens t) : x ∈ B.tagged t := (ZFSet.mem_sep.mp hx).1

variable (ht : t ∈ V)

/-- The concrete comparison witnesses for the level forcing. -/
def copies : Copies (B.deck ht) where
  bound := (B.arrays ht).bound
  kids := (B.arrays ht).kids
  same := B.Agree
  equiv := (B.arrays ht).equiv
  drop := (B.arrays ht).drop
  children := (B.arrays ht).children
  unique := (B.arrays ht).unique
  raw := {x | x ∈ B.tagged t}
  token h := B.to_tagged h
  child _ h := h.2.1
  admit := by
    intro x y δ hx hy hl hd he
    obtain ⟨h, hv, _⟩ := B.decode hx
    have hx' := B.to_tagged hx
    change apply B.b (apply (B.heads t) x) ∈ δ at hl
    rw [B.head_eq hx'] at hl
    have hv' : y ∈ B.tokens t := ZFSet.mem_sep.mpr ⟨hy, B.admit h hv hd hl he.2⟩
    refine ⟨hv', ?_⟩
    change apply (B.heads t) x = apply (B.heads t) y
    rw [B.head_eq hx', B.head_eq hy]
    exact (he.2 ∅ ZFSet.omega_zero).1
  link hx hy := ⟨fun h ↦ (Chart.mem_relation.mp h).2.2,
    fun h ↦ Chart.mem_relation.mpr ⟨hx, hy, h⟩⟩

/-- Compute the label of a valid token. -/
theorem deck_label (hx : x ∈ (B.deck ht).X) : (B.deck ht).label x = lab (right x) :=
  B.head_eq (B.to_tagged hx)

/-- Compute its height. -/
theorem deck_height (hx : x ∈ (B.deck ht).X) : (B.deck ht).ht x = left (lab (right x)) := by
  unfold Deck.ht
  rw [B.deck_label ht hx]
  exact B.height_eq (B.label (B.decode hx).1)

/-- The label of an entry belongs to the label space. -/
theorem deck_member (hx : x ∈ (B.deck ht).X) : (B.deck ht).label x ∈ B.L := by
  rw [B.deck_label ht hx]
  exact B.label (B.decode hx).1

/-- Decode the height from the label. -/
theorem ht_eq (hx : x ∈ (B.deck ht).X) : (B.deck ht).ht x = left ((B.deck ht).label x) :=
  B.height_eq (B.deck_member ht hx)

/-- Compute the bound on a valid token. -/
theorem deck_bound (x : ZFSet.{u}) : (B.copies ht).bound x = apply B.b ((B.deck ht).label x) :=
  rfl

/-- The label test is met at every child. -/
theorem passes (hx : x ∈ (B.deck ht).X) (ha : a ∈ (B.copies ht).kids x) :
    B.pass ((B.deck ht).label x) (tab (right a)) := by
  rw [B.deck_label ht hx]
  exact (B.decode hx).2.1.2 _ (B.read ha.2.1).1 ha.2.2

/-- Every child of a comparable lower entry imposes its table on the higher entry. -/
theorem impose (hx : x ∈ (B.deck ht).X) (hy : y ∈ (B.deck ht).X)
    (hl : (B.deck ht).ht x ⊆ (B.deck ht).ht y) (h : (B.deck ht).Link x y)
    (ha : a ∈ (B.copies ht).kids x) : B.pass ((B.deck ht).label y) (tab (right a)) := by
  have hi : (B.copies ht).toArrays.Included ((B.deck ht).ht y) x y := by
    rcases (((B.deck ht).ordinal hx).subset_iff_eq_or_mem ((B.deck ht).ordinal hy)).mp hl
      with he | h'
    · rw [← he]
      exact ((((B.copies ht).link hx hy).mp h).2.2 he).2.1
    exact ((((B.copies ht).link hx hy).mp h).1 h').2.2
  obtain ⟨b, hb, he⟩ := hi _ ha
  apply B.change (B.deck_member ht hy) _ (B.passes ht hy hb)
  rw [← B.ht_eq ht hy]
  exact (B.eqv _).symm (he.2 _ ZFSet.omega_zero).2

end Kit

end TopologyByExample.Forcing.LevelSelection
