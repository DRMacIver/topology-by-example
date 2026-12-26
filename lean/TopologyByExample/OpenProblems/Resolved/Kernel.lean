/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.FreeBoundedLength
import all TopologyByExample.Theorems.MarkovFreeGenerators
import Mathlib.Topology.Metrizable.Urysohn
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# A closed subgroup of a free abelian topological group with countable quotient

Let `K` be a zero-dimensional compact Hausdorff space, and let `L` be a non-empty subset of `K`
whose complement is a countable set of isolated points. The elements of the free abelian
topological group of `K` whose coefficients are zero off `L` and have sum zero form a closed
subgroup `kernel L`. The quotient is countable, so its compact subsets are metrizable. Every compact
subset of `kernel L` is a continuous image of a closed subset of a finite power of `L × L`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.ThreeSpaceKernel

variable {K : Type} [TopologicalSpace K]

open scoped Pointwise

local notation "ι" => FreeAbelianTopGroup.ι

open Classical in
/-- The sum of the coefficients, and the coefficients at the points outside `L`. -/
noncomputable def coords (L : Set K) :
    FreeAbelianTopGroup K →* Multiplicative ℤ × (↥Lᶜ → Multiplicative ℤ) :=
  FreeAbelianTopGroup.lift fun x ↦
    (Multiplicative.ofAdd 1, fun n ↦ if x = n.val then Multiplicative.ofAdd 1 else 1)

/-- The subgroup of all elements with coefficient sum zero and coefficients zero off `L`. -/
noncomputable def kernel (L : Set K) : Subgroup (FreeAbelianTopGroup K) := (coords L).ker

theorem continuous_coords {L : Set K} (hL : ∀ x ∉ L, IsOpen ({x} : Set K)) [T1Space K] :
    Continuous (coords L) := by
  classical
  refine FreeAbelianTopGroup.continuous_lift (continuous_const.prodMk ?_)
  refine continuous_pi fun n ↦ continuous_const.if (fun a ha ↦ ?_) continuous_const
  have h : IsClopen {x : K | x = n.val} := ⟨isClosed_singleton, hL _ n.property⟩
  rw [h.frontier_eq] at ha
  exact ha.elim

theorem isClosed_kernel {L : Set K} (hL : ∀ x ∉ L, IsOpen ({x} : Set K)) [T1Space K] :
    IsClosed (kernel L : Set (FreeAbelianTopGroup K)) := by
  have := isClosed_singleton (x := (1 : Multiplicative ℤ × (↥Lᶜ → Multiplicative ℤ)))
  exact this.preimage (continuous_coords hL)

omit [TopologicalSpace K] in
theorem countable_quotient {L : Set K} (hc : Lᶜ.Countable) :
    Countable (FreeAbelianTopGroup K ⧸ kernel L) := by
  classical
  have hr : (range (coords L ∘ ι)).Countable := by
    by_cases hne : L.Nonempty
    · obtain ⟨l, hl⟩ := hne
      refine ((hc.image (coords L ∘ ι)).insert (coords L (ι l))).mono ?_
      rintro _ ⟨x, rfl⟩
      by_cases hx : x ∈ L
      · refine Or.inl ?_
        simp only [comp_apply, coords, FreeAbelianTopGroup.lift_ι, Prod.mk.injEq, true_and]
        funext n
        have h1 : x ≠ n.val := fun h ↦ n.property (h ▸ hx)
        have h2 : l ≠ n.val := fun h ↦ n.property (h ▸ hl)
        simp [h1, h2]
      · exact Or.inr ⟨x, hx, rfl⟩
    · refine (hc.image (coords L ∘ ι)).mono ?_
      rintro _ ⟨x, rfl⟩
      exact ⟨x, fun hx ↦ hne ⟨x, hx⟩, rfl⟩
  have : Countable (coords L).range := by
    have hle : (coords L).range ≤ Subgroup.closure (range (coords L ∘ ι)) := by
      rintro _ ⟨g, rfl⟩
      rw [FreeAbelianTopGroup.eq_prod_ι g, map_prod]
      refine _root_.prod_mem fun x _ ↦ ?_
      rw [map_zpow]
      exact Subgroup.zpow_mem _ (Subgroup.subset_closure (mem_range_self x)) _
    have := hr.to_subtype
    have : Countable (FreeGroup ↥(range (coords L ∘ ι))) :=
      Countable.of_equiv (Quot _) (Equiv.refl _)
    have : Countable (Subgroup.closure (range (coords L ∘ ι))) := by
      have h := FreeGroup.range_lift_eq_closure (f := (Subtype.val : ↥(range (coords L ∘ ι)) → _))
      rw [Subtype.range_coe] at h
      rw [← h]
      exact (FreeGroup.lift (Subtype.val : ↥(range (coords L ∘ ι))
        → _)).rangeRestrict_surjective.countable
    exact (Subgroup.inclusion_injective hle).countable
  exact (QuotientGroup.quotientKerEquivRange (coords L)).injective.countable

