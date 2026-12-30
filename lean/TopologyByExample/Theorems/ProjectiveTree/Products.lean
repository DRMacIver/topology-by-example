/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Markers
public import TopologyByExample.Theorems.LindelofPowers

/-!
# Products of different colour fibres

Any countable collection of code coordinates misses the difference
between two nodes of prescribed colours in a high cone. Distinct
fibres therefore have a non-Lindelöf product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Order

namespace Data

variable {Y : Type} (D : Data Y)

/-- No countably many coordinates of the binary code can tell any
two colours apart. -/
theorem indistinguishable (u v : Y) {S : Set OmegaOne} (hs : S.Countable) :
    ∃ x y, D.colour x = u ∧ D.colour y = v ∧ ∀ i ∈ S, D.code x i = D.code y i := by
  obtain ⟨a,ha⟩ := OmegaOne.bddAbove_of_countable hs
  obtain ⟨s,hs'⟩ := (SouslinDowker.ofBinary D.tree).onto (succ a)
  change D.tree.height s = succ a at hs'
  obtain ⟨b,hb,hbu⟩ := D.colours u (D.tree.height s)
  obtain ⟨c,hc,hcv⟩ := D.colours v (D.tree.height s)
  obtain ⟨x,hx,hxs⟩ := D.tree.normal s b hb
  obtain ⟨y,hy,hys⟩ := D.tree.normal s c hc
  refine ⟨x,y,(congrArg D.paint hx).trans hbu,(congrArg D.paint hy).trans hcv,
    fun i hi ↦ ?_⟩
  have ht : i < D.tree.height s := by rw [hs']; exact (ha hi).trans_lt (lt_succ _)
  exact (D.bit_prefix hxs ht).trans (D.bit_prefix hys ht).symm

variable [TopologicalSpace Y]

/-- Products of distinct colour fibres fail to be Lindelöf. -/
theorem not_lindelof_fibres {u v : Y} (huv : u ≠ v) :
    ¬ IsLindelof ((D.colour ⁻¹' {u}) ×ˢ (D.colour ⁻¹' {v})) := by
  let U (i : OmegaOne) := {p : D.Space × D.Space | D.code p.1 i ≠ D.code p.2 i}
  have ho (i) : IsOpen (U i) :=
    isOpen_ne_fun ((continuous_apply i).comp (D.continuous_code.comp continuous_fst))
      ((continuous_apply i).comp (D.continuous_code.comp continuous_snd))
  intro h
  obtain ⟨S,hs,hcov⟩ := h.elim_countable_subcover U ho (by
    rintro ⟨x,y⟩ ⟨hx,hy⟩
    by_contra hn
    have he : x = y := D.code_injective (funext fun i ↦
      by_contra fun hi ↦ hn (mem_iUnion.mpr ⟨i,hi⟩))
    exact huv ((show D.colour x = u from hx).symm.trans ((congrArg D.colour he).trans hy)))
  obtain ⟨x,y,hx,hy,he⟩ := D.indistinguishable u v hs
  obtain ⟨i,hi,hn⟩ := mem_iUnion₂.mp (hcov
    (show (x,y) ∈ (D.colour ⁻¹' {u}) ×ˢ (D.colour ⁻¹' {v}) from ⟨hx,hy⟩))
  exact hn (he i hi)

/-- For at least two T₁ colours the square always fails to be Lindelöf. -/
theorem not_lindelof_square [Nontrivial Y] [T1Space Y] : ¬ LindelofSquare D.Space := by
  intro h
  obtain ⟨u,v,huv⟩ := exists_pair_ne Y
  have hc (t : Y) : IsClosed (D.colour ⁻¹' {t}) :=
    isClosed_singleton.preimage D.continuous_colour
  exact D.not_lindelof_fibres huv ((hc u).prod (hc v)).isLindelof

end Data

end TopologyByExample.ProjectiveTree
