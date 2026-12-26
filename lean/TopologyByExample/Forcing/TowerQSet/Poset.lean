/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Poset
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.Iteration.Listing

/-!
# The Laver-Prikry poset of a filter

A condition is a pair `(s, φ)` of a finite sequence of natural numbers and an assignment of a set of
values to each finite sequence, where the complement of each assigned set belongs to a given filter.
Extensions of `s` avoid the assigned values. The filter is given by a base `U`. The copies of such a
poset on `ω₁` exist under the continuum hypothesis and are σ-centred.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Avoid

namespace Tower

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U F R O e φ ψ : ZFSet.{u}}

/-- The assignments whose values are disjoint from members of `U`. -/
@[expose] noncomputable def dual (N : Set ZFSet.{u}) [TransitiveModel N] (U : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun φ ↦ ∀ u ∈ FS.{u}, ∃ D ∈ U, ∀ k ∈ D, ZFSet.pair u k ∉ φ)
    (powersetIn N (ZFSet.prod FS ZFSet.omega))

/-- Membership in the set of assignments. -/
theorem mem_dual : φ ∈ dual N U ↔ φ ∈ N ∧ φ ⊆ ZFSet.prod FS ZFSet.omega ∧
    ∀ u ∈ FS.{u}, ∃ D ∈ U, ∀ k ∈ D, ZFSet.pair u k ∉ φ :=
  ZFSet.mem_sep.trans (by rw [mem_powersetIn (prod_mem FS_mem omega_mem), and_assoc])

/-- The set of assignments belongs to the model. -/
theorem dual_mem (hU : U ∈ N) : dual N U ∈ N :=
  sep_mem_of_definable (((PureDelta0.ball 1 (PureDelta0.bex 3 (PureDelta0.ball 0
    (PureDelta0.pair_mem 2 0 3).not))).toDefinable1 (M := N) [FS, U]
      (by simp [FS_mem, hU])).of_iff fun _ _ ↦ Iff.rfl)
        (powersetIn_mem (prod_mem FS_mem omega_mem))

/-- The empty assignment is allowed. -/
theorem empty_dual (h : ∃ D, D ∈ U) : ∅ ∈ dual N U :=
  let ⟨D, hD⟩ := h
  mem_dual.mpr ⟨empty_mem N, ZFSet.empty_subset _,
    fun _ _ ↦ ⟨D, hD, fun _ _ ↦ ZFSet.notMem_empty _⟩⟩

/-- The union of two assignments is allowed. -/
theorem union_dual (h : ∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D') (hφ : φ ∈ dual N U)
    (hψ : ψ ∈ dual N U) : φ ∪ ψ ∈ dual N U := by
  obtain ⟨h1, h2, h3⟩ := mem_dual.mp hφ
  obtain ⟨h1', h2', h3'⟩ := mem_dual.mp hψ
  refine mem_dual.mpr ⟨union_mem h1 h1', fun z hz ↦ (ZFSet.mem_union.mp hz).elim (h2 ·) (h2' ·),
    fun u hu ↦ ?_⟩
  obtain ⟨D, hD, h4⟩ := h3 u hu
  obtain ⟨D', hD', h4'⟩ := h3' u hu
  obtain ⟨E, hE, h5, h5'⟩ := h D hD D' hD'
  exact ⟨E, hE, fun k hk hp ↦ (ZFSet.mem_union.mp hp).elim (h4 k (h5 hk)) (h4' k (h5' hk))⟩

