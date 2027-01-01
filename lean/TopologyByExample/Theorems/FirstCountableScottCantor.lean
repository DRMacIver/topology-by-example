/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstCountableScottSplitting
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Constructions
import Mathlib.Topology.Separation.Hausdorff

/-!
# A Cantor set in a countable intersection of dense Scott opens

In a first-countable locally compact Scott dcpo with no irreducible
open subset, the increasing choices can be made in a binary tree.
At the first difference between two branches their nodes have disjoint
neighbourhoods. This makes the set of suprema Hausdorff. Each open set
containing a supremum contains a node, giving continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FirstCountableScott

variable {X : Type*} [TopologicalSpace X]

/-- Pairwise separation by neighbourhoods makes the range Hausdorff
even when the ambient space is not. -/
private theorem cantor_embedding {p : (ℕ → Bool) → X} (hc : Continuous p)
    (hs : ∀ a b, a ≠ b → Disjoint (𝓝 (p a)) (𝓝 (p b))) : IsEmbedding p := by
  have ht : T2Space (range p) := by
    apply t2Space_iff_disjoint_nhds.mpr
    intro x y h
    rw [IsInducing.subtypeVal.nhds_eq_comap, IsInducing.subtypeVal.nhds_eq_comap]
    obtain ⟨a, ha⟩ := x.property
    obtain ⟨b, hb⟩ := y.property
    have hne : a ≠ b := fun e ↦ h (Subtype.ext (ha.symm.trans ((congrArg p e).trans hb)))
    rw [← ha, ← hb]
    exact disjoint_comap (hs a b hne)
  have hi : Function.Injective p := by
    intro a b h
    by_contra hn
    have hd := hs a b hn
    rw [h] at hd
    exact not_disjoint_self_iff.mpr (inferInstance : (𝓝 (p b)).NeBot) hd
  exact IsEmbedding.subtypeVal.comp
    (hc.rangeFactorization.isClosedEmbedding (fun _ _ h ↦ hi (congrArg Subtype.val h))).isEmbedding

variable [DSpace X] {G : ℕ → Set X} {O : Set X}

