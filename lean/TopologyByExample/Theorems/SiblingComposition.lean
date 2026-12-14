/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.TreeSiblings
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Instances.Nat

/-!
# Sibling pairs obstruct continuity of composition

A family of homeomorphisms indexed by tree nodes tends to the identity
along every path. If composition were continuous, sufficiently late nodes
on each path could be composed in pairs without sending a point of a
given compact set K to a fixed point x outside K. But some such pair
consists of siblings, whose composition does precisely that.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Filter TopologyByExample.Spaces

namespace TopologyByExample.HomeoGroups

variable {X : Type} [TopologicalSpace X] [T1Space X]

/-- Joint continuity along each path forces convergence in the compact-open
topology. A sibling collision then contradicts continuity of composition. -/
theorem notCog_of_siblings (x : X) (K : Set X) (hk : IsCompact K) (hn : x ∉ K)
    (f : ℕ → X ≃ₜ X)
    (hc : ∀ p : Incidence.Tree.Path, Continuous (fun a : OnePoint ℕ × X ↦
      (a.1.elim (Homeomorph.refl X) (fun n ↦ f (Incidence.Tree.node p n))) a.2))
    (hbad : ∀ i j, (i, j) ∈ Incidence.Tree.Bad → ((f i).trans (f j)).symm x ∈ K) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let e := Homeomorph.refl X
  let B := Homeomorph.toContinuousMap ⁻¹' {g : C(X, X) | MapsTo g K {x}ᶜ}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hk isClosed_singleton.isOpen_compl).preimage
      continuous_induced_dom
  have he : e.trans e ∈ B := by
    change MapsTo (fun y : X ↦ y) K {x}ᶜ
    exact fun y hy hxy ↦ hn ((show y = x from hxy) ▸ hy)
  have hm : (fun z : (X ≃ₜ X) × (X ≃ₜ X) ↦ z.1.trans z.2) ⁻¹' B ∈ 𝓝 (e, e) :=
    h.continuous_comp.continuousAt (ho.mem_nhds he)
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp hm
  have tail (p : Incidence.Tree.Path) : ∀ᶠ n in atTop, f (Incidence.Tree.node p n) ∈ U ∩ V := by
    let F (a : OnePoint ℕ) := a.elim e (fun n ↦ f (Incidence.Tree.node p n))
    have cont : Continuous F := continuous_induced_rng.mpr
      (ContinuousMap.continuous_of_continuous_uncurry _ (hc p))
    have ht := OnePoint.tendsto_coe_infty (X := ℕ)
    rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at ht
    exact ((cont.tendsto OnePoint.infty).comp ht) (inter_mem hu hv)
  choose N hN using fun p ↦ eventually_atTop.mp (tail p)
  obtain ⟨p, q, n, hp, hq, hb⟩ := Incidence.Tree.collision N
  let g := (f (Incidence.Tree.node p n)).trans (f (Incidence.Tree.node q n))
  have hg : MapsTo g K {x}ᶜ := hsub
    (show (f (Incidence.Tree.node p n), f (Incidence.Tree.node q n)) ∈ U ×ˢ V from
      ⟨(hN p n hp).1, (hN q n hq).2⟩)
  exact hg (hbad _ _ hb) (g.apply_symm_apply x)

/-- The same obstruction persists on taking a product with any nonempty
T₁ space, by fixing the first coordinate. -/
theorem notCog_of_siblings_prod (x : X) (K : Set X) (hk : IsCompact K) (hn : x ∉ K)
    (f : ℕ → X ≃ₜ X)
    (hc : ∀ p : Incidence.Tree.Path, Continuous (fun a : OnePoint ℕ × X ↦
      (a.1.elim (Homeomorph.refl X) (fun n ↦ f (Incidence.Tree.node p n))) a.2))
    (hbad : ∀ i j, (i, j) ∈ Incidence.Tree.Bad → ((f i).trans (f j)).symm x ∈ K)
    (Y : Type) [TopologicalSpace Y] [T1Space Y] [Nonempty Y] :
    ¬ CompactOpenHomeoGroup (Y × X) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine notCog_of_siblings (y, x) ({y} ×ˢ K) (isCompact_singleton.prod hk)
    (fun h ↦ hn h.2) (fun n ↦ (Homeomorph.refl Y).prodCongr (f n)) ?_
    (fun i j h ↦ ⟨rfl, hbad i j h⟩)
  intro p
  have h : Continuous (fun a : OnePoint ℕ × (Y × X) ↦ (a.2.1,
      (a.1.elim (Homeomorph.refl X) (fun n ↦ f (Incidence.Tree.node p n))) a.2.2)) :=
    continuous_snd.fst.prodMk ((hc p).comp (continuous_fst.prodMk continuous_snd.snd))
  apply h.congr
  rintro ⟨a, z⟩
  cases a using OnePoint.rec <;> rfl

end TopologyByExample.HomeoGroups
