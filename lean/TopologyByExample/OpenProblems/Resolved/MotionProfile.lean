/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MotionPeriod
public import TopologyByExample.OpenProblems.Resolved.ContactRigid
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Periodic homeomorphisms of countable connected spaces

Countability and connectedness rule out complete regularity for a nontrivial
Hausdorff space. Any nonidentity transformation moves a point in the closure of every
nonempty open set, excluding strong local homogeneity. Removing a single
point witnesses failure of countable dense homogeneity.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section
open Set Topology

open TopologyByExample.OpenProblems.Resolved.ContactRigid

namespace TopologyByExample.OpenProblems.Resolved.Motion

variable {G X : Type} [Group G] [MulAction G X] [TopologicalSpace X]

private def act (hc : ∀ g : G, Continuous (fun x : X ↦ g • x)) (g : G) : X ≃ₜ X where
  toFun := fun x ↦ g • x
  invFun := fun y ↦ g⁻¹ • y
  left_inv := inv_smul_smul g
  right_inv := smul_inv_smul g
  continuous_toFun := hc g
  continuous_invFun := hc _

variable [Countable X] [Infinite X] [PreconnectedSpace X]

private theorem not_regular (X : Type) [TopologicalSpace X] [Countable X] [Infinite X]
    [PreconnectedSpace X] : ¬ T35Space X := by
  intro h
  have hn : (Set.univ : Set X).Subsingleton :=
    countable_univ.isTotallyDisconnected _ Subset.rfl isPreconnected_univ
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  exact hne (hn (mem_univ x) (mem_univ y))

omit [Countable X] in
private theorem large [T1Space X] {U : Set X} (hu : IsOpen U) (hne : U.Nonempty) : U.Infinite := by
  intro hf
  have hall := IsClopen.eq_univ ⟨hf.isClosed, hu⟩ hne
  exact infinite_univ (hall ▸ hf)

/-- The permutation action determines the same four properties for
all our connected T₁ realizations. -/
theorem action_properties [T1Space X]
    (big : ¬ Countable G) (faith : ∀ g h : G, (∀ x : X, g • x = h • x) → g = h)
    (trans : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v)
    (per : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1)
    (hc : ∀ g : G, Continuous (fun x : X ↦ g • x))
    (all : ∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) :
    StronglyTwoHomogeneousSpace X ∧ TorsionHomeomorphismGroup X ∧
    ¬ CountableHomeomorphismGroup X ∧ ¬ CountableDenseHomogeneousSpace X := by
  obtain ⟨x, _, _⟩ := exists_pair_ne X
  have inj : Function.Injective (act hc) := fun g h e ↦
    faith g h fun x ↦ DFunLike.congr_fun e x
  refine ⟨⟨?_⟩, ⟨?_⟩, ?_, ?_⟩
  · intro a b c d hab hcd
    obtain ⟨g, ha, hb⟩ := trans a b c d hab hcd
    exact ⟨act hc g, ha, hb⟩
  · intro e
    obtain ⟨g, hg⟩ := all e
    obtain ⟨n, hn, he⟩ := per g
    refine ⟨n, hn, ?_⟩
    rw [show (e : X → X) = (g • ·) from funext hg, smul_iterate, he, one_smul_eq_id]
  · intro h
    have := h.out
    exact big inj.countable
  · intro h
    have hd : Dense ({x}ᶜ : Set X) := dense_compl_singleton_iff_not_open.mpr
      fun ho ↦ large ho (singleton_nonempty _) (finite_singleton _)
    obtain ⟨e, he⟩ := h.out univ _ countable_univ dense_univ (to_countable _) hd
    have hx : x ∈ e '' univ := ⟨e.symm x, mem_univ _, e.apply_symm_apply _⟩
    exact (show x ∈ ({x}ᶜ : Set X) by rwa [← he]) rfl

variable [T2Space X]

/-- Consequences shared by both torsion actions and both contact topologies. -/
theorem properties
    (big : ¬ Countable G) (faith : ∀ g h : G, (∀ x : X, g • x = h • x) → g = h)
    (trans : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v)
    (moved : ∀ g : G, g ≠ 1 → Contact X {x | g • x ≠ x})
    (per : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1)
    (hc : ∀ g : G, Continuous (fun x : X ↦ g • x))
    (all : ∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) :
    StronglyTwoHomogeneousSpace X ∧ TorsionHomeomorphismGroup X ∧ ¬ CompactSpace X ∧
    ¬ TopologicalSpace.MetrizableSpace X ∧ ¬ CountableHomeomorphismGroup X ∧
    ¬ StronglyLocallyHomogeneousSpace X ∧ ¬ CountableDenseHomogeneousSpace X ∧
    ¬ AdmitsTopologicalGroupStructure X := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨htwo, htor, hcnt, hcdh⟩ := action_properties big faith trans per hc all
  refine ⟨htwo, htor, ?_, ?_, hcnt, ?_, hcdh, ?_⟩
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
    have hvf : V ⊆ {a | g • a = a} := fun a ha ↦ (hg a).symm.trans
      (hf a fun h ↦ Set.disjoint_left.mp hd (hwu h) ha)
    obtain ⟨a, ha, hv', _⟩ := (moved g hg' _ _ hv hv ⟨y, hy⟩ ⟨y, hy⟩).nonempty
    exact ha (closure_minimal hvf (isClosed_eq (hc g) continuous_id) hv')
  · intro h
    obtain ⟨grp, top⟩ := h.out
    let : UniformSpace X := IsTopologicalGroup.rightUniformSpace X
    exact not_regular X inferInstance

omit [Countable X] [Infinite X] [TopologicalSpace X] [T2Space X] [PreconnectedSpace X] in
/-- The pattern property and double transitivity separate arbitrary pairs. -/
theorem separates {c : X → Color}
    (two : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v)
    (r : Rich G c univ) : Separates G c := by
  obtain ⟨x, hx⟩ := r.color (0, 0)
  obtain ⟨y, hy⟩ := r.color (1, 0)
  have hxy : x ≠ y := by
    rintro rfl
    rw [hx] at hy
    exact absurd hy (by decide)
  intro a b hab
  obtain ⟨g, h, h'⟩ := two a b x y hab hxy
  exact ⟨g, h.symm ▸ hx, h'.symm ▸ hy⟩

end TopologyByExample.OpenProblems.Resolved.Motion
