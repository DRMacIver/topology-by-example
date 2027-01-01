/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import Mathlib.Topology.GDelta.Basic
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Tactic.Choose

/-!
# Meeting dense open sets with a partial colouring

For a set of at most continuum many coordinates, the forcing with finite restrictions
is σ-centred. Martin's axiom for σ-centred posets suffices to avoid ℵ₁ meagre sets
while leaving all but at most ℵ₁ coordinates unassigned.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.LiphamComplexity

namespace Cube

open SetTheory

variable {X : Type}

private structure Condition (X : Type) where
  dom : Set X
  finite : dom.Finite
  bit : X → Bool

private def Condition.box (p : Condition X) : Set (X → Bool) :=
  {c | ∀ i ∈ p.dom, c i = p.bit i}

private instance : Nonempty (Condition X) :=
  ⟨⟨∅, finite_empty, fun _ ↦ false⟩⟩

private instance : Preorder (Condition X) where
  le p q := q.box ⊆ p.box
  le_refl _ := Subset.rfl
  le_trans _ _ _ h k := k.trans h

private theorem Condition.self_mem (p : Condition X) : p.bit ∈ p.box := fun _ _ ↦ rfl

private theorem Condition.open_box (p : Condition X) : IsOpen p.box := by
  have he : p.box = p.dom.pi (fun i ↦ {p.bit i}) := rfl
  rw [he]
  exact isOpen_set_pi p.finite fun _ _ ↦ isOpen_discrete _

