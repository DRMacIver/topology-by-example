/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.a_r_is_f_sigma: the sets `A_r` are `F_σ`, and every `F_σ` set is coded

This item observes that each set `A_r` coded by a real `r` is a countable union of closed sets, hence an
`F_σ` set of the Baire space, and conversely that every `F_σ` set is encoded by some real. The
statements use the glossary's `aSet` (for `A_r`), `IsFSigma`, `fSigmaSet` and `IsCodeOfFSigma`, all
relative to the two fixed bijections `h₁ : ℕ ≃ List ℕ` and `h₂ : ℕ × ℕ ≃ ℕ` of the coding.

The converse direction is formalized in two readings, both stated. The first says that some real `r`
satisfies `A = A_r`. The second says that for a representation `s` of `A` as `⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`,
some real is a code of `s`; this is the book's notion of a code of an `F_σ` set, which belongs to the
representation rather than to the set alone. The item's remark is read as covering both.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A basic open set of the form `O_{[j]}` consists of the functions with value `j` at `0`. -/
private lemma mem_baireBasicOpen_singleton_iff (j : ℕ) (f : ℕ → ℕ) :
    f ∈ baireBasicOpen [j] ↔ f 0 = j := by
  simp [baireBasicOpen, InitialSegmentOf]

/-- A countable nonempty family of finite sequences can be listed as a sequence without changing the
union of the basic open sets it names. -/
private lemma exists_seq_of_cover (𝒱 : Set (List ℕ)) (hC : 𝒱.Countable) (hN : 𝒱.Nonempty) :
    ∃ g : ℕ → List ℕ, ⋃ n, baireBasicOpen (g n) = ⋃ s ∈ 𝒱, baireBasicOpen s := by
  obtain ⟨g, hg⟩ := hC.exists_eq_range hN
  refine ⟨g, ?_⟩
  subst hg
  rw [Set.biUnion_range]

/-- If the complement of `G` is covered by a countable nonempty family of basic open sets, then `G` is the
intersection of the complements of a sequence of basic open sets. -/
private lemma exists_seq_of_compl_cover (G : Set (ℕ → ℕ)) (𝒱 : Set (List ℕ)) (hC : 𝒱.Countable)
    (hN : 𝒱.Nonempty) (hG : Gᶜ = ⋃ s ∈ 𝒱, baireBasicOpen s) :
    ∃ g : ℕ → List ℕ, G = ⋂ n, (baireBasicOpen (g n))ᶜ := by
  obtain ⟨g, hg⟩ := exists_seq_of_cover 𝒱 hC hN
  refine ⟨g, ?_⟩
  rw [← Set.compl_iUnion, hg, ← hG, compl_compl]

