/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Tests.MotiveTest
public import TopologyByExample.Forcing.Capture.Signs.Tests.Preserves
public import TopologyByExample.Forcing.Capture.Signs.Tests.Tame
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Closing a stage under the numerical tests

For each finite template the estimate from the joint test gives an
ordinal bound. On a club the estimates are therefore valid for all
earlier templates and every parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Check

open Germ Program CaptureFrame CaptureVertices Filter

variable {W g v e A H c t f l a b n m r d k Z δ ξ q u : ZFSet.{u}}
  {P J : Size.{u}} {K : Columns.{u}} {D : Device.{u}}

theorem earlier_test (F : Frame V S X B) (hs : Stored V S B) (h : Reserve V P J K)
    (hg : older u ∈ B) (ha : low u ∈ V) :
    Binary S B (Earlier K u) := by
  have a := F.alg
  have h₁ := binary_row a hg
  have h₂ := h.test F hs ha
  exact Read.of_iff a.toDomain (Read.and a (h₂.app (.var 1)) h₁) fun _ _ ↦
    ⟨fun x ↦ ⟨x.1.1, x.2, x.1.2⟩, fun x ↦ ⟨⟨x.1, x.2.2⟩, x.2.1⟩⟩

theorem parts (hu : u ∈ templates B r ξ) :
    scope u ∈ B ∧ older u ∈ B ∧ {x | x ∈ atoms u}.Finite ∧ {x | x ∈ fields u}.Finite ∧
    (∀ z ∈ fields u, (unpack z).2 ∈ B) ∧ low u ∈ pool ξ ∧
    bound u ∈ ZFSet.omega ∧ tolerance u ∈ ZFSet.omega ∧ quota u ∈ ZFSet.omega := by
  obtain ⟨W, g, A, c, H, a, d, n, k, rfl⟩ := cases_template hu
  obtain ⟨⟨⟨hw, hg⟩, ha, -⟩, ⟨hh, ha'⟩, hd, hn, hk⟩ := mem_templates.mp hu
  simp only [scope, older, atoms, fields, low, bound, tolerance, quota, key, unpack_pair]
  refine ⟨early_sub hw, early_sub hg, ha.1, hh.1, ?_, mem_pool.mpr ha', hd, hn, hk⟩
  intro z hz
  obtain ⟨v, -, e, he, rfl⟩ := ZFSet.mem_prod.mp (hh.2 hz)
  rw [unpack_pair]
  exact early_sub he

