/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Failures

/-!
# Separating the points on a bounded prefix

Induct on the last height of the prefix. An open missing
the last neighbourhood can be intersected with one avoiding
the prefix ending at the last possible exception.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

/-- Refinement of two basic neighbourhoods in terms of the names. -/
def RefinesOn (G : Set ZFSet.{u}) :=
  ∀ y ∈ D.Y, ∀ i ∈ D.I, ∀ j ∈ D.I, D.Member G y i → D.Member G y j →
    ∃ k ∈ D.I, D.Member G y k ∧ ∀ x ∈ D.Y, D.Member G x k → D.Member G x i ∧ D.Member G x j

/-- Selection and branch data needed from the two forcing extensions. -/
structure Through (P₁ : E.Selection) (G H₀ : Set ZFSet.{u}) : Prop where
  /-- Generic for the list forcing. -/
  lists : IsGeneric P₁.poset G
  /-- The tree is generic over the stage model. -/
  tree : IsGeneric E.poset H₀
  /-- The branch passes through arbitrarily high label nodes. -/
  cofinal : ∀ α ∈ aleph1In M.carrier, ∃ a ∈ P₁.chosen G, α ∈ left a ∧ point a ∈ H₀
  /-- The basis admits finite intersections at a point. -/
  refines : E.RefinesOn H₀

namespace Through

variable {E} {P₁ : E.Selection} {H₀ : Set ZFSet.{u}} (U₀ : E.Through P₁ G H₀)
include U₀

/-- At a later label y there is an open omitting all values up to e. -/
theorem omit_prefix (he : e ∈ P₁.chosen G) (hy : y ∈ P₁.chosen G)
    (hey : left e ∈ left y) :
    ∃ k ∈ E.I, E.Member H₀ (E.seen H₀ y) k ∧
      ∀ x ∈ P₁.chosen G, left x ⊆ left e → ¬ E.Member H₀ (E.seen H₀ x) k := by
  classical
  have hg := U₀.lists
  have hh := U₀.tree
  generalize h : left e = δ at *
  induction δ using ZFSet.inductionOn generalizing e with
  | h δ ih =>
    subst δ
    obtain ⟨a, ha, hea, haH⟩ := U₀.cofinal _ (P₁.small he)
    obtain ⟨i, hi, hiy, hs⟩ := P₁.later hg hh ha he hea haH hy hey
    obtain ⟨F, hf, hl, hfail⟩ := P₁.exceptions hg hh ha he hea haH
    have h (x) (hx : x ∈ P₁.chosen G) (hxe : left x ⊆ left e)
        (hxi : E.Member H₀ (E.seen H₀ x) i) : ∃ j ∈ F, left x ⊆ left j :=
      hfail x hx hxe (fun h ↦ hs _ (E.seen_mem hh (P₁.typed hx)) h hxi)
    rcases F.eq_empty_or_nonempty with hem | ⟨l, hl'⟩
    · refine ⟨i, hi, hiy, fun x hx hxe hxi ↦ ?_⟩
      obtain ⟨j, hj, _⟩ := h x hx hxe hxi
      exact (Set.notMem_empty _ (hem ▸ hj))
    obtain ⟨z, hz, hmax⟩ := hf.toFinset.exists_max_image (fun l ↦ (left l).rank)
      ⟨l, hf.mem_toFinset.mpr hl'⟩
    obtain ⟨hz', hze⟩ := hl _ (hf.mem_toFinset.mp hz)
    have hzy := (isOrdinal_aleph1In.mem (P₁.small hy)).isTransitive _ hey hze
    obtain ⟨j, hj, hjy, hj'⟩ := ih _ hze hz' rfl hzy
    obtain ⟨k, hk, hky, hk'⟩ := U₀.refines _ (E.seen_mem hh (P₁.typed hy)) _ hi _ hj hiy hjy
    refine ⟨k, hk, hky, fun x hx hxe hxk ↦ ?_⟩
    obtain ⟨hxi, hxj⟩ := hk' _ (E.seen_mem hh (P₁.typed hx)) hxk
    obtain ⟨l, hl', hxl⟩ := h x hx hxe hxi
    apply hj' x hx _ hxj
    have ho := isOrdinal_aleph1In.mem (P₁.small hz')
    rcases (isOrdinal_aleph1In.mem (P₁.small (hl _ hl').1)).mem_trichotomous ho
        with hlt | heq | hgt
    · exact fun _ h ↦ ho.isTransitive _ hlt (hxl h)
    · rwa [heq] at hxl
    exact (not_lt.mpr (hmax l (hf.mem_toFinset.mpr hl')) (ZFSet.rank_lt_of_mem hgt)).elim

end Through

end Chart

end TopologyByExample.Forcing.LevelSelection
