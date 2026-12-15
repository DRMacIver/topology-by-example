/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Data.Finsupp.Ext
public import Mathlib.Data.Finsupp.Single
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Topology.Algebra.Group.GroupTopology
public import Mathlib.Topology.Algebra.Indicator
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Instances.Int
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.Consolidated.FreeBoolean

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.FreeGroups`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: FreeGroups/ConeGroup.lean
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: FreeGroups/FreeTychParatop.lean
section _Consolidated_002

/-!
# The free Tychonoff paratopological group

For a topological space `X`, the *free Tychonoff paratopological group* `FPG(X)` is the free
group on `X` with the finest topology among those that

* make multiplication jointly continuous,
* are completely regular (no `T₀` requirement), and
* make the generator map `ι : X → FPG(X)` continuous.

Such topologies are closed under infima in Mathlib's order (where `t₁ ≤ t₂` means that `t₁` is
finer): multiplication stays jointly continuous (`continuousMul_sInf`) and complete regularity is
preserved (`completelyRegularSpace_iInf`). The topology of `FPG(X)` is the infimum of all of them
(`FreeTychParatop.instTopologicalSpace`).

Main results.

* `FreeTychParatop.continuous_lift`: every continuous map from `X` to a completely regular
  paratopological group `H` extends to a continuous homomorphism `FPG(X) → H`, unique by
  `FreeTychParatop.hom_ext`. Indeed the topology induced by the extension belongs to the family.
* `FreeTychParatop.instT0Space`: if `X` is totally separated, `FPG(X)` is `T₀`, hence Tychonoff.
  Two distinct words are separated by a homomorphism to the discrete free group on a finite
  clopen partition of `X` that separates their letters.
* `FreeTychParatop.isEmbedding_ι`: if `X` is zero-dimensional (has a clopen base), `ι` is a
  topological embedding: the indicator of a clopen set, viewed in the discrete group `ℤ`, extends
  continuously to `FPG(X)`.

The analogue of Markov's theorem for arbitrary Tychonoff spaces (that `ι` is an embedding and the
group is Hausdorff) is not formalized here: separation is proved only for totally separated `X`
and the embedding only for zero-dimensional `X`, which suffices for the examples built on this
file. The notion is the free Tychonoff paratopological group of A. V. Arhangel'skii and
M. Tkachenko, *Topological Groups and Related Structures*, §7.4 (Problem 7.4.3); the construction
as an infimum of topologies and the proofs are written for this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

universe u v

/-- A free group fixes every word whose letters are fixed by the map of generators. -/
theorem FreeGroup.map_eq_self_of_forall_mem_toWord {X : Type u} [DecidableEq X] (h : X → X)
    (w : FreeGroup X) (hw : ∀ p ∈ w.toWord, h p.1 = p.1) : FreeGroup.map h w = w := by
  conv_lhs => rw [← FreeGroup.mk_toWord (x := w)]
  rw [FreeGroup.map.mk]
  conv_rhs => rw [← FreeGroup.mk_toWord (x := w)]
  congr 1
  conv_rhs => rw [← List.map_id w.toWord]
  exact List.map_congr_left fun p hp => by rw [hw p hp]; rfl

/-- The free group on `X`, to be equipped with the free Tychonoff paratopological topology. -/
def FreeTychParatop (X : Type u) : Type u := FreeGroup X

namespace FreeTychParatop

variable {X : Type u}

instance : Group (FreeTychParatop X) := inferInstanceAs (Group (FreeGroup X))

/-- The identification with the abstract free group. -/
def toFreeGroup : FreeTychParatop X ≃* FreeGroup X := MulEquiv.refl _

/-- The generator map. -/
def ι (x : X) : FreeTychParatop X := toFreeGroup.symm (FreeGroup.of x)

theorem ι_injective : Function.Injective (ι : X → FreeTychParatop X) :=
  FreeGroup.of_injective

/-- The extension of a map to a group. -/
def lift {H : Type v} [Group H] (f : X → H) : FreeTychParatop X →* H :=
  (FreeGroup.lift f).comp toFreeGroup.toMonoidHom

@[simp] theorem lift_ι {H : Type v} [Group H] (f : X → H) (x : X) : lift f (ι x) = f x :=
  FreeGroup.lift_apply_of

theorem lift_comp_ι {H : Type v} [Group H] (f : X → H) : lift f ∘ ι = f :=
  funext (lift_ι f)

theorem hom_ext {M : Type v} [Monoid M] {φ ψ : FreeTychParatop X →* M}
    (h : ∀ x, φ (ι x) = ψ (ι x)) : φ = ψ :=
  FreeGroup.ext_hom φ ψ h

variable [TopologicalSpace X]

/-- The topologies on the free group making multiplication jointly continuous, completely
regular, and making the generator map continuous. -/
def admissible (X : Type u) [TopologicalSpace X] : Set (TopologicalSpace (FreeTychParatop X)) :=
  {t | @ContinuousMul _ t _ ∧ @CompletelyRegularSpace _ t ∧ Continuous[_, t] (ι : X → _)}

/-- The free Tychonoff paratopological topology: the infimum (finest) of the admissible
topologies. -/
instance instTopologicalSpace : TopologicalSpace (FreeTychParatop X) := sInf (admissible X)

instance instContinuousMul : ContinuousMul (FreeTychParatop X) :=
  continuousMul_sInf fun _ ht => ht.1

instance instCompletelyRegularSpace : CompletelyRegularSpace (FreeTychParatop X) := by
  change @CompletelyRegularSpace _ (sInf (admissible X))
  rw [sInf_eq_iInf']
  exact completelyRegularSpace_iInf fun t => t.property.2.1

@[continuity, fun_prop]
theorem continuous_ι : Continuous (ι : X → FreeTychParatop X) :=
  continuous_sInf_rng.2 fun _ ht => ht.2.2

/-- The free topology is finer than every admissible topology. -/
theorem le_of_mem_admissible {t : TopologicalSpace (FreeTychParatop X)} (ht : t ∈ admissible X) :
    instTopologicalSpace ≤ t :=
  sInf_le ht

/-- The universal property: a continuous map from `X` to a completely regular paratopological
group extends to a continuous homomorphism. -/
theorem continuous_lift {H : Type v} [Group H] [TopologicalSpace H] [ContinuousMul H]
    [CompletelyRegularSpace H] {f : X → H} (hf : Continuous f) : Continuous (lift f) := by
  refine continuous_iff_le_induced.2 (le_of_mem_admissible ⟨?_, ?_, ?_⟩)
  · exact continuousMul_induced (lift f)
  · exact completelyRegularSpace_induced inferInstance _
  · exact continuous_induced_rng.2 (by rw [lift_comp_ι]; exact hf)

/-- A homomorphism from `FPG(X)` to a completely regular paratopological group is continuous as
soon as its restriction to `X` is. -/
theorem continuous_of_continuous_comp_ι {H : Type v} [Group H] [TopologicalSpace H]
    [ContinuousMul H] [CompletelyRegularSpace H] (φ : FreeTychParatop X →* H)
    (hφ : Continuous (φ ∘ ι)) : Continuous φ := by
  have : φ = lift (φ ∘ ι) := hom_ext fun x => by simp
  rw [this]
  exact continuous_lift hφ

/-! ### Separation for totally separated `X` -/

/-- The quotient map onto the classes of a setoid with open classes is continuous for the
discrete topology on the quotient. -/
theorem continuous_quotientMk_bot {s : Setoid X} (hs : FreeBoolean.IsOpenSetoid s) :
    Continuous[_, ⊥] (Quotient.mk s) := by
  refine @continuous_def _ _ _ ⊥ _ |>.2 fun U _ => ?_
  have : Quotient.mk s ⁻¹' U = ⋃ x ∈ Quotient.mk s ⁻¹' U, {y | s y x} := by
    ext y
    simp only [mem_preimage, mem_iUnion, exists_prop]
    exact ⟨fun hy => ⟨y, hy, Setoid.refl y⟩, fun ⟨x, hx, hyx⟩ => (Quotient.sound hyx) ▸ hx⟩
  rw [this]
  exact isOpen_biUnion fun x _ => hs x

/-- Distinct words are separated by a continuous homomorphism to a discrete group. -/
theorem exists_continuous_hom_ne [TotallySeparatedSpace X] {w v : FreeTychParatop X}
    (hwv : w ≠ v) : ∃ (Q : Type u) (φ : FreeTychParatop X →* FreeGroup Q),
      Continuous[_, ⊥] φ ∧ φ w ≠ φ v := by
  classical
  let L : Finset X := ((toFreeGroup w).toWord ++ (toFreeGroup v).toWord).toFinset.image Prod.fst
  obtain ⟨s, hs, hinj⟩ := FreeBoolean.exists_isOpenSetoid_injOn L
  let _ : TopologicalSpace (Quotient s) := ⊥
  have : DiscreteTopology (Quotient s) := ⟨rfl⟩
  let φ : FreeTychParatop X →* FreeGroup (Quotient s) :=
    lift (fun x => FreeGroup.of (Quotient.mk s x))
  refine ⟨Quotient s, φ, ?_, ?_⟩
  · let _ : TopologicalSpace (FreeGroup (Quotient s)) := ⊥
    have : DiscreteTopology (FreeGroup (Quotient s)) := ⟨rfl⟩
    exact continuous_lift ((continuous_of_discreteTopology :
      Continuous (FreeGroup.of : Quotient s → FreeGroup (Quotient s))).comp
        (continuous_quotientMk_bot hs))
  · -- a left inverse of the quotient map on the letters
    rcases isEmpty_or_nonempty X with hX | hX
    · exact absurd (Subsingleton.elim (α := FreeGroup X) _ _) hwv
    let g : Quotient s → X := Function.invFunOn (Quotient.mk s) (L : Set X)
    have hφ (u : FreeTychParatop X) : φ u = FreeGroup.map (Quotient.mk s) (toFreeGroup u) := by
      revert u
      refine DFunLike.congr_fun (hom_ext (ψ := (FreeGroup.map (Quotient.mk s)).comp
        toFreeGroup.toMonoidHom) fun x => ?_)
      change FreeGroup.lift _ (FreeGroup.of x) = FreeGroup.map _ (FreeGroup.of x)
      rw [FreeGroup.lift_apply_of, FreeGroup.map.of]
    have hback (u : FreeTychParatop X) (hu : ∀ p ∈ (toFreeGroup u).toWord, p.1 ∈ L) :
        FreeGroup.map g (φ u) = toFreeGroup u := by
      rw [hφ, FreeGroup.map.comp]
      exact FreeGroup.map_eq_self_of_forall_mem_toWord _ _ fun p hp =>
        Function.invFunOn_eq (f := Quotient.mk s) ⟨p.1, hu p hp, rfl⟩ |> fun h =>
          hinj (Function.invFunOn_mem ⟨p.1, hu p hp, rfl⟩) (hu p hp) h
    intro h
    apply hwv
    have hw := hback w fun p hp => Finset.mem_image.2 ⟨p, List.mem_toFinset.2
      (List.mem_append_left _ hp), rfl⟩
    have hv := hback v fun p hp => Finset.mem_image.2 ⟨p, List.mem_toFinset.2
      (List.mem_append_right _ hp), rfl⟩
    rw [h] at hw
    exact toFreeGroup.injective (hw.symm.trans hv)

instance instT0Space [TotallySeparatedSpace X] : T0Space (FreeTychParatop X) := by
  refine t0Space_iff_inseparable _ |>.2 fun w v hwv => ?_
  by_contra hne
  obtain ⟨Q, φ, hφ, hne'⟩ := exists_continuous_hom_ne hne
  let _ : TopologicalSpace (FreeGroup Q) := ⊥
  have : DiscreteTopology (FreeGroup Q) := ⟨rfl⟩
  exact hne' ((hwv.map hφ).eq)

instance instT35Space [TotallySeparatedSpace X] : T35Space (FreeTychParatop X) where

/-! ### The generator map is an embedding for zero-dimensional `X` -/

/-- For a clopen set `C`, the preimage of `C` is the trace on `X` of an open set. -/
theorem isOpen_induced_of_isClopen {C : Set X} (hC : IsClopen C) :
    IsOpen[TopologicalSpace.induced ι instTopologicalSpace] C := by
  classical
  let f : X → Multiplicative ℤ := fun x => if x ∈ C then Multiplicative.ofAdd 1 else 1
  have hf : Continuous f := by
    refine continuous_def.2 fun U _ => ?_
    by_cases h1 : Multiplicative.ofAdd (1 : ℤ) ∈ U <;> by_cases h0 : (1 : Multiplicative ℤ) ∈ U
    · convert isOpen_univ; ext x; by_cases hx : x ∈ C <;> simp [f, hx, h1, h0]
    · convert hC.isOpen; ext x; by_cases hx : x ∈ C <;> simp [f, hx, h1, h0]
    · convert hC.compl.isOpen; ext x; by_cases hx : x ∈ C <;> simp [f, hx, h1, h0]
    · convert isOpen_empty; ext x; by_cases hx : x ∈ C <;> simp [f, hx, h1, h0]
  refine ⟨lift f ⁻¹' {Multiplicative.ofAdd 1}, (isOpen_discrete _).preimage (continuous_lift hf),
    ?_⟩
  ext x
  by_cases hx : x ∈ C
  · simp [f, hx]
  · simp only [mem_preimage, lift_ι, mem_singleton_iff, f, ite_false, hx, iff_false]
    intro h
    have h' : Multiplicative.toAdd (1 : Multiplicative ℤ) = Multiplicative.toAdd
      (Multiplicative.ofAdd (1 : ℤ)) := by rw [h]
    simp at h'

theorem induced_ι [ZeroDimensionalSpace X] :
    TopologicalSpace.induced (ι : X → FreeTychParatop X) instTopologicalSpace =
      ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 continuous_ι)
  intro U hU
  rw [isTopologicalBasis_isClopen.isOpen_iff] at hU
  have : U = ⋃ C ∈ {C : Set X | IsClopen C ∧ C ⊆ U}, C := by
    ext x
    simp only [mem_iUnion, exists_prop]
    exact ⟨fun hx => by obtain ⟨C, hC, hxC, hCU⟩ := hU x hx; exact ⟨C, ⟨hC, hCU⟩, hxC⟩,
      fun ⟨C, ⟨_, hCU⟩, hxC⟩ => hCU hxC⟩
  rw [this]
  exact @isOpen_biUnion _ _ (TopologicalSpace.induced ι instTopologicalSpace) _ _
    fun C hC => isOpen_induced_of_isClopen hC.1

theorem isEmbedding_ι [ZeroDimensionalSpace X] : IsEmbedding (ι : X → FreeTychParatop X) :=
  ⟨⟨induced_ι.symm⟩, ι_injective⟩

end FreeTychParatop

end TopologyByExample

end
end _Consolidated_002

-- Source: FreeGroups/FreeTopGroup.lean
section _Consolidated_003

/-!
# The Markov free topological group

For a topological space `X`, the *Markov free topological group* `F(X)` is the free group on `X`
with the finest group topology making the generator map `ι : X → F(X)` continuous. It exists
because the infimum (in Mathlib's order, where `t₁ ≤ t₂` means that `t₁` is finer) of a family of
group topologies is a group topology, namely the infimum of the underlying topologies
(`FreeTopGroup.freeGroupTopology`). No separation axiom is imposed on the members of the family:
the topology induced on the free group by a homomorphism to any topological group is a group
topology, which is all that the universal property needs.

Main results.

* `FreeTopGroup.continuous_lift`: every continuous map from `X` to a topological group `H`
  extends to a continuous homomorphism `F(X) → H`, unique by `FreeTopGroup.hom_ext`.
* `FreeTopGroup.instT0Space`: if `X` is totally separated, `F(X)` is `T₀`, hence (being a
  topological group) regular and Hausdorff (`FreeTopGroup.instT2Space`). Two distinct words are
  separated by a homomorphism to the discrete free group on a finite clopen partition of `X` that
  separates their letters.
* `FreeTopGroup.isEmbedding_ι`: if `X` is zero-dimensional (has a clopen base), `ι` is a
  topological embedding: the indicator of a clopen set, viewed in the discrete group `ℤ`, extends
  continuously to `F(X)`.

Markov's theorem for arbitrary Tychonoff spaces (that `ι` is an embedding and `F(X)` is
Hausdorff) is not formalized here; only the zero-dimensional case is. The construction is the
standard one (A. V. Arhangel'skii and M. Tkachenko, *Topological Groups and Related Structures*,
§7.1); the proofs are written for this file and follow the companion file on the free Tychonoff
paratopological group.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

universe u v

/-- The free group on `X`, to be equipped with the Markov free topological group topology. -/
def FreeTopGroup (X : Type u) : Type u := FreeGroup X

namespace FreeTopGroup

variable {X : Type u}

instance : Group (FreeTopGroup X) := inferInstanceAs (Group (FreeGroup X))

/-- The identification with the abstract free group. -/
def toFreeGroup : FreeTopGroup X ≃* FreeGroup X := MulEquiv.refl _

/-- The generator map. -/
def ι (x : X) : FreeTopGroup X := toFreeGroup.symm (FreeGroup.of x)

/-- The generator map is injective. -/
theorem ι_injective : Function.Injective (ι : X → FreeTopGroup X) :=
  FreeGroup.of_injective

/-- The extension of a map to a group. -/
def lift {H : Type v} [Group H] (f : X → H) : FreeTopGroup X →* H :=
  (FreeGroup.lift f).comp toFreeGroup.toMonoidHom

/-- The extension of `f` agrees with `f` on the generators. -/
@[simp] theorem lift_ι {H : Type v} [Group H] (f : X → H) (x : X) : lift f (ι x) = f x :=
  FreeGroup.lift_apply_of

/-- The extension of `f` restricts to `f` along the generator map. -/
theorem lift_comp_ι {H : Type v} [Group H] (f : X → H) : lift f ∘ ι = f :=
  funext (lift_ι f)

/-- Homomorphisms that agree on the generators are equal. -/
theorem hom_ext {M : Type v} [Monoid M] {φ ψ : FreeTopGroup X →* M}
    (h : ∀ x, φ (ι x) = ψ (ι x)) : φ = ψ :=
  FreeGroup.ext_hom φ ψ h

variable [TopologicalSpace X]

/-- The topology of the Markov free topological group: the infimum, in the lattice of group
topologies (where smaller means finer), of all group topologies for which `ι` is continuous. -/
def freeGroupTopology (X : Type u) [TopologicalSpace X] : GroupTopology (FreeTopGroup X) :=
  sInf {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeTopGroup X)}

instance instTopologicalSpace : TopologicalSpace (FreeTopGroup X) :=
  (freeGroupTopology X).toTopologicalSpace

instance instIsTopologicalGroup : IsTopologicalGroup (FreeTopGroup X) :=
  (freeGroupTopology X).toIsTopologicalGroup

/-- The topology as an infimum of topologies. -/
theorem instTopologicalSpace_eq :
    (instTopologicalSpace : TopologicalSpace (FreeTopGroup X)) =
      sInf (GroupTopology.toTopologicalSpace ''
        {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeTopGroup X)}) :=
  rfl

/-- The generator map is continuous. -/
@[continuity, fun_prop]
theorem continuous_ι : Continuous (ι : X → FreeTopGroup X) := by
  rw [instTopologicalSpace_eq]
  exact continuous_sInf_rng.2 (by rintro _ ⟨g, hg, rfl⟩; exact hg)

/-- The topology of `F(X)` is finer than every group topology for which `ι` is continuous. -/
theorem le_of_continuous_ι {t : TopologicalSpace (FreeTopGroup X)}
    (ht : @IsTopologicalGroup _ t _) (hι : Continuous[_, t] (ι : X → FreeTopGroup X)) :
    instTopologicalSpace ≤ t :=
  sInf_le ⟨⟨t, ht⟩, hι, rfl⟩

/-- A homomorphism from `F(X)` to a topological group is continuous as soon as its restriction to
`X` is. -/
theorem continuous_of_continuous_comp_ι {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeTopGroup X →* H) (hφ : Continuous (φ ∘ ι)) :
    Continuous φ :=
  continuous_iff_le_induced.2
    (le_of_continuous_ι (isTopologicalGroup_induced φ) (continuous_induced_rng.2 hφ))

/-- A homomorphism to a topological group is continuous if and only if its restriction to the
generators is. -/
theorem continuous_hom_iff {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeTopGroup X →* H) : Continuous φ ↔ Continuous (φ ∘ ι) :=
  ⟨fun h => h.comp continuous_ι, continuous_of_continuous_comp_ι φ⟩

/-- The universal property: a continuous map from `X` to a topological group extends to a
continuous homomorphism. -/
@[continuity, fun_prop]
theorem continuous_lift {H : Type v} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    {f : X → H} (hf : Continuous f) : Continuous (lift f) :=
  continuous_of_continuous_comp_ι _ (by rw [lift_comp_ι]; exact hf)

/-! ### Separation for totally separated `X` -/

/-- Distinct words are separated by a continuous homomorphism to a discrete group. -/
theorem exists_continuous_hom_ne [TotallySeparatedSpace X] {w v : FreeTopGroup X}
    (hwv : w ≠ v) : ∃ (Q : Type u) (φ : FreeTopGroup X →* FreeGroup Q),
      Continuous[_, ⊥] φ ∧ φ w ≠ φ v := by
  classical
  let L : Finset X := ((toFreeGroup w).toWord ++ (toFreeGroup v).toWord).toFinset.image Prod.fst
  obtain ⟨s, hs, hinj⟩ := FreeBoolean.exists_isOpenSetoid_injOn L
  let _ : TopologicalSpace (Quotient s) := ⊥
  have : DiscreteTopology (Quotient s) := ⟨rfl⟩
  let φ : FreeTopGroup X →* FreeGroup (Quotient s) :=
    lift (fun x => FreeGroup.of (Quotient.mk s x))
  refine ⟨Quotient s, φ, ?_, ?_⟩
  · let _ : TopologicalSpace (FreeGroup (Quotient s)) := ⊥
    have : DiscreteTopology (FreeGroup (Quotient s)) := ⟨rfl⟩
    exact continuous_lift ((continuous_of_discreteTopology :
      Continuous (FreeGroup.of : Quotient s → FreeGroup (Quotient s))).comp
        (FreeTychParatop.continuous_quotientMk_bot hs))
  · rcases isEmpty_or_nonempty X with hX | hX
    · exact absurd (Subsingleton.elim (α := FreeGroup X) _ _) hwv
    let g : Quotient s → X := Function.invFunOn (Quotient.mk s) (L : Set X)
    have hφ (u : FreeTopGroup X) : φ u = FreeGroup.map (Quotient.mk s) (toFreeGroup u) := by
      revert u
      refine DFunLike.congr_fun (hom_ext (ψ := (FreeGroup.map (Quotient.mk s)).comp
        toFreeGroup.toMonoidHom) fun x => ?_)
      change FreeGroup.lift _ (FreeGroup.of x) = FreeGroup.map _ (FreeGroup.of x)
      rw [FreeGroup.lift_apply_of, FreeGroup.map.of]
    have hback (u : FreeTopGroup X) (hu : ∀ p ∈ (toFreeGroup u).toWord, p.1 ∈ L) :
        FreeGroup.map g (φ u) = toFreeGroup u := by
      rw [hφ, FreeGroup.map.comp]
      exact FreeGroup.map_eq_self_of_forall_mem_toWord _ _ fun p hp =>
        Function.invFunOn_eq (f := Quotient.mk s) ⟨p.1, hu p hp, rfl⟩ |> fun h =>
          hinj (Function.invFunOn_mem ⟨p.1, hu p hp, rfl⟩) (hu p hp) h
    intro h
    apply hwv
    have hw := hback w fun p hp => Finset.mem_image.2 ⟨p, List.mem_toFinset.2
      (List.mem_append_left _ hp), rfl⟩
    have hv := hback v fun p hp => Finset.mem_image.2 ⟨p, List.mem_toFinset.2
      (List.mem_append_right _ hp), rfl⟩
    rw [h] at hw
    exact toFreeGroup.injective (hw.symm.trans hv)

instance instT0Space [TotallySeparatedSpace X] : T0Space (FreeTopGroup X) := by
  refine t0Space_iff_inseparable _ |>.2 fun w v hwv => ?_
  by_contra hne
  obtain ⟨Q, φ, hφ, hne'⟩ := exists_continuous_hom_ne hne
  let _ : TopologicalSpace (FreeGroup Q) := ⊥
  have : DiscreteTopology (FreeGroup Q) := ⟨rfl⟩
  exact hne' ((hwv.map hφ).eq)

instance instT2Space [TotallySeparatedSpace X] : T2Space (FreeTopGroup X) := inferInstance

/-! ### The generator map is an embedding for zero-dimensional `X` -/

/-- For a clopen set `C`, the preimage of `C` is the trace on `X` of an open set: the indicator
of `C`, with values in the discrete group `ℤ`, extends continuously to `F(X)`. -/
theorem isOpen_induced_of_isClopen {C : Set X} (hC : IsClopen C) :
    IsOpen[TopologicalSpace.induced ι instTopologicalSpace] C := by
  let f : X → Multiplicative ℤ := C.mulIndicator fun _ => Multiplicative.ofAdd 1
  refine ⟨lift f ⁻¹' {Multiplicative.ofAdd 1},
    (isOpen_discrete _).preimage (continuous_lift (hC.continuous_mulIndicator continuous_const)),
    ?_⟩
  ext x
  by_cases hx : x ∈ C
  · simp [f, hx]
  · simp only [mem_preimage, lift_ι, mem_singleton_iff, f, Set.mulIndicator_of_notMem hx, hx,
      iff_false]
    exact fun h => absurd (congrArg Multiplicative.toAdd h) (by simp)

/-- For zero-dimensional `X`, the topology induced by `ι` is the topology of `X`. -/
theorem induced_ι [ZeroDimensionalSpace X] :
    TopologicalSpace.induced (ι : X → FreeTopGroup X) instTopologicalSpace =
      ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 continuous_ι)
  intro U hU
  rw [isTopologicalBasis_isClopen.isOpen_iff] at hU
  have : U = ⋃ C ∈ {C : Set X | IsClopen C ∧ C ⊆ U}, C := by
    ext x
    simp only [mem_iUnion, exists_prop]
    exact ⟨fun hx => by obtain ⟨C, hC, hxC, hCU⟩ := hU x hx; exact ⟨C, ⟨hC, hCU⟩, hxC⟩,
      fun ⟨C, ⟨_, hCU⟩, hxC⟩ => hCU hxC⟩
  rw [this]
  exact @isOpen_biUnion _ _ (TopologicalSpace.induced ι instTopologicalSpace) _ _
    fun C hC => isOpen_induced_of_isClopen hC.1

/-- For zero-dimensional `X`, the generator map is a topological embedding. -/
theorem isEmbedding_ι [ZeroDimensionalSpace X] : IsEmbedding (ι : X → FreeTopGroup X) :=
  ⟨⟨induced_ι.symm⟩, ι_injective⟩

end FreeTopGroup

end TopologyByExample

end
end _Consolidated_003

-- Source: FreeGroups/FreeAbelianTopGroup.lean
section _Consolidated_004

/-!
# The Markov free abelian topological group

For a topological space `X`, the *Markov free abelian topological group* `A(X)` is the free
abelian group on `X` with the finest group topology making the generator map `ι : X → A(X)`
continuous (`FreeAbelianTopGroup.freeGroupTopology`, the infimum of all such group topologies).

The carrier is `Multiplicative (X →₀ ℤ)`, finitely supported integer-valued functions on `X`
written multiplicatively, rather than `FreeAbelianGroup X`: the coefficient of a point is then
plain function application, and the homomorphism induced by a map of generators is
`Finsupp.mapDomain`, whose injectivity on functions supported in a set on which the map is
injective is already in Mathlib (`Finsupp.mapDomain_injOn`).

Main results.

* `FreeAbelianTopGroup.continuous_lift`: every continuous map from `X` to a commutative
  topological group `H` extends to a continuous homomorphism `A(X) → H`, unique by
  `FreeAbelianTopGroup.hom_ext`.
* `FreeAbelianTopGroup.instT0Space`: if `X` is totally separated, `A(X)` is `T₀`, hence (being
  a topological group) regular and Hausdorff (`FreeAbelianTopGroup.instT2Space`). Two distinct
  elements are separated by the homomorphism to the discrete free abelian group on a finite clopen
  partition of `X` that separates the points of their supports.
* `FreeAbelianTopGroup.isEmbedding_ι`: if `X` is zero-dimensional, `ι` is a topological
  embedding: the indicator of a clopen set, viewed in the discrete group `ℤ`, extends continuously
  to `A(X)`.

Markov's theorem for arbitrary Tychonoff spaces is not formalized here; only the
zero-dimensional case is. The construction is the standard one (A. V. Arhangel'skii and
M. Tkachenko, *Topological Groups and Related Structures*, §7.1); the proofs are written for this
file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

universe u v

/-- The free abelian group on `X`, as finitely supported integer-valued functions written
multiplicatively, to be equipped with the Markov free abelian topological group topology. -/
def FreeAbelianTopGroup (X : Type u) : Type u := Multiplicative (X →₀ ℤ)

namespace FreeAbelianTopGroup

variable {X : Type u}

instance : CommGroup (FreeAbelianTopGroup X) := inferInstanceAs (CommGroup (Multiplicative _))

/-- The identification with the multiplicative group of finitely supported functions. -/
def toFinsupp : FreeAbelianTopGroup X ≃* Multiplicative (X →₀ ℤ) := MulEquiv.refl _

/-- The generator map: the indicator function of a point. -/
def ι (x : X) : FreeAbelianTopGroup X := toFinsupp.symm (Multiplicative.ofAdd (Finsupp.single x 1))

/-- The generator map is injective. -/
theorem ι_injective : Function.Injective (ι : X → FreeAbelianTopGroup X) := fun _ _ h =>
  Finsupp.single_left_injective one_ne_zero (Multiplicative.ofAdd.injective h)

/-- The extension of a map to a commutative group. -/
def lift {H : Type v} [CommGroup H] (f : X → H) : FreeAbelianTopGroup X →* H :=
  (AddMonoidHom.toMultiplicativeLeft (Finsupp.liftAddHom fun x =>
    zmultiplesHom (Additive H) (Additive.ofMul (f x)))).comp toFinsupp.toMonoidHom

/-- The extension of `f` agrees with `f` on the generators. -/
@[simp] theorem lift_ι {H : Type v} [CommGroup H] (f : X → H) (x : X) : lift f (ι x) = f x := by
  change Additive.toMul (Finsupp.liftAddHom (fun x =>
    zmultiplesHom (Additive H) (Additive.ofMul (f x))) (Finsupp.single x 1)) = f x
  rw [Finsupp.liftAddHom_apply_single]
  simp

/-- The extension of `f` restricts to `f` along the generator map. -/
theorem lift_comp_ι {H : Type v} [CommGroup H] (f : X → H) : lift f ∘ ι = f :=
  funext (lift_ι f)

/-- Homomorphisms to a group that agree on the generators are equal. -/
theorem hom_ext {M : Type v} [Group M] {φ ψ : FreeAbelianTopGroup X →* M}
    (h : ∀ x, φ (ι x) = ψ (ι x)) : φ = ψ := by
  have key : φ.comp toFinsupp.symm.toMonoidHom = ψ.comp toFinsupp.symm.toMonoidHom := by
    refine Finsupp.mulHom_ext fun x n => ?_
    have hs : Multiplicative.ofAdd (Finsupp.single x n) =
        Multiplicative.ofAdd (Finsupp.single x (1 : ℤ)) ^ n := by
      rw [← ofAdd_zsmul, Finsupp.smul_single, smul_eq_mul, mul_one]
    simp only [MonoidHom.coe_comp, MulEquiv.coe_toMonoidHom, Function.comp_apply, hs, map_zpow]
    exact congrArg (· ^ n) (h x)
  ext g
  exact DFunLike.congr_fun key (toFinsupp g)

variable [TopologicalSpace X]

/-- The topology of the Markov free abelian topological group: the infimum, in the lattice of
group topologies (where smaller means finer), of all group topologies for which `ι` is
continuous. -/
def freeGroupTopology (X : Type u) [TopologicalSpace X] : GroupTopology (FreeAbelianTopGroup X) :=
  sInf {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeAbelianTopGroup X)}

instance instTopologicalSpace : TopologicalSpace (FreeAbelianTopGroup X) :=
  (freeGroupTopology X).toTopologicalSpace

instance instIsTopologicalGroup : IsTopologicalGroup (FreeAbelianTopGroup X) :=
  (freeGroupTopology X).toIsTopologicalGroup

/-- The topology of `A(X)` as an infimum of topologies. -/
theorem instTopologicalSpace_eq :
    (instTopologicalSpace : TopologicalSpace (FreeAbelianTopGroup X)) =
      sInf (GroupTopology.toTopologicalSpace ''
        {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeAbelianTopGroup X)}) :=
  rfl

/-- The generator map `X → A(X)` is continuous. -/
@[continuity, fun_prop]
theorem continuous_ι : Continuous (ι : X → FreeAbelianTopGroup X) := by
  rw [instTopologicalSpace_eq]
  exact continuous_sInf_rng.2 (by rintro _ ⟨g, hg, rfl⟩; exact hg)

/-- The topology of `A(X)` is finer than every group topology for which `ι` is continuous. -/
theorem le_of_continuous_ι {t : TopologicalSpace (FreeAbelianTopGroup X)}
    (ht : @IsTopologicalGroup _ t _) (hι : Continuous[_, t] (ι : X → FreeAbelianTopGroup X)) :
    instTopologicalSpace ≤ t :=
  sInf_le ⟨⟨t, ht⟩, hι, rfl⟩

/-- A homomorphism from `A(X)` to a topological group is continuous as soon as its restriction to
`X` is. -/
theorem continuous_of_continuous_comp_ι {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeAbelianTopGroup X →* H) (hφ : Continuous (φ ∘ ι)) :
    Continuous φ :=
  continuous_iff_le_induced.2
    (le_of_continuous_ι (isTopologicalGroup_induced φ) (continuous_induced_rng.2 hφ))

/-- A homomorphism from `A(X)` to a topological group is continuous if and only if its
restriction to `X` is. -/
theorem continuous_hom_iff {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeAbelianTopGroup X →* H) :
    Continuous φ ↔ Continuous (φ ∘ ι) :=
  ⟨fun h => h.comp continuous_ι, continuous_of_continuous_comp_ι φ⟩

/-- The universal property: a continuous map from `X` to a commutative topological group extends
to a continuous homomorphism. -/
@[continuity, fun_prop]
theorem continuous_lift {H : Type v} [CommGroup H] [TopologicalSpace H] [IsTopologicalGroup H]
    {f : X → H} (hf : Continuous f) : Continuous (lift f) :=
  continuous_of_continuous_comp_ι _ (by rw [lift_comp_ι]; exact hf)

/-! ### Separation for totally separated `X` -/

/-- Distinct elements are separated by a continuous homomorphism to a discrete group. -/
theorem exists_continuous_hom_ne [TotallySeparatedSpace X] {g h : FreeAbelianTopGroup X}
    (hgh : g ≠ h) : ∃ (Q : Type u) (φ : FreeAbelianTopGroup X →* Multiplicative (Q →₀ ℤ)),
      Continuous[_, ⊥] φ ∧ φ g ≠ φ h := by
  classical
  let L : Finset X := (toFinsupp g).toAdd.support ∪ (toFinsupp h).toAdd.support
  obtain ⟨s, hs, hinj⟩ := FreeBoolean.exists_isOpenSetoid_injOn L
  let _ : TopologicalSpace (Quotient s) := ⊥
  have : DiscreteTopology (Quotient s) := ⟨rfl⟩
  let _ : TopologicalSpace (Multiplicative (Quotient s →₀ ℤ)) := ⊥
  have : DiscreteTopology (Multiplicative (Quotient s →₀ ℤ)) := ⟨rfl⟩
  let φ : FreeAbelianTopGroup X →* Multiplicative (Quotient s →₀ ℤ) :=
    lift fun x => Multiplicative.ofAdd (Finsupp.single (Quotient.mk s x) 1)
  refine ⟨Quotient s, φ, continuous_lift ((continuous_of_discreteTopology :
    Continuous fun q : Quotient s => Multiplicative.ofAdd (Finsupp.single q (1 : ℤ))).comp
      (FreeTychParatop.continuous_quotientMk_bot hs)), ?_⟩
  have hφ (u : FreeAbelianTopGroup X) :
      φ u = Multiplicative.ofAdd (Finsupp.mapDomain (Quotient.mk s) (toFinsupp u).toAdd) := by
    revert u
    refine DFunLike.congr_fun (hom_ext (ψ := (AddMonoidHom.toMultiplicative
      (Finsupp.mapDomain.addMonoidHom (Quotient.mk s))).comp toFinsupp.toMonoidHom)
      fun x => ?_)
    change φ (ι x) = Multiplicative.ofAdd (Finsupp.mapDomain (Quotient.mk s) (Finsupp.single x 1))
    rw [Finsupp.mapDomain_single]
    exact lift_ι _ x
  intro heq
  rw [hφ, hφ] at heq
  apply hgh
  refine toFinsupp.injective (Multiplicative.toAdd.injective ?_)
  exact Finsupp.mapDomain_injOn (L : Set X) hinj
    (fun x hx => Finset.mem_union_left _ hx) (fun x hx => Finset.mem_union_right _ hx)
    (Multiplicative.ofAdd.injective heq)

instance instT0Space [TotallySeparatedSpace X] : T0Space (FreeAbelianTopGroup X) := by
  refine t0Space_iff_inseparable _ |>.2 fun g h hgh => ?_
  by_contra hne
  obtain ⟨Q, φ, hφ, hne'⟩ := exists_continuous_hom_ne hne
  let _ : TopologicalSpace (Multiplicative (Q →₀ ℤ)) := ⊥
  have : DiscreteTopology (Multiplicative (Q →₀ ℤ)) := ⟨rfl⟩
  exact hne' ((hgh.map hφ).eq)

instance instT2Space [TotallySeparatedSpace X] : T2Space (FreeAbelianTopGroup X) := inferInstance

/-! ### The generator map is an embedding for zero-dimensional `X` -/

/-- For a clopen set `C`, the preimage of `C` is the trace on `X` of an open set: the indicator
of `C`, with values in the discrete group `ℤ`, extends continuously to `A(X)`. -/
theorem isOpen_induced_of_isClopen {C : Set X} (hC : IsClopen C) :
    IsOpen[TopologicalSpace.induced ι instTopologicalSpace] C := by
  let f : X → Multiplicative ℤ := C.mulIndicator fun _ => Multiplicative.ofAdd 1
  refine ⟨lift f ⁻¹' {Multiplicative.ofAdd 1},
    (isOpen_discrete _).preimage (continuous_lift (hC.continuous_mulIndicator continuous_const)),
    ?_⟩
  ext x
  by_cases hx : x ∈ C
  · simp [f, hx]
  · simp only [mem_preimage, lift_ι, mem_singleton_iff, f, Set.mulIndicator_of_notMem hx, hx,
      iff_false]
    exact fun h => absurd (congrArg Multiplicative.toAdd h) (by simp)

/-- For zero-dimensional `X`, the topology induced by `ι` is the topology of `X`. -/
theorem induced_ι [ZeroDimensionalSpace X] :
    TopologicalSpace.induced (ι : X → FreeAbelianTopGroup X) instTopologicalSpace =
      ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 continuous_ι)
  intro U hU
  rw [isTopologicalBasis_isClopen.isOpen_iff] at hU
  have : U = ⋃ C ∈ {C : Set X | IsClopen C ∧ C ⊆ U}, C := by
    ext x
    simp only [mem_iUnion, exists_prop]
    exact ⟨fun hx => by obtain ⟨C, hC, hxC, hCU⟩ := hU x hx; exact ⟨C, ⟨hC, hCU⟩, hxC⟩,
      fun ⟨C, ⟨_, hCU⟩, hxC⟩ => hCU hxC⟩
  rw [this]
  exact @isOpen_biUnion _ _ (TopologicalSpace.induced ι instTopologicalSpace) _ _
    fun C hC => isOpen_induced_of_isClopen hC.1

/-- For zero-dimensional `X`, the generator map is a topological embedding. -/
theorem isEmbedding_ι [ZeroDimensionalSpace X] : IsEmbedding (ι : X → FreeAbelianTopGroup X) :=
  ⟨⟨induced_ι.symm⟩, ι_injective⟩

end FreeAbelianTopGroup

end TopologyByExample

end
end _Consolidated_004

-- Source: FreeGroups/FreeAbelianTychParatop.lean
section _Consolidated_005

/-!
# The free abelian Tychonoff paratopological group

For a topological space `X`, the *free abelian Tychonoff paratopological group* `AP(X)` is the
free abelian group on `X` (as finitely supported functions `X →₀ ℤ`, written multiplicatively)
with the finest topology among those that

* make multiplication jointly continuous,
* are completely regular (no `T₀` requirement), and
* make the generator map `ι : X → AP(X)` continuous.

Such topologies are closed under infima (`continuousMul_sInf`, `completelyRegularSpace_iInf`);
the topology of `AP(X)` is their infimum (`FreeAbelianTychParatop.instTopologicalSpace`).

Main results.

* `FreeAbelianTychParatop.continuous_lift`: every continuous map from `X` to a commutative
  completely regular paratopological group `H` extends to a continuous homomorphism
  `AP(X) → H`, unique by `FreeAbelianTychParatop.hom_ext`.
* `FreeAbelianTychParatop.instT0Space`: if `X` is totally separated, `AP(X)` is `T₀`, hence
  Tychonoff (`FreeAbelianTychParatop.instT35Space`).
* `FreeAbelianTychParatop.isEmbedding_ι`: if `X` is zero-dimensional, `ι` is a topological
  embedding.

The arguments are those of the companion files on the free Tychonoff paratopological group and
the Markov free abelian topological group, written for this file; the object is the abelian
analogue of the free Tychonoff paratopological group of A. V. Arhangel'skii and M. Tkachenko,
*Topological Groups and Related Structures*, §7.4.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

universe u v

/-- The free abelian group on `X`, as finitely supported integer-valued functions written
multiplicatively, to be equipped with the free abelian Tychonoff paratopological topology. -/
def FreeAbelianTychParatop (X : Type u) : Type u := Multiplicative (X →₀ ℤ)

namespace FreeAbelianTychParatop

variable {X : Type u}

instance : CommGroup (FreeAbelianTychParatop X) := inferInstanceAs (CommGroup (Multiplicative _))

/-- The identification with the multiplicative group of finitely supported functions. -/
def toFinsupp : FreeAbelianTychParatop X ≃* Multiplicative (X →₀ ℤ) := MulEquiv.refl _

/-- The generator map: the indicator function of a point. -/
def ι (x : X) : FreeAbelianTychParatop X :=
  toFinsupp.symm (Multiplicative.ofAdd (Finsupp.single x 1))

/-- The generator map is injective. -/
theorem ι_injective : Function.Injective (ι : X → FreeAbelianTychParatop X) := fun _ _ h =>
  Finsupp.single_left_injective one_ne_zero (Multiplicative.ofAdd.injective h)

/-- The extension of a map to a commutative group. -/
def lift {H : Type v} [CommGroup H] (f : X → H) : FreeAbelianTychParatop X →* H :=
  (AddMonoidHom.toMultiplicativeLeft (Finsupp.liftAddHom fun x =>
    zmultiplesHom (Additive H) (Additive.ofMul (f x)))).comp toFinsupp.toMonoidHom

/-- The extension of `f` agrees with `f` on the generators. -/
@[simp] theorem lift_ι {H : Type v} [CommGroup H] (f : X → H) (x : X) : lift f (ι x) = f x := by
  change Additive.toMul (Finsupp.liftAddHom (fun x =>
    zmultiplesHom (Additive H) (Additive.ofMul (f x))) (Finsupp.single x 1)) = f x
  rw [Finsupp.liftAddHom_apply_single]
  simp

/-- The extension of `f` restricts to `f` along the generator map. -/
theorem lift_comp_ι {H : Type v} [CommGroup H] (f : X → H) : lift f ∘ ι = f :=
  funext (lift_ι f)

/-- Homomorphisms to a group that agree on the generators are equal. -/
theorem hom_ext {M : Type v} [Group M] {φ ψ : FreeAbelianTychParatop X →* M}
    (h : ∀ x, φ (ι x) = ψ (ι x)) : φ = ψ := by
  have key : φ.comp toFinsupp.symm.toMonoidHom = ψ.comp toFinsupp.symm.toMonoidHom := by
    refine Finsupp.mulHom_ext fun x n => ?_
    have hs : Multiplicative.ofAdd (Finsupp.single x n) =
        Multiplicative.ofAdd (Finsupp.single x (1 : ℤ)) ^ n := by
      rw [← ofAdd_zsmul, Finsupp.smul_single, smul_eq_mul, mul_one]
    simp only [MonoidHom.coe_comp, MulEquiv.coe_toMonoidHom, Function.comp_apply, hs, map_zpow]
    exact congrArg (· ^ n) (h x)
  ext g
  exact DFunLike.congr_fun key (toFinsupp g)

variable [TopologicalSpace X]

/-- The topologies on the free abelian group making multiplication jointly continuous, completely
regular, and making the generator map continuous. -/
def admissible (X : Type u) [TopologicalSpace X] :
    Set (TopologicalSpace (FreeAbelianTychParatop X)) :=
  {t | @ContinuousMul _ t _ ∧ @CompletelyRegularSpace _ t ∧ Continuous[_, t] (ι : X → _)}

/-- The free abelian Tychonoff paratopological topology: the infimum (finest) of the admissible
topologies. -/
instance instTopologicalSpace : TopologicalSpace (FreeAbelianTychParatop X) := sInf (admissible X)

instance instContinuousMul : ContinuousMul (FreeAbelianTychParatop X) :=
  continuousMul_sInf fun _ ht => ht.1

instance instCompletelyRegularSpace : CompletelyRegularSpace (FreeAbelianTychParatop X) := by
  change @CompletelyRegularSpace _ (sInf (admissible X))
  rw [sInf_eq_iInf']
  exact completelyRegularSpace_iInf fun t => t.property.2.1

/-- The generator map `X → AP(X)` is continuous. -/
@[continuity, fun_prop]
theorem continuous_ι : Continuous (ι : X → FreeAbelianTychParatop X) :=
  continuous_sInf_rng.2 fun _ ht => ht.2.2

/-- The free topology is finer than every admissible topology. -/
theorem le_of_mem_admissible {t : TopologicalSpace (FreeAbelianTychParatop X)}
    (ht : t ∈ admissible X) : instTopologicalSpace ≤ t :=
  sInf_le ht

/-- A homomorphism from `AP(X)` to a completely regular paratopological group is continuous as
soon as its restriction to `X` is. -/
theorem continuous_of_continuous_comp_ι {H : Type v} [Group H] [TopologicalSpace H]
    [ContinuousMul H] [CompletelyRegularSpace H] (φ : FreeAbelianTychParatop X →* H)
    (hφ : Continuous (φ ∘ ι)) : Continuous φ := by
  refine continuous_iff_le_induced.2 (le_of_mem_admissible ⟨?_, ?_, ?_⟩)
  · exact continuousMul_induced φ
  · exact completelyRegularSpace_induced inferInstance _
  · exact continuous_induced_rng.2 hφ

/-- The universal property: a continuous map from `X` to a commutative completely regular
paratopological group extends to a continuous homomorphism. -/
theorem continuous_lift {H : Type v} [CommGroup H] [TopologicalSpace H] [ContinuousMul H]
    [CompletelyRegularSpace H] {f : X → H} (hf : Continuous f) : Continuous (lift f) :=
  continuous_of_continuous_comp_ι _ (by rw [lift_comp_ι]; exact hf)

/-! ### Separation for totally separated `X` -/

/-- Distinct elements are separated by a continuous homomorphism to a discrete group. -/
theorem exists_continuous_hom_ne [TotallySeparatedSpace X] {g h : FreeAbelianTychParatop X}
    (hgh : g ≠ h) : ∃ (Q : Type u) (φ : FreeAbelianTychParatop X →* Multiplicative (Q →₀ ℤ)),
      Continuous[_, ⊥] φ ∧ φ g ≠ φ h := by
  classical
  let L : Finset X := (toFinsupp g).toAdd.support ∪ (toFinsupp h).toAdd.support
  obtain ⟨s, hs, hinj⟩ := FreeBoolean.exists_isOpenSetoid_injOn L
  let _ : TopologicalSpace (Quotient s) := ⊥
  have : DiscreteTopology (Quotient s) := ⟨rfl⟩
  let _ : TopologicalSpace (Multiplicative (Quotient s →₀ ℤ)) := ⊥
  have : DiscreteTopology (Multiplicative (Quotient s →₀ ℤ)) := ⟨rfl⟩
  let φ : FreeAbelianTychParatop X →* Multiplicative (Quotient s →₀ ℤ) :=
    lift fun x => Multiplicative.ofAdd (Finsupp.single (Quotient.mk s x) 1)
  refine ⟨Quotient s, φ, continuous_lift ((continuous_of_discreteTopology :
    Continuous fun q : Quotient s => Multiplicative.ofAdd (Finsupp.single q (1 : ℤ))).comp
      (FreeTychParatop.continuous_quotientMk_bot hs)), ?_⟩
  have hφ (u : FreeAbelianTychParatop X) :
      φ u = Multiplicative.ofAdd (Finsupp.mapDomain (Quotient.mk s) (toFinsupp u).toAdd) := by
    revert u
    refine DFunLike.congr_fun (hom_ext (ψ := (AddMonoidHom.toMultiplicative
      (Finsupp.mapDomain.addMonoidHom (Quotient.mk s))).comp toFinsupp.toMonoidHom)
      fun x => ?_)
    change φ (ι x) = Multiplicative.ofAdd (Finsupp.mapDomain (Quotient.mk s) (Finsupp.single x 1))
    rw [Finsupp.mapDomain_single]
    exact lift_ι _ x
  intro heq
  rw [hφ, hφ] at heq
  apply hgh
  refine toFinsupp.injective (Multiplicative.toAdd.injective ?_)
  exact Finsupp.mapDomain_injOn (L : Set X) hinj
    (fun x hx => Finset.mem_union_left _ hx) (fun x hx => Finset.mem_union_right _ hx)
    (Multiplicative.ofAdd.injective heq)

instance instT0Space [TotallySeparatedSpace X] : T0Space (FreeAbelianTychParatop X) := by
  refine t0Space_iff_inseparable _ |>.2 fun g h hgh => ?_
  by_contra hne
  obtain ⟨Q, φ, hφ, hne'⟩ := exists_continuous_hom_ne hne
  let _ : TopologicalSpace (Multiplicative (Q →₀ ℤ)) := ⊥
  have : DiscreteTopology (Multiplicative (Q →₀ ℤ)) := ⟨rfl⟩
  exact hne' ((hgh.map hφ).eq)

instance instT35Space [TotallySeparatedSpace X] : T35Space (FreeAbelianTychParatop X) where

/-! ### The generator map is an embedding for zero-dimensional `X` -/

/-- For a clopen set `C`, the preimage of `C` is the trace on `X` of an open set: the indicator
of `C`, with values in the discrete group `ℤ`, extends continuously to `AP(X)`. -/
theorem isOpen_induced_of_isClopen {C : Set X} (hC : IsClopen C) :
    IsOpen[TopologicalSpace.induced ι instTopologicalSpace] C := by
  let f : X → Multiplicative ℤ := C.mulIndicator fun _ => Multiplicative.ofAdd 1
  refine ⟨lift f ⁻¹' {Multiplicative.ofAdd 1},
    (isOpen_discrete _).preimage (continuous_lift (hC.continuous_mulIndicator continuous_const)),
    ?_⟩
  ext x
  by_cases hx : x ∈ C
  · simp [f, hx]
  · simp only [mem_preimage, lift_ι, mem_singleton_iff, f, Set.mulIndicator_of_notMem hx, hx,
      iff_false]
    exact fun h => absurd (congrArg Multiplicative.toAdd h) (by simp)

/-- For zero-dimensional `X`, the topology induced by `ι` is the topology of `X`. -/
theorem induced_ι [ZeroDimensionalSpace X] :
    TopologicalSpace.induced (ι : X → FreeAbelianTychParatop X) instTopologicalSpace =
      ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 continuous_ι)
  intro U hU
  rw [isTopologicalBasis_isClopen.isOpen_iff] at hU
  have : U = ⋃ C ∈ {C : Set X | IsClopen C ∧ C ⊆ U}, C := by
    ext x
    simp only [mem_iUnion, exists_prop]
    exact ⟨fun hx => by obtain ⟨C, hC, hxC, hCU⟩ := hU x hx; exact ⟨C, ⟨hC, hCU⟩, hxC⟩,
      fun ⟨C, ⟨_, hCU⟩, hxC⟩ => hCU hxC⟩
  rw [this]
  exact @isOpen_biUnion _ _ (TopologicalSpace.induced ι instTopologicalSpace) _ _
    fun C hC => isOpen_induced_of_isClopen hC.1

/-- For zero-dimensional `X`, the generator map is a topological embedding. -/
theorem isEmbedding_ι [ZeroDimensionalSpace X] : IsEmbedding (ι : X → FreeAbelianTychParatop X) :=
  ⟨⟨induced_ι.symm⟩, ι_injective⟩

end FreeAbelianTychParatop

end TopologyByExample

end
end _Consolidated_005
