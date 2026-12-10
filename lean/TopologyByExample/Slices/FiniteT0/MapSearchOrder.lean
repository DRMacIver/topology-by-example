/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.MapSearch
public import TopologyByExample.Slices.FiniteT0.Symmetry

/-!
# Map properties of finite posets from search certificates

Let `α` be a partial order identified with the relation read from the blocks of a
`MapSearch.Problem` by an equivalence `e : α ≃ Fin P.n` (`IsModel`). This file turns checked
certificates into the order-theoretic map properties of `Slices/FiniteT0/Maps.lean`.

* The fixed-point property: a monotone self-map `φ` with `a ≤ φ a` or `φ a ≤ a` has a fixed
  point (iterate), so a fixed-point-free monotone map sends every point to an incomparable
  one. A certificate from the state of incomparable points (`incomparableState`), with no
  accepted maps, proves `OrderFixedPointProperty α`.
* Automorphisms: an order automorphism preserves the numbers of points below and above each
  point, so it lies in `degreeState`. A strict certificate from that state shows every
  automorphism is one of the accepted maps, given as lists of images. Rigidity, commutation
  and the fixed-point property for automorphisms then reduce to finite checks on the accepted
  maps. A strict certificate from `hfppState`, with no
  accepted maps, proves the fixed-point property for automorphisms directly.
* The negations follow from explicit maps: a monotone map without fixed points, or
  automorphisms that move a point, move every point, or fail to commute.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

/-! ### Masks, counts and lists -/

/-- The mask of the points `v < k` satisfying `p`. -/
def maskOf (p : ℕ → Bool) : ℕ → ℕ
  | 0 => 0
  | v + 1 => Nat.lor (maskOf p v) (cond (p v) (Nat.shiftLeft 1 v) 0)

