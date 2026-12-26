/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Book
public import TopologyByExample.Forcing.FilterLaver.Poset
import all TopologyByExample.Forcing.HechlerQSet.Poset
import all TopologyByExample.Forcing.FilterLaver.Internal

/-!
# The first-order property of the filter-Laver iterands

A relation `R` on `ω₁` fits a family `S` of `ℵ₁` sets of natural numbers if the family is sequential
and `R` is a copy of its filter-Laver poset, or if the family is not sequential and `R` is a copy
of Hechler forcing. This is a first-order property of the pair. Under the continuum hypothesis
there is such a relation for each family. All these posets are σ-centred.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver

open TransitiveModel Hechler Avoid

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R S O : ZFSet.{u}}

/-- The relation `R` is a copy of the filter-Laver poset of the family `S`, if this family is
sequential, and a copy of Hechler forcing otherwise. -/
@[expose] def Fits (N : Set ZFSet.{u}) [TransitiveModel N] (R S O : ZFSet.{u}) : Prop :=
  (IsSequentialIn N O S ∧ ∃ e ∈ N, Avoid.IsCopy (null N O S) R O e) ∨
    (¬ IsSequentialIn N O S ∧ ∃ e ∈ N, Hechler.IsCopy N R O e)

private def Raw (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ SeqAt T w (ρ 2) (ρ 1) ∧
    ∃ F ∈ T, (∀ φ ∈ T, φ ∈ F ↔ (∀ z ∈ φ, ∃ u ∈ ρ 3, ∃ k ∈ w, z = ZFSet.pair u k) ∧
      ∀ u ∈ ρ 3, ¬ PosAt w (ρ 2) (ρ 1) fun k ↦ ZFSet.pair u k ∈ φ) ∧
    ∃ e ∈ T, CopyRaw F (ρ 0) (ρ 2) e (ρ 3) w

private theorem pureFormula_raw : PureFormula Raw.{u} := by
  -- the new variables are `w`, `F`, `e`
  have h1 := ((PureDelta0.mem.{u} 0 1).iff ((PureDelta0.ball 0 (PureDelta0.bex 7
    (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))).and
      (PureDelta0.ball 6 (posAt_pair 3 6 5 0 1).not))).toPureFormula.all
  have h2 := (delta0_copyRaw.{u} 1 3 5 0 6 2).toPureFormula.ex
  exact PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    ((seqAt_def 0 3 2).and (PureFormula.ex (h1.and h2))))

private theorem raw_iff (hO : O ∈ N) (hS : S ∈ N) : Raw N (Avoid.env R S O FS) ↔
    IsSequentialIn N O S ∧ ∃ e ∈ N, Avoid.IsCopy (null N O S) R O e := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hF {φ : ZFSet.{u}} (hφ : φ ∈ N) : φ ∈ null N O S ↔
      (∀ z ∈ φ, ∃ u ∈ FS.{u}, ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair u k) ∧
      ∀ u ∈ FS.{u}, ¬ PosAt ZFSet.omega O S fun k ↦ ZFSet.pair u k ∈ φ := by
    rw [mem_null, and_iff_right hφ]
    exact and_congr_left fun _ ↦ forall₂_congr fun z _ ↦ ZFSet.mem_prod
  constructor
  · rintro ⟨_, -, rfl, hs, F, hFN, hFF, e, heN, hc⟩
    obtain rfl : F = null N O S := ZFSet.ext fun x ↦
      ⟨fun hx ↦ (hF (trans hFN hx)).mpr ((hFF x (trans hFN hx)).mp hx),
        fun hx ↦ (hFF x (trans (null_mem hO hS) hx)).mpr ((hF (trans (null_mem hO hS) hx)).mp hx)⟩
    exact ⟨seqAt_iff.mp hs, e, heN, copyRaw_iff.mp hc⟩
  · rintro ⟨hs, e, he, hc⟩
    exact ⟨_, hw, rfl, seqAt_iff.mpr hs, _, null_mem hO hS, fun φ hφ ↦ hF hφ, e, he,
      copyRaw_iff.mpr hc⟩

