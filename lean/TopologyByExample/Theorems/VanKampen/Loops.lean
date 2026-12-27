/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VanKampen.Groupoid
public import TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen
import Mathlib.Tactic.TypeStar

/-!
# Based Seifert–van Kampen via routes

Suppose each point can be reached from the common basepoint inside all
members containing it. Closing paths by a choice of such routes reduces
the gluing of homomorphisms on fundamental groups to the gluing of
groupoid representations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory Set

namespace TopologyByExample.VanKampen

open AsphericalUnion

variable {X G ι : Type*} [TopologicalSpace X] [Group G] {U : ι → Set X} {r : X}

/-- The fundamental group homomorphism induced by including a subspace. -/
def inclusion {S : Set X} (hr : r ∈ S) : FundamentalGroup S ⟨r, hr⟩ →* FundamentalGroup X r :=
  FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr⟩

/-- The class of a loop in the fundamental group of a subspace containing it. -/
def localLoop (p : Path r r) {S : Set X} (h : range p ⊆ S) :
    FundamentalGroup S ⟨r, h p.source_mem_range⟩ :=
  FundamentalGroup.fromPath (.mk (liftPath p h))

private def close (R : ∀ x : X, Path r x) (f : FundamentalGroup X r →* G) :
    FundamentalGroupoid X ⥤ SingleObj G :=
  routeConjFunctor (fun x ↦ FundamentalGroupoid.fromPath (.mk (R x))) ⋙ SingleObj.mapHom _ _ f

private theorem label_close (R : ∀ x : X, Path r x) (f : FundamentalGroup X r →* G)
    {x y : X} (p : Path x y) : label (close R f) p =
      f (FundamentalGroup.fromPath (.mk ((R x).trans (p.trans (R y).symm)))) := by
  change _ = f (End.of (FundamentalGroupoid.fromPath (.mk _)))
  rw [fromPath_trans, fromPath_trans, ← inv_fromPath]
  rfl

private theorem close_loop (R : ∀ x : X, Path r x) (f : FundamentalGroup X r →* G)
    (h : R r = Path.refl r) (p : Path r r) :
    label (close R f) p = f (FundamentalGroup.fromPath (.mk p)) := by
  let ρ (x : X) := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (R x))
  have hρ : ρ r = 𝟙 _ := by unfold ρ; rw [h]; rfl
  change f (End.of (ρ r ≫ FundamentalGroupoid.fromPath (.mk p) ≫ inv (ρ r))) = _
  simp [hρ]

private theorem compatible_close (R : ∀ x : X, Path r x)
    (hR : ∀ x i, x ∈ U i → range (R x) ⊆ U i) (hr : ∀ i, r ∈ U i)
    (f : ∀ i, FundamentalGroup (U i) ⟨r, hr i⟩ →* G)
    (ha : ∀ i j (p : Path r r) (hi : range p ⊆ U i) (hj : range p ⊆ U j),
      f i (localLoop p hi) = f j (localLoop p hj)) :
    Compatible U (fun i ↦
      close (fun x : U i ↦ liftPath (R x) (hR x i x.property)) (f i)) := by
  intro i j x y p hi hj
  let q := (R x).trans (p.trans (R y).symm)
  have hq (k : ι) (hk : range p ⊆ U k) : range q ⊆ U k := by
    unfold q
    rw [Path.trans_range, Path.trans_range, Path.symm_range]
    exact union_subset (hR x k (hk p.source_mem_range))
      (union_subset hk (hR y k (hk p.target_mem_range)))
  have e (k : ι) (hk : range p ⊆ U k) :
      label (close (fun z : U k ↦ liftPath (R z) (hR z k z.property)) (f k)) (liftPath p hk) =
        f k (localLoop q (hq k hk)) := by
    rw [label_close]
    apply congrArg (f k)
    apply congrArg (fun w ↦ FundamentalGroup.fromPath (.mk w))
    apply Path.ext
    funext t
    apply Subtype.ext
    let a := liftPath (R x) (hR x k (hk p.source_mem_range))
    let b := liftPath (R y) (hR y k (hk p.target_mem_range))
    change ((a.trans ((liftPath p hk).trans b.symm)).map continuous_subtypeVal) t = q t
    rw [Path.map_trans, Path.map_trans, ← Path.map_symm]
    rfl
  exact (e i hi).trans ((ha i j q _ _).trans (e j hj).symm)