theorem testBit_maskOf (p : ℕ → Bool) (b : ℕ) :
    ∀ k, (maskOf p k).testBit b = (decide (b < k) && p b)
  | 0 => by rw [maskOf, Nat.zero_testBit, decide_eq_false (Nat.not_lt_zero b), Bool.false_and]
  | k + 1 => by
    change (maskOf p k ||| cond (p k) (1 <<< k) 0).testBit b = _
    rw [Nat.testBit_or, testBit_maskOf p b k]
    by_cases h : b = k
    · subst h
      cases p b <;> simp [Nat.one_shiftLeft]
    · have : (cond (p k) (1 <<< k) 0).testBit b = false := by
        cases p k <;> simp [Nat.one_shiftLeft, Ne.symm h]
      rw [this, Bool.or_false]
      by_cases h' : b < k
      · simp [h', Nat.lt_succ_of_lt h']
      · simp [h', show ¬b < k + 1 by omega]

/-- The number of bits of `m` below `k`. -/
def pcBelow (m : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => Nat.add (pcBelow m k) (cond (bit m k) 1 0)

theorem pcBelow_eq_card (m : ℕ) :
    ∀ k, pcBelow m k = ((Finset.range k).filter fun b ↦ m.testBit b = true).card
  | 0 => rfl
  | k + 1 => by
    change pcBelow m k + cond (bit m k) 1 0 = _
    rw [pcBelow_eq_card m k, Finset.range_add_one, Finset.filter_insert, bit_eq]
    cases h : m.testBit k
    · simp
    · simp [Finset.card_insert_of_notMem]

/-- Whether `p i (l[i])` holds for every entry of `l`, indices counted from `k`. -/
def listAll (p : ℕ → ℕ → Bool) : ℕ → List ℕ → Bool
  | _, [] => true
  | k, a :: l => p k a && listAll p (k + 1) l

theorem listAll_sound {p : ℕ → ℕ → Bool} :
    ∀ {k : ℕ} {l : List ℕ}, listAll p k l = true → ∀ i < l.length, p (k + i) (getL l i) = true
  | _, [], _, i, hi => absurd hi (Nat.not_lt_zero i)
  | k, a :: l, h, i, hi => by
    rw [listAll, Bool.and_eq_true] at h
    cases i with
    | zero => exact h.1
    | succ i =>
      have := listAll_sound h.2 i (by simpa using hi)
      rwa [show k + 1 + i = k + (i + 1) by omega] at this

theorem exists_of_natAll_eq_false {p : ℕ → Bool} :
    ∀ {k : ℕ}, natAll p k = false → ∃ i < k, p i = false
  | 0, h => by simp [natAll] at h
  | k + 1, h => by
    rw [natAll, Bool.and_eq_false_iff] at h
    rcases h with h | h
    · exact ⟨k, Nat.lt_succ_self k, h⟩
    · obtain ⟨i, hi, hp⟩ := exists_of_natAll_eq_false h
      exact ⟨i, Nat.lt_succ_of_lt hi, hp⟩

namespace Problem

variable (P : Problem)

/-- The state of the points incomparable with each point. -/
def incomparableState : ℕ :=
  buildState P.n (fun x ↦ Nat.xor (full P.n) (Nat.lor (blk P.n P.downs x) (blk P.n P.ups x))) P.n

/-- The numbers of points below the points, as blocks. -/
def downDegrees : ℕ := buildState P.n (fun v ↦ pcBelow (blk P.n P.downs v) P.n) P.n

/-- The numbers of points above the points, as blocks. -/
def upDegrees : ℕ := buildState P.n (fun v ↦ pcBelow (blk P.n P.ups v) P.n) P.n

/-- The points with as many points below and above them as the point `x`. -/
def degreeClass (x : ℕ) : ℕ :=
  maskOf (fun v ↦ Nat.beq (blk P.n P.downDegrees v) (blk P.n P.downDegrees x) &&
    Nat.beq (blk P.n P.upDegrees v) (blk P.n P.upDegrees x)) P.n

/-- The state of the points with the same numbers of points below and above. -/
def degreeState : ℕ := buildState P.n P.degreeClass P.n

/-- The state of the points incomparable with each point and with the same numbers of points
below and above. -/
def hfppState : ℕ :=
  buildState P.n (fun x ↦ Nat.land (P.degreeClass x)
    (Nat.xor (full P.n) (Nat.lor (blk P.n P.downs x) (blk P.n P.ups x)))) P.n

/-- Whether every accepted map is the identity. -/
def acceptedIdentity : Bool :=
  P.accepted.all fun g ↦ natAll (fun i ↦ Nat.beq (getL g i) i) P.n

/-- Whether the accepted maps commute. -/
def acceptedCommute : Bool :=
  P.accepted.all fun g ↦ P.accepted.all fun h ↦
    natAll (fun i ↦ Nat.beq (getL g (getL h i)) (getL h (getL g i))) P.n

/-- Whether every accepted map has a fixed point. -/
def acceptedFixPoints : Bool :=
  P.accepted.all fun g ↦ !natAll (fun i ↦ !Nat.beq (getL g i) i) P.n

/-- Whether `g` lists `n` images, all points. -/
def isMap (g : List ℕ) : Bool :=
  Nat.beq g.length P.n && listAll (fun _ v ↦ Nat.blt v P.n) 0 g

/-- Whether the map `g` preserves the order. -/
def monotoneMap (g : List ℕ) : Bool :=
  listAll (fun j gj ↦ listAll (fun i gi ↦ !bit (blk P.n P.downs j) i ||
    bit (blk P.n P.downs gj) gi) 0 g) 0 g

/-- Whether `g` is a monotone map without fixed points. -/
def isFreeMap (g : List ℕ) : Bool :=
  P.isMap g && P.monotoneMap g && listAll (fun i gi ↦ !Nat.beq gi i) 0 g

/-- Whether `g` is an injective map that preserves and reflects the order. -/
def isAutMap (g : List ℕ) : Bool :=
  P.isMap g &&
    listAll (fun j gj ↦ listAll (fun i gi ↦ Nat.beq i j || !Nat.beq gi gj) 0 g) 0 g &&
    listAll (fun j gj ↦ listAll (fun i gi ↦ !xor (bit (blk P.n P.downs j) i)
      (bit (blk P.n P.downs gj) gi)) 0 g) 0 g

/-! ### Models -/

instance (i j : ℕ) : Decidable (P.Rel i j) :=
  inferInstanceAs (Decidable ((blk P.n P.downs j).testBit i = true))

variable {P} in
theorem blk_downDegrees {i : ℕ} (hi : i < P.n) :
    blk P.n P.downDegrees i =
      ((Finset.range P.n).filter fun b ↦ P.Rel b i).card &&& full P.n := by
  apply Nat.eq_of_testBit_eq
  intro b
  rw [downDegrees, testBit_blk_buildState, decide_eq_true hi, Bool.and_true, pcBelow_eq_card,
    Nat.testBit_and, testBit_full, Bool.and_comm]
  rfl

variable {P} in
theorem blk_upDegrees {S : ℕ} {tokens : List ℕ} (h : P.run S tokens = true) {i : ℕ}
    (hi : i < P.n) :
    blk P.n P.upDegrees i =
      ((Finset.range P.n).filter fun b ↦ P.Rel i b).card &&& full P.n := by
  apply Nat.eq_of_testBit_eq
  intro b
  rw [upDegrees, testBit_blk_buildState, decide_eq_true hi, Bool.and_true, pcBelow_eq_card,
    Nat.testBit_and, testBit_full, Bool.and_comm]
  congr 3
  apply Finset.filter_congr
  intro c hc
  rw [Finset.mem_range] at hc
  rw [ups_spec_of_run h hi hc]
  rfl

variable {α : Type*} [PartialOrder α] (e : α ≃ Fin P.n)

/-- The equivalence `e` identifies the order of `α` with the relation read from the blocks. -/
def IsModel : Prop := ∀ a b : α, a ≤ b ↔ P.Rel (e a) (e b)

/-- A self-map of `α` as a map of point indices. -/
def toNat (φ : α → α) (i : ℕ) : ℕ := if h : i < P.n then (e (φ (e.symm ⟨i, h⟩)) : ℕ) else 0

variable {P e}

omit [PartialOrder α] in
theorem toNat_apply (φ : α → α) (a : α) : P.toNat e φ (e a) = e (φ a) := by
  simp [toNat]

omit [PartialOrder α] in
theorem toNat_lt (φ : α → α) {i : ℕ} (hi : i < P.n) : P.toNat e φ i < P.n := by
  simp [toNat, hi]

omit [PartialOrder α] in
theorem exists_eq_of_lt {i : ℕ} (hi : i < P.n) : ∃ a : α, (e a : ℕ) = i :=
  ⟨e.symm ⟨i, hi⟩, by simp⟩

/-- With a model, the relation between points is that of `α`, transported. -/
theorem rel_iff (he : P.IsModel e) (a b : α) : P.Rel (e a) (e b) ↔ a ≤ b := (he a b).symm

section Run

variable {S : ℕ} {tokens : List ℕ} (h : P.run S tokens = true) (he : P.IsModel e)
include h he

theorem admissible_of_monotone (hs : P.strict = false) {φ : α → α}
    (hφ : ∀ a b, a ≤ b → φ a ≤ φ b) : P.Admissible (P.toNat e φ) where
  lt _ hi := toNat_lt φ hi
  mono i j hij := by
    obtain ⟨hi, hj⟩ := rel_lt_of_run h hij
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    obtain ⟨b, rfl⟩ := exists_eq_of_lt (e := e) hj
    rw [toNat_apply, toNat_apply, rel_iff he] at *
    exact hφ a b hij
  reflect hs' := absurd (hs.symm.trans hs') (by decide)
  inj hs' := absurd (hs.symm.trans hs') (by decide)

