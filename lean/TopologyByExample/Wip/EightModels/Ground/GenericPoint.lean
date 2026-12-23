/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.PerfectTrees
public import TopologyByExample.Forcing.PartitionTight.Arithmetic
import TopologyByExample.Forcing.PartitionTight.Row

/-!
# A generic point for countably many trees

Let countably many perfect trees and countably many predense sequences of tuples of these trees be
given by arithmetical relations. We find a point such that all sections which it determines are
predense again. The point can be chosen on a given tree and different from countably many given
points, and it is arithmetical in the data.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.EightModels

open PartitionTight Encodable

variable {𝒩 : Set (Set ℕ)}

/-- **Dependent choice** with a given first value, for an arithmetical total relation. -/
theorem exists_seq_from {α : Type*} [Primcodable α] (h𝒩 : ArithClosed 𝒩) {R : ℕ → α → α → Prop}
    (hR : Ar 𝒩 fun p : ℕ × α × α ↦ R p.1 p.2.1 p.2.2) (a₀ : α) (h : ∀ j a, ∃ b, R j a b) :
    ∃ g : ℕ → α, g 0 = a₀ ∧ (∀ j, R j (g j) (g (j + 1))) ∧
      Ar 𝒩 fun p : ℕ × α ↦ g p.1 = p.2 := by
  obtain ⟨f, hf0, hf, hfA⟩ := Ar.exists_seq h𝒩 (R := fun j v v' ↦ ∀ a : α,
    ((v = 0 ∧ a = a₀) ∨ v = encode a + 1) → ∃ b : α, v' = encode b + 1 ∧ R j a b)
    (by
      obtain ⟨Q, hQ, hQR⟩ : ∃ Q : ℕ × α × α → Prop, Ar 𝒩 Q ∧ ∀ i v v', R i v v' ↔ Q (i, v, v') :=
        ⟨_, hR, fun _ _ _ ↦ Iff.rfl⟩
      simp only [hQR]
      arith h𝒩 [hQ]) fun j v ↦ by
    by_cases hv : ∃ a : α, (v = 0 ∧ a = a₀) ∨ v = encode a + 1
    · obtain ⟨a, ha⟩ := hv
      obtain ⟨b, hb⟩ := h j a
      refine ⟨_, fun a' ha' ↦ ⟨b, rfl, ?_⟩⟩
      obtain rfl : a = a' := by
        rcases ha with ⟨h₁, h₂⟩ | h₁ <;> rcases ha' with ⟨h₁', h₂'⟩ | h₁'
        · exact h₂.trans h₂'.symm
        · omega
        · omega
        · exact encode_injective (by omega)
      exact hb
    · exact ⟨0, fun a ha ↦ (hv ⟨a, ha⟩).elim⟩
  have hg (j : ℕ) : ∃ a : α, (f j = 0 ∧ a = a₀) ∨ f j = encode a + 1 := by
    induction j with
    | zero => exact ⟨a₀, .inl ⟨hf0, rfl⟩⟩
    | succ j ih =>
      obtain ⟨a, ha⟩ := ih
      obtain ⟨b, hb, -⟩ := hf j a ha
      exact ⟨b, .inr hb⟩
  choose g hg using hg
  have hu {j : ℕ} {a : α} (ha : (f j = 0 ∧ a = a₀) ∨ f j = encode a + 1) : g j = a := by
    rcases hg j with ⟨h₁, h₂⟩ | h₁ <;> rcases ha with ⟨h₁', h₂'⟩ | h₁'
    · exact h₂.trans h₂'.symm
    · omega
    · omega
    · exact encode_injective (by omega)
  refine ⟨g, hu (.inl ⟨hf0, rfl⟩), fun j ↦ ?_, ?_⟩
  · obtain ⟨b, hb, hR⟩ := hf j _ (hg j)
    exact hu (.inr hb) ▸ hR
  · obtain ⟨F, hF, hFf⟩ : ∃ F : ℕ × ℕ → Prop, Ar 𝒩 F ∧ ∀ j v, f j = v ↔ F (j, v) :=
      ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun p : ℕ × α ↦ ∃ v : ℕ, F (p.1, v) ∧
        ((v = 0 ∧ p.2 = a₀) ∨ v = encode p.2 + 1) := by arith h𝒩 [hF]
    refine this.of_iff fun p ↦ ⟨?_, ?_⟩
    · rintro ⟨v, hv, h⟩
      obtain rfl := (hFf _ _).mpr hv
      exact hu h
    · intro hp
      exact ⟨_, (hFf _ _).mp rfl, hp ▸ hg p.1⟩

/-- The tuple of trees given by a finite sequence of indices, with the full tree elsewhere. -/
def entry (J : ℕ → Set Str) (p : List ℕ) (i : ℕ) : Set Str :=
  {t | ∀ r, p[i]? = some r → t ∈ J r}

theorem entry_of_some {J : ℕ → Set Str} {p : List ℕ} {i r : ℕ} (h : p[i]? = some r) :
    entry J p i = J r := by
  ext t
  simp [entry, h]

theorem entry_of_none {J : ℕ → Set Str} {p : List ℕ} {i : ℕ} (h : p[i]? = none) :
    entry J p i = Set.univ := by
  ext t
  simp [entry, h]

/-- Every tuple is given by a finite sequence of indices. -/
theorem exists_entry {J : ℕ → Set Str} {p : ℕ → Set Str} (hp : ∀ i, p i ∈ Set.range J)
    (hf : Finitary p) : ∃ q : List ℕ, ∀ i, entry J q i = p i := by
  obtain ⟨l, hl⟩ := hf
  choose r hr using hp
  refine ⟨(List.range l).map r, fun i ↦ ?_⟩
  rcases Nat.lt_or_ge i l with h | h
  · rw [entry_of_some (r := r i) (by simp [h]), hr]
  · rw [entry_of_none (by simp [h]), hl i h]

theorem finitary_entry (J : ℕ → Set Str) (p : List ℕ) : Finitary (entry J p) :=
  ⟨p.length, fun _ h ↦ entry_of_none (List.getElem?_eq_none h)⟩

theorem entry_mem {J : ℕ → Set Str} (hJ : IsAdmissible (Set.range J)) (p : List ℕ) (i : ℕ) :
    entry J p i ∈ Set.range J := by
  cases h : p[i]? with
  | none => exact entry_of_none (J := J) h ▸ hJ.full
  | some r => exact entry_of_some (J := J) h ▸ ⟨r, rfl⟩

/-- One step in the construction of the generic point. -/
def PointStep (J : ℕ → Set Str) (𝒜 : ℕ → Family) (P : ℕ → Set Str) (n a a' : ℕ) : Prop :=
  J a' ⊆ J a ∧ (∃ s, IsStem (J a') s ∧ n < s.length ∧ s ∉ P n) ∧
    ∀ (m i : ℕ) (p : List ℕ), n = encode (m, i, p) →
      ∃ k, (∀ j, j ≠ i → Compat (Set.range J) (entry J p j) (𝒜 m k j)) ∧ J a' ⊆ 𝒜 m k i

variable {J : ℕ → Set Str} {𝒜 : ℕ → Family} {P : ℕ → Set Str}

private theorem exists_pointStep (hJ : IsAdmissible (Set.range J))
    (h𝒜 : ∀ m, Predense (Set.range J) (𝒜 m)) (hP : ∀ n, ∀ s ∈ P n, ∀ t, t <+: s → t ∈ P n)
    (hPc : ∀ n, ∀ s ∈ P n, ∀ t ∈ P n, Comparable s t) (n a : ℕ) :
    ∃ a', PointStep J 𝒜 P n a a' := by
  classical
  obtain ⟨b, hba, hb⟩ : ∃ b, J b ⊆ J a ∧ ∀ (m i : ℕ) (p : List ℕ), n = encode (m, i, p) →
      ∃ k, (∀ j, j ≠ i → Compat (Set.range J) (entry J p j) (𝒜 m k j)) ∧ J b ⊆ 𝒜 m k i := by
    by_cases hn : ∃ q : ℕ × ℕ × List ℕ, n = encode q
    · obtain ⟨⟨m, i, p⟩, rfl⟩ := hn
      obtain ⟨k, hk⟩ := h𝒜 m (fun j ↦ if j = i then J a else entry J p j)
        (fun j ↦ by split_ifs; exacts [⟨a, rfl⟩, entry_mem hJ p j]) (by
          obtain ⟨l, hl⟩ := finitary_entry J p
          exact ⟨max l (i + 1), fun j hj ↦ by
            beta_reduce; rw [ite_eq_right (by omega)]; exact hl j (by omega)⟩)
      obtain ⟨_, ⟨b, rfl⟩, h₁, h₂⟩ := hk i
      rw [ite_eq_left rfl] at h₁
      refine ⟨b, h₁, fun m' i' p' he ↦ ?_⟩
      obtain ⟨rfl, rfl, rfl⟩ : m = m' ∧ i = i' ∧ p = p' := by simpa using encode_injective he
      refine ⟨k, fun j hj ↦ ?_, h₂⟩
      have := hk j
      rwa [ite_eq_right hj] at this
    · exact ⟨a, subset_rfl, fun m i p he ↦ (hn ⟨_, he⟩).elim⟩
  have hbp := hJ.perfect _ ⟨b, rfl⟩
  obtain ⟨v, -, h₀, h₁⟩ := hbp.split [] hbp.nil
  obtain ⟨w, hw, hwP⟩ : ∃ w ∈ J b, w ∉ P n := by
    by_contra! hno
    have := prefix_of_comparable_append (.inl List.prefix_rfl)
      (hPc n _ (hno _ h₀) _ (hno _ h₁))
    have := this.length_le
    simp at this
  obtain ⟨t, ht, hwt, htn⟩ := hbp.exists_length hw (n + 1)
  obtain ⟨a', ha'⟩ := hJ.below _ ⟨b, rfl⟩ t ht
  have hsub : J a' ⊆ J b := ha' ▸ below_subset
  obtain ⟨s, hs⟩ := (hbp.below ht).exists_isStem
  have hts := hs.prefix_of_below
  refine ⟨a', hsub.trans hba, ⟨s, ha' ▸ hs, lt_of_lt_of_le htn hts.length_le,
    fun h ↦ hwP (hP n s h w (hwt.trans hts))⟩, fun m i p he ↦ ?_⟩
  obtain ⟨k, hk, hki⟩ := hb m i p he
  exact ⟨k, hk, hsub.trans hki⟩

/-- **The generic point.** -/
theorem exists_genericPoint (h𝒩 : ArithClosed 𝒩) (hJ : IsAdmissible (Set.range J))
    (hJA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ J p.1)
    (h𝒜 : ∀ m, Predense (Set.range J) (𝒜 m))
    (h𝒜A : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ 𝒜 p.1.1 p.1.2.1 p.1.2.2)
    (hP : ∀ n, ∀ s ∈ P n, ∀ t, t <+: s → t ∈ P n)
    (hPc : ∀ n, ∀ s ∈ P n, ∀ t ∈ P n, Comparable s t) (hPA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ P p.1)
    (a₀ : ℕ) : ∃ u : ℕ → Bool, InBody (J a₀) u ∧ (∀ n, ¬ InBody (P n) u) ∧
      (∀ m i, Predense (Set.range J) (sect (𝒜 m) i u)) ∧
      Ar 𝒩 fun s : Str ↦ ∃ k, s = seg u k := by
  obtain ⟨g, hg0, hg, hgA⟩ := exists_seq_from h𝒩 (R := PointStep J 𝒜 P) (by
    obtain ⟨Q, hQ, hQJ⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ r t, t ∈ J r ↔ Q (r, t) :=
      ⟨_, hJA, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨S, hS, hS𝒜⟩ : ∃ S : (ℕ × ℕ × ℕ) × Str → Prop, Ar 𝒩 S ∧
        ∀ m k i t, t ∈ 𝒜 m k i ↔ S ((m, k, i), t) := ⟨_, h𝒜A, fun _ _ _ _ ↦ Iff.rfl⟩
    obtain ⟨W, hW, hWP⟩ : ∃ W : ℕ × Str → Prop, Ar 𝒩 W ∧ ∀ r t, t ∈ P r ↔ W (r, t) :=
      ⟨_, hPA, fun _ _ ↦ Iff.rfl⟩
    simp only [PointStep, Compat, entry, IsStem, Comparable, Set.exists_range_iff, Set.subset_def,
      Set.mem_ofPred_eq, hQJ, hS𝒜, hWP]
    arith h𝒩 [hQ, hS, hW]) a₀ (exists_pointStep hJ h𝒜 hP hPc)
  have hanti {m n : ℕ} (h : m ≤ n) : J (g n) ⊆ J (g m) :=
    antitone_nat_of_succ_le (f := fun n ↦ J (g n)) (fun n ↦ (hg n).1) h
  have hperf (n : ℕ) := hJ.perfect _ ⟨g n, rfl⟩
  choose σ hσ hσl hσP using fun n ↦ (hg n).2.1
  obtain ⟨u, hu⟩ := exists_point (σ := σ) (fun n ↦ (hσ n).le (hσ (n + 1)) (hanti (by omega))) hσl
  have hbody (n : ℕ) : InBody (J (g n)) u := fun k ↦ by
    refine hanti (show n ≤ max n k + 1 by omega) ((hperf _).closed _
      ((hσ (max n k)).mem (hperf _)) _ (hu (max n k) ▸ seg_prefix u ?_))
    have := hσl (max n k)
    omega
  refine ⟨u, hg0 ▸ hbody 0, fun n h ↦ hσP n (hu n ▸ h _), fun m i p hp hpf ↦ ?_, ?_⟩
  · obtain ⟨q, hq⟩ := exists_entry hp hpf
    obtain ⟨k, hk, hki⟩ := (hg (encode (m, i, q))).2.2 m i q rfl
    refine ⟨k, fun j ↦ ?_⟩
    by_cases hj : j = i
    · subst hj
      refine ⟨p j, hp j, subset_rfl, fun t _ ↦ mem_sect.mpr (.inl ⟨rfl, fun n ↦ ?_⟩)⟩
      exact hki (hbody _ n)
    · exact hq j ▸ (hk j hj).mono subset_rfl subset_rfl fun t ht ↦ mem_sect.mpr (.inr ⟨hj, ht⟩)
  · obtain ⟨F, hF, hFg⟩ : ∃ F : ℕ × ℕ → Prop, Ar 𝒩 F ∧ ∀ j v, g j = v ↔ F (j, v) :=
      ⟨_, hgA, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨Q, hQ, hQJ⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ r t, t ∈ J r ↔ Q (r, t) :=
      ⟨_, hJA, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun s : Str ↦ ∀ n r : ℕ, F (n, r) → Q (r, s) := by arith h𝒩 [hF, hQ]
    refine this.of_iff fun s ↦ ⟨fun h ↦ ?_, ?_⟩
    · have hs := (hQJ _ _).mpr (h (s.length + 1) _ ((hFg _ _).mp rfl))
      have := (hσ _).prefix_of_length hs (hσl _).le
      exact ⟨_, eq_seg (hu _ ▸ this)⟩
    · rintro ⟨k, rfl⟩ n r hr
      obtain rfl := (hFg _ _).mpr hr
      exact (hQJ _ _).mp (hbody n k)

end TopologyByExample.Forcing.EightModels
