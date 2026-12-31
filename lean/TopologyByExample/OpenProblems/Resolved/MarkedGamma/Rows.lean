/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.MarkedGamma.Markers
import TopologyByExample.Theorems.GammaJordan
import TopologyByExample.Theorems.MillerConsequencesTau
import Mathlib.Topology.MetricSpace.Perfect

/-!
# Selecting τ-covers from open n-covers

Each round excludes one specified singleton pattern from the points of one marker.
There are enough distinct patterns to obtain an n-cover. The even and odd rounds
test opposite markers, so the two points realizing any sequence of choices have
incomparable membership sets modulo finite differences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.MarkedGamma

noncomputable section

open GammaPair SelectionPrinciples

variable {Z : Type} {r : Z → Bits}

private def row (r : Z → Bits) (b : Bool) (n : ℕ) (k : Fin (2 * n + 3)) : Set Z :=
  {x | r x 0 ≠ b ∨ ∃ t : Fin (2 * n + 3),
    r x (Nat.pair n t + 1) ≠ decide (k = t)}

private theorem open_row [TopologicalSpace Z] (hr : Continuous r)
    (b : Bool) (n : ℕ) (k : Fin (2 * n + 3)) :
    IsOpen (row r b n k) := by
  have ho (i : ℕ) (c : Bool) : IsOpen {x : Z | r x i ≠ c} :=
    (isOpen_discrete {t : Bool | t ≠ c}).preimage ((continuous_apply i).comp hr)
  unfold row
  rw [ofPred_or, ofPred_exists]
  exact (ho _ _).union (isOpen_iUnion fun _ => ho _ _)

private theorem missing {x : Z} {b : Bool} {A : Set ℕ} {f : ℕ → ℕ}
    (hx : r x = marked b A f) {n : ℕ} (hn : n ∈ A) {k : Fin (2 * n + 3)}
    (hk : f (2 * n + b.toNat) = k.val) : x ∉ row r b n k := by
  rintro (h | ⟨t, h⟩)
  · exact h (hx ▸ marked_zero b A f)
  · apply h
    rw [hx, Bool.eq_iff_iff, marked_pair, decide_eq_true_eq, hk, Fin.val_inj]
    exact and_iff_right hn

private theorem single {b : Bool} {n : ℕ} {k : Fin (2 * n + 3)}
    (h0 : variants (fun _ => false) ⊆ range r) :
    ∃ x ∉ row r b n k, ∀ m, n ≠ m → ∀ j, x ∈ row r b m j := by
  obtain ⟨x, hx⟩ := h0 (single_mem b n (fun _ => k.val))
  refine ⟨x, missing hx rfl rfl, fun m hm j => Or.inr ⟨j, ?_⟩⟩
  simp only [hx, decide_true, ne_eq, marked_pair, mem_singleton_iff,
    hm.symm, false_and, not_false_eq_true]

private theorem disjoint_misses {x : Z} {b : Bool} {n : ℕ} {k j : Fin (2 * n + 3)}
    (hk : x ∉ row r b n k) (hj : x ∉ row r b n j) : k = j := by
  have aux (i : Fin (2 * n + 3)) (h : x ∉ row r b n i) :
      r x (Nat.pair n j + 1) = decide (i = j) :=
    by_contra fun he => h (Or.inr ⟨j, he⟩)
  exact of_decide_eq_true ((aux k hk).symm.trans ((aux j hj).trans (decide_eq_true rfl)))

private theorem row_cover [TopologicalSpace Z] (hr : Continuous r)
    (h0 : variants (fun _ => false) ⊆ range r)
    (m : ℕ) (b : Bool) :
    range (row r b (m / 2)) ∈ SpmAndArxivSurveys.openNCovers Z (m + 1) := by
  classical
  let n := m / 2
  have hne : Set.univ ∉ range (row r b n) := by
    rintro ⟨k, hk⟩
    obtain ⟨x, hx, -⟩ := single (b := b) (k := k) h0
    exact hx (hk ▸ mem_univ x)
  have hsub (F : Finset Z) (hF : F.card ≤ m + 1) :
      ∃ U ∈ range (row r b n), (F : Set Z) ⊆ U := by
    by_contra h
    have miss (k : Fin (2 * n + 3)) : ∃ x : F, x.val ∉ row r b n k := by
      obtain ⟨x, hx, hx'⟩ := not_subset.mp
        (show ¬ (F : Set Z) ⊆ row r b n k from fun h' => h ⟨_, mem_range_self k, h'⟩)
      exact ⟨⟨x, hx⟩, hx'⟩
    choose x hx using miss
    have hi : Function.Injective x := fun i j he => disjoint_misses (hx i) (he ▸ hx j)
    have hc := Fintype.card_le_of_injective x hi
    rw [Fintype.card_fin, Fintype.card_coe] at hc
    omega
  refine ⟨⟨⟨?_, fun z => ?_, hne⟩, forall_mem_range.mpr (open_row hr b n)⟩, hne, hsub⟩
  · exact ⟨_, mem_range_self ⟨0, by omega⟩⟩
  · obtain ⟨U, hu, hz⟩ := hsub {z} (by simp)
    exact ⟨U, hu, hz (Finset.mem_singleton_self _)⟩

