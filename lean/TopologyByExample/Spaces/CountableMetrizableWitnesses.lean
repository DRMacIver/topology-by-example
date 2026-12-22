/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.OrdinalProfiles
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Spaces.SmallPropertySetWitnesses
public import TopologyByExample.Theorems.TinyBundle027
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.RatLemmas

/-!
# Countable metrizable spaces that are not scattered

The space `RationalsWithIsolatedPoints` is `ℚ` together with a dense set of isolated points. It is
countable, metrizable and Baire, but not scattered. Its sums, and those of `ℚ`, with countable
ordinal spaces realise many combinations of properties of the homeomorphism group.

## Main statements

* `not_finitelyManyOrbits_sum`: a sum with a scattered summand of infinite Cantor–Bendixson rank
  has infinitely many orbits.
* `sum_fixed_of_derived`: a criterion for a point of a sum to be fixed by every homeomorphism.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open embeddings preserve membership in the derived sets of finite order. -/
theorem mem_cbDerivedSetIter_iff {f : X → Y} (hf : IsOpenEmbedding f) (n : ℕ) (x : X) :
    f x ∈ cbDerivedSetIter n (univ : Set Y) ↔ x ∈ cbDerivedSetIter n (univ : Set X) := by
  induction n generalizing x with
  | zero => simp [cbDerivedSetIter]
  | succ n ih =>
    change _ ∧ _ ↔ _ ∧ _
    refine and_congr (ih x) ?_
    rw [← mem_preimage, hf.isOpenMap.preimage_closure_eq_closure_preimage hf.continuous]
    have h : f ⁻¹' (cbDerivedSetIter n (univ : Set Y) \ {f x}) =
        cbDerivedSetIter n (univ : Set X) \ {x} := by
      ext y
      simp [ih y, hf.injective.eq_iff]
    rw [h]

private theorem cbDerivedSetIter_anti (m n : ℕ) :
    cbDerivedSetIter (n + m) (univ : Set X) ⊆ cbDerivedSetIter n univ := by
  induction m with
  | zero => exact subset_rfl
  | succ m ih => exact fun x hx ↦ ih hx.1

/-- In a scattered space of infinite Cantor–Bendixson rank, every derived set of finite order is
strictly larger than the next. -/
private theorem exists_rank [ScatteredSpace X] (h : ¬ FiniteCantorBendixsonRankSpace X) (n : ℕ) :
    ∃ x, x ∈ cbDerivedSetIter n (univ : Set X) ∧ x ∉ cbDerivedSetIter (n + 1) (univ : Set X) := by
  by_contra! hn
  refine h ⟨n, ScatteredSpace.eq_empty_of_preperfect _ fun x hx ↦ ?_⟩
  refine accPt_iff_nhds.mpr fun U hU ↦ ?_
  obtain ⟨y, hyU, hy, hne⟩ := mem_closure_iff_nhds.mp (hn x hx).2 U hU
  exact ⟨y, ⟨hyU, hy⟩, hne⟩

/-- A sum with a scattered summand of infinite Cantor–Bendixson rank has infinitely many orbits. -/
theorem not_finitelyManyOrbits_sum [ScatteredSpace Y] (h : ¬ FiniteCantorBendixsonRankSpace Y) :
    ¬ FinitelyManyOrbitsSpace (X ⊕ Y) := by
  rintro ⟨hf⟩
  choose k hk hk' using exists_rank h
  have key {m n : ℕ} (f : X ⊕ Y ≃ₜ X ⊕ Y) (hmn : f (.inr (k m)) = .inr (k n)) : n ≤ m := by
    by_contra! hlt
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    refine hk' m ((mem_cbDerivedSetIter_iff IsOpenEmbedding.inr _ _).mp
      ((mem_cbDerivedSetIter_iff f.isOpenEmbedding _ _).mp (hmn ▸
        (mem_cbDerivedSetIter_iff IsOpenEmbedding.inr _ _).mpr
          (cbDerivedSetIter_anti d (m + 1) ?_))))
    rw [Nat.add_right_comm]
    exact hk _
  refine not_injective_infinite_finite
    (fun n ↦ (Quotient.mk (homeoOrbitSetoid (X ⊕ Y)) (.inr (k n)))) fun m n hmn ↦ ?_
  obtain ⟨f, hf⟩ := Quotient.exact hmn
  exact le_antisymm (key f.symm (by rw [← hf, Homeomorph.symm_apply_apply])) (key f hf)

