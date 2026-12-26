/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.OpenProblems.Resolved.WeakBase

/-!
# A weakly first countable space with a point that is not a `Gδ`

The points are a point `p`, points `a l` for the natural numbers `l`, and all functions `b` from an
infinite set of natural numbers to the natural numbers for which the value at each element of the
domain is at most the next element. The functions are isolated, `b` is near `a l` if `b l` is
large, and the points `a l` converge to `p`. A diagonal construction puts a function `b` into any
countable intersection of neighbourhoods of `p`. Convergent sequences have only one limit, so
retracts are closed. The space is semi-Hausdorff.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SparseSequences

/-- A function on the range of `dom`, whose values are bounded by the next element. -/
private structure Fun where
  dom : ℕ → ℕ
  val : ℕ → ℕ
  mono : StrictMono dom
  le : ∀ i, val i ≤ dom (i + 1)

/-- The function `b` is defined at `l` and has value `k` there. -/
private def Fun.At (b : Fun) (l k : ℕ) : Prop := ∃ i, b.dom i = l ∧ b.val i = k

private theorem Fun.At.eq {b : Fun} {l k k' : ℕ} (h : b.At l k) (h' : b.At l k') : k = k' := by
  obtain ⟨i, hi, rfl⟩ := h
  obtain ⟨j, hj, rfl⟩ := h'
  rw [b.mono.injective (hi.trans hj.symm)]

private theorem Fun.At.le {b : Fun} {l l' k k' : ℕ} (h : b.At l k) (h' : b.At l' k')
    (hl : l < l') : k ≤ l' := by
  obtain ⟨i, rfl, rfl⟩ := h
  obtain ⟨j, rfl, -⟩ := h'
  exact (b.le i).trans (b.mono.monotone (b.mono.lt_iff_lt.mp hl))

/-- A function with least element `m` in its domain and value `c + 1` there, whose other values are
zero and whose other arguments are greater than `m + l + c`. -/
private def spike (m l c : ℕ) : Fun where
  dom | 0 => m | i + 1 => m + l + c + 1 + i
  val | 0 => c + 1 | _ + 1 => 0
  mono := strictMono_nat_of_lt_succ fun i ↦ by cases i <;> simp only <;> omega
  le i := by cases i <;> simp only <;> omega

private theorem spike_at (m l c : ℕ) : (spike m l c).At m (c + 1) := ⟨0, rfl, rfl⟩

private theorem spike_cases {m l c l' k : ℕ} (h : (spike m l c).At l' k) :
    l' = m ∨ (m + l + c < l' ∧ k = 0) := by
  obtain ⟨_ | i, hi, hk⟩ := h
  · exact Or.inl hi.symm
  · refine Or.inr ⟨?_, hk.symm⟩
    have : m + l + c + 1 + i = l' := hi
    omega

private abbrev Space : Type := Option ℕ ⊕ Fun

private abbrev p : Space := .inl none

private abbrev a (l : ℕ) : Space := .inl (some l)

private def Ball : Space → ℕ → Set Space
  | .inl none, n => {y | match y with
    | .inl none => True
    | .inl (some l) => n ≤ l
    | .inr _ => False}
  | .inl (some l), n => {y | match y with
    | .inl z => z = some l
    | .inr b => ∃ k, b.At l k ∧ n < k}
  | .inr b, _ => {y | y = .inr b}

private theorem ball_anti (x : Space) : Antitone (Ball x) := by
  rintro n m hnm y hy
  obtain (_ | l) | b := x <;> obtain (_ | l') | b' := y
  · trivial
  · exact hnm.trans hy
  · exact hy
  · exact hy
  · exact hy
  · obtain ⟨k, hk, hmk⟩ := hy
    exact ⟨k, hk, hnm.trans_lt hmk⟩
  all_goals exact hy

private instance : TopologicalSpace Space := WeakBase.topology Ball ball_anti

private theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ x ∈ U, ∃ n, Ball x n ⊆ U := Iff.rfl

private theorem ball_self (x : Space) (n : ℕ) : x ∈ Ball x n := by
  obtain (_ | l) | b := x
  · trivial
  · exact rfl
  · exact rfl

private theorem weak : RadialMore.Weak Space := ⟨Ball, ball_self, ball_anti, fun _ ↦ isOpen_iff⟩

private theorem isOpen_inr (b : Fun) : IsOpen ({.inr b} : Set Space) :=
  isOpen_iff.mpr fun x hx ↦ ⟨0, by obtain rfl : x = .inr b := hx; exact subset_rfl⟩

private theorem isOpen_ball (l n : ℕ) : IsOpen (Ball (a l) n) := by
  refine isOpen_iff.mpr fun x hx ↦ ?_
  obtain z | b := x
  · obtain rfl : z = some l := hx
    exact ⟨n, subset_rfl⟩
  · exact ⟨0, singleton_subset_iff.mpr hx⟩

/-- A function meets a small ball about `a l` only up to its value there. -/
private theorem exists_not_mem (b : Fun) (l : ℕ) : ∃ n, (.inr b : Space) ∉ Ball (a l) n := by
  by_cases h : ∃ k, b.At l k
  · obtain ⟨k, hk⟩ := h
    exact ⟨k, fun ⟨k', hk', h⟩ ↦ (hk'.eq hk ▸ h).false⟩
  · exact ⟨0, fun ⟨k, hk, _⟩ ↦ h ⟨k, hk⟩⟩

private instance : T1Space Space := by
  refine ⟨fun x ↦ ⟨isOpen_iff.mpr fun y hy ↦ ?_⟩⟩
  suffices h : ∃ n, x ∉ Ball y n by
    obtain ⟨n, hn⟩ := h
    exact ⟨n, fun z hz h ↦ hn ((show z = x from h) ▸ hz)⟩
  obtain (_ | l) | b := y <;> obtain (_ | l') | b' := x
  · exact (hy rfl).elim
  · exact ⟨l' + 1, fun h ↦ Nat.not_succ_le_self l' h⟩
  · exact ⟨0, id⟩
  · exact ⟨0, fun h ↦ Option.some_ne_none l (Eq.symm h)⟩
  · exact ⟨0, fun h ↦ hy (congrArg Sum.inl (Eq.symm h))⟩
  · exact exists_not_mem b' l
  · exact ⟨0, fun h ↦ Sum.inl_ne_inr h⟩
  · exact ⟨0, fun h ↦ Sum.inl_ne_inr h⟩
  · exact ⟨0, fun h ↦ hy (Eq.symm h)⟩

private theorem not_isGδ : ¬ ∀ x : Space, IsGδ ({x} : Set Space) := by
  intro h
  obtain ⟨U, hU, he⟩ := isGδ_iff_eq_iInter_nat.mp (h p)
  have hp : ∀ j, p ∈ U j := fun j ↦ mem_iInter.mp (he ▸ rfl) j
  choose k hk using fun j ↦ isOpen_iff.mp (hU j) p (hp j)
  have hh : ∀ j l, ∃ n, k j ≤ l → Ball (a l) n ⊆ U j := by
    intro j l
    by_cases hl : k j ≤ l
    · obtain ⟨n, hn⟩ := isOpen_iff.mp (hU j) (a l) (hk j hl)
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨0, fun h ↦ (hl h).elim⟩
  choose g hg using hh
  let m : ℕ → ℕ := fun i ↦ Nat.rec (k 0) (fun i m ↦ max (k (i + 1)) (max (m + 1) (g i m + 1))) i
  have hm : ∀ i, m (i + 1) = max (k (i + 1)) (max (m i + 1) (g i (m i) + 1)) := fun _ ↦ rfl
  let b : Fun := ⟨m, fun i ↦ g i (m i) + 1, strictMono_nat_of_lt_succ fun i ↦ by
    rw [hm]; omega, fun i ↦ by rw [hm]; omega⟩
  have hkm : ∀ i, k i ≤ m i := fun i ↦ by
    cases i with
    | zero => exact le_rfl
    | succ i => rw [hm]; exact le_max_left _ _
  have : (.inr b : Space) ∈ ({p} : Set Space) := by
    rw [he]
    exact mem_iInter.mpr fun j ↦ hg j (m j) (hkm j) ⟨_, ⟨j, rfl, rfl⟩, Nat.lt_succ_self _⟩
  exact Sum.inr_ne_inl this

private theorem not_both {u : ℕ → Space} {l : ℕ} (hp : Tendsto u atTop (𝓝 p))
    (ha : Tendsto u atTop (𝓝 (a l))) : False := by
  have h₁ : ∀ᶠ n in atTop, ∃ b k, u n = .inr b ∧ b.At l k := by
    filter_upwards [ha.eventually_mem ((isOpen_ball l 0).mem_nhds (ball_self _ _)),
      hp.eventually_mem (isOpen_compl_singleton.mem_nhds
        (show p ≠ a l from fun h ↦ Option.some_ne_none l (Sum.inl_injective h).symm))]
        with n hn hn'
    generalize u n = z at hn hn'
    obtain z | b := z
    · obtain rfl : z = some l := hn
      exact (hn' rfl).elim
    · obtain ⟨k, hk, -⟩ := hn
      exact ⟨b, k, rfl, hk⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp h₁
  -- the points of the sequence do not accumulate at `a l'` for `l' > l`
  have h₂ : ∀ l', l < l' → ∃ k, ∀ n ≥ N, u n ∉ Ball (a l') k := by
    intro l' hl
    obtain ⟨M, hM⟩ := eventually_atTop.mp
      (ha ((isOpen_ball l l').mem_nhds (ball_self _ _)))
    have hf : ∀ n, ∃ k, N ≤ n → u n ∉ Ball (a l') k := by
      intro n
      by_cases hn : N ≤ n
      · obtain ⟨b, -, hb, -⟩ := hN n hn
        obtain ⟨k, hk⟩ := exists_not_mem b l'
        exact ⟨k, fun _ ↦ hb ▸ hk⟩
      · exact ⟨0, fun h ↦ (hn h).elim⟩
    choose f hf using hf
    refine ⟨(Finset.range M).sup f, fun n hn h ↦ ?_⟩
    by_cases hnM : n < M
    · exact hf n hn (ball_anti _ (Finset.le_sup (f := f) (Finset.mem_range.mpr hnM)) h)
    · obtain ⟨b, k, hb, hk⟩ := hN n hn
      have h₃ : u n ∈ Ball (a l) l' := hM n (not_lt.mp hnM)
      rw [hb] at h h₃
      obtain ⟨k₁, hk₁, h₁⟩ := h₃
      obtain ⟨k₂, hk₂, -⟩ := h
      exact (hk₁.le hk₂ hl).not_gt h₁
  have hopen : IsOpen {x : Space | x = p ∨ (∃ l', l < l' ∧ x = a l') ∨
      ∃ b, x = .inr b ∧ ∀ n ≥ N, u n ≠ x} := by
    refine isOpen_iff.mpr ?_
    rintro _ (rfl | ⟨l', hl, rfl⟩ | ⟨b, rfl, hb⟩)
    · refine ⟨l + 1, fun y hy ↦ ?_⟩
      obtain (_ | l') | b := y
      · exact Or.inl rfl
      · exact Or.inr (Or.inl ⟨l', hy, rfl⟩)
      · exact hy.elim
    · obtain ⟨k, hk⟩ := h₂ l' hl
      refine ⟨k, fun y hy ↦ ?_⟩
      obtain z | b := y
      · exact Or.inr (Or.inl ⟨l', hl, congrArg Sum.inl hy⟩)
      · exact Or.inr (Or.inr ⟨b, rfl, fun n hn h ↦ hk n hn (h ▸ hy)⟩)
    · refine ⟨0, ?_⟩
      rintro _ rfl
      exact Or.inr (Or.inr ⟨b, rfl, hb⟩)
  obtain ⟨M, hM⟩ := eventually_atTop.mp (hp (hopen.mem_nhds (Or.inl rfl)))
  obtain ⟨b, -, hb, -⟩ := hN (max M N) (le_max_right _ _)
  obtain h | ⟨l', -, h⟩ | ⟨b', -, h⟩ := hM (max M N) (le_max_left _ _)
  · exact Sum.inr_ne_inl (hb.symm.trans h)
  · exact Sum.inr_ne_inl (hb.symm.trans h)
  · exact h _ (le_max_right _ _) rfl

private theorem eq_of_inr {u : ℕ → Space} {b : Fun} {y : Space}
    (hb : Tendsto u atTop (𝓝 (.inr b))) (hy : Tendsto u atTop (𝓝 y)) : .inr b = y := by
  by_contra h
  obtain ⟨n, hn, hn'⟩ := ((hb.eventually_mem ((isOpen_inr b).mem_nhds rfl)).and
    (hy.eventually_mem (isOpen_compl_singleton.mem_nhds (Ne.symm h)))).exists
  exact hn' hn

private theorem not_two {u : ℕ → Space} {l l' : ℕ} (hl : l < l')
    (h : Tendsto u atTop (𝓝 (a l))) (h' : Tendsto u atTop (𝓝 (a l'))) : False := by
  obtain ⟨n, hn, hn'⟩ := ((h.eventually_mem ((isOpen_ball l l').mem_nhds (ball_self _ _))).and
    (h'.eventually_mem ((isOpen_ball l' 0).mem_nhds (ball_self _ _)))).exists
  generalize u n = z at hn hn'
  obtain z | b := z
  · obtain rfl : z = some l := hn
    exact hl.ne (Option.some_injective _ hn')
  · obtain ⟨k, hk, hlk⟩ := hn
    obtain ⟨k', hk', -⟩ := hn'
    exact (hk.le hk' hl).not_gt hlk

private instance : UniqueSequentialLimitsSpace Space := by
  refine ⟨fun {u x y} hx hy ↦ ?_⟩
  obtain (_ | l) | b := x <;> obtain (_ | l') | b' := y
  · rfl
  · exact (not_both hx hy).elim
  · exact (eq_of_inr hy hx).symm
  · exact (not_both hy hx).elim
  · obtain h | rfl | h := lt_trichotomy l l'
    · exact (not_two h hx hy).elim
    · rfl
    · exact (not_two h hy hx).elim
  · exact (eq_of_inr hy hx).symm
  all_goals exact eq_of_inr hx hy

private theorem closedRetracts : ClosedRetracts Space := by
  have := weak
  have := RadialMore.sequential (X := Space)
  exact sequential_us_closedRetracts

/-! ### Separation by regular open sets -/

private theorem mem_of_mem_interior_closure {U : Set Space} {b : Fun}
    (h : (.inr b : Space) ∈ interior (closure U)) : (.inr b : Space) ∈ U := by
  obtain ⟨z, hz, hzU⟩ := mem_closure_iff.mp (interior_subset h) _ (isOpen_inr b) rfl
  exact (show z = .inr b from hz) ▸ hzU

private theorem regular (U : Set Space) : IsRegularOpen (interior (closure U)) := by
  refine subset_antisymm (interior_mono ?_) (interior_maximal subset_closure isOpen_interior)
  exact closure_minimal interior_subset isClosed_closure

/-- Points near `a l` in the regularisation of `U` produce functions in `U`. -/
private theorem exists_bound {U : Set Space} {l : ℕ} (h : a l ∈ interior (closure U)) :
    ∃ c, ∀ b : Fun, ∀ k, b.At l k → c < k → (.inr b : Space) ∈ U := by
  obtain ⟨c, hc⟩ := isOpen_iff.mp isOpen_interior _ h
  exact ⟨c, fun b k hb hk ↦ mem_of_mem_interior_closure (hc ⟨k, hb, hk⟩)⟩

private theorem semiHausdorff : SemiHausdorffSpace Space := by
  -- separation by the regularisation of an open set
  have key : ∀ (x y : Space) (U : Set Space), IsOpen U → x ∈ U → y ∉ interior (closure U) →
      ∃ U : Set Space, IsRegularOpen U ∧ x ∈ U ∧ y ∉ U := fun x y U hU hx hy ↦
    ⟨_, regular U, interior_maximal subset_closure hU hx, hy⟩
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain (_ | l) | b := x
  · -- the point `p`
    obtain (_ | m) | b := y
    · exact (hxy rfl).elim
    · refine key _ _ {x | match x with
        | .inl none => True
        | .inl (some l) => m < l
        | .inr b => ∃ l k, m < l ∧ b.At l k ∧ 0 < k} (isOpen_iff.mpr ?_) trivial fun h ↦ ?_
      · rintro ((_ | l) | b) hx
        · refine ⟨m + 1, ?_⟩
          rintro ((_ | l) | b) hy
          · trivial
          · exact hy
          · exact hy.elim
        · refine ⟨0, ?_⟩
          rintro (z | b) hy
          · obtain rfl : z = some l := hy
            exact hx
          · obtain ⟨k, hk, h⟩ := hy
            exact ⟨l, k, hx, hk, h⟩
        · exact ⟨0, singleton_subset_iff.mpr hx⟩
      · obtain ⟨c, hc⟩ := exists_bound h
        obtain ⟨l, k, hl, hk, h0⟩ := hc _ _ (spike_at m 0 c) (Nat.lt_succ_self c)
        obtain h | h := spike_cases hk
        · exact hl.ne' h
        · exact h0.ne' h.2
    · refine key _ _ {x | x ≠ .inr b} ?_ (fun h ↦ Sum.inl_ne_inr h)
        fun h ↦ mem_of_mem_interior_closure h rfl
      exact isOpen_compl_singleton
  · -- the points `a l`
    obtain ⟨n, hn⟩ : ∃ n, y ∉ Ball (a l) n := by
      obtain z | b := y
      · exact ⟨0, fun h ↦ hxy (congrArg Sum.inl (Eq.symm h))⟩
      · exact exists_not_mem b l
    refine key _ _ _ (isOpen_ball l n) (ball_self _ _) fun h ↦ ?_
    have hno : ∀ m, m ≠ l → a m ∉ interior (closure (Ball (a l) n)) := by
      intro m hm h
      obtain ⟨c, hc⟩ := exists_bound h
      obtain ⟨k, hk, -⟩ := hc _ _ (spike_at m l c) (Nat.lt_succ_self c)
      obtain h | h := spike_cases hk
      · exact hm h.symm
      · have := h.1
        omega
    obtain (_ | m) | b := y
    · obtain ⟨k, hk⟩ := isOpen_iff.mp isOpen_interior _ h
      exact hno (max k (l + 1)) (by omega) (hk (show k ≤ max k (l + 1) from le_max_left _ _))
    · refine hno m (fun h ↦ hxy ?_) h
      rw [h]
    · exact hn (mem_of_mem_interior_closure h)
  · -- the isolated points
    refine key _ _ _ (isOpen_inr b) rfl fun h ↦ hxy ?_
    rw [isClosed_singleton.closure_eq] at h
    exact (interior_subset h).symm

open FrontierMined in
/-- A weakly first countable space whose retracts are closed can have a point that is not a
`Gδ`. -/
theorem op11301 : RankedTriple0184 := ⟨Space, inferInstance, closedRetracts, not_isGδ, weak⟩

open FrontierMined in
/-- A weakly first countable semi-Hausdorff space can have a point that is not a `Gδ`. -/
theorem op11472 : RankedTriple0876 := ⟨Space, inferInstance, not_isGδ, semiHausdorff, weak⟩

end TopologyByExample.OpenProblems.Resolved.SparseSequences
