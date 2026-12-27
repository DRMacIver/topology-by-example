/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Reduction
public import TopologyByExample.Theorems.SingularHomologyBase
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Homology in covers of compact matrix groups

A simply connected, locally path connected compact neighbourhood
extensor which is a retract of a compact Hausdorff group has split injections on singular homology
into every surjective cover of a single compact connected matrix group.
In particular the same torsion is present on all these covers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open CategoryTheory

variable {X Y E : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E]

/-- A homotopy domination splits on homology. -/
theorem split_homology {i : C(X, Y)} {r : C(Y, X)}
    (h : (r.comp i).Homotopic (ContinuousMap.id X)) (R : Type) [CommRing R] (n : ℕ) :
    LeftInverse (singularHomologyMap R r n).hom (singularHomologyMap R i n).hom := by
  intro x
  have he := singularHomologyMap_congr_homotopic R h n
  rw [singularHomologyMap_comp, singularHomologyMap_id] at he
  change (singularHomologyMap R i n ≫ singularHomologyMap R r n) x = x
  rw [he]
  rfl

variable [SimplyConnectedSpace X] [LocallyPathConnectedSpace X]

/-- Homotopy domination of a simply connected, locally path connected space
persists upon passing to a surjective cover. -/
theorem domination_cover {i : C(X, Y)} {r : C(Y, X)}
    (h : (r.comp i).Homotopic (ContinuousMap.id X)) {q : E → Y}
    (hq : IsCoveringMap q) (hs : Surjective q) :
    ∃ (j : C(X, E)) (p : C(E, X)), (p.comp j).Homotopic (ContinuousMap.id X) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨y, hy⟩ := hs (i x)
  obtain ⟨j, ⟨-, hj⟩, -⟩ := hq.existsUnique_continuousMap_lifts i x y hy
  let p := r.comp ⟨q, hq.continuous⟩
  have eq : p.comp j = r.comp i :=
    ContinuousMap.ext fun z ↦ congrArg r (congrFun hj z)
  exact ⟨j, p, eq.symm ▸ h⟩

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [T2Space G] [CompactSpace X] [T2Space X]

/-- Torsion on a simply connected, locally path connected compact group retract that is a
neighbourhood extensor survives on all covers of one compact connected matrix group. -/
theorem CompactANE.torsion_in_matrix_covers (hX : CompactANE X)
    {e : X → G} {r : G → X} (he : Continuous e) (hr : Continuous r) (hre : LeftInverse r e)
    {n : ℕ} {m : ℤ} {a : SingularHomology ℤ X n} (ha : a ≠ 0) (hm : m • a = 0) :
    ∃ (L : Type) (_ : Group L) (_ : TopologicalSpace L),
      IsTopologicalGroup L ∧ CompactSpace L ∧ T2Space L ∧ ConnectedSpace L ∧
      (∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι)
        (ρ : L →* Matrix.unitaryGroup ι ℂ), Continuous ρ ∧ Injective ρ) ∧
      ∀ (D : Type) [TopologicalSpace D] (q : D → L), IsCoveringMap q → Surjective q →
        ∃ b : SingularHomology ℤ D n, b ≠ 0 ∧ m • b = 0 := by
  obtain ⟨L, g, t, htop, hc, ht, hk, hρ, i, p, hdom⟩ := hX.matrix_domination he hr hre
  refine ⟨L, g, t, htop, hc, ht, hk, hρ, fun D _ q hq hs ↦ ?_⟩
  obtain ⟨j, s, h⟩ := domination_cover hdom hq hs
  let f := (singularHomologyMap ℤ j n).hom
  have hi : Injective f := (split_homology h ℤ n).injective
  refine ⟨f a, fun h0 ↦ ha (hi (h0.trans (map_zero f).symm)), ?_⟩
  exact (map_zsmul f m a).symm.trans ((congrArg f hm).trans (map_zero f))

end TopologyByExample.MaltsevCompact
