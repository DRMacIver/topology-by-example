/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.OpenColouring
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# Separated pairs in nonmetrizable separable compacta under the open colouring axiom

Let `X` be a separable compact Hausdorff space that is not second countable. The open colouring
axiom gives uncountably many pairs `E a ⊆ W a`, with `E a` closed and `W a` open in `X`, such that
`E a` is not contained in `W b` for `a ≠ b`.

The proof starts from uncountably many continuous functions at mutual distance at least some fixed
number, topologised as functions on a countable dense set. Comparing the values of two functions at
the points of a finite grid gives finitely many open relations. If all pairs from an uncountable
set are related in both directions, the pairs are found at once. Otherwise one of the relations is a
linear order on an uncountable set, which embeds in the real line, and a monotone injection between
two separated parts of that set yields the pairs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.SeparatedPairs

open SetTheory OpenColouring

/-- At some point the first function is above `j` and the second one below `i`. -/
def Above {Ω X : Type} (F : Ω → X → ℝ) (i j : ℕ) (a b : Ω) : Prop :=
  ∃ z, (j : ℝ) < F a z ∧ F b z < i

section Order

variable {Ω X : Type} {F : Ω → X → ℝ} {i m N : ℕ} {L : Set Ω}

/-- If `a` precedes `b`, a value of `a` above `k + 1` forces the value of `b` to be at least `k`. -/
theorem le_of_above (h₁ : ∀ i j, i < j → j ≤ N → ∀ a ∈ L, ∀ b ∈ L, a ≠ b →
    ¬(Above F i j a b ∧ Above F i j b a)) {j k : ℕ} (hij : i < j) (hjN : j ≤ N) (hik : i ≤ k)
    (hkj : k + 1 ≤ j) {a b : Ω} (ha : a ∈ L) (hb : b ∈ L) (hab : Above F i j b a) {z : X}
    (hz : (k : ℝ) + 1 < F a z) : (k : ℝ) ≤ F b z := by
  by_contra! hn
  obtain ⟨w, hw₁, hw₂⟩ := hab
  have hne : a ≠ b := by
    rintro rfl
    have : (i : ℝ) < j := by exact_mod_cast hij
    linarith
  have hik' : (i : ℝ) ≤ k := by exact_mod_cast hik
  have hkj' : (k : ℝ) + 1 ≤ j := by exact_mod_cast hkj
  refine h₁ k (k + 1) (Nat.lt_succ_self k) (hkj.trans hjN) a ha b hb hne ⟨⟨z, ?_, hn⟩, w, ?_, ?_⟩
  · push_cast
    exact hz
  · push_cast
    linarith
  · linarith

theorem above_trans (h₁ : ∀ i j, i < j → j ≤ N → ∀ a ∈ L, ∀ b ∈ L, a ≠ b →
    ¬(Above F i j a b ∧ Above F i j b a)) (hjN : i + 5 + m ≤ N)
    (h₂ : ∀ a ∈ L, ∀ b ∈ L, a ≠ b → Above F i (i + 5 + m) a b ∨ Above F i (i + 5 + m) b a)
    {a b c : Ω} (ha : a ∈ L) (hb : b ∈ L) (hc : c ∈ L) (hab : Above F i (i + 5 + m) b a)
    (hbc : Above F i (i + 5 + m) c b) : Above F i (i + 5 + m) c a := by
  have hlt : i < i + 5 + m := by omega
  have hne : ∀ {a b}, Above F i (i + 5 + m) b a → a ≠ b := by
    rintro a _ ⟨w, hw₁, hw₂⟩ rfl
    push_cast at hw₁
    have : (0 : ℝ) ≤ m := m.cast_nonneg
    linarith
  by_cases hac : a = c
  · subst hac
    exact (h₁ i _ hlt hjN a ha b hb (hne hab) ⟨hbc, hab⟩).elim
  rcases h₂ a ha c hc hac with ⟨z, hz₁, hz₂⟩ | h
  · have e₁ : ((i + m + 4 : ℕ) : ℝ) ≤ F b z :=
      le_of_above h₁ hlt hjN (by omega) (by omega) ha hb hab (by push_cast at hz₁ ⊢; linarith)
    have e₂ : ((i + m + 2 : ℕ) : ℝ) ≤ F c z :=
      le_of_above h₁ hlt hjN (by omega) (by omega) hb hc hbc (by push_cast at e₁ ⊢; linarith)
    push_cast at e₂
    have : (0 : ℝ) ≤ m := m.cast_nonneg
    linarith
  · exact h

