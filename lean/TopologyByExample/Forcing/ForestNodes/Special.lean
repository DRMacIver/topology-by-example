/-
Copyright (c) 2026 David R. MacIver, 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Successor
public import TopologyByExample.Forcing.TraceForest.Rule
import all TopologyByExample.Forcing.PnRows.SouslinOrder
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.Definability.PureBridges
import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder

/-!
# A fixed numbering at the common specialisation stage

Take the trimmed forest supplied by the preparation for this prefix of the iteration.
The fixed listing of finite relations, with illegal codes read as empty, gives a copy
of its specialisation forcing. It meets both the forest stage requirement for the
centred-family argument and the common specialisation requirement for eliminating trees.

The colouring argument was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. The adaptation to a fixed numbering was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel CoherentTree TraceForest FreeTower

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R ρ A α G : ZFSet.{u}}

local notation "W" => aleph1In V

private theorem Numbered.ccc (h : Numbered W T ρ R) (hs : R ⊆ ZFSet.prod W W)
    (hl : IsFiniteListing W ρ) (Q : ForcingPoset V) (hc : HasCCC V Q)
    {π : ZFSet.{u}} (hp : π ∈ V) (hf : ZFSet.IsFunc W Q.P π)
    (hu : ∀ p ∈ Q.P, ∃ ξ ∈ W, apply π ξ = p)
    (he : ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair x y ∈ R ↔ Q.Le (apply π x) (apply π y)) :
    Book.IsCccOrder V W R := by
  have h0 : ∅ ∈ W := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨fun x hx ↦ (he x hx x hx).mpr (Q.le_refl _ (apply_mem_codomain hf hx)),
    fun x hx ↦ (h x hx ∅ h0).mpr fun _ ↦ .inl hl.empty, fun x y z hxy hyz ↦ ?_,
    fun C hC hCs hCa ↦ ?_⟩
  · obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (hs hxy)
    have hz := (ZFSet.pair_mem_prod.mp (hs hyz)).2
    exact (he x hx z hz).mpr (Q.le_trans ((he x hx y hy).mp hxy) ((he y hy z hz).mp hyz))
  by_contra hn
  have hCu := isCofinal_of_uncountable hC hCs hn
  obtain ⟨x, hx, y, hy, hne, _, _, _, _, ⟨hxc, rfl⟩, ⟨hyc, rfl⟩, p, hp, hpx, hpy⟩ :=
    hc.exists_compat (R := fun x p ↦ x ∈ C ∧ p = apply π x) (by zfdef) fun γ hγ ↦ by
      obtain ⟨x, hx, hγx⟩ := hCu _ hγ
      exact ⟨x, hCs hx, hγx, _, apply_mem_codomain hf (hCs hx), hx, rfl⟩
  obtain ⟨z, hz, rfl⟩ := hu p hp
  exact hCa x hxc y hyc hne ⟨z, hz, (he z hz x hx).mpr hpx, (he z hz y hy).mpr hpy⟩

/-- The order on the fixed listing simultaneously specialises the required trees and has
the form needed for the centred-family argument. -/
theorem exists_numbered_special (hr : ρ ∈ V) (hl : IsFiniteListing W ρ)
    (h : Covered V (apply A α) G) :
    ∃ R ∈ V, R ⊆ ZFSet.prod W W ∧ Special V R G α A ∧ ForestStage V R ρ := by
  obtain ⟨U, hu, ht, F, hf, hF, h⟩ := h
  have hw := aleph1In_mem (M := V)
  let T := trim W (prune W U) F
  have hm := prune_mem hw hu
  have hT : T ∈ V := trim_mem hw hm hf
  have ht' := trim_tree (prune_tree ht) hF
  let R := ZFSet.pairSep (SpecialLe W T ρ) W W
  have hR : R ∈ V := pairSep_mem
    ((delta0_specialLe 2 3 4 0 1).toDefinable2 [W, T, ρ] (by simp [hw, hT, hr])) hw hw
  have hs : R ⊆ ZFSet.prod W W := by
    intro z hz
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  have hn : Numbered W T ρ R := fun x hx y hy ↦
    pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hx, hy, h⟩⟩
  obtain ⟨π, hp, hpf, hpu, he⟩ := exists_number hT hw (fun _ hx ↦ hx) hr hl hn
  let Q := colourPoset V W T hw hT
  have hc : HasCCC V Q := fun C hC ha ↦
    (TraceForest.thin hT ht').thinIn (fun _ hx ↦ hx) C hC ha.1 ha.2
  exact ⟨R, hR, hs, ⟨hn.ccc hs hl Q hc hp hpf hpu he,
    (trim_traces (prune_tree ht) hF hm hf).pullback hp hpf hpu he, T, hT, h, π, hp,
    assigns_of_numbering hT ht' hpf hpu he⟩, T, hT, ht',
    earlyPredecessors_trim (prune_tree ht) hF, hn⟩

end TopologyByExample.Forcing.PnRows
