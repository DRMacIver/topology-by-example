/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.TodDensityBasic

/-!
# A theorem of Todorčević on `𝔟 = ℵ₁`: realising oscillations

Given a chain `F` (`IsTodChain F`) and an uncountable family of points `a ξ` and increasing tuples
`s ξ` of `ω₁`, interleaved along the index `ξ`, we show from the jump lemma `JumpProp` that the
oscillations of `F (a η)` over the tuple `F (s ξ ·)`, for `η < ξ`, realise every tuple
`b + r + 1` (`r : ℕ`) for one fixed tuple `b`.

The proof alternates jumps of a lower node (a finite sequence followed by uncountably many of
the functions `F (a ξ)`) and of an upper node (a tuple of finite sequences followed by uncountably
many of the tuples `F (s ξ ·)`), each jump adding exactly one upward crossing in every coordinate.
At the end, a lower function is chosen from a countable dense set, and an upper tuple jumping
above it is found among the followers of the upper node; beyond the nodes no further upward
crossings occur.

## Main results

* `TodDensity.stepA`, `TodDensity.stepB`: the two kinds of jumps;
* `TodDensity.exists_osc_eq`: the oscillations realise `b + r + 1` for every `r`.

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

/-! ## Finite sequences -/

theorem length_pre (h : ℕ → ℕ) (P : ℕ) : (pre h P).length = P := by
  simp [pre]

