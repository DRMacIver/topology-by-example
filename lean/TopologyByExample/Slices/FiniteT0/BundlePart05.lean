/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart04
public import TopologyByExample.Slices.Sparse
public import TopologyByExample.Slices.SparseBounds
public import TopologyByExample.Spaces.CWWedgeBase
public import TopologyByExample.Theorems.SparseTwin031
public import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.BundlePart05`

Consolidated from 20 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Slices.FiniteT0.VanKampen
section _Consolidated_001

/-!
# Free groupoid and path subdivision lemmas for van Kampen

This file connects the two definitions of free groupoids used in Mathlib and subdivides
paths into pieces subordinate to open covers of their ambient spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Filter Set Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u v

/-- The free groupoid on a quiver has the universal property for maps to single-object
groupoids used by the Nielsen–Schreier theorem. -/
@[instance_reducible]
def freeGroupoidIsFree (V : Type u) [q : Quiver.{u} V] :
    IsFreeGroupoid (Quiver.FreeGroupoid V) where
  quiverGenerators := ⟨fun a b ↦ @Quiver.Hom V q a.as b.as⟩
  of := fun g ↦ (Quiver.FreeGroupoid.of V).map g
  unique_lift := by
    intro G _ f
    let φ : V ⥤q SingleObj G :=
      ⟨fun _ ↦ SingleObj.star G, fun {x y} g ↦ @f ⟨x⟩ ⟨y⟩ g⟩
    refine ⟨Quiver.FreeGroupoid.lift φ, ?_, ?_⟩
    · rintro ⟨x⟩ ⟨y⟩ g
      have h := Quiver.FreeGroupoid.lift_spec φ
      exact congrArg (fun F : V ⥤q SingleObj G ↦ (F.map g : G)) h
    · intro F hF
      apply Quiver.FreeGroupoid.lift_unique
      apply Prefunctor.ext (fun _ ↦ Subsingleton.elim _ _)
      intro x y g
      exact hF ⟨x⟩ ⟨y⟩ g

/-- The vertex groups in the free groupoid on a connected quiver are free. -/
theorem isFreeGroup_end_freeGroupoid {V : Type u} [Quiver.{u} V]
    [IsConnected (Quiver.FreeGroupoid V)] (x : Quiver.FreeGroupoid V) :
    IsFreeGroup (End x) := by
  let _ := freeGroupoidIsFree V
  infer_instance

/-- A path admits a subdivision whose segments are contained in members of an open cover. -/
theorem exists_subdivision_subordinate {X : Type u} [TopologicalSpace X] {a b : X}
    (γ : Path a b) {ι : Type v} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hU : (⋃ i, U i) = univ) :
    ∃ (n : ℕ) (t : Fin (n + 1) → I), Monotone t ∧ t 0 = 0 ∧ t (Fin.last n) = 1 ∧
      ∀ k : Fin n, ∃ i, range (γ.subpath (t k.castSucc) (t k.succ)) ⊆ U i := by
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric
    (s := (univ : Set I)) (c := fun i ↦ γ ⁻¹' U i) isCompact_univ
    (fun i ↦ (ho i).preimage γ.continuous) (by rw [← preimage_iUnion, hU, preimage_univ])
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
  let n : ℕ := m + 1
  have hn : (0 : ℝ) < (n : ℝ) := by positivity
  let t (i : Fin (n + 1)) : I :=
    ⟨(i.val : ℝ) / n, div_nonneg (Nat.cast_nonneg _) hn.le,
      (div_le_one hn).2 (Nat.cast_le.mpr (Nat.le_of_lt_succ i.isLt))⟩
  have ht : Monotone t := fun _ _ hij ↦
    div_le_div_of_nonneg_right (Nat.cast_le.mpr hij) hn.le
  refine ⟨n, t, ht, ?_, ?_, fun k ↦ ?_⟩
  · apply Subtype.ext
    change ((0 : ℕ) : ℝ) / n = 0
    simp only [CharP.cast_eq_zero, zero_div]
  · apply Subtype.ext
    exact div_self hn.ne'
  obtain ⟨i, hi⟩ := hball (t k.castSucc) (mem_univ _)
  refine ⟨i, ?_⟩
  have htk : t k.castSucc ≤ t k.succ := ht (Nat.le_succ _)
  rw [Path.range_subpath_of_le _ _ _ htk]
  rintro _ ⟨s, hs, rfl⟩
  apply hi
  have hs₀ : (t k.castSucc : ℝ) ≤ (s : ℝ) := hs.1
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hs₀)]
  calc
    (s : ℝ) - (t k.castSucc : ℝ) ≤ (t k.succ : ℝ) - (t k.castSucc : ℝ) :=
      sub_le_sub_right (show (s : ℝ) ≤ (t k.succ : ℝ) from hs.2) _
    _ = 1 / (n : ℝ) := by
      change ((k.val + 1 : ℕ) : ℝ) / n - (k.val : ℝ) / n = 1 / (n : ℝ)
      rw [← sub_div, Nat.cast_add]
      simp only [Nat.cast_one, add_sub_cancel_left, one_div]
    _ < δ := by simpa only [Nat.cast_add, Nat.cast_one, one_div, n] using hm

/-- Every arrow of the fundamental groupoid is a composite of arrows represented by paths
contained in members of an open cover. This formulation is the induction principle for
proving a property closed under composition on the ambient groupoid. -/
theorem fundamentalGroupoid_openCover_induction {X : Type u} [TopologicalSpace X]
    {ι : Type v} (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hU : (⋃ i, U i) = univ)
    (P : ∀ {x y : FundamentalGroupoid X}, (x ⟶ y) → Prop)
    (hId : ∀ x : FundamentalGroupoid X, P (𝟙 x))
    (hComp : ∀ {x y z : FundamentalGroupoid X} {f : x ⟶ y} {g : y ⟶ z},
      P f → P g → P (f ≫ g))
    (hLocal : ∀ (i : ι) {a b : X} (γ : Path a b), range γ ⊆ U i →
      P (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))
    {x y : FundamentalGroupoid X} (f : x ⟶ y) : P f := by
  obtain ⟨a⟩ := x
  obtain ⟨b⟩ := y
  induction f using Quotient.inductionOn with
  | h γ =>
    change P (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))
    let arrow {c d : X} (p : Path c d) :=
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p)
    have subpaths (n : ℕ) (t : Fin (n + 1) → I)
        (ht : ∀ k : Fin n, P (arrow (γ.subpath (t k.castSucc) (t k.succ)))) :
        P (arrow (γ.subpath (t 0) (t (Fin.last n)))) := by
      induction n with
      | zero =>
        simp only [Fin.reduceLast, Path.subpath_self]
        exact hId ⟨γ (t 0)⟩
      | succ n ih =>
        have hfirst := ih (t ∘ Fin.castSucc) (fun k ↦ ht k.castSucc)
        have hlast := ht (Fin.last n)
        have h := hComp hfirst hlast
        change P (arrow (γ.subpath (t 0) (t (Fin.last n).castSucc)) ≫
          arrow (γ.subpath (t (Fin.last n).castSucc) (t (Fin.last (n + 1))))) at h
        have he : arrow (γ.subpath (t 0) (t (Fin.last n).castSucc)) ≫
            arrow (γ.subpath (t (Fin.last n).castSucc) (t (Fin.last (n + 1)))) =
            arrow (γ.subpath (t 0) (t (Fin.last (n + 1)))) :=
          Path.Homotopic.mk_subpath_trans_mk_subpath γ _ _ _
        rwa [he] at h
    obtain ⟨n, t, _, h0, h1, ht⟩ := exists_subdivision_subordinate γ U ho hU
    have h := subpaths n t (fun k ↦ by
      obtain ⟨i, hi⟩ := ht k
      exact hLocal i _ hi)
    have useSubpath {s r : I} (hs : s = 0) (hr : r = 1)
        (hp : P (arrow (γ.subpath s r))) : P (arrow (γ.subpath 0 1)) := by
      subst s
      subst r
      exact hp
    have h01 := useSubpath h0 h1 h
    have hEq {c d : X} (e : c = d) : P (eqToHom (congrArg FundamentalGroupoid.mk e)) := by
      subst d
      exact hId ⟨c⟩
    have hp := hComp (hEq γ.source.symm) (hComp h01 (hEq γ.target))
    have he : eqToHom (congrArg FundamentalGroupoid.mk γ.source.symm) ≫
        arrow (γ.subpath 0 1) ≫ eqToHom (congrArg FundamentalGroupoid.mk γ.target) =
        arrow γ := by
      rw [show eqToHom (congrArg FundamentalGroupoid.mk γ.source.symm) ≫
          arrow (γ.subpath 0 1) ≫ eqToHom (congrArg FundamentalGroupoid.mk γ.target) =
          (Path.Homotopic.Quotient.mk (γ.subpath 0 1)).cast γ.source.symm γ.target.symm from
        FundamentalGroupoid.conj_eqToHom γ.source.symm γ.target.symm]
      simp only [arrow, Path.subpath_zero_one, Path.Homotopic.Quotient.mk_cast,
        Path.Homotopic.Quotient.cast_cast, Path.Homotopic.Quotient.cast_rfl_rfl]
    rwa [he] at hp

/-- Functors to a single-object groupoid agree globally if they agree on the arrows
represented by paths in each member of an open cover. -/
theorem fundamentalGroupoid_functor_ext_of_openCover
    {X : Type u} [TopologicalSpace X] {ι : Type v} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hU : (⋃ i, U i) = univ) {G : Type*} [Group G]
    (F₁ F₂ : FundamentalGroupoid X ⥤ SingleObj G)
    (h : ∀ (i : ι) {a b : X} (γ : Path a b), range γ ⊆ U i →
      (F₁.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) : G) =
        F₂.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) :
    F₁ = F₂ := by
  apply Functor.hext (fun _ ↦ Subsingleton.elim _ _)
  intro a b f
  apply heq_of_eq
  apply fundamentalGroupoid_openCover_induction U ho hU
    (P := fun f ↦ (F₁.map f : G) = F₂.map f) (f := f)
  · intro x
    rw [F₁.map_id, F₂.map_id]
    rfl
  · intro x y z f g hf hg
    rw [Functor.map_comp, Functor.map_comp]
    change (F₁.map g : G) * F₁.map f = (F₂.map g : G) * F₂.map f
    rw [hf, hg]
  · exact h

/-- Each segment of a subdivision that is subordinate to a chart remains subordinate
to that chart at nearby times in a homotopy. -/
theorem eventually_subdivision_subordinate_of_homotopy
    {X : Type u} [TopologicalSpace X] {a b : X} {p q : Path a b} (H : p.Homotopy q)
    (r : I) {ι : Type v} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    {n : ℕ} (t : Fin (n + 1) → I) (ht : Monotone t) (chart : Fin n → ι)
    (hchart : ∀ k, range ((H.eval r).subpath (t k.castSucc) (t k.succ)) ⊆ U (chart k)) :
    ∀ᶠ r' in 𝓝 r, ∀ k, range ((H.eval r').subpath (t k.castSucc) (t k.succ)) ⊆ U (chart k) := by
  rw [Filter.eventually_all]
  intro k
  have hk : t k.castSucc ≤ t k.succ := ht (Nat.le_succ _)
  have hnear := (isCompact_Icc (α := I)).eventually_forall_of_forall_eventually
    (x₀ := r) (K := Icc (t k.castSucc) (t k.succ))
    (P := fun s y ↦ H (s, y) ∈ U (chart k)) (fun y hy ↦ by
      have hh := hchart k
      rw [Path.range_subpath_of_le _ _ _ hk] at hh
      exact (ho _).preimage H.continuous |>.mem_nhds (hh ⟨y, hy, rfl⟩))
  filter_upwards [hnear] with s hs
  rw [Path.range_subpath_of_le _ _ _ hk]
  rintro _ ⟨y, hy, rfl⟩
  exact hs y hy

end TopologyByExample.FinitePoset

end

end _Consolidated_001

-- Source: TopologyByExample.Slices.FiniteT0.VanKampenLocalSystem
section _Consolidated_002

/-!
# Monodromy of locally constant transition functions

Open sets with discrete group-valued transition functions define a covering space.
A path in a single chart lifts with constant local fiber coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u v w

/-- A discrete group-valued transition system for an open cover, with chart
coordinates changed by left multiplication. -/
structure DiscreteTransitionSystem (X : Type u) [TopologicalSpace X] (ι : Type v)
    (G : Type w) [Group G] [TopologicalSpace G] [DiscreteTopology G] where
  /-- The indexed open subsets of the base space. -/
  chart : ι → Set X
  open_chart : ∀ i, IsOpen (chart i)
  /-- A chart containing each point, used for the preferred local coordinate. -/
  index : X → ι
  mem_chart_index : ∀ x, x ∈ chart (index x)
  /-- The left multiplier for changing from the first chart to the second. -/
  transition : ι → ι → X → G
  transition_self : ∀ i x, x ∈ chart i → transition i i x = 1
  continuousOn_transition : ∀ i j, ContinuousOn (transition i j) (chart i ∩ chart j)
  transition_comp : ∀ i j k x, x ∈ chart i ∩ chart j ∩ chart k →
    transition j k x * transition i j x = transition i k x

namespace DiscreteTransitionSystem

variable {X : Type u} [TopologicalSpace X] {ι : Type v} {G : Type w} [Group G]
  [TopologicalSpace G] [DiscreteTopology G] (T : DiscreteTransitionSystem X ι G)

/-- The associated bundle with regular fiber. -/
def bundle : FiberBundleCore ι X G where
  baseSet := T.chart
  isOpen_baseSet := T.open_chart
  indexAt := T.index
  mem_baseSet_at := T.mem_chart_index
  coordChange i j x g := T.transition i j x * g
  coordChange_self i x hx g := by rw [T.transition_self i x hx, one_mul]
  continuousOn_coordChange i j := by
    have hmul : Continuous (fun p : G × G ↦ p.1 * p.2) := continuous_of_discreteTopology
    have hp : MapsTo (Prod.fst : X × G → X) ((T.chart i ∩ T.chart j) ×ˢ univ)
        (T.chart i ∩ T.chart j) := fun _ hp ↦ hp.1
    exact hmul.comp_continuousOn (((T.continuousOn_transition i j).comp
      continuous_fst.continuousOn hp).prodMk continuous_snd.continuousOn)
  coordChange_comp i j k x hx g := by rw [← mul_assoc, T.transition_comp i j k x hx]

/-- The transition bundle with discrete fiber is a covering space. -/
theorem isCoveringMap_bundle : IsCoveringMap T.bundle.proj :=
  FiberBundle.isCoveringMap

/-- The projection fiber over a point is identified with the regular fiber. -/
def fiberEquiv (x : X) : (T.bundle.proj ⁻¹' {x}) ≃ G where
  toFun e := e.val.snd
  invFun g := ⟨⟨x, g⟩, rfl⟩
  left_inv := by
    rintro ⟨⟨y, g⟩, hy⟩
    have : y = x := hy
    subst y
    rfl
  right_inv _ := rfl

/-- The expression of path transport in the preferred fiber coordinates. -/
noncomputable def transport {x y : X} (γ : Path.Homotopic.Quotient x y) (g : G) : G :=
  T.fiberEquiv y (T.isCoveringMap_bundle.monodromy γ ((T.fiberEquiv x).symm g))

/-- Transport along the identity is the identity. -/
@[simp]
theorem transport_refl (x : X) (g : G) : T.transport (.refl x) g = g := by
  simp only [transport, FiberBundleCore.proj, IsCoveringMap.monodromy_refl, id_eq,
      Equiv.apply_symm_apply]

/-- Transport of a concatenation is composition of transports. -/
theorem transport_trans {x y z : X} (γ : Path.Homotopic.Quotient x y)
    (δ : Path.Homotopic.Quotient y z) (g : G) :
    T.transport (γ.trans δ) g = T.transport δ (T.transport γ g) := by
  simp only [transport, FiberBundleCore.proj, IsCoveringMap.monodromy_trans_apply,
      Equiv.symm_apply_apply]

/-- Transport along a path within a chart changes only the coordinates at its endpoints. -/
theorem transport_of_range_subset_chart {x y : X} (γ : Path x y) (i : ι)
    (hγ : range γ ⊆ T.chart i) (g : G) :
    T.transport (Path.Homotopic.Quotient.mk γ) g =
      T.transition i (T.index y) y * (T.transition (T.index x) i x * g) := by
  let L := T.bundle.localTriv i
  let f : I → X × G := fun t ↦ (γ t, T.transition (T.index x) i x * g)
  have hf : Continuous f := γ.continuous.prodMk continuous_const
  have htarget : ∀ t, f t ∈ L.target := by
    intro t
    rw [L.target_eq]
    exact ⟨hγ (mem_range_self t), mem_univ _⟩
  let Γ : C(I, T.bundle.TotalSpace) := ⟨L.toPartialEquiv.symm ∘ f,
    L.continuousOn_invFun.comp_continuous hf htarget⟩
  have hΓ : T.bundle.proj ∘ Γ = γ.toContinuousMap := rfl
  have hΓ₀ : Γ 0 = ((T.fiberEquiv x).symm g).val := by
    have hx : x ∈ T.chart i := hγ ⟨0, γ.source⟩
    have hcomp := T.transition_comp (T.index x) i (T.index x) x
      ⟨⟨T.mem_chart_index x, hx⟩, T.mem_chart_index x⟩
    change (⟨γ 0, T.transition i (T.index (γ 0)) (γ 0) *
      (T.transition (T.index x) i x * g)⟩ : T.bundle.TotalSpace) = ⟨x, g⟩
    simp only [γ.source, ← mul_assoc, hcomp, T.transition_self _ _ (T.mem_chart_index x),
      one_mul]
    exact congrArg (fun b ↦ (⟨b, g⟩ : T.bundle.TotalSpace)) γ.source
  change (T.isCoveringMap_bundle.monodromy (Path.Homotopic.Quotient.mk γ)
    ((T.fiberEquiv x).symm g)).val.snd = _
  rw [T.isCoveringMap_bundle.monodromy_eq_apply_one hΓ hΓ₀]
  change T.transition i (T.index (γ 1)) (γ 1) * _ = _
  rw [γ.target]

/-- Transport acts by left multiplication on the regular fiber. -/
theorem transport_eq_mul {x y : X} (γ : Path.Homotopic.Quotient x y) (g : G) :
    T.transport γ g = T.transport γ 1 * g := by
  have hU : (⋃ i, T.chart i) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨T.index x, T.mem_chart_index x⟩
  refine fundamentalGroupoid_openCover_induction T.chart T.open_chart hU
    (P := fun {x y} (f : x ⟶ y) ↦ ∀ g : G, T.transport f g = T.transport f 1 * g)
    ?_ ?_ ?_ (f := FundamentalGroupoid.fromPath γ) g
  · intro x g
    change T.transport (.refl x.as) g = T.transport (.refl x.as) 1 * g
    simp only [transport_refl, one_mul]
  · intro x y z f g hf hg a
    rw [FundamentalGroupoid.comp_eq, T.transport_trans, T.transport_trans, hf a,
      hg (T.transport f 1 * a), hg (T.transport f 1), mul_assoc]
  · intro i x y γ hγ g
    change T.transport (.mk γ) g = T.transport (.mk γ) 1 * g
    rw [T.transport_of_range_subset_chart γ i hγ, T.transport_of_range_subset_chart γ i hγ,
      mul_one, mul_assoc]

/-- The holonomy functor associated to the transition functions. -/
noncomputable def holonomy : FundamentalGroupoid X ⥤ SingleObj G where
  obj _ := SingleObj.star G
  map f := T.transport f 1
  map_id x := T.transport_refl x.as 1
  map_comp f g := by
    change T.transport (f.trans g) 1 = T.transport g 1 * T.transport f 1
    rw [T.transport_trans, T.transport_eq_mul g]

/-- The local holonomy formula depends only on the charts and the endpoints. -/
theorem holonomy_of_range_subset_chart {x y : X} (γ : Path x y) (i : ι)
    (hγ : range γ ⊆ T.chart i) :
    (T.holonomy.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) : G) =
      T.transition i (T.index y) y * T.transition (T.index x) i x := by
  change T.transport (.mk γ) 1 = _
  rw [T.transport_of_range_subset_chart γ i hγ, mul_one]

end DiscreteTransitionSystem

end TopologyByExample.FinitePoset

end

end _Consolidated_002

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.CoveringRegular
section _Consolidated_003

/-!
# The action on a covering space defined by discrete transitions

The bundle given by left translations of a discrete group admits the commuting
action by right translations. With inverse in the right translation, the result
is a left action by the original group, and its orbit map is the bundle map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset.DiscreteTransitionSystem

universe u v w

variable {X : Type u} [TopologicalSpace X] {ι : Type v} {G : Type w} [Group G]
  [TopologicalSpace G] [DiscreteTopology G] (T : DiscreteTransitionSystem X ι G)

/-- The fiber coordinate in the chart preferred at the basepoint of the element. -/
def fiberValue (e : T.bundle.TotalSpace) : G := e.snd

/-- Deck transformations act by right translation by the inverse. -/
@[instance_reducible]
def deckAction : MulAction G T.bundle.TotalSpace where
  smul g e := ⟨e.proj, T.fiberValue e * g⁻¹⟩
  one_smul e := by
    change (⟨e.proj, T.fiberValue e * (1 : G)⁻¹⟩ : T.bundle.TotalSpace) = e
    rw [inv_one, mul_one]
    rfl
  mul_smul g h e := by
    change (⟨e.proj, T.fiberValue e * (g * h)⁻¹⟩ : T.bundle.TotalSpace) =
      ⟨e.proj, T.fiberValue e * h⁻¹ * g⁻¹⟩
    simp only [mul_inv_rev, mul_assoc]

section

/-- The action used when proving regularity of the projection. -/
local instance : MulAction G T.bundle.TotalSpace := T.deckAction

@[simp]
theorem proj_smul (g : G) (e : T.bundle.TotalSpace) : T.bundle.proj (g • e) = T.bundle.proj e :=
  rfl

private theorem localTriv_deck (i : ι) (g : G) (e : T.bundle.TotalSpace) :
    T.bundle.localTriv i (g • e) =
      ((T.bundle.localTriv i e).1, (T.bundle.localTriv i e).2 * g⁻¹) := by
  let a := T.transition (T.index e.proj) i e.proj
  change (e.proj, a * (T.fiberValue e * g⁻¹)) = (e.proj, (a * T.fiberValue e) * g⁻¹)
  rw [mul_assoc]

/-- Projection realizes the total space as a regular covering by the discrete deck group. -/
theorem isQuotientCoveringMap_bundle : IsQuotientCoveringMap T.bundle.proj G where
  toIsQuotientMap := T.isCoveringMap_bundle.isQuotientMap (fun x ↦ ⟨⟨x, (1 : G)⟩, rfl⟩)
  continuous_const_smul g := by
    refine continuous_iff_continuousAt.mpr fun e ↦ ?_
    let L := T.bundle.localTrivAt (T.bundle.proj e)
    have hs : e ∈ L.source := T.mem_chart_index e.proj
    apply (L.toOpenPartialHomeomorph.continuousAt_iff_continuousAt_comp_left
      (f := fun z ↦ g • z) (show L.source ∈ 𝓝 e from L.open_source.mem_nhds hs)).mpr
    have hM : Continuous (fun a : G ↦ a * g⁻¹) := continuous_of_discreteTopology
    have hR : Continuous (fun q : X × G ↦ (q.1, q.2 * g⁻¹)) :=
      continuous_fst.prodMk (hM.comp continuous_snd)
    have hp := hR.continuousAt.comp (L.continuousOn.continuousAt (L.open_source.mem_nhds hs))
    exact hp.congr_of_eventuallyEq (Filter.Eventually.of_forall fun z ↦ T.localTriv_deck _ g z)
  apply_eq_iff_mem_orbit := by
    rintro ⟨x, a⟩ ⟨y, b⟩
    constructor
    · intro h
      change x = y at h
      subst y
      let a' : G := a
      let b' : G := b
      refine ⟨a'⁻¹ * b', ?_⟩
      change (⟨x, b' * (a'⁻¹ * b')⁻¹⟩ : T.bundle.TotalSpace) = ⟨x, a'⟩
      simp only [mul_inv_rev, inv_inv, mul_inv_cancel_left]
    · rintro ⟨g, h⟩
      exact (congrArg T.bundle.proj h).symm
  disjoint e := by
    let L := T.bundle.localTrivAt (T.bundle.proj e)
    let U := L.source ∩ L ⁻¹' (univ ×ˢ {(L e).2})
    have hs : e ∈ L.source := T.mem_chart_index e.proj
    have hU : IsOpen U :=
      (continuousOn_open_iff L.open_source).mp L.continuousOn _
        (isOpen_univ.prod (isOpen_discrete _))
    refine ⟨U, hU.mem_nhds ⟨hs, mem_univ _, rfl⟩, fun g hg ↦ ?_⟩
    obtain ⟨_, ⟨z, hz, rfl⟩, hz'⟩ := hg
    have h₁ : (L z).2 = (L e).2 := hz.2.2
    have h₂ : (L (g • z)).2 = (L e).2 := hz'.2.2
    have h₃ : (L (g • z)).2 = (L z).2 * g⁻¹ :=
      congrArg Prod.snd (T.localTriv_deck _ g z)
    rw [h₃, h₁] at h₂
    exact inv_eq_one.mp (mul_left_cancel (h₂.trans (mul_one _).symm))

end

end TopologyByExample.FinitePoset.DiscreteTransitionSystem

end

end _Consolidated_003

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.UniversalCover
section _Consolidated_004

/-!
# Universal covering from an open cover by simply connected charts

A chart identifies each fiber with the fundamental group at a fixed basepoint:
choose a path to the chart and then a path in the chart to the point of the fiber.
The coordinate changes are locally constant and give a covering. Its monodromy
is composition of path classes, which establishes connectedness and trivial
fundamental groups upstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Filter Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u v

/-- An open cover by simply connected sets with a choice of chart at each point. -/
structure SimplyConnectedAtlas (X : Type u) [TopologicalSpace X] (ι : Type v) where
  /-- The open sets of the cover. -/
  chart : ι → Set X
  open_chart : ∀ i, IsOpen (chart i)
  simplyConnected_chart : ∀ i, SimplyConnectedSpace (chart i)
  /-- An index of an open set containing the point. -/
  index : X → ι
  mem_chart_index : ∀ x, x ∈ chart (index x)

namespace SimplyConnectedAtlas

variable {X : Type u} [TopologicalSpace X] {ι : Type v} (A : SimplyConnectedAtlas X ι)
  [PathConnectedSpace X] (b : X)

/-- The topology of the discrete fiber of the covering. -/
local instance : TopologicalSpace (FundamentalGroup X b) := ⊥
/-- The covering fiber carries the discrete topology. -/
local instance : DiscreteTopology (FundamentalGroup X b) := ⟨rfl⟩

/-- A chosen point in each chart. -/
noncomputable def center (i : ι) : A.chart i :=
  letI := A.simplyConnected_chart i
  Classical.arbitrary (A.chart i)

/-- The class of the path from the basepoint to the chart center, followed by a path
inside the chart to the given point. -/
noncomputable def chartRoute (i : ι) {x : X} (hx : x ∈ A.chart i) :
    FundamentalGroupoid.mk b ⟶ FundamentalGroupoid.mk x :=
  letI := A.simplyConnected_chart i
  FundamentalGroupoid.fromPath (.mk (PathConnectedSpace.somePath b (A.center i).val)) ≫
    FundamentalGroupoid.fromPath (.mk
      ((PathConnectedSpace.somePath (A.center i) ⟨x, hx⟩).map continuous_subtypeVal))

omit [PathConnectedSpace X] in
theorem cover_eq_univ : (⋃ i, A.chart i) = univ :=
  eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨A.index x, A.mem_chart_index x⟩

theorem chartRoute_comp (i : ι) {x y : X} (hx : x ∈ A.chart i) (hy : y ∈ A.chart i)
    (γ : Path x y) (hγ : range γ ⊆ A.chart i) :
    A.chartRoute b i hx ≫ FundamentalGroupoid.fromPath (.mk γ) = A.chartRoute b i hy := by
  let _ := A.simplyConnected_chart i
  let p : Path (⟨x, hx⟩ : A.chart i) ⟨y, hy⟩ :=
    { toFun := fun t ↦ ⟨γ t, hγ (mem_range_self t)⟩
      continuous_toFun := γ.continuous.subtype_mk _
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  have hp : p.map continuous_subtypeVal = γ := Path.ext (funext (fun _ ↦ rfl))
  let F := FundamentalGroupoid.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(A.chart i, X))
  let s (z : A.chart i) : FundamentalGroupoid.mk (A.center i) ⟶ FundamentalGroupoid.mk z :=
    FundamentalGroupoid.fromPath (.mk (PathConnectedSpace.somePath (A.center i) z))
  let f := FundamentalGroupoid.fromPath (.mk p)
  have he : s ⟨x, hx⟩ ≫ f = s ⟨y, hy⟩ :=
    Subsingleton.elim (α := Path.Homotopic.Quotient (A.center i) ⟨y, hy⟩) _ _
  have h := congrArg F.map he
  rw [F.map_comp] at h
  have hmap : F.map f = FundamentalGroupoid.fromPath (.mk γ) :=
    congrArg (fun p' ↦ FundamentalGroupoid.fromPath (.mk p')) hp
  rw [hmap] at h
  unfold chartRoute
  rw [Category.assoc]
  exact congrArg (fun f' ↦
    FundamentalGroupoid.fromPath (.mk (PathConnectedSpace.somePath b (A.center i).val)) ≫ f') h

/-- Difference of the two paths specifying the chart coordinates on an overlap. -/
noncomputable def transitionAt (i j : ι) {x : X} (hx : x ∈ A.chart i ∩ A.chart j) :
    FundamentalGroup X b :=
  End.of (A.chartRoute b i hx.1 ≫ Groupoid.inv (A.chartRoute b j hx.2))

/-- Transition between charts, extended by the identity off the overlap. -/
noncomputable def transition (i j : ι) (x : X) : FundamentalGroup X b := by
  classical
  exact if h : x ∈ A.chart i ∩ A.chart j then A.transitionAt b i j h else 1

theorem transition_of_mem (i j : ι) {x : X} (hx : x ∈ A.chart i ∩ A.chart j) :
    A.transition b i j x = A.transitionAt b i j hx := by
  simp only [transition, hx, ↓reduceDIte]

theorem transitionAt_eq_of_joinedIn (i j : ι) {x y : X}
    (h : JoinedIn (A.chart i ∩ A.chart j) x y) :
    A.transitionAt b i j h.source_mem = A.transitionAt b i j h.target_mem := by
  obtain ⟨γ, hγ⟩ := h
  have hi := A.chartRoute_comp b i
    (show x ∈ A.chart i from γ.source ▸ (hγ 0).1)
    (show y ∈ A.chart i from γ.target ▸ (hγ 1).1) γ
    (fun _ ⟨t, ht⟩ ↦ ht ▸ (hγ t).1)
  have hj := A.chartRoute_comp b j
    (show x ∈ A.chart j from γ.source ▸ (hγ 0).2)
    (show y ∈ A.chart j from γ.target ▸ (hγ 1).2) γ
    (fun _ ⟨t, ht⟩ ↦ ht ▸ (hγ t).2)
  unfold transitionAt
  rw [← hi, ← hj]
  simp only [Groupoid.inv_eq_inv, IsIso.inv_comp, Category.assoc, IsIso.hom_inv_id_assoc]

/-- Chart coordinates for the universal cover are discrete transition data with fiber the
fundamental group. -/
noncomputable def transitionSystem [LocallyPathConnectedSpace X] :
    DiscreteTransitionSystem X ι (FundamentalGroup X b) where
  chart := A.chart
  open_chart := A.open_chart
  index := A.index
  mem_chart_index := A.mem_chart_index
  transition := A.transition b
  transition_self i x hx := by
    rw [A.transition_of_mem b i i ⟨hx, hx⟩]
    change End.of (A.chartRoute b i hx ≫ Groupoid.inv (A.chartRoute b i hx)) = _
    rw [Groupoid.comp_inv]
    rfl
  continuousOn_transition i j x hx := by
    apply ContinuousAt.continuousWithinAt
    refine (continuousAt_const (y := A.transition b i j x)).congr_of_eventuallyEq ?_
    filter_upwards [((A.open_chart i).inter (A.open_chart j)).pathComponentIn x
      |>.mem_nhds (mem_pathComponentIn_self hx)] with y hy
    rw [A.transition_of_mem b i j hy.target_mem, A.transition_of_mem b i j hx]
    exact (A.transitionAt_eq_of_joinedIn b i j hy).symm
  transition_comp i j k x hx := by
    rw [A.transition_of_mem b j k ⟨hx.1.2, hx.2⟩, A.transition_of_mem b i j hx.1,
      A.transition_of_mem b i k ⟨hx.1.1, hx.2⟩]
    apply End.ext
    change (A.chartRoute b i hx.1.1 ≫ Groupoid.inv (A.chartRoute b j hx.1.2)) ≫
      A.chartRoute b j hx.1.2 ≫ Groupoid.inv (A.chartRoute b k hx.2) =
      A.chartRoute b i hx.1.1 ≫ Groupoid.inv (A.chartRoute b k hx.2)
    simp only [Groupoid.inv_eq_inv, Category.assoc, IsIso.inv_hom_id_assoc]

/-- Route in the preferred chart, used to write the actual path transport. -/
noncomputable def route (x : X) : FundamentalGroupoid.mk b ⟶ FundamentalGroupoid.mk x :=
  A.chartRoute b (A.index x) (A.mem_chart_index x)

/-- Express composition along a path in the preferred coordinates at the two endpoints. -/
noncomputable def pathHolonomy : FundamentalGroupoid X ⥤ SingleObj (FundamentalGroup X b) where
  obj _ := SingleObj.star _
  map {x y} γ := End.of (A.route b x.as ≫ γ ≫ Groupoid.inv (A.route b y.as))
  map_id x := by
    change End.of (A.route b x.as ≫ 𝟙 x ≫ Groupoid.inv (A.route b x.as)) = _
    rw [Category.id_comp, Groupoid.comp_inv]
    rfl
  map_comp {x y z} f g := by
    apply End.ext
    change A.route b x.as ≫ (f ≫ g) ≫ Groupoid.inv (A.route b z.as) =
      (A.route b x.as ≫ f ≫ Groupoid.inv (A.route b y.as)) ≫
        A.route b y.as ≫ g ≫ Groupoid.inv (A.route b z.as)
    simp only [Groupoid.inv_eq_inv, Category.assoc, IsIso.inv_hom_id_assoc]

variable [LocallyPathConnectedSpace X]

theorem holonomy_eq_pathHolonomy : (A.transitionSystem b).holonomy = A.pathHolonomy b := by
  apply fundamentalGroupoid_functor_ext_of_openCover A.chart A.open_chart A.cover_eq_univ
  intro i x y γ hγ
  let T := A.transitionSystem b
  let f := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)
  change (T.holonomy.map f : FundamentalGroup X b) = _
  rw [T.holonomy_of_range_subset_chart γ i hγ]
  have hx : x ∈ A.chart i := hγ ⟨0, γ.source⟩
  have hy : y ∈ A.chart i := hγ ⟨1, γ.target⟩
  change A.transition b i (A.index y) y * A.transition b (A.index x) i x = _
  rw [A.transition_of_mem b i (A.index y) ⟨hy, A.mem_chart_index y⟩,
    A.transition_of_mem b (A.index x) i ⟨A.mem_chart_index x, hx⟩]
  have h := A.chartRoute_comp b i hx hy γ hγ
  apply End.ext
  change (A.route b x ≫ Groupoid.inv (A.chartRoute b i hx)) ≫
    A.chartRoute b i hy ≫ Groupoid.inv (A.route b y) =
    A.route b x ≫ f ≫ Groupoid.inv (A.route b y)
  rw [← h]
  simp only [Groupoid.inv_eq_inv, Category.assoc, IsIso.inv_hom_id_assoc, f]

/-- The total space of the cover associated to the atlas. -/
noncomputable abbrev TotalSpace := (A.transitionSystem b).bundle.TotalSpace

/-- Its covering projection. -/
noncomputable abbrev proj : A.TotalSpace b → X := (A.transitionSystem b).bundle.proj

include A in
theorem isCoveringMap_proj : IsCoveringMap (A.proj b) :=
  (A.transitionSystem b).isCoveringMap_bundle

/-- Path transport is composition in the fundamental groupoid, in endpoint coordinates. -/
theorem transport_eq_pathHolonomy_mul {x y : X} (q : Path.Homotopic.Quotient x y)
    (g : FundamentalGroup X b) :
    (A.transitionSystem b).transport q g =
      let a : FundamentalGroup X b := (A.pathHolonomy b).map (FundamentalGroupoid.fromPath q)
      a * g := by
  rw [(A.transitionSystem b).transport_eq_mul]
  have h := congrArg (fun F : FundamentalGroupoid X ⥤ SingleObj (FundamentalGroup X b) ↦
    (F.map (FundamentalGroupoid.fromPath q) : FundamentalGroup X b)) (A.holonomy_eq_pathHolonomy b)
  exact congrArg (fun k ↦ k * g) h

include A in
/-- The covering obtained from the path coordinates is path connected. -/
theorem pathConnectedSpace_totalSpace : PathConnectedSpace (A.TotalSpace b) where
  nonempty := ⟨⟨b, (1 : FundamentalGroup X b)⟩⟩
  joined e d := by
    let T := A.transitionSystem b
    let x := A.proj b e
    let y := A.proj b d
    let e' : A.proj b ⁻¹' {x} := ⟨e, rfl⟩
    let d' : A.proj b ⁻¹' {y} := ⟨d, rfl⟩
    let g := T.fiberEquiv x e'
    let h := T.fiberEquiv y d'
    let f : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y :=
      Groupoid.inv (A.route b x) ≫ (h * g⁻¹).asHom ≫ A.route b y
    have hF : ((A.pathHolonomy b).map f : FundamentalGroup X b) = h * g⁻¹ := by
      apply End.ext
      change A.route b x ≫
        (Groupoid.inv (A.route b x) ≫ (h * g⁻¹).asHom ≫ A.route b y) ≫
          Groupoid.inv (A.route b y) = (h * g⁻¹).asHom
      simp only [Groupoid.inv_eq_inv, End.mul_asHom, Category.assoc, IsIso.hom_inv_id,
          Category.comp_id, IsIso.hom_inv_id_assoc]
    have ht := A.transport_eq_pathHolonomy_mul b (show Path.Homotopic.Quotient x y from f) g
    rw [hF, mul_assoc, inv_mul_cancel, mul_one] at ht
    let hp := A.isCoveringMap_proj b
    have hm : hp.monodromy f e' = d' := by
      apply (T.fiberEquiv y).injective
      change T.fiberEquiv y (hp.monodromy f ((T.fiberEquiv x).symm (T.fiberEquiv x e'))) =
        T.fiberEquiv y d' at ht
      simpa only [Equiv.symm_apply_apply] using ht
    exact ⟨(hp.liftPathQuotient f e').out.cast rfl (congrArg Subtype.val hm).symm⟩

include A in
/-- The covering obtained by this construction is simply connected. -/
theorem simplyConnectedSpace_totalSpace : SimplyConnectedSpace (A.TotalSpace b) := by
  refine (simply_connected_iff_loops_nullhomotopic).mpr ⟨A.pathConnectedSpace_totalSpace b, ?_⟩
  intro e γ
  let T := A.transitionSystem b
  let hp := A.isCoveringMap_proj b
  let x := A.proj b e
  let γ' : Path x x := γ.map hp.continuous
  let f := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ')
  let e' : A.proj b ⁻¹' {x} := ⟨e, rfl⟩
  let g := T.fiberEquiv x e'
  have hmono : hp.monodromy (.mk γ') e' = e' := hp.monodromy_map (.mk γ)
  have ht : T.transport (.mk γ') g = g := by
    simpa only [DiscreteTransitionSystem.transport, g, Equiv.symm_apply_apply]
      using congrArg (T.fiberEquiv x) hmono
  rw [A.transport_eq_pathHolonomy_mul b] at ht
  let k : FundamentalGroup X b := (A.pathHolonomy b).map f
  change k * g = g at ht
  have hh : k = 1 := mul_right_cancel (ht.trans (one_mul g).symm)
  have hloop : A.route b x ≫ f ≫ Groupoid.inv (A.route b x) = 𝟙 _ :=
    congrArg End.asHom hh
  have heq : f = 𝟙 _ := by
    apply (cancel_epi (A.route b x)).mp
    apply (cancel_mono (Groupoid.inv (A.route b x))).mp
    rw [Category.assoc, hloop, Category.comp_id, Groupoid.comp_inv]
  have hbase : γ'.Homotopic (Path.refl x) := Quotient.exact heq
  exact (hp.homotopicRel_iff_comp (S := ({0, 1} : Set I))
    ⟨0, Or.inl rfl, γ.source⟩).mpr hbase

include A in
/-- For an aspherical base, the universal cover has trivial higher homotopy groups. -/
theorem asphericalSpace_totalSpace [AsphericalSpace X] : AsphericalSpace (A.TotalSpace b) :=
  asphericalSpace_of_isCoveringMap (A.isCoveringMap_proj b)

end SimplyConnectedAtlas

/-- A simply connected covering projection with the fundamental group of the base
acting freely and transitively on the fibers. -/
structure RegularUniversalCover {X : Type u} [TopologicalSpace X] (b : X) where
  /-- The total space of the covering. -/
  TotalSpace : Type u
  /-- The topology of the total space. -/
  [topology : TopologicalSpace TotalSpace]
  /-- The action of the original fundamental group on the fibers. -/
  [deckAction : MulAction (FundamentalGroup X b) TotalSpace]
  /-- The covering projection to the base. -/
  proj : TotalSpace → X
  isQuotientCoveringMap : IsQuotientCoveringMap proj (FundamentalGroup X b)
  simplyConnectedSpace : SimplyConnectedSpace TotalSpace

attribute [instance] RegularUniversalCover.topology RegularUniversalCover.deckAction

/-- The total space of the regular universal cover of an aspherical space is aspherical. -/
theorem RegularUniversalCover.asphericalSpace {X : Type u} [TopologicalSpace X] {b : X}
    [AsphericalSpace X] (D : RegularUniversalCover b) : AsphericalSpace D.TotalSpace :=
  asphericalSpace_of_isCoveringMap D.isQuotientCoveringMap.isCoveringMap

/-- A regular universal cover of an aspherical space has a single path component and
trivial homotopy groups in every positive degree. -/
theorem RegularUniversalCover.subsingleton_homotopyGroup {X : Type u} [TopologicalSpace X]
    {b : X} [AsphericalSpace X] (D : RegularUniversalCover b) (e : D.TotalSpace) (n : ℕ) :
    Subsingleton (HomotopyGroup.Pi n D.TotalSpace e) := by
  let _ := D.simplyConnectedSpace
  match n with
  | 0 => exact (HomotopyGroup.pi0EquivZerothHomotopy (x := e)).injective.subsingleton
  | 1 => exact (HomotopyGroup.pi1EquivFundamentalGroup (x := e)).injective.subsingleton
  | n + 2 => exact D.asphericalSpace.out e (n + 2) (by omega)

/-- Construct the regular universal cover from a simply connected atlas. -/
noncomputable def SimplyConnectedAtlas.regularUniversalCover {X ι : Type u} [TopologicalSpace X]
    [LocallyPathConnectedSpace X] [PathConnectedSpace X] (A : SimplyConnectedAtlas X ι)
    (b : X) : RegularUniversalCover b := by
  let _ : TopologicalSpace (FundamentalGroup X b) := ⊥
  let _ : DiscreteTopology (FundamentalGroup X b) := ⟨rfl⟩
  exact
    { TotalSpace := A.TotalSpace b
      topology := inferInstanceAs (TopologicalSpace (A.TotalSpace b))
      deckAction := (A.transitionSystem b).deckAction
      proj := A.proj b
      isQuotientCoveringMap := (A.transitionSystem b).isQuotientCoveringMap_bundle
      simplyConnectedSpace := A.simplyConnectedSpace_totalSpace b }

/-- The principal open sets form a simply connected atlas for a finite T₀ space. -/
noncomputable def SimplyConnectedAtlas.ofFiniteT0 (X : Type u) [TopologicalSpace X] [Finite X]
    [T0Space X] : SimplyConnectedAtlas X X := by
  let _ := specializationOrder X
  let _ := FiniteT0.isUpperSet_specializationOrder X
  exact
    { chart := Ici
      open_chart := fun i ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici i)
      simplyConnected_chart := fun i ↦ by
        let _ := contractibleSpace_Ici i
        infer_instance
      index := id
      mem_chart_index := fun x ↦ (show x ≤ x from le_rfl) }

/-- Every path-connected finite T₀ space has a regular universal cover. -/
noncomputable def regularUniversalCoverOfFiniteT0 {X : Type u} [TopologicalSpace X] [Finite X]
    [T0Space X] [PathConnectedSpace X] (b : X) : RegularUniversalCover b :=
  (SimplyConnectedAtlas.ofFiniteT0 X).regularUniversalCover b

end TopologyByExample.FinitePoset

end

end _Consolidated_004

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.Acyclicity
section _Consolidated_005

/-!
# Acyclicity of simply connected aspherical spaces

Trivial cubical homotopy groups give boundary extensions on standard
simplices. The resulting coherent cone contracts the augmented singular
chain complex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The simplex boundary-extension property holds in a simply connected
aspherical space. -/
theorem simplexBoundaryExtension_of_simplyConnected_aspherical
    [SimplyConnectedSpace X] (h : AsphericalSpace X) : SimplexBoundaryExtension X := by
  apply SimplexGeometry.simplexBoundaryExtension_of_subsingleton_homotopyGroup
  intro x n hn
  cases n with
  | zero => exact False.elim (Nat.not_lt_zero _ hn)
  | succ n =>
    cases n with
    | zero => exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).injective.subsingleton
    | succ n => exact h.out x (n + 2) (by omega)

/-- A simply connected aspherical space has no positive-degree singular homology. -/
theorem singularHomology_isZero_succ_of_simplyConnected_aspherical
    [SimplyConnectedSpace X] (h : AsphericalSpace X) (R : Type) [CommRing R] (n : ℕ) :
    CategoryTheory.Limits.IsZero (SingularHomology R X (n + 1)) :=
  singularHomology_isZero_succ_of_simplexBoundaryExtension R
    (simplexBoundaryExtension_of_simplyConnected_aspherical h)
    (Classical.choice (inferInstance : Nonempty X)) n

/-- Every simply connected aspherical space is acyclic. -/
theorem acyclic_of_simplyConnected_aspherical
    [SimplyConnectedSpace X] (h : AsphericalSpace X) : AcyclicSpace X := by
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
  exact ModuleCat.isZero_iff_subsingleton.mp
    (singularHomology_isZero_succ_of_simplyConnected_aspherical h ℤ k)

/-- A clopen subspace of an aspherical space is aspherical. -/
theorem asphericalSpace_of_isClopen {S : Set X} (hS : IsClopen S) (h : AsphericalSpace X) :
    AsphericalSpace S := by
  refine ⟨fun s n hn ↦ ⟨?_⟩⟩
  intro a b
  obtain ⟨p, rfl⟩ := Quotient.exists_rep a
  obtain ⟨q, rfl⟩ := Quotient.exists_rep b
  let i : C(S, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let r := FiniteT0.clopenRetraction hS s
  let p' : GenLoop (Fin n) X s.val := ⟨i.comp p.val, fun t ht ↦ congrArg i (p.property t ht)⟩
  let q' : GenLoop (Fin n) X s.val := ⟨i.comp q.val, fun t ht ↦ congrArg i (q.property t ht)⟩
  obtain ⟨H⟩ := Quotient.exact
    ((h.out s.val n hn).elim (Quotient.mk _ p') (Quotient.mk _ q'))
  apply Quotient.sound
  have hp : r.comp p'.val = p.val := by
    apply ContinuousMap.ext
    intro t
    change r (p t).val = p t
    exact FiniteT0.clopenRetraction_apply_subtype hS s _
  have hq : r.comp q'.val = q.val := by
    apply ContinuousMap.ext
    intro t
    change r (q t).val = q t
    exact FiniteT0.clopenRetraction_apply_subtype hS s _
  exact ⟨(H.compContinuousMap r).cast hp hq⟩

assert_standard_axioms acyclic_of_simplyConnected_aspherical
assert_standard_axioms asphericalSpace_of_isClopen

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.BouquetHomology
section _Consolidated_006

/-!
# Homology comparison with a bouquet of circles

The regular universal cover of an aspherical finite space is acyclic.
Comparing its deck-group resolution with the Cayley-tree resolution gives
the homology of a bouquet on any free basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory CategoryTheory.Limits Topology

namespace TopologyByExample.FinitePoset

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The universal cover and the Cayley-tree cover compute the same singular
homology after identifying their deck groups by the free basis. -/
def singularHomologyIsoBouquet {ι : Type u} [Finite X] [T0Space X] [PathConnectedSpace X]
    [h : AsphericalSpace X] (x : X) (e : FreeGroup ι ≃* FundamentalGroup X x)
    (R : Type) [CommRing R] [IsNoetherianRing R] (n : ℕ) :
    SingularHomology R X n ≅ SingularHomology R (Bouquet ι) n := by
  let D := regularUniversalCoverOfFiniteT0 x
  let : SimplyConnectedSpace D.TotalSpace := D.simplyConnectedSpace
  let : ContractibleSpace (CayleyTree ι) := CayleyTree.contractibleSpace
  let : SimplyConnectedSpace (CayleyTree ι) := CWComplexes.contractible_simplyConnected
  let : MulAction (FundamentalGroup X x) (CayleyTree ι) :=
    MulAction.compHom _ e.symm.toMonoidHom
  let hp : IsQuotientCoveringMap (CayleyTree.proj (ι := ι)) (FundamentalGroup X x) :=
    isQuotientCoveringMap_compMulEquiv CayleyTree.isQuotientCoveringMap_proj e.symm
  exact singularHomologyIsoOfAcyclicRegularCovers D.isQuotientCoveringMap hp R
    (singularHomology_isZero_succ_of_simplyConnected_aspherical D.asphericalSpace R)
    (fun k ↦ ModuleCat.isZero_iff_subsingleton.mpr
      (contractible_singularHomology_subsingleton R (Nat.succ_pos k))) n

/-- Component homology is computed by a bouquet on a free basis at a point
of the component. -/
def singularHomologyIsoBouquetPathComponent {ι : Type u}
    [Finite X] [T0Space X] [LocallyPathConnectedSpace X] [h : AsphericalSpace X]
    (x : X) (e : FreeGroup ι ≃* FundamentalGroup X x)
    (R : Type) [CommRing R] [IsNoetherianRing R] (n : ℕ) :
    SingularHomology R (pathComponent x) n ≅ SingularHomology R (Bouquet ι) n := by
  let : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  let : AsphericalSpace (pathComponent x) := asphericalSpace_of_isClopen
    (IsClopen.pathComponent x) h
  exact singularHomologyIsoBouquet ⟨x, mem_pathComponent_self x⟩
    (e.trans (FiniteT0.pathComponentFundamentalGroupEquiv x).symm) R n

private theorem bouquet_free_integralHomology (ι : Type u) (n : ℕ) :
    Module.Free ℤ (SingularHomology ℤ (Bouquet ι) n) := by
  match n with
  | 0 => exact Module.Free.of_equiv (CWComplexes.pathConnectedSingularHomologyZeroEquiv
      (X := Bouquet ι) ℤ).symm
  | 1 => exact Module.Free.of_equiv (Bouquet.singularHomologyOneIntEquiv (ι := ι)).symm
  | n + 2 =>
    have := Bouquet.singularHomology_ge_two_subsingleton ℤ (ι := ι) (n := n + 2) (by omega)
    exact Module.Free.of_subsingleton _ _

/-- In an aspherical finite space with free fundamental groups, integral
homology is free and integral and rational homology vanish above degree one. -/
theorem homology_of_aspherical_free [Finite X] [T0Space X] [AsphericalSpace X]
    (free : ∀ x : X, IsFreeGroup (FundamentalGroup X x)) :
    (∀ n, Module.Free ℤ (SingularHomology ℤ X n)) ∧
      (∀ n, 2 ≤ n →
        Subsingleton (SingularHomology ℤ X n) ∧ Subsingleton (SingularHomology ℚ X n)) := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  have hV (R : Type) [CommRing R] [IsNoetherianRing R] (n : ℕ) (hn : 2 ≤ n) :
      Subsingleton (SingularHomology R X n) := by
    apply FiniteT0.singularHomology_subsingleton_of_pathComponent
    intro x
    let : IsFreeGroup (FundamentalGroup X x) := free x
    let e := singularHomologyIsoBouquetPathComponent x (IsFreeGroup.mulEquiv _) R n
    have := Bouquet.singularHomology_ge_two_subsingleton R
      (ι := IsFreeGroup.Generators (FundamentalGroup X x)) (n := n) hn
    exact e.toLinearEquiv.toEquiv.subsingleton
  refine ⟨fun n ↦ FiniteT0.singularHomology_free_of_pathComponent ℤ n (fun x ↦ ?_),
    fun n hn ↦ ⟨hV ℤ n hn, hV ℚ n hn⟩⟩
  let : IsFreeGroup (FundamentalGroup X x) := free x
  let e := singularHomologyIsoBouquetPathComponent x (IsFreeGroup.mulEquiv _) ℤ n
  have := bouquet_free_integralHomology (IsFreeGroup.Generators (FundamentalGroup X x)) n
  exact Module.Free.of_equiv e.toLinearEquiv.symm

/-- The graph homology comparison holds for finite T₀ aspherical spaces. -/
theorem asphericalFreeComparison : AsphericalFreeComparison.{u} := by
  intro X _ _ _ hA free
  let : AsphericalSpace X := hA
  have hH := homology_of_aspherical_free free
  refine ⟨hH.1, hH.2, fun hc x ↦ ?_⟩
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let : PathPreconnectedSpace X := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr hc
  let : Nonempty X := ⟨x⟩
  let : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  let : IsFreeGroup (FundamentalGroup X x) := free x
  let : Finite (IsFreeGroup.Generators (FundamentalGroup X x)) :=
    FiniteT0.finite_freeFundamentalGroupGenerators x
  let e := singularHomologyIsoBouquet x (IsFreeGroup.mulEquiv _) ℚ 1
  exact ⟨inferInstance, e.toLinearEquiv.finrank_eq.trans (Bouquet.finrank_singularHomologyOneRat _)⟩

assert_standard_axioms asphericalFreeComparison

end TopologyByExample.FinitePoset

end

end _Consolidated_006

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.TorusCover
section _Consolidated_007

/-!
# A regular covering of the product of circles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory CategoryTheory.Limits Set Topology

namespace TopologyByExample

namespace IsQuotientCoveringMap

variable {I : Type*} {G E X : I → Type*} [Finite I]
  [∀ i, Group (G i)] [∀ i, TopologicalSpace (E i)] [∀ i, TopologicalSpace (X i)]
  [∀ i, MulAction (G i) (E i)] {p : ∀ i, E i → X i}

/-- A finite product of regular coverings is a regular covering for the product deck action. -/
theorem piMap (h : ∀ i, IsQuotientCoveringMap (p i) (G i)) :
    IsQuotientCoveringMap (Pi.map p) (∀ i, G i) := by
  refine ⟨(IsOpenQuotientMap.piMap fun i ↦ (h i).isOpenQuotientMap).isQuotientMap,
    ⟨fun g ↦ continuous_pi fun i ↦ ((h i).continuous_const_smul (g i)).comp
      (continuous_apply i)⟩, ?_, ?_⟩
  · intro x y
    constructor
    · intro heq
      have hi (i : I) : ∃ g : G i, g • y i = x i :=
        (h i).apply_eq_iff_mem_orbit.mp (congrFun heq i)
      choose g hg using hi
      exact ⟨g, funext hg⟩
    · rintro ⟨g, rfl⟩
      funext i
      exact (h i).map_smul (g i)
  · intro x
    choose U hU hdisj using fun i ↦ (h i).disjoint (x i)
    refine ⟨univ.pi U, set_pi_mem_nhds finite_univ (fun i _ ↦ hU i), ?_⟩
    rintro g ⟨z, ⟨y, hy, rfl⟩, hz⟩
    funext i
    exact hdisj i (g i) ⟨_, ⟨y i, hy i (mem_univ i), rfl⟩, hz i (mem_univ i)⟩

end IsQuotientCoveringMap

namespace FiniteT0

private def circlePiSucc (r : ℕ) :
    (Fin (r + 1) → Circle) ≃ₜ Circle × (Fin r → Circle) where
  toFun f := (f 0, fun i ↦ f i.succ)
  invFun z := Fin.cons z.1 z.2
  left_inv f := by
    funext i
    refine Fin.cases ?_ (fun j ↦ ?_) i <;> simp
  right_inv z := by
    ext
    · simp only [Fin.cons_zero]
    · simp only [Fin.cons_succ]
  continuous_toFun :=
    (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
  continuous_invFun := continuous_pi fun i ↦ by
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · simpa only [Fin.cons_zero] using continuous_fst
    · simpa only [Fin.cons_succ, Function.comp_def] using
      (continuous_apply j).comp (continuous_snd : Continuous (Prod.snd : Circle × _ → _))

private def circlePiHomeomorph : (r : ℕ) → (Fin r → Circle) ≃ₜ ProductOfCircles r
  | 0 =>
    { toFun := fun _ ↦ ()
      invFun := fun _ i ↦ Fin.elim0 i
      left_inv := fun _ ↦ Subsingleton.elim _ _
      right_inv := fun x ↦ by cases x; rfl }
  | r + 1 => (circlePiSucc r).trans ((Homeomorph.refl Circle).prodCongr (circlePiHomeomorph r))

private abbrev CircleDeck := Multiplicative (AddSubgroup.zmultiples (2 * Real.pi))

private def circlePiCover (r : ℕ) : (Fin r → ℝ) → ProductOfCircles r :=
  circlePiHomeomorph r ∘ Pi.map fun _ ↦ Circle.exp

private theorem circlePiCover_regular (r : ℕ) :
    IsQuotientCoveringMap (circlePiCover r) (Fin r → CircleDeck) :=
  (IsQuotientCoveringMap.piMap fun _ ↦
    Circle.isAddQuotientCoveringMap_exp.toMultiplicative _).homeomorph_comp (circlePiHomeomorph r)

private def circleDeckInt : AddSubgroup.zmultiples (2 * Real.pi) ≃+ ℤ :=
  AddSubgroup.zmultiplesEquivInt (by positivity)

private def latticeDeckEquiv (r : ℕ) :
    Multiplicative (Fin r → ℤ) ≃* (Fin r → CircleDeck) where
  toFun f i := Multiplicative.ofAdd (circleDeckInt.symm (f.toAdd i))
  invFun f := Multiplicative.ofAdd fun i ↦
    circleDeckInt ((f i).toAdd)
  left_inv f := by
    apply Multiplicative.ofAdd.injective
    funext i
    exact AddEquiv.apply_symm_apply _ _
  right_inv f := by
    funext i
    exact congrArg Multiplicative.ofAdd (AddEquiv.symm_apply_apply _ _)
  map_mul' f g := by
    funext i
    apply Multiplicative.toAdd.injective
    exact circleDeckInt.symm.map_add (f.toAdd i) (g.toAdd i)


universe u

private abbrev Lattice (r : ℕ) := ULift.{u} (Multiplicative (Fin r → ℤ))

@[instance_reducible] private def torusDeckAction (r : ℕ) :
    MulAction (ULift.{u} (Multiplicative (Fin r → ℤ))) (ULift.{u} (Fin r → ℝ)) where
  smul g x := ULift.up (latticeDeckEquiv r g.down • x.down)
  one_smul x := ULift.ext (show latticeDeckEquiv r 1 • x.down = x.down by simp)
  mul_smul g h x := ULift.ext (show latticeDeckEquiv r (g.down * h.down) • x.down =
    latticeDeckEquiv r g.down • (latticeDeckEquiv r h.down • x.down) by simp [mul_smul])

private def torusCover (r : ℕ) (x : ULift.{u} (Fin r → ℝ)) :
    ULift.{u} (ProductOfCircles r) :=
  ULift.up (circlePiCover r x.down)

private theorem torusCover_regular (r : ℕ) :
    letI := torusDeckAction.{u} r
    IsQuotientCoveringMap (torusCover.{u} r) (Lattice.{u} r) := by
  let := torusDeckAction.{u} r
  let down : ULift.{u} (Fin r → ℝ) ≃ₜ (Fin r → ℝ) := Homeomorph.ulift
  let up : ProductOfCircles r ≃ₜ ULift.{u} (ProductOfCircles r) := Homeomorph.ulift.symm
  let e : Lattice.{u} r ≃* (Fin r → CircleDeck) := MulEquiv.ulift.trans (latticeDeckEquiv r)
  let h := circlePiCover_regular r
  refine ⟨up.isQuotientMap.comp (h.toIsQuotientMap.comp down.isQuotientMap),
    ⟨fun g ↦ down.symm.continuous.comp ((h.continuous_const_smul (e g)).comp down.continuous)⟩,
    ?_, ?_⟩
  · intro x y
    change up (circlePiCover r x.down) = up (circlePiCover r y.down) ↔ _
    rw [up.injective.eq_iff, h.apply_eq_iff_mem_orbit]
    constructor
    · rintro ⟨g, hg⟩
      refine ⟨e.symm g, ULift.ext ?_⟩
      change e (e.symm g) • y.down = x.down
      rwa [e.apply_symm_apply]
    · rintro ⟨g, hg⟩
      exact ⟨e g, congrArg ULift.down hg⟩
  · intro x
    obtain ⟨U, hU, hdisj⟩ := h.disjoint x.down
    refine ⟨down ⁻¹' U, down.continuous.continuousAt.preimage_mem_nhds hU, ?_⟩
    rintro g ⟨z, ⟨y, hy, rfl⟩, hz⟩
    apply e.injective
    rw [map_one]
    exact hdisj (e g) ⟨_, ⟨y.down, hy, rfl⟩, hz⟩

/-- An acyclic regular cover whose deck group is a lattice times a finite group gives the
same rational homology as the product of circles indexed by the lattice rank. -/
def singularHomologyIsoProductOfCirclesOfFiniteDeckFactor {E X G F : Type u}
    [TopologicalSpace E] [TopologicalSpace X] [Group G] [Group F] [Finite F]
    [MulAction G E] [PathConnectedSpace E] {p : E → X} (hp : IsQuotientCoveringMap p G)
    (hacyclic : ∀ n, IsZero (SingularHomology ℚ E (n + 1))) (r : ℕ)
    (e : G ≃* (ULift.{u} (Multiplicative (Fin r → ℤ)) × F)) (n : ℕ) :
    SingularHomology ℚ X n ≅ SingularHomology ℚ (ULift.{u} (ProductOfCircles r)) n := by
  letI := MulAction.compHom E e.symm.toMonoidHom
  let hX := isQuotientCoveringMap_compMulEquiv hp e.symm
  letI := torusDeckAction.{u} r
  let hT := torusCover_regular.{u} r
  letI := hX.toContinuousConstSMul
  letI := hT.toContinuousConstSMul
  letI : ContractibleSpace (ULift.{u} (Fin r → ℝ)) := Homeomorph.ulift.contractibleSpace
  have hA : ∀ m, IsZero (SingularHomology ℚ (ULift.{u} (Fin r → ℝ)) (m + 1)) := by
    intro m
    exact ModuleCat.isZero_of_iff_subsingleton.mpr
      (contractible_singularHomology_subsingleton ℚ (Nat.succ_pos m))
  let P := deckResolution hT ℚ hA
  exact singularHomologyIsoCoinvariantsOfCover hX ℚ hacyclic
    (inflateRationalResolution (F := F) P) n ≪≫
      inflateRationalResolutionHomologyIso (F := F) P n ≪≫
        (singularHomologyIsoCoinvariantsOfCover hT ℚ hA P n).symm


/-- A path-connected finite aspherical T₀ space with abelian fundamental group has the rational
homology of a product of circles. The rank is zero if the fundamental group is trivial. -/
theorem exists_rationalHomologyEquiv_productOfCircles {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    [AsphericalSpace X] [AbelianFundamentalGroupSpace X] (x : X) :
    ∃ r : ℕ, (Subsingleton (FundamentalGroup X x) → r = 0) ∧
      ∀ n, Nonempty (SingularHomology ℚ X n ≃ₗ[ℚ]
        SingularHomology ℚ (ProductOfCircles r) n) := by
  obtain ⟨r, F, _, _, ⟨e⟩⟩ := exists_fundamentalGroup_mulEquiv_prod_integer_finite x
  let e' : FundamentalGroup X x ≃* (ULift.{u} (Multiplicative (Fin r → ℤ)) × F) := e
  let D := FinitePoset.regularUniversalCoverOfFiniteT0 x
  let : SimplyConnectedSpace D.TotalSpace := D.simplyConnectedSpace
  refine ⟨r, ?_, fun n ↦ ?_⟩
  · intro h
    by_contra hr
    let i : Fin r := ⟨0, Nat.pos_of_ne_zero hr⟩
    let a : ULift.{u} (Multiplicative (Fin r → ℤ)) × F :=
      (ULift.up (Multiplicative.ofAdd (fun _ ↦ 0)), 1)
    let b : ULift.{u} (Multiplicative (Fin r → ℤ)) × F :=
      (ULift.up (Multiplicative.ofAdd (fun _ ↦ 1)), 1)
    have heq : a = b := e'.symm.injective (Subsingleton.elim _ _)
    exact zero_ne_one (congrArg (fun z : ULift.{u} (Multiplicative (Fin r → ℤ)) × F ↦
      z.1.down.toAdd i) heq)
  · let eH := singularHomologyIsoProductOfCirclesOfFiniteDeckFactor D.isQuotientCoveringMap
      (singularHomology_isZero_succ_of_simplyConnected_aspherical D.asphericalSpace ℚ) r e' n
    exact ⟨eH.toLinearEquiv.trans (singularHomologyULiftEquiv ℚ (ProductOfCircles r) n).symm⟩

end FiniteT0

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.TorusComparison
section _Consolidated_008

/-!
# The finite aspherical abelian comparison

Apply the connected torus comparison to the clopen path components and
sum their rational Betti numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FiniteT0

variable {X : Type*} [TopologicalSpace X]

private theorem abelianFundamentalGroup_pathComponent [LocallyPathConnectedSpace X]
    [h : AbelianFundamentalGroupSpace X] (x : X) :
    AbelianFundamentalGroupSpace (pathComponent x) := by
  let : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  refine ⟨fun y a b ↦ ?_⟩
  let z : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  let e := (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected y z).trans
    (pathComponentFundamentalGroupEquiv x)
  apply e.injective
  simpa only [map_mul] using h.out x (e a) (e b)

/-- The rational homology of each component of a finite aspherical T₀ space
with abelian fundamental groups is the rational homology of a torus. -/
theorem rationalTorusBettiProfiles_of_aspherical_abelian [Finite X] [T0Space X]
    [hA : AsphericalSpace X] [AbelianFundamentalGroupSpace X] :
    RationalTorusBettiProfiles X := by
  classical
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  have comparison (c : ZerothHomotopy X) : ∃ r : ℕ,
      ∀ n, Nonempty (SingularHomology ℚ (pathComponentFiber c) n ≃ₗ[ℚ]
        SingularHomology ℚ (ProductOfCircles r) n) := by
    obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
    rw [pathComponentFiber_mk]
    let : PathConnectedSpace (pathComponent x) :=
      isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
    let : AsphericalSpace (pathComponent x) := asphericalSpace_of_isClopen
      (IsClopen.pathComponent x) hA
    let : AbelianFundamentalGroupSpace (pathComponent x) := abelianFundamentalGroup_pathComponent x
    obtain ⟨r, _, hr⟩ := exists_rationalHomologyEquiv_productOfCircles
      (⟨x, mem_pathComponent_self x⟩ : pathComponent x)
    exact ⟨r, hr⟩
  choose r hr using comparison
  refine ⟨r, fun c n ↦ ?_⟩
  obtain ⟨e⟩ := hr c n
  let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles (r c)) n) :=
    productOfCircles_finiteHomology _ _
  exact ⟨Module.Finite.equiv e.symm, e.finrank_eq.trans (rationalBetti_productOfCircles _ _)⟩

end TopologyByExample.FiniteT0

end

end _Consolidated_008

-- Source: TopologyByExample.Slices.FiniteT0.PosetFundamentalGroupoid
section _Consolidated_009

/-!
# The fundamental groupoid of a preorder with the upper set topology

Let `X` be a preorder carrying the upper set topology (the open sets are the upper sets), for
example `WithUpperSet P`. For `a ≤ b` the path `canonicalPath` stays at `a` at time `0` and
moves to `b` at all positive times. These paths form a functor from `X`, viewed as a category,
to the fundamental groupoid of `X`, and hence a functor `toFundamentalGroupoid` from the free
groupoid on `X`.

The main result is that `toFundamentalGroupoid` is an equivalence of groupoids
(`isEquivalence_toFundamentalGroupoid`): it is bijective on objects, full because every path
is a composite of paths inside the contractible open sets `Ici c`, and faithful by a holonomy
argument with a locally constant transition system on the cover by the sets `Ici c`. In
particular the fundamental group at `x` is the vertex group of the free groupoid at `x`
(`fundamentalGroupMulEquiv`). No finiteness is needed.

## Main declarations

* `canonicalPath`, `canonicalFunctor`, `toFundamentalGroupoid`;
* `fullyFaithfulToFundamentalGroupoid`, `isEquivalence_toFundamentalGroupoid`;
* `fundamentalGroupMulEquiv`, and `withUpperSetFundamentalGroupMulEquiv` for `WithUpperSet P`;
* `nonempty_hom_of_preconnectedSpace`: in a preconnected space all objects of the free groupoid
  are connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u

section Simply

variable {X : Type u} [TopologicalSpace X]

/-- Two paths with the same ends that lie in a simply connected subset are homotopic. -/
theorem homotopic_of_range_subset {U : Set X} [SimplyConnectedSpace U] {x y : X}
    (p q : Path x y) (hp : range p ⊆ U) (hq : range q ⊆ U) : p.Homotopic q := by
  let restrict (r : Path x y) (hr : range r ⊆ U) :
      Path (⟨x, hp ⟨0, p.source⟩⟩ : U) ⟨y, hp ⟨1, p.target⟩⟩ :=
    { toFun := fun t ↦ ⟨r t, hr (mem_range_self t)⟩
      continuous_toFun := r.continuous.subtype_mk _
      source' := Subtype.ext r.source
      target' := Subtype.ext r.target }
  have hr (r : Path x y) (hr : range r ⊆ U) :
      (restrict r hr).map continuous_subtypeVal = r := Path.ext (funext fun _ ↦ rfl)
  have h := (SimplyConnectedSpace.paths_homotopic (restrict p hp) (restrict q hq)).map
    ⟨Subtype.val, continuous_subtypeVal⟩
  rwa [hr p hp, hr q hq] at h

end Simply

section Retraction

variable {C : Type*} [Groupoid C] (x₀ : C)

open Classical in
/-- The element of the vertex group at `x₀` attached to an arrow of a groupoid: its conjugate
back to `x₀` along chosen arrows if it lies in the component of `x₀`, and `1` otherwise. -/
def retractionValue {u v : C} (f : u ⟶ v) : End x₀ :=
  if h : Nonempty (x₀ ⟶ u) then
    End.of (h.some ≫ f ≫ inv (Nonempty.some (⟨h.some ≫ f⟩ : Nonempty (x₀ ⟶ v))))
  else 1

/-- The value of `retractionValue` on the component of `x₀`. -/
theorem retractionValue_of_nonempty {u v : C} (f : u ⟶ v) (h : Nonempty (x₀ ⟶ u)) :
    retractionValue x₀ f =
      End.of (h.some ≫ f ≫ inv (Nonempty.some (⟨h.some ≫ f⟩ : Nonempty (x₀ ⟶ v)))) :=
  dite_eq_left h

/-- The value of `retractionValue` off the component of `x₀`. -/
theorem retractionValue_of_not_nonempty {u v : C} (f : u ⟶ v) (h : ¬ Nonempty (x₀ ⟶ u)) :
    retractionValue x₀ f = 1 :=
  dite_eq_right h

/-- `retractionValue` sends identities to `1`. -/
theorem retractionValue_id (u : C) : retractionValue x₀ (𝟙 u) = 1 := by
  by_cases h : Nonempty (x₀ ⟶ u)
  · rw [retractionValue_of_nonempty x₀ _ h]
    ext
    simp only [Category.id_comp, IsIso.hom_inv_id, End.one_asHom]
  · exact retractionValue_of_not_nonempty x₀ _ h

/-- `retractionValue` is multiplicative, in the order of `Function.comp`. -/
theorem retractionValue_comp {u v w : C} (f : u ⟶ v) (g : v ⟶ w) :
    retractionValue x₀ (f ≫ g) = retractionValue x₀ g * retractionValue x₀ f := by
  by_cases hu : Nonempty (x₀ ⟶ u)
  · have hv : Nonempty (x₀ ⟶ v) := ⟨hu.some ≫ f⟩
    rw [retractionValue_of_nonempty x₀ _ hu, retractionValue_of_nonempty x₀ _ hu,
      retractionValue_of_nonempty x₀ _ hv]
    ext
    simp only [Category.assoc, End.mul_asHom, IsIso.inv_hom_id_assoc]
  · have hv : ¬ Nonempty (x₀ ⟶ v) := fun ⟨p⟩ ↦ hu ⟨p ≫ inv f⟩
    rw [retractionValue_of_not_nonempty x₀ _ hu, retractionValue_of_not_nonempty x₀ _ hu,
      retractionValue_of_not_nonempty x₀ _ hv, one_mul]

/-- The functor from a groupoid to its vertex group at `x₀` that conjugates arrows of the
component of `x₀` back to `x₀` along chosen arrows, and sends every other arrow to `1`. -/
def vertexRetraction : C ⥤ SingleObj (End x₀) where
  obj _ := SingleObj.star _
  map f := retractionValue x₀ f
  map_id u := retractionValue_id x₀ u
  map_comp f g := retractionValue_comp x₀ f g

/-- On the vertex group itself, `retractionValue` is conjugation by a fixed loop. -/
theorem retractionValue_self (h : x₀ ⟶ x₀) :
    retractionValue x₀ h =
      End.of ((⟨𝟙 x₀⟩ : Nonempty (x₀ ⟶ x₀)).some ≫ h ≫
        inv (⟨𝟙 x₀⟩ : Nonempty (x₀ ⟶ x₀)).some) :=
  retractionValue_of_nonempty x₀ h ⟨𝟙 x₀⟩

/-- `retractionValue` is injective on the vertex group at `x₀`. -/
theorem eq_one_of_retractionValue_eq_one {h : x₀ ⟶ x₀} (h1 : retractionValue x₀ h = 1) :
    h = 𝟙 x₀ := by
  rw [retractionValue_self] at h1
  set s := (⟨𝟙 x₀⟩ : Nonempty (x₀ ⟶ x₀)).some
  have h2 : s ≫ h ≫ inv s = 𝟙 x₀ := congrArg End.asHom h1
  calc h = inv s ≫ (s ≫ h ≫ inv s) ≫ s := by simp only [Category.assoc, IsIso.inv_hom_id,
      Category.comp_id, IsIso.inv_hom_id_assoc]
    _ = 𝟙 x₀ := by rw [h2]; simp only [Category.id_comp, IsIso.inv_hom_id]

end Retraction

section ChartValue

variable {X : Type u} [Preorder X] (x₀ : FreeGroupoid X)

open Classical in
/-- The value of `retractionValue` on the generator `c ≤ z` of the free groupoid, and `1`
when `c ≰ z`. -/
def chartValue (c z : X) : End x₀ :=
  if h : c ≤ z then retractionValue x₀ (FreeGroupoid.homMk (homOfLE h)) else 1

/-- `chartValue` along a chain `c ≤ z ≤ z'`. -/
theorem chartValue_of_le_of_le {c z z' : X} (h : c ≤ z) (h' : z ≤ z') :
    chartValue x₀ c z' =
      retractionValue x₀ (FreeGroupoid.homMk (homOfLE h')) * chartValue x₀ c z := by
  rw [chartValue, dite_eq_left (h.trans h'), chartValue, dite_eq_left h,
    show FreeGroupoid.homMk (homOfLE (h.trans h')) =
      FreeGroupoid.homMk (homOfLE h) ≫ FreeGroupoid.homMk (homOfLE h') from
      (FreeGroupoid.of X).map_comp _ _, retractionValue_comp]

/-- `chartValue` vanishes on the diagonal. -/
theorem chartValue_self (z : X) : chartValue x₀ z z = 1 := by
  rw [chartValue, dite_eq_left le_rfl, show FreeGroupoid.homMk (homOfLE (le_refl z)) =
    𝟙 (FreeGroupoid.mk z) from (FreeGroupoid.of X).map_id z, retractionValue_id]

end ChartValue

variable {X : Type u} [Preorder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- The path from `a` to `b ≥ a` that is `a` at time `0` and `b` at every positive time. -/
def canonicalPath {a b : X} (h : a ≤ b) : Path a b where
  toFun := ({0} : Set I).piecewise (fun _ ↦ a) (fun _ ↦ b)
  continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes continuous_const
    continuous_const (fun _ ↦ Topology.IsUpperSet.specializes_iff_le.mpr h)
  source' := by simp only [mem_singleton_iff, piecewise_eq_of_mem]
  target' := by simp only [mem_singleton_iff, one_ne_zero, not_false_eq_true,
      piecewise_eq_of_notMem]

/-- The canonical path from `a` stays in `Ici a`. -/
theorem range_canonicalPath_subset {a b : X} (h : a ≤ b) : range (canonicalPath h) ⊆ Ici a := by
  rintro _ ⟨t, rfl⟩
  by_cases ht : t = 0
  · simp only [canonicalPath, ht, Path.source, mem_Ici, Std.le_refl]
  · simp only [canonicalPath, Path.coe_mk', ContinuousMap.coe_mk, mem_singleton_iff, ht,
      not_false_eq_true, piecewise_eq_of_notMem, mem_Ici, h]

/-- Two paths with the same ends inside a principal upper set are homotopic. -/
theorem homotopic_of_range_subset_Ici (c : X) {x y : X} (p q : Path x y) (hp : range p ⊆ Ici c)
    (hq : range q ⊆ Ici c) : p.Homotopic q := by
  have := contractibleSpace_Ici c
  exact homotopic_of_range_subset p q hp hq

/-- The functor from a preorder, as a category, to its fundamental groupoid, sending `a ≤ b` to
the class of `canonicalPath`. -/
def canonicalFunctor : X ⥤ FundamentalGroupoid X where
  obj a := FundamentalGroupoid.mk a
  map f := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (canonicalPath f.le))
  map_id a := by
    refine Quotient.sound (homotopic_of_range_subset_Ici a _ _
      (range_canonicalPath_subset _) ?_)
    rw [Path.refl_range]
    simp only [singleton_subset_iff, mem_Ici, Std.le_refl]
  map_comp {a b c} f g := by
    change Path.Homotopic.Quotient.mk _ =
      Path.Homotopic.Quotient.mk ((canonicalPath f.le).trans (canonicalPath g.le))
    refine Quotient.sound (homotopic_of_range_subset_Ici a _ _
      (range_canonicalPath_subset _) ?_)
    rw [Path.trans_range]
    exact union_subset (range_canonicalPath_subset _)
      ((range_canonicalPath_subset _).trans (Ici_subset_Ici.mpr f.le))

/-- The canonical functor sends `a ≤ b` to the class of the canonical path. -/
theorem canonicalFunctor_map {a b : X} (f : a ⟶ b) :
    canonicalFunctor.map f =
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (canonicalPath f.le)) :=
  rfl

/-- The functor from the free groupoid of a preorder to its fundamental groupoid. -/
def toFundamentalGroupoid : FreeGroupoid X ⥤ FundamentalGroupoid X :=
  FreeGroupoid.lift canonicalFunctor

/-- `toFundamentalGroupoid` is the identity on objects. -/
@[simp]
theorem toFundamentalGroupoid_obj (a : X) :
    toFundamentalGroupoid.obj (FreeGroupoid.mk a) = FundamentalGroupoid.mk a :=
  rfl

/-- `toFundamentalGroupoid` extends the canonical functor. -/
@[simp]
theorem toFundamentalGroupoid_map_homMk {a b : X} (f : a ⟶ b) :
    toFundamentalGroupoid.map (FreeGroupoid.homMk f) = canonicalFunctor.map f :=
  FreeGroupoid.lift_map_homMk _ f

/-- The principal upper sets are open. -/
theorem isOpen_Ici_of_isUpperSet (c : X) : IsOpen (Ici c) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici c)

/-! ### Fullness -/

/-- Every arrow of the fundamental groupoid comes from the free groupoid. -/
theorem toFundamentalGroupoid_map_surjective {a b : FreeGroupoid X}
    (f : toFundamentalGroupoid.obj a ⟶ toFundamentalGroupoid.obj b) :
    ∃ g : a ⟶ b, toFundamentalGroupoid.map g = f := by
  have hU : (⋃ c : X, Ici c) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, le_rfl⟩
  refine fundamentalGroupoid_openCover_induction (fun c : X ↦ Ici c) isOpen_Ici_of_isUpperSet hU
    (P := fun {x y} f ↦ ∃ g : FreeGroupoid.mk x.as ⟶ FreeGroupoid.mk y.as,
      toFundamentalGroupoid.map g = f) ?_ ?_ ?_ f
  · intro x
    exact ⟨𝟙 _, toFundamentalGroupoid.map_id _⟩
  · rintro x y z f g ⟨f', rfl⟩ ⟨g', rfl⟩
    exact ⟨f' ≫ g', toFundamentalGroupoid.map_comp _ _⟩
  · intro c a b γ hγ
    have ha : c ≤ a := hγ ⟨0, γ.source⟩
    have hb : c ≤ b := hγ ⟨1, γ.target⟩
    have key : toFundamentalGroupoid.map (FreeGroupoid.homMk (homOfLE ha)) ≫
        FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) =
        toFundamentalGroupoid.map (FreeGroupoid.homMk (homOfLE hb)) := by
      rw [toFundamentalGroupoid_map_homMk, toFundamentalGroupoid_map_homMk]
      change Path.Homotopic.Quotient.mk ((canonicalPath ha).trans γ) =
        Path.Homotopic.Quotient.mk _
      refine Quotient.sound (homotopic_of_range_subset_Ici c _ _ ?_
        (range_canonicalPath_subset _))
      rw [Path.trans_range]
      exact union_subset (range_canonicalPath_subset _) hγ
    refine ⟨inv (FreeGroupoid.homMk (homOfLE ha)) ≫ FreeGroupoid.homMk (homOfLE hb), ?_⟩
    rw [Functor.map_comp, Functor.map_inv]
    exact (IsIso.inv_comp_eq _).mpr key.symm

/-! ### Faithfulness -/

section Faithful

variable (x₀ : FreeGroupoid X) [TopologicalSpace (End x₀)] [DiscreteTopology (End x₀)]

/-- The locally constant transition system on the cover by the sets `Ici c` whose holonomy
realises `vertexRetraction`. -/
def transitionSystem : DiscreteTransitionSystem X X (End x₀) where
  chart c := Ici c
  open_chart := isOpen_Ici_of_isUpperSet
  index z := z
  mem_chart_index z := le_refl z
  transition c c' z := (chartValue x₀ c' z)⁻¹ * chartValue x₀ c z
  transition_self _ _ _ := inv_mul_cancel _
  transition_comp _ _ _ _ _ := by simp only [mul_assoc, mul_inv_cancel_left]
  continuousOn_transition c c' z hz := by
    apply ContinuousAt.continuousWithinAt
    refine (continuousAt_const (y := (chartValue x₀ c' z)⁻¹ * chartValue x₀ c z))
      |>.congr_of_eventuallyEq ?_
    filter_upwards [(isOpen_Ici_of_isUpperSet z).mem_nhds (le_refl z)] with z' hz'
    rw [chartValue_of_le_of_le x₀ hz.1 hz', chartValue_of_le_of_le x₀ hz.2 hz']
    simp only [mul_inv_rev, mul_assoc, inv_mul_cancel_left]

/-- The holonomy of `transitionSystem` recovers `vertexRetraction`. -/
theorem toFundamentalGroupoid_comp_holonomy :
    toFundamentalGroupoid ⋙ (transitionSystem x₀).holonomy = vertexRetraction x₀ := by
  apply FreeGroupoid.lift_unique'
  apply Functor.hext (fun _ ↦ Subsingleton.elim _ _)
  intro a b f
  apply heq_of_eq
  change ((transitionSystem x₀).holonomy.map
    (toFundamentalGroupoid.map (FreeGroupoid.homMk f)) : End x₀) =
      (vertexRetraction x₀).map (FreeGroupoid.homMk f)
  rw [toFundamentalGroupoid_map_homMk, canonicalFunctor_map]
  refine ((transitionSystem x₀).holonomy_of_range_subset_chart _ a
    (range_canonicalPath_subset f.le)).trans ?_
  change (chartValue x₀ b b)⁻¹ * chartValue x₀ a b *
    ((chartValue x₀ a a)⁻¹ * chartValue x₀ a a) = _
  rw [inv_mul_cancel, mul_one, chartValue_self, inv_one, one_mul, chartValue, dite_eq_left f.le]
  rfl

end Faithful

/-- `toFundamentalGroupoid` is injective on arrows. -/
theorem toFundamentalGroupoid_map_injective {a b : FreeGroupoid X} {f g : a ⟶ b}
    (h : toFundamentalGroupoid.map f = toFundamentalGroupoid.map g) : f = g := by
  let _ : TopologicalSpace (End a) := ⊥
  have : DiscreteTopology (End a) := ⟨rfl⟩
  have hk : toFundamentalGroupoid.map (f ≫ inv g) = 𝟙 _ := by
    rw [Functor.map_comp, Functor.map_inv, h, IsIso.hom_inv_id]
  have h1 : retractionValue a (f ≫ inv g) = 1 := by
    change (vertexRetraction a).map (f ≫ inv g) = (1 : End a)
    rw [← toFundamentalGroupoid_comp_holonomy a, Functor.comp_map, hk,
      CategoryTheory.Functor.map_id]
    rfl
  have h3 : f ≫ inv g = 𝟙 a := eq_one_of_retractionValue_eq_one a h1
  calc f = (f ≫ inv g) ≫ g := by simp only [Category.assoc, IsIso.inv_hom_id, Category.comp_id]
    _ = g := by rw [h3, Category.id_comp]

/-! ### The equivalence -/

instance : (toFundamentalGroupoid (X := X)).Full :=
  ⟨toFundamentalGroupoid_map_surjective⟩

instance : (toFundamentalGroupoid (X := X)).Faithful :=
  ⟨toFundamentalGroupoid_map_injective⟩

instance : (toFundamentalGroupoid (X := X)).EssSurj :=
  ⟨fun x ↦ ⟨FreeGroupoid.mk x.as, ⟨Iso.refl _⟩⟩⟩

/-- The free groupoid of a preorder is equivalent to its fundamental groupoid in the upper set
topology. -/
instance isEquivalence_toFundamentalGroupoid :
    (toFundamentalGroupoid (X := X)).IsEquivalence where

/-- `toFundamentalGroupoid` is fully faithful. -/
def fullyFaithfulToFundamentalGroupoid : (toFundamentalGroupoid (X := X)).FullyFaithful :=
  .ofFullyFaithful _

/-- The fundamental group of a preorder with the upper set topology is the vertex group of its
free groupoid. -/
def fundamentalGroupMulEquiv (x : X) :
    FundamentalGroup X x ≃* End (FreeGroupoid.mk x) :=
  (fullyFaithfulToFundamentalGroupoid.mulEquivEnd (FreeGroupoid.mk x)).symm

/-- The inverse of `fundamentalGroupMulEquiv` is induced by `toFundamentalGroupoid`. -/
theorem fundamentalGroupMulEquiv_symm_apply (x : X) (g : End (FreeGroupoid.mk x)) :
    ((fundamentalGroupMulEquiv x).symm g).asHom = toFundamentalGroupoid.map g.asHom :=
  rfl

/-- In a preconnected preorder with the upper set topology, any two objects of the free
groupoid are joined by an arrow. -/
theorem nonempty_hom_of_preconnectedSpace [PreconnectedSpace X] (x y : X) :
    Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y) := by
  let S : Set X := {y | Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y)}
  have hup : IsUpperSet S := fun _ _ h ⟨p⟩ ↦ ⟨p ≫ FreeGroupoid.homMk (homOfLE h)⟩
  have hlow : IsLowerSet S := fun _ _ h ⟨p⟩ ↦ ⟨p ≫ inv (FreeGroupoid.homMk (homOfLE h))⟩
  have hS : IsClopen S := ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr hlow,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hup⟩
  have hy : y ∈ S := by
    rw [hS.eq_univ ⟨x, ⟨𝟙 _⟩⟩]
    exact mem_univ y
  exact hy

/-- The fundamental group of `WithUpperSet P` is the vertex group of the free groupoid of
`P`. -/
def withUpperSetFundamentalGroupMulEquiv {P : Type u} [Preorder P] (x : P) :
    FundamentalGroup (WithUpperSet P) (WithUpperSet.toUpperSet x) ≃* End (FreeGroupoid.mk x) :=
  fundamentalGroupMulEquiv (X := WithUpperSet P) (WithUpperSet.toUpperSet x)

end TopologyByExample.FinitePoset

end

end _Consolidated_009

-- Source: TopologyByExample.Slices.FiniteT0.FundamentalGroup
section _Consolidated_010

/-!
# Fundamental groups of finite spaces

The fundamental group of a finite space is finitely presented, and every finitely presented
group occurs.

* `isUpperSet_specializationPreorder`: an Alexandrov-discrete space carries the upper set
  topology of its specialization preorder `x ≤ y ↔ y ⤳ x`;
* `isFinitelyPresented_fundamentalGroup`: the fundamental group of a finite space is finitely
  presented;
* `exists_finite_fundamentalGroup_of_vertexGroup`: a vertex group of the free groupoid of a
  finite partial order, at a point joined to every other, is the fundamental group of a finite
  path-connected T₀ space;
* `exists_finite_fundamentalGroup`: every finitely presented group is the fundamental group of a
  finite path-connected T₀ space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology Function

universe u v

/-! ### Vertex groups and endomorphism groups -/

namespace CategoryTheory.Groupoid

variable {C : Type u} [Groupoid.{v} C]

/-- In a groupoid, the vertex group `c ⟶ c` (multiplication `f * g = f ≫ g`) is isomorphic to
the group `End c` (multiplication `f * g = g ≫ f`) by inversion. -/
def vertexGroupMulEquivEnd (c : C) : (c ⟶ c) ≃* End c where
  toFun f := .of (Groupoid.inv f)
  invFun g := Groupoid.inv g.asHom
  left_inv f := by simp only [inv_eq_inv, IsIso.inv_inv]
  right_inv g := by ext; simp only [inv_eq_inv, IsIso.inv_inv]
  map_mul' f g := by
    ext
    simp only [vertexGroup_mul, inv_eq_inv, IsIso.inv_comp, End.mul_asHom]

end CategoryTheory.Groupoid

namespace TopologyByExample

/-! ### Alexandrov spaces and their specialization preorder -/

section Alexandrov

/-- An Alexandrov-discrete space carries the upper set topology of its specialization preorder
`x ≤ y ↔ y ⤳ x`. -/
theorem isUpperSet_specializationPreorder (X : Type u) [TopologicalSpace X]
    [AlexandrovDiscrete X] : @Topology.IsUpperSet X _ (specializationPreorder X) :=
  let := specializationPreorder X
  ⟨TopologicalSpace.ext <| funext fun _ ↦ propext <|
    isOpen_iff_forall_specializes.trans forall_comm⟩

/-- The fundamental group of a finite space is finitely presented. -/
theorem isFinitelyPresented_fundamentalGroup (X : Type u) [TopologicalSpace X] [Finite X]
    (x : X) : Group.IsFinitelyPresented (FundamentalGroup X x) := by
  let := specializationPreorder X
  have := isUpperSet_specializationPreorder X
  have := FreeGroupoid.isFinitelyPresented_vertexGroup x
  exact .equiv ((Groupoid.vertexGroupMulEquivEnd _).trans
    (FinitePoset.fundamentalGroupMulEquiv x).symm)

end Alexandrov

/-! ### Finite posets with prescribed vertex group -/

section Realisation

variable {P : Type u} [PartialOrder P]

instance : T0Space (WithUpperSet P) :=
  letI : PartialOrder (WithUpperSet P) := ‹PartialOrder P›
  (t0Space_iff_inseparable _).2 fun _ _ h ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.1 h.specializes')
      (Topology.IsUpperSet.specializes_iff_le.1 h.specializes)

/-- If every object of the free groupoid of a preorder is joined to a fixed one, then the
preorder is path connected in the upper set topology. -/
theorem pathConnectedSpace_withUpperSet {Q : Type u} [Preorder Q] (x : Q)
    (hconn : ∀ y : Q, Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y)) :
    PathConnectedSpace (WithUpperSet Q) where
  nonempty := ⟨WithUpperSet.toUpperSet x⟩
  joined y z := by
    let f : FreeGroupoid.mk (WithUpperSet.ofUpperSet y) ⟶
        FreeGroupoid.mk (WithUpperSet.ofUpperSet z) :=
      Groupoid.inv (hconn _).some ≫ (hconn _).some
    let q : Path.Homotopic.Quotient y z :=
      (FinitePoset.toFundamentalGroupoid (X := WithUpperSet Q)).map f
    induction q using Path.Homotopic.Quotient.ind with
    | mk p => exact ⟨p⟩

/-- A vertex group of the free groupoid of a finite partial order, at a point joined to every
other point, is the fundamental group of a finite path-connected T₀ space. -/
theorem exists_finite_fundamentalGroup_of_vertexGroup (G : Type u) [Group G] [Finite P] (x : P)
    (hconn : ∀ y : P, Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y))
    (e : (FreeGroupoid.mk x ⟶ FreeGroupoid.mk x) ≃* G) :
    ∃ (X : Type u) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X)
      (_ : PathConnectedSpace X) (x : X), Nonempty (FundamentalGroup X x ≃* G) :=
  ⟨WithUpperSet P, inferInstance, Finite.of_equiv P WithUpperSet.toUpperSet, inferInstance,
    pathConnectedSpace_withUpperSet x hconn, WithUpperSet.toUpperSet x,
    ⟨(FinitePoset.withUpperSetFundamentalGroupMulEquiv x).trans
      ((Groupoid.vertexGroupMulEquivEnd _).symm.trans e)⟩⟩

