/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.SeqFusion

/-!
# Fusion along arithmetical relations

Suppose that the states of a fusion for the coding forcing are described by relations in an
arithmetically closed family, and that every state admits a plan. Then the least plans are given by
a function in this family, and the fusion gives a condition in it. The points which have to be
controlled are given by two sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight Encodable
open scoped ENNReal

variable {𝒱 𝒲 : Set (Set ℕ)}

/-- Being the initial segment of a point at a level is arithmetical. -/
theorem ar_lab (h𝒲 : ArithClosed 𝒲) {z : ℕ → ℕ → Bool}
    (hz : Ar 𝒲 fun p : ℕ × ℕ ↦ z p.1 p.2 = true) :
    Ar 𝒲 fun p : (ℕ × ℕ) × Str ↦ p.2 = lab (z p.1.1) p.1.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒲 Q ∧ ∀ i j, z i j = true ↔ Q (i, j) :=
    ⟨_, hz, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒲 fun p : (ℕ × ℕ) × Str ↦ p.2.length = (p.1.2 + 1) * (p.1.2 + 1) ∧
      ∀ i : ℕ, i < p.2.length → (p.2[i]? = some true ∧ Q (p.1.1, i)) ∨
        (p.2[i]? = some false ∧ ¬ Q (p.1.1, i)) := by
    arith h𝒲 [hQ, Primrec.nat_mul]
  refine this.of_iff fun ⟨⟨j, m⟩, s⟩ ↦ ?_
  constructor
  · rintro ⟨h1, h2⟩
    have h1 : s.length = len m := h1
    change s = lab (z j) m
    refine List.ext_getElem? fun i ↦ ?_
    by_cases hi : i < s.length
    · have h3 := h2 i hi
      have hi' : i < len m := h1 ▸ hi
      simp only [← h] at h3
      simp only [lab, seg, List.getElem?_map, List.getElem?_range hi', Option.map_some]
      cases hy : z j i <;> simp_all
    · rw [List.getElem?_eq_none (by omega), List.getElem?_eq_none (by
        rw [length_lab]
        exact h1 ▸ not_lt.mp hi)]
  · intro (hs : s = lab (z j) m)
    refine ⟨hs ▸ length_lab .., fun i hi ↦ ?_⟩
    have hi' : i < len m := by rwa [hs, length_lab] at hi
    simp only [← h, hs, lab, seg, List.getElem?_map, List.getElem?_range hi', Option.map_some]
    cases hy : z j i <;> simp

/-- The plan `b` is admissible for the state `n` at time `k`. -/
structure Plans (nd : ℕ → Seq) (V Pr : ℕ → ℕ → Prop) (S : Set Str) (z : ℕ → ℕ → Bool)
    (f : ℕ → Prop) (z' : ℕ → ℕ → Bool) (e : ℕ → Prop) (k n : ℕ) (b : Plan) : Prop where
  above : nd n <+: b.1
  next : ∀ (v : Str) (j : ℕ), (v, j) ∈ b.2 → V (k + 1) j ∧ nd j = b.1 ++ [v] ∧ Pr n j
  two : ∃ (v w : Str) (j m : ℕ), ¬ v = w ∧ (v, j) ∈ b.2 ∧ (w, m) ∈ b.2
  func : ∀ (v : Str) (j m : ℕ), (v, j) ∈ b.2 → (v, m) ∈ b.2 → j = m
  term : ∀ (m : ℕ) (v : Str), (nd n).length ≤ m → b.1[m]? = some v →
    v ∈ S ∧ ∀ j : ℕ, j < k → f j → ¬ v = lab (z j) m
  miss : ∀ v : Str, v.length = len b.1.length → (∀ j : ℕ, ¬ (v, j) ∈ b.2) →
    v ∈ S ∧ ∀ j : ℕ, j < k → f j → ¬ v = lab (z j) b.1.length
  keep : ∀ j : ℕ, j < k → e j → ∃ (v : Str) (m : ℕ), v = lab (z' j) b.1.length ∧ (v, m) ∈ b.2

variable {nd : ℕ → Seq} {cn : ℕ → Set Seq} {V Pr : ℕ → ℕ → Prop} {S : Set Str}
  {z z' : ℕ → ℕ → Bool} {f e e' : ℕ → Prop}

private theorem ar_plans (h𝒲 : ArithClosed 𝒲) (hn : Ar 𝒲 fun p : ℕ × Seq ↦ nd p.1 = p.2)
    (hV : Ar 𝒲 fun p : ℕ × ℕ ↦ V p.1 p.2) (hP : Ar 𝒲 fun p : ℕ × ℕ ↦ Pr p.1 p.2)
    (hS : Ar 𝒲 fun s ↦ s ∈ S) (hz : Ar 𝒲 fun p : ℕ × ℕ ↦ z p.1 p.2 = true) (hf : Ar 𝒲 f)
    (hz' : Ar 𝒲 fun p : ℕ × ℕ ↦ z' p.1 p.2 = true) (he : Ar 𝒲 e) :
    Ar 𝒲 fun p : (ℕ × ℕ) × Plan ↦ Plans nd V Pr S z f z' e p.1.1 p.1.2 p.2 := by
  have h1 := ar_lab h𝒲 hz
  have h2 := ar_lab h𝒲 hz'
  obtain ⟨N, hN, hNn⟩ : ∃ N : ℕ × Seq → Prop, Ar 𝒲 N ∧ ∀ i s, nd i = s ↔ N (i, s) :=
    ⟨_, hn, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨V', hV, hV'⟩ : ∃ P : ℕ × ℕ → Prop, Ar 𝒲 P ∧ ∀ i s, V i s ↔ P (i, s) :=
    ⟨_, hV, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨P', hP, hP'⟩ : ∃ P : ℕ × ℕ → Prop, Ar 𝒲 P ∧ ∀ i s, Pr i s ↔ P (i, s) :=
    ⟨_, hP, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨A, hA, hAa⟩ : ∃ A : (ℕ × ℕ) × Str → Prop, Ar 𝒲 A ∧ ∀ i m v, v = lab (z i) m ↔
    A ((i, m), v) := ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hBb⟩ : ∃ A : (ℕ × ℕ) × Str → Prop, Ar 𝒲 A ∧ ∀ i m v, v = lab (z' i) m ↔
    A ((i, m), v) := ⟨_, h2, fun _ _ _ ↦ Iff.rfl⟩
  have : Ar 𝒲 fun p : (ℕ × ℕ) × Plan ↦ ∃ s : Seq, N (p.1.2, s) ∧ s <+: p.2.1 ∧
      (∀ (v : Str) (j : ℕ), (v, j) ∈ p.2.2 → V' (p.1.1 + 1, j) ∧ N (j, p.2.1 ++ [v]) ∧
        P' (p.1.2, j)) ∧
      (∃ (v w : Str) (j m : ℕ), ¬ v = w ∧ (v, j) ∈ p.2.2 ∧ (w, m) ∈ p.2.2) ∧
      (∀ (v : Str) (j m : ℕ), (v, j) ∈ p.2.2 → (v, m) ∈ p.2.2 → j = m) ∧
      (∀ (m : ℕ) (v : Str), s.length ≤ m → p.2.1[m]? = some v →
        v ∈ S ∧ ∀ j : ℕ, j < p.1.1 → f j → ¬ A ((j, m), v)) ∧
      (∀ v : Str, v.length = (p.2.1.length + 1) * (p.2.1.length + 1) →
        (∀ j : ℕ, ¬ (v, j) ∈ p.2.2) →
        v ∈ S ∧ ∀ j : ℕ, j < p.1.1 → f j → ¬ A ((j, p.2.1.length), v)) ∧
      ∀ j : ℕ, j < p.1.1 → e j → ∃ (v : Str) (m : ℕ), B ((j, p.2.1.length), v) ∧
        (v, m) ∈ p.2.2 := by
    arith h𝒲 [hN, hV, hP, hA, hB, hS, hf, he, Primrec.nat_mul]
  refine this.of_iff fun ⟨⟨k, n⟩, b⟩ ↦ ?_
  simp only [← hNn, ← hV', ← hP', ← hAa, ← hBb]
  constructor
  · rintro ⟨s, rfl, h1, h2, h3, h4, h5, h6, h7⟩
    exact ⟨h1, h2, h3, h4, h5, h6, h7⟩
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    exact ⟨_, rfl, h1, h2, h3, h4, h5, h6, h7⟩

/-- The tree `q` is the result of a fusion with the states `R k` at time `k`. -/
structure Fused (nd : ℕ → Seq) (cn : ℕ → Set Seq) (V Pr : ℕ → ℕ → Prop) (o : ℕ) (q : Set Seq)
    (R : ℕ → ℕ → Prop) : Prop where
  root : ∀ n, R 0 n ↔ n = o
  valid : ∀ {k n}, R k n → V k n
  below : q ⊆ cn o
  closed : ∀ s ∈ q, ∀ t, t <+: s → t ∈ q
  mem : ∀ {k n}, R k n → nd n ∈ q
  mem_cn : ∀ {k n t}, R k n → t ∈ q → nd n <+: t → t ∈ cn n
  exists_at : ∀ k, ∃ m, ∀ t ∈ q, m ≤ t.length → ∃ n, R k n ∧ nd n <+: t
  unique : ∀ {k n m t}, R k n → R k m → nd n <+: t → nd m <+: t → n = m
  parent : ∀ {k j}, R (k + 1) j → ∃ n, R k n ∧ nd n <+: nd j ∧ Pr n j

/-- **Fusion along arithmetical relations.** -/
theorem exists_fused (h𝒲 : ArithClosed 𝒲) (hn : Ar 𝒲 fun p : ℕ × Seq ↦ nd p.1 = p.2)
    (hV : Ar 𝒲 fun p : ℕ × ℕ ↦ V p.1 p.2) (hP : Ar 𝒲 fun p : ℕ × ℕ ↦ Pr p.1 p.2)
    (hS : Ar 𝒲 fun s ↦ s ∈ S) (hz : Ar 𝒲 fun p : ℕ × ℕ ↦ z p.1 p.2 = true) (hf : Ar 𝒲 f)
    (hz' : Ar 𝒲 fun p : ℕ × ℕ ↦ z' p.1 p.2 = true) (he : Ar 𝒲 e)
    (hc : ∀ {k i}, V k i → ∀ s v, s ++ [v] ∈ cn i → s ∈ cn i ∧ v.length = len s.length)
    (hnc : ∀ {k i}, V k i → nd i ∈ cn i) (hle : ∀ {i j}, Pr i j → cn j ⊆ cn i)
    (hex : ∀ k n, V k n → ∃ b, Plans nd V Pr S z f z' e k n b) {o : ℕ} (ho : V 0 o) :
    ∃ q R, Ar 𝒲 (fun t ↦ t ∈ q) ∧ Fused nd cn V Pr o q R ∧
      ∀ {ι : Type*} (x : ι → ℕ → Bool) (Y : Set ι), Small 𝒱 S →
        (∀ k n, V k n → ∀ j < k, e' j → ∃ m, cn n ⊆ avoid (cn n) (z' j) m) →
        (∀ l, Passes (x l) S ∨ (∃ j, f j ∧ z j = x l) ∨
          ∃ j, z' j = x l ∧ (l ∈ Y → e j) ∧ (l ∉ Y → e' j)) → IsCond 𝒱 x Y q := by
  classical
  have hA := ar_plans h𝒲 hn hV hP hS hz hf hz' he
  -- the least plans
  let G (k n : ℕ) (b : Plan) : Prop := (V k n ∧ Plans nd V Pr S z f z' e k n b ∧
    ∀ c : Plan, encode c < encode b → ¬ Plans nd V Pr S z f z' e k n c) ∨ (¬ V k n ∧ b = ([], []))
  have hG (k n : ℕ) : ∃ b, G k n b := by
    by_cases hkn : V k n
    · have h1 : ∃ m, ∃ b, encode b = m ∧ Plans nd V Pr S z f z' e k n b :=
        let ⟨b, hb⟩ := hex k n hkn
        ⟨_, b, rfl, hb⟩
      obtain ⟨b, h2, h3⟩ := Nat.find_spec h1
      exact ⟨b, .inl ⟨hkn, h3, fun c hc h4 ↦ Nat.find_min h1 (h2 ▸ hc) ⟨c, rfl, h4⟩⟩⟩
    · exact ⟨_, .inr ⟨hkn, rfl⟩⟩
  have hGu {k n : ℕ} {b c : Plan} (hb : G k n b) (hc : G k n c) : b = c := by
    rcases hb with ⟨h1, h2, h3⟩ | ⟨h1, rfl⟩ <;> rcases hc with ⟨h4, h5, h6⟩ | ⟨h4, rfl⟩
    · rcases lt_trichotomy (encode b) (encode c) with h | h | h
      · exact absurd h2 (h6 _ h)
      · exact encode_injective h
      · exact absurd h5 (h3 _ h)
    · exact absurd h1 h4
    · exact absurd h4 h1
    · rfl
  choose a ha using hG
  have haA : Ar 𝒲 fun p : (ℕ × ℕ) × Plan ↦ a p.1.1 p.1.2 = p.2 := by
    obtain ⟨A, hA, hAa⟩ : ∃ A : (ℕ × ℕ) × Plan → Prop, Ar 𝒲 A ∧ ∀ k n b,
      Plans nd V Pr S z f z' e k n b ↔ A ((k, n), b) := ⟨_, hA, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨V', hV, hV'⟩ : ∃ P : ℕ × ℕ → Prop, Ar 𝒲 P ∧ ∀ i s, V i s ↔ P (i, s) :=
      ⟨_, hV, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒲 fun p : (ℕ × ℕ) × Plan ↦ (V' p.1 ∧ A p ∧
        ∀ c : Plan, encode c < encode p.2 → ¬ A (p.1, c)) ∨ (¬ V' p.1 ∧ p.2 = ([], [])) := by
      arith h𝒲 [hA, hV]
    refine this.of_iff fun ⟨⟨k, n⟩, b⟩ ↦ ?_
    simp only [← hAa, ← hV']
    exact ⟨fun h ↦ hGu (ha k n) h, fun h ↦ h ▸ ha k n⟩
  have hp {k n : ℕ} (h : V k n) : Plans nd V Pr S z f z' e k n (a k n) := by
    rcases ha k n with ⟨-, h1, -⟩ | ⟨h1, -⟩
    · exact h1
    · exact absurd h h1
  have hF : Fuses nd cn a V o := ⟨ho, hc, hnc, fun h ↦ (hp h).above, fun h hv ↦
    ⟨((hp h).next _ _ hv).1, ((hp h).next _ _ hv).2.1, hle ((hp h).next _ _ hv).2.2⟩,
    fun h ↦ (hp h).two, fun h h1 h2 ↦ (hp h).func _ _ _ h1 h2⟩
  refine ⟨tree nd a o, Reach a o, ar_tree h𝒲 hn haA, ⟨fun n ↦ ⟨fun h ↦ by cases h; rfl,
    fun h ↦ h ▸ .zero⟩, hF.valid, hF.tree_subset, fun s hs t ht ↦ prefix_tree hs ht,
    fun {k n} h ↦ ⟨k, n, h, List.prefix_rfl⟩, hF.mem_cn, hF.exists_at, hF.unique, ?_⟩, ?_⟩
  · rintro k j (_ | ⟨hi, hv⟩)
    have h1 := hp (hF.valid hi)
    obtain ⟨-, h2, h3⟩ := h1.next _ _ hv
    exact ⟨_, hi, h1.above.trans (h2 ▸ List.prefix_append ..), h3⟩
  · intro ι x Y hS hd hx
    refine hF.isCond (F := fun k ↦ {l | ∃ j < k, f j ∧ z j = x l})
      (E := fun k ↦ {l | ∃ j < k, z' j = x l ∧ (l ∈ Y → e j) ∧ (l ∉ Y → e' j)})
      ⟨fun h m v h1 h2 ↦ ?_, fun h v h1 h2 ↦ ?_, fun h l hl hlY ↦ ?_, fun {k i} h l hl hlY ↦ ?_⟩
      hS fun l ↦ ?_
    · obtain ⟨h3, h4⟩ := (hp h).term m v h1 h2
      exact ⟨h3, fun l ⟨j, hj, hfj, hl⟩ ↦ hl ▸ h4 j hj hfj⟩
    · obtain ⟨h3, h4⟩ := (hp h).miss v h1 h2
      exact ⟨h3, fun l ⟨j, hj, hfj, hl⟩ ↦ hl ▸ h4 j hj hfj⟩
    · obtain ⟨j, hj, h1, h2, -⟩ := hl
      obtain ⟨v, m, rfl, h4⟩ := (hp h).keep j hj (h2 hlY)
      exact ⟨m, h1 ▸ h4⟩
    · obtain ⟨j, hj, h1, -, h2⟩ := hl
      exact h1 ▸ hd k i h j hj (h2 hlY)
    · rcases hx l with h | ⟨j, h1, h2⟩ | ⟨j, h1, h2⟩
      · exact .inl h
      · exact .inr (.inl ⟨j + 1, fun m hm ↦ ⟨j, by omega, h1, h2⟩⟩)
      · exact .inr (.inr ⟨j + 1, fun m hm ↦ ⟨j, by omega, h1, h2⟩⟩)

end TopologyByExample.Forcing.RandomGuess