/-- A sum with a scattered summand of infinite Cantor–Bendixson rank has infinitely many orbits. -/
theorem not_finitelyManyOrbits_sum_left [ScatteredSpace X]
    (h : ¬ FiniteCantorBendixsonRankSpace X) : ¬ FinitelyManyOrbitsSpace (X ⊕ Y) := fun hf ↦
  not_finitelyManyOrbits_sum (X := Y) h
    ((Homeomorph.finitelyManyOrbitsSpace_iff (Homeomorph.sumComm X Y)).mp hf)

/-- Suppose that no point of `X` that is not isolated has a compact neighbourhood, and that `Y` is
locally compact with exactly one point in the derived sets of the positive orders in a set. Then
every homeomorphism of the sum fixes that point. -/
theorem sum_fixed_of_derived [WeaklyLocallyCompactSpace Y]
    (hX : ∀ x : X, ¬ IsOpen ({x} : Set X) → ¬ ∃ K ∈ 𝓝 x, IsCompact K)
    (S : Set ℕ) (hS : ∃ n, n + 1 ∈ S) (p : Y)
    (hp : ∀ n ∈ S, p ∈ cbDerivedSetIter n (univ : Set Y))
    (hq : ∀ q, (∀ n ∈ S, q ∈ cbDerivedSetIter n (univ : Set Y)) → q = p)
    (f : X ⊕ Y ≃ₜ X ⊕ Y) : f (.inr p) = .inr p := by
  have hm (n : ℕ) (hn : n ∈ S) : f (.inr p) ∈ cbDerivedSetIter n (univ : Set (X ⊕ Y)) :=
    (mem_cbDerivedSetIter_iff f.isOpenEmbedding _ _).mpr
      ((mem_cbDerivedSetIter_iff IsOpenEmbedding.inr _ _).mpr (hp n hn))
  rcases he : f (.inr p) with x | q
  · exfalso
    obtain ⟨n, hn⟩ := hS
    have hx : x ∈ cbDerivedSetIter (0 + 1) (univ : Set X) := cbDerivedSetIter_anti n _ <| by
      rw [Nat.zero_add, Nat.add_comm]
      exact (mem_cbDerivedSetIter_iff IsOpenEmbedding.inl _ _).mp (he ▸ hm _ hn)
    refine hX x (fun ho ↦ ?_) ?_
    · obtain ⟨y, hy, -, hne⟩ := mem_closure_iff.mp hx.2 {x} ho rfl
      exact hne hy
    · obtain ⟨K, hK, hKp⟩ := exists_compact_mem_nhds p
      refine ⟨Sum.inl ⁻¹' (f.symm ⁻¹' (Sum.inr '' K)), ?_, ?_⟩
      · refine continuous_inl.continuousAt.preimage_mem_nhds
          (f.symm.continuous.continuousAt.preimage_mem_nhds ?_)
        rw [← he, Homeomorph.symm_apply_apply]
        exact isOpenMap_inr.image_mem_nhds hKp
      · exact IsClosedEmbedding.inl.isCompact_preimage
          (f.symm.isCompact_preimage.mpr (hK.image continuous_inr))
  · exact congrArg _ (hq q fun n hn ↦
      (mem_cbDerivedSetIter_iff IsOpenEmbedding.inr _ _).mp (he ▸ hm n hn))

/-- Under the assumptions of `sum_fixed_of_derived`, the sum has the homeomorphism fixed-point
property. -/
theorem hfpp_sum_of_derived [WeaklyLocallyCompactSpace Y]
    (hX : ∀ x : X, ¬ IsOpen ({x} : Set X) → ¬ ∃ K ∈ 𝓝 x, IsCompact K)
    (S : Set ℕ) (hS : ∃ n, n + 1 ∈ S) (p : Y)
    (hp : ∀ n ∈ S, p ∈ cbDerivedSetIter n (univ : Set Y))
    (hq : ∀ q, (∀ n ∈ S, q ∈ cbDerivedSetIter n (univ : Set Y)) → q = p) :
    HomeomorphismFixedPointProperty (X ⊕ Y) :=
  ⟨fun f ↦ ⟨.inr p, sum_fixed_of_derived hX S hS p hp hq f⟩⟩

