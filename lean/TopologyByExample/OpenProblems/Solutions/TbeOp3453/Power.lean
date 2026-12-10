/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3453.Core
public import TopologyByExample.OpenProblems.Definitions

/-!
# The countable power of the complement of a `λ′`-set

Let `Y ⊆ ℕ → Bool` be closed under tail equivalence, without eventually constant members, with the
`λ′` covering property (for every countable `C`, the points of `Y` outside `C` lie in countably many
closed sets disjoint from `C`), and uncountable. Put `X = Yᶜ`.

* `X` is not a `G_δ`: otherwise `Y` would be an uncountable `F_σ`, so it would contain a nonempty
  perfect compact set `Q`; applying the covering property to a countable dense subset of `Q`
  writes `Q` as a countable union of closed nowhere dense subsets, against the Baire category
  theorem.
* `X^ℕ` is countable dense homogeneous: inside `ℕ → ℕ → Bool` the set of sequences with all rows
  in `X` is closed under moves (tail saturation) and countably controlled (the covering property,
  row by row), so the matching theorem applies, and the homeomorphism restricts to `X^ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

open TbeOp0149

variable {Y : Set Cantor}

/-- The sequences of rows all lying outside `Y`. -/
def rows (Y : Set Cantor) : Set Z := {z | ∀ i, z i ∉ Y}

theorem move_mem_rows (hs : TailSaturated Y) (qs ps : List (List Bool)) {z : Z}
    (hz : z ∈ rows Y) : move qs ps z ∈ rows Y :=
  fun i hy ↦ hz i (hs (tailEq_move qs ps z i) hy)

/-- The set `rows Y` is countably controlled. -/
theorem rows_control (hL : LambdaPrime Y) (D : Set Z) (hD : D.Countable) (hDP : D ⊆ rows Y) :
    ∃ K : ℕ → Set Z, (∀ j, IsClosed (K j)) ∧ (∀ j, Disjoint (K j) D) ∧
      ∀ z ∉ rows Y, ∃ j, z ∈ K j := by
  have h : ∀ i, ∃ K : ℕ → Set Cantor, (∀ j, IsClosed (K j)) ∧
      (∀ j, Disjoint (K j) ((fun z : Z ↦ z i) '' D)) ∧
      ∀ y ∈ Y, y ∉ (fun z : Z ↦ z i) '' D → ∃ j, y ∈ K j := fun i ↦ hL _ (hD.image _)
  choose K hKc hKd hKY using h
  refine ⟨fun n ↦ (fun z : Z ↦ z n.unpair.1) ⁻¹' K n.unpair.1 n.unpair.2,
    fun n ↦ (hKc _ _).preimage (continuous_apply _), fun n ↦ ?_, fun z hz ↦ ?_⟩
  · exact disjoint_left.2 fun z hz hzD ↦ disjoint_left.1 (hKd _ _) hz ⟨z, hzD, rfl⟩
  · simp only [rows, Set.mem_ofPred_eq, not_forall, not_not] at hz
    obtain ⟨i, hi⟩ := hz
    obtain ⟨j, hj⟩ := hKY i (z i) hi fun ⟨w, hw, hwz⟩ ↦
      hDP hw i (by rw [show w i = z i from hwz]; exact hi)
    exact ⟨Nat.pair i j, by simpa [Nat.unpair_pair] using hj⟩

theorem dense_compl (hY : NoEventuallyConst Y) : Dense Yᶜ := by
  refine dense_iff_inter_open.2 fun O hO ⟨x, hx⟩ ↦ ?_
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hO x hx
  let z : Cantor := fun i ↦ if i < I.sup id + 1 then x i else false
  refine ⟨z, hsub fun i hi ↦ ?_, fun hzY ↦ ?_⟩
  · have hlt := lt_finset_sup_succ (I := I) (by exact_mod_cast hi)
    have : z i = x i := ite_eq_left hlt
    rw [this]
    exact (hu i hi).2
  · obtain ⟨i, hi, hzi⟩ := hY z hzY true (I.sup id + 1)
    simp only [z, show ¬ i < I.sup id + 1 by omega] at hzi
    simp at hzi

theorem dense_rows (hY : NoEventuallyConst Y) : Dense (rows Y) := by
  have : rows Y = univ.pi fun _ ↦ Yᶜ := by ext; simp [rows]
  rw [this]
  exact dense_pi _ fun _ _ ↦ dense_compl hY

/-- The complement of an uncountable `λ′`-set is not a `G_δ`. -/
theorem not_isGδ_compl (hL : LambdaPrime Y) (hc : ¬ Y.Countable) : ¬ IsGδ Yᶜ := by
  rintro ⟨T, hTo, hTc, hT⟩
  have hY : Y = ⋃ t ∈ T, tᶜ := by
    rw [← compl_compl Y, hT, compl_sInter, sUnion_image]
  obtain ⟨t, htT, htc⟩ : ∃ t ∈ T, ¬ (tᶜ).Countable := by
    by_contra h
    simp only [not_exists, not_and, not_not] at h
    exact hc (hY ▸ hTc.biUnion h)
  obtain ⟨Q, hQp, hQne, hQsub⟩ :=
    exists_perfect_nonempty_of_isClosed_of_not_countable (hTo t htT).isClosed_compl htc
  have hQY : Q ⊆ Y := fun q hq ↦ hY ▸ mem_biUnion htT (hQsub hq)
  obtain ⟨C₀, hC₀c, hC₀d⟩ := exists_countable_dense Q
  obtain ⟨K, hKc, hKd, hKY⟩ := hL (Subtype.val '' C₀) (hC₀c.image _)
  have : CompactSpace Q := isCompact_iff_compactSpace.1 hQp.isClosed.isCompact
  have : Nonempty Q := hQne.to_subtype
  have : BaireSpace Q := BaireSpace.of_t2Space_locallyCompactSpace
  let f : ℕ ⊕ C₀ → Set Q := Sum.elim (fun j ↦ Subtype.val ⁻¹' K j) fun c ↦ {c.val}
  have hfc : ∀ i, IsClosed (f i) := by
    rintro (j | c)
    · exact (hKc j).preimage continuous_subtypeVal
    · exact isClosed_singleton
  have hfU : ⋃ i, f i = univ := by
    refine eq_univ_of_forall fun q ↦ ?_
    by_cases hq : q ∈ C₀
    · exact mem_iUnion.2 ⟨Sum.inr ⟨q, hq⟩, rfl⟩
    · obtain ⟨j, hj⟩ := hKY q.val (hQY q.property) fun ⟨c, hc, hcq⟩ ↦ hq (Subtype.ext hcq ▸ hc)
      exact mem_iUnion.2 ⟨Sum.inl j, hj⟩
  have : Countable C₀ := hC₀c.to_subtype
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hfc hfU
  rcases i with j | c
  · obtain ⟨c, hci, hcC⟩ := hC₀d.inter_open_nonempty _ isOpen_interior hi
    have h₁ : (c : Cantor) ∈ K j := interior_subset (s := f (Sum.inl j)) hci
    exact disjoint_left.1 (hKd j) h₁ ⟨c, hcC, rfl⟩
  · obtain ⟨q, hq⟩ := hi
    have hqc : q = c.val := interior_subset hq
    subst hqc
    obtain ⟨V, hV, hVeq⟩ := isOpen_induced_iff.1 (isOpen_interior (s := f (Sum.inr c)))
    have hqV : (c.val : Cantor) ∈ V := by
      have : c.val ∈ Subtype.val ⁻¹' V := hVeq ▸ hq
      exact this
    obtain ⟨y, ⟨hyV, hyQ⟩, hyq⟩ :=
      accPt_iff_nhds.1 (hQp.preperfect c.val c.val.property) V (hV.mem_nhds hqV)
    have : (⟨y, hyQ⟩ : Q) ∈ f (Sum.inr c) := by
      apply interior_subset
      rw [← hVeq]
      exact hyV
    exact hyq (congrArg Subtype.val this)

/-- The embedding of `X^ℕ` into `ℕ → ℕ → Bool`. -/
def incl (Y : Set Cantor) (w : ℕ → (Yᶜ : Set Cantor)) : Z := fun i ↦ (w i).val

theorem continuous_incl : Continuous (incl Y) :=
  continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)

theorem incl_injective : Function.Injective (incl Y) :=
  fun _ _ h ↦ funext fun i ↦ Subtype.ext (congrFun h i)

theorem range_incl : range (incl Y) = rows Y := by
  ext z
  exact ⟨fun ⟨w, hw⟩ i ↦ hw ▸ (w i).property, fun hz ↦ ⟨fun i ↦ ⟨z i, hz i⟩, rfl⟩⟩

/-- The countable power of the complement of `Y` is countable dense homogeneous. -/
theorem cdh_power (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    IsCountablyDenseHomogeneous (ℕ → (Yᶜ : Set Cantor)) := by
  refine ⟨inferInstance, fun D₁ D₂ h₁ hd₁ h₂ hd₂ ↦ ?_⟩
  have hdr : DenseRange (incl Y) := by
    rw [DenseRange, range_incl]
    exact dense_rows hY
  obtain ⟨h, hP, hAB⟩ := exists_homeomorph_match (P := rows Y) (A := incl Y '' D₁)
    (B := incl Y '' D₂) (fun qs ps _ hz ↦ move_mem_rows hs qs ps hz)
    (range_incl (Y := Y) ▸ image_subset_range _ _) (range_incl (Y := Y) ▸ image_subset_range _ _)
    (h₁.image _) (h₂.image _) (hdr.dense_image continuous_incl hd₁)
    (hdr.dense_image continuous_incl hd₂) (rows_control hL)
  have hrow : ∀ w, incl Y w ∈ rows Y := fun w ↦ range_incl (Y := Y) ▸ mem_range_self w
  have hmem : ∀ w i, h (incl Y w) i ∈ (Yᶜ : Set Cantor) := fun w ↦ by
    have := mem_image_of_mem h (hrow w)
    rw [hP] at this
    exact this
  have hmem' : ∀ w i, h.symm (incl Y w) i ∈ (Yᶜ : Set Cantor) := by
    intro w
    obtain ⟨x, hx, hxw⟩ : incl Y w ∈ h '' rows Y := hP.symm ▸ hrow w
    rw [← hxw, h.symm_apply_apply]
    exact hx
  let Φ : (ℕ → (Yᶜ : Set Cantor)) ≃ₜ (ℕ → (Yᶜ : Set Cantor)) :=
    { toFun := fun w i ↦ ⟨h (incl Y w) i, hmem w i⟩
      invFun := fun w i ↦ ⟨h.symm (incl Y w) i, hmem' w i⟩
      left_inv := fun w ↦ funext fun i ↦ Subtype.ext <| by
        change h.symm (h (incl Y w)) i = (w i).val
        rw [h.symm_apply_apply]
        rfl
      right_inv := fun w ↦ funext fun i ↦ Subtype.ext <| by
        change h (h.symm (incl Y w)) i = (w i).val
        rw [h.apply_symm_apply]
        rfl
      continuous_toFun := continuous_pi fun i ↦ Continuous.subtype_mk
        ((continuous_apply i).comp (h.continuous.comp continuous_incl)) _
      continuous_invFun := continuous_pi fun i ↦ Continuous.subtype_mk
        ((continuous_apply i).comp (h.symm.continuous.comp continuous_incl)) _ }
  refine ⟨Φ, incl_injective.image_injective ?_⟩
  rw [image_image, ← hAB, image_image]
  rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3453
