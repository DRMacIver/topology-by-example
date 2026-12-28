/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Principle
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A completely normal compactum from the tree splitting principle

The space of a cohesive system is hereditarily separable and completely normal and has no
nontrivial convergent sequences.

Hereditary separability is the first property of a cohesive system for a sequence of points outside
the closures of the earlier terms. For complete normality let `A` and `B` be separated. We show
that for some countable ordinal `d` no point of `A` has the same restriction to `d` as a point of
the closure of `B`. Otherwise there are `z u` in `A` and `w u` in the closure of `B` with the same
restriction to `u`. If a branch `x` is equal to `w u` for uncountably many `u`, then `x` belongs to
both closures, so to neither set. As there are no convergent sequences, the closure of `B` has
points different from `x` with the same restriction as `x` to any given countable ordinal, and we
take these instead of the `w u`. Then the first property gives a contradiction. Hence the points of
`A` have neighbourhoods of height below `d` which do not meet `B`. By the second property countably
many of these cover `A`. The same holds for `B`, and so the two sets have disjoint neighbourhoods.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.EfimovTree

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System

variable {S : System}

/-! ### Sequences of length `ω₁` -/

/-- If no countable subset of `Y` is as required, there is a sequence in `Y` whose terms avoid the
countable sets of the earlier terms. -/
private theorem exists_sequence {α : Type} {Y : Set α} {P : Set α → α → Prop}
    (hY : ∀ D ⊆ Y, D.Countable → ∃ y ∈ Y, P D y) :
    ∃ y : OmegaOne → α, ∀ ξ, y ξ ∈ Y ∧ P (y '' Iio ξ) (y ξ) := by
  classical
  obtain ⟨y₀, hy₀, -⟩ := hY ∅ (empty_subset _) countable_empty
  have : Nonempty α := ⟨y₀⟩
  choose! G hGY hG using hY
  let step (ξ : OmegaOne) (r : ∀ η, η < ξ → α) : α :=
    if {z | ∃ η, ∃ h : η < ξ, r η h = z} ⊆ Y then G {z | ∃ η, ∃ h : η < ξ, r η h = z} else y₀
  let y : OmegaOne → α := wellFounded_lt.fix step
  have hc (ξ : OmegaOne) : (y '' Iio ξ).Countable := (countable_Iio ξ).image _
  have hy (ξ : OmegaOne) : y ξ = if y '' Iio ξ ⊆ Y then G (y '' Iio ξ) else y₀ := by
    have he : {z | ∃ η, ∃ _ : η < ξ, y η = z} = y '' Iio ξ := by
      ext z
      simp only [mem_ofPred_eq, exists_prop, mem_image, mem_Iio]
    rw [← he]
    exact wellFounded_lt.fix_eq step ξ
  have hYy (ξ : OmegaOne) : y ξ ∈ Y := by
    rw [hy]
    split
    · exact hGY _ ‹_› (hc ξ)
    · exact hy₀
  refine ⟨y, fun ξ ↦ ⟨hYy ξ, ?_⟩⟩
  have hs : y '' Iio ξ ⊆ Y := image_subset_iff.mpr fun η _ ↦ hYy η
  have h := hG _ hs (hc ξ)
  rw [hy, ite_eq_left hs]
  exact h

/-! ### Hereditary separability -/

theorem IsCohesive.exists_countable_dense (hS : IsCohesive S) (Y : Set S.Space) :
    ∃ D ⊆ Y, D.Countable ∧ Y ⊆ closure D := by
  by_contra! h
  obtain ⟨y, hy⟩ := exists_sequence (P := fun D y ↦ y ∉ closure D) fun D hD hc ↦
    not_subset.mp (h D hD hc)
  choose F hF using fun u ↦ exists_hood_subset (isClosed_closure.isOpen_compl.mem_nhds (hy u).2)
  have hne {u v : OmegaOne} (h : v < u) : y v ≠ y u := fun he ↦
    (hy u).2 (subset_closure ⟨v, h, he⟩)
  obtain ⟨u, v, hvu, hv⟩ := hS.earlier y y F (fun u ↦ .refl _ _) fun x ↦ by
    by_cases hx : ∃ u, y u = x
    · obtain ⟨u, rfl⟩ := hx
      obtain ⟨b, hb⟩ := exists_gt' u
      exact ⟨b, fun v hv ↦ (hne (hb.trans_le hv)).symm⟩
    · obtain ⟨b, -⟩ := exists_forall_lt countable_empty
      exact ⟨b, fun v _ hv ↦ hx ⟨v, hv⟩⟩
  exact hF u hv (subset_closure ⟨v, hvu, rfl⟩)

