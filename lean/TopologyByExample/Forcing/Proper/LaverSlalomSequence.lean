/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.LaverSlalom
public import TopologyByExample.Forcing.Proper.LaverSlalomRequirements

/-!
# Slalom localization in one Laver forcing

For an internal sequence of names with finite ground-model bounds, localize
each name to a finite set of the prescribed size. The widths may be any
positive sequence tending to infinity in the ground model. Both the slalom
and the single condition forcing all the assertions belong to that model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T τ A w : ZFSet.{u}}

private def isEntry (M : Set ZFSet.{u}) [TransitiveModel M] (τ A w j q B : ZFSet.{u}) : Prop :=
  (∃ a ∈ M, ZFSet.pair j a ∈ A ∧ B ⊆ a) ∧
  (∃ b ∈ M, ZFSet.pair j b ∈ w ∧ HasInjectionIn M B b) ∧
  ∃ x ∈ M, ZFSet.pair j x ∈ τ ∧ ∃ c ∈ M, c = check (laverPoset M).one B ∧
    ForcesMem (laverPoset M) q x c

private theorem definable3_isEntry (hτ : τ ∈ M) (hA : A ∈ M) (hw : w ∈ M) :
    Definable3 M (isEntry M τ A w) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h₁ := DefinablePred.ex (((Delta0Pred.pair_mem_const ht he hA 1 0).and
    (Delta0Pred.subset ht he 3 0)).toDefinable)
  have h₂ := DefinablePred.ex ((Delta0Pred.pair_mem_const ht he hw 1 0).toDefinable.and
    (DefinablePred.ex (Delta0Pred.isInjection ht he 4 1 0).toDefinable))
  have h₃ := DefinablePred.ex ((Delta0Pred.pair_mem_const ht he hτ 1 0).toDefinable.and
    (DefinablePred.ex (((definable2_check (laverPoset M).one_mem).reindex
      (fun | 0 => 4 | _ => 0)).and
      ((definable3_forcesMem (laverPoset M)).reindex (fun | 0 => 3 | 1 => 1 | _ => 0)))))
  exact h₁.and (h₂.and h₃)

private theorem isEntry_iff (hτ : τ ∈ M) (hfτ : IsFunction τ) (hdτ : dom τ = ZFSet.omega)
    (hA : A ∈ M) (hfA : IsFunction A) (hdA : dom A = ZFSet.omega)
    (hw : w ∈ M) (hfw : ZFSet.IsFunc ZFSet.omega ZFSet.omega w)
    {B j q : ZFSet.{u}} (hB : B ∈ M) (hj : j ∈ ZFSet.omega) :
    isEntry M τ A w j q B ↔ B ⊆ apply A j ∧ HasInjectionIn M B (apply w j) ∧
      ForcesMem (laverPoset M) q (apply τ j) (check (laverPoset M).one B) := by
  have hjM := TransitiveModel.trans (TransitiveModel.omega_mem (M := M)) hj
  constructor
  · rintro ⟨⟨a, _, hja, hsub⟩, ⟨b, _, hjb, hi⟩, x, _, hjx, _, _, rfl, hf⟩
    rw [apply_eq_of_mem hfA hja, apply_eq_of_mem (isFunction_of_isFunc hfw) hjb,
      apply_eq_of_mem hfτ hjx]
    exact ⟨hsub, hi, hf⟩
  rintro ⟨hsub, hi, hf⟩
  exact ⟨⟨_, apply_mem hA hjM, pair_apply_mem hfA (hdA.symm ▸ hj), hsub⟩,
    ⟨_, apply_mem hw hjM, pair_apply_mem (isFunction_of_isFunc hfw)
      ((dom_eq_of_isFunc hfw).symm ▸ hj), hi⟩,
    _, apply_mem hτ hjM, pair_apply_mem hfτ (hdτ.symm ▸ hj),
    _, check_mem (laverPoset M).one_mem hB, rfl, hf⟩

