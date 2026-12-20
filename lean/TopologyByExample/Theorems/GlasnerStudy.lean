/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GlasnerStudyIntegers
import Glasner.Convergence

/-!
# Free minimal actions in Glasner's problem

This application uses the compact shift in *A monothetic Polish group answering
Glasner's question*, produced by OpenAI Codex and maintained by Sohail Farhangi,
ported by Codex (GPT-6) under the direction of Evgenii Pavlov. The finite inputs
are from Sohail Farhangi's work on Katznelson's question, including the
Alweiss–Farhangi recurrence construction.

We retain countably many circle tests while taking the closure of the powers
on a minimal subsystem. The resulting nontrivial monothetic Polish group has
a free minimal compact metrizable action, and so does its dense cyclic subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set TopologicalSpace Topology Katznelson Katznelson.Glasner

namespace TopologyByExample.GlasnerStudy

/-- A minimal integer action with a fixed-point-free generator and simultaneous
limits for countably many rotations. -/
theorem exists_minimal :
    ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ CompactSpace X ∧ MetrizableSpace X ∧
      ∃ T : Katznelson.System X, T.Minimal ∧ (∀ x, T 1 x ≠ x) ∧
        Simultaneous (T.homeo 1) := by
  obtain ⟨C⟩ := ladder
  have hs : Simultaneous (C.system.homeo 1) := by
    intro α
    have ht (k : ℕ) : ∃ n ∈ (C.E k).S, ∀ j : ℕ, j ≤ k → ‖n • α j‖ < C.r k := by
      obtain ⟨n, hn, h⟩ := (C.E k).test (fun i ↦ α i.val)
      exact ⟨n, hn, fun j hj ↦ h ⟨j, Nat.lt_succ_of_le hj⟩⟩
    choose u hu h using ht
    refine ⟨u, ?_, fun j ↦ ?_⟩
    · simp_rw [powers]
      exact C.converge hu
    · rw [tendsto_iff_dist_tendsto_zero]
      apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds C.small
        (.of_forall fun _ ↦ dist_nonneg)
      filter_upwards [eventually_ge_atTop j] with k hk
      simpa using (h k j hk).le
  obtain ⟨S, hc, hn, hi, hm⟩ := minimal_subsystem C.system
  refine ⟨S, inferInstance, hn.to_subtype, isCompact_iff_compactSpace.mp hc.isCompact,
    inferInstance, C.system.Restricted S hi, hm, ?_, restrict_simultaneous _ S hi hs⟩
  exact fun x h ↦ C.free x.val (congrArg Subtype.val h)

/-- A nontrivial monothetic Polish group with no nontrivial continuous circle
character and a jointly continuous free minimal action on a compact metric space.
Every positive power of the indicated generator still generates densely. -/
theorem free_polish :
    ∃ (G : Type) (_ : TopologicalSpace G) (_ : CommGroup G), IsTopologicalGroup G ∧
      PolishSpace G ∧ Nontrivial G ∧ (∀ χ : G →* Circle, Continuous χ → χ = 1) ∧
      ∃ t : G, DenseRange (fun n : ℤ ↦ t ^ n) ∧ Simultaneous t ∧
        (∀ q : ℕ, 0 < q → DenseRange (fun n : ℤ ↦ (t ^ q) ^ n)) ∧
        ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ CompactSpace X ∧
          MetrizableSpace X ∧ ∃ a : G → X → X, Continuous (Function.uncurry a) ∧
            (∀ x, a 1 x = x) ∧ (∀ g h x, a (g * h) x = a g (a h x)) ∧
            (∀ g x, a g x = x → g = 1) ∧
            (∀ x, DenseRange (fun n : ℤ ↦ a (t ^ n) x)) ∧
            ∀ x, DenseRange (fun g ↦ a g x) := by
  obtain ⟨X, σ, hn, hc, hm, T, hmin, hx, hs⟩ := exists_minimal
  let G := hull (T.homeo 1)
  let t : G := gen (T.homeo 1)
  let a (g : G) (x : X) := g.val x
  let gr : CommGroup G := { (inferInstance : Group G) with mul_comm := hull_comm _ }
  have hp : PolishSpace G := hull_polish _
  have hd : DenseRange (fun n : ℤ ↦ t ^ n) := dense_powers _
  have ht : Simultaneous t := hull_simultaneous T hs
  have horb (x : X) : DenseRange (fun n : ℤ ↦ a (t ^ n) x) := by
    change DenseRange (fun n : ℤ ↦ (T.homeo 1 ^ n) x)
    simp_rw [powers]
    exact dense_orbits _ hmin x
  refine ⟨G, inferInstance, gr, inferInstance, hp, ?_, ht.trivial_characters hd, t, hd,
    ht, fun _ hq ↦ ht.dense_pow hd hq, X, σ, hn, hc, hm, a, ?_, fun _ ↦ rfl,
    fun _ _ _ ↦ rfl, free_hull _ hmin, horb, ?_⟩
  · obtain ⟨x⟩ := hn
    exact ⟨t, 1, fun he ↦ hx x (congrArg (fun g ↦ a g x) he)⟩
  · exact eval_cont.comp ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  · intro x
    exact (horb x).mono (range_comp_subset_range _ _)

