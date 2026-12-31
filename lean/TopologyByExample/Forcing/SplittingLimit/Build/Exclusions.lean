/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Frame
public import TopologyByExample.Forcing.SplittingLimit.Build.History
import TopologyByExample.Forcing.Cardinals.CountableCovers

/-!
# Compact exclusions for point tests

Each record excludes the projections of its finite blocks. Including the projection
of the centre makes the exclusion closed, since the blocks converge uniformly to
that centre. Finite lists of records give countably many countable closed tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b H R K F t x r e n : ZFSet.{u}}

/-- Include the limiting projection as well as every projected witness. -/
def Shadow (r b x : ZFSet.{u}) : Prop := x = centre r ∩ b ∨ Occurs r b x

/-- The projections from comparable higher records in F. -/
def exclusion (V : Set ZFSet.{u}) [TransitiveModel V] (b F : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ r ∈ F, b ⊆ low r ∧ Shadow r b x) (powersetIn V b)

theorem mem_exclusion : x ∈ exclusion V b F ↔
    x ∈ powersetIn V b ∧ ∃ r ∈ F, b ⊆ low r ∧ Shadow r b x := ZFSet.mem_sep

theorem exclusion_mem (hb : b ∈ V) (hf : F ∈ V) : exclusion V b F ∈ V :=
  sep_mem_of_definable (by unfold Shadow; zfdef) (powersetIn_mem hb)

theorem free_of_not_mem (hx : x ∈ powersetIn V (low t)) (hn : x ∉ exclusion V (low t) F) :
    Free t F x := fun r hr hl _ he ↦ hn (mem_exclusion.mpr ⟨hx, r, hr, hl, .inr he⟩)

theorem exclusion_mono (hs : F ⊆ R) : exclusion V b F ⊆ exclusion V b R := by
  intro x hx
  obtain ⟨hm, r, hr, he⟩ := mem_exclusion.mp hx
  exact mem_exclusion.mpr ⟨hm, r, hs hr, he⟩

private theorem shadow_count (hb : b ∈ V) (hr : r ∈ V) (hs : Sound V a r) :
    IsCountableIn V (ZFSet.sep (fun x ↦ b ⊆ low r ∧ Shadow r b x) (powersetIn V b)) := by
  let P := fun n x ↦ ∃ d ∈ block r n, d ∩ b = x
  have hp : Definable2 V P := by unfold P; zfdef
  have hm := powersetIn_mem hb
  have hh : ∀ n ∈ ZFSet.omega, IsCountableIn V (ZFSet.sep (P n) (powersetIn V b)) := by
    intro n hn
    have hn' := trans (M := V) omega_mem hn
    apply isCountableIn_of_finite (sep_mem_of_definable (by zfdef [hp]) hm)
    refine ((hs.finite hr hn).image (fun d ↦ d ∩ b)).subset ?_
    intro x hx
    obtain ⟨d, hd, he⟩ := (ZFSet.mem_sep.mp hx).2
    exact ⟨d, hd, he⟩
  have hc := isCountableIn_biUnion omega_mem hm isCountableIn_omega hp hh
  have ho : ZFSet.sep (Occurs r b) (powersetIn V b) ∈ V :=
    sep_mem_of_definable (by zfdef) hm
  have ht := inter_mem (centre_mem hr) hb
  refine isCountableIn_of_subset (sep_mem_of_definable (by unfold Shadow; zfdef) hm)
    (insert_mem ht ho) ?_ (isCountableIn_insert ht ho hc)
  intro x hx
  obtain ⟨hx, _, h⟩ := ZFSet.mem_sep.mp hx
  exact ZFSet.mem_insert_iff.mpr (h.imp_right fun h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩)

theorem exclusion_count (hb : b ∈ V) (hf : F ∈ V) (hc : IsCountableIn V F)
    (hs : ∀ r ∈ F, Sound V a r) : IsCountableIn V (exclusion V b F) :=
  isCountableIn_biUnion hf (powersetIn_mem hb) hc
    (R := fun r x ↦ b ⊆ low r ∧ Shadow r b x) (by unfold Shadow; zfdef)
    fun _ hr ↦ shadow_count hb (trans hf hr) (hs _ hr)

