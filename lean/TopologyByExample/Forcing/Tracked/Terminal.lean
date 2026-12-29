/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.KernelRegion
public import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# A terminal attainable limit

For a point with a fixed attainable limit on a neighbourhood, reduce
to countably many tests using the local families of good sets in the point
order. Countable tightness and saturation turn simultaneous adherence of the
limit to these tests into simultaneous adherence of a terminal point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A common bound for countably many choices indexed by pairs. -/
theorem bound_pairs {A B : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : A ∈ V) (hcA : IsCountableIn V A) (hB : B ∈ V) (hcB : IsCountableIn V B)
    (hd : Definable3 V P) (h : ∀ i ∈ A, ∀ j ∈ B, ∃ α ∈ aleph1In V, P i j α) :
    ∃ β ∈ aleph1In V, ∀ i ∈ A, ∀ j ∈ B, ∃ α ∈ β, P i j α := by
  obtain ⟨β, hβ, hbound⟩ := exists_countable_bound (prod_mem hA hB)
    (isCountableIn_prod hA hB hcA hcB)
    (R := fun z α ↦ ∀ i ∈ A, ∀ j ∈ B, z = ZFSet.pair i j → P i j α) (by zfdef [hd])
    fun z hz ↦ by
      obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨α, hα, hh⟩ := h i hi j hj
      refine ⟨α, hα, fun i' _ j' _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hh
  refine ⟨β, hβ, fun i hi j hj ↦ ?_⟩
  obtain ⟨α, hα, hh⟩ := hbound _ (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩)
  exact ⟨α, hα, hh i hi j hj rfl⟩

namespace Decisions

variable (h : Decisions V T R k I δ L) (S : Prepared V R k I)
  (hT : T.Good V) (hC : T.Close V) (hδ : δ ∈ aleph1In V)

include h hT hC hδ in
private theorem saturate {t C : ZFSet.{u}} (ht : t ∈ T.R)
    (hc : C ∈ V) (hcs : C ⊆ realsIn V) (hcc : IsCountableIn V C)
    (had : ∀ α ∈ δ, ∀ W ∈ C, Approaches T L α W t) :
    ∃ x ∈ T.X, ∀ α ∈ δ, ∀ W ∈ C, Approaches T L α W x := by
  have hd := trans aleph1In_mem hδ
  have htV := trans hT.r_mem ht
  have htail := hT.tails_mem
  have hX := hT.x_mem
  obtain ⟨β, hβ, hbound⟩ := bound_pairs hd (isCountableIn_of_mem_aleph1In hδ) hc hcc
    (P := fun α W a ↦ ∀ x ∈ T.X, T.At t a x → Approaches T L α W x)
    (by unfold Space.At; zfdef [h.def_approaches hT]) fun α hα W hW ↦ by
      have hv := h.values_mem hT (trans hd hα) (hcs hW)
      obtain ⟨d, hd, hs, hdc, ha⟩ := Space.tight_of_close hT hC hv ZFSet.sep_subset
        (approaches_iff.mp (had α hα W hW))
      obtain ⟨a, ha, hsat⟩ := hT.sat d hd (fun _ hy ↦ ZFSet.sep_subset (hs hy)) hdc t ht ha
      exact ⟨a, ha, fun x hx hax ↦ approaches_iff.mpr ((hsat x hx hax).mono hs)⟩
  obtain ⟨x, hx, hax⟩ := hT.at_nonempty t ht β hβ
  refine ⟨x, hx, fun α hα W hW ↦ ?_⟩
  obtain ⟨a, ha, hh⟩ := hbound α hα W hW
  exact hh x hx (hT.at_mono ha hax)

include h S hT hC hδ

/-- A terminal point is an attainable limit at some point of the initial levels. -/
theorem terminal (h0 : ∅ ∈ δ) :
    ∃ ξ ∈ aleph1In V, Early I δ ξ ∧ ∃ x ∈ T.X, x ∈ kernel V T R k δ L ξ := by
  by_contra! hn
  obtain ⟨t, ht, ξ, hξ, he, U, hU, hu, hh⟩ := h.region S hT hδ h0 hn
  obtain ⟨C, hc, hcs, hcc, hgood, hcover⟩ :=
    S.setting.exists_family S.noFree hδ h0 hξ he hU hu
  obtain ⟨x, hx, hxt⟩ := h.saturate hT hC hδ ht hc hcs hcc fun α hα O hO ↦ by
    obtain ⟨hg, hs⟩ := hgood O hO
    obtain ⟨η, hη, hi, he'⟩ := S.setting.exists_point hδ h0 (hcs hO) hg
    have ht' := hh η hη he' (S.setting.up (S.setting.in_of_inside (hcs hO) hi) hU hs)
    exact (mem_kernel.mp ht').2 α hα O (hcs hO) hi
  refine hn ξ hξ he x hx (mem_kernel.mpr ⟨hT.x_sub hx, fun α hα W hW hi ↦ ?_⟩)
  obtain ⟨O, hO, β, hβ, hb⟩ := hcover W hW hi
  have ho := isOrdinal_aleph1In.mem hδ
  obtain ⟨c, hc, hac, hbc⟩ : ∃ c ∈ δ, α ⊆ c ∧ β ⊆ c := by
    rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | rfl | h
    exacts [⟨β, hβ, (ho.mem hβ).isTransitive _ h, subset_rfl⟩,
      ⟨α, hα, subset_rfl, subset_rfl⟩, ⟨α, hα, subset_rfl, (ho.mem hα).isTransitive _ h⟩]
  have hbc' : Below V k I O c W := fun η hη he ↦ hb η hη
    (S.setting.at_le hbc (isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ) he)
  intro b hb hxb
  obtain ⟨y, hy, hyb, hyL⟩ := hxt c hc O hO b hb hxb
  exact ⟨y, hy, hyb, h.mono α hα c hc hac O (hcs hO) W hW hbc' y hy hyL⟩

end Decisions

end TopologyByExample.Forcing.Tracked
