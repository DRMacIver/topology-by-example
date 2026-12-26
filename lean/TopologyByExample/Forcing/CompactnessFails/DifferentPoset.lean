/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.DifferentSide
public import TopologyByExample.Forcing.CompactnessFails.DifferentStage
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.CompactnessFails.WideUnbounded

/-!
# Eventually different forcing as a stage

A condition consists of a finite sequence of zeros and ones, a finite sequence of natural numbers
and a finite family of partial functions. A stronger condition lengthens the sequences, by pairs
outside the graphs of the functions, and has more functions. The conditions with given sequences
are directed, and a compactness argument shows that the forcing keeps long unbounded families
unbounded.

* `Different.exists_stage`: a copy of the forcing is a stage in the sense of `DifferentStage`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Different

open TransitiveModel CanjarIteration Hechler

/-- The condition `(q, s, H)` is stronger than `(q', s', H')`. -/
private def Ext (q s H q' s' H' : ZFSet.{u}) : Prop :=
  q' ⊆ q ∧ s' ⊆ s ∧
    (∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, Blocked H' a k → Blocked H a k) ∧
    ∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair a k ∈ s → ZFSet.pair a k ∉ s' →
      ¬ Blocked H' a k

private theorem Ext.refl {q s H : ZFSet.{u}} : Ext q s H q s H :=
  ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ _ _ _ h ↦ h, fun _ _ _ _ h h' ↦ (h' h).elim⟩

private theorem Ext.trans {q s H q' s' H' q₁ s₁ H₁ : ZFSet.{u}} (h : Ext q s H q' s' H')
    (h' : Ext q' s' H' q₁ s₁ H₁) : Ext q s H q₁ s₁ H₁ := by
  refine ⟨fun _ hx ↦ h.1 (h'.1 hx), fun _ hx ↦ h.2.1 (h'.2.1 hx), fun a ha k hk hb ↦
    h.2.2.1 a ha k hk (h'.2.2.1 a ha k hk hb), fun a ha k hk h1 h2 hb ↦ ?_⟩
  by_cases h3 : ZFSet.pair a k ∈ s'
  · exact h'.2.2.2 a ha k hk h3 h2 hb
  · exact h.2.2.2 a ha k hk h1 h3 (h'.2.2.1 a ha k hk hb)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O B R e : ZFSet.{u}}

/-- The relation `R` on `O` is a copy of the forcing, where `e` assigns conditions to the elements
of `O`. -/
private structure IsCopy (N : Set ZFSet.{u}) (O e R : ZFSet.{u}) : Prop where
  total : ∀ ξ ∈ O, ∃ q ∈ rndBinSeqs.{u}, ∃ s ∈ FS.{u}, ∃ m ∈ ZFSet.omega.{u}, ∃ H ∈ N, Side m H ∧
    ZFSet.pair ξ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H) ∈ e
  surj : ∀ q ∈ rndBinSeqs.{u}, ∀ s ∈ FS.{u}, ∀ m ∈ ZFSet.omega.{u}, ∀ H ∈ N, Side m H →
    ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H) ∈ e
  uniq : ∀ ξ c c', ZFSet.pair ξ c ∈ e → ZFSet.pair ξ c' ∈ e → c = c'
  zero : ZFSet.pair ∅ (ZFSet.pair (ZFSet.pair ∅ (ZFSet.pair ∅ ∅)) ∅) ∈ e
  le_iff : ∀ ξ ∈ O, ∀ η ∈ O, ∀ q s m H q' s' m' H',
    ZFSet.pair ξ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H) ∈ e →
    ZFSet.pair η (ZFSet.pair (ZFSet.pair q' (ZFSet.pair s' m')) H') ∈ e →
      (ZFSet.pair ξ η ∈ R ↔ Ext q s H q' s' H')

private theorem empty_mem_bin : (∅ : ZFSet.{u}) ∈ rndBinSeqs :=
  mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

private theorem order_mem {S : ZFSet.{u}} (hO : O ∈ N) (he : e ∈ N) (hS : S ∈ N) :
    ZFSet.sep (fun p ↦ ∃ ξ ∈ O, ∃ η ∈ O, p = ZFSet.pair ξ η ∧
      ∃ q ∈ rndBinSeqs.{u}, ∃ s ∈ FS.{u}, ∃ m ∈ ZFSet.omega.{u}, ∃ H ∈ S,
      ∃ q' ∈ rndBinSeqs.{u}, ∃ s' ∈ FS.{u}, ∃ m' ∈ ZFSet.omega.{u}, ∃ H' ∈ S,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H) ∈ e ∧
        ZFSet.pair η (ZFSet.pair (ZFSet.pair q' (ZFSet.pair s' m')) H') ∈ e ∧
          Ext q s H q' s' H') (ZFSet.prod O O) ∈ N := by
  have hQ : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hF : FS.{u} ∈ N := FS_mem
  refine sep_mem' (prod_mem hO hO) ?_
  unfold Ext Blocked
  definable_terms

/-- The forcing has a copy on every infinite set `O` of size at least the continuum with `O × O` of
the size of `O`. -/
private theorem exists_copy (hO : O ∈ N) (hωO : ZFSet.omega ⊆ O)
    (hOO : HasInjectionIn N (ZFSet.prod O O) O)
    (hp : HasInjectionIn N (powersetIn N ZFSet.omega) O) :
    ∃ e ∈ N, ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧ IsCopy N O e R := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hQ : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hF : FS.{u} ∈ N := FS_mem
  have hωω := prod_mem hω hω
  have hω3 := prod_mem hω hωω
  let S := powersetIn N (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hS : S ∈ N := powersetIn_mem hω3
  have hY := prod_mem hQ (prod_mem hF hω)
  have hωOi : HasInjectionIn N ZFSet.omega O := hasInjectionIn_of_subset hω hωO
  have hYi : HasInjectionIn N (ZFSet.prod rndBinSeqs (ZFSet.prod FS ZFSet.omega)) O :=
    hasInjectionIn_trans hY hω hO (isCountableIn_prod hQ (prod_mem hF hω) isCountableIn_rndBinSeqs
      (isCountableIn_prod hF hω isCountableIn_finSeqs_omega isCountableIn_omega)) hωOi
  have hSi : HasInjectionIn N S O :=
    hasInjectionIn_trans hS (powersetIn_mem hω) hO
      (hasInjectionIn_powersetIn_of_hasInjectionIn hω3 hω (isCountableIn_prod hω hωω
        isCountableIn_omega (isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega))) hp
  let C := ZFSet.sep (fun c ↦ ∃ q ∈ rndBinSeqs.{u}, ∃ s ∈ FS.{u}, ∃ m ∈ ZFSet.omega.{u}, ∃ H ∈ S,
    c = ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H ∧
      (∀ i ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        ZFSet.pair i (ZFSet.pair a k) ∈ H → i ∈ m) ∧
      ∀ i ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ∀ l ∈ ZFSet.omega.{u},
        ZFSet.pair i (ZFSet.pair a k) ∈ H → ZFSet.pair i (ZFSet.pair a l) ∈ H → k = l)
    (ZFSet.prod (ZFSet.prod rndBinSeqs (ZFSet.prod FS ZFSet.omega)) S)
  have hC : C ∈ N := by
    refine sep_mem' (prod_mem hY hS) ?_
    definable_terms
  have hCm {q s m H : ZFSet.{u}} (hq : q ∈ rndBinSeqs.{u}) (hs : s ∈ FS.{u})
      (hm : m ∈ ZFSet.omega.{u}) (hH : H ∈ N) (h : Side m H) :
      ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H ∈ C := by
    have hHS := (mem_powersetIn hω3).mpr ⟨hH, h.1⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hq, ZFSet.pair_mem_prod.mpr ⟨hs, hm⟩⟩, hHS⟩, q, hq, s, hs, m, hm, H, hHS, rfl, h.2⟩
  have hCi : HasInjectionIn N C O := by
    have hCP := prod_mem hY hS
    refine hasInjectionIn_trans hC hCP hO (hasInjectionIn_of_subset hC ZFSet.sep_subset) ?_
    exact hasInjectionIn_trans hCP (prod_mem hO hO) hO (hasInjectionIn_prod_map hY hS hO hO hYi hSi)
      hOO
  have h0 := hCm empty_mem_bin empty_mem_finSeqs_omega ZFSet.omega_zero (empty_mem N)
    (side_empty ∅)
  obtain ⟨e, he, hef, hes, he0⟩ := exists_pointed hO hC (hωO ZFSet.omega_zero) h0
    (hasSurjectionIn_of_hasInjectionIn hC hO h0 hCi)
  have hfn := isFunction_of_isFunc hef
  have hval {ξ c : ZFSet.{u}} (h : ZFSet.pair ξ c ∈ e) : c ∈ C :=
    (ZFSet.pair_mem_prod.mp (hef.1 h)).2
  refine ⟨e, he, _, order_mem hO he hS, ZFSet.sep_subset, fun ξ hξ ↦ ?_, fun q hq s hs m hm H hH h ↦
    hes _ (hCm hq hs hm hH h), fun ξ c c' h h' ↦ hfn.2 _ _ _ h h', he0, ?_⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    obtain ⟨-, q, hq, s, hs, m, hm, H, hH, rfl, h⟩ := ZFSet.mem_sep.mp (hval hc)
    obtain ⟨hHN, hHs⟩ := (mem_powersetIn hω3).mp hH
    exact ⟨q, hq, s, hs, m, hm, H, hHN, ⟨hHs, h⟩, hc⟩
  · intro ξ hξ η hη q s m H q' s' m' H' h h'
    constructor
    · intro hp
      obtain ⟨-, ξ₁, -, η₁, -, hp, q₁, -, s₁, -, m₁, -, H₁, -, q₂, -, s₂, -, m₂, -, H₂, -, h1, h2,
        hle⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp (hfn.2 _ _ _ h h1)
      obtain ⟨h5, h6⟩ := ZFSet.pair_inj.mp h3
      obtain ⟨h7, -⟩ := ZFSet.pair_inj.mp h6
      subst h4 h5 h7
      obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp (hfn.2 _ _ _ h' h2)
      obtain ⟨h5, h6⟩ := ZFSet.pair_inj.mp h3
      obtain ⟨h7, -⟩ := ZFSet.pair_inj.mp h6
      subst h4 h5 h7
      exact hle
    · intro hle
      have h1 := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp (hval h)).1
      have h2 := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp (hval h')).1
      have h3 := ZFSet.pair_mem_prod.mp h1.1
      have h4 := ZFSet.pair_mem_prod.mp h2.1
      have h5 := ZFSet.pair_mem_prod.mp h3.2
      have h6 := ZFSet.pair_mem_prod.mp h4.2
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl, q, h3.1, s,
        h5.1, m, h5.2, H, h1.2, q', h4.1, s', h6.1, m', h6.2, H', h2.2, h, h', hle⟩

/-- Two conditions with the same sequences have a common extension with these sequences. -/
private theorem IsCopy.exists_join (hc : IsCopy N O e R) {ξ η q s m H m' H' : ZFSet.{u}}
    (hξ : ξ ∈ O) (hη : η ∈ O) (hq : q ∈ rndBinSeqs.{u}) (hs : s ∈ FS.{u})
    (hm : m ∈ ZFSet.omega.{u}) (hm' : m' ∈ ZFSet.omega.{u}) (hH : H ∈ N) (hH' : H' ∈ N)
    (h : Side m H) (h' : Side m' H')
    (h1 : ZFSet.pair ξ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H) ∈ e)
    (h2 : ZFSet.pair η (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m')) H') ∈ e) :
    ∃ ζ ∈ O, ∃ l ∈ ZFSet.omega.{u}, ∃ J ∈ N, Side l J ∧
      ZFSet.pair ζ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s l)) J) ∈ e ∧
      ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R := by
  obtain ⟨l, hl, J, hJ, hlJ, hb⟩ := h.exists_join h' hm hm' hH hH'
  obtain ⟨ζ, hζ, hζe⟩ := hc.surj q hq s hs l hl J hJ hlJ
  exact ⟨ζ, hζ, l, hl, J, hJ, hlJ, hζe,
    (hc.le_iff ζ hζ ξ hξ _ _ _ _ _ _ _ _ hζe h1).mpr ⟨fun _ h ↦ h, fun _ h ↦ h,
      fun a ha k hk h ↦ (hb a ha k hk).mpr (.inl h), fun _ _ _ _ h h' ↦ (h' h).elim⟩,
    (hc.le_iff ζ hζ η hη _ _ _ _ _ _ _ _ hζe h2).mpr ⟨fun _ h ↦ h, fun _ h ↦ h,
      fun a ha k hk h ↦ (hb a ha k hk).mpr (.inr h), fun _ _ _ _ h h' ↦ (h' h).elim⟩⟩

