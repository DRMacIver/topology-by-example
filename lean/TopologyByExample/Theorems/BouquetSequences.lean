/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TinyBundle011

/-!
# Sequences in Knaster–Kuratowski bouquets

Sequential compactness yields a diagonal selection at Fréchet–Urysohn
points. This lets a sequence converge to a base point while the distances
to the individual feet tend to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.KnasterDowkerBouquet

variable {D : Type*} [TopologicalSpace D] [T2Space D] [RegularSpace D]
  [SeqCompactSpace D] [FrechetUrysohnSpace D]

/-- In a regular Hausdorff sequentially compact Fréchet–Urysohn space, one
can approach a common closure point using sets of arbitrarily high index. -/
theorem diagonal (A : ℕ → Set D) (x : D) (h : ∀ n, x ∈ closure (A n)) :
    ∃ (u : ℕ → D) (m : ℕ → ℕ), Tendsto u atTop (𝓝 x) ∧ Tendsto m atTop atTop ∧
      ∀ n, u n ∈ A (m n) := by
  classical
  let C := {y : D | ∃ (u : ℕ → D) (m : ℕ → ℕ), Tendsto u atTop (𝓝 y) ∧
    Tendsto m atTop atTop ∧ ∀ n, u n ∈ A (m n)}
  change x ∈ C
  by_contra hx
  have hxc : x ∈ closure C := by
    apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨K, hk, hc, hku⟩ := exists_mem_nhds_isClosed_subset hu
    choose f hf ha using fun n ↦ mem_closure_iff_nhds.mp (h n) K hk
    obtain ⟨y, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq f
    exact ⟨y, hku (hc.mem_of_tendsto ht (Eventually.of_forall fun i ↦ hf (φ i))),
      f ∘ φ, φ, ht, hφ.tendsto_atTop, fun i ↦ ha (φ i)⟩
  obtain ⟨y, hy, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure C hxc
  choose u m hu hm ha using fun j ↦ (show y j ∈ C from hy j)
  choose V W hv hw hV hW hd using fun j ↦
    t2_separation (show x ≠ y j from fun he ↦ hx (he.symm ▸ hy j))
  let S := ⋃ j, {z : D | z ∈ W j ∧ ∃ k ≥ j, z ∈ A k}
  have hxs : x ∈ closure S := by
    refine isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun j ↦ ?_)
    apply mem_closure_of_tendsto (hu j)
    filter_upwards [(hu j) (IsOpen.mem_nhds (hw j) (hW j)),
      (hm j).eventually (eventually_ge_atTop j)] with n hn hmn
    exact mem_iUnion.mpr ⟨j, hn, m j n, hmn, ha j n⟩
  obtain ⟨v, hvS, hvx⟩ := FrechetUrysohnSpace.closure_subset_seqClosure S hxs
  choose i hi using fun n ↦ mem_iUnion.mp (hvS n)
  choose k hk hka using fun n ↦ (hi n).2
  refine hx ⟨v, k, hvx, tendsto_atTop.mpr fun b ↦ ?_, hka⟩
  have hev : ∀ᶠ n in atTop, ∀ j ∈ Iio b, v n ∈ V j :=
    (eventually_all_finite (finite_Iio b)).mpr fun j _ ↦ hvx (IsOpen.mem_nhds (hv j) (hV j))
  filter_upwards [hev] with n hn
  exact le_trans (le_of_not_gt fun hlt ↦
    Set.disjoint_left.mp (hd (i n)) (hn _ hlt) (hi n).1) (hk n)

