/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Spaces.LabelledLevels
import Mathlib.Analysis.Real.Cardinality

/-!
# Isolated rows joined by common limits

Each real number indexes a row of isolated points and a vertex whose
least neighbourhood is that row together with the vertex. A bridge for
each ordered pair of rows is a limit of both sequences. Vertices and
bridges can each be replaced by a block of indistinguishable points.

This gives strongly connected spaces with countable neighbourhoods and
a σ-locally finite network. No countable selection from the cover by
rows and bridge neighbourhoods has full star.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RowTailBridges

/-- One label per row and a separate label for every ordered pair of rows. -/
inductive Label
  | row (r : ℝ)
  | bridge (r t : ℝ)

/-- Each isolated point belongs to a row. Each label carries a block indexed by B. -/
inductive Space (B : Type)
  | tip (r : ℝ) (n : ℕ)
  | base (l : Label) (b : B)

open Label Space

variable {B : Type}

instance : Nontrivial (Space B) :=
  ⟨tip 0 0, tip 0 1, by simp⟩

/-- The rows incident with a label. -/
def rows : Label → Set ℝ
  | row r => {r}
  | bridge r t => {r, t}

theorem countable_rows (l : Label) : (rows l).Countable := by
  cases l <;> simp [rows]

theorem nonempty_rows (l : Label) : (rows l).Nonempty := by
  cases l <;> simp [rows]

/-- An isolated point shares its label with the vertex of its row. -/
def label : Space B → Label
  | tip r _ => row r
  | base l _ => l

/-- The tips have positive height. The vertices and bridges have height zero. -/
def height : Space B → ℕ
  | tip _ n => n + 1
  | base _ _ => 0

/-- A whole label class together with tails of its incident rows. -/
def block (l : Label) (k : ℕ) : Set (Space B) :=
  {x | label x = l} ∪ {x | ∃ r ∈ rows l, ∃ n ≥ k, x = tip r n}

/-- For a row label the basic neighbourhood is independent of the threshold. -/
def basic (x : Space B) (k : ℕ) : Set (Space B) :=
  match x with
  | tip r n => {tip r n}
  | base l _ => block l k

theorem mem_basic (x : Space B) (k : ℕ) : x ∈ basic x k := by
  cases x
  · exact rfl
  · exact Or.inl rfl

private theorem basic_mono {x : Space B} {k m : ℕ} (h : k ≤ m) :
    basic x m ⊆ basic x k := by
  cases x with
  | tip _ _ => exact subset_rfl
  | base l b =>
    rintro y (hy | ⟨r, hr, n, hn, rfl⟩)
    · exact Or.inl hy
    exact Or.inr ⟨r, hr, n, h.trans hn, rfl⟩

