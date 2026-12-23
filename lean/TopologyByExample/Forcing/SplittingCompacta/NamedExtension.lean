/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Extension
import all TopologyByExample.Forcing.SplittingCompacta.Extension
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer012

/-!
# Splitting reals with supports, stated for names

In an extension with countable supports, the assumption on splitting reals follows if a real splits
the sets read off from names whose conditions have supports not containing its index. Here the
sets need not belong to a submodel, so the statement also applies to iterations for which the
extensions by part of the coordinates are not available.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

/-- The set of pairs of members of `o` which the filter `g` reads from the name `F`. -/
@[expose] def reading (o g F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ p ∈ g, ZFSet.pair e p ∈ F) (ZFSet.prod o o)

namespace Supports

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V] {P κ s g : ZFSet.{u}}

private theorem eq_reading {S S' E : ZFSet.{u}}
    (hE : E ⊆ ZFSet.prod (aleph1In M) (aleph1In M)) (h : SupportedBy M P κ s g S E)
    (hS : S ⊆ S') :
    ∃ F ∈ powersetIn M (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) P),
      (∀ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ p ∈ P, ZFSet.pair e p ∈ F →
        ∀ c ∈ cntSubsetsIn M κ, ZFSet.pair p c ∈ s → c ⊆ S') ∧
      reading (aleph1In M) g F = E := by
  obtain ⟨F, hF, hFs, hFE⟩ := h
  refine ⟨F, hF, fun e he p hp h c hc hpc ↦ (hFs e he p hp h c hc hpc).trans hS, ?_⟩
  ext e
  rw [reading, ZFSet.mem_sep]
  exact ⟨fun ⟨h, h'⟩ ↦ (hFE e h).mpr h', fun h ↦ ⟨hE h, (hFE e (hE h)).mp h⟩⟩

/-- **Supports in an extension, for names.** If the rows of `r` split the infinite sets read off
from names with supports not containing their index, and there are enough rows, then the extension
satisfies the assumption on supports. -/
theorem supportedSplittingIn_of_names (H : Supports M V P κ s g) {r : ZFSet.{u}} (hr : r ∈ V)
    (hc : HasInjectionIn V (powersetIn V ZFSet.omega) κ)
    (hsplit : ∀ W ∈ cntSubsetsIn M κ,
      let N := powersetIn M (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) P)
      let Within F := ∀ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ p ∈ P, ZFSet.pair e p ∈ F →
        ∀ c ∈ cntSubsetsIn M κ, ZFSet.pair p c ∈ s → c ⊆ W
      ∀ X ∈ N, ∀ L ∈ N, ∀ Y ∈ N, Within X → Within L → Within Y → ∀ i ∈ κ, i ∉ W →
        ∀ j ∈ aleph1In M, ∀ γ ∈ aleph1In M, ∀ δ ∈ aleph1In M,
          SplitsAt ZFSet.omega r i (reading (aleph1In M) g X) (reading (aleph1In M) g L)
            (reading (aleph1In M) g Y) j γ δ) :
    SupportedSplittingIn V := by
  have ho : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨N, hN, hNm⟩ := H.exists_relation
  have hκ : ∃ i, i ∈ κ := by
    obtain ⟨f, -, hf, -⟩ := hc
    exact ⟨_, apply_mem_codomain hf ((mem_powersetIn omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩)⟩
  have hint {Z δ : ZFSet.{u}} (hZ : Z ∈ V) (hδ : δ ∈ aleph1In M) : Z ∩ ZFSet.prod δ δ ∈ V :=
    have := H.sub (trans ho hδ)
    inter_mem hZ (prod_mem this this)
  refine ⟨κ, H.sub H.κ_mem, r, hr, N, hN, hc, ?_, ?_, ?_⟩
  · intro E hE hEr hEc
    rw [H.aleph, isRel_iff_subset] at hEr
    obtain ⟨β, hβ, hβE⟩ := exists_bound (V := V)
      (R := fun z η ↦ ∃ x ∈ η, ∃ y ∈ η, z = ZFSet.pair x y) (by zfdef) hE hEc (by
        intro z hz
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hEr hz)
        rw [← H.aleph] at hx hy
        obtain ⟨γ, hγ, h₁, h₂⟩ := exists_upper hx hy
        exact ⟨γ, hγ, x, h₁, y, h₂, rfl⟩)
    rw [H.aleph] at hβ
    obtain ⟨a, -, -, h⟩ := H.exists_stage hκ hE hEr
    obtain ⟨δ, hδ, hβδ, -, A, hA, hAE, -⟩ := h _ (H.sub (idFunc_mem ho))
      (isBijection_idFunc _).2.1 β hβ
    have hδo := (isOrdinal_aleph1In.mem hδ).isTransitive
    have he : E ∩ ZFSet.prod δ δ = E := by
      ext z
      refine ZFSet.mem_inter.trans (and_iff_left_of_imp fun hz ↦ ?_)
      obtain ⟨η, hη, x, hx, y, hy, rfl⟩ := hβE z hz
      have hηδ := hδo _ hβδ hη
      exact ZFSet.pair_mem_prod.mpr ⟨hδo _ hηδ hx, hδo _ hηδ hy⟩
    rw [he] at hAE
    obtain ⟨hAM, hAκ, f, hf, hfi⟩ := (mem_cntSubsetsIn H.κ_mem).mp hA
    exact ⟨A, H.sub hAM, hAκ, ⟨f, H.sub hf, hfi⟩, (hNm _ _).mpr ⟨hA, hE, hEr, hAE⟩⟩
  · intro A _ B _ C _ X _ L _ Y _ hA hB hC i hi hiA hiB hiC j hj γ hγ δ hδ hinf
    obtain ⟨hA, -, hX, hAX⟩ := (hNm _ _).mp hA
    obtain ⟨hB, -, hL, hBL⟩ := (hNm _ _).mp hB
    obtain ⟨hC, -, hY, hCY⟩ := (hNm _ _).mp hC
    have hκM := H.κ_mem
    have hW : A ∪ B ∪ C ∈ cntSubsetsIn M κ := by
      rw [mem_cntSubsetsIn hκM] at hA hB hC ⊢
      refine ⟨union_mem (union_mem hA.1 hB.1) hC.1, fun x hx ↦ ?_, isCountableIn_union
        (union_mem hA.1 hB.1) hC.1 (isCountableIn_union hA.1 hB.1 hA.2.2 hB.2.2) hC.2.2⟩
      rcases ZFSet.mem_union.mp hx with hx | hx
      · exact (ZFSet.mem_union.mp hx).elim (hA.2.1 ·) (hB.2.1 ·)
      · exact hC.2.1 hx
    have hiW : i ∉ A ∪ B ∪ C := fun h ↦ (ZFSet.mem_union.mp h).elim
      (fun h ↦ (ZFSet.mem_union.mp h).elim hiA hiB) hiC
    obtain ⟨F₁, hF₁, hs₁, rfl⟩ := eq_reading hX hAX (S' := A ∪ B ∪ C) fun x hx ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hx)))
    obtain ⟨F₂, hF₂, hs₂, rfl⟩ := eq_reading hL hBL (S' := A ∪ B ∪ C) fun x hx ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hx)))
    obtain ⟨F₃, hF₃, hs₃, rfl⟩ := eq_reading hY hCY (S' := A ∪ B ∪ C) fun x hx ↦
      ZFSet.mem_union.mpr (.inr hx)
    rw [H.aleph] at hj hγ hδ
    exact hsplit _ hW F₁ hF₁ F₂ hF₂ F₃ hF₃ hs₁ hs₂ hs₃ i hi hiW j hj γ hγ δ hδ hinf
  · intro Z hZ hZr
    rw [H.aleph] at hZr ⊢
    obtain ⟨a, ha, haf, h⟩ := H.exists_stage hκ hZ (isRel_iff_subset.mp hZr)
    refine ⟨a, H.sub ha, haf, fun f hf hff ↦ ?_⟩
    obtain ⟨δ, hδ, h0, hcl, A, hA, hAE, hAa⟩ := h f hf hff _
      (omega_subset_aleph1In (zfNat_mem_omega 0))
    have hsub : Z ∩ ZFSet.prod δ δ ⊆ ZFSet.prod (aleph1In M) (aleph1In M) := fun z hz ↦
      isRel_iff_subset.mp hZr (ZFSet.mem_inter.mp hz).1
    refine ⟨δ, hδ, ⟨_, h0⟩, hcl, A, H.sub ((mem_cntSubsetsIn H.κ_mem).mp hA).1, _, hint hZ hδ,
      (hNm _ _).mpr ⟨hA, hint hZ hδ, hsub, hAE⟩, isRel_iff_subset.mpr hsub, hAa,
      fun u hu v hv ↦ ?_⟩
    rw [ZFSet.mem_inter]
    exact and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩)

end Supports

end TopologyByExample.Forcing.SplittingCompacta
