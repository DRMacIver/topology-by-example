/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeGeneric

/-!
# Fusion for the coding forcing with given steps

We prove a form of the fusion for the forcing which codes a set where the steps are given by a
hypothesis. The nodes chosen in a step need not be given by a sequence in the submodel; only the
conditions belong to it. The proof is adapted from `Forcing/RandomGuess/CodeGeneric.lean`, where the
steps are those of `CodeCarries.exists_step`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ N P : ZFSet.{u}}
  {κ : Type*} {x : κ → ℕ → Bool} {Y : Set κ} {S : Set Str} {z z' : ℕ → ℕ → Bool}
  {f e e' : ℕ → Prop} {b : Set ℕ}

/-- The big node `u` of the condition with number `c` lies above the node of the state `s`. All
successors of `u` give states at the time `k + 1` with the light set with number `a`. The terms of
`u` above the node of `s` and the missing successors belong to `S`, and they are no initial segments
of the first points of the sequence `z`. The first points of the sequence `z'` are kept. -/
structure StepTo (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u}) (S : Set Str)
    (z z' : ℕ → ℕ → Bool) (f e : ℕ → Prop) (b : Set ℕ) (k : ℕ) (s : CodeState) (c a : ℕ)
    (u : Seq) : Prop where
  le : row b c ⊆ row b s.1
  above : s.2.2 <+: u
  big : Big (treeOf (row b c)) u
  next : ∀ w, u ++ [w] ∈ treeOf (row b c) → CodeCarries V P S z f b (k + 1) (c, a, u ++ [w])
  term : ∀ (n : ℕ) (v : Str), s.2.2.length ≤ n → u[n]? = some v →
    v ∈ S ∧ ∀ j < k, f j → v ≠ lab (z j) n
  miss : ∀ v : Str, v.length = len u.length → u ++ [v] ∉ treeOf (row b c) →
    v ∈ S ∧ ∀ j < k, f j → v ≠ lab (z j) u.length
  keep : ∀ j < k, e j → u ++ [lab (z' j) u.length] ∈ treeOf (row b c)

variable (hm : ArithModel W θ N) (hP : IsCodes V W x Y P) (hPN : P ∈ N)
  (hVN : powersetIn V ZFSet.omega ∈ N) (h : Lists V W N P x Y S z z' f e e' b)

include hm hP hPN hVN h

/-- The steps for requirements which are met densely often and are definable in the submodel. -/
theorem CodeCarries.exists_stepTo {k : ℕ} {s : CodeState} (hs : CodeCarries V P S z f b k s)
    {K : ZFSet.{u} → Prop} (hK : BDef N fun ρ ↦ K (ρ 1))
    (hKd : ∀ p ∈ P, ∃ p' ∈ P, p' ⊆ p ∧ K p') :
    ∃ c a u, StepTo V P S z z' f e b k s c a u ∧ K (natSet (row b c)) := by
  obtain ⟨-, -, c, a, u, h1, h2, h3, -, h5, h6, h7, h8, h9⟩ :=
    hs.exists_step hm hP hPN hVN h (K := fun _ ↦ K) hK
      (fun _ t ht ↦ hP.dense_restrict hs.mem hKd ht) 0
  exact ⟨c, a, u, ⟨h2, h3, h5, h6, h7, h8, h9⟩, h1⟩

/-- **A generic condition given by steps.** If for each state there is a step to a condition which
meets the next requirement, then below each condition in `N` there is a condition whose restrictions
to long nodes are contained in conditions in `N` which meet the requirements. -/
theorem Lists.exists_generic_of_steps {R : ℕ → Set ℕ → Prop}
    (hstep : ∀ k s, CodeCarries V P S z f b k s → (∀ j, k = j + 1 → R j (row b s.1)) →
      ∃ c a u, StepTo V P S z z' f e b k s c a u ∧ R k (row b c))
    (hRb : Ar (reals W) fun p : ℕ × ℕ ↦ R p.1 (row b p.2))
    (hRe : ∀ j, e' j → ∀ F, natSet F ∈ P → R j F → ∃ m, treeOf F ⊆ avoid (treeOf F) (z' j) m)
    {G₀ : Set ℕ} (hG₀ : G₀ ∈ reals N) (hGP : natSet G₀ ∈ P) :
    ∃ G ∈ reals W, natSet G ∈ P ∧ G ⊆ G₀ ∧ ∀ k, ∃ m, ∀ t ∈ treeOf G, m ≤ t.length →
      ∃ F ∈ reals N, natSet F ∈ P ∧ R k F ∧ restrict (treeOf G) t ⊆ treeOf F := by
  classical
  have hA := arithClosed_reals (V := W)
  let nd (n : ℕ) : Seq := (stateOf n).2.2
  let cn (n : ℕ) : Set Seq := treeOf (row b (stateOf n).1)
  let O (k : ℕ) (s : CodeState) : Prop := CodeCarries V P S z f b k s ∧
    (∀ j < k, e' j → ∃ m, treeOf (row b s.1) ⊆ avoid (treeOf (row b s.1)) (z' j) m) ∧
    ∀ j, k = j + 1 → R j (row b s.1)
  have hSW : Ar (reals W) fun s ↦ s ∈ S := ar_mono hP.sub h.small.1
  have hOA : Ar (reals W) fun p : ℕ × CodeState ↦ O p.1 p.2 := by
    have h1 := ar_carries h.mem h.conds h.light hSW h.far h.ar_f
    have h2 := ar_treeOf hA h.mem
    have h3 := ar_lab hA h.near
    obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals W) Q ∧ ∀ i s,
      s ∈ treeOf (row b i) ↔ Q (i, s) := ⟨_, h2, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨B, hB, hBl⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar (reals W) Q ∧ ∀ j m v,
      v = lab (z' j) m ↔ Q ((j, m), v) := ⟨_, h3, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨C, hC, hCs⟩ : ∃ Q : ℕ × CodeState → Prop, Ar (reals W) Q ∧ ∀ k s,
      CodeCarries V P S z f b k s ↔ Q (k, s) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨D, hD, hDK⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals W) Q ∧ ∀ k c,
      R k (row b c) ↔ Q (k, c) := ⟨_, hRb, fun _ _ ↦ Iff.rfl⟩
    have h4 := h.ar_e'
    have : Ar (reals W) fun p : ℕ × CodeState ↦ C p ∧
        (∀ j : ℕ, j < p.1 → e' j → ∃ m : ℕ, ∀ t : Seq, T (p.2.1, t) → ∀ (i : ℕ) (v : Str),
          m ≤ i → t[i]? = some v → ¬ B ((j, i), v)) ∧
        ∀ j : ℕ, p.1 = j + 1 → D (j, p.2.1) := by
      arith hA [hT, hB, hC, hD, h4]
    refine this.of_iff fun ⟨k, s⟩ ↦ ?_
    simp only [← hTt, ← hBl, ← hCs, ← hDK]
    refine and_congr_right fun _ ↦ and_congr ?_ Iff.rfl
    refine forall₃_congr fun j _ _ ↦ exists_congr fun m ↦ forall₂_congr fun t ht ↦ ?_
    constructor
    · exact fun h5 ↦ ⟨ht, fun i hi h6 ↦ h5 i _ hi h6 rfl⟩
    · rintro ⟨-, h5⟩ i v hi hv rfl
      exact h5 i hi hv
  have hst := primrec_stateOf
  have hndA : Ar (reals W) fun p : ℕ × Seq ↦ nd p.1 = p.2 := by
    have : Ar (reals W) fun p : ℕ × Seq ↦ (stateOf p.1).2.2 = p.2 := by arith hA [hst]
    exact this
  have hVA : Ar (reals W) fun p : ℕ × ℕ ↦ O p.1 (stateOf p.2) :=
    hOA.comp hA (f := fun p : ℕ × ℕ ↦ (p.1, stateOf p.2)) (Primrec.pair .fst (hst.comp .snd))
  have hPrA : Ar (reals W) fun p : ℕ × ℕ ↦ row b (stateOf p.2).1 ⊆ row b (stateOf p.1).1 := by
    have h1 := ar_row hA h.mem
    obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals W) Q ∧ ∀ i s, s ∈ row b i ↔ Q (i, s) :=
      ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals W) fun p : ℕ × ℕ ↦ ∀ m : ℕ, T ((stateOf p.2).1, m) →
        T ((stateOf p.1).1, m) := by arith hA [hT, hst]
    refine this.of_iff fun p ↦ ?_
    simp only [← hTt]
    rfl
  have hcond {k n : ℕ} (hn : O k (stateOf n)) : IsCond (reals V) x Y (cn n) :=
    ((hP.mem _).mp hn.1.mem).2.2
  -- the initial state
  obtain ⟨s₀, hs₀, hsG⟩ := h.exists_state hm hP hPN hVN hG₀ hGP
  have ho : O 0 (stateOf (encode s₀)) := by
    rw [stateOf_encode]
    exact ⟨hs₀, fun j hj ↦ absurd hj (Nat.not_lt_zero j), fun j hj ↦ by omega⟩
  have hplan (k n : ℕ) (hn : O k (stateOf n)) : ∃ B, Plans nd (fun k n ↦ O k (stateOf n))
      (fun n j ↦ row b (stateOf j).1 ⊆ row b (stateOf n).1) S z f z' e k n B := by
    obtain ⟨c, a, u, ⟨h2, h3, h5, h6, h7, h8, h9⟩, h1⟩ := hstep k _ hn.1 hn.2.2
    have hP' : natSet (row b c) ∈ P := by
      obtain ⟨v, -, -, hv, -⟩ := h5
      exact (h6 v hv).mem
    have hcF := ((hP.mem _).mp hP').2.2
    have hfin : {w : Str | u ++ [w] ∈ treeOf (row b c)}.Finite :=
      (finite_length_lt (len u.length + 1)).subset fun w hw ↦ by
        have := (hcF.tree u w hw).2
        change w.length < _
        omega
    let l := hfin.toFinset.toList.map fun w ↦ (w, encode ((c, a, u ++ [w]) : CodeState))
    have hl {w : Str} {j : ℕ} : (w, j) ∈ l ↔ u ++ [w] ∈ treeOf (row b c) ∧
        j = encode ((c, a, u ++ [w]) : CodeState) := by
      simp only [l, List.mem_map, Finset.mem_toList, Set.Finite.mem_toFinset, Prod.mk.injEq,
        Set.mem_ofPred_eq]
      constructor
      · rintro ⟨w', hw, rfl, rfl⟩
        exact ⟨hw, rfl⟩
      · rintro ⟨hw, rfl⟩
        exact ⟨w, hw, rfl, rfl⟩
    refine ⟨(u, l), h3, fun v j hv ↦ ?_, ?_, fun v j m hj hm' ↦ ?_,
      fun m v h10 h11 ↦ h7 m v h10 h11,
      fun v h10 h11 ↦ h8 v h10 fun hv ↦ h11 _ (hl.mpr ⟨hv, rfl⟩), fun j hj hej ↦
        ⟨_, _, rfl, hl.mpr ⟨h9 j hj hej, rfl⟩⟩⟩
    · obtain ⟨hw, rfl⟩ := hl.mp hv
      change O (k + 1) (stateOf (encode _)) ∧ (stateOf (encode _)).2.2 = _ ∧
        row b (stateOf (encode _)).1 ⊆ _
      rw [stateOf_encode]
      refine ⟨⟨h6 v hw, fun j hj hej ↦ ?_, fun j hj ↦ ?_⟩, rfl, h2⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
        · obtain ⟨m, hm'⟩ := hn.2.1 j hj hej
          exact ⟨m, fun s hs ↦ ⟨hs, (hm' (h2 hs)).2⟩⟩
        · exact hRe j hej _ hP' h1
      · obtain rfl : k = j := by omega
        exact h1
    · obtain ⟨v, w, hvw, hv, hw⟩ := h5
      exact ⟨v, w, _, _, hvw, hl.mpr ⟨hv, rfl⟩, hl.mpr ⟨hw, rfl⟩⟩
    · exact (hl.mp hj).2.trans (hl.mp hm').2.symm
  obtain ⟨q, R', hq, hR', hqc⟩ := exists_fused (𝒱 := reals V) (nd := nd) (cn := cn)
    (V := fun k n ↦ O k (stateOf n)) (Pr := fun n j ↦ row b (stateOf j).1 ⊆ row b (stateOf n).1)
    (e' := e') hA hndA hVA hPrA hSW h.far h.ar_f h.near h.ar_e
    (fun hn s v hv ↦ (hcond hn).tree s v hv) (fun hn ↦ hn.1.node) (fun hij s hs ↦ hij hs) hplan ho
  have hqC := hqc x Y h.small (fun k n hn j hj hej ↦ hn.2.1 j hj hej) h.cover
  have hG : {n | ∃ s ∈ q, encode s = n} ∈ reals W := mem_of_ar (by
    have : Ar (reals W) fun n : ℕ ↦ ∃ s : Seq, s ∈ q ∧ encode s = n := by arith hA [hq]
    exact this)
  have hGt : treeOf {n | ∃ s ∈ q, encode s = n} = q := by
    ext s
    exact ⟨fun ⟨_, h, he⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, h, rfl⟩⟩
  refine ⟨_, hG, (hP.mem _).mpr ⟨hG, fun n ⟨s, _, hs⟩ ↦ ⟨s, hs⟩, by rwa [hGt]⟩, ?_, fun k ↦ ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    have h1 : s ∈ cn (encode s₀) := hR'.below hs
    simp only [cn, stateOf_encode] at h1
    exact hsG h1
  · obtain ⟨m, hm'⟩ := hR'.exists_at (k + 1)
    rw [hGt]
    refine ⟨m, fun t ht hl ↦ ?_⟩
    obtain ⟨n, hn, hnt⟩ := hm' t ht hl
    have hv := hR'.valid hn
    refine ⟨_, (h.rows _).mpr ⟨(stateOf n).1, rfl⟩, hv.1.mem, hv.2.2 k rfl, fun s hs ↦ ?_⟩
    rcases hs.2 with h1 | h1
    · exact mem_of_isPrefix (fun r v hr ↦ ((hcond hv).tree r v hr).1) (hR'.mem_cn hn ht hnt) h1
    · exact hR'.mem_cn hn hs.1 (hnt.trans h1)

end TopologyByExample.Forcing.RandomGuess
