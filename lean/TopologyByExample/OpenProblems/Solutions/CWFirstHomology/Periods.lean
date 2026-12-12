/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CWFirstHomology.Lift
public import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Topology.Subpath
public import Mathlib.Topology.Order.T5
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# Integer periods and the fixed-point property

On small open sets an integer-valued additive function on paths has a primitive
when it vanishes on small loops. A partition of unity averages these primitives.
The average is continuous modulo integers, so the global lifting theorem supplies
a single integer adjustment. On each small open set this differs locally from
the original primitive by a constant. All loop periods therefore vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.CWFirstHomology

universe u

variable {X : Type u} [TopologicalSpace X]

open Path.Homotopic

/-- An integer-valued additive function on homotopy classes of paths. -/
structure Period (X : Type u) [TopologicalSpace X] where
  /-- The value of a path. -/
  val : ∀ {x y : X}, Path.Homotopic.Quotient x y → ℤ
  /-- Following one path by another adds the values. -/
  trans : ∀ {x y z : X} (p : Path.Homotopic.Quotient x y) (q : Path.Homotopic.Quotient y z),
    val (p.trans q) = val p + val q

namespace Period

variable (c : Period X)

private theorem refl (x : X) : c.val (.refl x) = 0 := by
  have h := c.trans (.refl x) (.refl x)
  rw [Quotient.refl_trans] at h
  omega

private theorem symm {x y : X} (p : Path.Homotopic.Quotient x y) :
    c.val p.symm = - c.val p := by
  have h := c.trans p p.symm
  rw [Quotient.trans_symm, c.refl] at h
  omega

/-- A primitive for a period on a subset. -/
def Primitive (U : Set X) (f : X → ℤ) : Prop :=
  ∀ {x y : X} (γ : Path x y), (∀ t, γ t ∈ U) → c.val (.mk γ) = f y - f x

private theorem local_primitive [LocallyPathConnectedSpace X] (x : X)
    (h : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y : X, ∀ γ : Path y y, (∀ t, γ t ∈ U) → γ.Homotopic (Path.refl y)) :
    ∃ U : Set X, ∃ f, IsOpen U ∧ x ∈ U ∧ c.Primitive U f := by
  classical
  obtain ⟨U, ho, hx, hloop⟩ := h
  let f : X → ℤ := fun y ↦ if h : JoinedIn U x y then c.val (.mk h.somePath) else 0
  refine ⟨pathComponentIn U x, f, ho.pathComponentIn _, mem_pathComponentIn_self hx, ?_⟩
  intro y z γ hγ
  have hy : JoinedIn U x y := by
    change y ∈ pathComponentIn U x
    simpa using hγ 0
  have hz : JoinedIn U x z := by
    change z ∈ pathComponentIn U x
    simpa using hγ 1
  have ht : ∀ t, ((hy.somePath.trans γ).trans hz.somePath.symm) t ∈ U := by
    rw [← range_subset_iff, Path.trans_range, Path.trans_range, Path.symm_range]
    exact union_subset (union_subset (range_subset_iff.mpr hy.somePath_mem)
      (range_subset_iff.mpr fun t ↦ pathComponentIn_subset (hγ t)))
      (range_subset_iff.mpr hz.somePath_mem)
  have he : c.val (.mk ((hy.somePath.trans γ).trans hz.somePath.symm)) =
      c.val (.mk (Path.refl x)) := congrArg c.val (Quotient.eq.mpr (hloop _ _ ht))
  rw [Quotient.mk_trans, Quotient.mk_trans, Quotient.mk_symm, Quotient.mk_refl,
    c.trans, c.trans, c.symm, c.refl] at he
  simp only [f, dite_eq_left hy, dite_eq_left hz]
  omega

private theorem locally_constant_difference [LocallyPathConnectedSpace X]
    {U V : Set X} {f g : X → ℤ} (hU : IsOpen U) (hV : IsOpen V)
    (hf : c.Primitive U f) (hg : c.Primitive V g) {x : X} (hx : x ∈ U ∩ V) :
    ∀ᶠ y in 𝓝 x, f y - g y = f x - g x := by
  filter_upwards [((hU.inter hV).pathComponentIn x).mem_nhds (mem_pathComponentIn_self hx)]
    with y hy
  obtain ⟨γ, hγ⟩ := hy
  have := hf γ (fun t ↦ (hγ t).1)
  have := hg γ (fun t ↦ (hγ t).2)
  omega

