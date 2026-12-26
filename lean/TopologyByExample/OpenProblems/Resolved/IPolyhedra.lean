/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.PolyhedronInd
import TopologyByExample.OpenProblems.Resolved.Polyhedron
import TopologyByExample.OpenProblems.Resolved.PolyhedronExtensor
import TopologyByExample.OpenProblems.Resolved.ClosedUnions
import TopologyByExample.OpenProblems.Resolved.TestSpace
import TopologyByExample.OpenProblems.Resolved.TestSum

/-!
# Complexes and polyhedra which detect finite inductive dimension

A finite simplicial complex or a compact polyhedron is of one of two kinds. If it is connected, all
inductive dimensions modulo it vanish on normal spaces of covering dimension at most one, and there
are such spaces without large inductive dimension. If it is disconnected, the inductive dimensions
modulo it bound the large inductive dimension, in the finite and in the transfinite case. This
settles several questions on the classes of `I`-complexes and `I`-polyhedra.

The coincidence of these classes with the class of disconnected complexes and polyhedra is a result
of V. V. Fedorchuk, *Dimensions K-Ind and L-Ind. Some answers*, Topology Appl. 158 (2011).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Polyhedron

open QagtPartQ1 ClosedUnions

variable {m : ℕ} {K : Set (Finset (Fin m))} {X : Type} [TopologicalSpace X]

/-! ### Connected case -/

section Connected

theorem kIndLe_of_isAbsExtensor [NormalSpace X] (hK : IsSimplicialComplex m K)
    (hX : IsAbsExtensor X (GeomRealization K)) (n : ℕ) : KIndLe n K X := by
  refine ⟨fun k S ↦ S = ∅ ∨ (S = univ ∧ 0 < k), Or.inr ⟨rfl, n.succ_pos⟩,
    fun S h ↦ h.resolve_right fun h ↦ lt_irrefl _ h.2, fun k S hS F hF hFK ↦ ?_⟩
  obtain ⟨U, h1, h2, h3⟩ := system_step hK hX (hS.imp_right And.left) F hF hFK
  exact ⟨U, h1, h2, Or.inl h3⟩

theorem classTrKIndLe_of_isAbsExtensor [NormalSpace X] {ι : Type} {m : ι → ℕ}
    {K : ∀ i, Set (Finset (Fin (m i)))} (hK : ∀ i, IsSimplicialComplex (m i) (K i))
    (hX : ∀ i, IsAbsExtensor X (GeomRealization (K i))) (α : Ordinal.{0}) :
    ClassTrKIndLe α m K X := by
  refine ⟨fun k S ↦ S = ∅ ∨ (S = univ ∧ 0 < k), Or.inr ⟨rfl, zero_lt_one.trans_le le_self_add⟩,
    fun S h ↦ h.resolve_right fun h ↦ lt_irrefl _ h.2, fun β S hβ hS i F hF hFK ↦ ?_⟩
  obtain ⟨U, h1, h2, h3⟩ := system_step (hK i) (hX i) (hS.imp_right And.left) F hF hFK
  exact ⟨U, h1, h2, 0, hβ, Or.inl h3⟩

theorem lIndLe_of_isAbsExtensor {L : Type} [TopologicalSpace L] (hX : IsAbsExtensor X L) (n : ℕ) :
    LIndLe n L X := by
  refine ⟨fun k S ↦ S = ∅ ∨ (S = univ ∧ 0 < k), Or.inr ⟨rfl, n.succ_pos⟩,
    fun S h ↦ h.resolve_right fun h ↦ lt_irrefl _ h.2, fun k S hS F hF f hf ↦ ?_⟩
  obtain ⟨U, h1, h2, h3, h4⟩ := map_step hX (hS.imp_right And.left) F hF f hf
  exact ⟨U, h1, h2, h3, Or.inl h4⟩

theorem classTrLIndLe_of_isAbsExtensor {ι : Type} {L : ι → Type} {tL : ∀ i, TopologicalSpace (L i)}
    (hX : ∀ i, IsAbsExtensor X (L i)) (α : Ordinal.{0}) : ClassTrLIndLe α L tL X := by
  refine ⟨fun k S ↦ S = ∅ ∨ (S = univ ∧ 0 < k), Or.inr ⟨rfl, zero_lt_one.trans_le le_self_add⟩,
    fun S h ↦ h.resolve_right fun h ↦ lt_irrefl _ h.2, fun β S hβ hS i F hF f hf ↦ ?_⟩
  obtain ⟨U, h1, h2, h3, h4⟩ := map_step (hX i) (hS.imp_right And.left) F hF f hf
  exact ⟨U, h1, h2, h3, 0, hβ, Or.inl h4⟩

