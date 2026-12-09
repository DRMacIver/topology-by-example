/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Finsupp.Single
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Algebra.Indicator
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# The cone paratopological group on `ℤ^(D)`

For a type `D`, let `ConeGroup D` be the free abelian group `ℤ^(D)` of finitely supported integer
functions on `D`. For a finite set `F ⊆ D` let
`U F = { y : y ≥ 0 everywhere and y = 0 on F }`.
The sets `y + U F` form a base of a topology. Since `U F + U F ⊆ U F`, addition is jointly
continuous, so `ConeGroup D` is a paratopological group; inversion is not continuous.

* `ConeGroup.instContinuousAdd`, `ConeGroup.instT35Space`: the sets `y + U F` are clopen, so the
  group is zero-dimensional and `T₁`, hence Tychonoff.
* `ConeGroup.tendsto_e`: the unit vectors `e d` converge to `0` along the cofinite filter, so
  `d ↦ e d`, `∞ ↦ 0` is continuous on the one-point compactification of a discrete `D`
  (`ConeGroup.continuous_onePointMap`).
* `ConeGroup.finite_of_bounded`: the negatives `-e d` behave very differently: every set on which
  all continuous real functions are bounded contains only finitely many of them. Indeed the clopen
  sets `V d = -e d + U {d}` are pairwise disjoint and locally finite (a point `y` has the
  neighbourhood `y + U ∅`, which meets `V d` only if `y d ≤ -1`), so for distinct `d₀, d₁, …` the
  function equal to `n` on `V dₙ` and to `0` elsewhere is continuous.

The multiplicative version `Multiplicative (ConeGroup D)` carries the same instances. This group is
used as a test object for free paratopological groups over compact spaces. The construction and
the arguments are written for this file; similar asymmetric topologies on free abelian groups are
standard in the theory of paratopological groups.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample

universe u

/-- The free abelian group `ℤ^(D)`, to be given the cone topology. -/
def ConeGroup (D : Type u) : Type u := D →₀ ℤ

namespace ConeGroup

variable {D : Type u}

instance : AddCommGroup (ConeGroup D) := inferInstanceAs (AddCommGroup (D →₀ ℤ))

/-- The underlying finitely supported function. -/
def toFinsupp (y : ConeGroup D) : D →₀ ℤ := y

/-- The coordinate of `y` at `d`. -/
def coord (y : ConeGroup D) (d : D) : ℤ := toFinsupp y d

@[simp] theorem coord_add (a b : ConeGroup D) (d : D) : coord (a + b) d = coord a d + coord b d :=
  Finsupp.add_apply (toFinsupp a) (toFinsupp b) d

@[simp] theorem coord_neg (a : ConeGroup D) (d : D) : coord (-a) d = -coord a d :=
  Finsupp.neg_apply (toFinsupp a) d

@[simp] theorem coord_zero (d : D) : coord (0 : ConeGroup D) d = 0 :=
  Finsupp.zero_apply (M := ℤ) (a := d)

theorem ext {a b : ConeGroup D} (h : ∀ d, coord a d = coord b d) : a = b :=
  show toFinsupp a = toFinsupp b from Finsupp.ext h

/-- The support of `y`. -/
def support (y : ConeGroup D) : Finset D := (toFinsupp y).support

theorem coord_eq_zero_of_notMem {y : ConeGroup D} {d : D} (h : d ∉ support y) : coord y d = 0 :=
  Finsupp.notMem_support_iff.1 h

/-- The unit vector at `d`. -/
def e (d : D) : ConeGroup D := (Finsupp.single d 1 : D →₀ ℤ)

