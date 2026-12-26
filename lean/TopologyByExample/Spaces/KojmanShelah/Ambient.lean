/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Theorems.KojmanShelah.Base

/-!
# The scale subspace of Rudin's space

We first allow arbitrary values at omitted coordinates. Fixing these coordinates at
`ω₁` realizes the intended space as a subspace. The map resetting the omitted
coordinates to `ω₁` is continuous on the ambient Rudin space.

The ranks represented by points are cofinal in `ℵ_(ω+1)`. Conversely the rank and
the graph of a finite initial segment determine any point. This argument requires
only cofinally many realized ranks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

/-! ## Suprema of pointwise increasing representatives -/

open Cardinal Filter Order Set

namespace TopologyByExample.KojmanShelah.Scale

variable (s : Scale)

/-- A representative may differ from the scale value at finitely many retained indices.
All omitted indices are ignored. -/
@[expose] public def Represents (x : ℕ → Ordinal.{0}) (α : Rank) : Prop :=
  ∀ᶠ n in s.D.tail, x n = s.val α n

/-- Functions which represent some rank. -/
@[expose] public def Member (x : ℕ → Ordinal.{0}) : Prop :=
  ∃ α, s.Represents x α

variable {s} {x y : ℕ → Ordinal.{0}} {α β : Rank}

/-- Strict increase of ranks gives strict domination on the selected tail. -/
public theorem Represents.lt (hx : s.Represents x α) (hy : s.Represents y β) (h : α < β) :
    ∀ᶠ n in s.D.tail, x n < y n := by
  filter_upwards [hx, hy, s.step h] with n hx' hy' h'
  rwa [hx', hy']

/-- Any strict inequalities on an unbounded set of retained indices decide the ranks. -/
public theorem Represents.rank_lt (hx : s.Represents x α) (hy : s.Represents y β)
    (h : ∃ᶠ n in s.D.tail, x n < y n) : α < β := by
  by_contra! hle
  rcases hle.eq_or_lt with rfl | hlt
  · obtain ⟨n, hn, hx', hy'⟩ := (h.and_eventually (hx.and hy)).exists
    exact hn.ne (hx'.trans hy'.symm)
  · obtain ⟨n, hn, hn'⟩ := (h.and_eventually (hy.lt hx hlt)).exists
    exact hn.asymm hn'

/-- A representative has a unique rank. -/
public theorem Represents.unique (hx : s.Represents x α) (hy : s.Represents x β) : α = β := by
  apply le_antisymm
  · by_contra! h
    obtain ⟨n, hn⟩ := (hy.lt hx h).exists
    exact lt_irrefl _ hn
  · by_contra! h
    obtain ⟨n, hn⟩ := (hx.lt hy h).exists
    exact lt_irrefl _ hn

/-- An unbounded set of strict inequalities between representatives gives eventual
strict inequality on the selected tail. -/
public theorem Member.lt (hx : s.Member x) (hy : s.Member y)
    (h : ∃ᶠ n in s.D.tail, x n < y n) : ∀ᶠ n in s.D.tail, x n < y n := by
  obtain ⟨_, hx⟩ := hx
  obtain ⟨_, hy⟩ := hy
  exact hx.lt hy (hx.rank_lt hy h)

/-- Countably many cutoffs cannot be cofinal in an uncountable regular cardinal. -/
public theorem uniform_cutoff {m : ℕ} (b : Level m → ℕ) :
    ∃ M, ∀ i, ∃ j, i < j ∧ b j ≤ M := by
  by_contra! H
  choose i hi using H
  have hcard : #ℕ < cof (Level m) := by
    rw [mk_nat, cof_level, aleph0_lt_aleph]
    exact zero_le.trans_lt (lt_add_one _)
  obtain ⟨j, hj⟩ := exists_above hcard i
  exact lt_irrefl _ (hi (b j) j (hj _))

attribute [local instance]
  WellFoundedLT.toOrderBot WellFoundedLT.conditionallyCompleteLinearOrderBot

