/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.Fusion

/-!
# The fusion exists, and it is arithmetical in the data

The steps of the fusion are given by an arithmetical relation. Hence a family of sets of natural
numbers which is closed under arithmetical definitions contains the codes of the new trees if it
contains the codes of the data.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.EightModels

open PartitionTight Encodable

variable {J : ℕ → Set Str} {𝒜 B : ℕ → Family} {h : ℕ → ℕ} {l : ℕ} {𝒩 : Set (Set ℕ)}

theorem isGood_iff {n : ℕ} {S : State} : IsGood J h l n S ↔
    (∀ i w a, Leaf S i w a → i < l ∧ w.length = S.1) ∧
    (∀ i w, i < l → w.length = S.1 → ∃ a, Leaf S i w a) ∧
    (∀ i w a a', Leaf S i w a → Leaf S i w a' → a = a') ∧
    (∀ i w w' a a' s s', Leaf S i w a → Leaf S i w' a' → w ≠ w' → IsStem (J a) s →
      IsStem (J a') s' → ¬ Comparable s s') ∧ ∀ j v, h j = v → n ≤ j → 2 ^ (S.1 * l) ≤ v :=
  ⟨fun ⟨h₁, h₂, h₃, h₄, h₅⟩ ↦ ⟨h₁, h₂, h₃, h₄, fun j _ hv ↦ hv ▸ h₅ j⟩,
    fun ⟨h₁, h₂, h₃, h₄, h₅⟩ ↦ ⟨h₁, h₂, h₃, h₄, fun j ↦ h₅ j _ rfl⟩⟩

theorem fusionStep_iff {n : ℕ} {S S' : State} : FusionStep J 𝒜 B h l n S S' ↔
    (∀ i w' a', Leaf S' i w' a' → ∀ w a, Leaf S i w a → w <+: w' → J a' ⊆ J a) ∧
    S.1 ≤ S'.1 ∧ (∀ v, h n = v → S'.2.2.length ≤ v) ∧
    (∀ c : List Str, c.length = l → (∀ w ∈ c, w.length = S.1) →
      ∃ k ∈ S'.2.2, ∀ i w w' a', c[i]? = some w → w <+: w' → Leaf S' i w' a' →
        J a' ⊆ B n k i) ∧
    (∀ (m : ℕ) (q : Task) (N : ℕ), n = encode (m, q, N) → Fits l S q →
      ∃ k, (∀ j, Compat (Set.range J) (old J q j) (𝒜 m k j)) ∧
        ∀ j w i, q[j]? = some (some w, i) → ∃ v, w <+: v ∧ v.length = S.1 ∧
          ∀ w' a', v <+: w' → Leaf S' i w' a' → J a' ⊆ 𝒜 m k j) ∧
    ((∀ j v, h j = v → n < j → 2 ^ ((S.1 + 1) * l) ≤ v) → S.1 < S'.1) :=
  ⟨fun ⟨h₁, h₂, h₃, h₄, h₅⟩ ↦ ⟨h₁, h₂, fun _ hv ↦ hv ▸ h₃.1, h₃.2, h₄,
      fun h ↦ h₅ fun j ↦ h j _ rfl⟩,
    fun ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ ↦ ⟨h₁, h₂, ⟨h₃ _ rfl, h₄⟩, h₅,
      fun h ↦ h₆ fun j _ hv ↦ hv ▸ h j⟩⟩

variable (h𝒩 : ArithClosed 𝒩) (hJA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ J p.1)

include h𝒩 hJA

private theorem ar_subset : Ar 𝒩 fun p : ℕ × ℕ ↦ J p.1 ⊆ J p.2 := by
  obtain ⟨Q, hQ, hQJ⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ r t, t ∈ J r ↔ Q (r, t) :=
    ⟨_, hJA, fun _ _ ↦ Iff.rfl⟩
  simp only [Set.subset_def, hQJ]
  arith h𝒩 [hQ]

private theorem ar_isStem : Ar 𝒩 fun p : ℕ × Str ↦ IsStem (J p.1) p.2 := by
  obtain ⟨Q, hQ, hQJ⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ r t, t ∈ J r ↔ Q (r, t) :=
    ⟨_, hJA, fun _ _ ↦ Iff.rfl⟩
  simp only [IsStem, Comparable, hQJ]
  arith h𝒩 [hQ]

omit hJA in
private theorem ar_leaf : Ar 𝒩 fun p : State × (ℕ × Str) × ℕ ↦ Leaf p.1 p.2.1.1 p.2.1.2 p.2.2 := by
  unfold Leaf
  arith h𝒩 []

private theorem ar_isGood (hh : Ar 𝒩 fun p : ℕ × ℕ ↦ h p.1 = p.2) :
    Ar 𝒩 fun p : ℕ × State ↦ IsGood J h l p.1 p.2 := by
  obtain ⟨K, hK, hKh⟩ : ∃ K : ℕ × ℕ → Prop, Ar 𝒩 K ∧ ∀ j v, h j = v ↔ K (j, v) :=
    ⟨_, hh, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, hQs⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ a s, IsStem (J a) s ↔ Q (a, s) :=
    ⟨_, ar_isStem h𝒩 hJA, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨L, hL, hLl⟩ : ∃ L : State × (ℕ × Str) × ℕ → Prop, Ar 𝒩 L ∧
      ∀ S i w a, Leaf S i w a ↔ L (S, (i, w), a) := ⟨_, ar_leaf h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
  have h2 : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow
  simp only [isGood_iff, Comparable, hKh, hQs, hLl]
  arith h𝒩 [hK, hQ, hL, h2, Primrec.nat_mul]

private theorem ar_compat (h𝒜A : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ 𝒜 p.1.1 p.1.2.1 p.1.2.2) :
    Ar 𝒩 fun p : (Task × ℕ) × ℕ × ℕ ↦
      Compat (Set.range J) (old J p.1.1 p.1.2) (𝒜 p.2.1 p.2.2 p.1.2) := by
  obtain ⟨Q, hQ, hQJ⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ r t, t ∈ J r ↔ Q (r, t) :=
    ⟨_, hJA, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨W, hW, hW𝒜⟩ : ∃ W : (ℕ × ℕ × ℕ) × Str → Prop, Ar 𝒩 W ∧
      ∀ m k i t, t ∈ 𝒜 m k i ↔ W ((m, k, i), t) := ⟨_, h𝒜A, fun _ _ _ _ ↦ Iff.rfl⟩
  simp only [Compat, old, Set.exists_range_iff, Set.subset_def, Set.mem_ofPred_eq, hQJ, hW𝒜]
  arith h𝒩 [hQ, hW]

omit hJA in
private theorem ar_fits : Ar 𝒩 fun p : State × Task ↦ Fits l p.1 p.2 := by
  simp only [Fits, Comparable]
  arith h𝒩 []

/-- The part of a tree is contained in an entry of a row. -/
private theorem ar_row {A : ℕ → Family}
    (hA : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ A p.1.1 p.1.2.1 p.1.2.2) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ × ℕ ↦ J p.1 ⊆ A p.2.1 p.2.2.1 p.2.2.2 := by
  obtain ⟨Q, hQ, hQJ⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ r t, t ∈ J r ↔ Q (r, t) :=
    ⟨_, hJA, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨W, hW, hWA⟩ : ∃ W : (ℕ × ℕ × ℕ) × Str → Prop, Ar 𝒩 W ∧
      ∀ m k i t, t ∈ A m k i ↔ W ((m, k, i), t) := ⟨_, hA, fun _ _ _ _ ↦ Iff.rfl⟩
  simp only [Set.subset_def, hQJ, hWA]
  arith h𝒩 [hQ, hW]

private theorem ar_task (h𝒜A : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ 𝒜 p.1.1 p.1.2.1 p.1.2.2) :
    Ar 𝒩 fun p : ℕ × State × State ↦ ∀ (m : ℕ) (q : Task) (N : ℕ),
      p.1 = encode (m, q, N) → Fits l p.2.1 q →
        ∃ k, (∀ j, Compat (Set.range J) (old J q j) (𝒜 m k j)) ∧
          ∀ j w i, q[j]? = some (some w, i) → ∃ v, w <+: v ∧ v.length = p.2.1.1 ∧
            ∀ w' a', v <+: w' → Leaf p.2.2 i w' a' → J a' ⊆ 𝒜 m k j := by
  obtain ⟨Q₁, h₁, h₁'⟩ : ∃ Q : State × Task → Prop, Ar 𝒩 Q ∧ ∀ S q, Fits l S q ↔ Q (S, q) :=
    ⟨_, ar_fits h𝒩, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Q₂, h₂, h₂'⟩ : ∃ Q : (Task × ℕ) × ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ q j m k,
      Compat (Set.range J) (old J q j) (𝒜 m k j) ↔ Q ((q, j), m, k) :=
    ⟨_, ar_compat h𝒩 hJA h𝒜A, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q₃, h₃, h₃'⟩ : ∃ Q : ℕ × ℕ × ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ a m k j,
      J a ⊆ 𝒜 m k j ↔ Q (a, m, k, j) := ⟨_, ar_row h𝒩 hJA h𝒜A, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨L, hL, hLl⟩ : ∃ L : State × (ℕ × Str) × ℕ → Prop, Ar 𝒩 L ∧
      ∀ S i w a, Leaf S i w a ↔ L (S, (i, w), a) := ⟨_, ar_leaf h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
  simp only [h₁', h₂', h₃', hLl]
  arith h𝒩 [h₁, h₂, h₃, hL]

private theorem ar_sacks (hBA : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ B p.1.1 p.1.2.1 p.1.2.2) :
    Ar 𝒩 fun p : ℕ × State × State ↦ ∀ c : List Str, c.length = l →
      (∀ w ∈ c, w.length = p.2.1.1) → ∃ k ∈ p.2.2.2.2, ∀ i w w' a', c[i]? = some w → w <+: w' →
        Leaf p.2.2 i w' a' → J a' ⊆ B p.1 k i := by
  obtain ⟨Q₃, h₃, h₃'⟩ : ∃ Q : ℕ × ℕ × ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ a m k j,
      J a ⊆ B m k j ↔ Q (a, m, k, j) := ⟨_, ar_row h𝒩 hJA hBA, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨L, hL, hLl⟩ : ∃ L : State × (ℕ × Str) × ℕ → Prop, Ar 𝒩 L ∧
      ∀ S i w a, Leaf S i w a ↔ L (S, (i, w), a) := ⟨_, ar_leaf h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
  simp only [h₃', hLl]
  arith h𝒩 [h₃, hL]

private theorem ar_fusionStep
    (h𝒜A : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ 𝒜 p.1.1 p.1.2.1 p.1.2.2)
    (hBA : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ B p.1.1 p.1.2.1 p.1.2.2)
    (hh : Ar 𝒩 fun p : ℕ × ℕ ↦ h p.1 = p.2) :
    Ar 𝒩 fun p : ℕ × State × State ↦ FusionStep J 𝒜 B h l p.1 p.2.1 p.2.2 := by
  obtain ⟨K, hK, hKh⟩ : ∃ K : ℕ × ℕ → Prop, Ar 𝒩 K ∧ ∀ j v, h j = v ↔ K (j, v) :=
    ⟨_, hh, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨L, hL, hLl⟩ : ∃ L : State × (ℕ × Str) × ℕ → Prop, Ar 𝒩 L ∧
      ∀ S i w a, Leaf S i w a ↔ L (S, (i, w), a) := ⟨_, ar_leaf h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ a b, J a ⊆ J b ↔ Q (a, b) :=
    ⟨_, ar_subset h𝒩 hJA, fun _ _ ↦ Iff.rfl⟩
  have h2 : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow
  have h₁ : Ar 𝒩 fun p : ℕ × State × State ↦ ∀ i w' a', Leaf p.2.2 i w' a' →
      ∀ w a, Leaf p.2.1 i w a → w <+: w' → J a' ⊆ J a := by
    simp only [hLl, hQ']
    arith h𝒩 [hL, hQ]
  have h₂ : Ar 𝒩 fun p : ℕ × State × State ↦ p.2.1.1 ≤ p.2.2.1 := by arith h𝒩 []
  have h₃ : Ar 𝒩 fun p : ℕ × State × State ↦ ∀ v, h p.1 = v → p.2.2.2.2.length ≤ v := by
    simp only [hKh]
    arith h𝒩 [hK]
  have h₄ : Ar 𝒩 fun p : ℕ × State × State ↦
      (∀ j v, h j = v → p.1 < j → 2 ^ ((p.2.1.1 + 1) * l) ≤ v) → p.2.1.1 < p.2.2.1 := by
    simp only [hKh]
    arith h𝒩 [hK, h2, Primrec.nat_mul]
  exact (h₁.and h𝒩 (h₂.and h𝒩 (h₃.and h𝒩 ((ar_sacks h𝒩 hJA hBA).and h𝒩
    ((ar_task h𝒩 hJA h𝒜A).and h𝒩 h₄))))).of_iff fun _ ↦ fusionStep_iff.symm

omit h𝒩 hJA in
/-- **Fusion.** The first `l` of the given trees have perfect subtrees whose product is covered, for
each `j`, by at most `h j` rows of the sequence `B j`, and which can be added to the family. -/
theorem exists_fusion (h𝒩 : ArithClosed 𝒩) (hJ : IsAdmissible (Set.range J))
    (hJA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ J p.1) (h𝒜 : ∀ m, Predense (Set.range J) (𝒜 m))
    (h𝒜A : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ 𝒜 p.1.1 p.1.2.1 p.1.2.2)
    (hB : ∀ j, Predense (Set.range J) (B j))
    (hBA : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ B p.1.1 p.1.2.1 p.1.2.2)
    (hh : Ar 𝒩 fun p : ℕ × ℕ ↦ h p.1 = p.2) (hpos : ∀ j, 1 ≤ h j)
    (htop : ∀ N, ∃ n, ∀ j, n ≤ j → N ≤ h j) (a : ℕ → ℕ) :
    ∃ T : ℕ → Set Str, (Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ T p.1) ∧
      (∀ i < l, IsPerfect (T i) ∧ T i ⊆ J (a i)) ∧ IsAdmissible (adjoin J l T) ∧
      (∀ m, Predense (adjoin J l T) (𝒜 m)) ∧
      ∃ F : ℕ → List ℕ, (Ar 𝒩 fun p : ℕ × List ℕ ↦ F p.1 = p.2) ∧ (∀ j, (F j).length ≤ h j) ∧
        ∀ j, ∀ c : ℕ → Str, (∀ i < l, c i ∈ T i) → ∃ k ∈ F j, ∀ i < l, c i ∈ B j k i := by
  obtain ⟨S₀, he, -, hS₀⟩ := exists_state l 0 (fun x ↦ a x.1) []
  have hg₀ : IsGood J h l 0 S₀ := by
    refine ⟨fun i w a h ↦ he ▸ ((hS₀ _ _ _).mp h).1, fun i w hi hw ↦
      ⟨_, (hS₀ _ _ _).mpr ⟨⟨hi, he ▸ hw⟩, rfl⟩⟩, fun i w b b' h h' ↦
      ((hS₀ _ _ _).mp h).2.trans ((hS₀ _ _ _).mp h').2.symm, ?_,
      fun j _ ↦ by simpa [he] using hpos j⟩
    intro i w w' b b' s s' h h' hne
    exact (hne ((List.eq_nil_of_length_eq_zero ((hS₀ _ _ _).mp h).1.2).trans
      (List.eq_nil_of_length_eq_zero ((hS₀ _ _ _).mp h').1.2).symm)).elim
  obtain ⟨Q₃, hQ₃, hQ₃'⟩ : ∃ Q : ℕ × State → Prop, Ar 𝒩 Q ∧ ∀ n S, IsGood J h l n S ↔ Q (n, S) :=
    ⟨_, ar_isGood h𝒩 hJA hh, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Q₆, hQ₆, hQ₆'⟩ : ∃ Q : ℕ × State × State → Prop, Ar 𝒩 Q ∧
      ∀ n S S', FusionStep J 𝒜 B h l n S S' ↔ Q (n, S, S') :=
    ⟨_, ar_fusionStep h𝒩 hJA h𝒜A hBA hh, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨g, hg0, hg, hgA⟩ := exists_seq_from h𝒩 (R := fun n S S' ↦ IsGood J h l n S →
    IsGood J h l (n + 1) S' ∧ FusionStep J 𝒜 B h l n S S') (by
      simp only [hQ₃', hQ₆']
      arith h𝒩 [hQ₃, hQ₆]) S₀ fun n S ↦ by
    by_cases hS : IsGood J h l n S
    · obtain ⟨S', hS'⟩ := exists_fusionStep hJ h𝒜 (hB n) hS
      exact ⟨S', fun _ ↦ hS'⟩
    · exact ⟨S, fun h ↦ (hS h).elim⟩
  have hgg (n : ℕ) : IsGood J h l n (g n) := by
    induction n with
    | zero => exact hg0 ▸ hg₀
    | succ n ih => exact (hg n ih).1
  have H : FusionSequence.IsFusion J 𝒜 B h l g := ⟨hJ, htop, hgg, fun n ↦ (hg n (hgg n)).2⟩
  obtain ⟨F, hF, hFg⟩ : ∃ F : ℕ × State → Prop, Ar 𝒩 F ∧ ∀ j v, g j = v ↔ F (j, v) :=
    ⟨_, hgA, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Q₂, hQ₂, hQ₂'⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ a s, IsStem (J a) s ↔ Q (a, s) :=
    ⟨_, ar_isStem h𝒩 hJA, fun _ _ ↦ Iff.rfl⟩
  refine ⟨limitTree J g, ?_, fun i hi ↦ ⟨H.isPerfect hi, H.subset (hg0 ▸
    (hS₀ i [] (a i)).mpr ⟨⟨hi, rfl⟩, rfl⟩)⟩, H.isAdmissible, H.predense,
    fun j ↦ (g (j + 1)).2.2, ?_, fun j ↦ (H.step j).sacks.1, fun j c hc ↦ H.covers j hc⟩
  · have : Ar 𝒩 fun p : ℕ × Str ↦ ∃ (n : ℕ) (S : State) (w : Str) (a : ℕ) (s : Str), F (n, S) ∧
        ((p.1, w), a) ∈ S.2.1 ∧ Q₂ (a, s) ∧ p.2 <+: s := by arith h𝒩 [hF, hQ₂]
    refine this.of_iff fun p ↦ ⟨?_, ?_⟩
    · rintro ⟨n, S, w, a, s, h₁, h₂, h₃, h₄⟩
      obtain rfl := (hFg _ _).mpr h₁
      exact ⟨n, w, a, s, h₂, (hQ₂' _ _).mpr h₃, h₄⟩
    · rintro ⟨n, w, a, s, h₂, h₃, h₄⟩
      exact ⟨n, g n, w, a, s, (hFg _ _).mp rfl, h₂, (hQ₂' _ _).mp h₃, h₄⟩
  · have : Ar 𝒩 fun p : ℕ × List ℕ ↦ ∃ S : State, F (p.1 + 1, S) ∧ S.2.2 = p.2 := by
      arith h𝒩 [hF]
    refine this.of_iff fun p ↦ ⟨?_, fun h ↦ ⟨_, (hFg _ _).mp rfl, h⟩⟩
    rintro ⟨S, h₁, h₂⟩
    obtain rfl := (hFg _ _).mpr h₁
    exact h₂

end TopologyByExample.Forcing.EightModels
