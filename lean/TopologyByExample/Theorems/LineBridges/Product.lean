/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Routes
import all TopologyByExample.Theorems.VanKampen.Loops

/-!
# The free product formula for two-sided attachments

A homomorphism out of the fundamental group is determined by its
restriction to the old part and its values on the chosen crossings.
These data are arbitrary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

open CategoryTheory VanKampen AsphericalUnion

namespace TwoSided

open Monoid
open scoped Monoid.Coprod

variable {X ι G : Type} [TopologicalSpace X] [Group G]
  {C : TwoSided X ι} {r : X} {hr : r ∈ C.root}

theorem Routes.unique_hom (R : C.Routes hr) {f g : FundamentalGroup X r →* G}
    (ho : f.comp (inclusion hr) = g.comp (inclusion hr))
    (hd : ∀ i, f (R.letter i) = g (R.letter i)) : f = g := by
  let A := close R.withinRoot (g.comp (inclusion hr))
  have hf : C.Extends A (close R.path f) := fun p ↦ close_restrict R.path hr R.old ho p
  have hg : C.Extends A (close R.path g) := fun p ↦ close_restrict R.path hr R.old rfl p
  have he (i : ι) : label (close R.path f) (C.crossing i) =
      label (close R.path g) (C.crossing i) := by
    rw [label_close, label_close]
    exact hd i
  refine MonoidHom.ext fun u ↦ ?_
  obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective u.toPath
  have hu : FundamentalGroup.fromPath (.mk p) = u := congrArg FundamentalGroup.fromPath hp
  rw [← hu, ← close_loop R.path f R.fixed, ← close_loop R.path g R.fixed]
  exact C.unique hf hg he hr p

/-- The isomorphism identifies the inclusion of the root and all the chosen generators. -/
theorem Routes.product (R : C.Routes hr) :
    ∃ e : FundamentalGroup X r ≃* (FundamentalGroup C.root ⟨r, hr⟩ ∗ FreeGroup ι),
      e.toMonoidHom.comp (inclusion hr) = Coprod.inl ∧
      ∀ i, e (R.letter i) = Coprod.inr (FreeGroup.of i) := by
  let A := FundamentalGroup C.root ⟨r, hr⟩
  let d (i : ι) : A ∗ FreeGroup ι := Coprod.inr (FreeGroup.of i)
  obtain ⟨f, hf, hd⟩ := R.exists_hom Coprod.inl d
  let g : A ∗ FreeGroup ι →* FundamentalGroup X r :=
    Coprod.lift (inclusion hr) (FreeGroup.lift R.letter)
  have hg (i) : g (d i) = R.letter i := by simp [d, g]
  have left : g.comp f = MonoidHom.id _ := by
    refine R.unique_hom ?_ (fun i ↦ ?_)
    · rw [MonoidHom.comp_assoc, hf]
      rfl
    rw [MonoidHom.comp_apply, hd, hg, MonoidHom.id_apply]
  have right : f.comp g = MonoidHom.id _ := by
    refine Coprod.hom_ext hf (FreeGroup.ext_hom _ _ fun i ↦ ?_)
    change f (g (d i)) = d i
    rw [hg, hd]
  exact ⟨MonoidHom.toMulEquiv f g left right, hf, hd⟩

/-- One free generator per attachment, over the root's entire fundamental group. -/
theorem product (C : TwoSided X ι) (r : C.root) :
    Nonempty (FundamentalGroup X r.val ≃* (FundamentalGroup C.root r ∗ FreeGroup ι)) := by
  obtain ⟨R⟩ := C.routes r.property
  obtain ⟨e, -⟩ := R.product
  exact ⟨e⟩

end TwoSided

end TopologyByExample.LineBridges