theorem admissible_of_preservesOrder {σ : Equiv.Perm α} (hσ : PreservesOrder σ) :
    P.Admissible (P.toNat e σ) where
  lt _ hi := toNat_lt σ hi
  mono i j hij := by
    obtain ⟨hi, hj⟩ := rel_lt_of_run h hij
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    obtain ⟨b, rfl⟩ := exists_eq_of_lt (e := e) hj
    rw [toNat_apply, toNat_apply, rel_iff he] at *
    exact (hσ a b).mpr hij
  reflect _ i j hi hj hij := by
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    obtain ⟨b, rfl⟩ := exists_eq_of_lt (e := e) hj
    rw [toNat_apply, toNat_apply, rel_iff he] at *
    exact (hσ a b).mp hij
  inj _ i j hi hj hij := by
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    obtain ⟨b, rfl⟩ := exists_eq_of_lt (e := e) hj
    rw [toNat_apply, toNat_apply, Fin.val_inj, e.apply_eq_iff_eq, σ.apply_eq_iff_eq] at hij
    rw [hij]

/-- Bit `b` of block `x` of `ups`, for points `x` and `b`, is the relation `x ≤ b`. -/
theorem testBit_ups (a b : α) :
    (blk P.n P.ups (e a)).testBit (e b) = true ↔ a ≤ b := by
  rw [ups_spec_of_run h (e a).isLt (e b).isLt, he]
  rfl