theorem coord_e [DecidableEq D] (d d' : D) : coord (e d) d' = if d = d' then 1 else 0 := by
  change (Finsupp.single d 1 : D →₀ ℤ) d' = _
  rw [Finsupp.single_apply]

/-- The cone `U F`. -/
def U (F : Finset D) : Set (ConeGroup D) := {y | ∀ d, 0 ≤ coord y d ∧ (d ∈ F → coord y d = 0)}

theorem zero_mem_U (F : Finset D) : (0 : ConeGroup D) ∈ U F := fun _ => by simp

theorem add_mem_U {F : Finset D} {a b : ConeGroup D} (ha : a ∈ U F) (hb : b ∈ U F) :
    a + b ∈ U F := fun d => by
  simp only [coord_add]
  exact ⟨add_nonneg (ha d).1 (hb d).1, fun hd => by rw [(ha d).2 hd, (hb d).2 hd, add_zero]⟩

theorem U_anti {F F' : Finset D} (h : F ⊆ F') : U F' ⊆ U F := fun _ hy d =>
  ⟨(hy d).1, fun hd => (hy d).2 (h hd)⟩

/-- The basic set `y + U F`. -/
def B (y : ConeGroup D) (F : Finset D) : Set (ConeGroup D) := {z | ∃ u ∈ U F, z = y + u}

theorem mem_B_self (y : ConeGroup D) (F : Finset D) : y ∈ B y F :=
  ⟨0, zero_mem_U F, (add_zero y).symm⟩

theorem mem_B_iff {y z : ConeGroup D} {F : Finset D} : z ∈ B y F ↔ z - y ∈ U F :=
  ⟨fun ⟨u, hu, h⟩ => by rw [h, add_sub_cancel_left]; exact hu,
    fun h => ⟨z - y, h, (add_sub_cancel y z).symm⟩⟩

/-- The cone topology. -/
instance instTopologicalSpace : TopologicalSpace (ConeGroup D) where
  IsOpen O := ∀ y ∈ O, ∃ F : Finset D, B y F ⊆ O
  isOpen_univ _ _ := ⟨∅, subset_univ _⟩
  isOpen_inter O₁ O₂ h₁ h₂ y hy := by
    classical
    obtain ⟨F₁, hF₁⟩ := h₁ y hy.1
    obtain ⟨F₂, hF₂⟩ := h₂ y hy.2
    refine ⟨F₁ ∪ F₂, fun z ⟨u, hu, hz⟩ => ⟨hF₁ ⟨u, U_anti Finset.subset_union_left hu, hz⟩,
      hF₂ ⟨u, U_anti Finset.subset_union_right hu, hz⟩⟩⟩
  isOpen_sUnion S h y hy := by
    obtain ⟨O, hO, hyO⟩ := mem_sUnion.1 hy
    obtain ⟨F, hF⟩ := h O hO y hyO
    exact ⟨F, hF.trans (subset_sUnion_of_mem hO)⟩

theorem isOpen_iff {O : Set (ConeGroup D)} : IsOpen O ↔ ∀ y ∈ O, ∃ F : Finset D, B y F ⊆ O :=
  Iff.rfl

theorem isOpen_B (y : ConeGroup D) (F : Finset D) : IsOpen (B y F) := by
  rintro z ⟨u, hu, rfl⟩
  exact ⟨F, fun w ⟨v, hv, hw⟩ => ⟨u + v, add_mem_U hu hv, by rw [hw, add_assoc]⟩⟩

theorem B_mem_nhds (y : ConeGroup D) (F : Finset D) : B y F ∈ 𝓝 y :=
  (isOpen_B y F).mem_nhds (mem_B_self y F)

theorem mem_nhds_iff' {y : ConeGroup D} {s : Set (ConeGroup D)} :
    s ∈ 𝓝 y ↔ ∃ F : Finset D, B y F ⊆ s := by
  refine ⟨fun hs => ?_, fun ⟨F, hF⟩ => mem_of_superset (B_mem_nhds y F) hF⟩
  obtain ⟨O, hOs, hO, hyO⟩ := mem_nhds_iff.1 hs
  obtain ⟨F, hF⟩ := hO y hyO
  exact ⟨F, hF.trans hOs⟩

instance instContinuousAdd : ContinuousAdd (ConeGroup D) := by
  refine ⟨continuous_def.2 fun O hO => isOpen_prod_iff.2 fun a b hab => ?_⟩
  obtain ⟨F, hF⟩ := hO (a + b) hab
  refine ⟨B a F, B b F, isOpen_B a F, isOpen_B b F, mem_B_self a F, mem_B_self b F, ?_⟩
  rintro ⟨x, y⟩ ⟨⟨u, hu, rfl⟩, ⟨v, hv, rfl⟩⟩
  exact hF ⟨u + v, add_mem_U hu hv, add_add_add_comm a u b v⟩

/-! ### Separation -/

theorem notMem_B_of_ne [DecidableEq D] {y z : ConeGroup D} (h : y ≠ z) :
    z ∉ B y (support y ∪ support z) := by
  rintro ⟨u, hu, rfl⟩
  apply h
  have hu0 : u = 0 := ext fun d => by
    by_cases hd : d ∈ support y ∪ support (y + u)
    · exact (hu d).2 hd
    · simp only [Finset.mem_union, not_or] at hd
      have h1 := coord_eq_zero_of_notMem hd.1
      have h2 := coord_eq_zero_of_notMem hd.2
      simp only [coord_add, h1, zero_add] at h2
      simpa using h2
  rw [hu0, add_zero]

instance instT1Space : T1Space (ConeGroup D) := by
  classical
  refine t1Space_iff_exists_open.2 fun y z h => ⟨_, isOpen_B y _, mem_B_self y _,
    notMem_B_of_ne h⟩

theorem isClosed_B (y : ConeGroup D) (F : Finset D) : IsClosed (B y F) := by
  classical
  rw [← isOpen_compl_iff]
  intro z hz
  rw [mem_compl_iff, mem_B_iff] at hz
  have : ∃ d, coord (z - y) d < 0 ∨ (d ∈ F ∧ coord (z - y) d ≠ 0) := by
    by_contra hcon
    push Not at hcon
    exact hz fun d => ⟨(hcon d).1, (hcon d).2⟩
  obtain ⟨d, hd⟩ := this
  refine ⟨insert d F, fun w hw hwB => ?_⟩
  rw [mem_B_iff] at hw hwB
  have hzy : z - y = (w - y) - (w - z) := by abel
  have h1 := hwB d
  have h2 := hw d
  rw [hzy] at hd
  simp only [sub_eq_add_neg, coord_add, coord_neg] at hd h1 h2
  have h2' := h2.2 (Finset.mem_insert_self d F)
  rcases hd with hd | ⟨hdF, hd⟩
  · omega
  · have := h1.2 hdF
    omega

theorem isClopen_B (y : ConeGroup D) (F : Finset D) : IsClopen (B y F) :=
  ⟨isClosed_B y F, isOpen_B y F⟩

theorem isTopologicalBasis_B :
    TopologicalSpace.IsTopologicalBasis {s : Set (ConeGroup D) | ∃ y F, s = B y F} := by
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ fun y O hy hO => ?_
  · rintro _ ⟨y, F, rfl⟩
    exact isOpen_B y F
  · obtain ⟨F, hF⟩ := hO y hy
    exact ⟨B y F, ⟨y, F, rfl⟩, mem_B_self y F, hF⟩

instance instZeroDimensionalSpace : ZeroDimensionalSpace (ConeGroup D) :=
  ZeroDimensionalSpace.of_isTopologicalBasis (by rintro _ ⟨y, F, rfl⟩; exact isClopen_B y F)
    isTopologicalBasis_B

instance instT35Space : T35Space (ConeGroup D) := inferInstance

/-! ### The unit vectors converge to `0` -/

theorem e_mem_U {F : Finset D} {d : D} (hd : d ∉ F) : e d ∈ U F := fun d' => by
  classical
  rw [coord_e]
  split_ifs with h
  · exact ⟨zero_le_one, fun hd' => absurd (h ▸ hd') hd⟩
  · exact ⟨le_rfl, fun _ => rfl⟩

