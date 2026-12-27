/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Action
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Transport along paths in ordered spaces

For upper set topologies, equivariance on comparable pairs implies
equivariance on all paths. In particular the extension property detects
the fundamental group at every point, including in disconnected orders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory Equiv Set Topology

namespace TopologyByExample.KanThurston

open FinitePoset FinitePoset.EdgePath

variable {X Y G A : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  [PartialOrder Y] [TopologicalSpace Y] [Topology.IsUpperSet Y] [Group G]

namespace Flat

omit [TopologicalSpace X] [Topology.IsUpperSet X] in
/-- Change from left actions to the edge path convention. -/
theorem cocycle (L : Flat X G) :
    IsCocycle (fun e : Edge X ↦ (L.step e.property.le)⁻¹) := by
  intro a b c h k
  change (L.step h.le)⁻¹ * (L.step k.le)⁻¹ = (L.step (h.le.trans k.le))⁻¹
  rw [L.comp h.le k.le, mul_inv_rev]

/-- Transport along path classes. -/
def hol (L : Flat X G) : FundamentalGroupoid X ⥤ SingleObj G :=
  holonomy L.cocycle

omit [TopologicalSpace X] [Topology.IsUpperSet X] in
private theorem eps_eq (L : Flat X G) {x y : X} (h : x ≤ y) :
    eps (fun e : Edge X ↦ (L.step e.property.le)⁻¹) x y = (L.step h)⁻¹ := by
  rcases h.eq_or_lt with rfl | h
  · rw [eps_self, L.unit, inv_one]
  exact eps_of_lt _ h

/-- In a principal open set transport factors through its least element. -/
theorem hol_path (L : Flat X G) {i a b : X} (p : Path a b) (hp : range p ⊆ Ici i)
    (ha : i ≤ a) (hb : i ≤ b) :
    (L.hol.map (FundamentalGroupoid.fromPath (.mk p)) : G) =
      L.step hb * (L.step ha)⁻¹ := by
  rw [hol, holonomy_map_fromPath _ p i hp, L.eps_eq ha, L.eps_eq hb, inv_inv]

/-- Comparable pairs inherit the action of any groupoid representation. -/
def ofFunctor (F : FundamentalGroupoid X ⥤ SingleObj G) : Flat X G where
  step {x _} h := F.map (chartArrow x le_rfl h)
  unit x := by rw [chartArrow_self, F.map_id]; rfl
  comp {x y z} h k := by
    rw [chartArrow_of_le h le_rfl k, ← SingleObj.comp_as_mul, ← F.map_comp,
      chartArrow_comp]

theorem hol_ofFunctor (F : FundamentalGroupoid X ⥤ SingleObj G) :
    (ofFunctor F).hol = F := by
  apply fundamentalGroupoid_functor_ext_of_openCover (fun i : X ↦ Ici i) isOpen_Ici'
    EdgePath.iUnion_Ici
  intro i a b p hp
  have ha : i ≤ a := hp p.source_mem_range
  have hb : i ≤ b := hp p.target_mem_range
  rw [hol_path _ p hp ha hb, fromPath_eq_chartArrow i p hp]
  change (F.map (chartArrow i le_rfl hb) : G) * (F.map (chartArrow i le_rfl ha) : G)⁻¹ =
    F.map (chartArrow i ha hb)
  rw [← SingleObj.comp_as_mul, ← SingleObj.inv_as_inv, ← F.map_inv, ← F.map_comp,
    inv_chartArrow, chartArrow_comp]

end Flat

/-- Evaluate an arrow of the one-object category of permutations. -/
def applyPerm (e : Perm A) (s : A) := e s

/-- An equivariant family on vertices intertwines the actions on path classes. -/
theorem Equivariant.hol {f : X →o Y} {L : Flat X G} {T : Flat Y (Perm A)} {d : X → A → G}
    (hd : Equivariant f L T d) {a b : FundamentalGroupoid X} (p : a ⟶ b) (s : A) :
    d b.as (applyPerm (T.hol.map ((FundamentalGroupoid.map
      ⟨f, Topology.IsUpperSet.monotone_iff_continuous.mp f.monotone⟩).map p) : Perm A) s) =
      (L.hol.map p : G) * d a.as s := by
  let g : C(X, Y) := ⟨f, Topology.IsUpperSet.monotone_iff_continuous.mp f.monotone⟩
  let F := FundamentalGroupoid.map g ⋙ T.hol
  let P {x y : FundamentalGroupoid X} (e : x ⟶ y) : Prop :=
    ∀ t, d y.as (applyPerm (F.map e : Perm A) t) = (L.hol.map e : G) * d x.as t
  refine fundamentalGroupoid_openCover_induction (fun i : X ↦ Ici i) isOpen_Ici' EdgePath.iUnion_Ici
    (@P) ?_ ?_ ?_ p s
  · intro x t
    rw [F.map_id, L.hol.map_id]
    exact (one_mul _).symm
  · intro x y z p q hp hq t
    rw [F.map_comp, L.hol.map_comp, SingleObj.comp_as_mul, SingleObj.comp_as_mul,
      show ∀ (u v : Perm A) (w : A), applyPerm (u * v) w =
        applyPerm u (applyPerm v w) from fun _ _ _ ↦ rfl, hq, hp, mul_assoc]
  · intro i x y γ hγ t
    have hx : i ≤ x := hγ γ.source_mem_range
    have hy : i ≤ y := hγ γ.target_mem_range
    have hg : range (γ.map g.continuous) ⊆ Ici (f i) := by
      rintro _ ⟨u, rfl⟩
      exact f.monotone (hγ ⟨u, rfl⟩)
    change d y (applyPerm (T.hol.map (FundamentalGroupoid.fromPath (.mk (γ.map g.continuous))) :
      Perm A) t) = (L.hol.map _ : G) * d x t
    rw [Flat.hol_path T _ hg (f.monotone hx) (f.monotone hy), Flat.hol_path L γ hγ hx hy,
      applyPerm, Perm.mul_apply, hd hy, mul_assoc]
    congr 1
    apply (eq_inv_mul_iff_mul_eq).mpr
    rw [← hd hx, ← Perm.mul_apply, mul_inv_cancel]
    rfl

end TopologyByExample.KanThurston