private theorem outside_shadow (he : IsInjection b ZFSet.omega e)
    (hr : r ∈ V) (hs : Sound V a r) (hl : b ⊆ low r)
    (hx : x ⊆ b) (hn : ¬ Shadow r b x) :
    Late (fun k ↦ ∀ y, Shadow r b y → ¬ Hits y (disc b e x k)) := by
  have hne : x ≠ centre r ∩ b := fun he ↦ hn (.inl he)
  obtain ⟨i, hi, hd⟩ := exists_coordinate hx (show centre r ∩ b ⊆ b from zfInter_subset_right) hne
  rw [ZFSet.mem_inter, and_iff_left hi] at hd
  have hhood := hood_mem (x := centre r) (low_mem hr)
    (singleton_mem_finSubsetsIn (low_mem hr) (hl hi))
  obtain ⟨j, hj, hg⟩ := hs.converges hhood hits_self
  have hey : Late fun k ↦ ∀ n ∈ j, ∀ d ∈ block r n, ¬ Hits (d ∩ b) (disc b e x k) := by
    refine late_fin (omega_fin hj) fun n hh ↦ ?_
    refine late_fin (hs.finite hr (omega_sub hj hh)) fun d hd ↦ ?_
    have hh' : x ≠ d ∩ b := fun he ↦ hn (.inr ⟨n, omega_sub hj hh, d, hd, he.symm⟩)
    exact (disc_apart he hx zfInter_subset_right hh').mono fun _ _ h h' ↦ h _ h' hits_self
  refine ((late_window he hi).and hey).mono fun k _ h y hy hhit ↦ ?_
  have hxy := (hits_hood.mp hhit i h.1).symm
  rcases hy with rfl | ⟨n, hm, d, hmem, rfl⟩
  · rw [ZFSet.mem_inter, and_iff_left hi] at hxy
    exact hd hxy
  rcases omega_comp hm hj with hle | hlt
  · rw [ZFSet.mem_inter, and_iff_left hi] at hxy
    exact hd (hxy.trans (hits_hood.mp (hg _ hm hle _ hmem) i (ZFSet.mem_singleton.mpr rfl)))
  exact h.2 _ hlt _ hmem hhit

theorem closed_exclusion (hb : b ∈ V) (hc : IsCountableIn V b)
    (hf : F ∈ V) (hfin : {r | r ∈ F}.Finite) (hs : ∀ r ∈ F, Sound V a r) :
    Closed V b (exclusion V b F) := by
  refine ⟨ZFSet.sep_subset, fun x hx hh ↦ ?_⟩
  by_contra hn
  obtain ⟨e, _, he⟩ := hc
  have ht : Late fun k ↦ ∀ r ∈ F, b ⊆ low r → ∀ y, Shadow r b y →
      ¬ Hits y (disc b e x k) := by
    refine late_fin hfin fun r hr ↦ ?_
    by_cases hl : b ⊆ low r
    · have hnot : ¬ Shadow r b x := fun h ↦ hn (mem_exclusion.mpr ⟨hx, r, hr, hl, h⟩)
      exact (outside_shadow he (trans hf hr) (hs r hr) hl
        ((mem_powersetIn hb).mp hx).2 hnot).mono fun _ _ h _ ↦ h
    exact .of_all fun _ _ h ↦ (hl h).elim
  obtain ⟨k, hk, ht⟩ := ht.exists
  obtain ⟨y, hy, h⟩ := hh _ (disc_mem hb he hk) hits_self
  obtain ⟨_, r, hr, hl, hs⟩ := mem_exclusion.mp hy
  exact ht r hr hl y hs h

/-- All finite lists can be supplied together in the preliminary tree test. -/
theorem exclusion_list (h : Frame V a H) (hr : Active V a (apply H a) R)
    (hb : b ∈ insert a a) :
    ∃ W, Exclusions V H b (forked H a b) W ∧
      ∀ F ∈ finSubsetsIn V R, exclusion V b F ∈ W := by
  have hm := h.at_mem hb
  have hc := isCountableIn_of_mem_aleph1In (below_small h.small hb)
  have hf := finSubsetsIn_mem hr.mem
  obtain ⟨W, hw, hcw, hl⟩ := countable_image hf (isCountableIn_finSubsetsIn hr.mem hr.count)
    (F := exclusion V b) (by unfold exclusion Shadow; zfdef)
    fun _ hx ↦ exclusion_mem hm (trans hf hx)
  refine ⟨W, ⟨forked_mem h.mem h.am hm, ZFSet.sep_subset, h.forks _ hb, hw, hcw, ?_⟩,
    fun F hF ↦ (hl _).mpr ⟨F, hF, rfl⟩⟩
  intro Q hQ
  obtain ⟨F, hF, rfl⟩ := (hl Q).mp hQ
  have hv := trans hf hF
  obtain ⟨hs, hfin⟩ := (mem_finSubsetsIn_iff hr.mem).mp hF
  have ht : ∀ r ∈ F, Sound V a r := fun r hx ↦ hr.sound r (hs hx)
  exact ⟨closed_exclusion hm hc hv hfin ht,
    exclusion_count hm hv (isCountableIn_of_finite hv hfin) ht⟩

end TopologyByExample.Forcing.SplittingLimit.Build