theorem extends_of_prefix {f : ℕ → ℕ} {t t' : List ℕ} (h : t <+: t') (hf : Extends f t') :
    Extends f t := by
  intro i hi
  rw [hf i (lt_of_lt_of_le hi h.length_le)]
  exact (h.getElem hi).symm

theorem le_sum_of_extends {f : ℕ → ℕ} {t : List ℕ} (hf : Extends f t) {i : ℕ}
    (hi : i < t.length) : f i ≤ t.sum := by
  rw [hf i hi]
  exact List.le_sum_of_mem (List.getElem_mem hi)

theorem eq_of_extends {f f' : ℕ → ℕ} {t : List ℕ} (hf : Extends f t) (hf' : Extends f' t)
    {i : ℕ} (hi : i < t.length) : f i = f' i := by
  rw [hf i hi, hf' i hi]

/-! ## Lower and upper nodes -/

/-- Within `Ξ`, for every bound `L` uncountably many of the functions `lo ξ` extend `τ` and exceed
`L` at the first place not fixed by `τ`. -/
def JumpableL (lo : OmegaOne → ℕ → ℕ) (Ξ : Set OmegaOne) (τ : List ℕ) : Prop :=
  ∀ L : ℕ, ¬ {ξ ∈ Ξ | Extends (lo ξ) τ ∧ L < lo ξ τ.length}.Countable

variable {n : ℕ} {lo : OmegaOne → ℕ → ℕ} {Ξl : Set OmegaOne} {G : OmegaOne → Fin n → ℕ → ℕ}
  {Ξu : Set OmegaOne}

/-- The state after a jump of the upper node: the lower node `τ` is shorter than the upper
sequences, the lower function is below the upper ones at the last place of `τ`, and the upward
crossings strictly inside `τ` are counted by `V`. -/
def StI (lo : OmegaOne → ℕ → ℕ) (Ξl : Set OmegaOne) (G : OmegaOne → Fin n → ℕ → ℕ)
    (Ξu : Set OmegaOne) (τ : List ℕ) (σ : Fin n → List ℕ) (V : Fin n → ℕ) : Prop :=
  JumpableL lo Ξl τ ∧ Jumpable G Ξu σ ∧ 1 ≤ τ.length ∧ (∀ j, τ.length < (σ j).length) ∧
    ∀ j (f g : ℕ → ℕ), Monotone f → Monotone g → Extends f τ → Extends g (σ j) →
      f (τ.length - 1) ≤ g (τ.length - 1) ∧ cnt f g (τ.length - 1) = V j

/-- The state after a jump of the lower node: the upper sequences are shorter than `τ`, and the
upward crossings strictly inside the `j`-th upper sequence are counted by `W j`. -/
def StII (lo : OmegaOne → ℕ → ℕ) (Ξl : Set OmegaOne) (G : OmegaOne → Fin n → ℕ → ℕ)
    (Ξu : Set OmegaOne) (τ : List ℕ) (σ : Fin n → List ℕ) (W : Fin n → ℕ) : Prop :=
  JumpableL lo Ξl τ ∧ Jumpable G Ξu σ ∧ (∀ j, (σ j).length < τ.length) ∧
    ∀ j (f g : ℕ → ℕ), Monotone f → Monotone g → Extends f τ → Extends g (σ j) →
      cnt f g ((σ j).length - 1) = W j

/-- The jump property for the lower family. -/
def JumpL (lo : OmegaOne → ℕ → ℕ) (Ξl : Set OmegaOne) : Prop :=
  ∀ τ : List ℕ, ¬ {ξ ∈ Ξl | Extends (lo ξ) τ}.Countable → ∃ τ', τ <+: τ' ∧ JumpableL lo Ξl τ'

/-- The jump property for the upper family. -/
def JumpU (G : OmegaOne → Fin n → ℕ → ℕ) (Ξu : Set OmegaOne) : Prop :=
  ∀ σ : Fin n → List ℕ, ¬ {ξ ∈ Ξu | Follows G σ ξ}.Countable →
    ∃ σ', (∀ j, σ j <+: σ' j) ∧ Jumpable G Ξu σ'

/-- A jumpable lower node fixing the first `P` values of one function of an uncountable set. -/
theorem exists_jumpableL_restrict (hJl : JumpL lo Ξl) {E : Set OmegaOne} (hEΞ : E ⊆ Ξl)
    (hE : ¬ E.Countable) (P : ℕ) : ∃ η ∈ E, ∃ τ', JumpableL lo Ξl τ' ∧ P ≤ τ'.length ∧
      ∀ f, Extends f τ' → ∀ i < P, f i = lo η i := by
  obtain ⟨η, hη, hfib⟩ := exists_not_countable_fiber hE fun ξ ↦ pre (lo ξ) P
  obtain ⟨τ', hpre, hτ'⟩ := hJl (pre (lo η) P) fun hc ↦ hfib (hc.mono fun ξ hξ ↦ by
    exact ⟨hEΞ hξ.1, by rw [← hξ.2]; exact extends_pre_self _ _⟩)
  refine ⟨η, hη, τ', hτ', ?_, fun f hf ↦ extends_pre_iff.1 (extends_of_prefix hpre hf)⟩
  simpa [length_pre] using hpre.length_le

/-- A jumpable upper node fixing the first `Q` values of one tuple of an uncountable set. -/
theorem exists_jumpable_restrict (hJu : JumpU G Ξu) {E : Set OmegaOne} (hEΞ : E ⊆ Ξu)
    (hE : ¬ E.Countable) (Q : ℕ) : ∃ ξ ∈ E, ∃ σ', Jumpable G Ξu σ' ∧ (∀ j, Q ≤ (σ' j).length) ∧
      ∀ j f, Extends f (σ' j) → ∀ i < Q, f i = G ξ j i := by
  obtain ⟨ξ, hξ, hfib⟩ := exists_not_countable_fiber hE fun ξ (j : Fin n) ↦ pre (G ξ j) Q
  obtain ⟨σ', hpre, hσ'⟩ := hJu (fun j ↦ pre (G ξ j) Q) fun hc ↦ hfib (hc.mono fun ζ hζ ↦ by
    exact ⟨hEΞ hζ.1, fun j ↦ by
      change Extends (G ζ j) (pre (G ξ j) Q)
      rw [← congrFun hζ.2 j]
      exact extends_pre_self _ _⟩)
  refine ⟨ξ, hξ, σ', hσ', fun j ↦ ?_, fun j f hf ↦
    extends_pre_iff.1 (extends_of_prefix (hpre j) hf)⟩
  simpa [length_pre] using (hpre j).length_le

/-- **Jump of the lower node**: one more upward crossing in every coordinate. -/
theorem stepA [NeZero n] (hJl : JumpL lo Ξl) {τ : List ℕ} {σ : Fin n → List ℕ} {V : Fin n → ℕ}
    (h : StI lo Ξl G Ξu τ σ V) : ∃ τ', StII lo Ξl G Ξu τ' σ fun j ↦ V j + 1 := by
  obtain ⟨hτ, hσ, h1, hlen, hcnt⟩ := h
  set l := Finset.univ.sup fun j ↦ (σ j).sum
  set P := (Finset.univ.sup fun j ↦ (σ j).length) + 1
  have hσP : ∀ j, (σ j).length < P := fun j ↦
    Nat.lt_succ_of_le (Finset.le_sup (f := fun j ↦ (σ j).length) (Finset.mem_univ j))
  have hτP : τ.length < P := (hlen 0).trans (hσP 0)
  obtain ⟨η, ⟨-, hητ, hηl⟩, τ', hτ', hP, hag⟩ :=
    exists_jumpableL_restrict hJl (sep_subset _ _) (hτ l) P
  refine ⟨τ', hτ', hσ, fun j ↦ (hσP j).trans_le hP, fun j f g hf hg hfτ' hgσ ↦ ?_⟩
  have hfτ : Extends f τ := fun i hi ↦ (hag f hfτ' i (hi.trans hτP)).trans (hητ i hi)
  have hfl : l < f τ.length := (hag f hfτ' _ hτP).symm ▸ hηl
  have hgl : ∀ i < (σ j).length, g i ≤ l := fun i hi ↦
    (le_sum_of_extends hgσ hi).trans (Finset.le_sup (f := fun j ↦ (σ j).sum) (Finset.mem_univ j))
  obtain ⟨hle, hc⟩ := hcnt j f g hf hg hfτ hgσ
  have hlj := hlen j
  have hup : IsUp f g (τ.length - 1) := by
    refine ⟨hle, ?_⟩
    rw [Nat.sub_add_cancel h1]
    exact (hgl _ hlj).trans_lt hfl
  rw [cnt_eq_of_le (B₀ := τ.length) (by omega), ← Nat.sub_add_cancel h1, cnt_succ_of_isUp hup, hc]
  rintro m hm hmσ ⟨hfg, -⟩
  exact absurd ((hfl.trans_le (hf hm)).trans_le hfg) (not_lt.2 (hgl m (by omega)))

/-- **Jump of the upper node**: no new upward crossing. -/
theorem stepB [NeZero n] (hJu : JumpU G Ξu) {τ : List ℕ} {σ : Fin n → List ℕ} {W : Fin n → ℕ}
    (h : StII lo Ξl G Ξu τ σ W) : ∃ σ', StI lo Ξl G Ξu τ σ' W := by
  obtain ⟨hτ, hσ, hlen, hcnt⟩ := h
  set L := τ.sum
  obtain ⟨ξ, ⟨-, hξσ, hξL⟩, σ', hσ', hQ, hag⟩ :=
    exists_jumpable_restrict hJu (sep_subset _ _) (hσ L) (τ.length + 1)
  refine ⟨σ', hτ, hσ', Nat.one_le_of_lt (hlen 0), fun j ↦ hQ j, fun j f g hf hg hfτ hgσ' ↦ ?_⟩
  have hlj := hlen j
  have hgσ : Extends g (σ j) := fun i hi ↦ (hag j g hgσ' i (by omega)).trans (hξσ j i hi)
  have hgL : ∀ i, (σ j).length ≤ i → L < g i := fun i hi ↦
    ((hag j g hgσ' (σ j).length (by omega)).symm ▸ hξL j).trans_le (hg hi)
  have hfL : ∀ i < τ.length, f i ≤ L := fun i hi ↦ le_sum_of_extends hfτ hi
  refine ⟨(hfL _ (by omega)).trans (hgL _ (by omega)).le, ?_⟩
  rw [cnt_eq_of_le (B₀ := (σ j).length - 1) (by omega), hcnt j f g hf hg hfτ hgσ]
  rintro m hm hmτ ⟨-, hgf⟩
  exact absurd ((hfL _ (by omega)).trans_lt (hgL _ (by omega))) (not_lt.2 hgf.le)

/-- An initial state. -/
theorem exists_stII (hJl : JumpL lo Ξl) (hJu : JumpU G Ξu) (hl : ¬ Ξl.Countable)
    (hu : ¬ Ξu.Countable) : ∃ τ σ W, StII lo Ξl G Ξu τ σ W := by
  obtain ⟨σ, -, hσ⟩ := hJu (fun _ ↦ []) fun hc ↦ hu (hc.mono fun ξ hξ ↦ by
    exact ⟨hξ, fun _ i hi ↦ absurd hi (Nat.not_lt_zero _)⟩)
  set P := (Finset.univ.sup fun j ↦ (σ j).length) + 1
  have hσP : ∀ j, (σ j).length < P := fun j ↦
    Nat.lt_succ_of_le (Finset.le_sup (f := fun j ↦ (σ j).length) (Finset.mem_univ j))
  obtain ⟨-, -, τ, hτ, hP, -⟩ := exists_jumpableL_restrict hJl subset_rfl hl P
  refine ⟨τ, σ, fun j ↦ cnt (splice τ 0) (splice (σ j) 0) ((σ j).length - 1), hτ, hσ,
    fun j ↦ (hσP j).trans_le hP, fun j f g _ _ hfτ hgσ ↦ ?_⟩
  have hτj := (hσP j).trans_le hP
  refine cnt_congr (fun m hm ↦ ⟨?_, ?_⟩) (fun m hm ↦ ⟨?_, ?_⟩)
  · exact eq_of_extends hfτ (extends_splice _ _) (by omega)
  · exact eq_of_extends hfτ (extends_splice _ _) (by omega)
  · exact eq_of_extends hgσ (extends_splice _ _) (by omega)
  · exact eq_of_extends hgσ (extends_splice _ _) (by omega)

/-- States with every count `W + r`. -/
theorem exists_stII_add [NeZero n] (hJl : JumpL lo Ξl) (hJu : JumpU G Ξu) (hl : ¬ Ξl.Countable)
    (hu : ¬ Ξu.Countable) : ∃ W : Fin n → ℕ, ∀ r, ∃ τ σ, StII lo Ξl G Ξu τ σ fun j ↦ W j + r := by
  obtain ⟨τ₀, σ₀, W, h₀⟩ := exists_stII hJl hJu hl hu
  refine ⟨W, fun r ↦ ?_⟩
  induction r with
  | zero => exact ⟨τ₀, σ₀, by simpa using h₀⟩
  | succ r ih =>
    obtain ⟨τ, σ, h⟩ := ih
    obtain ⟨σ', h'⟩ := stepB hJu h
    obtain ⟨τ', h''⟩ := stepA hJl h'
    exact ⟨τ', σ', h''⟩

/-- An uncountable set is nonempty. -/
theorem nonempty_of_not_countable {α : Type*} {s : Set α} (h : ¬ s.Countable) : s.Nonempty :=
  Set.ne_empty_iff_nonempty.1 fun h' ↦ h (h' ▸ countable_empty)

/-- An uncountable set of countable ordinals has elements above any given one. -/
theorem exists_gt_mem {Ξ : Set OmegaOne} (hΞ : ¬ Ξ.Countable) (x : OmegaOne) :
    ∃ ξ ∈ Ξ, x < ξ := by
  by_contra h
  push Not at h
  exact hΞ ((OmegaOne.countable_Iic x).mono fun ξ hξ ↦ h ξ hξ)

/-- The image of an uncountable set under a map injective on it is uncountable. -/
theorem not_countable_image {α β : Type*} {f : α → β} {Ξ U : Set α} (hf : InjOn f Ξ)
    (hU : U ⊆ Ξ) (hUc : ¬ U.Countable) : ¬ (f '' U).Countable := fun h ↦
  hUc (countable_of_injective_of_countable_image (hf.mono hU) h)

/-- **Realising oscillations.** For a chain `F` and an uncountable family of points `a ξ` and
monotone tuples `s ξ` above them, interleaved along `ξ`, there is a tuple `b` such that for every
`r` some `η < ξ` in the family have the oscillations of `F (a η)` over `F (s ξ j)` equal to
`b j + r + 1`. -/
theorem exists_osc_eq (hJ : JumpProp) {F : OmegaOne → ℕ → ℕ} (hF : IsTodChain F) {n : ℕ}
    {Ξ : Set OmegaOne} (hΞ : ¬ Ξ.Countable) (a : OmegaOne → OmegaOne)
    (s : OmegaOne → Fin n → OmegaOne) (hs : ∀ ξ ∈ Ξ, Monotone (s ξ))
    (has : ∀ ξ ∈ Ξ, ∀ j, a ξ < s ξ j)
    (hint : ∀ η ∈ Ξ, ∀ ξ ∈ Ξ, η < ξ → a η < a ξ ∧ ∀ j, s η j < a ξ) :
    ∃ b : Fin n → ℕ, ∀ r, ∃ η ∈ Ξ, ∃ ξ ∈ Ξ, η < ξ ∧
      ∀ j, osc (F (a η)) (F (s ξ j)) = b j + r + 1 := by
  classical
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · refine ⟨fun _ ↦ 0, fun _ ↦ ?_⟩
    obtain ⟨η, hη⟩ : Ξ.Nonempty := nonempty_of_not_countable hΞ
    obtain ⟨ξ, hξ, hηξ⟩ := exists_gt_mem hΞ η
    exact ⟨η, hη, ξ, hξ, hηξ, fun j ↦ j.elim0⟩
  have : NeZero n := ⟨hn.ne'⟩
  have haInj : InjOn a Ξ := by
    intro η hη ξ hξ he
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact (hint η hη ξ hξ h).1.ne he
    · exact (hint ξ hξ η hη h).1.ne he.symm
  have hsInj : InjOn (fun ξ ↦ s ξ 0) Ξ := by
    intro η hη ξ hξ he
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact ((hint η hη ξ hξ h).2 0 |>.trans (has ξ hξ 0)).ne he
    · exact ((hint ξ hξ η hη h).2 0 |>.trans (has η hη 0)).ne he.symm
  -- The lower family.
  have hJl : JumpL (fun ξ ↦ F (a ξ)) Ξ := by
    intro τ hτ
    obtain ⟨σ', hpre, hjump⟩ := hJ 1 (fun ξ _ ↦ F (a ξ)) Ξ
      (fun _ _ _ ↦ EventuallyLE.refl _ _)
      (fun U hU hUc g ↦ by
        obtain ⟨_, ⟨ξ, hξ, rfl⟩, h⟩ := hF.unbounded _ (not_countable_image haInj hU hUc) g
        exact ⟨ξ, hξ, h⟩)
      (fun _ ↦ τ) (by simpa [Follows] using hτ)
    refine ⟨σ' 0, hpre 0, fun L ↦ ?_⟩
    simpa [Jumpable, Follows, Fin.forall_fin_one] using hjump L
  -- A countable dense set of lower functions.
  obtain ⟨η₀, -⟩ : Ξ.Nonempty := nonempty_of_not_countable hΞ
  have hdex : ∀ τ : List ℕ, ∃ η, (∃ ξ ∈ Ξ, Extends (F (a ξ)) τ) →
      η ∈ Ξ ∧ Extends (F (a η)) τ := fun τ ↦ by
    by_cases h : ∃ ξ ∈ Ξ, Extends (F (a ξ)) τ
    · obtain ⟨ξ, hξ, he⟩ := h
      exact ⟨ξ, fun _ ↦ ⟨hξ, he⟩⟩
    · exact ⟨η₀, fun h' ↦ absurd h' h⟩
  choose d hd using hdex
  obtain ⟨β, hβ⟩ := exists_forall_lt_of_countable (countable_range fun τ ↦ a (d τ))
  obtain ⟨δ, hδ⟩ := exists_forall_lt_of_countable (countable_range d)
  -- The upper family.
  set Ξ₀ := {ξ ∈ Ξ | δ ≤ ξ ∧ β < a ξ}
  have hΞ₀ : ¬ Ξ₀.Countable := by
    intro h
    refine hΞ ((h.union ((OmegaOne.countable_Iio δ).union (t := {ξ ∈ Ξ | a ξ ≤ β}) ?_)).mono
      fun ξ hξ ↦ ?_)
    · exact (mapsTo_image a {ξ ∈ Ξ | a ξ ≤ β}).countable_of_injOn
        (haInj.mono (sep_subset _ _)) ((OmegaOne.countable_Iic β).mono (by
          rintro _ ⟨ξ, ⟨-, h⟩, rfl⟩
          exact h))
    · by_cases h1 : δ ≤ ξ
      · by_cases h2 : β < a ξ
        · exact Or.inl ⟨hξ, h1, h2⟩
        · exact Or.inr (Or.inr ⟨hξ, not_lt.1 h2⟩)
      · exact Or.inr (Or.inl (not_le.1 h1))
  have hcov : Ξ₀ ⊆ ⋃ m₀ : ℕ, {ξ | ∀ j, ∀ m, m₀ ≤ m → F β m ≤ F (s ξ j) m} := by
    intro ξ hξ
    have : ∀ᶠ m in atTop, ∀ j, F β m ≤ F (s ξ j) m := eventually_all.2 fun j ↦
      hF.le _ _ (hξ.2.2.trans (has ξ hξ.1 j))
    obtain ⟨m₀, hm₀⟩ := eventually_atTop.1 this
    exact mem_iUnion.2 ⟨m₀, fun j m hm ↦ hm₀ m hm j⟩
  obtain ⟨m₀, hΞ₁⟩ := exists_not_countable_inter hΞ₀ _ hcov
  set Ξ₁ := Ξ₀ ∩ {ξ | ∀ j, ∀ m, m₀ ≤ m → F β m ≤ F (s ξ j) m}
  have hΞ₁Ξ : Ξ₁ ⊆ Ξ := fun ξ hξ ↦ hξ.1.1
  have hJu : JumpU (fun ξ j ↦ F (s ξ j)) Ξ₁ := by
    intro σ hσ
    refine hJ n (fun ξ j ↦ F (s ξ j)) Ξ₁ (fun ξ hξ j ↦ ?_) (fun U hU hUc g ↦ ?_) σ hσ
    · rcases (hs ξ (hΞ₁Ξ hξ) (Fin.zero_le j)).lt_or_eq with h | h
      · exact hF.le _ _ h
      · simp only [h]
        exact EventuallyLE.refl _ _
    · obtain ⟨_, ⟨ξ, hξ, rfl⟩, h⟩ :=
        hF.unbounded _ (not_countable_image hsInj (hU.trans hΞ₁Ξ) hUc) g
      exact ⟨ξ, hξ, h⟩
  obtain ⟨W, hW⟩ := exists_stII_add hJl hJu hΞ hΞ₁
  refine ⟨W, fun r ↦ ?_⟩
  obtain ⟨τ, σ, hτ, hσ, -, hcnt⟩ := hW (r + 1)
  obtain ⟨ζ, hζ, hζτ, -⟩ := nonempty_of_not_countable (hτ 0)
  obtain ⟨hηΞ, hητ⟩ := hd τ ⟨ζ, hζ, hζτ⟩
  set η := d τ
  obtain ⟨M₁, hM₁⟩ := eventually_atTop.1 (hF.le _ _ (hβ _ ⟨τ, rfl⟩))
  set M := max m₀ M₁
  obtain ⟨ξ, ⟨⟨hξΞ, hδξ, -⟩, hm₀⟩, hfol, hbig⟩ :=
    nonempty_of_not_countable (hσ (F (a η) M))
  refine ⟨η, hηΞ, ξ, hξΞ, (hδ _ ⟨τ, rfl⟩).trans_le hδξ, fun j ↦ ?_⟩
  have hfm := (hF.strictMono (a η)).monotone
  have hgm := (hF.strictMono (s ξ j)).monotone
  rw [osc_eq_cnt (B := (σ j).length - 1), hcnt j _ _ hfm hgm hητ (hfol j)]
  · rfl
  rintro m hm ⟨-, hup⟩
  by_cases hM : m + 1 ≤ M
  · exact absurd hup (not_lt.2 (((hfm hM).trans (hbig j).le).trans (hgm (by omega))))
  · exact absurd hup (not_lt.2 ((hM₁ (m + 1) (by omega)).trans (hm₀ j (m + 1) (by omega))))

end TodDensity

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
