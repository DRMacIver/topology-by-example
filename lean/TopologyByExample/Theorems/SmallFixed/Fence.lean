/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Cover relations and the fixed-point property

A minimal-to-maximal cover must be a bridge in a poset with the
fixed-point property. The proof uses alternating closures and a
rotation of a shortest fence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.SmallFixed

/-! ## Extremal sets in finite fixed-point cores

A nontrivial finite poset with the fixed-point property and no beat points
has two minima below each nonminimal point and dually two maxima above
each nonmaximal point. If there are exactly two minima, deleting them
preserves all three assumptions.
-/

section

open Set Function

variable (P : Type*) [PartialOrder P]

/-- Minimal points. -/
def mins : Set P := {x | IsMin x}

/-- Maximal points. -/
def maxes : Set P := {x | IsMax x}

/-- Points that are neither minimal nor maximal. -/
def body : Set P := {x | ¬ IsMin x ∧ ¬ IsMax x}

/-- A nontrivial beat-free poset with the fixed-point property. -/
structure Core : Prop where
  fp : OrderFixedPointProperty P
  bare : ∀ x : P, ¬ IsBeatPoint x
  big : Nontrivial P

variable {P} {x y : P}

/-- Minimal points below a given point. -/
def lower (x : P) := {y | IsMin y ∧ y ≤ x}

/-- Maximal points above a given point. -/
def higher (x : P) := {y | IsMax y ∧ x ≤ y}

theorem lower_sub (x : P) : lower x ⊆ mins P := fun _ h ↦ h.1

theorem higher_sub (x : P) : higher x ⊆ maxes P := fun _ h ↦ h.1

theorem cases_points (x : P) : IsMin x ∨ IsMax x ∨ x ∈ body P := by
  by_cases h : IsMin x
  · exact Or.inl h
  by_cases e : IsMax x
  · exact Or.inr (Or.inl e)
  exact Or.inr (Or.inr ⟨h, e⟩)

theorem body_of_between {z : P} (h : x < y) (k : y < z) : y ∈ body P :=
  ⟨not_isMin_of_lt h, not_isMax_of_lt k⟩

theorem dual_body_eq (P : Type*) [PartialOrder P] : body Pᵒᵈ = (body P : Set P) :=
  Set.ext fun _ ↦ and_comm

omit [PartialOrder P] in
theorem exists_move {s : Set P} (h : s.Nontrivial) :
    ∃ f : P → P, (∀ x, f x ∈ s) ∧ ∀ x, f x ≠ x := by
  choose f hf hn using h.exists_ne
  exact ⟨f, hf, hn⟩

theorem impossible (h : OrderFixedPointProperty P) (f : P → P)
    (hm : ∀ x y, x < y → f x ≤ f y) (hn : ∀ x, f x ≠ x) : False := by
  obtain ⟨x, hx⟩ := h f fun x y e ↦ e.eq_or_lt.elim (fun t ↦ (congrArg f t).le) (hm x y)
  exact hn x hx

namespace Core

variable (h : Core P)
include h

theorem dual : Core Pᵒᵈ where
  fp f hm := h.fp f fun x y e ↦ hm y x e
  bare x e := h.bare x e.symm
  big := h.big

theorem disjoint : Disjoint (mins P) (maxes P) := by
  classical
  have := h.big
  refine disjoint_left.mpr fun x hm ht ↦ ?_
  obtain ⟨y, hy⟩ := exists_ne x
  apply impossible h.fp (fun z ↦ if z = x then y else x)
  · intro a b hab
    have ha : a ≠ x := fun e ↦ (show IsMax x from ht).not_lt (e ▸ hab)
    have hb : b ≠ x := fun e ↦ (show IsMin x from hm).not_lt (e ▸ hab)
    simp only [ite_eq_right ha, ite_eq_right hb, le_refl]
  intro z
  split
  · exact hy.trans_eq (show z = x from by assumption).symm
  exact Ne.symm (by assumption)

