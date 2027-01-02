/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Finite
public import TopologyByExample.Forcing.Names.CheckInjective

/-!
# Reading the action on conditions from the action on rows

Automorphisms preserving the family of canonical names need not be
presented as row permutations. The entries of the names already determine
what they do to every assigned bit, including a negative answer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric.RowForcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {D f B : ZFSet.{u}} {R : RowForcing M}

variable (R : RowForcing M) {i j n b p x : ZFSet.{u}}

theorem map_bit {π : PosetAutomorphism R.poset} (hi : i ∈ R.I) (hn : n ∈ R.J)
    (he : π.autName (R.row i) = R.row j) :
    apply π.fn (bit i n) = bit j n := by
  have h := π.entry_autName (R.mem_row.mpr ⟨n, hn, rfl⟩) (R.bit_mem hi hn)
  rw [π.autName_check, he] at h
  obtain ⟨m, _, h'⟩ := R.mem_row.mp h
  obtain ⟨eq, k⟩ := ZFSet.pair_inj.mp h'
  rwa [← check_injective eq] at k

theorem map_entry {π : PosetAutomorphism R.poset} (hp : p ∈ R.poset.P)
    (hi : i ∈ R.I) (hj : j ∈ R.I) (he : π.autName (R.row i) = R.row j)
    (h : ZFSet.pair (ZFSet.pair i n) b ∈ p) :
    ZFSet.pair (ZFSet.pair j n) b ∈ apply π.fn p := by
  obtain ⟨hij, hb⟩ := ZFSet.pair_mem_prod.mp ((R.mem_iff.mp hp).2.1 h)
  have hn := (ZFSet.pair_mem_prod.mp hij).2
  have hbit := R.map_bit hi hn he
  have h1 := R.bit_mem hi hn
  have h2 := R.bit_mem hj hn
  by_cases e : b = zfNat 1
  · subst b
    have hl := (π.le_iff _ hp _ h1).mp (R.le_iff.mpr
      ⟨hp, h1, fun _ hz ↦ (ZFSet.mem_singleton.mp hz).symm ▸ h⟩)
    rw [hbit] at hl
    exact (R.le_iff.mp hl).2.2 (ZFSet.mem_singleton.mpr rfl)
  by_contra hne
  have hc : R.poset.Compat (apply π.fn p) (bit j n) := by
    refine R.compat (π.apply_mem_P hp) h2 ?_
    intro y c d h' hd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hd)
    have hc := (ZFSet.pair_mem_prod.mp ((R.mem_iff.mp (π.apply_mem_P hp)).2.1 h')).2
    apply (mem_zfNat_two_iff.mp hc).resolve_left
    intro h0
    exact hne ((h0.trans ((mem_zfNat_two_iff.mp hb).resolve_right e).symm) ▸ h')
  rw [← hbit] at hc
  obtain ⟨r, hr, hq, hk⟩ := hc
  have hl (t : ZFSet.{u}) (ht : t ∈ R.poset.P) (h : R.poset.Le r (apply π.fn t)) :
      t ⊆ apply π.symm.fn r := by
    refine (R.le_iff.mp ((π.le_iff _ (π.symm.apply_mem_P hr) _ ht).mpr ?_)).2.2
    rwa [π.apply_apply_symm hr]
  exact e ((R.mem_iff.mp (π.symm.apply_mem_P hr)).2.2.1.2 _ _ _ (hl _ hp hq h)
    (hl _ h1 hk (ZFSet.mem_singleton.mpr rfl)))

/-- Two images of the same condition agree where the same row went. -/
theorem transport {μ ν : PosetAutomorphism R.poset} (hp : p ∈ R.poset.P)
    (hx : x ∈ R.names) (hi : i ∈ R.I) (hj : j ∈ R.I)
    (hμ : μ.autName x = R.row i) (hν : ν.autName x = R.row j)
    (h : ZFSet.pair (ZFSet.pair i n) b ∈ apply μ.fn p) :
    ZFSet.pair (ZFSet.pair j n) b ∈ apply ν.fn p := by
  have he : (ν.comp μ.symm).autName (R.row i) = R.row j := by
    rw [PosetAutomorphism.comp_autName, ← hμ, μ.autName_symm_autName (R.system.name hx), hν]
  have k := R.map_entry (μ.apply_mem_P hp) hi hj he h
  rwa [PosetAutomorphism.apply_comp _ _ (μ.apply_mem_P hp), μ.apply_symm_apply hp] at k


end TopologyByExample.Forcing.Symmetric.RowForcing