/-- **Every finitely presented group is the fundamental group of a finite space**: of a finite
path-connected T₀ space. -/
theorem exists_finite_fundamentalGroup (G : Type) [Group G] [Group.IsFinitelyPresented G] :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X)
      (_ : PathConnectedSpace X) (x : X), Nonempty (FundamentalGroup X x ≃* G) := by
  obtain ⟨P, _, _, x, hconn, ⟨e⟩⟩ := FinitePoset.exists_finite_poset_vertexGroup G
  exact exists_finite_fundamentalGroup_of_vertexGroup G x hconn e

end Realisation

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Slices.FiniteT0.VanKampenGraph
section _Consolidated_011

/-!
# The graph of double overlaps of an open cover

The vertices are charts and the edges are the path components of intersections.
Multiplicities at most two permit arbitrary discrete group labels on these edges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Filter Set Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u w

/-- A cover of multiplicity at most two, with simply connected charts and a choice of chart
at each point. -/
structure DoubleOverlapCover (X : Type u) [TopologicalSpace X] (ι : Type u) where
  /-- The indexed open subsets of the base space. -/
  chart : ι → Set X
  open_chart : ∀ i, IsOpen (chart i)
  simplyConnected_chart : ∀ i, SimplyConnectedSpace (chart i)
  /-- A chart containing each point, used for the preferred local coordinate. -/
  index : X → ι
  mem_chart_index : ∀ x, x ∈ chart (index x)
  not_mem_three : ∀ {i j k x}, i ≠ j → i ≠ k → j ≠ k →
    x ∈ chart i → x ∈ chart j → x ∉ chart k

