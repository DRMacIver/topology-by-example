/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IntegralEdges
public import TopologyByExample.Theorems.CellLike.CountableExtension

/-!
# The edge classifier of a countable union

A simplex uses only finitely many coefficients. A countable
increasing exhaustion of an abelian group therefore gives a
simplicial exhaustion of its edge classifier.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace KOne

variable {G : Type} [AddCommGroup G] {Z : SSet.{0}}

theorem good_trivial [Subsingleton G] (p : Simplex 0 ⟶ KOne G) : Good Z p := by
  have h : IsIso p := by
    refine ⟨toPoint _, SSet.stdSimplex.ext₀, ?_⟩
    apply NatTrans.ext
    funext n
    apply ConcreteCategory.hom_ext
    intro a
    exact EdgeCycle.ext fun _ _ ↦ Subsingleton.elim _ _
  exact Good.iso _

variable {g : ℕ → AddSubgroup G} (h : Monotone g) (hc : ∀ x, ∃ n, x ∈ g n)

include h hc in
theorem cover {k : SimplexCategoryᵒᵖ} (a : EdgeCycle G (Vtx k)) :
    ∃ (n : ℕ) (b : EdgeCycle (g n) (Vtx k)), b.change (g n).subtype = a := by
  choose w hw using fun p : Vtx k × Vtx k ↦ hc (a.val p.1 p.2)
  let n := Finset.univ.sup w
  have ha (i j : Vtx k) : a.val i j ∈ g n :=
    h (Finset.le_sup (f := w) (Finset.mem_univ (i, j))) (hw (i, j))
  exact ⟨n, ⟨fun i j ↦ ⟨_, ha i j⟩, fun i j l ↦ Subtype.ext (a.add i j l)⟩, rfl⟩

/-- Exhaust by edge classifiers of the subgroups. -/
def exhaustion : Exhaustion (KOne G) where
  obj n := KOne (g n)
  incl n := map (g n).subtype
  mono _ := mono (fun _ _ he ↦ Subtype.ext he)
  step n := map (AddSubgroup.inclusion (h (Nat.le_succ n)))
  comm _ := rfl
  cover := fun {k} a ↦ cover h hc (k := k) a

include h hc in
theorem good_union (hz : Moves Z) (hg : ∀ n, Good Z (pt (g n))) :
    Good Z (pt G) := by
  let D := exhaustion h hc
  have hs (n : ℕ) (p : Simplex 0 ⟶ D.obj n) : Good Z p := by
    change Simplex 0 ⟶ KOne (g n) at p
    rw [unique p]
    exact hg n
  have ht := D.good_at hz hs (pt (g 0))
  erw [unique (pt (g 0) ≫ D.incl 0)] at ht
  exact ht

end KOne

end TopologyByExample.CellLike
