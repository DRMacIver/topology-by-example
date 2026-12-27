/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.LowerSets

/-!
# Partitioning small subsets into inclusion antichains

Following the colouring argument of bof in MathOverflow question 466239,
record the order type and the colours of shorter restrictions. A single choice
of representatives of downward closures handles both limit and successor types.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

namespace LowerSets

open scoped Ordinal

variable {X K : Type} [LinearOrder X] [WellFoundedLT X] {κ : Cardinal.{0}}

omit [LinearOrder X] [WellFoundedLT X] in
private theorem ordinal_labels (hk : #K = 2 ^ κ) :
    Nonempty (Iio (Order.succ κ).ord ↪ K) := by
  rw [← lift_mk_le', lift_uzero, Ordinal.cardinalMk_Iio, card_ord, hk]
  exact Cardinal.lift_le.mpr (Order.succ_le_iff.mpr (cantor _))

omit [WellFoundedLT X] in
private theorem list_labels (h : ℵ₀ ≤ κ) (hk : #K = 2 ^ κ) (U : Set X) :
    Nonempty ((rep κ U → K) ↪ K) := by
  apply (Cardinal.le_def _ _).mp
  have hK : ℵ₀ ≤ #K := h.trans ((cantor κ).le.trans_eq hk.symm)
  rw [mk_arrow, lift_id, lift_id]
  refine (power_le_power_left (aleph0_pos.trans_le hK).ne' (mk_rep κ U)).trans_eq ?_
  rw [hk, ← power_mul, mul_eq_self h]

theorem exists_coloring (h : ℵ₀ ≤ κ) (hk : #K = 2 ^ κ) :
    ∃ f : Set X → K, ∀ s t : Set X, #s ≤ κ → #t ≤ κ → s ⊆ t → f s = f t → s = t := by
  classical
  have hK : ℵ₀ ≤ #K := h.trans ((cantor κ).le.trans_eq hk.symm)
  have : Nonempty K := mk_ne_zero_iff.mp (aleph0_pos.trans_le hK).ne'
  let z : K := Classical.ofNonempty
  obtain ⟨p⟩ := (Cardinal.le_def (K × K) K).mp (by
    rw [mk_prod, lift_id, mul_eq_self hK])
  obtain ⟨e⟩ := ordinal_labels hk
  have ht (s : Set X) (hs : #s ≤ κ) : typeLT s < (Order.succ κ).ord := by
    rwa [lt_ord, Ordinal.card_type, Order.lt_succ_iff]
  let lab (s : Set X) := if hs : #s ≤ κ then e ⟨typeLT s, ht s hs⟩ else z
  let pack (U : Set X) (v : X → K) :=
    (list_labels h hk U).some fun i ↦ v i
  let wf : WellFounded (fun s t : Set X ↦ typeLT s < typeLT t) :=
    InvImage.wf (fun s : Set X ↦ typeLT s) wellFounded_lt
  let f : Set X → K := wf.fix fun s rec ↦ p (lab s, pack (below s) fun b ↦
    if hb : b ∈ below s then rec (s ∩ Iio b) (shorter_restriction hb) else z)
  let v (s : Set X) (b : X) := if b ∈ below s then f (s ∩ Iio b) else z
  have he (s) : f s = p (lab s, pack (below s) (v s)) := WellFounded.fix_eq _ _ _
  refine ⟨f, fun s ↦ ?_⟩
  induction s using wf.induction with
  | h s ih =>
    intro t hs ht' hst hft
    rw [he s, he t] at hft
    obtain ⟨h1, h2⟩ := Prod.mk.inj (p.injective hft)
    have heq : typeLT s = typeLT t := by
      simp only [lab, dite_eq_left hs, dite_eq_left ht'] at h1
      exact congrArg Subtype.val (e.injective h1)
    have hb := below_eq hst heq
    rw [← hb] at h2
    have hw := (list_labels h hk (below s)).some.injective h2
    apply eq_of_restrictions hs hst hb
    intro b hbr
    have hbs : b ∈ below s := (below_rep hs) ▸
      (show b ∈ below (rep κ (below s)) from ⟨b, hbr, le_rfl⟩)
    have hbt : b ∈ below t := hb ▸ hbs
    apply ih _ (shorter_restriction hbs)
    · exact (mk_le_mk_of_subset inter_subset_left).trans hs
    · exact (mk_le_mk_of_subset inter_subset_left).trans ht'
    · exact inter_subset_inter_left _ hst
    · simpa only [v, hbs, hbt, ite_true] using congrFun hw ⟨b, hbr⟩

end LowerSets

/-- For infinite `κ`, the subsets of size at most `κ` of an arbitrary set are a
union of at most `2 ^ κ` inclusion antichains. -/
theorem color_small_sets (X K : Type) {κ : Cardinal.{0}} (h : ℵ₀ ≤ κ) (hk : #K = 2 ^ κ) :
    ∃ f : Set X → K, ∀ s t : Set X, #s ≤ κ → #t ≤ κ → s ⊆ t → f s = f t → s = t := by
  let : LinearOrder X := WellOrderingRel.isWellOrder.linearOrder
  have : WellFoundedLT X := (WellOrderingRel.isWellOrder (α := X)).wf
  exact LowerSets.exists_coloring h hk

end TopologyByExample.NoetherianBase
