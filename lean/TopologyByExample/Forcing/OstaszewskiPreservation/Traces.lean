/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.OstaszewskiPreservation.Antichain
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.OstaszewskiModels.Ground
import TopologyByExample.Forcing.OstaszewskiPreservation.Cut
import TopologyByExample.Forcing.OstaszewskiPreservation.Escape
import TopologyByExample.Forcing.SouslinFree.Catch
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.OstaszewskiPreservation.Order
import Mathlib.Data.Set.Finite.Lattice
import all TopologyByExample.Forcing.OstaszewskiPreservation.Antichain

/-!
# Finite antichains of a Souslin tree have countable traces

The poset of finite antichains of a Souslin tree has countable traces. Let a countable set `δ` of
nodes be given, and take a bounded antichain which contains a predecessor of each late node and has
no member below a node in `δ`. A late node is comparable with the same members of `δ` as its
predecessor in the antichain. So the trace of a condition is given by a finite subset of a countable
set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Runs

open TransitiveModel CanjarIteration

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}}

/-- The node `x` is comparable with some different member of `a`. -/
private def Hit (S x a : ZFSet.{u}) : Prop :=
  ∃ y ∈ a, ZFSet.pair x y ∈ S ∨ ZFSet.pair y x ∈ S

private theorem compat_iff (hS : S ∈ N) {a b : ZFSet.{u}} (ha : a ∈ conds N S)
    (hb : b ∈ conds N S) : (antichainPoset hS).Compat a b ↔ ∀ x ∈ a, ¬ Hit S x b := by
  constructor
  · rintro ⟨r, -, h₁, h₂⟩ x hx ⟨y, hy, h⟩
    obtain ⟨hr, -, h₁⟩ := (le_iff hS).mp h₁
    obtain ⟨-, -, h₂⟩ := (le_iff hS).mp h₂
    have h' := (mem_conds.mp hr).2.2.2
    exact h.elim (h' x (h₁ hx) y (h₂ hy)) (h' y (h₂ hy) x (h₁ hx))
  · exact fun h ↦ compat hS ha hb fun x hx y hy ↦
      ⟨fun h' ↦ h x hx ⟨y, hy, .inl h'⟩, fun h' ↦ h x hx ⟨y, hy, .inr h'⟩⟩

