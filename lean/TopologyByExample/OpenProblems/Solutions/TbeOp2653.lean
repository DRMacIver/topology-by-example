/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Solutions.TbeOp2653.Points

/-!
# An open copy of ℕ* obstructs power homogeneity

We answer Problem 9.9 of A. V. Arhangel'skii and J. van Mill, *Topological homogeneity*.
The argument uses Kunen's weak P-point theorem and the absence of nontrivial convergent
sequences in ℕ*. A continuous map on a product takes its value at a given point on
an entire fibre specified by finitely many coordinates if every sequence converging
to that value is eventually constant. Applied to a coordinate of a homeomorphism
of the power, this distinguishes two constant tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2653

variable {ι X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If sequences converging to the value at `y` are eventually constant, finitely many
coordinates of `y` force that value. -/
theorem finite_coordinates [T1Space Y] {f : (ι → X) → Y} (hf : Continuous f) (y : ι → X)
    (hs : ∀ u : ℕ → Y, Tendsto u atTop (𝓝 (f y)) → ∀ᶠ n in atTop, u n = f y) :
    ∃ F : Finset ι, ∀ z : ι → X, (∀ i ∈ F, z i = y i) → f z = f y := by
  classical
  by_contra! h
  -- Restrict a witness to a finite cylinder, resetting all other coordinates to y.
  have step (F : Finset ι) : ∃ (G : Finset ι) (z : ι → X), F ⊆ G ∧ f z ≠ f y ∧
      ∀ i, z i ≠ y i → i ∈ G ∧ i ∉ F := by
    obtain ⟨w, hw, hne⟩ := h F
    have ho : IsOpen {z | f z ≠ f y} := isOpen_ne.preimage hf
    obtain ⟨I, V, hV, hsub⟩ := isOpen_pi_iff.mp ho w hne
    refine ⟨F ∪ I, fun i ↦ if i ∈ I then w i else y i, Finset.subset_union_left, hsub ?_, ?_⟩
    · intro i hi
      simpa only [ite_eq_left (show i ∈ I from hi)] using (hV i hi).2
    · intro i hi
      dsimp only at hi
      split_ifs at hi with hiI
      · exact ⟨Finset.mem_union_right _ hiI, fun hiF ↦ hi (hw i hiF)⟩
      · exact (hi rfl).elim
  choose G z hG hne hz using step
  let F : ℕ → Finset ι := Nat.rec ∅ (fun _ A ↦ G A)
  have hF : Monotone F := monotone_nat_of_le_succ fun n ↦ hG (F n)
  -- Each coordinate can differ from y at most once.
  have ht : Tendsto (z ∘ F) atTop (𝓝 y) := by
    apply tendsto_pi_nhds.mpr
    intro i
    refine (tendsto_const_nhds (x := y i)).congr' ?_
    rcases Classical.em (∃ n : ℕ, i ∈ F n) with hi | hi
    · obtain ⟨n, hn⟩ := hi
      filter_upwards [eventually_ge_atTop n] with m hm
      exact Eq.symm (by_contra fun h ↦ (hz (F m) i h).2 (hF hm hn))
    · exact Eventually.of_forall fun n ↦
        Eq.symm (by_contra fun h ↦ hi ⟨n + 1, (hz (F n) i h).1⟩)
  obtain ⟨n, hn⟩ := (hs _ (hf.continuousAt.tendsto.comp ht)).exists
  exact hne (F n) hn

/-- Sequences converging to a point in an open sequentially discrete subspace
are eventually equal to that point. -/
theorem eventually_eq_of_openEmbedding [SequentiallyDiscreteSpace Y]
    {e : Y → X} (he : IsOpenEmbedding e) (q : Y)
    (u : ℕ → X) (hu : Tendsto u atTop (𝓝 (e q))) : ∀ᶠ n in atTop, u n = e q := by
  let : Nonempty Y := ⟨q⟩
  have hmem : ∀ᶠ n in atTop, u n ∈ range e :=
    hu.eventually (he.isOpen_range.eventually_mem (mem_range_self q))
  have hi : Tendsto (invFun e ∘ u) atTop (𝓝 q) := by
    refine he.tendsto_nhds_iff.mpr (hu.congr' ?_)
    exact hmem.mono fun n hn ↦ (invFun_eq hn).symm
  filter_upwards [hmem, SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hi] with n hn h
  exact (invFun_eq hn).symm.trans (congrArg e h)

/-- On a countable set approaching `q`, a continuous map sending `q` to a weak P-point
must eventually take its value there. -/
theorem eventually_eq_of_weak {q : Y} {g : Y → X} (hg : Continuous g)
    (hp : IsWeakPPoint (g q)) {D : Set Y} (hD : D.Countable) :
    ∀ᶠ d in 𝓝 q, d ∈ D → g d = g q := by
  let A := (g '' D) \ {g q}
  have hA : g q ∉ closure A :=
    hp A ((hD.image g).mono sdiff_subset) fun h ↦ h.2 rfl
  have h : ∀ᶠ d in 𝓝 q, g d ∉ closure A :=
    hg.continuousAt.tendsto.eventually (isClosed_closure.compl_mem_nhds hA)
  exact h.mono fun d hd hdD ↦ by_contra fun hne ↦
    hd (subset_closure ⟨mem_image_of_mem g hdD, hne⟩)

/-- A sequentially discrete open subspace with both kinds of points rules out
homogeneity of every nonempty power. -/
theorem not_homogeneous_power [T1Space X] [SequentiallyDiscreteSpace Y]
    {e : Y → X} (he : IsOpenEmbedding e) {p q : Y} (hp : IsWeakPPoint p)
    (hq : ¬ IsWeakPPoint q) (j : ι) : ¬ IsHomogeneousSpace (ι → X) := by
  intro hom
  let δ : Y → ι → X := fun a _ ↦ e a
  have hδ : Continuous δ := continuous_pi fun _ ↦ he.continuous
  obtain ⟨h, hh⟩ := hom (δ p) (δ q)
  let f : (ι → X) → X := fun z ↦ h z j
  have hf : Continuous f := (continuous_apply j).comp h.continuous
  have heq : f (δ p) = e q := congrFun hh j
  obtain ⟨F, hF⟩ := finite_coordinates hf (δ p)
    (by rw [heq]; exact eventually_eq_of_openEmbedding he q)
  apply hq
  intro D hD hqD hcl
  let g := h.symm ∘ δ
  have hg : Continuous g := h.symm.continuous.comp hδ
  have hgq : g q = δ p := h.symm_apply_eq.mpr hh.symm
  have hfin : ∀ᶠ d in 𝓝 q, ∀ i ∈ F, d ∈ D → g d i = δ p i := by
    apply (eventually_all_finset F).mpr
    intro i _
    have hpi : IsWeakPPoint (g q i) := by rw [hgq]; exact weak_of_openEmbedding he hp
    simpa only [comp_apply, hgq] using
      eventually_eq_of_weak ((continuous_apply i).comp hg) hpi hD
  obtain ⟨d, hd, hfd⟩ := ((mem_closure_iff_frequently.mp hcl).and_eventually hfin).exists
  have hdq : e d = e q := calc
    e d = f (g d) := (congrFun (h.apply_symm_apply (δ d)) j).symm
    _ = f (δ p) := hF _ fun i hi ↦ hfd i hi hd
    _ = e q := heq
  exact hqD (he.injective hdq ▸ hd)

/-- TBE-OP-2653. Every Hausdorff space containing ℕ* as an open subspace
fails to be power homogeneous in ZFC. -/
theorem proved : RecentProgress3Part1.BetaNatRemainderOpenSubspaceNotPowerHomogeneousZfc := by
  rintro X _ hX ⟨U, hU, ⟨u⟩⟩ ⟨ι, ⟨j⟩, hom⟩
  obtain ⟨p, hp⟩ := exists_weak
  obtain ⟨q, hq⟩ := exists_not_weak
  have he := hU.isOpenEmbedding_subtypeVal.comp (u.trans remainderHomeomorph).symm.isOpenEmbedding
  exact not_homogeneous_power he hp hq j hom

end TopologyByExample.OpenProblems.Solutions.TbeOp2653
