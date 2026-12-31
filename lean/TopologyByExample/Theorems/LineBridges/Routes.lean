/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Unique
import all TopologyByExample.Theorems.VanKampen.Loops
import all TopologyByExample.Theorems.VanKampen.Groupoid

/-!
# Closing paths with routes in the root

Choose routes from the basepoint, keeping them inside the root
for every endpoint there. A crossing closed up by these routes
becomes a loop with the prescribed label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

open CategoryTheory VanKampen AsphericalUnion

namespace TwoSided

/-- Paths from a point in the root, remaining inside it whenever possible. -/
structure Routes {X ι : Type} [TopologicalSpace X] (C : TwoSided X ι) {r : X}
    (_hr : r ∈ C.root) where
  /-- The chosen path to each point. -/
  path : ∀ x : X, Path r x
  fixed : path r = Path.refl r
  old : ∀ x ∈ C.root, range (path x) ⊆ C.root

variable {X ι G : Type} [TopologicalSpace X] [Group G]
  (C : TwoSided X ι) {r : X} (hr : r ∈ C.root)

theorem routes : Nonempty (C.Routes hr) := by
  have h (x : X) : ∃ p : Path r x, (x ∈ C.root → range p ⊆ C.root) ∧
      ∀ e : x = r, p = (Path.refl r).cast rfl e := by
    by_cases he : x = r
    · subst x
      exact ⟨Path.refl _, fun _ ↦ range_subset_iff.mpr fun _ ↦ hr, fun _ ↦ rfl⟩
    by_cases hx : x ∈ C.root
    · obtain ⟨p, hp⟩ := C.paths.joinedIn _ hr _ hx
      exact ⟨p, fun _ ↦ range_subset_iff.mpr hp, fun h ↦ (he h).elim⟩
    have := pathConnectedSpace_iff_univ.mpr C.connected
    exact ⟨PathConnectedSpace.somePath _ _, fun h ↦ (hx h).elim, fun h ↦ (he h).elim⟩
  choose R hR h₀ using h
  exact ⟨R, h₀ r rfl, hR⟩

namespace Routes

variable {C hr} (R : C.Routes hr)

/-- The loop obtained by closing the crossing along the routes. -/
def letter (i : ι) : FundamentalGroup X r :=
  FundamentalGroup.fromPath (.mk ((R.path _).trans ((C.crossing i).trans (R.path _).symm)))

/-- The route to a point of the root, as a path in the root. -/
def withinRoot (x : C.root) : Path (⟨r, hr⟩ : C.root) x :=
  liftPath (R.path x) (R.old _ x.property)

theorem fixed_root : R.withinRoot ⟨r, hr⟩ = Path.refl (⟨r, hr⟩ : C.root) := by
  apply Path.ext
  funext t
  apply Subtype.ext
  change R.path r t = r
  rw [R.fixed]
  rfl

private theorem trivial_label {Y : Type} [TopologicalSpace Y] {y : Y}
    (P : ∀ z : Y, Path y z) (h : P y = Path.refl y)
    (f : FundamentalGroup Y y →* G) (z : Y) : label (close P f) (P z) = 1 := by
  rw [label_close, h]
  have he := (Path.Homotopic.refl_trans _).trans (Path.Homotopic.trans_symm (P z))
  rw [Path.Homotopic.Quotient.eq.mpr he]
  exact map_one f

private theorem reversed (F : FundamentalGroupoid X ⥤ SingleObj G)
    {x y : X} (p : Path x y) (h : label F p = 1) : label F p.symm = 1 := by
  have he := (label_trans F p p.symm).symm.trans
    ((Labelling.same F (Path.Homotopic.trans_symm p)).trans (Labelling.identity F _))
  simpa only [h, mul_one] using he

/-- An arbitrary homomorphism on the root and arbitrary crossing labels extend. -/
theorem exists_hom (f : FundamentalGroup C.root ⟨r, hr⟩ →* G) (d : ι → G) :
    ∃ g : FundamentalGroup X r →* G, g.comp (inclusion hr) = f ∧ ∀ i, g (R.letter i) = d i := by
  obtain ⟨F, hF, hd⟩ := C.glue (close R.withinRoot f) d
  have he (x : X) (hx : x ∈ C.root) : label F (R.path x) = 1 :=
    (hF (R.withinRoot ⟨x, hx⟩)).trans (trivial_label _ R.fixed_root f _)
  refine ⟨loopHom F r, ?_, ?_⟩
  · refine MonoidHom.ext fun g ↦ ?_
    obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective g.toPath
    have e : FundamentalGroup.fromPath (.mk p) = g := congrArg FundamentalGroup.fromPath hp
    rw [← e]
    exact (hF p).trans (close_loop _ f R.fixed_root p)
  intro i
  change label F ((R.path _).trans ((C.crossing i).trans (R.path _).symm)) = d i
  rw [label_trans, label_trans, hd, he _ (C.anchor_root i true),
    reversed _ _ (he _ (C.anchor_root i false)), one_mul, mul_one]

end Routes

end TwoSided

end TopologyByExample.LineBridges
