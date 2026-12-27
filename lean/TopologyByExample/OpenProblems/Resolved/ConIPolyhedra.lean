/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import all TopologyByExample.OpenProblems.Resolved.IPolyhedra
import TopologyByExample.OpenProblems.Resolved.ClassIndex
import all TopologyByExample.OpenProblems.Resolved.EfdClass
import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import TopologyByExample.OpenProblems.Resolved.TestSum

/-!
# Detection of the inductive dimension by complexes and polyhedra

A finite simplicial complex or a compact polyhedron detects the large inductive dimension, finite or
transfinite, with or without bounds, if and only if it is disconnected. So the classes of
`I`-complexes, `tr-I`-complexes and `I^{(p,q)}`-complexes for `p ≤ q` coincide with the
corresponding classes of polyhedra and with one another. The circle bounds the covering dimension of
the compact metrizable spaces for which it is an absolute extensor, but it is connected. So it is
not an `I^{(0,q)}`-polyhedron.

The coincidence of these classes with the class of disconnected complexes and polyhedra is a result
of V. V. Fedorchuk, *Dimensions K-Ind and L-Ind. Some answers*, Topology Appl. 158 (2011).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.IPolyhedronClasses

open QagtPartQ1 Polyhedron

variable {m : ℕ} {K : Set (Finset (Fin m))}

private theorem largeInductiveDimLe_succ (n : ℕ) : ∀ (X : Type) [TopologicalSpace X],
    LargeInductiveDimLe n X → LargeInductiveDimLe (n + 1) X := by
  induction n with
  | zero =>
    intro X _ h F U hF hU hFU
    obtain ⟨V, hV, hFV, hVU, h0⟩ := h F U hF hU hFU
    have : IsEmpty (frontier V) := isEmpty_coe_sort.2 h0
    exact ⟨V, hV, hFV, hVU, fun F' U' _ hU' hFU' ↦
      ⟨U', hU', hFU', subset_rfl, eq_empty_of_isEmpty _⟩⟩
  | succ n ih =>
    intro X _ h F U hF hU hFU
    obtain ⟨V, hV, hFV, hVU, h0⟩ := h F U hF hU hFU
    exact ⟨V, hV, hFV, hVU, ih _ h0⟩

private theorem largeInductiveDimLe_mono {X : Type} [TopologicalSpace X] {p q : ℕ} (hpq : p ≤ q)
    (h : LargeInductiveDimLe p X) : LargeInductiveDimLe q X := by
  induction q, hpq using Nat.le_induction with
  | base => exact h
  | succ q _ ih => exact largeInductiveDimLe_succ q X ih

private theorem not_isTrIComplex (hK : IsSimplicialComplex m K)
    (h : ExtendsCurves (GeomRealization K)) : ¬ IsTrIComplex K := by
  obtain ⟨X, _, hn, h1, hX, -, hd⟩ := TestSum.exists_test_sum
  intro hI
  obtain ⟨R, hR, h0, hs⟩ := classTrKIndLe_of_isAbsExtensor (ι := Unit) (m := fun _ ↦ m)
    (K := fun _ ↦ K) (fun _ ↦ hK) (fun _ ↦ h X hn hX) 0
  obtain ⟨β, hβ⟩ := hI X hn h1 ⟨0, R, hR, h0, fun β S hβ hS ↦ hs β S hβ hS ()⟩
  exact hd β hβ

private theorem not_isTrIPolyhedron {L : Type} [TopologicalSpace L] (h : ExtendsCurves L) :
    ¬ IsTrIPolyhedron L := by
  obtain ⟨X, _, hn, h1, hX, -, hd⟩ := TestSum.exists_test_sum
  intro hI
  obtain ⟨R, hR, h0, hs⟩ := classTrLIndLe_of_isAbsExtensor (ι := Unit) (L := fun _ ↦ L)
    (fun _ ↦ h X hn hX) 0
  obtain ⟨β, hβ⟩ := hI X hn h1 ⟨0, R, hR, h0, fun β S hβ hS ↦ hs β S hβ hS ()⟩
  exact hd β hβ

private theorem not_isIMNPolyhedron {L : Type} [TopologicalSpace L] (h : ExtendsCurves L)
    (p q : ℕ) : ¬ IsIMNPolyhedron p q L := by
  obtain ⟨X, _, hn, h1, hX, hd, -⟩ := TestSum.exists_test_sum
  exact fun hI ↦ hd q (hI X hn h1 (lIndLe_of_isAbsExtensor (h X hn hX) p))

