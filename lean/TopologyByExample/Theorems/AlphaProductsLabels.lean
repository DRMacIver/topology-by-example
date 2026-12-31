/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsWedge
import all TopologyByExample.Theorems.AlphaPerturbations
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Recovering α₁ when finitely many fibres lose their labels

The converging sets can omit the exceptional points, even when one
of them is the target of convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha

variable {X L N : Type*} [TopologicalSpace X] [TopologicalSpace L] [TopologicalSpace N]

/-- A family of copies indexed by a convergent sequence forces α₁ from
α₁.₅ even if labels over finitely many points are identified. -/
theorem one_of_labelled_copies {f : X × L → N} {r : N → X}
    (hf : Continuous f) (hr : Continuous r) (he : ∀ a b, r (f (a, b)) = a)
    {F : Set X} (hF : F.Finite) (hi : ∀ a ∉ F, Injective fun b ↦ f (a, b))
    (hl : HasNontrivialConvergentSequence L) (h : Space .half N) : Space .one X := by
  obtain ⟨v, l, hv, ht⟩ := hl
  constructor
  intro x s hs _
  let t n := s n \ F
  have hm (n) : (t n).Countable ∧ (t n).Infinite ∧ Converges x (t n) :=
    ⟨(hs n).1.mono sdiff_subset, (hs n).2.1.sdiff hF,
      fun U hu ↦ ((hs n).2.2 U hu).subset (sdiff_subset_sdiff sdiff_subset Subset.rfl)⟩
  obtain ⟨z, R, hd, hz, heq, hc⟩ := copies x t hm
  let w (i) := f (z i, v i)
  have hw (i) : r (w i) = z i := he _ _
  have sub (i n : ℕ) (hin : i ≤ n) : t i ⊆ z '' R n := by
    rw [heq]
    exact fun _ hy ↦ mem_iUnion₂.mpr ⟨i, hin, hy⟩
  have hinj {i j n} (hi' : i ∈ R n) (hij : w i = w j) : i = j := by
    have hmem : z i ∈ ⋃ k ≤ n, t k := heq n ▸ mem_image_of_mem z hi'
    obtain ⟨a, -, ha⟩ := mem_iUnion₂.mp hmem
    have he : z i = z j := (hw i).symm.trans ((congrArg r hij).trans (hw j))
    refine hv (hi _ ha.2 ?_)
    exact hij.trans (by simp [he, w])
  have inf (n) : (R n).Infinite := .of_image z ((hm n).2.1.mono (sub n n le_rfl))
  have conv (n) : Converges (f (x, l)) (w '' R n) := by
    intro W hW
    obtain ⟨U, hu, V, hV, hsub⟩ :=
      mem_nhds_prod_iff.mp (hf.continuousAt.preimage_mem_nhds hW)
    have hfin : (v ⁻¹' V)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht hV)
    have hbad : (R n \ z ⁻¹' U).Finite :=
      Set.Finite.of_injOn (f := z) (t := z '' R n \ U)
        (fun _ hk ↦ ⟨mem_image_of_mem _ hk.1, hk.2⟩)
        ((hz n).mono sdiff_subset) (hc n U hu)
    refine ((hbad.union hfin).image w).subset ?_
    rintro _ ⟨⟨k, hk, rfl⟩, hn⟩
    exact ⟨k, or_iff_not_imp_right.mpr fun hv' ↦ ⟨hk,
      fun hu' ↦ hn (hsub ⟨hu', not_not.mp hv'⟩)⟩, rfl⟩
  have hdis : Pairwise (Disjoint on fun n ↦ w '' R n) := by
    intro i j hij
    refine disjoint_left.mpr ?_
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
    exact disjoint_left.mp (hd hij) ha ((hinj hb he) ▸ hb)
  obtain ⟨A, -, hc, -, ha, hh⟩ := h.out (f (x, l)) (fun n ↦ w '' R n)
    (fun n ↦ ⟨(to_countable _).image _, (inf n).image (fun _ ha _ _ ↦ hinj ha), conv n⟩)
    (fun _ ↦ hdis)
  let B := (⋃ n, s n) ∩ r '' A
  have large (i) : (s i \ B).Finite := by
    change {n | (w '' R n \ A).Finite}.Infinite at hh
    obtain ⟨n, hn, hi⟩ := hh.exists_notMem_finite (finite_Iio i)
    refine (hF.union ((show (w '' R n \ A).Finite from hn).image r)).subset ?_
    intro a ha
    refine or_iff_not_imp_left.mpr fun han ↦ ?_
    obtain ⟨k, hk, rfl⟩ := sub i n (not_lt.mp hi) ⟨ha.1, han⟩
    exact ⟨w k, ⟨mem_image_of_mem _ hk, fun h ↦ ha.2
      ⟨mem_iUnion.mpr ⟨i, ha.1⟩, w k, h, hw k⟩⟩, hw k⟩
  refine ⟨B, inter_subset_left, (hc.image _).mono inter_subset_right,
    fun hf ↦ (hs 0).2.1 (.of_sdiff (large 0) hf), ?_, large⟩
  have ht' := ha.map hr
  rw [he] at ht'
  exact fun U hu ↦ (ht' _ hu).subset (sdiff_subset_sdiff inter_subset_right Subset.rfl)

open Copies in
/-- A convergent sequence of distinct labels forces α₁ in the copied space. -/
theorem one_of_half_copies [Nonempty X] (h : Space .half (WedgeOfCopies X L))
    (hl : HasNontrivialConvergentSequence L) : Space .one X := by
  change Space .half (Copies (WedgeOfCopies.base X) L) at h
  rw [WedgeOfCopies.base_eq X] at h
  let t := WedgeOfCopies.basePoint X
  refine one_of_labelled_copies (continuous_mk {t}) (continuous_proj (x₀ := t))
    (fun _ _ ↦ rfl) (finite_singleton t) ?_ hl h
  intro a ha i j he
  exact (Prod.mk.inj ((mk_eq_iff.mp he).resolve_right fun h ↦ ha h.1)).2

end TopologyByExample.Alpha
