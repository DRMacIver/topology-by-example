/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeStep
public import TopologyByExample.Forcing.RandomGuess.SeqPlan

/-!
# A generic condition of the coding forcing

Let `N` be a countable elementary submodel, and let `S` be a light set of the ground model which
catches the sequences of light sets in `N` and controls the points of the forcing which do not
belong to `N`. For each condition in `N` and each sequence of requirements which are met densely
often, there is a stronger condition whose restrictions to long nodes are stronger than conditions
in `N` which meet the requirements (`Lists.exists_generic`). In the more general form
`Lists.exists_generic_of_steps` the steps of the fusion are given by a hypothesis, so that the nodes
chosen in a step need not be given by a sequence in `N`; only the conditions belong to `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ N P : ZFSet.{u}}
  {κ : Type*} {x : κ → ℕ → Bool} {Y : Set κ} {S : Set Str} {z z' : ℕ → ℕ → Bool}
  {f e e' : ℕ → Prop} {b : Set ℕ} {K : ℕ → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A state is given by the numbers of a condition and of a light set, and by a node. -/
abbrev CodeState := ℕ × ℕ × Seq

/-- The state with the given number. -/
def stateOf (n : ℕ) : CodeState := (decode n).getD default

theorem stateOf_encode (s : CodeState) : stateOf (encode s) = s := by simp [stateOf]

theorem primrec_stateOf : Primrec stateOf := Primrec.option_getD.comp .decode (.const _)

/-- The light set carries the condition above the node, it is contained in `S` from this level on,
and it does not contain long initial segments of the first `k` points of the sequence `z`. -/
structure CodeCarries (V : Set ZFSet.{u}) (P : ZFSet.{u}) (S : Set Str) (z : ℕ → ℕ → Bool)
    (f : ℕ → Prop) (b : Set ℕ) (k : ℕ) (s : CodeState) : Prop where
  mem : natSet (row b s.1) ∈ P
  light : row b s.2.1 ∈ reals V
  small : weight (strings (row b s.2.1)) ≠ ∞
  within : Within (treeOf (row b s.1)) (strings (row b s.2.1)) s.2.2.length
  node : s.2.2 ∈ treeOf (row b s.1)
  sub : ∀ v ∈ plus (strings (row b s.2.1)), s.2.2.length ≤ v.length → v ∈ S
  free : ∀ v ∈ plus (strings (row b s.2.1)), s.2.2.length ≤ v.length → ∀ j < k, f j →
    v ≠ seg (z j) v.length

/-- Being the initial segment of a point is arithmetical. -/
theorem ar_seg {𝒲 : Set (Set ℕ)} (h𝒲 : ArithClosed 𝒲) {z : ℕ → ℕ → Bool}
    (hz : Ar 𝒲 fun p : ℕ × ℕ ↦ z p.1 p.2 = true) :
    Ar 𝒲 fun p : ℕ × Str ↦ p.2 = seg (z p.1) p.2.length := by
  have : Ar 𝒲 fun p : ℕ × Str ↦ ∀ i : ℕ, i < p.2.length → (p.2[i]? = some true ∧
      z p.1 i = true) ∨ (p.2[i]? = some false ∧ ¬ z p.1 i = true) := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒲 Q ∧ ∀ i j, z i j = true ↔ Q (i, j) :=
      ⟨_, hz, fun _ _ ↦ Iff.rfl⟩
    simp only [h]
    arith h𝒲 [hQ]
  refine this.of_iff fun ⟨j, s⟩ ↦ ?_
  constructor
  · refine fun h ↦ List.ext_getElem? fun i ↦ ?_
    by_cases hi : i < s.length
    · have := h i hi
      simp only [seg, List.getElem?_map, List.getElem?_range hi, Option.map_some]
      cases hy : z j i <;> simp_all
    · rw [List.getElem?_eq_none (by simpa using hi), List.getElem?_eq_none (by simpa using hi)]
  · intro (h : s = seg (z j) s.length) i hi
    change i < s.length at hi
    change (s[i]? = _ ∧ z j i = true) ∨ (s[i]? = _ ∧ ¬ z j i = true)
    rw [h]
    cases hy : z j i <;> simp [seg, List.getElem?_range hi, hy]

omit [TransitiveModel V] in
/-- The states are arithmetical in the enumeration of the sets in the submodel. -/
theorem ar_carries (hb : b ∈ reals W) (hbP : Ar (reals W) fun c ↦ natSet (row b c) ∈ P)
    (hbV : Ar (reals W) fun c ↦ row b c ∈ reals V) (hS : Ar (reals W) fun s ↦ s ∈ S)
    (hz : Ar (reals W) fun p : ℕ × ℕ ↦ z p.1 p.2 = true) (hf : Ar (reals W) f) :
    Ar (reals W) fun p : ℕ × CodeState ↦ CodeCarries V P S z f b p.1 p.2 := by
  have hA := arithClosed_reals (V := W)
  have h1 := ar_treeOf hA hb
  have h2 := ar_strings hA hb
  have h3 := ar_plus hA (E := fun c ↦ strings (row b c)) h2
  have h4 := ar_small hA (F := fun c ↦ strings (row b c)) h2
  have h5 := ar_seg hA hz
  obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals W) Q ∧ ∀ i s,
    s ∈ treeOf (row b i) ↔ Q (i, s) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨E, hE, hEs⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals W) Q ∧ ∀ i s,
    s ∈ strings (row b i) ↔ Q (i, s) := ⟨_, h2, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨E', hE', hEp⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals W) Q ∧ ∀ i s,
    s ∈ plus (strings (row b i)) ↔ Q (i, s) := ⟨_, h3, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨A, hA', hAs⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals W) Q ∧ ∀ i s,
    s = seg (z i) s.length ↔ Q (i, s) := ⟨_, h5, fun _ _ ↦ Iff.rfl⟩
  have h6 : Ar (reals W) fun p : ℕ × Seq ↦ Big (treeOf (row b p.1)) p.2 := by
    simp only [Big, hTt]
    arith hA [hT]
  obtain ⟨B, hB, hBt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals W) Q ∧ ∀ i s,
    Big (treeOf (row b i)) s ↔ Q (i, s) := ⟨_, h6, fun _ _ ↦ Iff.rfl⟩
  have : Ar (reals W) fun p : ℕ × CodeState ↦ natSet (row b p.2.1) ∈ P ∧ row b p.2.2.1 ∈ reals V ∧
      weight (strings (row b p.2.2.1)) ≠ ∞ ∧
      (∀ s : Seq, T (p.2.1, s) → p.2.2.2.length ≤ s.length → ∀ v : Str,
        (¬ B (p.2.1, s) → T (p.2.1, s ++ [v]) → E (p.2.2.1, v)) ∧
        (B (p.2.1, s) → v.length = len s.length → ¬ T (p.2.1, s ++ [v]) → E (p.2.2.1, v))) ∧
      T (p.2.1, p.2.2.2) ∧
      (∀ v : Str, E' (p.2.2.1, v) → p.2.2.2.length ≤ v.length → v ∈ S) ∧
      ∀ v : Str, E' (p.2.2.1, v) → p.2.2.2.length ≤ v.length → ∀ j : ℕ, j < p.1 → f j →
        ¬ A (j, v) := by
    arith hA [hbP, hbV, h4, hT, hE, hE', hA', hB, hS, hf, primrec_len]
  refine this.of_iff fun ⟨k, c, a, s⟩ ↦ ?_
  simp only [← hTt, ← hEs, ← hEp, ← hAs, ← hBt]
  exact ⟨fun ⟨h1, h2, h3, h4, h5, h6, h7⟩ ↦ ⟨h1, h2, h3, h4, h5, h6, h7⟩,
    fun ⟨h1, h2, h3, h4, h5, h6, h7⟩ ↦ ⟨h1, h2, h3, h4, h5, h6, h7⟩⟩

/-- The enumerations used in the fusion. The rows of `b` are the sets of natural numbers in `N`. The
points of the forcing which do not pass `S` occur in the sequences `z` and `z'`. The points in the
second sequence belong to `N`. -/
structure Lists (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W] (N P : ZFSet.{u})
    (x : κ → ℕ → Bool) (Y : Set κ) (S : Set Str) (z z' : ℕ → ℕ → Bool) (f e e' : ℕ → Prop)
    (b : Set ℕ) : Prop where
  mem : b ∈ reals W
  rows : ∀ G, G ∈ reals N ↔ ∃ n, row b n = G
  conds : Ar (reals W) fun c ↦ natSet (row b c) ∈ P
  light : Ar (reals W) fun c ↦ row b c ∈ reals V
  far : Ar (reals W) fun p : ℕ × ℕ ↦ z p.1 p.2 = true
  near : Ar (reals W) fun p : ℕ × ℕ ↦ z' p.1 p.2 = true
  ar_f : Ar (reals W) f
  ar_e : Ar (reals W) e
  ar_e' : Ar (reals W) e'
  real : ∀ j, e j → Ar (reals N) fun i ↦ z' j i = true
  code : ∀ j, e j → ∃ l ∈ Y, x l = z' j
  small : Small (reals V) S
  catches : Catches V (reals N) S z f
  cover : ∀ l, Passes (x l) S ∨ (∃ j, f j ∧ z j = x l) ∨
    ∃ j, z' j = x l ∧ (l ∈ Y → e j) ∧ (l ∉ Y → e' j)

