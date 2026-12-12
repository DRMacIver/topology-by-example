/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Glasner.Integers
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Glasner's monothetic group question and syndetic difference sets

An integer witness gives a counterexample on the infinite cyclic group itself.
Each continuous character is trivial, because each neighborhood of every point
meets every Bohr neighborhood of zero. The missed translate precludes extreme
amenability by the criterion for syndetic difference sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set Topology Filter TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open scoped Pointwise

namespace TopologyByExample.Glasner

/-- The fixed point criterion for a topological group with a dense cyclic subgroup. -/
theorem extremely_iff {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    (a : G) (ha : Dense {g : G | ∃ k : ℤ, g = a ^ k}) :
    IsExtremelyAmenable G ↔ ∀ S : Set ℤ, (∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ S) →
      Dense ((fun n : ℤ ↦ a ^ n) '' {d : ℤ | ∃ x ∈ S, ∃ y ∈ S, d = x - y}) :=
  ⟨dense_differences_of_extremely a ha, extremely_of_dense_differences a⟩

private abbrev Z := Multiplicative ℤ

@[instance_reducible]
private def basis {U : ℕ → Set ℤ} (h : IntegerBasis U) : GroupFilterBasis Z := by
  let B (n : ℕ) := {x : Z | x.toAdd ∈ U n}
  have anti : Antitone B := by
    apply antitone_nat_of_succ_le
    intro n x hx
    change x.toAdd ∈ U n
    simpa only [add_zero] using h.add n x.toAdd 0 hx (h.zero _)
  refine groupFilterBasisOfComm (range B) (range_nonempty B) ?_ ?_ ?_ ?_
  · rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
    exact ⟨_, ⟨max i j, rfl⟩, subset_inter (anti (le_max_left _ _)) (anti (le_max_right _ _))⟩
  · rintro _ ⟨n, rfl⟩
    exact h.zero n
  · rintro _ ⟨n, rfl⟩
    refine ⟨_, ⟨n + 1, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact h.add n x.toAdd y.toAdd hx hy
  · rintro _ ⟨n, rfl⟩
    exact ⟨_, ⟨n, rfl⟩, fun x hx ↦ h.neg n x.toAdd hx⟩

private theorem trivial {U : ℕ → Set ℤ} (h : IntegerBasis U) (χ : Z →* Circle)
    (hc : @Continuous Z Circle (basis h).topology _ χ) (x : Z) : χ x = 1 := by
  let := (basis h).topology
  by_contra hn
  obtain ⟨V, W, hv, hw, hx, hone, hd⟩ := t2_separation hn
  have he : (fun z : Z ↦ χ (x * z)) ⁻¹' V ∈ 𝓝 1 :=
    (hv.preimage (hc.comp (continuous_const.mul continuous_id))).mem_nhds (by simpa using hx)
  obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := (basis h).nhds_one_hasBasis.mem_iff.mp he
  let : TopologicalSpace ℤ := addBohrTopology ℤ
  let f (k : ℤ) := χ (.ofAdd k)
  have hf : Continuous f :=
    continuous_iff_le_induced.mpr (iInf_le _
      (⟨f, fun i j ↦ χ.map_mul (.ofAdd i) (.ofAdd j)⟩ :
        {f : ℤ → Circle // ∀ i j, f (i + j) = f i * f j}))
  have hD : f ⁻¹' W ∈ @nhds ℤ (addBohrTopology ℤ) 0 :=
    hf.continuousAt.preimage_mem_nhds (hw.mem_nhds (show χ 1 ∈ W by rwa [map_one]))
  obtain ⟨k, hk, hm⟩ := h.meets n x.toAdd _ hD
  have hm' : χ (x * (x⁻¹ * .ofAdd k)) ∈ V := hsub
    (show x⁻¹ * .ofAdd k ∈ {y : Z | y.toAdd ∈ U n} from
      show -x.toAdd + k ∈ U n by rwa [add_comm, ← sub_eq_add_neg])
  rw [mul_inv_cancel_left] at hm'
  exact disjoint_left.mp hd hm' hk

/-- TBE-OP-0079 is equivalent to a condition on sets of integers. -/
theorem glasner_iff_integerWitness : GlasnerMonotheticMapNotExtremelyAmenable ↔ IntegerWitness := by
  refine ⟨witness_of_glasner, ?_⟩
  rintro ⟨U, S, d, hu, hs, hmiss⟩
  let := (basis hu).topology
  have ht : T2Space Z := by
    apply IsTopologicalGroup.t2Space_of_one_sep
    intro x hx
    obtain ⟨n, hn⟩ := hu.separates x.toAdd hx
    exact ⟨_, (basis hu).mem_nhds_one (show {y : Z | y.toAdd ∈ U n} ∈ basis hu from
      ⟨n, rfl⟩), hn⟩
  let a : Z := .ofAdd 1
  have hp (k : ℤ) : (a ^ k).toAdd = k := by simp [a, toAdd_zpow]
  have ha : Dense {g : Z | ∃ k : ℤ, g = a ^ k} := by
    intro g
    exact subset_closure ⟨g.toAdd, Multiplicative.toAdd.injective (hp _).symm⟩
  refine ⟨Z, inferInstance, inferInstance, a, inferInstance, ht, ha, trivial hu, ?_⟩
  intro he
  have hd := (extremely_iff a ha).mp he S hs
  have hv : (fun y : Z ↦ a ^ d * y) '' {y : Z | y.toAdd ∈ U 0} ∈ 𝓝 (a ^ d) :=
    ((basis hu).nhds_hasBasis _).mem_of_mem ⟨0, rfl⟩
  obtain ⟨_, ⟨z, hz, heq⟩, _, ⟨x, hx, y, hy, rfl⟩, rfl⟩ :=
    mem_closure_iff_nhds.mp (hd _) _ hv
  have heq' : d + z.toAdd = x - y := by
    have := congrArg Multiplicative.toAdd heq
    simpa only [toAdd_mul, hp] using this
  exact hmiss x hx y hy (by rwa [← heq', add_comm, add_sub_cancel_right])

/-- An affirmative answer to TBE-OP-0079 gives a negative answer to TBE-OP-0050. -/
theorem not_pestov_of_glasner (h : GlasnerMonotheticMapNotExtremelyAmenable) :
    ¬ PestovSyndeticDifferenceSetBohrNeighborhood := by
  obtain ⟨U, S, d, hu, hs, hmiss⟩ := witness_of_glasner h
  intro hp
  obtain ⟨_, ⟨x, hx, y, hy, rfl⟩, hm⟩ := hu.meets 0 d _ (hp S hs)
  exact hmiss x hx y hy hm

/-- An affirmative answer to TBE-OP-0079 gives a negative answer to TBE-OP-0078. -/
theorem not_abelian_of_glasner (h : GlasnerMonotheticMapNotExtremelyAmenable) :
    ¬ GlasnerMinimallyAlmostPeriodicAbelianFixedPoint := by
  obtain ⟨G, g, t, a, htop, ht, _, hc, hn⟩ := h
  intro he
  apply hn
  intro X tx act hcompact ht₂ hne ha
  exact he G htop ht hc X act hne hcompact ht₂ ha

end TopologyByExample.Glasner
