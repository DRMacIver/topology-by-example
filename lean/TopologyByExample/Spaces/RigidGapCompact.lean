/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidGapFiniteCompact

/-!
# A compact bouquet of rigid squares

In the one-point compactification of the repeated sum each punctured arm
accumulates at infinity. Hence the whole space is connected, and for uncountably many arms infinity
is the unique point lacking a separable neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval OnePoint

namespace TopologyByExample.RepeatedBouquet

open PuncturedRigidSquareSum (puncture Fiber connected_fiber)

variable {n : ℕ}

private theorem uncountableI : Uncountable I := by
  rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
  exact Cardinal.aleph0_lt_continuum

private theorem not_separable_arms [NeZero n] : ¬ SeparableSpace (Arms (Embedding.refl I) n) := by
  intro h
  let := uncountableI
  let U (t : I) := range (@Sigma.mk (I × Fin n) (fun j ↦ Fiber (Embedding.refl I j.1)) (t, 0))
  have hd : Pairwise (Disjoint on U) := by
    intro i j hij
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, he⟩
    exact hij (congrArg (fun a : Arms (Embedding.refl I) n ↦ a.1.1) he.symm)
  exact not_countable (α := I) (hd.countable_of_isOpen_disjoint
    (fun _ ↦ isOpen_range_sigmaMk)
    (fun i ↦ ⟨_, (connected_fiber i).toNonempty.some, rfl⟩))

/-- The uncountably many disjoint open arms preclude separability. -/
theorem Chart.not_separable {Y : Type} [TopologicalSpace Y] [NeZero n]
    (c : Chart (Embedding.refl I) n Y) : ¬ SeparableSpace Y := fun _ ↦
  not_separable_arms c.emb.separableSpace

/-- An infinite family of finite orbits is needed even for two copies of each arm. -/
theorem Chart.not_finitelyManyOrbits {Y : Type} [TopologicalSpace Y] [NeZero n]
    (c : Chart (Embedding.refl I) n Y) : ¬ FinitelyManyOrbitsSpace Y := by
  have : Infinite Y := by
    exact ⟨fun _ ↦ c.not_separable inferInstance⟩
  exact c.infinitelyManyOrbits

namespace Compact

open ThinBouquet.Compact

/-- The bouquet with a fixed number of copies at each chosen height. -/
abbrev Bouquet {J : Type} (p : J ↪ I) (n : ℕ) := OnePoint (Arms p n)

/-- Each arm is connected, and its closure contains infinity. -/
theorem connected {J : Type} (p : J ↪ I) (n : ℕ) : PreconnectedSpace (Bouquet p n) :=
  Indexed.preconnected (fun j : J × Fin n ↦ p j.1)

/-- Classify the homeomorphisms by permutations of the copies at each height. -/
def action {J : Type} [Infinite J] (p : J ↪ I) (n : ℕ) [NeZero n] :
    Chart p n (Bouquet p n) where
  centre := ∞
  incl := (↑)
  emb := isOpenEmbedding_coe
  cover := by rw [← compl_range_coe, compl_compl]
  fixes := Indexed.fixes (fun j : J × Fin n ↦ p j.1)
  extend π := ⟨(permute p π).onePointCongr, fun _ ↦ rfl⟩

/-- Punctures on the entire edge. -/
abbrev Space (n : ℕ) := Bouquet (Embedding.refl I) n

/-- The compactification is Hausdorff by local compactness. -/
theorem t2 (n : ℕ) : T2Space (Space n) := Indexed.t2 (fun j : I × Fin n ↦ j.1)

/-- The copies of the rigid square have infinity in common. -/
theorem preconnected (n : ℕ) : PreconnectedSpace (Space n) :=
  connected (Embedding.refl I) n

/-- The group acts on punctured arms by independent permutations of equal copies. -/
def chart (n : ℕ) [NeZero n] : Chart (Embedding.refl I) n (Space n) :=
  action _ _

/-- A countably infinite set of distinct puncture heights. -/
def heights : ℕ ↪ I := ThinBouquet.sequence.trans (Embedding.subtype _)

/-- Countably many finite families of arms give a compact metric space. -/
theorem metrizable (n : ℕ) : MetrizableSpace (Bouquet heights n) :=
  Indexed.metrizable (fun j : ℕ × Fin n ↦ heights j.1)

/-- There are infinitely many heights, whereas each orbit is finite. -/
theorem manyOrbits (n : ℕ) [NeZero n] : ¬FinitelyManyOrbitsSpace (Bouquet heights n) := by
  let f (i : ℕ) : Bouquet heights n :=
    ((⟨(i, 0), (connected_fiber (heights i)).toNonempty.some⟩ : Arms heights n) : Bouquet heights n)
  have hi : Injective f := fun _ _ e ↦
    congrArg (fun a : Arms heights n ↦ a.1.1) (coe_injective e)
  have := Infinite.of_injective _ hi
  exact (action heights n).infinitelyManyOrbits

end Compact

end TopologyByExample.RepeatedBouquet
