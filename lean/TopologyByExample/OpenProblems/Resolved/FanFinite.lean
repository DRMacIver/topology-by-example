/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Fintype.Card
public import Mathlib.Tactic.Linarith

/-!
# Finite families of Cohen conditions with compatible members

A condition is a finite set of bits containing no bit together with its opposite. Suppose that
a decision `D r t v` about a condition `t` depends on a parameter `r`, and that every pair `r, t`
can be extended to a decision. Then `r` can be extended so that all conditions of a bounded
size are compatible with a decision of bounded size and a common value `v`. Iterating this
gives, for any `n` such decision problems, pairwise compatible decisions.
This is a version of the endowment lemma for Cohen forcing.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FanReflection

variable {β ρ V : Type*} [DecidableEq β]

/-- Bits in a set, with an operation exchanging opposite bits. -/
structure Bits (A : β → Prop) (neg : β → β) : Prop where
  /-- The set is closed under the exchange. -/
  closed : ∀ z, A z → A (neg z)
  /-- The exchange is an involution on the set. -/
  invol : ∀ z, A z → neg (neg z) = z
  /-- Opposite bits are different. -/
  ne : ∀ z, A z → neg z ≠ z

/-- A finite set of bits without opposite bits. -/
def Cond (A : β → Prop) (neg : β → β) (t : Finset β) : Prop :=
  (∀ z ∈ t, A z) ∧ ∀ z ∈ t, neg z ∉ t

/-- Every condition `t` of size at most `N` is compatible with a decision of size at most `s`
with value `v`. -/
def Reaches (A : β → Prop) (neg : β → β) (Q : Finset β → Prop) (N s : ℕ) : Prop :=
  ∀ t, Cond A neg t → t.card ≤ N → ∃ t', Cond A neg (t ∪ t') ∧ t'.card ≤ s ∧ Q t'

variable {A : β → Prop} {neg : β → β}

