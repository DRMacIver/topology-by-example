/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.Stage
import TopologyByExample.Wip.EightModels.Ground.FusionExists

/-!
# Every stage has a successor

Let the earlier stages of the construction fit together. We find the next stage: first the fusion
answers a request for the Sacks property, then a generic point is chosen for the larger family of
trees, and the sections which it determines are added to the predense sequences.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionTight Encodable RandomGuess

variable {𝒩 : Set (Set ℕ)} {J : ℕ → Set Str} {𝒜 : ℕ → Family} {l : ℕ} {T : ℕ → Set Str}

/-- The enlarged family as a sequence. -/
private def adjoinIdx (J : ℕ → Set Str) (l : ℕ) (T : ℕ → Set Str) (a : ℕ) : Set Str :=
  {t | (a.unpair.1 = 0 → t ∈ J a.unpair.2) ∧ ∀ (i : ℕ) (s : Str), a.unpair.1 = 1 →
    encode (i, s) = a.unpair.2 → i < l → s ∈ T i → t ∈ T i ∧ Comparable t s}

private theorem adjoinIdx_old (r : ℕ) : adjoinIdx J l T (Nat.pair 0 r) = J r := by
  ext t
  simp [adjoinIdx]

private theorem adjoinIdx_new {i : ℕ} {s : Str} (hi : i < l) (hs : s ∈ T i) :
    adjoinIdx J l T (Nat.pair 1 (encode (i, s))) = below (T i) s := by
  ext t
  simp only [adjoinIdx, Nat.unpair_pair, one_ne_zero, false_imp_iff, true_and, true_imp_iff,
    Set.mem_ofPred_eq, below]
  constructor
  · exact fun h ↦ h i s rfl hi hs
  · intro h i' s' he _ _
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he)
    exact h

private theorem range_adjoinIdx (h : Set.univ ∈ Set.range J) :
    Set.range (adjoinIdx J l T) = adjoin J l T := by
  apply Set.Subset.antisymm
  · rintro _ ⟨a, rfl⟩
    by_cases h₀ : a.unpair.1 = 0
    · refine .inl ⟨a.unpair.2, ?_⟩
      rw [← adjoinIdx_old (J := J) (l := l) (T := T) a.unpair.2, ← h₀, Nat.pair_unpair]
    · by_cases h₁ : ∃ (i : ℕ) (s : Str), a.unpair.1 = 1 ∧ encode (i, s) = a.unpair.2 ∧ i < l ∧
          s ∈ T i
      · obtain ⟨i, s, h₂, h₃, hi, hs⟩ := h₁
        refine .inr ⟨i, hi, s, hs, ?_⟩
        rw [← adjoinIdx_new hi hs, h₃, ← h₂, Nat.pair_unpair]
      · refine .inl ?_
        convert h
        exact Set.eq_univ_of_forall fun t ↦ ⟨fun h ↦ (h₀ h).elim,
          fun i s h₂ h₃ h₄ h₅ ↦ (h₁ ⟨i, s, h₂, h₃, h₄, h₅⟩).elim⟩
  · rintro _ (⟨r, rfl⟩ | ⟨i, hi, s, hs, rfl⟩)
    · exact ⟨_, adjoinIdx_old r⟩
    · exact ⟨_, adjoinIdx_new hi hs⟩

