/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Spaces.SparseTwin003
import TopologyByExample.Theorems.TinyBundle033
import TopologyByExample.Theorems.TowerUltrafilterPoints

/-!
# The density-zero remainder does not map continuously and openly onto ℕ*

About each ultrafilter avoiding density-zero sets, take a sequence of basic clopen
neighbourhoods supported on successively thinner arithmetic progressions. Any union
of basic clopens, one from inside each neighbourhood, has clopen closure. A continuous
open map into ℕ* would allow their images to lie in successive differences of a
descending chain of clopen neighbourhoods. Compactness and the nonempty interior of
nonempty G-deltas in ℕ* then contradict density in the image of the closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace
open scoped Filter

namespace TopologyByExample.OpenProblems.Resolved.DensityRemainder

open SpmAndArxivSurveys TowerUltrafilter

private theorem positive_iff (A : Set ℕ) :
    (∃ δ : ℝ, 0 < δ ∧ ∀ N : ℕ, ∃ n ≥ N,
      δ * (n : ℝ) ≤ ({k : ℕ | k < n ∧ k ∈ A}.ncard : ℝ)) ↔ ¬IsDensityZero A := by
  have eq (n : ℕ) : {k : ℕ | k < n ∧ k ∈ A}.ncard = countBelow A n :=
    congrArg Set.ncard (inter_comm (Iio n) A)
  simp_rw [eq]
  constructor
  · rintro ⟨δ, hd, hs⟩ h
    obtain ⟨N, hn⟩ := eventually_atTop.mp (h.eventually (gt_mem_nhds hd))
    obtain ⟨n, hn', ht⟩ := hs (N + 1)
    have hpos : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
    exact (not_lt.mpr ht) ((div_lt_iff₀ hpos).mp (hn n (by omega)))
  contrapose!
  intro h
  refine tendsto_order.mpr ⟨fun b hb ↦ Eventually.of_forall fun _ ↦
    hb.trans_le (by positivity), fun δ hd ↦ ?_⟩
  obtain ⟨N, hn⟩ := h δ hd
  filter_upwards [eventually_ge_atTop (N + 1)] with n hle
  have hpos : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  exact (div_lt_iff₀ hpos).mpr (hn n (by omega))

private theorem residue_bound {m n r : ℕ} (h : m + 1 ≤ n) :
    countBelow {k | k % (m + 1) = r} n * (m + 1) ≤ 2 * n := by
  have hs : {k : ℕ | k % (m + 1) = r} ∩ Iio n ⊆
      (fun i ↦ r + (m + 1) * i) '' Iio (n / (m + 1) + 1) := by
    rintro k ⟨hk, hkn⟩
    refine ⟨k / (m + 1), Nat.lt_succ_of_le (Nat.div_le_div_right
      (le_of_lt (show k < n from hkn))), ?_⟩
    change k % (m + 1) = r at hk
    rw [← hk]
    exact Nat.mod_add_div _ _
  have hc : countBelow {k | k % (m + 1) = r} n ≤ n / (m + 1) + 1 :=
    (ncard_le_ncard hs ((finite_Iio _).image _)).trans
      ((ncard_image_le (finite_Iio _)).trans_eq (ncard_Iio_nat _))
  refine (Nat.mul_le_mul_right _ hc).trans ?_
  rw [Nat.add_mul, Nat.one_mul]
  have := Nat.div_mul_le_self n (m + 1)
  omega

