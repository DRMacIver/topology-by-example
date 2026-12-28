/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.Separation.Regular

/-!
# A space of interlaced pairs of sequences of countable ordinals

For each countable ordinal `b` fix an injection of the ordinals below `b` into the natural numbers.
Let `rho a b` be the number of the smaller of the two ordinals below the larger one. The points of
the space are the strictly increasing sequences in `ω₁` and the pairs `(s, s')` of sequences with
`s 0 < s' 0 < s 1 < s' 1 < …`. The pairs are isolated. The basic neighbourhood `tube y m` of a
sequence `y` consists of the sequences which agree with `y` up to `m`, and of the pairs with
`m ≤ rho (s 0) (s' 0)` one of whose members agrees with `y` up to `m`.

The basic sets are clopen. The space is regular, `T₁` and metacompact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.InterlacedPairs

/-! ### Numbers of pairs of ordinals -/

theorem exists_enum : ∃ e : OmegaOne → OmegaOne → ℕ, ∀ b, InjOn (e b) (Iio b) := by
  choose e he using fun b ↦ countable_iff_exists_injOn.1 (OmegaOne.countable_Iio b)
  exact ⟨e, he⟩

/-- A numbering of the ordinals below a countable ordinal. -/
noncomputable def enum : OmegaOne → OmegaOne → ℕ := exists_enum.choose

theorem injOn_enum (b : OmegaOne) : InjOn (enum b) (Iio b) := exists_enum.choose_spec b

theorem finite_enum_lt (b : OmegaOne) (n : ℕ) : {a | a < b ∧ enum b a < n}.Finite := by
  refine Finite.of_finite_image ((finite_Iio n).subset ?_)
    ((injOn_enum b).mono fun a ha ↦ ha.1)
  rintro _ ⟨a, ha, rfl⟩
  exact ha.2

/-- The number of the smaller of two ordinals below the larger one. -/
noncomputable def rho (a b : OmegaOne) : ℕ := enum (max a b) (min a b)

theorem rho_comm (a b : OmegaOne) : rho a b = rho b a := by
  rw [rho, rho, max_comm, min_comm]

theorem rho_of_lt {a b : OmegaOne} (h : a < b) : rho a b = enum b a := by
  rw [rho, max_eq_right h.le, min_eq_left h.le]

theorem exists_bound (b a : OmegaOne) (n : ℕ) :
    ∃ m, ∀ c < b, enum b c < n → rho a c < m := by
  obtain ⟨m, hm⟩ := ((finite_enum_lt b n).image (rho a)).bddAbove
  exact ⟨m + 1, fun c hc hc' ↦ Nat.lt_succ_of_le (hm ⟨c, ⟨hc, hc'⟩, rfl⟩)⟩

/-! ### The points and the basic sets -/

