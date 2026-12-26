/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.PuncturedPlane
import TopologyByExample.Theorems.LeafBundle031
import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Spaces.CWManifoldBase
import all TopologyByExample.Theorems.CoverGames

/-!
# Metrizable spaces coarsened by their countable closed sets

Let `Z` be an uncountable metrizable space. Take the countable closed subsets of `Z` as the proper
closed sets of a new topology. A map from a first countable space to `Z` is continuous for the new
topology if and only if it is continuous for the old one, because a sequence that does not converge
to a point has a subsequence with values in a countable closed set without that point. So the
homotopy groups do not change. Any two nonempty open sets of the new topology meet, so continuous
real functions are constant and the space is strongly zero-dimensional. The complements of points
are countable, which makes it ω-Rothberger.

If `Z` is strongly locally homogeneous and stays connected when a countable closed set is removed,
the new space is strongly locally homogeneous. This applies to the complement of a countable closed
set in a Euclidean space of dimension at least two. We use three-space without a point, which is not
aspherical, and the plane without the integers, whose fundamental group is infinite.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped Topology.Homotopy unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CountableCoarsening

/-- The set `Z` with the countable closed sets as the proper closed sets. -/
private structure Coarse (Z : Type) : Type where
  pt : Z

variable {Z : Type} [TopologicalSpace Z]

omit [TopologicalSpace Z] in
private theorem pt_injective : Function.Injective (Coarse.pt : Coarse Z → Z) := fun ⟨_⟩ ⟨_⟩ h ↦
  congrArg Coarse.mk h

