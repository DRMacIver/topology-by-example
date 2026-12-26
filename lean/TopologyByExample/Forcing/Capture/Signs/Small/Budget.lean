/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Tail
import Mathlib.Tactic.Ring

/-!
# Localizing the answers for a single budget

For a prescribed list width we may choose the order of the tickets depending
on that width. The number of distinct answers, even after collecting all
earlier cutoffs and all the parameters of one finite set, then fits into
a root of the prescribed budget.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}


open Filter CreatureQSet

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {L x Y e H N z : ZFSet.{u}} {Q : ℕ} {b c r : ℕ → ℕ}
  {A G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {K Γ : ZFSet.{u} → ZFSet.{u} → Prop}
  {v R : ZFSet.{u} → Prop}

private theorem product_bound {k d W : ℕ} (hk : k + 2 ≤ W) (hd : d ≤ W) :
    (k + 1) * d * ((k + 1) * W + 2) ≤ W ^ 8 := by
  have hk' : k + 1 ≤ W := by omega
  have hw : (k + 1) * W + 2 ≤ W ^ 2 := calc
    _ ≤ (k + 1) * W + W := by omega
    _ = (k + 2) * W := by ring
    _ ≤ W ^ 2 := by rw [sq]; exact Nat.mul_le_mul_right _ hk
  calc
    _ ≤ W * W * W ^ 2 := Nat.mul_le_mul (Nat.mul_le_mul hk' hd) hw
    _ = W ^ 4 := by ring
    _ ≤ W ^ 8 := Nat.pow_le_pow_right (by omega) (by decide)

omit [TransitiveModel V] in
theorem answers_table (F : Frame V S X B) (he : Matrix S B b e) (hb : Bound M b)
    (ht : Ternary S B G) :
    ∃ H, Alphabet M ZFSet.omega H ∧ Capture.Trace.Table S B H (answers S e G) := by
  obtain ⟨H, hh, hh'⟩ := box hb
  have h := F.alg
  have hω := F.naturals
  refine ⟨H, hh, ?_, ?_⟩
  · unfold answers entry
    trace_def h [F.small_unary, ht, binary_row h he.test]
  · rintro z _ j hj x _ ⟨hs, hx, q, _, _, u, hu, l, hl, _, h'⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    exact (hh' n x).mpr (he.bound u (hs.2 hu) l hl n x hx h')

omit [TransitiveModel V] in
theorem draw_small (ha : Domain S) (hL : Letters V L) (he : Matrix S B b e)
    (hg : Picks S B (Piece S L e H K) G) (hp : Picks S B (Options S G (Q + 3)) A)
    (hw : ∀ᶠ k in atTop, w Q k ≤ r k) (hz : z ∈ S) :
    ∀ᶠ k in atTop, (entries S (answers S e (Draw S L e G A)) z k).encard ≤ r k := by
  let U := {u | u ∈ (unpack z).2}
  by_cases hs : Small S (unpack z).2
  · filter_upwards [hw, eventually_ge_atTop (Q + 3),
      (w_tendsto (Q + 3)).eventually (eventually_ge_atTop U.ncard)] with k hk hk' hu
    let T := {n | n ∈ zfNat.{u} (k + 1)}
    let I := T ×ˢ U
    have hi : I.encard ≤ (((k + 1) * U.ncard : ℕ) : ℕ∞) := by
      rw [Set.encard_prod, Nat.cast_mul, hs.1.cast_ncard_eq]
      exact (congrArg (· * U.encard) (size_zfNat _)).le
    let R (p : ZFSet.{u} × ZFSet.{u}) (x : ZFSet.{u}) :=
      x ∈ outputs e (Draw S L e G A) z p.1 p.2 (zfNat k)
    have hh (p) (h : p ∈ I) : {x | R p x}.encard ≤ (((k + 1) * w (Q + 3) k + 2 : ℕ) : ℕ∞) :=
      draw_bound ha hL he hg hp hz (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) h.1)
        h.2 k
    refine (Set.encard_le_encard ?_).trans ((collect_bound hi hh).trans (Nat.cast_le.mpr ?_))
    · rintro x ⟨_, _, hx, n, hn, hnk, u, hu, l, hl, hdraw, hE⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hh : n ≤ k := zfNat_subset_iff.mp (show zfNat.{u} n ⊆ zfNat k from hnk)
      exact ⟨(zfNat n, u), ⟨zfNat_mem_iff.mpr (Nat.lt_succ_of_le hh), hu⟩, hx, l, hl, hdraw, hE⟩
    · exact (product_bound (add_two_le_w hk') hu).trans ((w_pow 3 hk').le.trans hk)
  refine .of_forall fun k ↦ ?_
  have hh : entries S (answers S e (Draw S L e G A)) z k = ∅ :=
    Set.eq_empty_iff_forall_notMem.mpr fun _ hx ↦ hs hx.2.1
  simp [hh]

end TopologyByExample.Forcing.CaptureSmall