namespace DoubleOverlapCover

variable {X : Type u} [TopologicalSpace X] {ι : Type u} [LinearOrder ι]
  (C : DoubleOverlapCover X ι)

/-- A directed edge from the smaller index to the larger index for each path component
of the corresponding double overlap. -/
def Edge (i j : ι) : Type u :=
  {s : Set X // i < j ∧ ∃ x ∈ C.chart i ∩ C.chart j, pathComponentIn (C.chart i ∩ C.chart j) x = s}

/-- The edge of the double overlap containing the given point. -/
def edgeAt {i j : ι} (h : i < j) (x : X) (hx : x ∈ C.chart i ∩ C.chart j) : C.Edge i j :=
  ⟨pathComponentIn (C.chart i ∩ C.chart j) x, h, x, hx, rfl⟩

/-- A chosen point on an edge component. -/
noncomputable def edgePoint {i j : ι} (e : C.Edge i j) : X := e.property.2.choose

theorem edgePoint_mem {i j : ι} (e : C.Edge i j) : C.edgePoint e ∈ C.chart i ∩ C.chart j :=
  e.property.2.choose_spec.1

theorem edgeAt_edgePoint {i j : ι} (e : C.Edge i j) :
    C.edgeAt e.property.1 (C.edgePoint e) (C.edgePoint_mem e) = e :=
  Subtype.ext e.property.2.choose_spec.2

variable {G : Type w} [Group G] (L : ∀ i j, C.Edge i j → G)

/-- An edge labelling gives a transition on intersections by reversing labels in the
opposite direction. -/
noncomputable def labelledTransition (i j : ι) (x : X) : G := by
  classical
  exact if h : x ∈ C.chart i ∩ C.chart j then
    if hlt : i < j then L i j (C.edgeAt hlt x h)
    else if hgt : j < i then (L j i (C.edgeAt hgt x ⟨h.2, h.1⟩))⁻¹
    else 1
  else 1

@[simp]
theorem labelledTransition_self (i : ι) (x : X) : C.labelledTransition L i i x = 1 := by
  classical
  by_cases h : x ∈ C.chart i <;> simp [labelledTransition, h]

theorem labelledTransition_of_lt {i j : ι} (hij : i < j) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) :
    C.labelledTransition L i j x = L i j (C.edgeAt hij x hx) := by
  simp only [labelledTransition, hx, ↓reduceDIte, hij]

