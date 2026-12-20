/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableActionsSpineGroups
public import TopologyByExample.Spaces.PuncturedRigidSquareSum

/-!
# Wedge of the countable metric hedgehog and a rigid square

A neighbourhood meeting the hedgehog contains a subinterval on which
a nonidentity homeomorphism can be supported. The complement of the
hedgehog supports no such map. Thus every homeomorphism preserves the
punctured square, and hence also its closure, the whole rigid square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open scoped unitInterval

namespace TopologyByExample.Spaces.CountableMetricHedgehog

private theorem motion_interval (V : Set I) (ho : IsOpen V) (hn : V.Nonempty) :
    ∃ f : I ≃ₜ I, f 0 = 0 ∧ (∃ z, f z ≠ z) ∧ ∀ z ∉ V, f z = z := by
  obtain ⟨t, ht⟩ := hn
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  have hm : t.val ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo zero_ne_one]
    exact t.property
  obtain ⟨x, hx, hs⟩ := mem_closure_iff.mp hm W hw ht
  obtain ⟨B, hb, hxb, hsub, hmove⟩ :=
    HomeoGroups.real_slh.out x _ (hw.inter isOpen_Ioo) ⟨hx, hs⟩
  obtain ⟨y, hne, hy⟩ := (dense_compl_singleton x).exists_mem_open hb ⟨x, hxb⟩
  obtain ⟨g, hg, fixed⟩ := hmove x hxb y hy
  have hset : Icc (0 : ℝ) 1 = g ⁻¹' Icc 0 1 := by
    ext z
    change z ∈ Icc (0 : ℝ) 1 ↔ g z ∈ Icc (0 : ℝ) 1
    by_cases hm : z ∈ B
    · have hgB : g z ∈ B := by
        by_contra hc
        exact hc (by rw [g.injective (fixed _ hc)]; exact hm)
      exact iff_of_true (Ioo_subset_Icc_self (hsub hm).2) (Ioo_subset_Icc_self (hsub hgB).2)
    rw [fixed _ hm]
  refine ⟨g.sets hset, Subtype.ext (fixed 0 fun h ↦ lt_irrefl _ (hsub h).2.1), ?_, ?_⟩
  · refine ⟨⟨x, Ioo_subset_Icc_self hs⟩, fun he ↦ hne ?_⟩
    exact hg.symm.trans (congrArg Subtype.val he)
  intro z hz
  exact Subtype.ext (fixed _ fun h ↦ hz (hsub h).1)

theorem motion (U : Set Hedgehog) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ f : Hedgehog ≃ₜ Hedgehog, (∃ z, f z ≠ z) ∧ ∀ z ∉ U, f z = z := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨i, t, rfl⟩ := exists_spine x
  obtain ⟨f, hf, ⟨s, hs⟩, hfix⟩ := motion_interval _
    (ho.preimage (continuous_spine i)) ⟨t, hx⟩
  refine ⟨onSpine i f hf, ⟨spine i s, ?_⟩, ?_⟩
  · rw [onSpine_apply]
    exact (spine_injective i).ne hs
  intro z hz
  by_cases hp : proj i z = 0
  · exact onSpine_else i f hf hp
  have hm : proj i z ∉ spine i ⁻¹' U := fun h ↦ hz ((eq_spine hp).symm ▸ h)
  rw [eq_spine hp, onSpine_apply, hfix _ hm]

namespace Square

/-- The attachment is at the lower left corner of the square. -/
abbrev corner := PuncturedRigidSquareSum.puncture 0

