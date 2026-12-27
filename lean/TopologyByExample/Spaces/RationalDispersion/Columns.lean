/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Data.Nat.Pairing

/-!
# Marked columns and small embeddings of Cantor space

Each of countably many rows of marks is dense in Cantor space, and all
the marks are distinct. Each marked column splits its punctured complement
into two open sets accumulating on the column. Small continuous injections
into real intervals will turn these two choices into two jump heights.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.RationalDispersion

/-- The space of columns, also used to code the possible graph values. -/
abbrev C := ℕ → Bool

theorem avoid_countable {X : Type} [TopologicalSpace X] [T1Space X] [PerfectSpace X]
    [BaireSpace X] {S T : Set X} (hs : IsOpen S) (hne : S.Nonempty) (ht : T.Countable) :
    ∃ x ∈ S, x ∉ T := by
  have hm : IsMeagre T := by
    have h (x : X) : IsMeagre {x} :=
      (isClosed_singleton.isNowhereDense_iff.mpr (interior_singleton x)).isMeagre
    simpa using isMeagre_biUnion (f := fun x ↦ {x}) ht fun x _ ↦ h x
  by_contra! h
  exact not_isMeagre_of_isOpen hs hne (hm.mono h)

/-- A column in this open set has a first disagreement with d, with
the following bit equal to b. -/
def half (d : C) (b : Bool) : Set C :=
  {x | ∃ n, (∀ i < n, x i = d i) ∧ x n ≠ d n ∧ x (n+1) = b}

theorem half_open (d : C) (b : Bool) : IsOpen (half d b) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨n, he, hne, hb⟩
  have h : (⋂ i ∈ Iic (n+1), {y : C | y i = x i}) ∈ 𝓝 x := by
    refine (biInter_mem (finite_Iic _)).mpr fun i _ ↦ ?_
    have h' : IsOpen {y : C | y i = x i} :=
      (isOpen_discrete ({x i} : Set Bool)).preimage
        (show Continuous (fun y : C ↦ y i) from continuous_apply i)
    exact h'.mem_nhds (show x ∈ _ from rfl)
  filter_upwards [h] with y hy
  have ey (i : ℕ) (hi : i ≤ n+1) : y i = x i := mem_iInter₂.mp hy i hi
  exact ⟨n, fun i hi ↦ (ey i (hi.le.trans (Nat.le_succ _))).trans (he i hi),
    (ey n (Nat.le_succ _)).trans_ne hne, (ey _ le_rfl).trans hb⟩

theorem half_ne {x d : C} {b : Bool} (h : x ∈ half d b) : x ≠ d := by
  obtain ⟨n, _, hne, -⟩ := h
  exact fun he ↦ hne (congrFun he _)

