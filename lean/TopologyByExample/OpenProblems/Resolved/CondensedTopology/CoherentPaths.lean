/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.CoherentDecode

/-!
# Coding paths through ladders

This is a version of the minimal-pair argument in
[Rinot’s exposition](https://blog.assafrinot.com/?p=2073) of Shelah’s
failure of ladder uniformization. Here a code records successive observations
on a tree of countable branching. The first argument strictly decreases along
every branch above the minimum. Well-founded induction can therefore replace
the choice of a minimal pair of generated structures.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Order

namespace TopologyByExample.OpenProblems.CondensedTopology.Ladders

private theorem children (a : K) (ha : ¬Tall a) (hne : ∃ x, x < a) :
    ∃ f : ℕ → K, Summit f a := by
  obtain ⟨B, hc, hB⟩ := exists_cof_eq (α := Iio a)
  have hcnt : B.Countable := le_aleph0_iff_set_countable.mp (hB.trans_le (le_of_not_gt ha))
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy, _⟩ := hc ⟨x, hx⟩
  obtain ⟨g, hg⟩ := hcnt.exists_eq_range ⟨y, hy⟩
  refine ⟨fun n ↦ (g n).val, fun n ↦ (g n).property, fun t ht ↦ ?_⟩
  obtain ⟨z, hz, htz⟩ := hc ⟨t, ht⟩
  obtain ⟨n, rfl⟩ := show z ∈ range g from hg ▸ hz
  exact ⟨n, htz⟩

private theorem exists_branch :
    ∃ (h : T → T) (b : K → T → ℕ → K), (∀ i, Lim (h i) ∧ i < h i) ∧
      (∀ a i, (∃ x, x < a) → ∀ n, b a i n < a) ∧
      (∀ a i, (∃ x, x < a) → ¬Tall a → Summit (b a i) a) ∧
      (∀ i, ∀ t < h i, ∃ n, ∀ a, Tall a → b a i n = c a t) := by
  classical
  choose h hl hh _ using lim_closed id
  have e (i : T) : ∃ g : ℕ → T, Iio (h i) = range g :=
    ((smallT _).mono Iio_subset_Iic_self).exists_eq_range (hl i).1
  choose g hg using e
  have pick (a : K) (i : T) : ∃ f : ℕ → K,
      ((∃ x, x < a) → ∀ n, f n < a) ∧
      ((∃ x, x < a) → ¬Tall a → Summit f a) ∧
      (Tall a → ∀ n, f n = c a (g i n)) := by
    by_cases ha : Tall a
    · exact ⟨fun n ↦ c a (g i n), fun _ n ↦ (ladder ha).2.1 _,
        fun _ hn ↦ (hn ha).elim, fun _ _ ↦ rfl⟩
    by_cases hne : ∃ x, x < a
    · obtain ⟨f, hf⟩ := children a ha hne
      exact ⟨f, fun _ ↦ hf.1, fun _ _ ↦ hf, fun h ↦ (ha h).elim⟩
    exact ⟨fun _ ↦ a, fun h ↦ (hne h).elim, fun h ↦ (hne h).elim, fun h ↦ (ha h).elim⟩
  choose b hb hs ht using pick
  refine ⟨h, b, fun i ↦ ⟨hl i, hh i⟩, hb, hs, fun i t hx ↦ ?_⟩
  obtain ⟨n, rfl⟩ := show t ∈ range (g i) from hg i ▸ hx
  exact ⟨n, fun a ha ↦ ht a i ha n⟩

/-- A sequence of arrays of reals, with a corresponding sequence of readers.
The observations in one round are encoded in the following round. -/
structure PathCodes where
  /-- Height of the initial part of the ladder seen by a code. -/
  height : T → T
  /-- The height is a limit strictly above the input. -/
  higher : ∀ i, Lim (height i) ∧ i < height i
  /-- Countably many edges leaving a vertex. -/
  branch : K → T → ℕ → K
  /-- Every edge from a nonminimal point descends. -/
  descends : ∀ a i, (∃ x, x < a) → ∀ n, branch a i n < a
  /-- At short points all predecessors are dominated. -/
  short : ∀ a i, (∃ x, x < a) → ¬Tall a → Summit (branch a i) a
  /-- At tall points every ladder entry below the height occurs. -/
  long : ∀ i, ∀ t < height i, ∃ n, ∀ a, Tall a → branch a i n = c a t
  /-- The successive codes. -/
  code : ℕ → K → T → Bits
  /-- Readers of the codes. -/
  g : ℕ → K → K → Fin 2
  /-- Decoding rule along a shared ladder. -/
  reads : ∀ n, Reads (code n) (g n)
  /-- Equal initial codes record the same cofinality tests. -/
  flags : ∀ a b i, code 0 a i = code 0 b i →
    (Tall a ↔ Tall b) ∧ ((∃ x, x < a) ↔ (∃ x, x < b))
  /-- Equal later codes imply equal preceding codes on the children and equal observations. -/
  next : ∀ a b i n, code (n+1) a i = code (n+1) b i → ∀ k,
    code n (branch a i k) i = code n (branch b i k) i ∧
      g n a (branch a i k) = g n b (branch b i k)

private theorem tags (P Q : Prop) [Decidable P] [Decidable Q]
    (h : (if P then 1 else 0 : Fin 2) = if Q then 1 else 0) : P ↔ Q := by
  by_cases hp : P <;> by_cases hq : Q <;> simp_all

/-- Countable recursion using readers supplied by vanishing. -/
theorem pathCodes (hv : Vanishes (Fin 2)) : Nonempty PathCodes := by
  classical
  obtain ⟨h, b, hh, hb, hs, ht⟩ := exists_branch
  choose r hr using reading hv
  let first (a : K) (_ : T) (n : ℕ) : Fin 2 :=
    if n = 0 then (if Tall a then 1 else 0) else (if ∃ x, x < a then 1 else 0)
  let step (p : K → T → Bits) (a : K) (i : T) (m : ℕ) :=
    match Nat.unpair m with
    | (k, 0) => r p a (b a i k)
    | (k, j+1) => p (b a i k) i j
  let code : ℕ → K → T → Bits := Nat.rec first fun _ ↦ step
  refine ⟨h, hh, b, hb, hs, ht, code, fun n ↦ r (code n), fun n ↦ hr _, ?_, ?_⟩
  · intro a a' i he
    change first a i = first a' i at he
    have h₀ := congrFun he 0
    have h₁ := congrFun he 1
    simp only [first, ite_true, Nat.one_ne_zero, ite_false] at h₀ h₁
    exact ⟨tags _ _ h₀, tags _ _ h₁⟩
  · intro a a' i n he k
    change step (code n) a i = step (code n) a' i at he
    constructor
    · funext j
      simpa [step] using congrFun he (Nat.pair k (j+1))
    · simpa [step] using congrFun he (Nat.pair k 0)

/-- A set of witnesses closed under decoding at limits cannot stop below ω₁. -/
private theorem unbounded {P : T → Prop} {Q : T → Prop} {h : T → T}
    (hh : ∀ i, Lim (h i) ∧ i < h i) (hex : ∃ i, P i)
    (h₁ : ∀ i, P i → ∀ t < h i, Q t)
    (h₂ : ∀ i, Lim i → (∀ t < i, Q t) → P i) : ∀ t, Q t := by
  intro t
  by_contra hn
  let A := {i | P i}
  let f (i : A) := h i
  obtain ⟨u, hu⟩ := exists_gt t
  obtain ⟨a, ha⟩ := summit f ⟨u, fun i ↦ lt_of_le_of_lt
    (le_of_not_gt fun hi ↦ hn (h₁ _ i.property t hi)) hu⟩
  have hq (x : T) (hx : x < a) : Q x := by
    obtain ⟨i, hi⟩ := ha.2 x hx
    have hp := h₂ _ (hh i).1 (h₁ _ i.property)
    exact h₁ _ hp x (hi.trans_lt (hh (h i)).2)
  obtain ⟨i, hi⟩ := hex
  have hl : Lim a := by
    refine ⟨⟨_, ha.1 ⟨i, hi⟩⟩, fun x hx ↦ ?_⟩
    obtain ⟨j, hj⟩ := ha.2 x hx
    have hp := h₂ _ (hh j).1 (h₁ _ j.property)
    exact ⟨_, ha.1 ⟨h j, hp⟩, hj.trans_lt (hh (h j)).2⟩
  exact ((hh a).2).not_ge (ha.1 ⟨a, h₂ a hl hq⟩).le

/-- Equality of all codes at a single input determines the whole vertex. -/
theorem PathCodes.unique (p : PathCodes) (a : K) :
    ∀ b i, (∀ n, p.code n a i = p.code n b i) → a = b := by
  refine wellFounded_lt.induction
    (C := fun a ↦ ∀ b i, (∀ n, p.code n a i = p.code n b i) → a = b)
    a fun a ih b i he ↦ ?_
  obtain ⟨hs, hn⟩ := p.flags a b i (he 0)
  by_cases hne : ∃ x, x < a
  swap
  · exact le_antisymm (le_of_not_gt fun hb ↦ hne ⟨b, hb⟩)
      (le_of_not_gt fun ha ↦ (hn.not.mp hne) ⟨a, ha⟩)
  let P (j : T) := ∀ n, p.code n a j = p.code n b j
  have child (j : T) (hj : P j) (k : ℕ) : p.branch a j k = p.branch b j k :=
    ih _ (p.descends _ _ hne k) _ j fun n ↦ (p.next a b j n (hj (n+1)) k).1
  by_cases ha : Tall a
  swap
  · have h₁ := p.short _ i hne ha
    have h₂ := p.short _ i (hn.mp hne) (hs.not.mp ha)
    exact le_antisymm (h₁.le fun k ↦ (child i he k).trans_lt (h₂.1 k))
      (h₂.le fun k ↦ (child i he k).symm.trans_lt (h₁.1 k))
  have hb := hs.mp ha
  let Q (t : T) := c a t = c b t ∧ ∀ n, p.g n a (c a t) = p.g n b (c b t)
  have h₁ (j : T) (hj : P j) (t : T) (ht : t < p.height j) : Q t := by
    obtain ⟨k, hk⟩ := p.long j t ht
    unfold Q
    rw [← hk a ha, ← hk b hb]
    exact ⟨child j hj k, fun n ↦ (p.next a b j n (hj (n+1)) k).2⟩
  have h₂ (j : T) (hj : Lim j) (h : ∀ t < j, Q t) : P j :=
    fun n ↦ p.reads n a ha b hb j hj fun t ht ↦ ⟨(h t ht).1, (h t ht).2 n⟩
  have h := unbounded p.higher ⟨i, he⟩ h₁ h₂
  exact le_antisymm ((ladder ha).2.le fun t ↦ (h t).1.trans_lt ((ladder hb).2.1 t))
    ((ladder hb).2.le fun t ↦ (h t).1.symm.trans_lt ((ladder ha).2.1 t))

/-- In particular, vanishing implies the failure of the continuum hypothesis.
The injection itself is used for the next construction. -/
theorem many_reals (hv : Vanishes (Fin 2)) : Nonempty (K ↪ Bits) := by
  obtain ⟨p⟩ := pathCodes hv
  let i := Classical.arbitrary T
  let f (a : K) (m : ℕ) := p.code (Nat.unpair m).1 a i (Nat.unpair m).2
  refine ⟨⟨f, fun a b h ↦ p.unique a b i fun n ↦ ?_⟩⟩
  funext k
  simpa [f] using congrFun h (Nat.pair n k)

end TopologyByExample.OpenProblems.CondensedTopology.Ladders
