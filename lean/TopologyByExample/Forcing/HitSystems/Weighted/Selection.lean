/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Strong
public import TopologyByExample.Forcing.HitSystems.Weighted.Tight
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Simultaneous estimates near a finite support

For arbitrarily late indices we have masses outside a compact test. We obtain one mass outside
it such that arbitrarily late related masses approximate it simultaneously on the finitely many
unions of neighbourhoods of a fixed radius at points in its support. The margin between successive
stem tolerances pays for the error.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset FarRelationRows Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T F G E x n m c : ZFSet.{u}} {k : ℕ}

/-- A witness can always be taken within the support. -/
theorem Strong.exists_subset (hs : Strong V k T m x n G) (hG : G ∈ masses V) :
    ∃ E ∈ finSets V, E ⊆ support G ∧ Scaled V k m G E ∧ Near T x n E := by
  obtain ⟨E, hE, he, hne⟩ := hs
  obtain ⟨hsub, hfin⟩ := mem_finSets.mp hE
  have hc : portion G (· ∉ E ∩ support G) = portion G (· ∉ E) := by
    refine ZFSet.ext fun z ↦ mem_portion.trans (Iff.trans ?_ mem_portion.symm)
    exact and_congr_right fun hz ↦ not_congr
      (ZFSet.mem_inter.trans (and_iff_left (support_fst hG hz)))
  refine ⟨E ∩ support G, mem_finSets.mpr ⟨fun _ hz ↦ hsub (ZFSet.mem_inter.mp hz).1,
    hfin.subset fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩, fun _ hz ↦ (ZFSet.mem_inter.mp hz).2,
    ?_, fun _ hz ↦ hne _ (ZFSet.mem_inter.mp hz).1⟩
  unfold Scaled
  rw [hc]
  exact he

private noncomputable def allowance (k i : ℕ) : ℝ :=
  ((i + 1 : ℕ) : ℝ) / ((k + 1) * (i + 2) : ℕ)

private theorem allowance_lt (k i : ℕ) : allowance k i < allowance k (i + 1) := by
  unfold allowance
  rw [div_lt_div_iff₀ (by positivity) (by positivity)]
  push_cast
  linarith

private theorem scaled_prob (hF : F ∈ masses V) (hE : E ∈ finSets V) (i : ℕ) :
    Scaled V k (zfNat i) F E ↔ 1 - allowance k i ≤ prob F (· ∈ E) := by
  have h := prob_le_ratio_iff (P := fun x ↦ x ∉ E) (a := i + 1) (b := (k + 1) * (i + 2))
    hF (by positivity)
  rw [prob_compl hF, sub_le_comm] at h
  exact (scaled_iff hF hE _).trans h.symm

