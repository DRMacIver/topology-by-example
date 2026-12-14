/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Radial sequentially discrete spaces are countable dense homogeneous

Every radial, sequentially discrete topological space `X` is vacuously countable dense
homogeneous (`CountableDenseHomogeneousSpace X`): any countable dense subset `D ⊆ X` must equal
`Set.univ`.

Indeed, if `x ∉ D`, then `x ∈ closure D`, so radiality yields a nonempty well-ordered subset
`S ⊆ D` converging to `x`. Because `S ⊆ D` is countable, `(S, ≤)` either has a greatest element
`m` (yielding a constant sequence `n ↦ m` converging to `x`) or has no greatest element (allowing
a cofinal sequence `u : ℕ → S` converging to `x`). In either case sequential discreteness forces
`x ∈ S ⊆ D`, a contradiction. Hence every countable dense subset equals `Set.univ`, and the
identity homeomorphism maps any two of them onto each other.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- In a radial, sequentially discrete space, every countable dense subset is the whole space. -/
theorem eq_univ_of_countable_dense_of_radial_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [hRad : RadialSpace X] [hSD : SequentiallyDiscreteSpace X]
    {D : Set X} (hDcnt : D.Countable) (hDdense : Dense D) : D = univ := by
  apply eq_univ_of_forall
  intro x
  by_contra hxD
  have hxcl : x ∈ closure D := hDdense x
  obtain ⟨S, hSne, hLin, hWF, hSD_sub, hTend⟩ := hRad.out D x hxcl
  let _ : Nonempty S := hSne
  let _ : LinearOrder S := hLin
  let _ : WellFoundedLT S := hWF
  have hScnt : Countable S := (hDcnt.mono hSD_sub).to_subtype
  by_cases htop : ∃ m : S, ∀ s : S, s ≤ m
  · obtain ⟨m, hm⟩ := htop
    have hconst : Tendsto (fun _ : ℕ ↦ m.val) atTop (𝓝 x) := by
      refine hTend.comp (tendsto_atTop_atTop.2 fun b ↦ ⟨0, fun _ _ ↦ hm b⟩)
    obtain ⟨n, hn⟩ := (hSD.eventually_eq_of_tendsto _ x hconst).exists
    exact hxD (hSD_sub (hn ▸ m.property))
  · push Not at htop
    obtain ⟨e, he⟩ := exists_surjective_nat S
    have hgt : ∀ s : S, ∃ t : S, s < t := fun s ↦ by
      obtain ⟨t, hts⟩ := htop s
      exact ⟨t, hts⟩
    choose next hnext using hgt
    let u : ℕ → S := Nat.rec (e 0) (fun n prev ↦ next (max prev (e (n + 1))))
    have hu_mono : ∀ n, u n ≤ u (n + 1) := fun n ↦
      (le_max_left (u n) (e (n + 1))).trans (hnext _).le
    have hu_ge_e : ∀ n, e n ≤ u n := fun n ↦ by
      cases n with
      | zero => exact le_rfl
      | succ k => exact (le_max_right (u k) (e (k + 1))).trans (hnext _).le
    have hu_cofinal : Tendsto u atTop atTop := by
      refine tendsto_atTop_atTop.2 fun s ↦ ?_
      obtain ⟨N, rfl⟩ := he s
      refine ⟨N, fun n hn ↦ (hu_ge_e N).trans ?_⟩
      exact (monotone_nat_of_le_succ hu_mono) hn
    have hseq : Tendsto (fun n ↦ (u n).val) atTop (𝓝 x) := hTend.comp hu_cofinal
    obtain ⟨n, hn⟩ := (hSD.eventually_eq_of_tendsto _ x hseq).exists
    exact hxD (hSD_sub (hn ▸ (u n).property))

/-- Every radial, sequentially discrete topological space is countable dense homogeneous. -/
theorem radial_sequentiallyDiscrete_countableDenseHomogeneous {X : Type*} [TopologicalSpace X]
    [RadialSpace X] [SequentiallyDiscreteSpace X] : CountableDenseHomogeneousSpace X :=
  ⟨fun D₁ D₂ h1c h1d h2c h2d ↦ ⟨Homeomorph.refl X, by
    rw [eq_univ_of_countable_dense_of_radial_sequentiallyDiscrete h1c h1d,
      eq_univ_of_countable_dense_of_radial_sequentiallyDiscrete h2c h2d]
    simp⟩⟩

end TopologyByExample