theorem secondCountable_of_isCompact {Q : Type} [TopologicalSpace Q] [Countable Q] [T2Space Q]
    {C : Set Q} (hC : IsCompact C) : SecondCountableTopology C := by
  have := isCompact_iff_compactSpace.1 hC
  exact secondCountableTopology_of_countable_of_locallyCompact_of_t2

/-- The endomorphism that sends `x ∈ L` to `x - l` and the other generators to zero. -/
private noncomputable def retr (L : Set K) (l : K) : FreeAbelianTopGroup K →*
    FreeAbelianTopGroup K :=
  open Classical in FreeAbelianTopGroup.lift fun x ↦ if x ∈ L then ι x / ι l else 1

omit [TopologicalSpace K] in
private theorem coeff_eq (L : Set K) (n : ↥Lᶜ) (g : FreeAbelianTopGroup K) :
    Multiplicative.ofAdd (FreeAbelianTopGroup.coefficients g n.val) = (coords L g).2 n := by
  classical
  have h : (AddMonoidHom.toMultiplicative (Finsupp.applyAddHom (M := ℤ) n.val)).comp
      (FreeAbelianTopGroup.toFinsupp (X := K)).toMonoidHom =
      ((Pi.evalMonoidHom _ n).comp (MonoidHom.snd _ _)).comp (coords L) := by
    refine FreeAbelianTopGroup.hom_ext fun x ↦ ?_
    simp only [MonoidHom.comp_apply, coords, FreeAbelianTopGroup.lift_ι]
    change Multiplicative.ofAdd ((Finsupp.single x (1 : ℤ)) n.val) = _
    rw [Finsupp.single_apply]
    simp only [MonoidHom.coe_snd, Pi.evalMonoidHom_apply]
    split <;> rfl
  exact DFunLike.congr_fun h g

omit [TopologicalSpace K] in
private theorem sum_eq (L : Set K) (g : FreeAbelianTopGroup K) :
    (coords L g).1 = Multiplicative.ofAdd (∑ x ∈ (FreeAbelianTopGroup.coefficients g).support,
      FreeAbelianTopGroup.coefficients g x) := by
  conv_lhs => rw [FreeAbelianTopGroup.eq_prod_ι g, map_prod, Prod.fst_prod]
  rw [ofAdd_sum]
  refine Finset.prod_congr rfl fun x _ ↦ ?_
  rw [map_zpow, coords, FreeAbelianTopGroup.lift_ι, Prod.pow_fst, ← ofAdd_zsmul, smul_eq_mul,
    mul_one]

