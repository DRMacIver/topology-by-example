/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Arrange

/-!
# Scattered capture excludes a vD network

Perturb each row inside a small neighborhood while avoiding the first
finitely many translates of the capturing set. The perturbed union has
the identity in its closure. An injective convergent sequence there
must converge to the identity, yet no nonidentity translate of it is
captured. This completes the argument of Hrušák and Shibakov,
*Invariant Ideal Axiom*, Lemma 22.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

open AnalyticGroups QagtPartQ3

variable {G : Type} [Group G] [TopologicalSpace G] [Countable G]
  [IsTopologicalGroup G] [T2Space G] {α : Ordinal.{0}}

private theorem move_row (P : Trap G α) (hm : ∀ γ < α, ¬ Nonempty (Trap G γ))
    (p : ℕ → G) {E U : Set G} (hn : NoSeq E) (hU : IsOpen U) (hs : E ⊆ U) (h1 : 1 ∉ E)
    (i : ℕ) (hb : ∃ β < α, ∀ d ∈ E, ∀ j ≤ i, d * p j ∈ P.carrier → P.rank (d * p j) ≤ β) :
    ∃ B : Set G, B ⊆ U ∧ 1 ∉ B ∧ NoSeq B ∧
      (∀ x ∈ B, ∀ j ≤ i, x * p j ∉ P.carrier) ∧
      ∀ V ∈ 𝓝 (1 : G), (E ∩ V).Infinite → ∃ v ∈ V, ∃ w ∈ V, v * w ∈ B := by
  let A := {a : G | ∃ d ∈ E, ∃ j ≤ i, d * p j = a}
  obtain ⟨β, hβ, hb'⟩ := hb
  obtain ⟨s, ht, ha⟩ := P.avoid hm (A := A) hβ (by
    rintro _ ⟨d, hd, j, hj, rfl⟩
    exact hb' d hd j hj)
  let T := {x : G | x ∈ U ∧ x ≠ 1 ∧ ∀ j ≤ i, x * p j ∉ P.carrier}
  have hy (d) (hd : d ∈ E) : ∃ᶠ n in atTop, s n * d ∈ T := by
    have htd : Tendsto (fun n ↦ s n * d) atTop (𝓝 d) := (right_tendsto d).comp ht
    have hd1 : d ≠ 1 := fun e ↦ h1 (e ▸ hd)
    have ha' : ∀ᶠ n in atTop, ∀ j ≤ i, s n * (d * p j) ∉ P.carrier :=
      (eventually_all_finite (finite_le_nat i)).mpr fun j hj ↦ ha _ ⟨d, hd, j, hj, rfl⟩
    apply Eventually.frequently
    filter_upwards [htd.eventually (eventually_mem_set.mpr (hU.mem_nhds (hs hd))),
      htd.eventually (eventually_mem_set.mpr (isClosed_singleton.isOpen_compl.mem_nhds hd1)),
      ha'] with n hn hn' he
    exact ⟨hn, hn', fun j hj ↦ by rw [mul_assoc]; exact he j hj⟩
  obtain ⟨B, hbT, hv, hl⟩ := perturb ht T hy
  refine ⟨B, fun _ h ↦ (hbT h).1, fun h ↦ (hbT h).2.1 rfl, ?_,
    fun _ h ↦ (hbT h).2.2, hv⟩
  intro u x hi hu ht
  obtain ⟨v, hvi, hv, hvt⟩ := hl u x hi hu ht
  exact hn v x hvi hv hvt

private theorem impossible (P : Trap G α) (hm : ∀ γ < α, ¬ Nonempty (Trap G γ))
    (hr : IsRemotelySequentialSpace G) {D : ℕ → Set G} (hd : Concentrated D) : False := by
  obtain ⟨a, ha, ht⟩ := hd.shift P hr (fun _ ↦ 1) tendsto_const_nhds
  have ha' : a ∈ P.carrier := by simpa only [one_mul] using ht.exists.choose_spec
  have hα : 0 < α := lt_of_le_of_lt zero_le (P.low a ha' ha)
  obtain ⟨p, hp⟩ := (Set.to_countable {x : G | x ≠ 1}).exists_eq_range ⟨a, ha⟩
  obtain ⟨U, hu⟩ := shrinking (1 : G)
  obtain ⟨E, he, hn, hs, h1, hb⟩ := hd.arrange P hα p
    (fun i ↦ hp.symm.subset (mem_range_self i)) hu
  choose B hbu hb1 hbn hba hv using fun i ↦
    move_row P hm p (hn i) (hu.open i) (hs i) (h1 i) i (hb i)
  have hcl : (1 : G) ∈ closure (⋃ i, B i) := by
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨V, hV, hvv⟩ := exists_nhds_one_split hw
    obtain ⟨i, hi⟩ := he _ hV
    obtain ⟨v, h2, w, h3, h4⟩ := hv i V hV hi
    exact ⟨_, hvv _ h2 _ h3, mem_iUnion.mpr ⟨i, h4⟩⟩
  have hnc : ¬ IsClosed (⋃ i, B i) := by
    intro hc
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.closure_eq.subset hcl)
    exact hb1 i hi
  obtain ⟨s, z, hi, hsb, hl⟩ := hr _ hnc
  choose k hk using fun n ↦ mem_iUnion.mp (hsb n)
  have hkt := NoSeq.crosses hbn hi hl hk
  have hz := hu.limit hkt (fun n ↦ hbu _ (hk n)) hl
  subst z
  obtain ⟨x, hx, ht'⟩ := hd.shift P hr s hl
  obtain ⟨j, rfl⟩ := hp.subset hx
  obtain ⟨n, h2, h3⟩ := (ht'.and (hkt.eventually (eventually_ge_atTop j))).exists
  exact hba _ _ (hk n) _ h3 h2

/-- In a countable remotely sequential Hausdorff group, scattered capture
at the identity excludes every vD network there. -/
theorem excluded_vD (hr : IsRemotelySequentialSpace G)
    (hc : Captures (1 : G) ScatteredClosure) {D : Set (Set G)}
    (hd : IsVDNetworkAt (1 : G) D) : False := by
  obtain ⟨α, ⟨P⟩, hm⟩ := minimal_trap hc
  obtain ⟨A, hA, -⟩ := hd.2.2 univ isOpen_univ (mem_univ _)
  obtain ⟨d, he⟩ := hd.1.exists_eq_range ⟨A, hA⟩
  have hv : VD (1 : G) d := by
    intro U hu
    obtain ⟨Y, hy, hi⟩ := hd.2.2 (interior U) isOpen_interior (mem_interior_iff_mem_nhds.mpr hu)
    obtain ⟨i, rfl⟩ := he.subset hy
    exact ⟨i, hi.mono (inter_subset_inter Subset.rfl interior_subset)⟩
  obtain ⟨E, hh⟩ := concentrate P hr hv (by
    intro i
    obtain ⟨-, hy, hz⟩ := hd.2.1 _ (he.symm.subset (mem_range_self i))
    exact noSeq_discrete hy hz)
  exact impossible P hm hr hh

end TopologyByExample.OpenProblems.Resolved.IdealGroups