/-- The order given by the relation embeds in the real line. -/
theorem exists_real_embedding [TopologicalSpace X] [SeparableSpace X] [Nonempty X]
    (hF : ∀ a, Continuous (F a))
    (h₁ : ∀ i j, i < j → j ≤ N → ∀ a ∈ L, ∀ b ∈ L, a ≠ b →
      ¬(Above F i j a b ∧ Above F i j b a)) (hjN : i + 5 + m ≤ N)
    (h₂ : ∀ a ∈ L, ∀ b ∈ L, a ≠ b → Above F i (i + 5 + m) a b ∨ Above F i (i + 5 + m) b a) :
    ∃ ψ : Ω → ℝ, ∀ a ∈ L, ∀ b ∈ L, Above F i (i + 5 + m) b a → ψ a < ψ b := by
  classical
  let d := denseSeq X
  have hm : (0 : ℝ) ≤ m := m.cast_nonneg
  let I (n : ℕ) : Set Ω := {g | ∃ e ∈ L, (e = g ∨ Above F i (i + 5 + m) g e) ∧
    ((i + 5 + m : ℕ) : ℝ) < F e (d n)}
  have hsum (g : Ω) : Summable fun n ↦ if g ∈ I n then (1 / 2 : ℝ) ^ n else 0 := by
    refine Summable.of_nonneg_of_le (fun n ↦ ?_) (fun n ↦ ?_) summable_geometric_two
    · split_ifs <;> positivity
    · split_ifs
      · exact le_rfl
      · positivity
  refine ⟨fun g ↦ ∑' n, if g ∈ I n then (1 / 2 : ℝ) ^ n else 0, fun a ha b hb hab ↦ ?_⟩
  have hmono (n : ℕ) (h : a ∈ I n) : b ∈ I n := by
    obtain ⟨e, he, rfl | hea, hn⟩ := h
    · exact ⟨e, he, Or.inr hab, hn⟩
    · exact ⟨e, he, Or.inr (above_trans h₁ hjN h₂ he ha hb hea hab), hn⟩
  obtain ⟨n, hn₁, hn₂⟩ : ∃ n, ((i + 5 + m : ℕ) : ℝ) < F b (d n) ∧ F a (d n) < i := by
    have ho : IsOpen {z | ((i + 5 + m : ℕ) : ℝ) < F b z ∧ F a z < i} :=
      (isOpen_lt continuous_const (hF b)).inter (isOpen_lt (hF a) continuous_const)
    obtain ⟨_, h, n, rfl⟩ := (denseRange_denseSeq X).inter_open_nonempty _ ho hab
    exact ⟨n, h⟩
  have hbn : b ∈ I n := ⟨b, hb, Or.inl rfl, hn₁⟩
  have han : a ∉ I n := by
    rintro ⟨e, he, rfl | hea, hn⟩
    · push_cast at hn
      linarith
    · have : ((i + m + 4 : ℕ) : ℝ) ≤ F a (d n) :=
        le_of_above h₁ (by omega) hjN (by omega) (by omega) he ha hea
          (by push_cast at hn ⊢; linarith)
      push_cast at this
      linarith
  refine (hsum a).tsum_lt_tsum (i := n) (fun k ↦ ?_) ?_ (hsum b)
  · by_cases h : a ∈ I k
    · rw [ite_eq_left h, ite_eq_left (hmono k h)]
    · rw [ite_eq_right h]
      split_ifs <;> positivity
  · rw [ite_eq_right han, ite_eq_left hbn]
    positivity

