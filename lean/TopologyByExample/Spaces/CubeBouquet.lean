/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Consolidated.Sweep30Part05
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.ProjectionCubes

/-!
# Further properties of the convergent bouquet of cubes

The convergent bouquet of cubes is `BouquetOfCubes`
(`TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses.BouquetOfCubes`): the points of the
Hilbert cube `ℕ → [0, 1]` supported in a single block `cubeBlock n` of `n + 1` consecutive
coordinates. The block `n` carries a copy `blockEmbed n` of the cube `[0, 1]^(n + 1)`; the cubes
meet only at the origin, and every neighbourhood of the origin contains all but finitely many of
them.

Compactness, complete metrizability, local connectedness, countable dimension and the failure of
finite dimension are proved where the space is defined (`Theorems/Consolidated/Sweep30Part05`),
and contractibility in `Theorems/ProjectionCubes` (`IndependentProjection.cubes_contractible`).
This file adds:

* it is nonempty, nontrivial and metrizable;
* it has the fixed-point property (Brouwer's theorem on the cube containing the image of the
  origin);
* the origin is a cut point;
* it is not rigid (exchanging the two coordinates of the block `1`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses.BouquetOfCubes

open TopologyByExample.PolishSpaces

theorem two_dvd_mul_succ (n : ℕ) : 2 ∣ n * (n + 1) := (Nat.even_mul_succ_self n).two_dvd

theorem mem_cubeBlock_zero {k : ℕ} : k ∈ cubeBlock 0 ↔ k = 0 := by
  simp only [cubeBlock, mem_ofPred_eq]; omega

theorem one_mem_cubeBlock_one : 1 ∈ cubeBlock 1 := by norm_num [cubeBlock]

theorem two_mem_cubeBlock_one : 2 ∈ cubeBlock 1 := by norm_num [cubeBlock]

/-- The point with a single coordinate `k` equal to `1`. -/
def single (k n : ℕ) (hk : k ∈ cubeBlock n) : BouquetOfCubes :=
  ⟨fun j ↦ if j = k then 1 else 0, n, fun j hj ↦ by
    simp only [ite_eq_right_iff]
    rintro rfl
    exact absurd hk hj⟩

theorem single_ne_origin (k n : ℕ) (hk : k ∈ cubeBlock n) : single k n hk ≠ origin := fun h ↦ by
  have := congrFun (congrArg Subtype.val h) k
  simp [single, origin] at this

instance : Nonempty BouquetOfCubes := ⟨origin⟩

instance : Nontrivial BouquetOfCubes :=
  ⟨⟨single 0 0 (mem_cubeBlock_zero.2 rfl), origin, single_ne_origin _ _ _⟩⟩

/-- The convergent bouquet of cubes is metrizable. -/
theorem metrizableSpace : TopologicalSpace.MetrizableSpace BouquetOfCubes :=
  have := isCompletelyMetrizableSpace
  inferInstance

/-- A point supported in the block `n` vanishes off it, in particular on every other block. -/
theorem eq_zero_of_ne {x : BouquetOfCubes} {n : ℕ} (hx : ∀ k, k ∉ cubeBlock n → x.val k = 0)
    {m : ℕ} (hm : m ≠ n) (j : ℕ) (hj : j ∈ cubeBlock m) :
    x.val j = 0 :=
  hx j fun hj' ↦ disjoint_left.1 (disjoint_cubeBlock hm) hj hj' |>.elim

/-! ### Fixed points -/

/-- The coordinates of the block `n`. -/
def cubeProj (n : ℕ) (x : BouquetOfCubes) : Fin (n + 1) → I :=
  fun i ↦ x.val (n * (n + 1) / 2 + i)

theorem continuous_cubeProj (n : ℕ) : Continuous (cubeProj n) :=
  continuous_pi fun _ ↦ (continuous_apply _).comp continuous_subtypeVal

theorem mem_cubeBlock_add (n : ℕ) (i : Fin (n + 1)) : n * (n + 1) / 2 + i ∈ cubeBlock n := by
  have h1 := two_dvd_mul_succ n
  have h2 := two_dvd_mul_succ (n + 1)
  have h3 : (n + 1) * (n + 2) = n * (n + 1) + 2 * (n + 1) := by ring
  have hi := i.isLt
  simp only [cubeBlock, mem_ofPred_eq]
  omega

theorem cubeProj_blockEmbed (n : ℕ) (p : Fin (n + 1) → I) : cubeProj n (blockEmbed n p) = p := by
  funext i
  have hk := mem_cubeBlock_add n i
  simp only [cubeBlock, mem_ofPred_eq] at hk
  simp only [cubeProj, blockEmbed, hk, and_self, ↓reduceDIte, Nat.add_sub_cancel_left]

theorem blockEmbed_cubeProj {n : ℕ} {x : BouquetOfCubes}
    (hx : ∀ k, k ∉ cubeBlock n → x.val k = 0) : blockEmbed n (cubeProj n x) = x := by
  apply Subtype.ext
  funext k
  by_cases hk : n * (n + 1) / 2 ≤ k ∧ k < (n + 1) * (n + 2) / 2
  · simp only [blockEmbed, cubeProj, hk, and_self, ↓reduceDIte]
    exact congrArg x.val (Nat.add_sub_cancel' hk.1)
  · simp only [blockEmbed, hk, ↓reduceDIte]
    exact (hx k hk).symm

theorem blockEmbed_zero (n : ℕ) : blockEmbed n 0 = origin := by
  apply Subtype.ext
  funext k
  simp [blockEmbed, origin]

/-- The convergent bouquet of cubes has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty BouquetOfCubes := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨m, hm⟩ := (f origin).property
  obtain ⟨v, hv⟩ := (fixedPointProperty_fin_unitInterval (m + 1)).out
    (cubeProj m ∘ f ∘ blockEmbed m)
    ((continuous_cubeProj m).comp (hf.comp (isClosedEmbedding_blockEmbed m).continuous))
  refine ⟨blockEmbed m v, ?_⟩
  by_cases hin : ∀ k, k ∉ cubeBlock m → (f (blockEmbed m v)).val k = 0
  · rw [← blockEmbed_cubeProj hin]
    exact congrArg (blockEmbed m) hv
  · exfalso
    push Not at hin
    obtain ⟨k, hkm, hk⟩ := hin
    obtain ⟨m', hm'⟩ := (f (blockEmbed m v)).property
    have hk' : k ∈ cubeBlock m' := by_contra fun h ↦ hk (hm' k h)
    have hmm' : m ≠ m' := fun h ↦ hkm (h ▸ hk')
    have hv0 : v = 0 := by
      rw [← hv]
      funext i
      exact eq_zero_of_ne hm' hmm' _ (mem_cubeBlock_add m i)
    rw [hv0, blockEmbed_zero] at hk
    exact hk (hm k hkm)

/-! ### The cut point at the origin -/

/-- The origin is a cut point of the convergent bouquet of cubes. -/
theorem hasCutPoint : HasCutPoint BouquetOfCubes := by
  have := preconnectedSpace
  refine ⟨⟨origin, fun h ↦ ?_⟩⟩
  let u : Set BouquetOfCubes := {x | x.val 0 ≠ 0}
  let v : Set BouquetOfCubes := ⋃ k : {k : ℕ // k ≠ 0}, {x | x.val k ≠ 0}
  have hu : IsOpen u := isOpen_ne_fun ((continuous_apply 0).comp continuous_subtypeVal)
    continuous_const
  have hv : IsOpen v := isOpen_iUnion fun k ↦
    isOpen_ne_fun ((continuous_apply k.val).comp continuous_subtypeVal) continuous_const
  have hcov : ({origin}ᶜ : Set BouquetOfCubes) ⊆ u ∪ v := by
    intro x hx
    have hne : x.val ≠ 0 := fun h0 ↦ hx (Subtype.ext h0)
    obtain ⟨k, hk⟩ := Function.ne_iff.1 hne
    by_cases hk0 : k = 0
    · subst hk0; exact Or.inl hk
    · exact Or.inr (mem_iUnion.2 ⟨⟨k, hk0⟩, hk⟩)
  have h1 : single 0 0 (mem_cubeBlock_zero.2 rfl) ∈ u := by simp [u, single]
  have h2 : single 1 1 one_mem_cubeBlock_one ∈ v :=
    mem_iUnion.2 ⟨⟨1, one_ne_zero⟩, by simp [single]⟩
  obtain ⟨x, -, hxu, hxv⟩ :=
    h u v hu hv hcov ⟨_, single_ne_origin _ _ _, h1⟩ ⟨_, single_ne_origin _ _ _, h2⟩
  obtain ⟨⟨k, hk0⟩, hk⟩ := mem_iUnion.1 hxv
  change x.val k ≠ 0 at hk
  change x.val 0 ≠ 0 at hxu
  obtain ⟨n, hn⟩ := x.property
  have h0n : 0 ∈ cubeBlock n := by_contra fun h ↦ hxu (hn 0 h)
  by_cases hn0 : n = 0
  · subst hn0
    exact hk (hn k fun h ↦ hk0 (mem_cubeBlock_zero.1 h))
  · exact hxu (eq_zero_of_ne hn (Ne.symm hn0) 0 (mem_cubeBlock_zero.2 rfl))

/-! ### A nontrivial self-homeomorphism -/

/-- Exchanging the coordinates `1` and `2` keeps every block. -/
theorem swap_not_mem {k n : ℕ} (hk : k ∉ cubeBlock n) : Equiv.swap 1 2 k ∉ cubeBlock n := by
  by_cases hk12 : k = 1 ∨ k = 2
  · have hn : n ≠ 1 := by
      rintro rfl
      rcases hk12 with rfl | rfl
      exacts [hk one_mem_cubeBlock_one, hk two_mem_cubeBlock_one]
    have hs : Equiv.swap 1 2 k ∈ cubeBlock 1 := by
      rcases hk12 with rfl | rfl
      · rw [Equiv.swap_apply_left]; exact two_mem_cubeBlock_one
      · rw [Equiv.swap_apply_right]; exact one_mem_cubeBlock_one
    exact fun h ↦ disjoint_left.1 (disjoint_cubeBlock hn) h hs
  · push Not at hk12
    rwa [Equiv.swap_apply_of_ne_of_ne hk12.1 hk12.2]

/-- The coordinate exchange, as a map of the bouquet. -/
def swapMap (x : BouquetOfCubes) : BouquetOfCubes :=
  ⟨fun k ↦ x.val (Equiv.swap 1 2 k), by
    obtain ⟨n, hn⟩ := x.property
    exact ⟨n, fun k hk ↦ hn _ (swap_not_mem hk)⟩⟩

theorem swapMap_swapMap (x : BouquetOfCubes) : swapMap (swapMap x) = x := by
  apply Subtype.ext; funext k; simp [swapMap]

theorem continuous_swapMap : Continuous swapMap :=
  Continuous.subtype_mk (continuous_pi fun k ↦
    ((continuous_apply (Equiv.swap 1 2 k)).comp continuous_subtypeVal :
      Continuous fun x : BouquetOfCubes ↦ x.val (Equiv.swap 1 2 k))) _

/-- The convergent bouquet of cubes is not rigid. -/
theorem not_rigidSpace : ¬RigidSpace BouquetOfCubes := by
  intro h
  let e : BouquetOfCubes ≃ₜ BouquetOfCubes :=
    { toFun := swapMap
      invFun := swapMap
      left_inv := swapMap_swapMap
      right_inv := swapMap_swapMap
      continuous_toFun := continuous_swapMap
      continuous_invFun := continuous_swapMap }
  have he := congrArg (fun g : BouquetOfCubes ≃ₜ BouquetOfCubes ↦
    (g (single 1 1 one_mem_cubeBlock_one)).val 2) (h.out e)
  simp [e, swapMap, single] at he

end TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses.BouquetOfCubes
