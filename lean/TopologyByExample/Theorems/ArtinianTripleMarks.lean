/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianClosedTriple
public import TopologyByExample.Theorems.ArtinianMarkedCommutingSet
public import TopologyByExample.Theorems.ArtinianMarkedCutBase
public import TopologyByExample.Theorems.ArtinianMarkedLayers

/-!
# Enlarging one of three closed fibres

Two retained closed points with a common generisation prevent
collectionwise Hausdorffness. A nonsingleton fibre at a third closed
point rules out the D-space property, independently of the retained
isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X} {A : Prop} {E : Set X}

/-- The fibres to enlarge include the third point but neither of the
first two. All isolated points are treated alike. -/
structure PairMarks (A : Prop) (E : Set X) : Prop where
  /-- The exceptional set on isolated points. -/
  isolated : ∀ x : X, IsOpen ({x} : Set X) → (x ∉ E ↔ A)
  /-- A closed triple witnessing the two failures. -/
  triple : ∃ b c d z : X, IsClosed ({b} : Set X) ∧ IsClosed ({c} : Set X) ∧
    IsClosed ({d} : Set X) ∧ b ≠ c ∧ b ∉ E ∧ c ∉ E ∧ d ∈ E ∧ z ⤳ b ∧ z ⤳ c

/-- The endpoint and cut tests common to the constructions. -/
structure PairTests (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (A : Prop) :
    Prop where
  /-- A singleton is open exactly in the requested case. -/
  isolated : HasIsolatedPoint Y ↔ A
  /-- Some singleton is closed. -/
  closed : HasClosedPoint Y
  /-- Some neighbourhood assignment admits no closed discrete kernel. -/
  not_d : ¬VanDouwenDSpace Y
  /-- A closed pair fails separation. -/
  not_cwh : ¬CollectionwiseHausdorffSpace Y
  /-- The obstruction already involves countable closed sets. -/
  not_pseudo : ¬PseudonormalSpace Y
  /-- Each isolated cut gives a cut when isolated points are retained. -/
  cut : A → HasIsolatedCut X → HasCutPoint Y

variable [ArtinianSpace X] [T0Space X] [Infinite X] [PreconnectedSpace X]

omit [PreconnectedSpace X] [Infinite X] in
/-- Test the three closed fibres and the isolated fibres separately. -/
theorem PairMarks.tests (q : PairMarks A E) (h : IndiscreteFibres m p)
    (hs : ∀ x, m x = 1 ↔ x ∉ E) : PairTests X Y A := by
  obtain ⟨b, c, d, z, hb, hc, hd, hbc, he, hf, hg, hzb, hzc⟩ := q.triple
  have h₁ := (hs b).mpr he
  have h₂ := (hs c).mpr hf
  refine ⟨?_, h.endpoints.2.mpr ⟨b, hb, h₁⟩, ?_, ?_,
    not_pseudo h hzb hzc hb hc hbc.symm (h₁.trans_le one_le_aleph0),
    keep_isolated_cut h fun x ha ho _ ↦ (hs x).mpr ((q.isolated x ho).mpr ha)⟩
  · rw [h.endpoints.1]
    constructor
    · rintro ⟨x, hx, hx'⟩
      exact (q.isolated x hx).mp ((hs x).mp hx')
    intro ha
    obtain ⟨x, hx, -⟩ := InfiniteBase.isolated d
    exact ⟨x, hx, (hs x).mpr ((q.isolated x hx).mpr ha)⟩
  · intro hv
    obtain ⟨x, hx, -, hm⟩ := h.dSpace_iff.mp hv d
    have heq : x = d := hx.mem_closed hd (mem_singleton d)
    exact (hs x).mp hm (heq.symm ▸ hg)
  exact fun hy ↦ hbc (h.collectionwiseHausdorff_iff.mp hy z b c hzb hzc hb h₁ hc h₂)

/-- Reserve one closed point of the triple. Add middle points to force
its stabilizer and a common fixed point outside the exceptional set. -/
theorem pair_marks [AbelianHomeomorphismGroup X] (h : ClosedTriple X)
    (hu : Controlled (univ : Set X)) (A : Prop) :
    ∃ (E : Set X) (u v w : X), PairMarks A E ∧ E.Finite ∧ u ∈ E ∧ v ∈ E ∧ v ≠ u ∧ w ∉ E ∧
      ∀ f : X ≃ₜ X, (∀ x, x ∈ E ↔ f x ∈ E) → f w = w ∧ ∀ x ∈ E, f x = x := by
  classical
  obtain ⟨b, c, d, z, hb, hc, hd, hbc, hbd, hcd, hzb, hzc⟩ := h
  let D := {x : X | x = d ∨ (¬A ∧ IsOpen ({x} : Set X))}
  have hf : D.Finite := (finite_ends X).subset (by
    rintro x (rfl | hx)
    · exact Or.inr hd
    exact Or.inl hx.2)
  have hn (x : X) (hx : x ∈ D) : ¬Middle x := by
    rcases hx with rfl | hx
    · exact fun h ↦ h.2 hd
    exact fun h ↦ h.1 hx.2
  obtain ⟨E, u, v, w, he, hu', hv, hvu, hw, ht, hfix⟩ :=
    controlled_marks hf (fun x _ ↦ hu x (mem_univ _)) hn
  have cl (x : X) (hx : IsClosed ({x} : Set X)) : x ∈ E ↔ x = d := by
    have hno : ¬IsOpen ({x} : Set X) := fun ho ↦ no_clopen x ⟨hx, ho⟩
    rw [ht x (fun h ↦ h.2 hx)]
    simp [D, hno]
  refine ⟨E, u, v, w, ⟨?_, b, c, d, z, hb, hc, hd, hbc, mt (cl b hb).mp hbd,
    mt (cl c hc).mp hcd, (cl d hd).mpr rfl, hzb, hzc⟩, he, hu', hv, hvu, hw, hfix⟩
  intro x hx
  have hxd : x ≠ d := fun he ↦ no_clopen x ⟨he.symm ▸ hd, hx⟩
  simp [ht x (fun h ↦ h.1 hx), D, hx, hxd]

end TopologyByExample.MarkedFibres.InfiniteBase