private theorem onePoint_derived (x : OnePoint ℕ) :
    x ∈ cbDerivedSetIter 1 (univ : Set (OnePoint ℕ)) ↔ x = OnePoint.infty := by
  constructor
  · rintro ⟨-, hx⟩
    induction x using OnePoint.rec with
    | infty => rfl
    | coe n =>
      obtain ⟨y, hy, -, hne⟩ := mem_closure_iff.mp hx {(n : OnePoint ℕ)}
        (by simpa using OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete ({n} : Set ℕ)))
        rfl
      exact (hne hy).elim
  · rintro rfl
    refine ⟨trivial, ?_⟩
    have := (OnePoint.denseRange_coe (X := ℕ)) OnePoint.infty
    refine closure_mono ?_ this
    rintro _ ⟨n, rfl⟩
    exact ⟨trivial, OnePoint.coe_ne_infty n⟩

/-- The sum with a convergent sequence has the homeomorphism fixed-point property if no point that
is not isolated has a compact neighbourhood. -/
theorem hfpp_sum_onePoint (hX : ∀ x : X, ¬ IsOpen ({x} : Set X) → ¬ ∃ K ∈ 𝓝 x, IsCompact K) :
    HomeomorphismFixedPointProperty (X ⊕ OnePoint ℕ) :=
  hfpp_sum_of_derived hX {1} ⟨0, rfl⟩ OnePoint.infty
    (fun _ hn ↦ hn ▸ (onePoint_derived _).mpr rfl) fun q hq ↦ (onePoint_derived q).mp (hq 1 rfl)

/-- The sum with `[0, ω ^ ω]` has the homeomorphism fixed-point property if no point that is not
isolated has a compact neighbourhood. -/
theorem hfpp_sum_omegaToOmega
    (hX : ∀ x : X, ¬ IsOpen ({x} : Set X) → ¬ ∃ K ∈ 𝓝 x, IsCompact K) :
    HomeomorphismFixedPointProperty
      (X ⊕ Iio SmallPropertySetWitnesses.omegaToOmegaSuccessor) := by
  have := OrdinalSpace.compactSpace SmallPropertySetWitnesses.omegaToOmega_not_limit
  refine hfpp_sum_of_derived hX univ ⟨0, trivial⟩
    ⟨Ordinal.omega0 ^ Ordinal.omega0, SmallPropertySetWitnesses.lt_add_one_ord _⟩
    (fun n _ ↦ ?_) fun q hq ↦ ?_
  · exact mem_iInter.mp (SmallPropertySetWitnesses.omegaToOmega_iInter ▸ mem_singleton _) n
  · exact mem_singleton_iff.mp
      (SmallPropertySetWitnesses.omegaToOmega_iInter ▸ mem_iInter.mpr fun n ↦ hq n trivial)

/-- No rational number has a compact neighbourhood in `ℚ`. -/
theorem rat_not_locallyCompact (x : ℚ) : ¬ ∃ K ∈ 𝓝 x, IsCompact K := by
  rintro ⟨K, hK, hc⟩
  have := mem_interior_iff_mem_nhds.mpr hK
  rw [Rat.interior_compact_eq_empty hc] at this
  exact this

/-- The rational numbers together with a dense set of isolated points: the point `(q, n)` with
`n ≠ 0` is isolated and lies at height `1 / n` above the rational number `q`, which is represented
by `(q, 0)`. -/
@[ext]
structure RationalsWithIsolatedPoints where
  /-- The rational number below the point. -/
  base : ℚ
  /-- The index of the point, zero for a rational number. -/
  index : ℕ

namespace RationalsWithIsolatedPoints

local notation "R" => RationalsWithIsolatedPoints

/-- The height of a point. -/
noncomputable def height (x : R) : ℝ := (x.index : ℝ)⁻¹

theorem height_nonneg (x : R) : 0 ≤ height x := inv_nonneg.mpr (Nat.cast_nonneg _)

theorem height_eq_zero {x : R} : height x = 0 ↔ x.index = 0 := by simp [height]

