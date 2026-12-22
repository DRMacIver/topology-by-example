/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.First
import TopologyByExample.Forcing.PointKept.Choose
import TopologyByExample.Forcing.PointKept.Enumerate
import TopologyByExample.Forcing.PointKept.System

/-!
# Generic conditions below which no test is bad

Let `N` be a countable submodel in which the small tests are not bad for a point `y` and a
slalom `W`. We combine the choice of the first stage with the sequence of good steps. The limit is a
condition which is generic for `N`. Below it, no name in `N` of a sequence of small tests has bad
values from some place on, and the tests of the first names are not bad.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight Encodable
open ProperIteration CreatureQSet CreatureQSet.Params PointKept RandomKept Filter
open RandomGuess hiding Table Le

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N Γ Λ r δ : ZFSet.{u}} {l : ℕ → ℕ} {c : ℕ} {y : ℕ → Bool}
  {W : ℕ → Set ℕ}

/-- The nodes which are kept in the limit are arithmetical. -/
private theorem ar_limit {𝒱 : Set (Set ℕ)} (h𝒱 : ArithClosed 𝒱)
    {B : ℕ → ℕ → Finset ℕ → Prop} (hB : Ar 𝒱 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset)
    (hy : Ar 𝒱 fun n ↦ y n = true) {σ : ℕ → Stage} (hσ : ArStage 𝒱 σ) (w : List ℕ) :
    Ar 𝒱 fun u : List ℕ ↦ Fusion.Limit B y w σ u := by
  obtain ⟨L, hL, hLi⟩ : ∃ A : ℕ × ℕ → Prop, Ar 𝒱 A ∧ ∀ n m, (σ n).l = m ↔ A (n, m) :=
    ⟨_, hσ.l, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, hQi⟩ : ∃ A : (ℕ × ℕ) × ℕ → Prop, Ar 𝒱 A ∧ ∀ n j m,
      (σ n).ht j = m ↔ A ((n, j), m) := ⟨_, hσ.ar_ht h𝒱, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨K, hK, hKi⟩ : ∃ A : ℕ × Str × List ℕ × List (List ℕ) → Prop, Ar 𝒱 A ∧ ∀ n z u s,
      ((σ n).run B).Kept z u s ↔ A (n, z, u, s) := ⟨_, hσ.ar_kept h𝒱 hB, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Z, hZ, hZi⟩ : ∃ A : ℕ × Str → Prop, Ar 𝒱 A ∧ ∀ n z, seg y n = z ↔ A (n, z) :=
    ⟨_, PointKept.ar_seg_eq h𝒱 hy (l := fun n : ℕ ↦ n) (by arith h𝒱), fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒱 fun u : List ℕ ↦ u <+: w ∨ ∃ (n : ℕ) (s : List (List ℕ)) (a b m : ℕ) (z : Str),
      L (n, a) ∧ L (n + 1, b) ∧ a ≤ u.length ∧ u.length ≤ b ∧ Q ((n, u.length), m) ∧ Z (m, z) ∧
        K (n, z, u, s) := by arith h𝒱 [hL, hQ, hK, hZ]
  refine this.of_iff fun u ↦ or_congr_right ?_
  simp only [← hLi, ← hQi, ← hKi, ← hZi]
  constructor
  · rintro ⟨n, s, _, _, _, _, rfl, rfl, h1, h2, rfl, rfl, h3⟩
    exact ⟨n, s, h1, h2, h3⟩
  · rintro ⟨n, s, h1, h2, h3⟩
    exact ⟨n, s, _, _, _, _, rfl, rfl, h1, h2, rfl, rfl, h3⟩