private theorem average [LocallyPathConnectedSpace X] [T2Space X] [CompactSpace X]
    (U : X → Set X) (f : X → X → ℤ) (ho : ∀ x, IsOpen (U x)) (hm : ∀ x, x ∈ U x)
    (hf : ∀ x, c.Primitive (U x) (f x)) : ∃ p : X → ℝ, ∀ x, Branch p (U x) (f x) := by
  classical
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  obtain ⟨w, hw⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ
    (fun i : s ↦ U i) (fun i ↦ ho i) (by simpa only [iUnion_subtype] using hs)
  refine ⟨fun y ↦ ∑ i : s, w i y * (f i y : ℝ), fun x y hy ↦ ?_⟩
  have he : (fun z ↦ (∑ i : s, w i z * (f i z : ℝ)) - (f x z : ℝ)) =
      (fun z ↦ ∑ i : s, w i z * ((f i z : ℝ) - f x z)) := by
    ext z
    have hw' := w.sum_eq_one (mem_univ z)
    rw [finsum_eq_sum_of_fintype] at hw'
    simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hw', one_mul]
  rw [he]
  refine tendsto_finsetSum (f := fun i z ↦ w i z * ((f i z : ℝ) - f x z))
    (a := fun i ↦ w i y * ((f i y : ℝ) - f x y)) _ ?_
  intro i _
  change ContinuousAt (fun z ↦ w i z * ((f i z : ℝ) - f x z)) y
  by_cases hi : y ∈ tsupport (w i)
  · apply ((w i).continuous.continuousAt.mul
      (continuousAt_const (y := ((f i y - f x y : ℤ) : ℝ)))).congr
    filter_upwards [c.locally_constant_difference (ho i) (ho x) (hf i) (hf x) ⟨hw i hi, hy⟩]
      with z hz
    simp [← hz]
  · apply (continuousAt_const (y := (0 : ℝ))).congr
    filter_upwards [notMem_tsupport_iff_eventuallyEq.mp hi] with z hz
    simp [hz]

private theorem val_cast {a b a' b' : X} (γ : Path a b) (ha : a' = a) (hb : b' = b) :
    c.val (.mk (γ.cast ha hb)) = c.val (.mk γ) := by
  subst a' b'
  rfl

/-- An integer period with local primitives is globally exact under the
path intersection condition. -/
theorem exact_of_small_loops [LocallyPathConnectedSpace X] [T2Space X] [CompactSpace X]
    (hX : PathOverlap X) (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y : X, ∀ γ : Path y y, (∀ t, γ t ∈ U) → γ.Homotopic (Path.refl y)) :
    ∃ k, c.Primitive univ k := by
  choose U f ho hm hf using fun x ↦ c.local_primitive x (h x)
  obtain ⟨p, hp⟩ := c.average U f ho hm hf
  obtain ⟨k, hk⟩ := global_branch hX p (fun x ↦ ⟨f x, hp x x (hm x)⟩)
  refine ⟨k, ?_⟩
  intro a b γ _
  let g : I → ℤ := fun t ↦ c.val (.mk (γ.subpath 0 t)) - k (γ t)
  have hg : IsLocallyConstant g := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro t
    let x := γ t
    have hn := γ.continuous.continuousAt (x := t)
    have hm' := ordConnectedComponent_mem_nhds.mpr (hn ((ho x).mem_nhds (hm x)))
    filter_upwards [hm',
      hn.eventually (branch_difference (hp x x (hm x)) hk.continuousAt)] with s hs he
    have hseg : ∀ r, γ.subpath t s r ∈ U x := by
      rw [← range_subset_iff, Path.range_subpath]
      exact image_subset_iff.mpr hs
    have ht' := c.trans (.mk (γ.subpath 0 t)) (.mk (γ.subpath t s))
    rw [mk_subpath_trans_mk_subpath, hf x _ hseg] at ht'
    dsimp [g, x] at *
    omega
  have he := hg.apply_eq_of_preconnectedSpace 1 0
  dsimp [g] at he
  rw [Path.subpath_zero_one, c.val_cast, Path.subpath_self, Quotient.mk_refl, c.refl,
    γ.source, γ.target] at he
  omega

end Period

end TopologyByExample.CWFirstHomology
