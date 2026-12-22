/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoStudyWeak
public import TopologyByExample.Theorems.TorontoStudyFibres

/-!
# Inseparability classes in weakly quasi-minimal spaces

For a non-indiscrete space failing T₀, weak quasi-minimality forces
the number of inseparability classes to equal the cofinality of the
cardinality, and to be strictly smaller than the cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample

universe u

namespace WeaklyQuasiMinimal

variable {X I : Type u} [TopologicalSpace X]

/-- A full subset of a weakly quasi-minimal space meets as many
inseparability classes as the whole space. -/
public theorem mk_classes_le (h : WeaklyQuasiMinimal X) {p : X → I}
    (hs : Function.Surjective p) (he : ∀ x y, Inseparable x y ↔ p x = p y)
    {D : Set I} (hd : #X ≤ #(p ⁻¹' D)) : #I ≤ #D := by
  obtain ⟨f, hf, hr⟩ := h _ hd
  choose g hg using hs
  let v (i : I) : D := ⟨p (f (g i)), hr (mem_range_self _)⟩
  apply mk_le_of_injective (f := v)
  intro i j hij
  have eq : p (g i) = p (g j) := (he _ _).mp
    (hf.isInducing.inseparable_iff.mp ((he _ _).mpr (congrArg Subtype.val hij)))
  rwa [hg, hg] at eq

/-- A non-indiscrete weakly quasi-minimal space has no inseparability
class of full size. -/
public theorem small_class (h : WeaklyQuasiMinimal X) (hn : ¬ IndiscreteTopology X)
    {p : X → I} (he : ∀ x y, Inseparable x y ↔ p x = p y) (i : I) :
    #{x | p x = i} < #X := by
  by_contra! hi
  obtain ⟨f, hf, hr⟩ := h _ hi
  have hv (x : X) : p (f x) = i := hr (mem_range_self _)
  exact hn (IndiscreteTopology.of_forall_inseparable fun x y ↦
    hf.isInducing.inseparable_iff.mp ((he _ _).mpr ((hv x).trans (hv y).symm)))

/-- In a weakly quasi-minimal space failing T₀, no transversal
of the inseparability classes has full cardinality. -/
public theorem few_classes (h : WeaklyQuasiMinimal X) (hn : ¬ T0Space X)
    {p : X → I} (hs : Function.Surjective p) (he : ∀ x y, Inseparable x y ↔ p x = p y) :
    #I < #X := by
  by_contra! hi
  choose g hg using hs
  have hg' : Function.Injective g := Function.LeftInverse.injective hg
  obtain ⟨f, hf, hr⟩ := h (range g) (hi.trans_eq (mk_range_eq g hg').symm)
  apply hn
  refine (t0Space_iff_inseparable X).mpr fun x y hxy ↦ hf.injective ?_
  have eq := (he _ _).mp (hf.isInducing.inseparable_iff.mpr hxy)
  obtain ⟨i, hi⟩ := hr (mem_range_self x)
  obtain ⟨j, hj⟩ := hr (mem_range_self y)
  rw [← hi, ← hj, hg, hg] at eq
  exact hi.symm.trans ((congrArg g eq).trans hj)

/-- For a weakly quasi-minimal infinite space that is neither T₀
nor indiscrete, the number of inseparability classes is the cofinality
of the underlying singular cardinal. -/
public theorem class_cardinal [Infinite X] (h : WeaklyQuasiMinimal X)
    (ht : ¬ T0Space X) (hn : ¬ IndiscreteTopology X)
    {p : X → I} (hs : Function.Surjective p) (he : ∀ x y, Inseparable x y ↔ p x = p y) :
    #I = (#X).ord.cof ∧ #I < #X ∧ ∀ i, #{x | p x = i} < #X := by
  have hi := h.few_classes ht hs he
  have ha := h.small_class hn he
  refine ⟨TorontoStudy.mk_eq_cof_of_cover (fun i ↦ {x | p x = i}) hi ?_ ha ?_, hi, ha⟩
  · have hu : (⋃ i, {x | p x = i}) = Set.univ :=
      eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨p x, rfl⟩
    rw [hu, mk_univ]
  · intro D hd
    apply h.mk_classes_le hs he (hd.trans (mk_le_mk_of_subset ?_))
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    change p x ∈ D
    exact (show p x = i.val from hi).symm ▸ i.property

/-- At a regular infinite cardinal every weakly quasi-minimal space
that fails T₀ is indiscrete. -/
public theorem indiscrete_of_regular [Infinite X] (h : WeaklyQuasiMinimal X)
    (ht : ¬ T0Space X) (hc : (#X).ord.cof = #X) : IndiscreteTopology X := by
  by_contra hn
  obtain ⟨he, hi, _⟩ := h.class_cardinal ht hn (SeparationQuotient.surjective_mk (X := X))
    (fun _ _ ↦ SeparationQuotient.mk_eq_mk.symm)
  exact hi.ne (he.trans hc)

end WeaklyQuasiMinimal
end TopologyByExample
