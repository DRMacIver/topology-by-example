/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.PacketTests

/-!
# Uniform control of all but finitely many cosets

Apply the Baire lemma to additive closed predicates, then compare a
finite sample to each admissible one-vector extension. Subtraction
gives the predicate on every translate except for finitely many.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

theorem coset_tests {W : Flat} (hw : (W : Set V).Infinite) (a : V)
    {D : Set V} (hf : D.Finite) (h₀ : 0 ∉ D)
    (P : ℕ → Full → Prop) (hc : ∀ n, IsClosed {g | P n g})
    (ha : ∀ n, ∀ g h, P n g → P n h → P n (g + h))
    (hh : ∀ g ∈ fullSubgroup V, ∃ n, P n g) :
    ∃ (T : Window) (S : Set V) (n : ℕ), T.val ≤ W ∧ Disjoint (T.val : Set V) D ∧
      S.Finite ∧ ∀ x ∈ W, x ∉ S → P n (shift (a + x) (fullCode T.val)) := by
  obtain ⟨T, B, n, ht, hd, hb, htb, hm⟩ :=
    cell_baire hw hf h₀ (fun n ↦ shift a ⁻¹' {g | P n g})
      (fun n ↦ (hc n).preimage (continuous_shift a))
      fun _ _ _ h ↦ hh _ (affine_test h a)
  refine ⟨T, _, n, ht, htb.mono_right hd, T.barrier_finite hb, fun x hx hx' ↦ ?_⟩
  have hn : x ∉ T.val := fun h ↦ hx' (.inl h)
  have he : shift (a + x) (fullCode T.val) =
      shift a (fullCode (T.step x).val) + shift a (fullCode T.val) := by
    funext y
    change fullCode T.val (y + (a + x)) = _
    rw [← add_assoc]
    exact congrFun (shifted_sum hn) (y + a)
  rw [he]
  exact ha n _ _
    (hm _ (T.le_step x) (Window.step_le ht hx) (Window.step_disjoint htb hx'))
    (hm T.val le_rfl ht htb)

/-- Every pairing is eventually zero, with a tail depending on the test. -/
def NullPackets (f : ℕ → Packet) : Prop :=
  ∀ g ∈ fullSubgroup V, ∀ᶠ n in atTop, pairing g (f n) = 0

/-- Every pairing is eventually constant. -/
def StablePackets (f : ℕ → Packet) : Prop :=
  ∀ g ∈ fullSubgroup V, ∃ N : ℕ, ∀ i ≥ N, ∀ j ≥ N, pairing g (f i) = pairing g (f j)

variable {f : ℕ → Packet} {W : Flat} {D : Set V}

theorem NullPackets.off_finite (hf : NullPackets f) (hw : (W : Set V).Infinite)
    (a : V) (hd : D.Finite) (h₀ : 0 ∉ D) :
    ∃ (T : Window) (S : Set V), T.val ≤ W ∧ Disjoint (T.val : Set V) D ∧
      S.Finite ∧ ∀ᶠ n in atTop, ∀ x ∈ W, x ∉ S → T.norm (f n) (a + x) = 0 := by
  obtain ⟨T, S, N, ht, htb, hs, he⟩ := coset_tests hw a hd h₀
    (fun N g ↦ ∀ n ≥ N, pairing g (f n) = 0)
    (fun N ↦ by
      simp_rw [ofPred_forall]
      exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
        isClosed_eq (pairing_continuous (f n)) continuous_const)
    (fun _ g h h₁ h₂ n hn ↦ by rw [pairing_add, h₁ n hn, h₂ n hn, add_zero])
    fun g hg ↦ eventually_atTop.mp (hf g hg)
  refine ⟨T, S, ht, htb, hs, eventually_atTop.mpr ⟨N, fun n hn x hx hx' ↦ ?_⟩⟩
  rw [← pairing_window]
  exact he x hx hx' n hn

theorem StablePackets.off_finite (hf : StablePackets f) (hw : (W : Set V).Infinite) :
    ∃ (T : Window) (S : Set V) (N : ℕ), T.val ≤ W ∧ S.Finite ∧
      ∀ x ∈ W, x ∉ S → ∀ i ≥ N, ∀ j ≥ N, T.norm (f i) x = T.norm (f j) x := by
  obtain ⟨T, S, N, ht, _, hs, he⟩ := coset_tests hw 0 finite_empty (notMem_empty _)
    (fun N g ↦ ∀ i ≥ N, ∀ j ≥ N, pairing g (f i) = pairing g (f j))
    (fun N ↦ by
      simp_rw [ofPred_forall]
      exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
        isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
          isClosed_eq (pairing_continuous (f i)) (pairing_continuous (f j)))
    (fun _ g h h₁ h₂ i hi j hj ↦ by
      rw [pairing_add, pairing_add, h₁ i hi j hj, h₂ i hi j hj]) hf
  refine ⟨T, S, N, ht, hs, fun x hx hx' i hi j hj ↦ ?_⟩
  simpa only [zero_add, pairing_window] using he x hx hx' i hi j hj

end TopologyByExample.ConnectedCuts.Boolean