/-- The integer formulation of Glasner's question, with a metrizable group
topology and a free minimal compact metrizable action. -/
theorem free_integers :
    ∃ τ : TopologicalSpace ℤ, @IsTopologicalAddGroup ℤ τ _ ∧ @MetrizableSpace ℤ τ ∧
      (∀ χ : IntegerCharacter, @Continuous ℤ Circle τ _ χ.val → ∀ n, χ.val n = 1) ∧
      ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ CompactSpace X ∧
        MetrizableSpace X ∧ ∃ a : ℤ → X → X,
          @Continuous (ℤ × X) X (@instTopologicalSpaceProd ℤ X τ _) _ (Function.uncurry a) ∧
          (∀ x, a 0 x = x) ∧ (∀ n m x, a (n + m) x = a n (a m x)) ∧
          (∀ n x, a n x = x → n = 0) ∧ ∀ x, DenseRange (fun n ↦ a n x) := by
  obtain ⟨G, σ, gr, hg, hp, hn, _, t, hd, hs, _, X, ρ, hX, hc, hm, a, ha, h₁, hmul, hf,
    horb, _⟩ := free_polish
  have hi := hs.injective hd
  obtain ⟨τ, hτ, hmet, he, hχ⟩ := integer_topology hs hi
  refine ⟨τ, hτ, hmet, hχ, X, ρ, hX, hc, hm, fun n x ↦ a (t ^ n) x, ?_, ?_, ?_, ?_, horb⟩
  · exact ha.comp ((he.continuous.comp continuous_fst).prodMk continuous_snd)
  · simpa only [zpow_zero] using h₁
  · intro n m x
    simpa only [zpow_add] using hmul (t ^ n) (t ^ m) x
  · intro n x h
    exact hi ((hf _ _ h).trans (zpow_zero t).symm)

/-- A syndetic subset of the integers whose set of differences has empty
interior in the Bohr topology, also witnessed by countable simultaneous tests. -/
theorem syndetic_example :
    ∃ A : Set ℤ, Syndetic A ∧ @Dense ℤ integerBohr (differences A)ᶜ ∧
      ∀ (α : ℕ → Torus) (m : ℤ), ∃ v : ℕ → ℤ, (∀ᶠ k in atTop, v k ∉ differences A) ∧
        ∀ j, Tendsto (fun k ↦ v k • α j) atTop (𝓝 (m • α j)) := by
  obtain ⟨X, σ, hn, hc, hm, T, hmin, hx, hs⟩ := exists_minimal
  obtain ⟨x⟩ := hn
  exact syndetic_returns T hmin hs x (hx x)

end TopologyByExample.GlasnerStudy
