/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Combinatorics.InfiniteSets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bounds in products of regular cardinals inside forcing models

A scale of regular length above κ bounds every κ-sized family in the
product. The latter property survives ccc forcing. The indices of the
family and the arguments of its functions are paired to apply countable
approximation to just one function.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OpenSplit

open TransitiveModel

/-- Every κ-indexed array with column n bounded by L(n) has a simultaneous
eventual strict upper bound in the product. -/
def ProductBoundIn (V : Set ZFSet.{u}) (κ L : ZFSet.{u}) : Prop :=
  ∀ f ∈ V, ZFSet.IsFunc (ZFSet.prod κ ZFSet.omega) κ f →
    (∀ i ∈ κ, ∀ n ∈ ZFSet.omega, apply f (ZFSet.pair i n) ∈ apply L n) →
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega κ g ∧
      (∀ n ∈ ZFSet.omega, apply g n ∈ apply L n) ∧
      ∀ i ∈ κ, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
        apply f (ZFSet.pair i n) ∈ apply g n

/-- An increasing, cofinal scale modulo finite sets in a product of ordinals
below κ. -/
structure ScaleIn (V : Set ZFSet.{u}) (κ L θ s : ZFSet.{u}) : Prop where
  /-- The whole array belongs to the model. -/
  mem : s ∈ V
  /-- The array is indexed by θ times ω. -/
  func : ZFSet.IsFunc (ZFSet.prod θ ZFSet.omega) κ s
  /-- Each entry belongs to the appropriate factor. -/
  entry : ∀ α ∈ θ, ∀ n ∈ ZFSet.omega, apply s (ZFSet.pair α n) ∈ apply L n
  /-- The sequence increases modulo finite sets. -/
  increasing : ∀ β ∈ θ, ∀ α ∈ β, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
    apply s (ZFSet.pair α n) ∈ apply s (ZFSet.pair β n)
  /-- Each function of the model is strictly dominated by a row. -/
  cofinal : ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega κ f →
    (∀ n ∈ ZFSet.omega, apply f n ∈ apply L n) →
    ∃ α ∈ θ, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
      apply f n ∈ apply s (ZFSet.pair α n)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ L θ s : ZFSet.{u}}

private theorem row {f I i : ZFSet.{u}} (hκ : κ ∈ V) (hI : I ∈ V)
    (hf : f ∈ V) (hff : ZFSet.IsFunc (ZFSet.prod I ZFSet.omega) κ f) (hi : i ∈ I) :
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega κ g ∧
      ∀ n ∈ ZFSet.omega, apply g n = apply f (ZFSet.pair i n) := by
  have hi' := trans hI hi
  exact exists_selector_of_definable omega_mem hκ
    (P := fun n y ↦ y = apply f (ZFSet.pair i n)) (by zfdef) fun n hn ↦
      ⟨_, apply_mem_codomain hff (ZFSet.pair_mem_prod.2 ⟨hi, hn⟩), rfl⟩

/-- The scale yields a single strict eventual bound for every κ-sized family. -/
theorem ScaleIn.bound (hs : ScaleIn V κ L θ s) (hθ : θ ∈ V)
    (hr : IsRegularCardinalIn V θ) (hκθ : κ ∈ θ)
    (ho : ∀ n ∈ ZFSet.omega, ZFSet.IsOrdinal (apply L n)) :
    ProductBoundIn V κ L := by
  intro f hf hff hfl
  have hκ := trans hθ hκθ
  have hsm := hs.mem
  obtain ⟨a, ha, haf, hdom⟩ := exists_selector_of_definable hκ hθ
    (P := fun i α ↦ ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
      apply f (ZFSet.pair i n) ∈ apply s (ZFSet.pair α n))
    (by zfdef) fun i hi ↦ by
      obtain ⟨g, hg, hgf, hge⟩ := row hκ hκ hf hff hi
      obtain ⟨α, hα, m, hm, h⟩ := hs.cofinal g hg hgf fun n hn ↦ by
        rw [hge n hn]
        exact hfl i hi n hn
      exact ⟨α, hα, m, hm, fun n hn hmn ↦ by rw [← hge n hn]; exact h n hn hmn⟩
  obtain ⟨β, hβ, hsup⟩ := hr.2.2 κ hκθ a ha haf
  obtain ⟨g, hg, hgf, hge⟩ := row hκ hθ hs.mem hs.func hβ
  refine ⟨g, hg, hgf, fun n hn ↦ ?_, fun i hi ↦ ?_⟩
  · rw [hge n hn]
    exact hs.entry β hβ n hn
  obtain ⟨m₁, hm₁, h₁⟩ := hdom i hi
  obtain ⟨m₂, hm₂, h₂⟩ := hs.increasing β hβ _ (hsup i hi)
  obtain ⟨m, hm, h⟩ := omega_max hm₁ hm₂
  refine ⟨m, hm, fun n hn hmn ↦ ?_⟩
  rw [hge n hn]
  exact ((ho n hn).mem (hs.entry β hβ n hn)).mem_trans
    (h₁ n hn (h n hn hmn).1) (h₂ n hn (h n hn hmn).2)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- The product bound survives every ccc forcing. -/
