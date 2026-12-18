/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.TinyBundle010
public import TopologyByExample.Theorems.TinyBundle057

/-!
# Countable covers and continuous functions without point separation

The closed sets in a shrinking, or in the decreasing closed-set criterion for countable
paracompactness, supply the input to Urysohn's lemma. No separation of individual points
from closed sets is needed. The star-finite construction reuses the cells from
`TopologyByExample.SatV1`.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A closed set inside an open set can be detected by a continuous function
supported in the closure of that open set. This suffices for the countable cover argument. -/
private theorem countablyCompact_of_weakBumps
    [CountablyParacompactSpace X] [PseudocompactSpace X]
    (bump : ∀ F G : Set X, IsClosed F → IsOpen G → F ⊆ G →
      ∃ g : C(X, ℝ), EqOn g 0 (closure G)ᶜ ∧ EqOn g 1 F ∧ ∀ x, 0 ≤ g x) :
    CountablyCompactSpace X := by
  classical
  refine ⟨isCountablyCompact_iff_countable_open_cover.mpr fun U ho hc => ?_⟩
  let F : ℕ → Set X := fun n => (⋃ i ∈ Finset.range n, U i)ᶜ
  have hFc : ∀ n, IsClosed (F n) := fun _ =>
    (isOpen_iUnion fun i => isOpen_iUnion fun _ => ho i).isClosed_compl
  have hFa : Antitone F := by
    intro m n hmn
    apply compl_subset_compl.mpr
    intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨i, Finset.range_mono hmn hi, hxi⟩
  have hF : ⋂ n, F n = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ x))
    exact (mem_iInter.mp hx (i + 1))
      (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_self i), hi⟩)
  obtain ⟨G, hGo, hFG, hGa, hG⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hFc hFa hF
  choose g hg0 hg1 hg using fun n => bump (F n) (G n) (hFc n) (hGo n) (hFG n)
  let f : ℕ → X → ℝ := fun n x => (n : ℝ) * g n x
  have hf : ∀ n, Continuous (f n) := fun n => continuous_const.mul (g n).continuous
  have hlf : LocallyFinite (fun n => Function.support (f n)) := by
    intro x
    obtain ⟨m, hm⟩ : ∃ m, x ∉ closure (G m) := by
      by_contra! h
      exact (show x ∉ ⋂ n, closure (G n) by rw [hG]; simp) (mem_iInter.mpr h)
    refine ⟨(closure (G m))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hm,
      (Set.finite_Iio m).subset ?_⟩
    rintro n ⟨y, hy, hym⟩
    by_contra h
    have hy' : y ∈ (closure (G n))ᶜ := fun hny =>
      hym (closure_mono (hGa (le_of_not_gt (show ¬n < m from h))) hny)
    exact hy (show f n y = 0 by simp [f, show g n y = 0 from hg0 n hy'])
  let H : C(X, ℝ) := ⟨fun x => ∑ᶠ n, f n x, continuous_finsum hf hlf⟩
  obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_range H
  obtain ⟨n, hn⟩ := exists_nat_gt M
  refine ⟨Finset.range n, fun x _ => ?_⟩
  by_contra hx
  have hle : f n x ≤ H x :=
    single_le_finsum n (hlf.point_finite x) (fun i => mul_nonneg (Nat.cast_nonneg i) (hg i x))
  have he : f n x = n := by simp [f, show g n x = 1 from hg1 n (show x ∈ F n from hx)]
  rw [he] at hle
  exact hn.not_ge (hle.trans (hM (mem_range_self x)))

/-- In a normal countably paracompact space, an open cover with no finite subcover
indexed by the naturals would produce an unbounded continuous real function. -/
public theorem countablyCompact_of_normal_countablyParacompact_pseudocompact
    [NormalSpace X] [CountablyParacompactSpace X] [PseudocompactSpace X] :
    CountablyCompactSpace X := by
  apply countablyCompact_of_weakBumps
  intro F G hF hG hFG
  obtain ⟨g, hg0, hg1, hg⟩ := exists_continuous_zero_one_of_isClosed
    hG.isClosed_compl hF (disjoint_compl_left_iff.mpr hFG)
  exact ⟨g, hg0.mono (compl_subset_compl.mpr subset_closure), hg1, fun x => (hg x).1⟩

/-- In an extremally disconnected space the required functions can be taken to be
indicators of clopen sets. -/
public theorem countablyCompact_of_extremallyDisconnected_countablyParacompact_pseudocompact
    [ExtremallyDisconnected X] [CountablyParacompactSpace X] [PseudocompactSpace X] :
    CountablyCompactSpace X := by
  apply countablyCompact_of_weakBumps
  intro F G _ hG hFG
  have h : IsClopen (closure G) := ⟨isClosed_closure, ExtremallyDisconnected.open_closure G hG⟩
  refine ⟨⟨(closure G).indicator (fun _ => 1), h.continuous_indicator continuous_const⟩,
    ?_, ?_, ?_⟩
  · intro x hx
    exact Set.indicator_of_notMem hx (fun _ => (1 : ℝ))
  · intro x hx
    exact Set.indicator_of_mem (subset_closure (hFG hx)) (fun _ => (1 : ℝ))
  · intro x
    change 0 ≤ (closure G).indicator (fun _ => (1 : ℝ)) x
    by_cases hx : x ∈ closure G <;> simp [hx]

open SatV1 in
/-- Shrinking supplies enough closed neighbourhoods subordinate to any given cover to
make the usual star-finite construction work even without regularity. -/
public theorem stronglyParacompact_of_shrinking_lindelof
    [hs : ShrinkingSpace X] [LindelofSpace X] : StronglyParacompactSpace X := by
  classical
  have : NormalSpace X := normal_of_shrinking
  constructor
  intro U ho hc
  obtain ⟨W, hw, hcov⟩ := hs.shrink U ho hc
  rcases isEmpty_or_nonempty X with hX | hX
  · refine ⟨fun _ => ∅, fun n => ⟨by simp, ?_, by simp⟩, by simp⟩
    simp only [sUnion_empty, eq_empty_of_isEmpty (univ : Set X)]
  obtain ⟨s, hsc, hsu⟩ := isLindelof_univ.elim_countable_subcover (fun u : U => W u)
    (fun u => (hw u u.property).1) (by
      intro x _
      obtain ⟨u, hu, hxu⟩ := hcov x
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, hxu⟩)
  obtain ⟨u, he⟩ := hsc.exists_eq_range (by
    obtain ⟨x⟩ := hX
    obtain ⟨v, hv, _⟩ := mem_iUnion₂.mp (hsu (mem_univ x))
    exact ⟨v, hv⟩)
  have hW : ⋃ n, W (u n) = univ := by
    rw [he] at hsu
    exact univ_subset_iff.mp (by simpa only [biUnion_range] using hsu)
  choose g hg0 hg1 hg using fun n => exists_continuous_zero_one_of_isClosed
    (ho (u n) (u n).property).isClosed_compl isClosed_closure
    (disjoint_compl_left_iff.mpr (hw (u n) (u n).property).2)
  let f : ℕ → X → ℝ := fun n => g n
  have h0 : ∀ n x, 0 ≤ f n x := fun n x => (hg n x).1
  have h1 : ∀ n x, f n x ≤ 1 := fun n x => (hg n x).2
  have hf : ∀ n, Continuous (f n) := fun n => (g n).continuous
  have hunion := iUnion_starCell h0 h1 (fun n => W (u n))
    (fun n _ hx => hg1 n (subset_closure hx)) hW
  let cell : ℕ × ℕ → Set X := fun p => starCell f p.1 p.2
  refine ⟨fun _ => range cell, fun _ => ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_starCell hf p.1 p.2
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨j, n, hx⟩ := mem_iUnion₂.mp (show x ∈ ⋃ j, ⋃ n, starCell f j n by simp [hunion])
    exact ⟨_, ⟨(j, n), rfl⟩, hx⟩
  · rintro _ ⟨⟨j, n⟩, rfl⟩
    refine ⟨u n, (u n).property, fun x hx => ?_⟩
    by_contra hxu
    exact (show 0 < f n x from starCell_subset h0 j n hx).ne'
      (show f n x = 0 from hg0 n hxu)
  · rintro _ ⟨⟨j, n⟩, rfl⟩
    refine (((Set.finite_Iic (j + 1)).prod (Set.finite_Iic (j + 1))).image cell).subset ?_
    rintro _ ⟨⟨⟨k, m⟩, rfl⟩, x, hxk, hxj⟩
    have hk : k ≤ j + 1 := by
      by_contra hk
      exact (disjoint_starCell h0 h1 (show j + 2 ≤ k by omega) n m).le_bot ⟨hxj, hxk⟩
    exact ⟨(k, m), ⟨hk, (starCell_index_le h1 hxk).trans hk⟩, rfl⟩

/-- On an extremally disconnected space, the list of closures of members of a locally
finite open family that contain a point is locally constant. -/
public theorem eventually_eq_closure_members [ExtremallyDisconnected X] {ι : Type*}
    {V : ι → Set X} (ho : ∀ i, IsOpen (V i)) (hf : LocallyFinite V) (x : X) :
    ∀ᶠ y in 𝓝 x, {i | y ∈ closure (V i)} = {i | x ∈ closure (V i)} := by
  have h : ∀ᶠ y in 𝓝 x, ∀ i ∈ {i | x ∈ closure (V i)}, y ∈ closure (V i) :=
    (hf.closure.point_finite x).eventually_all.mpr fun i hi =>
      (ExtremallyDisconnected.open_closure _ (ho i)).mem_nhds hi
  filter_upwards [hf.closure.eventually_subset (fun _ => isClosed_closure) x, h] with y hy hxy
  exact Subset.antisymm hy (fun i hi => hxy i hi)

/-- Split a locally finite open refinement according to its closure membership classes.
Each class is open and meets only finitely many members of the refinement. -/
public theorem stronglyParacompact_of_extremallyDisconnected_paracompact
    [ExtremallyDisconnected X] [ParacompactSpace X] : StronglyParacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hvo, hvc, hf, hr⟩ := precise_refinement (fun u : U => (u : Set X))
    (fun u => ho u u.property) (by simpa [sUnion_eq_iUnion] using hc)
  let J : X → Set U := fun x => {i | x ∈ closure (V i)}
  let A (s : Set U) (i : U) := {x | J x = s} ∩ V i
  have hopen (s : Set U) : IsOpen {x | J x = s} := by
    refine isOpen_iff_mem_nhds.mpr fun x (hx : J x = s) => ?_
    exact (eventually_eq_closure_members hvo hf x).mono fun y hy => hy.trans hx
  refine ⟨fun _ => range (fun p : Set U × U => A p.1 p.2), fun _ => ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨⟨s, i⟩, rfl⟩
    exact (hopen s).inter (hvo i)
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hvc x
    exact ⟨_, ⟨(J x, i), rfl⟩, rfl, hi⟩
  · rintro _ ⟨⟨_, i⟩, rfl⟩
    exact ⟨i, i.property, fun _ hx => hr i hx.2⟩
  · rintro _ ⟨⟨s, i⟩, rfl⟩
    by_cases h : ∃ x, J x = s
    · obtain ⟨x, rfl⟩ := h
      refine ((hf.closure.point_finite x).image (A (J x))).subset ?_
      rintro _ ⟨⟨⟨t, j⟩, rfl⟩, y, ⟨hyt, hyj⟩, hyx, _⟩
      have he : J y = J x := hyx
      have hj : j ∈ J x := he ▸ (show j ∈ J y from subset_closure hyj)
      exact ⟨j, hj, congrArg (fun s => A s j) (he.symm.trans hyt)⟩
    · refine Set.finite_empty.subset ?_
      rintro _ ⟨_, x, _, hxs, _⟩
      exact (h ⟨x, hxs⟩).elim

end TopologyByExample
