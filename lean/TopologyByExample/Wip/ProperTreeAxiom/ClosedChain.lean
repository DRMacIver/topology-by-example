/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# Closed chains of pairs of ordinals

Let `K` be a well-ordered set. We consider sets of pairs of a countable ordinal and a member of `K`
which are strictly increasing in both coordinates and contain the limits of their sequences. At a
limit `y` two functions into the natural numbers, one for each coordinate of `y`, are compared at
the earlier pairs. A `Code` prescribes the result of the comparison near `y` by the first coordinate
of `y`.

* `Cond`: the countable closed chains with a last point which obey the code, ordered by
  end-extension.
* `Code.exists_common`: two uncountable closed chains with the same supremum in `K` have a common
  limit in each stationary set, with common points below it.

The comparison of two such functions is the coding of J. T. Moore, *Set mapping reflection*,
J. Math. Log. 5 (2005).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.ReflectingChains

/-! ### Limits -/

section Order

variable {α : Type*} [LinearOrder α]

/-- Counting functions: for the limit `a` of a strictly increasing sequence the function `h a` is
monotone and unbounded below `a`. -/
theorem exists_counting (α : Type*) [LinearOrder α] : ∃ h : α → α → ℕ, ∀ a,
    (∃ s : ℕ → α, StrictMono s ∧ IsLUB (range s) a) →
      (∀ x y, x ≤ y → y < a → h a x ≤ h a y) ∧ ∀ n, ∃ x < a, n ≤ h a x := by
  classical
  refine ⟨fun a x ↦ if h : ∃ s : ℕ → α, StrictMono s ∧ IsLUB (range s) a then
    sInf {n | x ≤ h.choose n} else 0, fun a h ↦ ?_⟩
  obtain ⟨hs, hl⟩ := h.choose_spec
  simp only [h, ↓reduceDIte]
  refine ⟨fun x y hxy hy ↦ ?_, fun n ↦ ⟨h.choose n, ?_, ?_⟩⟩
  · obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (lt_isLUB_iff hl).mp hy
    exact Nat.sInf_le (hxy.trans (Nat.sInf_mem (s := {n | y ≤ h.choose n}) ⟨n, hn.le⟩))
  · exact (hs n.lt_succ_self).trans_le (hl.1 (mem_range_self _))
  · exact hs.le_iff_le.mp (Nat.sInf_mem (s := {m | h.choose n ≤ h.choose m}) ⟨n, le_rfl⟩)

/-- A nonempty bounded set in a well order has a least upper bound. -/
theorem exists_isLUB [WellFoundedLT α] {s : Set α} (hs : BddAbove s) : ∃ a, IsLUB s a :=
  ⟨wellFounded_lt.min _ hs, wellFounded_lt.min_mem _ hs, fun _ hb ↦
    WellFoundedLT.min_le hb⟩

end Order

variable {K : Type*} [LinearOrder K]

/-- The pair `x` is below the pair `y` in both coordinates. -/
@[expose] def Below (x y : OmegaOne × K) : Prop := x.1 < y.1 ∧ x.2 < y.2

@[inherit_doc] local infix:50 " ≺ " => Below

