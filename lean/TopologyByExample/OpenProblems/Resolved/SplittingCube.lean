/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.TinyBundle001

/-!
# A countable dense subset of the splitting cube under CH

Choose a dense sequence in the cube. Approximate its nth point by a row of points,
with the kth entry set to zero in all coordinates whose nth threshold is at least k.
By CH the thresholds can be chosen so that every selection of one point per row
is eventually zero in all but countably many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SplittingCube

open Opit1SetTheoretic CardinalCharacteristics

private theorem thresholds {I : Type} (hc : #I = ℵ₁) (e : I ≃ (ℕ → ℕ)) :
    ∃ g : I → ℕ → ℕ, ∀ f : ℕ → ℕ, ∃ S : Set I, S.Countable ∧
      ∀ i ∉ S, f ≤ᶠ[atTop] g i := by
  obtain ⟨lo, wf, ho⟩ := Cardinal.exists_ord_eq_type_lt I
  have h (i : I) : (Iio i).Countable :=
    le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp ((mk_Iio_lt i ho).trans_eq hc))
  choose g hg using fun i ↦ isEventuallyBounded_of_countable ((h i).image e)
  refine ⟨g, fun f ↦ ⟨insert (e.symm f) (Iio (e.symm f)), (h _).insert _, fun i hi ↦ hg i f
    ⟨e.symm f, ?_, e.apply_symm_apply _⟩⟩⟩
  exact lt_of_not_ge fun hle ↦ hi hle.eq_or_lt

private theorem index_cases (r : ℕ → ℕ) :
    (∃ m, ∃ᶠ n in atTop, r n = m) ∨ Tendsto r atTop atTop := by
  apply or_iff_not_imp_left.mpr
  intro h
  push Not at h
  refine tendsto_atTop.mpr fun m ↦ ?_
  have hm : ∀ᶠ i in atTop, ∀ k ∈ Finset.range m, r i ≠ k :=
    (Finset.eventually_all _).mpr fun k _ ↦ h k
  filter_upwards [hm] with i hi
  exact le_of_not_gt fun hlt ↦ hi _ (Finset.mem_range.mpr hlt) rfl

private abbrev J := Set.Icc (0 : ℝ) 1

private def entry {I : Type} (g : I → ℕ → ℕ) (d : ℕ → I → J) (p : ℕ × ℕ) (i : I) : J :=
  if p.2 ≤ g i p.1 then 0 else d p.1 i

private theorem row {I : Type} (g : I → ℕ → ℕ) (d : ℕ → I → J) (m : ℕ) :
    Tendsto (fun k ↦ entry g d (m, k)) atTop (𝓝 (d m)) := by
  apply tendsto_pi_nhds.mpr
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop (g i m)] with n hn
  exact (ite_eq_right (not_le_of_gt hn)).symm

private theorem subsequence {I : Type} (g : I → ℕ → ℕ) (d : ℕ → I → J)
    (hg : ∀ f : ℕ → ℕ, ∃ S : Set I, S.Countable ∧ ∀ i ∉ S, f ≤ᶠ[atTop] g i)
    (u : ℕ → ℕ × ℕ) : ∃ (x : I → J) (φ : ℕ → ℕ), StrictMono φ ∧
      Tendsto (entry g d ∘ u ∘ φ) atTop (𝓝 x) := by
  classical
  rcases index_cases (fun n ↦ (u n).1) with ⟨m, hm⟩ | hr
  · obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hm
    rcases index_cases (fun n ↦ (u (φ n)).2) with ⟨k, hk⟩ | hk
    · obtain ⟨ψ, hψ, he'⟩ := extraction_of_frequently_atTop hk
      refine ⟨entry g d (m, k), φ ∘ ψ, hφ.comp hψ, tendsto_const_nhds.congr fun n ↦ ?_⟩
      exact congrArg (entry g d) (Prod.ext (he _) (he' _)).symm
    refine ⟨d m, φ, hφ, ((row g d m).comp hk).congr fun n ↦ ?_⟩
    exact congrArg (entry g d) (Prod.ext (he _).symm rfl)
  obtain ⟨φ, hφ, hr'⟩ := strictMono_subseq_of_tendsto_atTop hr
  let r (n) := (u (φ n)).1
  let k (n) := (u (φ n)).2
  let f := Function.extend r k (fun _ ↦ 0)
  have hs : StrictMono r := hr'
  obtain ⟨S, hc, hS⟩ := hg f
  have := hc.to_subtype
  obtain ⟨y, ψ, hψ, hy⟩ :=
    SeqCompactSpace.tendsto_subseq fun n (i : S) ↦ entry g d (u (φ n)) i
  let z (i : I) := if h : i ∈ S then y ⟨i, h⟩ else (0 : J)
  refine ⟨z, φ ∘ ψ, hφ.comp hψ, tendsto_pi_nhds.mpr fun i ↦ ?_⟩
  by_cases hi : i ∈ S
  · rw [show z i = y ⟨i, hi⟩ from dite_eq_left hi]
    exact tendsto_pi_nhds.mp hy ⟨i, hi⟩
  rw [show z i = 0 from dite_eq_right hi]
  apply tendsto_const_nhds.congr'
  filter_upwards [(hs.tendsto_atTop.comp hψ.tendsto_atTop).eventually (hS i hi)] with n hn
  change f (r (ψ n)) ≤ g i (r (ψ n)) at hn
  rw [show f (r (ψ n)) = k (ψ n) from hs.injective.extend_apply _ _ _] at hn
  exact (ite_eq_left hn).symm

/-- TBE-OP-3407 under CH. The splitting cube itself has the required dense subset. -/
public theorem op3407 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    VaughanCompactOntoSplittingCubeSequentialDense := by
  let I := ℕ → ℕ
  have hc : #I = 𝔠 := by rw [show I = (ℕ → ℕ) from rfl, mk_arrow, lift_id, mk_nat,
    aleph0_power_aleph0]
  obtain ⟨e⟩ : Nonempty (I ↪ (ℕ → Bool)) := by
    apply (le_def _ _).mp
    simp only [hc, mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0, le_refl]
  have : SeparableSpace (I → J) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨d, hd⟩ := exists_dense_seq (I → J)
  obtain ⟨g, hg⟩ := thresholds (hc.trans ch) (Equiv.refl _)
  refine ⟨I → J, I, inferInstance, id, range (entry g d), inferInstance, inferInstance,
    hc.trans (le_antisymm (ch.trans_le aleph_one_le_splittingNumber) splittingNumber_le_continuum),
    continuous_id, Function.surjective_id, countable_range _, ?_, ?_⟩
  · intro x
    refine closure_minimal ?_ isClosed_closure (hd x)
    rintro _ ⟨m, rfl⟩
    exact mem_closure_of_tendsto (row g d m)
      (Eventually.of_forall fun k ↦ mem_range_self (m, k))
  intro u hu
  choose t ht using hu
  rw [show u = entry g d ∘ t from funext fun i ↦ (ht i).symm]
  exact subsequence g d hg t

end TopologyByExample.OpenProblems.Resolved.SplittingCube
