/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Closed.Run
public import TopologyByExample.Forcing.PointChains.Ground

/-!
# Countable chains of representatives

Using the table of names evaluated in one generic extension, find
a chain meeting the dense sets of the lifted model. In a different
extension in which the valuations still form a chain, countable
closure supplies a common bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals.Closed

open TransitiveModel PPointLimit PointProduct.Single

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {θ K C E p W : ZFSet.{u}} {v : ZFSet.{u} → ZFSet.{u}}

theorem representatives (hK : Model V θ K) (hL : Q.le ∈ K) (hE : Represents V K C E)
    (he : ∀ x ∈ C, apply E x = v x) (hp : p ∈ C) (hv : v p ∈ Q.P) :
    ∃ W ∈ V, W ⊆ C ∧ p ∈ W ∧ (∀ x ∈ W, v x ∈ Q.P) ∧
      (∀ D ∈ K, D ⊆ Q.P → Q.IsDense D → ∃ x ∈ W, v x ∈ D) ∧
      ∀ x ∈ W, ∀ y ∈ W, Q.Le (v x) (v y) ∨ Q.Le (v y) (v x) := by
  let A := ZFSet.sep (fun x ↦ apply E x ∈ Q.P) C
  let L (x y) := Q.Le (apply E x) (apply E y)
  let R (D x) := Q.IsDense D → apply E x ∈ D
  have hP := Q.P_mem
  have hQ := Q.le_mem
  have hE' := hE.eval
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) hE.names
  have hpA : p ∈ A := ZFSet.mem_sep.mpr ⟨hp, (he p hp).symm ▸ hv⟩
  have hl : Definable2 V L := by unfold L ForcingPoset.Le; zfdef
  have hr : Definable2 V R := by unfold R ForcingPoset.IsDense ForcingPoset.Le; zfdef
  have hs (D) (hD : D ∈ K) (x) (hx : x ∈ A) : ∃ y ∈ A, L y x ∧ R D y := by
    obtain ⟨hxc, hxq⟩ := ZFSet.mem_sep.mp hx
    by_cases h : Q.IsDense D
    · obtain ⟨r, hrK, hrD, hrx⟩ := dense_model hK hL hD h hxq (hE.sub x hxc)
      obtain ⟨y, hy, rfl⟩ := hE.onto r hrK
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, hrx.mem_left⟩, hrx, fun _ ↦ hrD⟩
    · exact ⟨x, hx, ForcingPoset.Le.refl hxq, fun hd ↦ (h hd).elim⟩
  obtain ⟨W, hW, -, hw, hpw, -, ht, hm⟩ := run hA hpA hK.elem.1 hK.elem.2.1 hL hl hr
    (fun _ h ↦ ForcingPoset.Le.refl (ZFSet.mem_sep.mp h).2)
    (fun h h' ↦ ForcingPoset.Le.trans h h') hs
  have hwc : W ⊆ C := fun _ h ↦ ZFSet.sep_subset (hw h)
  refine ⟨W, hW, hwc, hpw, fun x hx ↦ ?_, fun D hD _ hd ↦ ?_, fun x hx y hy ↦ ?_⟩
  · rw [← he x (hwc hx)]
    exact (ZFSet.mem_sep.mp (hw hx)).2
  · obtain ⟨x, hx, hm⟩ := hm D hD
    exact ⟨x, hx, he x (hwc hx) ▸ hm hd⟩
  · rw [← he x (hwc hx), ← he y (hwc hy)]
    exact ht x hx y hy

