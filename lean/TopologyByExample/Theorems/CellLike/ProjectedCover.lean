/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FinitePrefix

/-!
# Finite covers pulled back from a late stage

For a finite family of closed subsets of a compact inverse limit
with empty intersection, their projections eventually have empty
intersection too. Use tuples with a common projection to avoid
assuming the projections surjective.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace

namespace Inverse

variable {X : ℕ → Type*} [∀ i, TopologicalSpace (X i)]
  (f : ∀ i, C(X (i + 1), X i))

variable [∀ i, T2Space (X i)] [∀ i, CompactSpace (X i)]

theorem disjoint_projected {ι : Type*} [Nonempty ι] (F : ι → Set (Limit f))
    (hc : ∀ j, IsClosed (F j)) (he : ∀ x, ∃ j, x ∉ F j) :
    ∃ n, ∀ x : X n, ∃ j, x ∉ projection f n '' F j := by
  by_contra! h
  have : ∀ j, CompactSpace (F j) := fun j ↦ isCompact_iff_compactSpace.mp (hc j).isCompact
  let A := ∀ j, F j
  let p := fun n j (x : A) ↦ projection f n (x j).val
  have hp (n j) : Continuous (p n j) := (projection f n).continuous.comp
    (continuous_subtypeVal.comp (continuous_apply j))
  let K := fun n ↦ {x : A | ∀ i j, p n i x = p n j x}
  have hk (n) : IsClosed (K n) := by
    simp only [K, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_eq (hp n i) (hp n j)
  have hm : Antitone K := by
    intro n l hnl x hx i j
    exact earlier f hnl (x := (x i).val.val) (y := (x j).val.val)
      (fun k _ ↦ (x i).val.property k) (fun k _ ↦ (x j).val.property k) (hx i j)
  have hn (n) : (K n).Nonempty := by
    obtain ⟨x, hx⟩ := h n
    choose y hy ey using hx
    exact ⟨fun j ↦ ⟨y j, hy j⟩, fun i j ↦ (ey i).trans (ey j).symm⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K
    hm.directed_ge hn (fun n ↦ (hk n).isCompact) hk
  obtain ⟨i⟩ := ‹Nonempty ι›
  obtain ⟨j, hj⟩ := he (x i).val
  have eq : (x i).val = (x j).val := Subtype.ext (funext fun n ↦ mem_iInter.mp hx n i j)
  exact hj (eq.symm ▸ (x j).property)

theorem projected_cover [∀ i, Nonempty (X i)] {ι : Type*} (U : ι → Set (Limit f))
    (ho : ∀ j, IsOpen (U j)) (hu : ⋃ j, U j = univ) :
    ∃ (n : ℕ) (V : ι → Set (X n)), (∀ j, IsOpen (V j)) ∧ (⋃ j, V j) = univ ∧
      ∀ j, projection f n ⁻¹' V j ⊆ U j := by
  have h (x : Limit f) : ∃ j, x ∉ (U j)ᶜ := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ j, U j by rw [hu]; trivial)
    exact ⟨j, fun hc ↦ hc hj⟩
  have : Nonempty ι := by
    obtain ⟨j, _⟩ := h (Classical.arbitrary _)
    exact ⟨j⟩
  obtain ⟨n, hn⟩ := disjoint_projected f (fun j ↦ (U j)ᶜ) (fun j ↦ (ho j).isClosed_compl) h
  refine ⟨n, fun j ↦ (projection f n '' (U j)ᶜ)ᶜ, fun j ↦
    (((ho j).isClosed_compl.isCompact.image (projection f n).continuous).isClosed).isOpen_compl,
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hn x), ?_⟩
  intro j x hx
  exact by_contra fun hn ↦ hx ⟨x, hn, rfl⟩

end Inverse

end TopologyByExample.CellLike
