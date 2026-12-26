/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Basic
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.SubOstaszewski.Preserve

/-!
# Systems of neighbourhoods which are hit by narrow families

Let `w` be a natural number or `∞`. A family of finite sets of countable ordinals is narrow if the
size of its members is bounded by some natural number `k ≤ w`; if `w = ∞`, then all families of
subsets of one countable ordinal are narrow as well. A system of neighbourhoods on `ω₁` has hits of
width `w` if all neighbourhoods of all late points contain members of each unbounded narrow family.
If `w` is at least one, then such a system is dense and countably compact. The full systems are the
case `w = ∞`. The case `w = 1`, where the families consist of single points, does not bound the
number `𝔟`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit

/-- The sizes of the members of `Y` are bounded by a natural number `k ≤ w`, or `w` is infinite and
all members are subsets of one countable ordinal. -/
@[expose] def Narrow (w : ℕ∞) (N : Set ZFSet.{u}) [TransitiveModel N] (Y : ZFSet.{u}) : Prop :=
  (w = ⊤ ∧ ∃ β ∈ aleph1In N, ∀ F ∈ Y, F ⊆ β) ∨
    ∃ k : ℕ, (k : ℕ∞) ≤ w ∧ ∀ F ∈ Y, {x | x ∈ F}.encard ≤ k