theorem labelledTransition_of_gt {i j : ι} (hji : j < i) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) :
    C.labelledTransition L i j x = (L j i (C.edgeAt hji x ⟨hx.2, hx.1⟩))⁻¹ := by
  simp only [labelledTransition, hx, ↓reduceDIte, not_lt_of_ge hji.le, hji]

theorem labelledTransition_swap {i j : ι} {x : X} (hx : x ∈ C.chart i ∩ C.chart j) :
    C.labelledTransition L j i x = (C.labelledTransition L i j x)⁻¹ := by
  have hy : x ∈ C.chart j ∩ C.chart i := ⟨hx.2, hx.1⟩
  rcases lt_trichotomy i j with h | rfl | h
  · rw [C.labelledTransition_of_gt L h hy, C.labelledTransition_of_lt L h hx]
  · simp only [labelledTransition_self, inv_one]
  · rw [C.labelledTransition_of_lt L h hy, C.labelledTransition_of_gt L h hx, inv_inv]

theorem labelledTransition_comp {i j k : ι} {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j ∩ C.chart k) :
    C.labelledTransition L j k x * C.labelledTransition L i j x =
      C.labelledTransition L i k x := by
  by_cases hij : i = j
  · subst j
    simp only [labelledTransition_self, mul_one]
  by_cases hjk : j = k
  · subst k
    simp only [labelledTransition_self, one_mul]
  have hik : i = k := by
    by_contra h
    exact C.not_mem_three hij h hjk hx.1.1 hx.1.2 hx.2
  subst k
  rw [C.labelledTransition_swap L hx.1, C.labelledTransition_self, inv_mul_cancel]

theorem labelledTransition_eq_of_joinedIn {i j : ι} {x y : X}
    (h : JoinedIn (C.chart i ∩ C.chart j) x y) :
    C.labelledTransition L i j x = C.labelledTransition L i j y := by
  rcases lt_trichotomy i j with hij | rfl | hji
  · rw [C.labelledTransition_of_lt L hij h.source_mem,
      C.labelledTransition_of_lt L hij h.target_mem]
    exact congrArg _ (Subtype.ext (pathComponentIn_congr h).symm)
  · simp only [labelledTransition_self]
  · rw [C.labelledTransition_swap L (i := j) (j := i) ⟨h.source_mem.2, h.source_mem.1⟩,
      C.labelledTransition_swap L (i := j) (j := i) ⟨h.target_mem.2, h.target_mem.1⟩]
    apply congrArg Inv.inv
    have h' : JoinedIn (C.chart j ∩ C.chart i) x y := by rwa [inter_comm]
    rw [C.labelledTransition_of_lt L hji h'.source_mem,
      C.labelledTransition_of_lt L hji h'.target_mem]
    exact congrArg _ (Subtype.ext (pathComponentIn_congr h').symm)

variable [LocallyPathConnectedSpace X] [TopologicalSpace G] [DiscreteTopology G]

/-- The edge labelling defines a locally constant transition system. -/
noncomputable def transitionSystem : DiscreteTransitionSystem X ι G where
  chart := C.chart
  open_chart := C.open_chart
  index := C.index
  mem_chart_index := C.mem_chart_index
  transition := C.labelledTransition L
  transition_self i x _ := C.labelledTransition_self L i x
  transition_comp _ _ _ _ hx := C.labelledTransition_comp L hx
  continuousOn_transition i j x hx := by
    apply ContinuousAt.continuousWithinAt
    refine (continuousAt_const (y := C.labelledTransition L i j x)).congr_of_eventuallyEq ?_
    filter_upwards [((C.open_chart i).inter (C.open_chart j)).pathComponentIn x
      |>.mem_nhds (mem_pathComponentIn_self hx)] with y hy
    exact (C.labelledTransition_eq_of_joinedIn L hy).symm

section ChartGroupoid

omit [LinearOrder ι] [LocallyPathConnectedSpace X]

/-- A choice of point in each simply connected chart. -/
noncomputable def chartPoint (i : ι) : C.chart i :=
  letI := C.simplyConnected_chart i
  Classical.arbitrary (C.chart i)

/-- The full groupoid on the distinguished chart points, retaining the chart index even when
two charts have the same distinguished point. -/
abbrev ChartGroupoid :=
  InducedCategory (FundamentalGroupoid X) (fun i : ι ↦ ⟨(C.chartPoint i).val⟩)

noncomputable instance : Groupoid C.ChartGroupoid :=
  { (inferInstance : Category (InducedCategory (FundamentalGroupoid X)
        (fun i : ι ↦ ⟨(C.chartPoint i).val⟩))) with
    inv := fun f ↦ InducedCategory.homMk (CategoryTheory.inv f.hom)
    inv_comp := fun f ↦ InducedCategory.hom_ext (IsIso.inv_hom_id f.hom)
    comp_inv := fun f ↦ InducedCategory.hom_ext (IsIso.hom_inv_id f.hom) }

/-- The distinguished point of a chart, as an object of the ambient fundamental groupoid. -/
noncomputable abbrev obj (i : C.ChartGroupoid) : FundamentalGroupoid X := ⟨(C.chartPoint i).val⟩

/-- The forgetful functor from the chart groupoid to the ambient fundamental groupoid. -/
noncomputable def chartFunctor : C.ChartGroupoid ⥤ FundamentalGroupoid X where
  obj := C.obj
  map f := (show InducedCategory.Hom _ _ from f).hom
  map_id _ := rfl
  map_comp _ _ := rfl

/-- The path chosen from the distinguished point of a chart to a point in that chart. -/
noncomputable def spokePath (i : ι) {x : X} (hx : x ∈ C.chart i) :
    Path (C.chartPoint i).val x :=
  letI := C.simplyConnected_chart i
  (PathConnectedSpace.somePath (C.chartPoint i) ⟨x, hx⟩).map continuous_subtypeVal

theorem range_spokePath_subset (i : ι) {x : X} (hx : x ∈ C.chart i) :
    range (C.spokePath i hx) ⊆ C.chart i := by
  let _ := C.simplyConnected_chart i
  rintro _ ⟨t, rfl⟩
  exact Subtype.prop (PathConnectedSpace.somePath (C.chartPoint i) ⟨x, hx⟩ t)

/-- The arrow from the distinguished point of a chart to a point in that chart. -/
noncomputable def spoke (i : C.ChartGroupoid) {x : X} (hx : x ∈ C.chart i) :
    C.obj i ⟶ FundamentalGroupoid.mk x :=
  FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (C.spokePath i hx))

theorem spoke_comp_of_range_subset (i : C.ChartGroupoid)
    {x y : X} (hx : x ∈ C.chart i) (hy : y ∈ C.chart i) (γ : Path x y)
    (hγ : range γ ⊆ C.chart i) :
    C.spoke i hx ≫ FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) = C.spoke i hy := by
  let _ := C.simplyConnected_chart i
  let p : Path (⟨x, hx⟩ : C.chart i) ⟨y, hy⟩ :=
    { toFun := fun t ↦ ⟨γ t, hγ (mem_range_self t)⟩
      continuous_toFun := γ.continuous.subtype_mk _
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  have hp : p.map continuous_subtypeVal = γ := Path.ext (funext (fun _ ↦ rfl))
  let F := FundamentalGroupoid.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(C.chart i, X))
  let s (z : C.chart i) : FundamentalGroupoid.mk (C.chartPoint i) ⟶
      FundamentalGroupoid.mk z :=
    FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath (C.chartPoint i) z))
  let f := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p)
  have he : s ⟨x, hx⟩ ≫ f = s ⟨y, hy⟩ :=
    Subsingleton.elim (α := Path.Homotopic.Quotient (C.chartPoint i) ⟨y, hy⟩) _ _
  have h := congrArg F.map he
  rw [Functor.map_comp] at h
  have hmap : F.map f = FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) :=
    congrArg (fun p' ↦ FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p')) hp
  rw [hmap] at h
  exact h

/-- The chosen arrow between charts through a point in their overlap. -/
noncomputable def overlapArrow (i j : C.ChartGroupoid) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) : C.obj i ⟶ C.obj j :=
  C.spoke i hx.1 ≫ Groupoid.inv (C.spoke j hx.2)

theorem overlapArrow_swap (i j : C.ChartGroupoid) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) :
    C.overlapArrow j i ⟨hx.2, hx.1⟩ = Groupoid.inv (C.overlapArrow i j hx) := by
  simp only [overlapArrow, Groupoid.inv_eq_inv, IsIso.inv_comp, IsIso.inv_inv]

theorem overlapArrow_self (i : C.ChartGroupoid) {x : X} (hx : x ∈ C.chart i) :
    C.overlapArrow i i ⟨hx, hx⟩ = 𝟙 (C.obj i) := by
  simp only [overlapArrow, Groupoid.inv_eq_inv, IsIso.hom_inv_id]

theorem overlapArrow_eq_of_joinedIn (i j : C.ChartGroupoid) {x y : X}
    (h : JoinedIn (C.chart i ∩ C.chart j) x y) :
    C.overlapArrow i j h.source_mem = C.overlapArrow i j h.target_mem := by
  obtain ⟨γ, hγ⟩ := h
  have h₁ := C.spoke_comp_of_range_subset i
    (show x ∈ C.chart i from γ.source ▸ (hγ 0).1)
    (show y ∈ C.chart i from γ.target ▸ (hγ 1).1) γ
    (fun _ ⟨t, ht⟩ ↦ ht ▸ (hγ t).1)
  have h₂ := C.spoke_comp_of_range_subset j
    (show x ∈ C.chart j from γ.source ▸ (hγ 0).2)
    (show y ∈ C.chart j from γ.target ▸ (hγ 1).2) γ
    (fun _ ⟨t, ht⟩ ↦ ht ▸ (hγ t).2)
  unfold overlapArrow
  rw [← h₁, ← h₂]
  simp only [Groupoid.inv_eq_inv, IsIso.inv_comp, Category.assoc, IsIso.hom_inv_id_assoc]

/-- The ambient arrow represented by an oriented edge of the chart graph. -/
noncomputable def edgeArrow {i j : C.ChartGroupoid} (e : C.Edge i j) : i ⟶ j :=
  InducedCategory.homMk (C.overlapArrow i j (C.edgePoint_mem e))

end ChartGroupoid

section UniversalProperty

/-- Given any labelling of the oriented overlap graph by a group, the chart groupoid maps to
that group. The change of coordinates at the distinguished points uses their own charts. -/
noncomputable def graphHolonomy : C.ChartGroupoid ⥤ SingleObj G where
  obj _ := SingleObj.star G
  map {i j} f :=
    let Z := C.transitionSystem L
    Z.transition (C.index (C.obj j).as) j (C.obj j).as *
      Z.holonomy.map (C.chartFunctor.map f) *
      (Z.transition (C.index (C.obj i).as) i (C.obj i).as)⁻¹
  map_id i := by
    let Z := C.transitionSystem L
    let a : G := Z.transition (C.index (C.obj i).as) i (C.obj i).as
    change a * Z.holonomy.map (C.chartFunctor.map (𝟙 i)) * a⁻¹ = 1
    rw [C.chartFunctor.map_id, Z.holonomy.map_id]
    change a * 1 * a⁻¹ = 1
    simp only [mul_one, mul_inv_cancel]
  map_comp {i j k} f g := by
    let Z := C.transitionSystem L
    let a (i : C.ChartGroupoid) := Z.transition (C.index (C.obj i).as) i (C.obj i).as
    let F := C.chartFunctor ⋙ Z.holonomy
    change a k * F.map (f ≫ g) * (a i)⁻¹ =
      (a k * F.map g * (a j)⁻¹) * (a j * F.map f * (a i)⁻¹)
    rw [F.map_comp]
    change a k * ((F.map g : G) * F.map f) * (a i)⁻¹ = _
    simp only [mul_assoc, inv_mul_cancel_left]

theorem graphHolonomy_map_overlapArrow (i j : C.ChartGroupoid) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) :
    (C.graphHolonomy L).map (InducedCategory.homMk (C.overlapArrow i j hx)) =
      C.labelledTransition L i j x := by
  let T := C.transitionSystem L
  let a (i : C.ChartGroupoid) := T.transition (C.index (C.obj i).as) i (C.obj i).as
  let q (i : C.ChartGroupoid) := T.transition i (C.index x) x
  have hi : (T.holonomy.map (C.spoke i hx.1) : G) = q i * a i :=
    T.holonomy_of_range_subset_chart (C.spokePath i hx.1) i (C.range_spokePath_subset i hx.1)
  have hj : (T.holonomy.map (C.spoke j hx.2) : G) = q j * a j :=
    T.holonomy_of_range_subset_chart (C.spokePath j hx.2) j (C.range_spokePath_subset j hx.2)
  have hc : (q j)⁻¹ * q i = C.labelledTransition L i j x := by
    have he := C.labelledTransition_swap L (i := j) (j := C.index x)
      ⟨hx.2, C.mem_chart_index x⟩
    have hm := C.labelledTransition_comp L (i := i) (j := C.index x) (k := j)
      ⟨⟨hx.1, C.mem_chart_index x⟩, hx.2⟩
    change (C.labelledTransition L j (C.index x) x)⁻¹ *
      C.labelledTransition L i (C.index x) x = _
    rw [← he]
    exact hm
  change a j * T.holonomy.map (C.overlapArrow i j hx) * (a i)⁻¹ = _
  rw [overlapArrow, T.holonomy.map_comp, Groupoid.inv_eq_inv, T.holonomy.map_inv,
    SingleObj.comp_as_mul, SingleObj.inv_as_inv]
  rw [hi, hj, ← hc]
  simp only [mul_inv_rev, mul_assoc, mul_inv_cancel_left, mul_inv_cancel, mul_one]

theorem graphHolonomy_map_edgeArrow (i j : C.ChartGroupoid) (e : C.Edge i j) :
    (C.graphHolonomy L).map (C.edgeArrow e) = L i j e := by
  unfold edgeArrow
  rw [C.graphHolonomy_map_overlapArrow L, C.labelledTransition_of_lt L e.property.1
    (C.edgePoint_mem e), C.edgeAt_edgePoint]

omit [LocallyPathConnectedSpace X] in
/-- The functor choosing a chart for each point and transporting arrows to the corresponding
distinguished points. -/
noncomputable def preferredChartFunctor : FundamentalGroupoid X ⥤ C.ChartGroupoid where
  obj x := C.index x.as
  map {x y} f := InducedCategory.homMk
    (C.spoke (C.index x.as) (C.mem_chart_index x.as) ≫ f ≫
      Groupoid.inv (C.spoke (C.index y.as) (C.mem_chart_index y.as)))
  map_id x := by
    apply InducedCategory.hom_ext
    let p := C.spoke (C.index x.as) (C.mem_chart_index x.as)
    change p ≫ 𝟙 _ ≫ Groupoid.inv p = 𝟙 _
    rw [Category.id_comp, Groupoid.comp_inv]
  map_comp {x y z} f g := by
    apply InducedCategory.hom_ext
    change C.spoke (C.index x.as) _ ≫ (f ≫ g) ≫ Groupoid.inv (C.spoke (C.index z.as) _) =
      (C.spoke (C.index x.as) _ ≫ f ≫ Groupoid.inv (C.spoke (C.index y.as) _)) ≫
        (C.spoke (C.index y.as) _ ≫ g ≫ Groupoid.inv (C.spoke (C.index z.as) _))
    simp only [Groupoid.inv_eq_inv, Category.assoc, IsIso.inv_hom_id_assoc]

omit [LinearOrder ι] [LocallyPathConnectedSpace X] in
theorem preferredChartFunctor_map_of_range_subset (i : C.ChartGroupoid) {x y : X}
    (γ : Path x y) (hγ : range γ ⊆ C.chart i) :
    C.preferredChartFunctor.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) =
      InducedCategory.homMk (C.overlapArrow (C.index x) i
        ⟨C.mem_chart_index x, hγ ⟨0, γ.source⟩⟩) ≫
      InducedCategory.homMk (C.overlapArrow i (C.index y)
        ⟨hγ ⟨1, γ.target⟩, C.mem_chart_index y⟩) := by
  apply InducedCategory.hom_ext
  have hspoke := C.spoke_comp_of_range_subset i (hγ ⟨0, γ.source⟩) (hγ ⟨1, γ.target⟩) γ hγ
  change C.spoke (C.index x) _ ≫ FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)
      ≫ Groupoid.inv (C.spoke (C.index y) _) =
    C.overlapArrow (C.index x) i ⟨C.mem_chart_index x, hγ ⟨0, γ.source⟩⟩ ≫
      C.overlapArrow i (C.index y) ⟨hγ ⟨1, γ.target⟩, C.mem_chart_index y⟩
  simp only [Groupoid.inv_eq_inv, overlapArrow, ← hspoke, Category.assoc, IsIso.inv_hom_id_assoc]

omit [LocallyPathConnectedSpace X] in
theorem overlapArrow_eq_edgeArrow (i j : C.ChartGroupoid) (hij : LT.lt (α := ι) i j) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) :
    InducedCategory.homMk (C.overlapArrow i j hx) = C.edgeArrow (C.edgeAt hij x hx) := by
  let e := C.edgeAt hij x hx
  have he : pathComponentIn (C.chart i ∩ C.chart j) (C.edgePoint e) =
      pathComponentIn (C.chart i ∩ C.chart j) x := e.property.2.choose_spec.2
  have hjoin : JoinedIn (C.chart i ∩ C.chart j) x (C.edgePoint e) := by
    change C.edgePoint e ∈ pathComponentIn (C.chart i ∩ C.chart j) x
    rw [← he]
    exact mem_pathComponentIn_self (C.edgePoint_mem e)
  apply InducedCategory.hom_ext
  exact C.overlapArrow_eq_of_joinedIn i j hjoin

omit [LinearOrder ι] [LocallyPathConnectedSpace X] in
theorem spoke_chartPoint (i : C.ChartGroupoid) :
    C.spoke i (C.chartPoint i).property = 𝟙 (C.obj i) := by
  let _ := C.simplyConnected_chart i
  let F := FundamentalGroupoid.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(C.chart i, X))
  let c : FundamentalGroupoid (C.chart i) := ⟨C.chartPoint i⟩
  let p : c ⟶ c := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
    (PathConnectedSpace.somePath (C.chartPoint i) (C.chartPoint i)))
  have he : p = 𝟙 c :=
    Subsingleton.elim (α := Path.Homotopic.Quotient (C.chartPoint i) (C.chartPoint i)) _ _
  have h := congrArg F.map he
  rw [F.map_id] at h
  exact h