theorem Below.trans {x y z : OmegaOne × K} (h : x ≺ y) (h' : y ≺ z) : x ≺ z :=
  ⟨h.1.trans h'.1, h.2.trans h'.2⟩

theorem Below.ne {x y : OmegaOne × K} (h : x ≺ y) : x ≠ y := fun he ↦ h.1.ne (he ▸ rfl)

theorem not_below_self (x : OmegaOne × K) : ¬ x ≺ x := fun h ↦ h.ne rfl

theorem Below.not_symm {x y : OmegaOne × K} (h : x ≺ y) : ¬ y ≺ x := fun h' ↦
  not_below_self _ (h.trans h')

/-- The pair `y` is the limit of a strictly increasing sequence in `c`. -/
@[expose] def IsLimit (c : Set (OmegaOne × K)) (y : OmegaOne × K) : Prop :=
  ∃ s : ℕ → OmegaOne × K, (∀ n, s n ∈ c) ∧ (∀ n, s n ≺ s (n + 1)) ∧
    IsLUB (range fun n ↦ (s n).1) y.1 ∧ IsLUB (range fun n ↦ (s n).2) y.2

section Limit

variable {c d : Set (OmegaOne × K)} {x y : OmegaOne × K} {s : ℕ → OmegaOne × K}

theorem IsLimit.mono (h : IsLimit c y) (hs : c ⊆ d) : IsLimit d y :=
  let ⟨s, h, h'⟩ := h
  ⟨s, fun n ↦ hs (h n), h'⟩

theorem below_of_lt (hs : ∀ n, s n ≺ s (n + 1)) {m n : ℕ} (h : m < n) : s m ≺ s n := by
  induction n, h using Nat.le_induction with
  | base => exact hs m
  | succ n _ ih => exact ih.trans (hs n)

theorem below_limit (hs : ∀ n, s n ≺ s (n + 1)) (h₁ : IsLUB (range fun n ↦ (s n).1) y.1)
    (h₂ : IsLUB (range fun n ↦ (s n).2) y.2) (n : ℕ) : s n ≺ y :=
  ⟨(hs n).1.trans_le (h₁.1 ⟨n + 1, rfl⟩), (hs n).2.trans_le (h₂.1 ⟨n + 1, rfl⟩)⟩

theorem IsLimit.fst (h : IsLimit c y) :
    ∃ s : ℕ → OmegaOne, StrictMono s ∧ IsLUB (range s) y.1 :=
  let ⟨s, _, hs, h, _⟩ := h
  ⟨fun n ↦ (s n).1, strictMono_nat_of_lt_succ fun n ↦ (hs n).1, h⟩

theorem IsLimit.snd (h : IsLimit c y) : ∃ s : ℕ → K, StrictMono s ∧ IsLUB (range s) y.2 :=
  let ⟨s, _, hs, _, h⟩ := h
  ⟨fun n ↦ (s n).2, strictMono_nat_of_lt_succ fun n ↦ (hs n).2, h⟩

/-- Below a limit there are members of the chain above any given pair below it. -/
theorem IsLimit.exists_above (h : IsLimit c y) (hx : x ≺ y) : ∃ z ∈ c, x ≺ z ∧ z ≺ y := by
  obtain ⟨s, hsc, hs, h₁, h₂⟩ := h
  obtain ⟨_, ⟨m, rfl⟩, hm⟩ := (lt_isLUB_iff h₁).mp hx.1
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (lt_isLUB_iff h₂).mp hx.2
  have hm' := below_of_lt hs (Nat.lt_succ_of_le (le_max_left m n))
  have hn' := below_of_lt hs (Nat.lt_succ_of_le (le_max_right m n))
  exact ⟨_, hsc _, ⟨hm.trans hm'.1, hn.trans hn'.2⟩, below_limit hs h₁ h₂ _⟩

/-- The limits of a chain are limits of the part above a member. -/
theorem IsLimit.of_forall (h : IsLimit c y) (hd : ∀ z ∈ c, z ≺ y → z ∈ d) : IsLimit d y :=
  let ⟨s, hsc, hs, h₁, h₂⟩ := h
  ⟨s, fun n ↦ hd _ (hsc n) (below_limit hs h₁ h₂ n), hs, h₁, h₂⟩

end Limit

/-! ### Codes and conditions -/

/-- Two counting functions, and a set of countable ordinals which prescribes the comparison. -/
structure Code (K : Type*) [LinearOrder K] where
  /-- The function for countable ordinals. -/
  cnt₁ : OmegaOne → OmegaOne → ℕ
  /-- The function for members of `K`. -/
  cnt₂ : K → K → ℕ
  /-- The first function counts. -/
  spec₁ : ∀ a, (∃ s : ℕ → OmegaOne, StrictMono s ∧ IsLUB (range s) a) →
    (∀ x y, x ≤ y → y < a → cnt₁ a x ≤ cnt₁ a y) ∧ ∀ n, ∃ x < a, n ≤ cnt₁ a x
  /-- The second function counts. -/
  spec₂ : ∀ a, (∃ s : ℕ → K, StrictMono s ∧ IsLUB (range s) a) →
    (∀ x y, x ≤ y → y < a → cnt₂ a x ≤ cnt₂ a y) ∧ ∀ n, ∃ x < a, n ≤ cnt₂ a x
  /-- The set which prescribes the comparison. -/
  bit : Set OmegaOne

variable (S : Code K)

/-- The comparison at the pair `x` for the limit `y` is as prescribed. -/
@[expose] def Code.Agree (y x : OmegaOne × K) : Prop :=
  S.cnt₁ y.1 x.1 < S.cnt₂ y.2 x.2 ↔ y.1 ∈ S.bit

/-- A chain obeys the code: near each of its limits the comparison is as prescribed. -/
@[expose] def Code.Obeys (c : Set (OmegaOne × K)) : Prop :=
  ∀ y ∈ c, IsLimit c y → ∃ x₀, x₀ ≺ y ∧ ∀ x ∈ c, x₀ ≺ x → x ≺ y → S.Agree y x

/-- Conditions: countable closed chains with a last point which obey the code. -/
structure Cond where
  /-- The set of pairs. -/
  carrier : Set (OmegaOne × K)
  /-- The last pair. -/
  top : OmegaOne × K
  /-- The last pair belongs to the chain. -/
  top_mem : top ∈ carrier
  /-- The last pair is above all others. -/
  le_top : ∀ x ∈ carrier, x = top ∨ x ≺ top
  /-- The chain is countable. -/
  countable : carrier.Countable
  /-- The set is a chain. -/
  chain : ∀ x ∈ carrier, ∀ y ∈ carrier, x = y ∨ x ≺ y ∨ y ≺ x
  /-- The chain is closed. -/
  closed : ∀ y, IsLimit carrier y → y ∈ carrier
  /-- The chain obeys the code. -/
  obeys : S.Obeys carrier

namespace Cond

variable {S} {p q r : Cond S} {x y : OmegaOne × K}

/-- The conditions are ordered by end-extension. -/
instance : Preorder (Cond S) where
  le p q := p.carrier ⊆ q.carrier ∧ ∀ x ∈ q.carrier, x ∉ p.carrier → p.top ≺ x
  le_refl p := ⟨subset_rfl, fun _ h h' ↦ (h' h).elim⟩
  le_trans p q r h h' := by
    refine ⟨h.1.trans h'.1, fun x hx hxp ↦ ?_⟩
    by_cases hxq : x ∈ q.carrier
    · exact h.2 x hxq hxp
    · rcases q.le_top _ (h.1 p.top_mem) with he | hl
      · exact he ▸ h'.2 x hx hxq
      · exact hl.trans (h'.2 x hx hxq)

theorem le_def : p ≤ q ↔ p.carrier ⊆ q.carrier ∧ ∀ x ∈ q.carrier, x ∉ p.carrier → p.top ≺ x :=
  Iff.rfl

theorem top_le (h : p ≤ q) : p.top = q.top ∨ p.top ≺ q.top := q.le_top _ (h.1 p.top_mem)

theorem notMem_of_below (h : p.top ≺ x) : x ∉ p.carrier := fun hx ↦ by
  rcases p.le_top x hx with rfl | h'
  exacts [not_below_self _ h, h.not_symm h']

/-- A condition with one more pair on top. -/
@[expose] def snoc (p : Cond S) (y : OmegaOne × K) (h : p.top ≺ y) : Cond S := by
  have hl {x} (hx : x ∈ p.carrier) : x ≺ y := by
    rcases p.le_top x hx with rfl | h'
    exacts [h, h'.trans h]
  have hlim {z} (hz : IsLimit (insert y p.carrier) z) : IsLimit p.carrier z := by
    obtain ⟨s, hsc, hs, h'⟩ := hz
    refine ⟨s, fun n ↦ (hsc n).resolve_left fun he ↦ ?_, hs, h'⟩
    have hn := he ▸ hs n
    rcases hsc (n + 1) with he' | hm
    · exact not_below_self _ (he' ▸ hn)
    · exact hn.not_symm (hl hm)
  have hnot : ¬ IsLimit p.carrier y := fun hy ↦ by
    obtain ⟨z, hz, h', -⟩ := hy.exists_above h
    exact notMem_of_below h' hz
  exact {
    carrier := insert y p.carrier
    top := y
    top_mem := .inl rfl
    le_top := fun x hx ↦ hx.imp_right hl
    countable := p.countable.insert y
    chain := by
      rintro x (rfl | hx) z (rfl | hz)
      · exact .inl rfl
      · exact .inr (.inr (hl hz))
      · exact .inr (.inl (hl hx))
      · exact p.chain x hx z hz
    closed := fun z hz ↦ .inr (p.closed z (hlim hz))
    obeys := fun z hz hz' ↦ by
      rcases hz with rfl | hz
      · exact (hnot (hlim hz')).elim
      · obtain ⟨x₀, hx₀, h'⟩ := p.obeys z hz (hlim hz')
        refine ⟨x₀, hx₀, fun x hx h₀ hxz ↦ ?_⟩
        rcases hx with rfl | hx
        · exact (hxz.not_symm (hl hz)).elim
        · exact h' x hx h₀ hxz }

theorem le_snoc (p : Cond S) (h : p.top ≺ y) : p ≤ p.snoc y h :=
  ⟨subset_insert _ _, fun _ hx hxp ↦ (hx.resolve_right hxp) ▸ h⟩

@[simp] theorem snoc_top (p : Cond S) (h : p.top ≺ y) : (p.snoc y h).top = y := rfl

/-- The condition with one pair. -/
@[expose] def single (S : Code K) (y : OmegaOne × K) : Cond S := by
  have hnot {z} : ¬ IsLimit {y} z := fun ⟨s, hsc, hs, _⟩ ↦ (hs 0).ne ((hsc 0).trans (hsc 1).symm)
  exact {
    carrier := {y}
    top := y
    top_mem := rfl
    le_top := fun x hx ↦ .inl hx
    countable := countable_singleton y
    chain := fun x hx z hz ↦ .inl (Eq.trans hx (Eq.symm hz))
    closed := fun z hz ↦ (hnot hz).elim
    obeys := fun z _ hz ↦ (hnot hz).elim }

end Cond

/-! ### Uncountable chains -/

/-- The set of countable ordinals which are closed under a function is closed and unbounded. -/
theorem exists_limit_closed {T : Set OmegaOne}
    (hT : ∀ C : Set OmegaOne, IsClosed C ∧ ¬ BddAbove C → (C ∩ T).Nonempty)
    (f : OmegaOne → OmegaOne) : ∃ a ∈ T, a ≠ ⊥ ∧ ∀ x < a, f x < a := by
  have hb (x : OmegaOne) : ∃ b, x < b ∧ ∀ y ≤ x, f y < b := by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ((OmegaOne.countable_Iic x).image f)
    obtain ⟨b', hb'⟩ := exists_gt (max x b)
    exact ⟨b', (le_max_left _ _).trans_lt hb', fun y hy ↦
      ((hb (mem_image_of_mem f hy)).trans (le_max_right _ _)).trans_lt hb'⟩
  choose g hg hgf using hb
  suffices hC : IsClosed {a : OmegaOne | a ≠ ⊥ ∧ ∀ x < a, f x < a} ∧
      ¬ BddAbove {a : OmegaOne | a ≠ ⊥ ∧ ∀ x < a, f x < a} by
    obtain ⟨a, ha, haT⟩ := hT _ hC
    exact ⟨a, haT, ha⟩
  constructor
  · have : {a : OmegaOne | a ≠ ⊥ ∧ ∀ x < a, f x < a}ᶜ = Iic ⊥ ∪ ⋃ x, Ioi x ∩ Iic (f x) := by
      ext a
      simp only [mem_compl_iff, mem_ofPred_eq, not_and_or, not_not, not_forall, not_lt, mem_union,
        mem_Iic, le_bot_iff, mem_iUnion, mem_inter_iff, mem_Ioi, exists_prop]
    rw [← isOpen_compl_iff, this]
    exact (OmegaOne.isOpen_Iic _).union (isOpen_iUnion fun x ↦ isOpen_Ioi.inter
      (OmegaOne.isOpen_Iic _))
  · refine not_bddAbove_iff.mpr fun b ↦ ?_
    let s (n : ℕ) : OmegaOne := g^[n] (g b)
    have hs (n) : s (n + 1) = g (s n) := Function.iterate_succ_apply' g n _
    obtain ⟨a, ha⟩ := exists_isLUB (OmegaOne.bddAbove_of_countable (countable_range s))
    have hba : b < a := (hg b).trans_le (ha.1 ⟨0, rfl⟩)
    refine ⟨a, ⟨(bot_le.trans_lt hba).ne', fun x hx ↦ ?_⟩, hba⟩
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (lt_isLUB_iff ha).mp hx
    exact (hgf _ x hn.le).trans_le (hs n ▸ ha.1 ⟨n + 1, rfl⟩)

/-- An uncountable closed chain with supremum `d` in the second coordinate. -/
structure IsLong (c : Set (OmegaOne × K)) (d : K) : Prop where
  /-- It is a chain. -/
  chain : ∀ x ∈ c, ∀ y ∈ c, x = y ∨ x ≺ y ∨ y ≺ x
  /-- It is closed. -/
  closed : ∀ y, IsLimit c y → y ∈ c
  /-- It is unbounded in the first coordinate. -/
  unbounded : ∀ a : OmegaOne, ∃ x ∈ c, a < x.1
  /-- Its supremum in the second coordinate. -/
  lub : IsLUB (Prod.snd '' c) d

namespace IsLong

variable {c c' : Set (OmegaOne × K)} {d : K}

theorem exists_above (h : IsLong c d) {y : OmegaOne × K} (hy : y.2 < d) : ∃ x ∈ c, y ≺ x := by
  obtain ⟨_, ⟨x, hx, rfl⟩, hyx⟩ := (lt_isLUB_iff h.lub).mp hy
  obtain ⟨z, hz, hyz⟩ := h.unbounded (max y.1 x.1)
  have hz' := max_lt_iff.mp hyz
  rcases h.chain x hx z hz with rfl | hl | hl
  · exact (hz'.2.false).elim
  · exact ⟨z, hz, hz'.1, hyx.trans hl.2⟩
  · exact (hz'.2.not_gt hl.1).elim

theorem snd_lt (h : IsLong c d) {x : OmegaOne × K} (hx : x ∈ c) : x.2 < d := by
  obtain ⟨z, hz, hxz⟩ := h.unbounded x.1
  rcases h.chain x hx z hz with rfl | hl | hl
  · exact (hxz.false).elim
  · exact hl.2.trans_le (h.lub.1 ⟨z, hz, rfl⟩)
  · exact (hxz.not_gt hl.1).elim

variable [WellFoundedLT K]

/-- Two chains with the same supremum have common points above each countable ordinal. -/
theorem exists_common_gt (h : IsLong c d) (h' : IsLong c' d) (a : OmegaOne) :
    ∃ y ∈ c ∩ c', a < y.1 := by
  obtain ⟨x₀, hx₀, hax⟩ := h.unbounded a
  have hstep (x : OmegaOne × K) : ∃ z, x ∈ c → z ∈ c ∧ x ≺ z ∧ ∃ w ∈ c', x ≺ w ∧ w ≺ z := by
    by_cases hx : x ∈ c
    · obtain ⟨w, hw, hxw⟩ := h'.exists_above (h.snd_lt hx)
      obtain ⟨z, hz, hwz⟩ := h.exists_above (h'.snd_lt hw)
      exact ⟨z, fun _ ↦ ⟨hz, hxw.trans hwz, w, hw, hxw, hwz⟩⟩
    · exact ⟨x, fun h ↦ (hx h).elim⟩
  choose f hf using hstep
  let s (n : ℕ) := f^[n] x₀
  have hs (n) : s (n + 1) = f (s n) := Function.iterate_succ_apply' f n _
  have hsc (n) : s n ∈ c := by
    induction n with
    | zero => exact hx₀
    | succ n ih => exact hs n ▸ (hf _ ih).1
  have hsb (n) : s n ≺ s (n + 1) := hs n ▸ (hf _ (hsc n)).2.1
  obtain ⟨y₁, h₁⟩ := exists_isLUB (OmegaOne.bddAbove_of_countable
    (countable_range fun n ↦ (s n).1))
  obtain ⟨y₂, h₂⟩ := exists_isLUB (s := range fun n ↦ (s n).2) ⟨d, by
    rintro _ ⟨n, rfl⟩
    exact (h.snd_lt (hsc n)).le⟩
  have hw (n) : ∃ w ∈ c', s n ≺ w ∧ w ≺ s (n + 1) := hs n ▸ (hf _ (hsc n)).2.2
  choose w hwc hw₁ hw₂ using hw
  have hsy := below_limit (y := (y₁, y₂)) hsb h₁ h₂
  refine ⟨(y₁, y₂), ⟨h.closed _ ⟨s, hsc, hsb, h₁, h₂⟩, h'.closed _ ⟨w, hwc,
    fun n ↦ (hw₂ n).trans (hw₁ _), ⟨?_, fun b hb ↦ h₁.2 ?_⟩, ⟨?_, fun b hb ↦ h₂.2 ?_⟩⟩⟩,
    hax.trans (hsy 0).1⟩
  · rintro _ ⟨n, rfl⟩
    exact ((hw₂ n).trans (hsy _)).1.le
  · rintro _ ⟨n, rfl⟩
    exact (hw₁ n).1.le.trans (hb ⟨n, rfl⟩)
  · rintro _ ⟨n, rfl⟩
    exact ((hw₂ n).trans (hsy _)).2.le
  · rintro _ ⟨n, rfl⟩
    exact (hw₁ n).2.le.trans (hb ⟨n, rfl⟩)

/-- **Common limits.** Two chains with the same supremum have a limit of common points whose first
coordinate lies in a given stationary set. -/
theorem exists_common_limit (h : IsLong c d) (h' : IsLong c' d) {T : Set OmegaOne}
    (hT : ∀ C : Set OmegaOne, IsClosed C ∧ ¬ BddAbove C → (C ∩ T).Nonempty) :
    ∃ y, y.1 ∈ T ∧ IsLimit (c ∩ c') y := by
  choose f hf hfa using h.exists_common_gt h'
  obtain ⟨a, haT, ha, hfa'⟩ := exists_limit_closed hT fun x ↦ (f x).1
  -- a sequence of common points with supremum `a`
  obtain ⟨e, he⟩ := (OmegaOne.countable_Iio a).exists_eq_range ⟨⊥, bot_lt_iff_ne_bot.mpr ha⟩
  let g (n : ℕ) (x : OmegaOne) : OmegaOne := (f (max x (e n))).1
  let t (n : ℕ) : OmegaOne := Nat.rec ⊥ g n
  have hen (n) : e n < a := he.symm.subset ⟨n, rfl⟩
  have hta (n) : t n < a := by
    induction n with
    | zero => exact bot_lt_iff_ne_bot.mpr ha
    | succ n ih => exact hfa' _ (max_lt ih (hen n))
  let s (n : ℕ) := f (max (t n) (e n))
  have hst (n) : (s n).1 = t (n + 1) := rfl
  have hsc (n) : s n ∈ c ∩ c' := hf _
  have hlt (n) : (s n).1 < (s (n + 1)).1 :=
    (le_max_left (t (n + 1)) (e (n + 1))).trans_lt (hfa _)
  have hsb (n) : s n ≺ s (n + 1) := by
    rcases h.chain _ (hsc n).1 _ (hsc (n + 1)).1 with he | hl | hl
    · exact ((hlt n).ne (congrArg Prod.fst he)).elim
    · exact hl
    · exact ((hlt n).not_gt hl.1).elim
  obtain ⟨y₂, h₂⟩ := exists_isLUB (s := range fun n ↦ (s n).2) ⟨d, by
    rintro _ ⟨n, rfl⟩
    exact (h.snd_lt (hsc n).1).le⟩
  refine ⟨(a, y₂), haT, s, hsc, hsb, ⟨?_, fun b hb ↦ ?_⟩, h₂⟩
  · rintro _ ⟨n, rfl⟩
    exact (hta (n + 1)).le
  · by_contra hba
    obtain ⟨n, rfl⟩ := he.subset (show b ∈ Iio a from not_le.mp hba)
    exact ((le_max_right (t n) (e n)).trans_lt (hfa _)).not_ge (hb ⟨n, rfl⟩)

end IsLong

/-- **Decoding.** If two uncountable closed chains with the same supremum obey two codes with the
same counting functions, then the sets of these codes agree at some point of each stationary set. -/
theorem Code.exists_agree [WellFoundedLT K] {S S' : Code K} (h₁ : S.cnt₁ = S'.cnt₁)
    (h₂ : S.cnt₂ = S'.cnt₂) {c c' : Set (OmegaOne × K)} {d : K} (h : IsLong c d)
    (h' : IsLong c' d) (ho : S.Obeys c) (ho' : S'.Obeys c') {T : Set OmegaOne}
    (hT : ∀ C : Set OmegaOne, IsClosed C ∧ ¬ BddAbove C → (C ∩ T).Nonempty) :
    ∃ a ∈ T, a ∈ S.bit ↔ a ∈ S'.bit := by
  obtain ⟨y, hyT, hy⟩ := h.exists_common_limit h' hT
  have hl := hy.mono inter_subset_left
  have hl' := hy.mono inter_subset_right
  obtain ⟨x, hx, hxy⟩ := ho y (h.closed y hl) hl
  obtain ⟨x', hx', hxy'⟩ := ho' y (h'.closed y hl') hl'
  obtain ⟨z, hz, hxz, hzy⟩ := hy.exists_above (x := (max x.1 x'.1, max x.2 x'.2))
    ⟨max_lt hx.1 hx'.1, max_lt hx.2 hx'.2⟩
  have ha := hxy z hz.1 ⟨(le_max_left _ _).trans_lt hxz.1, (le_max_left _ _).trans_lt hxz.2⟩ hzy
  have ha' := hxy' z hz.2 ⟨(le_max_right _ _).trans_lt hxz.1, (le_max_right _ _).trans_lt hxz.2⟩ hzy
  rw [Code.Agree, ← h₁, ← h₂] at ha'
  exact ⟨y.1, hyT, ha.symm.trans ha'⟩

end TopologyByExample.ReflectingChains