theorem exists_bound (F : Frame V S X B) (hs : Stored V S B) (hr : Ranked V B r)
    (h : Reserve V P J K) (sel : Selects V (language F) J K) (hc : D.Correct q)
    (ξ) (hξ : ξ ∈ aleph1In V) (u) (hu : u ∈ templates B r ξ) :
    ∃ η ∈ aleph1In V, Preserves V S B r D q J K u η := by
  classical
  by_cases hsu : Suitable S B u
  · obtain ⟨hw, hg, ha, hf, ht, hl, hd, hn, hk⟩ := parts hu
    obtain ⟨d, hd⟩ := mem_omega_iff.mp hd
    obtain ⟨n, hn⟩ := mem_omega_iff.mp hn
    obtain ⟨k, hk⟩ := mem_omega_iff.mp hk
    let _ : Fintype {x // x ∈ atoms u} := ha.fintype
    let _ : Fintype {x // x ∈ fields u} := hf.fintype
    let A := (Fintype.equivFin {x // x ∈ atoms u}).symm
    let H := (Fintype.equivFin {x // x ∈ fields u}).symm
    let M : Motive S B (scope u) _ _ :=
      { prior := Earlier K u
        test := earlier_test F hs h hg (trans (pool_mem (trans aleph1In_mem hξ)) hl)
        nat := fun _ _ x ↦ x.1
        names := fun i ↦ A i
        lists := fun i ↦ mem_arrays.mp (hsu.2.1 _ (A i).property)
        bases := fun j ↦ (unpack (H j).val).1
        valid := fun j ↦ basis_iff.mp (hsu.2.2 _ (H j).property)
        tables := fun j ↦ (unpack (H j).val).2
        written := fun j ↦ ht _ (H j).property }
    let e i := decide ((A i).val ∈ yes u)
    obtain ⟨β, hβ, v, hv, g, hg', htest⟩ :=
      Motive.test_signs F hs h sel hw hsu.1 (M.refineAt F hs d) e n k
    obtain ⟨γ, hγ, hγ₁, hγ₂⟩ := exists_mem_aleph1In_above (hr.rank hv.mem) (hr.rank hg')
    obtain ⟨η, hη, hη₁, hη₂⟩ := exists_mem_aleph1In_above hβ hγ
    refine ⟨_, hη, fun _ t ht' hall hsc Z _ hgr b hb hi he ↦ ?_⟩
    have hsub := sub_stage hη hη₂
    have hpass := hgr v (mem_early.mpr ⟨hv.mem, hsub hγ₁⟩) hv g
      (mem_early.mpr ⟨hg', hsub hγ₂⟩) t ht'
    rw [hk] at hi
    have hhigh : Beyond V β k b :=
      ⟨mem_pool.mp hb, (bound_iff (mem_pool.mp hb)).mp hi, fun _ hx _ hy ↦
        he _ hx (sub_stage hη hη₁ hy)⟩
    have hready : (M.refineAt F hs d).Ready J t d := by
      refine ⟨fun i ↦ hall _ (A i).property, fun _ x _ _ ↦ x.2.1 _ _,
        fun _ x ↦ x.2.2, fun m ↦ h.mono (hsc _ (zfNat_mem_omega m)) ?_⟩
      rintro l _ ⟨xo, xi, xd, xa, xl⟩
      refine ⟨⟨xo, fun i j hij ↦ A.injective (Subtype.ext
        (xi _ (A i).property _ (A j).property hij)), fun j ↦ ?_⟩,
        fun i j _ hj ↦ xa _ (A i).property _ (A j).property _ (zfNat_mem_iff.mpr hj),
        fun j ↦ (hc.faint ..).mp (xl _ (H j).property)⟩
      rw [hd] at xd
      exact (hc.bounded ..).mp (xd _ (H j).property)
    refine h.mono (htest _ ht' d hready Z hpass b hhigh) ?_
    rintro l _ ⟨⟨xo, xm, xt⟩, xk⟩
    refine ⟨xo.1, ?_, ?_, xk⟩
    · intro f hf
      obtain ⟨i, hi⟩ := A.surjective ⟨f, hf⟩
      have hh := xm i
      change atLetter (A i).val t l ∈ Z ↔ decide ((A i).val ∈ yes u) = true at hh
      simpa only [hi, decide_eq_true_eq] using hh
    intro z hz
    obtain ⟨j, hj⟩ := H.surjective ⟨z, hz⟩
    rw [hn, hc.pass]
    have hh := xt j
    simpa only [Motive.field, Motive.refineAt, M, hj] using hh
  exact ⟨ξ, hξ, fun h ↦ (hsu h).elim⟩

theorem closure (F : Frame V S X B) (hs : Stored V S B) (hr : Ranked V B r)
    (h : Reserve V P J K) (sel : Selects V (language F) J K) (hq : q ∈ V)
    (hc : D.Correct q) :
    ∀ᶠ δ in clubs V, ∀ u ∈ templates B r δ, Preserves V S B r D q J K u δ := by
  filter_upwards [club_limit V, (growth hr).reflect (preserves_def F hs hr h D hq)
    (exists_bound F hs hr h sel hc)] with δ hδ hcl u hu
  obtain ⟨ξ, hξ, hp⟩ := hcl _ hu
  have hsub := sub_stage hδ.1 hξ
  exact fun hh t ht ha hsc Z hz hg b hb hi he ↦
    hp hh t ht ha hsc Z hz (hg.sub (hr.growth.mono hsub)) b hb hi
      fun _ h _ hy ↦ he _ h (hsub hy)

end Check

end TopologyByExample.Forcing.CaptureSmall
