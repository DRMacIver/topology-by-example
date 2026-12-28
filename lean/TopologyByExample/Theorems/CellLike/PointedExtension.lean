/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GoodTower
public import TopologyByExample.Theorems.CellLike.SphereBasis

/-!
# The pointed projective test

Inclusion of a point into the degree-one classifier satisfies the
full parametric extension property. Embed the classifier in its
acyclic cochain space and cancel the latter inclusion.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X : SSet.{0}} {K : Type}

theorem point_mono (x : Simplex 0 ⟶ X) : Mono x :=
  ⟨fun _ _ _ ↦ SSet.stdSimplex.ext₀⟩

theorem Simplex.acyclic (n : ℕ) : Acyclic (Simplex n) := by
  refine ⟨⟨vertex 0⟩, ⟨H.one_ne_zero (Simplex.origin n), ?_⟩, Simplex.positive_acyclic n⟩
  intro x _
  simpa only [x.cl_val_eq] using Simplex.scalar x.d_val

namespace Classifier

instance incl_mono (g : K → ℕ) : Mono (incl g) := by
  constructor
  intro X u v e
  apply ext_em
  intro i
  rw [← pull_incl, ← pull_comp, ← pull_comp, e]

theorem paths_full {g : K → ℕ} (hg : ∀ k, 0 < g k) : Acyclic (Paths g) :=
  ⟨⟨(zero_map g False (Simplex 0)).choose⟩, scalar hg False, paths_acyclic g⟩

end Classifier

namespace Adams.Tower

variable {m : ℕ} (T : Tower m) (hm : 2 ≤ m)

include hm

theorem point_acyclic (hx : Acyclic X) (p : Simplex 0 ⟶ X) : Good T.target p := by
  let := point_mono p
  exact T.good_acyclic hm p (Simplex.acyclic 0) hx

theorem point_simplex (n : ℕ) (p : Simplex 0 ⟶ Simplex n) : Good T.target p :=
  T.point_acyclic hm (Simplex.acyclic n) p

theorem point_projective (p : Simplex 0 ⟶ Space 1) : Good T.target p := by
  let g : Unit → ℕ := fun _ ↦ 1
  have hy := Classifier.paths_full (g := g) (fun _ ↦ Nat.zero_lt_one)
  apply Good.cancel (g := Classifier.incl g)
  · exact T.point_acyclic hm hy _
  · exact T.good_projective hm (Classifier.incl g) hy

end Adams.Tower

end TopologyByExample.CellLike