/-- Read the successive bits to follow a branch of the tree. -/
private theorem cantor_of_successors (ho : ∀ i, IsOpen (G i)) (hO : IsOpen O)
    {P : ℕ → Set X} (h0 : (P 0 ∩ O).Nonempty) (hG : ∀ i, P i ⊆ G i)
    (hs : ∀ i, ∀ x ∈ P i, ∃ f : Bool → X,
      (∀ b, f b ∈ P (i + 1) ∧ SpecLE x (f b)) ∧ Disjoint (𝓝 (f false)) (𝓝 (f true))) :
    ∃ x ∈ O, ∃ f : (ℕ → Bool) → X, IsEmbedding f ∧ (∀ a, SpecLE x (f a)) ∧
      range f ⊆ O ∩ ⋂ i, G i := by
  obtain ⟨x, hx, hxO⟩ := h0
  have step (i : ℕ) (y : P i) : ∃ c : Bool → P (i + 1),
      (∀ b, SpecLE y.val (c b).val) ∧ Disjoint (𝓝 (c false).val) (𝓝 (c true).val) := by
    obtain ⟨f, hf, hsep⟩ := hs i y.val y.property
    exact ⟨fun b ↦ ⟨f b, (hf b).1⟩, fun b ↦ (hf b).2, hsep⟩
  choose child up sep using step
  let t (a : ℕ → Bool) : ∀ i, P i :=
    Nat.rec (motive := fun i ↦ P i) ⟨x, hx⟩ fun i y ↦ child i y (a i)
  let p (a : ℕ → Bool) (i : ℕ) := (t a i).val
  have le (a : ℕ → Bool) (i j : ℕ) (h : i ≤ j) : SpecLE (p a i) (p a j) := by
    induction h with
    | refl => exact specLE_refl _
    | step _ ih => exact ih.trans (up _ _ _)
  have dir (a) : DirectedOn SpecLE (range (p a)) := directedOn_range.mpr fun i j ↦
    ⟨max i j, le a i _ (le_max_left _ _), le a j _ (le_max_right _ _)⟩
  choose q lub cl using fun a ↦ DSpace.exists_lub_and_mem_closure _
    (range_nonempty (p a)) (dir a)
  have upper (a i) : SpecLE (p a i) (q a) := (lub a).1 _ (mem_range_self i)
  have finite_bits (a i) : ∀ᶠ b in 𝓝 a, t b i = t a i := by
    induction i with
    | zero => exact Eventually.of_forall fun _ ↦ rfl
    | succ i ih =>
      have bit : ∀ᶠ b in 𝓝 a, b i = a i := (continuous_apply i).continuousAt
        (isOpen_discrete ({a i} : Set Bool) |>.mem_nhds (mem_singleton _))
      filter_upwards [ih, bit] with b hb he
      change child i (t b i) (b i) = child i (t a i) (a i)
      rw [hb, he]
  have hc : Continuous q := by
    refine continuous_iff_continuousAt.mpr fun a ↦ tendsto_nhds.mpr fun U hu hqa ↦ ?_
    obtain ⟨_, hm, i, rfl⟩ := mem_closure_iff.mp (cl a) U hu hqa
    filter_upwards [finite_bits a i] with b hb
    apply specLE_iff_forall_isOpen.mp (upper b i) U hu
    rw [show p b i = p a i from congrArg Subtype.val hb]
    exact hm
  refine ⟨x, hxO, q, cantor_embedding hc ?_, fun a ↦ upper a 0, ?_⟩
  · intro a b hne
    by_contra h
    have bit (i : ℕ) (hi : t a i = t b i) : a i = b i := by
      have ha : 𝓝 (q a) ≤ 𝓝 (child i (t a i) (a i)).val :=
        specLE_iff_specializes.mp (upper a (i + 1))
      have hb : 𝓝 (q b) ≤ 𝓝 (child i (t b i) (b i)).val :=
        specLE_iff_specializes.mp (upper b (i + 1))
      rw [hi] at ha
      cases h₁ : a i <;> cases h₂ : b i
      · rfl
      · rw [h₁] at ha
        rw [h₂] at hb
        exact (h ((sep _ _).mono ha hb)).elim
      · rw [h₁] at ha
        rw [h₂] at hb
        exact (h ((sep _ _).symm.mono ha hb)).elim
      · rfl
    have same (i : ℕ) : t a i = t b i := by
      induction i with
      | zero => rfl
      | succ i ih =>
        change child i (t a i) (a i) = child i (t b i) (b i)
        rw [bit i ih, ih]
    exact hne (funext fun i ↦ bit i (same i))
  · rintro _ ⟨a, rfl⟩
    exact ⟨specLE_iff_forall_isOpen.mp (upper a 0) O hO hxO,
      mem_iInter.mpr fun i ↦ specLE_iff_forall_isOpen.mp (upper a i) _ (ho i)
        (hG i (t a i).property)⟩

/-- A first-countable locally compact Scott dcpo in which every nonempty
open set contains disjoint nonempty opens has a Cantor copy in every
nonempty open set, even after imposing countably many dense opens.
The tree root gives a common predecessor in the original open set. -/
theorem cantor_in_dense_opens [FirstCountableTopology X] [LocallyCompactSpace X]
    [ScottTopologySpace X] (hs : ∀ U : Set X, IsOpen U → ¬ IsIrreducible U)
    (ho : ∀ i, IsOpen (G i)) (hd : ∀ i, Dense (G i)) (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ x ∈ O, ∃ f : (ℕ → Bool) → X, IsEmbedding f ∧ (∀ a, SpecLE x (f a)) ∧
      range f ⊆ O ∩ ⋂ i, G i := by
  obtain ⟨P, h0, hg, step⟩ := separated_successors hs ho hd hO hne
  exact cantor_of_successors ho hO h0 hg step

end TopologyByExample.FirstCountableScott