end Connected

/-! ### Disconnected case -/

/-- Finite and transfinite dimensions modulo `K` bound the large inductive dimension. -/
def Detects (P : ℕ → ∀ (X : Type) [TopologicalSpace X], Prop)
    (Q : Ordinal.{0} → ∀ (X : Type) [TopologicalSpace X], Prop) : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X →
    (∀ n, P n X → LargeInductiveDimLe n X) ∧ ∀ α, Q α X → TransfiniteLargeIndLe α X

theorem largeInductiveDimLe_of_sep [NormalSpace X] {R : ℕ → Set X → Prop}
    (h0 : ∀ S, R 0 S → S = ∅) (h : ∀ k S, IsClosed S → R (k + 1) S → Separates (R k) S) {n : ℕ}
    (hn : R (n + 1) univ) : LargeInductiveDimLe n X :=
  Attach.largeInductiveDimLe_of_isClosedEmbedding (Homeomorph.Set.univ X).symm.isClosedEmbedding
    ((cut_succ_iff isClosed_univ).1 (cut_of_sep h0 h _ _ isClosed_univ hn))

theorem transfiniteLargeIndLe_of_sep {R : Ordinal.{0} → Set X → Prop}
    (h0 : ∀ S, R 0 S → S = ∅)
    (h : ∀ β S, IsClosed S → 0 < β → R β S → Separates (fun T ↦ ∃ γ < β, R γ T) S)
    {α : Ordinal.{0}}
    (hα : R (1 + α) univ) : TransfiniteLargeIndLe α X := by
  obtain ⟨R', ⟨h0', h'⟩, hR'⟩ := rank_of_sep h0 h _ _ isClosed_univ hα
  exact ⟨R', hR', h0', h'⟩

