/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.UniformLevels
public import TopologyByExample.Theorems.ParameterizedHL.MadLevels
public import TopologyByExample.Theorems.CompactTraceSelection
public import TopologyByExample.Spaces.MADPsiSpace
import Mathlib.Data.Nat.Nth

/-!
# Simultaneous subsequential limits of the successful indices in a Mrówka space

In every infinite MAD family space, every colouring has one
input for which the successes have at least the almost disjointness number
of distinct subsequential limits. Each such limit is an added point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set Filter Topology Cardinal PsiSpace CoverGames
open OpenProblems.Solutions.TbeOp0201 CardinalCharacteristics

variable {𝒜 : Set (Set ℕ)} {S : Set ℕ}

private theorem fin_union {α : Type} (I : Set (Set ℕ))
    (he : ∅ ∈ I) (hu : ∀ s ∈ I, ∀ t ∈ I, s ∪ t ∈ I)
    (f : α → Set ℕ) (F : Finset α) (hf : ∀ a ∈ F, f a ∈ I) : (⋃ a ∈ F, f a) ∈ I := by
  classical
  induction F using Finset.induction_on with
  | empty => simpa using he
  | @insert a F ha ih =>
    rw [Finset.set_biUnion_insert]
    exact hu _ (hf _ (Finset.mem_insert_self _ _)) _
      (ih fun b hb ↦ hf b (Finset.mem_insert_of_mem hb))