private theorem close_restrict (R : ∀ x : X, Path r x) {S : Set X} (hr : r ∈ S)
    (hR : ∀ x ∈ S, range (R x) ⊆ S) {f : FundamentalGroup X r →* G}
    {g : FundamentalGroup S ⟨r, hr⟩ →* G} (h : f.comp (inclusion hr) = g)
    {x y : S} (p : Path x y) :
    label (close R f) (p.map continuous_subtypeVal) =
      label (close (fun z : S ↦ liftPath (R z) (hR z z.property)) g) p := by
  subst g
  rw [label_close, label_close, MonoidHom.comp_apply]
  let a := liftPath (R x) (hR x x.property)
  let b := liftPath (R y) (hR y y.property)
  change _ = f (FundamentalGroup.fromPath (.mk ((a.trans (p.trans b.symm)).map
    continuous_subtypeVal)))
  rw [Path.map_trans, Path.map_trans, ← Path.map_symm]
  rfl

/-- Homomorphisms from the local fundamental groups agreeing on loops
in the overlaps extend uniquely whenever simultaneous routes exist. -/
theorem glueAlongRoutes (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (hr : ∀ i, r ∈ U i) (route : ∀ x : X, ∃ p : Path r x, ∀ i, x ∈ U i → range p ⊆ U i)
    (f : ∀ i, FundamentalGroup (U i) ⟨r, hr i⟩ →* G)
    (ha : ∀ i j (p : Path r r) (hi : range p ⊆ U i) (hj : range p ⊆ U j),
      f i (localLoop p hi) = f j (localLoop p hj)) :
    ∃! g : FundamentalGroup X r →* G, ∀ i, g.comp (inclusion (hr i)) = f i := by
  have routes (x : X) : ∃ p : Path r x, (∀ i, x ∈ U i → range p ⊆ U i) ∧
      ∀ h : x = r, p = (Path.refl r).cast rfl h := by
    by_cases hx : x = r
    · subst x
      exact ⟨Path.refl r, fun i _ ↦ range_subset_iff.mpr (fun _ ↦ hr i), fun _ ↦ rfl⟩
    obtain ⟨p, hp⟩ := route x
    exact ⟨p, hp, fun h ↦ (hx h).elim⟩
  choose R hR h₀ using routes
  obtain ⟨A, hA, unique⟩ := glue ho hc (compatible_close R hR hr f ha)
  refine ⟨loopHom A r, ?_, ?_⟩
  · intro i
    refine MonoidHom.ext fun g ↦ ?_
    obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective g.toPath
    have he : FundamentalGroup.fromPath (.mk p) = g := congrArg FundamentalGroup.fromPath hp
    rw [← he]
    have h : liftPath (R r) (hR r i (hr i)) = Path.refl (⟨r, hr i⟩ : U i) := by
      apply Path.ext
      funext t
      apply Subtype.ext
      change R r t = r
      rw [h₀ r rfl]
      rfl
    exact (hA i p).trans (close_loop _ _ h p)
  · intro g hg
    have he := unique (close R g) (fun i _ _ p ↦
      close_restrict R (hr i) (fun x hx ↦ hR x i hx) (hg i) p)
    refine MonoidHom.ext fun u ↦ ?_
    obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective u.toPath
    have hu : FundamentalGroup.fromPath (.mk p) = u := congrArg FundamentalGroup.fromPath hp
    rw [← hu]
    exact (close_loop R g (h₀ r rfl) p).symm.trans (congrArg (fun F ↦ label F p) he)

end TopologyByExample.VanKampen
