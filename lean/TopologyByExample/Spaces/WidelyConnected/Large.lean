/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.WidelyConnected.Count
public import TopologyByExample.Spaces.WidelyConnected.Selector
public import TopologyByExample.Spaces.WidelyConnected.Tails
public import TopologyByExample.Theorems.TinyBundle050
public import Mathlib.Order.Prod.Lex.Basic

/-!
# Widely connected Tychonoff spaces of large cardinality

We use the construction principle of Lipham, *Large widely-connected spaces*
(arXiv:1611.02303), with a finite-projection variant of the folding idea in
Smith, *Generating large indecomposable continua*, Pacific J. Math. 62 (1976),
pp. 589–591. The coordinate order consists of countably many successive copies
of a linear order. Repeating a labelling in each copy makes every disagreement
cofinal. The frontier selector then has exactly as many points as labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.LiphamLarge

open Cardinal

variable {α : Type} [LinearOrder α]

/-- The label on each successive copy of the order is the same. -/
def repeatLabel (f : α → Bool) (i : ℕ ×ₗ α) : Bool := f (ofLex i).2

theorem cofinalDifference_repeatLabel {f g : α → Bool} (h : f ≠ g) :
    CofinalDifference (repeatLabel f) (repeatLabel g) := by
  obtain ⟨a, ha⟩ := Function.ne_iff.mp h
  intro i
  exact ⟨toLex ((ofLex i).1 + 1, a), Prod.Lex.lt_iff.mpr (.inl (Nat.lt_succ_self _)), ha⟩

theorem exists_large_selector (α : Type) [LinearOrder α] [Infinite α] :
    ∃ z : (α → Bool) → Cube (ℕ ×ₗ α), Injective z ∧ IsConnected (range z) ∧
      ∀ S ⊆ range z, IsPreconnected S → ¬S.Subsingleton → Dense S := by
  have he : #(ℕ ×ₗ α) = #α := by
    rw [mk_congr ofLex, mk_prod, lift_id, lift_id, mk_nat, aleph0_mul_mk_eq]
  have hs : #{U : Set (Cube (ℕ ×ₗ α)) // IsOpen U} ≤ #(α → Bool) := by
    refine (mk_open_le _).trans ?_
    rw [he, mk_arrow, lift_id, lift_id, mk_bool]
  obtain ⟨e⟩ := (le_def _ _).mp hs
  have : Nonempty {U : Set (Cube (ℕ ×ₗ α)) // IsOpen U} := ⟨⟨∅, isOpen_empty⟩⟩
  have : Nonempty (Cube (ℕ ×ₗ α)) := ⟨low _⟩
  exact exists_widely_connected_selector (C := fun f ↦ tailClass (repeatLabel f))
    (fun _ ↦ dense_tailClass _) (fun _ ↦ preconnected_tailClass _)
    (fun _ _ h ↦ (cofinalDifference_repeatLabel h).disjoint)
    (fun _ _ h _ hc _ _ hx hy hx' hy' ↦ (cofinalDifference_repeatLabel h).dense hc hx hy hx' hy')
    (invFun e) (invFun_surjective e.injective)

/-- For every infinite cardinal `κ` there is a widely connected Tychonoff space of
cardinality `2 ^ κ`. -/
theorem exists_cardinal {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ (W : Type) (_ : TopologicalSpace W), T35Space W ∧ Nontrivial W ∧ ConnectedSpace W ∧
      #W = 2 ^ κ ∧ WidelyConnectedSpace W := by
  let α := κ.ord.ToType
  have ha : #α = κ := mk_ord_toType κ
  have : Infinite α := aleph0_le_mk_iff.mp (ha.symm ▸ hκ)
  obtain ⟨z, hz, hc, hd⟩ := exists_large_selector α
  have he : #(range z) = 2 ^ κ := by
    rw [mk_range_eq z hz, mk_arrow, lift_id, lift_id, mk_bool, ha]
  have : Infinite (range z) := aleph0_le_mk_iff.mp (by rw [he]; exact hκ.trans (cantor _).le)
  have : ConnectedSpace (range z) := isConnected_iff_connectedSpace.mp hc
  refine ⟨range z, inferInstance, inferInstance, inferInstance, inferInstance, he, ?_⟩
  refine { dense_of_preconnected := fun S hs hn ↦ ?_ }
  apply IsInducing.subtypeVal.dense_iff.mpr
  have hsub : (Subtype.val '' S : Set (Cube (ℕ ×ₗ α))) ⊆ range z := by
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hnt : ¬(Subtype.val '' S : Set (Cube (ℕ ×ₗ α))).Subsingleton := fun h ↦ hn
    fun _ hx _ hy ↦ Subtype.ext (h (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  have h := hd _ hsub (hs.image _ continuous_subtypeVal.continuousOn) hnt
  exact fun x ↦ h x.val

end TopologyByExample.LiphamLarge
