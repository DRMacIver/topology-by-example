/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Finite colouring tests for an isometry

In the pointwise topology a colouring test on a finite segment of a cyclic orbit is open.
We work with presentations of the isometry group in which the evaluation map induces the
topology, and finite isometries extend to elements of the group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.GenericIsometry

variable {U G : Type} [MetricSpace U] [Group G] [TopologicalSpace G]

/-- The isometric action, finite homogeneity and finite universality used in the tests.
No completeness is needed. -/
structure Model (U G : Type) [MetricSpace U] [Group G] [TopologicalSpace G] where
  /-- The action by isometries. -/
  act : G → U → U
  /-- The metric is invariant. -/
  iso : ∀ g, Isometry (act g)
  /-- The neutral element acts trivially. -/
  one : ∀ x, act 1 x = x
  /-- Multiplication acts by composition. -/
  mul : ∀ g h x, act (g * h) x = act g (act h x)
  /-- The topology is pointwise convergence. -/
  inducing : IsInducing act
  /-- Finite tuples with the same distance matrix belong to the same orbit. -/
  match_tuple : ∀ {I : Type} [Finite I] (a b : I → U),
    (∀ i j, dist (a i) (a j) = dist (b i) (b j)) → ∃ g, ∀ i, act g (a i) = b i
  /-- Every finite metric space embeds. -/
  embed : ∀ (M : Type) [MetricSpace M], Finite M → ∃ e : M → U, Isometry e

namespace Model

/-- Package finite universality and ultrahomogeneity for a presentation of the full
isometry group. The matching axiom permits repetitions in either tuple. -/
def ofHomeomorph (e : G ≃ₜ {φ : U → U // Bijective φ ∧ Isometry φ})
    (one : ∀ x, (e 1).val x = x)
    (mul : ∀ a b x, (e (a * b)).val x = (e a).val ((e b).val x))
    (homog : ∀ (F : Finset U) (f : F → U),
      (∀ a b : F, dist (f a) (f b) = dist a.val b.val) →
      ∃ φ : U → U, Bijective φ ∧ Isometry φ ∧ ∀ a : F, φ a.val = f a)
    (embed : ∀ (M : Type) [MetricSpace M], Finite M → ∃ e : M → U, Isometry e) :
    Model U G where
  act := Subtype.val ∘ e
  iso g := (e g).property.2
  one := one
  mul := mul
  inducing := (IsInducing.subtypeVal (t := {φ : U → U | Bijective φ ∧ Isometry φ})).comp
    e.isInducing
  embed := embed
  match_tuple := by
    intro I _ a b he
    let A := (Set.finite_range a).toFinset
    have hm (x : U) : x ∈ A ↔ x ∈ Set.range a := Set.Finite.mem_toFinset _
    choose idx hidx using fun z : A ↦ (hm z).mp z.property
    have hd (x y : A) : dist (b (idx x)) (b (idx y)) = dist x.val y.val := by
      rw [← he, hidx, hidx]
    obtain ⟨f, hf, hi, hsub⟩ := homog A (fun z ↦ b (idx z)) hd
    refine ⟨e.symm ⟨f, hf, hi⟩, fun i ↦ ?_⟩
    simp only [Function.comp_apply, e.apply_symm_apply]
    let z : A := ⟨a i, (hm _).mpr ⟨i, rfl⟩⟩
    refine (hsub z).trans (dist_eq_zero.mp ?_)
    rw [← he, hidx]
    exact dist_self _

variable (P : Model U G)

/-- Basic neighbourhoods can be given by a single tolerance on a finite set. -/
theorem radius {g : G} {S : Set G} (h : S ∈ 𝓝 g) :
    ∃ F : Finset U, ∃ ε : ℝ, 0 < ε ∧
      ∀ f, (∀ x ∈ F, dist (P.act f x) (P.act g x) < ε) → f ∈ S := by
  rw [P.inducing.nhds_eq_comap, nhds_pi] at h
  obtain ⟨s, hs, hsub⟩ := mem_comap.mp h
  obtain ⟨F, t, ht, hts⟩ := Filter.mem_pi'.mp hs
  choose δ hδ htδ using fun x ↦ Metric.mem_nhds_iff.mp (ht x)
  have hsmall : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x ∈ F, ε < δ x :=
    (eventually_all_finset F).mpr fun x _ ↦ eventually_nhdsWithin_of_eventually_nhds
      (gt_mem_nhds (hδ x))
  obtain ⟨ε, hε, hε'⟩ := (hsmall.and self_mem_nhdsWithin).exists
  exact ⟨F, ε, hε', fun f hf ↦ hsub <| hts fun x hx ↦ htδ x ((hf x hx).trans (hε x hx))⟩

/-- In every colouring of a fixed finite list of powers there is a monochromatic pair
of which the first power, followed by one further step, approximates the second on `F`. -/
def Good (g : G) (F : Finset U) (δ : ℝ) (r : ℕ) : Prop :=
  ∃ I : Type, Finite I ∧ ∃ k : I → ℕ, ∀ c : I → Fin r, ∃ i j, c i = c j ∧
    ∀ x ∈ F, dist (P.act (g ^ (k i + 1)) x) (P.act (g ^ k j) x) < δ

/-- The isometry passes all finite colouring tests. -/
def Full (g : G) : Prop :=
  ∀ F : Finset U, ∀ δ : ℝ, 0 < δ → ∀ r, P.Good g F δ r

/-- A finite test remains true under small perturbations of the isometry. -/
theorem isOpen_good [IsTopologicalGroup G] (F : Finset U) (δ : ℝ) (r : ℕ) :
    IsOpen {g | P.Good g F δ r} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro g ⟨I, hI, k, hk⟩
  have hpow (x : U) (n : ℕ) : Continuous (fun g : G ↦ P.act (g ^ n) x) :=
    (continuous_apply x).comp (P.inducing.continuous.comp (continuous_id.pow n))
  suffices ∀ᶠ f in 𝓝 g, ∀ c : I → Fin r, ∃ i j, c i = c j ∧
      ∀ x ∈ F, dist (P.act (f ^ (k i + 1)) x) (P.act (f ^ k j) x) < δ from
    this.mono fun _ h ↦ ⟨I, hI, k, h⟩
  refine eventually_all.mpr fun c ↦ ?_
  obtain ⟨i, j, hij, h⟩ := hk c
  have he : ∀ᶠ f in 𝓝 g, ∀ x ∈ F,
      dist (P.act (f ^ (k i + 1)) x) (P.act (f ^ k j) x) < δ :=
    (eventually_all_finset F).mpr fun x hx ↦
      ((hpow x _).dist (hpow x _)).continuousAt.eventually (gt_mem_nhds (h x hx))
  exact he.mono fun _ hf ↦ ⟨i, j, hij, hf⟩

end Model

end TopologyByExample.GenericIsometry