omit h in
theorem testBit_downs (a b : α) :
    (blk P.n P.downs (e a)).testBit (e b) = true ↔ b ≤ a := by
  rw [he]
  rfl

end Run

/-! ### The fixed-point property -/

/-- A monotone self-map of a finite partial order that moves some point up has a fixed point. -/
theorem exists_fixed_of_le_apply [Finite α] {φ : α → α} (hφ : ∀ a b, a ≤ b → φ a ≤ φ b) {a : α}
    (ha : a ≤ φ a) : ∃ b, φ b = b := by
  obtain ⟨m, -, hm⟩ := Finite.exists_le_maximal (p := fun y : α ↦ y ≤ φ y) ha
  exact ⟨m, le_antisymm (hm.2 (hφ _ _ hm.1) hm.1) hm.1⟩

/-- A monotone self-map of a finite partial order that moves some point down has a fixed
point. -/
theorem exists_fixed_of_apply_le [Finite α] {φ : α → α} (hφ : ∀ a b, a ≤ b → φ a ≤ φ b)
    {a : α} (ha : φ a ≤ a) : ∃ b, φ b = b :=
  exists_fixed_of_le_apply (α := αᵒᵈ) (φ := φ) (fun a b h ↦ hφ b a h) ha

/-- **The fixed-point property from a certificate.** -/
theorem orderFixedPointProperty_of_run (he : P.IsModel e) (hs : P.strict = false)
    (hacc : P.accepted = []) {tokens : List ℕ} (h : P.run P.incomparableState tokens = true) :
    OrderFixedPointProperty α := by
  have : Finite α := Finite.of_equiv _ e.symm
  intro φ hφ
  by_contra hfree
  push Not at hfree
  have hinc (a : α) : ¬a ≤ φ a ∧ ¬φ a ≤ a := by
    refine ⟨fun ha ↦ ?_, fun ha ↦ ?_⟩
    · obtain ⟨b, hb⟩ := exists_fixed_of_le_apply hφ ha
      exact hfree b hb
    · obtain ⟨b, hb⟩ := exists_fixed_of_apply_le hφ ha
      exact hfree b hb
  have hS : Sat P.n P.incomparableState (P.toNat e φ) := by
    intro i hi
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    rw [incomparableState, testBit_blk_buildState, toNat_apply, decide_eq_true (e (φ a)).isLt,
      decide_eq_true hi, Bool.true_and, Bool.true_and]
    change (full P.n ^^^ (blk P.n P.downs (e a) ||| blk P.n P.ups (e a))).testBit _ = true
    rw [Nat.testBit_xor, Nat.testBit_or, testBit_full, decide_eq_true (e (φ a)).isLt]
    have h₁ := (testBit_downs he a (φ a)).not.mpr (hinc a).2
    have h₂ := (testBit_ups h he a (φ a)).not.mpr (hinc a).1
    rw [Bool.not_eq_true] at h₁ h₂
    rw [h₁, h₂]
    rfl
  obtain ⟨G, hG, -⟩ := run_sound h (admissible_of_monotone h he hs hφ) hS
  rw [hacc] at hG
  exact absurd hG List.not_mem_nil

/-! ### Explicit maps -/

theorem isMap_spec {g : List ℕ} (hg : P.isMap g = true) :
    g.length = P.n ∧ ∀ i < P.n, getL g i < P.n := by
  unfold isMap at hg
  rw [Bool.and_eq_true, Nat.beq_eq] at hg
  refine ⟨hg.1, fun i hi ↦ ?_⟩
  have := listAll_sound hg.2 i (hg.1 ▸ hi)
  rwa [Nat.blt_eq] at this

