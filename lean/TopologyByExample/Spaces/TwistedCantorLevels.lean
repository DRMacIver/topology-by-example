/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Order.Ring.WithTop
public import Mathlib.Data.Nat.Cast.Order.Ring
public import Mathlib.Data.ENat.Basic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# A countably compact, totally disconnected space that is not a Baire space

The space `TopologyByExample.TwistedCantorLevels`.

The points are pairs `(y, k)` with `y` in the Cantor space `ℕ → Bool` and `k ∈ ω + 1`
(`WithTop ℕ`). For an open set `U ∋ y` and `m : ℕ`,

* a basic neighbourhood of `(y, n)`, `n < ω`, is `U × {n}` together with the points `(y', k)`,
  `y' ∈ U \ {y}`, `m ≤ k < ω`;
* a basic neighbourhood of `(y, ω)` is `U × [m, ω]`.

Each row `{k = r}` is closed with empty interior (the Cantor space has no isolated points), so the
space is a countable union of closed nowhere dense sets and is not a Baire space. The projection
to the Cantor space is continuous and each column is a copy of `ω + 1`, so the space is totally
disconnected. A sequence either visits some row infinitely often, and then clusters at a point
of that row over a cluster point of its first coordinates, or eventually leaves every finite set
of rows, and then clusters at `(y, ω)` for a cluster point `y` of its first coordinates. So the
space is countably compact. (The space is `T₁` but not
Hausdorff: `(y, n)` and `(y, ω)` cannot be separated.)

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- A point of the Cantor space together with a level in `ω + 1`. -/
@[ext]
structure TwistedCantorLevels : Type where
  /-- The Cantor-space coordinate. -/
  y : ℕ → Bool
  /-- The level, in `ω + 1`. -/
  k : WithTop ℕ

namespace TwistedCantorLevels

/-- The basic neighbourhood of `x` determined by an open set `U ∋ x.y` and a level `m`. -/
def basic (x : TwistedCantorLevels) (U : Set (ℕ → Bool)) (m : ℕ) : Set TwistedCantorLevels :=
  {z | z.y ∈ U ∧ (z.k = x.k ∨ ((m : WithTop ℕ) ≤ z.k ∧ (x.k = ⊤ ∨ (z.y ≠ x.y ∧ z.k ≠ ⊤))))}

