/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Pi
public import TopologyByExample.Spaces.KanThurston.Cylinder
public import TopologyByExample.Theorems.FundamentalGroupMaps
public import TopologyByExample.Theorems.SparseTwin031

/-!
# Maps of orders detecting loops

These maps induce injections on all fundamental groups. To detect a loop
class in a product it suffices to detect both projections of the class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

open FinitePoset.DoubleCylinder CWComplexes Function

variable {X Y Z W : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [TopologicalSpace W]

theorem fundamentalGroup_ext {x : X} {y : Y} {p q : FundamentalGroup (X × Y) (x, y)}
    (h : FundamentalGroup.map ContinuousMap.fst _ p =
      FundamentalGroup.map ContinuousMap.fst _ q)
    (k : FundamentalGroup.map ContinuousMap.snd _ p =
      FundamentalGroup.map ContinuousMap.snd _ q) : p = q := by
  have eq (r : FundamentalGroup (X × Y) (x, y)) :
      prodFundamentalGroupMulEquiv x y r =
        (FundamentalGroup.map ContinuousMap.fst _ r,
          FundamentalGroup.map ContinuousMap.snd _ r) := by
    obtain ⟨a⟩ := r
    exact Quotient.inductionOn a fun _ ↦ rfl
  apply (prodFundamentalGroupMulEquiv x y).injective
  rw [eq p, eq q, h, k]

/-- Products preserve asphericity, including in the empty case. -/
theorem aspherical_prod (a : AsphericalSpace X) (b : AsphericalSpace Y) :
    AsphericalSpace (X × Y) := by
  refine ⟨fun ⟨x, y⟩ n hn ↦ ?_⟩
  have : Nonempty X := ⟨x⟩
  have : Nonempty Y := ⟨y⟩
  exact (prod_aspherical_iff.mpr ⟨a, b⟩).out _ _ hn

variable [PartialOrder X] [Topology.IsUpperSet X] [PartialOrder Y] [Topology.IsUpperSet Y]
  [PartialOrder Z] [Topology.IsUpperSet Z] [PartialOrder W] [Topology.IsUpperSet W]

/-- An order map injective on fundamental groups at every point. -/
def Detects (f : X →o Y) : Prop :=
  ∀ x, Injective (FundamentalGroup.map (continuousMap f) x)

theorem Extends.detects {f : X →o Y} (h : Extends f) : Detects f := h.injective

namespace Detects

theorem comp {f : X →o Y} {g : Y →o Z} (hg : Detects g) (hf : Detects f) :
    Detects (g.comp f) := by
  intro x
  change Injective (FundamentalGroup.map ((continuousMap g).comp (continuousMap f)) x)
  rw [fundamentalGroup_map_comp]
  exact (hg (f x)).comp (hf x)

private theorem comp_eq {f : X →o Y} (g : Y →o Z) {x : X} {p q : FundamentalGroup X x}
    (h : FundamentalGroup.map (continuousMap f) x p = FundamentalGroup.map (continuousMap f) x q) :
    FundamentalGroup.map (continuousMap (g.comp f)) x p =
      FundamentalGroup.map (continuousMap (g.comp f)) x q := by
  change FundamentalGroup.map ((continuousMap g).comp (continuousMap f)) x p =
    FundamentalGroup.map ((continuousMap g).comp (continuousMap f)) x q
  rw [fundamentalGroup_map_comp, MonoidHom.comp_apply, MonoidHom.comp_apply, h]

theorem of_comp {f : X →o Y} (g : Y →o Z) (h : Detects (g.comp f)) : Detects f :=
  fun x _ _ h' ↦ h x (comp_eq g h')

/-- Two projections detecting the two components of a product map. -/
theorem of_projections {f : X × Y →o Z} (a : Z →o W) (b : Z →o Y)
    {i : X →o W} (hi : Detects i) (ha : a.comp f = i.comp OrderHom.fst)
    (hb : b.comp f = OrderHom.snd) : Detects f := by
  rintro ⟨x, y⟩ p q hpq
  have h := comp_eq a hpq
  have k := comp_eq b hpq
  rw [ha] at h
  rw [hb] at k
  change FundamentalGroup.map ((continuousMap i).comp ContinuousMap.fst) (x, y) p =
    FundamentalGroup.map ((continuousMap i).comp ContinuousMap.fst) (x, y) q at h
  rw [fundamentalGroup_map_comp, MonoidHom.comp_apply, MonoidHom.comp_apply] at h
  exact fundamentalGroup_ext (hi x h) k

end Detects

end TopologyByExample.KanThurston
