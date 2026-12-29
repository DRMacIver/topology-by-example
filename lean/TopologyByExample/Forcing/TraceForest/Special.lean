/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.Covered
public import TopologyByExample.Forcing.TraceForest.Types
public import TopologyByExample.Forcing.MixedIteration.CccOrder

/-!
# Colouring the common restricted forest

Use a copy of the specialising order on the first uncountable ordinal.
At each vertex, densely many conditions have assigned a colour. Conditions
compatible in the order cannot assign the same colour across an edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open CoherentTree FreeTower

/-- Dense assignments of colours with no monochromatic edges. -/
def Assigns (W R T π : ZFSet.{u}) : Prop :=
  (∀ x ∈ W, ∀ a ∈ W, ∃ b ∈ W, ZFSet.pair b a ∈ R ∧
    ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ apply π b) ∧
  ∀ a ∈ W, ∀ b ∈ W, ∀ x ∈ W, ∀ y ∈ W, ∀ n ∈ ZFSet.omega,
    ZFSet.pair x n ∈ apply π a → ZFSet.pair y n ∈ apply π b →
      Meets W R a b → ZFSet.pair x y ∉ T

/-- The order at a specialisation step. -/
def Special (V : Set ZFSet.{u}) [TransitiveModel V] (R G α A : ZFSet.{u}) : Prop :=
  Book.IsCccOrder V (aleph1In V) R ∧ CountableTraces (aleph1In V) R ∧
    ∃ T ∈ V, Covers V (apply A α) G T ∧ ∃ π ∈ V, Assigns (aleph1In V) R T π

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R G α A : ZFSet.{u}}

local notation "W" => aleph1In V

private theorem thin (ht : T ∈ V) (h : IndexTree V W T) : ThinOrder V W T := by
  have hm {x y} (he : ZFSet.pair x y ∈ T) : x ∈ W ∧ y ∈ W := by
    obtain ⟨a, ha, b, hb, he, -⟩ := h.lt _ he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb⟩
  refine ⟨fun x he ↦ ZFSet.mem_irrefl x (edge_lt h he), fun x y z hxy hyz ↦
    h.trans _ (hm hxy).1 _ (hm hxy).2 _ (hm hyz).2 hxy hyz, fun x y z hxz hyz ↦
    h.tree _ (hm hxz).1 _ (hm hyz).1 _ (hm hxz).2 hxz hyz, ?_, ?_⟩
  · intro y hy
    have hy' := trans aleph1In_mem hy
    exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) aleph1In_mem) hy'
      (fun _ hx ↦ edge_lt h (ZFSet.mem_sep.mp hx).2) (isCountableIn_of_mem_aleph1In hy)
  intro C hc hs hh
  refine h.chain C hc (fun _ h ↦ hs h) fun a ha b hb hab ↦ ?_
  exact (hh a ha b hb (fun he ↦ ZFSet.mem_irrefl _ (he ▸ hab : b ∈ b))).resolve_right
    fun hba ↦ ZFSet.mem_asymm hab (edge_lt h hba)

private theorem exists_order (ht : T ∈ V) (h : IndexTree V W T)
    (htc : HasCountableTraces V (colourPoset V W T aleph1In_mem ht)) :
    ∃ R ∈ V, R ⊆ ZFSet.prod W W ∧ Book.IsCccOrder V W R ∧ CountableTraces W R ∧
      ∃ π ∈ V, Assigns W R T π := by
  let Q := colourPoset V W T aleph1In_mem ht
  have hw : W ∈ V := aleph1In_mem
  have hi : HasInjectionIn V Q.P W :=
    hasInjectionIn_colourPoset (hasInjectionIn_of_subset hw subset_rfl)
  have hc : HasCCC V Q := fun A hA h' ↦
    (thin ht h).thinIn (fun _ h ↦ h) A hA h'.1 h'.2
  obtain ⟨π, hπ, R, hr, hf, -, hs, hsub, he, hccc⟩ := Book.exists_isCccOrder Q hi hc
  refine ⟨R, hr, hsub, hccc, htc.pullback hπ hf hs he, π, hπ, ?_, ?_⟩
  · intro x hx a ha
    obtain ⟨q, hq, hqa⟩ := coloured_dense (hX := hw) (hD := ht) hx ((thin ht h).irrefl x)
      _ (apply_mem_codomain hf ha)
    obtain ⟨hq', n, hn, hq⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨b, hb, rfl⟩ := hs _ hq'
    exact ⟨_, hb, (he _ hb _ ha).mpr hqa, n, hn, hq⟩
  intro a ha b hb x hx y hy n hn h₁ h₂ hm hxy
  obtain ⟨c, hc, hca, hcb⟩ := hm
  obtain ⟨hp, -, hs₁⟩ := colourPoset_le_iff.mp ((he c hc a ha).mp hca)
  have hs₂ := (colourPoset_le_iff.mp ((he c hc b hb).mp hcb)).2.2
  exact ((mem_colourConditions hw).mp hp).2.2.2 _ (hs₁ h₁) _ (hs₂ h₂)
    (mem_colourOrder.mpr ⟨x, hx, y, hy, n, hn, rfl, rfl, hxy⟩)

theorem exists_special (h : Covered V (apply A α) G) :
    ∃ R ∈ V, R ⊆ ZFSet.prod W W ∧ Special V R G α A := by
  obtain ⟨U, hu, ht, F, hf, hF, h⟩ := h
  have hm := prune_mem aleph1In_mem hu
  have ht' := prune_tree ht
  have hT := trim_mem aleph1In_mem hm hf
  obtain ⟨R, hr, hs, he, hc, hp⟩ := exists_order hT (trim_tree ht' hF)
    (trim_traces ht' hF hm hf)
  exact ⟨R, hr, hs, he, hc, _, hT, h, hp⟩

end TopologyByExample.Forcing.TraceForest