omit [DecidableEq β] in
theorem Cond.mono {t t' : Finset β} (h : Cond A neg t') (hs : t ⊆ t') : Cond A neg t :=
  ⟨fun z hz ↦ h.1 z (hs hz), fun z hz hn ↦ h.2 z (hs hz) (hs hn)⟩

omit [DecidableEq β] in
theorem cond_empty : Cond A neg (∅ : Finset β) := by simp [Cond]

theorem Cond.insert_neg (hb : Bits A neg) {u : Finset β} (h : Cond A neg u) {z : β} (hz : A z)
    (hu : z ∉ u) : Cond A neg (insert (neg z) u) := by
  refine ⟨fun w hw ↦ ?_, fun w hw hn ↦ ?_⟩
  · rcases Finset.mem_insert.mp hw with rfl | hw
    · exact hb.closed z hz
    · exact h.1 w hw
  · rcases Finset.mem_insert.mp hw with rfl | hw
    · rw [hb.invol z hz] at hn
      rcases Finset.mem_insert.mp hn with he | hn
      · exact hb.ne z hz he.symm
      · exact hu hn
    · rcases Finset.mem_insert.mp hn with he | hn
      · apply hu
        rwa [← hb.invol z hz, ← he, hb.invol w (h.1 w hw)]
      · exact h.2 w hw hn

/-- If a condition is not compatible with `t'`, it contains the opposite of a bit of `t'`. -/
theorem exists_neg_mem (hb : Bits A neg) {t t' : Finset β} (h : Cond A neg t)
    (h' : Cond A neg t') (hn : ¬Cond A neg (t ∪ t')) : ∃ z ∈ t', neg z ∈ t := by
  by_contra hc
  push Not at hc
  refine hn ⟨fun z hz ↦ (Finset.mem_union.mp hz).elim (h.1 z) (h'.1 z), fun z hz hz' ↦ ?_⟩
  rcases Finset.mem_union.mp hz with hz | hz <;> rcases Finset.mem_union.mp hz' with hz' | hz'
  · exact h.2 z hz hz'
  · exact hc _ hz' ((hb.invol z (h.1 z hz)).symm ▸ hz)
  · exact hc z hz hz'
  · exact h'.2 z hz hz'

variable [Preorder ρ] [SemilatticeSup V]

/-- A decision problem which is open and dense in the parameter and in the condition. -/
structure Decides (A : β → Prop) (neg : β → β) (D : ρ → Finset β → V → Prop) : Prop where
  /-- Decisions persist. -/
  mono : ∀ {r r' t v v'}, D r t v → r' ≤ r → v ≤ v' → D r' t v'
  /-- Every pair can be extended to a decision. -/
  dense : ∀ r t, Cond A neg t → ∃ r' ≤ r, ∃ t', t ⊆ t' ∧ Cond A neg t' ∧ ∃ v, D r' t' v

variable {D : ρ → Finset β → V → Prop}

private theorem reach_above (hb : Bits A neg) (hd : Decides A neg D) (N : ℕ) :
    ∀ (u : Finset β) (r : ρ), Cond A neg u → ∃ r' ≤ r, ∃ v s, ∀ t, Cond A neg t → u ⊆ t →
      (t \ u).card ≤ N → ∃ t', Cond A neg (t ∪ t') ∧ t'.card ≤ s ∧ D r' t' v := by
  induction N with
  | zero =>
    intro u r hu
    obtain ⟨r', hr, t', hut, ht', v, hv⟩ := hd.dense r u hu
    refine ⟨r', hr, v, t'.card, fun t _ hs hc ↦ ⟨t', ?_, le_rfl, hv⟩⟩
    have : t ⊆ u := by simpa using hc
    exact ht'.mono (Finset.union_subset (this.trans hut) subset_rfl)
  | succ N ih =>
    intro u r hu
    obtain ⟨r₀, hr, t₀, hut, ht₀, v₀, hv₀⟩ := hd.dense r u hu
    have key : ∀ T ⊆ t₀ \ u, ∃ r' ≤ r₀, ∃ v s, ∀ z ∈ T, ∀ t, Cond A neg t →
        insert (neg z) u ⊆ t → (t \ insert (neg z) u).card ≤ N →
          ∃ t', Cond A neg (t ∪ t') ∧ t'.card ≤ s ∧ D r' t' v := by
      intro T
      induction T using Finset.induction_on with
      | empty => exact fun _ ↦ ⟨r₀, le_rfl, v₀, 0, by simp⟩
      | insert z T _ hi =>
        intro hT
        obtain ⟨r₁, h₁, v₁, s₁, hs₁⟩ := hi ((Finset.subset_insert _ _).trans hT)
        have hz := Finset.mem_sdiff.mp (hT (Finset.mem_insert_self z T))
        obtain ⟨r₂, h₂, v₂, s₂, hs₂⟩ :=
          ih _ r₁ (hu.insert_neg hb (ht₀.1 z hz.1) hz.2)
        refine ⟨r₂, h₂.trans h₁, v₁ ⊔ v₂, max s₁ s₂, fun w hw t ht hs hc ↦ ?_⟩
        rcases Finset.mem_insert.mp hw with rfl | hw
        · obtain ⟨t', h, h', h''⟩ := hs₂ t ht hs hc
          exact ⟨t', h, h'.trans (le_max_right _ _), hd.mono h'' le_rfl le_sup_right⟩
        · obtain ⟨t', h, h', h''⟩ := hs₁ w hw t ht hs hc
          exact ⟨t', h, h'.trans (le_max_left _ _), hd.mono h'' h₂ le_sup_left⟩
    obtain ⟨r', hr', v, s, h⟩ := key _ subset_rfl
    refine ⟨r', hr'.trans hr, v₀ ⊔ v, max t₀.card s, fun t ht hs hc ↦ ?_⟩
    by_cases hcomp : Cond A neg (t ∪ t₀)
    · exact ⟨t₀, hcomp, le_max_left _ _, hd.mono hv₀ hr' le_sup_left⟩
    obtain ⟨z, hz, hzt⟩ := exists_neg_mem hb ht ht₀ hcomp
    have hzu : z ∉ u := fun hzu ↦ ht.2 z (hs hzu) hzt
    have hnu : neg z ∉ u := fun hn ↦ ht₀.2 z hz (hut hn)
    obtain ⟨t', h₁, h₂, h₃⟩ := h z (Finset.mem_sdiff.mpr ⟨hz, hzu⟩) t ht
      (Finset.insert_subset hzt hs) (by
        have : t \ insert (neg z) u ⊂ t \ u := by
          refine Finset.ssubset_iff_subset_ne.mpr ⟨Finset.sdiff_subset_sdiff subset_rfl
            (Finset.subset_insert _ _), fun he ↦ ?_⟩
          have := he.symm ▸ Finset.mem_sdiff.mpr ⟨hzt, hnu⟩
          exact (Finset.mem_sdiff.mp this).2 (Finset.mem_insert_self _ _)
        have := Finset.card_lt_card this
        omega)
    exact ⟨t', h₁, h₂.trans (le_max_right _ _), hd.mono h₃ le_rfl le_sup_right⟩

/-- After an extension of the parameter, decisions of bounded size with one value are
compatible with all conditions of a given size. -/
theorem exists_reaches (hb : Bits A neg) (hd : Decides A neg D) (N : ℕ) (r : ρ) :
    ∃ r' ≤ r, ∃ v s, Reaches A neg (fun t ↦ D r' t v) N s := by
  obtain ⟨r', hr, v, s, h⟩ := reach_above hb hd N ∅ r cond_empty
  exact ⟨r', hr, v, s, fun t ht hc ↦ h t ht (Finset.empty_subset t) (by simpa using hc)⟩

/-- A chain of `l` bounds, each controlling the conditions whose size is bounded in terms of the
preceding one by the function `g`. -/
def Chain (A : β → Prop) (neg : β → β) (Q : Finset β → Prop) (g : ℕ → ℕ) : ℕ → ℕ → Prop
  | 0, _ => True
  | l + 1, s => ∃ s', s ≤ s' ∧ Reaches A neg Q (g s) s' ∧ Chain A neg Q g l s'

theorem Reaches.mono {Q Q' : Finset β → Prop} (h : ∀ t, Q t → Q' t) {N s s' : ℕ}
    (hs : s ≤ s') (hr : Reaches A neg Q N s) : Reaches A neg Q' N s' := fun t ht hc ↦ by
  obtain ⟨t', h₁, h₂, h₃⟩ := hr t ht hc
  exact ⟨t', h₁, h₂.trans hs, h t' h₃⟩

theorem Chain.mono {Q Q' : Finset β → Prop} (h : ∀ t, Q t → Q' t) {g : ℕ → ℕ} {l : ℕ} :
    ∀ {s : ℕ}, Chain A neg Q g l s → Chain A neg Q' g l s := by
  induction l with
  | zero => exact fun _ ↦ trivial
  | succ l ih =>
    rintro s ⟨s', hs, hr, hc⟩
    exact ⟨s', hs, hr.mono h le_rfl, ih hc⟩

/-- Extend the parameter to obtain a chain of any length with one value. -/
theorem exists_chain (hb : Bits A neg) (hd : Decides A neg D) (g : ℕ → ℕ) (l : ℕ) :
    ∀ (s : ℕ) (r : ρ), ∃ r' ≤ r, ∃ v, Chain A neg (fun t ↦ D r' t v) g l s := by
  induction l with
  | zero =>
    intro s r
    obtain ⟨r', hr, _, _, _, v, _⟩ := hd.dense r ∅ cond_empty
    exact ⟨r', hr, v, trivial⟩
  | succ l ih =>
    intro s r
    obtain ⟨r₁, h₁, v₁, s₁, hs₁⟩ := exists_reaches hb hd (g s) r
    obtain ⟨r₂, h₂, v₂, hc⟩ := ih (max s s₁) r₁
    exact ⟨r₂, h₂.trans h₁, v₁ ⊔ v₂, max s s₁, le_max_left _ _,
      hs₁.mono (fun t ht ↦ hd.mono ht h₂ le_sup_left) (le_max_right _ _),
      hc.mono fun t ht ↦ hd.mono ht le_rfl le_sup_right⟩

/-- Read off the bounds of a chain as a sequence. -/
theorem Chain.sequence {Q : Finset β → Prop} {g : ℕ → ℕ} {l : ℕ} :
    ∀ {s : ℕ}, Chain A neg Q g l s → ∃ a : ℕ → ℕ, a 0 = s ∧ Monotone a ∧
      ∀ k < l, Reaches A neg Q (g (a k)) (a (k + 1)) := by
  induction l with
  | zero => exact fun {s} _ ↦ ⟨fun _ ↦ s, rfl, monotone_const, fun k hk ↦ by omega⟩
  | succ l ih =>
    rintro s ⟨s', hs, hr, hc⟩
    obtain ⟨a, ha, hm, h⟩ := ih hc
    refine ⟨fun k ↦ k.casesOn s a, rfl, monotone_nat_of_le_succ fun k ↦ ?_, fun k hk ↦ ?_⟩
    · cases k with
      | zero => exact hs.trans ha.ge
      | succ k => exact hm (Nat.le_succ k)
    · cases k with
      | zero => exact hr.mono (fun _ h ↦ h) ha.ge
      | succ k => exact h k (by omega)

/-- Finitely many decision problems with chains of bounds, as many as the length of the chains,
have a common condition containing a decision of each of them. -/
theorem exists_common {n : ℕ} {Q : Fin n → Finset β → Prop} {g : ℕ → ℕ} (hg : ∀ s, n * s ≤ g s)
    (h : ∀ i, Chain A neg (Q i) g n 0) :
    ∃ u, Cond A neg u ∧ ∀ i, ∃ t ⊆ u, Q i t := by
  choose a ha hm hr using fun i ↦ (h i).sequence
  suffices ∀ k ≤ n, ∃ (I : Finset (Fin n)) (u : Finset β), I.card = k ∧ Cond A neg u ∧
      (∀ i ∈ I, ∃ t ⊆ u, Q i t) ∧ ∀ j ∉ I, u.card ≤ k * a j k by
    obtain ⟨I, u, hI, hu, hQ, _⟩ := this n le_rfl
    have : I = Finset.univ := (Finset.card_eq_iff_eq_univ I).mp (by simpa using hI)
    exact ⟨u, hu, fun i ↦ hQ i (this ▸ Finset.mem_univ i)⟩
  intro k
  induction k with
  | zero => exact fun _ ↦ ⟨∅, ∅, rfl, cond_empty, by simp, by simp⟩
  | succ k ih =>
    intro hk
    obtain ⟨I, u, hI, hu, hQ, hc⟩ := ih (by omega)
    have hne : (Finset.univ \ I).Nonempty := by
      rw [← Finset.card_pos, Finset.card_sdiff_of_subset (Finset.subset_univ I),
        Finset.card_univ, Fintype.card_fin]
      omega
    obtain ⟨j, hj, hmin⟩ := Finset.exists_min_image _ (fun j ↦ a j (k + 1)) hne
    have hjI := (Finset.mem_sdiff.mp hj).2
    obtain ⟨t, htu, hts, htQ⟩ := hr j k (by omega) u hu
      ((hc j hjI).trans ((Nat.mul_le_mul_right _ (by omega)).trans (hg _)))
    refine ⟨insert j I, u ∪ t, by rw [Finset.card_insert_of_notMem hjI, hI], htu, ?_, ?_⟩
    · intro i hi
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact ⟨t, Finset.subset_union_right, htQ⟩
      · obtain ⟨t', h₁, h₂⟩ := hQ i hi
        exact ⟨t', h₁.trans Finset.subset_union_left, h₂⟩
    · intro i hi
      have hi' : i ∉ I := fun h ↦ hi (Finset.mem_insert_of_mem h)
      have h₁ := hc i hi'
      have h₂ := hmin i (Finset.mem_sdiff.mpr ⟨Finset.mem_univ i, hi'⟩)
      have h₃ := Nat.mul_le_mul_left k (hm i (Nat.le_succ k))
      calc (u ∪ t).card ≤ u.card + t.card := Finset.card_union_le _ _
        _ ≤ k * a i (k + 1) + a i (k + 1) := by
          exact Nat.add_le_add (h₁.trans h₃) (hts.trans h₂)
        _ = (k + 1) * a i (k + 1) := by rw [Nat.succ_mul]

end TopologyByExample.OpenProblems.Resolved.FanReflection
