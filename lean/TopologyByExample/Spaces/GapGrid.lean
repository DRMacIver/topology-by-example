/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Spaces.SparseTwin055
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.GapGrid`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.RefinementOrder
section _Consolidated_001

/-!
# Recovering an order after adjoining the cofinite topology

For upper-set spaces in which each failure of comparison has infinitely many
witnesses, almost inclusion of neighbourhoods recovers the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CofiniteRefinement

variable {X : Type*} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Each failed comparison has infinitely many witnesses above the second point. -/
def SeparatesInfinitely (X : Type*) [PartialOrder X] : Prop :=
  ∀ x y : X, ¬ x ≤ y → (Ici y \ Ici x).Infinite

private theorem cone_finite {U : Set (CofiniteRefinement X)} (hu : IsOpen U)
    {x : X} (hx : mk x ∈ U) : (Ici x \ (mk ⁻¹' U)).Finite := by
  obtain ⟨V, F, hV, hF, hxV, hsub⟩ := isOpen_iff.mp hu _ hx
  refine hF.subset fun y hy ↦ ?_
  by_contra h
  exact hy.2 (hsub (show mk y ∈ val ⁻¹' (V \ F) from
    ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hV (mem_Ici.mp hy.1) hxV.1, h⟩))

private theorem cone_open (x : X) : IsOpen (val ⁻¹' Ici x : Set (CofiniteRefinement X)) := by
  have hu : IsOpen (Ici x) := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
  simpa using isOpen_basic hu (finite_empty : (∅ : Set X).Finite)

private theorem underlying_mono (h : SeparatesInfinitely X)
    (f : CofiniteRefinement X ≃ₜ CofiniteRefinement X) :
    Monotone (fun x ↦ (f (mk x)).val) := by
  intro x y hxy
  by_contra hn
  have a := cone_finite ((cone_open (f (mk x)).val).preimage f.continuous)
    (x := x) (show (f (mk x)).val ∈ Ici (f (mk x)).val from le_rfl)
  have b := cone_finite ((cone_open y).preimage f.symm.continuous)
    (x := (f (mk y)).val) (by
      change (f.symm (f (mk y))).val ∈ Ici y
      simp)
  apply h _ _ hn
  refine (b.union (a.image fun z ↦ (f (mk z)).val)).subset fun z hz ↦ ?_
  by_cases hy : y ≤ (f.symm (mk z)).val
  · right
    refine ⟨(f.symm (mk z)).val, ⟨hxy.trans hy, ?_⟩, ?_⟩
    · change ¬ (f (f.symm (mk z))).val ∈ Ici (f (mk x)).val
      rw [f.apply_symm_apply]
      exact hz.2
    · change (f (f.symm (mk z))).val = z
      rw [f.apply_symm_apply]
  · exact Or.inl ⟨hz.1, hy⟩

private theorem cont_mono {f : X → X} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

/-- A homeomorphism of the refinement acts by an original homeomorphism. -/
private def underlying (h : SeparatesInfinitely X)
    (f : CofiniteRefinement X ≃ₜ CofiniteRefinement X) : X ≃ₜ X where
  toEquiv := (equiv.symm.trans f.toEquiv).trans equiv
  continuous_toFun := cont_mono (underlying_mono h f)
  continuous_invFun := cont_mono (underlying_mono h f.symm)

/-- Unique homogeneity survives the refinement when the order can be recovered. -/
theorem uniquelyHomogeneous [UniquelyHomogeneousSpace X] (h : SeparatesInfinitely X) :
    UniquelyHomogeneousSpace (CofiniteRefinement X) where
  out x y := by
    obtain ⟨f, hf, hu⟩ := UniquelyHomogeneousSpace.out x.val y.val
    refine ⟨homeomorph f, ?_, fun g hg ↦ ?_⟩
    · exact equiv.injective hf
    · have he : underlying h g = f := hu _ (congrArg val hg)
      subst f
      exact Homeomorph.ext fun _ ↦ rfl

/-- Commutativity survives the same refinement. -/
theorem abelian [AbelianHomeomorphismGroup X] (h : SeparatesInfinitely X) :
    AbelianHomeomorphismGroup (CofiniteRefinement X) where
  out f g := by
    apply Homeomorph.ext
    intro x
    apply equiv.injective
    exact DFunLike.congr_fun (AbelianHomeomorphismGroup.out (underlying h f)
      (underlying h g)) x.val


open Filter

/-- Positive translations escaping every principal lower set converge to
the identity in the compact-open topology, while their inverses do not. -/
theorem not_compactOpen [Nonempty X] (f : ℕ → X ≃ₜ X)
    (hpos : ∀ n x, x ≤ f n x)
    (hesc : ∀ x z, ∀ᶠ n in atTop, ¬ f n x ≤ z) :
    ¬ CompactOpenHomeoGroup (CofiniteRefinement X) := by
  let Y := CofiniteRefinement X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let F : ℕ → Y ≃ₜ Y := fun n ↦ homeomorph (f n)
  have hi : IsInducing (Homeomorph.toContinuousMap : (Y ≃ₜ Y) → C(Y, Y)) := ⟨rfl⟩
  have hm (n : ℕ) : Monotone (f n) := fun _ _ h ↦
    Topology.IsUpperSet.specializes_iff_le.mp
      ((Topology.IsUpperSet.specializes_iff_le.mpr h).map (f n).continuous)
  have ht : Tendsto F atTop (𝓝 (Homeomorph.refl Y)) := by
    apply hi.tendsto_nhds_iff.mpr
    refine ContinuousMap.tendsto_nhds_compactOpen.mpr fun K hK U hU hsub ↦ ?_
    obtain ⟨s, hs, hc⟩ := hK.elim_nhds_subcover (fun x ↦ val ⁻¹' Ici x.val)
      (fun x _ ↦ (cone_open x.val).mem_nhds (show x.val ∈ Ici x.val from le_rfl))
    have hev : ∀ᶠ n in atTop, ∀ x ∈ s, MapsTo (F n) (val ⁻¹' Ici x.val) U := by
      apply (eventually_all_finset _).mpr
      intro x hx
      have hxU : x ∈ U := hsub (hs x hx)
      filter_upwards [(eventually_all_finite (cone_finite hU (x := x.val) hxU)).mpr
        (fun z _ ↦ hesc x.val z)] with n hn
      intro y hy
      by_contra h
      exact hn (f n y.val) ⟨le_trans (mem_Ici.mp hy) (hpos n y.val), h⟩
        (hm n (mem_Ici.mp hy))
    filter_upwards [hev] with n hn
    intro y hy
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (hc hy)
    exact hn x hx hyx
  intro h
  let x := Classical.arbitrary X
  have ht' := (CompactOpenHomeoGroup.continuous_symm (X := Y)).continuousAt.tendsto.comp ht
  have he := ContinuousMap.tendsto_nhds_compactOpen.mp (hi.tendsto_nhds_iff.mp ht')
    {mk x} isCompact_singleton _ (cone_open x)
    (mapsTo_singleton.mpr (show x ∈ Ici x from le_rfl))
  obtain ⟨n, hn, hx⟩ := (he.and (hesc x x)).exists
  have hx' : x ≤ (f n).symm x := hn (mem_singleton (mk x))
  exact hx (by simpa using hm n hx')

end TopologyByExample.CofiniteRefinement

namespace TopologyByExample.Spaces.RealLayeredSpace

/-- A short interval on the same level witnesses every failed comparison. -/
theorem separatesInfinitely : CofiniteRefinement.SeparatesInfinitely X := by
  intro x y hn
  obtain ⟨t, ht, hbad⟩ : ∃ t : ℝ, y.r < t ∧ ∀ r < t, ¬ x ≤ (⟨y.n, r⟩ : X) := by
    rcases lt_trichotomy x.n y.n with h | h | h
    · refine ⟨x.r + cost (y.n - x.n), lt_of_not_ge (fun e ↦ hn (.inr ⟨h, e⟩)), ?_⟩
      rintro r hr (⟨e, -⟩ | ⟨-, e⟩)
      · exact h.ne e
      · exact hr.not_ge e
    · refine ⟨x.r, lt_of_not_ge (fun e ↦ hn (.inl ⟨h, e⟩)), ?_⟩
      rintro r hr (⟨-, e⟩ | ⟨e, -⟩)
      · exact hr.not_ge e
      · exact e.ne h
    · refine ⟨y.r + 1, by linarith, ?_⟩
      rintro r _ (⟨e, -⟩ | ⟨e, -⟩)
      · exact h.ne e.symm
      · exact h.not_ge e.le
  have hi : Function.Injective (fun r : ℝ ↦ (⟨y.n, r⟩ : X)) :=
    fun _ _ e ↦ congrArg X.r e
  refine ((Ico_infinite ht).image hi.injOn).mono ?_
  rintro _ ⟨r, hr, rfl⟩
  exact ⟨Or.inl ⟨rfl, hr.1⟩, hbad r hr.2⟩

end TopologyByExample.Spaces.RealLayeredSpace

namespace TopologyByExample.Spaces.RealLayeredSpace

open CofiniteRefinement Filter

/-- Finite deletions preserve sharp transitivity on the real layers. -/
theorem refined_unique : UniquelyHomogeneousSpace (CofiniteRefinement X) := by
  have := unique
  exact CofiniteRefinement.uniquelyHomogeneous separatesInfinitely

/-- The refined space still has only translations as homeomorphisms. -/
theorem refined_abelian : AbelianHomeomorphismGroup (CofiniteRefinement X) := by
  have := RealLayeredSpace.abelian
  exact CofiniteRefinement.abelian separatesInfinitely

/-- Upward real translations show discontinuity of inversion. -/
theorem refined_not_cog : ¬ CompactOpenHomeoGroup (CofiniteRefinement X) := by
  have : Nonempty X := ⟨⟨0, 0⟩⟩
  choose f hf using fun n : ℕ ↦ exists_translation n
  apply CofiniteRefinement.not_compactOpen f
  · intro n x
    rw [hf]
    exact Or.inl ⟨rfl, le_add_of_nonneg_right (Nat.cast_nonneg _)⟩
  intro x z
  obtain ⟨m, hm⟩ := exists_nat_gt (max (z.r - x.r) (z.r - x.r - cost (z.n - x.n)))
  filter_upwards [eventually_ge_atTop m] with n hn
  rw [hf]
  have he : (m : ℝ) ≤ n := by exact_mod_cast hn
  rw [max_lt_iff] at hm
  rintro (⟨-, h⟩ | ⟨-, h⟩)
  · change x.r + n ≤ z.r at h
    linarith
  · change x.r + n + cost (z.n - x.n) ≤ z.r at h
    linarith

private def grid (p : ℤ × ℕ) : CofiniteRefinement X := mk ⟨p.1, p.2⟩

private theorem grid_mem {U : Set (CofiniteRefinement X)} (hu : IsOpen U)
    {x : CofiniteRefinement X} (hx : x ∈ U) (k : ℤ) (hk : x.val.n < k) :
    ∀ᶠ m : ℕ in atTop, grid (k, m) ∈ U := by
  obtain ⟨V, F, hv, hf, h, hs⟩ := isOpen_iff.mp hu x hx
  obtain ⟨b, hb⟩ := (hf.image X.r).bddAbove
  obtain ⟨m, hm⟩ := exists_nat_gt (max b (x.val.r + cost (k - x.val.n)))
  filter_upwards [eventually_ge_atTop m] with n hn
  have hmn : (m : ℝ) ≤ n := by exact_mod_cast hn
  rw [max_lt_iff] at hm
  apply hs
  constructor
  · apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv _ h.1
    exact Or.inr ⟨hk, hm.2.le.trans hmn⟩
  · intro he
    exact (hm.1.trans_le hmn).not_ge (hb (mem_image_of_mem X.r he))

/-- The integral grid is dense even after finite deletions. -/
theorem refined_separable : SeparableSpace (CofiniteRefinement X) := by
  refine ⟨range grid, countable_range _, fun x ↦ mem_closure_iff.mpr fun U hu hx ↦ ?_⟩
  obtain ⟨m, hm⟩ := (grid_mem hu hx (x.val.n + 1) (by omega)).exists
  exact ⟨_, hm, mem_range_self _⟩

/-- Two nonempty refined opens meet on every sufficiently high level. -/
theorem refined_hyperconnected : PreirreducibleSpace (CofiniteRefinement X) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    let k := max x.val.n y.val.n + 1
    obtain ⟨m, hm, hn⟩ := ((grid_mem hu hx k (by dsimp [k]; omega)).and
      (grid_mem hv hy k (by dsimp [k]; omega))).exists
    exact ⟨_, trivial, hm, hn⟩

end TopologyByExample.Spaces.RealLayeredSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.GapGrid
section _Consolidated_002

/-!
# A grid with a gap in the vertical order

An order cover increases either the first coordinate by one or the second by two
or three. A coincidence of a two-edge path with a three-edge path identifies the
vertical edges. Every homeomorphism is therefore a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Spaces.GapGrid

/-- Points of the gap grid. -/
@[ext] structure X where
  /-- Horizontal coordinate. -/
  i : ℤ
  /-- Vertical coordinate. -/
  j : ℤ

instance : Countable X := Function.Injective.countable (f := fun x : X ↦ (x.i, x.j))
  (fun _ _ h ↦ X.ext_iff.mpr (Prod.mk.inj h))

instance : Infinite X := Infinite.of_injective (fun i : ℤ ↦ X.mk i 0)
  (fun _ _ h ↦ congrArg X.i h)

instance : PartialOrder X where
  le x y := x.i ≤ y.i ∧ (x.j = y.j ∨ x.j + 2 ≤ y.j)
  le_refl x := ⟨le_rfl, Or.inl rfl⟩
  le_trans x y z := by omega
  le_antisymm x y := by rw [X.ext_iff]; omega

instance : TopologicalSpace X := Topology.upperSet X
instance : Topology.IsUpperSet X := ⟨rfl⟩

private theorem le_def {x y : X} : x ≤ y ↔ x.i ≤ y.i ∧ (x.j = y.j ∨ x.j + 2 ≤ y.j) := Iff.rfl

private def E (x : X) : X := ⟨x.i + 1, x.j⟩
private def V (x : X) (k : ℤ) : X := ⟨x.i, x.j + k⟩

private def Edge (x y : X) : Prop := x ≤ y ∧ x ≠ y ∧
    ∀ z, x ≤ z → z ≤ y → z = x ∨ z = y

private theorem edge_iff {x y : X} : Edge x y ↔ y = E x ∨ y = V x 2 ∨ y = V x 3 := by
  constructor
  · rintro ⟨h, hn, hmin⟩
    have h₁ := hmin (E x)
    have h₂ := hmin (V x 2)
    simp [le_def, ne_eq, X.ext_iff, E, V] at h hn h₁ h₂ ⊢
    omega
  · intro h
    refine ⟨?_, ?_, fun z ↦ ?_⟩ <;> simp only [le_def, ne_eq, X.ext_iff, E, V] at h ⊢ <;> omega

private theorem mono (f : X ≃ₜ X) : Monotone f := fun _ _ h ↦
  Topology.IsUpperSet.specializes_iff_le.mp
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).map f.continuous)

private theorem map_edge (f : X ≃ₜ X) {x y : X} (h : Edge x y) : Edge (f x) (f y) := by
  refine ⟨mono f h.1, f.injective.ne h.2.1, ?_⟩
  intro z hz hz'
  obtain ⟨w, rfl⟩ := f.surjective z
  have h₁ : x ≤ w := by simpa using mono f.symm hz
  have h₂ : w ≤ y := by simpa using mono f.symm hz'
  exact (h.2.2 _ h₁ h₂).imp (congrArg f) (congrArg f)

private theorem weight {x y : X} (h : Edge x y) :
    2 ≤ 2 * (y.i - x.i) + y.j - x.j ∧ 2 * (y.i - x.i) + y.j - x.j ≤ 3 ∧ x.i ≤ y.i := by
  simp only [edge_iff, X.ext_iff, E, V] at h
  omega

private theorem paths {x y z t w : X} (a : Edge x y) (b : Edge y w)
    (c : Edge x z) (d : Edge z t) (e : Edge t w) : y = V x 3 ∧ z = V x 2 := by
  have ha := weight a
  have hb := weight b
  have hc := weight c
  have hd := weight d
  have he := weight e
  simp only [edge_iff, X.ext_iff, E, V] at a b c ⊢
  omega

private theorem vertical (f : X ≃ₜ X) (x : X) :
    f (V x 3) = V (f x) 3 ∧ f (V x 2) = V (f x) 2 := by
  apply paths (t := f (V x 4)) (w := f (V x 6)) <;> apply map_edge <;>
    simp [edge_iff, E, V, add_assoc]

private theorem horizontal (f : X ≃ₜ X) (x : X) : f (E x) = E (f x) := by
  rcases edge_iff.mp (map_edge f (edge_iff.mpr (Or.inl (rfl : E x = _)))) with h | h | h
  · exact h
  · have := f.injective (h.trans (vertical f x).2.symm)
    simp [E, V] at this
  · have := f.injective (h.trans (vertical f x).1.symm)
    simp [E, V] at this

private theorem const_of_step (g : ℤ → ℤ × ℤ) (step : ∀ n, g (n + 1) = g n) (n : ℤ) :
    g n = g 0 := by
  induction n using Int.induction_on with
  | zero => rfl
  | succ n ih => exact (step _).trans ih
  | pred n ih => exact (show g (-↑n - 1) = g (-↑n) by simpa using (step (-↑n - 1)).symm).trans ih

private theorem translation (f : X ≃ₜ X) (x y : X) :
    (f x).i - x.i = (f y).i - y.i ∧ (f x).j - x.j = (f y).j - y.j := by
  let g (i j : ℤ) := ((f ⟨i, j⟩).i - i, (f ⟨i, j⟩).j - j)
  have hc (i j : ℤ) : g i j = g 0 0 := by
    refine (const_of_step (fun k ↦ g k j) ?_ i).trans (const_of_step (g 0) ?_ j)
    · intro n
      have h := horizontal f ⟨n, j⟩
      simp only [g, E, X.ext_iff, Prod.mk.injEq] at h ⊢
      omega
    · intro n
      have h := (vertical f ⟨0, n + 1⟩).2
      have k := (vertical f ⟨0, n⟩).1
      simp only [V, add_assoc, show (1 : ℤ) + 2 = 3 by decide] at h k
      rw [k] at h
      simp only [g, X.ext_iff, Prod.mk.injEq] at h ⊢
      omega
  exact Prod.mk.inj ((hc x.i x.j).trans (hc y.i y.j).symm)

private theorem cont {a b : ℤ} : Continuous (fun x : X ↦ X.mk (x.i + a) (x.j + b)) := by
  refine continuous_def.mpr fun _ hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage ?_)
  intro x y h
  simp only [le_def] at h ⊢
  omega

private def shift (a b : ℤ) : X ≃ₜ X where
  toFun x := ⟨x.i + a, x.j + b⟩
  invFun x := ⟨x.i + -a, x.j + -b⟩
  left_inv x := by simp
  right_inv x := by simp
  continuous_toFun := cont
  continuous_invFun := cont

/-- Each ordered pair of points specifies exactly one translation. -/
theorem unique : UniquelyHomogeneousSpace X where
  out x y := by
    refine ⟨shift (y.i - x.i) (y.j - x.j), ?_, fun f hf ↦ Homeomorph.ext fun z ↦ ?_⟩
    · change X.mk _ _ = y
      rw [X.ext_iff]
      dsimp
      omega
    · have h := translation f z x
      rw [hf] at h
      change f z = X.mk _ _
      rw [X.ext_iff]
      dsimp
      omega

/-- Coordinate translations commute. -/
theorem abelian : AbelianHomeomorphismGroup X where
  out f g := by
    apply Homeomorph.ext
    intro x
    have := translation f (g x) x
    have := translation g (f x) x
    change g (f x) = f (g x)
    rw [X.ext_iff]
    omega

/-- The specialization order is antisymmetric. -/
theorem t0Space : T0Space X :=
  (t0Space_iff_inseparable _).2 fun _ _ h ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)

/-- Strictly comparable points witness the failure of T₁. -/
theorem not_t1 : ¬ T1Space X := by
  intro h
  have hs : (X.mk 1 0) ⤳ (X.mk 0 0) :=
    Topology.IsUpperSet.specializes_iff_le.mpr (by simp [le_def])
  exact (by simp : X.mk 1 0 ≠ X.mk 0 0) (specializes_iff_eq.mp hs)

open CofiniteRefinement

private theorem separates : SeparatesInfinitely X := by
  intro x y h
  by_cases hi : x.i ≤ y.i
  · let f := fun n : ℕ ↦ X.mk (y.i + n) y.j
    have hinj : Function.Injective f := by
      intro n m he
      simpa [f] using congrArg X.i he
    refine (infinite_range_of_injective hinj).mono ?_
    rintro _ ⟨n, rfl⟩
    simp only [Set.mem_sdiff, mem_Ici, le_def, f, true_or, and_true] at *
    omega
  · let f := fun n : ℕ ↦ X.mk y.i (y.j + 2 + n)
    have hinj : Function.Injective f := by
      intro n m he
      simpa [f] using congrArg X.j he
    refine (infinite_range_of_injective hinj).mono ?_
    rintro _ ⟨n, rfl⟩
    simp only [Set.mem_sdiff, mem_Ici, le_def, f]
    omega

/-- The refined grid has the same commuting translations. -/
theorem refined_abelian : AbelianHomeomorphismGroup (CofiniteRefinement X) := by
  have := abelian
  exact CofiniteRefinement.abelian separates

/-- Horizontal translations by natural numbers witness discontinuity of inversion. -/
theorem refined_not_cog : ¬ CompactOpenHomeoGroup (CofiniteRefinement X) := by
  apply CofiniteRefinement.not_compactOpen (fun n ↦ shift n 0)
  · intro n x
    change x ≤ X.mk _ _
    simp [le_def]
  intro x z
  filter_upwards [eventually_ge_atTop (z.i - x.i + 1).toNat] with n hn
  change ¬ X.mk _ _ ≤ z
  simp only [le_def]
  omega

/-- Every nonempty open set in the refinement contains a final diagonal segment. -/
private theorem diagonal {U : Set (CofiniteRefinement X)} (hu : IsOpen U) (x) (hx : x ∈ U) :
    ∀ᶠ n : ℤ in atTop, mk (X.mk n n) ∈ U := by
  obtain ⟨V, F, hv, hf, h, hs⟩ := isOpen_iff.mp hu x hx
  obtain ⟨b, hb⟩ := (hf.image X.i).bddAbove
  filter_upwards [eventually_ge_atTop (b + 1), eventually_ge_atTop x.val.i,
    eventually_ge_atTop (x.val.j + 2)] with n hn hi hj
  refine hs ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv ?_ h.1, ?_⟩
  · exact ⟨hi, Or.inr hj⟩
  · intro he
    have hnb : n ≤ b := hb (mem_image_of_mem X.i he)
    omega

/-- Two nonempty opens meet along the diagonal after refinement. -/
theorem refined_hyperconnected : PreirreducibleSpace (CofiniteRefinement X) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn, hn'⟩ := ((diagonal hu x hx).and (diagonal hv y hy)).exists
    exact ⟨_, trivial, hn, hn'⟩

/-- Two nonempty opens in the original grid meet along the same diagonal. -/
theorem hyperconnected : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn, hn'⟩ := ((diagonal (hu.preimage continuous_val) (mk x) hx).and
      (diagonal (hv.preimage continuous_val) (mk y) hy)).exists
    exact ⟨X.mk n n, trivial, hn, hn'⟩

end TopologyByExample.Spaces.GapGrid

end
end _Consolidated_002
