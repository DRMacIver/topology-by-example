/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.PathCover
public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Semilocal simple connectivity of compact CW complexes

At each attachment we use the open cell and the complement of its
centre. The latter has the homotopy type of the preceding complex. A
homotopy equivalence preserves semilocal simple connectivity because
it induces a faithful functor on fundamental groupoids.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

universe u

variable {X : Type u} [TopologicalSpace X]

open CWComplexes

/-- Induction over a compact CW complex by peeling off cells of maximal
dimension. The property can be transferred along homeomorphisms. -/
theorem compactCW_induction (P : ∀ (Y : Type u) [TopologicalSpace Y], Prop)
    (empty : ∀ (Y : Type u) [TopologicalSpace Y] [IsEmpty Y], P Y)
    (iso : ∀ {Y Z : Type u} [TopologicalSpace Y] [TopologicalSpace Z],
      (Y ≃ₜ Z) → P Z → P Y)
    (attach : ∀ {Y : Type u} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]
      {A : Set Y} {n : ℕ}, CellAttach Y A n → P A → P Y)
    (X : Type u) [TopologicalSpace X] [h : CWComplexSpace X] [CompactSpace X] :
    P X := by
  classical
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  have : Finite (Σ n, cw.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, cw.cell n)
  let U (S : Finset (Σ n, cw.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux (S : Finset (Σ n, cw.cell n)) (hs : IsClosed (U S)) : P (U S) := by
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      rcases S.eq_empty_or_nonempty with hS | hS
      · have : IsEmpty (U S) := ⟨fun z ↦ by simpa [U, hS] using z.property⟩
        exact empty _
      obtain ⟨c, hc, _, ht, ⟨ca⟩⟩ := cw_peel_max_cell S hS hs
      have hsub : U (S.erase c) ⊆ U S :=
        iUnion₂_subset fun _ hu _ hz ↦ mem_biUnion (Finset.mem_of_mem_erase hu) hz
      have : CompactSpace (U S) := isCompact_iff_compactSpace.mp hs.isCompact
      have hprev := ih (S.erase c) (Finset.erase_ssubset hc) ht
      exact attach ca (iso (subcomplexSubtypeHomeomorph hsub) hprev)
  have hU : U Finset.univ = univ := by
    simp only [U, Finset.mem_univ, iUnion_true, iUnion_sigma]
    exact Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  exact iso ((Homeomorph.setCongr hU).trans (Homeomorph.Set.univ X)).symm
    (aux Finset.univ (by rw [hU]; exact isClosed_univ))

/-- A homotopy equivalence detects homotopies of paths with fixed endpoints. -/
theorem Semilocal.of_homotopyEquiv {Y : Type*} [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (h : Semilocal Y) : Semilocal X := by
  intro x
  obtain ⟨V, hv, ht⟩ := h (e x)
  refine ⟨e ⁻¹' V, e.continuous.continuousAt.preimage_mem_nhds hv, ?_⟩
  intro a b p q hp hq
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  exact @CategoryTheory.Functor.map_injective _ _ _ _ (FundamentalGroupoid.mk a)
    (FundamentalGroupoid.mk b) E.functor E.faithful_functor _ _
    (ht (p.map e.continuous) (q.map e.continuous) hp hq)

private theorem trivialPaths_image {U : Set X} {V : Set U} (ht : TrivialPaths V) :
    TrivialPaths (Subtype.val '' V) := by
  intro a b p q hp hq
  have hsub : Subtype.val '' V ⊆ U := image_subset_iff.mpr fun y _ ↦ y.property
  have hp' : ∀ t, p t ∈ U := fun t ↦ hsub (hp t)
  have hq' : ∀ t, q t ∈ U := fun t ↦ hsub (hq t)
  have ha : a ∈ U := by simpa using hp' 0
  have hb : b ∈ U := by simpa using hp' 1
  let r : Path (⟨a, ha⟩ : U) ⟨b, hb⟩ :=
    ⟨⟨fun t ↦ ⟨p t, hp' t⟩, p.continuous.subtype_mk _⟩,
      Subtype.ext p.source, Subtype.ext p.target⟩
  let s : Path (⟨a, ha⟩ : U) ⟨b, hb⟩ :=
    ⟨⟨fun t ↦ ⟨q t, hq' t⟩, q.continuous.subtype_mk _⟩,
      Subtype.ext q.source, Subtype.ext q.target⟩
  have hr : ∀ t, r t ∈ V := fun t ↦
    (Subtype.val_injective.mem_set_image (s := V) (a := r t)).mp (hp t)
  have hs : ∀ t, s t ∈ V := fun t ↦
    (Subtype.val_injective.mem_set_image (s := V) (a := s t)).mp (hq t)
  exact congrArg (fun u ↦ Path.Homotopic.Quotient.map u
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X))) (ht r s hr hs)

private theorem semilocalAt_of_open {U : Set X} (ho : IsOpen U)
    (h : Semilocal U) {x : X} (hx : x ∈ U) : ∃ V ∈ 𝓝 x, TrivialPaths V := by
  obtain ⟨V, hv, ht⟩ := h ⟨x, hx⟩
  exact ⟨Subtype.val '' V, ho.isOpenMap_subtypeVal.image_mem_nhds hv, trivialPaths_image ht⟩

/-- Attaching a single cell preserves semilocal simple connectivity. -/
theorem semilocal_cellAttach [T2Space X] {A : Set X} {n : ℕ} (ca : CellAttach X A n)
    (ha : Semilocal A) : Semilocal X := by
  intro x
  by_cases hx : x ∈ A
  · cases n with
    | zero =>
      have ho : IsOpen A := isClosed_compl_iff.mp (by
        rw [ca.compl_eq_singleton_zero]; exact isClosed_singleton)
      exact semilocalAt_of_open ho ha hx
    | succ n =>
      exact semilocalAt_of_open isClosed_singleton.isOpen_compl
        (ha.of_homotopyEquiv ca.puncturedHomotopyEquiv)
        (fun h ↦ ca.center_mem_compl ((show x = ca.center from h) ▸ hx))
  · have : ContractibleSpace (Aᶜ : Set X) := ca.openCell_contractible
    exact semilocalAt_of_open ca.isClosed_A.isOpen_compl
      (fun _ ↦ ⟨univ, univ_mem, fun _ _ _ _ _ _ ↦ Subsingleton.elim ..⟩) hx

/-- Every compact CW complex admits the path-class covering. -/
theorem cw_semilocal (X : Type u) [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X] :
    Semilocal X :=
  compactCW_induction Semilocal (fun _ _ _ x ↦ isEmptyElim x)
    (fun e h ↦ h.of_homotopyEquiv e.toHomotopyEquiv)
    (fun ca ↦ semilocal_cellAttach ca) X


end TopologyByExample.AsphericalCW