/-- The property is first-order. -/
theorem exists_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (R S O : ZFSet.{u}), S ∈ N → O ∈ N →
      (Φ N (Avoid.env R S O FS) ↔ Fits N R S O) := by
  obtain ⟨Φ, hΦ, h⟩ := Hechler.exists_property.{u}
  have h1 : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ ∃ w ∈ T, w = ZFSet.omega ∧
      SeqAt T w (ρ 2) (ρ 1)) :=
    PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and (seqAt_def 0 3 2))
  refine ⟨_, pureFormula_raw.or (h1.not.and (hΦ.reindex (fun | 0 => 0 | 1 => 2 | _ => 3))),
    fun N _ R S O hS hO ↦ ?_⟩
  have he : Avoid.env R S O FS ∘ (fun | 0 => 0 | 1 => 2 | _ => 3 : ℕ → ℕ) = FSBook.env R O FS := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | _ + 2 => rfl
  have h2 : (∃ w ∈ N, w = ZFSet.omega ∧ SeqAt N w (Avoid.env R S O FS 2) (Avoid.env R S O FS 1)) ↔
      IsSequentialIn N O S :=
    ⟨fun ⟨_, _, hw, h⟩ ↦ seqAt_iff.mp (hw ▸ h), fun h ↦ ⟨_, omega_mem, rfl, seqAt_iff.mpr h⟩⟩
  exact or_congr (raw_iff hO hS) (and_congr (not_congr h2) (he ▸ h N R O))

/-- Under the continuum hypothesis there is a relation that fits a given family. -/
theorem exists_fits (hCH : CHIn N) (hS : S ∈ N) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ Fits N R S (aleph1In N) := by
  by_cases hs : IsSequentialIn N (aleph1In N) S
  · obtain ⟨R, hR, hRs, h⟩ := exists_isCopy hCH aleph1In_mem hS
      ⟨∅, omega_subset_aleph1In (M := N) ZFSet.omega_zero⟩
    exact ⟨R, hR, hRs, .inl ⟨hs, h⟩⟩
  · obtain ⟨R, hR, hRs, h⟩ := Hechler.exists_isCopy hCH
    exact ⟨R, hR, hRs, .inr ⟨hs, h⟩⟩

namespace Fits

/-- A relation that fits a family is a preorder with largest element `∅`. -/
theorem preorder (h : Fits N R S O) (h0 : ∅ ∈ O) (hRO : R ⊆ ZFSet.prod O O) :
    (∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R) ∧
      ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  have ht {ξ η ζ : ZFSet.{u}} (h1 : ZFSet.pair ξ η ∈ R) (h2 : ZFSet.pair η ζ ∈ R) :
      ξ ∈ O ∧ η ∈ O ∧ ζ ∈ O :=
    ⟨(ZFSet.pair_mem_prod.mp (hRO h1)).1, ZFSet.pair_mem_prod.mp (hRO h2)⟩
  rcases h with ⟨-, e, -, h⟩ | ⟨-, e, -, h⟩
  · exact ⟨fun ξ hξ ↦ h.refl hξ, fun ξ hξ ↦ h.le_zero hξ, fun ξ η ζ h1 h2 ↦
      let ⟨a, b, c⟩ := ht h1 h2; h.trans a b c h1 h2⟩
  · exact ⟨fun ξ hξ ↦ h.refl hξ, fun ξ hξ ↦ h.le_zero h0 hξ, fun ξ η ζ h1 h2 ↦
      let ⟨a, b, c⟩ := ht h1 h2; h.trans a b c h1 h2⟩

/-- A poset that fits a family is σ-centred. -/
theorem isSigmaCentredIn (h : Fits N R S O) (hS : S ∈ N) (h0 : ∅ ∈ O) {P : ForcingPoset N}
    (hP : P.P = O) (hR : P.le = R) : IsSigmaCentredIn N P := by
  rcases h with ⟨hs, e, he, h⟩ | ⟨-, e, he, h⟩
  · exact isSigmaCentredIn_of_copy h hs (hP ▸ P.P_mem) hS ⟨∅, h0⟩ hP hR he
  · exact h.isSigmaCentredIn hP hR he

end Fits

end TopologyByExample.Forcing.FilterLaver
