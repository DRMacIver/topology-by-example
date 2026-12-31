/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic
import Mathlib.Topology.UrysohnsLemma

/-!
# From p-sequentiality of pointwise convergence to γₚ (TBE-OP-3440)

Use one continuous function for each member of a countable closed
refinement of the given ω-cover. Make the nth test take value n + 1
outside the corresponding open set. At a p-limit outside the family,
indices tend to infinity, so pointwise convergence forces coverage.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.ProfileOmegaTests

open SelectionPrinciples

variable {X : Type} [TopologicalSpace X] [SecondCountableTopology X] [T4Space X]

private theorem refine_cover {𝒰 : Set (Set X)} (h : 𝒰 ∈ omegaCovers X) :
    ∃ F U : ℕ → Set X, (∀ n, IsClosed (F n) ∧ U n ∈ 𝒰 ∧ F n ⊆ U n) ∧
      ∀ s : Finset X, ∃ n, (↑s : Set X) ⊆ F n := by
  classical
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis X
  let C (s : Finset B) := ⋃ b ∈ s, closure b.val
  have he (s : Finset X) : ∃ t : Finset B, (↑s : Set X) ⊆ C t ∧ ∃ U ∈ 𝒰, C t ⊆ U := by
    obtain ⟨U, hu, hs⟩ := h.2.finite_subset s
    have ha (x : s) : ∃ b : B, x.val ∈ b.val ∧ closure b.val ⊆ U := by
      obtain ⟨D, hd, hdc, hdu⟩ :=
        exists_mem_nhds_isClosed_subset ((h.1.isOpen U hu).mem_nhds (hs x.property))
      obtain ⟨b, hb, hxb, hbd⟩ := hb.mem_nhds_iff.mp hd
      exact ⟨⟨b, hb⟩, hxb, (closure_minimal hbd hdc).trans hdu⟩
    choose b hx hb using ha
    refine ⟨Finset.univ.image b, fun x hx' ↦ ?_, U, hu, ?_⟩
    · exact mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem b (Finset.mem_univ ⟨x, hx'⟩),
        subset_closure (hx _)⟩
    refine iUnion₂_subset fun d hd ↦ ?_
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hd
    exact hb x
  let I := {t : Finset B // ∃ U ∈ 𝒰, C t ⊆ U}
  have : Countable B := hc.to_subtype
  obtain ⟨t, _, ht⟩ := he ∅
  have : Nonempty I := ⟨⟨t, ht⟩⟩
  obtain ⟨e, he'⟩ := exists_surjective_nat I
  choose U hu hcu using fun n ↦ (e n).property
  refine ⟨fun n ↦ C (e n).val, U, fun n ↦
    ⟨isClosed_biUnion_finset fun _ _ ↦ isClosed_closure, hu n, hcu n⟩, fun s ↦ ?_⟩
  obtain ⟨u, hsu, hu⟩ := he s
  obtain ⟨n, hn⟩ := he' ⟨u, hu⟩
  exact ⟨n, by change (↑s : Set X) ⊆ C (e n).val; rw [hn]; exact hsu⟩

private theorem tests {𝒰 : Set (Set X)} (h : 𝒰 ∈ omegaCovers X) :
    ∃ (g : ℕ → CpSpace X) (U : ℕ → Set X),
      (∀ n, U n ∈ 𝒰) ∧ (∀ n x, x ∉ U n → (g n).val x = (n : ℝ) + 1) ∧
      ¬ IsClosed (range g) := by
  obtain ⟨F, U, hu, hf⟩ := refine_cover h
  choose f hz ho _ using fun n ↦ exists_continuous_zero_one_of_isClosed (hu n).1
    (h.1.isOpen _ (hu n).2.1).isClosed_compl (disjoint_compl_right.mono_left (hu n).2.2)
  let g (n : ℕ) : CpSpace X := ⟨fun x ↦ f n x * (n + 1 : ℝ), (f n).continuous.mul continuous_const⟩
  have he (n : ℕ) (x : X) (hx : x ∉ U n) : (g n).val x = (n : ℝ) + 1 :=
    by simp [g, show f n x = 1 from ho n hx]
  refine ⟨g, U, fun n ↦ (hu n).2.1, he, ?_⟩
  let z : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
  have hc : z ∈ closure (range g) := by
    refine mem_closure_iff.mpr fun O hO ho ↦ ?_
    obtain ⟨B, hB, rfl⟩ := isOpen_induced_iff.mp hO
    obtain ⟨s, A, ha, hsub⟩ := isOpen_pi_iff.mp hB (fun _ ↦ 0) ho
    obtain ⟨n, hn⟩ := hf s
    refine ⟨g n, hsub fun x hx ↦ ?_, mem_range_self _⟩
    change f n x * (n + 1 : ℝ) ∈ A x
    rw [show f n x = 0 from hz n (hn hx), zero_mul]
    exact (ha x hx).2
  intro hcl
  obtain ⟨n, hn⟩ := hcl.closure_eq ▸ hc
  obtain ⟨x, hx⟩ := not_forall.mp (show ¬ ∀ x, x ∈ U n from
    fun hU ↦ h.1.not_univ (eq_univ_of_forall hU ▸ (hu n).2.1))
  have hm := he n x hx
  rw [hn] at hm
  exact (show (n : ℝ) + 1 ≠ 0 by positivity) hm.symm

/-- TBE-OP-3440. A p-limit outside the countable family of tests selects a γₚ-cover. -/
public theorem op3440 : SpmAndArxivSurveys.TsabanCpPSequentialImpliesGammaP := by
  intro X p _ hp 𝒰 h
  obtain ⟨g, U, hu, he, hc⟩ := tests h
  obtain ⟨f, hf, s, hs, hl⟩ := hp (range g) hc
  choose i hi using hs
  have ht : Tendsto i (p : Filter ℕ) atTop := by
    rcases (p.map i).le_cofinite_or_eq_pure with ht | ⟨n, hn⟩
    · rw [Ultrafilter.coe_map, Nat.cofinite_eq_atTop] at ht
      exact ht
    have hm : {n} ∈ (p.map i : Ultrafilter ℕ) := by rw [hn]; simp
    have hh : s =ᶠ[p] fun _ ↦ g n := by
      filter_upwards [show ∀ᶠ m in (p : Filter ℕ), i m = n from hm] with m hm
      rw [← hi m, hm]
    have : T2Space (CpSpace X) := by unfold CpSpace; infer_instance
    exact (hf ⟨n, tendsto_nhds_unique tendsto_const_nhds (hl.congr' hh)⟩).elim
  refine ⟨fun m ↦ U (i m), fun m ↦ hu _, fun x ↦ ?_⟩
  have hx : Tendsto (fun m ↦ (s m).val x) (p : Filter ℕ) (𝓝 (f.val x)) :=
    tendsto_pi_nhds.mp (tendsto_subtype_rng.mp hl) x
  obtain ⟨N, hN⟩ := exists_nat_gt (f.val x)
  filter_upwards [hx.eventually_lt_const hN, ht.eventually (eventually_ge_atTop N)]
    with m hm hnm
  by_contra hn
  rw [← hi m, he _ _ hn] at hm
  exact (not_lt_of_ge ((Nat.cast_le.mpr hnm).trans (le_add_of_nonneg_right zero_le_one))) hm

assert_standard_axioms op3440

end TopologyByExample.OpenProblems.Resolved.ProfileOmegaTests