omit [LinearOrder ι] [LocallyPathConnectedSpace X] in
theorem chartArrow_eq_comp (i j : C.ChartGroupoid) (f : i ⟶ j) :
    f = InducedCategory.homMk (C.overlapArrow i (C.index (C.obj i).as)
      ⟨(C.chartPoint i).property, C.mem_chart_index _⟩) ≫
      C.preferredChartFunctor.map (C.chartFunctor.map f) ≫
      InducedCategory.homMk (C.overlapArrow (C.index (C.obj j).as) j
        ⟨C.mem_chart_index _, (C.chartPoint j).property⟩) := by
  apply InducedCategory.hom_ext
  change C.chartFunctor.map f =
    C.overlapArrow i (C.index (C.obj i).as) ⟨(C.chartPoint i).property, C.mem_chart_index _⟩ ≫
      (C.spoke (C.index (C.obj i).as) _ ≫ C.chartFunctor.map f ≫
        Groupoid.inv (C.spoke (C.index (C.obj j).as) _)) ≫
      C.overlapArrow (C.index (C.obj j).as) j ⟨C.mem_chart_index _, (C.chartPoint j).property⟩
  unfold overlapArrow
  rw [C.spoke_chartPoint, C.spoke_chartPoint]
  simp only [Category.id_comp, Category.assoc, Groupoid.inv_eq_inv,
    IsIso.inv_id, Category.comp_id, IsIso.inv_hom_id_assoc]
  let h : C.obj i ⟶ C.obj j := C.chartFunctor.map f
  let p := C.spoke (C.index (C.obj j).as) (C.mem_chart_index (C.obj j).as)
  change h = (h ≫ Groupoid.inv p) ≫ p
  rw [Category.assoc, Groupoid.inv_comp, Category.comp_id]

omit [LocallyPathConnectedSpace X] [TopologicalSpace G] [DiscreteTopology G] in
/-- The overlap arrows generate the chart groupoid. -/
theorem chartGroupoid_functor_ext (F H : C.ChartGroupoid ⥤ SingleObj G)
    (h : ∀ (i j : C.ChartGroupoid) (e : C.Edge i j),
      F.map (C.edgeArrow e) = H.map (C.edgeArrow e)) :
    F = H := by
  have hComp {i j k : C.ChartGroupoid} {a : i ⟶ j} {b : j ⟶ k}
      (ha : F.map a = H.map a) (hb : F.map b = H.map b) :
      F.map (a ≫ b) = H.map (a ≫ b) :=
    (F.map_comp a b).trans ((congrArg₂ (fun c d : G ↦ d * c) ha hb).trans (H.map_comp a b).symm)
  have ho (i j : C.ChartGroupoid) {x : X} (hx : x ∈ C.chart i ∩ C.chart j) :
      F.map (InducedCategory.homMk (C.overlapArrow i j hx)) =
        H.map (InducedCategory.homMk (C.overlapArrow i j hx)) := by
    rcases @lt_trichotomy ι _ i j with hij | he | hji
    · rw [C.overlapArrow_eq_edgeArrow i j hij hx, h]
    · change i = j at he
      subst j
      rw [C.overlapArrow_self i hx.1]
      change (F.map (𝟙 i) : G) = H.map (𝟙 i)
      rw [F.map_id, H.map_id]
      rfl
    · let e := C.edgeAt hji x ⟨hx.2, hx.1⟩
      have he : InducedCategory.homMk (C.overlapArrow i j hx) =
          CategoryTheory.inv (C.edgeArrow e) := by
        rw [← C.overlapArrow_eq_edgeArrow j i hji ⟨hx.2, hx.1⟩]
        apply InducedCategory.hom_ext
        rw [← Groupoid.inv_eq_inv]
        change C.overlapArrow i j hx = CategoryTheory.inv (C.overlapArrow j i ⟨hx.2, hx.1⟩)
        rw [← Groupoid.inv_eq_inv]
        exact C.overlapArrow_swap j i ⟨hx.2, hx.1⟩
      rw [he, F.map_inv, H.map_inv, SingleObj.inv_as_inv, SingleObj.inv_as_inv]
      exact congrArg Inv.inv (h j i e)
  have hU : (⋃ i, C.chart i) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨C.index x, C.mem_chart_index x⟩
  have hglobal : C.preferredChartFunctor ⋙ F = C.preferredChartFunctor ⋙ H := by
    apply fundamentalGroupoid_functor_ext_of_openCover C.chart C.open_chart hU
    intro i x y γ hγ
    change (F.map (C.preferredChartFunctor.map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) : G) =
      H.map (C.preferredChartFunctor.map
        (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))
    rw [C.preferredChartFunctor_map_of_range_subset i γ hγ]
    exact hComp (ho (C.index x) i ⟨C.mem_chart_index x, hγ ⟨0, γ.source⟩⟩)
      (ho i (C.index y) ⟨hγ ⟨1, γ.target⟩, C.mem_chart_index y⟩)
  apply Functor.hext (fun _ ↦ Subsingleton.elim _ _)
  intro i j f
  apply heq_of_eq
  have hm : (F.map (C.preferredChartFunctor.map (C.chartFunctor.map f)) : G) =
      H.map (C.preferredChartFunctor.map (C.chartFunctor.map f)) :=
    congrArg (fun K : FundamentalGroupoid X ⥤ SingleObj G ↦ (K.map (C.chartFunctor.map f) : G))
      hglobal
  conv_lhs => rw [C.chartArrow_eq_comp i j f]
  conv_rhs => rw [C.chartArrow_eq_comp i j f]
  exact hComp (ho i (C.index (C.obj i).as) ⟨(C.chartPoint i).property, C.mem_chart_index _⟩)
    (hComp hm (ho (C.index (C.obj j).as) j ⟨C.mem_chart_index _, (C.chartPoint j).property⟩))

/-- The chart groupoid is free on the oriented graph of overlap components. -/
@[instance_reducible]
noncomputable def chartGroupoidIsFree : IsFreeGroupoid C.ChartGroupoid where
  quiverGenerators := ⟨C.Edge⟩
  of := C.edgeArrow
  unique_lift := by
    intro D _ labels
    let _ : TopologicalSpace D := ⊥
    let _ : DiscreteTopology D := ⟨rfl⟩
    refine ⟨C.graphHolonomy (fun i j e ↦ @labels i j e), ?_, ?_⟩
    · exact C.graphHolonomy_map_edgeArrow (fun i j e ↦ @labels i j e)
    · intro F hF
      apply C.chartGroupoid_functor_ext
      intro i j e
      exact (hF i j e).trans (C.graphHolonomy_map_edgeArrow (fun i j e ↦ @labels i j e) i j e).symm

end UniversalProperty

include C in
/-- A path-connected, locally path-connected space admitting the stated double-overlap
cover has free fundamental groups. -/
theorem isFreeGroup_fundamentalGroup [PathConnectedSpace X] (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  let _ : Nonempty C.ChartGroupoid := ⟨C.index x⟩
  let _ : IsConnected C.ChartGroupoid := zigzag_isConnected fun i j ↦
    Zigzag.of_hom (InducedCategory.homMk (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
      (PathConnectedSpace.somePath (C.obj i).as (C.obj j).as))) : i ⟶ j)
  let _ := C.chartGroupoidIsFree
  let i : C.ChartGroupoid := C.index x
  let e : End i ≃* End (C.obj i) := InducedCategory.endEquiv
  exact IsFreeGroup.ofMulEquiv (e.trans
    (FundamentalGroup.fundamentalGroupMulEquivOfPath (C.spokePath i (C.mem_chart_index x))))

end DoubleOverlapCover

end TopologyByExample.FinitePoset

end

end _Consolidated_011

-- Source: TopologyByExample.Slices.FiniteT0.VanKampenCover
section _Consolidated_012

/-!
# Free fundamental groups for a double-overlap cover

The graph of overlaps computes the freeness of each vertex group, after restricting
to the path component of the basepoint if necessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FinitePoset

universe u

namespace DoubleOverlapCover

variable {X ι : Type u} [TopologicalSpace X] (C : DoubleOverlapCover X ι)