instance : TopologicalSpace (Space B) where
  IsOpen U := ∀ x ∈ U, ∃ k, basic x k ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨m, hm⟩ := hu x hx.1
    obtain ⟨n, hn⟩ := hv x hx.2
    exact ⟨max m n, subset_inter ((basic_mono (le_max_left _ _)).trans hm)
      ((basic_mono (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨k, hk⟩ := h U hu x hxu
    exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_tip (r : ℝ) (n : ℕ) : IsOpen ({tip r n} : Set (Space B)) := by
  rintro _ rfl
  exact ⟨0, subset_rfl⟩

private theorem base_label {l j : Label} {b : B} {k : ℕ} (h : base j b ∈ block l k) :
    j = l := by
  rcases h with h | ⟨_, _, _, _, h⟩
  · exact h
  cases h

theorem isOpen_block (l : Label) (k : ℕ) : IsOpen (block l k : Set (Space B)) := by
  intro x hx
  cases x with
  | tip _ _ => exact ⟨0, singleton_subset_iff.mpr hx⟩
  | base j b =>
    obtain rfl := base_label hx
    exact ⟨k, subset_rfl⟩

theorem isOpen_basic (x : Space B) (k : ℕ) : IsOpen (basic x k) := by
  cases x with
  | tip r n => exact isOpen_tip r n
  | base l b => exact isOpen_block l k

theorem basic_mem_nhds (x : Space B) (k : ℕ) : basic x k ∈ 𝓝 x :=
  (isOpen_basic x k).mem_nhds (mem_basic x k)

theorem hasBasis_nhds (x : Space B) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨k, _, h⟩ ↦ mem_of_superset (basic_mem_nhds x k) h⟩⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨k, hk⟩ := ho x hx
  exact ⟨k, trivial, hk.trans hv⟩

instance : FirstCountableTopology (Space B) :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

private theorem row_of_tip {r : ℝ} {n k : ℕ} {l : Label}
    (h : (tip r n : Space B) ∈ block l k) : r ∈ rows l := by
  rcases h with h | ⟨t, ht, m, _, he⟩
  · obtain rfl : row r = l := h
    exact rfl
  cases he
  exact ht

theorem countable_block [Countable B] (l : Label) (k : ℕ) :
    (block l k : Set (Space B)).Countable := by
  have hc : (⋃ r ∈ rows l, range (tip (B := B) r)).Countable :=
    (countable_rows l).biUnion fun r _ ↦ countable_range _
  apply ((countable_range (base (B := B) l)).union hc).mono
  intro x hx
  cases x with
  | tip r n => exact Or.inr (mem_biUnion (row_of_tip hx) (mem_range_self n))
  | base j b =>
    obtain rfl := base_label hx
    exact Or.inl (mem_range_self b)

instance [Countable B] : LocallyCountableSpace (Space B) where
  out x := by
    refine ⟨_, basic_mem_nhds x 0, ?_⟩
    cases x with
    | tip _ _ => exact countable_singleton _
    | base l _ => exact countable_block _ _

theorem dense_tips : Dense (range fun i : ℝ × ℕ ↦ (tip i.1 i.2 : Space B)) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  cases x with
  | tip r n => exact ⟨_, hx, (r, n), rfl⟩
  | base l b =>
    obtain ⟨k, hk⟩ := ho _ hx
    obtain ⟨r, hr⟩ := nonempty_rows l
    exact ⟨tip r k, hk (Or.inr ⟨r, hr, k, le_rfl, rfl⟩), (r, k), rfl⟩

theorem denseIsolatedPoints : DenseIsolatedPoints (Space B) :=
  dense_tips.mono (range_subset_iff.mpr fun i ↦ isOpen_tip i.1 i.2)

/-- The dense set of tips is indexed by pairs of reals and natural numbers. -/
theorem smallDensity : Cardinals.density (Space B) ≤ 𝔠 := by
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr
    ⟨_, dense_tips, mk_range_le.trans ?_⟩
  rw [mk_prod, mk_real, mk_nat, lift_id, lift_id, continuum_mul_aleph0]

theorem specializes_base (b : B) (x : Space B) : x ⤳ base (label x) b := by
  refine specializes_iff_forall_open.mpr fun U ho hx ↦ ?_
  obtain ⟨k, hk⟩ := ho _ hx
  exact hk (Or.inl rfl)

theorem tendsto_tip (b : B) (l : Label) (r : ℝ) (hr : r ∈ rows l) :
    Tendsto (tip r) atTop (𝓝 (base l b)) := by
  apply (hasBasis_nhds _).tendsto_right_iff.mpr
  intro k _
  exact (eventually_ge_atTop k).mono fun n hn ↦ Or.inr ⟨r, hr, n, hn, rfl⟩

/-- The two sequences at each bridge force continuous real functions
to take the same value on the two rows. -/
instance [Nonempty B] : StronglyConnectedSpace (Space B) where
  apply_eq_apply f x y := by
    let b := Classical.arbitrary B
    have eq_row (l : Label) (r : ℝ) (hr : r ∈ rows l) :
        f (base l b) = f (base (row r) b) :=
      tendsto_nhds_unique ((f.continuous.tendsto _).comp (tendsto_tip b l r hr))
        ((f.continuous.tendsto _).comp (tendsto_tip b (row r) r rfl))
    have eq_zero (z : Space B) : f z = f (base (row 0) b) := by
      obtain ⟨r, hr⟩ := nonempty_rows (label z)
      calc
        f z = f (base (label z) b) := ((specializes_base b z).map f.continuous).eq
        _ = f (base (row r) b) := eq_row _ _ hr
        _ = f (base (bridge r 0) b) := (eq_row _ _ (Or.inl rfl)).symm
        _ = f (base (row 0) b) := eq_row _ _ (Or.inr rfl)
    exact (eq_zero x).trans (eq_zero y).symm

private theorem near (x : Space B) (k : ℕ) :
    {y | label y = label x ∨ k < height y} ∈ 𝓝 x := by
  apply mem_of_superset (basic_mem_nhds x k)
  cases x with
  | tip r n =>
    rintro _ rfl
    exact Or.inl rfl
  | base l b =>
    rintro y (h | ⟨r, _, m, hm, rfl⟩)
    · exact Or.inl h
    exact Or.inr (Nat.lt_succ_of_le hm)

private theorem isolated (x : Space B) (h : 0 < height x) : IsOpen ({x} : Set (Space B)) := by
  cases x with
  | tip r n => exact isOpen_tip r n
  | base _ _ => exact (Nat.not_lt_zero _ h).elim

instance : SigmaLocallyFiniteNetwork (Space B) := by
  apply LabelledLevels.network label height near
  intro x y hl hh
  cases x with
  | base l b =>
    change label y = l at hl
    subst l
    exact specializes_base b y
  | tip r n =>
    have he : y = tip r n := by
      cases y <;> simp_all [height, label]
    exact he ▸ specializes_rfl

instance [Nonempty B] : CountablyMetacompactSpace (Space B) :=
  LabelledLevels.countablyMetacompact label height near isolated
    (fun l ↦ base l (Classical.arbitrary B)) (specializes_base _)

/-- Single vertices and bridges are closed. -/
theorem tHalf : THalfSpace (Space Unit) := by
  apply LabelledLevels.tHalf label height near isolated
  intro x hx y hy hl
  change height x = 0 at hx
  change height y = 0 at hy
  cases x <;> cases y <;> simp_all [height, label]

/-- In the doubled space every point specializes to a distinct point of its block. -/
theorem noClosedPoint : ¬ HasClosedPoint (Space Bool) := by
  rintro ⟨x, hx⟩
  obtain ⟨b, hb⟩ : ∃ b : Bool, x ≠ base (label x) b := by
    cases x with
    | tip _ _ => exact ⟨false, by simp⟩
    | base l b => exact ⟨!b, by cases b <;> simp⟩
  exact hb.symm ((specializes_base b x).mem_closed hx rfl)

private theorem row_of_inter {r : ℝ} {l : Label} {x : Space B}
    (hr : x ∈ block (row r) 0) (hl : x ∈ block l 0) : r ∈ rows l := by
  cases x with
  | tip t m =>
    obtain rfl : t = r := row_of_tip hr
    exact row_of_tip hl
  | base j b =>
    obtain rfl : row r = l := (base_label hr).symm.trans (base_label hl)
    exact rfl

/-- Only the row itself covers its vertex in the cover by rows and full
bridge neighbourhoods. Thus a selection with full star meets every row. -/
theorem not_starLindelof [Nonempty B] : ¬ StarCover.StarLindelof (Space B) := by
  intro h
  obtain ⟨S, hs, hc⟩ := StarCover.FamilyStar.elim h (fun l ↦ block l 0)
    (fun l ↦ isOpen_block _ _) (fun x ↦ ⟨label x, Or.inl rfl⟩)
  change S.Countable at hs
  apply not_countable_univ (α := ℝ)
  apply (hs.biUnion fun l _ ↦ countable_rows l).mono
  intro r _
  obtain ⟨i, hi, j, hj, x, hxi, hxj⟩ := hc (base (row r) (Classical.arbitrary B))
  obtain rfl := base_label hi
  exact mem_biUnion hj (row_of_inter hxi hxj)

end TopologyByExample.RowTailBridges
