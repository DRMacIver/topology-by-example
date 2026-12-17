/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin041`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenLocalHomogeneity
section _Consolidated_001

/-!
# Open orbits in zero-dimensional spaces

Two points of an orbit inside a clopen set can be interchanged by a homeomorphism
supported in that set. If no clopen set distinguishes the points, a transposition
preserves all open sets. Otherwise swap disjoint clopen pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

private theorem swap_of_no_clopen [ZeroDimensionalSpace X] (a b : X)
    (h : ¬ ∃ A : Set X, IsClopen A ∧ a ∈ A ∧ b ∉ A) :
    ∃ e : X ≃ₜ X, e a = b ∧ ∀ z, z ≠ a → z ≠ b → e z = z := by
  classical
  have hc : Continuous (Equiv.swap a b) := by
    apply continuous_def.mpr
    intro U hU
    have hab : a ∈ U ↔ b ∈ U := by
      constructor
      · intro ha
        obtain ⟨A, hA, haA, hsub⟩ := exists_isClopen_mem_of_isOpen hU ha
        exact hsub (by_contra fun hb ↦ h ⟨A, hA, haA, hb⟩)
      · intro hb
        obtain ⟨A, hA, hbA, hsub⟩ := exists_isClopen_mem_of_isOpen hU hb
        exact hsub (by_contra fun ha ↦ h ⟨Aᶜ, hA.compl, ha, fun hn ↦ hn hbA⟩)
    suffices Equiv.swap a b ⁻¹' U = U by rwa [this]
    ext z
    rw [mem_preimage]
    by_cases ha : z = a
    · rw [ha, Equiv.swap_apply_left, hab]
    by_cases hb : z = b
    · rw [hb, Equiv.swap_apply_right, hab]
    rw [Equiv.swap_apply_of_ne_of_ne ha hb]
  exact ⟨⟨Equiv.swap a b, hc, hc⟩, Equiv.swap_apply_left _ _,
    fun _ ↦ Equiv.swap_apply_of_ne_of_ne⟩

/-- In a zero-dimensional space, open orbits imply strong local homogeneity. -/
theorem openOrbits_zeroDimensional_slh [ZeroDimensionalSpace X] [OpenOrbitsSpace X] :
    StronglyLocallyHomogeneousSpace X := by
  constructor
  intro x W hW hx
  obtain ⟨U, hU, hxU, sub⟩ := exists_isClopen_mem_of_isOpen
    (hW.inter (OpenOrbitsSpace.out x)) ⟨hx, Homeomorph.refl X, rfl⟩
  refine ⟨U, hU.isOpen, hxU, fun _ hz ↦ (sub hz).1, ?_⟩
  intro a ha b hb
  by_cases h : ∃ A : Set X, IsClopen A ∧ a ∈ A ∧ b ∉ A
  · obtain ⟨A, hA, haA, hbA⟩ := h
    obtain ⟨f, hf⟩ := (sub ha).2
    obtain ⟨g, hg⟩ := (sub hb).2
    let e := f.symm.trans g
    have he : e a = b := by simp [e, ← hf, hg]
    let B := U ∩ A ∩ e ⁻¹' (U ∩ Aᶜ)
    have hB : IsClopen B := (hU.inter hA).inter ((hU.inter hA.compl).preimage e.continuous)
    have haB : a ∈ B := ⟨⟨ha, haA⟩, show e a ∈ U ∩ Aᶜ by rw [he]; exact ⟨hb, hbA⟩⟩
    have dis : ∀ z ∈ B, e z ∉ B := fun _ hz hz' ↦ hz.2.2 hz'.1.2
    refine ⟨clopenSwap e B hB dis, (clopenSwap_apply_of_mem _ _ _ _ haB).trans he, ?_⟩
    intro z hz
    apply clopenSwap_apply_of_not_mem
    · exact fun h ↦ hz h.1.1
    · exact fun h ↦ hz (e.apply_symm_apply z ▸ (show e (e.symm z) ∈ U from h.2.1))
  · obtain ⟨e, he, fix⟩ := swap_of_no_clopen a b h
    exact ⟨e, he, fun z hz ↦ fix z (fun h ↦ hz (h.symm ▸ ha)) (fun h ↦ hz (h.symm ▸ hb))⟩

/-- A disconnected weakly locally compact strongly 2-homogeneous space is strongly
locally homogeneous. -/
theorem stronglyTwoHomogeneous_weaklyLocallyCompact_not_connected_slh
    [StronglyTwoHomogeneousSpace X] [WeaklyLocallyCompactSpace X]
    (hd : ¬PreconnectedSpace X) : StronglyLocallyHomogeneousSpace X := by
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  have : OpenOrbitsSpace X := homogeneous_openOrbits
  exact openOrbits_zeroDimensional_slh

/-- A totally separated strongly locally homogeneous space has a clopen basis. -/
theorem slh_totallySeparated_zeroDimensional [StronglyLocallyHomogeneousSpace X]
    [TotallySeparatedSpace X] : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hu ↦ hu.2) ?_
  intro x W hx hW
  obtain ⟨U, hU, hxU, sub, move⟩ := StronglyLocallyHomogeneousSpace.out x W hW hx
  by_cases h : ∃ y ∈ U, x ≠ y
  · obtain ⟨y, hy, hxy⟩ := h
    obtain ⟨A, hA, hxA, hyA⟩ := exists_isClopen_of_totally_separated hxy
    obtain ⟨e, he, fix⟩ := move x hxU y hy
    refine ⟨A ∩ e ⁻¹' Aᶜ, hA.inter (hA.compl.preimage e.continuous),
      ⟨hxA, show e x ∈ Aᶜ by rwa [he]⟩, fun z hz ↦ sub ?_⟩
    by_contra hn
    exact hz.2 (show e z ∈ A by rw [fix z hn]; exact hz.1)
  · have he : U = {x} := Set.ext fun y ↦
      ⟨fun hy ↦ (by_contra fun hne ↦ h ⟨y, hy, Ne.symm hne⟩ : y = x),
       fun hy ↦ (show y = x from hy).symm ▸ hxU⟩
    exact ⟨U, ⟨he.symm ▸ isClosed_singleton, hU⟩, hxU, sub⟩

end TopologyByExample.HomeoGroups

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