/-- The strictly increasing sequences of countable ordinals. -/
def Seq : Type := {y : ℕ → OmegaOne // StrictMono y}

/-- The interlaced pairs of sequences of countable ordinals. -/
def Pair : Type :=
  {p : (ℕ → OmegaOne) × (ℕ → OmegaOne) // ∀ n, p.1 n < p.2 n ∧ p.2 n < p.1 (n + 1)}

theorem Pair.strictMono_fst (d : Pair) : StrictMono d.val.1 :=
  strictMono_nat_of_lt_succ fun n ↦ (d.property n).1.trans (d.property n).2

theorem Pair.strictMono_snd (d : Pair) : StrictMono d.val.2 :=
  strictMono_nat_of_lt_succ fun n ↦ (d.property n).2.trans (d.property (n + 1)).1

/-- The points of the space. -/
def Space : Type := Seq ⊕ Pair

/-- The basic neighbourhoods of sequences. -/
def tube (y : ℕ → OmegaOne) (m : ℕ) : Set Space :=
  {x | Sum.elim (fun z : Seq ↦ ∀ i ≤ m, z.val i = y i) (fun d : Pair ↦
    m ≤ rho (d.val.1 0) (d.val.2 0) ∧
      ((∀ i ≤ m, d.val.1 i = y i) ∨ ∀ i ≤ m, d.val.2 i = y i)) x}

theorem inl_mem_tube {z : Seq} {y : ℕ → OmegaOne} {m : ℕ} :
    (Sum.inl z : Space) ∈ tube y m ↔ ∀ i ≤ m, z.val i = y i := Iff.rfl

theorem inr_mem_tube {d : Pair} {y : ℕ → OmegaOne} {m : ℕ} :
    (Sum.inr d : Space) ∈ tube y m ↔ m ≤ rho (d.val.1 0) (d.val.2 0) ∧
      ((∀ i ≤ m, d.val.1 i = y i) ∨ ∀ i ≤ m, d.val.2 i = y i) := Iff.rfl

theorem tube_congr {y y' : ℕ → OmegaOne} {m : ℕ} (h : ∀ i ≤ m, y i = y' i) :
    tube y m = tube y' m := by
  ext (z | d)
  · exact forall₂_congr fun i hi ↦ by rw [h i hi]
  · exact and_congr_right fun _ ↦ or_congr (forall₂_congr fun i hi ↦ by rw [h i hi])
      (forall₂_congr fun i hi ↦ by rw [h i hi])

theorem tube_anti (y : ℕ → OmegaOne) : Antitone (tube y) := fun m n h ↦ by
  rintro (z | d) hx
  · exact fun i hi ↦ hx i (hi.trans h)
  · exact ⟨h.trans hx.1, hx.2.imp (fun h' i hi ↦ h' i (hi.trans h))
      fun h' i hi ↦ h' i (hi.trans h)⟩

theorem mem_tube_self (y : Seq) (m : ℕ) : (Sum.inl y : Space) ∈ tube y.val m := fun _ _ ↦ rfl

/-- Between two consecutive terms of the first sequence there is a term of the second one. -/
def Between (p q : ℕ → OmegaOne) : Prop := ∀ r, ∃ a, p r < q a ∧ q a < p (r + 1)

/-- A common point of the basic neighbourhoods of two incomparable initial segments is a pair with
one member through each of the segments. -/
theorem exists_between {x : Space} {y z : ℕ → OmegaOne} {m n : ℕ} (hy : x ∈ tube y m)
    (hz : x ∈ tube z n) (hne : ∃ i, i ≤ m ∧ i ≤ n ∧ y i ≠ z i) :
    ∃ p q : ℕ → OmegaOne, StrictMono q ∧ Between p q ∧ (∀ i ≤ m, p i = y i) ∧
      (∀ i ≤ n, q i = z i) ∧ m ≤ rho (y 0) (z 0) ∧ n ≤ rho (y 0) (z 0) ∧ y 0 ≠ z 0 := by
  obtain ⟨i, him, hin, hi⟩ := hne
  rcases x with w | d
  · exact (hi ((hy i him).symm.trans (hz i hin))).elim
  obtain ⟨hm, hy⟩ := hy
  obtain ⟨hn, hz⟩ := hz
  rcases hy with hy | hy <;> rcases hz with hz | hz
  · exact (hi ((hy i him).symm.trans (hz i hin))).elim
  · rw [hy 0 m.zero_le, hz 0 n.zero_le] at hm hn
    refine ⟨d.val.1, d.val.2, d.strictMono_snd, fun r ↦ ⟨r, d.property r⟩, hy, hz, hm, hn, ?_⟩
    rw [← hy 0 m.zero_le, ← hz 0 n.zero_le]
    exact (d.property 0).1.ne
  · rw [hy 0 m.zero_le, hz 0 n.zero_le, rho_comm] at hm hn
    refine ⟨d.val.2, d.val.1, d.strictMono_fst, fun r ↦
      ⟨r + 1, (d.property r).2, (d.property (r + 1)).1⟩, hy, hz, hm, hn, ?_⟩
    rw [← hy 0 m.zero_le, ← hz 0 n.zero_le]
    exact (d.property 0).1.ne'
  · exact (hi ((hy i him).symm.trans (hz i hin))).elim

/-! ### The topology -/

/-- The topology given by the basic neighbourhoods. The pairs are isolated. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ y : Seq, (Sum.inl y : Space) ∈ U → ∃ m, tube y.val m ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV y hy := by
    obtain ⟨m, hm⟩ := hU y hy.1
    obtain ⟨n, hn⟩ := hV y hy.2
    exact ⟨max m n, subset_inter ((tube_anti _ (le_max_left _ _)).trans hm)
      ((tube_anti _ (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion 𝒰 h := by
    rintro y ⟨U, hU, hy⟩
    exact (h U hU y hy).imp fun n hn ↦ hn.trans (subset_sUnion_of_mem hU)

theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    ∀ y : Seq, (Sum.inl y : Space) ∈ U → ∃ m, tube y.val m ⊆ U := Iff.rfl

theorem isOpen_tube (y : ℕ → OmegaOne) (m : ℕ) : IsOpen (tube y m) :=
  isOpen_iff.2 fun _ hz ↦ ⟨m, (tube_congr hz).subset⟩

theorem isClosed_tube (y : ℕ → OmegaOne) (m : ℕ) : IsClosed (tube y m) := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 fun z hz ↦
    ⟨max m (rho (z.val 0) (y 0) + 1), fun x hx hx' ↦ ?_⟩)
  have hz' : ¬ ∀ i ≤ m, z.val i = y i := hz
  push Not at hz'
  obtain ⟨i, hi, hne⟩ := hz'
  obtain ⟨-, -, -, -, -, -, h, -⟩ :=
    exists_between hx hx' ⟨i, hi.trans (le_max_left _ _), hi, hne⟩
  have := (le_max_right _ _).trans h
  omega

theorem isOpen_singleton_inr (d : Pair) : IsOpen ({Sum.inr d} : Set Space) :=
  isOpen_iff.2 fun _ hy ↦ (Sum.inl_ne_inr hy).elim

instance : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.1 (isOpen_iff.2 fun z hz ↦ ?_)⟩
  rcases x with y | d
  · obtain ⟨i, hi⟩ : ∃ i, z.val i ≠ y.val i := by
      by_contra! h
      exact hz (congrArg Sum.inl (Subtype.ext (funext h)))
    refine ⟨i, fun x hx hxy ↦ ?_⟩
    obtain rfl : x = Sum.inl y := hxy
    exact hi (hx i le_rfl).symm
  · refine ⟨rho (d.val.1 0) (d.val.2 0) + 1, fun x hx hxd ↦ ?_⟩
    obtain rfl : x = Sum.inr d := hxd
    exact absurd hx.1 (Nat.not_succ_le_self _)

instance : RegularSpace Space := by
  refine .of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨U, hUs, hU, hx⟩ := mem_nhds_iff.1 hs
  rcases x with y | d
  · obtain ⟨m, hm⟩ := isOpen_iff.1 hU y hx
    exact ⟨tube y.val m, (isOpen_tube _ _).mem_nhds (mem_tube_self y m), isClosed_tube _ _,
      hm.trans hUs⟩
  · exact ⟨{Sum.inr d}, (isOpen_singleton_inr d).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.2 (hUs hx)⟩

instance : MetacompactSpace Space := by
  classical
  refine ⟨fun 𝒰 hO hc ↦ ?_⟩
  have hP : ∀ y : Seq, ∃ m, ∃ U ∈ 𝒰, tube y.val m ⊆ U := fun y ↦ by
    obtain ⟨U, hU, hy⟩ := hc.symm.subset (mem_univ (Sum.inl y : Space))
    obtain ⟨m, hm⟩ := isOpen_iff.1 (hO U hU) y hy
    exact ⟨m, U, hU, hm⟩
  let m (y : Seq) : ℕ := Nat.find (hP y)
  have hm : ∀ y : Seq, ∃ U ∈ 𝒰, tube y.val (m y) ⊆ U := fun y ↦ Nat.find_spec (hP y)
  have hmin : ∀ y z : Seq, (∀ i ≤ m y, z.val i = y.val i) →
      tube y.val (m y) = tube z.val (m z) := fun y z h ↦ by
    have h1 : m z ≤ m y := Nat.find_min' (hP z) (by rw [tube_congr h]; exact hm y)
    have h2 : tube z.val (m z) = tube y.val (m z) := tube_congr fun i hi ↦ h i (hi.trans h1)
    have h3 : m y ≤ m z := Nat.find_min' (hP y) (by rw [← h2]; exact hm z)
    rw [h2, h1.antisymm h3]
  refine ⟨range (fun y : Seq ↦ tube y.val (m y)) ∪ range fun d : Pair ↦ ({Sum.inr d} : Set Space),
    ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_, ?_⟩
  · rintro _ (⟨y, rfl⟩ | ⟨d, rfl⟩)
    exacts [isOpen_tube _ _, isOpen_singleton_inr d]
  · rcases x with y | d
    · exact ⟨_, Or.inl ⟨y, rfl⟩, mem_tube_self y _⟩
    · exact ⟨_, Or.inr ⟨d, rfl⟩, rfl⟩
  · obtain ⟨S, hS, hxS⟩ : ∃ S : Set (Set Space), S.Finite ∧
        ∀ y : Seq, x ∈ tube y.val (m y) → tube y.val (m y) ∈ S := by
      rcases x with z | d
      · exact ⟨{tube z.val (m z)}, finite_singleton _, fun y hy ↦ hmin y z hy⟩
      · let u : Seq := ⟨d.val.1, d.strictMono_fst⟩
        let v : Seq := ⟨d.val.2, d.strictMono_snd⟩
        refine ⟨{tube u.val (m u), tube v.val (m v)}, toFinite _, fun y hy ↦ ?_⟩
        exact hy.2.imp (hmin y u) (hmin y v)
    refine ((hS.insert {x}).preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨_, ⟨y, rfl⟩ | ⟨d, rfl⟩⟩ hx
    · exact Or.inr (hxS y hx)
    · obtain rfl : x = Sum.inr d := hx
      exact Or.inl rfl
  · rintro _ (⟨y, rfl⟩ | ⟨d, rfl⟩)
    · exact hm y
    · obtain ⟨U, hU, hd⟩ := hc.symm.subset (mem_univ (Sum.inr d : Space))
      exact ⟨U, hU, singleton_subset_iff.2 hd⟩

/-! ### Initial segments as lists -/

/-- The initial segment of a sequence up to the index `m`. -/
def res (y : ℕ → OmegaOne) (m : ℕ) : List OmegaOne := (List.range (m + 1)).map y

theorem res_succ (y : ℕ → OmegaOne) (m : ℕ) : res y (m + 1) = res y m ++ [y (m + 1)] := by
  rw [res, List.range_succ, List.map_append, List.map_singleton, res]

theorem res_congr {y z : ℕ → OmegaOne} {m : ℕ} (h : ∀ i ≤ m, y i = z i) : res y m = res z m :=
  List.map_congr_left fun i hi ↦ h i (Nat.lt_succ_iff.1 (List.mem_range.1 hi))

theorem res_inj {y z : ℕ → OmegaOne} {m n : ℕ} (h : res y m = res z n) :
    m = n ∧ ∀ i ≤ m, y i = z i := by
  have hl := congrArg List.length h
  simp only [res, List.length_map, List.length_range, Nat.add_right_cancel_iff] at hl
  subst hl
  exact ⟨rfl, fun i hi ↦ List.map_inj_left.1 h i (List.mem_range.2 (Nat.lt_succ_iff.2 hi))⟩

end TopologyByExample.OpenProblems.Resolved.InterlacedPairs
