/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Universe.QSet

/-!
# Filter-Laver forcing fills its family

The values of a generic function for the filter-Laver forcing of a sequential family form an
infinite set which is almost contained in each member of the family. Hence the family has an
infinite pseudo-intersection in each model which contains the generic filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Filling Avoid

namespace FilterLaver

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O o v e : ZFSet.{u}}

omit [TransitiveModel N] in
/-- Every set of natural numbers which is not positive misses arbitrarily large numbers. -/
private theorem often_not (hs : IsSequentialIn N o v) {P : ZFSet.{u} → Prop}
    (hP : ¬ PositiveOn o v P) : Often fun k ↦ ¬ P k := by
  by_contra hno
  obtain ⟨c, hc, h⟩ := not_often hno
  refine hP fun a ha m hm ↦ ?_
  obtain ⟨n, hn, hmn, -, hv⟩ := hs.univ a ha _ (omega_union hm hc)
  refine ⟨n, hn, mem_of_subset_of_mem hm hn (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmn, ?_, hv⟩
  by_contra hPn
  exact ZFSet.mem_asymm (h n hn hPn)
    (mem_of_subset_of_mem hc hn (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmn)

private theorem often_values (h : IsCopy (null N o v) R O e) (hs : IsSequentialIn N o v)
    (hoN : o ∈ N) (hv : v ∈ N) (hO : O ∈ N) (he : e ∈ N) {H : ZFSet.{u}}
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D) :
    Often (· ∈ values (null N o v) e H) := by
  have hF := null_mem (N := N) hoN hv
  have hFS : FS.{u} ∈ N := FS_mem
  intro m hm
  have hmN : m ∈ N := trans omega_mem hm
  let D := ZFSet.sep (fun ζ ↦ ∃ s ∈ FS.{u}, ∃ φ ∈ null N o v,
    ZFSet.pair ζ (ZFSet.pair s φ) ∈ e ∧ ∃ k ∈ ZFSet.omega.{u}, m ∈ k ∧
      ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ s) O
  have hD : D ∈ N := sep_mem_of_definable (by zfdef) hO
  obtain ⟨ζ, hζ, hζD⟩ := hgen D hD fun η hη ↦ by
    obtain ⟨s, hsF, φ, hφ, hc⟩ := h.total η hη
    obtain ⟨k, hk, hmk, hkφ⟩ := often_not hs ((mem_null.mp hφ).2.2 s hsF) m hm
    have hsk := snoc_mem_finSeqs hsF hk
    obtain ⟨ζ, hζ, hc'⟩ := h.surj _ hsk φ hφ
    exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, _, hsk, φ, hφ, hc', k, hk, hmk, dom s,
      (let ⟨n, hn, hf⟩ := mem_finSeqs.mp hsF; (dom_eq_of_isFunc hf).symm ▸ hn),
        mem_snoc.mpr (.inl rfl)⟩, hζ,
        (h.le_iff ζ hζ η hη _ hsk s hsF φ hφ φ hφ hc' hc).mpr (.step hsF hk hkφ)⟩
  obtain ⟨-, s, hsF, φ, hφ, hc, k, hk, hmk, i, -, hik⟩ := ZFSet.mem_sep.mp hζD
  exact ⟨k, hk, hmk, ZFSet.mem_sep.mpr ⟨hk, ζ, hζ, s, hsF, φ, hφ, hc, mem_ran.mpr ⟨i, hik⟩⟩⟩

private theorem values_almost (h : IsCopy (null N o v) R O e) (hs : IsSequentialIn N o v)
    (hoN : o ∈ N) (hv : v ∈ N) (hO : O ∈ N) (he : e ∈ N) {H a : ZFSet.{u}} (hHO : H ⊆ O)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D)
    (ha : a ∈ o) : ∃ c ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, c ∈ k →
      k ∈ values (null N o v) e H → ZFSet.pair a k ∈ v := by
  have hF := null_mem (N := N) hoN hv
  have hFS : FS.{u} ∈ N := FS_mem
  have haN : a ∈ N := trans hoN ha
  let ψ := ZFSet.pairSep (fun _ k ↦ ZFSet.pair a k ∉ v) FS.{u} ZFSet.omega
  have hψN : ψ ∈ N := pairSep_mem (by zfdef) hFS omega_mem
  have hψ : ψ ∈ null N o v := mem_null.mpr ⟨hψN, pairSep_subset, fun u _ hp ↦
    let ⟨_, _, _, hk, hkv⟩ := hp a ha ∅ ZFSet.omega_zero; (pair_mem_pairSep.mp hk).2.2 hkv⟩
  let D := ZFSet.sep (fun ζ ↦ ∃ s ∈ FS.{u}, ∃ φ ∈ null N o v,
    ZFSet.pair ζ (ZFSet.pair s φ) ∈ e ∧ ψ ⊆ φ) O
  have hD : D ∈ N := sep_mem_of_definable (by zfdef) hO
  obtain ⟨ζ, hζ, hζD⟩ := hgen D hD fun η hη ↦ by
    obtain ⟨s, hsF, φ, hφ, hc⟩ := h.total η hη
    have hu := union_null hs hφ hψ
    obtain ⟨ζ, hζ, hc'⟩ := h.surj s hsF _ hu
    exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, s, hsF, _, hu, hc', fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩,
      hζ, (h.le_iff ζ hζ η hη s hsF s hsF _ hu φ hφ hc' hc).mpr
        (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))⟩
  obtain ⟨hζO, s, hsF, φ, hφ, hc, hψφ⟩ := ZFSet.mem_sep.mp hζD
  obtain ⟨c, hcw, hb⟩ := exists_bound_ran hsF
  refine ⟨c, hcw, fun k hk hck hkL ↦ ?_⟩
  obtain ⟨-, η, hη, t, ht, χ, hχ, hc', hkt⟩ := ZFSet.mem_sep.mp hkL
  obtain ⟨θ, hθ, h1, h2⟩ := hdir ζ hζ η hη
  obtain ⟨r, hr, ρ, hρ, hc''⟩ := h.total θ (hHO hθ)
  have h1 := (h.le_iff θ (hHO hθ) ζ hζO r hr s hsF ρ hρ φ hφ hc'' hc).mp h1
  have h2 := (h.le_iff θ (hHO hθ) η (hHO hη) r hr t ht ρ hρ χ hχ hc'' hc').mp h2
  have hkr : k ∈ ran r := let ⟨i, hi⟩ := mem_ran.mp hkt; mem_ran.mpr ⟨i, h2.1 hi⟩
  rcases value_cases hsF hr h1.1 hkr with hks | ⟨w, hw, hsw, hwr⟩
  · exact (ZFSet.mem_asymm hck (hb k hks)).elim
  · by_contra hkv
    exact h1.2.2 w hw k hk hsw hwr (hψφ (pair_mem_pairSep.mpr ⟨hw, hk, hkv⟩))

/-- In a model which contains a generic filter for the filter-Laver forcing of a sequential family,
the family has an infinite pseudo-intersection. -/
theorem isFilledIn_of_generic (h : IsCopy (null N o v) R O e) (hs : IsSequentialIn N o v)
    (hoN : o ∈ N) (hv : v ∈ N) (hO : O ∈ N) (he : e ∈ N) {H : ZFSet.{u}} (hHO : H ⊆ O)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D)
    {K : Set ZFSet.{u}} [TransitiveModel K] (hNK : N ⊆ K) (hH : H ∈ K) : IsFilledIn K o v :=
  ⟨_, values_mem (hNK (null_mem hoN hv)) (hNK he) hH, often_values h hs hoN hv hO he hgen,
    fun _ ha ↦ values_almost h hs hoN hv hO he hHO hdir hgen ha⟩

end FilterLaver

end TopologyByExample.Forcing
