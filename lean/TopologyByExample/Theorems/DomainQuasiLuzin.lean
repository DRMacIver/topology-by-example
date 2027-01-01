/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainQuasiTwinsScott
public import TopologyByExample.Theorems.DomainQuasiTwinsGame
public import TopologyByExample.Theorems.CrowdedLuzin

/-!
# A thin set of labels from a Luzin set

Each product of proper subsets of the alphabets is closed and nowhere dense
in the label space. A Luzin set therefore has the trace property needed
for first countability in the tagged space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

namespace QuasiTwins

open SetTheory

private theorem outside (T : (i : ℕ) → Finset (Alphabet i))
    (ht : ∀ i, T i ≠ Finset.univ) {x : Label} {U : Set Label} (hu : U ∈ 𝓝 x) :
    ∃ y ∈ U, ¬ ∀ i, y i ∈ T i := by
  rw [nhds_pi, Filter.mem_pi'] at hu
  obtain ⟨I, V, hv, hs⟩ := hu
  obtain ⟨j, hj⟩ := I.exists_notMem
  obtain ⟨a, ha⟩ : ∃ a, a ∉ T j := by
    by_contra! h
    exact ht j (Finset.eq_univ_iff_forall.mpr h)
  refine ⟨update x j a, hs (Set.mem_pi.mpr ?_), fun h ↦ ha (by simpa using h j)⟩
  intro i hi
  rw [update_of_ne (show i ≠ j from fun he ↦ hj (he ▸ hi))]
  exact mem_of_mem_nhds (hv i)

private theorem crowded : ¬HasIsolatedPoint Label := by
  rintro ⟨x, hx⟩
  have ht (i : ℕ) : ({x i} : Finset (Alphabet i)) ≠ Finset.univ := by
    intro h
    have e := congrArg Finset.card h
    simp only [Finset.card_singleton, Finset.card_univ, Fintype.card_fin] at e
    have hp : 0 < (i + 2) ^ (i + 1) := pow_pos (by omega) _
    omega
  obtain ⟨_, rfl, h⟩ := outside _ ht (hx.mem_nhds (mem_singleton x))
  exact h fun i ↦ Finset.mem_singleton_self _

/-- A Luzin set of labels is thin. -/
theorem thin_of_luzin {A : Set Label} (h : IsLuzinSet A) : Thin A := by
  intro T ht
  let F := {x : Label | ∀ i, x i ∈ T i}
  have hc : IsClosed F := by
    rw [show F = ⋂ i, (fun x : Label ↦ x i) ⁻¹' (T i : Set (Alphabet i)) from
      by ext; simp [F]]
    exact isClosed_iInter fun i ↦ (T i).finite_toSet.isClosed.preimage (continuous_apply i)
  have hd : Dense Fᶜ := by
    intro x
    exact mem_closure_iff_nhds.mpr fun U hu ↦ outside T ht hu
  exact h.2 F (isClosed_isNowhereDense_iff_compl.mpr ⟨hc.isOpen_compl, hd⟩).2.isMeagre

/-- Under the Luzin hypothesis, the tagged construction has an uncountable
set of labels meeting each proper coordinate box in only countably many points. -/
theorem exists_thin (h : ExistsLuzinSet) : ∃ A : Set Label, ¬ A.Countable ∧ Thin A := by
  obtain ⟨A, ha⟩ := (exists_luzin_iff crowded).mpr h
  exact ⟨A, ha.1, thin_of_luzin ha⟩

variable {A : Set Label}

private def emptyTags (r : ℝ) (hl : 0 ≤ r) (hu : r < 1) : Space A where
  t := r
  T := fun _ ↦ {0}
  R := ∅
  low := hl
  high := hu
  nonempty _ := Finset.singleton_nonempty _
  bound i := by
    rw [Finset.card_singleton]
    exact Nat.one_le_iff_ne_zero.mpr (pow_ne_zero _ (Nat.succ_ne_zero _))
  fits _ h := (notMem_empty _ h).elim
  mono := ⟨true, fun _ h ↦ (notMem_empty _ h).elim⟩

instance : Nonempty (Space A) := ⟨emptyTags 0 le_rfl zero_lt_one⟩

instance : Nontrivial (Space A) := by
  obtain ⟨r, hr, hu⟩ := exists_between (zero_lt_one : (0 : ℝ) < 1)
  exact ⟨emptyTags 0 le_rfl zero_lt_one, emptyTags r hr.le hu,
    fun h ↦ hr.ne (congrArg Space.t h)⟩

/-- The parameter is unbounded below one, whereas it is bounded away
from one on each compact set. -/
theorem not_compact : ¬CompactSpace (Space A) := by
  intro hc
  let I := Iio (1 : ℝ)
  have : Nonempty I := ⟨⟨0, zero_lt_one⟩⟩
  let U (r : I) := {x : Space A | x.t < r.val}
  have cover : univ ⊆ ⋃ r, U r := by
    intro x _
    obtain ⟨r, hr, hu⟩ := exists_between x.high
    exact mem_iUnion.mpr ⟨⟨r, hu⟩, hr⟩
  have directed : Directed (· ⊆ ·) U := by
    intro r s
    refine ⟨⟨max r.val s.val, max_lt r.property s.property⟩,
      fun x hx ↦ (show x.t < r.val from hx).trans_le (le_max_left r.val s.val),
      fun x hx ↦ (show x.t < s.val from hx).trans_le (le_max_right r.val s.val)⟩
  obtain ⟨r, hr⟩ := isCompact_univ.elim_directed_cover U (fun _ ↦ isOpen_lt _) cover directed
  let x : Space A := emptyTags (max 0 r.val) (le_max_left _ _) (max_lt zero_lt_one r.property)
  exact (le_max_right 0 r.val).not_gt (hr (mem_univ x))

/-- A fixed uncountable set of distinguished labels for the example. -/
noncomputable def sites (h : ExistsLuzinSet) : Set Label := (exists_thin h).choose

theorem sites_uncountable (h : ExistsLuzinSet) : ¬(sites h).Countable :=
  (exists_thin h).choose_spec.1

theorem sites_thin (h : ExistsLuzinSet) : Thin (sites h) :=
  (exists_thin h).choose_spec.2

/-- The space of tagged products built from a thin uncountable set. -/
abbrev Example (h : ExistsLuzinSet) := Space (sites h)

/-- A Luzin set gives a first-countable locally compact coherent Scott dcpo
without a convergent strong Choquet strategy. -/
theorem counterexample (h : ExistsLuzinSet) :
    ∃ (X : Type) (_t : TopologicalSpace X), DSpace X ∧ ScottTopologySpace X ∧
      LocallyCompactSpace X ∧ CoherentSpace X ∧ FirstCountableTopology X ∧
      ¬ConvergentlyStronglyChoquetSpace X :=
  ⟨Example h, inferInstance, dSpace, scott (sites_thin h), locallyCompactSpace,
    coherent, firstCountable (sites_thin h), not_convergentlyStronglyChoquet (sites_uncountable h)⟩

end QuasiTwins

end TopologyByExample
