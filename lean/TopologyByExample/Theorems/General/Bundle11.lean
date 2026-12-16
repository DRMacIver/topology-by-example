/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

import Mathlib.SetTheory.Cardinal.Cofinality.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Sequences
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.General.Bundle12
import all TopologyByExample.Spaces.General.Bundle12
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.HomeomorphismGroupCore
import all TopologyByExample.Theorems.OrderAndOrdinal.Bundle03
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Theorems.General.Bundle11`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.InverseLimitConjugacy
section _Consolidated_001

/-!
# Changing the coordinate models of an inverse limit

Coordinate homeomorphisms intertwining the bonding maps induce an actual
homeomorphism between the two inverse limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

namespace TopologyByExample.SequentialInverseLimit

variable {X Y : ℕ → Type*} [∀ n, TopologicalSpace (X n)] [∀ n, TopologicalSpace (Y n)]

/-- Coordinate conjugacies give a homeomorphism of sequential inverse limits. -/
def homeomorphOfConjugacy (f : ∀ n, C(X (n + 1), X n)) (g : ∀ n, C(Y (n + 1), Y n))
    (e : ∀ n, X n ≃ₜ Y n) (he : ∀ n x, g n (e (n + 1) x) = e n (f n x)) :
    Limit f ≃ₜ Limit g where
  toFun x := ⟨fun n ↦ e n (x.val n), fun n ↦ (he n _).trans (congrArg (e n) (x.property n))⟩
  invFun y := ⟨fun n ↦ (e n).symm (y.val n), fun n ↦ by
    apply (e n).injective
    rw [← he n, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]
    exact y.property n⟩
  left_inv x := by
    apply Subtype.ext
    funext n
    exact (e n).symm_apply_apply (x.val n)
  right_inv y := by
    apply Subtype.ext
    funext n
    exact (e n).apply_symm_apply (y.val n)
  continuous_toFun := (continuous_pi fun n ↦
    (e n).continuous.comp (projection f n).continuous).subtype_mk _
  continuous_invFun := (continuous_pi fun n ↦
    (e n).symm.continuous.comp (projection g n).continuous).subtype_mk _

/-- Conjugate the bonding maps by specified coordinate homeomorphisms. -/
def conjugateBonding (f : ∀ n, C(X (n + 1), X n)) (e : ∀ n, X n ≃ₜ Y n) (n : ℕ) :
    C(Y (n + 1), Y n) :=
  (e n).toContinuousMap.comp ((f n).comp (e (n + 1)).symm.toContinuousMap)

/-- The conjugated bonding maps satisfy the intertwining equation. -/
theorem conjugateBonding_apply (f : ∀ n, C(X (n + 1), X n)) (e : ∀ n, X n ≃ₜ Y n)
    (n : ℕ) (x : X (n + 1)) : conjugateBonding f e n (e (n + 1) x) = e n (f n x) := by
  simp only [conjugateBonding, ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap,
    Homeomorph.symm_apply_apply]

/-- Conjugating onto bonding maps keeps them onto. -/
theorem surjective_conjugateBonding (f : ∀ n, C(X (n + 1), X n))
    (e : ∀ n, X n ≃ₜ Y n) (hf : ∀ n, Function.Surjective (f n)) (n : ℕ) :
    Function.Surjective (conjugateBonding f e n) :=
  (e n).surjective.comp ((hf n).comp (e (n + 1)).symm.surjective)

end TopologyByExample.SequentialInverseLimit

end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SmallTranslations
section _Consolidated_002

/-!
# Infinite order from small translations

Consider a nondiscrete first-countable totally separated topological group. Inside any
nonempty clopen set, a small translation can swap two clopen pieces while fixing a prescribed
finite set. Applying such swaps successively delays a point's first return for as many steps
as desired. We control the displacement of the entire map at each step.

On disjoint clopen sets use longer and longer delays and let the displacement tend to the
identity. The resulting piecewise map and its inverse are continuous even where the sets
accumulate. The map has infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

open OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] [Group X] [IsTopologicalGroup X]

private theorem other_point (hd : ¬DiscreteTopology X) (p : X)
    {V : Set X} (hv : V ∈ 𝓝 p) : ∃ q ∈ V, q ≠ p := by
  by_contra! h
  apply hd
  apply (MulAction.IsPretransitive.discreteTopology_iff X p).mpr
  exact isOpen_iff_mem_nhds.mpr (by
    rintro _ rfl
    exact mem_of_superset hv fun q hq ↦ h q hq)

private theorem pieces [TotallySeparatedSpace X] (hd : ¬DiscreteTopology X) :
    ∃ U : ℕ → Set X, Pairwise (Disjoint on U) ∧ ∀ n, IsClopen (U n) ∧ (U n).Nonempty := by
  let C := {S : Set X // IsClopen S ∧ (1 : X) ∈ S}
  have step (S : C) : ∃ T : C, T.val ⊆ S.val ∧ (S.val \ T.val).Nonempty := by
    obtain ⟨q, hq, hne⟩ := other_point hd 1 (S.property.1.isOpen.mem_nhds S.property.2)
    obtain ⟨A, ha, h1a, hqa⟩ := exists_isClopen_of_totally_separated hne.symm
    exact ⟨⟨S.val ∩ A, S.property.1.inter ha, S.property.2, h1a⟩, inter_subset_left,
      q, hq, fun h ↦ hqa h.2⟩
  choose shrink hsub hne using step
  let W : ℕ → C := Nat.rec ⟨univ, isClopen_univ, mem_univ _⟩ fun _ ↦ shrink
  have ha : Antitone (fun n ↦ (W n).val) := antitone_nat_of_succ_le fun n ↦ hsub (W n)
  let U (n : ℕ) := (W n).val \ (W (n + 1)).val
  have sep {i j : ℕ} (h : i < j) : Disjoint (U i) (U j) :=
    disjoint_left.mpr fun _ hi hj ↦ hi.2 (ha (Nat.succ_le_of_lt h) hj.1)
  exact ⟨U, fun i j hij ↦ (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm),
    fun n ↦ ⟨(W n).property.1.inter (W (n + 1)).property.1.compl, hne (W n)⟩⟩

private theorem small_swap [TotallySeparatedSpace X] (hd : ¬DiscreteTopology X)
    (p : X) {U : Set X} (hu : IsClopen U) (hp : p ∈ U) {V : Set X} (hv : V ∈ 𝓝 1) :
    ∃ k : X ≃ₜ X, k p ≠ p ∧ (∀ x, x ∉ U → k x = x) ∧ ∀ x, k x / x ∈ V := by
  have hright : Continuous (fun q : X ↦ q / p) := by simp only [div_eq_mul_inv]; fun_prop
  have hleft : Continuous (fun q : X ↦ p / q) := by simp only [div_eq_mul_inv]; fun_prop
  obtain ⟨q, ⟨hq, hqp, hpq⟩, hne⟩ := other_point hd p (inter_mem (hu.isOpen.mem_nhds hp)
    (inter_mem (hright.continuousAt (by simpa using hv))
      (hleft.continuousAt (by simpa using hv))))
  let τ := Homeomorph.mulLeft (q / p)
  have hτ : τ p = q := div_mul_cancel _ _
  obtain ⟨A, ha, hpa, hqa⟩ := exists_isClopen_of_totally_separated hne.symm
  let B := U ∩ A ∩ τ ⁻¹' (U ∩ Aᶜ)
  have hb : IsClopen B := (hu.inter ha).inter ((hu.inter ha.compl).preimage τ.continuous)
  have hpb : p ∈ B := ⟨⟨hp, hpa⟩, show τ p ∈ U ∩ Aᶜ by rw [hτ]; exact ⟨hq, hqa⟩⟩
  have hdis : ∀ z ∈ B, τ z ∉ B := fun _ hz hz' ↦ hz.2.2 hz'.1.2
  refine ⟨clopenSwap τ B hb hdis, ?_, ?_, ?_⟩
  · rw [clopenSwap_apply_of_mem _ _ _ _ hpb, hτ]
    exact hne
  · intro z hz
    apply clopenSwap_apply_of_not_mem
    · exact fun h ↦ hz h.1.1
    · exact fun h ↦ hz (τ.apply_symm_apply z ▸ (show τ (τ.symm z) ∈ U from h.2.1))
  · intro z
    by_cases hz : z ∈ B
    · rw [clopenSwap_apply_of_mem _ _ _ _ hz]
      change q / p * z / z ∈ V
      rwa [mul_div_cancel_right]
    by_cases hz' : τ.symm z ∈ B
    · have he : clopenSwap τ B hb hdis z = τ.symm z := by simp [clopenSwap, hz, hz']
      rw [he]
      dsimp only [τ]
      rw [Homeomorph.mulLeft_symm, Homeomorph.coe_mulLeft, mul_div_cancel_right, inv_div]
      exact hpq
    rw [clopenSwap_apply_of_not_mem _ _ _ _ hz hz']
    simpa using mem_of_mem_nhds hv

private theorem small_nonreturn [TotallySeparatedSpace X] (hd : ¬DiscreteTopology X)
    (p : X) {U : Set X} (hu : IsClopen U) (hp : p ∈ U) (n : ℕ)
    {V : Set X} (hv : V ∈ 𝓝 1) :
    ∃ f : X ≃ₜ X, (∀ x, x ∉ U → f x = x) ∧ (∀ x, f x / x ∈ V) ∧
      ∀ i : ℕ, 0 < i → i ≤ n → f^[i] p ≠ p := by
  induction n generalizing V with
  | zero =>
    exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, fun x ↦ by simpa using mem_of_mem_nhds hv,
      fun i hi hi' ↦ by omega⟩
  | succ n ih =>
    obtain ⟨W, hw, hm⟩ := exists_nhds_one_split hv
    obtain ⟨f, hf, hdisp, hn⟩ := ih hw
    by_cases hr : f^[n + 1] p = p
    · have sep (i : Fin n) : ∃ A, IsClopen A ∧ p ∈ A ∧ f^[i.val + 1] p ∉ A :=
        exists_isClopen_of_totally_separated (hn _ (by omega) (by omega)).symm
      choose A ha hpa hno using sep
      let B := U ∩ ⋂ i : Fin n, A i
      have hb : IsClopen B := hu.inter (isClopen_iInter_of_finite ha)
      obtain ⟨k, hk, hfix, hsmall⟩ := small_swap hd p hb ⟨hp, mem_iInter.mpr hpa⟩ hw
      refine ⟨f.trans k, ?_, ?_, ?_⟩
      · intro x hx
        rw [Homeomorph.trans_apply, hf x hx]
        exact hfix x (fun he ↦ hx he.1)
      · intro x
        rw [Homeomorph.trans_apply, ← div_mul_div_cancel _ (f x) x]
        exact hm _ (hsmall _) _ (hdisp _)
      have same (i : ℕ) (hi : i ≤ n) : (f.trans k)^[i] p = f^[i] p := by
        induction i with
        | zero => rfl
        | succ i ih =>
          rw [iterate_succ_apply', ih (by omega), iterate_succ_apply', Homeomorph.trans_apply]
          apply hfix
          intro h
          apply hno ⟨i, by omega⟩
          rw [iterate_succ_apply']
          exact mem_iInter.mp h.2 _
      intro i hi hle
      rcases Nat.eq_or_lt_of_le hle with rfl | hlt
      · rw [iterate_succ_apply', same n le_rfl, Homeomorph.trans_apply,
          ← iterate_succ_apply' (f : X → X) n p, hr]
        exact hk
      · rw [same i (by omega)]
        exact hn i hi (by omega)
    · refine ⟨f, hf, fun x ↦ ?_, fun i hi hle ↦ ?_⟩
      · simpa using hm _ (hdisp x) 1 (mem_of_mem_nhds hw)
      rcases Nat.eq_or_lt_of_le hle with rfl | hlt
      · exact hr
      · exact hn i hi (by omega)

section Patch

variable {U : ℕ → Set X} {f : ℕ → X ≃ₜ X}

private noncomputable def pieceMap (U : ℕ → Set X) (f : ℕ → X ≃ₜ X) (x : X) : X :=
  open Classical in
  if h : ∃ n, x ∈ U n then f h.choose x else x

omit [Group X] [IsTopologicalGroup X] in
private theorem pieceMap_apply (hd : Pairwise (Disjoint on U)) (f : ℕ → X ≃ₜ X)
    {n : ℕ} {x : X} (hx : x ∈ U n) : pieceMap U f x = f n x := by
  have h : ∃ n, x ∈ U n := ⟨n, hx⟩
  have e : h.choose = n := by
    by_contra hn
    exact disjoint_left.mp (hd hn) h.choose_spec hx
  rw [pieceMap, dite_eq_left h, e]

omit [Group X] [IsTopologicalGroup X] in
private theorem maps_piece (hf : ∀ n x, x ∉ U n → f n x = x)
    (n : ℕ) : MapsTo (f n) (U n) (U n) := by
  intro x hx
  by_contra hn
  exact hn (((f n).injective (hf n _ hn)).symm ▸ hx)

omit [Group X] [IsTopologicalGroup X] in
private theorem inverse_pieceMap (hd : Pairwise (Disjoint on U))
    (hf : ∀ n x, x ∉ U n → f n x = x) :
    LeftInverse (pieceMap U fun n ↦ (f n).symm) (pieceMap U f) := by
  intro x
  by_cases h : ∃ n, x ∈ U n
  · obtain ⟨n, hx⟩ := h
    rw [pieceMap_apply hd f hx, pieceMap_apply hd _ (maps_piece hf n hx)]
    exact (f n).symm_apply_apply x
  simp [pieceMap, h]

private theorem continuous_pieceMap (hd : Pairwise (Disjoint on U))
    (ho : ∀ n, IsClopen (U n)) (ht : ∀ V ∈ 𝓝 (1 : X), ∀ᶠ n in atTop, ∀ x, f n x / x ∈ V) :
    Continuous (pieceMap U f) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases h : ∃ n, x ∈ U n
  · obtain ⟨n, hx⟩ := h
    apply (f n).continuous.continuousAt.congr
    filter_upwards [(ho n).isOpen.mem_nhds hx] with y hy
    exact (pieceMap_apply hd f hy).symm
  have hdisp : Tendsto (fun y ↦ pieceMap U f y / y) (𝓝 x) (𝓝 1) := by
    refine tendsto_def.mpr fun V hv ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.mp (ht V hv)
    have head : ∀ᶠ y in 𝓝 x, ∀ n ∈ Iio N, y ∉ U n :=
      (eventually_all_finite (finite_Iio N)).mpr fun n _ ↦
        (ho n).compl.isOpen.mem_nhds (fun hx ↦ h ⟨n, hx⟩)
    filter_upwards [head] with y hy
    change pieceMap U f y / y ∈ V
    by_cases he : ∃ n, y ∈ U n
    · obtain ⟨n, hn⟩ := he
      rw [pieceMap_apply hd f hn]
      exact hN n (le_of_not_gt fun hlt ↦ hy n hlt hn) y
    simpa [pieceMap, he] using mem_of_mem_nhds hv
  have hx : pieceMap U f x = x := by simp [pieceMap, h]
  rw [ContinuousAt, hx]
  simpa using hdisp.mul (tendsto_id : Tendsto (fun y ↦ y) (𝓝 x) (𝓝 x))

private theorem patch (hd : Pairwise (Disjoint on U)) (ho : ∀ n, IsClopen (U n))
    (hf : ∀ n x, x ∉ U n → f n x = x)
    (ht : ∀ V ∈ 𝓝 (1 : X), ∀ᶠ n in atTop, ∀ x, f n x / x ∈ V) :
    ∃ g : X ≃ₜ X, ∀ n, EqOn g (f n) (U n) := by
  have hs : ∀ n x, x ∉ U n → (f n).symm x = x :=
    fun n x hx ↦ (f n).symm_apply_eq.mpr (hf n x hx).symm
  have hts : ∀ V ∈ 𝓝 (1 : X), ∀ᶠ n in atTop, ∀ x, (f n).symm x / x ∈ V := by
    intro V hv
    filter_upwards [ht _ (inv_mem_nhds_one X hv)] with n hn x
    have hmem : (f n ((f n).symm x) / (f n).symm x)⁻¹ ∈ V := hn _
    rwa [inv_div, Homeomorph.apply_symm_apply] at hmem
  exact ⟨{
    toFun := pieceMap U f
    invFun := pieceMap U fun n ↦ (f n).symm
    left_inv := inverse_pieceMap hd hf
    right_inv := inverse_pieceMap hd (f := fun n ↦ (f n).symm) hs
    continuous_toFun := continuous_pieceMap hd ho ht
    continuous_invFun := continuous_pieceMap hd ho (f := fun n ↦ (f n).symm) hts
  }, fun _ _ hx ↦ pieceMap_apply hd f hx⟩

end Patch

/-- A first-countable totally separated topological group with torsion full
homeomorphism group is finite. -/
theorem finite_of_firstCountable_totallySeparated_group_torsion
    [TotallySeparatedSpace X] [FirstCountableTopology X] [TorsionHomeomorphismGroup X] :
    Finite X := by
  suffices DiscreteTopology X from discrete_torsionHomeo_finite
  by_contra hd
  obtain ⟨U, hdis, hU⟩ := pieces hd
  choose p hp using fun n ↦ (hU n).2
  obtain ⟨B, hb⟩ := (𝓝 (1 : X)).exists_antitone_basis
  choose f hf hs hr using fun n ↦ small_nonreturn hd (p n) (hU n).1 (hp n) n (hb.mem n)
  obtain ⟨g, hg⟩ := patch hdis (fun n ↦ (hU n).1) hf fun V hv ↦
    (hb.eventually_subset hv).mono fun n hn x ↦ hn (hs n x)
  obtain ⟨n, hpos, he⟩ := TorsionHomeomorphismGroup.out g
  have same (i : ℕ) : g^[i] (p n) = (f n)^[i] (p n) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact hg n ((maps_piece hf n).iterate i (hp n))
  exact hr n n hpos le_rfl ((same n).symm.trans (congrFun he (p n)))

end TopologyByExample.HomeoGroups

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- A first-countable totally separated space that admits a topological group structure and
whose homeomorphisms all have finite order is finite. -/
theorem finite_of_admitsTopologicalGroupStructure_firstCountable_totallySeparated_torsion
    [AdmitsTopologicalGroupStructure X] [FirstCountableTopology X] [TotallySeparatedSpace X]
    [TorsionHomeomorphismGroup X] : Finite X := by
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact finite_of_firstCountable_totallySeparated_group_torsion

/-- A disconnected strongly 2-homogeneous metrizable space that admits a topological group
structure and whose homeomorphisms all have finite order is finite. -/
theorem finite_of_stronglyTwoHomogeneous_metrizable_torsion_not_connected
    [StronglyTwoHomogeneousSpace X] [MetrizableSpace X] [TorsionHomeomorphismGroup X]
    [AdmitsTopologicalGroupStructure X] (hd : ¬ PreconnectedSpace X) : Finite X := by
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  exact finite_of_admitsTopologicalGroupStructure_firstCountable_totallySeparated_torsion

end TopologyByExample.HomeoGroups

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SolomonVariantLevels
section _Consolidated_003

/-!
# Replacing isolated points by countably many isolated copies

Inside the product of a space with the convergent sequence, keep the isolated stratum
at every finite level and the complementary stratum at infinity. Taking the
ultrafilter limit of the indicators on the finite levels sends clopen sets in
this subspace to clopen sets in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint
namespace TopologyByExample.IsolatedLevels

variable {X : Type*} [TopologicalSpace X]

/-- The level at infinity is the complementary stratum. -/
abbrev Space (D : Set X) := {z : X × OnePoint ℕ // z.2 = ∞ ↔ z.1 ∉ D}

variable (D : Set X)

/-- Projection to the old space. -/
def proj (z : Space D) : X := z.val.1

/-- Projection to the convergent sequence. -/
def level (z : Space D) : OnePoint ℕ := z.val.2

theorem continuous_proj : Continuous (proj D) := continuous_fst.comp continuous_subtypeVal

theorem continuous_level : Continuous (level D) := continuous_snd.comp continuous_subtypeVal

/-- At an ordinary point use the requested copy, at a residual point use the limit copy. -/
noncomputable def sample (x : X) (n : ℕ) : Space D := by
  classical
  exact if h : x ∈ D then ⟨(x,n), by simp [h]⟩ else ⟨(x,∞), by simp [h]⟩

omit [TopologicalSpace X] in
@[simp] theorem proj_sample (x : X) (n : ℕ) : proj D (sample D x n) = x := by
  classical
  by_cases h : x ∈ D <;> simp [proj, sample, h]

/-- A clopen indicator will be evaluated along a free ultrafilter on the isolated copies. -/
noncomputable def trace (C : Set (Space D)) : Set X :=
  {x | {n | sample D x n ∈ C} ∈ Ultrafilter.of (cofinite : Filter ℕ)}

omit [TopologicalSpace X] in
theorem trace_compl (C : Set (Space D)) : trace D Cᶜ = (trace D C)ᶜ := by
  ext x
  change ({n | sample D x n ∈ C}ᶜ ∈ Ultrafilter.of (cofinite : Filter ℕ)) ↔ _
  exact Ultrafilter.compl_mem_iff_notMem

omit [TopologicalSpace X] in
theorem trace_preimage (U : Set X) : trace D (proj D ⁻¹' U) = U := by
  ext x
  have hall : univ ∈ Ultrafilter.of (cofinite : Filter ℕ) := Filter.univ_mem
  by_cases h : x ∈ U <;> simp [trace, h, hall]

omit [TopologicalSpace X] in
theorem trace_mono {C B : Set (Space D)} (h : C ⊆ B) : trace D C ⊆ trace D B :=
  fun _ hx ↦ mem_of_superset hx fun _ hn ↦ h hn

omit [TopologicalSpace X] in
theorem mem_trace_of_notMem {x : X} (hx : x ∉ D) (C : Set (Space D)) :
    x ∈ trace D C ↔ sample D x 0 ∈ C := by
  classical
  have hall : univ ∈ Ultrafilter.of (cofinite : Filter ℕ) := Filter.univ_mem
  by_cases h : (⟨(x,∞), by simp [hx]⟩ : Space D) ∈ C <;> simp [trace, sample, hx, h, hall]

/-- Traces of open sets are open when the ordinary stratum consists of isolated points. -/
theorem isOpen_trace (hD : ∀ x ∈ D, IsOpen ({x} : Set X))
    {C : Set (Space D)} (hC : IsOpen C) : IsOpen (trace D C) := by
  classical
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  by_cases hxD : x ∈ D
  · exact ⟨{x}, singleton_subset_iff.mpr hx, hD x hxD, rfl⟩
  obtain ⟨W, hWo, hWC⟩ := isOpen_induced_iff.mp hC
  have hxC := (mem_trace_of_notMem D hxD C).mp hx
  rw [← hWC] at hxC
  have hxW : (x, (∞ : OnePoint ℕ)) ∈ W := by simpa [sample, hxD] using hxC
  obtain ⟨U, V, hU, hV, hxU, hv, huv⟩ := isOpen_prod_iff.mp hWo _ _ hxW
  refine ⟨U, ?_, hU, hxU⟩
  intro y hy
  have hvlim : Tendsto ((↑) : ℕ → OnePoint ℕ) cofinite (𝓝 ∞) := by
    simpa only [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] using
      (OnePoint.tendsto_coe_infty (X := ℕ))
  have hvf := (Ultrafilter.of_le (cofinite : Filter ℕ)) (hvlim (hV.mem_nhds hv))
  apply mem_of_superset hvf
  intro n hn
  rw [← hWC]
  by_cases hyd : y ∈ D
  · simpa [sample, hyd] using huv (show (y, (n : OnePoint ℕ)) ∈ U ×ˢ V from ⟨hy, hn⟩)
  · simpa [sample, hyd] using huv (show (y, (∞ : OnePoint ℕ)) ∈ U ×ˢ V from ⟨hy, hv⟩)

/-- Both sides of a clopen partition have open trace. -/
theorem isClopen_trace (hD : ∀ x ∈ D, IsOpen ({x} : Set X))
    {C : Set (Space D)} (hC : IsClopen C) : IsClopen (trace D C) :=
  ⟨isOpen_compl_iff.mp (trace_compl D C ▸ isOpen_trace D hD hC.compl.isOpen),
    isOpen_trace D hD hC.isOpen⟩

/-- The original stratum present at coordinate i. -/
def stratum (i : OnePoint ℕ) : Set X := {x | i = ∞ ↔ x ∉ D}

/-- Forget the fixed coordinate of a horizontal level. -/
def down (i : OnePoint ℕ) (z : ↥(level D ⁻¹' {i})) : stratum D i :=
  ⟨proj D z, ⟨fun hi ↦ z.val.property.mp ((show level D z = i from z.property).trans hi),
    fun hx ↦ (show level D z = i from z.property).symm.trans (z.val.property.mpr hx)⟩⟩

/-- Include a point on its specified level. -/
def up (i : OnePoint ℕ) (x : stratum D i) : ↥(level D ⁻¹' {i}) :=
  ⟨⟨(x.val, i), x.property⟩, rfl⟩

/-- Each horizontal level is a copy of its old stratum. -/
def stratumHomeomorph (i : OnePoint ℕ) :
    ↥(level D ⁻¹' {i}) ≃ₜ stratum D i where
  toFun := down D i
  invFun := up D i
  left_inv z := by
    rcases z with ⟨⟨⟨x,j⟩, hj⟩, hj'⟩
    have he : j = i := hj'
    subst j
    rfl
  right_inv _ := rfl
  continuous_toFun := by
    exact ((continuous_proj D).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    exact continuous_subtypeVal.prodMk continuous_const

/-- Countable metacompactness of the two strata suffices because the countably many
horizontal levels are closed. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace D] [CountablyMetacompactSpace ↥(Dᶜ)] :
    CountablyMetacompactSpace (Space D) := by
  classical
  let i : ℕ → OnePoint ℕ := fun n ↦ n.casesOn ∞ fun k ↦ (k : OnePoint ℕ)
  have hs : Function.Surjective i := by
    intro j
    induction j using OnePoint.rec with
    | infty => exact ⟨0, rfl⟩
    | coe k => exact ⟨k+1, rfl⟩
  apply countablyMetacompactSpace_of_countable_closed_cover (fun k ↦ level D ⁻¹' {i k})
    (fun _ ↦ isClosed_singleton.preimage (continuous_level D))
  · exact eq_univ_of_forall fun z ↦ let ⟨n, hn⟩ := hs (level D z); mem_iUnion.mpr ⟨n, hn.symm⟩
  · intro n
    apply (Homeomorph.countablyMetacompactSpace_iff (stratumHomeomorph D (i n))).mpr
    generalize i n = j
    induction j using OnePoint.rec with
    | infty =>
      have he : stratum D (∞ : OnePoint ℕ) = Dᶜ := by ext x; simp [stratum]
      rw [he]
      infer_instance
    | coe k =>
      have he : stratum D (k : OnePoint ℕ) = D := by ext x; simp [stratum]
      rw [he]
      infer_instance

end TopologyByExample.IsolatedLevels

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.StationaryGraphTightness
section _Consolidated_004

/-!
# Obstructions in an uncollapsed stationary fibre

Pressing down gives a point approached by earlier points of the same fibre.
Its uncountable cofinality rules out countable tightness and a countable
intersection of open sets isolating it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.StationaryGraph

open Conj3ScatteredNormalZD StationaryOrdinal

private theorem approach (t : unitInterval) :
    ∃ x : Base, height frame x = t ∧ ∀ a < idx frame x,
      ∃ y : Base, height frame y = t ∧ a < idx frame y ∧ idx frame y < idx frame x := by
  classical
  by_contra hn
  have step (p : frame.levels) : ∃ a < p.val, frame.color p = t →
      ∀ y : Base, height frame y = t → a < idx frame y → ¬idx frame y < p.val := by
    by_cases ht : frame.color p = t
    · have h := not_forall.mp (fun h ↦ hn ⟨⟨p⟩,ht,h⟩)
      obtain ⟨a,ha⟩ := h
      simp only [not_forall, not_exists, not_and] at ha
      exact ⟨a,ha.choose,fun _ ↦ ha.choose_spec⟩
    obtain ⟨a,ha⟩ := frame.below p
    exact ⟨a,ha,fun h ↦ (ht h).elim⟩
  choose cut hcut hs using step
  obtain ⟨b,_,hb⟩ := frame.press t cut (fun _ ↦ 0) (fun x _ ↦ hcut x)
  obtain ⟨u,hu,ht,_,_⟩ := hb b
  obtain ⟨v,hv,ht',he,_⟩ := hb u.val
  exact hs v ht' ⟨u⟩ ht (he.symm ▸ hu) hv

private theorem cut_bound {ι : Type} [Countable ι] (x : Base) (l : ι → Index)
    (hl : ∀ n, l n < idx frame x) :
    ∃ a < idx frame x, ∀ n, l n ≤ a := by
  let f (n : ι) : Iio (idx frame x) := ⟨_,hl n⟩
  have hn : ¬IsCofinal (range f) := by
    intro h
    have hc := Order.cof_le h
    have hw : Order.cof (Iio (idx frame x)) = width := x.level.property
    rw [hw] at hc
    exact (aleph0_le_continuum.trans_lt (Order.lt_succ continuum)).not_ge
      (hc.trans (countable_range f).le_aleph0)
  unfold IsCofinal at hn
  push Not at hn
  obtain ⟨a,hh⟩ := hn
  exact ⟨a.val,a.property,fun n ↦ (hh _ (mem_range_self n)).le⟩

private theorem obstruction {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    (q : Base → Y) (hq : Continuous q) (t : unitInterval)
    (hinj : ∀ x : Base, height frame x = t → ∀ y, q y = q x → y = x)
    (hop : ∀ U : Set Base, IsOpen U → ∃ V : Set Y, IsOpen V ∧
      ∀ z : Base, height frame z = t → (q z ∈ V ↔ z ∈ U)) :
    ¬PerfectlyNormalSpace Y ∧ ¬CountablyTightSpace Y := by
  obtain ⟨x,ht,hx⟩ := approach t
  constructor
  · intro h
    obtain ⟨U,ho,he⟩ := (isClosed_singleton (x := q x)).isGδ.eq_iInter_nat
    have hm (n : ℕ) : q x ∈ U n := mem_iInter.mp (he ▸ mem_singleton _) n
    choose l hl V _ hv hs using fun n ↦ (ho n).preimage hq x (hm n)
    obtain ⟨a,ha,hal⟩ := cut_bound x l hl
    obtain ⟨y,hyt,hay,hyx⟩ := hx a ha
    have hy : q y ∈ ({q x} : Set Y) := by
      rw [he]
      exact mem_iInter.mpr fun n ↦
        hs n ⟨(hal n).trans_lt hay,hyx.le,(hyt.trans ht.symm).symm ▸ hv n⟩
    exact hyx.ne (congrArg (idx frame) (hinj x ht y hy))
  intro h
  let S := {y : Base | height frame y = t ∧ idx frame y < idx frame x}
  have hm : q x ∈ closure (q '' S) := by
    refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
    obtain ⟨a,ha,V,_,hv,hs⟩ := hu.preimage hq x hxu
    obtain ⟨y,hyt,hay,hyx⟩ := hx a ha
    exact ⟨q y,hs ⟨hay,hyx.le,(hyt.trans ht.symm).symm ▸ hv⟩,y,⟨hyt,hyx⟩,rfl⟩
  obtain ⟨C,hc,hcount,hcl⟩ := CountablyTightSpace.out _ _ hm
  have hin : InjOn q S := fun y _ z hz ↦ hinj z hz.1 y
  let A := S ∩ q ⁻¹' C
  have hc' : A.Countable := MapsTo.countable_of_injOn (f := q) (fun _ hm ↦ hm.2)
    (hin.mono inter_subset_left) hcount
  have := hc'.to_subtype
  obtain ⟨a,ha,hbound⟩ := cut_bound x (fun y : A ↦ idx frame y.val) (fun y ↦ y.property.1.2)
  obtain ⟨V,hv,hh⟩ := hop (box frame a (idx frame x) univ) (isOpen_box _ _ isOpen_univ)
  obtain ⟨w,hw,hwc⟩ := mem_closure_iff.mp hcl V hv ((hh x ht).mpr ⟨ha,le_rfl,trivial⟩)
  obtain ⟨y,hy,rfl⟩ := hc hwc
  exact (hbound ⟨y,hy,hwc⟩).not_gt ((hh y hy.1).mp hw).1

private theorem single_obstruction :
    ¬PerfectlyNormalSpace SpaceTS ∧ ¬CountablyTightSpace SpaceTS := by
  apply obstruction _ (continuous_collapseOneMap (fibre 0)) 1
  · intro x hx y hy
    have he : collapseOneMap (fibre 0) x = .of ⟨x,disjoint_right.mp disj hx⟩ :=
      collapseOneMap_eq_of_iff.mpr rfl
    exact collapseOneMap_eq_of_iff.mp (hy.trans he)
  intro U hu
  refine ⟨_,isOpen_image_collapseOneMap_of_disjoint (hu.sdiff (closed_fibre 0))
    disjoint_sdiff_left,?_⟩
  intro z hz
  have he : collapseOneMap (fibre 0) z = .of ⟨z,disjoint_right.mp disj hz⟩ :=
    collapseOneMap_eq_of_iff.mpr rfl
  constructor
  · rintro ⟨w,hw,hwe⟩
    exact (show w = z from collapseOneMap_eq_of_iff.mp (hwe.trans he)) ▸ hw.1
  exact fun h ↦ ⟨z,⟨h,disjoint_right.mp disj hz⟩,rfl⟩

private theorem double_obstruction :
    ¬PerfectlyNormalSpace SpaceNotTS ∧ ¬CountablyTightSpace SpaceNotTS := by
  let t : unitInterval := ⟨1/2,by norm_num,by norm_num⟩
  have h0 : t ≠ 0 := fun h ↦ (by norm_num : (1:ℝ)/2 ≠ 0) (congrArg Subtype.val h)
  have h1 : t ≠ 1 := fun h ↦ (by norm_num : (1:ℝ)/2 ≠ 1) (congrArg Subtype.val h)
  have he (x : Base) (hx : height frame x = t) :
      collapseTwoMap (fibre 0) (fibre 1) x =
        .of ⟨x,fun h ↦ h0 (hx.symm.trans h),fun h ↦ h1 (hx.symm.trans h)⟩ :=
    collapseTwoMap_eq_of_iff.mpr rfl
  apply obstruction _ (continuous_collapseTwoMap (fibre 0) (fibre 1)) t
  · exact fun x hx _ hy ↦ collapseTwoMap_eq_of_iff.mp (hy.trans (he x hx))
  intro U hu
  refine ⟨_,isOpen_image_collapseTwoMap_of_saturated disj
    (hu.sdiff ((closed_fibre 0).union (closed_fibre 1)))
    (.inr (disjoint_sdiff_left.mono_right subset_union_left))
    (.inr (disjoint_sdiff_left.mono_right subset_union_right)),?_⟩
  intro z hz
  constructor
  · rintro ⟨w,hw,hwe⟩
    exact (show w = z from collapseTwoMap_eq_of_iff.mp (hwe.trans (he z hz))) ▸ hw.1
  exact fun h ↦ ⟨z,⟨h,fun e ↦ e.elim (fun h ↦ h0 (hz.symm.trans h))
    (fun h ↦ h1 (hz.symm.trans h))⟩,rfl⟩

/-- The single-fibre quotient is not perfectly normal. -/
theorem SpaceTS.not_perfectlyNormalSpace : ¬PerfectlyNormalSpace SpaceTS := single_obstruction.1

/-- The single-fibre quotient is not countably tight. -/
theorem SpaceTS.not_countablyTightSpace : ¬CountablyTightSpace SpaceTS := single_obstruction.2

/-- The double-fibre quotient is not perfectly normal. -/
theorem SpaceNotTS.not_perfectlyNormalSpace : ¬PerfectlyNormalSpace SpaceNotTS :=
  double_obstruction.1

/-- The double-fibre quotient is not countably tight. -/
theorem SpaceNotTS.not_countablyTightSpace : ¬CountablyTightSpace SpaceNotTS :=
  double_obstruction.2

end TopologyByExample.StationaryGraph

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.TriageBatch5Theorems
section _Consolidated_005

/-!
# Sharpenings and Counterexamples from Open-Problem Triage Batch 5

This module formalizes four knock-out results surfaced in Batch 5:

1. `not_separable_countableDenseHomogeneous`: every non-separable space is vacuously countable
   dense homogeneous (knocking out four `homeomorphism-groups` CDH frontier pairs).
2. `separable_cdh_t0Space`: every separable countable dense homogeneous space is `T₀`.
3. `openExtension_hereditarilyParacompactSpace`: if `X` is hereditarily paracompact, then so is
   `OpenExtension X`.
4. `openExtension_frechetUrysohn_reflects`: if `OpenExtension X` is Fréchet–Urysohn, then so is
   `X` (together with `3`, knocking out `compact, hereditarily-paracompact => frechet-urysohn`
   without `T₂` via `open-extension(arens-fort)`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ## 1. Non-separable spaces are vacuously countable dense homogeneous -/

/-- Every non-separable space is vacuously countable dense homogeneous. -/
theorem not_separable_countableDenseHomogeneous {X : Type*} [TopologicalSpace X]
    (h : ¬ SeparableSpace X) : CountableDenseHomogeneousSpace X where
  out D₁ _ hD₁c hD₁d _ _ := (h ⟨⟨D₁, hD₁c, hD₁d⟩⟩).elim

/-! ## 2. Separable countable dense homogeneous spaces are `T₀` -/

/-- Every separable countable dense homogeneous space is `T₀`. -/
theorem separable_cdh_t0Space {X : Type*} [TopologicalSpace X]
    [SeparableSpace X] [CountableDenseHomogeneousSpace X] : T0Space X := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  by_contra hne
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  -- Choose one representative from each `Inseparable`-class meeting `D`.
  let cls (z : X) : Set X := {w : X | Inseparable w z}
  let reps : Set (Set X) := (fun d : D ↦ cls d.val) '' univ
  have hrep_ne : ∀ C ∈ reps, (C ∩ D).Nonempty := by
    rintro C ⟨d, -, rfl⟩
    exact ⟨d.val, Inseparable.refl d.val, d.property⟩
  let pick : ∀ C : Set X, C ∈ reps → X := fun C hC ↦ (hrep_ne C hC).choose
  let D₁ : Set X := {z : X | ∃ (C : Set X) (hC : C ∈ reps), z = pick C hC}
  have hD₁_sub : D₁ ⊆ D := by
    rintro z ⟨C, hC, rfl⟩
    exact (hrep_ne C hC).choose_spec.2
  have hD₁c : D₁.Countable := hDc.mono hD₁_sub
  have hD₁d : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨d, hdU, hdD⟩ := dense_iff_inter_open.mp hDd U hUo hUne
    have hmem : cls d ∈ reps := ⟨⟨d, hdD⟩, trivial, rfl⟩
    let p := pick (cls d) hmem
    have hp_insep : Inseparable p d := (hrep_ne (cls d) hmem).choose_spec.1
    have hpU : p ∈ U := (hp_insep.mem_open_iff hUo).mpr hdU
    exact ⟨p, hpU, cls d, hmem, rfl⟩
  have hD₁_uniq : ∀ a ∈ D₁, ∀ b ∈ D₁, Inseparable a b → a = b := by
    rintro a ⟨C₁, hC₁, rfl⟩ b ⟨C₂, hC₂, rfl⟩
    obtain ⟨d₁, -, rfl⟩ := hC₁
    obtain ⟨d₂, -, rfl⟩ := hC₂
    intro hab
    have ha : Inseparable (pick (cls d₁.val) ⟨d₁, trivial, rfl⟩) d₁.val :=
      (hrep_ne (cls d₁.val) ⟨d₁, trivial, rfl⟩).choose_spec.1
    have hb : Inseparable (pick (cls d₂.val) ⟨d₂, trivial, rfl⟩) d₂.val :=
      (hrep_ne (cls d₂.val) ⟨d₂, trivial, rfl⟩).choose_spec.1
    have hcls : cls d₁.val = cls d₂.val := by
      ext w
      exact ⟨fun hw ↦ hw.trans (ha.symm.trans (Inseparable.trans hab hb)),
             fun hw ↦ hw.trans (hb.symm.trans (Inseparable.trans hab.symm ha))⟩
    simp only [hcls]
  let D₂ : Set X := D₁ ∪ {x, y}
  have hD₂c : D₂.Countable := hD₁c.union (Set.toFinite {x, y}).countable
  have hD₂d : Dense D₂ := hD₁d.mono subset_union_left
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D₁ D₂ hD₁c hD₁d hD₂c hD₂d
  have hxD₂ : x ∈ D₂ := Or.inr (Or.inl rfl)
  have hyD₂ : y ∈ D₂ := Or.inr (Or.inr rfl)
  rw [← hh] at hxD₂ hyD₂
  obtain ⟨a, haD₁, hax⟩ := hxD₂
  obtain ⟨b, hbD₁, hby⟩ := hyD₂
  have hab_insep : Inseparable a b := by
    have h1 : Inseparable (h.symm x) (h.symm y) := hxy.map h.symm.continuous
    simpa [← hax, ← hby] using h1
  have hab_eq : a = b := hD₁_uniq a haD₁ b hbD₁ hab_insep
  exact hne (by rw [← hax, ← hby, hab_eq])

/-! ## 3–4. `OpenExtension` preserves hereditary paracompactness and reflects Fréchet–Urysohn -/

/-- If `X` is hereditarily paracompact, then so is its open extension `OpenExtension X`. -/
theorem openExtension_hereditarilyParacompactSpace {X : Type*} [TopologicalSpace X]
    (h : HereditarilyParacompactSpace X) : HereditarilyParacompactSpace (OpenExtension X) where
  out S := by
    by_cases hp : OpenExtension.point ∈ S
    · have : CompactSpace S := by
        rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
        intro ι U hUo hcov
        have hmem : (⟨OpenExtension.point, hp⟩ : S) ∈ ⋃ i, U i := hcov trivial
        obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
        obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.mp (hUo i)
        have hpV : OpenExtension.point ∈ V := by
          have : (⟨OpenExtension.point, hp⟩ : S) ∈ Subtype.val ⁻¹' V := hVU.symm ▸ hi
          exact this
        have hVuniv : V = univ := (OpenExtension.isOpen_iff.mp hVo).2 hpV
        refine ⟨{i}, fun z _ ↦ ?_⟩
        simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
        rw [← hVU, hVuniv]
        trivial
      infer_instance
    · let T : Set X := OpenExtension.some ⁻¹' S
      have : ParacompactSpace T := h.out T
      have hsub : S ⊆ range (OpenExtension.some (X := X)) := by
        intro z hz
        cases z with
        | point => exact (hp hz).elim
        | coe x => exact ⟨x, rfl⟩
      let e : T ≃ₜ S :=
        { toFun := fun x ↦ ⟨OpenExtension.some x.val, x.property⟩
          invFun := fun z ↦ ⟨(hsub z.property).choose, by
            have h := (hsub z.property).choose_spec
            change OpenExtension.some (hsub z.property).choose ∈ S
            rw [h]
            exact z.property⟩
          left_inv := fun x ↦ Subtype.ext (OpenExtension.some_injective
            (hsub (show OpenExtension.some x.val ∈ S from x.property)).choose_spec)
          right_inv := fun z ↦ Subtype.ext (hsub z.property).choose_spec
          continuous_toFun :=
            (OpenExtension.isOpenEmbedding_some.continuous.comp continuous_subtypeVal).subtype_mk _
          continuous_invFun := by
            refine Continuous.subtype_mk ?_ _
            rw [OpenExtension.isOpenEmbedding_some.isEmbedding.continuous_iff]
            have hcomp : OpenExtension.some ∘ (fun z : S ↦ (hsub z.property).choose) =
                (Subtype.val : S → OpenExtension X) := by
              funext z
              exact (hsub z.property).choose_spec
            rw [hcomp]
            exact continuous_subtypeVal }
      exact (Homeomorph.paracompactSpace_iff e).mp inferInstance

/-- If `OpenExtension X` is Fréchet–Urysohn, then so is `X`. -/
theorem openExtension_frechetUrysohn_reflects {X : Type*} [TopologicalSpace X]
    (h : FrechetUrysohnSpace (OpenExtension X)) : FrechetUrysohnSpace X where
  closure_subset_seqClosure A x hx := by
    have hcl : OpenExtension.some x ∈ closure (OpenExtension.some '' A) := by
      have h1 : OpenExtension.some x ∈ OpenExtension.some '' closure A := ⟨x, hx, rfl⟩
      exact image_closure_subset_closure_image OpenExtension.isOpenEmbedding_some.continuous h1
    obtain ⟨u, huA, huTend⟩ := h.closure_subset_seqClosure
      (OpenExtension.some '' A) hcl
    have hv : ∀ n, ∃ a ∈ A, OpenExtension.some a = u n := fun n ↦ huA n
    choose v hvA hveq using hv
    refine ⟨v, hvA, ?_⟩
    rw [OpenExtension.isOpenEmbedding_some.isEmbedding.tendsto_nhds_iff]
    simpa [Function.comp_def, hveq] using huTend

end TopologyByExample

end

end _Consolidated_005