/-- A pointwise supremum on a common tail of a sequence of representatives of length
`ℵ_(m+1)` represents the supremum of their ranks. -/
public theorem member_of_iSup {m N : ℕ} (f : Level m → ℕ → Ordinal.{0})
    (hf : ∀ i, s.Member (f i))
    (hinc : ∀ i j, i < j → ∀ n, N ≤ n → n ∈ s.D.support → f i n < f j n)
    (hx : InProduct x) (hsup : ∀ n, N ≤ n → n ∈ s.D.support → x n = ⨆ i, f i n) :
    s.Member x := by
  choose a ha using hf
  have hmono : StrictMono a := by
    intro i j hij
    exact (ha i).rank_lt (ha j)
      (Coordinates.eventually_tail.2 ⟨N, hinc i j hij⟩).frequently
  have hcard : #(Level m) < cof Rank := by
    rw [cof_eq_cardinalMk, mk_level]
    exact (aleph_lt_mu m).trans mu_lt_rank
  have hba : BddAbove (range a) := by
    obtain ⟨b, hb⟩ := exists_above hcard a
    exact ⟨b, by rintro _ ⟨i, rfl⟩; exact (hb i).le⟩
  let δ := sSup (range a)
  have hδ : IsLUB (range a) δ := isLUB_csSup (range_nonempty _) hba
  have hlt (i) : a i < δ := lt_of_strictMono_lub hmono hδ i
  have hl : LimitStage δ := by
    intro β hβ
    obtain ⟨_, ⟨i, rfl⟩, hi, _⟩ := hδ.exists_between hβ
    exact ⟨a i, hi, hlt _⟩
  have htail : ∀ᶠ n in s.D.tail, N ≤ n ∧ n ∈ s.D.support :=
    (s.D.eventually_of_atTop (eventually_ge_atTop N)).and s.D.eventually_mem
  have hu : Upper s.D (fun β : Iio δ ↦ s.val β.val) x := by
    intro β
    obtain ⟨_, ⟨i, rfl⟩, hi, _⟩ := hδ.exists_between β.property
    filter_upwards [s.step hi, ha i, htail] with n hn he hn'
    rw [hsup n hn'.1 hn'.2]
    exact hn.trans_le (he.symm.le.trans
      (le_ciSup (f := fun j ↦ f j n) Ordinal.bddAbove_of_small i))
  have hleast : LeastUpper s.D (fun β : Iio δ ↦ s.val β.val) x := by
    refine ⟨hu, fun y hy ↦ ?_⟩
    have below (i : Level m) : ∃ M, ∀ n, M ≤ n → n ∈ s.D.support → f i n < y n := by
      apply Coordinates.eventually_tail.1
      filter_upwards [ha i, hy ⟨a i, hlt i⟩] with n he hn
      rwa [he]
    choose b hb using below
    obtain ⟨M, hM⟩ := uniform_cutoff b
    filter_upwards [htail, s.D.eventually_of_atTop (eventually_ge_atTop M)] with n hn hMn
    rw [hsup n hn.1 hn.2]
    apply ciSup_le
    intro i
    obtain ⟨j, hij, hj⟩ := hM i
    exact ((hinc i j hij n hn.1 hn.2).trans (hb j n (hj.trans hMn) hn.2)).le
  exact ⟨δ, (s.normalized hl x hx hleast).mono fun _ h ↦ h.symm⟩

end TopologyByExample.KojmanShelah.Scale

/-! ## Representatives and the reset map -/

open Cardinal Filter Set Topology
open scoped Ordinal

namespace TopologyByExample.KojmanShelah.Scale

open RudinDowker

/-- The ordinal function associated with a point of Rudin's space. -/
@[expose] public noncomputable def values (x : Space) (n : ℕ) : Ordinal.{0} := ordinal (x.coord n)

variable (s : Scale)

/-- The subspace of representatives with no restriction on omitted coordinates. -/
@[expose] public def hull : Set Space := {x | s.Member (values x)}

/-- Fix all omitted coordinates at `ω₁`. -/
@[expose] public def carrier : Set Space :=
  {x | x ∈ s.hull ∧ ∀ n ∉ s.D.support, x.coord n = constantOmegaOne.coord n}

/-- Kojman and Shelah's subspace for a given scale. -/
public abbrev Point : Type := s.carrier

