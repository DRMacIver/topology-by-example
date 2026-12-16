/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerLayerSpaceRank
public import TopologyByExample.Cardinals.LargePowerSingularMerge
public import TopologyByExample.Cardinals.LargePowerTree
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.LargePowerBranchClassification`

Sparse DAG bundle of 7 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerBranch
section _Consolidated_001

/-!
# Branch families with simultaneous high splits

A family of binary branches has simultaneous high splits when any large
family of finite tuples has two members differing only at pairs with high
first splitting coordinates. We use this property to construct an ordered
set of neighbourhood tests with small cellularity in all finite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.BranchTests

/-- Coordinates of the first full binary tree with more than continuum many branches. -/
abbrev I := NodeTree.Coord

/-- An entire branch of the binary tree. -/
abbrev Branch := I → Bool

/-- Pairs of equal branches or pairs whose first split has color at least n. -/
def High (color : I → ℕ) (n : ℕ) (x y : Branch) : Prop :=
  ∀ i : I, (∀ j < i, x j = y j) → x i ≠ y i → n ≤ color i

/-- A family of successor size with simultaneous high splits in every finite power. -/
structure Family where
  /-- A coloring of the levels of the tree. -/
  color : I → ℕ
  /-- The selected branches. -/
  B : Set Branch
  /-- There are continuum-successor many selected branches. -/
  mk_B : #B = Order.succ 𝔠
  /-- Two distinct tuples with high first splits in every differing position. -/
  rich : ∀ {J : Type} [Finite J] (E : Set (J → B)), 𝔠 < #E → ∀ n : ℕ,
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, High color n (x j).val (y j).val

end TopologyByExample.Cardinals.BranchTests

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerBranchMerge
section _Consolidated_002

/-!
# Ordered tests at the first height beyond the continuum

At the first height where the binary tree has more than continuum many
branches, there are only continuum many countably generated nodes. Retain
all nodes approached by the given family of branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests

open NodeTree (Node Near)

theorem mk_restrictions (t : I) : #(Iic t → Bool) ≤ 𝔠 := by
  let g (u : Iic t → Bool) : Node I :=
    ⟨Iic t, (fun i ↦ if h : i ∈ Iic t then u ⟨i, h⟩ else false),
      ⟨fun _ ↦ t, fun i ↦ ⟨fun hi ↦ ⟨0, hi⟩, fun ⟨_, h⟩ ↦ h⟩⟩,
      fun _ h ↦ dite_eq_right h⟩
  have hi : Injective g := by
    intro x y he
    funext i
    simpa [g, i.property] using congrFun (congrArg Node.bits he) i.val
  exact (mk_le_of_injective hi).trans_eq NodeTree.mk_node

/-- The ordered system of neighbourhood tests associated with a branch family. -/
def scheme (f : Family) : Layers.Scheme 𝔠 (Order.succ 𝔠) :=
  Layers.Branches.scheme {
    I := I
    color := f.color
    B := f.B
    infinite := aleph0_le_continuum
    le := Order.le_succ _
    mk_I := NodeTree.mk_coord.le.trans (BranchCube.height_le _)
    mk_B := f.mk_B
    prefixes := fun i ↦ (mk_set_le _).trans (mk_restrictions i)
    rich := f.rich
    anchors := {s | ∀ i ∈ s.dom, ∃ b : f.B, Near s i b.val}
    mk_anchors := (mk_set_le _).trans_eq NodeTree.mk_node
    approach := fun _ h ↦ h
    capture := by
      intro E he
      have hE := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans he.le)
      have hinf : E.Infinite := infinite_coe_iff.mp hE
      obtain ⟨s, hs⟩ := NodeTree.exists_accumulation_node
        (hinf.image Subtype.val_injective.injOn)
      refine ⟨s, ?_, ?_⟩
      · intro i hi
        obtain ⟨_, ⟨b, _, rfl⟩, hb⟩ := hs i hi
        exact ⟨b, hb⟩
      intro i hi
      obtain ⟨_, ⟨b, hb, rfl⟩, h⟩ := hs i hi
      exact ⟨b, hb, h⟩ }

assert_standard_axioms scheme

end TopologyByExample.Cardinals.BranchTests

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerBranchFamilyCones
section _Consolidated_003

/-!
# Avoiding low splits in finite powers of a binary tree

Use cones determined by bounded prefixes of branches. A set of tuples
without two simultaneous high splits misses a smaller box in every box.
This remains true for its closure. Fixing a cone in one slot, the tuples
whose sections contain that cone again form a nowhere dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests.Selection

/-- Shared prefix through the indicated coordinate. -/
def Agree (i : I) (x y : Branch) : Prop := ∀ j ≤ i, x j = y j

theorem Agree.symm {i : I} {x y : Branch} (h : Agree i x y) : Agree i y x :=
  fun j hj ↦ (h j hj).symm

theorem Agree.trans {i : I} {x y z : Branch} (h : Agree i x y) (h' : Agree i y z) :
    Agree i x z := fun j hj ↦ (h j hj).trans (h' j hj)

theorem Agree.mono {i j : I} {x y : Branch} (h : Agree i x y) (hj : j ≤ i) : Agree j x y :=
  fun k hk ↦ h k (hk.trans hj)

/-- The prefixes of nonzero successor length. -/
abbrev Prefix := Σ i : I, Iic i → Bool

/-- Record a prefix. -/
def takePrefix (i : I) (x : Branch) : Prefix := ⟨i, fun j ↦ x j.val⟩

theorem prefix_eq_iff (i : I) (x y : Branch) : takePrefix i x = takePrefix i y ↔ Agree i x y := by
  simp only [takePrefix, Sigma.mk.injEq, heq_eq_eq, true_and]
  exact ⟨fun h j hj ↦ congrFun h ⟨j, hj⟩, fun h ↦ funext fun j ↦ h _ j.property⟩

theorem mk_prefix_le : #Prefix ≤ 𝔠 := by
  have hi : #I ≤ 𝔠 := NodeTree.mk_coord.le.trans (BranchCube.height_le _)
  have h (i : I) : #(Iic i → Bool) ≤ 𝔠 := by
    have hlt := Cardinal.mk_Iic_lt i (by rw [NodeTree.mk_coord, Ordinal.type_toType])
      (aleph0_le_mk I)
    rw [NodeTree.mk_coord] at hlt
    simp only [mk_arrow, mk_bool, lift_id]
    by_contra! he
    exact hlt.not_ge (csInf_le' (show #(Iic i) ∈ {μ : Cardinal.{0} | 𝔠 < 2 ^ μ} from he))
  rw [Prefix, mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' hi (ciSup_le' h)).trans_eq continuum_mul_self)

theorem mk_fun_le {A B : Type} (ha : #A ≤ ℵ₀) (hb : #B ≤ 𝔠) : #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hb).trans ((power_le_power_left continuum_pos.ne' ha).trans_eq
    continuum_power_aleph0)

theorem mk_pair_le {A B : Type} (ha : #A ≤ 𝔠) (hb : #B ≤ 𝔠) : #(A × B) ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' ha hb).trans_eq continuum_mul_self

theorem mk_sigma_le {A : Type} {B : A → Type} (ha : #A ≤ 𝔠) (hb : ∀ a, #(B a) ≤ 𝔠) :
    #(Σ a, B a) ≤ 𝔠 := by
  rw [mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' ha (ciSup_le' hb)).trans_eq continuum_mul_self)

/-- A branch set can be avoided by extending any bounded prefix. -/
def Avoidable (s : Set Branch) : Prop :=
  ∀ i x, ∃ j y, i ≤ j ∧ Agree i y x ∧ ∀ z, Agree j z y → z ∉ s

/-- A tuple set misses some smaller box inside every nonempty box. -/
def Thin {n : ℕ} (S : Set (Fin n → Branch)) : Prop :=
  ∀ i (x : Fin n → Branch), ∃ j, ∃ y : Fin n → Branch,
    i ≤ j ∧ (∀ t, Agree i (y t) (x t)) ∧
    ∀ z, (∀ t, Agree j (z t) (y t)) → z ∉ S

/-- Sets of finite lists of prefixes encode all closed sets in all finite powers. -/
abbrev Code := Set (Σ n : ℕ, Fin n → Prefix)

theorem mk_code_le (h : 2 ^ (𝔠 : Cardinal.{0}) = Order.succ 𝔠) :
    #Code ≤ Order.succ 𝔠 := by
  rw [Code, mk_set, ← h]
  exact power_le_power_left (by norm_num) (mk_sigma_le (mk_nat.le.trans aleph0_le_continuum)
    (fun _ ↦ mk_fun_le mk_le_aleph0 mk_prefix_le))

variable {n : ℕ}

/-- A tuple passes a code if every bounded prefix occurs in it. -/
def passes (D : Code) (x : Fin n → Branch) : Prop :=
  ∀ i, (⟨n, fun j ↦ takePrefix i (x j)⟩ : Σ k, Fin k → Prefix) ∈ D

/-- The common prefixes of some tuple from S. -/
def record (S : Set (Fin n → Branch)) : Code :=
  {p | ∃ x ∈ S, ∃ i, p = ⟨n, fun j ↦ takePrefix i (x j)⟩}

theorem passes_record {x : Fin n → Branch} {S : Set (Fin n → Branch)} (hx : x ∈ S) :
    passes (record S) x := fun i ↦ ⟨x, hx, i, rfl⟩

theorem Thin.record {S : Set (Fin (n + 1) → Branch)} (hS : Thin S) :
    Thin {x : Fin (n + 1) → Branch | passes (Selection.record S) x} := by
  intro i x
  obtain ⟨j, y, hij, hy, h⟩ := hS i x
  refine ⟨j, y, hij, hy, fun z hz he ↦ ?_⟩
  obtain ⟨u, hu, k, hk⟩ := he j
  have ht : (fun t ↦ takePrefix j (z t)) = (fun t ↦ takePrefix k (u t)) :=
    eq_of_heq (Sigma.mk.inj hk).2
  have hejk : j = k := congrArg Sigma.fst (congrFun ht 0)
  subst k
  exact h u (fun t ↦ ((prefix_eq_iff _ _ _).mp (congrFun ht t)).symm.trans (hz t)) hu

/-- Put a single branch in the selected position. -/
def put (t : Fin (n + 1)) (b : Branch) (x : Fin n → Branch) : Fin (n + 1) → Branch :=
  t.insertNth (α := fun _ ↦ Branch) b x

@[simp] theorem put_self (t : Fin (n + 1)) (b : Branch) (x : Fin n → Branch) :
    put t b x t = b := Fin.insertNth_apply_same ..

@[simp] theorem put_other (t : Fin (n + 1)) (b : Branch) (x : Fin n → Branch) (j : Fin n) :
    put t b x (t.succAbove j) = x j := Fin.insertNth_apply_succAbove ..

/-- A section in one position of a coded closed set. -/
def fiber (D : Code) (t : Fin (n + 1)) (x : Fin n → Branch) : Set Branch :=
  {b | passes D (put t b x)}

/-- The tuples at which the section contains a given cone. -/
def derivative (D : Code) (t : Fin (n + 1)) (p : Prefix) : Set (Fin n → Branch) :=
  {x | ∀ b, takePrefix p.1 b = p → b ∈ fiber D t x}

theorem avoidable_of_no_cone (D : Code) (t : Fin (n + 1)) (x : Fin n → Branch)
    (h : ∀ p, x ∉ derivative D t p) : Avoidable (fiber D t x) := by
  intro i a
  have hn : ¬ ∀ b, takePrefix i b = takePrefix i a → b ∈ fiber D t x := h (takePrefix i a)
  obtain ⟨b, hb'⟩ := not_forall.mp hn
  obtain ⟨hb, he⟩ := not_imp.mp hb'
  obtain ⟨j, hj⟩ := not_forall.mp he
  refine ⟨max i j, b, le_max_left _ _, (prefix_eq_iff _ _ _).mp hb, fun c hc h' ↦ hj ?_⟩
  have hh : (fun k ↦ takePrefix j (put t b x k)) = (fun k ↦ takePrefix j (put t c x k)) := by
    funext k
    rcases t.eq_self_or_eq_succAbove k with rfl | ⟨l, rfl⟩
    · simpa using (prefix_eq_iff j b c).mpr (hc.symm.mono (le_max_right _ _))
    · simp
  rw [hh]
  exact h' j

theorem thin_derivative (D : Code) (t : Fin (n + 1)) (p : Prefix)
    (h : Thin {x : Fin (n + 1) → Branch | passes D x}) : Thin (derivative D t p) := by
  classical
  let b : Branch := fun j ↦ if hj : j ≤ p.1 then p.2 ⟨j, hj⟩ else false
  have hb : takePrefix p.1 b = p := by
    obtain ⟨a, f⟩ := p
    simp only [takePrefix, b, Sigma.mk.injEq, heq_eq_eq, true_and]
    exact funext fun j ↦ dite_eq_left j.property
  intro i x
  obtain ⟨j, y, hj, hy, he⟩ := h (max i p.1) (put t b x)
  refine ⟨j, y ∘ t.succAbove, (le_max_left _ _).trans hj, ?_, ?_⟩
  · intro k
    simpa using (hy (t.succAbove k)).mono (le_max_left _ _)
  · intro z hz hd
    have hp : takePrefix p.1 (y t) = p := by
      apply Eq.trans _ hb
      apply (prefix_eq_iff _ _ _).mpr
      simpa using (hy t).mono (le_max_right _ _)
    refine he (put t (y t) z) ?_ (hd (y t) hp)
    intro k
    rcases t.eq_self_or_eq_succAbove k with rfl | ⟨l, rfl⟩
    · simp [Agree]
    · simpa using hz l

end TopologyByExample.Cardinals.BranchTests.Selection

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.LargePowerBranchFamilySelect
section _Consolidated_004

/-!
# A sequence of branches avoiding all earlier nowhere dense sections

Recursion along the levels of the tree produces a branch avoiding a
prescribed family of nowhere dense sets. At each stage in the longer
sequence of branches apply this to all avoidable sections of earlier
codes, as well as to the singletons of all earlier branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests.Selection

/-- Sufficient cardinal arithmetic for the recursion. -/
structure Arithmetic : Prop where
  /-- All proper levels have cardinality at most the continuum, and the
  height itself reaches the continuum. -/
  height : BranchCube.height 𝔠 = 𝔠
  /-- The height is regular. -/
  regular : Cardinal.IsRegular (𝔠 : Cardinal.{0})
  /-- The number of codes is small enough to list in continuum-successor steps. -/
  power : 2 ^ (𝔠 : Cardinal.{0}) = Order.succ 𝔠

theorem arithmetic_of_gch (h : GCH.{0}) : Arithmetic := by
  refine ⟨le_antisymm (BranchCube.height_le _) ?_, ?_, h _ aleph0_le_continuum⟩
  · by_contra! hlt
    exact (BranchCube.lt_power_height 𝔠).not_ge
      ((h _ (BranchCube.aleph0_le_height aleph0_le_continuum)).le.trans
        (Order.succ_le_of_lt hlt))
  · rw [ch_of_gch h]
    exact Cardinal.isRegular_aleph_one

theorem mk_I (h : Arithmetic) : #I = 𝔠 := NodeTree.mk_coord.trans h.height

theorem mk_before (j : I) : #(Iio j) < #I :=
  Cardinal.mk_Iio_lt j (by rw [NodeTree.mk_coord, Ordinal.type_toType])

private theorem bound (h : Arithmetic) (j : I) (p : Iio j → I) : ∃ i, ∀ t, p t ≤ i := by
  have hc : Order.cof I = 𝔠 := by
    rw [Ordinal.cof_toType, h.height, h.regular.cof_ord]
  have hn : ¬ IsCofinal (range p) := by
    intro he
    exact (mk_before j).not_ge
      ((mk_I h).le.trans (hc.ge.trans ((Order.cof_le he).trans mk_range_le)))
  obtain ⟨i, hi⟩ := not_isCofinal_iff.mp hn
  exact ⟨i, fun t ↦ (hi _ (mem_range_self t)).le⟩

/-- A pair is a branch together with the last coordinate to be preserved. -/
abbrev Choice := I × Branch

/-- Earlier choices must agree on their fixed coordinates. -/
def Coherent {J : Type} [LinearOrder J] (p : J → Choice) : Prop :=
  ∀ i j, i < j → (p i).1 ≤ (p j).1 ∧ Agree (p i).1 (p j).2 (p i).2

private theorem stitch {J : Type} [LinearOrder J] {p : J → Choice} (hp : Coherent p) :
    ∃ b, ∀ i, Agree (p i).1 b (p i).2 := by
  have hh (k : I) : ∃ v : Bool, ∀ i, k ≤ (p i).1 → v = (p i).2 k := by
    by_cases h : ∃ i, k ≤ (p i).1
    · obtain ⟨i, hi⟩ := h
      refine ⟨(p i).2 k, fun j hj ↦ ?_⟩
      rcases lt_trichotomy i j with hij | rfl | hji
      · exact ((hp i j hij).2 k hi).symm
      · rfl
      · exact (hp j i hji).2 k hj
    · exact ⟨false, fun i hi ↦ (h ⟨i, hi⟩).elim⟩
  choose b hb using hh
  exact ⟨b, fun i k hk ↦ hb k i hk⟩

private theorem extend (h : Arithmetic) (j : I) (p : Iio j → Choice)
    (s : Set Branch) (hs : Avoidable s) :
    ∃ q : Choice, (∀ z, Agree q.1 z q.2 → z ∉ s) ∧
      (Coherent p → ∀ i, (p i).1 ≤ q.1 ∧ Agree (p i).1 q.2 (p i).2) := by
  obtain ⟨k, hk⟩ := bound h j (fun i ↦ (p i).1)
  by_cases hp : Coherent p
  · obtain ⟨b, hb⟩ := stitch hp
    obtain ⟨l, y, hl, hy, he⟩ := hs k b
    exact ⟨(l, y), he, fun _ i ↦ ⟨(hk i).trans hl, (hy.mono (hk i)).trans (hb i)⟩⟩
  · obtain ⟨l, y, -, -, he⟩ := hs k (fun _ ↦ false)
    exact ⟨(l, y), he, fun hc ↦ (hp hc).elim⟩

theorem avoid_all (h : Arithmetic) (s : I → Set Branch) (hs : ∀ i, Avoidable (s i)) :
    ∃ b, ∀ i, b ∉ s i := by
  let F (j : I) (p : ∀ i, i < j → Choice) :=
    (extend h j (fun i ↦ p i.val i.property) (s j) (hs j)).choose
  let q := wellFounded_lt.fix F
  have he (j : I) : q j = F j (fun i _ ↦ q i) := WellFounded.fix_eq _ _ _
  have hc : Coherent q := by
    suffices hh : ∀ j i, i < j →
        (q i).1 ≤ (q j).1 ∧ Agree (q i).1 (q j).2 (q i).2 from fun i j ↦ hh j i
    intro j
    induction j using WellFoundedLT.induction with
    | ind j ih =>
      have hp : Coherent (fun i : Iio j ↦ q i.val) :=
        fun i k ↦ ih k.val k.property i.val
      intro i hi
      rw [he j]
      exact (extend h j _ (s j) (hs j)).choose_spec.2 hp ⟨i, hi⟩
  obtain ⟨b, hb⟩ := stitch hc
  refine ⟨b, fun i ↦ ?_⟩
  have hi := hb i
  rw [he i] at hi
  exact (extend h i (fun j ↦ q j.val) (s i) (hs i)).choose_spec.1 b hi

/-- Handle at most continuum many requests, ignoring non-avoidable ones. -/
theorem avoid_family (h : Arithmetic) {J : Type} (hj : #J ≤ 𝔠) (s : J → Set Branch) :
    ∃ b, ∀ j, Avoidable (s j) → b ∉ s j := by
  classical
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp (hj.trans_eq (mk_I h).symm)
  let t (j : J) : Set Branch := if Avoidable (s j) then s j else ∅
  let u := Function.extend f t (fun _ ↦ ∅)
  have hempty : Avoidable ∅ := fun i x ↦ ⟨i, x, le_rfl, fun _ _ ↦ rfl, fun _ _ ↦ id⟩
  have hu (i : I) : Avoidable (u i) := by
    by_cases hi : i ∈ range f
    · obtain ⟨j, rfl⟩ := hi
      rw [show u (f j) = t j from f.injective.extend_apply _ _ _]
      unfold t
      split
      · assumption
      · exact hempty
    · rw [show u i = ∅ from Function.extend_apply' _ _ _ hi]
      exact hempty
  obtain ⟨b, hb⟩ := avoid_all h u hu
  refine ⟨b, fun j hj ↦ ?_⟩
  simpa only [u, f.injective.extend_apply, t, ite_eq_left hj] using hb (f j)

theorem exists_later (i : I) : ∃ j, i < j := by
  by_contra! h
  have hlt := Cardinal.mk_Iic_lt i (by rw [NodeTree.mk_coord, Ordinal.type_toType])
    (aleph0_le_mk I)
  rw [show Iic i = Set.univ from eq_univ_of_forall h, mk_univ] at hlt
  exact lt_irrefl _ hlt

theorem avoid_singleton (y : Branch) : Avoidable {y} := by
  intro i x
  obtain ⟨j, hj⟩ := exists_later i
  refine ⟨j, fun k ↦ if k = j then !(y j) else x k, hj.le, ?_, ?_⟩
  · exact fun k hk ↦ ite_eq_right (hk.trans_lt hj).ne
  · rintro _ hz (rfl : _ = y)
    simpa using hz j le_rfl

/-- The indices of the selected branches. -/
abbrev Stage := SuccOrdIdx (𝔠 : Cardinal.{0})

private abbrev Request (a : Stage) :=
  Iio a ⊕ (Iio a × (Σ n : ℕ, Fin (n + 1) × (Fin n → Iio a)))

private theorem mk_request (a : Stage) : #(Request a) ≤ 𝔠 := by
  have hi := mk_Iio_succOrdIdx_le a
  rw [Request, mk_sum, lift_id, lift_id]
  refine (add_le_add hi (mk_pair_le hi ?_)).trans_eq (add_eq_self aleph0_le_continuum)
  exact mk_sigma_le (mk_nat.le.trans aleph0_le_continuum) fun _ ↦
    mk_pair_le (mk_le_aleph0.trans aleph0_le_continuum) (mk_fun_le mk_le_aleph0 hi)

private def request (e : Stage → Code) (a : Stage) (p : Iio a → Branch) :
    Request a → Set Branch
  | .inl j => {p j}
  | .inr (j, ⟨_, t, x⟩) => fiber (e j.val) t (p ∘ x)

/-- Each branch avoids all avoidable sections of earlier codes evaluated
at arbitrary tuples of earlier branches. -/
structure Sequence where
  /-- The enumeration of codes. -/
  code : Stage → Code
  /-- Every closed set has a code reached by the enumeration. -/
  onto : Surjective code
  /-- The sequence of distinct branches. -/
  branch : Stage ↪ Branch
  /-- Avoidance of earlier sections. -/
  avoids : ∀ {n : ℕ} (a b : Stage), b < a → ∀ (t : Fin (n + 1)) (x : Fin n → Iio a),
    Avoidable (fiber (code b) t (fun k ↦ branch (x k).val)) →
      branch a ∉ fiber (code b) t (fun k ↦ branch (x k).val)

theorem exists_sequence (h : Arithmetic) : Nonempty Sequence := by
  classical
  obtain ⟨g⟩ := (Cardinal.le_def _ _).mp ((mk_code_le h.power).trans_eq
    (mk_succOrdIdx 𝔠).symm)
  let e : Stage → Code := invFun g
  have he : Surjective e := (leftInverse_invFun g.injective).surjective
  let F (j : Stage) (p : ∀ i, i < j → Branch) :=
    (avoid_family h (mk_request j) (request e j (fun i ↦ p i.val i.property))).choose
  let b := wellFounded_lt.fix F
  have hb (j : Stage) : b j = F j (fun i _ ↦ b i) := WellFounded.fix_eq _ _ _
  have ha (j : Stage) (r : Request j) :
      Avoidable (request e j (fun i ↦ b i.val) r) → b j ∉ request e j (fun i ↦ b i.val) r := by
    intro hr
    rw [hb j]
    exact (avoid_family h (mk_request j) (request e j (fun i ↦ b i.val))).choose_spec r hr
  have hne (i j : Stage) (hij : i < j) : b j ≠ b i :=
    ha j (.inl ⟨i, hij⟩) (avoid_singleton _)
  have hinj : Injective b := by
    intro i j h'
    rcases lt_trichotomy i j with hlt | heq | hgt
    · exact (hne i j hlt h'.symm).elim
    · exact heq
    · exact (hne j i hgt h').elim
  exact ⟨e, he, ⟨b, hinj⟩, fun {n} a c hca t x ↦ ha a (.inr (⟨c, hca⟩, ⟨n, t, x⟩))⟩

end TopologyByExample.Cardinals.BranchTests.Selection

end
end _Consolidated_004

-- Source: TopologyByExample.Cardinals.LargePowerBranchFamilyAvoid
section _Consolidated_005

/-!
# Avoidance by late tuples of distinct branches

Induction on the number of slots suffices. For each possible last slot
and each prefix, remove the exceptional indices for the derivative at
that cone. At the largest index in a tuple the corresponding section
was therefore avoidable, so the whole tuple misses the given set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests.Selection

theorem mk_union_le_continuum {X : Type} {s t : Set X} (hs : #s ≤ 𝔠) (ht : #t ≤ 𝔠) :
    #(s ∪ t : Set X) ≤ 𝔠 :=
  (mk_union_le s t).trans ((add_le_add hs ht).trans_eq (add_eq_self aleph0_le_continuum))

theorem mk_iUnion_le_continuum {X J : Type} {s : J → Set X} (hj : #J ≤ 𝔠)
    (hs : ∀ j, #(s j) ≤ 𝔠) : #(⋃ j, s j) ≤ 𝔠 :=
  (mk_iUnion_le _).trans ((mul_le_mul' hj (ciSup_le' hs)).trans_eq continuum_mul_self)

theorem Sequence.avoid (u : Sequence) {n : ℕ} (E : Set (Fin n → Branch)) (hE : Thin E) :
    ∃ bad : Set Stage, #bad ≤ 𝔠 ∧ ∀ x : Fin n → Stage,
      Injective x → (∀ t, x t ∉ bad) → (fun t ↦ u.branch (x t)) ∉ E := by
  induction n with
  | zero =>
    refine ⟨∅, by simp, fun x _ _ hx ↦ ?_⟩
    obtain ⟨_, _, -, -, he⟩ := hE (Classical.arbitrary I) (fun t ↦ u.branch (x t))
    exact he _ (fun t ↦ Fin.elim0 t) hx
  | succ n ih =>
    let D := record E
    obtain ⟨a, ha⟩ := u.onto D
    have h (p : Fin (n + 1) × Prefix) :=
      ih _ (thin_derivative D p.1 p.2 hE.record)
    choose s hs hex using h
    let bad := Iic a ∪ ⋃ p, s p
    have hb : #bad ≤ 𝔠 := mk_union_le_continuum
      (mk_Iic_succOrdIdx_le aleph0_le_continuum a)
      (mk_iUnion_le_continuum (mk_pair_le (mk_le_aleph0.trans aleph0_le_continuum)
        mk_prefix_le) hs)
    refine ⟨bad, hb, fun x hx hg hmem ↦ ?_⟩
    obtain ⟨t, -, ht⟩ := Finset.univ.exists_max_image x Finset.univ_nonempty
    have hta : a < x t := lt_of_not_ge fun he ↦ hg t (Or.inl he)
    have hlt (k : Fin n) : x (t.succAbove k) < x t :=
      lt_of_le_of_ne (ht _ (Finset.mem_univ _)) (hx.ne (Fin.succAbove_ne _ _))
    let y (k : Fin n) : Iio (x t) := ⟨x (t.succAbove k), hlt k⟩
    let z (k : Fin n) := u.branch (y k).val
    have hy : Avoidable (fiber D t z) := by
      apply avoidable_of_no_cone
      intro p
      exact hex (t, p) (x ∘ t.succAbove) (hx.comp Fin.succAbove_right_injective)
        (fun k hk ↦ hg _ (Or.inr (mem_iUnion.mpr ⟨(t, p), hk⟩)))
    have hn : u.branch (x t) ∉ fiber D t z := by
      rw [← ha] at hy ⊢
      exact u.avoids _ _ hta t y hy
    apply hn
    change passes D (put t (u.branch (x t)) z)
    have eq : put t (u.branch (x t)) z = fun k ↦ u.branch (x k) := by
      funext k
      rcases t.eq_self_or_eq_succAbove k with rfl | ⟨i, rfl⟩
      · exact put_self ..
      · exact put_other ..
    rw [eq]
    exact passes_record hmem

/-- The level coloring takes arbitrarily large values above any cutoff. -/
def Unbounded (color : I → ℕ) : Prop := ∀ i n, ∃ j > i, n ≤ color j

theorem exists_color : ∃ color : I → ℕ, Unbounded color := by
  have he : #(I × ℕ) = #I := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mul_eq_max (aleph0_le_mk I) le_rfl,
      max_eq_left (aleph0_le_mk I)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun j ↦ (e.symm j).2, fun i n ↦ ?_⟩
  have h : ∃ k, i < e (k, n) := by
    by_contra! hn
    let f (k : I) : Iic i := ⟨e (k, n), hn k⟩
    have hf : Injective f := fun _ _ h ↦
      congrArg Prod.fst (e.injective (congrArg Subtype.val h))
    exact (mk_Iic_lt i (by rw [NodeTree.mk_coord, Ordinal.type_toType])
      (aleph0_le_mk I)).not_ge (mk_le_of_injective hf)
  obtain ⟨k, hk⟩ := h
  exact ⟨e (k, n), hk, by simp⟩

variable {color : I → ℕ} {n : ℕ}

/-- Split every coordinate at the same high level to find two separate
subboxes, one of which misses the set. -/
theorem thin_of_no_pair (hc : Unbounded color) (N : ℕ)
    (E : Set (Fin (n + 1) → Branch))
    (h : ∀ x ∈ E, ∀ y ∈ E, x ≠ y → (∀ t, High color N (x t) (y t)) → False) :
    Thin E := by
  intro i x
  obtain ⟨j, hj, hN⟩ := hc i N
  let b (v : Bool) (t : Fin (n + 1)) : Branch := fun k ↦ if k = j then v else x t k
  have hs (v : Bool) (t : Fin (n + 1)) : Agree i (b v t) (x t) :=
    fun k hk ↦ ite_eq_right (hk.trans_lt hj).ne
  suffices he : ∃ v, ∀ z : Fin (n + 1) → Branch,
      (∀ t, Agree j (z t) (b v t)) → z ∉ E by
    obtain ⟨v, hv⟩ := he
    exact ⟨j, b v, hj.le, hs v, hv⟩
  by_contra! hn
  obtain ⟨y, hy, hym⟩ := hn false
  obtain ⟨z, hz, hzm⟩ := hn true
  have hne (t) : y t j ≠ z t j := by rw [hy t j le_rfl, hz t j le_rfl]; simp [b]
  have heq (t) (k) (hk : k < j) : y t k = z t k := by
    rw [hy t k hk.le, hz t k hk.le]
    simp [b, hk.ne]
  apply h y hym z hzm (fun eq ↦ hne 0 (congrFun (congrFun eq 0) j))
  intro t k hprev hd
  rcases lt_trichotomy k j with hlt | rfl | hgt
  · exact (hd (heq t k hlt)).elim
  · exact hN
  · exact (hne t (hprev j hgt)).elim

end TopologyByExample.Cardinals.BranchTests.Selection

end
end _Consolidated_005

-- Source: TopologyByExample.Cardinals.LargePowerBranchFamily
section _Consolidated_006

/-!
# Simultaneous high splits under GCH

A large family of finite tuples has two members splitting high in all
differing positions. Drop any slot constant or repeated on a large
subfamily, then apply avoidance to an injective tuple whose indices all
avoid the small exceptional set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests

namespace Selection

private theorem exists_good_row {n : ℕ} {A : Type} (ha : 𝔠 < #A) (f : A → Fin n → Stage)
    (hf : ∀ i b, #{a | f a i = b} ≤ 𝔠)
    (hg : ∀ i j, i ≠ j → #{a | f a i = f a j} ≤ 𝔠)
    {bad : Set Stage} (hb : #bad ≤ 𝔠) :
    ∃ a, Injective (f a) ∧ ∀ i, f a i ∉ bad := by
  let S (x : Fin n × bad) := {a | f a x.1 = x.2.val}
  let T (x : Fin n × Fin n) := {a | x.1 ≠ x.2 ∧ f a x.1 = f a x.2}
  have hn : #(Fin n) ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
  have hs : #(⋃ x, S x) ≤ 𝔠 :=
    mk_iUnion_le_continuum (mk_pair_le hn hb) (fun x ↦ hf _ _)
  have ht : #(⋃ x, T x) ≤ 𝔠 := by
    apply mk_iUnion_le_continuum (mk_pair_le hn hn)
    intro x
    by_cases he : x.1 = x.2
    · simp [T, he]
    · refine le_trans (mk_le_mk_of_subset ?_) (hg _ _ he)
      exact fun _ h ↦ h.2
  have hh : ∃ a, a ∉ (⋃ x, S x) ∪ ⋃ x, T x := by
    by_contra! hbad
    have hle := mk_union_le_continuum hs ht
    rw [eq_univ_of_forall hbad, mk_univ] at hle
    exact ha.not_ge hle
  obtain ⟨a, h⟩ := hh
  refine ⟨a, fun i j he ↦ ?_, fun i hi ↦ h (Or.inl (mem_iUnion.mpr ⟨(i, ⟨_, hi⟩), rfl⟩))⟩
  by_contra hne
  exact h (Or.inr (mem_iUnion.mpr ⟨(i, j), hne, he⟩))

private theorem high_self (color : I → ℕ) (N : ℕ) (b : Branch) : High color N b b :=
  fun _ _ h ↦ (h rfl).elim

/-- Simultaneous high splits for any large indexed family, with repetitions allowed. -/
theorem Sequence.rich (u : Sequence) {color : I → ℕ} (hc : Unbounded color) (N : ℕ)
    {n : ℕ} {A : Type} (ha : 𝔠 < #A) (f : A → Fin n → Stage) :
    ∃ a b, a ≠ b ∧ ∀ t, High color N (u.branch (f a t)) (u.branch (f b t)) := by
  induction n generalizing A with
  | zero =>
    have : Infinite A := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans ha.le)
    obtain ⟨a, b, hab⟩ := exists_pair_ne A
    exact ⟨a, b, hab, fun t ↦ Fin.elim0 t⟩
  | succ n ih =>
    have drop (i : Fin (n + 1)) (S : Set A) (hs : 𝔠 < #S) :
        ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ ∀ t, t ≠ i →
          High color N (u.branch (f a t)) (u.branch (f b t)) := by
      obtain ⟨a, b, hab, h⟩ := ih hs (fun a ↦ f a.val ∘ i.succAbove)
      refine ⟨a, a.property, b, b.property, fun he ↦ hab (Subtype.ext he), fun t ht ↦ ?_⟩
      obtain ⟨j, rfl⟩ := (i.eq_self_or_eq_succAbove t).resolve_left ht
      exact h j
    by_cases hs : ∃ i c, 𝔠 < #{a | f a i = c}
    · obtain ⟨i, c, h⟩ := hs
      obtain ⟨a, ha, b, hb, hab, hh⟩ := drop i _ h
      refine ⟨a, b, hab, fun t ↦ ?_⟩
      rcases eq_or_ne t i with rfl | hne
      · rw [show f a t = c from ha, show f b t = c from hb]
        exact high_self _ _ _
      · exact hh t hne
    by_cases ht : ∃ i j, i ≠ j ∧ 𝔠 < #{a | f a i = f a j}
    · obtain ⟨i, j, hne, h⟩ := ht
      obtain ⟨a, ha, b, hb, hab, hh⟩ := drop i _ h
      refine ⟨a, b, hab, fun t ↦ ?_⟩
      rcases eq_or_ne t i with rfl | hti
      · rw [show f a t = f a j from ha, show f b t = f b j from hb]
        exact hh j (Ne.symm hne)
      · exact hh t hti
    let g (a : A) (t : Fin (n + 1)) := u.branch (f a t)
    by_contra hn
    have hE : Thin (range g) := by
      apply thin_of_no_pair hc N
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne hgood
      exact hn ⟨a, b, fun he ↦ hne (congrArg g he), hgood⟩
    obtain ⟨bad, hb, hbad⟩ := u.avoid _ hE
    push Not at hs ht
    obtain ⟨a, hi, hx⟩ := exists_good_row ha f hs ht hb
    exact hbad (f a) hi hx (mem_range_self a)

theorem Sequence.family (u : Sequence) : Nonempty Family := by
  obtain ⟨color, hc⟩ := exists_color
  let B := range u.branch
  have hm : #B = Order.succ 𝔠 :=
    (mk_range_eq _ u.branch.injective).trans (mk_succOrdIdx _)
  refine ⟨color, B, hm, ?_⟩
  intro J _ E he N
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin J
  let idx : B → Stage := fun b ↦ b.property.choose
  have hi (b : B) : u.branch (idx b) = b.val := b.property.choose_spec
  obtain ⟨a, b, hab, h⟩ := u.rich hc N he (fun x t ↦ idx (x.val (e.symm t)))
  refine ⟨a, a.property, b, b.property, fun h ↦ hab (Subtype.ext h), fun j ↦ ?_⟩
  simpa only [hi, e.symm_apply_apply] using h (e j)

end Selection

/-- A regular continuum with no smaller cardinal of larger power set
and with the continuum-successor power set supplies the required family. -/
theorem exists_family_of_arithmetic (h : Selection.Arithmetic) : Nonempty Family := by
  obtain ⟨u⟩ := Selection.exists_sequence h
  exact u.family

/-- GCH gives a family of continuum-successor many branches with
simultaneous high splits in every finite power. -/
theorem exists_family (hGCH : GCH.{0}) : Nonempty Family :=
  exists_family_of_arithmetic (Selection.arithmetic_of_gch hGCH)

assert_standard_axioms exists_family

end TopologyByExample.Cardinals.BranchTests

end
end _Consolidated_006

-- Source: TopologyByExample.Cardinals.LargePowerBranchClassification
section _Consolidated_007

/-!
# Exact classification of the Classic Six under GCH

A family with simultaneous high splits provides the missing first-countable
space. Thus under GCH every order satisfying the necessary inequalities and
the arithmetic restrictions occurs, without any further combinatorial
assumption.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

/-- The branch construction needs only arithmetic at and below the continuum. -/
theorem smallDegree_of_arithmetic (h : BranchTests.Selection.Arithmetic) :
    Realised smallDegree := by
  obtain ⟨f⟩ := BranchTests.exists_family_of_arithmetic h
  exact BranchTests.rank_of_scheme (BranchTests.scheme f)

/-- First countability with c = L = 𝔠 strictly smaller than d = w = |X|. -/
theorem smallDegree_of_gch (h : GCH.{0}) : Realised smallDegree :=
  smallDegree_of_arithmetic (BranchTests.Selection.arithmetic_of_gch h)

/-- Under GCH the 304 candidates are exactly the orders of infinite Hausdorff spaces. -/
theorem gch_classification (h : GCH.{0}) :
    realisedRows.ncard = 304 ∧ ∀ r : Rank8, Realised r ↔ r ∈ gchCandidates :=
  ⟨(core_exact h).mpr (smallDegree_of_gch h), fun _ ↦ realised_iff h (smallDegree_of_gch h)⟩

assert_standard_axioms smallDegree_of_arithmetic
assert_standard_axioms gch_classification

end TopologyByExample.Cardinals.Coverage

end
end _Consolidated_007
