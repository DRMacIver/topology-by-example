/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Threads.Order
public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Retaining old conditions in a new presentation

Include the old points literally and add a tagged copy of every point
of the target. The order is pulled back along the decoding map.
No choice of representatives enters the forcing construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureThreads

open TransitiveModel CaptureCuts

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r s t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

variable {π : ZFSet.{u} → ZFSet.{u}}

/-- The new tag has not been used by an old condition. -/
def Fresh (A i : ZFSet.{u}) : Prop := ∀ x, ZFSet.pair i x ∉ A

/-- Adjoin a tagged copy of the target. -/
def adjoin (A B i : ZFSet.{u}) := A ∪ ZFSet.prod {i} B

/-- An old point comes with its given interpretation, and a new point
with its recorded interpretation. -/
def Link (A i : ZFSet.{u}) (π : ZFSet.{u} → ZFSet.{u}) (x y : ZFSet.{u}) : Prop :=
  (x ∈ A ∧ y = π x) ∨ x = ZFSet.pair i y

/-- The assumptions needed to make the new presentation. -/
structure Tags (P Q : ForcingPoset V) (i : ZFSet.{u}) (π : ZFSet.{u} → ZFSet.{u}) : Prop where
  /-- An internal tag. -/
  mem : i ∈ V
  /-- The two parts of the union are disjoint. -/
  fresh : Fresh P.P i
  /-- An internal interpretation on the old part. -/
  graph : Definable2 V fun p a ↦ p ∈ P.P ∧ a = π p
  /-- Values in the new order. -/
  map : ∀ ⦃p⦄, p ∈ P.P → π p ∈ Q.P
  /-- The old top is retained. -/
  top : π P.one = Q.one

namespace Tags

variable (h : Tags P Q i π)

omit h in
/-- Membership in the new order. -/
theorem mem_adjoin : p ∈ adjoin A B i ↔ p ∈ A ∨ ∃ a ∈ B, p = ZFSet.pair i a := by
  simp only [adjoin, ZFSet.mem_union, ZFSet.mem_prod, ZFSet.mem_singleton, exists_eq_left]

include h

/-- The underlying set belongs to the ground model. -/
theorem points : adjoin P.P Q.P i ∈ V :=
  union_mem P.P_mem (prod_mem (singleton_mem h.mem) Q.P_mem)

/-- Interpretation of any point is definable. -/
theorem link : Definable2 V (Link P.P i π) := by
  have hi := h.mem
  unfold Link
  zfdef [h.graph]

