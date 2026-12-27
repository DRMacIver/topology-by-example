/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.TorsionAction
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Periodic homeomorphisms of countable connected spaces

Countability and connectedness rule out complete regularity for a nontrivial
Hausdorff space. Every nonempty open set is infinite. Thus permutations with
only finitely many fixed points cannot witness strong local homogeneity.
Removing a single point witnesses failure of countable dense homogeneity.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section
open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.TorsionAction

variable {G X : Type} [Group G] [MulAction G X] [TopologicalSpace X]

private def act (hc : ∀ g : G, Continuous (fun x : X ↦ g • x)) (g : G) : X ≃ₜ X where
  toFun := fun x ↦ g • x
  invFun := fun y ↦ g⁻¹ • y
  left_inv := inv_smul_smul g
  right_inv := smul_inv_smul g
  continuous_toFun := hc g
  continuous_invFun := hc _

variable [Countable X] [Infinite X] [T2Space X] [PreconnectedSpace X]

private theorem not_regular (X : Type) [TopologicalSpace X] [Countable X] [Infinite X]
    [PreconnectedSpace X] : ¬ T35Space X := by
  intro h
  have hn : (Set.univ : Set X).Subsingleton :=
    countable_univ.isTotallyDisconnected _ Subset.rfl isPreconnected_univ
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  exact hne (hn (mem_univ x) (mem_univ y))

omit [Countable X] in
private theorem large {U : Set X} (hu : IsOpen U) (hne : U.Nonempty) : U.Infinite := by
  intro hf
  have hall := IsClopen.eq_univ ⟨hf.isClosed, hu⟩ hne
  exact infinite_univ (hall ▸ hf)

/-- Consequences shared by both torsion actions and both contact topologies. -/
theorem properties [Countable G]
    (trans : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v)
    (fin : ∀ g : G, g ≠ 1 → {x : X | g • x = x}.Finite)
    (per : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1)
    (hc : ∀ g : G, Continuous (fun x : X ↦ g • x))
    (all : ∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) :
    StronglyTwoHomogeneousSpace X ∧ TorsionHomeomorphismGroup X ∧ ¬ CompactSpace X ∧
    ¬ TopologicalSpace.MetrizableSpace X ∧ CountableHomeomorphismGroup X ∧
    ¬ StronglyLocallyHomogeneousSpace X ∧ ¬ CountableDenseHomogeneousSpace X ∧
    ¬ AdmitsTopologicalGroupStructure X := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have hsurj : Function.Surjective (act hc) := by
    intro e
    obtain ⟨g, hg⟩ := all e
    exact ⟨g, Homeomorph.ext fun x ↦ (hg x).symm⟩
  refine ⟨⟨?_⟩, ⟨?_⟩, ?_, ?_, ⟨hsurj.countable⟩, ?_, ?_, ?_⟩
  · intro a b c d hab hcd
    obtain ⟨g, ha, hb⟩ := trans a b c d hab hcd
    exact ⟨act hc g, ha, hb⟩
  · intro e
    obtain ⟨g, hg⟩ := all e
    obtain ⟨n, hn, he⟩ := per g
    refine ⟨n, hn, ?_⟩
    rw [show (e : X → X) = (g • ·) from funext hg, smul_iterate, he, one_smul_eq_id]
  · intro h
    exact not_regular X inferInstance
  · intro h
    exact not_regular X inferInstance
  · intro h
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hxy
    obtain ⟨W, hw, hxw, hwu, hs⟩ := h.out x U hu hx
    obtain ⟨z, hz, hzx⟩ := (large hw ⟨x, hxw⟩).exists_notMem_finite (finite_singleton x)
    obtain ⟨e, he, hf⟩ := hs x hxw z hz
    obtain ⟨g, hg⟩ := all e
    have hg' : g ≠ 1 := by
      rintro rfl
      exact hzx (he.symm.trans ((hg x).trans (one_smul _ _)))
    apply large hv ⟨y, hy⟩
    exact (fin g hg').subset fun a ha ↦ (hg a).symm.trans
      (hf a fun h ↦ Set.disjoint_left.mp hd (hwu h) ha)
  · intro h
    have hd : Dense ({x}ᶜ : Set X) := dense_compl_singleton_iff_not_open.mpr
      fun ho ↦ large ho (singleton_nonempty _) (finite_singleton _)
    obtain ⟨e, he⟩ := h.out univ _ countable_univ dense_univ (to_countable _) hd
    have hx : x ∈ e '' univ := ⟨e.symm x, mem_univ _, e.apply_symm_apply _⟩
    exact (show x ∈ ({x}ᶜ : Set X) by rwa [← he]) rfl
  · intro h
    obtain ⟨grp, top⟩ := h.out
    let : UniformSpace X := IsTopologicalGroup.rightUniformSpace X
    exact not_regular X inferInstance

/-- The translation by one still has no fixed points in positive characteristic. -/
theorem affine_free {K : Type} [Field K] [TopologicalSpace K]
    (hc : ∀ g : AffineProfile.affine K, Continuous (fun x : K ↦ g • x)) :
    ¬ HomeomorphismFixedPointProperty K := by
  let g : AffineProfile.affine K :=
    ⟨{ toFun := fun x ↦ x + 1
       invFun := fun x ↦ x - 1
       left_inv := fun x ↦ add_sub_cancel_right x _
       right_inv := fun x ↦ sub_add_cancel x _ }, 1, 1, one_ne_zero, fun _ ↦ by simp⟩
  intro h
  obtain ⟨x, hx⟩ := h.out (act hc g)
  change x + 1 = x at hx
  exact one_ne_zero (add_left_cancel (hx.trans (add_zero x).symm))

/-- Algebraic closure ensures the homeomorphism fixed point property on the projective line. -/
theorem projective_fixed {K : Type} [Field K] [NeZero (2 : K)] [IsAlgClosed K]
    [TopologicalSpace (Option K)]
    (all : ∀ e : Option K ≃ₜ Option K, ∃ g : ProjectiveAction.projective K, ∀ x, e x = g • x) :
    HomeomorphismFixedPointProperty (Option K) := by
  constructor
  intro e
  obtain ⟨g, hg⟩ := all e
  obtain ⟨x, hx⟩ := ProjectiveAction.fixed g
  exact ⟨x, (hg x).trans hx⟩

end TopologyByExample.OpenProblems.Resolved.TorsionAction
