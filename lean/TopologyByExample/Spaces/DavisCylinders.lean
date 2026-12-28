/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase

/-!
# A space of branches and limits of cylinders

We adapt the construction of S. W. Davis, *A nondevelopable Čech-complete
space with a point-countable base*, Proc. Amer. Math. Soc. 78 (1980),
139–142, Example 2.1. Instead of choosing balls recursively, we specify
each cylinder by appending repetitions of the code of its limit point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal Set Function Topology TopologicalSpace

namespace TopologyByExample.Davis

/-- The alphabet with its discrete topology. -/
abbrev Letter := WithDiscreteTopology ℝ

/-- The dense open subspace of infinite words. -/
abbrev Branch := ℕ → Letter

/-- An extra point specifies a prefix length and a sequence in distinct first rows. -/
abbrev Tip := {p : ℕ × (ℕ → Branch) // Injective fun n ↦ p.2 n 0}

theorem cardinal_letter : #Letter = 𝔠 := by
  rw [mk_congr (WithTopology.equiv ℝ ⊥), mk_real]

theorem code_exists : Nonempty (Tip ↪ Letter) := by
  apply (le_def _ _).mp
  apply (mk_subtype_le _).trans
  rw [cardinal_letter, mk_prod, mk_nat, ← power_def, ← power_def, mk_nat,
    cardinal_letter, continuum_power_aleph0, continuum_power_aleph0, lift_id, lift_id]
  exact (aleph0_mul_eq aleph0_le_continuum).le

/-- A different letter for each extra point. -/
def code : Tip ↪ Letter := Classical.choice code_exists

/-- Branches together with the extra points. -/
def Point := Branch ⊕ Tip

/-- Include a branch. -/
def leaf (x : Branch) : Point := Sum.inl x

/-- Include an extra point. -/
def tip (t : Tip) : Point := Sum.inr t

theorem leaf_injective : Injective leaf := fun _ _ ↦ Sum.inl.inj

theorem tip_injective : Injective tip := fun _ _ ↦ Sum.inr.inj

theorem leaf_ne_tip {x : Branch} {t : Tip} : leaf x ≠ tip t := Sum.inl_ne_inr

/-- The cylinder prescribing coordinates zero through k. -/
def cyl (x : Branch) (k : ℕ) : Set Point :=
  leaf '' {y | ∀ i ≤ k, y i = x i}

@[simp] theorem leaf_mem_cyl {x y : Branch} {k : ℕ} :
    leaf y ∈ cyl x k ↔ ∀ i ≤ k, y i = x i :=
  leaf_injective.mem_set_image

@[simp] theorem tip_not_mem_cyl (t : Tip) (x : Branch) (k : ℕ) : tip t ∉ cyl x k := by
  rintro ⟨_, _, h⟩
  exact leaf_ne_tip h

theorem cyl_self (x : Branch) (k : ℕ) : leaf x ∈ cyl x k :=
  leaf_mem_cyl.mpr fun _ _ ↦ rfl

theorem cyl_anti (x : Branch) : Antitone (cyl x) := by
  intro i j hij
  exact image_mono fun _ h k hk ↦ h k (hk.trans hij)

theorem cyl_eq {x y : Branch} {k : ℕ} (h : leaf y ∈ cyl x k) : cyl y k = cyl x k := by
  have he := leaf_mem_cyl.mp h
  apply congrArg (image leaf)
  ext z
  exact ⟨fun hz i hi ↦ (hz i hi).trans (he i hi),
    fun hz i hi ↦ (hz i hi).trans (he i hi).symm⟩

/-- The prefix to be followed by the code of t. -/
def word (t : Tip) (n : ℕ) : Branch :=
  fun i ↦ if i ≤ t.val.1 then t.val.2 n i else code t

@[simp] theorem word_zero (t : Tip) (n : ℕ) : word t n 0 = t.val.2 n 0 :=
  ite_eq_left (Nat.zero_le _)

/-- The nth cylinder tending to t. -/
def box (t : Tip) (n : ℕ) : Set Point := cyl (word t n) (t.val.1 + 1 + n)

/-- A basic neighbourhood of an extra point. -/
def tail (t : Tip) (r : ℕ) : Set Point := insert (tip t) (⋃ n ≥ r, box t n)

theorem tail_anti (t : Tip) : Antitone (tail t) := by
  intro r s hrs
  apply insert_subset_insert
  exact iUnion₂_mono' fun n hn ↦ ⟨n, hrs.trans hn, Subset.rfl⟩

theorem box_subset_tail (t : Tip) {r n : ℕ} (h : r ≤ n) : box t n ⊆ tail t r :=
  fun _ hy ↦ .inr (mem_iUnion₂.mpr ⟨n, h, hy⟩)

@[simp] theorem tip_mem_tail {s t : Tip} {r : ℕ} : tip s ∈ tail t r ↔ s = t := by
  constructor
  · rintro (h | h)
    · exact tip_injective h
    obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp h
    exact (tip_not_mem_cyl _ _ _ hn).elim
  rintro rfl
  exact mem_insert _ _

/-- A local base at either kind of point. -/
def basic : Point → ℕ → Set Point := Sum.elim cyl tail

theorem basic_anti (p : Point) : Antitone (basic p) := by
  cases p with
  | inl x => exact cyl_anti x
  | inr t => exact tail_anti t

theorem basic_self (p : Point) (r : ℕ) : p ∈ basic p r := by
  cases p with
  | inl x => exact cyl_self x r
  | inr t => exact mem_insert _ _

instance : TopologicalSpace Point where
  IsOpen U := ∀ p ∈ U, ∃ k, basic p k ⊆ U
  isOpen_univ p _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv p hp := by
    obtain ⟨i, hi⟩ := hu p hp.1
    obtain ⟨j, hj⟩ := hv p hp.2
    exact ⟨max i j, subset_inter ((basic_anti p (le_max_left _ _)).trans hi)
      ((basic_anti p (le_max_right _ _)).trans hj)⟩
  isOpen_sUnion F h p hp := by
    obtain ⟨U, hU, hp⟩ := mem_sUnion.mp hp
    obtain ⟨k, hk⟩ := h U hU p hp
    exact ⟨k, hk.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set Point} : IsOpen U ↔ ∀ p ∈ U, ∃ k, basic p k ⊆ U := Iff.rfl

theorem open_cyl (x : Branch) (k : ℕ) : IsOpen (cyl x k) := by
  refine isOpen_iff.mpr ?_
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨k, (cyl_eq (leaf_mem_cyl.mpr hy)).le⟩

theorem open_tail (t : Tip) (r : ℕ) : IsOpen (tail t r) := by
  refine isOpen_iff.mpr ?_
  rintro p (rfl | hp)
  · exact ⟨r, Subset.rfl⟩
  obtain ⟨n, hn, hp⟩ := mem_iUnion₂.mp hp
  obtain ⟨k, hk⟩ := isOpen_iff.mp (open_cyl _ _) p hp
  exact ⟨k, hk.trans (box_subset_tail t hn)⟩

theorem open_basic (p : Point) (k : ℕ) : IsOpen (basic p k) := by
  cases p with
  | inl x => exact open_cyl x k
  | inr t => exact open_tail t k

end TopologyByExample.Davis
