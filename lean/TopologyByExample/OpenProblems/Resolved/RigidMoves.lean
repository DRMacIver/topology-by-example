/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Resolved.RigidSplit
import Mathlib.Data.ZMod.Basic
import TopologyByExample.OpenProblems.Resolved.RigidMeasure

/-!
# A zero-dimensional homogeneous compact space whose self-maps are not a bounded semigroup

Let `S(X)` be the semigroup of all continuous maps of a space `X` to itself with the topology of
pointwise convergence. We take for `X` the group of sequences of integers modulo two with the
points of a rigid subgroup doubled. This is a zero-dimensional homogeneous compact Hausdorff space
in which finite sets and pairs of points can be moved freely by homeomorphisms. Every continuous
injection of `X` into itself is a homeomorphism. Therefore both factors of a homeomorphism in
`S(X)` are homeomorphisms.

Let `O₁` and `O₂` be disjoint clopen neighbourhoods of two points `x₁` and `x₂`. If finitely many
left translates of the neighbourhood `{u | u x₁ ∈ O₁, u x₂ ∈ O₂}` of the identity covered `S(X)`,
then finitely many sets `a(O₁) × a(O₂)`, where `a` is a homeomorphism, would cover the complement
of the diagonal of `X × X`. The union of these sets is closed and disjoint from the diagonal, and
this is impossible, because the diagonal has empty interior. If finitely many right translates of
the neighbourhood `{u | u x ∈ O}` covered `S(X)`, then no homeomorphism could move the finite set of
the inverse images of `x` under the translating homeomorphisms into the complement of `O`.

The questions are Problems 3 and 4 (I. V. Protasov) in T. Banakh, M. Choban, I. Guran and
I. Protasov, *Some open problems in topological algebra*, 2012.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RigidSplit

open RigidGroup

/-- There are no isolated points. -/
public instance neBot (p : Split) : (𝓝[≠] p).NeBot := by
  refine mem_closure_iff_nhdsWithin_neBot.1 (mem_closure_iff_nhds.2 fun U hU ↦ ?_)
  obtain ⟨c, k, h⟩ := exists_cylinder hU
  let d : Seq := c + Pi.single k 1
  have h1 : pt c 0 ∈ cylinder c k := fun i _ ↦ rfl
  have h2 : pt d 0 ∈ cylinder c k := fun i hi ↦ by
    simp [d, hi.ne]
  by_cases hp : pt c 0 = p
  · refine ⟨pt d 0, h h2, fun h3 : pt d 0 = p ↦ ?_⟩
    have h4 := congrFun (congrArg proj (h3.trans hp.symm)) k
    simp [d] at h4
  · exact ⟨pt c 0, h h1, hp⟩

/-- A homeomorphism can move one point and fix finitely many others. -/
public theorem exists_move {p q : Split} {F : Set Split} (hF : F.Finite) (hp : p ∉ F)
    (hq : q ∉ F) : ∃ h : Split ≃ₜ Split, h p = q ∧ ∀ x ∈ F, h x = x := by
  by_cases hpq : p = q
  · exact ⟨Homeomorph.refl _, hpq, fun x _ ↦ rfl⟩
  obtain ⟨h, h1, -, h2⟩ := exists_swap hpq (hF.isClosed.isOpen_compl.mem_nhds hp)
    (hF.isClosed.isOpen_compl.mem_nhds hq)
  exact ⟨h, h1, fun x hx ↦ h2 x (fun h ↦ h hx) fun h ↦ h hx⟩

/-- A homeomorphism can move two points and fix finitely many others. -/
public theorem exists_move_two {x₁ x₂ y₁ y₂ : Split} (hx : x₁ ≠ x₂) (hy : y₁ ≠ y₂) {F : Set Split}
    (hF : F.Finite) (hx₁ : x₁ ∉ F) (hx₂ : x₂ ∉ F) (hy₁ : y₁ ∉ F) (hy₂ : y₂ ∉ F) :
    ∃ h : Split ≃ₜ Split, h x₁ = y₁ ∧ h x₂ = y₂ ∧ ∀ x ∈ F, h x = x := by
  obtain ⟨h, h1, h2⟩ := exists_move hF hx₁ hy₁
  have h3 : h x₂ ∉ insert y₁ F := by
    rintro (h3 | h3)
    · exact hx (h.injective (h1.trans h3.symm))
    · exact hx₂ (h.injective (h2 _ h3) ▸ h3)
  have h4 : y₂ ∉ insert y₁ F := by
    rintro (h4 | h4)
    · exact hy h4.symm
    · exact hy₂ h4
  obtain ⟨k, h5, h6⟩ := exists_move (hF.insert y₁) h3 h4
  refine ⟨h.trans k, ?_, h5, fun x hx ↦ ?_⟩
  · exact (congrArg k h1).trans (h6 _ (mem_insert _ _))
  · exact (congrArg k (h2 x hx)).trans (h6 _ (mem_insert_of_mem _ hx))

