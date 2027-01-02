/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferInner
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The complete embedding of the inner layered order

Conditions of the inner layered order that are compatible in the layered order over `Q` are
compatible in the inner order. The conditions of `Q` are compatible with all conditions of the
inner order. Hence the inclusion is a complete embedding.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset Book Elementary UniversalBaire

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M} {δ : ZFSet.{u}}
  {L L₁ : ZFSet.{u} → ForcingPoset M} {V : CTM.{u}} {B : Book V}
  {C α γ e i r r' s x : ZFSet.{u}} {F : Set ZFSet.{u}}

/-- The first stage of a layered order consists of the conditions of `Q`. -/
theorem Layers.of_zero (hL : Layers Q δ L) (ho : ZFSet.IsOrdinal δ) (hx : x ∈ (L ∅).P) :
    ∃ q ∈ Q.P, x = base q := by
  rcases (hL.mem_iff ∅ (zero_stage ho) x).mp hx with h | ⟨j, hj, -⟩
  · exact h
  exact (ZFSet.notMem_empty j hj).elim

/-- The only condition of the inner order without a last stage. -/
theorem Layers.eq_base (hL₁ : Layers (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁)
    (hi : i ∈ insert δ δ) (hx : base x ∈ (L₁ i).P) : x = Q.one :=
  ZFSet.mem_singleton.mp (hL₁.of_base_mem hi hx)

/-- Earlier stages are contained in the last stage. -/
theorem Layers.sub_last (hL : Layers Q δ L) (ho : ZFSet.IsOrdinal δ) (hi : i ∈ insert δ δ) :
    (L i).P ⊆ (L δ).P := by
  refine hL.mono_subset ho (ZFSet.mem_insert _ _) hi ?_
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  exacts [fun _ h ↦ h, ho.isTransitive _ hi]

namespace Frame

variable (h : Frame B C α γ e M F δ) (hL : Layers Q δ L)
  (hL₁ : Layers (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁)
include h hL hL₁

/-- Conditions of the inner order with a common extension have one in the inner order. -/
theorem compat_inner (hr : r ∈ (L₁ δ).P) (hr' : r' ∈ (L₁ δ).P) (hc : (L δ).Compat r r') :
    (L₁ δ).Compat r r' := by
  have ho := h.ordinal
  have hδ := ZFSet.mem_insert δ δ
  have h0δ : δ = ∅ ∨ ∅ ∈ δ := by
    by_cases h0 : δ = ∅
    · exact .inl h0
    exact .inr (empty_mem_of_isOrdinal ho h0)
  obtain ⟨y, hy, hyr, hyr'⟩ := hc
  obtain ⟨z, hz, hz'⟩ := exists_adequate hL₁ h.length ho
  have h1 : base Q.one ∈ M := pair_mem Q.one_mem (empty_mem M)
  obtain ⟨c, hc, hred, -⟩ := hL.exists_reduction ho (zero_stage ho) δ hδ h0δ y hy
  obtain ⟨θ, H, hH, hHl, -, hδH, n, k₀, -, hs, G, hG, hF, k, hk, hkg, hyk⟩ :=
    h.exists_realization hL hδ hy hc hred [r, r', z, base Q.one] (by
      simp [hz, h1, trans (L₁ δ).P_mem hr, trans (L₁ δ).P_mem hr'])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hHl
  have hs₁ : Setting B C α γ e M F _ δ L₁ {y | y ∈ H} ((L₁ δ).P ∩ H) {base Q.one} :=
    h.setting hL₁ (hz' _ (fun _ ↦ hH.inside) (.elem hH.toElemModel) hHl.2.2.1)
      ⟨fun _ ↦ ZFSet.mem_inter, genericIn_point ho hL₁ hHl.2.2.2⟩
      (inter_mem (L₁ δ).P_mem hH.internal) (singleton_mem h1)
  obtain ⟨k₁, -, hk₁⟩ := hs₁.exists_true_top hG hF hδ
  have hin (x) (hx : x ∈ k) (hxP : x ∈ (L₁ δ).P) : x ∈ k₁ := by
    refine hk.inner hL₁ hk₁ (fun x hx ↦ ((hs.begin.mem_iff x).mp hx).2) hs₁.begin.mem_iff
      (fun x hx hxP ↦ ?_) (fun j hj ↦ hL₁.sub_last ho (ZFSet.mem_insert_of_mem _ hj)) x hx hxP
    obtain ⟨q, -, rfl⟩ := hL.of_zero ho (hs.begin.generic.sub x hx).1
    rw [hL₁.eq_base hδ hxP]
    exact ZFSet.mem_singleton.mpr rfl
  have hg := hs₁.generic_true δ hδ hδH G hG hF k₁ hk₁
  obtain ⟨w, hw, hwr, hwr'⟩ := hg.dir r (hin r (hkg.upward y hyk r hHl.1 hyr) hr) r'
    (hin r' (hkg.upward y hyk r' hHl.2.1 hyr') hr')
  exact ⟨w, (hg.sub w hw).1, hwr, hwr'⟩

/-- Conditions of `Q` are compatible with the conditions of the inner order. -/
theorem compat_base (hs : s ∈ Q.P) (hr : r ∈ (L₁ δ).P) : (L δ).Compat (base s) r := by
  have ho := h.ordinal
  have hδ := ZFSet.mem_insert δ δ
  have h0 := zero_stage ho
  obtain ⟨z, hz, hz'⟩ := exists_adequate hL h.length ho
  have hb : base Q.one ∈ (L₁ ∅).P := hL₁.base_mem h0 (ZFSet.mem_singleton.mpr rfl)
  have hbs : base s ∈ (L ∅).P := hL.base_mem h0 hs
  obtain ⟨θ, H, hH, hHl, -, hδH, n, k₀, -, hs₁, G, hG, hF, k₁, hk₁, -, hrk⟩ :=
    h.exists_realization hL₁ hδ hr hb (fun c hc _ ↦ by
      obtain ⟨q, hq, rfl⟩ := hL₁.of_zero ho hc
      rw [ZFSet.mem_singleton.mp hq]
      refine ⟨r, hr, ?_, (L₁ δ).le_refl r hr⟩
      have := (L₁ δ).le_one r hr
      rwa [hL₁.one δ hδ] at this) [z, base s, (L ∅).le, (L ∅).one]
      (by simp [hz, trans (L ∅).P_mem hbs, (L ∅).le_mem, (L ∅).one_mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hHl
  obtain ⟨k₀', hk₀', hsk, hg⟩ := exists_genericIn hH hHl.2.2.1 hHl.2.2.2 hbs hHl.2.1
  have hs₂ : Setting B C α γ e M F Q δ L {y | y ∈ H} ((L δ).P ∩ H) k₀' :=
    h.setting hL (hz' _ (fun _ ↦ hH.inside) (.elem hH.toElemModel) hHl.1)
      ⟨fun _ ↦ ZFSet.mem_inter, hg⟩ (inter_mem (L δ).P_mem hH.internal) hk₀'
  obtain ⟨k, -, hk⟩ := hs₂.exists_true_top hG hF hδ
  have hrk' : r ∈ k := hk₁.mono hk (fun y _ hy ↦ by
    obtain ⟨hy, hyH⟩ := (hs₁.begin.mem_iff y).mp hy
    exact ZFSet.mem_inter.mpr ⟨(h.subOrder hL hL₁ δ hδ).sub hy, hyH⟩) (fun y hy ↦ by
      obtain ⟨q, hq, rfl⟩ := hL₁.of_zero ho (hs₁.begin.generic.sub y hy).1
      rw [ZFSet.mem_singleton.mp hq, ← hL.one ∅ h0]
      exact hg.one) (fun _ h ↦ h) hrk
  have hkg := hs₂.generic_true δ hδ hδH G hG hF k hk
  obtain ⟨w, hw, h1, h2⟩ := hkg.dir _ ((hk _).mpr (.inl hsk)) r hrk'
  exact ⟨w, (hkg.sub w hw).1, h1, h2⟩

assert_standard_axioms compat_inner
assert_standard_axioms compat_base

end Frame

end TopologyByExample.Forcing.Hechler