/-- The answer to a request. -/
private theorem exists_newTrees (h𝒩 : ArithClosed 𝒩) (hJ : IsAdmissible (Set.range J))
    (hJA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ J p.1) (h𝒜 : ∀ m, Predense (Set.range J) (𝒜 m))
    (h𝒜A : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ 𝒜 p.1.1 p.1.2.1 p.1.2.2) {X : Set ℕ}
    (hXA : Ar 𝒩 fun n : ℕ ↦ n ∈ X) (hX : Valid J X l) :
    ∃ (T : ℕ → Set Str) (F : ℕ → List ℕ), (Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ T p.1) ∧
      (Ar 𝒩 fun p : ℕ × List ℕ ↦ F p.1 = p.2) ∧ IsAdmissible (adjoin J l T) ∧
      (∀ m, Predense (adjoin J l T) (𝒜 m)) ∧ (∀ i < l, [] ∈ T i ∧ T i ⊆ reqTree X i) ∧
      ∀ j, (∀ v, Bd X j v → (F j).length ≤ v) ∧ ∀ c : ℕ → Str, (∀ i < l, c i ∈ T i) →
        ∃ k ∈ F j, ∀ i < l, c i ∈ reqFam X j k i := by
  obtain ⟨-, h₁, h₂, h₃, h₄, h₅⟩ := hX
  choose h hh hh1 using h₃
  have ha (i : ℕ) : ∃ a, i < l → reqTree X i = J a := by
    by_cases hi : i < l
    · obtain ⟨a, ha⟩ := h₁ i hi
      exact ⟨a, fun _ ↦ Set.ext ha⟩
    · exact ⟨0, fun h ↦ (hi h).elim⟩
  choose a ha using ha
  have hhi (j v : ℕ) : Bd X j v ↔ h j = v := ⟨fun h' ↦ h₄ _ _ _ (hh j) h', fun h' ↦ h' ▸ hh j⟩
  obtain ⟨T, hT, hTa, hTJ, hT𝒜, F, hF, hFl, hFc⟩ := exists_fusion (l := l) h𝒩 hJ hJA h𝒜 h𝒜A
    (B := reqFam X) (h := h) (fun j ↦ (preI_iff hJ).mp (h₂ j))
    (by simp only [reqFam, Set.mem_ofPred_eq]; arith h𝒩 [hXA])
    (by simp only [← hhi, Bd]; arith h𝒩 [hXA]) hh1 (fun N ↦ by
      obtain ⟨n, hn⟩ := h₅ N
      exact ⟨n, fun j hj ↦ hn j _ hj (hh j)⟩) a
  exact ⟨T, F, hT, hF, hTJ, hT𝒜, fun i hi ↦ ⟨(hTa i hi).1.nil, ha i hi ▸ (hTa i hi).2⟩,
    fun j ↦ ⟨fun v hv ↦ (hhi j v).mp hv ▸ hFl j, hFc j⟩⟩