private theorem IsCopy.hasColours (hc : IsCopy N O e R) (hO : O ∈ N) (he : e ∈ N) :
    HasColours N O ZFSet.omega R := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hQ : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hF : FS.{u} ∈ N := FS_mem
  have hω3 := prod_mem hω (prod_mem hω hω)
  obtain ⟨j, hj, hjf, hji⟩ := isCountableIn_prod hQ hF isCountableIn_rndBinSeqs
    isCountableIn_finSeqs_omega
  let S := powersetIn N (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hS : S ∈ N := powersetIn_mem hω3
  let c := ZFSet.sep (fun p ↦ ∃ ξ ∈ O, ∃ n ∈ ZFSet.omega.{u}, p = ZFSet.pair ξ n ∧
    ∃ q ∈ rndBinSeqs.{u}, ∃ s ∈ FS.{u}, ∃ m ∈ ZFSet.omega.{u}, ∃ H ∈ S,
      ZFSet.pair ξ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H) ∈ e ∧
      ZFSet.pair (ZFSet.pair q s) n ∈ j) (ZFSet.prod O ZFSet.omega)
  have hcN : c ∈ N := by
    refine sep_mem' (prod_mem hO hω) ?_
    definable_terms
  have hcm {ξ n q s m H : ZFSet.{u}} (hξ : ξ ∈ O) (hn : n ∈ ZFSet.omega.{u})
      (hq : q ∈ rndBinSeqs.{u}) (hs : s ∈ FS.{u}) (hm : m ∈ ZFSet.omega.{u}) (hH : H ∈ N)
      (hmH : Side m H) (h : ZFSet.pair ξ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H) ∈ e) :
      ZFSet.pair ξ n ∈ c ↔ ZFSet.pair (ZFSet.pair q s) n ∈ j := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h' ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩, ξ, hξ, n, hn, rfl,
      q, hq, s, hs, m, hm, H, (mem_powersetIn hω3).mpr ⟨hH, hmH.1⟩, h, h'⟩⟩
    rintro ⟨-, ξ', -, n', -, hp, q', -, s', -, m', -, H', -, h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨h3, -⟩ := ZFSet.pair_inj.mp (hc.uniq _ _ _ h h1)
    obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp h3
    obtain ⟨h6, -⟩ := ZFSet.pair_inj.mp h5
    subst h4 h6
    exact h2
  refine ⟨c, hcN, fun ξ hξ ↦ ?_, fun n hn ξ hξ η hη h1 h2 ↦ ?_⟩
  · obtain ⟨q, hq, s, hs, m, hm, H, hH, hmH, h⟩ := hc.total ξ hξ
    obtain ⟨n, hn, -⟩ := hjf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hq, hs⟩)
    have hnω := (ZFSet.pair_mem_prod.mp (hjf.1 hn)).2
    exact ⟨n, hnω, (hcm hξ hnω hq hs hm hH hmH h).mpr hn⟩
  · obtain ⟨q, hq, s, hs, m, hm, H, hH, hmH, h⟩ := hc.total ξ hξ
    obtain ⟨q', hq', s', hs', m', hm', H', hH', hmH', h'⟩ := hc.total η hη
    have h3 := (hcm hξ hn hq hs hm hH hmH h).mp h1
    have h4 := (hcm hη hn hq' hs' hm' hH' hmH' h').mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hji _ (ZFSet.pair_mem_prod.mpr ⟨hq, hs⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hq', hs'⟩) n hn h3 h4)
    obtain ⟨ζ, hζ, l, hl, J, hJ, hlJ, hζe, h5, h6⟩ := hc.exists_join hξ hη hq hs hm hm' hH hH' hmH
      hmH' h h'
    exact ⟨ζ, hζ, (hcm hζ hn hq hs hl hJ hlJ hζe).mpr h3, h5, h6⟩