/-- The nodes below `δ` that are comparable with a condition are given by a subset of a countable
set. -/
private theorem exists_code (hS : S ∈ N) (hT : IsTree N (aleph1In N) S)
    (hSt : ∀ x y z, ZFSet.pair x y ∈ S → ZFSet.pair y z ∈ S → ZFSet.pair x z ∈ S)
    (hSi : ∀ x, ZFSet.pair x x ∉ S)
    (hSa : ∀ X ∈ N, X ⊆ aleph1In N → (∀ x ∈ X, ∃ y ∈ aleph1In N, ZFSet.pair x y ∈ S) →
      (∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∉ S) → ∃ β ∈ aleph1In N, X ⊆ β)
    {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In N) :
    ∃ γ ∈ aleph1In N, ∀ a ∈ conds N S, ∃ c ∈ b3FinSubsetsIn N γ,
      ∀ x ∈ δ, Hit S x a ↔ Hit S x c := by
  classical
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hδW := hWo.isTransitive _ hδ
  have hmax {a b : ZFSet.{u}} (ha : a ∈ aleph1In N) (hb : b ∈ aleph1In N) :
      ∃ c ∈ aleph1In N, a ⊆ c ∧ b ⊆ c := by
    rcases (hWo.mem ha).mem_trichotomous (hWo.mem hb) with h | rfl | h
    exacts [⟨b, hb, (hWo.mem hb).isTransitive _ h, fun _ h ↦ h⟩, ⟨a, ha, fun _ h ↦ h, fun _ h ↦ h⟩,
      ⟨a, ha, fun _ h ↦ h, (hWo.mem ha).isTransitive _ h⟩]
  -- no node outside `β` is below a node in `δ`
  obtain ⟨β₀, hβ₀, h⟩ := exists_countable_bound (trans hW hδ) (isCountableIn_of_mem_aleph1In hδ)
      (R := fun t γ ↦ ∀ x ∈ aleph1In N, ZFSet.pair x t ∈ S → x ∈ γ) (by
        unfold Definable2; definable_terms) fun t ht ↦ hT.bdd t (hδW ht)
  obtain ⟨β, hβ, hβ₀β, hδβ⟩ := hmax hβ₀ hδ
  have hβm {x t : ZFSet.{u}} (ht : t ∈ δ) (hx : x ∈ aleph1In N) (hxt : ZFSet.pair x t ∈ S) :
      x ∈ β := by
    obtain ⟨η, hη, h⟩ := h t ht
    exact hβ₀β ((hWo.mem hβ₀).isTransitive.mem_trans (h x hx hxt) hη)
  obtain ⟨L, hL, γ, hγ, hLγ, hLβ, -, -, hLm⟩ := exists_cut hS hT hSi hSa hβ
  have hγW := hWo.isTransitive _ hγ
  obtain ⟨γ', hγ', hγγ', hβγ'⟩ := hmax hγ hβ
  refine ⟨γ', hγ', fun a ha ↦ ?_⟩
  obtain ⟨haW, haf, haS, -⟩ := mem_conds.mp ha
  have hpred (y : ZFSet.{u}) : ∃ t, y ∈ a → t ∈ γ' ∧ ∀ x ∈ δ,
      (ZFSet.pair x y ∈ S ∨ ZFSet.pair y x ∈ S) ↔ (ZFSet.pair x t ∈ S ∨ ZFSet.pair t x ∈ S) := by
    by_cases hy : y ∈ a
    swap
    · exact ⟨∅, fun h ↦ (hy h).elim⟩
    by_cases hyγ : y ∈ γ'
    · exact ⟨y, fun _ ↦ ⟨hyγ, fun _ _ ↦ Iff.rfl⟩⟩
    obtain ⟨t, ht, hty⟩ := hLm y (haW hy) (fun h ↦ hyγ (hγγ' h)) (haS y hy)
    have htW := hγW (hLγ ht)
    refine ⟨t, fun _ ↦ ⟨hγγ' (hLγ ht), fun x hx ↦ ?_⟩⟩
    have h₁ : ZFSet.pair y x ∉ S := fun h ↦ hyγ (hβγ' (hβm hx (haW hy) h))
    have h₂ : ZFSet.pair t x ∉ S := fun h ↦ hLβ t ht (hβm hx htW h)
    rw [or_iff_left h₁, or_iff_left h₂]
    refine ⟨fun h ↦ ?_, fun h ↦ hSt _ _ _ h hty⟩
    rcases hT.conn x (hδW hx) t htW y (haW hy) h hty with h | h | h
    exacts [(hLβ t ht (h ▸ hδβ hx)).elim, h, (h₂ h).elim]
  choose g hg using hpred
  obtain ⟨c, hc⟩ : ∃ c : ZFSet.{u}, ∀ z, z ∈ c ↔ ∃ y ∈ a, g y = z := by
    refine ⟨ZFSet.sep (fun z ↦ ∃ y ∈ a, g y = z) γ', fun z ↦ ZFSet.mem_sep.trans
      (and_iff_right_of_imp ?_)⟩
    rintro ⟨y, hy, rfl⟩
    exact (hg y hy).1
  refine ⟨c, (isFins_b3FinSubsetsIn (trans hW hγ') c).mpr ⟨fun z hz ↦ ?_, ?_⟩, fun x hx ↦ ?_⟩
  · obtain ⟨y, hy, rfl⟩ := (hc z).mp hz
    exact (hg y hy).1
  · refine (haf.image g).subset fun z hz ↦ ?_
    obtain ⟨y, hy, rfl⟩ := (hc z).mp hz
    exact ⟨y, hy, rfl⟩
  · constructor
    · rintro ⟨y, hy, h⟩
      exact ⟨g y, (hc _).mpr ⟨y, hy, rfl⟩, ((hg y hy).2 x hx).mp h⟩
    · rintro ⟨z, hz, h⟩
      obtain ⟨y, hy, rfl⟩ := (hc z).mp hz
      exact ⟨y, hy, ((hg y hy).2 x hx).mpr h⟩

/-- The poset of finite antichains has countable traces. -/
private theorem hasCountableTraces (hS : S ∈ N) (hT : IsTree N (aleph1In N) S)
    (hSt : ∀ x y z, ZFSet.pair x y ∈ S → ZFSet.pair y z ∈ S → ZFSet.pair x z ∈ S)
    (hSi : ∀ x, ZFSet.pair x x ∉ S)
    (hSa : ∀ X ∈ N, X ⊆ aleph1In N → (∀ x ∈ X, ∃ y ∈ aleph1In N, ZFSet.pair x y ∈ S) →
      (∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∉ S) → ∃ β ∈ aleph1In N, X ⊆ β) :
    HasCountableTraces N (antichainPoset hS) := by
  intro A hA hAP hAc
  replace hAP : A ⊆ conds N S := hAP
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hP := conds_mem hS
  obtain ⟨δ, hδ, hb⟩ := exists_countable_bound hA hAc (R := fun a γ ↦ a ⊆ γ)
    (by unfold Definable2; definable_terms) fun a ha ↦ by
      obtain ⟨haW, haf, -⟩ := mem_conds.mp (hAP ha)
      exact SubOstaszewski.exists_finite_bound haf fun x hx ↦ haW hx
  have hbδ {a x : ZFSet.{u}} (ha : a ∈ A) (hx : x ∈ a) : x ∈ δ := by
    obtain ⟨β, hβ, h⟩ := hb a ha
    exact (hWo.mem hδ).isTransitive.mem_trans (h hx) hβ
  have hδN := trans hW hδ
  obtain ⟨γ, hγ, hcode⟩ := exists_code hS hT hSt hSi hSa hδ
  have hγN := trans hW hγ
  let F := ZFSet.sep (fun c ↦ ∃ a ∈ conds N S, ∀ x ∈ δ, Hit S x a ↔ Hit S x c)
    (b3FinSubsetsIn N γ)
  have hF : F ∈ N := sep_mem' (b3FinSubsetsIn_mem hγN) (by unfold Hit; definable_terms)
  have hFc : IsCountableIn N F := isCountableIn_of_subset hF (b3FinSubsetsIn_mem hγN)
    ZFSet.sep_subset (b3_hasInjectionIn_finSubsetsIn hγN omega_mem (isCardinalIn_alephNatIn 0)
      (fun _ h ↦ h) (isCountableIn_of_mem_aleph1In hγ))
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N)
    (P := fun c a ↦ ∀ x ∈ δ, Hit S x a ↔ Hit S x c) hF hP
      (by unfold Definable2 Hit; definable_terms) fun c hc ↦ (ZFSet.mem_sep.mp hc).2
  have hfi := isFunction_of_isFunc hff
  refine ⟨ran f, ran_mem hf, fun a ha ↦ ?_, isCountableIn_of_hasInjectionIn (ran_mem hf) hF
    (hasInjectionIn_ran_of_func hF hf hff) hFc, fun p hp ↦ ?_⟩
  · obtain ⟨c, hc⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hff.1 hc)).2
  obtain ⟨c, hc, h⟩ := hcode p hp
  have hcF : c ∈ F := ZFSet.mem_sep.mpr ⟨hc, p, hp, h⟩
  have hfP : apply f c ∈ conds N S := apply_mem_codomain hff hcF
  refine ⟨apply f c, mem_ran.mpr ⟨c, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hcF)⟩,
    fun a ha ↦ ?_⟩
  rw [compat_iff hS (hAP ha) hp, compat_iff hS (hAP ha) hfP]
  exact forall₂_congr fun x hx ↦ not_congr
    ((h x (hbδ ha hx)).trans (hfs c hcF x (hbδ ha hx)).symm)

/-- **Finite antichains.** For each Souslin tree of a model there is a poset of size at most `ℵ₁`
which keeps every dense system of neighbourhoods, has countable traces, and has a family of `ℵ₁`
dense sets which no filter in the model meets. -/
theorem exists_antichain_poset_countableTraces {T : ZFSet.{u}} (hTN : T ∈ N)
    (hT : IsBinarySouslinTreeIn N T) :
    ∃ P : ForcingPoset N, HasInjectionIn N P.P (aleph1In N) ∧
      (∀ T', SubOstaszewski.IsDenseIn N T' → SubOstaszewski.Keeps N T' P.P P.le) ∧
      HasCountableTraces N P ∧ ∃ 𝒟 ∈ N, HasInjectionIn N 𝒟 (aleph1In N) ∧ (∀ D ∈ 𝒟, P.IsDense D) ∧
        ∀ H ∈ N, H ⊆ P.P → (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, P.Le r p ∧ P.Le r q) →
          ¬ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  obtain ⟨S, hS, -, hST, hSt, hSi, hSc, hSa⟩ :=
    exists_transitive_order_of_souslinTree hTN hT
  have hW := aleph1In_mem (M := N)
  have hP := conds_mem hS
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hm⟩ := Filling.exists_dense_family (antichainPoset hS)
    (R := fun γ a ↦ ∃ x ∈ a, γ ∈ x) (by unfold Definable2; definable_terms) fun γ hγ a ha ↦ by
      obtain ⟨haW, haf, haS, haa⟩ := mem_conds.mp ha
      obtain ⟨c, hc₁, hc₂, hc₃⟩ := hSc γ hγ
      have hf : {j | ∃ t ∈ a, Comp S t (c j)}.Finite := by
        have : {j | ∃ t ∈ a, Comp S t (c j)} ⊆ ⋃ t ∈ {t | t ∈ a}, ({j | t = c j} ∪
            {j | ZFSet.pair t (c j) ∈ S} ∪ {j | ZFSet.pair (c j) t ∈ S}) := fun j ⟨t, ht, h⟩ ↦ by
          refine Set.mem_iUnion₂.mpr ⟨t, ht, ?_⟩
          rcases h with h | h | h
          exacts [.inl (.inl h), .inl (.inr h), .inr h]
        refine (haf.biUnion fun t ht ↦ .union (.union ?_ ?_) ?_).subset this
        · exact Set.Subsingleton.finite fun j hj j' hj' ↦
            hc₂ j j' (.inl ((show t = c j from hj).symm.trans hj'))
        · exact Set.Subsingleton.finite fun j hj j' hj' ↦ hc₃ t j j' hj hj'
        · exact Set.Subsingleton.finite fun j hj j' hj' ↦
            hc₂ j j' (hST.conn _ (hc₁ j).1 _ (hc₁ j').1 t (haW ht) hj hj')
      obtain ⟨j, hj⟩ := hf.exists_notMem
      obtain ⟨hcW, hγc, hcS⟩ := hc₁ j
      have hb : {c j} ∈ conds N S := mem_conds.mpr ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hcW,
        by simp, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hcS, fun x hx y hy ↦ by
          rw [ZFSet.mem_singleton.mp hx, ZFSet.mem_singleton.mp hy]
          exact hSi _⟩
      obtain ⟨r, hr, h₁, h₂⟩ := compat hS ha hb fun x hx y hy ↦ by
        rw [ZFSet.mem_singleton.mp hy]
        exact ⟨fun h ↦ hj ⟨x, hx, .inr (.inl h)⟩, fun h ↦ hj ⟨x, hx, .inr (.inr h)⟩⟩
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, c j, ((le_iff hS).mp h₂).2.2 (ZFSet.mem_singleton.mpr rfl),
        hγc⟩, h₁⟩
  refine ⟨antichainPoset hS, ?_, fun T' hT' ↦ keeps hS hST hSi hSa hT',
    hasCountableTraces hS hST hSt hSi hSa, 𝒟, h𝒟, h𝒟i, h𝒟d,
    fun H hH hHP hd hD ↦ ?_⟩
  · exact hasInjectionIn_trans hP (b3FinSubsetsIn_mem hW) hW
      (hasInjectionIn_of_subset hP ZFSet.sep_subset) (b3_hasInjectionIn_finSubsetsIn hW hW
        isCardinalIn_aleph1In omega_subset_aleph1In (hasInjectionIn_refl hW))
  have hX {x : ZFSet.{u}} (hx : x ∈ ZFSet.sUnion H) : ∃ a ∈ H, x ∈ a ∧ a ⊆ aleph1In N ∧
      Free (aleph1In N) S a := by
    obtain ⟨a, ha, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨h₁, -, h₂⟩ := mem_conds.mp (hHP ha)
    exact ⟨a, ha, hx, h₁, h₂⟩
  obtain ⟨β, hβ, h⟩ := hSa (ZFSet.sUnion H) (sUnion_mem hH) (fun x hx ↦ by
    obtain ⟨a, -, hx, h, -⟩ := hX hx
    exact h hx) (fun x hx ↦ by
      obtain ⟨a, -, hx, -, h, -⟩ := hX hx
      exact h x hx) fun x hx y hy ↦ by
        obtain ⟨a, ha, hx, -⟩ := hX hx
        obtain ⟨b, hb, hy, -⟩ := hX hy
        obtain ⟨r, hr, h₁, h₂⟩ := hd a ha b hb
        exact (mem_conds.mp (hHP hr)).2.2.2 x (((le_iff hS).mp h₁).2.2 hx) y
          (((le_iff hS).mp h₂).2.2 hy)
  obtain ⟨a, ha, haD⟩ := hD _ (hm β hβ)
  obtain ⟨-, x, hx, hβx⟩ := ZFSet.mem_sep.mp haD
  exact ZFSet.mem_asymm hβx (h (ZFSet.mem_sUnion.mpr ⟨a, ha, hx⟩))

end TopologyByExample.Forcing.Runs