/-- Attach a compact rigid square at the hub. -/
abbrev Space := {z : Hedgehog × RigidSquare // z.1 = zero ∨ z.2 = corner}

/-- The hedgehog summand. -/
def hedgehog (x : Hedgehog) : Space := ⟨(x, corner), Or.inr rfl⟩

/-- The rigid square summand. -/
def square (k : RigidSquare) : Space := ⟨(zero, k), Or.inl rfl⟩

instance : Nonempty Space := ⟨hedgehog zero⟩

local instance : MetrizableSpace RigidSquare := RigidSquare.metrizableSpace

theorem metrizable : MetrizableSpace Space := by
  let : MetricSpace RigidSquare := metrizableSpaceMetric _
  infer_instance

theorem continuous_hedgehog : Continuous hedgehog :=
  (continuous_id.prodMk continuous_const).subtype_mk _

theorem continuous_square : Continuous square :=
  (continuous_const.prodMk continuous_id).subtype_mk _

theorem first : Continuous (fun z : Space ↦ z.val.1) :=
  continuous_fst.comp continuous_subtypeVal

theorem second : Continuous (fun z : Space ↦ z.val.2) :=
  continuous_snd.comp continuous_subtypeVal

theorem cover : range hedgehog ∪ range square = univ := by
  apply eq_univ_of_forall
  rintro ⟨⟨x, k⟩, hx | hk⟩
  · exact Or.inr ⟨k, Subtype.ext (Prod.ext hx.symm rfl)⟩
  exact Or.inl ⟨x, Subtype.ext (Prod.ext rfl hk.symm)⟩

theorem connected : PreconnectedSpace Space := by
  have := CountableMetricHedgehog.connected
  have := RigidSquare.preconnectedSpace
  constructor
  rw [← cover]
  exact (isPreconnected_range continuous_hedgehog).union (hedgehog zero)
    (mem_range_self _) ⟨corner, rfl⟩ (isPreconnected_range continuous_square)

theorem separable : SeparableSpace Space := by
  have := CountableMetricHedgehog.separable
  have := RigidSquare.separableSpace
  rw [← isSeparable_univ_iff, ← cover]
  exact (isSeparable_range continuous_hedgehog).union (isSeparable_range continuous_square)

/-- Each homeomorphism of the hedgehog extends over the square by the identity. -/
def extend (f : Hedgehog ≃ₜ Hedgehog) : Space ≃ₜ Space where
  toFun z := ⟨(f z.val.1, z.val.2), z.property.imp_left fun hx ↦
    (congrArg f hx).trans (hub_fixed f)⟩
  invFun z := ⟨(f.symm z.val.1, z.val.2), z.property.imp_left fun hx ↦
    (congrArg f.symm hx).trans (hub_fixed f.symm)⟩
  left_inv _ := Subtype.ext (Prod.ext (f.symm_apply_apply _) rfl)
  right_inv _ := Subtype.ext (Prod.ext (f.apply_symm_apply _) rfl)
  continuous_toFun := ((f.continuous.comp first).prodMk second).subtype_mk _
  continuous_invFun := ((f.symm.continuous.comp first).prodMk second).subtype_mk _

/-- The closed hedgehog in the wedge carries all of its original motions. -/
def inclusion : Inclusion Space where
  inc := hedgehog
  closed := Function.LeftInverse.isClosedEmbedding (fun _ ↦ rfl) first continuous_hedgehog
  lift := extend
  inside _ _ := rfl
  outside f z hz := by
    have he := z.property.resolve_right (fun h ↦ hz ⟨_, Subtype.ext (Prod.ext rfl h.symm)⟩)
    exact Subtype.ext (Prod.ext (((congrArg f he).trans (hub_fixed f)).trans he.symm) rfl)

theorem noncompact : ¬CompactSpace Space := inclusion.noncompact

theorem uncountable : ¬CountableHomeomorphismGroup Space := inclusion.uncountable

theorem nontorsion : ¬TorsionHomeomorphismGroup Space := inclusion.nontorsion

theorem nonabelian : ¬AbelianHomeomorphismGroup Space := inclusion.nonabelian

theorem not_compactOpen : ¬CompactOpenHomeoGroup Space := inclusion.not_compactOpen

private theorem square_image {g : Space ≃ₜ Space}
    (h : ∀ k, (g (square k)).val.1 = zero) (k : RigidSquare) :
    g (square k) = square (g (square k)).val.2 :=
  Subtype.ext (Prod.ext (h k) rfl)

private theorem fixed_on_square {g : Space ≃ₜ Space}
    (h : ∀ k, (g (square k)).val.1 = zero)
    (h' : ∀ k, (g.symm (square k)).val.1 = zero)
    (k : RigidSquare) : g (square k) = square k := by
  let f : RigidSquare ≃ₜ RigidSquare :=
    { toFun t := (g (square t)).val.2
      invFun t := (g.symm (square t)).val.2
      left_inv t := by
        dsimp only
        rw [← square_image h t, g.symm_apply_apply]
        rfl
      right_inv t := by
        dsimp only
        rw [← square_image h' t, g.apply_symm_apply]
        rfl
      continuous_toFun := second.comp (g.continuous.comp continuous_square)
      continuous_invFun := second.comp (g.symm.continuous.comp continuous_square) }
  exact (square_image h k).trans
    (congrArg square (DFunLike.congr_fun (RigidSquare.rigidSpace.out f) k))

private theorem identity_square {g : Space ≃ₜ Space}
    (h : ∀ x, g (hedgehog x) = hedgehog x) (k : RigidSquare) :
    (g (square k)).val.1 = zero := by
  rcases (g (square k)).property with hx | hk
  · exact hx
  have he : g (square k) = hedgehog (g (square k)).val.1 := Subtype.ext (Prod.ext rfl hk)
  have hm := g.injective (he.trans (h _).symm)
  exact congrArg (fun z : Space ↦ z.val.1) hm.symm

private theorem identity_outside {g : Space ≃ₜ Space}
    (h : ∀ x, g (hedgehog x) = hedgehog x) : g = Homeomorph.refl _ := by
  apply Homeomorph.ext
  intro z
  have hz : z ∈ range hedgehog ∪ range square := cover.symm ▸ mem_univ _
  rcases hz with ⟨x, rfl⟩ | ⟨k, rfl⟩
  · exact h _
  exact fixed_on_square (identity_square h)
    (identity_square fun x ↦ g.symm_apply_eq.mpr (h x).symm) k

/-- A homeomorphism cannot move an open piece of the hedgehog into the
punctured square, as the latter supports no nonidentity homeomorphism. -/
theorem preserves_hedgehog (g : Space ≃ₜ Space) (x : Hedgehog) :
    g (hedgehog x) ∈ range hedgehog := by
  by_contra hn
  let U := (g ∘ hedgehog) ⁻¹' (range hedgehog)ᶜ
  have hc : IsClosed (range hedgehog) := inclusion.closed.isClosed_range
  have hu : IsOpen U := hc.isOpen_compl.preimage (g.continuous.comp continuous_hedgehog)
  obtain ⟨f, ⟨y, hy⟩, hf⟩ := motion U hu ⟨x, hn⟩
  let e := g.symm.trans ((extend f).trans g)
  have he : e = Homeomorph.refl Space := by
    apply identity_outside
    intro z
    change g (extend f (g.symm (hedgehog z))) = hedgehog z
    apply g.eq_symm_apply.mp
    by_cases hm : g.symm (hedgehog z) ∈ range hedgehog
    · obtain ⟨a, ha⟩ := hm
      rw [← ha]
      exact congrArg hedgehog (hf a fun h ↦ h ⟨z, (g.apply_symm_apply _).symm.trans
        (congrArg g ha.symm)⟩)
    exact inclusion.outside _ _ hm
  have heq := DFunLike.congr_fun he (g (hedgehog y))
  simp only [e, Homeomorph.trans_apply, Homeomorph.symm_apply_apply,
    Homeomorph.refl_apply] at heq
  exact hy (inclusion.closed.injective (g.injective heq))

private theorem dense_away : Dense ({corner}ᶜ : Set RigidSquare) := by
  have := RigidSquare.preconnectedSpace
  have := RigidSquare.nontrivial
  apply dense_compl_singleton_iff_not_open.mpr
  intro ho
  have he := (isClopen_iff.mp ⟨isClosed_singleton, ho⟩).resolve_left
    (singleton_nonempty _).ne_empty
  obtain ⟨k, hk⟩ := exists_ne corner
  exact hk (show k ∈ ({corner} : Set RigidSquare) by rw [he]; trivial)

private theorem preserves_square (g : Space ≃ₜ Space) (k : RigidSquare) :
    (g (square k)).val.1 = zero := by
  let p (u : RigidSquare) := (g (square u)).val.1
  have hc : Continuous p := first.comp (g.continuous.comp continuous_square)
  suffices he : EqOn p (fun _ ↦ zero) {corner}ᶜ from
    he.closure hc continuous_const (dense_away k)
  intro t ht
  refine (g (square t)).property.resolve_right (fun h ↦ ht ?_)
  have he : g (square t) = hedgehog (p t) := Subtype.ext (Prod.ext rfl h)
  have hh := preserves_hedgehog g.symm (p t)
  rw [← he, g.symm_apply_apply] at hh
  obtain ⟨x, hx⟩ := hh
  exact congrArg (fun z : Space ↦ z.val.2) hx.symm

/-- The original rigid square is fixed pointwise. -/
theorem square_fixed (g : Space ≃ₜ Space) (k : RigidSquare) : g (square k) = square k :=
  fixed_on_square (preserves_square g) (preserves_square g.symm) k

theorem fixed : HomeomorphismFixedPointProperty Space :=
  ⟨fun g ↦ ⟨_, square_fixed g corner⟩⟩

theorem orbits : ¬FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, hc⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  have hf : (univ : Set RigidSquare).Finite := by
    refine (hs.image (fun z ↦ z.val.2)).subset fun k _ ↦ ?_
    obtain ⟨z, hz, g, hg⟩ := hc (square k)
    exact ⟨z, hz, congrArg (fun w : Space ↦ w.val.2)
      (g.injective (hg.trans (square_fixed g k).symm))⟩
  exact (infinite_range_of_injective PuncturedRigidSquareSum.puncture_injective)
    (hf.subset (subset_univ _))

end Square

end TopologyByExample.Spaces.CountableMetricHedgehog