/-- All late points are limits of each narrow unbounded family of finite sets. -/
@[expose] def IsHitIn (w : ℕ∞) (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, Y ⊆ finSets N → Narrow w N Y → Unbdd N T Y → HasLimits N T Y

variable {w : ℕ∞} {N : Set ZFSet.{u}} [TransitiveModel N] {T Y : ZFSet.{u}}

theorem narrow_top : Narrow ⊤ N Y ↔ Small N Y := by
  simp [Narrow, Small]

/-- The full systems are the systems with hits of infinite width. -/
theorem isHitIn_top : IsHitIn ⊤ N T ↔ IsFullIn N T := by
  simp only [IsHitIn, IsFullIn, narrow_top]

theorem Narrow.mono_width {v : ℕ∞} (h : Narrow v N Y) (hv : v ≤ w) : Narrow w N Y :=
  h.imp (fun ⟨hw, h⟩ ↦ ⟨top_le_iff.mp (hw ▸ hv), h⟩) fun ⟨k, hk, h⟩ ↦ ⟨k, hk.trans hv, h⟩

/-- Systems with wide hits have narrow hits. -/
theorem IsHitIn.mono_width {v : ℕ∞} (h : IsHitIn w N T) (hv : v ≤ w) : IsHitIn v N T :=
  fun Y hY hYs hn ↦ h Y hY hYs (hn.mono_width hv)

theorem Narrow.mono {A : ZFSet.{u}} (h : Narrow w N A) (hY : Y ⊆ A) : Narrow w N Y :=
  h.imp (fun ⟨hw, β, hβ, h⟩ ↦ ⟨hw, β, hβ, fun F hF ↦ h F (hY hF)⟩)
    fun ⟨k, hk, h⟩ ↦ ⟨k, hk, fun F hF ↦ h F (hY hF)⟩

theorem narrow_congr {M : Set ZFSet.{u}} [TransitiveModel M] (h1 : aleph1In N = aleph1In M) :
    Narrow w N Y ↔ Narrow w M Y := by
  unfold Narrow
  rw [h1]

/-- A system with hits is dense. -/
theorem IsHitIn.isDenseIn (hw1 : 1 ≤ w) (h : IsHitIn w N T)
    (hle : ∀ a ∈ aleph1In N, ∀ n ∈ ZFSet.omega.{u}, ∀ b,
    Nb T a n b → b = a ∨ b ∈ a) : IsDenseIn N T := by
  intro Y hY hYs hYc
  have hw := aleph1In_mem (M := N)
  have hS {F : ZFSet.{u}} : F ∈ ZFSet.sep (fun F ↦ ∃ y ∈ Y, F = {y}) (finSets N) ↔
      ∃ y ∈ Y, F = {y} := by
    refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
    rintro ⟨y, hy, rfl⟩
    refine mem_finSets.mpr ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hYs hy, ?_⟩
    simp
  have hd : Definable1 N fun F ↦ ∃ y ∈ Y, F = {y} :=
    ((PureDelta0.bex.{u} 1 ((PureDelta0.mem 0 1).and (PureDelta0.ball 1
      (PureDelta0.eq 0 1)))).toDefinable1 (M := N) [Y] (by simp [hY])).of_iff fun ρ _ ↦ by
        refine exists_congr fun y ↦ and_congr_right fun _ ↦ ?_
        change (y ∈ ρ 0 ∧ ∀ x ∈ ρ 0, x = y) ↔ ρ 0 = {y}
        rw [ZFSet.ext_iff]
        simp only [ZFSet.mem_singleton]
        exact ⟨fun h x ↦ ⟨h.2 x, fun hx ↦ hx ▸ h.1⟩, fun h ↦ ⟨(h y).mpr rfl, fun x ↦ (h x).mp⟩⟩
  obtain ⟨β, hβ, hl⟩ := h _ (sep_mem_of_definable hd finSets_mem) ZFSet.sep_subset
    (.inr ⟨1, by simpa using hw1, fun F hF ↦ by
      obtain ⟨y, -, rfl⟩ := hS.mp hF
      simp⟩) fun c hc ↦ by
        obtain ⟨β, hβ, hb⟩ := exists_bound_cov hle hc
        obtain ⟨y, hy, hβy⟩ := unbounded_of_uncountable_aleph1 hY hYs hYc β hβ
        exact ⟨_, hS.mpr ⟨y, hy, rfl⟩, fun x hx hcx ↦ ZFSet.mem_asymm hβy
          (hb y (ZFSet.mem_singleton.mp hx ▸ hcx))⟩
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨F, hF, hFa⟩ := hl a ha hβa n hn
  obtain ⟨y, hy, rfl⟩ := hS.mp hF
  exact ⟨y, hy, hFa y (ZFSet.mem_singleton.mpr rfl)⟩

/-- A system with hits in a larger model with the same `ω₁` is a dense system there. -/
theorem IsDenseSystemIn.mono_hit (hw1 : 1 ≤ w) {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : IsDenseSystemIn M T) (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) (hf : IsHitIn w N T) :
    IsDenseSystemIn N T :=
  h.mono hMN h1 (hf.isDenseIn hw1 fun _ _ _ hn _ hb ↦ h.nb_le hn hb)

/-- A system with hits is countably compact. -/
theorem IsDenseSystemIn.isCompactIn_of_hit (hw1 : 1 ≤ w) (h : IsDenseSystemIn N T)
    (hf : IsHitIn w N T) : IsCompactIn N T := by
  intro f hfN hff
  have hW := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hi := isFunction_of_isFunc hff
  have hp (i : ℕ) : ZFSet.pair (zfNat i) (apply f (zfNat i)) ∈ f :=
    pair_apply_mem hi ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega i)
  have hv (i : ℕ) : apply f (zfNat i) ∈ aleph1In N := apply_mem_codomain hff (zfNat_mem_omega i)
  suffices ∃ x ∈ aleph1In N, ∀ n k : ℕ, ∃ i > k, Nb T x (zfNat n) (apply f (zfNat i)) by
    obtain ⟨x, hx, h⟩ := this
    refine ⟨x, hx, fun n hn k hk ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨i, hki, h⟩ := h n k
    exact ⟨_, zfNat_mem_omega i, zfNat_mem_iff.mpr hki, _, hp i, h⟩
  by_cases hc : ∃ c ∈ codes N, ∀ k, ∃ i > k, Cov N T c (apply f (zfNat i))
  · obtain ⟨c, hc, hk⟩ := hc
    by_contra! hno
    obtain ⟨hKW, hK⟩ := h.cpt_cov (mem_codes.mp hc).2
    choose! n k hnk using hno
    obtain ⟨Z, hZ, hZf, hcov⟩ := hK n
    obtain ⟨m, hm⟩ := (hZf.image k).bddAbove
    obtain ⟨i, hi, hci⟩ := hk m
    obtain ⟨z, hz, hzi⟩ := hcov _ hci
    exact hnk z (hKW z (hZ hz)) i ((hm ⟨z, hz, rfl⟩).trans_lt hi) hzi
  push Not at hc
  have hr : IsCountableIn N (ran f) := isCountableIn_of_hasInjectionIn (ran_mem hfN) hw
    (hasInjectionIn_ran_of_func hw hfN hff) isCountableIn_omega
  have hrs : ran f ⊆ aleph1In N := fun b hb ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp (hff.1 hi)).2
  obtain ⟨γ, hγ, hγr⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hfN) hrs hr
  let Y := ZFSet.sep (fun F ↦ ∃ y ∈ ran f, y ∈ F ∧ ∀ x ∈ F, x = y) (finSets N)
  have hY : Y ∈ N := sep_mem_of_definable (((PureDelta0.bex_ran.{u} 1 ((PureDelta0.mem 0 1).and
    (PureDelta0.ball 1 (PureDelta0.eq 0 1)))).toDefinable1 (M := N) [f] (by
      simp [hfN])).of_iff fun _ _ ↦ Iff.rfl) finSets_mem
  obtain ⟨β, hβ, hl⟩ := hf Y hY ZFSet.sep_subset (.inr ⟨1, by simpa using hw1, fun F hF ↦ by
    obtain ⟨-, y, -, -, h⟩ := ZFSet.mem_sep.mp hF
    exact_mod_cast Set.encard_le_one_iff.mpr fun a b ha hb ↦ (h a ha).trans (h b hb).symm⟩)
    fun c hcc ↦ by
      obtain ⟨k, hk⟩ := hc c hcc
      refine ⟨{apply f (zfNat (k + 1))}, ZFSet.mem_sep.mpr ⟨mem_finSets.mpr
        ⟨fun x hx ↦ ?_, by simp⟩, _, mem_ran.mpr ⟨_, hp (k + 1)⟩, ZFSet.mem_singleton.mpr rfl,
          fun x hx ↦ ZFSet.mem_singleton.mp hx⟩, fun x hx ↦ ?_⟩
      · exact ZFSet.mem_singleton.mp hx ▸ hv _
      · exact ZFSet.mem_singleton.mp hx ▸ hk _ (Nat.lt_succ_self k)
  obtain ⟨x, hx, hlt⟩ := exists_finite_bound (N := N) (F := {β, γ}) (by simp) (by simp [hβ, hγ])
  have hxr (i : ℕ) : x ≠ apply f (zfNat i) := fun he ↦
    ZFSet.mem_asymm (hlt γ (by simp)) (he ▸ hγr _ (mem_ran.mpr ⟨_, hp i⟩))
  choose s hs using fun i ↦ h.nb_separate hx (hv i) (hxr i)
  refine ⟨x, hx, fun n k ↦ ?_⟩
  let m := max n ((Finset.range (k + 1)).sup s)
  obtain ⟨F, hF, hFx⟩ := hl x hx (hlt β (by simp)) _ (zfNat_mem_omega m)
  obtain ⟨-, y, hy, hyF, -⟩ := ZFSet.mem_sep.mp hF
  obtain ⟨i, hiy⟩ := mem_ran.mp hy
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hiy)).1
  obtain rfl := hi.2 _ _ _ (hp i) hiy
  have hxm := hFx _ hyF
  refine ⟨i, not_le.mp fun hik ↦ hs i (apply f (zfNat i)) (h.nb_anti (le_trans (Finset.le_sup
    (f := s) (Finset.mem_range.mpr (Nat.lt_succ_of_le hik))) (le_max_right _ _)) hxm)
      (h.2.1 _ (hv i) _ (zfNat_mem_omega _)), h.nb_anti (le_max_left _ _) hxm⟩

end TopologyByExample.Forcing.SubOstaszewski
