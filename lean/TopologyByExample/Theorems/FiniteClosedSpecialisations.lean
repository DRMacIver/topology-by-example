/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin062
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Compact point closures in finite dimension

Every closed specialisation of a point imposes a separate member of a suitably
chosen finite cover. A bound on dimension therefore bounds the number of closed
specialisations. If every point has one, each point closure is compact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X]

private theorem finite_closed_specializations {n : ℕ} (h : CoveringDimLe X n) (x : X) :
    {p : X | IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X)}.Finite := by
  let C := {p : X | IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X)}
  by_contra hinf
  let e := Set.Infinite.natEmbedding C hinf
  let p (i : Fin (n + 2)) := (e i.val).val
  have hi : Function.Injective p :=
    Subtype.val_injective.comp (e.injective.comp Fin.val_injective)
  have hp (i : Fin (n + 2)) : p i ∈ C := (e _).property
  let U (i : Fin (n + 2)) := ⋂ j ∈ ({i}ᶜ : Set (Fin (n + 2))), ({p j} : Set X)ᶜ
  have ho (i) : IsOpen (U i) :=
    (toFinite _).isOpen_biInter fun j _ ↦ (hp j).1.isOpen_compl
  have hu : (⋃ i, U i) = univ := by
    apply iUnion_eq_univ_iff.mpr
    intro y
    by_cases hy : y ∈ range p
    · obtain ⟨i, rfl⟩ := hy
      exact ⟨i, mem_iInter₂.mpr fun j hj he ↦ hj (hi (Eq.symm he))⟩
    · exact ⟨0, mem_iInter₂.mpr fun j _ he ↦ hy ⟨j, Eq.symm he⟩⟩
  obtain ⟨V, hv, hs, hcov, hord⟩ := h _ U ho hu
  have heq : {i | x ∈ V i} = univ := by
    apply eq_univ_of_forall
    intro i
    obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hcov (p i)
    have hij : i = j := by
      by_contra hne
      exact mem_iInter₂.mp (hs j hj) i hne rfl
    subst j
    exact (specializes_iff_mem_closure.mpr (hp i).2).mem_open (hv i) hj
  have hle := hord x
  rw [heq, ncard_univ, Nat.card_fin] at hle
  omega

/-- In finite dimension, when every point has a closed specialisation,
selecting a cover member at each closed specialisation gives compact point closures. -/
theorem compact_singleton_of_closed_specializations {n : ℕ} (h : CoveringDimLe X n)
    (hp : ∀ y : X, ∃ p, IsClosed ({p} : Set X) ∧ p ∈ closure ({y} : Set X)) (x : X) :
    IsCompact (closure ({x} : Set X)) := by
  classical
  let C := {p : X | IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X)}
  have : Fintype C := (finite_closed_specializations h x).fintype
  refine isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_
  choose f hf using fun p : C ↦ mem_iUnion.mp (hc p.property.2)
  refine ⟨Finset.univ.image f, fun y hy ↦ ?_⟩
  obtain ⟨p, hp', hyp⟩ := hp y
  let a : C := ⟨p, hp', (specializes_iff_mem_closure.mpr hy).closure_subset hyp⟩
  exact mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem f (Finset.mem_univ a),
    (specializes_iff_mem_closure.mpr hyp).mem_open (ho _) (hf a)⟩

/-- The D-space property supplies closed specialisations. -/
theorem compact_singleton_of_dSpace [DimAtMostOneSpace X] (hd : VanDouwenDSpace X)
    (x : X) : IsCompact (closure ({x} : Set X)) :=
  compact_singleton_of_closed_specializations DimAtMostOneSpace.out
    (ForbiddenTriples.closed_specialization X hd) x

end TopologyByExample.TailDimension