/-- Compact traces of the sequence of isolated points are exactly the sets
covered modulo finite by finitely many members of the family. -/
theorem psi_compact_iff :
    S ∈ compactTraces (nat : ℕ → PsiSpace 𝒜) ↔ InIdeal 𝒜 S := by
  classical
  constructor
  · rintro ⟨K, hk, hs⟩
    let U : PsiSpace 𝒜 → Set (PsiSpace 𝒜)
      | .nat n => {nat n}
      | .point A => basic A ∅
    have ho (x) : IsOpen (U x) := by
      cases x with
      | nat n => exact isOpen_singleton_nat n
      | point A => exact isOpen_basic A ∅
    have hmem (x) : x ∈ U x := by
      cases x with
      | nat n => exact rfl
      | point A => exact mem_basic A ∅
    have hi (x) : InIdeal 𝒜 (nat ⁻¹' U x) := by
      cases x with
      | nat n => exact inIdeal_of_finite ((finite_singleton n).subset fun _ hx ↦ nat.inj hx)
      | point A => exact (inIdeal_of_mem A.property).mono fun _ hx ↦ (inl_mem_basic_iff.mp hx).1
    obtain ⟨F, hf⟩ := hk.elim_finite_subcover U ho (fun x _ ↦ mem_iUnion.mpr ⟨x, hmem x⟩)
    have hu := fin_union {T | InIdeal 𝒜 T} (inIdeal_of_finite finite_empty)
      (fun _ h _ h' ↦ InIdeal.union h h') (fun x ↦ nat ⁻¹' U x) F (fun x _ ↦ hi x)
    apply InIdeal.mono hu
    intro n hn
    obtain ⟨x, h'⟩ := mem_iUnion.mp (hf (hs (mem_image_of_mem _ hn)))
    obtain ⟨hx, hxn⟩ := mem_iUnion.mp h'
    exact mem_biUnion hx hxn
  · rintro ⟨F, hf, hr⟩
    have hu : (⋃ A ∈ F, A) ∈ compactTraces (nat : ℕ → PsiSpace 𝒜) := by
      refine fin_union _ (compactTraces.finite _ finite_empty)
        (fun _ h _ h' ↦ compactTraces.union h h') (fun A ↦ A) F ?_
      intro A ha
      refine ⟨_, isCompact_basic (⟨A, hf ha⟩ : 𝒜) ∅, ?_⟩
      rintro _ ⟨n, hn, rfl⟩
      exact inl_mem_basic_iff.mpr ⟨hn, Finset.notMem_empty n⟩
    apply compactTraces.mono _ (compactTraces.union hu (compactTraces.finite _ hr))
    intro n hn
    exact (em (n ∈ ⋃ A ∈ F, A)).imp_right (And.intro hn)

/-- Each positive set meets at least the almost disjointness number of
members of a maximal almost disjoint family in infinite sets. -/
theorem card_mad_traces (hm : IsMADFamily 𝒜) (hs : ¬ InIdeal 𝒜 S) :
    almostDisjointNumber ≤ #{M ∈ 𝒜 | (M ∩ S).Infinite} := by
  classical
  let f := Nat.nth (· ∈ S)
  have hi := infinite_of_not_inIdeal hs
  have hinj : Function.Injective f := (Nat.nth_strictMono hi).injective
  have hr : range f = S := Nat.range_nth_of_infinite hi
  let T := {M ∈ 𝒜 | (M ∩ S).Infinite}
  let t (M : Set ℕ) := f ⁻¹' M
  have ht (M : Set ℕ) (hM : M ∈ T) : (t M).Infinite :=
    Set.Infinite.preimage' (by rw [hr]; exact hM.2)
  have had {M N : Set ℕ} (hM : M ∈ T) (hN : N ∈ T) (hne : M ≠ N) :
      (t M ∩ t N).Finite :=
    Set.Finite.preimage hinj.injOn (hm.2.1.2 M hM.1 N hN.1 hne)
  have htinj : InjOn t T := by
    intro M hM N hN he
    by_contra hne
    exact ht M hM ((had hM hN hne).subset (fun _ hx ↦ ⟨hx, he ▸ hx⟩))
  have hmad : IsMADFamily (t '' T) := by
    refine ⟨(mad_infinite_options hm hs).image htinj, ⟨?_, ?_⟩, ?_⟩
    · rintro _ ⟨M, hM, rfl⟩
      exact ht _ hM
    · rintro _ ⟨M, hM, rfl⟩ _ ⟨N, hN, rfl⟩ hne
      exact had hM hN (fun he ↦ hne (congrArg _ he))
    intro ℬ hb he
    apply Subset.antisymm _ he
    intro X hx
    obtain ⟨M, hM, hxM⟩ := mad_exists_infinite_inter hm ((hb.1 _ hx).image hinj.injOn)
    have hmt : M ∈ T := by
      refine ⟨hM, ?_⟩
      apply hxM.mono
      intro x h
      exact ⟨h.2, hr ▸ image_subset_range _ _ h.1⟩
    have htM : t M ∈ t '' T := mem_image_of_mem _ hmt
    by_contra hn
    have hne : X ≠ t M := fun h ↦ hn (h ▸ htM)
    apply hxM
    apply (Set.Finite.image f (hb.2 X hx _ (he htM) hne : (X ∩ t M).Finite)).subset
    rintro _ ⟨⟨n, hn, rfl⟩, h⟩
    exact ⟨n, ⟨hn, h⟩, rfl⟩
  exact (almostDisjointNumber_le_of_witness hmad).trans mk_image_le

/-- Added points that are limits of increasing subsequences of isolated
points with indices in the given set. -/
def psiLimits (𝒜 : Set (Set ℕ)) (S : Set ℕ) : Set (PsiSpace 𝒜) :=
  {p ∈ addedPoints | ∃ a : ℕ → ℕ, StrictMono a ∧ range a ⊆ S ∧
    Tendsto (fun n ↦ nat (a n)) atTop (𝓝 p)}

/-- An infinite intersection with a member gives convergence to its point. -/
theorem mem_psiLimits (M : 𝒜) (h : (M.val ∩ S).Infinite) :
    point M ∈ psiLimits 𝒜 S := by
  let a := Nat.nth (· ∈ M.val ∩ S)
  have ha : StrictMono a := Nat.nth_strictMono h
  have hr : range a = M.val ∩ S := Nat.range_nth_of_infinite h
  refine ⟨mem_range_self _, a, ha, hr.subset.trans inter_subset_right, ?_⟩
  apply tendsto_def.mpr
  intro V hv
  obtain ⟨F, hf⟩ := mem_nhds_point_iff.mp hv
  obtain ⟨N, hn⟩ := F.finite_toSet.bddAbove
  filter_upwards [ha.tendsto_atTop.eventually (eventually_gt_atTop N)] with i hi
  exact hf (inl_mem_basic_iff.mpr ⟨(hr.subset (mem_range_self i)).1, fun h' ↦ hi.not_ge (hn h')⟩)

/-- Every infinite set of isolated points has a subsequence converging
to an added point. -/
theorem psiLimits_nonempty (hm : IsMADFamily 𝒜) (hs : S.Infinite) :
    (psiLimits 𝒜 S).Nonempty := by
  obtain ⟨M, hM, hi⟩ := mad_exists_infinite_inter hm hs
  exact ⟨_, mem_psiLimits ⟨M, hM⟩ (by rwa [inter_comm] at hi)⟩

/-- At least the almost disjointness number of distinct added points
occur as subsequential limits of a positive set. -/
theorem card_psiLimits (hm : IsMADFamily 𝒜) (hs : ¬ InIdeal 𝒜 S) :
    almostDisjointNumber ≤ #(psiLimits 𝒜 S) := by
  refine (card_mad_traces hm hs).trans (mk_le_of_injective
    (f := fun M : {M ∈ 𝒜 | (M ∩ S).Infinite} ↦
      (⟨_, mem_psiLimits (S := S) (⟨M.val, M.property.1⟩ : 𝒜) M.property.2⟩ : psiLimits 𝒜 S)) ?_)
  intro M N he
  have he' : (⟨M.val, M.property.1⟩ : 𝒜) = ⟨N.val, N.property.1⟩ :=
    point.inj (congrArg Subtype.val he)
  exact Subtype.ext (congrArg (fun x : 𝒜 ↦ x.val) he')

/-- A limit on the selected isolated points forces the same value at
every one of their subsequential limits, for every parameter. -/
theorem common_fibre {X K : Type*} [TopologicalSpace K] [T2Space K]
    {P : Set X} (F : X → PsiSpace 𝒜 → K) (v : X → K) (hc : ∀ x ∈ P, Continuous (F x))
    (hl : ∀ x ∈ P, Tendsto (fun k ↦ F x (nat k)) (atTop ⊓ 𝓟 S) (𝓝 (v x))) :
    ∀ p ∈ psiLimits 𝒜 S, ∀ x ∈ P, F x p = v x := by
  rintro p ⟨_, a, ha, hr, ht⟩ x hx
  have h : Tendsto a atTop (atTop ⊓ 𝓟 S) :=
    tendsto_inf.mpr ⟨ha.tendsto_atTop, tendsto_principal.mpr
      (Eventually.of_forall fun i ↦ hr (mem_range_self i))⟩
  exact tendsto_nhds_unique (((hc x hx).tendsto p).comp ht) ((hl x hx).comp h)

/-- In every infinite MAD family space, any finite product colouring
and compactly unbounded reservoir admit an input
whose successful indices have at least the almost disjointness number of
subsequential limits. The whole sequence of isolated points is eligible. -/
theorem psi_hits (hm : IsMADFamily 𝒜) :
    T2Space (PsiSpace 𝒜) ∧
      PseudocompactSpace (PsiSpace 𝒜) ∧ Set.univ ∉ compactTraces (nat : ℕ → PsiSpace 𝒜) ∧
      ∀ (d : ℕ) (D : Type) [Finite D] [Nonempty D] (g : Colouring d D)
        (S : Set ℕ), S ∉ compactTraces (nat : ℕ → PsiSpace 𝒜) →
        ∃ B ⊆ S, B.Infinite ∧ ∃ e P, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
          hits g P e B ∉ compactTraces (nat : ℕ → PsiSpace 𝒜) ∧
          almostDisjointNumber ≤ #(psiLimits 𝒜 (hits g P e B)) := by
  have hpair : 𝒜.Pairwise fun M N ↦ (M ∩ N).Finite :=
    fun M hM N hN ↦ hm.2.1.2 M hM N hN
  have hmax : IsMaximalAlmostDisjointFamily 𝒜 := by
    refine ⟨⟨hm.2.1.1, hpair⟩, fun Y hy ↦ ?_⟩
    obtain ⟨M, hM, ht⟩ := mad_exists_infinite_inter hm hy
    exact ⟨M, hM, by rwa [inter_comm]⟩
  refine ⟨PsiSpace.t2Space hpair, PsiSpace.pseudocompactSpace hmax,
    fun h ↦ mad_not_inIdeal_univ hm (psi_compact_iff.mp h), ?_⟩
  intro d D _ _ g S hs
  obtain ⟨A, ha, _, e, P, hP, hsel, T, _, ht, θ, hθ⟩ :=
    (diagonal_of_ad (mad_pairwiseAD hm)).prescribed_hits (S := S)
      (fun h ↦ hs (psi_compact_iff.mpr h)) g
  have hit := hθ.hits T Subset.rfl
  have hsi : T ⊆ θ T := hit.symm.subset.trans (hsel.sub _)
  refine ⟨θ T, (hθ.within T Subset.rfl).trans ha, (infinite_of_not_inIdeal ht).mono hsi,
    e, P, hP, ?_⟩
  rw [hit]
  exact ⟨fun h ↦ ht (psi_compact_iff.mp h), card_psiLimits hm ht⟩

/-- On every infinite MAD family space, any family of
continuous maps to a separable metric space, parametrised in a Borel way
at the isolated points, has a common fibre of size at least the almost
disjointness number after restriction to a perfect product. -/
theorem psi_common_fibre (hm : IsMADFamily 𝒜) :
    ∀ (d : ℕ) (K : Type*) [MetricSpace K] [SecondCountableTopology K]
        [MeasurableSpace K] [BorelSpace K] (F : (Fin d → Path) → PsiSpace 𝒜 → K),
        (∀ x, Continuous (F x)) → (∀ n, Measurable (fun x ↦ F x (nat n))) →
        ∀ S ∉ compactTraces (nat : ℕ → PsiSpace 𝒜),
        ∃ A ⊆ S, A ∉ compactTraces (nat : ℕ → PsiSpace 𝒜) ∧
          almostDisjointNumber ≤ #(psiLimits 𝒜 A) ∧
          ∃ P : Fin d → Set Path, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
          ∃ v, TendstoUniformlyOn (fun n x ↦ F x (nat n)) v (atTop ⊓ 𝓟 A) {x | ∀ j, x j ∈ P j} ∧
            ∀ p ∈ psiLimits 𝒜 A, ∀ x, (∀ j, x j ∈ P j) → F x p = v x := by
  intro d K _ _ _ _ F hc hf S hs
  let f (n : ℕ) (x : Fin d → Path) := F x (nat n)
  have hsub (x) (A : Set ℕ) (_ : A ⊆ S) (hi : A.Infinite) :
      ∃ (v : K) (a : ℕ → ℕ), StrictMono a ∧ range a ⊆ A ∧
        Tendsto (fun m ↦ f (a m) x) atTop (𝓝 v) := by
    obtain ⟨p, _, a, ha, hr, ht⟩ := psiLimits_nonempty hm hi
    exact ⟨F x p, a, ha, hr, ((hc x).tendsto p).comp ht⟩
  obtain ⟨A, ha, hA, P, hP, v, hv⟩ :=
    (diagonal_of_ad (mad_pairwiseAD hm)).uniform_levels (S := S)
      (fun h ↦ hs (psi_compact_iff.mpr h)) f
      (fun _ j k ↦ (((hf j).dist (hf k)) isOpen_Iio.measurableSet).baireMeasurableSet) hsub
  exact ⟨A, ha, fun h ↦ hA (psi_compact_iff.mp h), card_psiLimits hm hA, P, hP, v, hv,
    common_fibre (P := {x | ∀ j, x j ∈ P j}) F v (fun x _ ↦ hc x) (fun _ hx ↦ hv.tendsto_at hx)⟩

/-- The space definition and the cardinal invariant use equivalent
formulations of maximality, with infinitude required by the latter. -/
theorem mad_of_maximal (hi : 𝒜.Infinite) (hm : IsMaximalAlmostDisjointFamily 𝒜) :
    IsMADFamily 𝒜 := by
  refine ⟨hi, ⟨hm.infinite_members, fun _ hx _ hy hne ↦ hm.finite_inter hx hy hne⟩, ?_⟩
  intro ℬ hb hs
  apply Subset.antisymm _ hs
  intro X hx
  obtain ⟨M, hM, he⟩ := hm.meets_infinite X (hb.1 X hx)
  by_contra hn
  exact he (hb.2 M (hs hM) X hx (fun h ↦ hn (h ▸ hM)))

/-- On the project's fixed Mrówka space a perfect rectangle of parameter
values gives simultaneous agreement on a large closed discrete set. -/
theorem madPsiSpace_common_fibre {d : ℕ} {K : Type*} [MetricSpace K] [SecondCountableTopology K]
    [MeasurableSpace K] [BorelSpace K] (F : (Fin d → Path) → MADPsiSpace → K)
    (hc : ∀ x, Continuous (F x)) (hf : ∀ n, Measurable (fun x ↦ F x (nat n))) :
    ∃ P : Fin d → Set Path, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
      ∃ L : Set MADPsiSpace, L ⊆ addedPoints ∧ IsClosed L ∧ IsDiscrete L ∧
        almostDisjointNumber ≤ #L ∧ ∃ v : (Fin d → Path) → K,
        ∀ p ∈ L, ∀ x, (∀ j, x j ∈ P j) → F x p = v x := by
  have hm := mad_of_maximal infinite_infiniteMADFamily maximal_infiniteMADFamily
  obtain ⟨A, _, _, hl, P, hp, v, _, hv⟩ := psi_common_fibre hm d K F hc hf Set.univ
    (fun h ↦ mad_not_inIdeal_univ hm (psi_compact_iff.mp h))
  let L := psiLimits infiniteMADFamily A
  have hsub : L ⊆ addedPoints := fun _ h ↦ h.1
  have hd : IsDiscrete (addedPoints (𝒜 := infiniteMADFamily)) :=
    isDiscrete_iff_discreteTopology.mpr inferInstance
  refine ⟨P, hp, L, hsub, ?_, hd.mono hsub, hl, v, hv⟩
  have hL : point '' (point ⁻¹' L) = L :=
    image_preimage_eq_of_subset hsub
  exact hL ▸ isClosed_image_point (point ⁻¹' L)

end TopologyByExample.ParameterizedHL