private theorem thin_union (B : ℕ → Set ℕ)
    (ht : ∀ m, ∃ r, ∀ j ≥ m, B j ⊆ {k | k % (m + 1) = r})
    (h : ∀ j, IsDensityZero (B j)) : IsDensityZero (⋃ j, B j) := by
  by_contra hn
  obtain ⟨δ, hd, hδ⟩ := (positive_iff _).mpr hn
  obtain ⟨m, hm⟩ := exists_nat_gt (2 / (δ / 2))
  have hd2 := half_pos hd
  have hδm : 2 < δ / 2 * ((m : ℝ) + 1) := by
    rw [mul_comm, ← div_lt_iff₀ hd2]
    exact hm.trans (lt_add_one _)
  obtain ⟨r, hr⟩ := ht m
  let A (i : ℕ) := ⋃ j < i, B j
  have ha (i : ℕ) : IsDensityZero (A i) := by
    induction i with
    | zero => simp [A, IsDensityZero.of_finite]
    | succ i ih =>
      apply (ih.union (h i)).mono
      intro k hk
      obtain ⟨j, hj, hkj⟩ := mem_iUnion₂.mp hk
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hj) with hji | rfl
      · exact Or.inl (mem_iUnion₂.mpr ⟨j, hji, hkj⟩)
      exact Or.inr hkj
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((ha m).eventually (gt_mem_nhds hd2))
  obtain ⟨n, hmn, hn⟩ := hδ (max (m + 1) N)
  rw [show {k : ℕ | k < n ∧ k ∈ ⋃ j, B j}.ncard = countBelow (⋃ j, B j) n from
    congrArg Set.ncard (inter_comm (Iio n) _)] at hn
  have hnp : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  let D := {k : ℕ | k % (m + 1) = r}
  have hsub : (⋃ j, B j) ⊆ A m ∪ D := by
    intro k hk
    obtain ⟨j, hj⟩ := mem_iUnion.mp hk
    rcases lt_or_ge j m with hl | hl
    · exact Or.inl (mem_iUnion₂.mpr ⟨j, hl, hj⟩)
    exact Or.inr (hr j hl hj)
  have h1 : (countBelow (A m) n : ℝ) < δ / 2 * n :=
    (div_lt_iff₀ hnp).mp (hN n (by omega))
  have h2 : (countBelow D n : ℝ) < δ / 2 * n := by
    apply lt_of_mul_lt_mul_right _ (by positivity : (0 : ℝ) ≤ m + 1)
    calc
      _ ≤ 2 * (n : ℝ) := by
        exact_mod_cast residue_bound (r := r) (m := m) (n := n) (by omega)
      _ < _ := by simpa only [mul_right_comm] using mul_lt_mul_of_pos_right hδm hnp
  have hle : (countBelow (⋃ j, B j) n : ℝ) ≤ countBelow (A m) n + (countBelow D n : ℝ) := by
    exact_mod_cast (countBelow_mono hsub n).trans (countBelow_union_le _ _ _)
  linarith

private def X : Set BetaNatRemainder := {p | ∀ A ∈ p.val, ¬IsDensityZero A}

private instance : CompactSpace X := by
  let : CompactSpace BetaNatRemainder := StoneCechRemainder.cofiniteHomeomorph.compactSpace
  have h : IsClosed X := by
    rw [← isOpen_compl_iff]
    apply isOpen_iff_mem_nhds.mpr
    intro p hp
    change ¬∀ A ∈ p.val, ¬IsDensityZero A at hp
    push Not at hp
    obtain ⟨A, ha, hz⟩ := hp
    exact mem_of_superset ((isOpen_basicClopen A).mem_nhds ha) fun q hq h ↦ h A hq hz
  exact isCompact_iff_compactSpace.mp h.isCompact

private def patch (A : Set ℕ) : Set X := {p | A ∈ p.val.val}

private theorem patch_clopen (A : Set ℕ) : IsClopen (patch A) :=
  (StoneCechRemainder.isClopen_basic A).preimage continuous_subtypeVal

private theorem patch_nonempty {A : Set ℕ} (h : ¬IsDensityZero A) : (patch A).Nonempty := by
  have : (densityOneFilter ⊓ 𝓟 A).NeBot := by
    simpa only [neBot_iff, ne_eq, inf_principal_eq_bot, mem_densityOneFilter, compl_compl]
      using h
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (densityOneFilter ⊓ 𝓟 A)
  have hd := hu.trans inf_le_left
  have hc : (u : Filter ℕ) ≤ cofinite := fun _ hs ↦
    hd (mem_densityOneFilter.mpr (IsDensityZero.of_finite (mem_cofinite.mp hs)))
  refine ⟨⟨⟨u, hc⟩, ?_⟩, le_principal_iff.mp (hu.trans inf_le_right)⟩
  intro B hb h0
  have hbc : Bᶜ ∈ u := hd (mem_densityOneFilter.mpr (by rwa [compl_compl]))
  exact u.compl_mem_iff_notMem.mp hbc hb

