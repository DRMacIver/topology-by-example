/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.TodBasic

/-!
# A theorem of Todorčević on `𝔟 = ℵ₁`: oscillations, colours and chains

Preliminaries for the proof of `TodorcevicLemma` from the jump lemma `JumpProp`:

* `TodDensity.osc f g`: the number of places `m` at which `f` crosses `g` upwards, that is
  `f m ≤ g m` and `g (m + 1) < f (m + 1)`; `TodDensity.cnt f g B` counts those below `B`;
* `TodDensity.colour f g`: a colour read off from the oscillation of `f` over `g`, which decodes
  the integer part of its binary logarithm as a pair `(K, S)` and asks whether the first `K`
  values of `g` form a sequence in `S`;
* `TodDensity.exists_isTodChain`: an unbounded `ω₁`-family of functions gives a chain
  (`IsTodChain`);
* pigeonhole principles for uncountable sets.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726,
  for the statement, which they attribute to S. Todorčević, *Partition Problems in Topology*,
  Contemp. Math. 84, AMS, 1989, Theorem 1.3. That book was not consulted.
* L. Fontanella and B. Veličković, arXiv:1110.0614, §4, for the oscillation method used here.
  The step from nodes to oscillations is proved here by a different argument (a jump lemma) from
  the one given there.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

namespace TodDensity

/-! ## Pigeonhole principles -/

/-- An uncountable set mapped into a countable type has an uncountable fibre, through one of its
points. -/
theorem exists_not_countable_fiber {α β : Type*} [Countable β] {s : Set α} (hs : ¬ s.Countable)
    (f : α → β) : ∃ x ∈ s, ¬ {y ∈ s | f y = f x}.Countable := by
  by_contra h
  push Not at h
  apply hs
  have hsub : s ⊆ ⋃ b : β, {y ∈ s | f y = b} := fun y hy ↦ mem_iUnion.2 ⟨f y, hy, rfl⟩
  refine (countable_iUnion fun b : β ↦ ?_).mono hsub
  rcases eq_empty_or_nonempty {y ∈ s | f y = b} with he | ⟨x, ⟨hx, rfl⟩⟩
  · rw [he]
    exact countable_empty
  · exact h x hx

