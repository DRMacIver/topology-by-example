/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.OpenColouring.BadSlices
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Tree codes for `σ`-`K₁`-homogeneous sets of reals

A cover of a set `X` of reals by countably many `K₁`-homogeneous sets is coded by the set `T` of
pairs `(n, s)` such that the finite sequence `s` is an initial part of a member of the `n`-th
piece. Whether `T` is such a code, and whether it covers a real, are bounded statements about
`T`, the real and the basis of the open colouring, so they do not depend on the model.

* `OCATreeK1 T B`: two incompatible sequences on one level of `T` do not extend a pair of `B`.
* `OCATreeCov T x`: some level of `T` contains all initial parts of `x`.
* `exists_treeCode_of_sigmaK1HomIn`, `sigmaK1HomIn_of_treeCode`: a set of reals in a transitive
  model is `σ`-`K₁`-homogeneous there if and only if some code in the model covers its members.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OCAZFC

open TransitiveModel

/-- Two incompatible sequences on the same level of `T` do not extend a pair in `B`. -/
def OCATreeK1 (T B : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ t ∈ finSeqs ZFSet.omega.{u},
    ZFSet.pair n s ∈ T → ZFSet.pair n t ∈ T → ¬ s ⊆ t → ¬ t ⊆ s → ¬ OCAOpenPair B s t

/-- Some level of `T` contains all finite initial parts of `x`. -/
def OCATreeCov (T x : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega.{u}, ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → ZFSet.pair n s ∈ T

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X B : ZFSet.{u}}

/-- A `σ`-`K₁`-homogeneous set of reals has a tree code in the model. -/
theorem exists_treeCode_of_sigmaK1HomIn (hXN : X ∈ N) (hX : X ⊆ omegaFunsIn N)
    (h : OCASigmaK1HomIn N X B) :
    ∃ T ∈ N, T ⊆ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) ∧ OCATreeK1 T B ∧
      ∀ x ∈ X, OCATreeCov T x := by
  obtain ⟨C, hC, hCf, hcov, hhom⟩ := h
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS := finSeqs_mem_of_mem hW
  let P (n s : ZFSet.{u}) := ∃ y ∈ N, ZFSet.pair n y ∈ C ∧ ∃ x ∈ y, s ⊆ x
  have hd : Definable2 N P := by zfdef
  have hfun := isFunction_of_isFunc hCf
  let T := ZFSet.pairSep P ZFSet.omega (finSeqs ZFSet.omega)
  have hmem (n s) : ZFSet.pair n s ∈ T ↔ n ∈ ZFSet.omega.{u} ∧ s ∈ finSeqs ZFSet.omega.{u} ∧
        ∃ x ∈ apply C n, s ⊆ x := by
    constructor
    · intro hp
      obtain ⟨n', hn, s', hs, he, y, -, hy, x, hx, hsx⟩ := ZFSet.mem_pairSep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, hs, x, (apply_eq_of_mem hfun hy).symm ▸ hx, hsx⟩
    · rintro ⟨hn, hs, x, hx, hsx⟩
      have hp := pair_apply_mem hfun ((dom_eq_of_isFunc hCf).symm ▸ hn)
      exact ZFSet.mem_pairSep.mpr ⟨n, hn, s, hs, rfl, _,
        oca_snd_mem_of_pair_mem (trans hC hp), hp, x, hx, hsx⟩
  refine ⟨T, pairSep_mem hd hW hFS, fun p hp ↦ ?_, fun n hn s hs t ht hns hnt h₁ h₂ ho ↦ ?_,
    fun x hx ↦ ?_⟩
  · obtain ⟨n, hn, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩
  · obtain ⟨-, -, x, hx, hsx⟩ := (hmem _ _).mp hns
    obtain ⟨-, -, y, hy, hty⟩ := (hmem _ _).mp hnt
    by_cases hxy : x = y
    · subst hxy
      have hxX := ((mem_powersetIn hXN).mp (apply_mem_codomain hCf hn)).2 hx
      exact (oca_finSeq_comparable (mem_omegaFunsIn.mp (hX hxX)).2 hs ht hsx hty).elim h₁ h₂
    · obtain ⟨s', hs', t', ht', hB, hss, htt⟩ := ho
      exact hhom n hn x hx y hy hxy
        ⟨s', hs', t', ht', hB, fun _ h ↦ hsx (hss h), fun _ h ↦ hty (htt h)⟩
  · obtain ⟨n, hn, hxn⟩ := hcov x hx
    exact ⟨n, hn, fun s hs hsx ↦ (hmem _ _).mpr ⟨hn, hs, x, hxn, hsx⟩⟩