theorem layers [Finite P] :
    (mins P).ncard + (maxes P).ncard + (body P).ncard = Nat.card P := by
  have hd : Disjoint (mins P ∪ maxes P) (body P) :=
    disjoint_left.mpr fun _ e k ↦ e.elim k.1 k.2
  have he : mins P ∪ maxes P ∪ body P = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    exact (or_assoc).mpr (cases_points x)
  rw [← ncard_union_eq h.disjoint, ← ncard_union_eq hd, he, ncard_univ]

theorem two_lower [Finite P] (hx : ¬ IsMin x) : (lower x).Nontrivial := by
  obtain ⟨y, hyx, hy, hmin⟩ := exists_minimal_le_of_wellFoundedLT (fun z ↦ ¬ IsMin z) x hx
  have H {z : P} (hz : z < y) : z ∈ lower x :=
    ⟨by_contra fun hn ↦ hz.not_ge (hmin hn hz.le), hz.le.trans hyx⟩
  obtain ⟨a, ha⟩ := not_isMin_iff.mp hy
  by_contra! hs
  exact h.bare y (.inl ⟨a, ha, fun z hz ↦ (hs (H hz) (H ha)).le⟩)

theorem two_higher [Finite P] (hx : ¬ IsMax x) : (higher x).Nontrivial :=
  h.dual.two_lower hx

theorem two_mins [Finite P] : (mins P).Nontrivial := by
  have := h.big
  obtain ⟨a⟩ := (inferInstance : Nonempty P)
  obtain ⟨x, -, hx⟩ := exists_maximal_ge_of_wellFoundedGT (fun _ : P ↦ True) a trivial
  have hm : IsMax x := fun _ e ↦ hx.2 trivial e
  exact (h.two_lower (fun e ↦ disjoint_left.mp h.disjoint e hm)).mono (lower_sub x)

theorem two_maxes [Finite P] : (maxes P).Nontrivial := h.dual.two_mins

theorem all_below [Finite P] (hl : (mins P).ncard = 2)
    (hx : IsMin x) (hy : ¬ IsMin y) : x ≤ y := by
  have he : lower y = mins P :=
    eq_of_subset_of_ncard_le (lower_sub y) (hl ▸ one_lt_ncard_iff_nontrivial.mpr (h.two_lower hy))
  exact (show x ∈ lower y from he.symm ▸ (show x ∈ mins P from hx)).2