theorem tendsto_e : Tendsto (e : D → ConeGroup D) cofinite (𝓝 0) := by
  classical
  refine tendsto_def.2 fun s hs => ?_
  obtain ⟨F, hF⟩ := mem_nhds_iff'.1 hs
  refine mem_of_superset (F.finite_toSet.compl_mem_cofinite) fun d hd => hF ⟨e d, e_mem_U hd, ?_⟩
  rw [zero_add]

/-- The map from the one-point compactification sending `d` to `e d` and `∞` to `0`. -/
def onePointMap (D : Type u) : OnePoint D → ConeGroup D := fun x => x.elim 0 e

theorem continuous_onePointMap [TopologicalSpace D] [DiscreteTopology D] :
    Continuous (onePointMap D) :=
  (OnePoint.continuous_iff_from_discrete _).2 tendsto_e

/-! ### The negatives of the unit vectors are unbounded -/

/-- The clopen set `V d = -e d + U {d}`. -/
def V (d : D) : Set (ConeGroup D) := B (-e d) {d}

theorem neg_e_mem_V (d : D) : -e d ∈ V d := mem_B_self _ _

theorem disjoint_V {d d' : D} (h : d ≠ d') : Disjoint (V d) (V d') := by
  classical
  rw [Set.disjoint_left]
  rintro x ⟨u, hu, rfl⟩ hx'
  rw [V, mem_B_iff] at hx'
  have h1 := (hu d).2 (Finset.mem_singleton_self d)
  have h2 := (hx' d).1
  have e1 : coord (e d) d = 1 := by simp [coord_e]
  have e2 : coord (e d') d = 0 := by simp [coord_e, Ne.symm h]
  simp only [sub_eq_add_neg, coord_add, coord_neg, e1, e2, h1] at h2
  omega

theorem mem_support_of_inter_V {y : ConeGroup D} {d : D} (h : (B y ∅ ∩ V d).Nonempty) :
    d ∈ support y := by
  classical
  obtain ⟨x, ⟨u, hu, rfl⟩, v, hv, hx⟩ := h
  by_contra hd
  have h1 := congrArg (fun z => coord z d) hx
  have h2 := (hv d).2 (Finset.mem_singleton_self d)
  have h3 := (hu d).1
  have e1 : coord (e d) d = 1 := by simp [coord_e]
  simp only [coord_add, coord_neg, e1, coord_eq_zero_of_notMem hd, h2] at h1
  omega

theorem locallyFinite_V {s : ℕ → D} (hs : Function.Injective s) :
    LocallyFinite fun n => V (s n) := by
  intro y
  refine ⟨B y ∅, B_mem_nhds y ∅, ?_⟩
  refine ((support y).finite_toSet.preimage hs.injOn).subset fun n hn => ?_
  have hn' : (V (s n) ∩ B y ∅).Nonempty := hn
  exact mem_support_of_inter_V (by rwa [inter_comm] at hn')

/-- A set on which every continuous real function is bounded contains only finitely many of the
points `-e d`. -/
theorem finite_of_bounded {S : Set (ConeGroup D)}
    (hS : ∀ f : C(ConeGroup D, ℝ), ∃ M : ℝ, ∀ x ∈ S, |f x| ≤ M) :
    {d : D | -e d ∈ S}.Finite := by
  by_contra hinf
  let φ := Set.Infinite.natEmbedding _ hinf
  let s : ℕ → D := fun n => (φ n : D)
  have hs : Function.Injective s := fun m n h => φ.injective (Subtype.ext h)
  let g : ℕ → ConeGroup D → ℝ := fun n => (V (s n)).indicator fun _ => (n : ℝ)
  have hg : Continuous fun x => ∑ᶠ n, g n x := by
    refine continuous_finsum (fun n => (isClopen_B _ _).continuous_indicator continuous_const) ?_
    exact (locallyFinite_V hs).subset fun n => support_indicator_subset
  have hval (m : ℕ) : ∑ᶠ n, g n (-e (s m)) = m := by
    rw [finsum_eq_single _ m]
    · exact indicator_of_mem (neg_e_mem_V _) _
    · intro n hn
      exact indicator_of_notMem (Set.disjoint_left.1 (disjoint_V (hs.ne hn.symm))
        (neg_e_mem_V _)) _
  obtain ⟨M, hM⟩ := hS ⟨_, hg⟩
  obtain ⟨m, hm⟩ := exists_nat_gt M
  have := hM _ (φ m).property
  change |∑ᶠ n, g n (-e (s m))| ≤ M at this
  rw [hval] at this
  rw [abs_of_nonneg (Nat.cast_nonneg m)] at this
  linarith

/-! ### The multiplicative version -/

instance : T35Space (Multiplicative (ConeGroup D)) := inferInstanceAs (T35Space (ConeGroup D))

end ConeGroup

end TopologyByExample