theorem basic_mono {x : TwistedCantorLevels} {U U' : Set (ℕ → Bool)} {m m' : ℕ} (hU : U ⊆ U')
    (hm : m' ≤ m) :
    basic x U m ⊆ basic x U' m' := by
  rintro z ⟨hz, h | ⟨hmz, h⟩⟩
  · exact ⟨hU hz, Or.inl h⟩
  · exact ⟨hU hz, Or.inr ⟨(WithTop.coe_le_coe.mpr hm).trans hmz, h⟩⟩

/-- Open sets contain a basic neighbourhood of each of their points. -/
instance instTopologicalSpace : TopologicalSpace TwistedCantorLevels where
  IsOpen W := ∀ x ∈ W, ∃ U, IsOpen U ∧ x.y ∈ U ∧ ∃ m : ℕ, basic x U m ⊆ W
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, 0, subset_univ _⟩
  isOpen_inter W₁ W₂ h₁ h₂ x hx := by
    obtain ⟨U₁, hU₁, hx₁, m₁, hb₁⟩ := h₁ x hx.1
    obtain ⟨U₂, hU₂, hx₂, m₂, hb₂⟩ := h₂ x hx.2
    exact ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hx₁, hx₂⟩, max m₁ m₂, subset_inter
      ((basic_mono inter_subset_left (le_max_left _ _)).trans hb₁)
      ((basic_mono inter_subset_right (le_max_right _ _)).trans hb₂)⟩
  isOpen_sUnion S hS x := by
    rintro ⟨W, hWS, hxW⟩
    obtain ⟨U, hU, hxU, m, hb⟩ := hS W hWS x hxW
    exact ⟨U, hU, hxU, m, hb.trans (subset_sUnion_of_mem hWS)⟩

theorem exists_basic_subset {x : TwistedCantorLevels} {W : Set TwistedCantorLevels} (hW : W ∈ 𝓝 x) :
    ∃ U, IsOpen U ∧ x.y ∈ U ∧ ∃ m : ℕ, basic x U m ⊆ W := by
  obtain ⟨O, hOW, hO, hxO⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, hU, hxU, m, hb⟩ := hO x hxO
  exact ⟨U, hU, hxU, m, hb.trans hOW⟩

theorem isOpen_basic (x : TwistedCantorLevels) {U : Set (ℕ → Bool)} (hU : IsOpen U) (m : ℕ) :
    IsOpen (basic x U m) := by
  intro z hz
  obtain ⟨hzU, h⟩ := hz
  by_cases hzx : z = x
  · subst hzx
    exact ⟨U, hU, hzU, m, subset_rfl⟩
  by_cases hxt : x.k = ⊤
  · refine ⟨U, hU, hzU, m, ?_⟩
    rintro w ⟨hwU, hw | ⟨hmw, -⟩⟩
    · refine ⟨hwU, Or.inr ⟨?_, Or.inl hxt⟩⟩
      rcases h with h | ⟨hmz, -⟩
      · rw [hw, h, hxt]; exact le_top
      · rw [hw]; exact hmz
    · exact ⟨hwU, Or.inr ⟨hmw, Or.inl hxt⟩⟩
  have hzy : z.y ≠ x.y := by
    rcases h with h | ⟨-, h | ⟨h, -⟩⟩
    · exact fun hy ↦ hzx (TwistedCantorLevels.ext hy h)
    · exact absurd h hxt
    · exact h
  have hzt : z.k ≠ ⊤ := by
    rcases h with h | ⟨-, h | ⟨-, h⟩⟩
    · rw [h]; exact hxt
    · exact absurd h hxt
    · exact h
  refine ⟨U \ {x.y}, hU.sdiff isClosed_singleton, ⟨hzU, hzy⟩, m, ?_⟩
  rintro w ⟨⟨hwU, hwx⟩, hw | ⟨hmw, hw⟩⟩
  · refine ⟨hwU, ?_⟩
    rcases h with h | ⟨hmz, -⟩
    · exact Or.inl (hw.trans h)
    · exact Or.inr ⟨hw ▸ hmz, Or.inr ⟨hwx, hw ▸ hzt⟩⟩
  · rcases hw with hw | ⟨-, hwt⟩
    · exact absurd hw hzt
    · exact ⟨hwU, Or.inr ⟨hmw, Or.inr ⟨hwx, hwt⟩⟩⟩

/-- The row at level `r`. -/
def row (r : WithTop ℕ) : Set TwistedCantorLevels := {z | z.k = r}

theorem isOpen_compl_row (r : WithTop ℕ) : IsOpen (row r)ᶜ := by
  intro x hx
  induction r using WithTop.recTopCoe with
  | top =>
    refine ⟨univ, isOpen_univ, mem_univ _, 0, ?_⟩
    rintro z ⟨-, hz | ⟨-, hz | ⟨-, hzt⟩⟩⟩
    · exact fun h ↦ hx (hz.symm.trans h)
    · exact absurd hz hx
    · exact hzt
  | coe n =>
    refine ⟨univ, isOpen_univ, mem_univ _, n + 1, ?_⟩
    rintro z ⟨-, hz | ⟨hmz, -⟩⟩
    · exact fun h ↦ hx (hz.symm.trans h)
    · intro h
      change z.k = (n : WithTop ℕ) at h
      rw [h] at hmz
      have : n + 1 ≤ n := by exact_mod_cast hmz
      omega

/-- The Cantor space has no isolated points. -/
theorem exists_ne_mem {y : ℕ → Bool} {U : Set (ℕ → Bool)} (hU : IsOpen U) (hy : y ∈ U) :
    ∃ y' ∈ U, y' ≠ y := by
  let f : ℕ → ℕ → Bool := fun j ↦ Function.update y j (!y j)
  have hf : Tendsto f atTop (𝓝 y) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    refine eventually_atTop.mpr ⟨i + 1, fun j hj ↦ ?_⟩
    simp only [f]
    rw [Function.update_of_ne (by omega)]
  obtain ⟨j, hj⟩ := (hf.eventually (hU.mem_nhds hy)).exists
  refine ⟨f j, hj, fun h ↦ ?_⟩
  have := congrFun h j
  simp [f] at this

theorem interior_row (r : WithTop ℕ) : interior (row r) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  have hxr : x.k = r := interior_subset hx
  obtain ⟨U, hU, hxU, m, hb⟩ := exists_basic_subset (isOpen_interior.mem_nhds hx)
  cases hk : x.k using WithTop.recTopCoe with
  | top =>
    have hz : (⟨x.y, m⟩ : TwistedCantorLevels) ∈ basic x U m := ⟨hxU, Or.inr ⟨le_rfl, Or.inl hk⟩⟩
    have := interior_subset (hb hz)
    change ((m : ℕ) : WithTop ℕ) = r at this
    rw [← hxr, hk] at this
    exact WithTop.coe_ne_top this
  | coe n =>
    obtain ⟨y', hy'U, hy'⟩ := exists_ne_mem hU hxU
    have hz : (⟨y', (max m (n + 1) : ℕ)⟩ : TwistedCantorLevels) ∈ basic x U m :=
      ⟨hy'U, Or.inr ⟨WithTop.coe_le_coe.mpr (le_max_left _ _),
        Or.inr ⟨hy', WithTop.coe_ne_top⟩⟩⟩
    have := interior_subset (hb hz)
    change ((max m (n + 1) : ℕ) : WithTop ℕ) = r at this
    rw [← hxr, hk] at this
    have : max m (n + 1) = n := by simpa using this
    omega

theorem not_baireSpace : ¬ BaireSpace TwistedCantorLevels := by
  intro _
  have hd := dense_iInter_of_isOpen (f := fun r : WithTop ℕ ↦ (row r)ᶜ) isOpen_compl_row
    (fun r ↦ interior_eq_empty_iff_dense_compl.mp (interior_row r))
  have hempty : (⋂ r : WithTop ℕ, (row r)ᶜ) = ∅ :=
    eq_empty_of_forall_notMem fun x hx ↦ mem_iInter.mp hx x.k rfl
  rw [hempty] at hd
  have h := hd.closure_eq
  rw [closure_empty] at h
  exact eq_empty_iff_forall_notMem.mp h.symm ⟨fun _ ↦ false, ⊤⟩ (mem_univ _)

theorem continuous_y : Continuous (fun z : TwistedCantorLevels ↦ z.y) :=
  continuous_def.mpr fun U hU _ hx ↦ ⟨U, hU, hx, 0, fun _ hz ↦ hz.1⟩

instance : TotallyDisconnectedSpace TwistedCantorLevels := by
  refine ⟨fun t _ ht ↦ ?_⟩
  have hy : ∀ a ∈ t, ∀ b ∈ t, a.y = b.y := fun a ha b hb ↦
    (ht.image _ continuous_y.continuousOn).subsingleton (mem_image_of_mem _ ha)
      (mem_image_of_mem _ hb)
  have key : ∀ c ∈ t, ∀ d ∈ t, ∀ n : ℕ, c.k = n → d.k ≠ n → False := by
    intro c hc d hd n hcn hdn
    obtain ⟨z, hzt, hzu, hzv⟩ := ht (basic c univ (n + 1)) (row n)ᶜ
      (isOpen_basic c isOpen_univ _) (isOpen_compl_row n)
      (fun z _ ↦ by
        by_cases hz : z.k = n
        · exact Or.inl ⟨mem_univ _, Or.inl (hz.trans hcn.symm)⟩
        · exact Or.inr hz)
      ⟨c, hc, mem_univ _, Or.inl rfl⟩ ⟨d, hd, hdn⟩
    rcases hzu with ⟨-, hz | ⟨-, hz | ⟨hzy, -⟩⟩⟩
    · exact hzv (hz.trans hcn)
    · rw [hcn] at hz; exact WithTop.coe_ne_top hz
    · exact hzy (hy z hzt c hc)
  intro a ha b hb
  by_contra hab
  have hk : a.k ≠ b.k := fun h ↦ hab (TwistedCantorLevels.ext (hy a ha b hb) h)
  cases hak : a.k using WithTop.recTopCoe with
  | top =>
    cases hbk : b.k using WithTop.recTopCoe with
    | top => exact hk (hak.trans hbk.symm)
    | coe n => exact key b hb a ha n hbk (by rw [hak]; exact WithTop.top_ne_coe)
  | coe n => exact key a ha b hb n hak (fun h ↦ hk (hak.trans h.symm))

instance : CountablyCompactSpace TwistedCantorLevels := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.mpr fun u _ ↦ ?_⟩
  by_cases h : ∃ r : WithTop ℕ, ∃ᶠ n in atTop, (u n).k = r
  · obtain ⟨r, hr⟩ := h
    have : (atTop ⊓ 𝓟 {n | (u n).k = r}).NeBot := frequently_iff_neBot.mp hr
    obtain ⟨y, -, hy⟩ := isCompact_univ (X := ℕ → Bool)
      (f := map (fun n ↦ (u n).y) (atTop ⊓ 𝓟 {n | (u n).k = r})) (le_principal_iff.mpr univ_mem)
    refine ⟨⟨y, r⟩, mem_univ _, mapClusterPt_iff_frequently.mpr fun W hW ↦ ?_⟩
    obtain ⟨U, hU, hyU, m, hb⟩ := exists_basic_subset hW
    have h1 := frequently_inf_principal.mp
      (frequently_map.mp (hy.frequently (hU.mem_nhds hyU)))
    exact h1.mono fun n hn ↦ hb ⟨hn.2, Or.inl hn.1⟩
  · push Not at h
    obtain ⟨y, -, hy⟩ := isCompact_univ (X := ℕ → Bool)
      (f := map (fun n ↦ (u n).y) atTop) (le_principal_iff.mpr univ_mem)
    refine ⟨⟨y, ⊤⟩, mem_univ _, mapClusterPt_iff_frequently.mpr fun W hW ↦ ?_⟩
    obtain ⟨U, hU, hyU, m, hb⟩ := exists_basic_subset hW
    have h1 := frequently_map.mp (hy.frequently (hU.mem_nhds hyU))
    have h2 : ∀ᶠ n in atTop, ∀ j ∈ Finset.range m, (u n).k ≠ j :=
      (Finset.eventually_all (Finset.range m)).mpr fun j _ ↦ (h j).mono fun _ h ↦ h
    refine (h1.and_eventually h2).mono fun n ⟨hnU, hn⟩ ↦ hb ⟨hnU, Or.inr ⟨?_, Or.inl rfl⟩⟩
    cases hk : (u n).k using WithTop.recTopCoe with
    | top => exact le_top
    | coe c =>
      refine WithTop.coe_le_coe.mpr (not_lt.mp fun hc ↦ hn c (Finset.mem_range.mpr hc) ?_)
      exact hk

end TwistedCantorLevels

end TopologyByExample
