/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Poset
public import TopologyByExample.Forcing.HechlerQSet.Poset
import all TopologyByExample.Forcing.HechlerQSet.Separate
import all TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.CanjarIteration.Definable

/-!
# A diagonal argument for Dow's growth forcing

Ground sets of errors indexed by finite sequences can be made negligible along a
generic branch. At every sufficiently late crossing of j, the separator selected
just before the crossing has no error at j.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace Crossing

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P : ForcingPoset N} {G : Set ZFSet.{u}}
  {O B e D : ZFSet.{u}}

private theorem forbid (hD : D ∈ N)
    (hf : ∀ t ∈ natSeqs.{u}, ¬ Often fun j ↦ ZFSet.pair t j ∈ D) :
    ∃ φ ∈ blocks N O B, ∀ t ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u},
      ∀ j ∈ ZFSet.omega.{u}, j ∉ k → ZFSet.pair t j ∈ D → ZFSet.pair t k ∈ φ := by
  let φ := ZFSet.pairSep (fun t k ↦ ∃ j ∈ ZFSet.omega, j ∉ k ∧ ZFSet.pair t j ∈ D)
    natSeqs ZFSet.omega
  have hφ : φ ∈ N := pairSep_mem (((PureDelta0.bex 2
    ((PureDelta0.mem 0 2).not.and (PureDelta0.pair_mem 1 0 4))).toDefinable2
      (M := N) [ZFSet.omega, D] (by simp [omega_mem, hD])).of_iff fun _ _ ↦ Iff.rfl)
        natSeqs_mem omega_mem
  refine ⟨φ, mem_blocks.mpr ⟨hφ, Filling.pairSep_subset, ?_⟩, fun t ht k hk j hj hjk h ↦
    pair_mem_pairSep.mpr ⟨ht, hk, j, hj, hjk, h⟩⟩
  intro t ht i _ ho
  obtain ⟨b, hb, h⟩ := not_often (hf t ht)
  obtain ⟨k, hk, hbk, -, hp⟩ := ho b hb
  obtain ⟨-, -, j, hj, hjk, hd⟩ := pair_mem_pairSep.mp hp
  exact hjk ((isOrdinal_omega.mem hk).isTransitive _ hbk (h j hj hd))

private theorem meet (hG : IsGeneric P G)
    (hc : IsCopy (blocks N O B) P.le P.P e) (he : e ∈ N) (hO : O ∈ N) (hB : B ∈ N)
    {φ : ZFSet.{u}} (hφ : φ ∈ blocks N O B) :
    ∃ p ∈ G, ∃ t ∈ natSeqs.{u}, ∃ ψ ∈ blocks N O B, ZFSet.pair p (ZFSet.pair t ψ) ∈ e ∧ φ ⊆ ψ := by
  let D := ZFSet.sep (fun p ↦ ∃ t ∈ natSeqs.{u}, ∃ ψ ∈ blocks N O B,
    ZFSet.pair p (ZFSet.pair t ψ) ∈ e ∧ φ ⊆ ψ) P.P
  have hm : D ∈ N := by
    have hF := natSeqs_mem (V := N)
    have hb := blocks_mem hO hB
    have hφN := (mem_blocks.mp hφ).1
    refine CanjarIteration.sep_mem' P.P_mem ?_
    zfdef
  obtain ⟨p, hp, hd⟩ := hG.meets_dense D hm fun q hq ↦ by
    obtain ⟨s, hs, ψ, hψ, hcq⟩ := hc.total q hq
    have hu := union_blocks hψ hφ
    obtain ⟨r, hr, hcr⟩ := hc.surj _ hs _ hu
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, _, hs, _, hu, hcr, fun _ h ↦
      ZFSet.mem_union.mpr (.inr h)⟩, (hc.le_iff _ hr _ hq _ hs _ hs _ hu _ hψ hcr hcq).mpr
        (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))⟩
  exact ⟨p, hp, (ZFSet.mem_sep.mp hd).2⟩