/-- A routine bound for the cofinalities of a function formed by replacing some
coordinates of a point by coordinates of cofinality `ℵ₁`. -/
public theorem cofinalities_of_replace (x : Space) (f : Ambient)
    (h : ∀ n, f n = x.coord n ∨ (ordinal (f n)).cof = ℵ₁) :
    ∃ i : ℕ, ∀ n, ℵ₀ < (ordinal (f n)).cof ∧ (ordinal (f n)).cof < ℵ_ (i : Ordinal) := by
  obtain ⟨i, hi⟩ := x.cofinalities
  refine ⟨max i 2, fun n ↦ ?_⟩
  rcases h n with h | h
  · rw [h]
    exact ⟨(hi n).1, (hi n).2.trans_le (aleph.monotone (by exact_mod_cast le_max_left i 2))⟩
  · rw [h]
    exact ⟨aleph0_lt_aleph_one,
      aleph.strictMono (by exact_mod_cast (show 1 < max i 2 by omega))⟩

open Classical in
/-- Reset the omitted coordinates of an arbitrary ambient point. -/
public noncomputable def reset (x : Space) : Space where
  coord n := if n ∈ s.D.support then x.coord n else constantOmegaOne.coord n
  cofinalities := by
    apply cofinalities_of_replace x
    intro n
    split
    · exact Or.inl rfl
    · exact Or.inr (by simp only [constantOmegaOne, ordinal_coordinate, cof_omega_one])

/-- The reset map preserves retained coordinates. -/
public theorem reset_keep (x : Space) {n : ℕ} (hn : n ∈ s.D.support) :
    (s.reset x).coord n = x.coord n := by
  simp only [reset, ite_eq_left hn]

/-- The reset map is constant on each omitted coordinate. -/
public theorem reset_omit (x : Space) {n : ℕ} (hn : n ∉ s.D.support) :
    (s.reset x).coord n = constantOmegaOne.coord n := by
  simp only [reset, ite_eq_right hn]

/-- Resetting takes representatives into the desired subspace. -/
public theorem reset_mem {x : Space} (hx : x ∈ s.hull) : s.reset x ∈ s.carrier := by
  obtain ⟨α, hα⟩ := hx
  refine ⟨⟨α, ?_⟩, fun n hn ↦ s.reset_omit x hn⟩
  filter_upwards [s.D.eventually_mem, hα] with n hn he
  exact (congrArg ordinal (s.reset_keep x hn)).trans he

/-- Continuity follows by pulling back the lower bound of a basic box on all retained
coordinates. At the other coordinates zero is a sufficient lower bound. -/
public theorem continuous_reset : Continuous s.reset := by
  classical
  apply continuous_def.2
  intro U hU
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨l, hl, hlU⟩ := exists_box_self_subset hU hx
  let a : Ambient := fun n ↦ if n ∈ s.D.support then l n else zero n
  have ha : x ∈ box a x.coord := by
    intro n
    refine ⟨?_, le_rfl⟩
    by_cases hn : n ∈ s.D.support
    · simpa only [a, ite_eq_left hn, s.reset_keep x hn] using (hl n).1
    · simpa only [a, ite_eq_right hn] using zero_lt_coord x n
  apply mem_of_superset ((isOpen_box a x.coord).mem_nhds ha)
  intro y hy
  apply hlU
  intro n
  by_cases hn : n ∈ s.D.support
  · simpa only [a, ite_eq_left hn, s.reset_keep x hn, s.reset_keep y hn] using hy n
  · rw [s.reset_omit y hn, s.reset_omit x hn]
    exact ⟨by simpa only [s.reset_omit x hn] using (hl n).1, le_rfl⟩

/-- The desired subspace is the intersection of the representative subspace with
the closed set of fixed points of the reset map. -/
public theorem carrier_eq : s.carrier = s.hull ∩ {x | s.reset x = x} := by
  ext x
  constructor
  · intro hx
    refine ⟨hx.1, Space.ext (funext fun n ↦ ?_)⟩
    by_cases hn : n ∈ s.D.support
    · exact s.reset_keep x hn
    · exact (s.reset_omit x hn).trans (hx.2 n hn).symm
  · rintro ⟨hx, h⟩
    exact (show s.reset x = x from h) ▸ s.reset_mem hx

end TopologyByExample.KojmanShelah.Scale

/-! ## Realized scale values -/

open Cardinal Filter Set
open scoped Ordinal

namespace TopologyByExample.KojmanShelah.Scale

open RudinDowker

variable (s : Scale)

