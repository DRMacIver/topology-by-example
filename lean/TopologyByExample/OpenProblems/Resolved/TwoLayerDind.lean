/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# A T₁ space with Dind at most one and large inductive dimension above one

Give two infinite layers the cofinite topology and require every open set meeting the
upper layer to be cofinite in the whole space. A member of any cover meeting that layer
leaves just finitely many points, which can be separated in the remainder. However every
nonempty open subset of the lower layer has the entire upper layer in its frontier.
Two upper points cannot be separated there by a clopen set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.TwoLayerDind

private inductive Point where
  | low : ℕ → Point
  | high : ℕ → Point

open Point

private def core : Point → Set Point
  | low _ => range low
  | high _ => univ

private instance topology : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, (core x \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx := by
    exact ((hu x hx.1).union (hv x hx.2)).subset (by grind)
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, h⟩ := mem_sUnion.mp hx
    exact (hS U hU x h).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hU))

private instance : T1Space Point where
  t1 x := ⟨fun _ _ => (finite_singleton x).subset (by grind)⟩

private def rank : ℕ → Set Point → Prop
  | 0, S => S = ∅
  | 1, S => S.Finite
  | 2, S => S = univ
  | _ + 3, _ => False

private theorem dind : DindLe 1 Point := by
  refine ⟨rank, rfl, fun _ h => h, ?_⟩
  intro k S hS r U ho hc
  match k with
  | 0 =>
    have hs : S.Finite := hS
    let := hs.fintype
    let e := (Fintype.equivFin S).symm
    let V (j : Fin (Fintype.card S)) := (S \ {(e j).val})ᶜ
    have eq (j) : S ∩ V j = {(e j).val} := by
      have := (e j).property
      unfold V
      grind
    refine ⟨_, V, ?_, ?_, ?_⟩
    · intro j
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (e j).property)
      exact ⟨hs.sdiff.isClosed.isOpen_compl, i, by rw [eq]; exact singleton_subset_iff.mpr hi⟩
    · intro i j h
      rw [eq, eq, disjoint_singleton]
      exact fun he => h (e.injective (Subtype.ext he))
    · apply sdiff_eq_empty.mpr
      intro x hx
      obtain ⟨j, hj⟩ := e.surjective ⟨x, hx⟩
      exact mem_iUnion.mpr ⟨j, fun hn => hn.2 (congrArg Subtype.val hj).symm⟩
  | 1 =>
    have : S = univ := hS
    subst S
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ (high 0)))
    refine ⟨1, fun _ => U i, fun _ => ⟨ho i, i, inter_subset_right⟩,
      fun a b h => (h (Subsingleton.elim a b)).elim, ?_⟩
    rw [iUnion_const]
    exact ho i (high 0) hi
  | _ + 2 => exact hS.elim

private theorem together (U V : Set Point) (hu : IsOpen U) (hv : IsOpen V)
    {x y : Point} (hx : x ∈ U) (hy : y ∈ V) : (U ∩ V).Nonempty := by
  have hs (z : Point) : range low ⊆ core z := by cases z <;> simp [core]
  by_contra he
  have hfin := (hu x hx).union (hv y hy)
  refine infinite_range_of_injective (show Function.Injective low from fun _ _ => low.inj) ?_
  apply hfin.subset
  intro z hz
  have h1 := hs x hz
  have h2 := hs y hz
  exact or_iff_not_imp_left.mpr fun h => ⟨h2, fun hz' => he ⟨z, by grind, hz'⟩⟩

private theorem notLarge : ¬ LargeInductiveDimLe 1 Point := by
  intro h
  have ho : IsOpen (range low) := by
    rintro _ ⟨n, rfl⟩
    simp [core]
  obtain ⟨V, hv, ha, hs, hd⟩ := h {low 0} (range low) isClosed_singleton ho
    (singleton_subset_iff.mpr (mem_range_self 0))
  have hb : low 0 ∈ V := ha rfl
  have hf (n : ℕ) : high n ∈ frontier V := by
    rw [frontier, hv.interior_eq]
    refine ⟨mem_closure_iff.mpr ?_, fun hh => ?_⟩
    · intro W hw hn
      exact together W V hw hv hn hb
    · obtain ⟨_, he⟩ := hs hh
      contradiction
  let x : frontier V := ⟨high 0, hf 0⟩
  let y : frontier V := ⟨high 1, hf 1⟩
  have hne : x ≠ y := fun e => zero_ne_one (high.inj (congrArg Subtype.val e))
  obtain ⟨A, _, hA, hsA, he⟩ := hd {x} {y}ᶜ isClosed_singleton isOpen_compl_singleton
    (singleton_subset_iff.mpr hne)
  have hcl := isClopen_iff_frontier_eq_empty.mpr he
  have hx : x ∈ A := hA rfl
  have hy : y ∈ Aᶜ := fun h => hsA h rfl
  obtain ⟨B, hB, hBA⟩ := isOpen_induced_iff.mp hcl.isOpen
  obtain ⟨C, hC, hCA⟩ := isOpen_induced_iff.mp hcl.isClosed.isOpen_compl
  have h1 : high 0 ∈ B := show x ∈ Subtype.val ⁻¹' B by rwa [hBA]
  have h2 : high 1 ∈ C := show y ∈ Subtype.val ⁻¹' C by rwa [hCA]
  have hfin := (hB _ h1).union (hC _ h2)
  refine infinite_range_of_injective (show Function.Injective high from fun _ _ => high.inj) ?_
  apply hfin.subset
  rintro _ ⟨n, rfl⟩
  let z : frontier V := ⟨high n, hf n⟩
  by_cases hz : z ∈ A
  · right
    exact ⟨trivial, show z ∉ Subtype.val ⁻¹' C by rw [hCA]; exact fun h => h hz⟩
  · left
    exact ⟨trivial, show z ∉ Subtype.val ⁻¹' B by rwa [hBA]⟩

/-- TBE-OP-2532 has an affirmative answer on two cofinite layers. -/
public theorem proved : ChatyrkoT1SpaceDindLtLargeInd :=
  ⟨Point, topology, 1, inferInstance, dind, notLarge⟩

end TopologyByExample.OpenProblems.Resolved.TwoLayerDind