/-- The points in `N` which are followed up to time `k` form a finite set. -/
theorem Lists.exists_finite (h : Lists V W N P x Y S z z' f e e' b) (k : ℕ) : ∃ L : Set κ,
    L.Finite ∧ L ⊆ Y ∧ (∀ l ∈ L, Ar (reals N) fun i ↦ x l i = true) ∧
      ∀ j < k, e j → ∃ l ∈ L, x l = z' j := by
  have hl (j : {j // e j}) : ∃ l ∈ Y, x l = z' j := h.code j j.property
  choose g hg hgx using hl
  refine ⟨g '' {j | j.val < k}, Set.Finite.image _ ?_, ?_, ?_, fun j hj hej ↦
    ⟨_, ⟨⟨j, hej⟩, hj, rfl⟩, hgx _⟩⟩
  · exact Set.Finite.preimage Subtype.val_injective.injOn (Set.finite_lt_nat k)
  · rintro _ ⟨j, -, rfl⟩
    exact hg j
  · rintro _ ⟨j, -, rfl⟩
    rw [hgx]
    exact h.real j j.property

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

/-- **The step of the fusion.** Above the node of a state there are a big node of a stronger
condition which meets a given requirement, and a light set such that all successors of the node give
states at the next time. -/
theorem CodeCarries.exists_step {k : ℕ} {s : CodeState} (hs : CodeCarries V P S z f b k s)
    {K : ZFSet.{u} → ZFSet.{u} → Prop} (hK : BDef N fun ρ ↦ K (ρ 0) (ρ 1))
    (hKd : ∀ i : ℕ, ∀ t ∈ treeOf (row b s.1), ∃ F, natSet F ∈ P ∧
      treeOf F ⊆ restrict (treeOf (row b s.1)) t ∧ K (zfNat i) (natSet F)) (m : ℕ) :
    ∃ i ≥ m, ∃ (c a : ℕ) (u : Seq), K (zfNat i) (natSet (row b c)) ∧ row b c ⊆ row b s.1 ∧
      s.2.2 <+: u ∧ s.2.2.length + i ≤ u.length ∧ Big (treeOf (row b c)) u ∧
      (∀ w, u ++ [w] ∈ treeOf (row b c) → CodeCarries V P S z f b (k + 1) (c, a, u ++ [w])) ∧
      (∀ (n : ℕ) (v : Str), s.2.2.length ≤ n → u[n]? = some v →
        v ∈ S ∧ ∀ j < k, f j → v ≠ lab (z j) n) ∧
      (∀ v : Str, v.length = len u.length → u ++ [v] ∉ treeOf (row b c) →
        v ∈ S ∧ ∀ j < k, f j → v ≠ lab (z j) u.length) ∧
      ∀ j < k, e j → u ++ [lab (z' j) u.length] ∈ treeOf (row b c) := by
  have hA := hm.arithClosed
  have hcG := ((hP.mem _).mp hs.mem).2.2
  have hG := (h.rows _).mpr ⟨s.1, rfl⟩
  have hE := (h.rows _).mpr ⟨s.2.1, rfl⟩
  have hsel {α : Type} [Primcodable α] {G : Set ℕ} (hG : G ∈ reals N) {g : α → ℕ} (hg : Primrec g) :
      Ar (reals N) fun a ↦ g a ∈ G := by
    have h1 : Ar (reals N) fun n : ℕ ↦ n ∈ G := by simpa [Ar] using hG
    exact h1.comp hA hg
  have hw := ar_walk hA (T := fun _ : ℕ ↦ treeOf (row b s.1)) (E := fun _ : ℕ ↦
    strings (row b s.2.1)) (hsel hG (g := fun p : ℕ × Seq ↦ encode p.2) (Primrec.encode.comp .snd))
      (hsel hE (g := fun p : ℕ × Str ↦ encode p.2) (Primrec.encode.comp .snd))
  obtain ⟨Q, hQ, hQw⟩ : ∃ Q : ℕ × Seq × Seq → Prop, Ar (reals N) Q ∧ ∀ i r t,
    IsWalk (treeOf (row b s.1)) (strings (row b s.2.1)) r t ↔ Q (i, r, t) :=
      ⟨_, hw, fun _ _ _ ↦ Iff.rfl⟩
  have hR : Ar (reals N) fun p : ℕ × Seq ↦ Q (0, s.2.2, p.2) ∧
      p.2.length = s.2.2.length + p.1 := by arith hA [hQ]
  obtain ⟨t, ht, htR⟩ := exists_fun hA (R := fun i t ↦ IsWalk (treeOf (row b s.1))
    (strings (row b s.2.1)) s.2.2 t ∧ t.length = s.2.2.length + i) (hR.of_iff fun p ↦ by
      rw [← hQw]) fun i ↦ by
    obtain ⟨t, -, h1, h2⟩ := hcG.exists_walk hs.within hs.node le_rfl
      (Nat.le_add_right s.2.2.length i)
    exact ⟨t, h1, h2⟩
  have htG (i : ℕ) : t i ∈ treeOf (row b s.1) := by
    obtain ⟨t', h1, h2, h3⟩ := hcG.exists_walk hs.within hs.node le_rfl
      (Nat.le_add_right s.2.2.length i)
    exact (htR i).1.unique h2 ((htR i).2.trans h3.symm) ▸ h1
  obtain ⟨L, hL, hLY, hLN, hLe⟩ := h.exists_finite k
  obtain ⟨i, hi, F, hF, E, hE, u, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12⟩ :=
    exists_advance hm hP hPN hVN h.catches hK hG hs.mem hKd ht htG
      (fun i ↦ by rw [(htR i).2]; omega) hL hLN hLY m (k + 1)
  obtain ⟨c, rfl⟩ := (h.rows _).mp hF
  obtain ⟨a, rfl⟩ := (h.rows _).mp hE
  have hlen := h9.length_le
  rw [(htR i).2] at hlen
  have hstep : s.2.2 <+: u := (htR i).1.1.trans h9
  have hcF := ((hP.mem _).mp h1).2.2
  refine ⟨i, hi, c, a, u, h2, h3, hstep, hlen, h8, fun w hw ↦ ⟨h1, h4, h5, fun r hr hl ↦
    h6 r hr (le_trans (by simp) hl), hw, fun v hv hl ↦ h11 (.inr ⟨hv, le_trans (by simp) hl⟩),
    fun v hv hl j hj hfj ↦ h12 j hj hfj v (.inr ⟨hv, le_trans (by simp) hl⟩) _⟩,
    fun n v hn hv ↦ ?_, fun v hv hn ↦ ?_, fun j hj hej ↦ ?_⟩
  · have hvl := hcF.length_term h7 hv
    rcases Nat.lt_or_ge n (t i).length with h13 | h13
    · have h14 : (t i)[n]? = some v := by
        obtain ⟨r, rfl⟩ := h9
        rwa [List.getElem?_append_left h13] at hv
      have h15 := (htR i).1.term hn h14
      have h16 : s.2.2.length ≤ v.length := by
        rw [hvl]
        exact hn.trans (le_len n).le
      refine ⟨hs.sub v h15 h16, fun j hj hfj he ↦ hs.free v h15 h16 j hj hfj ?_⟩
      rw [hvl]
      exact he
    · have h14 : v ∈ piece (t i) u (strings (row b a)) := .inl ⟨n, h13, hv⟩
      exact ⟨h11 h14, fun j hj hfj ↦ h12 j (by omega) hfj v h14 _⟩
  · have h14 : v ∈ piece (t i) u (strings (row b a)) := .inr ⟨subset_plus _
      ((h6 u h7 le_rfl v).2 h8 hv hn), by
        rw [hv]
        exact (le_len _).le⟩
    exact ⟨h11 h14, fun j hj hfj ↦ h12 j (by omega) hfj v h14 _⟩
  · obtain ⟨l, hl, hlz⟩ := hLe j hj hej
    exact hlz ▸ h10 l hl

/-- Below each condition in `N` there is a state. -/
theorem Lists.exists_state {G : Set ℕ} (hG : G ∈ reals N) (hGP : natSet G ∈ P) :
    ∃ s : CodeState, CodeCarries V P S z f b 0 s ∧ row b s.1 ⊆ G := by
  have hA := hm.arithClosed
  have hcG := ((hP.mem _).mp hGP).2.2
  have h0 : Ar (reals N) fun n : ℕ ↦ n ∈ G := by simpa [Ar] using hG
  have hR : Ar (reals N) fun p : ℕ × Seq ↦ encode p.2 ∈ G ∧ p.1 ≤ p.2.length := by arith hA [h0]
  obtain ⟨t, ht, htR⟩ := exists_fun hA (R := fun i t ↦ t ∈ treeOf G ∧ i ≤ t.length) hR fun i ↦ by
    obtain ⟨t, h1, -, h2, -⟩ := hcG.exists_big hcG.root i
    exact ⟨t, h1, h2⟩
  obtain ⟨i, hi, F, hF, E, hE, u, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12⟩ :=
    exists_advance hm hP hPN hVN h.catches (K := fun i _ ↦ i = i) (by
      have hne := hm.nonempty
      bdef hne) hG hGP (fun _ t ht ↦ hP.dense_restrict hGP
        (K := fun _ ↦ _) (fun p hp ↦ ⟨p, hp, fun _ h ↦ h, rfl⟩) ht) ht (fun i ↦ (htR i).1)
      (fun i ↦ (htR i).2) Set.finite_empty (by simp) (Set.empty_subset _) 0 0
  obtain ⟨c, rfl⟩ := (h.rows _).mp hF
  obtain ⟨a, rfl⟩ := (h.rows _).mp hE
  exact ⟨(c, a, u), ⟨h1, h4, h5, h6, h7, fun v hv hl ↦ h11 (.inr ⟨hv, hl⟩),
    fun _ _ _ j hj ↦ absurd hj (Nat.not_lt_zero j)⟩, h3⟩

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

/-- **A generic condition.** The restrictions of the new condition to its long nodes are contained
in conditions in `N` which meet the requirements. -/
theorem Lists.exists_generic {R : ℕ → Set ℕ → Prop}
    (hR : ∀ k, ∀ G ∈ reals N, natSet G ∈ P → ∃ K : ZFSet.{u} → ZFSet.{u} → Prop,
      BDef N (fun ρ ↦ K (ρ 0) (ρ 1)) ∧ (∀ i : ℕ, ∀ t ∈ treeOf G, ∃ F, natSet F ∈ P ∧
        treeOf F ⊆ restrict (treeOf G) t ∧ K (zfNat i) (natSet F)) ∧
      ∀ i ≥ k, ∀ F, natSet F ∈ P → K (zfNat i) (natSet F) → R k F)
    (hRb : Ar (reals W) fun p : ℕ × ℕ ↦ R p.1 (row b p.2))
    (hRe : ∀ j, e' j → ∀ F, natSet F ∈ P → R j F → ∃ m, treeOf F ⊆ avoid (treeOf F) (z' j) m)
    {G₀ : Set ℕ} (hG₀ : G₀ ∈ reals N) (hGP : natSet G₀ ∈ P) :
    ∃ G ∈ reals W, natSet G ∈ P ∧ G ⊆ G₀ ∧ ∀ k, ∃ m, ∀ t ∈ treeOf G, m ≤ t.length →
      ∃ F ∈ reals N, natSet F ∈ P ∧ R k F ∧ restrict (treeOf G) t ⊆ treeOf F :=
  h.exists_generic_of_steps hm hP hPN hVN (fun k s hs _ ↦ by
    obtain ⟨K, hK, hKd, hKR⟩ := hR k _ ((h.rows _).mpr ⟨_, rfl⟩) hs.mem
    obtain ⟨i, hi, c, a, u, h1, h2, h3, -, h5, h6, h7, h8, h9⟩ :=
      hs.exists_step hm hP hPN hVN h hK hKd k
    obtain ⟨v, -, -, hv, -⟩ := id h5
    exact ⟨c, a, u, ⟨h2, h3, h5, h6, h7, h8, h9⟩, hKR i hi _ (h6 v hv).mem h1⟩)
    hRb hRe hG₀ hGP

end TopologyByExample.Forcing.RandomGuess
