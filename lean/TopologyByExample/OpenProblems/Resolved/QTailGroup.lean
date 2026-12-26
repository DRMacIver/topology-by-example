/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import Mathlib.Order.Filter.AtTopBot.Finset
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Making the obstruction visible in every q-sequence

For a subgroup S of a compact group K, take the subgroup of a power of K
whose elements are constant off a countable set, with constant value in S.
If S is countably compact, a cluster point of the constants determines
a limiting ultrafilter. Compactness supplies limits in all the other
coordinates along that same ultrafilter.

In a q-sequence on the square one can prescribe the constants arbitrarily,
changing just finitely many coordinates in each term. Any cluster point
therefore gives a cluster point of the prescribed sequence in S × S.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.QTail

variable {K : Type} [Group K] (S : Subgroup K)

/-- Elements with a common value in S off a countable set. -/
public def tails : Subgroup (ℝ → K) where
  carrier := {f | ∃ a : S, {i | f i ≠ (a : K)}.Countable}
  one_mem' := ⟨1, by simp⟩
  mul_mem' := by
    rintro f g ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨a * b, (ha.union hb).mono ?_⟩
    intro i hi
    change f i * g i ≠ (a : K) * (b : K) at hi
    exact or_iff_not_imp_left.mpr fun h k ↦ hi (congrArg₂ (· * ·) (not_not.mp h) k)
  inv_mem' := by
    rintro f ⟨a, ha⟩
    refine ⟨a⁻¹, ha.mono ?_⟩
    intro _ h he
    exact h (congrArg Inv.inv he)

private theorem factor (f : tails S) : ∃ a : S, {i | f.val i ≠ (a : K)}.Countable :=
  f.property

variable [TopologicalSpace K]

/-- Countable compactness needs no compactness assumption on S itself. -/
public theorem cc [CompactSpace K] [T2Space K] [CountablyCompactSpace S] :
    CountablyCompactSpace (tails S) := by
  classical
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt ?_)
  intro f _
  choose a ha using fun n ↦ factor S (f n)
  obtain ⟨b, _, hb⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt a (by simp)
  obtain ⟨U, hu, ht⟩ := mapClusterPt_iff_ultrafilter.mp hb
  let g := fun n ↦ (f n).val
  let z := (U.map g).lim
  have hg : Tendsto g U (𝓝 z) := (U.map g).le_nhds_lim
  have hz : z ∈ tails S := by
    refine ⟨b, (countable_iUnion ha).mono ?_⟩
    intro i hi
    by_contra hn
    have he : (fun n ↦ g n i) = fun n ↦ (a n : K) := by
      funext n
      exact of_not_not (fun h ↦ hn (mem_iUnion.mpr ⟨n, h⟩))
    have h₁ := tendsto_pi_nhds.mp hg i
    rw [he] at h₁
    exact hi (tendsto_nhds_unique h₁ ((continuous_subtypeVal.tendsto _).comp ht))
  refine ⟨⟨z, hz⟩, mem_univ _, mapClusterPt_iff_ultrafilter.mpr ⟨U, hu, ?_⟩⟩
  exact tendsto_subtype_rng.mpr hg

private noncomputable def pad (a : S) (F : Finset ℝ) : tails S := by
  classical
  refine ⟨fun i ↦ if i ∈ F then 1 else (a : K), a, F.countable_toSet.mono ?_⟩
  intro i hi
  by_contra hn
  exact hi (ite_eq_right hn)

private theorem pad_limit (a : S) : Tendsto (pad S a) atTop (𝓝 1) := by
  classical
  refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr ?_)
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_finset_mem_atTop i] with F hi
  simp [pad, hi]

/-- A q-sequence in the square forces countable compactness of the square
of the original subgroup. -/
public theorem reflected (hq : IsQSpace (tails S × tails S)) :
    CountablyCompactSpace (S × S) := by
  classical
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt ?_)
  intro s _
  obtain ⟨U, ho, hc⟩ := hq 1
  let p (n : ℕ) (F : Finset ℝ) := (pad S (s n).1 F, pad S (s n).2 F)
  have pick (n : ℕ) : ∃ F, p n F ∈ U n := by
    have ht : Tendsto (p n) atTop (𝓝 1) :=
      (pad_limit S (s n).1).prodMk_nhds (pad_limit S (s n).2)
    have ev : ∀ᶠ F in atTop, p n F ∈ U n := ht ((ho n).1.mem_nhds (ho n).2)
    exact ev.exists
  choose F hF using pick
  obtain ⟨z, hz⟩ := hc (fun n ↦ p n (F n)) hF
  obtain ⟨u, hu, hlim⟩ := mapClusterPt_iff_ultrafilter.mp hz
  obtain ⟨a, ha⟩ := factor S z.1
  obtain ⟨b, hb⟩ := factor S z.2
  let B := {i | z.1.val i ≠ (a : K)} ∪ {i | z.2.val i ≠ (b : K)} ∪ ⋃ n, (F n : Set ℝ)
  have hs : B.Countable := (ha.union hb).union (countable_iUnion fun n ↦ (F n).countable_toSet)
  obtain ⟨i, hi⟩ := (ne_univ_iff_exists_notMem B).mp fun e ↦ not_countable_univ (α := ℝ) (e ▸ hs)
  have h₁ : z.1.val i = (a : K) := of_not_not fun h ↦ hi (Or.inl (Or.inl h))
  have h₂ : z.2.val i = (b : K) := of_not_not fun h ↦ hi (Or.inl (Or.inr h))
  have h₃ (n : ℕ) : i ∉ F n := fun h ↦ hi (Or.inr (mem_iUnion.mpr ⟨n, h⟩))
  have ev : Continuous (fun f : tails S ↦ f.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  refine ⟨(a, b), mem_univ _, mapClusterPt_iff_ultrafilter.mpr ⟨u, hu,
    Tendsto.prodMk_nhds (tendsto_subtype_rng.mpr ?_) (tendsto_subtype_rng.mpr ?_)⟩⟩
  · have ht := (ev.tendsto z.1).comp ((continuous_fst.tendsto _).comp hlim)
    simpa [Function.comp_def, p, pad, h₁, h₃] using ht
  · have ht := (ev.tendsto z.2).comp ((continuous_snd.tendsto _).comp hlim)
    simpa [Function.comp_def, p, pad, h₂, h₃] using ht

end TopologyByExample.OpenProblems.Resolved.QTail