/-- A homeomorphism can move a finite set into a nonempty open set. -/
theorem exists_into {Z : Set Split} (hZ : Z.Finite) {O : Set Split} (hO : IsOpen O)
    (hn : O.Nonempty) : ∃ h : Split ≃ₜ Split, ∀ z ∈ Z, h z ∈ O := by
  induction Z, hZ using Set.Finite.induction_on with
  | empty => exact ⟨Homeomorph.refl _, fun z hz ↦ hz.elim⟩
  | @insert z Z hz hZ ih =>
    obtain ⟨h, hh⟩ := ih
    obtain ⟨o, ho⟩ := hn
    have hinf : O.Infinite := infinite_of_mem_nhds o (hO.mem_nhds ho)
    obtain ⟨w, hwO, hw⟩ := (hinf.sdiff (hZ.image h)).nonempty
    have h1 : h z ∉ h '' Z := fun h1 ↦ hz ((h.injective.mem_set_image).1 h1)
    obtain ⟨k, h2, h3⟩ := exists_move (hZ.image h) h1 hw
    refine ⟨h.trans k, ?_⟩
    rintro x (rfl | hx)
    · exact h2 ▸ hwO
    · change k (h x) ∈ O
      rw [h3 _ (mem_image_of_mem h hx)]
      exact hh x hx

public theorem homogeneous : IsHomogeneousSpace Split := fun x y ↦ by
  obtain ⟨h, h1, -⟩ := exists_move finite_empty (notMem_empty x) (notMem_empty y)
  exact ⟨h, h1⟩

public instance : Nontrivial Split :=
  ⟨pt 0 0, pt 1 0, fun h ↦ zero_ne_one (α := Seq) (congrArg proj h)⟩

/-- If the composition of two continuous maps is injective, both maps are bijective. -/
theorem factor {a u : C(Split, Split)} (h : Injective (a ∘ u)) : Bijective u ∧ Bijective a := by
  have h1 : Injective u := Injective.of_comp h
  have h2 (u : C(Split, Split)) (h1 : Injective u) : Surjective u := by
    have := image_eq isClopen_univ u.continuous.continuousOn h1.injOn (subset_univ _)
    rwa [image_univ, range_eq_univ] at this
  have h3 : Injective a := by
    intro x y hxy
    obtain ⟨x, rfl⟩ := h2 u h1 x
    obtain ⟨y, rfl⟩ := h2 u h1 y
    rw [h hxy]
  exact ⟨⟨h1, h2 u h1⟩, h3, h2 a h3⟩

theorem finite_bijective (F : Finset C(Split, Split)) :
    {a : C(Split, Split) | a ∈ F ∧ Bijective a}.Finite :=
  F.finite_toSet.subset fun _ ha ↦ ha.1

