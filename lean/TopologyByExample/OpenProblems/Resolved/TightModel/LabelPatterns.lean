/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Paired

/-!
# Testing a pattern by referring only to the underlying order

A witness for compatibility with the old part is a single
condition containing both lists. Label readings can use a
graph on untagged arrays.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
variable {h l c d e v w γ L E F : ZFSet.{u}}

open Parts

namespace Kit

variable (B : Kit V)

/-- Graph for reading untagged arrays. -/
def names := Chart.relation B.raw B.L (fun a l ↦ l = lab a)

/-- The untagged graph is a ground set. -/
theorem names_mem : B.names ∈ V :=
  Chart.relation_mem B.raw_mem B.labels (by zfdef [lab_def (V := V)])

/-- Read one label in a bounded formula with parameters. -/
def Describes (t x l : ZFSet.{u}) :=
  ∃ a ∈ B.raw, x = ZFSet.pair t a ∧ ZFSet.pair a l ∈ B.names

/-- A candidate condition has the indicated pattern and all its
entries above the cut have labels in Y. -/
def Matches (t A r α p Y : ZFSet.{u}) :=
  (∃ q ∈ A, (∀ x ∈ p, x ∈ q) ∧ (∀ x ∈ r, x ∈ q)) ∧
  (∀ x ∈ r, ∃ y ∈ p, ∃ l ∈ B.L, B.Describes t x l ∧ B.Describes t y l) ∧
  ∀ x ∈ p, ∃ l ∈ B.L, B.Describes t x l ∧
    ∃ δ ∈ aleph1In V, ZFSet.pair l δ ∈ B.heights ∧
      ((∀ i ∈ δ, i ∈ α) → ∃ y ∈ r, B.Describes t y l) ∧ ((¬ ∀ i ∈ δ, i ∈ α) → l ∈ Y)

variable (ht : t ∈ V)

/-- The bounded test recovers the actual label. -/
theorem describes (hx : x ∈ (B.deck ht).X) :
    B.Describes t x l ↔ (B.deck ht).label x = l := by
  rw [B.deck_label ht hx]
  constructor
  · rintro ⟨a, _, rfl, ha⟩
    rw [right_pair]
    exact (Chart.mem_relation.mp ha).2.2.symm
  rintro rfl
  obtain ⟨ha, _, he⟩ := B.decode hx
  exact ⟨_, ha, he, Chart.mem_relation.mpr ⟨ha, B.label ha, rfl⟩⟩

/-- The height listed in the graph is the actual height. -/
theorem graph_height (hx : x ∈ (B.deck ht).X) :
    ZFSet.pair ((B.deck ht).label x) ((B.deck ht).ht x) ∈ B.heights :=
  Chart.mem_relation.mpr ⟨B.deck_member ht hx, (B.deck ht).countable _ hx, B.ht_eq ht hx⟩

/-- Exact interpretation of the bounded pattern test. -/
theorem matches_iff (hp : p ∈ (B.deck ht).lists) (hr : r ∈ (B.deck ht).lists) :
    B.Matches t (B.deck ht).lists r α p Y ↔ Copies.Pattern (B.deck ht) r α p ∧
      ∀ x ∈ p, ¬ (B.deck ht).ht x ⊆ α → (B.deck ht).label x ∈ Y := by
  let D := B.deck ht
  constructor
  · rintro ⟨⟨q, hq, h₁, h₂⟩, hk, hi⟩
    have hu (x) (hx : x ∈ p) :
        (D.ht x ⊆ α → ∃ y ∈ r, D.label y = D.label x) ∧
        (¬ D.ht x ⊆ α → D.label x ∈ Y) := by
      obtain ⟨l, _, he, δ, _, hd, h, h'⟩ := hi x hx
      have hxe := (B.describes ht (D.entry hp hx)).mp he
      subst l
      have hde : δ = D.ht x := (Chart.mem_relation.mp hd).2.2.trans
        (B.ht_eq ht (D.entry hp hx)).symm
      subst δ
      refine ⟨fun hl ↦ ?_, fun hn ↦ h' (fun h ↦ hn fun i ↦ h i)⟩
      obtain ⟨y, hy, hy'⟩ := h fun _ hi ↦ hl hi
      exact ⟨y, hy, (B.describes ht (D.entry hr hy)).mp hy'⟩
    refine ⟨⟨?_, fun x hx ↦ (hu x hx).1, fun x hx y hy ↦ D.fits hq (h₁ x hx) y (h₂ y hy)⟩,
      fun x hx ↦ (hu x hx).2⟩
    intro x hx
    obtain ⟨y, hy, l, _, h, h'⟩ := hk x hx
    exact ⟨y, hy, ((B.describes ht (D.entry hp hy)).mp h').trans
      ((B.describes ht (D.entry hr hx)).mp h).symm⟩
  rintro ⟨⟨hk, hi, hj⟩, h⟩
  refine ⟨⟨_, D.union_list hp hr hj, fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx),
    fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨y, hy, he⟩ := hk x hx
    exact ⟨y, hy, _, B.deck_member ht (D.entry hr hx), (B.describes ht (D.entry hr hx)).mpr rfl,
      (B.describes ht (D.entry hp hy)).mpr he⟩
  intro x hx
  have hx' := D.entry hp hx
  refine ⟨_, B.deck_member ht hx', (B.describes ht hx').mpr rfl, _, D.countable _ hx',
    B.graph_height ht hx', ?_, fun hn ↦ h _ hx (fun h ↦ hn fun _ i ↦ h i)⟩
  intro hl
  obtain ⟨y, hy, he⟩ := hi x hx (fun i ↦ hl i)
  exact ⟨y, hy, (B.describes ht (D.entry hr hy)).mpr he⟩

end Kit

end TopologyByExample.Forcing.LevelSelection
