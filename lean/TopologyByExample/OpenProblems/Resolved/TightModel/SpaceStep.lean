/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.AntiThin

/-!
# The space iterand over the coherent Souslin tree

Under CH the finite-list forcing destroys countable spread
for a small noncompact name. Only the indicated incidences
on the old points are needed after further forcing.

The construction uses the method of Dow and Tall, *Hereditarily
normal manifolds*, §3, with simultaneous convergence tests on
levels and arrays coding the requirements of the submodels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises CoherentTree CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Reading

variable (D : Reading V) {M : CTM.{u}} (E : Reading M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open SmallCompact Parts

variable {H₀ : Set ZFSet.{u}} {l d e l₀ : ZFSet.{u}}

/-- The hypotheses at the space stage. The indexed basis is
subordinate to a cover with no finite subcover. -/
structure Valid : Prop where
  /-- The coherent tree permits prefix replacement. -/
  merging : Merging E.T
  /-- Countable ordinal indices for the points. -/
  small : Small M.carrier E.X
  /-- The open labels are countable ordinals. -/
  indices : E.I ⊆ aleph1In M.carrier
  /-- The basis on every branch gives a regular space. -/
  basis : ∀ G, IsGeneric E.poset G → BaseAt E.X (E.basis G) ∧ RegularAt E.X (E.basis G)
  /-- Sequential compactness on branches. -/
  sequential : E.Sequential
  /-- Failure of the finite subcover conclusion. -/
  noncompact : E.NoFinite

/-- Effect of the space iterand in any further extension with the
same first uncountable ordinal in which the tree is still Souslin. -/
def Solves (Q : ForcingPoset M.carrier) : Prop :=
  ∀ G, ∀ hg : IsGeneric Q G, IsBinarySouslinTreeIn (M.extend _ hg).carrier E.T ∧
    ∀ N : CTM.{u}, (M.extend _ hg).carrier ⊆ N.carrier →
    aleph1In N.carrier = aleph1In M.carrier →
    ∀ (ht : E.T ∈ N.carrier) (hu : IsBinarySouslinTreeIn N.carrier E.T),
    ∀ H, ∀ hh : IsGeneric (b3SouslinTreePoset E.T ht hu) H,
    ∀ X B, E.Traces H X B → ¬ ThinAt (N.extend _ hh).carrier ZFSet.omega X B

/-- The master construction applies to every such name. -/
theorem selects (hc : CHIn M.carrier) (hv : E.Valid) : Nonempty E.chart.Selection := by
  obtain ⟨h, ⟨S⟩⟩ := E.level_families hv.merging hv.sequential hv.noncompact
  obtain ⟨y, hy⟩ := E.chart.has_point (E.escapes hv.noncompact)
  obtain ⟨I₀⟩ := E.chart.index_rows hc (E.small hc hv.small)
  have hs : E.chart.Supplies := fun _ h ↦
    E.chart.provided (E.regular hv.basis) hv.indices h
  exact E.chart.selection hv.merging h hs hy S I₀

/-- Every selection forcing defeats countable spread in the final model. -/
theorem solves (hv : E.Valid) (P₁ : E.chart.Selection) : E.Solves P₁.poset := by
  intro G hg
  refine ⟨Chart.Selection.preserve E.chart P₁ hg, ?_⟩
  intro N hs hω ht hu H hh X B h
  have hMN : M.carrier ⊆ N.carrier := fun _ h ↦
    hs (subset_genericExtension P₁.poset hg.one_mem h)
  have hh' : IsGeneric E.poset H := TreeTrace.restrict_generic hMN E.tree E.souslin hh
  have hco := fun α ha ↦ Chart.Selection.on_branch P₁ hg hs (α := α) (ht := ht) (hu := hu) hh ha
  have hth : E.chart.Through P₁ G H :=
    ⟨hg, hh', hco, E.refines hh' (hv.basis H hh').1⟩
  have hNW : N.carrier ⊆ (N.extend _ hh).carrier := subset_genericExtension _ hh.one_mem
  have hl := hNW (hs (Chart.Selection.chosen_mem P₁ hg))
  have hG : genericSet E.poset H ∈ (N.extend _ hh).carrier :=
    genericSet_mem_genericExtension _ hh.toIsFilter
  exact anti_thin hth (fun _ h ↦ hNW (hMN h)) ((souslinTree_aleph1In_eq N ht hu hh).trans hω)
    hl hG h

/-- One proper, tree-preserving step with the isomorphism condition
for a small space name on the tree. -/
theorem step (hc : CHIn M.carrier) (hv : E.Valid) :
    ∃ Q : ForcingPoset M.carrier, IsProperIn M.carrier Q ∧
      ProperIteration.IsPicIn M.carrier Q ∧ E.Solves Q := by
  obtain ⟨P₁⟩ := E.selects hc hv
  exact ⟨_, P₁.proper, P₁.pic, E.solves hv P₁⟩

end Reading

end TopologyByExample.Forcing.LevelSelection