/-- An uncountable set covered by countably many sets meets one of them in an uncountable set. -/
theorem exists_not_countable_inter {α ι : Type*} [Countable ι] {s : Set α} (hs : ¬ s.Countable)
    (t : ι → Set α) (h : s ⊆ ⋃ i, t i) : ∃ i, ¬ (s ∩ t i).Countable := by
  by_contra h'
  push Not at h'
  refine hs ((countable_iUnion h').mono fun x hx ↦ ?_)
  obtain ⟨i, hi⟩ := mem_iUnion.1 (h hx)
  exact mem_iUnion.2 ⟨i, hx, hi⟩

/-! ## Oscillations -/

/-- `f` crosses `g` upwards between `m` and `m + 1`. -/
def IsUp (f g : ℕ → ℕ) (m : ℕ) : Prop :=
  f m ≤ g m ∧ g (m + 1) < f (m + 1)

instance (f g : ℕ → ℕ) : DecidablePred (IsUp f g) :=
  fun _ ↦ inferInstanceAs (Decidable (_ ∧ _))

/-- The oscillation of `f` over `g`: the number of places where `f` crosses `g` upwards
(`0` if there are infinitely many). -/
def osc (f g : ℕ → ℕ) : ℕ :=
  {m | IsUp f g m}.ncard

/-- The number of places below `B` where `f` crosses `g` upwards. -/
def cnt (f g : ℕ → ℕ) (B : ℕ) : ℕ :=
  ((Finset.range B).filter (IsUp f g)).card

theorem cnt_zero (f g : ℕ → ℕ) : cnt f g 0 = 0 := by
  simp [cnt]

theorem cnt_succ (f g : ℕ → ℕ) (B : ℕ) :
    cnt f g (B + 1) = cnt f g B + if IsUp f g B then 1 else 0 := by
  unfold cnt
  rw [Finset.range_add_one, Finset.filter_insert]
  split_ifs with h
  · rw [Finset.card_insert_of_notMem (by simp)]
  · simp

theorem cnt_succ_of_isUp {f g : ℕ → ℕ} {B : ℕ} (h : IsUp f g B) :
    cnt f g (B + 1) = cnt f g B + 1 := by
  simp only [cnt_succ, h, ↓reduceIte]

/-- With no upward crossing in `[B₀, B)`, the counts below `B₀` and `B` agree. -/
theorem cnt_eq_of_le {f g : ℕ → ℕ} {B₀ B : ℕ} (h : B₀ ≤ B)
    (hno : ∀ m, B₀ ≤ m → m < B → ¬ IsUp f g m) : cnt f g B = cnt f g B₀ := by
  induction B, h using Nat.le_induction with
  | base => rfl
  | succ B hB ih =>
    simp only [cnt_succ, hno B hB (lt_add_one B), ↓reduceIte, add_zero]
    exact ih fun m h1 h2 ↦ hno m h1 (h2.trans (lt_add_one B))

/-- With no upward crossing from `B` on, the oscillation is the count below `B`. -/
theorem osc_eq_cnt {f g : ℕ → ℕ} {B : ℕ} (hno : ∀ m, B ≤ m → ¬ IsUp f g m) :
    osc f g = cnt f g B := by
  unfold osc cnt
  rw [← Set.ncard_coe_finset]
  congr 1
  ext m
  simp only [mem_ofPred_eq, Finset.coe_filter, Finset.mem_range]
  exact ⟨fun h ↦ ⟨lt_of_not_ge fun h' ↦ hno m h' h, h⟩, fun h ↦ h.2⟩

/-- The count below `B` depends only on the values up to `B`. -/
theorem cnt_congr {f f' g g' : ℕ → ℕ} {B : ℕ}
    (hf : ∀ m < B, f m = f' m ∧ f (m + 1) = f' (m + 1))
    (hg : ∀ m < B, g m = g' m ∧ g (m + 1) = g' (m + 1)) : cnt f g B = cnt f' g' B := by
  unfold cnt
  congr 1
  refine Finset.filter_congr fun m hm ↦ ?_
  rw [Finset.mem_range] at hm
  simp only [IsUp, (hf m hm).1, (hf m hm).2, (hg m hm).1, (hg m hm).2]

/-! ## Colours -/

/-- The colour of the pair `(f, g)`: write `⌊log₂ (osc f g)⌋ = ⟪N, t⟫`; if `N` encodes a pair
`(K, S)`, the colour says whether the first `K` values of `g` form a sequence in `S`. -/
def colour (f g : ℕ → ℕ) : Bool :=
  match Encodable.decode (α := ℕ × Finset (List ℕ)) (Nat.unpair (Nat.log 2 (osc f g))).1 with
  | some (K, S) => decide (pre g K ∈ S)
  | none => false

/-- Reading off a colour from an oscillation `b + 2 ^ i` with `b < 2 ^ i`. -/
theorem colour_eq {f g : ℕ → ℕ} {K : ℕ} {S : Finset (List ℕ)} {t b : ℕ}
    (hb : b < 2 ^ Nat.pair (Encodable.encode (K, S)) t)
    (h : osc f g = b + 2 ^ Nat.pair (Encodable.encode (K, S)) t) :
    colour f g = decide (pre g K ∈ S) := by
  set i := Nat.pair (Encodable.encode (K, S)) t
  have hlog : Nat.log 2 (osc f g) = i := by
    rw [h, Nat.log_eq_iff (Or.inr ⟨one_lt_two, by positivity⟩), pow_succ]
    omega
  unfold colour
  rw [hlog]
  simp only [i, Nat.unpair_pair, Encodable.encodek]

/-! ## Chains -/

/-- A family of functions indexed by `ω₁`, unbounded modulo finite sets, gives a chain. -/
theorem exists_isTodChain (F₀ : OmegaOne → ℕ → ℕ)
    (hF₀ : ∀ g : ℕ → ℕ, ∃ α, ¬ F₀ α ≤ᶠ[atTop] g) : ∃ F, IsTodChain F := by
  classical
  let e : OmegaOne → ℕ → OmegaOne := OmegaOne.enumIio
  let step : (α : OmegaOne) → ((β : OmegaOne) → β < α → ℕ → ℕ) → ℕ → ℕ := fun α rec m ↦
    ∑ i ∈ Finset.range (m + 1), (max ((Finset.range (i + 1)).sup fun k ↦
      if h : e α k < α then rec _ h i else 0) (F₀ α i) + 1)
  let F : OmegaOne → ℕ → ℕ := (wellFounded_lt (α := OmegaOne)).fix step
  let c : OmegaOne → ℕ → ℕ := fun α i ↦ max ((Finset.range (i + 1)).sup fun k ↦
      if e α k < α then F (e α k) i else 0) (F₀ α i)
  have hF : ∀ α m, F α m = ∑ i ∈ Finset.range (m + 1), (c α i + 1) := by
    intro α m
    have : F α = step α (fun β _ ↦ F β) := WellFounded.fix_eq _ _ _
    rw [this]
    simp only [step, c, dite_eq_ite]
  have hsucc : ∀ α m, F α (m + 1) = F α m + (c α (m + 1) + 1) := fun α m ↦ by
    rw [hF, hF, Finset.sum_range_succ]
  have hc : ∀ α m, c α m < F α m := fun α m ↦ by
    cases m with
    | zero => simp [hF]
    | succ m => rw [hsucc]; omega
  have hmono : ∀ α, StrictMono (F α) := fun α ↦
    strictMono_nat_of_lt_succ fun m ↦ by rw [hsucc]; omega
  have h₀ : ∀ α m, F₀ α m < F α m := fun α m ↦ (le_max_right _ _).trans_lt (hc α m)
  have hlt : ∀ α β, β < α → ∃ k, ∀ m, k ≤ m → F β m < F α m := by
    intro α β hβ
    obtain ⟨k, hk⟩ := OmegaOne.exists_enumIio_eq hβ
    refine ⟨k, fun m hm ↦ lt_of_le_of_lt ?_ (hc α m)⟩
    refine le_trans ?_ (le_max_left _ _)
    have := Finset.le_sup (f := fun k ↦ if e α k < α then F (e α k) m else 0)
      (Finset.mem_range.2 (Nat.lt_succ_of_le hm))
    simp only [e] at this hk
    simpa [hk, hβ] using this
  have hle : ∀ α β, β < α → F β ≤ᶠ[atTop] F α := fun α β hβ ↦ by
    obtain ⟨k, hk⟩ := hlt α β hβ
    exact eventually_atTop.2 ⟨k, fun m hm ↦ (hk m hm).le⟩
  refine ⟨F, ⟨hmono, fun α β h ↦ hle β α h, ?_, ?_⟩⟩
  · intro α β hαβ
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · obtain ⟨k, hk⟩ := hlt β α h
      exact (hk k le_rfl).ne (congrFun hαβ k)
    · obtain ⟨k, hk⟩ := hlt α β h
      exact (hk k le_rfl).ne (congrFun hαβ k).symm
  · intro U hU g
    obtain ⟨α₀, hα₀⟩ := hF₀ g
    have : ∃ α ∈ U, α₀ ≤ α := by
      by_contra h
      push Not at h
      exact hU ((OmegaOne.countable_Iio α₀).mono fun α hα ↦ h α hα)
    obtain ⟨α, hαU, hα⟩ := this
    refine ⟨α, hαU, fun hg ↦ hα₀ ?_⟩
    have h1 : F α₀ ≤ᶠ[atTop] F α := by
      rcases hα.lt_or_eq with h | rfl
      · exact hle α α₀ h
      · exact EventuallyLE.refl _ _
    have h2 : F₀ α₀ ≤ᶠ[atTop] F α₀ := Eventually.of_forall fun m ↦ (h₀ α₀ m).le
    exact (h2.trans h1).trans hg

end TodDensity

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
