/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeCarrierMaps

/-!
# Augmented exactness under barycentric subdivision

A simplex lies over its own vertex set. A flag of nonempty faces lies over
their union, which for a nonempty flag is its largest face. Over a nonempty
face A the two carriers have cone vertices given respectively by any element
of A and by A itself. This gives exactness in either model from the other.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWTube.Dual

variable {V : Type} (K : Complex V)

namespace Carrier

/-- The original simplices, carried by their vertex sets. -/
def original [LinearOrder V] : Model K V where
  valid := simplices K
  lower := lower_simplices K
  empty := by rw [simplices, Finset.coe_empty]; exact K.empty
  shape s := ↑s
  shape_empty := Finset.coe_empty
  mono := fun h ↦ Finset.coe_subset.mpr h
  face := fun _ hs ↦ hs
  nonempty := fun _ hs ↦ Finset.coe_nonempty.mpr hs
  apex A ha hne := by
    obtain ⟨i, hi⟩ := hne
    refine ⟨i, fun s _ hs ↦ ?_⟩
    have h : ↑(insert i s) ⊆ A := by
      rw [Finset.coe_insert]
      exact Set.insert_subset hi hs
    exact ⟨K.lower h ha, h⟩

/-- The union of the faces of a putative flag. -/
def vertices (s : Finset (LinearExtension (Faces K))) : Set V :=
  {v | ∃ p : Faces K, toLinearExtension p ∈ s ∧ v ∈ p.val}

theorem vertices_empty : vertices K ∅ = ∅ := by
  ext
  simp only [vertices, Set.mem_ofPred_eq, Finset.notMem_empty, false_and, exists_false,
    Set.mem_empty_iff_false]

theorem vertices_mono {s t : Finset (LinearExtension (Faces K))} (h : s ⊆ t) :
    vertices K s ⊆ vertices K t := by
  rintro v ⟨p, hp, hv⟩
  exact ⟨p, h hp, hv⟩

theorem vertices_nonempty (s : Finset (LinearExtension (Faces K))) (hs : s.Nonempty) :
    (vertices K s).Nonempty := by
  obtain ⟨p, hp⟩ := hs
  let q : Faces K := p
  obtain ⟨x, hx⟩ := q.property.1
  exact ⟨x, q, hp, hx⟩

/-- In a nonempty flag, the last element in the chosen linear extension
contains every other element, so the union is a face. -/
theorem vertices_face (s : Finset (LinearExtension (Faces K))) (h : flags (Faces K) s) :
    K.face (vertices K s) := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · rw [vertices_empty]
    exact K.empty
  let a : Faces K := s.max' hs
  have ha : toLinearExtension a ∈ s := s.max'_mem hs
  refine K.lower (t := a.val) ?_ a.property.2
  rintro x ⟨p, hp, hx⟩
  have hc : p ≤ a ∨ a ≤ p :=
    IsChain.total h (show p ∈ (show Finset (Faces K) from s) from hp)
      (show a ∈ (show Finset (Faces K) from s) from ha)
  rcases hc with hpa | hap
  · exact hpa hx
  · have he : toLinearExtension p = toLinearExtension a :=
      le_antisymm (s.le_max' _ hp) (toLinearExtension.monotone hap)
    have he' : p = a := he
    exact he' ▸ hx

/-- The largest permitted face is the cone vertex in the flag carrier. -/
theorem adjoin (A : Set V) (ha : K.face A) (hne : A.Nonempty) :
    ∃ i : LinearExtension (Faces K), ∀ s, flags (Faces K) s → vertices K s ⊆ A →
      flags (Faces K) (insert i s) ∧ vertices K (insert i s) ⊆ A := by
  let a : Faces K := ⟨A, hne, ha⟩
  refine ⟨toLinearExtension a, fun s hs hsub ↦ ⟨?_, ?_⟩⟩
  · have hi : IsChain ((· ≤ ·) : Faces K → Faces K → Prop)
        (insert a (↑(show Finset (Faces K) from s) : Set (Faces K))) := by
      refine IsChain.insert hs (fun p hp _ ↦ Or.inr ?_)
      intro x hx
      exact hsub ⟨p, hp, hx⟩
    have he : (↑(insert (toLinearExtension a) s) : Set (LinearExtension (Faces K))) =
        insert (toLinearExtension a) ↑s := Finset.coe_insert _ _
    change IsChain ((· ≤ ·) : Faces K → Faces K → Prop)
      (show Set (LinearExtension (Faces K)) from ↑(insert (toLinearExtension a) s))
    rw [he]
    exact hi
  · rintro x ⟨p, hp, hx⟩
    rcases Finset.mem_insert.mp hp with h | h
    · have he : p = a := h
      subst p
      exact hx
    · exact hsub ⟨p, h, hx⟩

/-- The flag complex, carried by the unions of its flags. -/
def subdivision : Model K (LinearExtension (Faces K)) where
  valid := flags (Faces K)
  lower := lower_flags _
  empty := by
    change IsChain ((· ≤ ·) : Faces K → Faces K → Prop) (↑(∅ : Finset (Faces K)))
    rw [Finset.coe_empty]
    exact IsChain.empty
  shape := vertices K
  shape_empty := vertices_empty K
  mono := vertices_mono K
  face := vertices_face K
  nonempty := vertices_nonempty K
  apex := adjoin K

end Carrier

/-- A finite simplicial complex has exact augmented integral chains if and only
if the flag complex of its nonempty faces does. -/
theorem exact_simplices_iff_flags [LinearOrder V] [Finite V] :
    Exact (simplices K) ↔ Exact (flags (Faces K)) := by
  have : Finite (LinearExtension (Faces K)) := inferInstanceAs (Finite (Faces K))
  exact Carrier.exact_iff (Carrier.original K) (Carrier.subdivision K)

end TopologyByExample.CWTube.Dual