/-- **There is a generic condition below which the tests of the names in the submodel are not
bad.** -/
theorem exists_limit (h : Setting D V T Y H θ N l) (hfix : ∀ i, D.sys.fix i ≤ patt i)
    (hfree : Free (reals N) y W) (hδ : δ ∈ aleph1In V)
    (hδN : ∀ x ∈ aleph1In V, x ∈ N ↔ x ∈ δ)
    (havoid : ∀ α ∈ aleph1In M, α ∉ δ → ∀ᶠ j in atTop, D.pt α j ∉ W j)
    (hy : {i | y i = true} ∈ reals V) (hW : Ar (reals V) fun p : ℕ × ℕ ↦ p.2 ∈ W p.1)
    (hΓ : RandomGuess.Table (D.poset h.sub h.T_mem h.Y_mem) grid testCodes Λ Γ) (hΓN : Γ ∈ N)
    (hR : Rated rates Λ) (hr : r ∈ N) (hrf : ZFSet.IsFunc ZFSet.omega (D.conds V T Y) r) (c : ℕ) :
    ∃ (j : ℕ) (s q : ZFSet.{u}), s ∈ D.conds V T Y ∧ s ⊆ apply r (zfNat j) ∧ q ⊆ s ∧
      (∀ m, ∃ k, DecidesVal s (combRow (D.poset h.sub h.T_mem h.Y_mem) Γ c) m k) ∧
      IsNGenericIn V (D.poset h.sub h.T_mem h.Y_mem) N q ∧
      (∀ G ∈ N, ∀ e, IsRow (D.poset h.sub h.T_mem h.Y_mem) e G → ∃ k : ℕ, ∀ m ≥ k, ∀ p,
        (D.poset h.sub h.T_mem h.Y_mem).Le p q → ∀ t : Test,
          ZFSet.pair p (ZFSet.pair (zfNat m) (zfNat (encode t))) ∈ G → ¬ Bad y W t) ∧
      ∀ u m t, node u ∈ q → decAt (combRow (D.poset h.sub h.T_mem h.Y_mem) Γ c) s j u m t →
        ¬ Bad y W t := by
  classical
  have h𝒩 := h.model.arithClosed
  have hFB := fixes_fixedPts (D := D) hfix T
  obtain ⟨j, s, Z, E, w, hs, hsr, hsd, hZ, hZS, hZd, hO, hf0, hw, hw1, hw2⟩ :=
    exists_first h hfix hfree hΓ hΓN hR hr hrf c
  -- the enumerations
  let W' : Set ℕ := {n | ∃ q v : ℕ, Nat.pair q v = n ∧ v ∈ W q}
  have hW' : natSet.{u} W' ∈ V := PointKept.natSet_mem (by
    have h𝒱 := arithClosed_reals (V := V)
    obtain ⟨A, hA, hAi⟩ : ∃ A : ℕ × ℕ → Prop, Ar (reals V) A ∧ ∀ q v, v ∈ W q ↔ A (q, v) :=
      ⟨_, hW, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals V) fun n : ℕ ↦ ∃ q v : ℕ, Nat.pair q v = n ∧ A (q, v) := by
      arith h𝒱 [hA, Primrec₂.natPair]
    refine this.of_iff fun n ↦ ?_
    simp only [← hAi]
    exact Iff.rfl)
  obtain ⟨θ', N', h', hxs, hPS, a, K, e, X, hX0, hen⟩ := exists_enums h hδ hδN hZ
    (xs := [natSet W', natSet {i | y i = true}]) (by simp [hW', show natSet _ ∈ V from hy])
  simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true] at hxs
  obtain ⟨hWN', hyN'⟩ := hxs
  have h𝒱 := h'.model.arithClosed
  have hyA : Ar (reals N') fun n : ℕ ↦ y n = true :=
    MeasuredQSet.ar_mem (𝒩 := reals N') (A := {i | y i = true}) hyN'
  have hWA : Ar (reals N') fun p : ℕ × ℕ ↦ p.2 ∈ W p.1 := by
    refine ((MeasuredQSet.ar_mem (𝒩 := reals N') (A := W') hWN').comp h𝒱
      (f := fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2) (by
        have := Primrec₂.natPair; arith h𝒱 [this])).of_iff fun p ↦ ?_
    constructor
    · rintro ⟨q, v, he, hv⟩
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
      exact hv
    · exact fun hv ↦ ⟨_, _, rfl, hv⟩
  have hB := ar_bigIn (T := T) h.model h.large h.env
  have hF := ar_fixedPts (T := T) h.model h.env h.x_mem
  have hB' := ar_bigIn (T := T) h'.model h'.large h'.env
  have hF' := ar_fixedPts (T := T) h'.model h'.env h'.x_mem
  obtain ⟨_, fa, hfa⟩ := hen.fam_a
  obtain ⟨_, fK, hfK⟩ := hen.fam_K
  subst hX0
  have hC0 : tset (codeStage (X 0)).S ∈ D.conds V T Y := by
    rw [hZS, tset_node (((mem_conds_of_valid h.sub h.valid).mp hs).2.sub.trans fun x hx ↦
      full_sub hx)]
    exact hs
  obtain ⟨f, hf, hfA, hfu, hst⟩ := exists_fusion h𝒩 h𝒱 (supply h hen.data) hFB hB hF hB' hF' hyA
    hWA hfree hen.ar_X hen.real hen.all
    (ar_goodStep h' hfa hPS hen.data.a_sub hfK hen.ar_X) hO hC0 hf0 hw hw1 hw2
  have hσ : ArStage (reals N') fun n ↦ codeStage (X (f n)) :=
    arStage_codeStage h𝒱 (X := fun n ↦ X (f n)) (by
      obtain ⟨A, hA, hAi⟩ : ∃ A : ℕ × ℕ → Prop, Ar (reals N') A ∧ ∀ i n, n ∈ X i ↔ A (i, n) :=
        ⟨_, hen.ar_X, fun _ _ ↦ Iff.rfl⟩
      obtain ⟨Q, hQ, hQi⟩ : ∃ A : ℕ × ℕ → Prop, Ar (reals N') A ∧ ∀ i n, f i = n ↔ A (i, n) :=
        ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals N') fun p : ℕ × ℕ ↦ ∃ i : ℕ, Q (p.1, i) ∧ A (i, p.2) := by
        arith h𝒱 [hA, hQ]
      refine this.of_iff fun p ↦ ?_
      simp only [← hAi, ← hQi, exists_eq_left'])
  have hth : Thread h δ y W a K e w (fun n ↦ codeStage (X (f n)))
      (fun n ↦ codeNew (X (f (n + 1)))) := by
    refine ⟨hen.data, hen.cover, hen.rows, havoid, h.thins, hfix, hfu, fun n ↦ (hst n).2.1,
      fun n ↦ (hst n).2.2.2.1, fun n ↦ ?_, ?_⟩
    · refine tset_mem h.model ((arStage_codeStage h𝒩 (X := fun _ : ℕ ↦ X (f n)) ?_).S.comp h𝒩
        (f := fun u : List ℕ ↦ (0, u)) (by arith h𝒩))
      exact (MeasuredQSet.ar_mem (hen.real (f n))).comp h𝒩 (f := fun p : ℕ × ℕ ↦ p.2)
        (by arith h𝒩)
    · exact h'.model.model.trans (tset_mem h'.model (ar_limit h𝒱 hB' hyA hσ w))
  have hS0 : (codeStage (X (f 0))).S = fun u ↦ node u ∈ s := by rw [hf, hZS]
  refine ⟨j, s, _, hs, hsr, fun x hx ↦ ?_, hsd, hth.generic, fun G hG e' he' ↦
    hth.not_bad_row hG he', fun u m t hu ht ↦ ?_⟩
  · have h1 := hth.sub 0 hx
    obtain ⟨u, rfl⟩ := exists_node (tset_sub _ h1)
    have h2 := node_mem_tset.mp h1
    rw [hS0] at h2
    exact h2
  · obtain ⟨κ, E', hF⟩ := hfu
    refine hF.not_bad (n := 0) (m := m) hFB (thins_bigIn h.thins T) (node_mem_tset.mp hu) ?_
    rw [hf, hZd]
    exact ht

end TopologyByExample.Forcing.MeasuredQSet
