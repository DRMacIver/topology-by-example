/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Cardinals
public import TopologyByExample.OpenProblems.Resolved.TightModel.ListOrder
public import TopologyByExample.OpenProblems.Resolved.TightModel.ReadOpen
public import TopologyByExample.OpenProblems.Resolved.TightModel.Shorten

/-!
# Evaluation of a sequence of names

Choose the branch values inside the extension. Infinite sets of
natural numbers obtained there are ground sets because the tree
adds no reals.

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

/-- The open set named with label i. -/
def basic (G : Set ZFSet.{u}) (i : ZFSet.{u}) := ZFSet.sep (fun x ↦ D.InOpen G x i) D.X

/-- The whole family of open sets on the branch. -/
def basis (G : Set ZFSet.{u}) := ZFSet.range fun i : D.I ↦ D.basic G i.val

/-- Each labelled set belongs to the family. -/
theorem mem_basis (hi : i ∈ D.I) : D.basic G i ∈ D.basis G :=
  ZFSet.mem_range.mpr ⟨⟨_, hi⟩, rfl⟩

/-- Evaluation on the indicated indices. -/
def Evaluates (G : Set ZFSet.{u}) (f g r : ZFSet.{u}) :=
  ∀ n ∈ ZFSet.omega, Value G (apply f (apply g n)) (apply r n)

/-- Evaluated open sets belong to the extension. -/
theorem basic_mem (hg : IsGeneric E.poset G) (hi : i ∈ E.I) :
    E.basic G i ∈ (M.extend _ hg).carrier := by
  have := (M.extend _ hg).model
  have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hR := hs E.table
  have hi' := hs (trans E.opens hi)
  have hG : genericSet E.poset G ∈ (M.extend _ hg).carrier :=
    genericSet_mem_genericExtension _ hg.toIsFilter
  have he : E.basic G i = ZFSet.sep (fun x ↦ ∃ s ∈ genericSet E.poset G,
      ZFSet.pair s (ZFSet.pair i x) ∈ E.R) E.X := by
    ext
    simp only [basic, ZFSet.mem_sep, InOpen, mem_genericSet hg.subset]
  rw [he]
  exact sep_mem_of_definable (by zfdef) (hs E.points)

/-- The subsequence of evaluations is an internal sequence of points. -/
theorem evaluate (hg : IsGeneric E.poset G) (hf : f ∈ M.carrier)
    (hF : ZFSet.IsFunc ZFSet.omega E.codes f) (ha : A ⊆ ZFSet.omega)
    (hv : g ∈ M.carrier) (hG : ZFSet.IsFunc ZFSet.omega A g) :
    ∃ r ∈ (M.extend _ hg).carrier, ZFSet.IsFunc ZFSet.omega E.X r ∧ Evaluates G f g r := by
  have := (M.extend _ hg).model
  have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  let L := genericSet E.poset G
  have hl : L ∈ (M.extend _ hg).carrier := genericSet_mem_genericExtension _ hg.toIsFilter
  let P (n x : ZFSet.{u}) := ∃ s ∈ L, ZFSet.pair s x ∈ apply f (apply g n)
  have hp : Definable2 (M.extend _ hg).carrier P := by
    have hf' := hs hf
    have hg' := hs hv
    unfold P
    zfdef [Deck.def_apply (V := (M.extend _ hg).carrier)]
    all_goals exact fun _ ha _ hb ↦ apply_mem ha hb
  obtain ⟨r, hr, hR, he⟩ := Singular.select_rel omega_mem (hs E.points) hp (by
    intro n hn
    obtain ⟨x, hx, s, hsg, h⟩ := E.value hg (apply_mem_codomain hF (ha (apply_mem_codomain hG hn)))
    exact ⟨x, hx, s, (mem_genericSet hg.subset).mpr hsg, h⟩)
  refine ⟨r, hr, hR, fun n hn ↦ ?_⟩
  obtain ⟨s, hsg, hh⟩ := he n _ (graph hR hn)
  exact ⟨s, (mem_genericSet hg.subset).mp hsg, hh⟩

/-- The tree adds no infinite subsets of the natural numbers. -/
theorem old (hg : IsGeneric E.poset G) (hb : B ∈ Indices.pool (M.extend _ hg).carrier) :
    B ∈ Indices.pool M.carrier := by
  have := (M.extend _ hg).model
  obtain ⟨hv, hl⟩ := Indices.mem_pool.mp hb
  have h : B ∈ powersetIn (M.extend _ hg).carrier ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨hv, hl.1⟩
  rw [souslinTree_powersetIn_omega_eq M E.tree E.souslin hg] at h
  exact Indices.mem_pool.mpr ⟨((mem_powersetIn omega_mem).mp h).1, hl⟩

end Reading

end TopologyByExample.Forcing.LevelSelection
