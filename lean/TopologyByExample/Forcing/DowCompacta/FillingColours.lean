/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.FillingValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The finite colouring order preserves filling

For each requested value choose a countable sample whose petals
escape all finite lists of rows. Require the remaining choices to
avoid every row in the sample. On returning from the recursion,
a member of the sample avoids all the rows chosen since. This gives
a common extension for a finite list of values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel Filling

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W C d H R X f n : ZFSet.{u}}
  {hd : d ∈ V} {hH : H ∈ V}

private theorem misses (hs : Sparse V d W C R) {B : ZFSet.{u}} (hb : B ⊆ C)
    (hu : Frequent V W B) (hx : X ∈ V) (hc : IsCountableIn V X) :
    ∃ p ∈ B, ∀ t ∈ X, t ∉ petal d R p := by
  obtain ⟨γ, hγ, hm⟩ := hs X hx hc
  obtain ⟨ξ, hξ, p, hp, hγξ, hw⟩ := hu γ hγ
  exact ⟨p, hp, hm ξ hξ hγξ p (hb hp) hw⟩

private theorem combine (hW : W ∈ V) (hC : C ∈ V) (hc : C ⊆ (colourOrder hd hH).P)
    (hu : Frequent V W C) (hr : R ∈ V) (hfix : ∀ p ∈ C, Fixed d R p)
    (hs : Sparse V d W C R) (hR : Rows V d H) (ht : Tight V d H)
    (hf : f ∈ V) (hn : n ∈ V) (m : ℕ)
    (hv : ∀ v ∈ zfNat.{u} m, Frequent V W (candidates (aleph1In V) W C f n v))
    (hx : X ∈ V) (hxc : IsCountableIn V X) :
    ∃ q ∈ (colourOrder hd hH).P, Fixed d R q ∧ (∀ t ∈ X, t ∉ petal d R q) ∧
      ∀ v ∈ zfNat.{u} m, ∃ p ∈ candidates (aleph1In V) W C f n v,
        (colourOrder hd hH).Le q p := by
  induction m generalizing X with
  | zero =>
    obtain ⟨q, hq, hqX⟩ := misses hs (fun _ h ↦ h) hu hx hxc
    exact ⟨q, hc hq, hfix q hq, hqX, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  | succ m ih =>
    let B := candidates (aleph1In V) W C f n (zfNat m)
    have hB : B ∈ V := candidates_mem hW hC hf hn (zfNat_mem _)
    have hb : B ⊆ C := fun _ h ↦ (mem_candidates.mp h).1
    let Avoids (p : ZFSet.{u}) := ∀ t ∈ X, t ∈ d → ∀ y ∈ d, ∀ k ∈ ZFSet.omega,
      ZFSet.pair t k ∉ R → mark t y k ∉ p
    have hA : ZFSet.sep Avoids B ∈ V := sep_mem_of_definable (by unfold Avoids mark; zfdef) hB
    have ha : ZFSet.sep Avoids B ⊆ C := ZFSet.sep_subset.trans hb
    obtain ⟨L, -, hl, -, Y, hy, -, hyc, hbound, he⟩ :=
      escaping_sample hR ht hA (ha.trans hc) hr (fun Z hz hzc ↦ by
        obtain ⟨p, hp, hfree⟩ := misses hs hb (hv _ (ZFSet.mem_insert _ _)) (union_mem hx hz)
          (isCountableIn_union hx hz hxc hzc)
        refine ⟨p, ZFSet.mem_sep.mpr ⟨hp, ?_⟩, fun t ht ↦ hfree t (ZFSet.mem_union.mpr (.inr ht))⟩
        intro t htx htd y hyd k hk hnr ht
        exact hfree t (ZFSet.mem_union.mpr (.inl htx))
          (ZFSet.mem_sep.mpr ⟨htd, y, hyd, k, hk, hnr, ht⟩))
    obtain ⟨q, hq, hqR, hqX, hvals⟩ := ih (fun v h ↦ hv v (ZFSet.mem_insert_of_mem _ h))
      (union_mem hx hy) (isCountableIn_union hx hy hxc hyc)
    obtain ⟨hsq, hfq⟩ := (mem_finSubsetsIn_iff hd).mp (indices_mem hd (colour_finite hq))
    obtain ⟨p, hp, hav⟩ := he _ hsq hfq
    have hpc := ha (hl hp)
    obtain ⟨hpB, hpx⟩ := ZFSet.mem_sep.mp (hl hp)
    obtain ⟨hmem, hlep, hleq⟩ := union_of_avoids (hc hpc) hq (hfix p hpc) hqR hav
      (fun t ht hit ↦ hqX t (ZFSet.mem_union.mpr
        (.inr (hbound p hp t (ZFSet.mem_sep.mp ht).1 hit))) ht)
    refine ⟨p ∪ q, hmem, ?_, ?_, ?_⟩
    · intro a ha
      obtain ⟨x, hxd, y, hyd, k, hk, he, hmark⟩ := hqR a ha
      exact ⟨x, hxd, y, hyd, k, hk, he, ZFSet.mem_union.mpr (.inr hmark)⟩
    · intro t htx ht
      obtain ⟨htd, y, hyd, k, hk, hnr, hm⟩ := ZFSet.mem_sep.mp ht
      rcases ZFSet.mem_union.mp hm with hp' | hq'
      · exact hpx t htx htd y hyd k hk hnr hp'
      exact hqX t (ZFSet.mem_union.mpr (.inl htx))
        (ZFSet.mem_sep.mpr ⟨htd, y, hyd, k, hk, hnr, hq'⟩)
    · intro v hv
      rcases ZFSet.mem_insert_iff.mp hv with rfl | hv
      · exact ⟨p, hpB, hlep⟩
      obtain ⟨a, ha, hqa⟩ := hvals v hv
      exact ⟨a, ha, (colourOrder hd hH).le_trans hleq hqa⟩

/-- Every filling family is preserved by the finite colouring order on a tight system. -/
theorem colour_fills (hR : Rows V d H) (ht : Tight V d H) (hf : f ∈ V)
    (h : Fills V (aleph1In V) f) :
    FillsRel V (aleph1In V) f (colourOrder hd hH).P (colourOrder hd hH).le := by
  intro W hW _ hu k hk
  obtain ⟨C, hC, hc, hcu, R, hr, hfix, hs⟩ := Frequent.sparse (hd := hd) (hH := hH) hW hu
  obtain ⟨n, hn, hkn, hv⟩ := hcu.values hW hC hf h hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨q, hq, -, -, hm⟩ := combine hW hC hc hcu hr hfix hs hR ht hf (zfNat_mem _) m hv
    (empty_mem V) isCountableIn_empty
  refine ⟨_, hn, hkn, q, hq, fun v hvm ↦ ?_⟩
  obtain ⟨p, hp, hl⟩ := hm v hvm
  obtain ⟨hp, ξ, hξ, hw, hval⟩ := mem_candidates.mp hp
  exact ⟨ξ, hξ, p, hc hp, hw, hval, hl⟩

end TopologyByExample.Forcing.DowCompacta