private theorem patch_basis {U : Set X} (ho : IsOpen U) {p : X} (hp : p ∈ U) :
    ∃ A ∈ p.val.val, patch A ⊆ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨A, ha, hs⟩ := exists_basicClopen_subset hv hp
  exact ⟨A, ha, fun q hq ↦ hs hq⟩

private theorem thin_closure (B : ℕ → Set ℕ)
    (ht : ∀ m, ∃ r, ∀ j ≥ m, B j ⊆ {k | k % (m + 1) = r}) :
    patch (⋃ j, B j) ⊆ closure (⋃ j, patch (B j)) := by
  intro p hp
  apply mem_closure_iff.mpr
  intro U ho hu
  obtain ⟨A, ha, hs⟩ := patch_basis ho hu
  have h : ∃ j, ¬IsDensityZero (A ∩ B j) := by
    by_contra! hn
    apply p.property _ (inter_mem ha hp)
    rw [inter_iUnion]
    apply thin_union _ _ hn
    intro m
    obtain ⟨r, hr⟩ := ht m
    exact ⟨r, fun j hj ↦ inter_subset_right.trans (hr j hj)⟩
  obtain ⟨j, hj⟩ := h
  obtain ⟨q, hq⟩ := patch_nonempty hj
  exact ⟨q, hs (mem_of_superset hq inter_subset_left),
    mem_iUnion.mpr ⟨j, mem_of_superset hq inter_subset_right⟩⟩

private theorem thin_sequence (p : X) : ∃ C : ℕ → Set ℕ, (∀ n, p ∈ patch (C n)) ∧
    ∀ m, ∃ r, ∀ j ≥ m, C j ⊆ {k | k % (m + 1) = r} := by
  have aux (m : ℕ) : ∃ r : ℕ, {k | k % (m + 1) = r} ∈ p.val.val := by
    obtain ⟨r, _, hr⟩ := (Ultrafilter.eventually_exists_mem_iff (f := p.val.val)
      (P := fun r k ↦ k % (m + 1) = r) (finite_Iio (m + 1))).mp
        (Eventually.of_forall fun n ↦ ⟨n % (m + 1), Nat.mod_lt _ (by omega), rfl⟩)
    exact ⟨r, hr⟩
  choose r hr using aux
  refine ⟨fun n ↦ ⋂ i ∈ Iic n, {k | k % (i + 1) = r i},
    fun n ↦ (biInter_mem (finite_Iic n)).mpr (fun i _ ↦ hr i), fun m ↦ ?_⟩
  exact ⟨r m, fun n hn _ hk ↦ mem_iInter₂.mp hk m hn⟩