/-- The index set of charts contained in a given path component. -/
abbrev ComponentIndices (x : X) := {i : ι // C.chart i ⊆ pathComponent x}

theorem chart_subset_pathComponent_of_mem {x y : X} {i : ι} (hi : y ∈ C.chart i)
    (hy : y ∈ pathComponent x) : C.chart i ⊆ pathComponent x := by
  let _ := C.simplyConnected_chart i
  intro z hz
  exact hy.trans ((PathConnectedSpace.joined (⟨y, hi⟩ : C.chart i) ⟨z, hz⟩).map
    continuous_subtypeVal)

/-- Restrict the cover to the charts lying inside the path component of the basepoint. -/
def restrictPathComponent (x : X) :
    DoubleOverlapCover (pathComponent x) (C.ComponentIndices x) where
  chart i := Subtype.val ⁻¹' C.chart i.val
  open_chart i := (C.open_chart i.val).preimage continuous_subtypeVal
  simplyConnected_chart i := by
    let _ := C.simplyConnected_chart i.val
    let e : (Subtype.val ⁻¹' C.chart i.val : Set (pathComponent x)) ≃ₜ C.chart i.val :=
      { toFun := fun z ↦ ⟨z.val.val, z.property⟩
        invFun := fun z ↦ ⟨⟨z.val, i.property z.property⟩, z.property⟩
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _ }
    exact e.toHomotopyEquiv.simplyConnectedSpace
  index y :=
    ⟨C.index y.val, C.chart_subset_pathComponent_of_mem (C.mem_chart_index y.val) y.property⟩
  mem_chart_index y := C.mem_chart_index y.val
  not_mem_three {i j k y} hij hik hjk hi hj :=
    C.not_mem_three (fun h ↦ hij (Subtype.ext h)) (fun h ↦ hik (Subtype.ext h))
      (fun h ↦ hjk (Subtype.ext h)) hi hj

include C in
/-- Each vertex group of a locally path-connected space with this cover is free. -/
theorem isFreeGroup_fundamentalGroup_at [LocallyPathConnectedSpace X] [LinearOrder ι] (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  let _ : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  let _ : LocallyPathConnectedSpace (pathComponent x) :=
    (IsClopen.pathComponent x).isOpen.locallyPathConnectedSpace
  let _ : IsFreeGroup (FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩) :=
    (C.restrictPathComponent x).isFreeGroup_fundamentalGroup ⟨x, mem_pathComponent_self x⟩
  exact IsFreeGroup.ofMulEquiv (FiniteT0.pathComponentFundamentalGroupEquiv x)

/-- A finite open cover of multiplicity at most two by contractible sets gives a free
fundamental group at every point of a locally path-connected space. -/
theorem of_finite_contractible_cover {X ι : Type u} [TopologicalSpace X]
    [LocallyPathConnectedSpace X] [Finite ι] (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hU : (⋃ i, U i) = univ) (hc : ∀ i, ContractibleSpace (U i))
    (hm : ∀ x : X, {i | x ∈ U i}.ncard ≤ 2) (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  classical
  let _ := Fintype.ofFinite ι
  let e := Fintype.equivFin ι
  let _ : LinearOrder ι := LinearOrder.lift' e e.injective
  have existsIndex (y : X) : ∃ i, y ∈ U i :=
    mem_iUnion.mp (hU ▸ mem_univ y)
  let D : DoubleOverlapCover X ι :=
    { chart := U
      open_chart := ho
      simplyConnected_chart := fun i ↦ by
        let _ := hc i
        infer_instance
      index := fun y ↦ (existsIndex y).choose
      mem_chart_index := fun y ↦ (existsIndex y).choose_spec
      not_mem_three := fun {i j k y} hij hik hjk hi hj hk ↦ by
        have hs : ({i, j, k} : Set ι) ⊆ {l | y ∈ U l} := by
          intro l hl
          simp only [mem_insert_iff, mem_singleton_iff] at hl
          rcases hl with rfl | rfl | rfl
          exacts [hi, hj, hk]
        have hcard := (ncard_le_ncard hs).trans (hm y)
        rw [ncard_insert_of_notMem (by simp [hij, hik]), ncard_pair hjk] at hcard
        omega }
  exact D.isFreeGroup_fundamentalGroup_at x

end DoubleOverlapCover

/-- The double-overlap cover theorem for locally path-connected spaces. -/
theorem doubleOverlapCoverFreeFundamentalGroup : DoubleOverlapCoverFreeFundamentalGroup.{u} := by
  intro X _ _ ι _ U ho hU hc hm x
  exact DoubleOverlapCover.of_finite_contractible_cover U ho hU hc hm x

end TopologyByExample.FinitePoset

end

end _Consolidated_012

-- Source: TopologyByExample.Slices.FiniteT0.WitnessCode
section _Consolidated_013

/-!
# Witnesses for the projected finite T₀ rows

The finite-space study projects the 32 coordinates of `TopologyByExample.FinitePoset.Property`
onto the 23 that are not homotopy invariants of the fundamental group or of homology
(`projected`). A row of 23 values is *realised* when some finite T₀ space has exactly these
values (`realisedProjections`). A row is encoded by a natural number below `2 ^ 23`, whose bit
`i` is the value of coordinate `i` (`wordRow`).

`Code.realisesWord_of` reduces the realisation of a row by the space of a poset code to the
seventeen cheap tests of `Slices.FiniteT0.Decide`, computed together (`Code.cheapAgrees`), the
computed Euler number, and the six remaining coordinates; the generated witness modules supply
these from dismantling certificates, explicit maps given as lists of labels (`Code.isMapList`),
and the map-search certificates of `Slices.FiniteT0.MapSearchCode`. `le_ncard_of_allRealised`
turns a duplicate-free list of realised words into a lower bound for the number of realised rows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology

/-- The 23 projected coordinates: all but the nine coordinates about the fundamental group and
homology. -/
def projected : Fin 23 → Property :=
  ![.discrete, .indiscrete, .empty, .sizeOne, .almostDiscrete, .uniquelyHomogeneous, .rigid,
    .abelianHomeomorphismGroup, .normal, .completelyNormal, .semiregular,
    .extremallyDisconnected, .dimAtMostOne, .connected, .hereditarilyConnected, .hyperconnected,
    .ultraconnected, .biconnected, .hasDispersionPoint, .fixedPointProperty,
    .homeomorphismFixedPointProperty, .hSpace, .eulerCharacteristicZero]

/-- The number whose digits in base `2 ^ 200`, least significant first, are the entries of the
list. Generated files write long numerals this way, to keep their lines short. -/
def ofLimbs : List ℕ → ℕ
  | [] => 0
  | a :: l => a + 2 ^ 200 * ofLimbs l

/-- The rows of projected values realised by finite T₀ spaces. -/
def realisedProjections : Set (Slices.Row 23) :=
  {r | ∃ (X : Type) (_ : TopologicalSpace X), Finite X ∧ T0Space X ∧
    ∀ i, (projected i).holds X ↔ r i = true}

/-- The row encoded by `w`: coordinate `i` has the value of bit `i`. -/
def wordRow (w : ℕ) : Slices.Row 23 := fun i ↦ w.testBit i

/-- Every word of the list encodes a realised row. -/
def AllRealised (l : List ℕ) : Prop := ∀ w ∈ l, wordRow w ∈ realisedProjections

theorem AllRealised.nil : AllRealised [] := by simp only [AllRealised, List.not_mem_nil,
    IsEmpty.forall_iff, implies_true]

theorem AllRealised.cons {w : ℕ} {l : List ℕ} (hw : wordRow w ∈ realisedProjections)
    (hl : AllRealised l) : AllRealised (w :: l) :=
  List.forall_mem_cons.mpr ⟨hw, hl⟩

theorem AllRealised.append {l l' : List ℕ} (hl : AllRealised l) (hl' : AllRealised l') :
    AllRealised (l ++ l') :=
  List.forall_mem_append.mpr ⟨hl, hl'⟩

/-- **Lower bound.** A duplicate-free list of realised words below `2 ^ 23` gives as many
realised rows. -/
theorem le_ncard_of_allRealised {l : List ℕ} (hl : AllRealised l) (hnd : l.Nodup)
    (hlt : ∀ w ∈ l, w < 2 ^ 23) : l.length ≤ realisedProjections.ncard := by
  have hmem (i : Fin l.length) : l.getD i 0 ∈ l := by
    rw [List.getD_eq_getElem _ _ i.isLt]
    exact List.getElem_mem _
  refine Slices.Sparse.le_ncard_of_witnesses _ (fun i ↦ wordRow (l.getD i 0))
    (Slices.Sparse.bitRows_injective (fun i : Fin l.length ↦ l.getD i 0)
      (fun i ↦ hlt _ (hmem i)) fun i j hij ↦ ?_) fun i ↦ hl _ (hmem i)
  simp only [List.getD_eq_getElem _ _ i.isLt, List.getD_eq_getElem _ _ j.isLt] at hij
  exact Fin.ext ((List.Nodup.getElem_inj_iff hnd).mp hij)

namespace Code

/-- The space of the code `c` realises the row encoded by `w`. -/
def RealisesWord (c : Code) (w : ℕ) : Prop :=
  ∀ i : Fin 23, (projected i).holds c.Space ↔ w.testBit i = true

theorem RealisesWord.mem {c : Code} {w : ℕ} (h : c.RealisesWord w) :
    wordRow w ∈ realisedProjections :=
  ⟨c.Space, inferInstance, inferInstance, inferInstance, h⟩

/-- The seventeen cheap tests agree with the bits of `w`. -/
def cheapAgrees (c : Code) (w : ℕ) : Bool :=
  c.checkDiscrete == bit w 0 && c.checkIndiscrete == bit w 1 && c.checkEmpty == bit w 2 &&
    c.checkSizeOne == bit w 3 && c.checkAlmostDiscrete == bit w 4 &&
    c.checkUniquelyHomogeneous == bit w 5 && c.checkNormal == bit w 8 &&
    c.checkCompletelyNormal == bit w 9 && c.checkSemiregular == bit w 10 &&
    c.checkExtremallyDisconnected == bit w 11 && c.checkDimAtMostOne == bit w 12 &&
    c.checkConnected == bit w 13 && c.checkHereditarilyConnected == bit w 14 &&
    c.checkHyperconnected == bit w 15 && c.checkUltraconnected == bit w 16 &&
    c.checkBiconnected == bit w 17 && c.checkDispersionPoint == bit w 18

private theorem cheap_case {c : Code} {p : Property} {b : Bool} {w j : ℕ}
    (hp : c.cheapCheck p = some b) (hb : b = bit w j) : p.holds c.Space ↔ w.testBit j = true := by
  rw [holds_iff_of_cheapCheck hp, hb, bit_eq_testBit]

/-- A proposition that holds agrees with a set bit. -/
theorem iff_bit_of_true {P : Prop} {w j : ℕ} (h : P) (hb : bit w j = true) :
    P ↔ w.testBit j = true :=
  iff_of_true h (by rwa [← bit_eq_testBit])

/-- A proposition that fails agrees with a clear bit. -/
theorem iff_bit_of_false {P : Prop} {w j : ℕ} (h : ¬P) (hb : bit w j = false) :
    P ↔ w.testBit j = true :=
  iff_of_false h (by rw [← bit_eq_testBit, hb]; decide)

/-- **Realisation from the cheap tests and six further coordinates.** -/
theorem realisesWord_of (c : Code) (w : ℕ) (hcheap : c.cheapAgrees w = true)
    (hrigid : RigidSpace c.Space ↔ w.testBit 6 = true)
    (habel : AbelianHomeomorphismGroup c.Space ↔ w.testBit 7 = true)
    (hfpp : FixedPointProperty c.Space ↔ w.testBit 19 = true)
    (hhfpp : HomeomorphismFixedPointProperty c.Space ↔ w.testBit 20 = true)
    (hh : AdmitsHSpaceStructure c.Space ↔ w.testBit 21 = true)
    (heuler : (c.euler == 0) = bit w 22) : c.RealisesWord w := by
  simp only [cheapAgrees, Bool.and_eq_true, beq_iff_eq] at hcheap
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩, h5⟩, h8⟩, h9⟩, h10⟩, h11⟩, h12⟩, h13⟩, h14⟩,
    h15⟩, h16⟩, h17⟩, h18⟩ := hcheap
  intro i
  fin_cases i
  exacts [cheap_case (p := .discrete) rfl h0, cheap_case (p := .indiscrete) rfl h1,
    cheap_case (p := .empty) rfl h2, cheap_case (p := .sizeOne) rfl h3,
    cheap_case (p := .almostDiscrete) rfl h4, cheap_case (p := .uniquelyHomogeneous) rfl h5,
    hrigid, habel, cheap_case (p := .normal) rfl h8, cheap_case (p := .completelyNormal) rfl h9,
    cheap_case (p := .semiregular) rfl h10, cheap_case (p := .extremallyDisconnected) rfl h11,
    cheap_case (p := .dimAtMostOne) rfl h12, cheap_case (p := .connected) rfl h13,
    cheap_case (p := .hereditarilyConnected) rfl h14, cheap_case (p := .hyperconnected) rfl h15,
    cheap_case (p := .ultraconnected) rfl h16, cheap_case (p := .biconnected) rfl h17,
    cheap_case (p := .hasDispersionPoint) rfl h18, hfpp, hhfpp, hh,
    (c.eulerCharacteristicZeroSpace_iff).trans (by
      rw [← bit_eq_testBit, ← heuler, beq_iff_eq])]

/-! ### The map properties of a code, from the order tests -/

variable {c : Code}

theorem rigidSpace_of_orderRigid (h : OrderRigid c.Space) : RigidSpace c.Space :=
  rigidSpace_iff.mpr h

theorem not_rigidSpace_of_not_orderRigid (h : ¬OrderRigid c.Space) : ¬RigidSpace c.Space :=
  fun h' ↦ h (rigidSpace_iff.mp h')

theorem abelian_of_orderAutomorphismsCommute (h : OrderAutomorphismsCommute c.Space) :
    AbelianHomeomorphismGroup c.Space :=
  abelianHomeomorphismGroup_iff.mpr h

theorem not_abelian_of_not_orderAutomorphismsCommute (h : ¬OrderAutomorphismsCommute c.Space) :
    ¬AbelianHomeomorphismGroup c.Space :=
  fun h' ↦ h (abelianHomeomorphismGroup_iff.mp h')

theorem hfpp_of_orderAutomorphismFixedPointProperty
    (h : OrderAutomorphismFixedPointProperty c.Space) :
    HomeomorphismFixedPointProperty c.Space :=
  homeomorphismFixedPointProperty_iff.mpr h

theorem not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (h : ¬OrderAutomorphismFixedPointProperty c.Space) :
    ¬HomeomorphismFixedPointProperty c.Space :=
  fun h' ↦ h (homeomorphismFixedPointProperty_iff.mp h')

theorem fpp_of_orderFixedPointProperty (h : OrderFixedPointProperty c.Space) :
    FixedPointProperty c.Space :=
  fixedPointProperty_iff.mpr h

theorem not_fpp_of_not_orderFixedPointProperty (h : ¬OrderFixedPointProperty c.Space) :
    ¬FixedPointProperty c.Space :=
  fun h' ↦ h (fixedPointProperty_iff.mp h')

/-! ### Explicit maps given as lists of labels -/

variable (c) in
/-- Whether the list `g` gives a self-map of the points of `c`: point `i` goes to `g[i]`. -/
def isMapList (g : List ℕ) : Bool :=
  Nat.beq g.length c.n && allIdx (fun _ v ↦ Nat.blt v c.n) g 0

variable (c) in
/-- Whether the map `g` preserves the order. -/
def monotoneList (g : List ℕ) : Bool :=
  allIdx (fun j r ↦ allIdx (fun i v ↦ !bit r i || bit (c.row (g.getD j 0)) v) g 0) c.rows 0

variable (c) in
/-- Whether the map `g` reflects the order. -/
def reflectsList (g : List ℕ) : Bool :=
  allIdx (fun j r ↦ allIdx (fun i v ↦ bit r i || !bit (c.row (g.getD j 0)) v) g 0) c.rows 0

/-- Whether the map `g` moves every point. -/
def freeList (g : List ℕ) : Bool := allIdx (fun i v ↦ !Nat.beq v i) g 0

/-- Whether the map `g` moves some point. -/
def movesList (g : List ℕ) : Bool := anyIdx (fun i v ↦ !Nat.beq v i) g 0

/-- Whether the maps `g` and `k` fail to commute at some point. -/
def noncommuteList (g k : List ℕ) : Bool :=
  anyIdx (fun i v ↦ !Nat.beq (g.getD v 0) (k.getD (g.getD i 0) 0)) k 0

/-- The self-map of the points of `c` given by a checked list. -/
def mapOfList {g : List ℕ} (hg : c.isMapList g = true) (x : c.Space) : c.Space :=
  ⟨g.getD x.val 0, by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    have hx : x.val < g.length := hg.1 ▸ x.lt
    have := allIdx_eq_true.mp hg.2 x.val hx
    rw [List.getD_eq_getElem _ _ hx]
    simpa only [gt_iff_lt, Nat.blt_eq] using this⟩

theorem monotone_mapOfList {g : List ℕ} (hg : c.isMapList g = true)
    (hm : c.monotoneList g = true) (a b : c.Space) (hab : a ≤ b) :
    c.mapOfList hg a ≤ c.mapOfList hg b := by
  have hlen : g.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    exact hg.1
  have hb := (allIdx_points (P := fun b : c.Space ↦ allIdx (fun i v ↦ !bit (c.row b.val) i ||
      bit (c.row (g.getD b.val 0)) v) g 0 = true) fun _ ↦ Iff.rfl).mp hm b
  have ha := allIdx_eq_true.mp hb a.val (hlen ▸ a.lt)
  rw [Nat.zero_add, ← List.getD_eq_getElem _ 0] at ha
  simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at ha
  rcases ha with ha | ha
  · exact absurd hab (by rw [Code.le_iff_testBit, ha]; decide)
  · exact ha

theorem reflects_mapOfList {g : List ℕ} (hg : c.isMapList g = true)
    (hr : c.reflectsList g = true) (a b : c.Space) (hab : c.mapOfList hg a ≤ c.mapOfList hg b) :
    a ≤ b := by
  have hlen : g.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    exact hg.1
  have hb := (allIdx_points (P := fun b : c.Space ↦ allIdx (fun i v ↦ bit (c.row b.val) i ||
      !bit (c.row (g.getD b.val 0)) v) g 0 = true) fun _ ↦ Iff.rfl).mp hr b
  have ha := allIdx_eq_true.mp hb a.val (hlen ▸ a.lt)
  rw [Nat.zero_add, ← List.getD_eq_getElem _ 0] at ha
  simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at ha
  rcases ha with ha | ha
  · exact ha
  · exact absurd hab (by rw [Code.le_iff_testBit]; exact fun h ↦ by simp_all [mapOfList])

/-- **No fixed-point property from an explicit monotone map without fixed points.** -/
theorem not_orderFixedPointProperty_of_lists {g : List ℕ} (hg : c.isMapList g = true)
    (hm : c.monotoneList g = true) (hfree : freeList g = true) :
    ¬OrderFixedPointProperty c.Space := by
  intro h
  obtain ⟨x, hx⟩ := h (c.mapOfList hg) (monotone_mapOfList hg hm)
  have hlen : g.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    exact hg.1
  have := allIdx_eq_true.mp hfree x.val (hlen ▸ x.lt)
  rw [Nat.zero_add, ← List.getD_eq_getElem _ 0] at this
  have hv : g.getD x.val 0 = x.val := congrArg Space.val hx
  rw [hv] at this
  simp only [Nat.beq_refl, Bool.not_true, Bool.false_eq_true] at this

/-- An order automorphism from a list checked to be a monotone and order-reflecting
self-map. -/
theorem exists_perm_of_lists {g : List ℕ} (hg : c.isMapList g = true)
    (hm : c.monotoneList g = true) (hr : c.reflectsList g = true) :
    ∃ σ : Equiv.Perm c.Space, PreservesOrder σ ∧ ∀ x, (σ x).val = g.getD x.val 0 := by
  have hinj : Function.Injective (c.mapOfList hg) := fun a b hab ↦
    le_antisymm (reflects_mapOfList hg hr a b hab.le) (reflects_mapOfList hg hr b a hab.ge)
  let σ := Equiv.ofBijective _ (Finite.injective_iff_bijective.mp hinj)
  exact ⟨σ, fun a b ↦ ⟨reflects_mapOfList hg hr a b, monotone_mapOfList hg hm a b⟩,
    fun _ ↦ rfl⟩

/-- **Failure of rigidity from an explicit automorphism moving a point.** -/
theorem not_orderRigid_of_lists {g : List ℕ} (hg : c.isMapList g = true)
    (hm : c.monotoneList g = true) (hr : c.reflectsList g = true)
    (hmove : movesList g = true) : ¬OrderRigid c.Space := by
  obtain ⟨σ, hσ, hval⟩ := exists_perm_of_lists hg hm hr
  intro h
  obtain ⟨i, hi, hne⟩ := anyIdx_eq_true.mp hmove
  have hlen : g.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    exact hg.1
  have := hval ⟨i, hlen ▸ hi⟩
  rw [h σ hσ, List.getD_eq_getElem _ _ hi] at this
  simp only [Nat.zero_add] at hne
  rw [← this] at hne
  simp only [Nat.beq_refl, Bool.not_true, Bool.false_eq_true] at hne

/-- **Failure of the fixed-point property for automorphisms from an explicit automorphism
without fixed points.** -/
theorem not_orderAutomorphismFixedPointProperty_of_lists {g : List ℕ}
    (hg : c.isMapList g = true) (hm : c.monotoneList g = true) (hr : c.reflectsList g = true)
    (hfree : freeList g = true) : ¬OrderAutomorphismFixedPointProperty c.Space := by
  obtain ⟨σ, hσ, hval⟩ := exists_perm_of_lists hg hm hr
  intro h
  obtain ⟨x, hx⟩ := h σ hσ
  have hlen : g.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    exact hg.1
  have := allIdx_eq_true.mp hfree x.val (hlen ▸ x.lt)
  rw [Nat.zero_add, ← List.getD_eq_getElem _ 0, ← hval, hx] at this
  simp only [Nat.beq_refl, Bool.not_true, Bool.false_eq_true] at this

/-- **Failure of commutation from two explicit automorphisms that do not commute.** -/
theorem not_orderAutomorphismsCommute_of_lists {g k : List ℕ}
    (hg : c.isMapList g = true) (hgm : c.monotoneList g = true) (hgr : c.reflectsList g = true)
    (hk : c.isMapList k = true) (hkm : c.monotoneList k = true) (hkr : c.reflectsList k = true)
    (hnc : noncommuteList g k = true) : ¬OrderAutomorphismsCommute c.Space := by
  obtain ⟨σ, hσ, hσv⟩ := exists_perm_of_lists hg hgm hgr
  obtain ⟨τ, hτ, hτv⟩ := exists_perm_of_lists hk hkm hkr
  intro h
  obtain ⟨i, hi, hne⟩ := anyIdx_eq_true.mp hnc
  have hlen : k.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hk
    exact hk.1
  let x : c.Space := ⟨i, hlen ▸ hi⟩
  have hcomm := congrArg Space.val (h σ τ hσ hτ x)
  rw [hσv, hτv, hτv, hσv] at hcomm
  simp only [Nat.zero_add, ← List.getD_eq_getElem _ 0 hi] at hne
  rw [hcomm] at hne
  simp only [List.getD_eq_getElem?_getD, Nat.beq_refl, Bool.not_true, Bool.false_eq_true, x] at hne

/-- The empty space has no fixed-point property and every automorphism property but the
fixed-point property for homeomorphisms. -/
theorem not_fpp_of_n_eq_zero (h : c.n = 0) : ¬FixedPointProperty c.Space := by
  intro hf
  obtain ⟨x, -⟩ := hf.out id continuous_id
  exact absurd x.lt (by omega)

/-- An empty code is rigid. -/
theorem rigidSpace_of_n_eq_zero (h : c.n = 0) : RigidSpace c.Space :=
  ⟨fun e ↦ Homeomorph.ext fun x ↦ absurd x.lt (by omega)⟩

/-- An empty code has commuting homeomorphisms. -/
theorem abelian_of_n_eq_zero (h : c.n = 0) : AbelianHomeomorphismGroup c.Space :=
  ⟨fun e f ↦ Homeomorph.ext fun x ↦ absurd x.lt (by omega)⟩

/-- An empty code has no homeomorphism with a fixed point. -/
theorem not_hfpp_of_n_eq_zero (h : c.n = 0) : ¬HomeomorphismFixedPointProperty c.Space := by
  intro hf
  obtain ⟨x, -⟩ := hf.out (Homeomorph.refl _)
  exact absurd x.lt (by omega)

end Code

end TopologyByExample.FinitePoset

end

end _Consolidated_013

-- Source: TopologyByExample.Slices.FiniteT0.UpperBoundDefs
section _Consolidated_014

/-!
# Valid clauses over the projected finite T₀ coordinates

A clause over the 23 projected coordinates (`projected`) is *valid* when every finite T₀ space
satisfies one of its literals (`ClauseValid`). Every realised row satisfies every valid clause
(`ClauseValid.satisfies`), so a certificate covering the models of a list of valid clauses bounds
the number of realised rows.

A finite T₀ space carries the topology of upper sets of its specialization order, so a clause
holding for every finite partial order with the topology of upper sets is valid
(`ClauseValid.of_poset`). The lemmas `projected_*` evaluate the coordinates, so that `simp`
turns the clause into a disjunction of named properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology Slices.Sparse

/-- The literal `l` agrees with the space `X`: coordinate `l.1` holds exactly when `l.2` is
true. -/
def LitHolds (X : Type*) [TopologicalSpace X] (l : Slices.Sparse.Literal 23) : Prop :=
  (projected l.1).holds X ↔ l.2 = true

/-- A clause over the projected coordinates holds in every finite T₀ space. -/
def ClauseValid (cl : List (Slices.Sparse.Literal 23)) : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [Finite X] [T0Space X], ∃ l ∈ cl, LitHolds X l

/-- A valid clause is satisfied by every realised row. -/
theorem ClauseValid.satisfies {cl : List (Slices.Sparse.Literal 23)} (h : ClauseValid cl)
    {r : Slices.Row 23} (hr : r ∈ realisedProjections) : Satisfies cl r := by
  obtain ⟨X, _, _, _, hX⟩ := hr
  obtain ⟨l, hl, hlX⟩ := h X
  refine ⟨l, hl, ?_⟩
  have := (hX l.1).symm.trans hlX
  cases h1 : r l.1 <;> cases h2 : l.2 <;> simp_all

/-- A clause holding for every finite partial order with the topology of upper sets is valid. -/
theorem ClauseValid.of_poset {cl : List (Slices.Sparse.Literal 23)}
    (h : ∀ (α : Type) [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α] [Finite α],
      ∃ l ∈ cl, LitHolds α l) : ClauseValid cl := by
  intro X _ _ _
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  exact h X

/-! ### Evaluating the coordinates -/

@[simp] theorem projected_0 : projected 0 = .discrete := rfl
@[simp] theorem projected_1 : projected 1 = .indiscrete := rfl
@[simp] theorem projected_2 : projected 2 = .empty := rfl
@[simp] theorem projected_3 : projected 3 = .sizeOne := rfl
@[simp] theorem projected_4 : projected 4 = .almostDiscrete := rfl
@[simp] theorem projected_5 : projected 5 = .uniquelyHomogeneous := rfl
@[simp] theorem projected_6 : projected 6 = .rigid := rfl
@[simp] theorem projected_7 : projected 7 = .abelianHomeomorphismGroup := rfl
@[simp] theorem projected_8 : projected 8 = .normal := rfl
@[simp] theorem projected_9 : projected 9 = .completelyNormal := rfl
@[simp] theorem projected_10 : projected 10 = .semiregular := rfl
@[simp] theorem projected_11 : projected 11 = .extremallyDisconnected := rfl
@[simp] theorem projected_12 : projected 12 = .dimAtMostOne := rfl
@[simp] theorem projected_13 : projected 13 = .connected := rfl
@[simp] theorem projected_14 : projected 14 = .hereditarilyConnected := rfl
@[simp] theorem projected_15 : projected 15 = .hyperconnected := rfl
@[simp] theorem projected_16 : projected 16 = .ultraconnected := rfl
@[simp] theorem projected_17 : projected 17 = .biconnected := rfl
@[simp] theorem projected_18 : projected 18 = .hasDispersionPoint := rfl
@[simp] theorem projected_19 : projected 19 = .fixedPointProperty := rfl
@[simp] theorem projected_20 : projected 20 = .homeomorphismFixedPointProperty := rfl
@[simp] theorem projected_21 : projected 21 = .hSpace := rfl
@[simp] theorem projected_22 : projected 22 = .eulerCharacteristicZero := rfl

/-- `simp` lemmas turning a clause into a disjunction of named properties. -/
theorem exists_mem_clause_cons {X : Type*} [TopologicalSpace X] (l : Slices.Sparse.Literal 23)
    (cl : List (Slices.Sparse.Literal 23)) :
    (∃ m ∈ l :: cl, LitHolds X m) ↔ LitHolds X l ∨ ∃ m ∈ cl, LitHolds X m := by
  simp only [List.mem_cons, exists_eq_or_imp, Prod.exists, Bool.exists_bool]

theorem litHolds_true {X : Type*} [TopologicalSpace X] (i : Fin 23) :
    LitHolds X (i, true) ↔ (projected i).holds X := by
  simp only [LitHolds, iff_true]

theorem litHolds_false {X : Type*} [TopologicalSpace X] (i : Fin 23) :
    LitHolds X (i, false) ↔ ¬(projected i).holds X := by
  simp only [LitHolds, Bool.false_eq_true, iff_false]

/-- Turn the goal `∃ l ∈ cl, LitHolds α l` for an explicit clause `cl` into the disjunction of
the named properties of its literals. -/
syntax (name := clauseSimp) "clause_simp" : tactic

macro_rules
  | `(tactic| clause_simp) => `(tactic| simp only [exists_mem_clause_cons, List.not_mem_nil,
  false_and, exists_false, or_false, litHolds_true, litHolds_false, projected_0, projected_1,
  projected_2, projected_3, projected_4, projected_5, projected_6, projected_7, projected_8,
  projected_9, projected_10, projected_11, projected_12, projected_13, projected_14, projected_15,
  projected_16, projected_17, projected_18, projected_19, projected_20, projected_21,
  projected_22, Property.holds])

end TopologyByExample.FinitePoset

end

end _Consolidated_014

-- Source: TopologyByExample.Slices.FiniteT0.UpperBound
section _Consolidated_015

/-!
# At most 230 projected finite T₀ rows

The 52 clauses of `upperClauses` over the 23 projected coordinates are satisfied by
exactly 230 rows, those of `allowedWords`. A decision tree on the coordinates
(`upperCertificate`), checked by `decide +kernel`, shows that every row satisfying the
clauses is one of them. Hence, if every clause is valid for finite T₀ spaces, at most
230 rows of projected values are realised (`ncard_realisedProjections_le_of_valid`).

GENERATED by `tools/gen_finite_t0_upper_bound.py`. Do not edit by hand: change the
generator and regenerate.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.UpperBound

open Slices.Sparse

/-- The clauses of the upper bound; clause `j` is proved valid by the theorem
`clause_…` listed at position `j` of the generator's table. -/
def upperClauses : List (List (Slices.Sparse.Literal 23)) :=
  [[(0, false), (4, false)], [(0, false), (9, true)], [(0, false), (10, true)],
  [(0, false), (11, true)], [(0, true), (5, false)], [(1, false), (5, true)],
  [(1, false), (17, true)], [(1, true), (2, false)], [(1, true), (3, false)],
  [(2, false), (18, false)], [(2, false), (22, true)], [(3, false), (18, true)],
  [(4, false), (9, true)], [(4, false), (20, true)], [(5, false), (7, true)],
  [(6, false), (7, true)], [(6, true), (14, false)], [(8, false), (12, true)],
  [(8, true), (9, false)], [(8, true), (16, false)], [(9, true), (14, false)],
  [(11, true), (15, false)], [(13, true), (15, false)], [(13, true), (16, false)],
  [(13, true), (17, false)], [(13, true), (19, false)], [(14, false), (15, true)],
  [(17, true), (18, false)], [(19, false), (20, true)], [(0, false), (3, true), (20, false)],
  [(0, false), (5, true), (7, false)], [(0, true), (8, false), (22, false)],
  [(0, true), (10, false), (11, false)], [(0, true), (11, false), (21, true)],
  [(1, true), (6, false), (20, true)], [(2, true), (8, false), (21, true)],
  [(2, true), (11, false), (22, false)], [(4, false), (10, true), (11, true)],
  [(4, false), (16, false), (18, true)], [(4, true), (11, true), (17, false)],
  [(6, false), (14, true), (18, false)], [(7, false), (12, true), (18, false)],
  [(8, false), (13, false), (16, true)], [(9, false), (14, true), (15, false)],
  [(9, true), (17, false), (18, true)], [(11, false), (13, false), (15, true)],
  [(13, false), (19, true), (21, false)], [(13, false), (21, false), (22, false)],
  [(0, true), (4, true), (8, false), (18, false)],
  [(0, true), (6, false), (9, false), (10, false)],
  [(7, true), (8, true), (12, false), (18, false)],
  [(0, true), (7, false), (9, false), (10, false), (20, true)]]

/-- The words of the rows allowed by the clauses: bit `i` is coordinate `i`. -/
def allowedWords : List ℕ :=
  [0, 128, 1024, 1152, 4096, 4224, 5120, 5248, 8192, 8320, 9216, 9344, 12288, 12416, 13312, 13440,
  1048576, 1048704, 1048768, 1049600, 1049728, 1049792, 1052672, 1052800, 1052864, 1053696,
  1053824, 1053888, 1056768, 1056896, 1056960, 1057792, 1057920, 1057984, 1060864, 1060992,
  1061056, 1061888, 1062016, 1062080, 1581056, 1581184, 1581248, 1582080, 1582208, 1582272,
  1585152, 1585280, 1585344, 1586176, 1586304, 1586368, 2097152, 2097280, 2098176, 2098304,
  2099200, 2099328, 2101248, 2101376, 2101504, 2101632, 2102016, 2102144, 2102272, 2102400,
  2102528, 2102656, 2103040, 2103296, 2103424, 2103552, 2103680, 2104064, 2104192, 2105089,
  2105249, 3145728, 3145856, 3145920, 3146752, 3146880, 3146944, 3147776, 3147904, 3147968,
  3149824, 3149952, 3150016, 3150080, 3150208, 3150272, 3150592, 3150720, 3150784, 3150848,
  3150976, 3151040, 3151104, 3151232, 3151296, 3151616, 3151632, 3151744, 3151760, 3151872,
  3152000, 3152064, 3152128, 3152256, 3152320, 3152640, 3152656, 3152768, 3152784, 3152832,
  3152848, 3678208, 3678336, 3678400, 3679232, 3679360, 3679424, 3682304, 3682432, 3682496,
  3683328, 3683456, 3683520, 3713024, 3713152, 3713216, 3717120, 3717248, 3717312, 3748096,
  3748224, 3748288, 3748608, 3748736, 3748800, 3749120, 3749248, 3749312, 3749632, 3749760,
  3782912, 3783040, 3783104, 3800000, 3931072, 4106240, 4110464, 4142864, 4142992, 4193232,
  4194283, 4194304, 4194432, 4195328, 4195456, 4198400, 4198528, 4199424, 4199552, 4202496,
  4202624, 4203520, 4203648, 4206592, 4206720, 4207616, 4207744, 4456423, 5242880, 5243008,
  5243072, 5243904, 5244032, 5244096, 5246976, 5247104, 5247168, 5248000, 5248128, 5248192,
  5251072, 5251200, 5251264, 5252096, 5252224, 5252288, 5255168, 5255296, 5255360, 5256192,
  5256320, 5256384, 5775360, 5775488, 5775552, 5776384, 5776512, 5776576, 5779456, 5779584,
  5779648, 5780480, 5780608, 5780672, 6291456, 6291584, 6292480, 6292608, 6295552, 6295680,
  6296576, 6296704, 7340032, 7340160, 7340224, 7341056, 7341184, 7341248, 7344128, 7344256,
  7344320, 7345152, 7345280, 7345344]

/-- The allowed rows. -/
def allowedRows (j : Fin 230) : Slices.Row 23 := fun i ↦
  (allowedWords.getD j 0).testBit i

/-- The clauses, indexed. -/
def clauseAt (j : Fin 52) : List (Slices.Sparse.Literal 23) := upperClauses.getD j []

/-- The decision tree covering the models of the clauses. -/
def upperCertificate : Certificate 23 230 52 :=
  (.split 0 (.split 5 (.split 1 (.split 2 (.split 3 (.split 8 (.split 9 (.split 4 (.split 14 (.split
    16 (.split 11 (.split 17 (.split 18 (.split 15 (.split 13 (.split 19 (.split 6 (.split 7 (.split
    10 (.split 12 (.split 20 (.split 21 (.split 22 (.accept 0) (.accept 157)) (.split 22 (.accept 52
    ) (.accept 210))) (.split 21 (.split 22 (.accept 16) (.accept 174)) (.split 22 (.accept 77) (
    .accept 218)))) (.split 20 (.split 21 (.split 22 (.accept 4) (.accept 161)) (.split 22 (.accept
    58) (.accept 214))) (.split 21 (.split 22 (.accept 22) (.accept 180)) (.split 22 (.accept 86) (
    .accept 224))))) (.split 12 (.split 20 (.split 21 (.split 22 (.accept 2) (.accept 159)) (.split
    22 (.accept 54) (.accept 212))) (.split 21 (.split 22 (.accept 19) (.accept 177)) (.split 22 (
    .accept 80) (.accept 221)))) (.split 20 (.split 21 (.split 22 (.accept 6) (.accept 163)) (.split
    22 (.accept 64) (.accept 216))) (.split 21 (.split 22 (.accept 25) (.accept 183)) (.split 22 (
    .accept 95) (.accept 227)))))) (.split 10 (.split 12 (.split 20 (.split 21 (.split 22 (.accept 1
    ) (.accept 158)) (.split 22 (.accept 53) (.accept 211))) (.split 21 (.split 22 (.accept 17) (
    .accept 175)) (.split 22 (.accept 78) (.accept 219)))) (.split 20 (.split 21 (.split 22 (.accept
    5) (.accept 162)) (.split 22 (.accept 59) (.accept 215))) (.split 21 (.split 22 (.accept 23) (
    .accept 181)) (.split 22 (.accept 87) (.accept 225))))) (.split 12 (.split 20 (.split 21 (.split
    22 (.accept 3) (.accept 160)) (.split 22 (.accept 55) (.accept 213))) (.split 21 (.split 22 (
    .accept 20) (.accept 178)) (.split 22 (.accept 81) (.accept 222)))) (.split 20 (.split 21 (
    .split 22 (.accept 7) (.accept 164)) (.split 22 (.accept 65) (.accept 217))) (.split 21 (.split
    22 (.accept 26) (.accept 184)) (.split 22 (.accept 96) (.accept 228))))))) (.split 7 (.reject 15
    ) (.split 20 (.reject 34) (.split 10 (.split 12 (.split 21 (.split 22 (.accept 18) (.accept 176)
    ) (.split 22 (.accept 79) (.accept 220))) (.split 21 (.split 22 (.accept 24) (.accept 182)) (
    .split 22 (.accept 88) (.accept 226)))) (.split 12 (.split 21 (.split 22 (.accept 21) (.accept
    179)) (.split 22 (.accept 82) (.accept 223))) (.split 21 (.split 22 (.accept 27) (.accept 185))
    (.split 22 (.accept 97) (.accept 229)))))))) (.reject 25)) (.split 6 (.split 19 (.split 21 (
    .split 7 (.split 10 (.split 12 (.split 20 (.split 22 (.accept 8) (.accept 165)) (.split 22 (
    .accept 28) (.accept 186))) (.split 20 (.split 22 (.accept 12) (.accept 169)) (.split 22 (
    .accept 34) (.accept 192)))) (.split 12 (.split 20 (.split 22 (.accept 10) (.accept 167)) (
    .split 22 (.accept 31) (.accept 189))) (.split 20 (.split 22 (.accept 14) (.accept 171)) (.split
    22 (.accept 37) (.accept 195))))) (.split 10 (.split 12 (.split 20 (.split 22 (.accept 9) (
    .accept 166)) (.split 22 (.accept 29) (.accept 187))) (.split 20 (.split 22 (.accept 13) (
    .accept 170)) (.split 22 (.accept 35) (.accept 193)))) (.split 12 (.split 20 (.split 22 (.accept
    11) (.accept 168)) (.split 22 (.accept 32) (.accept 190))) (.split 20 (.split 22 (.accept 15) (
    .accept 172)) (.split 22 (.accept 38) (.accept 196)))))) (.reject 46)) (.split 20 (.reject 28) (
    .split 21 (.split 7 (.split 10 (.split 12 (.split 22 (.accept 40) (.accept 198)) (.split 22 (
    .accept 46) (.accept 204))) (.split 12 (.split 22 (.accept 43) (.accept 201)) (.split 22 (
    .accept 49) (.accept 207)))) (.split 10 (.split 12 (.split 22 (.accept 41) (.accept 199)) (
    .split 22 (.accept 47) (.accept 205))) (.split 12 (.split 22 (.accept 44) (.accept 202)) (.split
    22 (.accept 50) (.accept 208))))) (.split 22 (.split 7 (.split 10 (.split 12 (.accept 117) (
    .accept 123)) (.split 12 (.accept 120) (.accept 126))) (.split 10 (.split 12 (.accept 118) (
    .accept 124)) (.split 12 (.accept 121) (.accept 127)))) (.reject 47))))) (.split 20 (.reject 34)
    (.split 7 (.reject 15) (.split 21 (.split 10 (.split 12 (.split 19 (.split 22 (.accept 30) (
    .accept 188)) (.split 22 (.accept 42) (.accept 200))) (.split 19 (.split 22 (.accept 36) (
    .accept 194)) (.split 22 (.accept 48) (.accept 206)))) (.split 12 (.split 19 (.split 22 (.accept
    33) (.accept 191)) (.split 22 (.accept 45) (.accept 203))) (.split 19 (.split 22 (.accept 39) (
    .accept 197)) (.split 22 (.accept 51) (.accept 209))))) (.split 19 (.reject 46) (.split 22 (
    .split 10 (.split 12 (.accept 119) (.accept 125)) (.split 12 (.accept 122) (.accept 128))) (
    .reject 47)))))))) (.reject 21)) (.reject 27)) (.reject 39)) (.split 21 (.reject 33) (.split 22
    (.split 10 (.split 13 (.split 17 (.split 18 (.split 19 (.split 15 (.split 6 (.split 7 (.split 12
    (.split 20 (.accept 56) (.accept 83)) (.split 20 (.accept 69) (.accept 105))) (.split 12 (.split
    20 (.accept 57) (.accept 84)) (.split 20 (.accept 70) (.accept 106)))) (.split 7 (.reject 15) (
    .split 20 (.reject 34) (.split 12 (.accept 85) (.accept 107))))) (.reject 22)) (.reject 25)) (
    .reject 27)) (.reject 24)) (.split 19 (.reject 46) (.split 20 (.reject 28) (.split 15 (.reject
    45) (.split 18 (.split 17 (.split 6 (.split 7 (.split 12 (.accept 129) (.accept 132)) (.split 12
    (.accept 130) (.accept 133))) (.split 7 (.reject 15) (.split 12 (.accept 131) (.accept 134)))) (
    .reject 44)) (.split 6 (.split 17 (.reject 27) (.split 7 (.split 12 (.accept 151) (.reject 50))
    (.split 12 (.reject 41) (.accept 152)))) (.reject 40))))))) (.reject 32)) (.reject 36)))) (
    .reject 19)) (.reject 20)) (.reject 12)) (.reject 18)) (.split 21 (.reject 35) (.split 22 (
    .split 12 (.reject 17) (.split 13 (.split 15 (.split 14 (.split 17 (.split 18 (.split 16 (.split
    19 (.split 10 (.split 4 (.split 6 (.split 7 (.split 9 (.split 11 (.split 20 (.accept 60) (
    .accept 89)) (.split 20 (.accept 71) (.accept 108))) (.split 11 (.split 20 (.accept 62) (.accept
    92)) (.split 20 (.accept 73) (.accept 111)))) (.split 9 (.split 11 (.split 20 (.accept 61) (
    .accept 90)) (.split 20 (.accept 72) (.accept 109))) (.split 11 (.split 20 (.accept 63) (.accept
    93)) (.split 20 (.accept 74) (.accept 113))))) (.split 7 (.reject 15) (.split 20 (.reject 34) (
    .split 9 (.split 11 (.accept 91) (.accept 110)) (.split 11 (.accept 94) (.accept 115)))))) (
    .split 20 (.reject 13) (.split 9 (.reject 12) (.split 11 (.reject 37) (.split 6 (.split 7 (
    .accept 112) (.accept 114)) (.split 7 (.reject 15) (.accept 116))))))) (.split 11 (.split 6 (
    .split 4 (.split 7 (.split 9 (.split 20 (.accept 66) (.accept 98)) (.split 20 (.accept 68) (
    .accept 101))) (.split 9 (.split 20 (.accept 67) (.accept 99)) (.split 20 (.reject 51) (.accept
    103)))) (.split 9 (.reject 12) (.split 20 (.reject 13) (.split 7 (.accept 102) (.accept 104)))))
    (.split 9 (.split 4 (.split 7 (.reject 15) (.split 20 (.reject 34) (.accept 100))) (.reject 12))
    (.reject 49))) (.reject 32))) (.reject 25)) (.reject 23)) (.reject 27)) (.reject 24)) (.reject
    26)) (.reject 22)) (.split 16 (.reject 42) (.split 19 (.reject 46) (.split 20 (.reject 28) (
    .split 4 (.split 18 (.split 9 (.split 14 (.split 17 (.split 11 (.split 15 (.split 6 (.split 7 (
    .split 10 (.accept 135) (.accept 141)) (.split 10 (.accept 136) (.accept 142))) (.split 7 (
    .reject 15) (.split 10 (.accept 137) (.accept 143)))) (.reject 21)) (.split 10 (.split 15 (
    .reject 45) (.split 6 (.split 7 (.accept 146) (.accept 147)) (.split 7 (.reject 15) (.accept 148
    )))) (.reject 32))) (.reject 44)) (.reject 20)) (.split 11 (.split 15 (.split 14 (.split 17 (
    .split 6 (.split 7 (.split 10 (.accept 138) (.accept 144)) (.split 10 (.accept 139) (.accept 145
    ))) (.split 7 (.reject 15) (.split 10 (.accept 140) (.reject 49)))) (.reject 39)) (.reject 26))
    (.reject 21)) (.split 15 (.reject 45) (.split 10 (.split 14 (.reject 43) (.split 6 (.reject 16)
    (.split 7 (.reject 15) (.split 17 (.accept 149) (.accept 150))))) (.reject 32))))) (.reject 48))
    (.split 9 (.reject 12) (.split 18 (.reject 38) (.split 17 (.reject 27) (.split 6 (.split 14 (
    .split 15 (.split 11 (.split 10 (.reject 37) (.split 7 (.accept 153) (.accept 154))) (.reject 45
    )) (.reject 43)) (.reject 16)) (.split 10 (.split 11 (.reject 37) (.split 14 (.reject 40) (
    .split 15 (.reject 26) (.split 7 (.reject 15) (.accept 155))))) (.reject 49)))))))))))) (.reject
    31)))) (.reject 8)) (.reject 7)) (.reject 5)) (.reject 4)) (.split 4 (.split 9 (.reject 1) (
    .split 8 (.reject 18) (.split 11 (.reject 3) (.split 12 (.reject 17) (.split 10 (.reject 2) (
    .split 13 (.split 15 (.split 14 (.split 17 (.split 1 (.split 2 (.split 3 (.split 20 (.split 19 (
    .split 6 (.split 16 (.split 18 (.split 21 (.reject 35) (.split 22 (.split 5 (.split 7 (.accept
    75) (.reject 30)) (.split 7 (.reject 14) (.accept 76))) (.reject 36))) (.reject 27)) (.reject 23
    )) (.reject 34)) (.reject 25)) (.reject 29)) (.reject 8)) (.reject 7)) (.reject 6)) (.reject 24)
    ) (.reject 26)) (.reject 22)) (.split 15 (.reject 45) (.split 14 (.reject 43) (.split 6 (.reject
    16) (.split 7 (.reject 15) (.split 5 (.reject 30) (.split 16 (.reject 42) (.split 2 (.split 21 (
    .reject 35) (.split 22 (.split 19 (.reject 46) (.split 20 (.reject 28) (.split 3 (.reject 29) (
    .split 1 (.reject 8) (.split 17 (.reject 6) (.split 18 (.reject 11) (.accept 156))))))) (.reject
    36))) (.split 1 (.reject 7) (.split 18 (.split 3 (.split 20 (.split 19 (.split 21 (.split 17 (
    .reject 6) (.split 22 (.reject 10) (.accept 173))) (.reject 46)) (.reject 28)) (.reject 29)) (
    .reject 11)) (.reject 9)))))))))))))))) (.reject 0)))

theorem upperCertificate_check :
    upperCertificate.checkMask id allowedRows clauseAt 0 0 = true := by
  decide +kernel

theorem allowedWords_length : allowedWords.length = 230 := by decide +kernel

theorem upperClauses_length : upperClauses.length = 52 := by decide +kernel

/-- **Upper bound, given the clauses.** If every clause of `upperClauses` is valid for
finite T₀ spaces, at most 230 rows of projected values are realised. -/
theorem ncard_realisedProjections_le_of_valid
    (h : ∀ cl ∈ upperClauses, ClauseValid cl) :
    realisedProjections.ncard ≤ 230 := by
  refine Slices.Sparse.ncard_le_of_cover _ allowedRows fun r hr ↦ ?_
  refine Certificate.coversMask id allowedRows clauseAt upperCertificate
    upperCertificate_check r fun j ↦ (h _ ?_).satisfies hr
  have hj : j.val < upperClauses.length := by rw [upperClauses_length]; exact j.isLt
  rw [clauseAt, List.getD_eq_getElem _ _ hj]
  exact List.getElem_mem hj

end TopologyByExample.FinitePoset.UpperBound

end

end _Consolidated_015

-- Source: TopologyByExample.Slices.FiniteT0.UpperBoundHomotopy
section _Consolidated_016

/-!
# Valid clauses from H-space structures and Euler characteristics

In a finite partial order in which every point lies below a unique maximal point, the chains
strictly above a non-maximal point form a cone on that maximal point and have chain sum zero, so
the Euler number counts the maximal points (`one_sub_chainSum_eq_card_isMax`). Extremally
disconnected finite T₀ spaces are of this kind, and normal ones are of the order-dual kind, so a
nonempty such space has nonzero Euler characteristic. In such a space the points below a maximal
point (dually, above a minimal point) form a clopen subspace deforming onto that point, which
gives an H-space structure.

A connected finite T₀ H-space is contractible, so it dismantles to a point, has the fixed-point
property and has Euler characteristic one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.UpperBound

open Set Topology FiniteT0

/-! ### Chain sums of cones -/

section Chains

variable {β : Type*} [PartialOrder β]

/-- A finite set with a greatest element has chain sum zero. -/
theorem chainSum_eq_zero_of_le {s : Finset β} {g : β} (hg : g ∈ s) (hle : ∀ x ∈ s, x ≤ g) :
    chainSum (· ≤ ·) s = 0 := by
  classical
  rw [chainSum_eq_erase (· ≤ ·) hg fun x hx h ↦ le_antisymm (hle x hx) h]
  have : (s.erase g).filter (· ≤ g) = s.erase g :=
    Finset.filter_true_of_mem fun x hx ↦ hle x (Finset.mem_of_mem_erase hx)
  rw [this, sub_self]

/-- If every point of a finite partial order lies below a unique maximal point, its Euler number
counts the maximal points. -/
theorem one_sub_chainSum_eq_card_isMax [Fintype β] [DecidablePred fun b : β ↦ IsMax b]
    (h : ∀ x a b : β, IsMax a → IsMax b → x ≤ a → x ≤ b → a = b) :
    1 - chainSum (· ≤ ·) (Finset.univ : Finset β) =
      ((Finset.univ.filter fun b : β ↦ IsMax b).card : ℤ) := by
  classical
  rw [one_sub_chainSum_eq_sum, Finset.card_filter]
  push_cast
  refine Finset.sum_congr rfl fun b _ ↦ ?_
  by_cases hb : IsMax b
  · simp only [hb, ↓reduceIte]
    rw [Finset.filter_false_of_mem fun c _ hbc ↦ hb.not_lt hbc, chainSum_empty]
  · simp only [hb, ↓reduceIte]
    obtain ⟨c, hbc⟩ := not_isMax_iff.mp hb
    obtain ⟨a, hca, ha⟩ := Finite.exists_le_maximal (p := fun _ : β ↦ True) trivial (a := c)
    have ha' : IsMax a := fun y hy ↦ ha.2 trivial hy
    refine chainSum_eq_zero_of_le (g := a)
      (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hbc.trans_le hca⟩) fun y hy ↦ ?_
    have hby : b < y := (Finset.mem_filter.mp hy).2
    obtain ⟨a', hya', ha''⟩ := Finite.exists_le_maximal (p := fun _ : β ↦ True) trivial (a := y)
    have hm : IsMax a' := fun z hz ↦ ha''.2 trivial hz
    rw [h b a a' ha' hm (hbc.le.trans hca) (hby.le.trans hya')]
    exact hya'

/-- A nonempty finite partial order in which every point lies below a unique maximal point has
positive Euler number. -/
theorem one_sub_chainSum_pos [Fintype β] [Nonempty β]
    (h : ∀ x a b : β, IsMax a → IsMax b → x ≤ a → x ≤ b → a = b) :
    0 < 1 - chainSum (· ≤ ·) (Finset.univ : Finset β) := by
  classical
  rw [one_sub_chainSum_eq_card_isMax h]
  obtain ⟨x⟩ := ‹Nonempty β›
  obtain ⟨a, -, ha⟩ := Finite.exists_le_maximal (p := fun _ : β ↦ True) trivial (a := x)
  exact_mod_cast Finset.card_pos.mpr
    ⟨a, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun y hy ↦ ha.2 trivial hy⟩⟩

end Chains

/-! ### Euler numbers -/

variable {α : Type} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α] [Finite α]

/-- The empty space has vanishing Euler characteristic. -/
theorem eulerCharacteristicZeroSpace_of_isEmpty [IsEmpty α] : EulerCharacteristicZeroSpace α := by
  have := t0Space_of_isUpperSet (α := α)
  let := Fintype.ofFinite α
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_eq_chainSum_le,
    Finset.univ_eq_empty, chainSum_empty, sub_self]

/-- A nonempty extremally disconnected finite space with the topology of upper sets has nonzero
Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace_of_extremallyDisconnected [Nonempty α]
    [ExtremallyDisconnected α] : ¬ EulerCharacteristicZeroSpace α := by
  have := t0Space_of_isUpperSet (α := α)
  let := Fintype.ofFinite α
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_eq_chainSum_le]
  have h := (extremallyDisconnected_iff_unique_maximum_above (X := α)).mp ‹_›
  exact (one_sub_chainSum_pos h).ne'

/-- A nonempty normal finite space with the topology of upper sets has nonzero Euler
characteristic. -/
theorem not_eulerCharacteristicZeroSpace_of_normalSpace [Nonempty α] [NormalSpace α] :
    ¬ EulerCharacteristicZeroSpace α := by
  have := t0Space_of_isUpperSet (α := α)
  let := Fintype.ofFinite α
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_eq_chainSum_le,
    ← chainSum_swap]
  have h := (normalSpace_iff_unique_minimum_below (X := α)).mp ‹_›
  exact (one_sub_chainSum_pos (β := αᵒᵈ) fun x a b ha hb hxa hxb ↦ h x a b ha hb hxa hxb).ne'

