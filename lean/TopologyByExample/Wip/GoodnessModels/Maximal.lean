/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GoodnessModels.Internal
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Maximal sets for a family of finite sets in a transitive model

Let `F` be a family of finite subsets of `C` in a transitive model of ZFC. Every subset of `C` in
the model whose finite subsets belong to `F` is contained in a maximal such set in the model. The
maximal set is built by recursion along an enumeration of `C`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit

variable {N : Set ZFSet.{u}} [TransitiveModel N] {C F v : ZFSet.{u}}

/-- Let `F` be a family of finite subsets of `C`. If all finite subsets of `v` belong to `F`, then
`v` is contained in a set `w` in the model with this property which is maximal: for each `c ∈ C`
outside `w` some finite subset of `w ∪ {c}` does not belong to `F`. -/
theorem exists_maximal_finite (hC : C ∈ N) (hF : F ∈ N) (hv : v ∈ N) (hvC : v ⊆ C)
    (hvF : ∀ k ∈ fins C, k ⊆ v → k ∈ F) :
    ∃ w ∈ N, w ⊆ C ∧ v ⊆ w ∧ (∀ k ∈ fins C, k ⊆ w → k ∈ F) ∧
      ∀ c ∈ C, c ∉ w → ∃ k ∈ fins C, k ∉ F ∧ ∀ x ∈ k, x ∈ w ∨ x = c := by
  classical
  have h2 : zfNat.{u} 2 ∈ N := trans omega_mem (zfNat_mem_omega 2)
  have h1 : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by simpa using zfNat_injective h
  obtain ⟨θ, hθ, hθo, f, hf, hff, hfs⟩ := TransitiveModel.choice hC
  have hfi := isFunction_of_isFunc hff
  have hK : fins C ∈ N := fins_mem hC
  let Ok (α r : ZFSet.{u}) : Prop := ∀ k ∈ fins C, (∀ c ∈ k, c ∈ v ∨ ZFSet.pair α c ∈ f ∨
    ∃ β ∈ α, ZFSet.pair β (zfNat 1) ∈ r ∧ ZFSet.pair β c ∈ f) → k ∈ F
  have hR : Definable3 N fun α r y ↦ Ok α r ↔ y = zfNat 1 := by tvdef
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable hθ hθo h2 h02 hR
  have hTi := isFunction_of_isFunc hTf
  have hTR (α : ZFSet.{u}) (hα : α ∈ θ) :
      Ok α (restrict T α) ↔ ZFSet.pair α (zfNat 1) ∈ T := by
    have hp := pair_apply_mem hTi ((dom_eq_of_isFunc hTf).symm ▸ hα)
    refine (hTs α hα ?_).trans ⟨fun h ↦ h ▸ hp, apply_eq_of_mem hTi⟩
    by_cases h : Ok α (restrict T α)
    · exact ⟨_, h12, by simp [h]⟩
    · exact ⟨_, h02, by simp [h, h01]⟩
  let w := ZFSet.sep (fun c ↦ c ∈ v ∨ ∃ β ∈ θ, ZFSet.pair β (zfNat 1) ∈ T ∧ ZFSet.pair β c ∈ f) C
  have hw : w ∈ N := sep_mem_of_definable (by tvdef) hC
  have hwm {c : ZFSet.{u}} : c ∈ w ↔ c ∈ C ∧ (c ∈ v ∨ ∃ β ∈ θ, ZFSet.pair β (zfNat 1) ∈ T ∧
    ZFSet.pair β c ∈ f) := ZFSet.mem_sep
  refine ⟨w, hw, ZFSet.sep_subset, fun c hc ↦ hwm.mpr ⟨hvC hc, .inl hc⟩, fun k hk hkw ↦ ?_,
    fun c hc hcw ↦ ?_⟩
  · -- the last new element of a finite subset
    by_cases hkv : k ⊆ v
    · exact hvF k hk hkv
    have hkf := (mem_fins.mp hk).2
    have hex (c : ZFSet.{u}) : ∃ β, c ∈ k → c ∉ v → β ∈ θ ∧ ZFSet.pair β (zfNat 1) ∈ T ∧
        ZFSet.pair β c ∈ f := by
      by_cases hc : c ∈ k ∧ c ∉ v
      · obtain ⟨β, h⟩ := (hwm.mp (hkw hc.1)).2.resolve_left hc.2
        exact ⟨β, fun _ _ ↦ h⟩
      · exact ⟨∅, fun h h' ↦ (hc ⟨h, h'⟩).elim⟩
    choose b hb using hex
    obtain ⟨c₀, hc₀, hc₀v⟩ : ∃ c ∈ k, c ∉ v := by
      by_contra! h
      exact hkv fun x hx ↦ h x hx
    obtain ⟨c, hc, hmax⟩ := (hkf.toFinset.filter (· ∉ v)).exists_max_image
      (fun c ↦ ZFSet.rank (b c)) ⟨c₀, Finset.mem_filter.mpr ⟨hkf.mem_toFinset.mpr hc₀, hc₀v⟩⟩
    obtain ⟨hck, hcv⟩ := Finset.mem_filter.mp hc
    rw [Set.Finite.mem_toFinset] at hck
    obtain ⟨hbθ, hbT, -⟩ := hb c hck hcv
    refine (hTR _ hbθ).mpr hbT k hk fun x hx ↦ or_iff_not_imp_left.mpr fun hxv ↦ ?_
    obtain ⟨hxθ, hxT, hxf⟩ := hb x hx hxv
    rcases (hθo.mem hxθ).mem_trichotomous (hθo.mem hbθ) with h | h | h
    · exact .inr ⟨_, h, pair_mem_restrict.mpr ⟨hxT, h⟩, hxf⟩
    · exact .inl (h ▸ hxf)
    · exact ((ZFSet.rank_lt_of_mem h).not_ge (hmax x (Finset.mem_filter.mpr
        ⟨hkf.mem_toFinset.mpr hx, hxv⟩))).elim
  · obtain ⟨α, hα, hαc⟩ := hfs c hc
    have hn : ¬ Ok α (restrict T α) := fun h ↦
      hcw (hwm.mpr ⟨hc, .inr ⟨α, hα, (hTR α hα).mp h, hαc⟩⟩)
    simp only [Ok] at hn
    push Not at hn
    obtain ⟨k, hk, h, hkF⟩ := hn
    refine ⟨k, hk, hkF, fun x hx ↦ ?_⟩
    have hxC := (mem_fins.mp hk).1 hx
    rcases h x hx with h | h | ⟨β, hβ, h, h'⟩
    · exact .inl (hwm.mpr ⟨hxC, .inl h⟩)
    · exact .inr (hfi.2 _ _ _ h hαc)
    · exact .inl (hwm.mpr ⟨hxC, .inr ⟨β, hθo.isTransitive.mem_trans hβ hα,
        (pair_mem_restrict.mp h).1, h'⟩⟩)

end TopologyByExample.GoodnessModels