/-- **The Laver property for one Laver forcing.** Given a sequence of finite-valued
names, and any positive widths tending to infinity, one stronger condition forces
all the names into the corresponding entries of a single ground-model slalom. -/
theorem laver_localize_sequence (hT : IsLaverTree M T)
    (hτ : τ ∈ M) (hfτ : IsFunction τ) (hdτ : dom τ = ZFSet.omega)
    (hA : A ∈ M) (hfA : IsFunction A) (hdA : dom A = ZFSet.omega)
    (hw : w ∈ M) (hfw : ZFSet.IsFunc ZFSet.omega ZFSet.omega w)
    (hpos : ∀ j ∈ ZFSet.omega, ∅ ∈ apply w j)
    (hdiv : ∀ b ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, m ⊆ j → b ⊆ apply w j)
    (ha : ∀ j ∈ ZFSet.omega, IsFiniteIn M (apply A j))
    (h : ∀ j ∈ ZFSet.omega, ForcesMem (laverPoset M) T (apply τ j)
      (check (laverPoset M).one (apply A j))) :
    ∃ S B, (laverPoset M).Le S T ∧ B ∈ M ∧ IsFunction B ∧ dom B = ZFSet.omega ∧
      ∀ j ∈ ZFSet.omega, apply B j ⊆ apply A j ∧ HasInjectionIn M (apply B j) (apply w j) ∧
        ForcesMem (laverPoset M) S (apply τ j) (check (laverPoset M).one (apply B j)) := by
  have ht := TransitiveModel.trans (M := M)
  have hω : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let U := TransitiveModel.powersetIn M (ZFSet.sUnion (ran A))
  have hU : U ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.sUnion_mem (ran_mem hA))
  have hdef := definable3_isEntry hτ hA hw
  let P (j q : ZFSet.{u}) := ∃ B ∈ U, isEntry M τ A w j q B
  have hP : Definable2 M P :=
    DefinablePred.bex_const ht hU (hdef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))
  have he (B) (hb : B ∈ U) (j) (hj : j ∈ ZFSet.omega) (q) :=
    isEntry_iff hτ hfτ hdτ hA hfA hdA hw hfw (q := q) (ht hU hb) hj
  have hmono (j) (hj : j ∈ ZFSet.omega) (p q) (hle : (laverPoset M).Le q p)
      (hp : P j p) : P j q := by
    obtain ⟨B, hb, hx⟩ := hp
    obtain ⟨hs, hi, hf⟩ := (he B hb j hj p).mp hx
    exact ⟨B, hb, (he B hb j hj q).mpr ⟨hs, hi, hf.mono hle⟩⟩
  have hlevel (n : ℕ) (j) (hj : j ∈ ZFSet.omega)
      (hb : zfNat (laverWidth n) ⊆ apply w j) (p) (hp : (laverPoset M).Le p T) :
      ∃ q, LaverLeAt M (zfNat n) q p ∧ P j q := by
    obtain ⟨q, B, hq, hB, hsub, hinj, hf⟩ := laver_localize (laverPoset_le_iff.mp hp).1 n
      (apply_mem hτ (ht hω hj)) (apply_mem hA (ht hω hj)) (ha j hj) ((h j hj).mono hp)
    have hBU : B ∈ U := (TransitiveModel.mem_powersetIn
      (TransitiveModel.sUnion_mem (ran_mem hA))).mpr ⟨hB, fun _ hx ↦
        ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem hfA (hdA.symm ▸ hj)⟩, hsub hx⟩⟩
    have hbM := ht hω (zfNat_mem_omega (laverWidth n))
    exact ⟨q, hq, B, hBU, (he B hBU j hj q).mpr ⟨hsub,
      hasInjectionIn_trans hB hbM (apply_mem hw (ht hω hj)) hinj
        (hasInjectionIn_of_subset hbM hb), hf⟩⟩
  have h₀ (j) (hj : j ∈ ZFSet.omega) : zfNat (laverWidth 0) ⊆ apply w j := by
    intro x hx
    change x ∈ insert (∅ : ZFSet.{u}) ∅ at hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact hpos j hj
    exact (ZFSet.notMem_empty _ hx).elim
  obtain ⟨S, hs, hsP⟩ := laver_fusion_meet hT hP hmono
    (fun j hj ↦ hlevel 0 j hj (h₀ j hj)) fun n ↦ by
      obtain ⟨m, hm, hlarge⟩ := hdiv _ (zfNat_mem_omega (laverWidth n))
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨k, fun j hj ↦ hlevel n _ (zfNat_mem_omega j)
        (hlarge _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj))⟩
  have hQ : Definable2 M (fun j B ↦ isEntry M τ A w j S B) :=
    (hdef.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec (laverPoset_le_iff.mp hs).1.1
  obtain ⟨B, hb, hfb, hb'⟩ := exists_selector_of_definable hω hU hQ hsP
  exact ⟨S, B, hs, hb, isFunction_of_isFunc hfb, dom_eq_of_isFunc hfb,
    fun j hj ↦ (he _ (apply_mem_codomain hfb hj) j hj S).mp (hb' j hj)⟩

end TopologyByExample.Forcing