theorem ProductBoundIn.ccc (hb : ProductBoundIn M.carrier κ L)
    (hκ : κ ∈ M.carrier) (hL : L ∈ M.carrier)
    (hfac : ∀ n ∈ ZFSet.omega, apply L n ∈ M.carrier ∧ apply L n ⊆ κ ∧
      IsRegularUncountableIn M.carrier (apply L n))
    (hccc : HasCCC M.carrier P) (hG : IsGeneric P G) :
    ProductBoundIn (M.extend P hG).carrier κ L := by
  have := M.model
  intro f hf hff hfl
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hd := prod_mem hκ hw
  obtain ⟨F, hF, hFf, hFd, hc, hcover⟩ :=
    ccc_countable_approx M P hccc hG hd hκ hf hff
  let R (x y : ZFSet.{u}) :=
    ∀ i ∈ κ, ∀ n ∈ ZFSet.omega, x = ZFSet.pair i n →
      y ∈ apply L n ∧ ∀ z ∈ apply F x, z ∈ apply L n → z ∈ y
  obtain ⟨g, hg, hgf, hgR⟩ :=
      exists_selector_of_definable hd hκ (P := R) (by unfold R; zfdef) fun x hx ↦ by
    have hm := trans (ran_mem hF) ((mem_ran_iff hFf).2 ⟨x, hFd ▸ hx, rfl⟩)
    obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.1 hx
    obtain ⟨hln, hls, hr, hω⟩ := hfac n hn
    have hiM := inter_mem hm hln
    obtain ⟨y, hy, hbound⟩ := exists_bound_lt_of_regular hln hr hω hiM
      (fun _ hz ↦ (ZFSet.mem_inter.1 hz).2)
      ⟨_, hω, isCountableIn_of_subset hiM hm (fun _ hz ↦ (ZFSet.mem_inter.1 hz).1)
        (hc _ hx).2⟩
    refine ⟨y, hls hy, fun i' _ n' _ he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
    exact ⟨hy, fun z hz hz' ↦ hbound z (ZFSet.mem_inter.2 ⟨hz, hz'⟩)⟩
  have hr (i) (hi : i ∈ κ) (n) (hn : n ∈ ZFSet.omega) :=
    hgR _ (ZFSet.pair_mem_prod.2 ⟨hi, hn⟩) i hi n hn rfl
  obtain ⟨b, hB, hbf, hbl, hsup⟩ :=
    hb g hg hgf fun i hi n hn ↦ (hr i hi n hn).1
  refine ⟨b, subset_genericExtension P hG.one_mem hB, hbf, hbl, fun i hi ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := hsup i hi
  refine ⟨m, hm, fun n hn hmn ↦ ?_⟩
  have ho := (hfac n hn).2.2.1.1.1
  exact (ho.mem (hbl n hn)).mem_trans
    ((hr i hi n hn).2 _ (hcover _ (ZFSet.pair_mem_prod.2 ⟨hi, hn⟩)) (hfl i hi n hn)) (h n hn hmn)

end TopologyByExample.Forcing.OpenSplit
