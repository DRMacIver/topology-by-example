/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferGlobal
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsCriterion
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Universal Baireness in a generic extension

Universal Baireness in a transitive model follows from the tests on powers of ordinals. Hence a set
of reals of a generic extension is universally Baire there if all decisions of the ground model
about the reals of the extension are correct for it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel Elementary

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X X' f f' j A I J : ZFSet.{u}}

/-- The Baire property of an inverse image is carried along a bijection that respects cylinders. -/
private theorem BaireIn.transfer (hX' : X' ∈ V) (hj : j ∈ V) (hX : X ∈ V)
    (hm : ∀ x ∈ X, apply j x ∈ X') (hs : ∀ y ∈ X', ∃ x ∈ X, apply j x = y)
    (hn : ∀ x ∈ X, ∀ y ∈ X, ∀ n ∈ ZFSet.omega.{u}, Same n (apply j x) (apply j y) ↔ Same n x y)
    (hf : ∀ x ∈ X, apply f' x = apply f (apply j x)) (hi : ∀ x ∈ X, ∀ y ∈ X,
      apply j x = apply j y → x = y) (h : BaireIn V X f' A) : BaireIn V X' f A := by
  obtain ⟨U, hU, D, hD, h1, h2, h3⟩ := h
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨hUV, hUs⟩ := (mem_powersetIn hX).mp hU
  obtain ⟨hDV, hDf⟩ := (mem_funsIn hw (powersetIn_mem hX)).mp hD
  let im (S : ZFSet.{u}) := ZFSet.sep (fun y ↦ ∃ x ∈ S, apply j x = y) X'
  have him {S : ZFSet.{u}} (hS : S ∈ V) : im S ∈ V := sep_mem_of_definable (by zfdef) hX'
  have hmem {S x : ZFSet.{u}} (hS : S ⊆ X) (hx : x ∈ X) : apply j x ∈ im S ↔ x ∈ S := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨hm x hx, x, h, rfl⟩⟩
    rintro ⟨-, y, hy, he⟩
    exact hi y (hS hy) x hx he ▸ hy
  have hopen {S : ZFSet.{u}} (hS : S ⊆ X) (h : BranchOpen X S) : BranchOpen X' (im S) := by
    intro y hy hyS
    obtain ⟨x, hx, rfl⟩ := hs y hy
    obtain ⟨n, hn', h⟩ := h x hx ((hmem hS hx).mp hyS)
    refine ⟨n, hn', fun y' hy' hs' ↦ ?_⟩
    obtain ⟨x', hx', rfl⟩ := hs y' hy'
    exact (hmem hS hx').mpr (h x' hx' ((hn x hx x' hx' n hn').mp hs'))
  have hdense {S : ZFSet.{u}} (hS : S ⊆ X) (h : BranchDense X S) : BranchDense X' (im S) := by
    intro y hy n hn'
    obtain ⟨x, hx, rfl⟩ := hs y hy
    obtain ⟨x', hx', hs', h⟩ := h x hx n hn'
    exact ⟨_, hm x' hx', (hn x hx x' hx' n hn').mpr hs', (hmem hS hx').mpr h⟩
  let R (i S : ZFSet.{u}) : Prop := ∀ y ∈ X', y ∈ S ↔ ∃ x ∈ apply D i, apply j x = y
  have hR : Definable2 V R := by unfold R; zfdef
  have hDs {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega.{u}) : apply D i ⊆ X :=
    ((mem_powersetIn hX).mp (apply_mem_codomain hDf hi)).2
  obtain ⟨D', hD', hDf', hDR⟩ := exists_selector_of_definable hw (powersetIn_mem hX') hR
    fun i hi ↦ ⟨im (apply D i), (mem_powersetIn hX').mpr
      ⟨him (apply_mem hDV (trans hw hi)), ZFSet.sep_subset⟩, fun y hy ↦
        ZFSet.mem_sep.trans (and_iff_right hy)⟩
  have hDe {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega.{u}) : apply D' i = im (apply D i) := by
    have hs' := ((mem_powersetIn hX').mp (apply_mem_codomain hDf' hi)).2
    refine ZFSet.ext fun y ↦ ⟨fun hy ↦ ZFSet.mem_sep.mpr ⟨hs' hy, (hDR i hi y (hs' hy)).mp hy⟩,
      fun hy ↦ ?_⟩
    obtain ⟨hy, hx⟩ := ZFSet.mem_sep.mp hy
    exact (hDR i hi y hy).mpr hx
  refine ⟨im U, (mem_powersetIn hX').mpr ⟨him hUV, ZFSet.sep_subset⟩, D',
    (mem_funsIn hw (powersetIn_mem hX')).mpr ⟨hD', hDf'⟩, hopen hUs h1, fun i hi ↦ ?_,
    fun y hy hall ↦ ?_⟩
  · rw [hDe hi]
    exact ⟨hopen (hDs hi) (h2 i hi).1, hdense (hDs hi) (h2 i hi).2⟩
  obtain ⟨x, hx, rfl⟩ := hs y hy
  rw [hmem hUs hx, ← hf x hx]
  exact h3 x hx fun i hi ↦ (hmem (hDs hi) hx).mp (hDe hi ▸ hall i hi)

/-- A bijection between two alphabets carries the tests on powers of one to tests on powers of the
other. -/
private theorem TestsIn.transfer (hI : I ∈ V) (hJ : J ∈ V) (hb : HasBijectionIn V J I)
    (h : TestsIn V J A) : TestsIn V I A := by
  obtain ⟨e, he, hei, hes⟩ := hb
  have hef := hei.1
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hXJ := branches_mem hJ
  have hXI := branches_mem hI
  have hinj {a b : ZFSet.{u}} (ha : a ∈ J) (hb : b ∈ J) (h : apply e a = apply e b) : a = b :=
    hei.2 a ha b hb _ (apply_mem_codomain hef ha) ((pair_mem_iff_eq_apply hef ha).mpr rfl)
      ((pair_mem_iff_eq_apply hef hb).mpr h)
  have hsurj {b : ZFSet.{u}} (hb : b ∈ I) : ∃ a ∈ J, apply e a = b := by
    obtain ⟨a, ha, h⟩ := hes.2 b hb
    exact ⟨a, ha, ((pair_mem_iff_eq_apply hef ha).mp h).symm⟩
  let R (x y : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u}, apply y n = apply e (apply x n)
  have hR : Definable2 V R := by unfold R; zfdef
  obtain ⟨j, hj, hjf, hjR⟩ := exists_selector_of_definable hXJ hXI hR fun x hx ↦ by
    obtain ⟨hxV, hxf⟩ := (mem_branches hJ).mp hx
    obtain ⟨y, hy, hyf, h⟩ := exists_selector_of_definable hw hI
      (P := fun n v ↦ v = apply e (apply x n)) (by zfdef)
      fun n hn ↦ ⟨_, apply_mem_codomain hef (apply_mem_codomain hxf hn), rfl⟩
    exact ⟨y, (mem_branches hI).mpr ⟨hy, hyf⟩, h⟩
  have hval {x n : ZFSet.{u}} (hx : x ∈ branches V J) (hn : n ∈ ZFSet.omega.{u}) : apply x n ∈ J :=
    apply_mem_codomain ((mem_branches hJ).mp hx).2 hn
  have hsame (x) (hx : x ∈ branches V J) (y) (hy : y ∈ branches V J) (n)
      (hn : n ∈ ZFSet.omega.{u}) : Same n (apply j x) (apply j y) ↔ Same n x y := by
    refine forall₂_congr fun i hi ↦ ?_
    have hi := isOrdinal_omega.mem_trans hi hn
    rw [hjR x hx i hi, hjR y hy i hi]
    exact ⟨hinj (hval hx hi) (hval hy hi), fun h ↦ h ▸ rfl⟩
  intro f hf hcont
  obtain ⟨hfV, hff⟩ := (mem_funsIn hXI omegaFunsIn_mem).mp hf
  obtain ⟨f', hf', hff', hfe⟩ := exists_selector_of_definable hXJ omegaFunsIn_mem
    (P := fun x v ↦ v = apply f (apply j x)) (by zfdef)
    fun x hx ↦ ⟨_, apply_mem_codomain hff (apply_mem_codomain hjf hx), rfl⟩
  refine BaireIn.transfer hXI hj hXJ (fun x hx ↦ apply_mem_codomain hjf hx) (fun y hy ↦ ?_) hsame
    hfe (fun x hx y hy he ↦ ?_)
    (h f' ((mem_funsIn hXJ omegaFunsIn_mem).mpr ⟨hf', hff'⟩) fun x hx i hi ↦ ?_)
  · obtain ⟨hyV, hyf⟩ := (mem_branches hI).mp hy
    obtain ⟨x, hx, hxf, h⟩ := exists_selector_of_definable hw hJ
      (P := fun n v ↦ apply e v = apply y n) (by zfdef)
      fun n hn ↦ hsurj (apply_mem_codomain hyf hn)
    have hxb := (mem_branches hJ).mpr ⟨hx, hxf⟩
    exact ⟨x, hxb, isFunc_ext ((mem_branches hI).mp (apply_mem_codomain hjf hxb)).2 hyf
      fun n hn ↦ (hjR x hxb n hn).trans (h n hn)⟩
  · refine isFunc_ext ((mem_branches hJ).mp hx).2 ((mem_branches hJ).mp hy).2 fun n hn ↦
      hinj (hval hx hn) (hval hy hn) ?_
    rw [← hjR x hx n hn, he, hjR y hy n hn]
  · obtain ⟨n, hn, h⟩ := hcont _ (apply_mem_codomain hjf hx) i hi
    refine ⟨n, hn, fun y hy hs ↦ ?_⟩
    rw [hfe x hx, hfe y hy]
    exact h _ (apply_mem_codomain hjf hy) ((hsame x hx y hy n hn).mpr hs)

/-- The tests on powers of ordinals suffice for universal Baireness. -/
theorem universal_of_ordinals (h : ∀ J ∈ V, ZFSet.IsOrdinal J → TestsIn V J A) :
    UniversalIn V A := by
  intro I hI
  obtain ⟨J, hJ, ho, hb⟩ := exists_hasBijectionIn_ordinal hI
  exact (h J hJ ho).transfer hI hJ hb

/-- **Universal Baireness in an extension.** If all decisions of `W` about reals of a generic
extension are correct for `A`, then `A` is universally Baire in the extension. -/
theorem universal_of_correct {W : CTM.{u}} {P : ForcingPoset W.carrier} {G : Set ZFSet.{u}}
    {A₀ : ZFSet.{u}} (hG : IsGeneric P G) (hV : (W.extend P hG).carrier = V)
    (hU : UniversalIn W.carrier A₀) (hA : A ∈ V)
    (hcor : ∀ r ∈ omegaFunsIn V, ∀ side, Decided W.carrier A₀ r side → (r ∈ A ↔ side)) :
    UniversalIn V A := by
  refine universal_of_ordinals fun I hI ho f hf hcont ↦ ?_
  have hIW : I ∈ W.carrier := by
    subst hV
    exact (isOrdinal_mem_genericExtension_iff hG ho).mp hI
  obtain ⟨T₀, hT₀, hread⟩ := hcont.digits hI hf
  obtain ⟨z, hz, hd⟩ := extension_decisions (Q := prefixPoset hIW) (Q' := prefixPoset hI) hG hV
    rfl rfl hU hcor hT₀
  obtain ⟨θ, ht, hr, hw, hθ⟩ := exists_regular_uncountable_cardinal_with
    (insert_mem hI (singleton_mem hz))
  have hs : HThetaSize V θ := ⟨ht, hr, hw⟩
  obtain ⟨hfv, hff⟩ := (mem_funsIn (branches_mem hI) omegaFunsIn_mem).mp hf
  refine baire_of_generic_decisions hs (hs.down hθ (ZFSet.mem_insert _ _)) (singleton_mem hz)
    (fun _ h ↦ hs.down hθ (ZFSet.mem_insert_of_mem _ h)) (isCountableIn_singleton hz) hfv hA
    fun s hseq ↦ ?_
  obtain ⟨t, ht, hle, side, hside⟩ := hd s hseq
  exact ⟨t, ht, ((prefixPoset_le hI).mp hle).2.2, side, fun N hn hbN hs y hy hty hg ↦
    hside θ N hn (hbN (ZFSet.mem_singleton.mpr rfl)) hs _ hg ⟨ht, hty⟩ _
      (apply_mem_codomain hff hy) (hread y hy)⟩

assert_standard_axioms universal_of_correct

end TopologyByExample.Forcing.UniversalBaire