/-- The semigroup of the continuous self-maps of a zero-dimensional homogeneous compact Hausdorff
space with the topology of pointwise convergence need not be left-bounded. -/
public theorem op3306 :
    ¬SpmAndArxivSurveys.BanakhProtasovSemigroupSelfMapsLeftBoundedZeroDimCompactHomog := by
  intro H
  obtain ⟨x₁, x₂, hx⟩ := exists_pair_ne Split
  obtain ⟨V, W, hV, hW, hxV, hxW, hVW⟩ := t2_separation hx
  obtain ⟨O₁, ⟨hO₁, hx₁⟩, h1⟩ := (nhds_basis_isClopen x₁).mem_iff.1 (hV.mem_nhds hxV)
  obtain ⟨O₂, ⟨hO₂, hx₂⟩, h2⟩ := (nhds_basis_isClopen x₂).mem_iff.1 (hW.mem_nhds hxW)
  have hd : Disjoint O₁ O₂ := hVW.mono h1 h2
  let P : Set (Split → Split) := {f | f x₁ ∈ O₁ ∧ f x₂ ∈ O₂}
  have hP : IsOpen P := (hO₁.isOpen.preimage (continuous_apply x₁)).inter
    (hO₂.isOpen.preimage (continuous_apply x₂))
  obtain ⟨F, hF⟩ := H Split homogeneous ((fun f : C(Split, Split) ↦ (f : Split → Split)) ⁻¹' P)
    (isOpen_induced hP) ⟨hx₁, hx₂⟩
  let M : Set (Split × Split) := ⋃ a ∈ {a : C(Split, Split) | a ∈ F ∧ Bijective a},
    (a '' O₁) ×ˢ (a '' O₂)
  have hM : IsClosed M := by
    refine (finite_bijective F).isClosed_biUnion fun a _ ↦ ?_
    exact (hO₁.isClosed.isCompact.image a.continuous).isClosed.prod
      (hO₂.isClosed.isCompact.image a.continuous).isClosed
  have hsub (y : Split) (hy : y ≠ x₁) : (y, x₁) ∈ M := by
    obtain ⟨h, hh₁, hh₂, -⟩ := exists_move_two hx hy finite_empty (notMem_empty _)
      (notMem_empty _) (notMem_empty _) (notMem_empty _)
    obtain ⟨a, ha, u, hu, he⟩ := hF ⟨h, h.continuous⟩
    have he' (z : Split) : h z = a (u z) := DFunLike.congr_fun he z
    have hb := (factor (a := a) (u := u) (by
      have : a ∘ u = h := funext fun z ↦ (he' z).symm
      rw [this]
      exact h.injective)).2
    refine mem_iUnion₂.2 ⟨a, ⟨ha, hb⟩, ⟨u x₁, hu.1, ?_⟩, ⟨u x₂, hu.2, ?_⟩⟩
    · exact (he' x₁).symm.trans hh₁
    · exact (he' x₂).symm.trans hh₂
  have hdiag : (x₁, x₁) ∈ M := by
    have h3 : x₁ ∈ closure {x₁}ᶜ := mem_closure_iff_nhdsWithin_neBot.2 (neBot x₁)
    have h4 : Continuous fun y : Split ↦ (y, x₁) := by fun_prop
    exact hM.closure_subset (map_mem_closure (f := fun y ↦ (y, x₁)) h4 h3 fun y hy ↦ hsub y hy)
  obtain ⟨a, ⟨-, ha⟩, ⟨o₁, ho₁, h3⟩, ⟨o₂, ho₂, h4⟩⟩ := mem_iUnion₂.1 hdiag
  exact disjoint_left.1 hd ho₁ (ha.1 (h3.trans h4.symm) ▸ ho₂)

/-- The semigroup of the continuous self-maps of a zero-dimensional homogeneous compact Hausdorff
space with the topology of pointwise convergence need not be right-bounded. -/
public theorem op3593 :
    ¬SpmAndArxivSurveys.BanakhProtasovSemigroupSelfMapsRightBoundedZeroDimHomog := by
  intro H
  obtain ⟨x, y, hx⟩ := exists_pair_ne Split
  obtain ⟨O, ⟨hO, hxO⟩, h1⟩ := (nhds_basis_isClopen x).mem_iff.1 (isOpen_ne.mem_nhds hx)
  let P : Set (Split → Split) := {f | f x ∈ O}
  have hP : IsOpen P := hO.isOpen.preimage (continuous_apply x)
  obtain ⟨F, hF⟩ := H Split homogeneous ((fun f : C(Split, Split) ↦ (f : Split → Split)) ⁻¹' P)
    (isOpen_induced hP) hxO
  let Z : Set Split := ⋃ a ∈ {a : C(Split, Split) | a ∈ F ∧ Bijective a}, a ⁻¹' {x}
  have hZ : Z.Finite := (finite_bijective F).biUnion fun a ha ↦
    (finite_singleton x).preimage ha.2.1.injOn
  obtain ⟨h, hh⟩ := exists_into hZ hO.compl.isOpen ⟨y, fun hy ↦ h1 hy rfl⟩
  obtain ⟨a, ha, u, hu, he⟩ := hF ⟨h, h.continuous⟩
  have he' (z : Split) : h z = u (a z) := DFunLike.congr_fun he z
  have hb := (factor (a := u) (u := a) (by
    have : u ∘ a = h := funext fun z ↦ (he' z).symm
    rw [this]
    exact h.injective)).1
  obtain ⟨z, hz⟩ := hb.2 x
  refine hh z (mem_iUnion₂.2 ⟨a, ⟨ha, hb⟩, hz⟩) ?_
  rw [he', hz]
  exact hu

end TopologyByExample.OpenProblems.Resolved.RigidSplit
