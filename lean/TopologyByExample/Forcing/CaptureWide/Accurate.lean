/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWide.LiftThin
public import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Preservation after a ccc forcing

The closed extension preserves countable data and old chain conditions.
When a fixed ccc order is forced over both models, the resulting models
still have these two preservation properties. Code an arbitrary poset in
the smaller extension by a graph on an ordinal and apply sparsity to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {X Y A E f α : ZFSet.{u}}

open CaptureStart

variable {V W L : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] [TransitiveModel L]
  {N : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Preservation of countable data and chain conditions. -/
structure Accurate (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W] : Prop
    extends FixedCounts V W where
  /-- Old ccc orders remain ccc. -/
  thin : ∀ Q : ForcingPoset V, HasCCC V Q → ThinIn W Q

/-- Composing extensions that preserve the two properties. -/
theorem Accurate.transitive (h : Accurate V W) (h' : Accurate W L) : Accurate V L :=
  ⟨h.toFixedCounts.transitive h'.toFixedCounts, fun Q hQ ↦ h'.thin (Q.lift h.sub)
    (fun _ ha ht ↦ h.thin _ hQ _ ha ht.1 ht.2)⟩

/-- Closed extensions preserve the two properties. -/
theorem ClosedOver.accurate (h : ClosedOver M N) : Accurate M.carrier N.carrier :=
  ⟨h.fixed, fun _ hQ _ ha hs hh ↦ h.ccc hQ _ ha ⟨hs, hh⟩⟩

/-- The two models obtained by forcing with the same ccc order have the
same countable subsets of sets of the smaller model. -/
theorem ClosedOver.fixed_after (h : ClosedOver M N) (hc : HasCCC M.carrier P)
    (hG : IsGeneric (P.lift h.fixed.sub) G) :
    FixedCounts (M.extend P (generic_ground hG)).carrier (N.extend _ hG).carrier := by
  obtain ⟨Q, hQ, H, hH, rfl⟩ := h
  obtain ⟨hG', hcomm⟩ := prod_generic_comm M Q P hH _ rfl rfl rfl hG
  obtain ⟨hH', he⟩ := hcomm (Q.lift (subset_genericExtension P hG'.one_mem)) rfl rfl rfl
  rw [he]
  exact ⟨subset_genericExtension _ hH'.one_mem, closed_after hQ hc hG' _ hH'⟩

/-- Reindexing a thin relation by an internal bijection. -/
theorem thin_reindex {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hX : X ∈ V) (hf : f ∈ V) (hi : IsBijection Y X f)
    (h : Thin V X R) : Thin V Y (fun i j ↦ R (apply f i) (apply f j)) := by
  intro B hb hs hh
  let A := ZFSet.sep (fun x ↦ ∃ i ∈ B, ZFSet.pair i x ∈ f) X
  have ha : A ∈ V := sep_mem_of_definable (by zfdef) hX
  have hcnt : IsCountableIn V A := by
    refine h A ha ZFSet.sep_subset ?_
    intro x hx y hy hn
    obtain ⟨-, i, h₁, hx⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨-, j, h₂, hy⟩ := ZFSet.mem_sep.mp hy
    have hu := isFunction_of_isFunc hi.1.1
    rw [← apply_eq_of_mem hu hx, ← apply_eq_of_mem hu hy]
    exact hh i h₁ j h₂ (fun he ↦ hn (hu.2 _ _ _ hx (he.symm ▸ hy)))
  refine SouslinPair.countable_of_relation hb ha hcnt
    (R := fun i x ↦ ZFSet.pair i x ∈ f) (by zfdef) ?_ ?_
  · intro i hi'
    obtain ⟨x, hx, -⟩ := hi.1.1.2 i (hs hi')
    exact ⟨x, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hi.1.1.1 hx)).2,
      i, hi', hx⟩, hx⟩
  exact fun i hi' j hj x hx ↦ hi.1.2 i (hs hi') j (hs hj) x (ZFSet.mem_sep.mp hx).1

