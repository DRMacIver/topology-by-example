/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.GroupingIterands
public import TopologyByExample.Forcing.FilterMiller.Real
import TopologyByExample.Forcing.FilterMiller.Windows

/-!
# The poset of big families is grouping

A condition of the forcing with big families consists of a big family `Z` of finite sets and a set
of nodes. Since `Z` is big, there is a function `f` such that each interval `[n, f n)` contains
members of `Z` which handle all colourings given by `n` sets. If a set `a` contains infinitely many
of these intervals, then the members of `Z` inside `a` form a big family, and together with the
nodes whose new elements belong to `a` they form a condition. It forces that the generic set is
almost contained in `a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MillerGrouping

namespace FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p : Pre} {o : Finset ℕ}

/-- Some member of a family with late intervals contains the members of a big family in infinitely
many windows, so its part of the big family is big. -/
private theorem exists_big_inside (hp : RealP V p) (hZ : Big p.Z) {E : ZFSet.{u}}
    (h : ∀ f ∈ omegaFunsIn V, ∃ a ∈ E, Intervals f a) : ∃ a ∈ E, Big (inside p.Z (rd ℕ a)) := by
  have := hp.Z
  have hd : Definable2 V (fun x y ↦ Window p.Z (de ℕ x) (de ℕ x) (de ℕ y)) := by
    have h : DefinablePred V
        (fun ρ ↦ Window p.Z (de ℕ (ρ 0)) (de ℕ (ρ 0)) (de ℕ (ρ 1))) := by
      pdef [STerm.window]
    exact h
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable omega_mem omega_mem hd fun n _ ↦ by
    obtain ⟨v, hv⟩ := hZ.exists_window (de ℕ n) (de ℕ n)
    exact ⟨en v, en_mem_omega v, by simpa using hv v le_rfl⟩
  obtain ⟨a, ha, hi⟩ := h f (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
  refine ⟨a, ha, big_of_windows fun k m ↦ ?_⟩
  obtain ⟨n, hn, hkn, hint⟩ := hi _ (zfNat_mem_omega (max k m))
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hkn := zfNat_subset_iff.mp hkn
  have hw := hsel _ hn
  obtain ⟨v, hv⟩ := mem_omega_iff.mp (apply_mem_codomain hff hn)
  have hde (n : ℕ) : de ℕ (zfNat.{u} n) = n := de_en (α := ℕ) n
  rw [hv, hde, hde] at hw
  refine ⟨p.Z, n, n, v, by omega, by omega, hw, fun z hz hzn ↦ ⟨hz, fun i hiz ↦ ?_⟩⟩
  obtain ⟨h1, h2⟩ := hzn i hiz
  exact hint _ (zfNat_mem_omega i) (zfNat_subset_iff.mpr h1)
    (hv ▸ zfNat_subset_iff.mpr h2.le)

/-- A condition of the generic filter has its nodes, beyond the stem, inside a member of the
family. -/
private theorem exists_inside_generic {G : Set ZFSet.{u}} (hG : IsGeneric (fmPoset V) G)
    {E : ZFSet.{u}} (hE : E ∈ V)
    (h : ∀ f ∈ omegaFunsIn V, ∃ a ∈ E, Intervals f a) :
    ∃ a ∈ E, ∃ p o, cd p ∈ G ∧ Cond p o ∧ ∀ s ∈ p.S, ∀ i ∈ s, i ∉ o → i ∈ rd ℕ a := by
  let Q (p : Pre) (A : Set ℕ) : Prop := ∃ o, Cond p o ∧ ∀ s ∈ p.S, ∀ i ∈ s, i ∉ o → i ∈ A
  have hQ : DefinablePred V (fun ρ ↦ Q (dp (ρ 1)) (rd ℕ (ρ 0))) := by unfold Q; pdef
  obtain ⟨x, hx, ⟨a, ha, h⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun x ↦ ∃ a ∈ E, Q (dp x) (rd ℕ a)) (DefinablePred.bex_const trans hE hQ)
    fun x hx _ ↦ by
      obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
      obtain ⟨a, ha, hb⟩ := exists_big_inside hp hpo.big h
      have hB : Real V (rd ℕ a) := real_rd (trans hE ha)
      let q : Pre := ⟨inside p.Z (rd ℕ a), {s ∈ p.S | ∀ i ∈ s, i ∉ o → i ∈ rd ℕ a}⟩
      have hq : RealP V q := by
        refine PTerm.real (P := fun _ ↦ q) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
        have := hp.S
        have := hp.Z
        unfold q inside
        pdef
      have hqo : Cond q o := by
        refine ⟨hb, ⟨hpo.stem, fun _ h h' ↦ (h' h).elim⟩, fun s hs ↦ hpo.ext s hs.1,
          fun s hs z hz hsz ↦ ?_⟩
        obtain ⟨x, hx, h0, hS⟩ := hpo.step s hs.1 z hz.1 hsz
        refine ⟨x, hx, h0, hS, fun a ha hao ↦ ?_⟩
        exact (Finset.mem_union.mp ha).elim (hs.2 a · hao) fun h ↦ hz.2 a (hx h)
      exact ⟨_, cd_mem_P hq hqo, cd_le hq hp hqo hpo ⟨.of_subset fun _ h ↦ h.1, fun _ h ↦ h.1⟩,
        a, ha, by rw [dp_cd]; exact ⟨o, hqo, fun s hs ↦ hs.2⟩⟩
  obtain ⟨p, _, _, _, rfl⟩ := mem_P_iff.mp (hG.subset hx)
  rw [dp_cd] at h
  obtain ⟨o, hpo, h⟩ := h
  exact ⟨a, ha, p, o, hx, hpo, h⟩

end FilterMiller

open FilterMiller

/-- The forcing with big families is grouping. -/
theorem addsGrouping_fmPoset (N : CTM.{u}) : AddsGrouping N (fmPoset N.carrier) := by
  intro H hH
  refine ⟨st (realSet H), realSet_mem hH, ⟨st_subset _, fun m hm ↦ ?_⟩, fun E hE _ h ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, ha, hma⟩ := realSet_infinite hH (m + 1)
    exact ⟨zfNat a, mem_st.mpr ⟨a, ha, rfl⟩, zfNat_mem_iff.mpr hma⟩
  · obtain ⟨a, ha, p, o, hp, hpo, hs⟩ := exists_inside_generic hH hE h
    obtain ⟨m, hm⟩ := exists_bound o
    refine ⟨a, ha, _, zfNat_mem_omega m, fun x hx hmx ↦ ?_⟩
    obtain ⟨i, hi, rfl⟩ := mem_st.mp hx
    obtain ⟨s, hsS, his⟩ := realSet_sub hH hp hi
    exact hs s hsS i his fun hio ↦ absurd (hm i hio) (zfNat_mem_iff.mp hmx).le.not_gt

end TopologyByExample.Forcing
