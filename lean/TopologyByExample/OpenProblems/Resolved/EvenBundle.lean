/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Halves
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Tactic

/-!
# The bundle of all halves

Let `Y` be a space with a base point `o`, and let `H` be the group of the maps `u : Y → ℝ / ℤ` with
`u(o) = 0`. The points of the total space are the pairs `(m, z)`, where `m` is a point of `Y` and
`z : H → ℝ / ℤ` is a homomorphism with `2 z(u) = u(m)` for all `u`. This is the inverse limit of all
elementary abelian `2`-coverings of `Y`.

For a compact metrizable space `Y` the total space is compact and metrizable. If `Y` is homogeneous,
then so is the total space. A path in `Y` lifts to the total space, and the end point of the lift is
given by the turns along the path.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.EvenCovers

variable {Y : Type*} [TopologicalSpace Y]

/-- The maps to the circle which vanish at the base point. -/
def Based (o : Y) : AddSubgroup C(Y, T) where
  carrier := {u | u o = 0}
  add_mem' {u v} hu hv := by
    change u o + v o = 0
    rw [show u o = 0 from hu, show v o = 0 from hv, add_zero]
  zero_mem' := rfl
  neg_mem' {u} hu := by
    change -u o = 0
    rw [show u o = 0 from hu, neg_zero]

variable {o : Y}

theorem Based.apply_base (u : Based o) : u.val o = 0 := u.property

/-- A map minus its value at the base point. -/
def toBased (o : Y) (u : C(Y, T)) : Based o :=
  ⟨u - ContinuousMap.const Y (u o), sub_self _⟩

theorem toBased_apply (u : C(Y, T)) (y : Y) : (toBased o u).val y = u y - u o := rfl

theorem toBased_add (u v : C(Y, T)) : toBased o (u + v) = toBased o u + toBased o v := by
  refine Subtype.ext (ContinuousMap.ext fun y ↦ ?_)
  change u y + v y - (u o + v o) = (u y - u o) + (v y - v o)
  abel

/-- The total space. -/
def Total (o : Y) : Set (Y × (Based o → T)) :=
  {p | (∀ u v, p.2 (u + v) = p.2 u + p.2 v) ∧ ∀ u, 2 • p.2 u = u.val p.1}

/-- The base point of the total space. -/
theorem base_mem : (o, 0) ∈ Total o :=
  ⟨fun _ _ ↦ (add_zero 0).symm, fun u ↦ (smul_zero 2).trans u.property.symm⟩

/-- The homomorphism of a point. -/
def Total.hom {p : Y × (Based o → T)} (hp : p ∈ Total o) : Based o →+ T := AddMonoidHom.mk' p.2 hp.1

theorem Total.hom_apply {p : Y × (Based o → T)} (hp : p ∈ Total o) (u : Based o) :
    Total.hom hp u = p.2 u := rfl

/-- Characters of order two act on the total space. -/
theorem Total.add_mem {p : Y × (Based o → T)} (hp : p ∈ Total o) {χ : Based o →+ T}
    (hχ : ∀ u, 2 • χ u = 0) : (p.1, p.2 + ⇑χ) ∈ Total o := by
  refine ⟨fun u v ↦ ?_, fun u ↦ ?_⟩
  · change p.2 (u + v) + χ (u + v) = (p.2 u + χ u) + (p.2 v + χ v)
    rw [hp.1, map_add]
    abel
  · change 2 • (p.2 u + χ u) = _
    rw [smul_add, hχ, add_zero, hp.2]