/-- Two different reals have incompatible initial parts extending any two given ones. -/
theorem exists_incompatible_parts {x y s t : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} x)
    (hy : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} y) (hxy : x ≠ y)
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hsx : s ⊆ x) (hty : t ⊆ y) :
    ∃ s' ∈ finSeqs ZFSet.omega.{u}, ∃ t' ∈ finSeqs ZFSet.omega.{u},
      s ⊆ s' ∧ s' ⊆ x ∧ t ⊆ t' ∧ t' ⊆ y ∧ ¬ s' ⊆ t' ∧ ¬ t' ⊆ s' := by
  obtain ⟨a, ha, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨b, hb, htf⟩ := mem_finSeqs.mp ht
  obtain ⟨k, hk, v, w, hv, hw, hvw⟩ : ∃ k ∈ ZFSet.omega.{u}, ∃ v w, ZFSet.pair k v ∈ x ∧
      ZFSet.pair k w ∈ y ∧ v ≠ w := by
    by_contra hno
    push Not at hno
    refine hxy (ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩)
    · obtain ⟨k, hk, v, -, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hp)
      obtain ⟨w, hw, -⟩ := hy.2 k hk
      exact hno k hk v w hp hw ▸ hw
    · obtain ⟨k, hk, w, -, rfl⟩ := ZFSet.mem_prod.mp (hy.1 hp)
      obtain ⟨v, hv, -⟩ := hx.2 k hk
      exact hno k hk v w hv hp ▸ hv
  have hl := isLimitOrdinal_omega.{u}
  let L := (a ∪ b) ∪ insert k k
  have hL : L ∈ ZFSet.omega.{u} := union_mem_of_isOrdinal hl.1
    (union_mem_of_isOrdinal hl.1 ha hb) (hl.2.2 k hk)
  have hkL : k ∈ L := ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_insert _ _))
  obtain ⟨hs', -, hsx', hs''⟩ := oca_restrict_omega hx hL
  obtain ⟨ht', -, hty', ht''⟩ := oca_restrict_omega hy hL
  refine ⟨_, hs', _, ht', hs'' s hs hsx ?_, hsx', ht'' t ht hty ?_, hty', fun h ↦ ?_,
    fun h ↦ ?_⟩
  · rw [dom_eq_of_isFunc hsf]
    exact fun _ h ↦ ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl h)))
  · rw [dom_eq_of_isFunc htf]
    exact fun _ h ↦ ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr h)))
  · exact hvw ((isFunction_of_isFunc hy).2 k _ _
      (hty' (h (pair_mem_restrict.mpr ⟨hv, hkL⟩))) hw)
  · exact hvw ((isFunction_of_isFunc hx).2 k _ _ hv
      (hsx' (h (pair_mem_restrict.mpr ⟨hw, hkL⟩))))

/-- A code in the model covering all members of `X` makes `X` `σ`-`K₁`-homogeneous there. -/
theorem sigmaK1HomIn_of_treeCode (hXN : X ∈ N) (hX : X ⊆ omegaFunsIn N) {T : ZFSet.{u}}
    (hT : T ∈ N) (h₁ : OCATreeK1 T B) (hcov : ∀ x ∈ X, OCATreeCov T x) :
    OCASigmaK1HomIn N X B := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS := finSeqs_mem_of_mem hW
  have hd : Definable2 N (fun n A ↦ ∀ x ∈ X, x ∈ A ↔
      ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → ZFSet.pair n s ∈ T) := by zfdef
  obtain ⟨C, hC, hCf, hCs⟩ := exists_selector_of_definable hW (powersetIn_mem hXN) hd
    (fun n hn ↦ by
      have hnN := trans hW hn
      have hd' : Definable1 N (fun x ↦
        ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → ZFSet.pair n s ∈ T) := by zfdef
      exact ⟨_, (mem_powersetIn hXN).mpr ⟨sep_mem_of_definable hd' hXN, ZFSet.sep_subset⟩,
        fun x hx ↦ by rw [ZFSet.mem_sep, and_iff_right hx]⟩)
  have hsub (n) (hn : n ∈ ZFSet.omega.{u}) {x} (hx : x ∈ apply C n) : x ∈ X :=
    ((mem_powersetIn hXN).mp (apply_mem_codomain hCf hn)).2 hx
  refine ⟨C, hC, hCf, fun x hx ↦ ?_, fun n hn x hx y hy hxy ho ↦ ?_⟩
  · obtain ⟨n, hn, h⟩ := hcov x hx
    exact ⟨n, hn, (hCs n hn x hx).mpr h⟩
  · have hxX := hsub n hn hx
    have hyX := hsub n hn hy
    obtain ⟨s, hs, t, ht, hB, hsx, hty⟩ := ho
    obtain ⟨s', hs', t', ht', hss, hsx', htt, hty', h₂, h₃⟩ := exists_incompatible_parts
      (mem_omegaFunsIn.mp (hX hxX)).2 (mem_omegaFunsIn.mp (hX hyX)).2 hxy hs ht hsx hty
    exact h₁ n hn s' hs' t' ht' ((hCs n hn x hxX).mp hx s' hs' hsx')
      ((hCs n hn y hyX).mp hy t' ht' hty') h₂ h₃ ⟨s, hs, t, ht, hB, hss, htt⟩

end TopologyByExample.Forcing.OCAZFC
