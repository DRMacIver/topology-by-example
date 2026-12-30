/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# TBE-OP-2135: a weaker Lindelöf topology on a subspace of size `ℵ₁`

We prove `TallLindelofAlephTwoHasWeakerLindelofSubspaceAlephOne` in ZFC. It is enough to find a
continuous image of the space in a cube `ι → ℝ` which contains a Lindelöf subspace of size `ℵ₁`,
and to pull the topology of that subspace back to a set of representatives. The cube is indexed
by `ω₁` and the map separates `ℵ₁` chosen points. Either some countable set of coordinates
already has uncountable image, or the image has size `ℵ₁`, or some point of the image is the
limit of an `ω₁`-sequence of distinct points of the image.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologyByExample.OpenProblems.QagtPartQ1
open scoped Cardinal
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2135

/-- A Lindelöf subspace of size `ℵ₁` of a continuous image in a regular `T₁` space yields a
subspace of size `ℵ₁` with a coarser regular `T₁` Lindelöf topology. -/
theorem of_image {X Z : Type} [t : TopologicalSpace X] [TopologicalSpace Z] [RegularSpace Z]
    [T1Space Z] {f : X → Z} (hf : Continuous f) {S : Set Z} (hS : S ⊆ range f)
    (hcard : #S = ℵ_ 1) (hL : LindelofSpace S) :
    ∃ (Y : Set X) (t' : TopologicalSpace ↥Y),
      #Y = ℵ_ 1 ∧ (@instTopologicalSpaceSubtype X _ t) ≤ t' ∧
      @RegularSpace ↥Y t' ∧ @T1Space ↥Y t' ∧ @LindelofSpace ↥Y t' := by
  have h : ∀ s : S, ∃ x, f x = s := fun s => hS s.property
  choose g hg using h
  have hginj : Function.Injective g := fun a b hab => by
    apply Subtype.ext
    rw [← hg a, ← hg b, hab]
  let e : S ≃ range g := Equiv.ofInjective g hginj
  refine ⟨range g, TopologicalSpace.induced e.symm inferInstance, ?_, ?_, ?_⟩
  · rw [← hcard]
    exact (Cardinal.mk_congr e).symm
  · rw [← continuous_iff_le_induced]
    refine Continuous.subtype_mk (p := (· ∈ S)) (f := fun y : range g => f y.val)
      (hf.comp continuous_subtypeVal) (fun y => ?_) |>.congr fun y => ?_
    · obtain ⟨s, hs⟩ := y.property
      rw [← hs, hg]
      exact s.property
    · apply Subtype.ext
      have hy : g (e.symm y) = y.val := congrArg Subtype.val (e.apply_symm_apply y)
      change f y.val = (e.symm y).val
      rw [← hy, hg]
  · let : TopologicalSpace (range g) := TopologicalSpace.induced e.symm inferInstance
    let H : range g ≃ₜ S := e.symm.toHomeomorphOfIsInducing ⟨rfl⟩
    exact ⟨H.isEmbedding.regularSpace, H.symm.t1Space,
      LindelofSpace.of_continuous_surjective H.symm.continuous H.symm.surjective⟩

/-- Initial segments of `ω₁` are countable. -/
theorem countable_Iio_omega (x : (ℵ_ 1).ord.ToType) : (Iio x).Countable := by
  rw [← le_aleph0_iff_set_countable, ← Order.lt_succ_iff, succ_aleph0]
  refine (mk_Iio_lt x ?_).trans_eq (mk_ord_toType _)
  rw [mk_ord_toType, Ordinal.type_toType]

/-- In `ω₁`, every countable set has a strict upper bound. -/
theorem exists_gt_of_countable {s : Set (ℵ_ 1).ord.ToType} (hs : s.Countable) :
    ∃ γ, ∀ x ∈ s, x < γ := by
  have hIic : ∀ x : (ℵ_ 1).ord.ToType, (Iic x).Countable := by
    intro x
    rw [← insert_Iio]
    exact (countable_Iio_omega x).insert x
  have hU : (⋃ x ∈ s, Iic x).Countable := hs.biUnion fun x _ => hIic x
  have hne : (⋃ x ∈ s, Iic x) ≠ univ := by
    intro h
    rw [h, countable_univ_iff, ← mk_le_aleph0_iff, Cardinal.mk_ord_toType] at hU
    exact (not_le_of_gt aleph0_lt_aleph_one) hU
  obtain ⟨γ, hγ⟩ := (ne_univ_iff_exists_notMem _).1 hne
  refine ⟨γ, fun x hx => ?_⟩
  by_contra hlt
  exact hγ (mem_biUnion hx (not_lt.1 hlt))

/-- The positive answer to the problem. -/
theorem proved : TallLindelofAlephTwoHasWeakerLindelofSubspaceAlephOne := by
  intro X t hreg ht1 hlin hX
  let W := (ℵ_ 1).ord.ToType
  have hW : #W = ℵ_ 1 := Cardinal.mk_ord_toType _
  have hIio : ∀ α : W, Countable (Iio α) := fun α => (countable_Iio_omega α).to_subtype
  -- choose `ℵ₁` points and a family of functions separating them
  obtain ⟨A, hA⟩ : ∃ A : Set X, #A = ℵ_ 1 := by
    apply le_mk_iff_exists_set.1
    rw [hX]
    exact aleph_le_aleph.2 one_le_two
  have hpairs : #W = #(A × A) := by
    rw [mk_prod, Cardinal.lift_id, hA, hW, mul_eq_self (aleph0_le_aleph 1)]
  obtain ⟨e⟩ := Cardinal.eq.1 hpairs
  have hsep : ∀ p : A × A, ∃ f : X → ℝ, Continuous f ∧ (p.1 ≠ p.2 → f p.1.val ≠ f p.2.val) := by
    intro p
    by_cases hp : p.1 = p.2
    · exact ⟨fun _ => 0, continuous_const, fun h => (h hp).elim⟩
    obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := p.1.val)) (isClosed_singleton (x := p.2.val))
      (disjoint_singleton.2 fun h => hp (Subtype.ext h))
    refine ⟨f, f.continuous, fun _ => ?_⟩
    rw [h0 rfl, h1 rfl]
    exact zero_ne_one
  choose f hfc hfs using hsep
  let F : X → W → ℝ := fun x α => f (e α) x
  have hF : Continuous F := continuous_pi fun α => hfc (e α)
  have hFA : InjOn F A := by
    intro a ha b hb hab
    by_contra hne
    have hne' : (⟨a, ha⟩ : A) ≠ ⟨b, hb⟩ := fun h => hne (congrArg Subtype.val h)
    have h := hfs (⟨a, ha⟩, ⟨b, hb⟩) hne'
    have h' := congrFun hab (e.symm (⟨a, ha⟩, ⟨b, hb⟩))
    simp only [F, e.apply_symm_apply] at h'
    exact h h'
  by_cases hcase : ∀ α : W, ((Iio α).domRestrict '' range F : Set (Iio α → ℝ)).Countable
  swap
  · -- some countably many coordinates have uncountable image
    obtain ⟨α, hα⟩ := not_forall.1 hcase
    have := hIio α
    have hle : ℵ_ 1 ≤ #((Iio α).domRestrict '' range F : Set (Iio α → ℝ)) := by
      rw [aleph_one_le_iff]
      exact lt_of_not_ge fun h => hα (le_aleph0_iff_set_countable.1 h)
    obtain ⟨S, hSsub, hScard⟩ := le_mk_iff_exists_subset.1 hle
    refine of_image (f := fun x => (Iio α).domRestrict (F x))
      (continuous_pi fun i => (continuous_apply i.val).comp hF) (S := S) ?_ hScard inferInstance
    intro s hs
    obtain ⟨_, ⟨x, rfl⟩, rfl⟩ := hSsub hs
    exact ⟨x, rfl⟩
  -- every countable projection is countable
  have hsel : ∀ α : W, ∃ D : Set (W → ℝ), D ⊆ range F ∧ D.Countable ∧
      (Iio α).domRestrict '' range F ⊆ (Iio α).domRestrict '' D := by
    intro α
    obtain ⟨D, hD, hbij⟩ := exists_subset_bijOn (range F) ((Iio α).domRestrict (π := fun _ => ℝ))
    refine ⟨D, hD, ?_, hbij.surjOn⟩
    exact countable_of_injective_of_countable_image hbij.injOn (hbij.image_eq ▸ hcase α)
  choose D hDsub hDc hDsurj using hsel
  have hrange : ℵ_ 1 ≤ #(range F) := by
    rw [← hA, ← mk_image_eq_of_injOn F A hFA]
    exact mk_le_mk_of_subset (image_subset_range F A)
  by_cases hZ : range F ⊆ ⋃ α, D α
  · -- the whole image has size `ℵ₁`
    have hcard : #(range F) = ℵ_ 1 := by
      refine le_antisymm ?_ hrange
      refine (mk_le_mk_of_subset hZ).trans ((mk_iUnion_le _).trans ?_)
      rw [hW]
      refine (mul_le_mul' le_rfl (ciSup_le' fun α => ?_)).trans
        (mul_eq_self (aleph0_le_aleph 1)).le
      exact ((hDc α).le_aleph0).trans (aleph0_le_aleph 1)
    exact of_image hF Subset.rfl hcard
      (isLindelof_iff_lindelofSpace.1 (isLindelof_range hF))
  -- a point of the image outside the selected set is a limit of selected points
  obtain ⟨z, hz, hzD⟩ := not_subset.1 hZ
  have hstep : ∀ α : W, ∃ (d : W → ℝ) (β : W),
      d ∈ range F ∧ (∀ i < α, d i = z i) ∧ d β ≠ z β := by
    intro α
    obtain ⟨d, hd, hdz⟩ := hDsurj α (mem_image_of_mem _ hz)
    have hne : d ≠ z := fun h => hzD (mem_iUnion.2 ⟨α, h ▸ hd⟩)
    obtain ⟨β, hβ⟩ := Function.ne_iff.1 hne
    exact ⟨d, β, hDsub α hd, fun i hi => congrFun hdz ⟨i, hi⟩, hβ⟩
  choose d b hdF hdz hdb using hstep
  have hbound : ∀ (ξ : W) (p : Iio ξ → W), ∃ γ : W, ξ < γ ∧ ∀ η, p η < γ := by
    intro ξ p
    have := hIio ξ
    obtain ⟨γ, hγ⟩ := exists_gt_of_countable ((countable_range p).insert ξ)
    exact ⟨γ, hγ ξ (mem_insert _ _), fun η => hγ _ (mem_insert_of_mem _ (mem_range_self η))⟩
  choose next hnext using hbound
  have hwf : WellFounded ((· < ·) : W → W → Prop) := wellFounded_lt
  let a : W → W := hwf.fix fun ξ ih => next ξ fun η => b (ih η.val η.property)
  have ha : ∀ ξ, a ξ = next ξ fun η => b (a η.val) := fun ξ => hwf.fix_eq _ ξ
  have hgt : ∀ ξ, ξ < a ξ := fun ξ => by
    rw [ha ξ]
    exact (hnext _ _).1
  have hbgt : ∀ η ξ, η < ξ → b (a η) < a ξ := fun η ξ h => by
    rw [ha ξ]
    exact (hnext ξ fun η => b (a η.val)).2 ⟨η, h⟩
  let δ : W → W → ℝ := fun ξ => d (a ξ)
  have hδne : ∀ η ξ, η < ξ → δ η ≠ δ ξ := by
    intro η ξ h heq
    apply hdb (a η)
    change δ η (b (a η)) = z (b (a η))
    rw [heq]
    exact hdz (a ξ) _ (hbgt η ξ h)
  have hδ : Function.Injective δ := by
    intro η ξ h
    rcases lt_trichotomy η ξ with hlt | heq | hlt
    · exact (hδne _ _ hlt h).elim
    · exact heq
    · exact (hδne _ _ hlt h.symm).elim
  refine of_image hF (S := insert z (range δ)) ?_ ?_ ?_
  · exact insert_subset hz (range_subset_iff.2 fun ξ => hdF (a ξ))
  · refine le_antisymm ?_ ?_
    · refine mk_insert_le.trans ?_
      refine (add_le_add (mk_range_le.trans hW.le)
        (one_le_aleph0.trans (aleph0_le_aleph 1))).trans (add_eq_self (aleph0_le_aleph 1)).le
    · rw [← hW, ← mk_range_eq δ hδ]
      exact mk_le_mk_of_subset (subset_insert _ _)
  refine isLindelof_iff_lindelofSpace.1 (isLindelof_of_countable_subcover fun U hUo hcov => ?_)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (mem_insert z _))
  -- only countably many points of the sequence lie outside a neighbourhood of `z`
  have hsmall : {ξ | δ ξ ∉ U i₀}.Countable := by
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 (hUo i₀) z hi₀
    obtain ⟨γ, hγ⟩ := exists_gt_of_countable I.countable_toSet
    have hγc : (Iio γ).Countable := countable_coe_iff.1 (hIio γ)
    refine hγc.mono fun ξ hξ => ?_
    by_contra hle
    refine hξ (hsub fun i hi => ?_)
    have hi' : i < a ξ := (hγ i hi).trans_le ((not_lt.1 hle).trans (hgt ξ).le)
    change d (a ξ) i ∈ u i
    rw [hdz (a ξ) i hi']
    exact (hu i hi).2
  have hrest : (insert z (range δ) \ U i₀).Countable := by
    refine (hsmall.image δ).mono ?_
    rintro y ⟨rfl | ⟨ξ, rfl⟩, hy⟩
    · exact (hy hi₀).elim
    · exact ⟨ξ, hy, rfl⟩
  have hpick : ∀ y : (insert z (range δ) \ U i₀ : Set (W → ℝ)), ∃ i, y.val ∈ U i :=
    fun y => mem_iUnion.1 (hcov y.property.1)
  choose pick hpick using hpick
  have := hrest.to_subtype
  refine ⟨insert i₀ (range pick), (countable_range pick).insert _, fun y hy => ?_⟩
  by_cases h : y ∈ U i₀
  · exact mem_biUnion (mem_insert _ _) h
  · exact mem_biUnion (mem_insert_of_mem _ (mem_range_self ⟨y, hy, h⟩)) (hpick ⟨y, hy, h⟩)

end TopologyByExample.OpenProblems.Resolved.TbeOp2135