/-- Every countable union of closed sets of the Baire space is an `F_σ` set in the representation
`⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`. -/
private lemma exists_fSigma_rep {A : Set (ℕ → ℕ)} (hA : IsFSigma A) :
    ∃ s : ℕ → ℕ → List ℕ, A = fSigmaSet s := by
  obtain ⟨T, hT, hC, rfl⟩ := hA
  have hT'C : (insert ∅ T : Set (Set (ℕ → ℕ))).Countable := hC.insert ∅
  have hT'N : (insert ∅ T : Set (Set (ℕ → ℕ))).Nonempty := Set.insert_nonempty _ _
  obtain ⟨e, he⟩ := hT'C.exists_eq_range hT'N
  have hmem : ∀ i, e i ∈ (insert ∅ T : Set (Set (ℕ → ℕ))) := fun i => by
    rw [he]
    exact Set.mem_range_self i
  -- every piece `e i` has its complement covered by basic open sets
  have hcov : ∀ i, ∃ 𝒮 : Set (List ℕ), (e i)ᶜ = ⋃ s ∈ 𝒮, baireBasicOpen s := by
    intro i
    rcases Set.mem_insert_iff.1 (hmem i) with h | h
    · refine ⟨{[]}, ?_⟩
      rw [h, compl_empty]
      ext f
      simp [baireBasicOpen, InitialSegmentOf]
    · have hcl := hT _ h
      unfold IsBaireClosed IsBaireOpen at hcl
      obtain ⟨𝒮, h𝒮⟩ := hcl
      exact ⟨𝒮, h𝒮⟩
  choose 𝒮 h𝒮 using hcov
  -- the pieces `e i ∩ {f | f 0 = k}`, indexed by `m = ⟪i, k⟫`
  have hpiece : ∀ m : ℕ, ∃ g : ℕ → List ℕ,
      (e (Nat.unpair m).1 ∩ {f | f 0 = (Nat.unpair m).2}) = ⋂ n, (baireBasicOpen (g n))ᶜ := by
    intro m
    refine exists_seq_of_compl_cover _
      (𝒮 (Nat.unpair m).1 ∪ (fun j => [j]) '' {j | j ≠ (Nat.unpair m).2}) ?_ ?_ ?_
    · exact Set.Countable.union (Set.to_countable _) ((Set.to_countable _).image _)
    · exact ⟨[(Nat.unpair m).2 + 1],
        Set.mem_union_right _ (Set.mem_image_of_mem _ (by simp))⟩
    · ext f
      constructor
      · intro hf
        by_cases hfe : f ∈ e (Nat.unpair m).1
        · have hk : f 0 ≠ (Nat.unpair m).2 := fun h => hf ⟨hfe, h⟩
          refine Set.mem_iUnion₂.2 ⟨[f 0], Set.mem_union_right _ ⟨f 0, hk, rfl⟩, ?_⟩
          exact (mem_baireBasicOpen_singleton_iff _ _).2 rfl
        · have hc : f ∈ (e (Nat.unpair m).1)ᶜ := hfe
          rw [h𝒮 _] at hc
          obtain ⟨s, hs, hfs⟩ := Set.mem_iUnion₂.1 hc
          exact Set.mem_iUnion₂.2 ⟨s, Set.mem_union_left _ hs, hfs⟩
      · intro hf
        obtain ⟨s, hs, hfs⟩ := Set.mem_iUnion₂.1 hf
        rcases hs with hs | ⟨j, hj, rfl⟩
        · intro hfe
          have hc : f ∈ (e (Nat.unpair m).1)ᶜ := by
            rw [h𝒮 _]
            exact Set.mem_iUnion₂.2 ⟨s, hs, hfs⟩
          exact hc hfe.1
        · intro hfe
          have h0 : f 0 = j := (mem_baireBasicOpen_singleton_iff j f).1 hfs
          exact (show j ≠ (Nat.unpair m).2 from hj) (h0.symm.trans hfe.2)
  choose g hg using hpiece
  -- the union of the pieces is the union of the pieces of `T`
  have hU : ⋃₀ T = ⋃ m : ℕ, (e (Nat.unpair m).1 ∩ {f | f 0 = (Nat.unpair m).2}) := by
    ext f
    constructor
    · rintro ⟨t, ht, hft⟩
      have ht' : t ∈ (insert ∅ T : Set (Set (ℕ → ℕ))) := Set.mem_insert_of_mem ∅ ht
      rw [he] at ht'
      obtain ⟨i, rfl⟩ := ht'
      refine Set.mem_iUnion.2 ⟨Nat.pair i (f 0), ?_⟩
      rw [Nat.unpair_pair]
      exact ⟨hft, rfl⟩
    · intro hf
      obtain ⟨m, hfm⟩ := Set.mem_iUnion.1 hf
      rcases Set.mem_insert_iff.1 (hmem (Nat.unpair m).1) with h0 | hT0
      · have hempty : f ∈ (∅ : Set (ℕ → ℕ)) := by
          rw [← h0]
          exact hfm.1
        simp at hempty
      · exact ⟨_, hT0, hfm.1⟩
  refine ⟨fun n m => g m n, ?_⟩
  rw [hU]
  unfold fSigmaSet
  refine Set.iUnion_congr fun m => ?_
  exact hg m

/-- Halbeisen 22.S.a_r_is_f_sigma. For every real `r`, the set `A_r` is an `F_σ` set of the Baire space,
being a countable union of closed sets. -/
theorem aSet_isFSigma (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (r : ℕ → ℕ) :
    IsFSigma (aSet h₁ h₂ r) := by
  rw [aSet_eq_fSigmaSet]
  refine ⟨Set.range (fun m => ⋂ n, (baireBasicOpen (etaCode h₁ h₂ r (n, m)))ᶜ), ?_,
    Set.countable_range _, ?_⟩
  · rintro _ ⟨m, rfl⟩
    rw [isBaireClosed_iff_isClosed]
    exact isClosed_iInter fun n => (isOpen_baireBasicOpen _).isClosed_compl
  · unfold fSigmaSet
    rw [Set.sUnion_range]

/-- Halbeisen 22.S.a_r_is_f_sigma. Every `F_σ` set of the Baire space is `A_r` for some real `r`
(reading: the set is encoded by a real in the sense of `A_r`). -/
theorem isFSigma_eq_aSet (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) {A : Set (ℕ → ℕ)} (hA : IsFSigma A) :
    ∃ r : ℕ → ℕ, A = aSet h₁ h₂ r := by
  obtain ⟨s, hs⟩ := exists_fSigma_rep hA
  obtain ⟨r, hr⟩ := exists_isCodeOfFSigma h₁ h₂ s
  exact ⟨r, hs.trans hr.aSet_eq.symm⟩

/-- Halbeisen 22.S.a_r_is_f_sigma. Every `F_σ` set `A` of the Baire space has a representation
`A = ⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`, and for every such representation `s` some real `r` is a code of it,
that is, `η_r(n,m) = s(n,m)` for all `n` and `m`. -/
theorem isFSigma_has_code (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) {A : Set (ℕ → ℕ)} (hA : IsFSigma A) :
    (∃ s : ℕ → ℕ → List ℕ, A = fSigmaSet s) ∧
      ∀ s : ℕ → ℕ → List ℕ, A = fSigmaSet s → ∃ r : ℕ → ℕ, IsCodeOfFSigma h₁ h₂ s r :=
  ⟨exists_fSigma_rep hA, fun s _ => exists_isCodeOfFSigma h₁ h₂ s⟩

end Halbeisen
