/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20
import Halbeisen.Ch20.I20_5
import Halbeisen.Ch20.S_t_omega1_aronszajn

/-!
# Halbeisen 20.S.aronszajn_provable: the existence of Aronszajn trees is a ZFC theorem

The remark asserts a ZFC-provable existence result for Aronszajn trees. The in-scope claim is the
existence theorem itself: some tree of height `ω₁` with countable branches and countable levels
exists, that is, a type with a relation satisfying the glossary's `OrderTree.IsAronszajnTree`. The
statement is taken in `Type`, since the glossary's ordinal `ω₁` is `Ordinal.{0}`. Provability in
ZFC is a metamathematical notion, and the Lean theorem is its formal counterpart: a proof of
this theorem is a proof from the foundations used by the formalization.

The remark also contrasts this with the status of Suslin trees, and mentions consistency results
about them. Both are claims about provability and consistency, so they are deferred parts of the
item and are not formalized here. Suslin trees are not stated in this file either.

No hypothesis is added, and the statement is not weakened. The tree is the tree `T_ω₁` built from
the sequence of Lemma 20.5 (formalized in `Ch20/I20_5.lean`, with its tree properties in
`Ch20/S_t_omega1_aronszajn.lean`). Its nodes live in `Type 1`, so the proof transports the tree
along an equivalence with a `Type` (the shrinking of the node type, which is small because its
nodes are determined by countable initial segments of sequences of naturals). The transport
preserves the tree, height, branch and level properties.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Small helpers -/

/-- The lift of `ω₁` to universe one is the universe-polymorphic copy `omegaOneAt`. -/
private theorem lift_omegaOne_eq : Ordinal.lift.{1} omegaOne = omegaOneAt.{1} := by
  unfold omegaOne omegaOneAt
  rw [Cardinal.lift_ord, Cardinal.lift_aleph, Ordinal.lift_one]

