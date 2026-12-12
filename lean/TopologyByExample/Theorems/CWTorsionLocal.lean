/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Semilocal simple connectivity of compact CW complexes

Removing the centre of a newly attached positive-dimensional cell leaves a space
homotopy equivalent to the previous subcomplex. Together with the open cell this
gives a cover by two open subspaces on which we can test semilocal simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CWComplexes

/-- Any two paths with the same endpoints in a sufficiently small neighbourhood
are homotopic relative to their endpoints in the ambient space. -/
def SemilocallySimple (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ {a b : X} (p q : Path a b),
    (∀ t, p t ∈ U) → (∀ t, q t ∈ U) → p.Homotopic q

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Semilocal simple connectivity transfers across a homotopy equivalence. -/
lemma SemilocallySimple.of_equiv (e : ContinuousMap.HomotopyEquiv X Y) (h : SemilocallySimple Y) :
    SemilocallySimple X := by
  intro x
  obtain ⟨U, ho, hx, hu⟩ := h (e x)
  refine ⟨e ⁻¹' U, ho.preimage e.continuous, hx, ?_⟩
  intro a b p q hp hq
  apply Path.Homotopic.Quotient.eq.mp
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  apply E.fullyFaithfulFunctor.map_injective
    (X := FundamentalGroupoid.mk a) (Y := FundamentalGroupoid.mk b)
  exact Path.Homotopic.Quotient.eq.mpr
    (hu (p.map e.continuous) (q.map e.continuous) hp hq)

private lemma local_of_open {x : X} {V : Set X} (ho : IsOpen V) (hx : x ∈ V)
    (h : SemilocallySimple V) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ {a b : X} (p q : Path a b),
      (∀ t, p t ∈ U) → (∀ t, q t ∈ U) → p.Homotopic q := by
  obtain ⟨U, hu, hxu, h⟩ := h ⟨x, hx⟩
  refine ⟨Subtype.val '' U, ho.isOpenMap_subtypeVal _ hu, ⟨_, hxu, rfl⟩, ?_⟩
  intro a b p q hp hq
  have hsub : Subtype.val '' U ⊆ V := fun _ ⟨v, _, e⟩ ↦ e ▸ v.property
  have ha : a ∈ V := by simpa using hsub (hp 0)
  have hb : b ∈ V := by simpa using hsub (hp 1)
  let lift (r : Path a b) (hr : ∀ t, r t ∈ Subtype.val '' U) : Path (⟨a, ha⟩ : V) ⟨b, hb⟩ :=
    { toFun := fun t ↦ ⟨r t, hsub (hr t)⟩
      continuous_toFun := r.continuous.subtype_mk _
      source' := Subtype.ext r.source
      target' := Subtype.ext r.target }
  have hl (r : Path a b) (hr : ∀ t, r t ∈ Subtype.val '' U) (t) : lift r hr t ∈ U :=
    (Subtype.val_injective.mem_set_image (s := U) (a := lift r hr t)).mp (hr t)
  exact (h (lift p hp) (lift q hq) (hl p hp) (hl q hq)).map
    ⟨Subtype.val, continuous_subtypeVal⟩

private lemma attach_simple [T2Space Y] {A : Set Y} {n : ℕ} (ca : CellAttach Y A n)
    (h : SemilocallySimple A) : SemilocallySimple Y := by
  intro y
  by_cases hy : y ∈ A
  · cases n with
    | zero =>
      have hA : IsOpen A := isClosed_compl_iff.mp (by rw [ca.compl_eq_singleton_zero]; simp)
      exact local_of_open hA hy h
    | succ k =>
      exact local_of_open isClosed_singleton.isOpen_compl
        (show y ∈ ({ca.center}ᶜ : Set Y) from fun he ↦ ca.center_mem_compl (he ▸ hy))
        (h.of_equiv ca.puncturedHomotopyEquiv)
  · have := ca.openCell_contractible
    exact local_of_open ca.isClosed_A.isOpen_compl hy fun _ ↦
      ⟨univ, isOpen_univ, mem_univ _, fun p q _ _ ↦ SimplyConnectedSpace.paths_homotopic p q⟩

/-- Every compact CW complex is semilocally simply connected. -/
theorem cw_compact_semilocallySimple [h : CWComplexSpace X] [CompactSpace X] :
    SemilocallySimple X := by
  classical
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  let := cw
  have : Finite (Σ n, cw.cell n) :=
    CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, cw.cell n)
  have aux : ∀ S : Finset (Σ n, cw.cell n), IsClosed (⋃ c ∈ S, cwOpenCell c.1 c.2) →
      SemilocallySimple (⋃ c ∈ S, cwOpenCell c.1 c.2 : Set X) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hS
      by_cases hn : S.Nonempty
      · obtain ⟨c, hc, _, hc', ⟨ca⟩⟩ := cw_peel_max_cell S hn hS
        have hsub : (⋃ i ∈ S.erase c, cwOpenCell i.1 i.2) ⊆ (⋃ i ∈ S, cwOpenCell i.1 i.2) :=
          iUnion₂_subset fun i hi _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase hi) hx
        exact attach_simple ca ((ih _ (Finset.erase_ssubset hc) hc').of_equiv
          (subcomplexSubtypeHomeomorph hsub).toHomotopyEquiv)
      · rintro ⟨y, hy⟩
        simp [Finset.not_nonempty_iff_eq_empty.mp hn] at hy
  have hall : (⋃ c ∈ (Finset.univ : Finset (Σ n, cw.cell n)), cwOpenCell c.1 c.2) = univ := by
    ext x
    simp only [Finset.mem_univ, iUnion_true, mem_univ, iff_true]
    have hx : x ∈ ⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i := by
      exact (show (⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i) = univ from
        CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hn
    exact mem_iUnion.mpr ⟨⟨n, i⟩, hi⟩
  have hs := aux Finset.univ (by rw [hall]; exact isClosed_univ)
  rw [hall] at hs
  exact hs.of_equiv (Homeomorph.Set.univ X).symm.toHomotopyEquiv

end TopologyByExample.CWComplexes
