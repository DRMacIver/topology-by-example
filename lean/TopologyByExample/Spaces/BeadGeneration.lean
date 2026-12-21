/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BeadChain
import TopologyByExample.Spaces.RigidBouquetPlane
import all TopologyByExample.Theorems.BinaryHomology

/-!
# Finite generation obstructions for a chain of copies

A compact subset meets only finitely many copies. Retract onto a copy
disjoint from the supports of a finite family of homology classes or loops.
The retraction kills all these classes but still splits the inclusion of the
chosen copy. For loops we change basepoint along the chain of marked points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set CategoryTheory Function

namespace TopologyByExample.BeadChain

variable {X : Type*} (p : X) [TopologicalSpace X]

/-- All marked points can be joined to the same link, even if the original
space has several path components. -/
theorem joined_link (i : ℤ) : Joined (bead i p) (link 0 : BeadChain p) := by
  have left (j : ℤ) := ((jump_left p j).joinedIn (mem_univ _) (mem_univ _)).joined
  have right (j : ℤ) := ((jump_right p j).joinedIn (mem_univ _) (mem_univ _)).joined
  induction i using Int.induction_on with
  | zero => exact (right 0).symm
  | succ i ih =>
    have h := left (i + 1)
    rw [add_sub_cancel_right] at h
    exact h.symm.trans ((right i).trans ih)
  | pred i ih => exact (right _).symm.trans ((left _).trans ih)

private theorem collapse_compact (K : Set (BeadChain p)) (hk : IsCompact K) :
    ∃ i, ∀ z ∈ K, retract p i z = p := by
  obtain ⟨F, hF⟩ := compact_blocks p K hk
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
  refine ⟨i, ?_⟩
  rintro (j | ⟨j, x⟩) hz
  · rfl
  obtain ⟨k, hk, h⟩ := mem_iUnion₂.mp (hF hz)
  have hji : j ≠ i := ((bead_mem_block _ _ _ _).mp h).trans_ne
    (fun he ↦ hi (he ▸ hk))
  exact ite_eq_right hji

private theorem projection_zero (R : Type) [CommRing R] (n : ℕ)
    {K : Set (BeadChain p)} {i : ℤ} (hk : ∀ z ∈ K, retract p i z = p)
    (y : SingularHomology R K (n + 1)) :
    singularHomologyMap R (retract p i) (n + 1)
      (singularHomologyMap R ⟨Subtype.val, continuous_subtypeVal⟩ (n + 1) y) = 0 := by
  let a : C(K, ({p} : Set X)) := ContinuousMap.const _ ⟨p, rfl⟩
  let b : C(({p} : Set X), X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let c : C(K, BeadChain p) := ⟨Subtype.val, continuous_subtypeVal⟩
  have he : (retract p i).comp c = b.comp a := ContinuousMap.ext fun z ↦ hk z.val z.property
  have ht : Subsingleton (SingularHomology R ({p} : Set X) (n + 1)) :=
    CWComplexes.contractible_singularHomology_subsingleton R (by omega)
  change singularHomologyMap R (retract p i) _ (singularHomologyMap R c _ y) = 0
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, he,
    singularHomologyMap_comp, ConcreteCategory.comp_apply,
    ht.elim (singularHomologyMap R a (n + 1) y) 0, map_zero]

/-- In a positive degree, finite generation on the chain forces vanishing
on the original space. -/
theorem trivial_of_finite (R : Type) [CommRing R] (n : ℕ)
    (h : Module.Finite R (SingularHomology R (BeadChain p) (n + 1))) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  classical
  obtain ⟨S, hs⟩ := h.fg_top
  choose K hk hl using fun x : SingularHomology R (BeadChain p) (n + 1) ↦
    compact_support_singularHomology R _ x
  obtain ⟨i, hi⟩ := collapse_compact p (⋃ x ∈ S, K x)
    (S.finite_toSet.isCompact_biUnion fun x _ ↦ hk x)
  let g := (singularHomologyMap R (retract p i) (n + 1)).hom
  have hh : (⊤ : Submodule R (SingularHomology R (BeadChain p) (n + 1))) ≤ LinearMap.ker g := by
    rw [← hs]
    apply Submodule.span_le.mpr
    intro x hx
    obtain ⟨y, hy⟩ := hl x
    change g x = 0
    rw [← hy]
    exact projection_zero p R n (fun z hz ↦ hi z (mem_iUnion₂.mpr ⟨x, hx, hz⟩)) y
  have hg : Surjective g := (CWComplexes.split_linear R _ _ (leftInverse p i) (n + 1)).surjective
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  obtain ⟨y, rfl⟩ := hg x
  exact LinearMap.mem_ker.mp (hh (show y ∈ ⊤ from trivial))

/-- Finite generation at the zeroth link forces the fundamental group of
the original space at its marked point to be trivial. -/
theorem subsingleton_of_fg_link (h : Group.FG (FundamentalGroup (BeadChain p) (link 0))) :
    Subsingleton (FundamentalGroup X p) := by
  classical
  let z := (link 0 : BeadChain p)
  let G := FundamentalGroup (BeadChain p) z
  obtain ⟨S, hs, hf⟩ := Group.fg_iff.mp h
  have rep (g : G) : ∃ q : Path z z, FundamentalGroup.fromPath ⟦q⟧ = g := by
    obtain ⟨q⟩ := g
    exact Quotient.inductionOn q fun r ↦ ⟨r, rfl⟩
  choose q hq using rep
  obtain ⟨i, hi⟩ := collapse_compact p (⋃ g ∈ S, range (q g))
    (hf.isCompact_biUnion fun g _ ↦ isCompact_range (q g).continuous)
  let r := retract p i
  let φ := FundamentalGroup.map r z
  have hk : (⊤ : Subgroup G) ≤ φ.ker := by
    rw [← hs]
    apply (Subgroup.closure_le _).mpr
    intro g hg
    have he : (q g).map r.continuous = Path.refl (r z) := by
      apply Path.ext
      exact funext fun t ↦ hi _ (mem_iUnion₂.mpr ⟨g, hg, mem_range_self t⟩)
    change φ g = 1
    rw [← hq g]
    change FundamentalGroup.fromPath ⟦(q g).map r.continuous⟧ = _
    rw [he]
    rfl
  obtain ⟨c⟩ := joined_link p i
  let α : FundamentalGroupoid.mk (inc p i p) ≅ FundamentalGroupoid.mk z :=
    (Groupoid.isoEquivHom ..).symm ⟦c⟧
  let F := FundamentalGroupoid.map r
  have hz (g : FundamentalGroup (BeadChain p) (inc p i p)) :
      FundamentalGroup.map r (inc p i p) g = 1 := by
    have he : φ (α.conj g) = 1 := hk (Subgroup.mem_top _)
    apply (F.mapIso α).conj.injective
    exact (congrArg End.of (F.map_conj α g)).symm.trans
      (he.trans (map_one (F.mapIso α).conj).symm)
  refine subsingleton_of_forall_eq 1 fun a ↦ ?_
  rw [← fundamental_leftInverse (inc p i) r (leftInverse p i) p a]
  unfold FundamentalGroup.mapOfEq
  rw [MonoidHom.comp_apply, hz, map_one]

/-- Finitely generated fundamental groups on the chain obstruct every
nontrivial loop class at the marked point. -/
theorem subsingleton_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (BeadChain p)) :
    Subsingleton (FundamentalGroup X p) :=
  subsingleton_of_fg_link p (h.out _)

end TopologyByExample.BeadChain