/-- Removing a bottom two-point antichain preserves the hypotheses on a core. -/
theorem drop_mins [Finite P] (hl : (mins P).ncard = 2) : Core ↥((mins P)ᶜ : Set P) := by
  classical
  have hall {a : P} (ha : a ∈ mins P) (b : ↥((mins P)ᶜ : Set P)) : a ≤ b.val :=
    h.all_below hl ha b.property
  have hc : maxes P ⊆ (mins P)ᶜ := fun _ e k ↦ disjoint_left.mp h.disjoint k e
  refine ⟨?_, ?_, ?_⟩
  · intro f hf
    obtain ⟨g, hg, hn⟩ := exists_move h.two_mins
    let F (x : P) := if e : x ∈ (mins P)ᶜ then (f ⟨x, e⟩).val else g x
    have mono (x y : P) (e : x ≤ y) : F x ≤ F y := by
      dsimp only [F]
      split <;> rename_i hx
      · have hy : y ∈ (mins P)ᶜ := fun hy ↦ hx (IsMin.mono hy e)
        rw [dite_eq_left hy]
        exact hf ⟨x, hx⟩ ⟨y, hy⟩ e
      split <;> rename_i hy
      · exact hall (hg x) _
      have hy' : IsMin y := not_not.mp hy
      rw [hy'.eq_of_le e]
    obtain ⟨x, ex⟩ := h.fp F mono
    dsimp only [F] at ex
    split at ex
    · exact ⟨⟨x, by assumption⟩, Subtype.ext ex⟩
    exact (hn x ex).elim
  · rintro x (⟨y, hy, hgreat⟩ | ⟨y, hy, hleast⟩)
    · apply h.bare x.val
      refine .inl ⟨y.val, hy, fun z hz ↦ ?_⟩
      by_cases e : z ∈ mins P
      · exact hall e y
      exact hgreat ⟨z, e⟩ hz
    apply h.bare x.val
    refine .inr ⟨y.val, hy, fun z hz ↦ ?_⟩
    exact hleast ⟨z, not_isMin_of_lt hz⟩ hz
  obtain ⟨x, hx, y, hy, hn⟩ := h.two_maxes
  exact ⟨⟨⟨x, hc hx⟩, ⟨y, hc hy⟩, fun e ↦ hn (congrArg Subtype.val e)⟩⟩

end Core

end

/-! ## Extremal cover relations are bridges

Deleting a single cover relation from a minimum to a maximum separates
its endpoints in a poset with the fixed-point property. Otherwise a
shortest fence between them closes up to a crown. Its distance layers
retract onto the crown, on which rotation through two steps is free.
-/

section

open Set Function

variable {P : Type*} [PartialOrder P] {a b x y z : P}

/-- A cover relation from a minimal to a maximal element. -/
structure Gap (a b : P) : Prop where
  left : IsMin a
  right : IsMax b
  lt : a < b
  gap : ∀ x, a < x → x < b → False

theorem Gap.dual (h : Gap a b) : Gap (P := Pᵒᵈ) b a :=
  ⟨h.right, h.left, h.lt, fun x hx hy ↦ h.gap x hy hx⟩

namespace Gap

/-- The order left after removing the given comparison. -/
def rel (a b x y : P) := x ≤ y ∧ ¬ (x = a ∧ y = b)

/-- One more step in a fence starting upwards. -/
def step (R : P → P → Prop) (i : ℕ) (x y : P) : Prop :=
  if i % 2 = 0 then R x y else R y x

/-- The points reached in at most the indicated number of steps. -/
def reach (a b : P) : ℕ → Set P
  | 0 => {a}
  | n + 1 => {y | ∃ x ∈ reach a b n, step (rel a b) n x y}

variable {i j k : ℕ}

theorem succ_iff : y ∈ reach a b (i + 1) ↔
    ∃ x ∈ reach a b i, step (rel a b) i x y := Iff.rfl

theorem zero_iff : x ∈ reach a b 0 ↔ x = a := Iff.rfl

variable (h : Gap a b)

include h in
theorem trans (e : rel a b x y) (f : rel a b y z) : rel a b x z := by
  refine ⟨e.1.trans f.1, ?_⟩
  rintro ⟨rfl, rfl⟩
  exact h.gap _ (e.1.lt_of_ne fun he ↦ f.2 ⟨he.symm, rfl⟩)
    (f.1.lt_of_ne fun he ↦ e.2 ⟨rfl, he⟩)

include h in
theorem mono : Monotone (reach a b) := by
  apply monotone_nat_of_le_succ
  intro n x hx
  have e : rel a b x x := ⟨le_rfl, fun t ↦ h.lt.ne (t.1.symm.trans t.2)⟩
  exact succ_iff.mpr ⟨x, hx, by unfold step; split <;> exact e⟩

include h in
theorem closed (hx : x ∈ reach a b i) (e : step (rel a b) (i + 1) x y) :
    y ∈ reach a b i := by
  cases i with
  | zero =>
    have he : rel a b y x := e
    rw [zero_iff, h.left.eq_of_le (he.1.trans (zero_iff.mp hx).le)]
  | succ n =>
    obtain ⟨z, hz, k⟩ := succ_iff.mp hx
    refine succ_iff.mpr ⟨z, hz, ?_⟩
    unfold step at e k ⊢
    by_cases hn : n % 2 = 0
    · rw [ite_eq_left (by omega)] at e
      rw [ite_eq_left hn] at k ⊢
      exact h.trans k e
    rw [ite_eq_right (by omega)] at e
    rw [ite_eq_right hn] at k ⊢
    exact h.trans e k

include h in
theorem neighbor (hx : x ∈ reach a b i) (e : rel a b x y ∨ rel a b y x) :
    y ∈ reach a b (i + 1) := by
  have aux (he : step (rel a b) i x y) : y ∈ reach a b (i + 1) := succ_iff.mpr ⟨x, hx, he⟩
  have aux' (he : step (rel a b) (i + 1) x y) : y ∈ reach a b (i + 1) :=
    h.mono i.le_succ (h.closed hx he)
  by_cases hi : i % 2 = 0
  · exact e.elim (fun k ↦ aux (by rwa [step, ite_eq_left hi]))
      fun k ↦ aux' (by rwa [step, ite_eq_right (by omega)])
  exact e.elim (fun k ↦ aux' (by rwa [step, ite_eq_left (by omega)]))
    fun k ↦ aux (by rwa [step, ite_eq_right hi])

theorem trace (hx : x ∈ reach a b k) :
    ∃ p : ℕ → P, p 0 = a ∧ p k = x ∧ ∀ i < k, step (rel a b) i (p i) (p (i + 1)) := by
  induction k generalizing x with
  | zero => exact ⟨fun _ ↦ x, zero_iff.mp hx, rfl, by simp⟩
  | succ k ih =>
    obtain ⟨y, hy, he⟩ := succ_iff.mp hx
    obtain ⟨p, hp, hpy, hs⟩ := ih hy
    refine ⟨fun i ↦ if i ≤ k then p i else x, by simp [hp], by simp, fun i hi ↦ ?_⟩
    dsimp only
    rw [ite_eq_left (by omega)]
    rcases (show i ≤ k by omega).eq_or_lt with rfl | hl
    · rw [ite_eq_right (by omega), hpy]
      exact he
    rw [ite_eq_left (by omega)]
    exact hs i hl

theorem trace_mem {p : ℕ → P} (hp : p 0 = a)
    (hs : ∀ i < k, step (rel a b) i (p i) (p (i + 1))) (hi : i ≤ k) :
    p i ∈ reach a b i := by
  induction i with
  | zero => exact zero_iff.mpr hp
  | succ i ih => exact succ_iff.mpr ⟨p i, ih (by omega), hs i hi⟩

include h in
theorem trace_minimal {p : ℕ → P} (he : p k = b)
    (hs : ∀ i < k, step (rel a b) i (p i) (p (i + 1)))
    (hk : ∀ i < k, b ∉ reach a b i) (hi : i ≤ k) (hj : j < i) :
    p i ∉ reach a b j := by
  intro hx
  have prop (l : ℕ) (hl : i + l ≤ k) : p (i + l) ∈ reach a b (j + l) := by
    induction l with
    | zero => exact hx
    | succ l ih =>
      apply h.neighbor (ih (by omega))
      have e := hs (i + l) (by omega)
      unfold step at e
      split at e
      · exact Or.inl e
      exact Or.inr e
  have hc := prop (k - i) (by omega)
  rw [Nat.add_sub_of_le hi, he] at hc
  exact hk _ (by omega) hc

end Gap

namespace Gap

variable {i j k : ℕ}

/-- First entry time, with all ranks past the end replaced by the final rank. -/
structure Ranks (a b : P) (k : ℕ) (r : P → ℕ) : Prop where
  bound : ∀ x, r x ≤ k
  mem : ∀ x, r x < k → x ∈ reach a b (r x)
  first : ∀ x i, x ∈ reach a b i → r x ≤ i

theorem ranks (a b : P) (k : ℕ) : ∃ r, Ranks a b k r := by
  classical
  have e (x : P) : ∃ i, i = k ∨ x ∈ reach a b i := ⟨k, Or.inl rfl⟩
  refine ⟨fun x ↦ Nat.find (e x), fun x ↦ Nat.find_min' (e x) (Or.inl rfl), ?_, ?_⟩
  · exact fun x hx ↦ (Nat.find_spec (e x)).resolve_left hx.ne
  exact fun x i hx ↦ Nat.find_min' (e x) (Or.inr hx)

variable {r : P → ℕ}

theorem Ranks.trace_eq (s : Ranks a b k r) (h : Gap a b)
    {p : ℕ → P} (hp : p 0 = a) (he : p k = b)
    (hs : ∀ i < k, step (rel a b) i (p i) (p (i + 1)))
    (hk : ∀ i < k, b ∉ reach a b i) (hi : i ≤ k) : r (p i) = i := by
  have hle := s.first (p i) i (trace_mem hp hs hi)
  exact hle.eq_of_not_lt fun hl ↦ h.trace_minimal he hs hk hi hl (s.mem _ (hl.trans_le hi))

theorem Ranks.next (s : Ranks a b k r) (h : Gap a b)
    (e : rel a b x y ∨ rel a b y x) (hr : r x < r y) :
    r y = r x + 1 ∧ step (rel a b) (r x) x y := by
  have hx := s.mem x (hr.trans_le (s.bound y))
  have he := s.first y _ (h.neighbor hx e)
  refine ⟨by omega, ?_⟩
  have hn : ¬ step (rel a b) (r x + 1) x y :=
    fun bad ↦ hr.not_ge (s.first y _ (h.closed hx bad))
  unfold step at hn ⊢
  by_cases hz : r x % 2 = 0
  · rw [ite_eq_right (by omega)] at hn
    rw [ite_eq_left hz]
    exact e.resolve_right hn
  rw [ite_eq_left (by omega)] at hn
  rw [ite_eq_right hz]
  exact e.resolve_left hn

/-- Rotation through two vertices on the closed fence. -/
def rotate (k i : ℕ) := if i + 2 ≤ k then i + 2 else i + 2 - (k + 1)

theorem rotated_step (hl : 3 ≤ k) (ho : k % 2 = 1) (p : ℕ → P)
    (hp : p 0 ≤ p k) (hs : ∀ i < k, step (· ≤ ·) i (p i) (p (i + 1))) (hi : i < k) :
    step (· ≤ ·) i (p (rotate k i)) (p (rotate k (i + 1))) := by
  rcases lt_trichotomy (i + 2) k with e|e|e
  · have aux := hs (i + 2) e
    rw [rotate, rotate, ite_eq_left e.le, ite_eq_left (by omega), step,
      ← show (i + 2) % 2 = i % 2 by omega]
    exact aux
  · rw [rotate, rotate, ite_eq_left e.le, ite_eq_right (by omega), step, ite_eq_right (by omega),
      show i + 1 + 2 - (k + 1) = 0 by omega, e]
    exact hp
  rw [rotate, rotate, ite_eq_right e.not_ge, ite_eq_right (by omega), step,
    ite_eq_left (by omega), show i + 2 - (k + 1) = 0 by omega,
    show i + 1 + 2 - (k + 1) = 1 by omega]
  exact hs 0 (by omega)

variable (h : Gap a b)

include h in
theorem odd (hb : b ∈ reach a b k) (hk : ∀ i < k, b ∉ reach a b i) :
    3 ≤ k ∧ k % 2 = 1 := by
  cases k with
  | zero => exact (h.lt.ne (zero_iff.mp hb).symm).elim
  | succ k =>
    obtain ⟨x, hx, e⟩ := succ_iff.mp hb
    have even : k % 2 = 0 := by
      by_contra hn
      rw [step, ite_eq_right hn] at e
      exact hk k k.lt_succ_self (h.right.eq_of_ge e.1 ▸ hx)
    have hn : k ≠ 0 := by
      rintro rfl
      exact (show rel a b x b from e).2 ⟨zero_iff.mp hx, rfl⟩
    omega

include h in
theorem not_reached (hf : OrderFixedPointProperty P) (k : ℕ) : b ∉ reach a b k := by
  classical
  intro hreach
  have ex : ∃ k, b ∈ reach a b k := ⟨k, hreach⟩
  obtain ⟨n, hb, hk⟩ : ∃ n, b ∈ reach a b n ∧ ∀ i < n, b ∉ reach a b i :=
    ⟨Nat.find ex, Nat.find_spec ex, fun _ hi ↦ Nat.find_min ex hi⟩
  obtain ⟨hl, ho⟩ := h.odd hb hk
  obtain ⟨p, hp, he, hs⟩ := trace hb
  obtain ⟨r, s⟩ := ranks a b n
  have hr := fun i hi ↦ s.trace_eq h hp he hs hk (i := i) hi
  have ord (i : ℕ) (hi : i < n) : step (· ≤ ·) i (p i) (p (i + 1)) := by
    have e := hs i hi
    unfold step at e ⊢
    split at e <;> rename_i hi'
    · rw [ite_eq_left hi']
      exact e.1
    rw [ite_eq_right hi']
    exact e.1
  have ord' {i} (hi : i < n) := rotated_step hl ho p (hp.le.trans (h.lt.le.trans he.ge)) ord hi
  let f (x : P) := p (rotate n (r x))
  apply impossible hf f
  · intro x y e
    dsimp only [f]
    by_cases exy : x = a ∧ y = b
    · have ea : r a = 0 := hp ▸ hr 0 (by omega)
      have eb : r b = n := he ▸ hr n le_rfl
      rw [exy.1, exy.2, ea, eb, rotate, rotate, ite_eq_left (by omega),
        ite_eq_right (by omega), show n + 2 - (n + 1) = 1 by omega]
      exact ord 1 (by omega)
    have relxy : rel a b x y := ⟨e.le, exy⟩
    rcases lt_trichotomy (r x) (r y) with hxy|hxy|hxy
    · obtain ⟨hnext, hdir⟩ := s.next h (Or.inl relxy) hxy
      have hs' := ord' (hxy.trans_le (s.bound y))
      rw [hnext]
      unfold step at hdir hs'
      split at hdir <;> rename_i hz
      · rwa [ite_eq_left hz] at hs'
      exact (e.not_ge hdir.1).elim
    · rw [hxy]
    obtain ⟨hnext, hdir⟩ := s.next h (Or.inr relxy) hxy
    have hs' := ord' (hxy.trans_le (s.bound x))
    rw [hnext]
    unfold step at hdir hs'
    split at hdir <;> rename_i hz
    · exact (e.not_ge hdir.1).elim
    rwa [ite_eq_right hz] at hs'
  intro x hx
  have hbound : rotate n (r x) ≤ n := by unfold rotate; split <;> have := s.bound x <;> omega
  have e := hr _ hbound
  change r (f x) = _ at e
  rw [hx] at e
  unfold rotate at e
  split at e <;> omega

include h in
/-- A single extremal cover is the only comparison across some nontrivial partition. -/
theorem separates (hf : OrderFixedPointProperty P) :
    ∃ C : Set P, a ∈ C ∧ b ∉ C ∧
      ∀ x y, x ≤ y → ¬ (x = a ∧ y = b) → (x ∈ C ↔ y ∈ C) := by
  refine ⟨⋃ n, reach a b n, mem_iUnion.mpr ⟨0, zero_iff.mpr rfl⟩, ?_, ?_⟩
  · intro hb
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    exact h.not_reached hf n hn
  intro x y he hn
  constructor
  · intro hx
    obtain ⟨n, hx⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n + 1, h.neighbor hx (Or.inl ⟨he, hn⟩)⟩
  intro hy
  obtain ⟨n, hy⟩ := mem_iUnion.mp hy
  exact mem_iUnion.mpr ⟨n + 1, h.neighbor hy (Or.inr ⟨he, hn⟩)⟩

end Gap

end

end TopologyByExample.FinitePoset.SmallFixed
