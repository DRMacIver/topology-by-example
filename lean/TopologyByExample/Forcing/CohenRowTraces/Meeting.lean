/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Independent
import TopologyByExample.Forcing.Cardinals.CountableCovers

/-!
# Meeting every test on a single fresh row

Choose a row whose private coordinates miss the support of the tests.
Whenever a generic condition admits a possible witness on this row, it
can be combined with a condition from the generic filter witnessing the
corresponding test. The two witnesses can intersect only on the root,
where they agree by construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CohenSymmetry.Twins

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {C F J R S i j p q c : ZFSet.{u}} {G : Set ZFSet.{u}}
  (h : Twins M (ZFSet.prod C ZFSet.omega) F J R S)

include h

private theorem fresh_countable {U : ZFSet.{u}} (hu : U ∈ M) (huc : IsCountableIn M U) :
    ∃ i ∈ J, ∀ x ∈ U, x ∈ support (row F (ZFSet.prod C ZFSet.omega) i) → x ∈ R := by
  by_contra! hb
  have hs := internal_support h.ground h.columns
  have hr := h.root
  let T (x i : ZFSet.{u}) := x ∉ R ∧ ∃ A ∈ M,
    A = support (row F (ZFSet.prod C ZFSet.omega) i) ∧ x ∈ A
  have ht : Definable2 M T := by unfold T; zfdef [hs.definable]
  refine h.large.big (smallIn_of_isCountableIn h.large.mem
    (isCountableIn_of_injective h.large.mem hu huc ht ?_ ?_))
  · intro i hi
    obtain ⟨x, hx, hxi, hxr⟩ := hb _ hi
    exact ⟨x, hx, hxr, _, hs.mem _ (trans h.large.mem hi), rfl, hxi⟩
  rintro x _ i hi j hj ⟨hn, _, _, rfl, hxi⟩ ⟨_, _, _, rfl, hxj⟩
  by_contra hne
  exact hn (h.delta _ hi _ hj hne ▸ ZFSet.mem_inter.mpr ⟨hxi, hxj⟩)

/-- Every sequence of tests which meets every generic trace meets a single row.
The tests are read by a countable family of antichains. -/
theorem meet_tests {Y : ZFSet.{u}} (hG : IsGeneric (Add M) G) (hcm : c ∈ M)
    (hy : Y ∈ funsIn M (ZFSet.prod ZFSet.omega ZFSet.omega) (antichainsIn M (Add M)))
    (ht : ∀ i ∈ J, ∀ p ∈ G, ∀ k ∈ ZFSet.omega,
      ∃ n ∈ ZFSet.omega, n ∈ traceSet (Add M).P (ZFSet.prod C ZFSet.omega)
        F R (genericSet (Add M) G) i c p ∧ ∃ b ∈ apply Y (ZFSet.pair k n), b ∈ G) :
    ∃ i ∈ J, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, Entry F G i c n ∧
      ∃ b ∈ apply Y (ZFSet.pair k n), b ∈ G := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hw' := prod_mem hw hw
  have hsupport := (nice_support hk hw'
    (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega) hy).2
  obtain ⟨hyM, hyf⟩ := (mem_funsIn hw' (antichainsIn_mem (Add M))).mp hy
  obtain ⟨hs, -, hsc⟩ := (mem_cntSubsetsIn hk).mp hsupport
  obtain ⟨i, hi, havoid⟩ := h.fresh_countable hs hsc
  have hiM := trans h.large.mem hi
  have hpM := (Add M).P_mem
  have hf := h.ground
  refine ⟨i, hi, fun k hk' ↦ ?_⟩
  have hkm := trans hw hk'
  let Q (r : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ a ∈ (Add M).P, ∃ b ∈ (Add M).P,
    Hit F i (ZFSet.pair c n) a ∧ b ∈ apply Y (ZFSet.pair k n) ∧ a ⊆ r ∧ b ⊆ r
  have hdef : Definable1 M Q := by unfold Q; zfdef [hit_def hf]
  have dense (p) (hp : p ∈ G) : ∃ r ∈ (Add M).P, (Add M).Le r p ∧ Q r := by
    obtain ⟨n, hn, htrace, b, hb, hbg⟩ := ht _ hi _ hp _ hk'
    obtain ⟨-, _, hd, rfl, a, ha, hhit, ⟨s, hs, hps, has⟩, hcorr⟩ := ZFSet.mem_sep.mp htrace
    have hpp := hG.subset hp
    have hbp := hG.subset hbg
    have hpa : (Add M).Compat p a :=
      ⟨s, hs, (cohenPoset_le_iff hk).mpr ⟨hs, hpp, hps⟩,
        (cohenPoset_le_iff hk).mpr ⟨hs, ha, has⟩⟩
    have hbw : b ∈ witnesses Y :=
      (mem_witnesses hyf).mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hk', hn⟩, hb⟩
    have hpb := compatible_union hk (hG.toIsFilter.compat hp hbg)
    have hc' : (Add M).Compat (p ∪ b) a := by
      apply compatible_of_bits hk hpb ha
      intro x m u v hu hv
      rcases ZFSet.mem_union.mp hu with hpu | hbu
      · exact compatible_bits hk hpa hpu hv
      have hx := havoid x (mem_coordinates.mpr ⟨b, hbw, m, u, hbu⟩) (hhit.on_support hd hv)
      obtain ⟨⟨-, hm⟩, hvc⟩ := bit_bounds hk ha hv
      obtain ⟨t, ht, hbit⟩ := hcorr _ hx _ hm _ hvc hv
      exact compatible_bits hk
        (hG.toIsFilter.compat hbg ((mem_genericSet hG.subset).mp ht)) hbu hbit
    obtain ⟨r, hr, hrpb, hra⟩ := hc'
    have hsub := ((cohenPoset_le_iff hk).mp hrpb).2.2
    exact ⟨r, hr, (cohenPoset_le_iff hk).mpr
      ⟨hr, hpp, fun _ hx ↦ hsub (ZFSet.mem_union.mpr (.inl hx))⟩,
      n, hn, a, ha, b, hbp, hhit, hb, ((cohenPoset_le_iff hk).mp hra).2.2,
      fun _ hx ↦ hsub (ZFSet.mem_union.mpr (.inr hx))⟩
  obtain ⟨r, hr, n, hn, a, ha, b, hb, hhit, hb', har, hbr⟩ := hG.meets_of_refinements hdef dense
  exact ⟨n, hn,
    ⟨a, hG.upward hr ha ((cohenPoset_le_iff hk).mpr ⟨hG.subset hr, ha, har⟩), hhit⟩,
    b, hb', hG.upward hr hb ((cohenPoset_le_iff hk).mpr ⟨hG.subset hr, hb, hbr⟩)⟩

end CohenSymmetry.Twins
end TopologyByExample.Forcing