private instance : TopologicalSpace (Coarse Z) :=
  .ofClosed {E | E = univ ∨ ∃ F : Set Z, IsClosed F ∧ F.Countable ∧ E = Coarse.pt ⁻¹' F}
    (Or.inr ⟨∅, isClosed_empty, countable_empty, rfl⟩)
    (fun 𝓔 h ↦ by
      by_cases hu : ∃ E ∈ 𝓔, E ≠ univ
      · obtain ⟨E, hE, hEu⟩ := hu
        obtain ⟨F, hF, hFc, rfl⟩ := (h hE).resolve_left hEu
        refine Or.inr ⟨⋂₀ {F | IsClosed F ∧ Coarse.pt ⁻¹' F ∈ 𝓔}, isClosed_sInter fun _ h ↦ h.1,
          hFc.mono (sInter_subset_of_mem ⟨hF, hE⟩), ?_⟩
        ext x
        simp only [mem_sInter, mem_preimage, mem_ofPred_eq, and_imp]
        refine ⟨fun hx F _ hF ↦ hx _ hF, fun hx D hD ↦ ?_⟩
        rcases h hD with rfl | ⟨F, hF, -, rfl⟩
        · exact mem_univ x
        · exact hx F hF hD
      · push Not at hu
        exact Or.inl (sInter_eq_univ.2 hu))
    fun E hE F hF ↦ by
      rcases hE with rfl | ⟨E, hE, hEc, rfl⟩
      · exact Or.inl (univ_union _)
      · rcases hF with rfl | ⟨F, hF, hFc, rfl⟩
        · exact Or.inl (union_univ _)
        · exact Or.inr ⟨E ∪ F, hE.union hF, hEc.union hFc, rfl⟩

private theorem isClosed_iff {E : Set (Coarse Z)} : IsClosed E ↔
    E = univ ∨ ∃ F : Set Z, IsClosed F ∧ F.Countable ∧ E = Coarse.pt ⁻¹' F := by
  rw [← isOpen_compl_iff]
  change Eᶜᶜ ∈ {E | E = univ ∨ ∃ F : Set Z, IsClosed F ∧ F.Countable ∧ E = Coarse.pt ⁻¹' F} ↔ _
  rw [compl_compl]
  rfl

private theorem isOpen_compl {F : Set Z} (hF : IsClosed F) (hFc : F.Countable) :
    IsOpen (Coarse.pt ⁻¹' Fᶜ) := by
  rw [preimage_compl, isOpen_compl_iff]
  exact isClosed_iff.2 (Or.inr ⟨F, hF, hFc, rfl⟩)

/-- A nonempty open set is the complement of a countable closed set. -/
private theorem exists_compl {W : Set (Coarse Z)} (hW : IsOpen W) (hne : W.Nonempty) :
    ∃ F : Set Z, IsClosed F ∧ F.Countable ∧ W = Coarse.pt ⁻¹' Fᶜ := by
  obtain ⟨F, hF, hFc, h⟩ := (isClosed_iff.1 hW.isClosed_compl).resolve_left fun h ↦ by
    obtain ⟨x, hx⟩ := hne
    exact (h ▸ mem_univ x : x ∈ Wᶜ) hx
  exact ⟨F, hF, hFc, by rw [preimage_compl, ← h, compl_compl]⟩

private theorem continuous_mk : Continuous (Coarse.mk : Z → Coarse Z) :=
  continuous_iff_isClosed.2 fun E hE ↦ by
    rcases isClosed_iff.1 hE with rfl | ⟨F, hF, -, rfl⟩
    · exact isClosed_univ
    · exact hF

/-! ### Maps into the coarsening -/

section Maps

variable [MetrizableSpace Z]

private theorem tendsto_pt {u : ℕ → Coarse Z} {x : Coarse Z} (h : Tendsto u atTop (𝓝 x)) :
    Tendsto (fun n ↦ (u n).pt) atTop (𝓝 x.pt) := by
  -- a countable closed set without `x` contains only finitely many terms
  have key (F : Set Z) (hF : IsClosed F) (hFc : F.Countable) (hx : x.pt ∉ F) :
      ∀ᶠ n in atTop, (u n).pt ∉ F := h.eventually ((isOpen_compl hF hFc).mem_nhds hx)
  by_contra hne
  obtain ⟨V, hV, hVx, hfr⟩ : ∃ V, IsOpen V ∧ x.pt ∈ V ∧ ∃ᶠ n in atTop, (u n).pt ∉ V := by
    by_contra hcon
    push Not at hcon
    refine hne (tendsto_nhds.2 fun V hV hx ↦ ?_)
    have := hcon V hV hx
    exact this
  obtain ⟨φ, hφ, hφV⟩ := extraction_of_frequently_atTop hfr
  by_cases hc : ∃ y, MapClusterPt y atTop fun n ↦ (u (φ n)).pt
  · obtain ⟨y, hy⟩ := hc
    obtain ⟨ψ, hψ, hψy⟩ := hy.tendsto_subseq
    have hyV : y ∉ V := fun hyV ↦ by
      obtain ⟨n, hn⟩ := (hψy.eventually (hV.mem_nhds hyV)).exists
      exact hφV _ hn
    have hev := key _ hψy.isCompact_insert_range.isClosed ((countable_range _).insert y) (by
      rintro (h | ⟨n, hn⟩)
      · exact hyV (h ▸ hVx)
      · exact hφV _ (hn ▸ hVx))
    obtain ⟨n, hn⟩ := ((hφ.comp hψ).tendsto_atTop.eventually hev).exists
    exact hn (Or.inr ⟨n, rfl⟩)
  · push Not at hc
    have hcl : IsClosed (range fun n ↦ (u (φ n)).pt) := by
      refine isClosed_iff_nhds.2 fun y hy ↦ by_contra fun hyr ↦ ?_
      have hy' := hc y
      rw [mapClusterPt_iff_frequently] at hy'
      push Not at hy'
      obtain ⟨N, hN, hN'⟩ := hy'
      rw [eventually_atTop] at hN'
      obtain ⟨k, hk⟩ := hN'
      have hfin : ((fun n ↦ (u (φ n)).pt) '' Iio k).Finite := (finite_Iio k).image _
      obtain ⟨_, ⟨hzN, hz⟩, n, rfl⟩ := hy _ (inter_mem hN (hfin.isClosed.isOpen_compl.mem_nhds
        fun ⟨n, _, hn⟩ ↦ hyr ⟨n, hn⟩))
      exact hk n (not_lt.1 fun hn ↦ hz ⟨n, hn, rfl⟩) hzN
    obtain ⟨n, hn⟩ := (hφ.tendsto_atTop.eventually (key _ hcl (countable_range _) (by
      rintro ⟨n, hn⟩
      exact hφV n (show (u (φ n)).pt ∈ V from (show (u (φ n)).pt = x.pt from hn) ▸ hVx)))).exists
    exact hn ⟨n, rfl⟩

private theorem continuous_pt {K : Type*} [TopologicalSpace K] [SequentialSpace K]
    {f : K → Coarse Z} (hf : Continuous f) : Continuous fun k ↦ (f k).pt :=
  continuous_iff_seqContinuous.2 fun _ _ h ↦ tendsto_pt ((hf.tendsto _).comp h)

/-- The homotopy groups map injectively. -/
private theorem exists_injective (n : ℕ) (x : Z) :
    ∃ f : HomotopyGroup.Pi n Z x → HomotopyGroup.Pi n (Coarse Z) ⟨x⟩, Function.Injective f := by
  let i : C(Z, Coarse Z) := ⟨_, continuous_mk⟩
  refine ⟨Quotient.map' (fun f ↦ ⟨i.comp f.val, fun t ht ↦ congrArg Coarse.mk (f.property t ht)⟩)
    fun f g ⟨H⟩ ↦ ⟨H.compContinuousMap i⟩, ?_⟩
  rintro ⟨f⟩ ⟨g⟩ h
  obtain ⟨H⟩ := Quotient.exact h
  refine Quotient.sound ⟨⟨⟨⟨fun p ↦ (H p).pt, continuous_pt H.continuous⟩, fun t ↦ ?_,
    fun t ↦ ?_⟩, fun s t ht ↦ ?_⟩⟩
  · exact congrArg Coarse.pt (H.apply_zero t)
  · exact congrArg Coarse.pt (H.apply_one t)
  · exact congrArg Coarse.pt (H.prop' s t ht)

private theorem not_aspherical (h : ¬ AsphericalSpace Z) : ¬ AsphericalSpace (Coarse Z) :=
  fun hC ↦ h ⟨fun x n hn ↦ by
    obtain ⟨f, hf⟩ := exists_injective n x
    have := hC.out ⟨x⟩ n hn
    exact hf.subsingleton⟩

private theorem not_finiteFundamentalGroup (h : ¬ FiniteFundamentalGroupSpace Z) :
    ¬ FiniteFundamentalGroupSpace (Coarse Z) :=
  fun hC ↦ h ⟨fun x ↦ by
    obtain ⟨f, hf⟩ := exists_injective 1 x
    have h₁ := hC.out ⟨x⟩
    have : Finite (HomotopyGroup.Pi 1 (Coarse Z) ⟨x⟩) :=
      Finite.of_equiv _ HomotopyGroup.pi1EquivFundamentalGroup.symm
    have := Finite.of_injective f hf
    exact Finite.of_equiv _ HomotopyGroup.pi1EquivFundamentalGroup⟩

end Maps

/-! ### Properties of the coarsening -/

private theorem inter_nonempty [Uncountable Z] {U V : Set (Coarse Z)} (hU : IsOpen U)
    (hV : IsOpen V) (hU' : U.Nonempty) (hV' : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨F, -, hF, rfl⟩ := exists_compl hU hU'
  obtain ⟨G, -, hG, rfl⟩ := exists_compl hV hV'
  by_contra h
  refine not_countable_univ (α := Z) ((hF.union hG).mono fun x _ ↦ ?_)
  by_contra hx
  rw [mem_union, not_or] at hx
  exact h ⟨⟨x⟩, hx⟩

private theorem stronglyZeroDimensional [Uncountable Z] :
    StronglyZeroDimensionalSpace (Coarse Z) := by
  refine ⟨fun A B hA hB hAB ↦ ?_⟩
  have h {A : Set (Coarse Z)} (hA : ZeroSets.IsZeroSet A) : A = ∅ ∨ A = univ := by
    obtain ⟨f, hf, rfl⟩ := hA
    by_contra hne
    rw [not_or, ← Ne, ne_empty_iff_nonempty, eq_univ_iff_forall] at hne
    push Not at hne
    obtain ⟨⟨a, ha⟩, b, hb⟩ := hne
    obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation (show f b ≠ f a from fun h ↦
      hb (h.trans ha))
    obtain ⟨z, hz, hz'⟩ := inter_nonempty (hU.preimage hf) (hV.preimage hf) ⟨b, haU⟩ ⟨a, hbV⟩
    exact disjoint_left.1 hUV hz hz'
  rcases h hA with rfl | rfl
  · exact ⟨∅, isClopen_empty, Subset.rfl, by simp⟩
  · refine ⟨univ, isClopen_univ, Subset.rfl, ?_⟩
    rw [disjoint_iff_inter_eq_empty, univ_inter] at hAB
    exact hAB ▸ empty_subset _

/-- The connected complement of a countable closed set is a single orbit. -/
private theorem stronglyLocallyHomogeneous [StronglyLocallyHomogeneousSpace Z]
    (hc : ∀ F : Set Z, IsClosed F → F.Countable → IsPreconnected Fᶜ) :
    StronglyLocallyHomogeneousSpace (Coarse Z) := by
  refine ⟨fun x W hW hx ↦ ⟨W, hW, hx, Subset.rfl, fun a ha b hb ↦ ?_⟩⟩
  obtain ⟨F, hF, hFc, rfl⟩ := exists_compl hW ⟨x, hx⟩
  obtain ⟨h, hab, hfix⟩ : ∃ h : Z ≃ₜ Z, h a.pt = b.pt ∧ ∀ z ∈ F, h z = z := by
    refine (hc F hF hFc).induction₂ (fun a b ↦ ∃ h : Z ≃ₜ Z, h a = b ∧ ∀ z ∈ F, h z = z)
      (fun y hy ↦ ?_) ?_ ?_ ha hb
    · obtain ⟨U, hU, hyU, hUF, hmove⟩ :=
        StronglyLocallyHomogeneousSpace.out y Fᶜ hF.isOpen_compl hy
      filter_upwards [mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hyU)] with z hz
      obtain ⟨h, h₁, h₂⟩ := hmove y hyU z hz
      exact ⟨h, h₁, fun w hw ↦ h₂ w fun hwU ↦ hUF hwU hw⟩
    · rintro a b c - - - ⟨h, h₁, h₂⟩ ⟨g, g₁, g₂⟩
      exact ⟨h.trans g, (congrArg g h₁).trans g₁, fun z hz ↦ (congrArg g (h₂ z hz)).trans (g₂ z hz)⟩
    · rintro a b - - ⟨h, h₁, h₂⟩
      exact ⟨h.symm, h.symm_apply_eq.2 h₁.symm, fun z hz ↦ h.symm_apply_eq.2 (h₂ z hz).symm⟩
  have hcont (g : Z ≃ₜ Z) : Continuous fun p : Coarse Z ↦ (⟨g p.pt⟩ : Coarse Z) := by
    refine continuous_iff_isClosed.2 fun E hE ↦ ?_
    rcases isClosed_iff.1 hE with rfl | ⟨F, hF, hFc, rfl⟩
    · exact isClosed_univ
    · exact isClosed_iff.2 (Or.inr ⟨g ⁻¹' F, hF.preimage g.continuous,
        hFc.preimage g.injective, rfl⟩)
  refine ⟨⟨⟨fun p ↦ ⟨h p.pt⟩, fun p ↦ ⟨h.symm p.pt⟩, fun p ↦ ?_, fun p ↦ ?_⟩, hcont h,
    hcont h.symm⟩, ?_, fun z hz ↦ ?_⟩
  · exact congrArg Coarse.mk (h.symm_apply_apply _)
  · exact congrArg Coarse.mk (h.apply_symm_apply _)
  · exact congrArg Coarse.mk hab
  · exact congrArg Coarse.mk (hfix _ (not_not.1 hz))

private theorem omegaRothberger [Nonempty Z] :
    CoverGames.Wins .omega .one .sequence (Coarse Z) := by
  classical
  obtain ⟨z₀⟩ := (⟨⟨Classical.arbitrary Z⟩⟩ : Nonempty (Coarse Z))
  have hnum (W : Set (Coarse Z)) : ∃ g : Coarse Z → ℕ, IsOpen W → W.Nonempty → InjOn g Wᶜ := by
    by_cases hW : IsOpen W ∧ W.Nonempty
    · obtain ⟨F, -, hF, h⟩ := exists_compl hW.1 hW.2
      have : Wᶜ.Countable := by
        rw [h, ← preimage_compl, compl_compl]
        exact hF.preimage pt_injective
      obtain ⟨g, hg⟩ := countable_iff_exists_injOn.1 this
      exact ⟨g, fun _ _ ↦ hg⟩
    · exact ⟨fun _ ↦ 0, fun h h' ↦ (hW ⟨h, h'⟩).elim⟩
  choose g hg using hnum
  have hpick (U : Set (Set (Coarse Z))) (s : Set (Coarse Z)) : ∃ W, CoverGames.Legal .omega U →
      s.Finite → W ∈ U ∧ s ⊆ W := by
    by_cases h : CoverGames.Legal .omega U ∧ s.Finite
    · obtain ⟨W, hW, hs⟩ := h.1.2.2.2 s h.2
      exact ⟨W, fun _ _ ↦ ⟨hW, hs⟩⟩
    · exact ⟨∅, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩
  choose pick hp using hpick
  let step (U : ℕ → Set (Set (Coarse Z))) (n : ℕ) (prev : ∀ i, i < n → Set (Coarse Z)) :
      Set (Coarse Z) :=
    pick (U n) (insert z₀ (⋃ i : Fin n, {x | x ∉ prev i i.isLt ∧ g (prev i i.isLt) x < n}))
  let W (U : ℕ → Set (Set (Coarse Z))) : ℕ → Set (Coarse Z) :=
    (wellFounded_lt (α := ℕ)).fix (step U)
  have hW (U : ℕ → Set (Set (Coarse Z))) (n : ℕ) : W U n =
      pick (U n) (insert z₀ (⋃ i : Fin n, {x | x ∉ W U i ∧ g (W U i) x < n})) :=
    (wellFounded_lt (α := ℕ)).fix_eq (step U) n
  refine ⟨fun U n ↦ {W U n}, fun U V n h ↦ ?_, fun U hU ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ h i trivial]
  · have key (n : ℕ) : W U n ∈ U n ∧
        insert z₀ (⋃ i : Fin n, {x | x ∉ W U i ∧ g (W U i) x < n}) ⊆ W U n := by
      induction n using Nat.strong_induction_on with
      | _ n ih =>
        have hfin : (insert z₀ (⋃ i : Fin n, {x | x ∉ W U i ∧ g (W U i) x < n})).Finite := by
          refine (finite_iUnion fun i ↦ ?_).insert _
          have hi := ih i i.isLt
          refine Finite.of_finite_image ((finite_Iio n).subset
            (image_subset_iff.2 fun x hx ↦ hx.2)) ((hg _ ((hU i).2.1 _ hi.1)
              ⟨z₀, hi.2 (mem_insert _ _)⟩).mono fun x hx ↦ hx.1)
        rw [hW U n]
        exact hp _ _ (hU n) hfin
    refine ⟨fun n ↦ ⟨singleton_subset_iff.2 (key n).1, _, rfl⟩, fun s hs ↦ ?_⟩
    have hev (x : Coarse Z) : ∀ᶠ n in atTop, x ∈ W U n := by
      by_cases hx : ∃ i, x ∉ W U i
      · obtain ⟨i, hi⟩ := hx
        filter_upwards [eventually_gt_atTop i, eventually_gt_atTop (g (W U i) x)] with n h₁ h₂
        exact (key n).2 (Or.inr (mem_iUnion.2 ⟨⟨i, h₁⟩, hi, h₂⟩))
      · push Not at hx
        exact Eventually.of_forall hx
    have hs' : s.Finite := hs
    obtain ⟨n, hn⟩ := ((eventually_all_finite hs').2 fun x _ ↦ hev x).exists
    exact ⟨W U n, mem_iUnion.2 ⟨n, rfl⟩, hn⟩

/-! ### Complements of countable sets in Euclidean spaces -/

private theorem isPreconnected_compl {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (hV : 1 < Module.rank ℝ V) {s : Set V} (hs : sᶜ.Countable) (F : Set s) (hF : F.Countable) :
    IsPreconnected Fᶜ := by
  rw [← IsInducing.subtypeVal.isPreconnected_image]
  have he : Subtype.val '' Fᶜ = (Subtype.val '' F ∪ sᶜ)ᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      rintro (⟨z, hz, h⟩ | h)
      · exact hy (Subtype.ext h ▸ hz)
      · exact h y.property
    · intro hx
      rw [mem_compl_iff, mem_union, not_or] at hx
      have hxs : x ∈ s := not_not.1 hx.2
      exact ⟨⟨x, hxs⟩, fun h ↦ hx.1 ⟨_, h, rfl⟩, rfl⟩
  rw [he]
  exact (((hF.image _).union hs).isPathConnected_compl_of_one_lt_rank hV).isConnected.isPreconnected

private theorem uncountable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [Nontrivial V]
    {s : Set V} (hs : sᶜ.Countable) : Uncountable s := by
  rw [← not_countable_iff]
  intro h
  have h₁ : (univ : Set V).Countable := (union_compl_self s) ▸ (to_countable s).union hs
  obtain ⟨v, hv⟩ := exists_ne (0 : V)
  exact not_countable_univ (α := ℝ)
    (MapsTo.countable_of_injOn (f := fun r : ℝ ↦ r • v) (mapsTo_univ _ _)
      (smul_left_injective ℝ hv).injOn h₁)

private abbrev Punctured : Type := ({0}ᶜ : Set (EuclideanSpace ℝ (Fin (2 + 1))))

private theorem punctured_not_aspherical : ¬ AsphericalSpace Punctured := fun h ↦ by
  let i : C(EuclSphere 2, Punctured) := ⟨fun x ↦ ⟨x.val, fun h ↦ by
    have h₁ : ‖x.val‖ = 1 := by simp
    rw [show x.val = 0 from h, norm_zero] at h₁
    exact zero_ne_one h₁⟩, by fun_prop⟩
  have hc : Continuous fun y : Punctured ↦ ‖y.val‖⁻¹ • y.val :=
    (continuous_subtypeVal.norm.inv₀ fun y ↦ norm_ne_zero_iff.2 y.property).smul
      continuous_subtypeVal
  have hr (y : Punctured) : ‖y.val‖⁻¹ • y.val ∈
      Metric.sphere (0 : EuclideanSpace ℝ (Fin (2 + 1))) 1 := by
    have h₁ : ‖y.val‖ ≠ 0 := norm_ne_zero_iff.2 y.property
    simp [norm_smul, h₁]
  let r : C(Punctured, EuclSphere 2) := ⟨fun y ↦ ⟨_, hr y⟩, hc.subtype_mk hr⟩
  refine CWManifolds.euclSphere_not_aspherical 2 le_rfl (asphericalSpace_of_retract i r fun x ↦ ?_)
  have h₁ : ‖x.val‖ = 1 := by simp
  refine Subtype.ext ?_
  change ‖x.val‖⁻¹ • x.val = x.val
  rw [h₁, inv_one, one_smul]

open FrontierMined in
/-- A strongly locally homogeneous, strongly zero-dimensional space need not be aspherical. -/
theorem op11436 : RankedTriple0730 := by
  have hs : (({0}ᶜ : Set (EuclideanSpace ℝ (Fin (2 + 1))))ᶜ).Countable := by
    rw [compl_compl]
    exact countable_singleton 0
  have : Uncountable Punctured := uncountable hs
  have hv : RealVectorTopologySpace (EuclideanSpace ℝ (Fin (2 + 1))) :=
    ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  have := RealVectorTopologySpace.slh (h := hv)
  have : StronglyLocallyHomogeneousSpace Punctured :=
    HomeoGroups.slh_open isOpen_compl_singleton
  refine ⟨Coarse Punctured, inferInstance, not_aspherical punctured_not_aspherical,
    stronglyLocallyHomogeneous fun F _ hF ↦ isPreconnected_compl ?_ hs F hF,
    stronglyZeroDimensional⟩
  rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]
  norm_num

open FrontierMined in
/-- An ω-Rothberger strongly locally homogeneous space can have an infinite fundamental group. -/
theorem op11457 : RankedTriple0810 := by
  have hs : IntegerPuncturedPlane.regionᶜ.Countable := by
    refine (countable_range (fun n : ℤ ↦ ((n : ℝ), (0 : ℝ)))).mono ?_
    rintro ⟨x, y⟩ h
    have hy : y = 0 := by_contra fun hy ↦ h (Or.inl hy)
    have hx : (⌊x⌋ : ℝ) = x := by
      by_contra hx
      exact h (Or.inr ⟨⌊x⌋, (Int.floor_le x).lt_of_ne hx, Int.lt_floor_add_one x⟩)
    exact ⟨⌊x⌋, Prod.ext hx hy.symm⟩
  have : Uncountable IntegerPuncturedPlane.Space := uncountable hs
  have := IntegerPuncturedPlane.stronglyLocal
  refine ⟨Coarse IntegerPuncturedPlane.Space, inferInstance, not_finiteFundamentalGroup fun h ↦ ?_,
    omegaRothberger, stronglyLocallyHomogeneous fun F _ hF ↦ isPreconnected_compl ?_ hs F hF⟩
  · refine IntegerPuncturedPlane.not_fg ⟨fun x ↦ ?_⟩
    have := h.out x
    infer_instance
  · rw [rank_prod', CommSemiring.rank_self]
    norm_num

end TopologyByExample.OpenProblems.Resolved.CountableCoarsening