/-- Two points of a fibre differ by a character. -/
theorem Total.exists_character {m : Y} {z z' : Based o → T} (h : (m, z) ∈ Total o)
    (h' : (m, z') ∈ Total o) : ∃ χ : Based o →+ T, (∀ u, 2 • χ u = 0) ∧ z' = z + ⇑χ := by
  refine ⟨Total.hom h' - Total.hom h, fun u ↦ ?_, funext fun u ↦ ?_⟩
  · change 2 • (z' u - z u) = 0
    rw [smul_sub, h'.2, h.2, sub_self]
  · change z' u = z u + (z' u - z u)
    abel

/-! ### Paths -/

/-- The turns along a path as a homomorphism. -/
def turnBased {x y : Y} (p : Path x y) : Based o →+ T := (turnHom p).comp (Based o).subtype

theorem turnBased_apply {x y : Y} (p : Path x y) (u : Based o) :
    turnBased p u = turn u.val p := rfl

theorem two_turnBased {x : Y} (p : Path x x) (u : Based o) : 2 • turnBased p u = 0 :=
  two_turn_loop u.val p

/-- The points of the lift of a path. -/
theorem lift_mem {x y : Y} (p : Path x y) {z : Based o → T} (hz : (x, z) ∈ Total o) (t : I) :
    (p t, fun u ↦ z u + half u.val p t) ∈ Total o := by
  refine ⟨fun u v ↦ ?_, fun u ↦ two_add_half u.val p (hz.2 u) t⟩
  change z (u + v) + half (u.val + v.val) p t = _
  rw [half_add, show z (u + v) = z u + z v from hz.1 u v]
  change _ = (z u + half u.val p t) + (z v + half v.val p t)
  abel

/-- The lift of a path. -/
theorem exists_lift {x y : Y} (p : Path x y) {z : Based o → T} (hz : (x, z) ∈ Total o) :
    ∃ hz' : (y, z + ⇑(turnBased (o := o) p)) ∈ Total o, ∃ q : Path (⟨_, hz⟩ : Total o) ⟨_, hz'⟩,
      ∀ t, (q t).val = (p t, fun u ↦ z u + half u.val p t) := by
  have h := lift_mem p hz 1
  rw [p.target] at h
  refine ⟨h, ⟨⟨fun t ↦ ⟨_, lift_mem p hz t⟩, ?_⟩, ?_, ?_⟩, fun _ ↦ rfl⟩
  · refine Continuous.subtype_mk (p.continuous.prodMk (continuous_pi fun u ↦ ?_)) _
    fun_prop
  · refine Subtype.ext (Prod.ext p.source (funext fun u ↦ ?_))
    change z u + half u.val p 0 = z u
    rw [half_zero, add_zero]
  · exact Subtype.ext (Prod.ext p.target rfl)

/-- The projection of the total space is onto. -/
theorem exists_mem_total [PathConnectedSpace Y] (y : Y) : ∃ z, (y, z) ∈ Total o :=
  ⟨_, (exists_lift (PathConnectedSpace.somePath o y) base_mem).choose⟩

/-! ### Compactness -/

theorem isClosed_total : IsClosed (Total o) := by
  rw [show Total o = (⋂ u, ⋂ v, {p | p.2 (u + v) = p.2 u + p.2 v}) ∩
    ⋂ u : Based o, {p | 2 • p.2 u = u.val p.1} by ext; simp [Total]]
  refine (isClosed_iInter fun u ↦ isClosed_iInter fun v ↦ isClosed_eq ?_ ?_).inter
    (isClosed_iInter fun u ↦ isClosed_eq ?_ ?_) <;> fun_prop

instance [CompactSpace Y] : CompactSpace (Total o) :=
  isCompact_iff_compactSpace.1 isClosed_total.isCompact

/-- Small maps are doubles. -/
theorem exists_double : ∃ δ > 0, ∀ {Y : Type*} [TopologicalSpace Y] {o : Y} (u : Based o),
    (∀ y, ‖u.val y‖ < δ) → ∃ v : Based o, u = 2 • v := by
  obtain ⟨δ, hδ, r, hr, hr0, h2⟩ := exists_root
  refine ⟨δ, hδ, fun {Y} _ {o} u h ↦ ?_⟩
  have h1 (y : Y) : u.val y ∈ Metric.ball (0 : T) δ := mem_ball_zero_iff.2 (h y)
  refine ⟨⟨⟨fun y ↦ r (u.val y), hr.comp_continuous (by fun_prop) h1⟩, ?_⟩, ?_⟩
  · change r (u.val o) = 0
    rw [u.property, hr0]
  · exact Subtype.ext (ContinuousMap.ext fun y ↦ (h2 _ (h1 y)).symm)

/-- Up to doubles there are only countably many maps. -/
theorem exists_countable [CompactSpace Y] [MetrizableSpace Y] :
    ∃ D : Set (Based o), D.Countable ∧ ∀ u, ∃ d ∈ D, ∃ v : Based o, u = d + 2 • v := by
  let := metrizableSpaceMetric Y
  obtain ⟨δ, hδ, h⟩ := exists_double
  obtain ⟨D, hD, hdense⟩ := exists_countable_dense (Based o)
  refine ⟨D, hD, fun u ↦ ?_⟩
  obtain ⟨d, hd, hdu⟩ := Metric.dense_iff.1 hdense u δ hδ
  obtain ⟨v, hv⟩ := h (u - d) fun y ↦ by
    have h1 : dist (u.val y) (d.val y) ≤ dist u.val d.val := ContinuousMap.dist_apply_le_dist y
    rw [dist_eq_norm] at h1
    rw [Metric.mem_ball, dist_comm] at hd
    exact h1.trans_lt hd
  exact ⟨d, hdu, v, by rw [← hv]; abel⟩

instance [CompactSpace Y] [MetrizableSpace Y] : MetrizableSpace (Total o) := by
  obtain ⟨D, hD, h⟩ := exists_countable (o := o)
  have := hD.to_subtype
  let f (p : Total o) : Y × (D → T) := (p.val.1, fun d ↦ p.val.2 d)
  have hf : Continuous f := by fun_prop
  refine (hf.isClosedEmbedding fun p p' hpp ↦ ?_).isEmbedding.metrizableSpace
  have h1 : p.val.1 = p'.val.1 := congrArg (fun q : Y × (D → T) ↦ q.1) hpp
  refine Subtype.ext (Prod.ext h1 (funext fun u ↦ ?_))
  obtain ⟨d, hd, v, rfl⟩ := h u
  have h2 (p : Total o) : p.val.2 (d + 2 • v) = p.val.2 d + v.val p.val.1 := by
    rw [p.property.1, ← p.property.2 v]
    exact congrArg _ (map_nsmul (Total.hom p.property) 2 v)
  rw [h2, h2, h1]
  exact congrArg (· + _) (congrFun (congrArg (fun q : Y × (D → T) ↦ q.2) hpp) ⟨d, hd⟩)

/-! ### Homogeneity -/

/-- The action of a self-map on the based maps. -/
def pull (o : Y) (k : Y ≃ₜ Y) (u : Based o) : Based o := toBased o (u.val.comp ⟨k, k.continuous⟩)

theorem pull_add (k : Y ≃ₜ Y) (u v : Based o) : pull o k (u + v) = pull o k u + pull o k v :=
  toBased_add (u.val.comp ⟨k, k.continuous⟩) (v.val.comp ⟨k, k.continuous⟩)

theorem pull_apply (k : Y ≃ₜ Y) (u : Based o) (y : Y) :
    (pull o k u).val y = u.val (k y) - u.val (k o) := rfl

theorem pull_pull (k : Y ≃ₜ Y) (u : Based o) : pull o k (pull o k.symm u) = u := by
  refine Subtype.ext (ContinuousMap.ext fun y ↦ ?_)
  change (u.val (k.symm (k y)) - u.val (k.symm o)) - (u.val (k.symm (k o)) - u.val (k.symm o)) = _
  rw [k.symm_apply_apply, k.symm_apply_apply, u.property]
  abel

/-- A homeomorphism of the base lifts to the total space, with a given value at a point. -/
theorem exists_homeomorph [CompactSpace Y] [T2Space Y] (k : Y ≃ₜ Y) (x x' : Total o)
    (h : k x.val.1 = x'.val.1) : ∃ K : Total o ≃ₜ Total o, K x = x' := by
  let w (u : Based o) : T := x'.val.2 u - x.val.2 (pull o k u)
  have hwa (u v : Based o) : w (u + v) = w u + w v := by
    change x'.val.2 (u + v) - x.val.2 (pull o k (u + v)) =
      (x'.val.2 u - x.val.2 (pull o k u)) + (x'.val.2 v - x.val.2 (pull o k v))
    rw [pull_add, x.property.1, x'.property.1]
    abel
  have hw2 (u : Based o) : 2 • w u = u.val (k o) := by
    change 2 • (x'.val.2 u - x.val.2 (pull o k u)) = _
    rw [smul_sub, x.property.2, x'.property.2, pull_apply, h]
    abel
  let K (p : Total o) : Total o := ⟨(k p.val.1, fun u ↦ p.val.2 (pull o k u) + w u), by
    refine ⟨fun u v ↦ ?_, fun u ↦ ?_⟩
    · change p.val.2 (pull o k (u + v)) + w (u + v) =
        (p.val.2 (pull o k u) + w u) + (p.val.2 (pull o k v) + w v)
      rw [pull_add, p.property.1, hwa]
      abel
    · change 2 • (p.val.2 (pull o k u) + w u) = u.val (k p.val.1)
      rw [smul_add, hw2, p.property.2, pull_apply]
      abel⟩
  have hK : Continuous K := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  have hbij : Function.Bijective K := by
    constructor
    · intro p p' hpp
      have h1 := congrArg Subtype.val hpp
      refine Subtype.ext (Prod.ext (k.injective (congrArg Prod.fst h1)) (funext fun u ↦ ?_))
      have h2 := congrFun (congrArg Prod.snd h1) (pull o k.symm u)
      have h3 := add_right_cancel (h2 : p.val.2 (pull o k (pull o k.symm u)) + w _ =
        p'.val.2 (pull o k (pull o k.symm u)) + w _)
      rwa [pull_pull] at h3
    · intro p
      refine ⟨⟨(k.symm p.val.1, fun u ↦ p.val.2 (pull o k.symm u) - w (pull o k.symm u)),
        fun u v ↦ ?_, fun u ↦ ?_⟩, Subtype.ext (Prod.ext (k.apply_symm_apply _)
          (funext fun u ↦ ?_))⟩
      · change p.val.2 (pull o k.symm (u + v)) - w (pull o k.symm (u + v)) =
          (p.val.2 (pull o k.symm u) - w (pull o k.symm u)) +
            (p.val.2 (pull o k.symm v) - w (pull o k.symm v))
        rw [pull_add, p.property.1, hwa]
        abel
      · change 2 • (p.val.2 (pull o k.symm u) - w (pull o k.symm u)) = u.val (k.symm p.val.1)
        rw [smul_sub, p.property.2, hw2, pull_apply]
        change (u.val (k.symm p.val.1) - _) - (u.val (k.symm (k o)) - u.val (k.symm o)) = _
        rw [k.symm_apply_apply, u.property]
        abel
      · change (p.val.2 (pull o k.symm (pull o k u)) - w (pull o k.symm (pull o k u))) + w u = _
        rw [show pull o k.symm (pull o k u) = u from pull_pull k.symm u]
        abel
  let e := (isHomeomorph_iff_continuous_bijective.2 ⟨hK, hbij⟩).homeomorph K
  refine ⟨e, Subtype.ext (Prod.ext h (funext fun u ↦ ?_))⟩
  change x.val.2 (pull o k u) + (x'.val.2 u - x.val.2 (pull o k u)) = _
  abel

/-! ### Fibres -/

/-- A connected set in a fibre has at most one point. -/
theorem eq_of_isPreconnected {K : Set (Total o)} (hK : IsPreconnected K) {x y : Total o}
    (hx : x ∈ K) (hy : y ∈ K) (h : ∀ p ∈ K, p.val.1 = x.val.1) : x = y := by
  refine Subtype.ext (Prod.ext (h y hy).symm (funext fun u ↦ ?_))
  have h1 := eq_of_torsion_map hK (f := fun p ↦ p.val.2 u - x.val.2 u) (by fun_prop)
    (fun p hp ↦ by rw [smul_sub, p.property.2, x.property.2, h p hp, sub_self]) hx hy
  rw [sub_self] at h1
  exact (sub_eq_zero.1 h1.symm).symm

end TopologyByExample.OpenProblems.Resolved.EvenCovers
