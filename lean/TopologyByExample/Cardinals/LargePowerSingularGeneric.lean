/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularRefine
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A test criterion for small Lindelöf degree in a countable power

For each coordinate, either the chosen point has an available singleton
test, or each stage gives a different point in its current test. Move to
a later test excluding that different point. A limit in the latter case
must work even when replacing the approximating points by arbitrary
members of the corresponding later tests. Every point of a bad cylinder
can then be approximated in the relevant coordinates, giving a contradiction
to the cover at the resulting limit point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Filter Topology

namespace TopologyByExample.Cardinals.SingularTests

variable {X I : Type} [LinearOrder I] [Nonempty I] {κ : Cardinal.{0}}

/-- A witness in each finite cylinder, with a later test separating
all the coordinates where a singleton is unavailable. -/
private theorem steps (hk : ℵ₀ ≤ κ) (P : X → I → Set X)
    (hp : ∀ x i, x ∈ P x i)
    (hs : ∀ x y, x ≠ y → ∃ i, ∀ j ≥ i, y ∉ P x j)
    {T : Set (Set X)} (ht : #T ≤ κ) (hpt : ∀ x i, P x i ∈ T)
    {U : Set (Set (ℕ → X))} (hu : Bad κ U univ) :
    ∃ (x : ℕ → X) (D : Set X) (s : ℕ → I) (y : ℕ → ℕ → X), Monotone s ∧
      (∀ j, x j ∉ D → ∀ᶠ n in atTop, y n j ∈ P (x j) (s n) ∧
        y n j ∉ P (x j) (s (n + 1))) ∧
      ∀ n, Bad κ U {z | ∀ j < n, (x j ∈ D → z j = x j) ∧
        z j ∈ P (y n j) (s (n + 1))} := by
  classical
  obtain ⟨B, x, hB, hx⟩ := bad_boxes hk ht hu
  let D : Set X := {a | {a} ∈ B}
  let p (n : ℕ) (i : I) (j : Fin n) :=
    if x j.val ∈ D then ({x j.val} : Set X) else P (x j.val) i
  have h (n : ℕ) (i : I) := hx n (p n i)
    (by
      intro j
      unfold p
      split
      · assumption
      exact hB (hpt _ _))
    (by
      intro j
      unfold p
      split
      · exact rfl
      exact hp _ _)
  choose Y hY hD hbad using h
  have next (n : ℕ) (i : I) :
      ∃ k ≥ i, ∀ j < n, x j ∉ D → Y n i j ∉ P (x j) k := by
    let J := {j : Fin n // x j.val ∉ D}
    have hne (j : J) : x j.val.val ≠ Y n i j.val.val := by
      intro he
      exact j.property (he.symm ▸ (show Y n i j.val.val ∈ D from hD n i _))
    choose k hk using fun j : J ↦ hs _ _ (hne j)
    obtain ⟨t, ht⟩ := (finite_range k).bddAbove
    refine ⟨max i t, le_max_left _ _, fun j hj hd ↦ ?_⟩
    let a : J := ⟨⟨j, hj⟩, hd⟩
    exact hk a _ ((ht (mem_range_self a)).trans (le_max_right _ _))
  choose step hle hn using next
  let s : ℕ → I := Nat.rec (Classical.arbitrary I) fun n i ↦ step n i
  refine ⟨x, D, s, fun n ↦ Y n (s n), monotone_nat_of_le_succ fun n ↦ hle n _, ?_, ?_⟩
  · intro j hj
    filter_upwards [eventually_gt_atTop j] with n hjn
    have h := hY n (s n) ⟨j, hjn⟩
    exact ⟨by simpa [p, hj] using h, hn n (s n) j hjn hj⟩
  intro n
  let q (j : Fin n) := P (Y n (s n) j.val) (s (n + 1))
  have hw := hbad n (s n) q (fun _ ↦ hpt _ _) (fun _ ↦ hp _ _)
  rintro ⟨W, hu, hm, hc⟩
  refine hw ⟨W, hu, hm, fun z hz ↦ hc ?_⟩
  intro j hj
  refine ⟨fun he ↦ ?_, hz.2 ⟨j, hj⟩⟩
  have h := hz.1 ⟨j, hj⟩
  simpa [p, he] using h

variable [TopologicalSpace X]

/-- A small collection of separating tests with stable limits gives a
bound on the Lindelöf degree of the countable power. -/
theorem power_lindelof_of_tests (hk : ℵ₀ ≤ κ) (P : X → I → Set X)
    (hp : ∀ x i, x ∈ P x i)
    (hs : ∀ x y, x ≠ y → ∃ i, ∀ j ≥ i, y ∉ P x j)
    {T : Set (Set X)} (ht : #T ≤ κ) (hpt : ∀ x i, P x i ∈ T)
    (hl : ∀ (x : X) (s : ℕ → I) (y : ℕ → X), Monotone s →
      (∀ᶠ n in atTop, y n ∈ P x (s n) ∧ y n ∉ P x (s (n + 1))) →
        ∃ z : X, ∀ u : ℕ → X, (∀ᶠ n in atTop, u n ∈ P (y n) (s (n + 1))) →
          Tendsto u atTop (𝓝 z)) :
    lindelofDegree (ℕ → X) ≤ κ := by
  refine (lindelofDegree_le_iff hk).mpr fun U ho hc ↦ ?_
  suffices h : ¬ Bad κ U univ by
    obtain ⟨W, hs, hm, he⟩ := not_not.mp h
    exact ⟨W, hs, hm, Set.eq_univ_of_forall fun _ ↦ he (mem_univ _)⟩
  intro hu
  obtain ⟨x, D, s, y, hm, hy, hbad⟩ := steps hk P hp hs ht hpt hu
  have hlim (j : ℕ) : ∃ z : X, ∀ u : ℕ → X, (∀ᶠ n in atTop,
      (x j ∈ D → u n = x j) ∧ u n ∈ P (y n j) (s (n + 1))) → Tendsto u atTop (𝓝 z) := by
    by_cases hd : x j ∈ D
    · refine ⟨x j, fun u h ↦ tendsto_const_nhds.congr' ?_⟩
      filter_upwards [h] with n hn
      exact (hn.1 hd).symm
    obtain ⟨z, hz⟩ := hl (x j) s (fun n ↦ y n j) hm (hy j hd)
    exact ⟨z, fun u h ↦ hz u (h.mono fun _ h ↦ h.2)⟩
  choose z hz using hlim
  obtain ⟨V, hv, hV⟩ := mem_sUnion.mp (show z ∈ ⋃₀ U from hc.symm ▸ mem_univ _)
  have ex (n : ℕ) : ∃ u : ℕ → X, u ∉ V ∧ ∀ j < n,
      (x j ∈ D → u j = x j) ∧ u j ∈ P (y n j) (s (n + 1)) := by
    by_contra h
    refine hbad n ⟨{V}, singleton_subset_iff.mpr hv, ?_, ?_⟩
    · rw [mk_singleton]
      exact one_le_aleph0.trans hk
    · rw [sUnion_singleton]
      exact fun u hu ↦ of_not_not fun hn ↦ h ⟨u, hn, hu⟩
  choose u hn hu using ex
  have htu : Tendsto u atTop (𝓝 z) := by
    refine tendsto_pi_nhds.mpr fun j ↦ hz j _ ?_
    filter_upwards [eventually_gt_atTop j] with n hj
    exact hu n j hj
  obtain ⟨n, h⟩ := (htu.eventually ((ho _ hv).eventually_mem hV)).exists
  exact hn n h

assert_standard_axioms power_lindelof_of_tests

end TopologyByExample.Cardinals.SingularTests