open Classical in
/-- The distance between two different points is the distance between the rational numbers below
them plus the two heights. -/
noncomputable instance instMetricSpace : MetricSpace R where
  dist x y := if x = y then 0 else dist x.base y.base + (height x + height y)
  dist_self x := by simp
  dist_comm x y := by simp only [eq_comm (a := x), dist_comm x.base, add_comm (height x)]
  dist_triangle x y z := by
    have hx := height_nonneg x
    have hy := height_nonneg y
    have hz := height_nonneg z
    have h1 := dist_nonneg (x := x.base) (y := y.base)
    have h2 := dist_nonneg (x := y.base) (y := z.base)
    have h3 := dist_triangle x.base y.base z.base
    by_cases hxy : x = y
    · subst hxy; simp
    by_cases hyz : y = z
    · subst hyz; simp
    simp only [hxy, hyz, ite_false]
    split_ifs <;> linarith
  eq_of_dist_eq_zero := by
    intro x y h
    by_contra hne
    change (if x = y then (0 : ℝ) else _) = 0 at h
    rw [ite_eq_right hne] at h
    have hx := height_nonneg x
    have hy := height_nonneg y
    have hd := dist_nonneg (x := x.base) (y := y.base)
    refine hne (RationalsWithIsolatedPoints.ext (dist_eq_zero.mp (by linarith)) ?_)
    rw [height_eq_zero.mp (by linarith : height x = 0),
      height_eq_zero.mp (by linarith : height y = 0)]

theorem dist_of_ne {x y : R} (h : x ≠ y) :
    dist x y = dist x.base y.base + (height x + height y) := ite_eq_right h

instance instCountable : Countable R :=
  Function.Injective.countable (f := fun x : R ↦ (x.base, x.index)) fun x y h ↦ by
    simp only [Prod.mk.injEq] at h
    exact RationalsWithIsolatedPoints.ext h.1 h.2

instance instNonempty : Nonempty R := ⟨⟨0, 0⟩⟩

/-- The rational numbers form a subspace. -/
theorem isometry_rat : Isometry fun q : ℚ ↦ (⟨q, 0⟩ : R) := by
  refine Isometry.of_dist_eq fun q r ↦ ?_
  by_cases h : q = r
  · simp [h]
  · rw [dist_of_ne (fun e ↦ h (congrArg base e))]
    simp [height]

/-- The isolated points are those of positive height. -/
theorem isOpen_singleton_iff {x : R} : IsOpen ({x} : Set R) ↔ x.index ≠ 0 := by
  constructor
  · intro h h0
    have := h.preimage isometry_rat.continuous
    have he : (fun q : ℚ ↦ (⟨q, 0⟩ : R)) ⁻¹' {x} = {x.base} := by
      ext q
      simp [RationalsWithIsolatedPoints.ext_iff, h0]
    rw [he] at this
    exact not_isOpen_singleton x.base this
  · intro h
    refine Metric.isOpen_singleton_iff.mpr ⟨height x, ?_, fun y hy ↦ by_contra fun hne ↦ ?_⟩
    · exact (height_nonneg x).lt_of_ne fun e ↦ h (height_eq_zero.mp e.symm)
    · rw [dist_of_ne hne] at hy
      have := height_nonneg y
      have := dist_nonneg (x := y.base) (y := x.base)
      linarith

/-- The space has an isolated point. -/
theorem hasIsolatedPoint : HasIsolatedPoint R := ⟨⟨⟨0, 1⟩, isOpen_singleton_iff.mpr one_ne_zero⟩⟩

/-- The isolated points are dense. -/
theorem dense_isolated : Dense {x : R | IsOpen ({x} : Set R)} := by
  intro x
  by_cases hx : x.index = 0
  · refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨⟨x.base, n + 1⟩, isOpen_singleton_iff.mpr n.succ_ne_zero, ?_⟩
    rw [dist_of_ne fun e ↦ n.succ_ne_zero ((congrArg index e).symm.trans hx)]
    simpa [height, hx, one_div] using hn
  · exact subset_closure (isOpen_singleton_iff.mpr hx)

/-- The space is a Baire space. -/
theorem baireSpace : BaireSpace R := by
  refine ⟨fun f ho hd ↦ dense_isolated.mono fun x hx ↦ mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨y, hy, hyf⟩ := (hd n).inter_open_nonempty _ hx (singleton_nonempty x)
  exact (mem_singleton_iff.mp hy) ▸ hyf