/-- A nonempty contractible finite space with the topology of upper sets has nonzero Euler
characteristic. -/
theorem not_eulerCharacteristicZeroSpace_of_contractibleSpace [ContractibleSpace α] :
    ¬ EulerCharacteristicZeroSpace α := by
  have := t0Space_of_isUpperSet (α := α)
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, ← ratEulerSum_card_eq_eulerNumber,
    ratEulerSum_of_contractible α Nat.card_pos]
  exact one_ne_zero

/-! ### H-space structures -/

omit [Finite α] in
/-- A clopen subspace with a greatest point gives an H-space structure. -/
theorem admitsHSpaceStructure_of_isGreatest {s : Set α} (hup : IsUpperSet s)
    (hlow : IsLowerSet s) {g : α} (hg : g ∈ s) (hle : ∀ x ∈ s, x ≤ g) :
    AdmitsHSpaceStructure α := by
  have hcl : IsClopen s := ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr hlow,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hup⟩
  have hrel := homotopicRel_of_le (f := ContinuousMap.id s)
    (g := ContinuousMap.const s ⟨g, hg⟩) fun x ↦ show x ≤ (⟨g, hg⟩ : s) from hle x x.property
  have hH : (ContinuousMap.id s).HomotopicRel (ContinuousMap.const s ⟨g, hg⟩)
      {(⟨g, hg⟩ : s)} :=
    hrel.symm.mono' fun x hx ↦ (mem_singleton_iff.mp hx : x = _)
  obtain ⟨⟨hs⟩⟩ := admitsHSpaceStructure_of_homotopicRel_const _ hH
  exact ⟨⟨FiniteT0.hSpaceOfClopenSubtype hcl hs⟩⟩

omit [Finite α] in
/-- A clopen subspace with a least point gives an H-space structure. -/
theorem admitsHSpaceStructure_of_isLeast {s : Set α} (hup : IsUpperSet s)
    (hlow : IsLowerSet s) {m : α} (hm : m ∈ s) (hle : ∀ x ∈ s, m ≤ x) :
    AdmitsHSpaceStructure α := by
  have hcl : IsClopen s := ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr hlow,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hup⟩
  have hrel := homotopicRel_of_le (f := ContinuousMap.const s (⟨m, hm⟩ : s))
    (g := ContinuousMap.id s) fun x ↦ show (⟨m, hm⟩ : s) ≤ x from hle x x.property
  have hH : (ContinuousMap.id s).HomotopicRel (ContinuousMap.const s ⟨m, hm⟩)
      {(⟨m, hm⟩ : s)} :=
    hrel.mono' fun x hx ↦ ((mem_singleton_iff.mp hx).symm : _ = x)
  obtain ⟨⟨hs⟩⟩ := admitsHSpaceStructure_of_homotopicRel_const _ hH
  exact ⟨⟨FiniteT0.hSpaceOfClopenSubtype hcl hs⟩⟩