/-- Under the continuum hypothesis each such poset has a copy on `ω₁`. -/
theorem exists_isCopy (hCH : CHIn N) (hFM : F ∈ N)
    (hFs : F ⊆ powersetIn N (ZFSet.prod FS ZFSet.omega)) (hz : ∅ ∈ F) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
    ∃ e ∈ N, IsCopy F R (aleph1In N) e := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hFS : FS.{u} ∈ N := FS_mem
  have hFi : HasInjectionIn N F (aleph1In N) := by
    have hp := prod_mem hFS hW
    refine hasInjectionIn_trans hFM (powersetIn_mem hp) h1 (hasInjectionIn_of_subset hFM
      hFs)
      (hasInjectionIn_trans (powersetIn_mem hp) (powersetIn_mem hW) h1
        (hasInjectionIn_powersetIn_of_hasInjectionIn hp hW ?_) hCH)
    exact hasInjectionIn_trans hp (prod_mem hW hW) hW
      (hasInjectionIn_prod_map hFS hW hW hW isCountableIn_finSeqs_omega (hasInjectionIn_refl hW))
      (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  let C := ZFSet.prod FS.{u} F
  have hC : C ∈ N := prod_mem hFS hFM
  have hz0 : ZFSet.pair ∅ ∅ ∈ C := ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hz⟩
  have hCi : HasInjectionIn N C (aleph1In N) :=
    hasInjectionIn_trans hC (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hFS hFM h1 h1
      (hasInjectionIn_trans hFS hW h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)) hFi)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨e, he, hef, hes, he0⟩ := exists_pointed h1 hC (omega_subset_aleph1In ZFSet.omega_zero)
    hz0 (hasSurjectionIn_of_hasInjectionIn hC h1 hz0 hCi)
  let R := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N, p = ZFSet.pair ξ η ∧
    ∃ s ∈ FS.{u}, ∃ t ∈ FS.{u}, ∃ φ ∈ F, ∃ ψ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧
      ZFSet.pair η (ZFSet.pair t ψ) ∈ e ∧ ALe s φ t ψ) (ZFSet.prod (aleph1In N) (aleph1In N))
  have hR : R ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 8
        ((pair_pair_mem 5 3 1 10).and ((pair_pair_mem 4 2 0 10).and (delta0_ale 11 8 2 3 1
          0)))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [aleph1In N, FS, F, e, ZFSet.omega]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem h1 h1)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ ↦ and_congr_right fun _ ↦ exists_congr fun η ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun s ↦
        and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
        exists_congr fun φ ↦ and_congr_right fun _ ↦ exists_congr fun ψ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ale_iff
  refine ⟨R, hR, ZFSet.sep_subset, e, he, ⟨fun ξ hξ ↦ ?_, fun s hs φ hφ ↦ ?_, ⟨∅,
    omega_subset_aleph1In ZFSet.omega_zero, rfl, he0⟩, ⟨∅, hz, rfl⟩, ?_⟩⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
    exact ⟨s, hs, φ, hφ, hc⟩
  · obtain ⟨ξ, hξ, h⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩)
    exact ⟨ξ, hξ, h⟩
  · intro ξ hξ η hη s hs t ht φ hφ ψ hψ h h'
    constructor
    · intro hp
      obtain ⟨-, ξ', -, η', -, hp, s', -, t', -, φ', -, ψ', -, h1, h2, hle⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h' h2)
      exact hle
    · exact fun hle ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl,
        s, hs, t, ht, φ, hφ, ψ, hψ, h, h', hle⟩