omit [TopologicalSpace K] in
private theorem retr_eq {L : Set K} (l : K) {g : FreeAbelianTopGroup K} (hg : g ∈ kernel L) :
    retr L l g = g := by
  classical
  have hg' : coords L g = 1 := hg
  have hs : ∀ x ∈ (FreeAbelianTopGroup.coefficients g).support, x ∈ L := fun x hx ↦ by
    by_contra hxL
    have h := coeff_eq L ⟨x, hxL⟩ g
    rw [hg'] at h
    exact Finsupp.mem_support_iff.1 hx (Multiplicative.ofAdd.injective h)
  have h0 := sum_eq L g
  rw [hg'] at h0
  have h0' := (Multiplicative.ofAdd.injective h0).symm
  conv_lhs => rw [FreeAbelianTopGroup.eq_prod_ι g]
  conv_rhs => rw [FreeAbelianTopGroup.eq_prod_ι g]
  rw [map_prod]
  have : ∀ x ∈ (FreeAbelianTopGroup.coefficients g).support,
      retr L l (ι x ^ FreeAbelianTopGroup.coefficients g x) =
      ι x ^ FreeAbelianTopGroup.coefficients g x / ι l ^ FreeAbelianTopGroup.coefficients g x :=
    fun x hx ↦ by rw [map_zpow, retr, FreeAbelianTopGroup.lift_ι, ite_eq_left (hs x hx), div_zpow]
  rw [Finset.prod_congr rfl this, Finset.prod_div_distrib]
  have h1 : ∏ x ∈ (FreeAbelianTopGroup.coefficients g).support,
      ι l ^ FreeAbelianTopGroup.coefficients g x = 1 := by
    have h2 := map_sum (zpowersHom _ (ι l)).toAdditiveRight (FreeAbelianTopGroup.coefficients g)
      (FreeAbelianTopGroup.coefficients g).support
    rw [h0', map_zero] at h2
    exact h2.symm
  rw [h1, div_one]

/-- The product of `m` differences of generators. -/
noncomputable def diffs (L : Set K) (m : ℕ) (p : Fin m → L × L) : FreeAbelianTopGroup K :=
  ∏ i, ι (p i).1.val / ι (p i).2.val

theorem continuous_diffs (L : Set K) (m : ℕ) : Continuous (diffs L m) := by
  refine continuous_finsetProd _ fun i _ ↦ ?_
  have h1 : Continuous fun p : Fin m → L × L ↦ ι (p i).1.val :=
    FreeAbelianTopGroup.continuous_ι.comp
      (continuous_subtypeVal.comp (continuous_fst.comp (continuous_apply i)))
  have h2 : Continuous fun p : Fin m → L × L ↦ ι (p i).2.val :=
    FreeAbelianTopGroup.continuous_ι.comp
      (continuous_subtypeVal.comp (continuous_snd.comp (continuous_apply i)))
  exact h1.div' h2

omit [TopologicalSpace K] in
private theorem mem_range_diffs {L : Set K} (l : L) {g : FreeAbelianTopGroup K}
    (hg : g ∈ kernel L) {m : ℕ} (hm : g ∈ MarkovFree.wordStage ι m) :
    g ∈ range (diffs L m) := by
  classical
  obtain ⟨f, hf⟩ := Set.mem_pow.1 hm
  have h : ∀ s : ↥(insert (1 : FreeAbelianTopGroup K) (range ι ∪ (range ι)⁻¹)),
      ∃ p : L × L, retr L l.val s.val = ι p.1.val / ι p.2.val := by
    have hx : ∀ x : K, ∃ p : L × L, retr L l.val (ι x) = ι p.1.val / ι p.2.val := fun x ↦ by
      by_cases hx : x ∈ L
      · exact ⟨(⟨x, hx⟩, l), by rw [retr, FreeAbelianTopGroup.lift_ι, ite_eq_left hx]⟩
      · exact ⟨(l, l), by rw [retr, FreeAbelianTopGroup.lift_ι, ite_eq_right hx, div_self']⟩
    rintro ⟨s, rfl | ⟨x, rfl⟩ | ⟨x, hs⟩⟩
    · exact ⟨(l, l), by rw [map_one, div_self']⟩
    · exact hx x
    · obtain ⟨p, hp⟩ := hx x
      refine ⟨(p.2, p.1), ?_⟩
      have : s = (ι x)⁻¹ := by rw [hs, inv_inv]
      change retr L l.val s = _
      rw [this, map_inv, hp, inv_div]
  choose p hp using h
  refine ⟨fun i ↦ p (f i), ?_⟩
  rw [← retr_eq l.val hg, ← hf, List.prod_ofFn, map_prod]
  exact Finset.prod_congr rfl fun i _ ↦ (hp (f i)).symm

/-- A compact subset of `kernel L` is a continuous image of a closed subset of a finite power of
`L × L`. -/
theorem exists_surjection [CompactSpace K] [T2Space K] [TotallySeparatedSpace K] {L : Set K}
    (l : L) {C : Set (kernel L : Set (FreeAbelianTopGroup K))} (hC : IsCompact C) :
    ∃ (m : ℕ) (D : Set (Fin m → L × L)), IsClosed D ∧
      ∃ f : D → C, Continuous f ∧ Surjective f := by
  have hC' : IsCompact (Subtype.val '' C) := hC.image continuous_subtypeVal
  obtain ⟨m, hm⟩ := FreeAbelianTopGroup.isCompact_subset_wordStage hC'
  refine ⟨m, diffs L m ⁻¹' (Subtype.val '' C), hC'.isClosed.preimage (continuous_diffs L m), ?_⟩
  have hk : ∀ p : ↥(diffs L m ⁻¹' (Subtype.val '' C)), diffs L m p.val ∈ kernel L := by
    rintro ⟨p, c, hc, h⟩
    exact h ▸ c.property
  refine ⟨fun p ↦ ⟨⟨diffs L m p.val, hk p⟩, ?_⟩, ?_, ?_⟩
  · obtain ⟨p, c, hc, h⟩ := p
    have : (⟨diffs L m p, hk ⟨p, c, hc, h⟩⟩ : ↥(kernel L : Set (FreeAbelianTopGroup K))) = c :=
      Subtype.ext h.symm
    rwa [this]
  · exact (((continuous_diffs L m).comp continuous_subtypeVal).subtype_mk _).subtype_mk _
  · rintro ⟨c, hc⟩
    obtain ⟨p, hp⟩ := mem_range_diffs l c.property (hm ⟨c, hc, rfl⟩)
    exact ⟨⟨p, c, hc, hp.symm⟩, Subtype.ext (Subtype.ext hp)⟩

end TopologyByExample.OpenProblems.Resolved.ThreeSpaceKernel