/-- The rational numbers form a nonempty subspace without isolated points. -/
theorem not_scatteredSpace : ¬ ScatteredSpace R := by
  intro h
  have : range (fun q : ℚ ↦ (⟨q, 0⟩ : R)) = ∅ := by
    refine h.eq_empty_of_preperfect _ ?_
    rintro _ ⟨q, rfl⟩
    refine accPt_iff_nhds.mpr fun U hU ↦ ?_
    obtain ⟨r, hr, hne⟩ := (accPt_iff_nhds.mp (PerfectSpace.univ_preperfect q trivial)) _
      (isometry_rat.continuous.continuousAt.preimage_mem_nhds hU)
    exact ⟨_, ⟨hr.1, r, rfl⟩, fun e ↦ hne (congrArg base e)⟩
  exact (range_nonempty _).ne_empty this

/-- No point that is not isolated has a compact neighbourhood. -/
theorem not_locallyCompact (x : R) (hx : ¬ IsOpen ({x} : Set R)) :
    ¬ ∃ K ∈ 𝓝 x, IsCompact K := by
  rintro ⟨K, hK, hc⟩
  obtain ⟨q, n⟩ := x
  obtain rfl : n = 0 := not_not.mp (isOpen_singleton_iff.not.mp hx)
  have hcl : IsClosedEmbedding fun q : ℚ ↦ (⟨q, 0⟩ : R) := by
    refine ⟨isometry_rat.isEmbedding, ?_⟩
    have : (range fun q : ℚ ↦ (⟨q, 0⟩ : R)) = {x | IsOpen ({x} : Set R)}ᶜ := by
      ext ⟨r, m⟩
      simp [isOpen_singleton_iff, RationalsWithIsolatedPoints.ext_iff, eq_comm]
    rw [this, isClosed_compl_iff, ← biUnion_of_singleton {x : R | IsOpen ({x} : Set R)}]
    exact isOpen_biUnion fun x hx ↦ hx
  exact rat_not_locallyCompact q
    ⟨_, hcl.continuous.continuousAt.preimage_mem_nhds hK, hcl.isCompact_preimage hc⟩

/-- Translation by a rational number. -/
noncomputable def translate (t : ℚ) : R ≃ₜ R :=
  (IsometryEquiv.mk ⟨fun x ↦ ⟨x.base + t, x.index⟩, fun x ↦ ⟨x.base - t, x.index⟩,
    fun x ↦ by simp, fun x ↦ by simp⟩ (Isometry.of_dist_eq fun x y ↦ by
      by_cases h : x = y
      · simp [h]
      · have h' : (⟨x.base + t, x.index⟩ : R) ≠ ⟨y.base + t, y.index⟩ := fun e ↦ h <| by
          simpa [RationalsWithIsolatedPoints.ext_iff] using e
        change dist (⟨x.base + t, x.index⟩ : R) ⟨y.base + t, y.index⟩ = dist x y
        rw [dist_of_ne h, dist_of_ne h', dist_add_right]
        rfl)).toHomeomorph

@[simp]
theorem translate_apply (t : ℚ) (x : R) : translate t x = ⟨x.base + t, x.index⟩ := rfl

/-- Translation by `1` has no fixed point. -/
theorem not_hfpp : ¬ HomeomorphismFixedPointProperty R := fun h ↦ by
  obtain ⟨x, hx⟩ := h.out (translate 1)
  simpa using congrArg base hx

/-- The isolated points form one orbit, and the rational numbers form the other. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace R := by
  classical
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨{⟨0, 0⟩, ⟨0, 1⟩}, toFinite _, fun x ↦ ?_⟩
  by_cases hx : x.index = 0
  · exact ⟨⟨0, 0⟩, .inl rfl, translate x.base, by
      simp [RationalsWithIsolatedPoints.ext_iff, hx]⟩
  · have h1 : IsOpen ({⟨0, 1⟩} : Set R) := isOpen_singleton_iff.mpr one_ne_zero
    exact ⟨⟨0, 1⟩, .inr rfl, HomeoGroups.isolatedSwap h1 (isOpen_singleton_iff.mpr hx), by simp⟩

end RationalsWithIsolatedPoints

end TopologyByExample