theorem IsCohesive.hereditarilySeparableSpace (hS : IsCohesive S) :
    HereditarilySeparableSpace S.Space := by
  refine ⟨fun Y ↦ ?_⟩
  obtain ⟨D, hDY, hDc, hD⟩ := hS.exists_countable_dense Y
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, fun y ↦ ?_⟩⟩
  rw [closure_subtype, Subtype.image_preimage_coe, inter_eq_right.mpr hDY]
  exact hD y.property

/-! ### Convergent sequences -/

theorem IsCohesive.not_hasNontrivialConvergentSequence (hS : IsCohesive S) :
    ¬ HasNontrivialConvergentSequence S.Space := by
  rintro ⟨u, x, hu, hux⟩
  have hfin : {n | u n = x}.Finite := (finite_singleton x).preimage hu.injOn
  obtain ⟨N, hN⟩ := hfin.bddAbove
  have hne (n : ℕ) : u (n + (N + 1)) ≠ x := fun h ↦ by
    have := hN h
    omega
  obtain ⟨a, ha⟩ := hS.separate x (fun n ↦ u (n + (N + 1))) hne
  exact ha (((tendsto_add_atTop_iff_nat (N + 1)).mpr hux).eventually (nb_mem_nhds x a)
    |>.mono fun _ h h' ↦ h' h)