/-- Some generic condition avoids all later errors and extends a prescribed condition. -/
theorem avoid (hG : IsGeneric P G) (hc : IsCopy (blocks N O B) P.le P.P e)
    (he : e ∈ N) (hO : O ∈ N) (hB : B ∈ N) (hD : D ∈ N)
    (hf : ∀ t ∈ natSeqs.{u}, ¬ Often fun j ↦ ZFSet.pair t j ∈ D)
    {p : ZFSet.{u}} (hp : p ∈ G) :
    ∃ q ∈ G, P.Le q p ∧ ∃ s ∈ natSeqs.{u}, ∃ ψ ∈ blocks N O B,
      ZFSet.pair q (ZFSet.pair s ψ) ∈ e ∧ ∀ t ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u},
        ∀ j ∈ ZFSet.omega.{u}, j ∉ k → ZFSet.pair t j ∈ D → ZFSet.pair t k ∈ ψ := by
  obtain ⟨φ, hφ, ha⟩ := forbid (O := O) (B := B) hD hf
  obtain ⟨r, hr, t, ht, χ, hχ, her, hsub⟩ := meet hG hc he hO hB hφ
  obtain ⟨q, hq, hl, hl'⟩ := hG.directed hp hr
  obtain ⟨s, hs, ψ, hψ, heq⟩ := hc.total q (hG.subset hq)
  have h := (hc.le_iff _ (hG.subset hq) _ (hG.subset hr) _ hs _ ht _ hψ _ hχ heq her).mp hl'
  exact ⟨q, hq, hl, s, hs, ψ, hψ, heq, fun u hu k hk j hj hkj hd ↦
    h.2.1 (hsub (ha u hu k hk j hj hkj hd))⟩

