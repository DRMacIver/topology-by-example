/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FilterLaver.Poset
public import TopologyByExample.Forcing.TowerQSet.Narrow
import TopologyByExample.Forcing.HechlerQSet.Step
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Test sets for filter-Laver forcing

Consider a name for an infinite set of natural numbers in the filter-Laver forcing of a sequential
family. For a finite sequence `t`, let `F(t)` be the set of numbers that no condition with first
coordinate `t` can exclude. Let `K(t)` be the set of `k` such that `F(t ⌢ k) \ F(t)` is not empty,
and let `m(t, k)` be the least element of this difference. If `K(t)` is positive then, since the
family is sequential, there are infinite sets `E(t, i) ⊆ K(t)`, for `i < ω`, on which `m(t, ·)` is
finite-to-one, such that each set which is not positive is almost disjoint from some `E(t, i)`. The
sets `F(t)` and `m(t, E(t, i))` belong to the ground model. If a set of natural numbers meets each
infinite set among them in an infinite set, then it meets the named set in an infinite set.

It follows that the forcing keeps every narrow sequence of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Filling Avoid

namespace FilterLaver

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O o v e : ZFSet.{u}}

/-- A positive set of values with new open numbers has suitable infinite subsets. -/
private theorem exists_selects (hs : IsSequentialIn N o v) {K V t : ZFSet.{u}} (hK : K ∈ N)
    (hV : V ∈ N) (ht : t ∈ natSeqs.{u})
    (hgap : ∀ j ∈ ZFSet.omega.{u}, ¬ PositiveOn o v fun k ↦ Gap V t k j)
    (hp : PositiveOn o v fun k ↦ ZFSet.pair t k ∈ K) :
    ∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), Selects (null N o v) K V t E := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have htN : t ∈ N := TransitiveModel.trans natSeqs_mem ht
  -- the values in `K(t)` at which no number below `n` is new
  let A := ZFSet.pairSep (fun n k ↦ ZFSet.pair t k ∈ K ∧ ∀ j ∈ n, ¬ Gap V t k j)
    ZFSet.omega ZFSet.omega
  have hA : A ∈ N := by
    refine pairSep_mem ?_ hw hw
    unfold Avoid.Gap snoc
    zfdef
  have hAm {n k : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
      ZFSet.pair n k ∈ A ↔ ZFSet.pair t k ∈ K ∧ ∀ j ∈ n, ¬ Gap V t k j :=
    pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hn, hk, h⟩⟩
  have hApos (n : ℕ) : PositiveOn o v fun k ↦ ZFSet.pair (zfNat n) k ∈ A := by
    induction n with
    | zero =>
      exact hp.mono fun k hk h ↦ (hAm (zfNat_mem_omega 0) hk).mpr
        ⟨h, fun j hj ↦ (ZFSet.notMem_empty _ hj).elim⟩
    | succ n ih =>
      have hn := zfNat_mem_omega.{u} n
      have hnN : zfNat.{u} n ∈ N := TransitiveModel.trans hw hn
      let Y := ZFSet.sep (fun k ↦ Gap V t k (zfNat n)) ZFSet.omega
      have hY : Y ∈ N := by
        refine sep_mem_of_definable ?_ hw
        unfold Avoid.Gap snoc
        zfdef
      rcases hs.split _ (section_mem hnN hA) Y hY
        (ih.mono fun k hk h ↦ ZFSet.mem_sep.mpr ⟨hk, h⟩) with h | h
      · exact (hgap _ hn (h.mono fun k _ h ↦ (ZFSet.mem_sep.mp h.2).2)).elim
      · refine h.mono fun k hk h ↦ (hAm (zfNat_mem_omega (n + 1)) hk).mpr ?_
        obtain ⟨h1, h2⟩ := (hAm hn hk).mp (ZFSet.mem_sep.mp h.1).2
        refine ⟨h1, fun j hj hg ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
        exacts [h.2 (ZFSet.mem_sep.mpr ⟨hk, hg⟩), h2 j hj hg]
  obtain ⟨B, hB, hBp, hBA⟩ := hs.decreasing A hA (fun i hi j hj k hk h ↦ by
      obtain ⟨h1, h2⟩ := (hAm hi hk).mp h
      exact (hAm (isOrdinal_omega.isTransitive _ hi hj) hk).mpr
        ⟨h1, fun l hl ↦ h2 l ((isOrdinal_omega.mem hi).isTransitive _ hj hl)⟩)
    fun i hi ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
      exact hApos n
  obtain ⟨E, hE, hEB, hEp⟩ := hs.sequences B hB hBp
  let E' := ZFSet.pairSep (fun i k ↦ ZFSet.pair i k ∈ E ∧ ZFSet.pair t k ∈ K)
    ZFSet.omega ZFSet.omega
  have hE'm {i k : ZFSet.{u}} (hi : i ∈ ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
      ZFSet.pair i k ∈ E' ↔ ZFSet.pair i k ∈ E ∧ ZFSet.pair t k ∈ K :=
    pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hi, hk, h⟩⟩
  refine ⟨E', (mem_powersetIn (prod_mem hw hw)).mpr
    ⟨pairSep_mem (by zfdef) hw hw, pairSep_subset⟩, fun i hi m hm ↦ ?_,
      fun i hi k hk h ↦ ((hE'm hi hk).mp h).2, fun i hi j hj ho ↦ ?_, fun φ hφ ↦ ?_⟩
  · obtain ⟨b, hb, h⟩ := hBA ∅ ZFSet.omega_zero
    obtain ⟨k, hk, hmk, hkE⟩ := (hEB i hi).2 _ (union_mem_omega hm hb)
    refine ⟨k, hk, mem_of_subset_of_mem hm hk (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmk,
      (hE'm hi hk).mpr ⟨hkE, ((hAm ZFSet.omega_zero hk).mp (h k hk ?_
        ((hEB i hi).1 k hk hkE))).1⟩⟩
    exact mem_of_subset_of_mem hb hk (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmk
  · obtain ⟨b, hb, h⟩ := hBA _ (ZFSet.omega_succ hj)
    obtain ⟨k, hk, hbk, hkE, hg⟩ := ho b hb
    exact ((hAm (ZFSet.omega_succ hj) hk).mp (h k hk hbk ((hEB i hi).1 k hk
      ((hE'm hi hk).mp hkE).1))).2 j (ZFSet.mem_insert _ _) hg
  · obtain ⟨hφN, -, hφp⟩ := mem_null.mp hφ
    by_contra! hall
    refine hφp t ht ((hEp (ZFSet.sep (fun k ↦ ZFSet.pair t k ∈ φ ∧ k ∈ B) ZFSet.omega)
      (sep_mem_of_definable (by zfdef) hw) (fun k _ h ↦ (ZFSet.mem_sep.mp h).2.2)
        fun i hi m hm ↦ ?_).mono fun k _ h ↦ (ZFSet.mem_sep.mp h).2.1)
    obtain ⟨k, hk, hmk, hkE, hkφ⟩ := hall i hi m hm
    have hkE := ((hE'm hi hk).mp hkE).1
    exact ⟨k, hk, hmk, ZFSet.mem_sep.mpr ⟨hk, hkφ, (hEB i hi).1 k hk hkE⟩, hkE⟩

/-- For a name of an infinite set there are countably many ground model sets such that any set
that meets the infinite ones in infinite sets also meets the named set in an infinite set. Here
`Neg` and `Pos` relate a number to the conditions that exclude it and that include it. -/
theorem exists_test_sets (h : IsCopy (null N o v) R O e) (hs : IsSequentialIn N o v) (hoN : o ∈ N)
    (hv : v ∈ N) (hO : O ∈ N) (he : e ∈ N) {Neg Pos : ZFSet.{u}} (hn : Neg ∈ N)
    (hnm : ∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg)
    (hpm : ∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos)
    (hnp : ∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) (hRO : R ⊆ ZFSet.prod O O)
    {ξ₀ : ZFSet.{u}} (hex : ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) :
    ∃ V ∈ N, ∃ W ∈ N, ∀ a : ZFSet.{u}, Hechler.Meets V natSeqs a → Hechler.Meets W natSeqs a →
      ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
        ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg := by
  have hsel (V K : ZFSet.{u}) (hV : V ∈ N) (hK : K ∈ N) (hKs : K ⊆ ZFSet.prod natSeqs ZFSet.omega)
      (hgap : ∀ t ∈ natSeqs.{u}, ∀ j ∈ ZFSet.omega.{u}, ∃ ψ ∈ null N o v, ∀ k ∈ ZFSet.omega.{u},
        Gap V t k j → ZFSet.pair t k ∈ ψ)
      (hno : ∀ t ∈ natSeqs.{u}, ∀ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), True →
        ¬ Selects (null N o v) K V t E) : K ∈ null N o v := by
    refine mem_null.mpr ⟨hK, hKs, fun t ht hp ↦ ?_⟩
    obtain ⟨E, hE, h⟩ := exists_selects hs hK hV ht (fun j hj hp ↦ by
      obtain ⟨ψ, hψ, h⟩ := hgap t ht j hj
      exact (mem_null.mp hψ).2.2 t ht (hp.mono h)) hp
    exact hno t ht E hE trivial h
  obtain ⟨V, hV, W, hW, -, -, h⟩ := exists_test_sets_of_selects (C := fun _ ↦ True) h
    (null_mem hoN hv) (fun _ h _ h' ↦ union_null hs h h') hO he (by unfold Definable1; zfdef) hsel
    hn hnm hpm hnp hRO hex
  exact ⟨V, hV, W, hW, h⟩

/-- Filter-Laver forcing for a sequential family is robust: it keeps every narrow sequence. -/
theorem robust_null {A : ZFSet.{u}} (h : IsCopy (null N o v) R (aleph1In N) e)
    (hs : IsSequentialIn N o v) (hoN : o ∈ N) (hv : v ∈ N) (he : e ∈ N)
    (hA : A ∈ N) (hN : Tower.Narrow N A (aleph1In N))
    (hRO : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) : Tower.Robust N A (aleph1In N) R :=
  hN.robust_of_test hA fun _ hn _ hnm hpm hnp _ hex ↦
    exists_test_sets h hs hoN hv aleph1In_mem he hn hnm hpm hnp hRO hex

end FilterLaver

end TopologyByExample.Forcing
