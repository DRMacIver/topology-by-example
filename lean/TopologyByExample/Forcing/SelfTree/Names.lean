/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SelfTree.Binary
import TopologyByExample.Forcing.Definability.Choice

/-!
# Labels of nodes witnessing membership in an antichain

Label a node by a prefix of its even half which its odd half forces into
an antichain. Comparable nodes can carry only the same label, so a Souslin
tree has only countably many different labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}
variable {E : ZFSet.{u}}

/-- A family mapped to nodes of a Souslin tree, with distinct indices
giving incomparable nodes, is countable. -/
private theorem countable_labels {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hS : S ∈ M) (hT : IsBinarySouslinTreeIn M S) (hX : X ∈ M) (hR : Definable2 M R)
    (h : ∀ x ∈ X, ∃ q ∈ S, R x q)
    (hi : ∀ x ∈ X, ∀ y ∈ X, ∀ q ∈ S, ∀ t ∈ S, R x q → R y t → q ⊆ t → x = y) :
    IsCountableIn M X := by
  obtain ⟨f, hf, hff, hs⟩ := exists_selector_of_definable hX hS hR h
  have hm (t) : t ∈ ran f ↔ ∃ x ∈ X, t = apply f x := by
    rw [mem_ran_iff (isFunction_of_isFunc hff), dom_eq_of_isFunc hff]
  have hr : ran f ⊆ S := by
    intro t ht
    obtain ⟨x, hx, rfl⟩ := (hm _).mp ht
    exact apply_mem_codomain hff hx
  have hc : IsCountableIn M (ran f) := by
    apply hT.2.2.2.2.2 _ (ran_mem hf) hr
    intro q hq t ht hn hqt
    obtain ⟨x, hx, rfl⟩ := (hm _).mp hq
    obtain ⟨y, hy, rfl⟩ := (hm _).mp ht
    exact hn (congrArg (apply f) (hi x hx y hy _ (hr hq) _ (hr ht) (hs x hx) (hs y hy) hqt))
  apply hasInjectionIn_trans hX (ran_mem hf) omega_mem _ hc
  exact hasInjectionIn_of_selector hX (ran_mem hf) hR
    (fun x hx ↦ ⟨_, (hm _).mpr ⟨x, hx, rfl⟩, hs x hx⟩)
    fun x hx y hy q hq hxq hyq ↦ hi x hx y hy q (hr hq) q (hr hq) hxq hyq subset_rfl

/-- The nodes whose membership in the antichain is decided positively
by `w` are pairwise incomparable. -/
@[expose] def Sound (X E w : ZFSet.{u}) : Prop :=
  ∀ u ∈ X, ∀ v ∈ X, ZFSet.pair w u ∈ E → ZFSet.pair w v ∈ E → u ⊆ v → u = v

/-- A witness to membership of the label `u`: its odd half extends `p`
and gives a positive decision, and its even half extends `u`. -/
@[expose] def Witness (M : Set ZFSet.{u}) [TransitiveModel M] (S E p u z : ZFSet.{u}) :
    Prop := ∃ w ∈ S, Reads M w z ∧ p ⊆ w ∧ ZFSet.pair w u ∈ E ∧
      ∃ v ∈ binSeqsIn M, Half M (double M) v z ∧ u ⊆ v

/-- All labels with witnesses. -/
@[expose] def labels (M : Set ZFSet.{u}) [TransitiveModel M] (S E p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∃ z ∈ S, Witness M S E p u z) (binSeqsIn M)

/-- The labels of all witnesses form a countable set in the ground model. -/
theorem labels_countable (hS : S ∈ M) (hT : IsBinarySouslinTreeIn M S) (hE : E ∈ M)
    (hp : p ∈ S) (hs : ∀ w ∈ S, p ⊆ w → Sound (binSeqsIn M) E w)
    (hm : ∀ w ∈ S, ∀ t ∈ S, w ⊆ t → ∀ x, ZFSet.pair w x ∈ E → ZFSet.pair t x ∈ E) :
    labels M S E p ∈ M ∧ IsCountableIn M (labels M S E p) := by
  have hX := binSeqsIn_mem (M := M)
  have hpM := trans hS hp
  have he := definable_half (M := M) track_even
  have hr := definable_reads (M := M)
  have hd : Definable2 M (Witness M S E p) := by unfold Witness; zfdef [he, hr]
  have hl : labels M S E p ∈ M := sep_mem_of_definable (by zfdef [hd]) hX
  refine ⟨hl, countable_labels hS hT hl hd (fun _ h ↦ (ZFSet.mem_sep.mp h).2) ?_⟩
  rintro x hx y hy q _ t _ ⟨w, hw, hwq, -, hwx, u, -, huq, hxu⟩
    ⟨w', hw', hwt, hpw', hwy, v, -, hvt, hyv⟩ hqt
  have hx' : x ∈ binSeqsIn M := ZFSet.sep_subset hx
  have hy' : y ∈ binSeqsIn M := ZFSet.sep_subset hy
  have hwx' := hm w hw w' hw' (hwq.mono hwt hqt) x hwx
  have hxv := hxu.trans (huq.mono hvt hqt)
  obtain ⟨-, α, hα, hxb⟩ := mem_binSeqsIn.mp hx'
  obtain ⟨-, β, hβ, hyb⟩ := mem_binSeqsIn.mp hy'
  obtain ⟨_, -, hvb, -⟩ := hvt
  rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hβ) with
    h | rfl | h
  · exact hs _ hw' hpw' x hx' y hy' hwx' hwy
      (sub_of_common hxb hyb hvb ((isOrdinal_aleph1In.mem hβ).isTransitive _ h) hxv hyv)
  · exact eq_of_sub hxb hyb (sub_of_common hxb hyb hvb subset_rfl hxv hyv)
  exact (hs _ hw' hpw' y hy' x hx' hwy hwx'
    (sub_of_common hyb hxb hvb ((isOrdinal_aleph1In.mem hα).isTransitive _ h) hyv hxv)).symm

end TopologyByExample.Forcing.SelfTree