/-- For any fixed approximation error, one mass outside the test gives a common lower
estimate on each open set along an ultrafilter of related masses. -/
private theorem cluster_open (h : IsDenseSystemIn V T) (hf : IsWeightedIn V T)
    (hT : T ∈ V) (hc : c ∈ codes V) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 V R) (hi : ∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧
      ∃ F ∈ masses V, Miss V T c (support F) ∧ R j F) {ε : ℝ} (he : 0 < ε) :
    ∃ G ∈ masses V, Miss V T c (support G) ∧ ∃ f : ℕ → ZFSet.{u},
      (∀ i, f i ∈ masses V ∧ ∃ j ∈ ZFSet.omega.{u}, zfNat i ∈ j ∧ R j (f i)) ∧
      ∀ P : ZFSet.{u} → Prop, (∀ x, P x → ∃ n : ℕ, ∀ y, Nb T x (zfNat n) y → P y) →
        ∀ᶠ i in hyperfilter ℕ, prob G P - ε ≤ prob (f i) P := by
  have hcv := trans codes_mem hc
  have hm := definable_miss_support hT
  obtain ⟨d, hd, hlow⟩ := exists_tight hf hT
    (R := fun j F ↦ Miss V T c (support F) ∧ R j F) (by zfdef [hm, hR]) hi (half_pos he)
  choose j hj hj' f hF hR' hlo using fun i : ℕ ↦ hlow _ (zfNat_mem_omega i)
  obtain ⟨a, ha, hbound⟩ := exists_bound_cov (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hc
  have hb (x) (_ : x ∈ aleph1In V) (hx : Cov V T c x) :
      ∃ n : ℕ, ∀ᶠ i in hyperfilter ℕ, ∀ y ∈ support (f i), ¬ Nb T x (zfNat n) y := by
    obtain ⟨n, hn⟩ := exists_nb_cov h hx
    exact ⟨n, Eventually.of_forall fun i y hy hxy ↦ (hR' i).1 y hy (hn y hxy)⟩
  obtain ⟨G, hG, hGs, hGm⟩ := exists_approx h hd hF ha (B := Cov V T c)
    (fun h ↦ ZFSet.mem_irrefl _ (hbound a h)) hb (half_pos he)
  refine ⟨G, hG, hGs, f, fun i ↦ ⟨hF i, _, hj i, hj' i, (hR' i).2⟩, fun P hP ↦ ?_⟩
  have hu := hGm (fun y ↦ ¬ P y) (by simpa using fun x (_ : x ∈ aleph1In V) ↦ hP x)
  refine hu.mono fun i hi ↦ ?_
  rw [prob_compl hG] at hi
  have hle := prob_mono (P := fun x ↦ Cov V T d x ∧ P x) (Q := P) (hF i) fun _ _ ↦ And.right
  linarith [prob_split (hF i) (Cov V T d) P, hlo i]

/-- **Simultaneous approximation.** At any fixed neighbourhood index, arbitrarily late
members transfer the tests of all heavy subsets of one finite support to the next tolerance. -/
theorem sampled (h : IsDenseSystemIn V T) (hf : IsWeightedIn V T) (hT : T ∈ V)
    (hc : c ∈ codes V) (k : ℕ) (hm : m ∈ ZFSet.omega.{u})
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hi : ∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧
      ∃ F ∈ masses V, Miss V T c (support F) ∧ R j F) :
    ∃ G ∈ masses V, Miss V T c (support G) ∧
      ∀ l : ℕ, ∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧
        ∃ F ∈ masses V, R j F ∧ ∀ E ∈ finSets V, E ⊆ support G → Scaled V k m G E →
          ∃ A ∈ finSets V, Scaled V k (insert m m) F A ∧
            ∀ y ∈ A, ∃ x ∈ E, Nb T x (zfNat l) y := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  let ε := allowance k (m + 1) - allowance k m
  have he : 0 < ε := sub_pos.mpr (allowance_lt k m)
  obtain ⟨G, hG, hmiss, f, hF, hbound⟩ := cluster_open h hf hT hc hR hi he
  refine ⟨G, hG, hmiss, fun l i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  let P (E y : ZFSet.{u}) := ∃ x ∈ E, Nb T x (zfNat l) y
  have ho (E y) (hy : P E y) : ∃ n : ℕ, ∀ z, Nb T y (zfNat n) z → P E z := by
    obtain ⟨x, hx, hxy⟩ := hy
    obtain ⟨n, hn⟩ := h.exists_nb_subset hxy
    exact ⟨n, fun z hz ↦ ⟨x, hx, hn z hz⟩⟩
  have hfin := BinarySequence.finite_subsets (mem_finSets.mp (support_mem hG)).2
  have ht := (eventually_all_finite hfin).mpr fun E _ ↦ hbound (P E) (ho E)
  have he' : ∀ᶠ j in hyperfilter ℕ, i < j :=
    Nat.hyperfilter_le_atTop (Filter.eventually_gt_atTop i)
  obtain ⟨b, hb, hib⟩ := (ht.and he').exists
  obtain ⟨hfb, j, hj, hbj, hRj⟩ := hF b
  refine ⟨j, hj, (isOrdinal_omega.mem hj).isTransitive.mem_trans (zfNat_mem_iff.mpr hib) hbj,
    f b, hfb, hRj, fun E hE hEG hsc ↦ ?_⟩
  let A := ZFSet.sep (P E) (support (f b))
  obtain ⟨ha, hfa⟩ := mem_finSets.mp (support_mem hfb)
  have hA : A ∈ finSets V := mem_finSets.mpr ⟨fun _ hz ↦ ha (ZFSet.sep_subset hz),
    hfa.subset fun _ hz ↦ ZFSet.sep_subset hz⟩
  refine ⟨A, hA, (scaled_prob hfb hA (m + 1)).mpr ?_, fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩
  rw [prob_congr (P := (· ∈ A)) (Q := P E) hfb fun _ hz ↦
    ZFSet.mem_sep.trans (and_iff_right hz)]
  have hlow := (scaled_prob hG hE m).mp hsc
  have hm := prob_mono (P := (· ∈ E)) (Q := P E) hG fun x _ hx ↦
    ⟨x, hx, h.2.1 _ ((mem_finSets.mp hE).1 hx) _ (zfNat_mem_omega _)⟩
  refine le_trans ?_ (hb E hEG)
  unfold ε
  linarith

end TopologyByExample.Forcing.SubOstaszewski.Weighted