/-- The step immediately before a jump across j. -/
@[expose] def At (u j t : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega.{u}, ∃ l ∈ ZFSet.omega.{u}, j ∉ k ∧ j ∈ l ∧ snoc (snoc t k) l ⊆ u

private theorem cross {u j : ZFSet.{u}} (hu : u ∈ natSeqs.{u})
    (hh : ∃ l ∈ ran u, j ∈ l) :
    (∃ t ∈ natSeqs.{u}, At u j t) ∨ ∃ l ∈ ZFSet.omega.{u}, j ∈ l ∧ snoc ∅ l ⊆ u := by
  suffices ∀ u ∈ natSeqs.{u}, (∃ l ∈ ran u, j ∈ l) →
      (∃ t ∈ natSeqs.{u}, At u j t) ∨ ∃ l ∈ ZFSet.omega.{u}, j ∈ l ∧ snoc ∅ l ⊆ u from
    this u hu hh
  intro v hv
  induction hv using finSeqs_induction with
  | h0 =>
    rintro ⟨l, h, -⟩
    obtain ⟨_, ha⟩ := mem_ran.mp h
    exact (ZFSet.notMem_empty _ ha).elim
  | hs v hv l hl ih =>
    intro h
    by_cases he : ∃ m ∈ ran v, j ∈ m
    · rcases ih he with ⟨t, ht, k, hk, n, hn, h1, h2, ha⟩ | ⟨n, hn, h1, ha⟩
      · exact .inl ⟨t, ht, k, hk, n, hn, h1, h2, ha.trans (subset_snoc _ _)⟩
      · exact .inr ⟨n, hn, h1, ha.trans (subset_snoc _ _)⟩
    obtain ⟨m, hm, hj⟩ := h
    obtain ⟨i, hi⟩ := mem_ran.mp hm
    have hjl : j ∈ l := by
      rcases mem_snoc.mp hi with h | h
      · exact (ZFSet.pair_inj.mp h).2 ▸ hj
      exact (he ⟨m, mem_ran.mpr ⟨i, h⟩, hj⟩).elim
    rcases eq_empty_or_snoc hv with rfl | ⟨t, ht, k, hk, rfl⟩
    · exact .inr ⟨l, hl, hjl, fun _ h ↦ h⟩
    exact .inl ⟨t, ht, k, hk, l, hl, fun h ↦
      he ⟨k, mem_ran.mpr ⟨_, mem_snoc.mpr (.inl rfl)⟩, h⟩, hjl, fun _ h ↦ h⟩

/-- A prefix chosen from a generic stem. -/
@[expose] def Along (F e : ZFSet.{u}) (G : Set ZFSet.{u}) (j t : ZFSet.{u}) : Prop :=
  ∃ p ∈ G, ∃ u ∈ natSeqs.{u}, ∃ ψ ∈ F, ZFSet.pair p (ZFSet.pair u ψ) ∈ e ∧ At u j t

/-- The generic branch takes arbitrarily large values. -/
@[expose] def Wide (F e : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega.{u}, ∃ p ∈ G, ∃ u ∈ natSeqs.{u}, ∃ ψ ∈ F,
    ZFSet.pair p (ZFSet.pair u ψ) ∈ e ∧ ∃ l ∈ ran u, j ∈ l

variable {F : ZFSet.{u}}

private theorem common (hG : IsGeneric P G) (hc : IsCopy F P.le P.P e)
    {p q s t φ ψ : ZFSet.{u}} (hp : p ∈ G) (hs : s ∈ natSeqs.{u}) (hφ : φ ∈ F)
    (he : ZFSet.pair p (ZFSet.pair s φ) ∈ e) (hq : q ∈ G) (ht : t ∈ natSeqs.{u}) (hψ : ψ ∈ F)
    (he' : ZFSet.pair q (ZFSet.pair t ψ) ∈ e) :
    ∃ u ∈ natSeqs.{u}, ∃ χ ∈ F, ALe u χ s φ ∧ ALe u χ t ψ := by
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  obtain ⟨u, hu, χ, hχ, ha⟩ := hc.total r (hG.subset hr)
  exact ⟨u, hu, χ, hχ,
    (hc.le_iff _ (hG.subset hr) _ (hG.subset hp) _ hu _ hs _ hχ _ hφ ha he).mp hrp,
    (hc.le_iff _ (hG.subset hr) _ (hG.subset hq) _ hu _ ht _ hχ _ hψ ha he').mp hrq⟩

private theorem inside {v t l j b : ZFSet.{u}} (hb : b ∈ ZFSet.omega.{u}) (hj : b ∈ j) (hjl : j ∈ l)
    (hh : ∀ k ∈ ran v, k ∈ b) (hi : snoc t l ⊆ v) : False := by
  have hlb := hh l (mem_ran.mpr ⟨_, hi (mem_snoc.mpr (.inl rfl))⟩)
  exact ZFSet.mem_asymm hj ((isOrdinal_omega.mem hb).isTransitive _ hlb hjl)

/-- Every sufficiently large label is crossed along the branch. -/
theorem eventual (hG : IsGeneric P G) (hc : IsCopy F P.le P.P e) (hw : Wide F e G) :
    ∃ b ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, b ∈ j → ∃ t ∈ natSeqs.{u}, Along F e G j t := by
  obtain ⟨p, hp, v, hv, φ, hφ, he, k, hk, -⟩ := hw _ ZFSet.omega_zero
  obtain ⟨b, hb, hh⟩ := exists_bound_ran hv
  refine ⟨b, hb, fun j hj hbj ↦ ?_⟩
  obtain ⟨q, hq, u, hu, ψ, hψ, he', l, hls, hjl⟩ := hw _ hj
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  obtain ⟨w, hw, χ, hχ, ha⟩ := hc.total r (hG.subset hr)
  have h1 := ((hc.le_iff _ (hG.subset hr) _ (hG.subset hp) _ hw _ hv _ hχ _ hφ ha he).mp hrp).1
  have h2 := ((hc.le_iff _ (hG.subset hr) _ (hG.subset hq) _ hw _ hu _ hχ _ hψ ha he').mp hrq).1
  obtain ⟨i, hi⟩ := mem_ran.mp hls
  rcases cross (j := j) hw
      ⟨l, mem_ran.mpr ⟨i, h2 hi⟩, hjl⟩ with ⟨t, ht, h⟩ | ⟨m, hm, h, ha⟩
  · exact ⟨t, ht, r, hr, w, hw, χ, hχ, ha, h⟩
  rcases finSeqs_prefix_linear hv (snoc_mem_finSeqs empty_mem_finSeqs_omega hm) hw h1 ha with h'|h'
  · rcases (subset_snoc_iff hv empty_mem_finSeqs_omega hm).mp h' with rfl | he
    · exact (inside hb hbj h hh fun _ h ↦ h).elim
    obtain ⟨_, hi⟩ := mem_ran.mp hk
    exact (ZFSet.notMem_empty _ (he hi)).elim
  exact (inside hb hbj h hh h').elim


/-- At all late crossings the stem supports a condition extending any given member
of the filter, and the chosen label avoids a prescribed row-finite set. -/
theorem late (hG : IsGeneric P G) (hc : IsCopy (blocks N O B) P.le P.P e)
    (he : e ∈ N) (hO : O ∈ N) (hB : B ∈ N) (hD : D ∈ N)
    (hf : ∀ t ∈ natSeqs.{u}, ¬ Often fun j ↦ ZFSet.pair t j ∈ D)
    (hw : Wide (blocks N O B) e G) {p : ZFSet.{u}} (hp : p ∈ G) :
    ∃ b ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, b ∈ j →
      ∀ t ∈ natSeqs.{u}, Along (blocks N O B) e G j t →
      ZFSet.pair t j ∉ D ∧ ∃ r ∈ P.P, P.Le r p ∧
        ∃ φ ∈ blocks N O B, ZFSet.pair r (ZFSet.pair t φ) ∈ e := by
  obtain ⟨q, hq, hqp, s, hs, ψ, hψ, heq, hbad⟩ := avoid hG hc he hO hB hD hf hp
  obtain ⟨a, ha, hsa⟩ := exists_bound_ran hs
  obtain ⟨y, hy, v, hv, θ, hθ, hey, m, hm, ham⟩ := hw _ ha
  obtain ⟨b, hb, hvb⟩ := exists_bound_ran hv
  refine ⟨b, hb, ?_⟩
  rintro j hj hbj t ht ⟨x, hx, u, hu, χ, hχ, hex, k, hk, l, hl, hjk, hjl, hsn⟩
  have htk := snoc_mem_finSeqs ht hk
  have htl := snoc_mem_finSeqs htk hl
  have hn : ¬ snoc t k ⊆ s := by
    intro hts
    obtain ⟨w, hw, _, _, h1, h2⟩ := common hG hc hx hu hχ hex hy hv hθ hey
    rcases finSeqs_prefix_linear htl hv hw (hsn.trans h1.1) h2.1 with h | h
    · exact inside hb hbj hjl hvb h
    rcases (subset_snoc_iff hv htk hl).mp h with rfl | h
    · exact inside hb hbj hjl hvb (fun _ h ↦ h)
    obtain ⟨i, hi⟩ := mem_ran.mp hm
    exact ZFSet.mem_asymm ham (hsa m (mem_ran.mpr ⟨i, hts (h hi)⟩))
  obtain ⟨w, hw, _, _, h1, h2⟩ := common hG hc hx hu hχ hex hq hs hψ heq
  have htw := ((subset_snoc _ l).trans hsn).trans h1.1
  have hst : s ⊆ t := by
    have h := (finSeqs_prefix_linear htk hs hw htw h2.1).resolve_left hn
    exact ((subset_snoc_iff hs ht hk).mp h).resolve_left fun he ↦ hn (he ▸ fun _ h ↦ h)
  refine ⟨fun h ↦ h2.2.2 t ht k hk hst htw (hbad t ht k hk j hj hjk h), ?_⟩
  obtain ⟨r, hr, her⟩ := hc.surj t ht ψ hψ
  refine ⟨r, hr, P.le_trans ?_ hqp, ψ, hψ, her⟩
  exact (hc.le_iff _ hr _ (hG.subset hq) _ ht _ hs _ hψ _ hψ her heq).mpr
    ⟨hst, fun _ h ↦ h, fun z hz n hn hsz hzt ↦
      h2.2.2 z hz n hn hsz ((hzt.trans (subset_snoc t k)).trans htw)⟩

end Crossing

end TopologyByExample.Forcing.Dow
