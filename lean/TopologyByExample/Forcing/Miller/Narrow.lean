/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Antichain
public import TopologyByExample.Forcing.Miller.Colours
public import TopologyByExample.Forcing.Proper.LaverSlalomFinite

/-!
# Finite-colour thinning of Miller antichains

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {T A B : ZFSet.{u}}

theorem PureDelta0.millerSubtree (T v S : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ S = TopologyByExample.Forcing.millerSubtree (ρ T) (ρ v)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ S ⊆ ρ T ∧
      ∀ x ∈ ρ T, x ∈ ρ S ↔ x ⊆ ρ v ∨ ρ v ⊆ x) :=
    (subset S T).and (ball T ((mem 0 (S + 1)).iff ((subset 0 (v + 1)).or (subset (v + 1) 0))))
  refine h.of_iff fun ρ ↦ ⟨fun ⟨hs, he⟩ ↦ ZFSet.ext fun x ↦ ?_, fun h' ↦ ?_⟩
  · exact ⟨fun hx ↦ ZFSet.mem_sep.mpr ⟨hs hx, (he x (hs hx)).mp hx⟩, fun hx ↦
      (he x (ZFSet.mem_sep.mp hx).1).mpr (ZFSet.mem_sep.mp hx).2⟩
  · rw [h']
    exact ⟨ZFSet.sep_subset, fun _ hx ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2,
      fun h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩⟩⟩

theorem definable_millerConeCompat (hT : T ∈ M) (hB : B ∈ M) :
    Definable1 M (fun v ↦ ∃ a ∈ B, (millerPoset M).Compat (millerSubtree T v) a) := by
  refine (DefinablePred.ex (((PureDelta0.millerSubtree 0 2 1).toDefinablePred.spec hT).and
    (DefinablePred.bex_const trans hB ((millerPoset M).delta0_compat 1 0).toDefinable))).of_iff
      fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverSubtree_mem hT (hρ 0), rfl, h⟩⟩

/-- Preserve the indicated Miller fusion level while reducing a predense
antichain to countably many compatible members of at most
`millerWidth n` colours. -/
theorem miller_narrow_antichain (hT : IsMillerTree M T) (n : ℕ)
    (hA : A ∈ M) (ha : (millerPoset M).IsAntichain A)
    (hd : IsPredenseBelow (millerPoset M) A T)
    {ι : Type*} [Finite ι] (D : ι → ZFSet.{u}) (hD : ∀ i, D i ∈ M)
    (hs : ∀ i, D i ⊆ A) (hcov : ∀ a ∈ A, ∃ i, a ∈ D i) :
    ∃ S, MillerLeAt M (zfNat n) S T ∧
      ∃ C ∈ M, IsCountableIn M C ∧ ∃ f : Fin (millerWidth n) → ι,
        ∀ a ∈ A, (millerPoset M).Compat S a → a ∈ C ∧ ∃ j, a ∈ D (f j) := by
  let P := millerPoset M
  let Q (i v) := ∃ a ∈ D i, P.Compat (millerSubtree T v) a
  have hq : ∀ v ∈ T, ∃ i, Q i v := by
    intro v hv
    obtain ⟨a, hm, hc⟩ := hd _ (millerSubtree_le hT hv)
    obtain ⟨i, hi⟩ := hcov a hm
    exact ⟨i, a, hi, hc⟩
  obtain ⟨f, hf⟩ := miller_choose_colours hT n Q hq
  let B := ZFSet.sUnion (ZFSet.range (D ∘ f))
  have hb : B ∈ M := sUnion_mem (finite_range_mem fun i ↦ hD (f i))
  have hm (a) : a ∈ B ↔ ∃ i, a ∈ D (f i) := by
    simp only [B, ZFSet.mem_sUnion, ZFSet.mem_range, Function.comp_apply]
    exact ⟨fun ⟨_, ⟨i, he⟩, h⟩ ↦ ⟨i, he.symm ▸ h⟩, fun ⟨i, h⟩ ↦ ⟨_, ⟨i, rfl⟩, h⟩⟩
  have hsub : B ⊆ A := by
    intro a ha'
    obtain ⟨i, hi⟩ := (hm a).mp ha'
    exact hs _ hi
  let I := ZFSet.sep (fun v ↦ MillerSite (zfNat n) T v ∧ ∃ i, Q (f i) v) T
  have hi : I ∈ M := by
    refine sep_mem_of_definable ?_ hT.1
    have hn : zfNat n ∈ M := trans omega_mem (zfNat_mem_omega n)
    refine (((DefinablePred.millerSite 0 1 2).spec hn).spec hT.1).and
      ((definable_millerConeCompat hT.1 hb).of_iff fun ρ _ ↦ ?_)
    exact ⟨fun ⟨a, ha', hc⟩ ↦
      let ⟨i, hi⟩ := (hm a).mp ha'
      ⟨i, a, hi, hc⟩, fun ⟨i, a, hi, hc⟩ ↦ ⟨a, (hm a).mpr ⟨i, hi⟩, hc⟩⟩
  have hw : ∀ v ∈ I, ∃ b ∈ B, P.Compat (millerSubtree T v) b := by
    intro v hv
    obtain ⟨_, _, i, b, hi, hc⟩ := ZFSet.mem_sep.mp hv
    exact ⟨b, (hm b).mpr ⟨i, hi⟩, hc⟩
  obtain ⟨S, hl, hc, hsmall⟩ := hf.thin hT (zfNat_mem_omega n) hi hA ha hb hsub
    (fun v hv _ ↦ hw v hv)
  exact ⟨S, hl, _, miller_compat_mem hl.tree.1 hA, hc, f, fun a hm' hca ↦
    ⟨ZFSet.mem_sep.mpr ⟨hm', hca⟩, (hm a).mp (hsmall a hm' hca)⟩⟩

end TopologyByExample.Forcing