/-- The nodes of `T_ω₁` form a small type: a node is determined by its first coordinate below `ω₁`
and by its function on that initial segment. -/
private theorem small_tOmega1 (e : Ordinal.{0} → Ordinal.{0} → ℕ) : Small.{0} (TOmega1 e) := by
  refine small_of_injective (f := fun p : TOmega1 e =>
    (⟨⟨p.1.1, p.2.1⟩, fun ξ => p.1.2 ξ.1⟩ :
      Σ a : Set.Iio omegaOne, (Set.Iio (a : Ordinal.{0}) → ℕ))) ?_
  rintro ⟨⟨a, g⟩, hp⟩ ⟨⟨c, k⟩, hq⟩ h
  dsimp only at h
  obtain ⟨h1, h2⟩ := Sigma.mk.inj_iff.1 h
  have hac : a = c := congrArg Subtype.val h1
  subst hac
  have hgk : g = k := by
    funext ξ
    by_cases hξ : ξ < a
    · exact congrFun (heq_iff_eq.1 h2) ⟨ξ, hξ⟩
    · have h0 : g ξ = 0 := hp.2.1 ξ (not_lt.1 hξ)
      have h0' : k ξ = 0 := hq.2.1 ξ (not_lt.1 hξ)
      rw [h0, h0']
  exact Subtype.ext (Prod.ext rfl hgk)

/-! ### Transport of trees along an equivalence -/

/-- The relation `R` on `S`, transported along `f : S ≃ T` to `T`. -/
private def pushRel {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop) : T → T → Prop :=
  fun a b => R (f.symm a) (f.symm b)

private def pushIso {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop) :
    RelIso R (pushRel f R) :=
  { toEquiv := f
    map_rel_iff' := fun {a b} => by simp [pushRel] }

/-- The predecessors of `x` correspond to the predecessors of `f x`. -/
private def predIso {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop) (x : S) :
    RelIso (fun a b : {y : S // R y x} => R a.1 b.1)
      (fun a b : {y : T // pushRel f R y (f x)} => pushRel f R a.1 b.1) :=
  { toEquiv := f.subtypeEquiv (p := fun y => R y x) (q := fun y => pushRel f R y (f x))
      (fun a => by simp [pushRel])
    map_rel_iff' := fun {a b} => by show R (f.symm (f a.1)) (f.symm (f b.1)) ↔ R a.1 b.1; rw [f.symm_apply_apply, f.symm_apply_apply] }

/-- Restricting to the members of a set corresponds to restricting the transported relation. -/
private def subIso {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop) (s : Set T) :
    RelIso (fun a b : {x : S // f x ∈ s} => R a.1 b.1)
      (fun a b : {y : T // y ∈ s} => pushRel f R a.1 b.1) :=
  { toEquiv := f.subtypeEquiv (p := fun x => f x ∈ s) (q := fun y => y ∈ s) (fun _ => Iff.rfl)
    map_rel_iff' := fun {a b} => by simp [pushRel] }

private theorem treeOrderType_push {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop)
    (x : S) :
    OrderTree.treeOrderType R x =
      Ordinal.lift.{1} (OrderTree.treeOrderType (pushRel f R) (f x)) := by
  unfold OrderTree.treeOrderType
  by_cases hw : IsWellOrder {y : S // R y x} (fun a b => R a.1 b.1)
  · have := hw
    have hw' : IsWellOrder {y : T // pushRel f R y (f x)}
        (fun a b => pushRel f R a.1 b.1) :=
      (predIso f R x).symm.toRelEmbedding.isWellOrder
    have := hw'
    simp only [hw, hw', reduceDIte]
    have h := (predIso f R x).ordinal_lift_type_eq
    rw [Ordinal.lift_id'] at h
    exact h
  · have hw' : ¬ IsWellOrder {y : T // pushRel f R y (f x)}
        (fun a b => pushRel f R a.1 b.1) := by
      intro h
      have := h
      exact hw (predIso f R x).toRelEmbedding.isWellOrder
    simp only [hw, hw', reduceDIte]
    simp

private theorem mem_level_push {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop)
    (α : Ordinal.{0}) (x : T) :
    x ∈ OrderTree.level (pushRel f R) α ↔ f.symm x ∈ OrderTree.level R (Ordinal.lift.{1} α) := by
  unfold OrderTree.level
  simp only [Set.mem_ofPred_eq]
  rw [treeOrderType_push f R (f.symm x), f.apply_symm_apply, Ordinal.lift_inj]

private theorem isAronszajnTree_push {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop)
    (h : OrderTree.IsAronszajnTree R) : OrderTree.IsAronszajnTree (pushRel f R) := by
  obtain ⟨hR, hht, hbr, hlev⟩ := h
  have hRtree : OrderTree.IsOrderTree R := hR
  obtain ⟨hso, hwoS, hroot⟩ := hR
  have := hso
  -- the order is a strict order
  have hso' : IsStrictOrder T (pushRel f R) := (pushIso f R).symm.toRelEmbedding.isStrictOrder
  -- predecessors are well-ordered
  have hwo' : ∀ x : T, IsWellOrder {y : T // pushRel f R y x} (fun a b => pushRel f R a.1 b.1) := by
    intro x
    obtain ⟨x', rfl⟩ : ∃ x', f x' = x := ⟨f.symm x, f.apply_symm_apply x⟩
    have := hwoS x'
    exact (predIso f R x').symm.toRelEmbedding.isWellOrder
  -- the root
  obtain ⟨r0, hr0⟩ := hroot
  have hroot' : OrderTree.HasRoot (pushRel f R) := by
    refine ⟨f r0, ?_⟩
    ext x
    rw [mem_level_push, Ordinal.lift_zero, hr0, Set.mem_singleton_iff, Set.mem_singleton_iff,
      f.symm_apply_eq]
  have hIsO : OrderTree.IsOrderTree (pushRel f R) := ⟨hso', hwo', hroot'⟩
  -- the height
  have hHeight : OrderTree.height R = Ordinal.lift.{1} omegaOne := hht.trans lift_omegaOne_eq.symm
  have hw1 : OrderTree.level R (Ordinal.lift.{1} omegaOne) = ∅ := by
    have := OrderTree.level_height_eq_empty R
    rwa [hHeight] at this
  have hsInfS : sInf {β : Ordinal.{1} | OrderTree.level R β = ∅} = Ordinal.lift.{1} omegaOne := by
    rw [← OrderTree.height_eq_sInf hRtree, hHeight]
  have hsetEq : {α : Ordinal.{0} | OrderTree.level (pushRel f R) α = ∅} =
      {α : Ordinal.{0} | OrderTree.level R (Ordinal.lift.{1} α) = ∅} := by
    ext α
    simp only [Set.mem_ofPred_eq]
    constructor
    · intro h
      ext y
      simp only [Set.mem_empty_iff_false, iff_false]
      intro hy
      have hfy : f y ∈ OrderTree.level (pushRel f R) α := by
        rw [mem_level_push, f.symm_apply_apply]
        exact hy
      rw [h] at hfy
      simp at hfy
    · intro h
      ext x
      simp only [Set.mem_empty_iff_false, iff_false]
      intro hx
      rw [mem_level_push, h] at hx
      simp at hx
  -- branches and levels
  refine ⟨hIsO, ?_, ?_, ?_⟩
  · rw [OrderTree.height_eq_sInf hIsO, hsetEq, omegaOneAt_zero]
    apply le_antisymm
    · exact csInf_le' (show omegaOne ∈
        {α : Ordinal.{0} | OrderTree.level R (Ordinal.lift.{1} α) = ∅} from hw1)
    · apply le_csInf ⟨omegaOne, hw1⟩
      intro α hα
      have hα' : Ordinal.lift.{1} α ∈ {β : Ordinal.{1} | OrderTree.level R β = ∅} := hα
      have h1 : sInf {β : Ordinal.{1} | OrderTree.level R β = ∅} ≤ Ordinal.lift.{1} α :=
        csInf_le' hα'
      rw [hsInfS] at h1
      exact Ordinal.lift_le.1 h1
  · intro b' hb'
    obtain ⟨hlin', hmax'⟩ := hb'
    have hlin : OrderTree.IsLinearSubset R (f ⁻¹' b') := by
      intro x hx y hy hxy
      simpa [pushRel] using hlin' (f x) hx (f y) hy (fun h => hxy (f.injective h))
    have hmax : ∀ c : Set S, OrderTree.IsLinearSubset R c → f ⁻¹' b' ⊆ c → c ⊆ f ⁻¹' b' := by
      intro c hc hbc
      have hc' : OrderTree.IsLinearSubset (pushRel f R) (f '' c) := by
        rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
        simpa [pushRel] using hc x hx y hy (fun h => hxy (congrArg f h))
      have hsub : b' ⊆ f '' c := by
        intro z hz
        exact ⟨f.symm z, hbc (by simpa using hz), f.apply_symm_apply z⟩
      exact fun x hx => hmax' (f '' c) hc' hsub ⟨x, hx, rfl⟩
    obtain ⟨α, hα, hcount⟩ := hbr (f ⁻¹' b') ⟨hlin, hmax⟩
    have hcS : (f ⁻¹' b').Countable := (OrderTree.countable_Iio_iff_of_isBranchLength hα).1 hcount
    obtain ⟨hw, -⟩ := hα
    have hw0 : IsWellOrder {x : S // f x ∈ b'} (fun a b => R a.1 b.1) := hw
    have := hw0
    have hwT : IsWellOrder {y : T // y ∈ b'} (fun a b => pushRel f R a.1 b.1) :=
      (subIso f R b').symm.toRelEmbedding.isWellOrder
    have := hwT
    have hcT : b'.Countable := by
      have h := hcS.image f
      rwa [Set.image_preimage_eq b' f.surjective] at h
    exact (OrderTree.isCountableBranch_iff_countable
      (⟨hwT, rfl⟩ : OrderTree.IsBranchLength (pushRel f R) b'
        (Ordinal.type (fun a b : {y : T // y ∈ b'} => pushRel f R a.1 b.1)))).2 hcT
  · intro α
    refine Set.Countable.mono ?_ ((hlev (Ordinal.lift.{1} α)).image f)
    intro x hx
    exact ⟨f.symm x, (mem_level_push f R α x).1 hx, f.apply_symm_apply x⟩

/-- Halbeisen 20.S.aronszajn_provable. There exists an Aronszajn tree: a tree of height `ω₁` in
which every branch and every level is countable. -/
theorem exists_aronszajnTree :
    ∃ (T : Type) (lt : T → T → Prop), OrderTree.IsAronszajnTree lt := by
  obtain ⟨e, he⟩ := exists_isLemma205Sequence
  have := small_tOmega1 e
  exact ⟨Shrink.{0} (TOmega1 e), pushRel (equivShrink (TOmega1 e)) (tOmega1Lt e),
    isAronszajnTree_push (equivShrink (TOmega1 e)) (tOmega1Lt e)
      ⟨tOmega1_isOrderTree e he, tOmega1_height e he, tOmega1_branches_countable e he,
        tOmega1_levels_countable e he⟩⟩

end Halbeisen