/-- The self-map of `α` given by a list of images. -/
def mapOf {g : List ℕ} (hg : ∀ i < P.n, getL g i < P.n) (a : α) : α :=
  e.symm ⟨getL g (e a), hg _ (e a).isLt⟩

omit [PartialOrder α] in
theorem mapOf_apply {g : List ℕ} (hg : ∀ i < P.n, getL g i < P.n) (a : α) :
    (e (mapOf (e := e) hg a) : ℕ) = getL g (e a) := by
  simp [mapOf]

/-- Two nested `listAll` checks over a list of length `n`, at a pair of points. -/
theorem listAll₂_sound {p : ℕ → ℕ → ℕ → ℕ → Bool} {g : List ℕ} (hlen : g.length = P.n)
    (h : listAll (fun j gj ↦ listAll (fun i gi ↦ p j gj i gi) 0 g) 0 g = true) {i j : ℕ}
    (hi : i < P.n) (hj : j < P.n) : p j (getL g j) i (getL g i) = true := by
  have := listAll_sound h j (hlen ▸ hj)
  rw [Nat.zero_add] at this
  have := listAll_sound this i (hlen ▸ hi)
  rwa [Nat.zero_add] at this

/-- **Failure of the fixed-point property from an explicit map.** -/
theorem not_orderFixedPointProperty_of_isFreeMap (he : P.IsModel e) {g : List ℕ}
    (hg : P.isFreeMap g = true) : ¬OrderFixedPointProperty α := by
  unfold isFreeMap at hg
  rw [Bool.and_eq_true, Bool.and_eq_true] at hg
  obtain ⟨⟨hmap, hmono⟩, hfree⟩ := hg
  obtain ⟨hlen, hlt⟩ := isMap_spec hmap
  intro hfpp
  obtain ⟨a, ha⟩ := hfpp (mapOf (e := e) hlt) fun a b hab ↦ by
    rw [he, Rel, mapOf_apply hlt, mapOf_apply hlt]
    have := listAll₂_sound hlen hmono (e a).isLt (e b).isLt
    rw [Bool.or_eq_true, bit_eq, bit_eq, Bool.not_eq_true'] at this
    rcases this with h | h
    · rw [(he a b).mp hab] at h
      exact absurd h (by decide)
    · exact h
  have := listAll_sound hfree (e a) (by rw [hlen]; exact (e a).isLt)
  rw [Nat.zero_add, ← mapOf_apply hlt, ha, Nat.beq_refl] at this
  exact absurd this (by decide)

/-- An explicit automorphism: a list of images checked by `isAutMap` gives an order automorphism
of `α`. -/
theorem exists_perm_of_isAutMap (he : P.IsModel e) {g : List ℕ} (hg : P.isAutMap g = true) :
    ∃ σ : Equiv.Perm α, PreservesOrder σ ∧ ∀ a, (e (σ a) : ℕ) = getL g (e a) := by
  unfold isAutMap at hg
  rw [Bool.and_eq_true, Bool.and_eq_true] at hg
  obtain ⟨⟨hmap, hinj⟩, hiff⟩ := hg
  obtain ⟨hlen, hlt⟩ := isMap_spec hmap
  let F : Fin P.n → Fin P.n := fun i ↦ ⟨getL g i, hlt i i.isLt⟩
  have hF : Function.Injective F := fun i j hij ↦ by
    have := listAll₂_sound hlen hinj i.isLt j.isLt
    rw [Bool.or_eq_true, Bool.not_eq_true', Nat.beq_eq] at this
    rcases this with h | h
    · exact Fin.ext h
    · rw [show getL g i = getL g j from congrArg Fin.val hij, Nat.beq_refl] at h
      exact absurd h (by decide)
  let σ : Equiv.Perm α :=
    e.trans ((Equiv.ofBijective F (Finite.injective_iff_bijective.mp hF)).trans e.symm)
  have hσ (a : α) : (e (σ a) : ℕ) = getL g (e a) := by simp [σ, F]
  refine ⟨σ, fun a b ↦ ?_, hσ⟩
  rw [he, he, Rel, Rel, hσ, hσ]
  have := listAll₂_sound hlen hiff (e a).isLt (e b).isLt
  rw [Bool.not_eq_true', bit_eq, bit_eq] at this
  revert this
  cases (blk P.n P.downs (e b)).testBit (e a) <;>
    cases (blk P.n P.downs (getL g (e b))).testBit (getL g (e a)) <;> simp

/-- **Failure of rigidity from an explicit automorphism** moving a point. -/
theorem not_orderRigid_of_isAutMap (he : P.IsModel e) {g : List ℕ} (hg : P.isAutMap g = true)
    (hmove : natAll (fun i ↦ Nat.beq (getL g i) i) P.n = false) : ¬OrderRigid α := by
  obtain ⟨σ, hσ, hσg⟩ := exists_perm_of_isAutMap he hg
  obtain ⟨i, hi, hgi⟩ := exists_of_natAll_eq_false hmove
  obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
  intro hrigid
  rw [← hσg, hrigid σ hσ a, Nat.beq_refl] at hgi
  exact absurd hgi (by decide)

/-- **Failure of the fixed-point property for automorphisms from an explicit automorphism**
without fixed points. -/
theorem not_orderAutomorphismFixedPointProperty_of_isAutMap (he : P.IsModel e) {g : List ℕ}
    (hg : P.isAutMap g = true) (hfree : natAll (fun i ↦ !Nat.beq (getL g i) i) P.n = true) :
    ¬OrderAutomorphismFixedPointProperty α := by
  obtain ⟨σ, hσ, hσg⟩ := exists_perm_of_isAutMap he hg
  intro hfpp
  obtain ⟨a, ha⟩ := hfpp σ hσ
  have := natAll_sound hfree (e a) (e a).isLt
  rw [← hσg, ha, Nat.beq_refl] at this
  exact absurd this (by decide)

/-- **Failure of commutation from two explicit automorphisms** that do not commute. -/
theorem not_orderAutomorphismsCommute_of_isAutMap (he : P.IsModel e) {g k : List ℕ}
    (hg : P.isAutMap g = true) (hk : P.isAutMap k = true)
    (hnc : natAll (fun i ↦ Nat.beq (getL g (getL k i)) (getL k (getL g i))) P.n = false) :
    ¬OrderAutomorphismsCommute α := by
  obtain ⟨σ, hσ, hσg⟩ := exists_perm_of_isAutMap he hg
  obtain ⟨τ, hτ, hτk⟩ := exists_perm_of_isAutMap he hk
  obtain ⟨i, hi, hgi⟩ := exists_of_natAll_eq_false hnc
  obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
  intro hcomm
  rw [← hτk, ← hσg, ← hσg, ← hτk, hcomm σ τ hσ hτ a, Nat.beq_refl] at hgi
  exact absurd hgi (by decide)

/-! ### Automorphisms -/

section Automorphisms

theorem card_filter_rel_eq {f : ℕ → ℕ} (hs : P.strict = true) (hf : P.Admissible f)
    (hsurj : ∀ c < P.n, ∃ b < P.n, f b = c) {i : ℕ} (hi : i < P.n) :
    ((Finset.range P.n).filter fun b ↦ P.Rel b (f i)).card =
      ((Finset.range P.n).filter fun b ↦ P.Rel b i).card ∧
    ((Finset.range P.n).filter fun b ↦ P.Rel (f i) b).card =
      ((Finset.range P.n).filter fun b ↦ P.Rel i b).card := by
  constructor
  · refine (Finset.card_bij (fun b _ ↦ f b) (fun b hb ↦ ?_) (fun b hb b' hb' hbb' ↦ ?_)
      (fun c hc ↦ ?_)).symm
    · simp only [Finset.mem_filter, Finset.mem_range] at hb ⊢
      exact ⟨hf.lt b hb.1, hf.mono _ _ hb.2⟩
    · simp only [Finset.mem_filter, Finset.mem_range] at hb hb'
      exact hf.inj hs b b' hb.1 hb'.1 hbb'
    · simp only [Finset.mem_filter, Finset.mem_range] at hc
      obtain ⟨b, hb, rfl⟩ := hsurj c hc.1
      exact ⟨b, by simpa [hb] using hf.reflect hs b i hb hi hc.2, rfl⟩
  · refine (Finset.card_bij (fun b _ ↦ f b) (fun b hb ↦ ?_) (fun b hb b' hb' hbb' ↦ ?_)
      (fun c hc ↦ ?_)).symm
    · simp only [Finset.mem_filter, Finset.mem_range] at hb ⊢
      exact ⟨hf.lt b hb.1, hf.mono _ _ hb.2⟩
    · simp only [Finset.mem_filter, Finset.mem_range] at hb hb'
      exact hf.inj hs b b' hb.1 hb'.1 hbb'
    · simp only [Finset.mem_filter, Finset.mem_range] at hc
      obtain ⟨b, hb, rfl⟩ := hsurj c hc.1
      exact ⟨b, by simpa [hb] using hf.reflect hs i b hi hb hc.2, rfl⟩

variable {S : ℕ} {tokens : List ℕ} (h : P.run S tokens = true) (he : P.IsModel e)
include h he

omit [PartialOrder α] he in
theorem testBit_degreeClass {f : ℕ → ℕ} (hs : P.strict = true) (hf : P.Admissible f)
    (hsurj : ∀ c < P.n, ∃ b < P.n, f b = c) {i : ℕ} (hi : i < P.n) :
    (P.degreeClass i).testBit (f i) = true := by
  obtain ⟨h₁, h₂⟩ := card_filter_rel_eq hs hf hsurj hi
  rw [degreeClass, testBit_maskOf, decide_eq_true (hf.lt i hi), Bool.true_and,
    blk_downDegrees (hf.lt i hi), blk_downDegrees hi, h₁,
    blk_upDegrees h (hf.lt i hi), blk_upDegrees h hi, h₂]
  simp

omit [PartialOrder α] h he in
theorem surj_toNat (σ : Equiv.Perm α) {c : ℕ} (hc : c < P.n) :
    ∃ b < P.n, P.toNat e σ b = c := by
  obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hc
  exact ⟨e (σ.symm a), (e _).isLt, by rw [toNat_apply, σ.apply_symm_apply]⟩

/-- Every order automorphism lies in the degree state. -/
theorem sat_degreeState (hs : P.strict = true) {σ : Equiv.Perm α} (hσ : PreservesOrder σ) :
    Sat P.n P.degreeState (P.toNat e σ) := by
  intro i hi
  rw [degreeState, testBit_blk_buildState, decide_eq_true (toNat_lt σ hi), decide_eq_true hi,
    Bool.true_and, Bool.true_and]
  exact testBit_degreeClass h hs (admissible_of_preservesOrder h he hσ)
    (fun c hc ↦ surj_toNat σ hc) hi

/-- **Completeness of the accepted maps.** Every order automorphism is one of the accepted
maps. -/
theorem exists_accepted_of_run (hs : P.strict = true) (hS : S = P.degreeState)
    {σ : Equiv.Perm α} (hσ : PreservesOrder σ) :
    ∃ g ∈ P.accepted, ∀ a, (e (σ a) : ℕ) = getL g (e a) := by
  subst hS
  obtain ⟨g, hg, hfg⟩ := run_sound h (admissible_of_preservesOrder h he hσ)
    (sat_degreeState h he hs hσ)
  exact ⟨g, hg, fun a ↦ by rw [← toNat_apply]; exact hfg _ (e a).isLt⟩

/-- **Rigidity from a certificate** whose accepted maps are identities. -/
theorem orderRigid_of_run (hs : P.strict = true) (hS : S = P.degreeState)
    (hid : P.acceptedIdentity = true) : OrderRigid α := by
  intro σ hσ a
  obtain ⟨g, hg, hσg⟩ := exists_accepted_of_run h he hs hS hσ
  have := natAll_sound (List.all_eq_true.mp hid g hg) (e a) (e a).isLt
  rw [Nat.beq_eq, ← hσg, Fin.val_inj, e.apply_eq_iff_eq] at this
  exact this

/-- **Commuting automorphisms from a certificate** whose accepted maps commute. -/
theorem orderAutomorphismsCommute_of_run (hs : P.strict = true) (hS : S = P.degreeState)
    (hcomm : P.acceptedCommute = true) : OrderAutomorphismsCommute α := by
  intro σ τ hσ hτ a
  obtain ⟨g, hg, hσg⟩ := exists_accepted_of_run h he hs hS hσ
  obtain ⟨k, hk, hτk⟩ := exists_accepted_of_run h he hs hS hτ
  have := natAll_sound (List.all_eq_true.mp (List.all_eq_true.mp hcomm g hg) k hk) (e a)
    (e a).isLt
  rw [Nat.beq_eq, ← hτk, ← hσg, ← hσg, ← hτk, Fin.val_inj, e.apply_eq_iff_eq] at this
  exact this

/-- **The fixed-point property for automorphisms from a certificate** whose accepted maps all
have fixed points. -/
theorem orderAutomorphismFixedPointProperty_of_run_accepted (hs : P.strict = true)
    (hS : S = P.degreeState) (hfix : P.acceptedFixPoints = true) :
    OrderAutomorphismFixedPointProperty α := by
  intro σ hσ
  obtain ⟨g, hg, hσg⟩ := exists_accepted_of_run h he hs hS hσ
  have := List.all_eq_true.mp hfix g hg
  rw [Bool.not_eq_true'] at this
  obtain ⟨i, hi, hfi⟩ := exists_of_natAll_eq_false this
  rw [Bool.not_eq_false', Nat.beq_eq] at hfi
  obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
  refine ⟨a, ?_⟩
  rw [← hσg] at hfi
  exact e.injective (Fin.ext hfi)

omit h he in
/-- An order automorphism of a finite poset that moves a point to a comparable point fixes
it. -/
theorem eq_of_le_or_le_of_preservesOrder [Finite α] {σ : Equiv.Perm α}
    (hσ : PreservesOrder σ) {a : α} (ha : a ≤ σ a ∨ σ a ≤ a) : σ a = a := by
  rcases ha with ha | ha
  · have hσ' : PreservesOrder σ⁻¹ := fun x y ↦ by
      rw [← hσ]
      simp
    have hle : σ⁻¹ a ≤ a := by
      have := (hσ' a (σ a)).mpr ha
      simpa using this
    have := hσ'.eq_of_apply_le hle
    calc σ a = σ (σ⁻¹ a) := by rw [this]
      _ = a := by simp
  · exact hσ.eq_of_apply_le ha

/-- **The fixed-point property for automorphisms from a certificate** from `hfppState` with no
accepted maps. -/
theorem orderAutomorphismFixedPointProperty_of_run (hs : P.strict = true)
    (hS : S = P.hfppState) (hacc : P.accepted = []) : OrderAutomorphismFixedPointProperty α := by
  have : Finite α := Finite.of_equiv _ e.symm
  subst hS
  intro σ hσ
  by_contra hfree
  push Not at hfree
  have hsat : Sat P.n P.hfppState (P.toNat e σ) := by
    intro i hi
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    have hdeg := sat_degreeState h he hs hσ (e a) hi
    rw [degreeState, testBit_blk_buildState] at hdeg
    rw [hfppState, testBit_blk_buildState]
    simp only [Bool.and_eq_true] at hdeg ⊢
    refine ⟨hdeg.1, ?_⟩
    change (P.degreeClass (e a) &&& (full P.n ^^^ (blk P.n P.downs (e a) |||
      blk P.n P.ups (e a)))).testBit _ = true
    rw [toNat_apply] at hdeg ⊢
    rw [Nat.testBit_and, hdeg.2, Nat.testBit_xor, Nat.testBit_or, testBit_full,
      decide_eq_true (e (σ a)).isLt]
    have h₁ := (testBit_downs he a (σ a)).not.mpr fun h' ↦
      hfree a (eq_of_le_or_le_of_preservesOrder hσ (.inr h'))
    have h₂ := (testBit_ups h he a (σ a)).not.mpr fun h' ↦
      hfree a (eq_of_le_or_le_of_preservesOrder hσ (.inl h'))
    rw [Bool.not_eq_true] at h₁ h₂
    rw [h₁, h₂]
    rfl
  obtain ⟨g, hg, -⟩ := run_sound h (admissible_of_preservesOrder h he hσ) hsat
  rw [hacc] at hg
  exact absurd hg List.not_mem_nil

end Automorphisms

end Problem

end TopologyByExample.FinitePoset.MapSearch