/-- Every chain of conditions in `K` meeting its dense sets has a lower bound. -/
@[expose] def BoundsAt {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (K : ZFSet.{u}) : Prop :=
  ∀ U ∈ V, IsCountableIn V U → U ⊆ Q.P ∩ K →
    (∀ x ∈ U, ∀ y ∈ U, Q.Le x y ∨ Q.Le y x) →
    (∀ D ∈ K, D ⊆ Q.P → Q.IsDense D → ∃ x ∈ U, x ∈ D) →
    ∃ q ∈ Q.P, ∀ x ∈ U, Q.Le q x

private theorem closed_bound (hc : IsCountablyClosedIn V Q) {U : ZFSet.{u}}
    (hU : U ∈ V) (hn : IsCountableIn V U) (hs : U ⊆ Q.P ∩ K)
    (ht : ∀ x ∈ U, ∀ y ∈ U, Q.Le x y ∨ Q.Le y x) :
    ∃ q ∈ Q.P, ∀ x ∈ U, Q.Le q x := by
  obtain ⟨q, hq, -, hl⟩ := ((isCountablyClosedIn_iff_isSigmaClosed _).mp hc).chain_bound
    Q.one_mem_P hU hn (fun _ hx ↦ Q.le_one _ (ZFSet.mem_inter.mp (hs hx)).1) ht
  exact ⟨q, hq, hl⟩

/-- Countable closure gives the bound independently of genericity. -/
theorem boundsAt_of_closed (hc : IsCountablyClosedIn V Q) : BoundsAt Q K :=
  fun _ hU hn hs ht _ ↦ closed_bound hc hU hn hs ht

/-- It suffices to bound the chain of values in the model. -/
theorem boundBy (hE : Represents V K C E)
    (he : ∀ x ∈ C, apply E x = v x) (hW : W ∈ V) (hw : W ⊆ C) (hwc : IsCountableIn V W)
    (ht : ∀ x ∈ W, ∀ y ∈ W, Q.Le (v x) (v y) ∨ Q.Le (v y) (v x))
    (h : ∀ B ∈ V, IsCountableIn V B → B ⊆ Q.P ∩ K →
      (∀ x ∈ B, ∀ y ∈ B, Q.Le x y ∨ Q.Le y x) → (∀ x ∈ W, v x ∈ B) →
        ∃ q ∈ Q.P, ∀ x ∈ B, Q.Le q x) :
    ∃ q ∈ Q.P, ∀ x ∈ W, Q.Le q (v x) := by
  have hE' := hE.eval
  obtain ⟨B, hB, hbc, hb⟩ := exists_countable_image (P := fun x y ↦ y = apply E x)
    (by zfdef) hW hwc (fun x hx ↦ ⟨_, ⟨apply_mem hE' (trans hW hx), rfl⟩, fun _ h ↦ h.2⟩)
  have hm {y} : y ∈ B ↔ ∃ x ∈ W, y = v x := by
    rw [hb]
    refine ⟨fun ⟨_, x, hx, h⟩ ↦ ⟨x, hx, h.trans (he x (hw hx))⟩, ?_⟩
    rintro ⟨x, hx, rfl⟩
    rw [← he x (hw hx)]
    exact ⟨apply_mem hE' (trans hW hx), _, hx, rfl⟩
  have hs (x) (hx : x ∈ W) := hm.mpr ⟨x, hx, rfl⟩
  refine (h B hB hbc ?_ ?_ hs).elim fun q hq ↦ ⟨q, hq.1, fun x hx ↦ hq.2 _ (hs x hx)⟩
  · intro y hy
    obtain ⟨x, hx, rfl⟩ := hm.mp hy
    exact ZFSet.mem_inter.mpr ⟨((ht x hx x hx).elim id id).mem_left,
      he x (hw hx) ▸ hE.sub x (hw hx)⟩
  · intro y hy z hz
    obtain ⟨x, hx, rfl⟩ := hm.mp hy
    obtain ⟨b, hb, rfl⟩ := hm.mp hz
    exact ht x hx b hb

theorem bound (hc : IsCountablyClosedIn V Q) (hE : Represents V K C E)
    (he : ∀ x ∈ C, apply E x = v x) (hW : W ∈ V) (hw : W ⊆ C) (hwc : IsCountableIn V W)
    (ht : ∀ x ∈ W, ∀ y ∈ W, Q.Le (v x) (v y) ∨ Q.Le (v y) (v x)) :
    ∃ q ∈ Q.P, ∀ x ∈ W, Q.Le q (v x) :=
  boundBy hE he hW hw hwc ht fun _ hB hn hs hl _ ↦ closed_bound hc hB hn hs hl

end TopologyByExample.Forcing.NoNewReals.Closed
