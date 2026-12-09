/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.Solutions.TbeOp4715.Bridge

/-!
# Compact spaces of singular `π`-weight have dense subspaces of full density

Problem TBE-OP-4715 asks whether a compact Hausdorff space `X` of uncountable singular `π`-weight
`κ` must have a dense subspace of density `κ` (Juhász, *Cardinal functions in topology — ten years
later*, the question after the corollary to 3.14; for regular `κ` this was known). It must:
Juhász and Shelah, *`π(X) = δ(X)` for compact `X`*, Topology Appl. 32 (1989), proved that every
compact Hausdorff space has a dense subspace whose density equals its `π`-weight.

The proof has three parts, in the files of `TopologyByExample.OpenProblems.Solutions.TbeOp4715`.
* `Compression`: for every infinite `ν < κ` the compression lemma gives a regular `λ` with
  `ν < λ < κ` (strictly, as `κ` is singular) and a `λ`-sequence of nonempty open sets whose index
  set is not small.
* Here: by well-founded recursion along `cf κ` we choose such `λ i`, each above all earlier ones,
  above `cf κ`, and above the `i`-th term of a cofinal sequence in `κ`.
* `DenseWitness`: the points `x` for which each set `{α | x ∈ p i α}` is small form a dense set `Y`
  no subset of which of size less than any `λ i` is dense; as the `λ i` are cofinal in `κ`,
  `Y` has density `κ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4715

open Set Cardinal TopologyByExample.OpenProblems

/-- **TBE-OP-4715** holds: a compact Hausdorff space of uncountable singular `π`-weight has a
dense subspace whose density equals its `π`-weight (Juhász–Shelah). -/
theorem proved : CardinalInvariantsAndPartitions.JuhaszDenseSubspaceSingularPiWeight := by
  intro X _ _ _ hκ hsing
  set κ := topPiWeight X with hκdef
  obtain ⟨P, hP, hPc⟩ := exists_isPiBase_mk_eq_topPiWeight (X := X)
  have hκ0 : ℵ₀ ≤ κ := hκ.le
  have hnotreg : ¬ κ.IsRegular := fun h ↦ hsing.ne h.cof_ord
  -- non-small sequences at regular cardinals cofinally below `κ`
  have hstep : ∀ ν : {ν : Cardinal.{0} // ℵ₀ ≤ ν ∧ ν < κ}, ∃ l : Cardinal.{0}, l.IsRegular ∧
      ν.val < l ∧ l < κ ∧ ∃ p : l.ord.ToType → Set X,
        (∀ α, p α ∈ openNonempty X) ∧ ¬ IsSmall l p Set.univ := by
    rintro ⟨ν, hν, hνκ⟩
    obtain ⟨l, hl, hνl, hlP, p, hp, hprop⟩ :=
      exists_not_isSmall_of_lt hν hP fun Q hQ ↦ hνκ.trans_le (topPiWeight_le_mk hQ)
    refine ⟨l, hl, hνl, (hlP.trans hPc.le).lt_of_ne ?_, p, hp, hprop⟩
    rintro rfl
    exact hnotreg hl
  choose G hGreg hGν hGκ hGp using hstep
  -- a cofinal map from `cf κ` into `κ`
  obtain ⟨s, hs, hscard⟩ := Order.exists_cof_eq κ.ord.ToType
  rw [Ordinal.cof_toType] at hscard
  obtain ⟨e⟩ : Nonempty (κ.ord.cof.ord.ToType ≃ s) := Cardinal.eq.1 (by simp [hscard])
  let c : κ.ord.cof.ord.ToType → κ.ord.ToType := fun i ↦ (e i).val
  have hc : ∀ a, ∃ i, a ≤ c i := fun a ↦
    let ⟨b, hb, hab⟩ := hs a
    ⟨e.symm ⟨b, hb⟩, by simpa [c] using hab⟩
  -- the recursion choosing `λ i`
  let ν : ∀ i : κ.ord.cof.ord.ToType, (∀ j < i, Cardinal.{0}) → Cardinal.{0} := fun i f ↦
    max (max κ.ord.cof ℵ₀) (max #(Iio (c i)) (⨆ j : Iio i, f j.val j.property))
  let Φ : ∀ i : κ.ord.cof.ord.ToType, (∀ j < i, Cardinal.{0}) → Cardinal.{0} := fun i f ↦
    if h : ℵ₀ ≤ ν i f ∧ ν i f < κ then G ⟨ν i f, h⟩ else 0
  let lam : κ.ord.cof.ord.ToType → Cardinal.{0} := WellFoundedLT.fix Φ
  have hlam_eq : ∀ i, lam i = Φ i fun j _ ↦ lam j := WellFoundedLT.fix_eq Φ
  have hlamκ : ∀ i, lam i < κ := by
    intro i
    rw [hlam_eq]
    simp only [Φ]
    split_ifs
    · exact hGκ _
    · exact aleph0_pos.trans_le hκ0
  have hIio : ∀ i, #(Iio i) < κ.ord.cof := fun i ↦ by
    simpa using mk_Iio_lt (α := κ.ord.cof.ord.ToType) i (by rw [mk_ord_toType, Ordinal.type_toType])
  have hνi : ∀ i, ℵ₀ ≤ ν i (fun j _ ↦ lam j) ∧ ν i (fun j _ ↦ lam j) < κ := by
    intro i
    refine ⟨le_max_of_le_left (le_max_right _ _), max_lt (max_lt hsing hκ) (max_lt ?_ ?_)⟩
    · simpa using mk_Iio_lt (α := κ.ord.ToType) (c i) (by rw [mk_ord_toType, Ordinal.type_toType])
    · exact iSup_lt_of_lt_cof_ord (hIio i) fun j ↦ hlamκ j.val
  have hlam : ∀ i, lam i = G ⟨ν i (fun j _ ↦ lam j), hνi i⟩ := fun i ↦ by
    rw [hlam_eq]
    exact dite_eq_left (hνi i)
  have hlreg : ∀ i, (lam i).IsRegular := fun i ↦ hlam i ▸ hGreg _
  have hνlam : ∀ i, ν i (fun j _ ↦ lam j) < lam i := fun i ↦ hlam i ▸ hGν _
  have hunc : ∀ i, ℵ₀ < lam i := fun i ↦ (hνi i).1.trans_lt (hνlam i)
  have hp' : ∀ i, ∃ p : (lam i).ord.ToType → Set X,
      (∀ α, p α ∈ openNonempty X) ∧ ¬ IsSmall (lam i) p Set.univ := fun i ↦ by
    rw [hlam i]
    exact hGp _
  choose p hp hprop using hp'
  have hsum : ∀ i, #{x : Σ j, (lam j).ord.ToType // x.fst < i} < lam i := by
    intro i
    have hsub : {x : Σ j, (lam j).ord.ToType | x.fst < i} ⊆
        ⋃ j ∈ Iio i, range (Sigma.mk (β := fun j ↦ (lam j).ord.ToType) j) := by
      rintro ⟨j, α⟩ hj
      exact mem_biUnion hj (mem_range_self α)
    have hsup : (⨆ j : Iio i, #(range (Sigma.mk (β := fun j ↦ (lam j).ord.ToType) j.val))) ≤
        ν i (fun j _ ↦ lam j) := by
      refine ciSup_le' fun j ↦ mk_range_le.trans ?_
      rw [mk_ord_toType]
      exact (le_ciSup bddAbove_of_small j).trans (le_max_of_le_right (le_max_right _ _))
    refine (mk_le_mk_of_subset hsub).trans_lt ((mk_biUnion_le _ _).trans_lt ?_)
    refine mul_lt_of_lt (hlreg i).aleph0_le ?_ (hsup.trans_lt (hνlam i))
    exact ((hIio i).le.trans (le_max_of_le_left (le_max_left _ _))).trans_lt (hνlam i)
  -- the `λ i` are cofinal in `κ`
  have hcof : ∀ Z : Set X, #Z < κ → ∃ i, #Z < lam i := by
    intro Z hZ
    by_contra h
    push Not at h
    have hIic : ∀ i, #(Iic (c i)) ≤ #Z + 1 := fun i ↦ by
      refine (mk_Iic_le_succ _).trans (add_le_add ?_ le_rfl)
      exact ((le_max_of_le_right (le_max_left _ _)).trans_lt (hνlam i)).le.trans (h i)
    have hcov : (Set.univ : Set κ.ord.ToType) ⊆ ⋃ i, Iic (c i) := fun a _ ↦
      let ⟨i, hi⟩ := hc a
      mem_iUnion.2 ⟨i, hi⟩
    have : κ ≤ κ.ord.cof * (#Z + 1) := by
      calc κ = #(Set.univ : Set κ.ord.ToType) := by simp
        _ ≤ #(⋃ i, Iic (c i)) := mk_le_mk_of_subset hcov
        _ ≤ #κ.ord.cof.ord.ToType * ⨆ i, #(Iic (c i)) := mk_iUnion_le _
        _ ≤ κ.ord.cof * (#Z + 1) := by
          rw [mk_ord_toType]
          exact mul_le_mul' le_rfl (ciSup_le' hIic)
    exact this.not_gt (mul_lt_of_lt hκ0 hsing (add_lt_of_lt hκ0 hZ (one_lt_aleph0.trans_le hκ0)))
  obtain ⟨Y, hYd, hY⟩ := exists_dense_forall_not_dense lam hunc hlreg p hp hprop hsum
  refine ⟨Y, hYd, le_antisymm (topDensity_le_topPiWeight hYd) ?_⟩
  by_contra hlt
  push Not at hlt
  obtain ⟨D, hD, hDc⟩ := exists_dense_mk_eq_topDensity Y
  obtain ⟨i, hi⟩ := hcof (Subtype.val '' D) (mk_image_le.trans_lt (hDc ▸ hlt))
  exact hY _ image_val_subset i hi (Dense.dense_image_subtypeVal hYd hD)

end TopologyByExample.OpenProblems.Solutions.TbeOp4715