private theorem isCompactPolyhedron_geomRealization (hK : IsSimplicialComplex m K) :
    IsCompactPolyhedron (GeomRealization K) :=
  ⟨m, K, hK, ⟨.refl _⟩⟩

private theorem isANRCompact_of_isCompactPolyhedron {L : Type} [TopologicalSpace L]
    (hL : IsCompactPolyhedron L) : IsANRCompact L := by
  obtain ⟨m, K, hK, ⟨e⟩⟩ := hL
  obtain ⟨⟨x⟩, _, _, h⟩ := isANRCompact_geomRealization hK
  refine ⟨⟨e.symm x⟩, e.symm.compactSpace, e.isEmbedding.metrizableSpace,
    fun Z _ hZ A hA f hf ↦ ?_⟩
  obtain ⟨U, hU, hAU, g, hg, hgf⟩ := h Z hZ A hA (e ∘ f) (e.continuous.comp hf)
  exact ⟨U, hU, hAU, e.symm ∘ g, e.symm.continuous.comp hg, fun a ha hu ↦ by simp [hgf a ha hu]⟩

/-- TBE-OP-4803: a complex whose realization is an `I^{(p,q)}`-polyhedron is an
`I^{(p,q)}`-complex. -/
theorem op4803 : FedorchukIMNComplexEqualsIMNPolyhedron := by
  intro p q m K hpq hK hI
  rcases polyhedron_cases (isCompactPolyhedron_geomRealization hK) with h | h
  · exact (not_isIMNPolyhedron h p q hI).elim
  · rcases complex_cases hK with h' | h'
    · exact (not_isIMNPolyhedron h' p q hI).elim
    · exact fun X _ hn _ hX ↦ largeInductiveDimLe_mono hpq ((h' X hn).1 p hX)

/-- TBE-OP-4772: a complex whose realization is a `tr-I`-polyhedron is a `tr-I`-complex. -/
theorem op4772 : FedorchukTrIComplexEqualsTrIPolyhedron := by
  intro m K hK hI
  rcases complex_cases hK with h | h
  · exact (not_isTrIPolyhedron h hI).elim
  · exact fun X _ hn _ ⟨α, hX⟩ ↦ ⟨α, (h X hn).2 α hX⟩

/-- TBE-OP-4744: every `tr-I`-polyhedron is an `I`-polyhedron. -/
theorem op4744 : FedorchukTrIPolyhedronSubsetIPolyhedron := by
  intro L _ hL hI
  rcases polyhedron_cases hL with h | h
  · exact (not_isTrIPolyhedron h hI).elim
  · intro X _ hn _ ⟨n, hX⟩
    exact ⟨n, (h X hn).1 n hX⟩

/-- TBE-OP-4743: every `tr-I`-complex is an `I`-complex. -/
theorem op4743 : FedorchukTrIComplexSubsetIComplex := by
  intro m K hK hI
  rcases complex_cases hK with h | h
  · exact (not_isTrIComplex hK h hI).elim
  · intro X _ hn _ ⟨n, hX⟩
    exact ⟨n, (h X hn).1 n hX⟩

/-- TBE-OP-4741: every `I`-polyhedron is a `tr-I`-polyhedron. -/
theorem op4741 : FedorchukIPolyhedronSubsetTrIPolyhedron := by
  intro L _ hL hI
  rcases polyhedron_cases hL with h | h
  · exact (not_isIPolyhedron h hI).elim
  · exact fun X _ hn _ ⟨α, hX⟩ ↦ ⟨α, (h X hn).2 α hX⟩

/-- TBE-OP-4769: a compact polyhedron can be in `efd^{(0,q)}-c` and not be an
`I^{(0,q)}`-polyhedron. -/
theorem op4769 : ¬ FedorchukIMNPolyhedronEqualsEfdMN := by
  intro H
  refine EfdClass.op4606 fun L _ hL hE ↦ ?_
  rcases polyhedron_cases hL with h | h
  · have hA := isANRCompact_of_isCompactPolyhedron hL
    have : Nonempty L := hA.1
    obtain ⟨n, hn⟩ := EfdClass.exists_bound (NbhdExtensor.nbhdExt_of_isANRCompact hA) (by
      intro X _ hc hm hX
      exact hE X hc hm ⟨0, hX⟩)
    exact (not_isIMNPolyhedron h 0 n (H 0 n L n.zero_le hL fun X _ hc hm hX ↦ hn X hc hm hX)).elim
  · intro X _ hn _ ⟨n, hX⟩
    exact ⟨n, (h X hn).1 n hX⟩

end TopologyByExample.OpenProblems.Resolved.IPolyhedronClasses