/-- Conditions with the same finite sequence form centred sets, and there are countably many
finite sequences. -/
theorem isSigmaCentredIn_of_copy (h : IsCopy F R O e) (hFM : F ∈ N) (hz : ∅ ∈ F)
    (hu : ∀ φ ∈ F, ∀ ψ ∈ F, φ ∪ ψ ∈ F)
    {P : ForcingPoset N} (hP : P.P = O) (hR : P.le = R) (he : e ∈ N) : IsSigmaCentredIn N P := by
  subst hP hR
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  have hQ : powersetIn N P.P ∈ N := powersetIn_mem P.P_mem
  let C (s : ZFSet.{u}) := ZFSet.sep (fun ξ ↦ ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) P.P
  have hC {s : ZFSet.{u}} (hs : s ∈ FS.{u}) : C s ∈ powersetIn N P.P := by
    refine (mem_powersetIn P.P_mem).mpr ⟨?_, ZFSet.sep_subset⟩
    have hraw := PureDelta0.bex.{u} 1 (pair_pair_mem 1 3 0 4)
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [F, s, e]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) P.P_mem
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      exacts [hFM, TransitiveModel.trans hFS hs, he]
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  let g := ZFSet.sep (fun p ↦ ∃ s ∈ FS.{u}, ∃ X ∈ powersetIn N P.P, p = ZFSet.pair s X ∧
    ∀ ξ ∈ P.P, ξ ∈ X ↔ ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e)
      (ZFSet.prod FS (powersetIn N P.P))
  have hg : g ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff (PureDelta0.bex 7 (pair_pair_mem 1 3 0 9))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [FS, powersetIn N P.P, P.P, F, e]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem hFS hQ)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      exacts [hFS, hQ, P.P_mem, hFM, he]
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  have hgm {s X : ZFSet.{u}} : ZFSet.pair s X ∈ g ↔ s ∈ FS.{u} ∧ X = C s := by
    constructor
    · intro hp
      obtain ⟨hp, s', hs, X', hX, he, hi⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨hs, ZFSet.ext fun ξ ↦ ⟨fun hξ ↦ ?_, fun hξ ↦ ?_⟩⟩
      · have := ((mem_powersetIn P.P_mem).mp hX).2 hξ
        exact ZFSet.mem_sep.mpr ⟨this, (hi ξ this).mp hξ⟩
      · exact (hi ξ (ZFSet.mem_sep.mp hξ).1).mpr (ZFSet.mem_sep.mp hξ).2
    · rintro ⟨hs, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hC hs⟩, s, hs, _, hC hs, rfl,
        fun ξ hξ ↦ ZFSet.mem_sep.trans (and_iff_right hξ)⟩
  have hr : ran g ∈ N := ran_mem hg
  refine ⟨ran g, hr, ?_, fun X hX ↦ ?_, fun ξ hξ ↦ ?_⟩
  · refine hasInjectionIn_trans hr hFS hW (hasInjectionIn_of_hasSurjectionIn hr hFS
      ⟨g, hg, ⟨fun p hp ↦ ?_, fun s hs ↦ ⟨C s, hgm.mpr ⟨hs, rfl⟩, fun X hX ↦ (hgm.mp hX).2⟩⟩,
        fun X hX ↦ ?_⟩) isCountableIn_finSeqs_omega
    · obtain ⟨s, hs, X, hX, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hp⟩⟩
    · obtain ⟨s, hs⟩ := mem_ran.mp hX
      exact ⟨s, (hgm.mp hs).1, hs⟩
  · obtain ⟨s, hsX⟩ := mem_ran.mp hX
    obtain ⟨hs, rfl⟩ := hgm.mp hsX
    refine ⟨ZFSet.sep_subset, fun A hA hAC ⟨n, f, hf, hfb⟩ ↦ ?_⟩
    have aux (k : ℕ) : ∀ B ∈ N, B ⊆ C s → ∀ g ∈ N, IsBijection (zfNat k) B g →
        ∃ ξ ∈ C s, ∀ η ∈ B, ZFSet.pair ξ η ∈ P.le := by
      induction k with
      | zero =>
        intro B _ _ g _ hgB
        obtain ⟨ξ, hξ, hc⟩ := h.surj s hs ∅ hz
        refine ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, ∅, hz, hc⟩, fun η hη ↦ ?_⟩
        obtain ⟨i, hi, _⟩ := hgB.2.2 η hη
        exact (ZFSet.notMem_empty _ hi).elim
      | succ k ih =>
        intro B hB hBC g hg hgB
        obtain ⟨η, hη, h1, h2, h3⟩ := isBijection_sdiff_singleton hB hg hgB
        obtain ⟨ξ, hξ, hle⟩ := ih _ h1 (fun x hx ↦ hBC (ZFSet.mem_sdiff.mp hx).1) _ h2 h3
        obtain ⟨hξP, φ, hφ, hcξ⟩ := ZFSet.mem_sep.mp hξ
        obtain ⟨hηP, ψ, hψ, hcη⟩ := ZFSet.mem_sep.mp (hBC hη)
        have hχ := hu φ hφ ψ hψ
        obtain ⟨ζ, hζ, hcζ⟩ := h.surj s hs _ hχ
        refine ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, _, hχ, hcζ⟩, fun x hx ↦ ?_⟩
        by_cases hxη : x = η
        · subst hxη
          exact (h.le_iff ζ hζ x hηP s hs s hs _ hχ ψ hψ hcζ hcη).mpr
            (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
        · exact IsCopy.trans h hζ hξP (ZFSet.mem_sep.mp (hBC hx)).1
            ((h.le_iff ζ hζ ξ hξP s hs s hs _ hχ φ hφ hcζ hcξ).mpr
              (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h)))
            (hle x (ZFSet.mem_sdiff.mpr ⟨hx, fun h ↦ hxη (ZFSet.mem_singleton.mp h)⟩))
    obtain ⟨ξ, hξ, hle⟩ := aux n A hA hAC f hf hfb
    exact ⟨ξ, (ZFSet.mem_sep.mp hξ).1, hle⟩
  · obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
    exact ⟨C s, mem_ran.mpr ⟨s, hgm.mpr ⟨hs, rfl⟩⟩, ZFSet.mem_sep.mpr ⟨hξ, φ, hφ, hc⟩⟩

end Tower

end TopologyByExample.Forcing