end Order

/-- The combinatorial core: uncountably many bounded continuous functions with pairwise distances
at least `7` give uncountably many separated pairs. -/
theorem exists_pairs_of_functions (hOCA : OCAAleph1) {Ω X : Type} [TopologicalSpace X]
    [SeparableSpace X] [Uncountable Ω] (hΩ : #Ω ≤ ℵ₁) {N : ℕ} {F : Ω → X → ℝ}
    (hF : ∀ a, Continuous (F a)) (h0 : ∀ a z, 0 ≤ F a z) (hN : ∀ a z, F a z ≤ N)
    (hsep : ∀ a b, a ≠ b → ∃ z, 7 ≤ |F a z - F b z|) :
    ∃ (A : Set Ω) (E W : Ω → Set X), ¬A.Countable ∧
      (∀ a ∈ A, IsClosed (E a) ∧ IsOpen (W a) ∧ E a ⊆ W a) ∧
      ∀ a ∈ A, ∀ b ∈ A, a ≠ b → ¬E a ⊆ W b := by
  classical
  have : Nonempty X := by
    obtain ⟨a, b, hab⟩ := exists_pair_ne Ω
    exact ⟨(hsep a b hab).choose⟩
  let d := denseSeq X
  let G : Ω → ℕ → ℝ := fun a n ↦ F a (d n)
  let _ : TopologicalSpace Ω := induced G inferInstance
  have hG : IsInducing G := ⟨rfl⟩
  have hGi : Function.Injective G := by
    intro a b hab
    by_contra hne
    obtain ⟨z, hz⟩ := hsep a b hne
    have : F a = F b := (hF a).ext_on (denseRange_denseSeq X) (hF b) (by
      rintro _ ⟨n, rfl⟩
      exact congrFun hab n)
    rw [this, sub_self, abs_zero] at hz
    linarith
  have : T0Space Ω := (IsEmbedding.mk hG hGi).t0Space
  have : SecondCountableTopology Ω := hG.secondCountableTopology
  have hc (n : ℕ) : Continuous fun a ↦ F a (d n) := (continuous_apply n).comp hG.continuous
  have hopen (i j : ℕ) : IsOpen {p : Ω × Ω | Above F i j p.1 p.2} := by
    have : {p : Ω × Ω | Above F i j p.1 p.2} =
        ⋃ n, {p : Ω × Ω | (j : ℝ) < F p.1 (d n) ∧ F p.2 (d n) < i} := by
      ext p
      simp only [mem_ofPred_eq, mem_iUnion]
      constructor
      · intro hp
        have ho : IsOpen {z | (j : ℝ) < F p.1 z ∧ F p.2 z < i} :=
          (isOpen_lt continuous_const (hF _)).inter (isOpen_lt (hF _) continuous_const)
        obtain ⟨_, h, n, rfl⟩ := (denseRange_denseSeq X).inter_open_nonempty _ ho hp
        exact ⟨n, h⟩
      · rintro ⟨n, hn⟩
        exact ⟨d n, hn⟩
    rw [this]
    exact isOpen_iUnion fun n ↦ (isOpen_lt continuous_const ((hc n).comp continuous_fst)).inter
      (isOpen_lt ((hc n).comp continuous_snd) continuous_const)
  have hswap (i j : ℕ) : IsOpen {p : Ω × Ω | Above F i j p.2 p.1} :=
    (hopen i j).preimage continuous_swap
  by_cases hclique : ∃ i j : ℕ, i < j ∧ ∃ H : Set Ω, ¬H.Countable ∧
      ∀ a ∈ H, ∀ b ∈ H, a ≠ b → Above F i j a b ∧ Above F i j b a
  · obtain ⟨i, j, hij, H, hH, h⟩ := hclique
    have hij' : (i : ℝ) < j := by exact_mod_cast hij
    refine ⟨H, fun a ↦ {z | (j : ℝ) ≤ F a z}, fun a ↦ {z | (i : ℝ) < F a z}, hH,
      fun a _ ↦ ⟨isClosed_le continuous_const (hF a), isOpen_lt continuous_const (hF a),
        fun z hz ↦ hij'.trans_le hz⟩, fun a ha b hb hab hsub ↦ ?_⟩
    obtain ⟨z, hz₁, hz₂⟩ := (h a ha b hb hab).1
    exact (hsub (show z ∈ {z | (j : ℝ) ≤ F a z} from hz₁.le)).not_gt hz₂
  push Not at hclique
  have hu : ¬(Set.univ : Set Ω).Countable := fun h ↦ not_countable (countable_univ_iff.1 h)
  obtain ⟨H₁, -, hH₁, h₁⟩ := exists_independent hOCA hΩ hu
    ((Finset.range (N + 1) ×ˢ Finset.range (N + 1)).filter fun p ↦ p.1 < p.2)
    (fun p ↦ {q : Ω × Ω | Above F p.1 p.2 q.1 q.2 ∧ Above F p.1 p.2 q.2 q.1})
    (fun p _ ↦ (hopen p.1 p.2).inter (hswap p.1 p.2)) (fun p _ x y h ↦ ⟨h.2, h.1⟩)
    (fun p hp H _ hH h ↦ by
      obtain ⟨a, ha, b, hb, hab, h'⟩ := hclique p.1 p.2 (Finset.mem_filter.1 hp).2 H hH
      exact h' (h a ha b hb hab).1 (h a ha b hb hab).2)
  obtain ⟨i, j, hij, hjN, L, hL₁, hL, hlin⟩ : ∃ i j : ℕ, i + 5 ≤ j ∧ j ≤ N ∧ ∃ L ⊆ H₁,
      ¬L.Countable ∧ ∀ a ∈ L, ∀ b ∈ L, a ≠ b → Above F i j a b ∨ Above F i j b a := by
    by_contra! hno
    obtain ⟨H, hHH, hH, h⟩ := exists_independent hOCA hΩ hH₁
      ((Finset.range (N + 1) ×ˢ Finset.range (N + 1)).filter fun p ↦ p.1 + 5 ≤ p.2)
      (fun p ↦ {q : Ω × Ω | Above F p.1 p.2 q.1 q.2 ∨ Above F p.1 p.2 q.2 q.1})
      (fun p _ ↦ (hopen p.1 p.2).union (hswap p.1 p.2)) (fun p _ x y h ↦ h.symm)
      (fun p hp L hL hLc h ↦ by
        have hp := Finset.mem_filter.1 hp
        obtain ⟨a, ha, b, hb, hab, h₁, h₂⟩ := hno p.1 p.2 hp.2
          (Nat.lt_succ_iff.1 (Finset.mem_range.1 (Finset.mem_product.1 hp.1).2)) L hL hLc
        exact (h a ha b hb hab).elim h₁ h₂)
    have key : ∀ a ∈ H, ∀ b ∈ H, a ≠ b → ∀ z, ¬7 ≤ F a z - F b z := by
      intro a ha b hb hab z hz
      have hfl := Nat.lt_floor_add_one (F b z)
      have hfl' := Nat.floor_le (h0 b z)
      have hce := Nat.ceil_lt_add_one (h0 a z)
      have hce' := Nat.le_ceil (F a z)
      have hceN : ⌈F a z⌉₊ ≤ N := Nat.ceil_le.2 (hN a z)
      have hlt : ⌊F b z⌋₊ + 1 + 5 + 1 ≤ ⌈F a z⌉₊ := by
        have : ((⌊F b z⌋₊ + 1 + 5 + 1 : ℕ) : ℝ) ≤ ⌈F a z⌉₊ := by
          push_cast
          linarith
        exact_mod_cast this
      obtain ⟨j, hj⟩ : ∃ j, ⌈F a z⌉₊ = j + 1 := ⟨⌈F a z⌉₊ - 1, by omega⟩
      refine h (⌊F b z⌋₊ + 1, j) (Finset.mem_filter.2 ⟨Finset.mem_product.2
        ⟨Finset.mem_range.2 ?_, Finset.mem_range.2 ?_⟩, ?_⟩) a ha b hb hab
        (Or.inl ⟨z, ?_, ?_⟩)
      · change ⌊F b z⌋₊ + 1 < N + 1
        omega
      · change j < N + 1
        omega
      · change ⌊F b z⌋₊ + 1 + 5 ≤ j
        omega
      · rw [hj] at hce
        push_cast at hce
        change (j : ℝ) < _
        linarith
      · change _ < ((⌊F b z⌋₊ + 1 : ℕ) : ℝ)
        push_cast
        exact hfl
    obtain ⟨a, ha, b, hb, hab⟩ : H.Nontrivial := by
      by_contra h
      exact hH (not_nontrivial_iff.1 h).countable
    obtain ⟨z, hz⟩ := hsep a b hab
    rcases le_abs'.1 hz with hz | hz
    · exact key b hb a ha hab.symm z (by linarith)
    · exact key a ha b hb hab z hz
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hij
  have h₁' : ∀ i j, i < j → j ≤ N → ∀ a ∈ L, ∀ b ∈ L, a ≠ b →
      ¬(Above F i j a b ∧ Above F i j b a) := by
    intro i j hij hj a ha b hb hab
    exact h₁ (i, j) (Finset.mem_filter.2 ⟨Finset.mem_product.2
      ⟨Finset.mem_range.2 (show i < N + 1 by omega), Finset.mem_range.2 (show j < N + 1 by omega)⟩,
        hij⟩) a (hL₁ ha) b (hL₁ hb) hab
  obtain ⟨ψ, hψ⟩ := exists_real_embedding hF h₁' hjN hlin
  have hlt : ∀ a ∈ L, ∀ b ∈ L, ψ a < ψ b → Above F i (i + 5 + m) b a := by
    intro a ha b hb hab
    rcases hlin a ha b hb (fun h ↦ hab.ne (congrArg ψ h)) with h | h
    · exact (hab.not_gt (hψ b hb a ha h)).elim
    · exact h
  have hinj : InjOn ψ L := by
    intro a ha b hb hab
    by_contra hne
    rcases hlin a ha b hb hne with h | h
    · exact (hψ b hb a ha h).ne' hab
    · exact (hψ a ha b hb h).ne hab
  have hP : ¬(ψ '' L).Countable := fun h ↦ hL (countable_of_injective_of_countable_image hinj h)
  obtain ⟨A, hAP, hA, h, hh, hmono, hshift⟩ := exists_shift hOCA hP
    (mk_image_le.trans ((mk_set_le L).trans hΩ))
  let φ : Ω → Ω := fun a ↦ Function.invFunOn ψ L (h (ψ a))
  have hφL (a : Ω) (ha : ψ a ∈ A) : φ a ∈ L := Function.invFunOn_mem (hh ha)
  have hφ (a : Ω) (ha : ψ a ∈ A) : ψ (φ a) = h (ψ a) := Function.invFunOn_eq (hh ha)
  have hm : (0 : ℝ) ≤ m := m.cast_nonneg
  let E : Ω → Set X := fun a ↦ {z | (i : ℝ) + 5 + m ≤ F a z} ∪ {z | F (φ a) z ≤ i}
  let W : Ω → Set X := fun a ↦ {z | (i : ℝ) + 1 < F a z} ∪ {z | F (φ a) z < i + 4 + m}
  have main (a b : Ω) (ha : a ∈ L) (hb : b ∈ L) (haA : ψ a ∈ A) (hbA : ψ b ∈ A)
      (hab : ψ a < ψ b) : ¬E b ⊆ W a ∧ ¬E a ⊆ W b := by
    have hlt' : i < i + 5 + m := by omega
    have hb' : Above F i (i + 5 + m) (φ a) b :=
      hlt b hb _ (hφL a haA) (by rw [hφ a haA]; exact hshift _ hbA _ haA)
    constructor
    · intro hsub
      obtain ⟨z, hz₁, hz₂⟩ := hlt a ha b hb hab
      push_cast at hz₁
      rcases hsub (Or.inl hz₁.le) with hz | hz
      · change (i : ℝ) + 1 < F a z at hz
        linarith
      · change F (φ a) z < i + 4 + m at hz
        have : ((i + m + 4 : ℕ) : ℝ) ≤ F (φ a) z :=
          le_of_above h₁' hlt' hjN (by omega) (by omega) hb (hφL a haA) hb'
            (by push_cast; linarith)
        push_cast at this
        linarith
    · intro hsub
      obtain ⟨z, hz₁, hz₂⟩ := hlt _ (hφL a haA) _ (hφL b hbA) (by
        rw [hφ a haA, hφ b hbA]
        exact hmono haA hbA hab)
      push_cast at hz₁
      rcases hsub (Or.inr hz₂.le) with hz | hz
      · change (i : ℝ) + 1 < F b z at hz
        exact (le_of_above h₁' hlt' hjN le_rfl (by omega) hb (hφL a haA) hb' hz).not_gt hz₂
      · change F (φ b) z < i + 4 + m at hz
        linarith
  refine ⟨L ∩ ψ ⁻¹' A, E, W, fun hc ↦ hA ?_, fun a _ ↦ ⟨?_, ?_, ?_⟩, fun a ha b hb hab hsub ↦ ?_⟩
  · refine (hc.image ψ).mono fun x hx ↦ ?_
    obtain ⟨a, ha, rfl⟩ := hAP hx
    exact ⟨a, ⟨ha, hx⟩, rfl⟩
  · exact (isClosed_le continuous_const (hF a)).union (isClosed_le (hF _) continuous_const)
  · exact (isOpen_lt continuous_const (hF a)).union (isOpen_lt (hF _) continuous_const)
  · rintro z (hz | hz)
    · change (i : ℝ) + 5 + m ≤ F a z at hz
      exact Or.inl (show (i : ℝ) + 1 < F a z by linarith)
    · change F (φ a) z ≤ i at hz
      exact Or.inr (show F (φ a) z < i + 4 + m by linarith)
  · rcases lt_or_gt_of_ne (hinj.ne ha.1 hb.1 hab) with hlt | hlt
    · exact (main a b ha.1 hb.1 ha.2 hb.2 hlt).2 hsub
    · exact (main b a hb.1 ha.1 hb.2 ha.2 hlt).1 hsub

/-! ### Uncountably many separated functions -/

/-- A compact Hausdorff space that is not second countable carries an `ω₁`-sequence of continuous
functions into the unit interval at mutual distance at least some positive number. -/
theorem exists_separated_functions {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hX : ¬SecondCountableTopology X) :
    ∃ ε > 0, ∃ F : OmegaOne → C(X, unitInterval), ∀ a b, a ≠ b → ε ≤ dist (F a) (F b) := by
  classical
  by_contra! hno
  have hdense (n : ℕ) : ∃ S : Set C(X, unitInterval), S.Countable ∧
      ∀ f, ∃ s ∈ S, dist f s < 1 / ((n : ℝ) + 1) := by
    by_contra! hS
    have hstep (S : Set C(X, unitInterval)) : ∃ f, S.Countable → ∀ s ∈ S,
        1 / ((n : ℝ) + 1) ≤ dist f s := by
      by_cases hc : S.Countable
      · obtain ⟨f, hf⟩ := hS S hc
        exact ⟨f, fun _ ↦ hf⟩
      · exact ⟨ContinuousMap.const X 0, fun h ↦ (hc h).elim⟩
    choose g hg using hstep
    let F : OmegaOne → C(X, unitInterval) :=
      WellFoundedLT.fix fun a G ↦ g (range fun b : Iio a ↦ G b.val b.property)
    have hF (a : OmegaOne) : F a = g (range fun b : Iio a ↦ F b) := WellFoundedLT.fix_eq _ a
    have hlt (a b : OmegaOne) (hab : b < a) : 1 / ((n : ℝ) + 1) ≤ dist (F a) (F b) := by
      have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
      rw [hF a]
      exact hg _ (countable_range _) _ ⟨⟨b, hab⟩, rfl⟩
    have hpos : 0 < 1 / ((n : ℝ) + 1) := by positivity
    obtain ⟨a, b, hab, h⟩ := hno _ hpos F
    rcases lt_or_gt_of_ne hab with hab | hab
    · exact (hlt b a hab).not_gt (by rwa [dist_comm])
    · exact (hlt a b hab).not_gt h
  choose S hS hSd using hdense
  let T : Set C(X, unitInterval) := ⋃ n, S n
  have hT : T.Countable := countable_iUnion hS
  have : Countable T := hT.to_subtype
  let e : X → T → unitInterval := fun x f ↦ f.val x
  have he : Continuous e := continuous_pi fun f ↦ f.val.continuous
  have hinj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨f, hf₀, hf₁, hf⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) (isClosed_singleton (x := y)) (by simpa using hne)
    let f' : C(X, unitInterval) := ⟨fun x ↦ ⟨f x, hf x⟩, by fun_prop⟩
    obtain ⟨s, hs, hd⟩ := hSd 1 f'
    have hx := (ContinuousMap.dist_lt_iff (by positivity)).1 hd x
    have hy := (ContinuousMap.dist_lt_iff (by positivity)).1 hd y
    have hsxy : s x = s y := congrFun hxy ⟨s, mem_iUnion.2 ⟨1, hs⟩⟩
    have hx0 : f x = 0 := hf₀ rfl
    have hy1 : f y = 1 := hf₁ rfl
    rw [Subtype.dist_eq, Real.dist_eq] at hx hy
    change |f x - s x| < _ at hx
    change |f y - s y| < _ at hy
    rw [hx0, abs_lt] at hx
    rw [hy1, ← hsxy, abs_lt] at hy
    norm_num at hx hy
    linarith
  exact hX (he.isClosedEmbedding hinj).isInducing.secondCountableTopology

/-- Under the open colouring axiom a separable compact Hausdorff space that is not second countable
has uncountably many pairs of a closed set and an open set around it, no closed set being contained
in the open set of a different pair. -/
theorem exists_separated_pairs (hOCA : OCAAleph1) {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [SeparableSpace X] (hX : ¬SecondCountableTopology X) :
    ∃ (A : Set OmegaOne) (E W : OmegaOne → Set X), ¬A.Countable ∧
      (∀ a ∈ A, IsClosed (E a) ∧ IsOpen (W a) ∧ E a ⊆ W a) ∧
      ∀ a ∈ A, ∀ b ∈ A, a ≠ b → ¬E a ⊆ W b := by
  obtain ⟨ε, hε, F, hF⟩ := exists_separated_functions hX
  obtain ⟨N, hN⟩ := exists_nat_gt (7 / ε)
  have hN' : 7 ≤ N * ε := by
    rw [div_lt_iff₀ hε] at hN
    exact hN.le
  have hcard : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  refine exists_pairs_of_functions hOCA (N := N) hcard.le
    (F := fun a z ↦ N * (F a z : ℝ)) (fun a ↦ by fun_prop)
    (fun a z ↦ mul_nonneg N.cast_nonneg (F a z).property.1)
    (fun a z ↦ mul_le_of_le_one_right N.cast_nonneg (F a z).property.2) fun a b hab ↦ ?_
  obtain ⟨z, hz⟩ : ∃ z, ε ≤ dist (F a z) (F b z) := by
    by_contra! h
    exact (hF a b hab).not_gt ((ContinuousMap.dist_lt_iff hε).2 h)
  refine ⟨z, ?_⟩
  rw [Subtype.dist_eq, Real.dist_eq] at hz
  rw [← mul_sub, abs_mul, Nat.abs_cast]
  exact hN'.trans (mul_le_mul_of_nonneg_left hz N.cast_nonneg)

end TopologyByExample.OpenProblems.Resolved.SeparatedPairs