omit [T2Space D] [RegularSpace D] [SeqCompactSpace D] [FrechetUrysohnSpace D] in
private lemma lift_limits {S T : Set (KnasterDowkerBouquet D)} (hst : seqClosure S ⊆ T)
    (hb : ∀ (A : ℕ → Set D) (d : D), (∀ n, d ∈ closure (A n)) →
      (∀ (e : D) (u : ℕ → D) (m : ℕ → ℕ), Tendsto u atTop (𝓝 e) → Tendsto m atTop atTop →
        (∀ n, u n ∈ A (m n)) → base e ∈ T) → base d ∈ T) :
    closure S ⊆ T := by
  classical
  intro x hx
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr (n) : 0 < r n := by unfold r; positivity
  have ht : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  cases x with
  | apex =>
    choose y hy hy' using fun n ↦
      mem_closure_iff.mp hx _ (isOpen_apexBall (hr n)) trivial
    refine hst ⟨y, hy', tendsto_nhds.mpr ?_⟩
    intro U ho hu
    obtain ⟨a, ha, hb⟩ := (isOpen_iff.mp ho).1 hu
    filter_upwards [ht.eventually_lt_const ha] with n hn
    have hm := hy n
    change y n ∈ U
    generalize y n = w at hm ⊢
    cases w with
    | apex => exact hu
    | base d => exact False.elim hm
    | petal d z => exact hb d z (lt_trans hm hn)
  | base d =>
    let A (n : ℕ) := {e : D | ∃ y ∈ S, y ∈ baseNbhd {e} (r n)}
    have ha (n) : d ∈ closure (A n) := by
      apply mem_closure_iff.mpr
      intro U ho hu
      obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ (isOpen_baseNbhd ho (hr n)) hu
      cases y with
      | apex => exact False.elim hy
      | base e => exact ⟨e, hy, base e, hy', rfl⟩
      | petal e z => exact ⟨e, hy.1, petal e z, hy', rfl, hy.2⟩
    apply hb A d ha
    intro e u m hu hm hA
    apply hst
    choose y hy hy' using hA
    refine ⟨y, hy, tendsto_nhds.mpr ?_⟩
    intro U ho hU
    obtain ⟨V, hv, hdv, a, ha, hb, hp⟩ := (isOpen_iff.mp ho).2.1 e hU
    filter_upwards [hu (hv.mem_nhds hdv), (ht.comp hm).eventually_lt_const ha] with n hn hmn
    have hc := hy' n
    change y n ∈ U
    generalize y n = w at hc ⊢
    cases w with
    | apex => exact False.elim hc
    | base b => exact hb b ((show b = u n from hc) ▸ (show u n ∈ V from hn))
    | petal b z =>
      exact hp b ((show b = u n from hc.1) ▸ (show u n ∈ V from hn))
        z (lt_trans hc.2 hmn)
  | petal d z =>
    have hz : z ∈ closure (petal d ⁻¹' S) := by
      apply mem_closure_iff.mpr
      intro V hv hm
      obtain ⟨_, ⟨w, hw, rfl⟩, hs⟩ := mem_closure_iff.mp hx _
        ((isOpenEmbedding_petal d).isOpenMap _ hv) (mem_image_of_mem _ hm)
      exact ⟨w, hw, hs⟩
    obtain ⟨f, hf, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hz
    exact hst ⟨petal d ∘ f, hf, (continuous_petal d).continuousAt.tendsto.comp ht⟩

/-- Sequential compactness and the Fréchet–Urysohn property of a regular Hausdorff
index space give the Fréchet–Urysohn property of its bouquet. -/
theorem frechet : FrechetUrysohnSpace (KnasterDowkerBouquet D) := by
  constructor
  intro S
  refine lift_limits Subset.rfl ?_
  intro A d ha h
  obtain ⟨u, m, hu, hm, hA⟩ := diagonal A d ha
  exact h d u m hu hm hA

omit [FrechetUrysohnSpace D] [T2Space D] in
/-- Sequential compactness and sequentiality of a regular index space give
sequentiality of the bouquet. -/
theorem sequential [SequentialSpace D] : SequentialSpace (KnasterDowkerBouquet D) := by
  constructor
  intro S hs
  have hc : IsClosed (base ⁻¹' S) := by
    apply IsSeqClosed.isClosed
    intro f x hf ht
    exact hs (x := base ∘ f) hf (continuous_base.continuousAt.tendsto.comp ht)
  apply isClosed_of_closure_subset
  refine lift_limits (S := S) (by rintro x ⟨f, hf, ht⟩; exact hs hf ht) ?_
  intro A d ha h
  suffices d ∈ closure (base ⁻¹' S) from hc.closure_subset this
  apply mem_closure_iff_nhds.mpr
  intro U hu
  obtain ⟨K, hk, hk', hku⟩ := exists_mem_nhds_isClosed_subset hu
  choose f hf hfa using fun n ↦ mem_closure_iff_nhds.mp (ha n) K hk
  obtain ⟨y, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq f
  exact ⟨y, hku (hk'.mem_of_tendsto ht (Eventually.of_forall fun i ↦ hf (φ i))),
    h y (f ∘ φ) φ ht hφ.tendsto_atTop (fun n ↦ hfa (φ n))⟩

end TopologyByExample.KnasterDowkerBouquet