/-- Thinness can also be recovered from the relation on indices. -/
theorem thin_of_reindex {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hY : Y ∈ V) (hf : f ∈ V) (hi : IsBijection Y X f)
    (h : Thin V Y (fun i j ↦ R (apply f i) (apply f j))) : Thin V X R := by
  intro A ha hs hh
  let B := ZFSet.sep (fun i ↦ ∃ x ∈ A, ZFSet.pair i x ∈ f) Y
  have hb : B ∈ V := sep_mem_of_definable (by zfdef) hY
  have hu := isFunction_of_isFunc hi.1.1
  have hcnt : IsCountableIn V B := by
    refine h B hb ZFSet.sep_subset ?_
    intro i hi' j hj hn
    obtain ⟨h₁, x, hx, hi'⟩ := ZFSet.mem_sep.mp hi'
    obtain ⟨h₂, y, hy, hj⟩ := ZFSet.mem_sep.mp hj
    rw [apply_eq_of_mem hu hi', apply_eq_of_mem hu hj]
    exact hh x hx y hy (fun he ↦ hn (hi.1.2 i h₁ j h₂ _ (hs hx) hi' (he.symm ▸ hj)))
  refine SouslinPair.countable_of_relation ha hb hcnt
    (R := fun x i ↦ ZFSet.pair i x ∈ f) (by zfdef) ?_ ?_
  · intro x hx
    obtain ⟨i, hi', h⟩ := hi.2.2 x (hs hx)
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi', x, hx, h⟩, h⟩
  exact fun _ _ _ _ _ _ ↦ hu.2 _ _ _

/-- The two properties after moving the ccc order. -/
theorem ClosedOver.after (h : ClosedOver M N) (hc : HasCCC M.carrier P)
    (hG : IsGeneric (P.lift h.fixed.sub) G) :
    Accurate (M.extend P (generic_ground hG)).carrier (N.extend _ hG).carrier := by
  let W := M.extend P (generic_ground hG)
  let L := N.extend _ hG
  have hfix := h.fixed_after hc hG
  refine ⟨hfix, fun Q hQ ↦ ?_⟩
  obtain ⟨α, ha, ho, f, hf, hi⟩ := exists_hasBijectionIn_ordinal Q.P_mem
  have hα := (isOrdinal_mem_genericExtension_iff (generic_ground hG) ho).mp ha
  let E := ZFSet.pairSep (fun i j ↦ Q.Compat (apply f i) (apply f j)) α α
  have hd : Definable2 W.carrier Q.Compat := (Q.delta0_compat 0 1).toDefinable
  have he : E ∈ W.carrier := by
    exact pairSep_mem (by zfdef [hd, CaptureVertices.def_app (V := W.carrier),
      CaptureVertices.app_mem (V := W.carrier)]) ha ha
  have hr {i j} (hu : i ∈ α) (hv : j ∈ α) :
      ZFSet.pair i j ∈ E ↔ Q.Compat (apply f i) (apply f j) :=
    Filling.pair_mem_pairSep.trans ((and_iff_right hu).trans (and_iff_right hv))
  have ht : Sparse W.carrier α E := by
    have hh := thin_reindex Q.P_mem hf hi (R := Q.Incompat)
      (fun _ ha hs h ↦ hQ _ ha ⟨hs, h⟩)
    exact fun _ hB hs h ↦ hh _ hB hs fun _ hi _ hj hn ↦
      mt (hr (hs hi) (hs hj)).mpr (h _ hi _ hj hn)
  have ht' := h.sparse hc hG hα he ht
  exact thin_of_reindex (hfix.sub ha) (hfix.sub hf) hi (R := Q.Incompat)
    (fun _ hB hs h ↦ ht' _ hB hs fun _ hi _ hj hn ↦ mt (hr (hs hi) (hs hj)).mp (h _ hi _ hj hn))

end TopologyByExample.Forcing.CaptureWide