/-- The sets of a stage in one set of natural numbers. -/
private theorem exists_code (h𝒩 : ArithClosed 𝒩)
    (hJA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ J p.1)
    (h𝒜A : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ 𝒜 p.1.1 p.1.2.1 p.1.2.2)
    {P : Set Str} (hP : Ar 𝒩 fun s : Str ↦ s ∈ P) (hT : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ T p.1)
    {F : ℕ → List ℕ} (hF : Ar 𝒩 fun p : ℕ × List ℕ ↦ F p.1 = p.2) :
    ∃ U ∈ 𝒩, treeOf U = J ∧ famOf U = 𝒜 ∧ pointOf U = P ∧ newOf U = T ∧
      ∀ j F', Chosen U j F' ↔ F j = F' := by
  let U : Set ℕ := {n | (∃ (r : ℕ) (t : Str), n = encode ((0 : ℕ), r, t) ∧ t ∈ J r) ∨
    (∃ (m k i : ℕ) (t : Str), n = encode ((1 : ℕ), (m, k, i), t) ∧ t ∈ 𝒜 m k i) ∨
    (∃ s : Str, n = encode ((2 : ℕ), s) ∧ s ∈ P) ∨
    (∃ (i : ℕ) (t : Str), n = encode ((3 : ℕ), i, t) ∧ t ∈ T i) ∨
    ∃ (j : ℕ) (F' : List ℕ), n = encode ((4 : ℕ), j, F') ∧ F j = F'}
  have hU : Ar 𝒩 fun n : ℕ ↦ n ∈ U := by
    obtain ⟨Q₁, h₁, e₁⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ r t, t ∈ J r ↔ Q (r, t) :=
      ⟨_, hJA, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨Q₂, h₂, e₂⟩ : ∃ Q : (ℕ × ℕ × ℕ) × Str → Prop, Ar 𝒩 Q ∧
        ∀ m k i t, t ∈ 𝒜 m k i ↔ Q ((m, k, i), t) := ⟨_, h𝒜A, fun _ _ _ _ ↦ Iff.rfl⟩
    obtain ⟨Q₃, h₃, e₃⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ r t, t ∈ T r ↔ Q (r, t) :=
      ⟨_, hT, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨Q₄, h₄, e₄⟩ : ∃ Q : ℕ × List ℕ → Prop, Ar 𝒩 Q ∧ ∀ j F', F j = F' ↔ Q (j, F') :=
      ⟨_, hF, fun _ _ ↦ Iff.rfl⟩
    simp only [U, Set.mem_ofPred_eq, e₁, e₂, e₃, e₄]
    arith h𝒩 [h₁, h₂, h₃, h₄, hP]
  refine ⟨U, by simpa [Ar] using hU, funext fun r ↦ Set.ext fun t ↦ ?_,
    funext fun m ↦ funext fun k ↦ funext fun i ↦ Set.ext fun t ↦ ?_, Set.ext fun s ↦ ?_,
    funext fun i ↦ Set.ext fun t ↦ ?_, fun j F' ↦ ?_⟩
  all_goals
    simp only [treeOf, famOf, pointOf, newOf, Chosen, U, Set.mem_ofPred_eq, encode_prod_val,
      encode_nat, Nat.pair_eq_pair, encode_inj]
    simp

variable {V : Set ZFSet.{u}} [TransitiveModel V] {G : Set ℕ}

/-- **Every stage has a successor.** -/
theorem exists_isStage (hG : G ∈ reals V) : ∃ U ∈ reals V, IsStage G U := by
  classical
  by_cases hgood : IsGoodPast G
  swap
  · exact ⟨G, hG, fun h ↦ (hgood h).elim⟩
  have h𝒩 := arithClosed_reals (V := V)
  have hGA : Ar (reals V) fun n : ℕ ↦ n ∈ G := by unfold Ar; simpa using hG
  have hJ := admI_iff.mp hgood.1
  have hJA := (uar_oldTree (V := V)).ar hG hG
  have hSA := (uar_oldFam (V := V)).ar hG hG
  have hEA := (uar_guessFam (V := V)).ar hG hG
  have hPA := (uar_pointOf_past (V := V)).ar hG hG
  have hfull : Predense (Set.range (oldTree G)) fun _ _ ↦ Set.univ :=
    fun p hp _ ↦ ⟨0, fun i ↦ ⟨p i, hp i, subset_rfl, Set.subset_univ _⟩⟩
  -- the old sequences together with the guess
  obtain ⟨𝒜, h𝒜, h𝒜A, h𝒜0, h𝒜s⟩ : ∃ 𝒜 : ℕ → Family,
      (∀ m, Predense (Set.range (oldTree G)) (𝒜 m)) ∧
      (Ar (reals V) fun p : (ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ 𝒜 p.1.1 p.1.2.1 p.1.2.2) ∧
      (PreI (oldTree G) (guessFam G) → 𝒜 0 = guessFam G) ∧ ∀ m, 𝒜 (m + 1) = oldFam G m := by
    obtain ⟨A₀, h₁, h₂, h₃⟩ : ∃ A₀ : Family, Predense (Set.range (oldTree G)) A₀ ∧
        (Ar (reals V) fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ A₀ p.1.1 p.1.2) ∧
        (PreI (oldTree G) (guessFam G) → A₀ = guessFam G) := by
      by_cases h : PreI (oldTree G) (guessFam G)
      · exact ⟨_, (preI_iff hJ).mp h, hEA, fun _ ↦ rfl⟩
      · refine ⟨_, hfull, ?_, fun h' ↦ (h h').elim⟩
        have : Ar (reals V) fun _ : (ℕ × ℕ) × Str ↦ (0 : ℕ) = 0 := by arith h𝒩 []
        exact this.of_iff fun _ ↦ by simp
    refine ⟨fun m k i ↦ {t | (m = 0 ∧ t ∈ A₀ k i) ∨ ∃ m', m = m' + 1 ∧ t ∈ oldFam G m' k i},
      fun m ↦ ?_, ?_, fun h ↦ ?_, fun m ↦ ?_⟩
    · cases m with
      | zero => simpa using h₁
      | succ m => simpa using (preI_iff hJ).mp (hgood.2 m)
    · obtain ⟨Q₁, k₁, e₁⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar (reals V) Q ∧
          ∀ k i t, t ∈ A₀ k i ↔ Q ((k, i), t) := ⟨_, h₂, fun _ _ _ ↦ Iff.rfl⟩
      obtain ⟨Q₂, k₂, e₂⟩ : ∃ Q : (ℕ × ℕ × ℕ) × Str → Prop, Ar (reals V) Q ∧
          ∀ m k i t, t ∈ oldFam G m k i ↔ Q ((m, k, i), t) := ⟨_, hSA, fun _ _ _ _ ↦ Iff.rfl⟩
      simp only [Set.mem_ofPred_eq, e₁, e₂]
      arith h𝒩 [k₁, k₂]
    · rw [← h₃ h]
      funext k i
      ext t
      simp
    · funext k i
      ext t
      simp
  -- the answer to the request
  obtain ⟨l, T, F, hT, hF, hTJ, hT𝒜, hreq⟩ : ∃ (l : ℕ) (T : ℕ → Set Str) (F : ℕ → List ℕ),
      (Ar (reals V) fun p : ℕ × Str ↦ p.2 ∈ T p.1) ∧
      (Ar (reals V) fun p : ℕ × List ℕ ↦ F p.1 = p.2) ∧ IsAdmissible (adjoin (oldTree G) l T) ∧
      (∀ m, Predense (adjoin (oldTree G) l T) (𝒜 m)) ∧
      ((∃ k l, Valid (oldTree G) (guess G k) l) → ∃ k, Valid (oldTree G) (guess G k) l ∧
        (∀ i < l, [] ∈ T i ∧ T i ⊆ reqTree (guess G k) i) ∧
        ∀ j, (∀ v, Bd (guess G k) j v → (F j).length ≤ v) ∧
          ∀ c : ℕ → Str, (∀ i < l, c i ∈ T i) →
            ∃ n ∈ F j, ∀ i < l, c i ∈ reqFam (guess G k) j n i) := by
    by_cases h : ∃ k l, Valid (oldTree G) (guess G k) l
    · obtain ⟨k, l, hv⟩ := h
      obtain ⟨T, F, h₁, h₂, h₃, h₄, h₅, h₆⟩ := exists_newTrees h𝒩 hJ hJA h𝒜 h𝒜A
        (by simp only [guess, row, Set.mem_ofPred_eq]; arith h𝒩 [hGA, Primrec₂.natPair]) hv
      exact ⟨l, T, F, h₁, h₂, h₃, h₄, fun _ ↦ ⟨k, hv, h₅, h₆⟩⟩
    · have he : adjoin (oldTree G) 0 (fun _ ↦ Set.univ) = Set.range (oldTree G) := by
        simp [adjoin]
      refine ⟨0, fun _ ↦ Set.univ, fun _ ↦ [], ?_, by arith h𝒩 [], he ▸ hJ, fun m ↦ he ▸ h𝒜 m,
        fun h' ↦ (h h').elim⟩
      have : Ar (reals V) fun _ : ℕ × Str ↦ (0 : ℕ) = 0 := by arith h𝒩 []
      exact this.of_iff fun _ ↦ by simp
  have hr := range_adjoinIdx (l := l) (T := T) hJ.full
  have hJ' : IsAdmissible (Set.range (adjoinIdx (oldTree G) l T)) := hr ▸ hTJ
  have hJA' : Ar (reals V) fun p : ℕ × Str ↦ p.2 ∈ adjoinIdx (oldTree G) l T p.1 := by
    obtain ⟨Q₁, k₁, e₁⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals V) Q ∧
        ∀ r t, t ∈ oldTree G r ↔ Q (r, t) := ⟨_, hJA, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨Q₂, k₂, e₂⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals V) Q ∧ ∀ r t, t ∈ T r ↔ Q (r, t) :=
      ⟨_, hT, fun _ _ ↦ Iff.rfl⟩
    simp only [adjoinIdx, Comparable, Set.mem_ofPred_eq, e₁, e₂]
    arith h𝒩 [k₁, k₂, Primrec.unpair]
  -- the point
  obtain ⟨a₀, ha₀⟩ : ∃ a₀, (∃ k a, ∀ t, t ∈ guessFam G k 0 ↔ t ∈ oldTree G a) →
      ∃ k, ∀ t, t ∈ guessFam G k 0 ↔ t ∈ oldTree G a₀ := by
    by_cases h : ∃ k a, ∀ t, t ∈ guessFam G k 0 ↔ t ∈ oldTree G a
    · obtain ⟨k, a, h⟩ := h
      exact ⟨a, fun _ ↦ ⟨k, h⟩⟩
    · exact ⟨0, fun h' ↦ (h h').elim⟩
  let P (n : ℕ) : Set Str := {s | (∀ t t', t ∈ pointOf (past G n) → t' ∈ pointOf (past G n) →
    Comparable t t') ∧ ∃ t, t ∈ pointOf (past G n) ∧ s <+: t}
  obtain ⟨u, hu, huP, husect, huA⟩ := exists_genericPoint h𝒩 hJ' hJA' (𝒜 := 𝒜)
    (fun m ↦ hr ▸ hT𝒜 m) h𝒜A (P := P) (fun n s ⟨h, t, ht, hst⟩ s' hs' ↦ ⟨h, t, ht, hs'.trans hst⟩)
    (fun n s ⟨h, t, ht, hst⟩ s' ⟨_, t', ht', hst'⟩ ↦
      (((h t t' ht ht').of_prefix hst).symm.of_prefix hst').symm) (by
        obtain ⟨Q₁, k₁, e₁⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals V) Q ∧
          ∀ r t, t ∈ pointOf (past G r) ↔ Q (r, t) := ⟨_, hPA, fun _ _ ↦ Iff.rfl⟩
        simp only [P, Comparable, Set.mem_ofPred_eq, e₁]
        arith h𝒩 [k₁]) (Nat.pair 0 a₀)
  rw [adjoinIdx_old] at hu
  -- the sequences with the sections
  let 𝒮 (m : ℕ) : Family := fun k j ↦ {t | (m.unpair.1 = 0 ∧ t ∈ 𝒜 m.unpair.2 k j) ∨
    ∃ i, m.unpair.1 = i + 1 ∧ ((j = i ∧ ∀ s, (∃ n, s = seg u n) → s ∈ 𝒜 m.unpair.2 k i) ∨
      (j ≠ i ∧ t ∈ 𝒜 m.unpair.2 k j))}
  have h𝒮0 (m : ℕ) : 𝒮 (Nat.pair 0 m) = 𝒜 m := by
    funext k j
    ext t
    simp [𝒮]
  have h𝒮s (i m : ℕ) : 𝒮 (Nat.pair (i + 1) m) = sect (𝒜 m) i u := by
    funext k j
    ext t
    simp [𝒮, mem_sect, InBody]
  obtain ⟨U, hU, hUJ, hU𝒮, hUP, hUT, hUF⟩ := exists_code h𝒩 hJA' (𝒜 := 𝒮) (by
      obtain ⟨Q₁, k₁, e₁⟩ : ∃ Q : (ℕ × ℕ × ℕ) × Str → Prop, Ar (reals V) Q ∧
        ∀ m k i t, t ∈ 𝒜 m k i ↔ Q ((m, k, i), t) := ⟨_, h𝒜A, fun _ _ _ _ ↦ Iff.rfl⟩
      obtain ⟨Q₂, k₂, e₂⟩ : ∃ Q : Str → Prop, Ar (reals V) Q ∧ ∀ s, (∃ n, s = seg u n) ↔ Q s :=
        ⟨_, huA, fun _ ↦ Iff.rfl⟩
      simp only [𝒮, Set.mem_ofPred_eq, e₁, e₂]
      arith h𝒩 [k₁, k₂, Primrec.unpair]) (P := {s | ∃ n, s = seg u n}) huA hT hF
  refine ⟨U, hU, fun _ ↦ ⟨?_, fun a ↦ ⟨Nat.pair 0 a, fun t ↦ ?_⟩, fun m ↦ ?_,
    fun m ↦ ⟨Nat.pair 0 (m + 1), fun k i t ↦ ?_⟩, fun h ↦ ⟨Nat.pair 0 0, fun k i t ↦ ?_⟩,
    fun m i ↦ ⟨Nat.pair (i + 1) (m + 1), fun k j t ↦ ?_⟩, ⟨?_, fun n ↦ ?_⟩, fun n _ h ↦ ?_,
    fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · exact hUJ ▸ admI_iff.mpr hJ'
  · rw [hUJ, adjoinIdx_old]
  · rw [hUJ, hU𝒮]
    refine (preI_iff hJ').mpr ?_
    rw [← Nat.pair_unpair m]
    cases m.unpair.1 with
    | zero => exact h𝒮0 _ ▸ hr ▸ hT𝒜 _
    | succ i => exact h𝒮s _ _ ▸ husect _ _
  · rw [hU𝒮, h𝒮0, h𝒜s]
  · rw [hU𝒮, h𝒮0, h𝒜0 h]
  · rw [hU𝒮, h𝒮s, hUP, mem_sect, h𝒜s]
    simp [InBody]
  · rw [hUP]
    rintro _ _ ⟨n, rfl⟩ ⟨n', rfl⟩
    exact comparable_of_prefix (seg_prefix u (le_max_left n n')) (seg_prefix u (le_max_right n n'))
  · exact ⟨seg u n, hUP ▸ ⟨n, rfl⟩, length_seg u n⟩
  · rw [hUP] at h
    refine huP n fun k ↦ ⟨fun t t' ht ht' ↦ ?_, seg u k, (h _).mpr ⟨k, rfl⟩, List.prefix_rfl⟩
    obtain ⟨m, rfl⟩ := (h _).mp ht
    obtain ⟨m', rfl⟩ := (h _).mp ht'
    exact comparable_of_prefix (seg_prefix u (le_max_left m m')) (seg_prefix u (le_max_right m m'))
  · obtain ⟨k, hk⟩ := ha₀ h
    refine ⟨k, a₀, hk, ?_⟩
    rw [hUP]
    rintro _ ⟨n, rfl⟩
    exact hu n
  · obtain ⟨k, hk, h₁, h₂⟩ := hreq h
    refine ⟨k, l, hk, fun i hi ↦ ?_, fun j ↦ ⟨F j, (hUF _ _).mpr rfl, (h₂ j).1, fun c hc h ↦ ?_⟩⟩
    · rw [hUT, hUJ]
      exact ⟨(h₁ i hi).2, (h₁ i hi).1, fun s hs ↦ ⟨_, fun t ↦
        Set.ext_iff.mp (adjoinIdx_new hi hs) t⟩⟩
    · rw [hUT] at h
      obtain ⟨n, hn, h⟩ := (h₂ j).2 (fun i ↦ c.getD i []) fun i hi ↦ by
        rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (hc ▸ hi), Option.getD_some]
        exact h i _ (List.getElem?_eq_getElem _)
      refine ⟨n, hn, fun i w hw ↦ ?_⟩
      have := h i (hc ▸ (List.getElem?_eq_some_iff.mp hw).1)
      rwa [List.getD_eq_getElem?_getD, hw, Option.getD_some] at this

end TopologyByExample.Forcing.EightModels
