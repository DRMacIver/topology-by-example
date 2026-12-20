/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# The product of all nonempty closed subsets of a Cantor cube

For an infinite index set D, closed sets in the cube can be encoded by points
of the cube, using a basis of cardinality at most |D|. In a square of the cube
we can therefore label copies of each factor by every other factor. The square
is itself homeomorphic to the cube. The relational Schröder–Bernstein theorem
now reindexes the product with the extra copies without changing its homeomorphism
type. This identifies the two homogeneity questions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CantorCubeClosedProduct

private abbrev Factors (D : Type) := {K : Set (D → Bool) // IsClosed K ∧ K.Nonempty}

private abbrev Total (D : Type) := (K : Factors D) → ↥K.val

variable {D : Type}

private theorem factor_bound [Infinite D] : #(Factors D) ≤ #(D → Bool) := by
  obtain ⟨B, hb, hk⟩ := Cardinals.exists_basis_mk_le_weight (D → Bool)
  have hbd : #B ≤ #D := hk.trans (Cardinals.Standard.weight_power_le le_rfl
    ((Cardinals.weight_eq_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_mk _)))
  let c : Factors D → Set B := fun K ↦ {b | b.val ⊆ K.valᶜ}
  have hsub (K L : Factors D) (h : c K = c L) : L.val ⊆ K.val := by
    intro x hx
    by_contra hn
    obtain ⟨b, hb', hx', hs⟩ := hb.exists_subset_of_mem_open hn K.property.1.isOpen_compl
    have hm : (⟨b, hb'⟩ : B) ∈ c L := h ▸ (show (⟨b, hb'⟩ : B) ∈ c K from hs)
    exact hm hx' hx
  have hi : Function.Injective c := fun K L h ↦
    Subtype.ext (Subset.antisymm (hsub L K h.symm) (hsub K L h))
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_set, mk_arrow, lift_id, lift_id, mk_bool]
  exact power_le_power_left two_ne_zero hbd

private theorem labelled_copies [Infinite D] :
    ∃ f : Factors D × Factors D → Factors D, Function.Injective f ∧
      ∀ p : Factors D × Factors D, Nonempty (↥p.2.val ≃ₜ ↥(f p).val) := by
  classical
  obtain ⟨c⟩ := factor_bound (D := D)
  have hsum : #(D ⊕ D) = #D := by
    rw [mk_sum, lift_id, add_eq_self (aleph0_le_mk D)]
  let e : (D → Bool) × (D → Bool) ≃ₜ (D → Bool) :=
    Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
      (Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) (Cardinal.eq.mp hsum).some)
  let g (p : Factors D × Factors D) (x : p.2.val) := e (c p.1, x.val)
  have hg (p : Factors D × Factors D) : IsEmbedding (g p) :=
    e.isEmbedding.comp ((isEmbedding_prodMkRight _).comp IsEmbedding.subtypeVal)
  have hcl (p : Factors D × Factors D) : IsClosed (range (g p)) := by
    have : CompactSpace p.2.val := isCompact_iff_compactSpace.mp p.2.property.1.isCompact
    exact (isCompact_range (hg p).continuous).isClosed
  let f : Factors D × Factors D → Factors D := fun p ↦
    ⟨range (g p), hcl p, ⟨_, mem_range_self (p.2.property.2.to_subtype.some)⟩⟩
  have hpair (p q : Factors D × Factors D) (h : f p = f q) (x : p.2.val) :
      p.1 = q.1 ∧ x.val ∈ q.2.val := by
    have he : range (g p) = range (g q) := congrArg Subtype.val h
    have hx : g p x ∈ range (g q) := he ▸ (show g p x ∈ range (g p) from mem_range_self x)
    obtain ⟨y, hy⟩ := hx
    have hp := Prod.mk.inj (e.injective hy.symm)
    exact ⟨c.injective hp.1, hp.2.symm ▸ y.property⟩
  refine ⟨f, ?_, fun p ↦ ⟨(hg p).toHomeomorph⟩⟩
  intro p q h
  refine Prod.ext (hpair p q h p.2.property.2.to_subtype.some).1 (Subtype.ext ?_)
  exact Subset.antisymm (fun x hx ↦ (hpair p q h ⟨x, hx⟩).2)
    (fun x hx ↦ (hpair q p h.symm ⟨x, hx⟩).2)

private theorem absorbs_power [Infinite D] :
    Nonempty ((Factors D → Total D) ≃ₜ Total D) := by
  classical
  obtain ⟨f, hf, he⟩ := labelled_copies (D := D)
  obtain ⟨u, hu, hv⟩ := Function.Embedding.schroeder_bernstein_of_rel hf
    (show Function.Injective (fun x : Factors D ↦ (x, x)) from
      fun _ _ h ↦ (Prod.mk.inj h).1)
    (fun p q ↦ Nonempty (↥p.2.val ≃ₜ ↥q.val)) he (fun _ ↦ ⟨Homeomorph.refl _⟩)
  let flatten : (Factors D → Total D) ≃ₜ ((p : Factors D × Factors D) → ↥p.2.val) :=
    { toFun := fun v p ↦ v p.1 p.2
      invFun := fun v i j ↦ v (i, j)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_pi fun p ↦ (continuous_apply _).comp (continuous_apply _)
      continuous_invFun := continuous_pi fun i ↦ continuous_pi fun j ↦ continuous_apply (i, j) }
  exact ⟨flatten.trans (Homeomorph.piCongr (Y₂ := fun q : Factors D ↦ ↥q.val)
    (Equiv.ofBijective u hu) (fun p ↦ (hv p).some))⟩

private theorem transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : IsHomogeneousSpace X) : IsHomogeneousSpace Y := by
  intro y z
  obtain ⟨f, hf⟩ := h (e.symm y) (e.symm z)
  exact ⟨e.symm.trans (f.trans e), by simp [hf]⟩

/-- TBE-OP-2196 and TBE-OP-1789 are equivalent even with the same index set. -/
theorem iff_product :
    QagtPartQ1.ArhangelskiiPowerProductClosedSubsetsCantorCubeHomogeneous ↔
      QagtPartQ1.ArhangelskiiProductClosedSubsetsCantorCubeHomogeneous := by
  constructor
  · rintro ⟨D, hd, h⟩
    have : Infinite D := ⟨fun _ ↦ hd inferInstance⟩
    exact ⟨D, hd, transfer (absorbs_power (D := D)).some h⟩
  · rintro ⟨D, hd, h⟩
    have : Infinite D := ⟨fun _ ↦ hd inferInstance⟩
    exact ⟨D, hd, transfer (absorbs_power (D := D)).some.symm h⟩

end TopologyByExample.OpenProblems.Resolved.CantorCubeClosedProduct