private theorem realize_tail (x : Space) (N : ℕ) (α : Rank)
    (hα : ∀ n ∈ s.D.support, (s.val α n).cof = ℵ₁) :
    ∃ y : Space, s.Represents (values y) α ∧
      (∀ n, N ≤ n → n ∈ s.D.support → values y n = s.val α n) ∧
      ∀ n, ¬(N ≤ n ∧ n ∈ s.D.support) → y.coord n = x.coord n := by
  classical
  let f : Ambient := fun n ↦ if N ≤ n ∧ n ∈ s.D.support then
    coordinate n (s.val α n) (s.mem α n).le else x.coord n
  have he (n : ℕ) (hn : N ≤ n) (hs : n ∈ s.D.support) : ordinal (f n) = s.val α n := by
    simp only [f, ite_eq_left (And.intro hn hs)]
    exact ordinal_coordinate n _ (s.mem α n).le
  have hcof (n : ℕ) : f n = x.coord n ∨ (ordinal (f n)).cof = ℵ₁ := by
    by_cases hn : N ≤ n ∧ n ∈ s.D.support
    · exact Or.inr (by rw [he n hn.1 hn.2, hα n hn.2])
    · exact Or.inl (ite_eq_right hn)
  exact ⟨⟨f, cofinalities_of_replace x f hcof⟩, Coordinates.eventually_tail.2 ⟨N, he⟩, he,
    fun _ hn ↦ ite_eq_right hn⟩