/-- Interpretation is single valued. -/
theorem unique (ha : Link P.P i π p a) (hb : Link P.P i π p b) : a = b := by
  rcases ha with ⟨hp, rfl⟩ | rfl <;> rcases hb with ⟨hp', rfl⟩ | he
  · rfl
  · exact (h.fresh b (he ▸ hp)).elim
  · exact (h.fresh _ hp').elim
  · exact (ZFSet.pair_inj.mp he).2

/-- All points have an interpretation. -/
theorem exists_link (hp : p ∈ adjoin P.P Q.P i) : ∃ a ∈ Q.P, Link P.P i π p a := by
  rcases mem_adjoin.mp hp with hp | ⟨a, ha, rfl⟩
  · exact ⟨_, h.map hp, .inl ⟨hp, rfl⟩⟩
  · exact ⟨_, ha, .inr rfl⟩

open Classical in
/-- The interpretation map, extended by the top outside its domain. -/
def read (p : ZFSet.{u}) := if hp : p ∈ adjoin P.P Q.P i then
  (h.exists_link hp).choose else Q.one

/-- The interpretation map takes values in the target. -/
theorem read_mem (hp : p ∈ adjoin P.P Q.P i) : h.read p ∈ Q.P := by
  rw [read, dite_eq_left hp]
  exact (h.exists_link hp).choose_spec.1

/-- Characterization of the interpretation on the domain. -/
theorem read_iff (hp : p ∈ adjoin P.P Q.P i) : a = h.read p ↔ Link P.P i π p a := by
  rw [read, dite_eq_left hp]
  have hx := (h.exists_link hp).choose_spec.2
  exact ⟨fun he ↦ he.symm ▸ hx, fun hv ↦ h.unique hv hx⟩

/-- The graph of the decoding function. -/
theorem def_read : Definable2 V fun p a ↦ p ∈ adjoin P.P Q.P i ∧ a = h.read p := by
  have hp := h.points
  have hd : Definable2 V fun p a ↦ p ∈ adjoin P.P Q.P i ∧ Link P.P i π p a := by
    zfdef [h.link]
  exact hd.of_iff fun _ _ ↦ and_congr_right fun hx ↦ (h.read_iff hx).symm

/-- An old point maps to its given image. -/
theorem read_old (hp : p ∈ P.P) : h.read p = π p :=
  ((h.read_iff (mem_adjoin.mpr (.inl hp))).mpr (.inl ⟨hp, rfl⟩)).symm

/-- Every new point has a tagged representative. -/
theorem read_new (ha : a ∈ Q.P) : h.read (ZFSet.pair i a) = a :=
  ((h.read_iff (mem_adjoin.mpr (.inr ⟨_, ha, rfl⟩))).mpr (.inr rfl)).symm

/-- The relation on the enlarged set. -/
def Compare (_ : Tags P Q i π) (p q : ZFSet.{u}) : Prop :=
  ∃ a ∈ Q.P, ∃ b ∈ Q.P, Link P.P i π p a ∧ Link P.P i π q b ∧ Q.Le a b

/-- Characterization of comparison on the domain. -/
theorem compare_iff (hp : p ∈ adjoin P.P Q.P i) (hq : q ∈ adjoin P.P Q.P i) :
    h.Compare p q ↔ Q.Le (h.read p) (h.read q) := by
  refine ⟨?_, fun hl ↦ ⟨_, h.read_mem hp, _, h.read_mem hq,
    (h.read_iff hp).mp rfl, (h.read_iff hq).mp rfl, hl⟩⟩
  rintro ⟨a, -, b, -, hx, hy, hl⟩
  rwa [← (h.read_iff hp).mpr hx, ← (h.read_iff hq).mpr hy]

/-- The enlarged presentation retains the old greatest element. -/
def poset : ForcingPoset V where
  P := adjoin P.P Q.P i
  le := ZFSet.pairSep h.Compare (adjoin P.P Q.P i) (adjoin P.P Q.P i)
  one := P.one
  P_mem := h.points
  le_mem := by
    have hq := Q.P_mem
    exact pairSep_mem (by unfold Compare; zfdef [h.link, definable_le Q]) h.points h.points
  one_mem := P.one_mem
  one_mem_P := mem_adjoin.mpr (.inl P.one_mem_P)
  le_subset := Filling.pairSep_subset
  le_refl := fun _ hp ↦ pair_mem_pairSep.mpr
    ⟨hp, hp, (h.compare_iff hp hp).mpr (.refl (h.read_mem hp))⟩
  le_trans := by
    intro p q r hv hw
    obtain ⟨hp, hq, hv⟩ := pair_mem_pairSep.mp hv
    obtain ⟨-, hr, hw⟩ := pair_mem_pairSep.mp hw
    exact pair_mem_pairSep.mpr ⟨hp, hr, (h.compare_iff hp hr).mpr
      (((h.compare_iff hp hq).mp hv).trans ((h.compare_iff hq hr).mp hw))⟩
  le_one := by
    intro p hp
    have ho : P.one ∈ adjoin P.P Q.P i := mem_adjoin.mpr (.inl P.one_mem_P)
    refine pair_mem_pairSep.mpr ⟨hp, ho, (h.compare_iff hp ho).mpr ?_⟩
    rw [h.read_old P.one_mem_P, h.top]
    exact Q.le_one _ (h.read_mem hp)

end Tags

end TopologyByExample.Forcing.CaptureThreads
