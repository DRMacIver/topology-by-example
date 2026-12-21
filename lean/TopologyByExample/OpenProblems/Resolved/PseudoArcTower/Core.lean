/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Analysis.Real.Cardinality

/-!
# A thin set meeting every closed set with full first projection

In a compact subset `Q` of the countable power of the line there is a `G_δ` set `M` on which the
first coordinate is injective with values in a Cantor set, and which meets every closed subset
of `Q` whose first projection contains the unit interval. Points of the Cantor set code closed
sets, and `M` picks the lexicographically least point of each coded set over its code. This is
the device of Rubin, Schori and Walsh.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.PseudoArcTower

local notation "R" => (ℕ → ℝ)

/-- A nonempty compact set of sequences has a lexicographically least point. -/
theorem exists_lex_least {K : Set R} (hc : IsCompact K) (hne : K.Nonempty) :
    ∃ x ∈ K, ∀ y ∈ K, ∀ n, (∀ i < n, y i = x i) → x n ≤ y n := by
  let next (n : ℕ) (S : Set R) : Set R := {x ∈ S | ∀ y ∈ S, x n ≤ y n}
  let L : ℕ → Set R := fun n ↦ Nat.rec K next n
  have hs (n : ℕ) : L (n + 1) = {x ∈ L n | ∀ y ∈ L n, x n ≤ y n} := rfl
  have hL (n : ℕ) : IsCompact (L n) ∧ (L n).Nonempty := by
    induction n with
    | zero => exact ⟨hc, hne⟩
    | succ n ih =>
      obtain ⟨x, hx, hm⟩ := ih.1.exists_isMinOn ih.2 (continuous_apply n).continuousOn
      have he : L (n + 1) = L n ∩ {z | z n ≤ x n} := by
        ext z
        rw [hs]
        exact ⟨fun h ↦ ⟨h.1, h.2 x hx⟩, fun h ↦ ⟨h.1, fun y hy ↦ h.2.trans (hm hy)⟩⟩
      exact ⟨he ▸ ih.1.inter_right (isClosed_le (continuous_apply n) continuous_const),
        x, hx, fun y hy ↦ hm hy⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed L
    (fun n _ h ↦ h.1) (fun n ↦ (hL n).2) (hL 0).1 (fun n ↦ (hL n).1.isClosed)
  have hx' := mem_iInter.mp hx
  refine ⟨x, hx' 0, fun y hy n hn ↦ ?_⟩
  have hy' : ∀ m ≤ n, y ∈ L m := by
    intro m hm
    induction m with
    | zero => exact hy
    | succ m ih =>
      refine ⟨ih (by omega), fun z hz ↦ ?_⟩
      rw [hn m (by omega)]
      exact (hx' (m + 1)).2 z hz
  exact (hx' (n + 1)).2 y (hy' n le_rfl)

/-- A `G_δ` selection meeting every closed set whose first projection contains the interval. -/
theorem exists_core {Q : Set R} (hQ : IsCompact Q) :
    ∃ M : Set R, IsGδ M ∧ (∀ x ∈ M, ∀ y ∈ M, x 0 = y 0 → x = y) ∧
      IsTotallyDisconnected ((fun x : R ↦ x 0) '' M) ∧
      ∀ K ⊆ Q, IsClosed K → Icc (0 : ℝ) 1 ⊆ (fun x : R ↦ x 0) '' K → (K ∩ M).Nonempty := by
  obtain ⟨ι, hι, hcont, hinj⟩ := isClosed_Icc.exists_nat_bool_injection_of_not_countable
    (C := Icc (0 : ℝ) 1) (by
      rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_Icc_real zero_lt_one]
      exact Cardinal.aleph0_lt_continuum.not_ge)
  let B := countableBasis R
  have hB : B.Countable := countable_countableBasis R
  have hne : B.Nonempty := by
    obtain ⟨V, hV, -⟩ := (isBasis_countableBasis R).exists_subset_of_mem_open
      (mem_univ (0 : R)) isOpen_univ
    exact ⟨V, hV⟩
  obtain ⟨U, hU⟩ := hB.exists_eq_range hne
  have hUo (k : ℕ) : IsOpen (U k) :=
    isOpen_of_mem_countableBasis (show U k ∈ B from hU ▸ mem_range_self k)
  let G : Set (R × (ℕ → Bool)) :=
    {z | z.1 ∈ Q ∧ z.1 0 = ι z.2 ∧ ∀ k, z.2 k = true → z.1 ∉ U k}
  have hG : IsCompact G := by
    refine (hQ.prod isCompact_univ).of_isClosed_subset ?_ fun z hz ↦ ⟨hz.1, mem_univ _⟩
    have h1 : IsClosed {z : R × (ℕ → Bool) | z.1 0 = ι z.2} :=
      isClosed_eq (by fun_prop) (hcont.comp continuous_snd)
    suffices h2 : IsClosed {z : R × (ℕ → Bool) | ∀ k, z.2 k = true → z.1 ∉ U k} from
      (hQ.isClosed.preimage continuous_fst).inter (h1.inter h2)
    rw [ofPred_forall]
    refine isClosed_iInter fun k ↦ ?_
    have : IsClosed ({z : R × (ℕ → Bool) | z.2 k = false} ∪ {z | z.1 ∉ U k}) :=
      (isClosed_eq (by fun_prop) continuous_const).union
        ((hUo k).isClosed_compl.preimage continuous_fst)
    convert this using 1
    ext z
    simp only [mem_ofPred_eq, mem_union]
    cases z.2 k <;> simp
  let F : Set R := Prod.fst '' G
  have hF : IsCompact F := hG.image continuous_fst
  let bad (n m : ℕ) : Set R := {x | ∃ y ∈ F, y 0 = x 0 ∧ (∀ i < n, y i = x i) ∧
    y n + 1 / (m + 1 : ℝ) ≤ x n}
  have hbad (n m : ℕ) : IsClosed (F ∩ bad n m) := by
    let W : Set (R × R) := (F ×ˢ F) ∩ {z | z.2 0 = z.1 0 ∧ (∀ i < n, z.2 i = z.1 i) ∧
      z.2 n + 1 / (m + 1 : ℝ) ≤ z.1 n}
    have hW : IsCompact W := by
      have h1 : IsClosed {z : R × R | z.2 0 = z.1 0} := isClosed_eq (by fun_prop) (by fun_prop)
      have h2 : IsClosed {z : R × R | ∀ i < n, z.2 i = z.1 i} := by
        simp only [ofPred_forall]
        exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
          isClosed_eq (by fun_prop) (by fun_prop)
      have h3 : IsClosed {z : R × R | z.2 n + 1 / (m + 1 : ℝ) ≤ z.1 n} :=
        isClosed_le (by fun_prop) (by fun_prop)
      exact (hF.prod hF).inter_right (h1.inter (h2.inter h3))
    convert (hW.image continuous_fst).isClosed using 1
    ext x
    constructor
    · rintro ⟨hx, y, hy, h⟩
      exact ⟨(x, y), ⟨⟨hx, hy⟩, h⟩, rfl⟩
    · rintro ⟨⟨x', y⟩, ⟨⟨hx, hy⟩, h⟩, rfl⟩
      exact ⟨hx, y, hy, h⟩
  let M : Set R := F ∩ ⋂ (n : ℕ) (m : ℕ), (F ∩ bad n m)ᶜ
  have hM {x : R} (hx : x ∈ M) {y : R} (hy : y ∈ F) (h0 : y 0 = x 0) {n : ℕ}
      (hn : ∀ i < n, y i = x i) : x n ≤ y n := by
    by_contra! hlt
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.mpr hlt)
    exact mem_iInter₂.mp hx.2 n m ⟨hx.1, y, hy, h0, hn, by linarith⟩
  refine ⟨M, hF.isClosed.isGδ.inter (.iInter fun n ↦ .iInter fun m ↦
    (hbad n m).isOpen_compl.isGδ), fun x hx y hy h ↦ ?_, ?_, fun K hK hKc hI ↦ ?_⟩
  · funext n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      exact (hM hx hy.1 h.symm fun i hi ↦ (ih i hi).symm).antisymm (hM hy hx.1 h ih)
  · have hr : IsTotallyDisconnected (range ι) :=
      (hcont.isClosedEmbedding hinj).isEmbedding.isTotallyDisconnected_range.mpr inferInstance
    refine fun s hs ↦ hr s (hs.trans ?_)
    rintro _ ⟨x, ⟨⟨⟨x', c⟩, hz, rfl⟩, -⟩, rfl⟩
    exact ⟨c, hz.2.1.symm⟩
  · classical
    let c : ℕ → Bool := fun k ↦ decide (Disjoint (U k) K)
    have hcode (x : R) : x ∈ K ↔ ∀ k, c k = true → x ∉ U k := by
      constructor
      · intro hx k hk hxk
        exact disjoint_left.mp (of_decide_eq_true hk) hxk hx
      · intro h
        by_contra hx
        obtain ⟨V, hV, hxV, hs⟩ := (isBasis_countableBasis R).exists_subset_of_mem_open
          (show x ∈ Kᶜ from hx) hKc.isOpen_compl
        obtain ⟨k, rfl⟩ := hU.subset hV
        exact h k (decide_eq_true (disjoint_left.mpr fun y hy ↦ hs hy)) hxV
    have hfib {y : R} (hy : y ∈ F) (h0 : y 0 = ι c) : y ∈ K := by
      obtain ⟨⟨y, d⟩, hz, rfl⟩ := hy
      have hd : d = c := hinj (hz.2.1.symm.trans h0)
      subst hd
      exact (hcode y).mpr hz.2.2
    obtain ⟨x₀, hx₀, hx₀'⟩ := hI (hι (mem_range_self c))
    obtain ⟨x, hx, hmin⟩ := exists_lex_least
      ((hQ.of_isClosed_subset hKc hK).inter_right
        (isClosed_eq (continuous_apply 0) continuous_const : IsClosed {x : R | x 0 = ι c}))
      ⟨x₀, hx₀, hx₀'⟩
    refine ⟨x, hx.1, ⟨(x, c), ⟨hK hx.1, hx.2, (hcode x).mp hx.1⟩, rfl⟩, ?_⟩
    refine mem_iInter₂.mpr fun n m ⟨_, y, hy, h0, hn, hle⟩ ↦ ?_
    have := hmin y ⟨hfib hy (h0.trans hx.2), h0.trans hx.2⟩ n hn
    have hpos : (0 : ℝ) < 1 / (m + 1) := Nat.one_div_pos_of_nat
    linarith

end TopologyByExample.PseudoArcTower