/-- The representative subspace meets every strict final cone of the first stratum. -/
public theorem exists_hull_above (g : ℕ → Ordinal.{0}) (hg : ∀ n, 1 ≤ n → g n < endpoint n) :
    ∃ y ∈ s.hull, y ∈ stratum 1 ∧ ∀ n, 1 ≤ n → g n < values y n := by
  classical
  obtain ⟨x, hx, hgx⟩ := exists_stratum_above (n := 1) le_rfl
    (ι := Unit) (mk_lt_aleph0.trans_le (aleph0_le_aleph _)) (fun _ ↦ g) (fun _ ↦ hg)
  let u (n : ℕ) := if 1 ≤ n then g n else 0
  have hu : InProduct u := by
    intro n
    dsimp only [u]
    split
    next hn => exact hg n hn
    next => exact Ordinal.omega_pos _
  obtain ⟨α, h, hα⟩ := s.cofinal u hu
  obtain ⟨N, hN⟩ := Coordinates.eventually_tail.1 h
  obtain ⟨y, hy, he, he'⟩ := s.realize_tail x N α hα
  refine ⟨y, ⟨α, hy⟩, ⟨fun n hn ↦ ?_, fun n hn ↦ ?_⟩, fun n hn ↦ ?_⟩
  · have hns : n ∉ s.D.support := fun h ↦ (Nat.not_le.2 hn) (s.D.pos n h)
    exact (he' n (fun h ↦ hns h.2)).trans (hx.1 n hn)
  · by_cases h : N ≤ n ∧ n ∈ s.D.support
    · apply ordinal_lt_ordinal.1
      change values y n < ordinal (top n)
      rw [he n h.1 h.2, top, ordinal_coordinate]
      exact s.mem α n
    · rw [he' n h]
      exact hx.2 n hn
  · by_cases h : N ≤ n ∧ n ∈ s.D.support
    · rw [he n h.1 h.2]
      simpa only [u, ite_eq_left hn] using hN n h.1 h.2
    · rw [values, he' n h]
      exact hgx () n hn

/-- The realized ranks are cofinal in the scale. -/
public theorem exists_point_above (α : Rank) :
    ∃ x : s.Point, ∀ᶠ n in s.D.tail, s.val α n < values x.val n := by
  obtain ⟨y, hy, _, h⟩ := s.exists_hull_above (s.val α) (fun n _ ↦ s.mem α n)
  refine ⟨⟨s.reset y, s.reset_mem hy⟩, ?_⟩
  filter_upwards [s.D.eventually_mem] with n hn
  change s.val α n < ordinal ((s.reset y).coord n)
  rw [s.reset_keep y hn]
  exact h n (s.D.pos n hn)

public instance : Nonempty s.Point := by
  obtain ⟨x, _⟩ := s.exists_point_above (Classical.arbitrary _)
  exact ⟨x⟩

end TopologyByExample.KojmanShelah.Scale

/-! ## Cardinality -/

open Cardinal Filter Order Set
open scoped Ordinal

namespace TopologyByExample.KojmanShelah.Scale

open RudinDowker

variable (s : Scale)

/-- The unique rank whose scale value is represented by a point. -/
public noncomputable def rank (x : s.Point) : Rank := x.property.1.choose

/-- A point represents its assigned rank. -/
public theorem represents_rank (x : s.Point) : s.Represents (values x.val) (s.rank x) :=
  x.property.1.choose_spec

/-- The rank map has cofinal range. -/
public theorem cofinal_rank : IsCofinal (range s.rank) := by
  intro α
  obtain ⟨x, hx⟩ := s.exists_point_above α
  have h : s.Represents (s.val α) α := Eventually.of_forall fun _ ↦ rfl
  exact ⟨_, mem_range_self x, (h.rank_lt (s.represents_rank x) hx.frequently).le⟩

/-- Every coordinate can be coded by an ordinal below the length of the scale. -/
private noncomputable def encode (x : s.Point) (n : ℕ) : Rank :=
  Ordinal.ToType.mk ⟨values x.val n, (ordinal_le _).trans_lt
    (Ordinal.omega_strictMono (by
      exact (show (n : Ordinal) + 1 < ω by exact_mod_cast Ordinal.natCast_lt_omega0 (n + 1)).trans
        (lt_add_one _)))⟩

private theorem eq_of_encode {x y : s.Point} {n : ℕ} (h : s.encode x n = s.encode y n) :
    x.val.coord n = y.val.coord n := by
  have h' := congrArg (fun a : Rank ↦ a.toOrd.val) h
  simp only [encode, Ordinal.ToType.toOrd, OrderIso.symm_apply_apply] at h'
  exact ordinal_injective h'

private theorem finite_code :
    ∃ f : s.Point → Rank × Finset (ℕ × Rank), Function.Injective f := by
  classical
  choose N hN using fun x ↦ Coordinates.eventually_tail.1 (s.represents_rank x)
  let graph (x : s.Point) := (Finset.range (N x)).image fun n ↦ (n, s.encode x n)
  have initial {x y : s.Point} (h : graph x = graph y) (n : ℕ) (hn : n < N x) :
      x.val.coord n = y.val.coord n := by
    have hm : (n, s.encode x n) ∈ graph x := Finset.mem_image.2
      ⟨n, Finset.mem_range.2 hn, rfl⟩
    rw [h] at hm
    obtain ⟨i, _, he⟩ := Finset.mem_image.1 hm
    obtain ⟨rfl, he'⟩ := Prod.mk.inj he
    exact s.eq_of_encode he'.symm
  refine ⟨fun x ↦ (s.rank x, graph x), ?_⟩
  intro x y h
  obtain ⟨hr, hg⟩ := Prod.mk.inj h
  apply Subtype.ext
  apply Space.ext
  funext n
  by_cases hx : n < N x
  · exact initial hg n hx
  by_cases hy : n < N y
  · exact (initial hg.symm n hy).symm
  by_cases hs : n ∈ s.D.support
  · apply ordinal_injective
    exact (hN x n (not_lt.mp hx) hs).trans
      ((congrArg (fun α ↦ s.val α n) hr).trans (hN y n (not_lt.mp hy) hs).symm)
  · exact (x.property.2 n hs).trans (y.property.2 n hs).symm

/-- The exact cardinality is `ℵ_(ω+1)`. -/
public theorem cardinality : #s.Point = ℵ_ (ω + 1) := by
  rw [← mk_level]
  apply le_antisymm
  · obtain ⟨f, hf⟩ := s.finite_code
    have h : ℵ₀ ≤ #Rank := aleph0_le_cof.trans (cof_le_cardinalMk _)
    have : Infinite Rank := aleph0_le_mk_iff.1 h
    apply (mk_le_of_injective hf).trans
    simp only [mk_prod, lift_id, mk_finset_of_infinite, mk_nat]
    exact mul_le_of_le h le_rfl (mul_le_of_le h h le_rfl)
  · rw [← cof_eq_cardinalMk]
    exact (cof_le s.cofinal_rank).trans mk_range_le

end TopologyByExample.KojmanShelah.Scale