private theorem IsCopy.exists_real (hc : IsCopy N O e R) (hO : O ∈ N) (he : e ∈ N) :
    ∃ e ∈ N, (∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair η ξ ∈ R → ∀ a ∈ ZFSet.omega.{u},
      ∀ k ∈ ZFSet.omega.{u},
      ZFSet.pair ξ (ZFSet.pair a k) ∈ e → ZFSet.pair η (ZFSet.pair a k) ∈ e) ∧
    (∀ L ∈ N, Rich N L → ∀ ξ ∈ O, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ a ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair a k ∈ L ∧ ZFSet.pair η (ZFSet.pair a k) ∈ e) ∧
    ∀ f ∈ N, (∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ∀ l ∈ ZFSet.omega.{u},
        ZFSet.pair a k ∈ f → ZFSet.pair a l ∈ f → k = l) →
      ∀ ξ ∈ O, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ n ∈ ZFSet.omega.{u}, ∀ ζ ∈ O, ZFSet.pair ζ η ∈ R →
        ∀ a ∈ ZFSet.omega.{u}, n ⊆ a → ∀ k ∈ ZFSet.omega.{u},
          ZFSet.pair ζ (ZFSet.pair a k) ∈ e → ¬ ZFSet.pair a k ∈ f := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hQ : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hF : FS.{u} ∈ N := FS_mem
  have hω3 := prod_mem hω (prod_mem hω hω)
  let S := powersetIn N (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hS : S ∈ N := powersetIn_mem hω3
  let d := ZFSet.sep (fun p ↦ ∃ ξ ∈ O, ∃ a ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    p = ZFSet.pair ξ (ZFSet.pair a k) ∧
    ∃ q ∈ rndBinSeqs.{u}, ∃ s ∈ FS.{u}, ∃ m ∈ ZFSet.omega.{u}, ∃ H ∈ S,
      ZFSet.pair ξ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H) ∈ e ∧ ZFSet.pair a k ∈ s)
    (ZFSet.prod O (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hdN : d ∈ N := by
    refine sep_mem' (prod_mem hO (prod_mem hω hω)) ?_
    definable_terms
  have hdm {ξ a k q s m H : ZFSet.{u}} (hξ : ξ ∈ O) (ha : a ∈ ZFSet.omega.{u})
      (hk : k ∈ ZFSet.omega.{u})
      (hq : q ∈ rndBinSeqs.{u}) (hs : s ∈ FS.{u}) (hm : m ∈ ZFSet.omega.{u}) (hH : H ∈ N)
      (hmH : Side m H) (h : ZFSet.pair ξ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H) ∈ e) :
      ZFSet.pair ξ (ZFSet.pair a k) ∈ d ↔ ZFSet.pair a k ∈ s := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h' ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr
      ⟨ha, hk⟩⟩, ξ, hξ, a, ha, k, hk, rfl,
      q, hq, s, hs, m, hm, H, (mem_powersetIn hω3).mpr ⟨hH, hmH.1⟩, h, h'⟩⟩
    rintro ⟨-, ξ', -, a', -, k', -, hp, q', -, s', -, m', -, H', -, h1, h2⟩
    obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨h6, h7⟩ := ZFSet.pair_inj.mp h5
    subst h4 h6 h7
    obtain ⟨h3, -⟩ := ZFSet.pair_inj.mp (hc.uniq _ _ _ h h1)
    obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp h3
    obtain ⟨h6, -⟩ := ZFSet.pair_inj.mp h5
    subst h4 h6
    exact h2
  refine ⟨d, hdN, fun ξ hξ η hη hle a ha k hk h1 ↦ ?_, fun L hL hLr ξ hξ ↦ ?_,
    fun f hf hff ξ hξ ↦ ?_⟩
  · obtain ⟨q, hq, s, hs, m, hm, H, hH, hmH, h⟩ := hc.total ξ hξ
    obtain ⟨q', hq', s', hs', m', hm', H', hH', hmH', h'⟩ := hc.total η hη
    exact (hdm hη ha hk hq' hs' hm' hH' hmH' h').mpr
      (((hc.le_iff η hη ξ hξ _ _ _ _ _ _ _ _ h' h).mp hle).2.1
        ((hdm hξ ha hk hq hs hm hH hmH h).mp h1))
  · obtain ⟨q, hq, s, hs, m, hm, H, hH, hmH, h⟩ := hc.total ξ hξ
    obtain ⟨d, hd⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, ha, hba, hav⟩ := hLr (zfNat (max b d)) (zfNat_mem_omega _)
    have haN := trans hω ha
    let p := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair i k ∧
      ZFSet.pair i (ZFSet.pair a k) ∈ H) (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hp : p ∈ N := by
      refine sep_mem' (prod_mem hω hω) ?_
      definable_terms
    have hpm {i k : ZFSet.{u}} : ZFSet.pair i k ∈ p ↔ i ∈ ZFSet.omega.{u} ∧ k ∈ ZFSet.omega.{u} ∧
        ZFSet.pair i (ZFSet.pair a k) ∈ H := by
      refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hi, hk, h⟩ ↦
        ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩, i, hi, k, hk, rfl, h⟩⟩
      rintro ⟨-, i', hi, k', hk, he, h⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      subst h1 h2
      exact ⟨hi, hk, h⟩
    obtain ⟨k, hk, hakL, hkp⟩ := hav p hp fun i hi k hk l hl h1 h2 ↦
      hmH.2.2 i hi a ha k hk l hl (hpm.mp h1).2.2 (hpm.mp h2).2.2
    have hfreek : ¬ Blocked H a k := fun ⟨i, hi, hiH⟩ ↦
      hkp i (zfNat_subset_iff.mpr (le_max_left b d) (hmH.2.1 i hi a ha k hk hiH))
        (hpm.mpr ⟨hi, hk, hiH⟩)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    have hda : d ≤ a := (le_max_right b d).trans (zfNat_subset_iff.mp hba)
    obtain ⟨t, ht, hst, hdt, hfree⟩ := hmH.exists_extension hm hs hd (a - d)
    rw [Nat.add_sub_cancel' hda] at hdt
    obtain ⟨η, hη, hηe⟩ := hc.surj q hq _ (snoc_mem_finSeqs ht hk) _ hm H hH hmH
    refine ⟨η, hη, (hc.le_iff η hη ξ hξ _ _ _ _ _ _ _ _ hηe h).mpr ⟨fun _ h ↦ h,
      fun x hx ↦ subset_snoc _ _ (hst hx), fun _ _ _ _ h ↦ h, fun x hx l hl h1 h2 ↦ ?_⟩, _, ha,
        k, hk, hakL, (hdm hη ha hk hq (snoc_mem_finSeqs ht hk) hm hH hmH hηe).mpr
          (mem_snoc.mpr (.inl (by rw [hdt])))⟩
    rcases mem_snoc.mp h1 with he | h1
    · obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp he
      subst h3 h4
      rwa [hdt]
    · exact hfree x hx l hl h1 h2
  · obtain ⟨q, hq, s, hs, m, hm, H, hH, hmH, h⟩ := hc.total ξ hξ
    obtain ⟨H₁, hH₁, hs₁, hb₁⟩ := exists_side_of_function hf hff
    obtain ⟨l, hl, J, hJ, hlJ, hb⟩ := hmH.exists_join hs₁ hm (zfNat_mem_omega 1) hH hH₁
    obtain ⟨η, hη, hηe⟩ := hc.surj q hq s hs l hl J hJ hlJ
    refine ⟨η, hη, (hc.le_iff η hη ξ hξ _ _ _ _ _ _ _ _ hηe h).mpr ⟨fun _ h ↦ h, fun _ h ↦ h,
      fun a ha k hk h ↦ (hb a ha k hk).mpr (.inl h), fun _ _ _ _ h h' ↦ (h' h).elim⟩,
      _, finSeqs_dom_mem_omega hs, fun ζ hζ hle a ha hda k hk hak hakf ↦ ?_⟩
    obtain ⟨q', hq', s', hs', m', hm', H', hH', hmH', h'⟩ := hc.total ζ hζ
    have hak := (hdm hζ ha hk hq' hs' hm' hH' hmH' h').mp hak
    have hle := (hc.le_iff ζ hζ η hη _ _ _ _ _ _ _ _ h' hηe).mp hle
    refine hle.2.2.2 a ha k hk hak (fun has ↦ ?_)
      ((hb a ha k hk).mpr (.inr ((hb₁ a ha k hk).mpr hakf)))
    exact ZFSet.mem_irrefl a (hda (mem_dom.mpr ⟨k, has⟩))

private theorem IsCopy.exists_cohen (hc : IsCopy N O e R) (hO : O ∈ N) (he : e ∈ N) :
    ∃ c ∈ N, (∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair η ξ ∈ R → ∀ s ∈ rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u},
      ZFSet.pair ξ s ∈ c → ZFSet.pair η t ∈ c → s ⊆ t) ∧
    ∀ T ∈ N, (∀ s ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ ¬ t ∈ T) → ∀ ξ ∈ O, ∃ η ∈ O,
      ZFSet.pair η ξ ∈ R ∧ ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair η t ∈ c ∧ ¬ t ∈ T := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hQ : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hF : FS.{u} ∈ N := FS_mem
  have hω3 := prod_mem hω (prod_mem hω hω)
  let S := powersetIn N (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hS : S ∈ N := powersetIn_mem hω3
  let c := ZFSet.sep (fun p ↦ ∃ ξ ∈ O, ∃ q ∈ rndBinSeqs.{u}, p = ZFSet.pair ξ q ∧
    ∃ s ∈ FS.{u}, ∃ m ∈ ZFSet.omega.{u}, ∃ H ∈ S,
      ZFSet.pair ξ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H) ∈ e) (ZFSet.prod O rndBinSeqs)
  have hcN : c ∈ N := by
    refine sep_mem' (prod_mem hO hQ) ?_
    definable_terms
  have hcm {ξ x q s m H : ZFSet.{u}} (hξ : ξ ∈ O)
      (hq : q ∈ rndBinSeqs.{u}) (hs : s ∈ FS.{u}) (hm : m ∈ ZFSet.omega.{u}) (hH : H ∈ N)
      (hmH : Side m H) (h : ZFSet.pair ξ (ZFSet.pair (ZFSet.pair q (ZFSet.pair s m)) H) ∈ e) :
      ZFSet.pair ξ x ∈ c ↔ x = q := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, ξ', -, q', -, hp, s', -, m', -, H', -, h1⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨h3, -⟩ := ZFSet.pair_inj.mp (hc.uniq _ _ _ h h1)
      exact (ZFSet.pair_inj.mp h3).1.symm
    · rintro rfl
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hq⟩, ξ, hξ, x, hq, rfl, s, hs, m, hm, H,
        (mem_powersetIn hω3).mpr ⟨hH, hmH.1⟩, h⟩
  refine ⟨c, hcN, fun ξ hξ η hη hle x hx y hy h1 h2 ↦ ?_, fun T hT hTd ξ hξ ↦ ?_⟩
  · obtain ⟨q, hq, s, hs, m, hm, H, hH, hmH, h⟩ := hc.total ξ hξ
    obtain ⟨q', hq', s', hs', m', hm', H', hH', hmH', h'⟩ := hc.total η hη
    obtain rfl := (hcm hξ hq hs hm hH hmH h).mp h1
    obtain rfl := (hcm hη hq' hs' hm' hH' hmH' h').mp h2
    exact ((hc.le_iff η hη ξ hξ _ _ _ _ _ _ _ _ h' h).mp hle).1
  · obtain ⟨q, hq, s, hs, m, hm, H, hH, hmH, h⟩ := hc.total ξ hξ
    obtain ⟨t, ht, hqt, htT⟩ := hTd q hq
    obtain ⟨η, hη, hηe⟩ := hc.surj t ht s hs m hm H hH hmH
    exact ⟨η, hη, (hc.le_iff η hη ξ hξ _ _ _ _ _ _ _ _ hηe h).mpr ⟨hqt, fun _ h ↦ h,
      fun _ _ _ _ h ↦ h, fun _ _ _ _ h h' ↦ (h' h).elim⟩, t, ht,
        (hcm hη ht hs hm hH hmH hηe).mpr rfl, htT⟩

/-- The number `v` bounds a value, allowed by `D` at `n`, for every condition with first part
`y`. -/
private def Bounds (N : Set ZFSet.{u}) (O e R D y n v : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ O, (∃ H ∈ N, ZFSet.pair ξ (ZFSet.pair y H) ∈ e) → ∃ η ∈ O, ∃ w ∈ ZFSet.omega.{u}, w ⊆ v ∧
    ZFSet.pair η (ZFSet.pair n w) ∈ D ∧ ∃ ζ ∈ O, ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ ξ ∈ R

/-- **The compactness argument.** The values allowed below conditions with the same first part have
a common bound. -/
private theorem IsCopy.exists_bounds (hc : IsCopy N O e R) (hO : O ∈ N) (he : e ∈ N) (hR : R ∈ N)
    {D : ZFSet.{u}} (hD : D ∈ N) (hDt : ∀ ξ ∈ O, ∀ n ∈ ZFSet.omega.{u}, ∃ η ∈ O,
      ZFSet.pair η ξ ∈ R ∧ ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair η (ZFSet.pair n v) ∈ D)
    {q s m n : ZFSet.{u}} (hq : q ∈ rndBinSeqs.{u}) (hs : s ∈ FS.{u}) (hm : m ∈ ZFSet.omega.{u})
    (hn : n ∈ ZFSet.omega.{u}) : ∃ v ∈ ZFSet.omega.{u},
      Bounds N O e R D (ZFSet.pair q (ZFSet.pair s m)) n v := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hω3 := prod_mem hω (prod_mem hω hω)
  have hnN := trans hω hn
  have hyN := pair_mem (trans (rndBinSeqs_mem (M := N)) hq)
    (pair_mem (trans (FS_mem (N := N)) hs) (trans hω hm))
  set y := ZFSet.pair q (ZFSet.pair s m) with hy
  by_contra! hno
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := O)
    (P := fun v ξ ↦ (∃ H ∈ N, ZFSet.pair ξ (ZFSet.pair y H) ∈ e) ∧ ¬ ∃ η ∈ O,
      ∃ w ∈ ZFSet.omega.{u}, w ⊆ v ∧ ZFSet.pair η (ZFSet.pair n w) ∈ D ∧ ∃ ζ ∈ O,
        ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ ξ ∈ R) hω hO (by
      unfold Definable2
      definable_terms) (fun v hv ↦ by
        have := hno v hv
        unfold Bounds at this
        push Not at this
        obtain ⟨ξ, hξ, h, h'⟩ := this
        refine ⟨ξ, hξ, h, ?_⟩
        push Not
        exact h')
  have hside {ξ H : ZFSet.{u}} (hξ : ξ ∈ O) (h : ZFSet.pair ξ (ZFSet.pair y H) ∈ e) :
      H ∈ N ∧ Side m H := by
    obtain ⟨q', -, s', -, m', -, H', hH', hmH', h'⟩ := hc.total ξ hξ
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp (hc.uniq _ _ _ h h')
    obtain ⟨-, h1⟩ := ZFSet.pair_inj.mp (hy.symm.trans h1)
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h1
    exact ⟨hH', hmH'⟩
  have hFO (v : ℕ) : apply F (zfNat v) ∈ O := apply_mem_codomain hFf (zfNat_mem_omega v)
  have hFp (v : ℕ) : ZFSet.pair (zfNat v) (apply F (zfNat v)) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hFf)
      ((dom_eq_of_isFunc hFf).symm ▸ zfNat_mem_omega v)
  choose! Hs hHsN hHs using fun v : ℕ ↦ (hFs _ (zfNat_mem_omega v)).1
  let S := ZFSet.sep (fun p ↦ ∃ v ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.prod ZFSet.omega.{u}
      (ZFSet.prod ZFSet.omega ZFSet.omega), p = ZFSet.pair v z ∧ ∃ ξ ∈ O, ZFSet.pair v ξ ∈ F ∧
        ∃ H ∈ N, ZFSet.pair ξ (ZFSet.pair y H) ∈ e ∧ z ∈ H)
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega)))
  have hS : S ∈ N := by
    refine sep_mem' (prod_mem hω hω3) ?_
    definable_terms
  have hSm (v : ℕ) (z : ZFSet.{u})
      (hz : z ∈ ZFSet.prod ZFSet.omega.{u} (ZFSet.prod ZFSet.omega ZFSet.omega)) :
      ZFSet.pair (zfNat v) z ∈ S ↔ z ∈ Hs v := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega v, hz⟩, _,
      zfNat_mem_omega v, z, hz, rfl, _, hFO v, hFp v, _, hHsN v, hHs v, h⟩⟩
    rintro ⟨-, v', -, z', -, hp, ξ, -, hξ, H, -, h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rw [← apply_eq_of_mem (isFunction_of_isFunc hFf) hξ] at h1
    exact (ZFSet.pair_inj.mp (hc.uniq _ _ _ h1 (hHs v))).2 ▸ h2
  obtain ⟨J, hJ, hmJ, hlim⟩ := exists_limit_side hS hm (fun v ↦ (hside (hFO v) (hHs v)).2) hSm
  obtain ⟨ξ, hξ, hξe⟩ := hc.surj q hq s hs m hm J hJ hmJ
  obtain ⟨η, hη, hηξ, w, hw, hηD⟩ := hDt ξ hξ n hn
  obtain ⟨q', hq', t, ht, m', hm', H', hH', hmH', hηe⟩ := hc.total η hη
  have hle := (hc.le_iff η hη ξ hξ _ _ _ _ _ _ _ _ hηe hξe).mp hηξ
  obtain ⟨w, rfl⟩ := mem_omega_iff.mp hw
  obtain ⟨v, hwv, hv⟩ := hlim t ht w
  have hmv := (hside (hFO v) (hHs v)).2
  obtain ⟨l, hl, J', hJ', hlJ', hb⟩ := hmH'.exists_join hmv hm' hm hH' (hHsN v)
  obtain ⟨ζ, hζ, hζe⟩ := hc.surj q' hq' t ht l hl J' hJ' hlJ'
  refine (hFs _ (zfNat_mem_omega v)).2 ⟨η, hη, _, hw, zfNat_subset_iff.mpr hwv, hηD, ζ, hζ,
    (hc.le_iff ζ hζ η hη _ _ _ _ _ _ _ _ hζe hηe).mpr ⟨fun _ h ↦ h, fun _ h ↦ h,
      fun a ha k hk h ↦ (hb a ha k hk).mpr (.inl h), fun _ _ _ _ h h' ↦ (h' h).elim⟩,
    (hc.le_iff ζ hζ _ (hFO v) _ _ _ _ _ _ _ _ hζe (hHs v)).mpr ⟨hle.1, hle.2.1,
      fun a ha k hk h ↦ (hb a ha k hk).mpr (.inr h), fun a ha k hk h1 h2 ↦
        hv a ha k hk h1 (hle.2.2.2 a ha k hk h1 h2)⟩⟩

/-- The forcing keeps unbounded an increasing family whose length is an ordinal in which countable
sets are bounded. -/
private theorem IsCopy.keep (hc : IsCopy N O e R) (hO : O ∈ N) (he : e ∈ N) (hR : R ∈ N)
    (hB : B ∈ N) (hreg : ∀ K ∈ N, IsCountableIn N K → K ⊆ O → ∃ β ∈ O, K ⊆ β)
    (hinc : Increasing O B) (hu : Unbounded N O B)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B)
    {D : ZFSet.{u}} (hD : D ∈ N) (hDt : ∀ ξ ∈ O, ∀ n ∈ ZFSet.omega.{u}, ∃ η ∈ O,
      ZFSet.pair η ξ ∈ R ∧ ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair η (ZFSet.pair n v) ∈ D) :
    ∃ ρ ∈ O, ∀ ξ ∈ O, ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ η ∈ O,
      ∃ v ∈ ZFSet.omega.{u},
      ZFSet.pair η (ZFSet.pair n v) ∈ D ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ B ∧
        ∃ ζ ∈ O, ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ ξ ∈ R := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hQ : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hF : FS.{u} ∈ N := FS_mem
  let Y := ZFSet.prod rndBinSeqs.{u} (ZFSet.prod FS ZFSet.omega)
  have hY : Y ∈ N := prod_mem hQ (prod_mem hF hω)
  have hYc : IsCountableIn N Y := isCountableIn_prod hQ (prod_mem hF hω) isCountableIn_rndBinSeqs
    (isCountableIn_prod hF hω isCountableIn_finSeqs_omega isCountableIn_omega)
  let W := ZFSet.sep (fun p ↦ ∃ y ∈ Y, ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    p = ZFSet.pair y (ZFSet.pair n v) ∧ Bounds N O e R D y n v)
    (ZFSet.prod Y (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hW : W ∈ N := by
    refine sep_mem' (prod_mem hY (prod_mem hω hω)) ?_
    unfold Bounds
    definable_terms
  have hWm {y n v : ZFSet.{u}} (hy : y ∈ Y) (hn : n ∈ ZFSet.omega.{u}) (hv : v ∈ ZFSet.omega.{u}) :
      ZFSet.pair y (ZFSet.pair n v) ∈ W ↔ Bounds N O e R D y n v := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hy, ZFSet.pair_mem_prod.mpr
      ⟨hn, hv⟩⟩, y, hy, n, hn, v, hv, rfl, h⟩⟩
    rintro ⟨-, y', -, n', -, v', -, hp, h⟩
    obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨h6, h7⟩ := ZFSet.pair_inj.mp h5
    subst h4 h6 h7
    exact h
  obtain ⟨ρ, hρ, h⟩ := Frame.exists_uniform hB hO hreg hinc hY hYc hW fun y hy ↦ by
    have hyN := trans hY hy
    let D' := ZFSet.sep (fun p ↦ ZFSet.pair y p ∈ W) (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hD' : D' ∈ N := by
      refine sep_mem' (prod_mem hω hω) ?_
      definable_terms
    obtain ⟨ξ, hξ, h⟩ := hu D' hD' fun n hn ↦ by
      obtain ⟨q, hq, x, hx, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨s, hs, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨v, hv, h⟩ := hc.exists_bounds hO he hR hD hDt hq hs hm hn
      exact ⟨v, hv, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩, (hWm hy hn hv).mpr h⟩⟩
    refine ⟨ξ, hξ, fun m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, v, hv, h1, h2⟩ := h m hm
    exact ⟨n, hn, hmn, v, hv, (ZFSet.mem_sep.mp h1).2, h2⟩
  refine ⟨ρ, hρ, fun ξ hξ j hj ↦ ?_⟩
  obtain ⟨q, hq, s, hs, m, hm, H, hH, hmH, hξe⟩ := hc.total ξ hξ
  have hy : ZFSet.pair q (ZFSet.pair s m) ∈ Y :=
    ZFSet.pair_mem_prod.mpr ⟨hq, ZFSet.pair_mem_prod.mpr ⟨hs, hm⟩⟩
  obtain ⟨n, hn, hjn, v, hv, h1, h2⟩ := h ρ hρ (fun _ h ↦ h) _ hy j hj
  obtain ⟨η, hη, w, hw, hwv, hηD, hcomp⟩ := (hWm hy hn hv).mp h1 ξ hξ ⟨H, hH, hξe⟩
  refine ⟨n, hn, hjn, η, hη, w, hw, hηD, ?_, hcomp⟩
  obtain ⟨w, rfl⟩ := mem_omega_iff.mp hw
  obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
  rcases (zfNat_subset_iff.mp hwv).lt_or_eq with h | rfl
  · exact hdown _ _ _ _ (zfNat_mem_iff.mpr h) h2
  · exact h2

/-- **Eventually different forcing is a stage.** Let `O` be an infinite set of size at least the
continuum with `O × O` of the size of `O`, and let `B` be an increasing unbounded family of length
`O`, where countable subsets of `O` are bounded. Then there is a stage on `O`. -/
theorem exists_stage (hO : O ∈ N) (hωO : ZFSet.omega ⊆ O)
    (hOO : HasInjectionIn N (ZFSet.prod O O) O)
    (hp : HasInjectionIn N (powersetIn N ZFSet.omega) O)
    (hB : B ∈ N) (hreg : ∀ K ∈ N, IsCountableIn N K → K ⊆ O → ∃ β ∈ O, K ⊆ β)
    (hinc : Increasing O B) (hu : Unbounded N O B)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B) :
    ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧ DifferentStage N O ZFSet.omega rndBinSeqs B R := by
  obtain ⟨e, he, R, hR, hRO, hc⟩ := exists_copy hO hωO hOO hp
  refine ⟨R, hR, hRO, fun ξ hξ ↦ ?_, fun ξ hξ z hz hz0 ↦ ?_, fun ξ hξ η hη ζ hζ h1 h2 ↦ ?_,
    hc.hasColours hO he, fun D hD hDt ↦ hc.keep hO he hR hB hreg hinc hu hdown hD hDt,
    hc.exists_real hO he, hc.exists_cohen hO he⟩
  · obtain ⟨q, hq, s, hs, m, hm, H, hH, hmH, h⟩ := hc.total ξ hξ
    exact (hc.le_iff ξ hξ ξ hξ _ _ _ _ _ _ _ _ h h).mpr .refl
  · subst hz0
    obtain ⟨q, hq, s, hs, m, hm, H, hH, hmH, h⟩ := hc.total ξ hξ
    exact (hc.le_iff ξ hξ _ hz _ _ _ _ _ _ _ _ h hc.zero).mpr ⟨ZFSet.empty_subset _,
      ZFSet.empty_subset _, fun _ _ _ _ h ↦ (not_blocked_empty h).elim,
        fun _ _ _ _ _ _ ↦ not_blocked_empty⟩
  · obtain ⟨q, hq, s, hs, m, hm, H, hH, hmH, h⟩ := hc.total ξ hξ
    obtain ⟨q', hq', s', hs', m', hm', H', hH', hmH', h'⟩ := hc.total η hη
    obtain ⟨q'', hq'', s'', hs'', m'', hm'', H'', hH'', hmH'', h''⟩ := hc.total ζ hζ
    exact (hc.le_iff ξ hξ ζ hζ _ _ _ _ _ _ _ _ h h'').mpr
      (((hc.le_iff ξ hξ η hη _ _ _ _ _ _ _ _ h h').mp h1).trans
        ((hc.le_iff η hη ζ hζ _ _ _ _ _ _ _ _ h' h'').mp h2))

end TopologyByExample.Forcing.Different
