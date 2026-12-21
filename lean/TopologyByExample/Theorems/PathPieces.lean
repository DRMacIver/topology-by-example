/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Homotopy groups on unions of path components

Every based cube stays in the piece containing its basepoint. A homotopy
between loops in one piece stays there too. Neither piece needs to be open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PathPieces

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

local instance : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
  ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))

private theorem subsingleton_at {S : Set Y} [hs : AsphericalSpace S] {y : Y}
    (hy : y ∈ S) (h : ∀ z, Joined y z → z ∈ S) (n : ℕ) (hn : 2 ≤ n) :
    Subsingleton (HomotopyGroup.Pi n Y y) := by
  have h0 : (fun _ : Fin n ↦ (0 : I)) ∈ Cube.boundary (Fin n) :=
    ⟨⟨0, by omega⟩, Or.inl rfl⟩
  have hm (p : GenLoop (Fin n) Y y) (t : Fin n → I) : p t ∈ S := by
    apply h
    have hj := (PathConnectedSpace.joined (fun _ : Fin n ↦ (0 : I)) t).map p.val.continuous
    rw [p.property _ h0] at hj
    exact hj
  let lift (p : GenLoop (Fin n) Y y) : GenLoop (Fin n) S ⟨y, hy⟩ :=
    ⟨⟨fun t ↦ ⟨p t, hm p t⟩, p.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (p.property t ht)⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  have he : GenLoop.Homotopic (lift p) (lift q) :=
    Quotient.exact ((hs.out ⟨y, hy⟩ n hn).elim ⟦lift p⟧ ⟦lift q⟧)
  obtain ⟨H⟩ := he
  exact ⟨H.compContinuousMap (ContinuousMap.subtypeVal S)⟩

private theorem injective_on_piOne {S : Set Y}
    (h : ∀ a b, Joined a b → (a ∈ S ↔ b ∈ S)) (x : S) :
    Function.Injective (FundamentalGroup.map (ContinuousMap.subtypeVal S) x) := by
  rintro ⟨a⟩ ⟨b⟩ hab
  replace hab := congrArg CategoryTheory.End.asHom hab
  congr 1
  induction a using Path.Homotopic.Quotient.ind with | mk p =>
  induction b using Path.Homotopic.Quotient.ind with | mk q =>
  have hh : (p.map continuous_subtypeVal).Homotopic (q.map continuous_subtypeVal) :=
    Path.Homotopic.Quotient.exact hab
  obtain ⟨H⟩ := hh
  have hm (u : I × I) : H u ∈ S := by
    let γ := H.evalAt u.2
    have hj : Joined (γ 0) (γ u.1) := (PathConnectedSpace.joined 0 u.1).map γ.continuous
    rw [γ.source] at hj
    exact (h _ _ hj).mp (p u.2).property
  exact Path.Homotopic.Quotient.eq.mpr ⟨{
    toFun := fun u ↦ ⟨H u, hm u⟩
    continuous_toFun := H.continuous.subtype_mk _
    map_zero_left := fun t ↦ Subtype.ext (H.apply_zero t)
    map_one_left := fun t ↦ Subtype.ext (H.apply_one t)
    prop' := fun s t ht ↦ Subtype.ext (H.prop' s t ht)
  }⟩

variable {i : X → Y} (hi : IsEmbedding i)
  (hp : ∀ a b : Y, Joined a b → (a ∈ range i ↔ b ∈ range i))

include hi hp

/-- Adjoining a contractible remainder separated by paths preserves asphericity. -/
theorem aspherical [AsphericalSpace X] [ContractibleSpace ((range i)ᶜ : Set Y)] :
    AsphericalSpace Y := by
  constructor
  intro y n hn
  by_cases hy : y ∈ range i
  · have : AsphericalSpace (range i) :=
      (CWComplexes.asphericalSpace_iff_of_homotopyEquiv hi.toHomeomorph.toHomotopyEquiv).mp
        inferInstance
    exact subsingleton_at hy (fun z hz ↦ (hp y z hz).mp hy) n hn
  have : AsphericalSpace ((range i)ᶜ : Set Y) := CWComplexes.contractible_aspherical
  exact subsingleton_at (show y ∈ (range i)ᶜ from hy)
    (fun z hz ↦ mt (hp y z hz).mpr hy) n hn

/-- Torsion-freeness of the fundamental groups passes to any subspace that
is a union of path components. -/
theorem torsionFree [h : TorsionFreeFundamentalGroupSpace Y] :
    TorsionFreeFundamentalGroupSpace X := by
  apply (CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv
    hi.toHomeomorph.toHomotopyEquiv).mpr
  refine ⟨fun x g n hn hg ↦ ?_⟩
  apply injective_on_piOne hp x
  rw [map_one]
  exact h.out _ _ n hn (by rw [← map_pow, hg, map_one])

end TopologyByExample.PathPieces
