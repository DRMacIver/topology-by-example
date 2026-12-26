/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.BlockCosets
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# The dimensions of a tree of blocks

The covering dimension of the tree of blocks `Y` is at most the covering dimension of `P`: each
point has a clopen neighbourhood which is a small neighbourhood of a copy of `P`.

On the other hand, the small inductive dimension of `Y` is greater than one if the map
`lay : S × P → P` has the following property: for each `q ∈ P` there are `t ∈ S` and a
nondegenerate connected set `A ⊆ P` such that `lay` maps points near `(t, p)`, `p ∈ A`, to a dense
set of points near `q`. The reason is as follows. Let `V` be an open set and let `W` be the
complement of its closure. For all but countably many `s ∈ S` a point `y` of a block over the slice
over `s` is in `V` if its root is in `V`, and similarly for `W`. If the boundary of `V` has no
nondegenerate connected subset, then the parts of `V` and `W` in the slice have a common boundary
point `(s, q)`, and we find a copy of `A` in a block over the slice which is in the boundary of `V`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BlockTree

/-- A compact space has covering dimension at most `n` if each finite open cover has refinements of
order `n` on some clopen neighbourhood of each point. -/
private theorem coveringDimLe_of_clopen {X : Type} [TopologicalSpace X] [CompactSpace X] {n : ℕ}
    (h : ∀ (k : ℕ) (U : Fin k → Set X), (∀ i, IsOpen (U i)) → ⋃ i, U i = univ → ∀ x, ∃ C ∈ 𝓝 x,
      IsClopen C ∧ ∃ (κ : Type) (_ : Finite κ) (V : κ → Set X),
        (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j) = C ∧
          ∀ x : X, {j : κ | x ∈ V j}.ncard ≤ n + 1) :
    OpenProblems.CoveringDimLe n X := by
  refine Solutions.TbeOp1242.coveringDimLe_of_finite_refinement fun k U hU hc ↦ ?_
  have h1 : ∃ C, univ ⊆ C ∧ IsClopen C ∧ ∃ (κ : Type) (_ : Finite κ) (V : κ → Set X),
      (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j) = C ∧
        ∀ x : X, {j : κ | x ∈ V j}.ncard ≤ n + 1 := by
    refine isCompact_univ.induction_on ?_ ?_ ?_ ?_
    · exact ⟨∅, Subset.rfl, isClopen_empty, Empty, inferInstance, fun j ↦ j.elim,
        fun j ↦ j.elim, iUnion_of_empty _, fun x ↦ by
          rw [show {j : Empty | x ∈ (fun j ↦ j.elim : Empty → Set X) j} = ∅ from
            Set.eq_empty_of_isEmpty _, ncard_empty]
          exact Nat.zero_le _⟩
    · exact fun s t hst ⟨C, h1, h2⟩ ↦ ⟨C, hst.trans h1, h2⟩
    · rintro s t ⟨C, h1, h2, κ, _, V, h3, h4, h5⟩ ⟨C', h1', h2', κ', _, V', h3', h4', h5'⟩
      refine ⟨C ∪ C', union_subset_union h1 h1', h2.union h2', κ ⊕ κ', inferInstance,
        Sum.elim V fun j ↦ V' j \ C, ?_, ?_, fun x ↦ ?_⟩
      · rintro (j | j)
        · exact h3 j
        · exact ⟨(h3' j).1.sdiff h2.isClosed, (h3' j).2.imp fun i hi ↦ sdiff_subset.trans hi⟩
      · rw [iUnion_sum]
        simp only [Sum.elim_inl, Sum.elim_inr]
        rw [h4, ← iUnion_sdiff, h4', union_sdiff_self]
      · by_cases hx : x ∈ C
        · have : {j | x ∈ (Sum.elim V fun j ↦ V' j \ C) j} = Sum.inl '' {j | x ∈ V j} := by
            ext (j | j) <;> simp [hx]
          rw [this, ncard_image_of_injective _ Sum.inl_injective]
          exact h5 x
        · have h6 (j : κ) : x ∉ V j := fun h6 ↦ hx (h4 ▸ mem_iUnion.2 ⟨j, h6⟩)
          have : {j | x ∈ (Sum.elim V fun j ↦ V' j \ C) j} = Sum.inr '' {j | x ∈ V' j} := by
            ext (j | j) <;> simp [hx, h6]
          rw [this, ncard_image_of_injective _ Sum.inr_injective]
          exact h5' x
    · intro x _
      obtain ⟨C, h1, h2⟩ := h k U hU hc x
      exact ⟨C, mem_nhdsWithin_of_mem_nhds h1, C, Subset.rfl, h2⟩
  obtain ⟨C, h1, -, κ, h2, V, h3, h4, h5⟩ := h1
  exact ⟨κ, h2, V, h3, h4.trans (univ_subset_iff.1 h1), h5⟩

/-- A connected subset of a space of small inductive dimension zero is a point. -/
private theorem subsingleton_of_smallInductiveDimLe {X : Type} [TopologicalSpace X] [T1Space X]
    {F : Set X} (hF : SmallInductiveDimLe 0 F) {A : Set X} (hA : IsPreconnected A) (hAF : A ⊆ F) :
    A.Subsingleton := by
  intro x hx y hy
  by_contra hne
  obtain ⟨V, hV, hxV, hVU, hfr⟩ := hF ⟨x, hAF hx⟩ {⟨y, hAF hy⟩}ᶜ isOpen_compl_singleton
    fun h ↦ hne (congrArg Subtype.val h)
  have hclopen : IsClopen V := isClopen_iff_frontier_eq_empty.2 hfr
  have hA' : IsPreconnected (Subtype.val ⁻¹' A : Set F) :=
    (IsInducing.subtypeVal.isPreconnected_image).1 (by
      rwa [Subtype.image_preimage_coe, inter_eq_right.2 hAF])
  exact hVU (hA'.subset_isClopen hclopen ⟨⟨x, hAF hx⟩, hx, hxV⟩ (show ⟨y, hAF hy⟩ ∈ _ from hy)) rfl

namespace Dat

variable {P G : Type} [MetricSpace P] [Group G] {D : Dat P G}

/-- The covering dimension of the tree of blocks is at most the covering dimension of `P`. -/
theorem coveringDimLe [CompactSpace P] [Countable G] {n : ℕ} (hP : OpenProblems.CoveringDimLe n P) :
    OpenProblems.CoveringDimLe n D.Tree := by
  refine coveringDimLe_of_clopen fun k U hU hc y ↦ ?_
  obtain ⟨H, ⟨p₀, hp₀⟩, -⟩ := exists_homeo_near y one_pos
  have h1 (p : P) : ∃ i, H (D.base (zero, p)) ∈ U i := mem_iUnion.1 (hc ▸ mem_univ _)
  choose i hi using h1
  obtain ⟨ζ, h2, h3, h4, h5, h6, δ, hδ, h7⟩ := exists_core_nhds (D := D)
    (O := fun p ↦ H ⁻¹' U (i p)) fun p ↦
      H.continuous.continuousAt.preimage_mem_nhds ((hU _).mem_nhds (hi p))
  choose π hπ using h7
  obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover (fun p : P ↦ Metric.ball p δ)
    fun p _ ↦ Metric.ball_mem_nhds p hδ
  obtain ⟨m, V, hV, hVc, hord⟩ := Solutions.TbeOp1242.coveringDimLe_exists_refinement hP
    (fun p : t ↦ Metric.ball (p : P) δ) (fun p ↦ Metric.isOpen_ball)
    (univ_subset_iff.1 (ht.trans (iUnion₂_subset fun p hp ↦
      subset_iUnion (fun p : t ↦ Metric.ball (p : P) δ) ⟨p, hp⟩)))
  have he : IsOpenEmbedding (H ∘ ζ) :=
    H.isOpenEmbedding.comp ⟨(h2.isClosedEmbedding h3).isEmbedding, h4⟩
  refine ⟨range (H ∘ ζ), he.isOpen_range.mem_nhds ⟨D.base (zero, p₀), ?_⟩,
    ⟨(isCompact_range (H.continuous.comp h2)).isClosed, he.isOpen_range⟩, Fin m, inferInstance,
    fun j ↦ (H ∘ ζ) '' (ang ⁻¹' V j), fun j ↦ ⟨?_, ?_⟩, ?_, fun x ↦ ?_⟩
  · rw [Function.comp_apply, h6, hp₀]
  · exact he.isOpenMap _ ((hV j).1.preimage continuous_ang)
  · obtain ⟨p, hp⟩ := (hV j).2
    refine ⟨i (π p), ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact hπ p z (hp hz)
  · rw [← image_iUnion, ← preimage_iUnion, hVc, preimage_univ, image_univ]
  · by_cases hx : x ∈ range (H ∘ ζ)
    · obtain ⟨z, rfl⟩ := hx
      have : {j | (H ∘ ζ) z ∈ (H ∘ ζ) '' (ang ⁻¹' V j)} = {j | ang z ∈ V j} := by
        ext j
        exact he.injective.mem_set_image
      rw [this]
      exact hord _
    · have : {j | x ∈ (H ∘ ζ) '' (ang ⁻¹' V j)} = ∅ :=
        eq_empty_of_forall_notMem fun j hj ↦ hx (image_subset_range _ _ hj)
      rw [this, ncard_empty]
      exact Nat.zero_le _

/-- For all but countably many `s`, an open set contains a point of a block over the slice over `s`
if it contains the root of the point. -/
private theorem exists_countable [SecondCountableTopology P] {U : Set D.Tree} (hU : IsOpen U) :
    ∃ C : Set Seq, C.Countable ∧ ∀ s ∉ C, ∀ (a : G × ℕ) (z : D.Tree),
      D.base (root (blk (s, a) z)) ∈ U → blk (s, a) z ∈ U := by
  have h1 (x : Seq × P) : ∃ N ∈ 𝓝 x, ∃ J : Set (Adr G), J.Finite ∧ (D.base x ∈ U →
      ∀ y : D.Tree, root y ∈ N → (∀ a ∈ J, y ∉ range (blk a)) → y ∈ U) := by
    by_cases hx : D.base x ∈ U
    · obtain ⟨N, hN, J, hJ, h⟩ := exists_nhds_base (hU.mem_nhds hx)
      exact ⟨N, hN, J, hJ, fun _ ↦ h⟩
    · exact ⟨univ, univ_mem, ∅, finite_empty, fun h ↦ absurd h hx⟩
  choose N hN J hJ h using h1
  obtain ⟨t, ht, htc, hts⟩ := TopologicalSpace.countable_cover_nhdsWithin (s := D.base ⁻¹' U)
    (f := N) fun x _ ↦ mem_nhdsWithin_of_mem_nhds (hN x)
  refine ⟨⋃ x ∈ t, Prod.fst '' J x, htc.biUnion fun x _ ↦ ((hJ x).image _).countable,
    fun s hs a z hz ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ := mem_iUnion₂.1 (hts hz)
  refine h x (ht hx) _ hx' fun b hb ⟨w, hw⟩ ↦ hs (mem_iUnion₂.2 ⟨x, hx, b, hb, ?_⟩)
  rw [(blk_inj hw).1]

private theorem not_countable_of_mem_nhds {N C : Set Seq} (hN : N ∈ 𝓝 zero) (hC : C.Countable) :
    ∃ s ∈ N, s ∉ C := by
  by_contra! h
  obtain ⟨n, hn⟩ : ∃ n, range (pre n) ⊆ N := by
    rw [nhds_pi, Filter.mem_pi] at hN
    obtain ⟨I, hI, s, hs, hsA⟩ := hN
    obtain ⟨n, hn⟩ := hI.bddAbove
    refine ⟨n + 1, fun t ht ↦ hsA fun i hi ↦ ?_⟩
    rw [mem_range_pre.1 ht i (Nat.lt_succ_of_le (hn hi))]
    exact mem_of_mem_nhds (hs i)
  have h1 : (univ : Set Seq).Countable :=
    (hC.preimage_of_injOn (pre_injective n).injOn).mono fun s _ ↦
      show pre n s ∈ C from h _ (hn ⟨s, rfl⟩)
  have : Countable Seq := countable_univ_iff.1 h1
  obtain ⟨f, hf⟩ := exists_surjective_nat Seq
  obtain ⟨i, hi⟩ := hf fun i ↦ !(f i i)
  have h2 := congrFun hi i
  simp at h2

variable (D) in
/-- The images of points near a copy of a nondegenerate connected set are dense near `q`. -/
@[expose] def Collapses : Prop :=
  ∀ q : P, ∃ (t : Seq) (A : Set P), IsPreconnected A ∧ A.Nontrivial ∧
    ∀ Q : Set P, q ∈ closure Q → ∀ p ∈ A, (t, p) ∈ closure (D.lay ⁻¹' Q)

/-- The small inductive dimension of the tree of blocks is greater than one. -/
theorem Collapses.not_smallInductiveDimLe [CompactSpace P] [PreconnectedSpace P] [Nontrivial P]
    (hD : Collapses D)
    (hP : ∀ O : Set P, IsOpen O → O.Nonempty → ∃ A ⊆ O, IsPreconnected A ∧ A.Nontrivial) :
    ¬ SmallInductiveDimLe 1 D.Tree := by
  intro hind
  obtain ⟨p₀, p₁, hp⟩ := exists_pair_ne P
  have hr : 0 < dist p₁ p₀ / 2 := half_pos (dist_pos.2 hp.symm)
  obtain ⟨V, hV, h0V, hVO, hfr⟩ := hind (D.base (zero, p₀))
    (ang ⁻¹' Metric.ball p₀ (dist p₁ p₀ / 2)) (Metric.isOpen_ball.preimage continuous_ang)
    (by rw [mem_preimage, ang_base]; exact Metric.mem_ball_self hr)
  have hsub {A : Set D.Tree} (hA : IsPreconnected A) (hAV : A ⊆ closure V) (hAV' : Disjoint A V) :
      A.Subsingleton := by
    refine subsingleton_of_smallInductiveDimLe hfr hA ?_
    rw [hV.frontier_eq]
    exact fun x hx ↦ ⟨hAV hx, disjoint_left.1 hAV' hx⟩
  let W : Set D.Tree := (closure V)ᶜ
  have hW : IsOpen W := isClosed_closure.isOpen_compl
  obtain ⟨C, hC, hC'⟩ := exists_countable hV
  obtain ⟨C₁, hC₁, hC₁'⟩ := exists_countable hW
  have hsl (s : Seq) : Continuous fun p : P ↦ D.base (s, p) :=
    continuous_base.comp (continuous_const.prodMk continuous_id)
  obtain ⟨s, hs, hs'⟩ := not_countable_of_mem_nhds (N := {s | D.base (s, p₀) ∈ V})
    ((hV.preimage (continuous_base.comp (continuous_id.prodMk continuous_const))).mem_nhds h0V)
    (hC.union hC₁)
  have hsC : s ∉ C := fun h ↦ hs' (.inl h)
  have hsC₁ : s ∉ C₁ := fun h ↦ hs' (.inr h)
  let Vs : Set P := {p | D.base (s, p) ∈ V}
  let Ws : Set P := {p | D.base (s, p) ∈ W}
  have hp₁ : p₁ ∈ Ws := by
    intro h
    have h1 : closure V ⊆ ang ⁻¹' Metric.closedBall p₀ (dist p₁ p₀ / 2) :=
      closure_minimal (hVO.trans (preimage_mono Metric.ball_subset_closedBall))
        (Metric.isClosed_closedBall.preimage continuous_ang)
    have h2 := h1 h
    rw [mem_preimage, ang_base, Metric.mem_closedBall] at h2
    dsimp only at h2
    linarith
  have hdense (p : P) : p ∈ closure Vs ∪ closure Ws := by
    by_contra hpc
    rw [← closure_union] at hpc
    obtain ⟨A, hA, hA', hA''⟩ := hP _ isClosed_closure.isOpen_compl ⟨p, hpc⟩
    refine hA''.not_subsingleton ?_
    have h1 : ((fun p ↦ D.base (s, p)) '' A).Subsingleton := by
      refine hsub (hA'.image _ (hsl s).continuousOn) ?_ ?_
      · rintro _ ⟨p, hp, rfl⟩
        by_contra h2
        exact hA hp (subset_closure (.inr h2))
      · rw [disjoint_left]
        rintro _ ⟨p, hp, rfl⟩ h2
        exact hA hp (subset_closure (.inl h2))
    exact fun p hp p' hp' ↦ (Prod.mk.inj (base_injective (h1 ⟨p, hp, rfl⟩ ⟨p', hp', rfl⟩))).2
  obtain ⟨q, -, hqV, hqW⟩ := isPreconnected_closed_iff.1 (isPreconnected_univ (α := P)) _ _
    isClosed_closure isClosed_closure (fun p _ ↦ hdense p) ⟨p₀, trivial, subset_closure hs⟩
    ⟨p₁, trivial, subset_closure hp₁⟩
  obtain ⟨t, A, hA, hA', hA''⟩ := hD q
  let f : Seq × P → D.Tree := fun x ↦ blk (s, 1, 0) (D.base x)
  have hf : Continuous f := (continuous_blk _).comp continuous_base
  have hroot (x : Seq × P) : root (f x) = (s, D.lay x) := by
    simp only [f, root_blk, root_base, proj, map_one, Homeomorph.one_apply]
  have hfV : ∀ p ∈ A, f (t, p) ∈ closure V := fun p hp ↦
    closure_mono (image_subset_iff.2 fun x hx ↦ hC' s hsC _ _ (by
      change D.base (root (f x)) ∈ V
      rw [hroot]
      exact hx)) (image_closure_subset_closure_image hf ⟨_, hA'' Vs hqV p hp, rfl⟩)
  have hfW : ∀ p ∈ A, f (t, p) ∈ closure W := fun p hp ↦
    closure_mono (image_subset_iff.2 fun x hx ↦ hC₁' s hsC₁ _ _ (by
      change D.base (root (f x)) ∈ W
      rw [hroot]
      exact hx)) (image_closure_subset_closure_image hf ⟨_, hA'' Ws hqW p hp, rfl⟩)
  have hVW : closure W ⊆ Vᶜ :=
    closure_minimal (compl_subset_compl.2 subset_closure) hV.isClosed_compl
  have h1 : ((fun p ↦ f (t, p)) '' A).Subsingleton := by
    refine hsub (hA.image _ (hf.comp (continuous_const.prodMk continuous_id)).continuousOn) ?_ ?_
    · rintro _ ⟨p, hp, rfl⟩
      exact hfV p hp
    · rw [disjoint_left]
      rintro _ ⟨p, hp, rfl⟩
      exact hVW (hfW p hp)
  exact hA'.not_subsingleton fun p hp p' hp' ↦
    (Prod.mk.inj (base_injective (blk_injective _ (h1 ⟨p, hp, rfl⟩ ⟨p', hp', rfl⟩)))).2

end Dat

end TopologyByExample.OpenProblems.Resolved.BlockTree