private theorem sigmaCentred (hX : #X ≤ 𝔠) : IsSigmaCentred (Condition X) := by
  have he : #X ≤ #(ℕ → Bool) := by
    rwa [← power_def, mk_bool, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp he
  have : SeparableSpace (X → Bool) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨S, hs, hd⟩ := exists_countable_dense (X → Bool)
  let T (c : X → Bool) := {p : Condition X | c ∈ p.box}
  refine ⟨T '' S, hs.image _, ?_, eq_univ_of_forall fun p ↦ ?_⟩
  · rintro _ ⟨c, -, rfl⟩ F hf
    let D := ⋃ q ∈ (F : Set (Condition X)), q.dom
    have hD : D.Finite := F.finite_toSet.biUnion fun q _ ↦ q.finite
    refine ⟨⟨D, hD, c⟩, fun q hq ↦ ?_⟩
    change {u : X → Bool | ∀ x ∈ D, u x = c x} ⊆ q.box
    intro u hu x hx
    exact (hu x (mem_iUnion₂.mpr ⟨q, hq, hx⟩)).trans (hf hq x hx)
  · obtain ⟨c, hc', hc⟩ := hd.inter_open_nonempty p.box p.open_box ⟨_, p.self_mem⟩
    exact ⟨T c, mem_image_of_mem T hc, hc'⟩

private theorem refine_open (p : Condition X) {U : Set (X → Bool)} (hu : IsOpen U)
    (hd : Dense U) : ∃ q : Condition X, q.box ⊆ U ∧ p ≤ q := by
  obtain ⟨c, hc', hc⟩ := hd.inter_open_nonempty p.box p.open_box ⟨_, p.self_mem⟩
  obtain ⟨I, t, ht, he⟩ := isOpen_pi_iff.mp (hu.inter p.open_box) c ⟨hc, hc'⟩
  let q : Condition X := ⟨I, I.finite_toSet, c⟩
  have h : q.box ⊆ U ∩ p.box := by
    intro f hf
    apply he
    intro i hi
    rw [hf i hi]
    exact (ht i hi).2
  exact ⟨q, h.trans inter_subset_left, h.trans inter_subset_right⟩

private theorem realizes {G : Set (Condition X)} (hg : IsPosetFilter G) :
    ∃ c : X → Bool, ∀ p ∈ G, c ∈ p.box := by
  classical
  refine ⟨fun i ↦ decide (∃ p ∈ G, i ∈ p.dom ∧ p.bit i = true), fun p hp i hi ↦ ?_⟩
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_eq]
  refine ⟨fun ⟨q, hq, hj, ht⟩ ↦ ?_, fun h ↦ ⟨p, hp, hi, h⟩⟩
  obtain ⟨r, -, hr, hr'⟩ := hg.2.1 _ hp _ hq
  have h₁ : r.bit ∈ p.box := (show r.box ⊆ p.box from hr) r.self_mem
  have h₂ : r.bit ∈ q.box := (show r.box ⊆ q.box from hr') r.self_mem
  exact (h₁ i hi).symm.trans ((h₂ i hj).trans ht)

variable {κ : Cardinal.{0}}

private theorem small_union {α β : Type} {D : α → Set β} (hk : ℵ₀ ≤ κ) (ha : #α ≤ κ)
    (hd : ∀ i, (D i).Countable) : #(⋃ i, D i) ≤ κ := by
  calc #(⋃ i, D i) ≤ Cardinal.sum (fun i ↦ #(D i)) := mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _ : α ↦ (ℵ₀ : Cardinal)) :=
      Cardinal.sum_le_sum _ _ fun i ↦ mk_le_aleph0_iff.mpr (hd i)
    _ = #α * ℵ₀ := by simp
    _ ≤ κ := Cardinal.mul_le_of_le hk ha hk

private theorem avoid_opens (hk : ℵ₀ ≤ κ) (hma : MartinsAxiomSigmaCentred κ)
    (hX : #X ≤ 𝔠)
    (D : Set (Set (X → Bool))) (hd : #D ≤ κ)
    (ho : ∀ U ∈ D, IsOpen U) (he : ∀ U ∈ D, Dense U) :
    ∃ (c : X → Bool) (A : Set X), #A ≤ κ ∧ ∀ u, EqOn u c A → u ∈ ⋂₀ D := by
  let T (U : Set (X → Bool)) := {p : Condition X | p.box ⊆ U}
  have ht : ∀ t ∈ T '' D, IsUpperSet t ∧ IsCofinal t := by
    rintro _ ⟨U, hu, rfl⟩
    exact ⟨fun p q h hp ↦ (show q.box ⊆ p.box from h).trans hp,
      fun p ↦ refine_open p (ho U hu) (he U hu)⟩
  obtain ⟨G, hg, hh⟩ := hma _ (sigmaCentred hX) _ ht (mk_image_le.trans hd)
  obtain ⟨c, hc⟩ := realizes hg
  choose q hq hq' using fun U : D ↦ hh (T U) (mem_image_of_mem T U.property)
  refine ⟨c, ⋃ U : D, (q U).dom, small_union hk hd (fun U ↦ (q U).finite.countable),
    fun u hu U hU ↦ ?_⟩
  let V : D := ⟨U, hU⟩
  apply hq' V
  intro i hi
  exact (hu (mem_iUnion.mpr ⟨V, hi⟩)).trans (hc (q V) (hq V) i hi)

/-- The common complement of these meagre sets contains a subcube specified by
at most κ coordinates. -/
theorem avoid_meagre {ι : Type} (hk : ℵ₀ ≤ κ) (hma : MartinsAxiomSigmaCentred κ)
    (hX : #X ≤ 𝔠)
    (hι : #ι ≤ κ) (M : ι → Set (X → Bool)) (hm : ∀ i, IsMeagre (M i)) :
    ∃ (c : X → Bool) (A : Set X), #A ≤ κ ∧ ∀ u, EqOn u c A → ∀ i, u ∉ M i := by
  choose S ho he hc hs using fun i ↦ mem_residual_iff.mp (hm i)
  obtain ⟨c, A, hA, hu⟩ := avoid_opens hk hma hX _ (small_union hk hι hc)
    (fun U h ↦ by obtain ⟨i, hi⟩ := mem_iUnion.mp h; exact ho i U hi)
    (fun U h ↦ by obtain ⟨i, hi⟩ := mem_iUnion.mp h; exact he i U hi)
  exact ⟨c, A, hA, fun u h i ↦ hs i fun U hU ↦ hu u h U (mem_iUnion.mpr ⟨i, hU⟩)⟩

end Cube
end TopologyByExample.LiphamComplexity