theorem half_unique {x d : C} {a b : Bool} (h : x ∈ half d a) (h' : x ∈ half d b) :
    a = b := by
  obtain ⟨n, hn, hne, ha⟩ := h
  obtain ⟨m, hm, hme, hb⟩ := h'
  rcases lt_trichotomy n m with hlt | rfl | hlt
  · exact (hne (hm n hlt)).elim
  · exact ha.symm.trans hb
  exact (hme (hn m hlt)).elim

theorem half_exists {x d : C} (h : x ≠ d) : ∃ b, x ∈ half d b := by
  classical
  have hd : ∃ n, x n ≠ d n := Function.ne_iff.mp h
  exact ⟨_, Nat.find hd, fun i hi ↦ not_not.mp (Nat.find_min hd hi), Nat.find_spec hd, rfl⟩

theorem half_near {d : C} {U : Set C} (ho : IsOpen U) (hd : d ∈ U) (b : Bool) :
    (U ∩ half d b).Nonempty := by
  obtain ⟨I, V, hV, hs⟩ := isOpen_pi_iff.mp ho d hd
  let n := I.sup id + 1
  let x : C := fun i ↦ if i < n then d i else if i = n then !(d n) else b
  have he (i) (hi : i < n) : x i = d i := ite_eq_left hi
  refine ⟨x, hs ?_, n, he, ?_, ?_⟩
  · intro i hi
    have hi' : i < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) (show i ∈ I from hi))
    rw [he i hi']
    exact (hV i hi).2
  · simp [x]
  simp [x]

theorem columns_perfect : PerfectSpace C := by
  refine perfectSpace_iff_forall_not_isolated.mpr fun x ↦ ?_
  by_contra h
  rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at h
  obtain ⟨y, hy, hh⟩ := half_near h (mem_singleton x) true
  exact half_ne hh (mem_singleton_iff.mp hy)

/-- Marked columns, one dense sequence for each cut, and no repetitions
even across different sequences. -/
structure Marks where
  /-- The marked column at the specified cut and jump. -/
  loc : ℕ × ℕ ↪ C
  /-- Jumps are densely distributed along each cut. -/
  dense (i : ℕ) (U : Set C) (ho : IsOpen U) (hne : U.Nonempty) : ∃ j, loc (i, j) ∈ U

theorem exists_marks : Nonempty Marks := by
  classical
  have : PerfectSpace C := columns_perfect
  obtain ⟨B, hb⟩ := exists_seq_basis C
  let S := fun i ↦ if (B i).Nonempty then B i else univ
  have h (i : ℕ) (F : Set C) (hf : F.Finite) : ∃ x ∈ S i, x ∉ F := by
    unfold S
    split
    · rename_i hn
      exact avoid_countable (hb.isOpen (mem_range_self _)) hn hf.countable
    exact avoid_countable isOpen_univ univ_nonempty hf.countable
  let H (n : ℕ) (old : ∀ i, i < n → C) :=
    h n.unpair.2 (range fun i : Fin n ↦ old i.val i.isLt) (finite_range _)
  let f : ℕ → C := fun n ↦ Nat.strongRecOn n (fun k g ↦ (H k g).choose)
  have spec (n) : f n ∈ S n.unpair.2 ∧ ∀ i < n, f n ≠ f i := by
    rw [show f n = (H n (fun i _ ↦ f i)).choose from Nat.strongRecOn_eq _ n]
    obtain ⟨h₁, h₂⟩ := (H n (fun i _ ↦ f i)).choose_spec
    exact ⟨h₁, fun i hi he ↦ h₂ ⟨⟨i, hi⟩, he.symm⟩⟩
  have hf : Injective f := by
    intro i j he
    rcases lt_trichotomy i j with h' | h' | h'
    · exact ((spec j).2 i h' he.symm).elim
    · exact h'
    exact ((spec i).2 j h' he).elim
  let e : ℕ × ℕ → C := fun p ↦ f (Nat.pair p.1 p.2)
  have hi : Injective e := by
    intro p q he
    simpa using congrArg Nat.unpair (hf he)
  refine ⟨⟨⟨e, hi⟩, ?_⟩⟩
  intro i U ho hn
  obtain ⟨_, ⟨j, rfl⟩, hne, hs⟩ := hb.exists_nonempty_subset hn ho
  have hm := (spec (Nat.pair i j)).1
  rw [Nat.unpair_pair, show S j = B j from ite_eq_left hne] at hm
  exact ⟨j, hs hm⟩

/-- A system of jumps and height codings. -/
structure Pattern extends Marks where
  /-- Height coding for one cut. -/
  height : ℕ → C → ℝ
  /-- Each coding is continuous. -/
  cont (i : ℕ) : Continuous (height i)
  /-- Changing one allowed bit produces different heights. -/
  inj (i : ℕ) : Injective (height i)
  /-- The heights are above the apex. -/
  positive (i : ℕ) (t : C) : 0 < height i t
  /-- Some entire cut is inside each open interval of positive heights. -/
  inside {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) : ∃ i, ∀ t, height i t ∈ Ioo a b

theorem perfect_real : PerfectSpace ℝ :=
  perfectSpace_iff_forall_not_isolated.mpr fun _ ↦ inferInstance

private theorem inject_inside {S : Set ℝ} (ho : IsOpen S) (hne : S.Nonempty) :
    ∃ f : C → ℝ, range f ⊆ S ∧ Continuous f ∧ Injective f := by
  obtain ⟨a, b, hab, hs⟩ := ho.exists_Ioo_subset hne
  obtain ⟨c, hc, hc'⟩ := exists_between hab
  obtain ⟨d, hd, hd'⟩ := exists_between hc'
  have : PerfectSpace ℝ := perfect_real
  have hu : ¬(Icc c d).Countable := by
    intro ht
    obtain ⟨x, hx, hx'⟩ := avoid_countable isOpen_Ioo (nonempty_Ioo.mpr hd) ht
    exact hx' (Ioo_subset_Icc_self hx)
  obtain ⟨f, hf, h, h'⟩ := isClosed_Icc.exists_nat_bool_injection_of_not_countable hu
  exact ⟨f, hf.trans (fun x hx ↦ hs ⟨hc.trans_le hx.1, hx.2.trans_lt hd'⟩), h, h'⟩

theorem exists_pattern : Nonempty Pattern := by
  classical
  obtain ⟨M⟩ := exists_marks
  obtain ⟨B, hb⟩ := exists_seq_basis ℝ
  let S (i) := if (B i ∩ Ioi (0 : ℝ)).Nonempty then B i ∩ Ioi (0 : ℝ) else Ioi 0
  have hs (i) : IsOpen (S i) ∧ (S i).Nonempty ∧ S i ⊆ Ioi (0 : ℝ) := by
    unfold S
    split
    · rename_i h
      exact ⟨(hb.isOpen (mem_range_self i)).inter isOpen_Ioi, h, inter_subset_right⟩
    exact ⟨isOpen_Ioi, nonempty_Ioi, Subset.rfl⟩
  choose H h₁ h₂ h₃ using fun i ↦ inject_inside (hs i).1 (hs i).2.1
  refine ⟨⟨M, H, h₂, h₃, fun i t ↦ (hs i).2.2 (h₁ i (mem_range_self t)), ?_⟩⟩
  intro a b ha hab
  obtain ⟨_, ⟨i, rfl⟩, ⟨x, hx⟩, hi⟩ :=
    hb.exists_nonempty_subset (nonempty_Ioo.mpr hab) isOpen_Ioo
  have hn : (B i ∩ Ioi (0 : ℝ)).Nonempty := ⟨x, hx, ha.trans_lt (hi hx).1⟩
  refine ⟨i, fun t ↦ hi ?_⟩
  have hm := h₁ i (mem_range_self t)
  rw [show S i = B i ∩ Ioi (0 : ℝ) from ite_eq_left hn] at hm
  exact hm.1

namespace Pattern

variable (P : Pattern)

/-- All columns without any jump. -/
def good : Set C := (range P.loc)ᶜ

theorem good_Gdelta : IsGδ P.good := by
  have he : P.good = ⋂ p, ({P.loc p} : Set C)ᶜ := by ext x; simp [good, eq_comm]
  rw [he]
  exact IsGδ.iInter fun _ ↦ isClosed_singleton.isOpen_compl.isGδ

theorem good_near {U : Set C} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ x ∈ U, x ∈ P.good := by
  have : PerfectSpace C := columns_perfect
  exact avoid_countable ho hn (countable_range P.loc)

end Pattern

end TopologyByExample.RationalDispersion
