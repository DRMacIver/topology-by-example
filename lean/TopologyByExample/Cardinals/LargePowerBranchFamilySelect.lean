/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerBranchFamilyCones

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