/-- A closed set which contains `x` as a limit has other points with a given restriction of
`x`. -/
private theorem exists_agree (hS : IsCohesive S) {B : Set S.Space} {x : S.Space}
    (hx : x ∈ closure B) (hxB : x ∉ B) (b : OmegaOne) :
    ∃ y ∈ closure B, y ≠ x ∧ AgreeBelow x y b := by
  by_contra! h
  let F (n : ℕ) : Finset OmegaOne := (finite_index_le S b n).toFinset
  have hy (n : ℕ) : ∃ y ∈ B, y ∈ hood S x (F n) := by
    obtain ⟨y, hy, hyB⟩ := mem_closure_iff_nhds.mp hx _ (hood_mem_nhds x (F n))
    exact ⟨y, hyB, hy⟩
  choose y hyB hy using hy
  obtain ⟨a, ha⟩ := hS.separate x y fun n hn ↦ hxB (hn ▸ hyB n)
  let G : Filter ℕ := atTop ⊓ 𝓟 {n | y n ∉ nb S x a}
  have hG : G.NeBot := frequently_mem_iff_neBot.mp ha
  obtain ⟨p, hp, hc⟩ := (isClosed_closure (s := B)).isCompact.exists_clusterPt (f := map y G)
    (le_principal_iff.mpr (mem_map.mpr (univ_mem' fun n ↦ subset_closure (hyB n))))
  have hmem {C : Set S.Space} (hC : IsClosed C) (h : ∀ᶠ n in G, y n ∈ C) : p ∈ C :=
    hC.closure_subset (hc.mem_closure_of_mem _ (mem_map.mpr h))
  have hpa : p ∈ (nb S x a)ᶜ := hmem (isClopen_nb x a).compl.isClosed
    (mem_inf_of_right (mem_principal_self _))
  have hpx : p ≠ x := fun h ↦ hpa (by
    rw [h]
    exact mem_of_mem_nhds (nb_mem_nhds x a))
  obtain ⟨d, hd, hdp⟩ := not_agreeBelow_iff.mp (h p hp hpx)
  have hpd : p ∈ nb S x d := by
    refine hmem (isClopen_nb x d).isClosed (mem_inf_of_left ?_)
    filter_upwards [eventually_ge_atTop (S.index b d)] with n hn
    exact hy n d ((finite_index_le S b n).mem_toFinset.mpr ⟨hd, hn⟩)
  exact side_ne_of_isDiff hdp hpd

/-! ### Complete normality -/

/-- Separated sets are separated by the restrictions to a countable ordinal. -/
private theorem exists_height (hS : IsCohesive S) {A B : Set S.Space}
    (hAB : Disjoint A (closure B)) (hBA : Disjoint (closure A) B) :
    ∃ d, ∀ z ∈ A, ∀ y ∈ closure B, ¬ AgreeBelow z y d := by
  by_contra! h
  choose z hz w hw hzw using h
  have key (z w : OmegaOne → S.Space) (hz : ∀ u, z u ∈ A) (hw : ∀ u, w u ∈ closure B)
      (hzw : ∀ u, AgreeBelow (z u) (w u) u) : ∃ x, ∀ b, ∃ v, b ≤ v ∧ w v = x := by
    by_contra! hx
    choose F hF using fun u ↦ exists_hood_subset
      (isClosed_closure.isOpen_compl.mem_nhds (disjoint_left.mp hAB (hz u)))
    obtain ⟨u, v, -, hv⟩ := hS.earlier z w F hzw hx
    exact hF u hv (hw v)
  obtain ⟨x, hx⟩ := key z w hz hw hzw
  choose g hg hgx using hx
  have hzx (u : OmegaOne) : AgreeBelow (z (g u)) x u := hgx u ▸ (hzw (g u)).mono (hg u)
  have hxB : x ∈ closure B := by
    obtain ⟨u, -⟩ := exists_forall_lt countable_empty
    exact hgx u ▸ hw (g u)
  have hxA : x ∈ closure A := by
    refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
    obtain ⟨F, hF⟩ := exists_hood_subset hU
    obtain ⟨u, hu⟩ := exists_forall_lt F.countable_toSet
    exact ⟨z (g u), hF (mem_hood_of_agree (hzx u).symm hu), hz _⟩
  choose y hyB hyx hy using exists_agree hS hxB (disjoint_left.mp hBA hxA)
  obtain ⟨x', hx'⟩ := key (z ∘ g) y (fun u ↦ hz _) hyB fun u ↦ (hzx u).trans (hy u)
  obtain ⟨b, hb⟩ := exists_forall_not_agreeBelow x x'
  obtain ⟨v, hv, rfl⟩ := hx' b
  exact hb (hyx v).symm ((hy v).mono hv)

/-- Countably many neighbourhoods of bounded height cover a set. -/
private theorem exists_countable_cover (hS : IsCohesive S) (A : Set S.Space) {d : OmegaOne}
    (F : S.Space → Finset OmegaOne) (hF : ∀ z, ∀ a ∈ F z, a < d) :
    ∃ C ⊆ A, C.Countable ∧ A ⊆ ⋃ z ∈ C, hood S z (F z) := by
  by_contra! h
  obtain ⟨z, hz⟩ := exists_sequence (P := fun C y ↦ y ∉ ⋃ z ∈ C, hood S z (F z)) fun C hC hc ↦
    not_subset.mp (h C hC hc)
  obtain ⟨v, u, huv, hv⟩ := hS.later z (fun u ↦ F (z u)) ⟨d, fun u ↦ hF (z u)⟩
  exact (hz v).2 (mem_iUnion₂.mpr ⟨z u, ⟨u, huv, rfl⟩, hv⟩)

/-- If no point of `K` has the restriction of `z` to `d`, some neighbourhood of `z` of height below
`d` does not meet `K`. -/
private theorem exists_low_hood {K : Set S.Space} (hK : IsClosed K) {z : S.Space} {d : OmegaOne}
    (h : ∀ y ∈ K, ¬ AgreeBelow z y d) :
    ∃ F : Finset OmegaOne, (∀ a ∈ F, a < d) ∧ Disjoint (hood S z F) K := by
  classical
  obtain ⟨t, ht⟩ := hK.isCompact.elim_finite_subcover (fun b : Iio d ↦ (nb S z b)ᶜ)
    (fun b ↦ (isClopen_nb z b).compl.isOpen) fun y hy ↦ by
      obtain ⟨b, hb, hby⟩ := not_agreeBelow_iff.mp (h y hy)
      exact mem_iUnion.mpr ⟨⟨b, hb⟩, side_ne_of_isDiff hby⟩
  refine ⟨t.image Subtype.val, fun a ha ↦ ?_, disjoint_left.mpr fun y hy hyK ↦ ?_⟩
  · obtain ⟨b, -, rfl⟩ := Finset.mem_image.mp ha
    exact b.property
  · obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.mp (ht hyK)
    exact hyb (hy b (Finset.mem_image_of_mem _ hb))

private theorem hasSeparatingCover (hS : IsCohesive S) {A B : Set S.Space}
    (hAB : Disjoint A (closure B)) (hBA : Disjoint (closure A) B) : HasSeparatingCover A B := by
  classical
  obtain ⟨d, hd⟩ := exists_height hS hAB hBA
  have hF (z : S.Space) : ∃ F : Finset OmegaOne, (∀ a ∈ F, a < d) ∧
      (z ∈ A → Disjoint (hood S z F) (closure B)) := by
    by_cases hz : z ∈ A
    · obtain ⟨F, hF, h⟩ := exists_low_hood isClosed_closure (hd z hz)
      exact ⟨F, hF, fun _ ↦ h⟩
    · exact ⟨∅, by simp only [Finset.notMem_empty, false_imp_iff, implies_true],
        fun h ↦ (hz h).elim⟩
  choose F hFd hF using hF
  obtain ⟨C, hCA, hC, hAC⟩ := exists_countable_cover hS A F hFd
  rcases C.eq_empty_or_nonempty with rfl | hne
  · refine ⟨fun _ ↦ ∅, fun z hz ↦ ?_, fun _ ↦ ⟨isOpen_empty, by
      rw [closure_empty]; exact disjoint_empty B |>.symm⟩⟩
    obtain ⟨_, h, -⟩ := mem_iUnion₂.mp (hAC hz)
    exact h.elim
  · obtain ⟨c, rfl⟩ := hC.exists_eq_range hne
    refine ⟨fun n ↦ hood S (c n) (F (c n)), fun z hz ↦ ?_, fun n ↦
      ⟨(isClopen_hood _ _).isOpen, ?_⟩⟩
    · obtain ⟨_, ⟨n, rfl⟩, hn⟩ := mem_iUnion₂.mp (hAC hz)
      exact mem_iUnion.mpr ⟨n, hn⟩
    · exact (hF (c n) (hCA ⟨n, rfl⟩)).mono
        (closure_minimal subset_rfl (isClopen_hood (c n) _).isClosed) subset_closure

/-- **Complete normality.** -/
theorem IsCohesive.completelyNormalSpace (hS : IsCohesive S) : CompletelyNormalSpace S.Space :=
  ⟨fun _ _ hAB hBA ↦ separatedNhds_iff_disjoint.mp (hasSeparatingCovers_iff_separatedNhds.mp
    ⟨hasSeparatingCover hS hBA hAB, hasSeparatingCover hS hAB.symm hBA.symm⟩)⟩

private instance : Infinite S.Space := by
  have : Infinite OmegaOne := not_finite_iff_infinite.mp fun h ↦ by
    obtain ⟨b, hb⟩ := exists_forall_lt (finite_univ (α := OmegaOne)).countable
    exact (hb b (mem_univ _)).false
  classical
  refine Infinite.of_injective (fun a : OmegaOne ↦ (fun b ↦ decide (b = a) : Branch)) fun a b h ↦ ?_
  simpa using congrFun h a

/-- **The tree splitting principle** gives a hereditarily separable, completely normal compact
Hausdorff space without nontrivial convergent sequences. -/
theorem TreeSplitting.exists_compactum (h : TreeSplitting) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ CompletelyNormalSpace X ∧
      HereditarilySeparableSpace X ∧ Infinite X ∧ ¬ HasNontrivialConvergentSequence X :=
  let ⟨S, hS⟩ := h
  ⟨S.Space, inferInstance, inferInstance, inferInstance, hS.completelyNormalSpace,
    hS.hereditarilySeparableSpace, inferInstance, hS.not_hasNontrivialConvergentSequence⟩

end TopologyByExample.EfimovTree
