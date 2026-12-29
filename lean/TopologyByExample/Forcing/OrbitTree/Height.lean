/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTree.Codes
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Souslin.Antichains

/-!
# Numbering tree nodes by height

Each bounded part of the tree is countable. At each level take an injection into a
tail of `ω₁` above the labels already used, and retain only its values on that level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitTree

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T c e γ : ZFSet.{u}}

private theorem tail_injection (h : Codes V T c e) (hγ : γ ∈ aleph1In V) :
    ∃ f ∈ V, IsInjection T (aleph1In V) f ∧ ∀ t ∈ T, γ ∈ apply f t := by
  let U := ZFSet.sep (fun i ↦ γ ∈ i) (aleph1In V)
  have hw := aleph1In_mem (M := V)
  have hv := trans hw hγ
  have hu : U ∈ V := sep_mem_of_definable (by zfdef) hw
  have hn : ¬ IsCountableIn V U := by
    intro hc
    obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hu ZFSet.sep_subset hc
    obtain ⟨α, hα, hγα, hβα⟩ := exists_mem_aleph1In_above hγ hβ
    exact ZFSet.mem_asymm hβα (hb _ (ZFSet.mem_sep.mpr ⟨hα, hγα⟩))
  obtain ⟨f, hf, hi⟩ := hasInjectionIn_trans h.mem hw hu ⟨_, h.coding, h.inj⟩
    (hasInjectionIn_aleph1_of_not_isCountableIn hu hn)
  exact ⟨f, hf, isInjection_of_subset hi ZFSet.sep_subset, fun _ ht ↦
    (ZFSet.mem_sep.mp (apply_mem_codomain hi.1 ht)).2⟩

/-- A numbering in which every level precedes every higher level. -/
theorem Codes.exists_height_injection (h : Codes V T c e) :
    ∃ r ∈ V, IsInjection T (aleph1In V) r ∧
      ∀ s ∈ T, ∀ t ∈ T, dom s ∈ dom t → apply r s ∈ apply r t := by
  have ht := h.mem
  have hw := aleph1In_mem (M := V)
  let X := ZFSet.sep (fun f ↦ IsInjection T (aleph1In V) f) (funsIn V T (aleph1In V))
  have hx : X ∈ V := sep_mem_of_definable (by unfold IsInjection; zfdef) (funsIn_mem ht hw)
  have hx0 : c ∈ X := ZFSet.mem_sep.mpr ⟨(mem_funsIn ht hw).mpr ⟨h.coding, h.inj.1⟩, h.inj⟩
  let Above (α y f : ZFSet.{u}) :=
    ∀ s ∈ T, dom s ∈ α → ∀ t ∈ T, apply (apply y (dom s)) s ∈ apply f t
  have hd : Definable3 V Above := by unfold Above; zfdef
  obtain ⟨y, hy, hf, hr⟩ := exists_recursion_of_definable hw isOrdinal_aleph1In hx hx0 hd
  have hi {α} (hα : α ∈ aleph1In V) : IsInjection T (aleph1In V) (apply y α) :=
    (ZFSet.mem_sep.mp (apply_mem_codomain hf hα)).2
  have hs {s} (hS : s ∈ T) : apply (apply y (dom s)) s ∈ aleph1In V :=
    apply_mem_codomain (hi (h.level hS).1).1 hS
  have he {α} (hα : α ∈ aleph1In V) {s} (hS : s ∈ T) (hsa : dom s ∈ α)
      {t} (hT : t ∈ T) : apply (apply y (dom s)) s ∈ apply (apply y α) t := by
    have ht' := trans hw hα
    have hl : ZFSet.sep (fun s ↦ dom s ∈ α) T ∈ V := sep_mem_of_definable (by zfdef) ht
    obtain ⟨γ, hγ, hb⟩ := exists_countable_bound hl (isCountableIn_treeBelow ht h.tree hα)
      (R := fun s i ↦ apply (apply y (dom s)) s = i) (by zfdef) fun _ hu ↦
        ⟨_, hs (ZFSet.mem_sep.mp hu).1, rfl⟩
    obtain ⟨f, hv, hfi, hu⟩ := tail_injection h hγ
    have hy' {u} (hdu : dom u ∈ α) : apply (restrict y α) (dom u) = apply y (dom u) :=
      apply_restrict (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸
        isOrdinal_aleph1In.isTransitive _ hα hdu) hdu
    have hwit : Above α (restrict y α) f := by
      intro u hut hdu v hvt
      obtain ⟨i, hi, hei⟩ := hb _ (ZFSet.mem_sep.mpr ⟨hut, hdu⟩)
      rw [hy' hdu, hei]
      exact (isOrdinal_aleph1In.mem (apply_mem_codomain hfi.1 hvt)).isTransitive _ (hu v hvt) hi
    have hm : f ∈ X := ZFSet.mem_sep.mpr ⟨(mem_funsIn ht hw).mpr ⟨hv, hfi.1⟩, hfi⟩
    rw [← hy' hsa]
    exact hr _ hα ⟨_, hm, hwit⟩ _ hS hsa _ hT
  obtain ⟨r, hv, hrf, hh⟩ := exists_selector_of_definable ht hw
    (P := fun s i ↦ i = apply (apply y (dom s)) s) (by zfdef) fun _ hu ↦ ⟨_, hs hu, rfl⟩
  have hlt {s t} (hS : s ∈ T) (hT : t ∈ T) (h₁ : dom s ∈ dom t) : apply r s ∈ apply r t := by
    rw [hh s hS, hh t hT]
    exact he (h.level hT).1 hS h₁ hT
  refine ⟨_, hv, isInjection_of_apply_inj hrf ?_, fun _ hS _ hT ↦ hlt hS hT⟩
  intro s hS t hT hst
  rcases (isOrdinal_aleph1In.mem (h.level hS).1).mem_trichotomous
    (isOrdinal_aleph1In.mem (h.level hT).1) with h₁ | h₁ | h₁
  · exact (ZFSet.mem_irrefl _ (hst ▸ hlt hS hT h₁)).elim
  · rw [hh s hS, hh t hT, h₁] at hst
    exact (hi (h.level hT).1).apply_inj hS hT hst
  exact (ZFSet.mem_irrefl _ (hst ▸ hlt hT hS h₁)).elim

end TopologyByExample.Forcing.OrbitTree
