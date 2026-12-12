/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Semilocal simple connectivity of compact CW-complexes

A loop in a small enough open neighbourhood of any point contracts in the whole space.
Peel off a cell of maximal dimension. In its interior we use the contraction of the
open cell. Away from its centre, the punctured space is homotopy equivalent to the
previous subcomplex. Homotopy equivalences reflect null-homotopy of based loops, so
we can pull back the neighbourhoods from the previous step.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWFirstHomology

open CWComplexes

universe u v

/-- Semilocal simple connectivity with the basepoint of the loop free to vary in the
chosen neighbourhood. -/
private def SmallLoops (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
    ∀ y : X, ∀ γ : Path y y, (∀ t, γ t ∈ U) → Path.Homotopic γ (Path.refl y)

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private theorem of_equiv (e : ContinuousMap.HomotopyEquiv X Y) (h : SmallLoops Y) :
    SmallLoops X := by
  intro x
  obtain ⟨U, ho, hx, hU⟩ := h (e x)
  refine ⟨e ⁻¹' U, ho.preimage e.continuous, hx, fun y γ hγ ↦ ?_⟩
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  apply Path.Homotopic.Quotient.eq.mp
  apply E.fullyFaithfulFunctor.map_injective
    (X := FundamentalGroupoid.mk y) (Y := FundamentalGroupoid.mk y)
  exact Path.Homotopic.Quotient.eq.mpr (hU _ (γ.map e.continuous) hγ)

private theorem of_open {A : Set X} (ho : IsOpen A) (h : SmallLoops A)
    {x : X} (hx : x ∈ A) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y : X, ∀ γ : Path y y, (∀ t, γ t ∈ U) → Path.Homotopic γ (Path.refl y) := by
  obtain ⟨U, hU, hxU, hl⟩ := h ⟨x, hx⟩
  refine ⟨Subtype.val '' U, ho.isOpenMap_subtypeVal _ hU,
    ⟨⟨x, hx⟩, hxU, rfl⟩, fun y γ hγ ↦ ?_⟩
  have hm (t : I) : γ t ∈ A := by
    obtain ⟨a, _, ha⟩ := hγ t
    exact ha ▸ a.property
  let y' : A := ⟨y, γ.source ▸ hm 0⟩
  let δ : Path y' y' := ⟨⟨fun t ↦ ⟨γ t, hm t⟩, γ.continuous.subtype_mk _⟩,
    Subtype.ext γ.source, Subtype.ext γ.target⟩
  have hd (t : I) : δ t ∈ U := by
    obtain ⟨a, ha, he⟩ := hγ t
    exact (show a = δ t from Subtype.ext he) ▸ ha
  exact (hl y' δ hd).map ⟨Subtype.val, continuous_subtypeVal⟩

private theorem of_attachment [T2Space X] {A : Set X} {d : ℕ} (ca : CellAttach X A d)
    (h : SmallLoops A) : SmallLoops X := by
  intro x
  by_cases hx : x ∈ A
  · cases d with
    | zero =>
      have ho : IsOpen A := isClosed_compl_iff.mp (by
        rw [ca.compl_eq_singleton_zero]
        exact isClosed_singleton)
      exact of_open ho h hx
    | succ k =>
      have hx' : x ∈ ({ca.center}ᶜ : Set X) :=
        fun he ↦ ca.center_mem_compl ((mem_singleton_iff.mp he) ▸ hx)
      exact of_open isClosed_singleton.isOpen_compl (of_equiv ca.puncturedHomotopyEquiv h) hx'
  · have := ca.openCell_contractible
    exact of_open ca.isClosed_A.isOpen_compl
      (fun _ ↦ ⟨univ, isOpen_univ, trivial, fun _ γ _ ↦
        SimplyConnectedSpace.paths_homotopic γ _⟩) hx

/-- Every point in a compact CW-complex has an open neighbourhood in which all loops
are null-homotopic in the ambient complex, relative to their endpoints. -/
theorem small_loops [h : CWComplexSpace X] [CompactSpace X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y : X, ∀ γ : Path y y, (∀ t, γ t ∈ U) → Path.Homotopic γ (Path.refl y) := by
  classical
  have : T2Space X := h.t2
  obtain ⟨hCW⟩ := h.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW
  have : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, hCW.cell n)
  let cells (S : Finset (Σ n, hCW.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux (S : Finset (Σ n, hCW.cell n)) (hc : IsClosed (cells S)) :
      SmallLoops (cells S) := by
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      rcases S.eq_empty_or_nonempty with rfl | hn
      · rintro ⟨z, hz⟩
        simp [cells] at hz
      obtain ⟨c, hm, _, hc', ⟨ca⟩⟩ := cw_peel_max_cell S hn hc
      have hs : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ he _ hz ↦ mem_biUnion (Finset.mem_of_mem_erase he) hz
      exact of_attachment ca (of_equiv (subcomplexSubtypeHomeomorph hs).toHomotopyEquiv
        (ih (S.erase c) (Finset.erase_ssubset hm) hc'))
  have hall : cells Finset.univ = univ := by
    simp only [cells, Finset.mem_univ, iUnion_true]
    rw [iUnion_sigma]
    exact Topology.CWComplex.iUnion_openCell_eq_complex
  have ha := aux Finset.univ (by rw [hall]; exact isClosed_univ)
  rw [hall] at ha
  exact of_equiv (Homeomorph.Set.univ X).symm.toHomotopyEquiv ha x

end TopologyByExample.CWFirstHomology
