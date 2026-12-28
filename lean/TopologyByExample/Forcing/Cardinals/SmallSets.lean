/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Model.PairingNaturals
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Cardinals.Regular
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Sets of size at most `ℵ₁` in a transitive model

The sets of size at most `ℵ₁` in a transitive model contain the countable sets and are closed under
subsets, images, products, and unions indexed by a set of size at most `ℵ₁`. The values of a
function into `ω₂` on such a set are bounded.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set `a` has size at most `ℵ₁` in the model. -/
abbrev SmallIn (M : Set ZFSet.{u}) [TransitiveModel M] (a : ZFSet.{u}) : Prop :=
  HasInjectionIn M a (aleph1In M)

theorem smallIn_empty : SmallIn M ∅ :=
  hasInjectionIn_of_subset (empty_mem M) fun _ h ↦ (ZFSet.notMem_empty _ h).elim

theorem smallIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hab : a ⊆ b)
    (h : SmallIn M b) : SmallIn M a :=
  hasInjectionIn_trans ha hb aleph1In_mem (hasInjectionIn_of_subset ha hab) h

theorem smallIn_of_isCountableIn {a : ZFSet.{u}} (ha : a ∈ M) (h : IsCountableIn M a) :
    SmallIn M a :=
  hasInjectionIn_trans ha omega_mem aleph1In_mem h
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

theorem smallIn_of_hasSurjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hs : HasSurjectionIn M b a) (h : SmallIn M b) : SmallIn M a :=
  hasInjectionIn_trans ha hb aleph1In_mem (hasInjectionIn_of_hasSurjectionIn ha hb hs) h

/-- The range of a function on a set of size at most `ℵ₁` has size at most `ℵ₁`. -/
theorem smallIn_ran {a b f : ZFSet.{u}} (h : SmallIn M a) (ha : a ∈ M) (hf : f ∈ M)
    (hfab : ZFSet.IsFunc a b f) : SmallIn M (ran f) :=
  hasInjectionIn_trans (ran_mem hf) ha aleph1In_mem (hasInjectionIn_ran_of_func ha hf hfab) h

theorem smallIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M) (h : SmallIn M a) :
    SmallIn M (insert x a) := by
  rw [ZFSet.insert_eq]
  exact hasInjectionIn_union_aleph1 (singleton_mem hx) ha
    (smallIn_of_isCountableIn (singleton_mem hx) (isCountableIn_singleton hx)) h

/-- A set covered by two sets of size at most `ℵ₁` has size at most `ℵ₁`. -/
theorem smallIn_of_cover_two {T U W : ZFSet.{u}} (hT : T ∈ M) (hU : U ∈ M) (hW : W ∈ M)
    (h : SmallIn M U) (h' : SmallIn M W) (hc : ∀ x ∈ T, x ∈ U ∨ x ∈ W) : SmallIn M T :=
  smallIn_of_subset hT (union_mem hU hW) (fun x hx ↦ ZFSet.mem_union.mpr (hc x hx))
    (hasInjectionIn_union_aleph1 hU hW h h')

/-- A set has size at most `ℵ₁` if it is covered by the sections of a definable relation at `ℵ₁`
points, and the subsets of each section have size at most `ℵ₁`. -/
theorem smallIn_of_cover {T I : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop} (hT : T ∈ M)
    (hI : I ∈ M) (hi : SmallIn M I) (hR : Definable2 M R) (hc : ∀ x ∈ T, ∃ i ∈ I, R i x)
    (hs : ∀ i ∈ I, ∀ U ∈ M, U ⊆ T → (∀ x ∈ U, R i x) → SmallIn M U) : SmallIn M T := by
  have hsec (i : ZFSet.{u}) (hi : i ∈ M) : ZFSet.sep (fun x ↦ R i x) T ∈ M :=
    sep_mem_of_definable (by zfdef [hR]) hT
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
    (P := fun i A ↦ ∀ x ∈ T, x ∈ A ↔ R i x) hI (powersetIn_mem hT) (by zfdef [hR])
    (fun i hi ↦ ⟨ZFSet.sep (fun x ↦ R i x) T, (mem_powersetIn hT).mpr
      ⟨hsec i (trans hI hi), ZFSet.sep_subset⟩, fun x hx ↦
        ZFSet.mem_sep.trans (and_iff_right hx)⟩)
  have hFn := isFunction_of_isFunc hFf
  have hd := dom_eq_of_isFunc hFf
  refine smallIn_of_subset hT (sUnion_mem (ran_mem hF)) (fun x hx ↦ ?_)
    (hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) hI hi hF hFn hd fun i hi ↦ ?_)
  · obtain ⟨i, hi, h⟩ := hc x hx
    exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨i, pair_apply_mem hFn (hd.symm ▸ hi)⟩,
      (hFs i hi x hx).mpr h⟩
  · obtain ⟨hA, hAT⟩ := (mem_powersetIn hT).mp (apply_mem_codomain hFf hi)
    exact hs i hi _ hA hAT fun x hx ↦ (hFs i hi x (hAT hx)).mp hx

/-- The product of two sets of size at most `ℵ₁` has size at most `ℵ₁`. -/
theorem smallIn_prod {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (h : SmallIn M a)
    (h' : SmallIn M b) : SmallIn M (ZFSet.prod a b) :=
  have h₁ := aleph1In_mem (M := M)
  hasInjectionIn_trans (prod_mem ha hb) (prod_mem h₁ h₁) h₁
    (hasInjectionIn_prod_map ha hb h₁ h₁ h h')
    (hasInjectionIn_card_prod_self h₁ isCardinalIn_aleph1In omega_subset_aleph1In)

/-- The values of a function into `ω₂` on a set of size at most `ℵ₁` are bounded below `ω₂`. -/
theorem exists_bound_of_smallIn {A B f : ZFSet.{u}} (h : SmallIn M A) (hA : A ∈ M) (hf : f ∈ M)
    (hfB : ZFSet.IsFunc B (aleph2In M) f) (hAB : A ⊆ B) :
    ∃ β ∈ aleph2In M, ∀ x ∈ A, ∀ y, ZFSet.pair x y ∈ f → y ∈ β := by
  have hr := isFunc_restrict_of_subset hfB hAB
  have hrM := restrict_mem hf hA
  obtain ⟨β, hβ, hβ'⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hrM)
    (ran_subset_of_isFunc hr) (smallIn_ran h hA hrM hr)
  exact ⟨β, hβ, fun x hx y hy ↦ hβ' (mem_ran.mpr ⟨x, pair_mem_restrict.mpr ⟨hy, hx⟩⟩)⟩

/-- The set `ω₂` of the model is closed under successors. -/
theorem insert_self_mem_aleph2In {α : ZFSet.{u}} (hα : α ∈ aleph2In M) :
    insert α α ∈ aleph2In M :=
  isLimitOrdinal_aleph2In.2.2 α hα

theorem definable1_smallIn : Definable1 M (SmallIn M) := by
  have hD : DefinablePred M (fun ρ ↦ ∃ f ∈ M, IsInjection (ρ 0) (aleph1In M) f) :=
    DefinablePred.ex ((Delta0Pred.isInjection trans nonempty 2 0 1).spec
      aleph1In_mem).toDefinable
  exact hD.of_iff fun _ _ ↦ Iff.rfl

end TopologyByExample.Forcing