private def side (m : ℕ) := decide (m % 2 = 1)

private theorem side_two (n : ℕ) (b : Bool) : side (2 * n + b.toNat) = b := by
  cases b <;> simp [side, Nat.add_mod]

private theorem half_two (n : ℕ) (b : Bool) : (2 * n + b.toNat) / 2 = n := by
  cases b <;> simp only [Bool.toNat_true, Bool.toNat_false] <;> omega

private theorem not_tau [TopologicalSpace Z] (hr : Continuous r)
    (h0 : variants (fun _ => false) ⊆ range r)
    (hpat : ∀ f : ℕ → ℕ, ∃ A : Set ℕ, A.Infinite ∧ ∀ b, marked b A f ∈ range r) :
    ¬ SpmAndArxivSurveys.SelectionS1On (SpmAndArxivSurveys.tauCovers Z) := by
  intro hs
  let C (m : ℕ) := range (row r (side m) (m / 2))
  obtain ⟨U, hu, ht⟩ := hs C fun m => row_cover hr h0 m (side m)
  have sel (b : Bool) (n : ℕ) : ∃ k, row r b n k = U (2 * n + b.toNat) := by
    have h := hu (2 * n + b.toNat)
    unfold C at h
    rw [side_two, half_two] at h
    exact h
  choose k hk using sel
  let f (m : ℕ) := (k (side m) (m / 2)).val
  have hf (n : ℕ) (b : Bool) : f (2 * n + b.toNat) = (k b n).val := by
    unfold f
    rw [side_two, half_two]
  obtain ⟨A, ha, hp⟩ := hpat f
  choose x hx using hp
  have diff (b : Bool) : {V ∈ range U | x (!b) ∈ V ∧ x b ∉ V}.Infinite := by
    let W (n : ℕ) := row r b n (k b n)
    have inj : Function.Injective W := by
      intro n m h
      by_contra hne
      obtain ⟨z, hz, hz'⟩ := single (b := b) (k := k b n) h0
      exact hz (show z ∈ W n from h.symm ▸ (hz' m hne (k b m) : z ∈ W m))
    refine (ha.image inj.injOn).mono ?_
    rintro _ ⟨n, hn, rfl⟩
    refine ⟨⟨_, (hk b n).symm⟩, Or.inl ?_, missing (hx b) hn (hf n b)⟩
    rw [hx, marked_zero]
    cases b <;> decide
  exact (ht.2.2 (x true) (x false)).elim (diff false) (diff true)

/-- **TBE-OP-3759**. Under CH there is a γ-set of reals with a sequence of open
(n+1)-covers from which no τ-cover can be selected one member at a time. -/
public theorem op3759 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SpmAndArxivSurveys.TsabanS1OnTauStrictlyStrongerThanS1OmegaTau := by
  obtain ⟨X, hX, h0, hp⟩ := exists_marked ch
  obtain ⟨e, -, hec, hei⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    Cardinal.not_countable_real
  let φ : X ≃ₜ (e '' X) := (hec.isClosedEmbedding hei).isEmbedding.homeomorphImage X
  let r : ↥(e '' X) → Bits := fun y => (φ.symm y).val
  have hr : Continuous r := continuous_subtypeVal.comp φ.symm.continuous
  have hsub : X ⊆ range r := fun x hx =>
    ⟨φ ⟨x, hx⟩, by simp [r]⟩
  refine ⟨e '' X, ?_, not_tau hr (h0.trans hsub) (fun f => ?_)⟩
  · intro 𝒰 h𝒰
    obtain ⟨U, hu, hγ⟩ := hX.of_continuous_surjective φ φ.continuous φ.surjective 𝒰 h𝒰
    exact ⟨U, hu, gammaCovers_subset_tauCovers hγ⟩
  · obtain ⟨A, ha, hA⟩ := hp f
    exact ⟨A, ha, fun b => hsub (hA b)⟩

end

end TopologyByExample.OpenProblems.Resolved.MarkedGamma