theorem detects_complex (hK : IsSimplicialComplex m K) {V : Set (Fin m)} (hV : V.Nonempty)
    (hV' : Vᶜ.Nonempty) (hVK : ∀ s ∈ K, (s : Set (Fin m)) ⊆ V ∨ ↑s ⊆ Vᶜ) :
    Detects (fun n X _ ↦ KIndLe n K X) fun α X _ ↦ TrKIndLe α K X := by
  intro X _ _
  constructor
  · rintro n ⟨R, hR, h0, h⟩
    exact largeInductiveDimLe_of_sep h0
      (fun k S _ hS ↦ sep_of_system hV hV' hVK hK (h k S hS)) hR
  · rintro α ⟨R, hR, h0, h⟩
    exact transfiniteLargeIndLe_of_sep h0
      (fun β S _ hβ hS ↦ sep_of_system (T := fun T ↦ ∃ γ < β, R γ T) hV hV' hVK hK
        (h β S hβ hS)) hR

theorem detects_polyhedron (hK : IsSimplicialComplex m K) {V : Set (Fin m)} (hV : V.Nonempty)
    (hV' : Vᶜ.Nonempty) (hVK : ∀ s ∈ K, (s : Set (Fin m)) ⊆ V ∨ ↑s ⊆ Vᶜ) {L : Type}
    [TopologicalSpace L] (e : L ≃ₜ GeomRealization K) :
    Detects (fun n X _ ↦ LIndLe n L X) fun α X _ ↦ TrLIndLe α L X := by
  let M : Set (Fin m) → Set L := fun V ↦ ⋃ v ∈ V, {x | 0 < (e x).val v}
  have hM : ∀ V, IsOpen (M V) := fun V ↦ isOpen_biUnion fun v _ ↦ isOpen_lt continuous_const
    ((continuous_apply v).comp (continuous_subtypeVal.comp e.continuous))
  have hne : ∀ V : Set (Fin m), V.Nonempty → (M V).Nonempty := by
    rintro V ⟨v, hv⟩
    refine ⟨e.symm (vert hK v), mem_biUnion hv ?_⟩
    change 0 < (e (e.symm (vert hK v))).val v
    rw [e.apply_symm_apply, vert_apply]
    simp
  have hd : Disjoint (M V) (M Vᶜ) := by
    refine disjoint_left.2 fun x hx hx' ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.1 hx
    obtain ⟨w, hw, hxw⟩ := mem_iUnion₂.1 hx'
    obtain ⟨-, -, s, hs, hxs⟩ := (e x).property
    rcases hVK s hs with h | h
    · exact hw (h (hxs w (ne_of_gt hxw)))
    · exact h (hxs v (ne_of_gt hxv)) hv
  have hu : M V ∪ M Vᶜ = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨h0, h1, -⟩ := (e x).property
    obtain ⟨v, -, hv⟩ := Finset.exists_ne_zero_of_sum_ne_zero (h1.trans_ne one_ne_zero)
    have hv' : 0 < (e x).val v := lt_of_le_of_ne (h0 v) hv.symm
    by_cases h : v ∈ V
    exacts [Or.inl (mem_biUnion h hv'), Or.inr (mem_biUnion h hv')]
  intro X _ _
  constructor
  · rintro n ⟨R, hR, h0, h⟩
    exact largeInductiveDimLe_of_sep h0
      (fun k S _ hS ↦ sep_of_map (hM _) (hM _) (hne _ hV) (hne _ hV') hd hu (h k S hS)) hR
  · rintro α ⟨R, hR, h0, h⟩
    exact transfiniteLargeIndLe_of_sep h0
      (fun β S _ hβ hS ↦ sep_of_map (T := fun T ↦ ∃ γ < β, R γ T) (hM _) (hM _) (hne _ hV)
        (hne _ hV') hd hu (h β S hβ hS)) hR

/-! ### The dichotomy -/

/-- The space is an absolute extensor for all normal spaces of covering dimension at most one. -/
def ExtendsCurves (L : Type) [TopologicalSpace L] : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → TopologyByExample.CoveringDimLe X 1 →
    IsAbsExtensor X L

theorem complex_cases (hK : IsSimplicialComplex m K) : ExtendsCurves (GeomRealization K) ∨
    Detects (fun n X _ ↦ KIndLe n K X) fun α X _ ↦ TrKIndLe α K X := by
  rcases joined_or_split hK with h | ⟨V, hV, hV', hVK⟩
  · exact Or.inl fun X _ _ hX ↦ isAbsExtensor_of_joined hK h hX
  · exact Or.inr (detects_complex hK hV hV' hVK)

theorem polyhedron_cases {L : Type} [TopologicalSpace L] (hL : IsCompactPolyhedron L) :
    ExtendsCurves L ∨ Detects (fun n X _ ↦ LIndLe n L X) fun α X _ ↦ TrLIndLe α L X := by
  obtain ⟨m, K, hK, ⟨e⟩⟩ := hL
  rcases joined_or_split hK with h | ⟨V, hV, hV', hVK⟩
  · refine Or.inl fun X _ _ hX F hF f hf ↦ ?_
    obtain ⟨g, hg, hgf⟩ := isAbsExtensor_of_joined hK h hX F hF (e ∘ f) (e.continuous.comp hf)
    exact ⟨e.symm ∘ g, e.symm.continuous.comp hg, fun x ↦ by simp [hgf]⟩
  · exact Or.inr (detects_polyhedron hK hV hV' hVK e)

theorem not_isIComplex (hK : IsSimplicialComplex m K) (h : ExtendsCurves (GeomRealization K)) :
    ¬ IsIComplex K := by
  obtain ⟨X, _, hn, h1, hX, hd, -⟩ := TestSum.exists_test_sum
  intro hI
  obtain ⟨d, hd'⟩ := hI X hn h1 ⟨0, kIndLe_of_isAbsExtensor hK (h X hn hX) 0⟩
  exact hd d hd'

theorem not_isIPolyhedron {L : Type} [TopologicalSpace L] (h : ExtendsCurves L) :
    ¬ IsIPolyhedron L := by
  obtain ⟨X, _, hn, h1, hX, hd, -⟩ := TestSum.exists_test_sum
  intro hI
  obtain ⟨d, hd'⟩ := hI X hn h1 ⟨0, lIndLe_of_isAbsExtensor (h X hn hX) 0⟩
  exact hd d hd'

/-! ### The questions -/

/-- A complex whose realization is an `I`-polyhedron is an `I`-complex. -/
theorem op4738 : FedorchukIComplexEqualsIPolyhedron := by
  intro m K hK hL
  rcases complex_cases hK with h | h
  · exact (not_isIPolyhedron h hL).elim
  · exact fun X _ hn _ ⟨n, hX⟩ ↦ ⟨n, (h X hn).1 n hX⟩

/-- Every `I`-complex is a `tr-I`-complex. -/
theorem op4739 : FedorchukIComplexSubsetTrIComplex := by
  intro m K hK hI
  rcases complex_cases hK with h | h
  · exact (not_isIComplex hK h hI).elim
  · exact fun X _ hn _ ⟨α, hX⟩ ↦ ⟨α, (h X hn).2 α hX⟩

/-- A complex is an `I`-complex if and only if it bounds the large inductive dimension of the spaces
of dimension zero modulo the complex. -/
theorem op4740 : FedorchukIComplexUnionOfI0N := by
  intro m K hK
  rcases complex_cases hK with h | h
  · refine iff_of_false (not_isIComplex hK h) ?_
    rintro ⟨n, hn'⟩
    obtain ⟨X, _, hn, h1, hX, hd, -⟩ := TestSum.exists_test_sum
    exact hd n (hn' X hn h1 (kIndLe_of_isAbsExtensor hK (h X hn hX) 0))
  · exact iff_of_true (fun X _ hn _ ⟨n, hX⟩ ↦ ⟨n, (h X hn).1 n hX⟩)
      ⟨0, fun X _ hn _ hX ↦ (h X hn).1 0 hX⟩

/-- A compact polyhedron is an `I`-polyhedron if and only if it bounds the large inductive dimension
of the spaces of dimension zero modulo the polyhedron. -/
theorem op4742 : FedorchukIPolyhedronUnionOfI0N := by
  intro L _ hL
  rcases polyhedron_cases hL with h | h
  · refine iff_of_false (not_isIPolyhedron h) ?_
    rintro ⟨n, hn'⟩
    obtain ⟨X, _, hn, h1, hX, hd, -⟩ := TestSum.exists_test_sum
    exact hd n (hn' X hn h1 (lIndLe_of_isAbsExtensor (h X hn hX) 0))
  · exact iff_of_true (fun X _ hn _ ⟨n, hX⟩ ↦ ⟨n, (h X hn).1 n hX⟩)
      ⟨0, fun X _ hn _ hX ↦ (h X hn).1 0 hX⟩

/-- A class of complexes which detects transfinite large inductive dimension contains a
`tr-I`-complex. -/
theorem op4770 : FedorchukTrClassComplexContainsTrIComplex := by
  intro ι m K _ hK h
  by_contra! hcon
  have hE : ∀ i, ExtendsCurves (GeomRealization (K i)) := fun i ↦ by
    rcases complex_cases (hK i) with h | h
    · exact h
    · exact (hcon i fun X _ hn _ ⟨α, hX⟩ ↦ ⟨α, (h X hn).2 α hX⟩).elim
  obtain ⟨X, _, hn, h1, hX, -, hd⟩ := TestSum.exists_test_sum
  obtain ⟨β, hβ⟩ := h X hn h1 ⟨0, classTrKIndLe_of_isAbsExtensor hK (fun i ↦ hE i X hn hX) 0⟩
  exact hd β hβ

/-- A class of compact polyhedra which detects transfinite large inductive dimension contains a
`tr-I`-polyhedron. -/
theorem op4771 : FedorchukTrClassPolyhedronContainsTrIPolyhedron := by
  intro ι L tL _ hL h
  by_contra! hcon
  have hE : ∀ i, ExtendsCurves (L i) := fun i ↦ by
    rcases polyhedron_cases (hL i) with h | h
    · exact h
    · exact (hcon i fun X _ hn _ ⟨α, hX⟩ ↦ ⟨α, (h X hn).2 α hX⟩).elim
  obtain ⟨X, _, hn, h1, hX, -, hd⟩ := TestSum.exists_test_sum
  obtain ⟨β, hβ⟩ := h X hn h1 ⟨0, classTrLIndLe_of_isAbsExtensor (fun i ↦ hE i X hn hX) 0⟩
  exact hd β hβ

end TopologyByExample.OpenProblems.Resolved.Polyhedron