private theorem no_map (f : X → StoneCechRemainder) (hc : Continuous f) (ho : IsOpenMap f) :
    False := by
  classical
  obtain ⟨p, _⟩ := patch_nonempty IsDensityZero.not_univ
  obtain ⟨C, hp, hthin⟩ := thin_sequence p
  let S := {U : Set StoneCechRemainder // IsClopen U ∧ f p ∈ U}
  have step (n : ℕ) (U : S) : ∃ V : S, V.val ⊆ U.val ∧
      ∃ A ⊆ C n, (patch A).Nonempty ∧ f '' patch A ⊆ U.val \ V.val := by
    have h := U.property.1.isOpen.inter (ho _ (patch_clopen (C n)).isOpen)
    obtain ⟨y, ⟨⟨hy, q, hq, rfl⟩, _⟩, hne⟩ :=
      preperfect_iff_nhds.mp PerfectSpace.univ_preperfect (f p) (mem_univ _)
        _ (h.mem_nhds ⟨U.property.2, p, hp n, rfl⟩)
    obtain ⟨W, hw, hwp, hsub⟩ := exists_isClopen_mem_of_isOpen
      (U.property.1.isOpen.inter (isOpen_compl_singleton (x := f q)))
      (show f p ∈ _ from ⟨U.property.2, Ne.symm hne⟩)
    have hq' : f q ∉ W := fun hq' ↦ (hsub hq').2 rfl
    obtain ⟨A, ha, hA⟩ := patch_basis
      ((U.property.1.isOpen.sdiff hw.isClosed).preimage hc) (show q ∈ _ from ⟨hy, hq'⟩)
    refine ⟨⟨W, hw, hwp⟩, hsub.trans inter_subset_left, A ∩ C n, inter_subset_right,
      ⟨q, inter_mem ha hq⟩, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact hA (mem_of_superset hz inter_subset_left)
  let U : ℕ → S := Nat.rec ⟨univ, isClopen_univ, mem_univ _⟩ fun n V ↦ (step n V).choose
  have hus (n : ℕ) : (U (n + 1)).val ⊆ (U n).val ∧
      ∃ A ⊆ C n, (patch A).Nonempty ∧ f '' patch A ⊆ (U n).val \ (U (n + 1)).val :=
    (step n (U n)).choose_spec
  choose B hB hne him using fun n ↦ (hus n).2
  let K := f '' patch (⋃ j, B j)
  have hK : IsClopen K :=
    ⟨((patch_clopen _).isClosed.isCompact.image hc).isClosed, ho _ (patch_clopen _).isOpen⟩
  let L (n : ℕ) := K ∩ (U n).val
  have hL (n) : IsClopen (L n) := hK.inter (U n).property.1
  have hmono : Antitone L :=
    antitone_nat_of_succ_le fun n ↦ inter_subset_inter_right _ (hus n).1
  have hLn (n) : (L n).Nonempty := by
    obtain ⟨q, hq⟩ := hne n
    exact ⟨f q, ⟨q, mem_of_superset hq (subset_iUnion B n), rfl⟩, (him n ⟨q, hq, rfl⟩).1⟩
  have h : (⋂ n, L n).Nonempty := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    _ (fun i j ↦ ⟨max i j, hmono (le_max_left _ _), hmono (le_max_right _ _)⟩) hLn
    (fun n ↦ (hL n).isClosed.isCompact) fun n ↦ (hL n).isClosed
  obtain ⟨x, hx⟩ := StoneCechRemainder.nonemptyGdeltaInterior _
    (IsGδ.iInter_of_isOpen (fun n ↦ (hL n).isOpen)) h
  have himg : K ⊆ closure (f '' (⋃ j, patch (B j))) := by
    apply Subset.trans _ (image_closure_subset_closure_image hc)
    apply image_mono
    apply thin_closure
    intro m
    obtain ⟨r, hr⟩ := hthin m
    exact ⟨r, fun n hn ↦ (hB n).trans (hr n hn)⟩
  have hx' := himg (mem_iInter.mp (interior_subset hx) 0).1
  obtain ⟨_, hy, q, hq, rfl⟩ := mem_closure_iff.mp hx' _ isOpen_interior hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hq
  exact (him n ⟨q, hn, rfl⟩).2 (mem_iInter.mp (interior_subset hy) (n + 1)).2

/-- TBE-OP-3013. The density-zero remainder has no continuous open surjection onto ℕ*. -/
public theorem op3013 : ¬HartVanMillZeroDimFSpaceOpenMapOntoBetaNatRemainder := by
  unfold HartVanMillZeroDimFSpaceOpenMapOntoBetaNatRemainder
  have heq : {p : BetaNatRemainder | ∀ A ∈ p.val, ∃ δ : ℝ, 0 < δ ∧
      ∀ N : ℕ, ∃ n ≥ N, δ * (n : ℝ) ≤ ({k : ℕ | k < n ∧ k ∈ A}.ncard : ℝ)} = X := by
    ext p
    exact forall_congr' fun A ↦ forall_congr' fun _ ↦ positive_iff A
  rw [heq]
  rintro ⟨f, hc, ho, _⟩
  let e := StoneCechRemainder.cofiniteHomeomorph.symm
  exact no_map (e ∘ f) (e.continuous.comp hc) (e.isOpenMap.comp ho)

end TopologyByExample.OpenProblems.Resolved.DensityRemainder