/-- A nonempty extremally disconnected finite space with the topology of upper sets admits an
H-space structure. -/
theorem admitsHSpaceStructure_of_extremallyDisconnected [Nonempty α] [ExtremallyDisconnected α] :
    AdmitsHSpaceStructure α := by
  have h := (extremallyDisconnected_iff_unique_maximum_above (X := α)).mp ‹_›
  obtain ⟨x⟩ := ‹Nonempty α›
  obtain ⟨M, -, hM⟩ := Finite.exists_le_maximal (p := fun _ : α ↦ True) trivial (a := x)
  have hM' : IsMax M := fun y hy ↦ hM.2 trivial hy
  have hup : IsUpperSet (Iic M) := fun a b hab ha ↦ by
    obtain ⟨M', hbM', hM''⟩ := Finite.exists_le_maximal (p := fun _ : α ↦ True) trivial (a := b)
    have hm : IsMax M' := fun y hy ↦ hM''.2 trivial hy
    rw [mem_Iic, h a M M' hM' hm ha (hab.trans hbM')]
    exact hbM'
  exact admitsHSpaceStructure_of_isGreatest hup (IsLowerSet.Iic M) le_rfl fun _ hx ↦ hx

/-- A nonempty normal finite space with the topology of upper sets admits an H-space
structure. -/
theorem admitsHSpaceStructure_of_normalSpace [Nonempty α] [NormalSpace α] :
    AdmitsHSpaceStructure α := by
  have h := (normalSpace_iff_unique_minimum_below (X := α)).mp ‹_›
  obtain ⟨x⟩ := ‹Nonempty α›
  obtain ⟨m, -, hm⟩ := Finite.exists_le_minimal (p := fun _ : α ↦ True) trivial (a := x)
  have hm' : IsMin m := fun y hy ↦ hm.2 trivial hy
  have hlow : IsLowerSet (Ici m) := fun a b hba ha ↦ by
    obtain ⟨n, hnb, hn⟩ := Finite.exists_le_minimal (p := fun _ : α ↦ True) trivial (a := b)
    have hn' : IsMin n := fun y hy ↦ hn.2 trivial hy
    rw [mem_Ici, h a m n hm' hn' ha (hnb.trans hba)]
    exact hnb
  exact admitsHSpaceStructure_of_isLeast (IsUpperSet.Ici _) hlow le_rfl fun _ hx ↦ hx

/-! ### Connected H-spaces -/

/-- A connected finite H-space with the topology of upper sets is contractible. -/
theorem contractibleSpace_of_admitsHSpaceStructure' [PreconnectedSpace α]
    (h : AdmitsHSpaceStructure α) : ContractibleSpace α :=
  have := t0Space_of_isUpperSet (α := α)
  FiniteT0.contractibleSpace_of_admitsHSpaceStructure h

/-- A contractible finite space with the topology of upper sets has the fixed-point property. -/
theorem fixedPointProperty_of_contractibleSpace [ContractibleSpace α] : FixedPointProperty α := by
  classical
  let := Fintype.ofFinite α
  obtain ⟨e, he⟩ := contractibleSpace_iff_exists_dismantles.mp ‹ContractibleSpace α›
  exact fixedPointProperty_of_dismantles he

/-! ### The clauses -/

/-- The empty space has vanishing Euler characteristic. -/
theorem clause_empty_eulerZero : ClauseValid [(2, false), (22, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_cases h : IsEmpty α
    · exact Or.inr eulerCharacteristicZeroSpace_of_isEmpty
    · exact Or.inl h

/-- A normal finite T₀ space is discrete or has nonzero Euler characteristic. -/
theorem clause_normal_eulerZero_discrete : ClauseValid [(0, true), (8, false), (22, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    rcases isEmpty_or_nonempty α with h | h
    · exact Or.inl inferInstance
    by_cases hn : NormalSpace α
    · exact Or.inr (Or.inr not_eulerCharacteristicZeroSpace_of_normalSpace)
    · exact Or.inr (Or.inl hn)

/-- An extremally disconnected finite T₀ space is discrete or admits an H-space structure. -/
theorem clause_extremallyDisconnected_discrete_hSpace :
    ClauseValid [(0, true), (11, false), (21, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    rcases isEmpty_or_nonempty α with h | h
    · exact Or.inl inferInstance
    by_cases hn : ExtremallyDisconnected α
    · exact Or.inr (Or.inr admitsHSpaceStructure_of_extremallyDisconnected)
    · exact Or.inr (Or.inl hn)

/-- A nonempty normal finite T₀ space admits an H-space structure. -/
theorem clause_normal_empty_hSpace : ClauseValid [(2, true), (8, false), (21, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    rcases isEmpty_or_nonempty α with h | h
    · exact Or.inl h
    by_cases hn : NormalSpace α
    · exact Or.inr (Or.inr admitsHSpaceStructure_of_normalSpace)
    · exact Or.inr (Or.inl hn)

/-- A nonempty extremally disconnected finite T₀ space has nonzero Euler characteristic. -/
theorem clause_extremallyDisconnected_eulerZero_empty :
    ClauseValid [(2, true), (11, false), (22, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    rcases isEmpty_or_nonempty α with h | h
    · exact Or.inl h
    by_cases hn : ExtremallyDisconnected α
    · exact Or.inr (Or.inr not_eulerCharacteristicZeroSpace_of_extremallyDisconnected)
    · exact Or.inr (Or.inl hn)

/-- A connected finite T₀ H-space has the fixed-point property. -/
theorem clause_connected_hSpace_fpp : ClauseValid [(13, false), (19, true), (21, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_cases hc : PreconnectedSpace α
    · by_cases hH : AdmitsHSpaceStructure α
      · have := contractibleSpace_of_admitsHSpaceStructure' hH
        exact Or.inr (Or.inl fixedPointProperty_of_contractibleSpace)
      · exact Or.inr (Or.inr hH)
    · exact Or.inl hc

/-- A connected finite T₀ H-space has nonzero Euler characteristic. -/
theorem clause_connected_hSpace_eulerZero : ClauseValid [(13, false), (21, false), (22, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_cases hc : PreconnectedSpace α
    · by_cases hH : AdmitsHSpaceStructure α
      · have := contractibleSpace_of_admitsHSpaceStructure' hH
        exact Or.inr (Or.inr not_eulerCharacteristicZeroSpace_of_contractibleSpace)
      · exact Or.inr (Or.inl hH)
    · exact Or.inl hc

end TopologyByExample.FinitePoset.UpperBound

end

end _Consolidated_016

-- Source: TopologyByExample.Slices.FiniteT0.UpperBoundOrder
section _Consolidated_017

/-!
# Stars and biconnected finite posets

In a partial order with the topology of upper sets, a point comparable with no other point is
clopen, so in a preconnected space with another point every point is comparable with some other
point (`exists_ne_comparable`).

A *star* centre is a point lying in every strict comparability. In a preconnected finite poset
every other point is comparable with a star centre `p`, and no point lies below `p` while
another lies above it (their comparability would avoid `p`): so `p` is the least or the
greatest point (`HasDispersionPoint.exists_star`). A finite biconnected poset has a star centre
or is a chain (`BiconnectedSpace.star_or_chain`): with at most three points and two
incomparable points `x` and `y`, the third point is comparable with both and is a star centre.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

variable {α : Type*} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- A point comparable with no other point is clopen. -/
theorem isClopen_singleton_of_incomparable {v : α}
    (hv : ∀ w, v ≤ w ∨ w ≤ v → w = v) : IsClopen ({v} : Set α) := by
  refine ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr fun a b hab ha ↦ ?_,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun a b hab ha ↦ ?_⟩
  · rw [mem_singleton_iff] at ha ⊢
    subst ha
    exact hv b (Or.inr hab)
  · rw [mem_singleton_iff] at ha ⊢
    subst ha
    exact hv b (Or.inl hab)

/-- In a preconnected space, a point comparable with no other point is the only point. -/
theorem eq_of_incomparable [PreconnectedSpace α] {v : α}
    (hv : ∀ w, v ≤ w ∨ w ≤ v → w = v) (w : α) : w = v := by
  rcases isClopen_iff.mp (isClopen_singleton_of_incomparable hv) with h | h
  · exact absurd h (singleton_nonempty v).ne_empty
  · exact mem_singleton_iff.mp (h ▸ mem_univ w)

/-- In a preconnected space with a point other than `v`, some other point is comparable
with `v`. -/
theorem exists_ne_comparable [PreconnectedSpace α] {v u : α} (hu : u ≠ v) :
    ∃ w, w ≠ v ∧ (v ≤ w ∨ w ≤ v) := by
  by_contra h
  push Not at h
  refine hu (eq_of_incomparable (fun w hw ↦ by_contra fun hne ↦ ?_) u)
  obtain ⟨h1, h2⟩ := h w hne
  rcases hw with hw | hw
  exacts [h1 hw, h2 hw]

/-- A point lying in every strict comparability. -/
def IsStarCentre (p : α) : Prop := ∀ x y : α, x ≠ p → y ≠ p → x ≤ y → x = y

/-- In a preconnected space every point is comparable with a star centre. -/
theorem IsStarCentre.comparable [PreconnectedSpace α] {p : α} (hp : IsStarCentre p) (x : α) :
    p ≤ x ∨ x ≤ p := by
  by_contra h
  push Not at h
  have hxp : x ≠ p := fun e ↦ h.1 (e ▸ le_rfl)
  refine hxp (eq_of_incomparable (v := x) (fun w hw ↦ ?_) p).symm
  by_contra hwx
  have hwp : w ≠ p := by
    rintro rfl
    rcases hw with hw | hw
    · exact h.2 hw
    · exact h.1 hw
  rcases hw with hw | hw
  · exact hwx (hp x w hxp hwp hw).symm
  · exact hwx (hp w x hwp hxp hw)

/-- A star centre of a preconnected space is its least or its greatest point. -/
theorem IsStarCentre.least_or_greatest [PreconnectedSpace α] {p : α} (hp : IsStarCentre p) :
    (∀ x, p ≤ x) ∨ ∀ x, x ≤ p := by
  by_contra h
  push Not at h
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := h
  have ha' : a < p := lt_of_le_not_ge ((hp.comparable a).resolve_left ha) ha
  have hb' : p < b := lt_of_le_not_ge ((hp.comparable b).resolve_right hb) hb
  exact (ha'.trans hb').ne (hp a b ha'.ne hb'.ne' (ha'.trans hb').le)

/-- **Dispersion points of finite posets.** A finite poset with the topology of upper sets has
a dispersion point exactly when it is preconnected and has a star centre, which is then its
least or its greatest point. -/
theorem HasDispersionPoint.exists_star (h : HasDispersionPoint α) :
    ∃ p : α, IsStarCentre p ∧ ((∀ x, p ≤ x) ∨ ∀ x, x ≤ p) := by
  obtain ⟨hc, p, hp⟩ := hasDispersionPoint_iff.mp h
  have := hc
  exact ⟨p, hp, IsStarCentre.least_or_greatest hp⟩

theorem hasDispersionPoint_of_star [PreconnectedSpace α] {p : α} (hp : IsStarCentre p) :
    HasDispersionPoint α :=
  hasDispersionPoint_iff.mpr ⟨inferInstance, p, hp⟩

/-- A finite biconnected poset has a star centre or is a chain. -/
theorem BiconnectedSpace.star_or_chain [Finite α] [h : BiconnectedSpace α] :
    (∃ p : α, IsStarCentre p) ∨ ∀ x y : α, x ≤ y ∨ y ≤ x := by
  classical
  obtain ⟨hc, h3 | hstar⟩ := biconnectedSpace_iff.mp h
  · by_contra hno
    push Not at hno
    obtain ⟨hns, x, y, hxy, hyx⟩ := hno
    have hne : x ≠ y := fun e ↦ hxy (e ▸ le_rfl)
    obtain ⟨z, hzx, hz⟩ := exists_ne_comparable hne.symm
    obtain ⟨z', hz'y, hz'⟩ := exists_ne_comparable hne
    have hzy : z ≠ y := by rintro rfl; rcases hz with hz | hz <;> contradiction
    have hz'x : z' ≠ x := by rintro rfl; rcases hz' with hz' | hz' <;> contradiction
    have _ := Fintype.ofFinite α
    have hall (v : α) (hvx : v ≠ x) (hvy : v ≠ y) : v = z := by
      by_contra hvz
      have hcard : ({x, y, z, v} : Finset α).card = 4 := by
        rw [Finset.card_insert_of_notMem (by simp [hne, hzx.symm, hvx.symm]),
          Finset.card_insert_of_notMem (by simp [hzy.symm, hvy.symm]),
          Finset.card_pair (Ne.symm hvz)]
      have := hcard ▸ Finset.card_le_univ ({x, y, z, v} : Finset α)
      rw [← Nat.card_eq_fintype_card] at this
      omega
    have hzz' : z' = z := hall z' hz'x hz'y
    subst hzz'
    refine hns z' fun a b ha hb hab ↦ ?_
    by_contra hab'
    have hax : a = x ∨ a = y := by
      by_contra h'; push Not at h'; exact ha (hall a h'.1 h'.2)
    have hbx : b = x ∨ b = y := by
      by_contra h'; push Not at h'; exact hb (hall b h'.1 h'.2)
    rcases hax with rfl | rfl <;> rcases hbx with rfl | rfl
    · exact hab' rfl
    · exact hxy hab
    · exact hyx hab
    · exact hab' rfl
  · exact Or.inl hstar

end TopologyByExample.FinitePoset

end

end _Consolidated_017

-- Source: TopologyByExample.Slices.FiniteT0.UpperBoundAut
section _Consolidated_018

/-!
# Valid clauses on automorphisms of finite posets

Six valid clauses about the automorphisms of a finite poset with the topology of upper sets.

Two permutations moving only points of a set with at most two points commute
(`perm_comm_of_three`). In a discrete space every permutation is an automorphism, so a discrete
space with an abelian homeomorphism group has at most two points, and one with the homeomorphism
fixed-point property has exactly one point (a cyclic rotation of two or more points has no fixed
point).

If `p` is a star centre and the least or the greatest point, the other points (the *leaves*)
form an antichain, and swapping two leaves is an automorphism (`IsStarCentre.preservesOrder_swap`).
So a space with a dispersion point is a chain or is not rigid; it has at most two minimal points
below any point or a nonabelian homeomorphism group; and if it is not normal and of dimension at
most one, then `p` is the greatest point with exactly two leaves below it, fixed by every
automorphism, so the automorphisms commute.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

/-- Two permutations fixing every point outside a set `S` of at most two points commute. -/
theorem perm_comm_of_three {α : Type*} (S : Set α)
    (h3 : ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, x = y ∨ x = z ∨ y = z) (e f : Equiv.Perm α)
    (he : ∀ x, x ∉ S → e x = x) (hf : ∀ x, x ∉ S → f x = x) (a : α) :
    e (f a) = f (e a) := by
  have hS (g : Equiv.Perm α) (hg : ∀ x, x ∉ S → g x = x) (x : α) (hx : x ∈ S) : g x ∈ S := by
    by_contra h
    exact h (by rwa [g.injective (hg _ h)])
  by_cases ha : a ∈ S
  swap
  · rw [hf a ha, he a ha, hf a ha]
  have hfa := hS f hf a ha
  have hea := hS e he a ha
  by_cases h1 : f a = a
  · rw [h1]
    by_cases h2 : e a = a
    · rw [h2, h1]
    · have hne : f (e a) ≠ a := fun h ↦ h2 (f.injective (h.trans h1.symm))
      rcases h3 _ hea _ (hS f hf _ hea) _ ha with h | h | h
      exacts [h, absurd h h2, absurd h hne]
  by_cases h2 : e a = a
  · rw [h2]
    have hne : e (f a) ≠ a := fun h ↦ h1 (e.injective (h.trans h2.symm))
    rcases h3 _ (hS e he _ hfa) _ hfa _ ha with h | h | h
    exacts [h, absurd h hne, absurd h h1]
  rcases h3 _ hfa _ hea _ ha with hu | h | h
  · rw [hu]
    have hne1 : e (e a) ≠ e a := fun h ↦ h2 (e.injective h)
    have hne2 : f (e a) ≠ e a := fun h ↦ by
      rw [← hu] at h
      exact h1 (f.injective h)
    rcases h3 _ (hS e he _ hea) _ (hS f hf _ hea) _ hea with h | h | h
    exacts [h, absurd h hne1, absurd h hne2]
  · exact absurd h h1
  · exact absurd h h2

/-- Two permutations of a type with at most two points commute. -/
theorem perm_comm_of_card_le_two {α : Type*} [Finite α] (hc : Nat.card α ≤ 2)
    (e f : Equiv.Perm α) (a : α) : e (f a) = f (e a) := by
  have _ := Fintype.ofFinite α
  refine perm_comm_of_three univ (fun x _ y _ z _ ↦ ?_) e f (by simp) (by simp) a
  by_contra h
  push Not at h
  rw [Nat.card_eq_fintype_card] at hc
  exact absurd (Fintype.two_lt_card_iff.mpr ⟨x, y, z, h.1, h.2.1, h.2.2⟩) (by omega)

section UpperSet

variable {α : Type*} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- In a discrete poset every permutation preserves the order. -/
theorem preservesOrder_of_discrete [DiscreteTopology α] (e : Equiv.Perm α) :
    PreservesOrder e := by
  have hd := FiniteT0.discreteTopology_iff_le_eq.mp (inferInstance : DiscreteTopology α)
  have hle (x y : α) : x ≤ y ↔ x = y := ⟨hd x y, fun h ↦ h ▸ le_rfl⟩
  intro a b
  rw [hle, hle, e.injective.eq_iff]

omit [TopologicalSpace α] [Topology.IsUpperSet α] in
/-- Swapping two leaves of a star centre that is the least or the greatest point preserves the
order. -/
theorem IsStarCentre.preservesOrder_swap [DecidableEq α] {p : α} (hp : IsStarCentre p)
    (hlg : (∀ x, p ≤ x) ∨ ∀ x, x ≤ p) {a b : α} (ha : a ≠ p) (hb : b ≠ p) :
    PreservesOrder (Equiv.swap a b) := by
  -- the relations of `p` with `a` and with `b` agree
  have hpa : (p ≤ a ↔ p ≤ b) ∧ (a ≤ p ↔ b ≤ p) := by
    rcases hlg with h | h
    · refine ⟨⟨fun _ ↦ h b, fun _ ↦ h a⟩, ⟨fun h' ↦ ?_, fun h' ↦ ?_⟩⟩
      · exact absurd (h'.antisymm (h a)) ha
      · exact absurd (h'.antisymm (h b)) hb
    · refine ⟨⟨fun h' ↦ ?_, fun h' ↦ ?_⟩, ⟨fun _ ↦ h b, fun _ ↦ h a⟩⟩
      · exact absurd ((h a).antisymm h') ha
      · exact absurd ((h b).antisymm h') hb
  -- a leaf is comparable only with itself and `p`
  have hleaf (x y : α) (hx : x ≠ p) (hy : y ≠ p) : x ≤ y ↔ x = y :=
    ⟨hp x y hx hy, fun h ↦ h ▸ le_rfl⟩
  have hswap (x : α) : Equiv.swap a b x = p ↔ x = p := by
    constructor
    · intro h
      rw [← Equiv.swap_apply_self a b x, h,
        Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb)]
    · intro hx
      rw [hx]
      exact Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb)
  intro x y
  by_cases hx : x = p
  · rw [hx]
    rw [Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb)]
    by_cases hy : y = p
    · rw [hy]
      rw [Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb)]
    rcases eq_or_ne y a with rfl | hya
    · rw [Equiv.swap_apply_left]; exact hpa.1.symm
    rcases eq_or_ne y b with rfl | hyb
    · rw [Equiv.swap_apply_right]; exact hpa.1
    rw [Equiv.swap_apply_of_ne_of_ne hya hyb]
  by_cases hy : y = p
  · rw [hy]
    rw [Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb)]
    rcases eq_or_ne x a with rfl | hxa
    · rw [Equiv.swap_apply_left]; exact hpa.2.symm
    rcases eq_or_ne x b with rfl | hxb
    · rw [Equiv.swap_apply_right]; exact hpa.2
    rw [Equiv.swap_apply_of_ne_of_ne hxa hxb]
  rw [hleaf _ _ (fun h ↦ hx ((hswap x).mp h)) (fun h ↦ hy ((hswap y).mp h)), hleaf _ _ hx hy,
    (Equiv.swap a b).injective.eq_iff]

/-- Of two distinct minimal points of a preconnected space, neither is a star centre. -/
theorem IsStarCentre.ne_of_isMin [PreconnectedSpace α] {p a b : α} (hp : IsStarCentre p)
    (ha : IsMin a) (hb : IsMin b) (hab : a ≠ b) : a ≠ p := by
  intro hap
  rw [hap] at ha hab
  rcases hp.comparable b with h | h
  · exact hab (le_antisymm h (hb h))
  · exact hab (le_antisymm (ha h) h)

end UpperSet

namespace UpperBound

open Slices.Sparse

/-- A uniquely homogeneous finite T₀ space has an abelian homeomorphism group. -/
theorem clause_uniquelyHomogeneous_abelian : ClauseValid [(5, false), (7, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_cases h : UniquelyHomogeneousSpace α
    · right
      have hc := (uniquelyHomogeneousSpace_iff.mp h).2
      exact abelianHomeomorphismGroup_iff.mpr fun e f _ _ a ↦ perm_comm_of_card_le_two hc e f a
    · exact Or.inl h

/-- A discrete finite T₀ space with the homeomorphism fixed-point property has one point. -/
theorem clause_discrete_hfpp_sizeOne : ClauseValid [(0, false), (3, true), (20, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra h
    push Not at h
    obtain ⟨hd, hc, hf⟩ := h
    have hfix := homeomorphismFixedPointProperty_iff.mp hf
    have _ := Fintype.ofFinite α
    rw [Nat.card_eq_fintype_card] at hc
    obtain ⟨a, -⟩ := hfix 1 fun _ _ ↦ Iff.rfl
    have h2 : 2 ≤ Fintype.card α := by
      have : 0 < Fintype.card α := Fintype.card_pos_iff.mpr ⟨a⟩
      omega
    obtain ⟨n, hn⟩ : ∃ n, Fintype.card α = n + 2 := ⟨_, (Nat.sub_add_cancel h2).symm⟩
    let E := Fintype.equivFinOfCardEq hn
    let e : Equiv.Perm α := (E.trans (finRotate (n + 2))).trans E.symm
    obtain ⟨x, hx⟩ := hfix e (preservesOrder_of_discrete e)
    have hE := congrArg E hx
    simp only [Equiv.trans_apply, finRotate_apply, Equiv.apply_symm_apply, add_eq_left,
        one_ne_zero, e] at hE

/-- A discrete finite T₀ space with an abelian homeomorphism group is uniquely homogeneous. -/
theorem clause_discrete_abelian_uniquelyHomogeneous :
    ClauseValid [(0, false), (5, true), (7, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra h
    push Not at h
    obtain ⟨hd, hu, ha⟩ := h
    refine hu (uniquelyHomogeneousSpace_iff.mpr ⟨hd, ?_⟩)
    have hcomm := abelianHomeomorphismGroup_iff.mp ha
    have _ := Fintype.ofFinite α
    classical
    by_contra hc
    rw [Nat.card_eq_fintype_card, not_le] at hc
    obtain ⟨a, b, c, hab, hac, hbc⟩ := Fintype.two_lt_card_iff.mp hc
    have := hcomm (Equiv.swap a b) (Equiv.swap b c) (preservesOrder_of_discrete _)
      (preservesOrder_of_discrete _) a
    rw [Equiv.swap_apply_of_ne_of_ne hab hac, Equiv.swap_apply_left, Equiv.swap_apply_left] at this
    exact hbc this

/-- A finite T₀ space with a dispersion point is rigid only if it is hereditarily connected. -/
theorem clause_dispersion_rigid_hereditarilyConnected :
    ClauseValid [(6, false), (14, true), (18, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra h
    push Not at h
    obtain ⟨hr, hhc, hd⟩ := h
    apply hhc
    have := (hasDispersionPoint_iff.mp hd).1
    obtain ⟨p, hp, hlg⟩ := HasDispersionPoint.exists_star hd
    refine FiniteT0.hereditarilyConnectedSpace_iff_comparable.mpr fun a b ↦ ?_
    by_cases ha : a = p
    · rw [ha]; exact hp.comparable b
    by_cases hb : b = p
    · rw [hb]; exact (hp.comparable a).symm
    classical
    have := rigidSpace_iff.mp hr _ (hp.preservesOrder_swap hlg ha hb) a
    rw [Equiv.swap_apply_left] at this
    rw [this]
    exact Or.inl le_rfl

/-- In a finite T₀ space with a dispersion point and an abelian homeomorphism group, at most
two minimal points lie below any point. -/
theorem clause_dispersion_abelian_dimAtMostOne :
    ClauseValid [(7, false), (12, true), (18, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra h
    push Not at h
    obtain ⟨hab, hdim, hd⟩ := h
    have := (hasDispersionPoint_iff.mp hd).1
    obtain ⟨p, hp, hlg⟩ := HasDispersionPoint.exists_star hd
    apply hdim
    refine dimAtMostOneSpace_iff.mpr fun x ↦ ?_
    by_contra hx
    rw [not_le, Set.two_lt_ncard_iff (Set.toFinite _)] at hx
    obtain ⟨a, b, c, ha, hb, hc, hab', hac, hbc⟩ := hx
    classical
    have := abelianHomeomorphismGroup_iff.mp hab (Equiv.swap a b) (Equiv.swap b c)
      (hp.preservesOrder_swap hlg (hp.ne_of_isMin ha.1 hb.1 hab')
        (hp.ne_of_isMin hb.1 ha.1 (Ne.symm hab')))
      (hp.preservesOrder_swap hlg (hp.ne_of_isMin hb.1 hc.1 hbc)
        (hp.ne_of_isMin hc.1 hb.1 (Ne.symm hbc))) a
    rw [Equiv.swap_apply_of_ne_of_ne hab' hac, Equiv.swap_apply_left,
      Equiv.swap_apply_left] at this
    exact hbc this

/-- A finite T₀ space with a dispersion point and of dimension at most one that is not normal
has an abelian homeomorphism group. -/
theorem clause_dispersion_dimAtMostOne_abelian_normal :
    ClauseValid [(7, true), (8, true), (12, false), (18, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra h
    push Not at h
    obtain ⟨hab, hn, hdim, hd⟩ := h
    apply hab
    have := (hasDispersionPoint_iff.mp hd).1
    obtain ⟨p, hp, hlg⟩ := HasDispersionPoint.exists_star hd
    obtain ⟨x, a, b, ha, hb, hax, hbx, hne⟩ :
        ∃ x a b : α, IsMin a ∧ IsMin b ∧ a ≤ x ∧ b ≤ x ∧ a ≠ b := by
      by_contra h'
      push Not at h'
      exact hn (FiniteT0.normalSpace_iff_unique_minimum_below.mpr h')
    have hap := hp.ne_of_isMin ha hb hne
    have hbp := hp.ne_of_isMin hb ha (Ne.symm hne)
    have hxp : x = p := by
      by_contra hxp
      exact hne ((hp a x hap hxp hax).trans (hp b x hbp hxp hbx).symm)
    rw [hxp] at hax hbx
    have hgr : ∀ y, y ≤ p := by
      rcases hlg with h | h
      · exact absurd (le_antisymm hax (h a)) hap
      · exact h
    have hmin (z : α) (hz : z ≠ p) : z ∈ minimalBelow p := by
      refine ⟨fun w hw ↦ ?_, hgr z⟩
      by_cases hwp : w = p
      · rw [hwp] at hw
        exact absurd (le_antisymm (hgr z) hw) hz
      · exact (hp w z hwp hz hw).symm.le
    have hleaf (y : α) (hy : y ≠ p) : y = a ∨ y = b := by
      by_contra h'
      push Not at h'
      have h3 : ({a, b, y} : Set α).ncard = 3 :=
        Set.ncard_eq_three.mpr ⟨a, b, y, hne, Ne.symm h'.1, Ne.symm h'.2, rfl⟩
      have hsub : ({a, b, y} : Set α) ⊆ minimalBelow p := by
        rintro z (rfl | rfl | rfl)
        exacts [hmin _ hap, hmin _ hbp, hmin _ hy]
      have h1 := dimAtMostOneSpace_iff.mp hdim p
      have h2 := Set.ncard_le_ncard hsub (Set.toFinite _)
      omega
    have hfix (e : Equiv.Perm α) (he : PreservesOrder e) : e p = p :=
      le_antisymm (hgr _) (by simpa using (he (e.symm p) p).mpr (hgr _))
    refine abelianHomeomorphismGroup_iff.mpr fun e f he hf ↦
      perm_comm_of_three {p}ᶜ (fun x hx y hy z hz ↦ ?_) e f ?_ ?_
    · rcases hleaf x hx with h1 | h1 <;> rcases hleaf y hy with h2 | h2 <;>
        rcases hleaf z hz with h3 | h3 <;> simp [h1, h2, h3]
    · intro y hy
      simp only [mem_compl_iff, mem_singleton_iff, not_not] at hy
      rw [hy]
      exact hfix e he
    · intro y hy
      simp only [mem_compl_iff, mem_singleton_iff, not_not] at hy
      rw [hy]
      exact hfix f hf

end UpperBound

end TopologyByExample.FinitePoset

end

end _Consolidated_018

-- Source: TopologyByExample.Slices.FiniteT0.UpperBoundBasic
section _Consolidated_019

/-!
# Elementary valid clauses over the projected finite T₀ coordinates

Twenty-two valid clauses over the projected finite T₀ coordinates relating the size of the
space, discreteness, the separation properties and the connectedness properties. Each follows
from the order characterisations of these properties in a finite partial order with the
topology of upper sets: for instance a discrete order has no strict comparabilities, a
hereditarily connected finite order is a chain and so has a single maximal point, and an
ultraconnected finite order has a single minimal point and so is normal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.UpperBound

open Set Topology

/-- A discrete space is not almost discrete. -/
theorem clause_discrete_almostDiscrete : ClauseValid [(0, false), (4, false)] := by
  intro X _ _ _
  clause_simp
  refine not_or_of_imp fun _ h ↦ ?_
  obtain ⟨p, hp, -⟩ := h.exists_not_isOpen_singleton
  exact hp (isOpen_discrete _)

/-- A discrete space is completely normal. -/
theorem clause_discrete_completelyNormal : ClauseValid [(0, false), (9, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hd := FiniteT0.discreteTopology_iff_le_eq.1 h
    exact FiniteT0.completelyNormalSpace_iff_comparable_below.2 fun x a b ha hb ↦
      Or.inl ((hd _ _ ha).trans (hd _ _ hb).symm).le

/-- A discrete space is semiregular. -/
theorem clause_discrete_semiregular : ClauseValid [(0, false), (10, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hd := FiniteT0.discreteTopology_iff_le_eq.1 h
    refine FiniteT0.semiregularSpace_iff_common_upper_bounds.2 fun x y hxy ↦ ?_
    obtain ⟨w, hxw, hyw⟩ := hxy y le_rfl
    exact ((hd _ _ hxw).trans (hd _ _ hyw).symm).le

/-- A discrete space is extremally disconnected. -/
theorem clause_discrete_extremallyDisconnected : ClauseValid [(0, false), (11, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hd := FiniteT0.discreteTopology_iff_le_eq.1 h
    exact FiniteT0.extremallyDisconnected_iff_unique_maximum_above.2 fun x a b _ _ ha hb ↦
      (hd _ _ ha).symm.trans (hd _ _ hb)

/-- A uniquely homogeneous finite T₀ space is discrete. -/
theorem clause_uniquelyHomogeneous_discrete : ClauseValid [(0, true), (5, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ (uniquelyHomogeneousSpace_iff.1 h).1).symm

/-- An indiscrete T₀ space has at most one point, so it is uniquely homogeneous. -/
theorem clause_indiscrete_uniquelyHomogeneous : ClauseValid [(1, false), (5, true)] := by
  intro X _ _ _
  clause_simp
  refine not_or_of_imp fun h ↦ ?_
  have := FiniteT0.indiscreteTopology_iff_subsingleton.1 h
  refine uniquelyHomogeneousSpace_iff.2 ⟨inferInstance, ?_⟩
  exact (Finite.card_le_one_iff_subsingleton.2 this).trans (by norm_num)

/-- An indiscrete T₀ space has at most one point, so it is biconnected. -/
theorem clause_indiscrete_biconnected : ClauseValid [(1, false), (17, true)] := by
  intro X _ _ _
  clause_simp
  refine not_or_of_imp fun h ↦ ?_
  have hs := FiniteT0.indiscreteTopology_iff_subsingleton.1 h
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  exact biconnectedSpace_iff.2
    ⟨inferInstance, Or.inl ((Finite.card_le_one_iff_subsingleton.2 hs).trans (by norm_num))⟩

/-- The empty space is indiscrete. -/
theorem clause_empty_indiscrete : ClauseValid [(1, true), (2, false)] := by
  intro X _ _ _
  clause_simp
  refine (not_or_of_imp fun h ↦ ?_).symm
  exact FiniteT0.indiscreteTopology_iff_subsingleton.2 (by have := h; infer_instance)

/-- A one-point space is indiscrete. -/
theorem clause_sizeOne_indiscrete : ClauseValid [(1, true), (3, false)] := by
  intro X _ _ _
  clause_simp
  refine (not_or_of_imp fun h ↦ ?_).symm
  exact FiniteT0.indiscreteTopology_iff_subsingleton.2
    (Finite.card_le_one_iff_subsingleton.1 h.le)

/-- A space with a dispersion point is nonempty. -/
theorem clause_empty_dispersion : ClauseValid [(2, false), (18, false)] := by
  intro X _ _ _
  clause_simp
  refine not_or_of_imp fun h hd ↦ ?_
  obtain ⟨p, -⟩ := hd.exists_point
  exact h.false p

/-- A one-point space has a dispersion point. -/
theorem clause_sizeOne_dispersion : ClauseValid [(3, false), (18, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hs : Subsingleton α := Finite.card_le_one_iff_subsingleton.1 h.le
    obtain ⟨p⟩ : Nonempty α := (Nat.card_pos_iff.1 (h ▸ Nat.one_pos)).1
    exact hasDispersionPoint_iff.2 ⟨inferInstance, p, fun x _ hx _ _ ↦ absurd (hs.elim x p) hx⟩

/-- An almost discrete finite T₀ space is completely normal. -/
theorem clause_almostDiscrete_completelyNormal : ClauseValid [(4, false), (9, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    obtain ⟨p, -, hp⟩ := almostDiscreteSpace_iff_isMax.1 h
    have key (a x : α) (hax : a ≤ x) : a = x ∨ a = p := by
      by_cases hap : a = p
      · exact Or.inr hap
      · exact Or.inl ((hp a hap).eq_of_le hax)
    refine FiniteT0.completelyNormalSpace_iff_comparable_below.2 fun x a b ha hb ↦ ?_
    rcases key a x ha with rfl | rfl
    · exact Or.inr hb
    rcases key b x hb with rfl | rfl
    · exact Or.inl ha
    · exact Or.inl le_rfl

/-- A normal finite T₀ space has covering dimension at most one. -/
theorem clause_normal_dimAtMostOne : ClauseValid [(8, false), (12, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hn := FiniteT0.normalSpace_iff_unique_minimum_below.1 h
    refine dimAtMostOneSpace_iff.2 fun x ↦ ?_
    have hsub : (minimalBelow x).Subsingleton := fun a ha b hb ↦ hn x a b ha.1 hb.1 ha.2 hb.2
    exact (Set.ncard_le_one_iff_subsingleton.2 hsub).trans (by norm_num)

/-- A completely normal space is normal. -/
theorem clause_completelyNormal_normal : ClauseValid [(8, true), (9, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ by have := h; infer_instance).symm

/-- An ultraconnected space is normal. -/
theorem clause_ultraconnected_normal : ClauseValid [(8, true), (16, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ by have := h; infer_instance).symm

/-- A hereditarily connected finite T₀ space is completely normal. -/
theorem clause_hereditarilyConnected_completelyNormal : ClauseValid [(9, true), (14, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine (not_or_of_imp fun h ↦ ?_).symm
    have hc := FiniteT0.hereditarilyConnectedSpace_iff_comparable.1 h
    exact FiniteT0.completelyNormalSpace_iff_comparable_below.2 fun _ a b _ _ ↦ hc a b

/-- A hyperconnected finite T₀ space is extremally disconnected. -/
theorem clause_hyperconnected_extremallyDisconnected : ClauseValid [(11, true), (15, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine (not_or_of_imp fun h ↦ ?_).symm
    have hm := FiniteT0.preirreducibleSpace_iff_maxima_subsingleton.1 h
    exact FiniteT0.extremallyDisconnected_iff_unique_maximum_above.2 fun _ a b ha hb _ _ ↦
      hm ha hb

/-- A hyperconnected space is connected. -/
theorem clause_hyperconnected_connected : ClauseValid [(13, true), (15, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ by have := h; infer_instance).symm

/-- An ultraconnected space is connected. -/
theorem clause_ultraconnected_connected : ClauseValid [(13, true), (16, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ by have := h; infer_instance).symm

/-- A biconnected space is connected. -/
theorem clause_biconnected_connected : ClauseValid [(13, true), (17, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ by have := h; infer_instance).symm

/-- A hereditarily connected finite T₀ space is hyperconnected. -/
theorem clause_hereditarilyConnected_hyperconnected : ClauseValid [(14, false), (15, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hc := FiniteT0.hereditarilyConnectedSpace_iff_comparable.1 h
    refine FiniteT0.preirreducibleSpace_iff_maxima_subsingleton.2 fun a ha b hb ↦ ?_
    rcases hc a b with hab | hba
    · exact ha.eq_of_le hab
    · exact (hb.eq_of_le hba).symm

/-- A space with a dispersion point is biconnected. -/
theorem clause_dispersion_biconnected : ClauseValid [(17, true), (18, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine (not_or_of_imp fun h ↦ ?_).symm
    obtain ⟨hc, hp⟩ := hasDispersionPoint_iff.1 h
    exact biconnectedSpace_iff.2 ⟨hc, Or.inr hp⟩

end TopologyByExample.FinitePoset.UpperBound

end

end _Consolidated_019

-- Source: TopologyByExample.Slices.FiniteT0.UpperBoundBasic2
section _Consolidated_020

/-!
# Valid clauses about separation and connectedness of finite T₀ spaces

Nine valid clauses over the projected finite T₀ coordinates, each an elementary fact about a
finite partial order with the topology of upper sets.

* A semiregular, extremally disconnected finite T₀ space is discrete: if `a ≤ b`, every point
  above `a` lies below the unique maximal point above `a`, which lies above `b`, so the
  semiregularity test gives `b ≤ a`.
* An almost discrete space is semiregular or extremally disconnected, and an ultraconnected
  almost discrete space has a dispersion point (its non-maximal point).
* In a normal preconnected finite T₀ space the points above a minimal point form a clopen set,
  so there is only one minimal point and the space is ultraconnected; dually an extremally
  disconnected preconnected finite T₀ space is hyperconnected.
* A completely normal hyperconnected finite T₀ space is a chain.
* A biconnected finite T₀ space has a star centre or is a chain
  (`BiconnectedSpace.star_or_chain`); this gives the clauses with biconnectedness.
* A normal finite T₀ space with a dispersion point is discrete or almost discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

namespace UpperBound

section Order

variable {α : Type*} [PartialOrder α]

private theorem exists_isMax_ge [Finite α] (x : α) : ∃ m, IsMax m ∧ x ≤ m := by
  obtain ⟨m, hxm, hm⟩ := Finite.exists_le_maximal (p := fun _ : α ↦ True) (a := x) trivial
  exact ⟨m, fun _ hy ↦ hm.2 trivial hy, hxm⟩

private theorem exists_isMin_le [Finite α] (x : α) : ∃ m, IsMin m ∧ m ≤ x := by
  obtain ⟨m, hxm, hm⟩ := Finite.exists_le_maximal (α := αᵒᵈ) (p := fun _ ↦ True)
    (a := OrderDual.toDual x) trivial
  exact ⟨OrderDual.ofDual m, fun _ hy ↦ hm.2 trivial hy, hxm⟩

variable [TopologicalSpace α] [Topology.IsUpperSet α]

private theorem preconnectedSpace_of_comparable (m : α) (h : ∀ x, m ≤ x ∨ x ≤ m) :
    PreconnectedSpace α := by
  have hm (x : α) : Relation.EqvGen (· ≤ ·) x m := by
    rcases h x with hx | hx
    · exact .symm _ _ (.rel _ _ hx)
    · exact .rel _ _ hx
  exact FiniteT0.preconnectedSpace_iff_comparability.mpr fun x y ↦
    .trans _ _ _ (hm x) (.symm _ _ (hm y))

private theorem almostDiscreteSpace_of_least {p : α} (hp : IsStarCentre p) (hl : ∀ x, p ≤ x)
    (hnm : ¬IsMax p) : AlmostDiscreteSpace α := by
  refine almostDiscreteSpace_iff_isMax.mpr ⟨p, hnm, fun x hx y hxy ↦ ?_⟩
  have hy : y ≠ p := by
    rintro rfl
    exact hx (le_antisymm hxy (hl x))
  exact (hp x y hx hy hxy).ge

end Order

/-- A semiregular, extremally disconnected finite T₀ space is discrete. -/
theorem clause_semiregular_extremallyDisconnected_discrete :
    ClauseValid [(0, true), (10, false), (11, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hd, hsr, hed⟩ := h
    rw [FiniteT0.semiregularSpace_iff_common_upper_bounds] at hsr
    rw [FiniteT0.extremallyDisconnected_iff_unique_maximum_above] at hed
    refine hd (FiniteT0.discreteTopology_iff_le_eq.mpr fun a b hab ↦ ?_)
    obtain ⟨M, hM, hbM⟩ := exists_isMax_ge b
    refine le_antisymm hab (hsr b a fun z hz ↦ ⟨M, hbM, ?_⟩)
    obtain ⟨M', hM', hzM'⟩ := exists_isMax_ge z
    rw [hed a M M' hM hM' (hab.trans hbM) (hz.trans hzM')]
    exact hzM'

/-- An almost discrete finite T₀ space is semiregular or extremally disconnected. -/
theorem clause_almostDiscrete_semiregular_extremallyDisconnected :
    ClauseValid [(4, false), (10, true), (11, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨had, hsr, hed⟩ := h
    obtain ⟨p, -, hp⟩ := almostDiscreteSpace_iff_isMax.mp had
    rw [FiniteT0.extremallyDisconnected_iff_unique_maximum_above] at hed
    push Not at hed
    obtain ⟨x₀, a, b, ha, hb, hxa, hxb, hab⟩ := hed
    refine hsr (FiniteT0.semiregularSpace_iff_common_upper_bounds.mpr fun x y H ↦ ?_)
    by_cases hy : y = p
    · by_cases hx : x = y
      · exact hx.le
      have hxm := hp x (hy ▸ hx)
      have hx₀ : x₀ = y := by
        by_contra hne
        have hne' : x₀ ≠ p := hy ▸ hne
        exact hab (((hp x₀ hne').eq_of_le hxa).symm.trans ((hp x₀ hne').eq_of_le hxb))
      obtain ⟨w, hxw, haw⟩ := H a (hx₀ ▸ hxa)
      obtain ⟨w', hxw', hbw'⟩ := H b (hx₀ ▸ hxb)
      have hxa' : x = a := (hxm.eq_of_le hxw).trans (ha.eq_of_le haw).symm
      have hxb' : x = b := (hxm.eq_of_le hxw').trans (hb.eq_of_le hbw').symm
      exact absurd (hxa'.symm.trans hxb') hab
    · obtain ⟨w, hxw, hyw⟩ := H y le_rfl
      rw [(hp y hy).eq_of_le hyw]
      exact hxw

/-- An almost discrete ultraconnected finite T₀ space has a dispersion point. -/
theorem clause_almostDiscrete_ultraconnected_dispersion :
    ClauseValid [(4, false), (16, false), (18, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨had, hu, hd⟩ := h
    obtain ⟨p, -, hp⟩ := almostDiscreteSpace_iff_isMax.mp had
    rw [FiniteT0.ultraconnectedSpace_iff_minima_subsingleton] at hu
    obtain ⟨m, hm, -⟩ := exists_isMin_le p
    have hle (x : α) : m ≤ x := by
      obtain ⟨m', hm', hm'x⟩ := exists_isMin_le x
      rw [hu hm hm']
      exact hm'x
    have := preconnectedSpace_of_comparable m fun x ↦ Or.inl (hle x)
    exact hd (hasDispersionPoint_of_star (p := p) fun x y hx _ hxy ↦ (hp x hx).eq_of_le hxy)

/-- A biconnected finite T₀ space is almost discrete or extremally disconnected. -/
theorem clause_biconnected_almostDiscrete_extremallyDisconnected :
    ClauseValid [(4, true), (11, true), (17, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨had, hed, hbc⟩ := h
    rw [FiniteT0.extremallyDisconnected_iff_unique_maximum_above] at hed
    refine hed fun x a b ha hb hxa hxb ↦ ?_
    rcases BiconnectedSpace.star_or_chain (α := α) with ⟨p, hp⟩ | hch
    · rcases hp.least_or_greatest with hl | hg
      · by_cases hpm : IsMax p
        · exact (hpm.eq_of_le (hl a)).symm.trans (hpm.eq_of_le (hl b))
        · exact absurd (almostDiscreteSpace_of_least hp hl hpm) had
      · exact (ha.eq_of_le (hg a)).trans (hb.eq_of_le (hg b)).symm
    · rcases hch a b with h | h
      · exact ha.eq_of_le h
      · exact (hb.eq_of_le h).symm

/-- A normal preconnected finite T₀ space is ultraconnected. -/
theorem clause_normal_connected_ultraconnected :
    ClauseValid [(8, false), (13, false), (16, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hn, hc, hu⟩ := h
    rw [FiniteT0.normalSpace_iff_unique_minimum_below] at hn
    refine hu (FiniteT0.ultraconnectedSpace_iff_minima_subsingleton.mpr
      fun a (ha : IsMin a) b (hb : IsMin b) ↦ ?_)
    have hcl : IsClopen (Ici a) := by
      refine ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr fun x y hyx hx ↦ ?_,
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun x y hxy hx ↦ le_trans hx hxy⟩
      obtain ⟨m, hm, hmy⟩ := exists_isMin_le y
      rw [mem_Ici] at hx ⊢
      rw [hn x a m ha hm hx (hmy.trans hyx)]
      exact hmy
    rcases isClopen_iff.mp hcl with h | h
    · exact absurd h nonempty_Ici.ne_empty
    · exact hb.eq_of_le (mem_Ici.mp (h ▸ mem_univ b))

/-- A completely normal hyperconnected finite T₀ space is hereditarily connected. -/
theorem clause_completelyNormal_hyperconnected_hereditarilyConnected :
    ClauseValid [(9, false), (14, true), (15, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hcn, hhc, hh⟩ := h
    rw [FiniteT0.completelyNormalSpace_iff_comparable_below] at hcn
    rw [FiniteT0.preirreducibleSpace_iff_maxima_subsingleton] at hh
    refine hhc (FiniteT0.hereditarilyConnectedSpace_iff_comparable.mpr fun a b ↦ ?_)
    obtain ⟨M, hM, haM⟩ := exists_isMax_ge a
    obtain ⟨M', hM', hbM'⟩ := exists_isMax_ge b
    rw [← hh hM hM'] at hbM'
    exact hcn M a b haM hbM'

/-- A biconnected finite T₀ space is completely normal or has a dispersion point. -/
theorem clause_biconnected_completelyNormal_dispersion :
    ClauseValid [(9, true), (17, false), (18, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hcn, hbc, hd⟩ := h
    rcases BiconnectedSpace.star_or_chain (α := α) with ⟨p, hp⟩ | hch
    · exact hd (hasDispersionPoint_of_star hp)
    · exact hcn (FiniteT0.completelyNormalSpace_iff_comparable_below.mpr
        fun _ a b _ _ ↦ hch a b)

/-- An extremally disconnected preconnected finite T₀ space is hyperconnected. -/
theorem clause_extremallyDisconnected_connected_hyperconnected :
    ClauseValid [(11, false), (13, false), (15, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hed, hc, hh⟩ := h
    rw [FiniteT0.extremallyDisconnected_iff_unique_maximum_above] at hed
    refine hh (FiniteT0.preirreducibleSpace_iff_maxima_subsingleton.mpr
      fun a (ha : IsMax a) b (hb : IsMax b) ↦ ?_)
    have hcl : IsClopen (Iic a) := by
      refine ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr fun x y hyx hx ↦ le_trans hyx hx,
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun x y hxy hx ↦ ?_⟩
      obtain ⟨M, hM, hyM⟩ := exists_isMax_ge y
      rw [mem_Iic] at hx ⊢
      rw [hed x a M ha hM hx (hxy.trans hyM)]
      exact hyM
    rcases isClopen_iff.mp hcl with h | h
    · exact absurd h nonempty_Iic.ne_empty
    · exact (hb.eq_of_le (mem_Iic.mp (h ▸ mem_univ b))).symm

/-- A normal finite T₀ space with a dispersion point is discrete or almost discrete. -/
theorem clause_normal_dispersion_discrete_almostDiscrete :
    ClauseValid [(0, true), (4, true), (8, false), (18, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hdisc, had, hn, hd⟩ := h
    rw [FiniteT0.normalSpace_iff_unique_minimum_below] at hn
    obtain ⟨p, hp, hl | hg⟩ := HasDispersionPoint.exists_star hd
    · by_cases hpm : IsMax p
      · exact hdisc (FiniteT0.discreteTopology_iff_le_eq.mpr fun a b _ ↦
          (hpm.eq_of_le (hl a)).symm.trans (hpm.eq_of_le (hl b)))
      · exact had (almostDiscreteSpace_of_least hp hl hpm)
    · obtain ⟨m, hm, hmp⟩ := exists_isMin_le p
      have hxm (x : α) (hx : x ≠ p) : x = m := by
        obtain ⟨m', hm', hm'x⟩ := exists_isMin_le x
        rw [← hn p m m' hm hm' hmp (hm'x.trans (hg x))] at hm'x
        by_cases hmp' : m = p
        · exact absurd (le_antisymm (hg x) (hmp' ▸ hm'x)) hx
        · exact (hp m x hmp' hx hm'x).symm
      by_cases hmp' : m = p
      · have hall (x : α) : x = p := by
          by_cases hx : x = p
          · exact hx
          · exact (hxm x hx).trans hmp'
        exact hdisc (FiniteT0.discreteTopology_iff_le_eq.mpr fun a b _ ↦
          (hall a).trans (hall b).symm)
      · refine had (almostDiscreteSpace_iff_isMax.mpr
          ⟨m, fun hmax ↦ hmp' (hmax.eq_of_le hmp), fun x hx y _ ↦ ?_⟩)
        have hxp : x = p := by_contra fun h ↦ hx (hxm x h)
        rw [hxp]
        exact hg y

end UpperBound

end TopologyByExample.FinitePoset

end

end _Consolidated_020
