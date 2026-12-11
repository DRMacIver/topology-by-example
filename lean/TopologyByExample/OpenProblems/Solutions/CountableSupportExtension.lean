/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1141
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.SeparableQuotientDense

/-!
# Extending a Σ-product by a countable dense subgroup

The Σ-product of a finite discrete group has countable extent. Adjoining a countable
dense subgroup preserves this bound and makes the larger subgroup separable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open scoped Cardinal
open TopologyByExample.OpenProblems.Solutions.CountableSupport

namespace TopologyByExample.OpenProblems.Solutions.CountableSupportExtension

variable {I M : Type} [CommGroup M] [TopologicalSpace M] [DiscreteTopology M]
  [Finite M] [IsTopologicalGroup M]

omit [DiscreteTopology M] [Finite M] [IsTopologicalGroup M] in
private theorem dense_inclusion {G D : Subgroup (I → M)} (h : D ≤ G)
    (hd : Dense (D : Set (I → M))) : DenseRange (Subgroup.inclusion h) := by
  intro x
  apply closure_subtype.mpr
  apply (closure_mono _ (hd x.val))
  exact fun d hd' => ⟨⟨d, h hd'⟩, ⟨⟨d, hd'⟩, rfl⟩, rfl⟩

omit [Finite M] [IsTopologicalGroup M] in
private theorem dense_sigma : Dense (sigmaProduct I M : Set (I → M)) := by
  intro x
  apply mem_closure_iff_cylinder.mpr
  intro F
  let p := pad (F : Set I) F.countable_toSet fun i => x i
  exact ⟨p.val, p.property, fun i hi => padFun_of_mem (fun j : (F : Set I) => x j) hi⟩

/-- Every intermediate subgroup between the Σ-product and its cube is ℝ-factorizable. -/
theorem factorizes_of_contains_sigma {G : Subgroup (I → M)} (h : sigmaProduct I M ≤ G) :
    IsRFactorizableGroup G := by
  classical
  intro f hf
  let inc := Subgroup.inclusion h
  have hinc : Continuous inc := continuous_subtypeVal.subtype_mk _
  obtain ⟨H, _, _, π, g, _, _, _, hπ, _, hg, he⟩ :=
    isRFactorizableGroup (f ∘ inc) (hf.comp hinc)
  obtain ⟨U, hU, hker⟩ := (((IsGδ.singleton (1 : H)).preimage hπ).eq_iInter_nat)
  have h1 : (1 : sigmaProduct I M) ∈ ⋂ n, U n := by rw [← hker]; simp
  have hfin (n : ℕ) : ∃ F : Finset I, ∀ x : sigmaProduct I M,
      (∀ i ∈ F, x.val i = 1) → x ∈ U n := by
    obtain ⟨V, hV, heq⟩ := isOpen_induced_iff.mp (hU n)
    have h1V : (1 : I → M) ∈ V := by
      have := mem_iInter.mp h1 n
      rwa [← heq] at this
    obtain ⟨F, W, hW, hFV⟩ := isOpen_pi_iff.mp hV 1 h1V
    refine ⟨F, fun x hx => ?_⟩
    rw [← heq]
    exact hFV fun i hi => (hx i hi).symm ▸ (hW i hi).2
  choose F hF using hfin
  let J : Set I := ⋃ n, (F n : Set I)
  have hJ : J.Countable := countable_iUnion fun n => (F n).countable_toSet
  have : Countable J := hJ.to_subtype
  let ρ : G →* (J → M) := MonoidHom.mk' (fun x i => x.val i) fun _ _ => rfl
  have hρ : Continuous ρ :=
    continuous_pi fun i => (continuous_apply i.val).comp continuous_subtypeVal
  let s : (J → M) → G := inc ∘ pad J hJ
  have hs : Continuous s := hinc.comp (continuous_pad J hJ)
  refine ⟨J → M, inferInstance, inferInstance, ρ, f ∘ s, inferInstance, inferInstance,
    inferInstance, hρ, fun y => ⟨s y, restrictHom_pad hJ y⟩, hf.comp hs, ?_⟩
  have hcl : IsClosed {x : G | f x = f (s (ρ x))} := isClosed_eq hf (hf.comp (hs.comp hρ))
  intro x
  apply closure_minimal _ hcl (dense_inclusion h dense_sigma x)
  rintro _ ⟨a, rfl⟩
  let b := pad J hJ (ρ (inc a))
  have hab : π (a / b) = 1 := by
    change a / b ∈ π ⁻¹' {1}
    rw [hker]
    apply mem_iInter.mpr
    intro n
    apply hF n
    intro i hi
    have hiJ : i ∈ J := mem_iUnion.mpr ⟨n, hi⟩
    change a.val i / padFun J (ρ (inc a)) i = 1
    rw [padFun_of_mem _ hiJ]
    exact div_self' _
  have eqπ : π a = π b := div_eq_one.mp ((map_div π a b).symm.trans hab)
  exact (he a).trans ((congrArg g eqπ).trans (he b).symm)

open Cardinal

/-- A countable family of translates of the Σ-product still has countable extent. -/
theorem extent_sup_countable (D : Subgroup (I → M)) [Countable D] :
    topExtent (sigmaProduct I M ⊔ D : Subgroup (I → M)) ≤ ℵ₀ := by
  let S := sigmaProduct I M
  let G := S ⊔ D
  let t (d : D) (s : S) : G := ⟨s.val * d.val, Subgroup.mul_mem_sup s.property d.property⟩
  have ht (d : D) : Continuous (t d) :=
    (continuous_subtypeVal.mul continuous_const).subtype_mk _
  have hinj (d : D) : Injective (t d) := fun _ _ e =>
    Subtype.ext (mul_right_cancel (congrArg Subtype.val e))
  refine csSup_le' ?_
  rintro _ ⟨A, hc, hd, rfl⟩
  apply Cardinal.le_aleph0_iff_set_countable.mpr
  have hcnt (d : D) : (t d ⁻¹' A).Countable := by
    apply Cardinal.le_aleph0_iff_set_countable.mp
    apply le_trans _ (topExtent_le (I := I) (M := M))
    change #(t d ⁻¹' A) ≤ sSup {κ : Cardinal | ∃ B : Set S, IsClosed B ∧ IsDiscrete B ∧ #B = κ}
    apply le_csSup
    · refine ⟨#S, ?_⟩
      rintro κ ⟨B, _, _, e⟩
      rw [← e]
      exact Cardinal.mk_subtype_le _
    · exact ⟨_, hc.preimage (ht d), hd.preimage (ht d).continuousOn (hinj d), rfl⟩
  apply (countable_iUnion fun d : D => (hcnt d).image (t d)).mono
  intro x hx
  obtain ⟨a, b, hab⟩ := Subgroup.mem_sup'.mp x.property
  have he : t b a = x := Subtype.ext hab
  exact mem_iUnion.mpr ⟨b, a, (show t b a ∈ A by rwa [he]), he⟩

omit [Finite M] [IsTopologicalGroup M] in
/-- A proper subgroup containing the Σ-product cannot be Lindelöf. -/
theorem not_lindelof_of_contains_sigma {G : Subgroup (I → M)} (h : sigmaProduct I M ≤ G)
    {p : I → M} (hp : p ∉ G) : ¬ LindelofSpace G := by
  intro _
  let U (i : I) := {x : G | x.val i ≠ p i}
  have hU (i : I) : IsOpen (U i) :=
    isOpen_ne_fun ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have cover : (univ : Set G) ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨i, hi⟩ := Function.ne_iff.mp (show x.val ≠ p from fun e => hp (e ▸ x.property))
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨J, hJ, hcov⟩ := isLindelof_univ.elim_countable_subcover U hU cover
  let x := pad J hJ (fun j => p j)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (⟨x.val, h x.property⟩ : G)))
  obtain ⟨hiJ, hx⟩ := mem_iUnion.mp hi
  exact hx (padFun_of_mem (fun j : J => p j) hiJ)

private abbrev Index := ℕ × ℝ

private theorem proper_sup (D : Subgroup (Index → TbeOp1141.Two)) [Countable D] :
    ∃ p : Index → TbeOp1141.Two, p ∉ sigmaProduct Index TbeOp1141.Two ⊔ D := by
  obtain ⟨d, hd⟩ := exists_surjective_nat D
  obtain ⟨b, hb⟩ := exists_ne (1 : TbeOp1141.Two)
  let p (i : Index) := b * (d i.1).val i
  refine ⟨p, fun hp => ?_⟩
  obtain ⟨s, t, hst⟩ := Subgroup.mem_sup'.mp hp
  obtain ⟨n, rfl⟩ := hd t
  have inc (x : ℝ) : (n, x) ∈ mulSupport s.val := by
    have hi := congrFun hst (n, x)
    change s.val (n, x) * (d n).val (n, x) = b * (d n).val (n, x) at hi
    change s.val (n, x) ≠ 1
    rwa [mul_right_cancel hi]
  have : Countable (mulSupport s.val) := (countable_support s).to_subtype
  apply TbeOp1141.not_countable_real
  exact Injective.countable (f := fun x : ℝ => (⟨(n, x), inc x⟩ : mulSupport s.val))
    (fun _ _ eq => congrArg Prod.snd (congrArg Subtype.val eq))

/-- Adjoining a countable dense subgroup to the Σ-product gives a separable
ℝ-factorizable group of countable extent which fails to be Lindelöf. -/
theorem op4956 :
    ArhangelskiiTkachenkoGroups2.SeparableRFactorizableCountableExtentNonLindelofZFC := by
  classical
  have hcard : #Index ≤ #(ℕ → Bool) := by
    rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.mk_real, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.aleph0_mul_continuum,
      ← Cardinal.power_def, Cardinal.mk_nat, Cardinal.mk_bool, Cardinal.two_power_aleph0]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard
  let : SeparableSpace (Index → TbeOp1141.Two) :=
    CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨D, hc, hd⟩ := CompactAbelian.exists_countable_dense_subgroup (K := Index → TbeOp1141.Two)
  have : Countable D := hc.to_subtype
  let G := sigmaProduct Index TbeOp1141.Two ⊔ D
  let incl := Subgroup.inclusion (show D ≤ G from le_sup_right)
  have hincl : Continuous incl := continuous_subtypeVal.subtype_mk _
  have hsep : SeparableSpace G := (dense_inclusion (G := G) le_sup_right hd).separableSpace hincl
  obtain ⟨p, hp⟩ := proper_sup D
  exact ⟨G, inferInstance, inferInstance, inferInstance, inferInstance, hsep,
    factorizes_of_contains_sigma le_sup_left, extent_sup_countable D,
    not_lindelof_of_contains_sigma le_sup_left hp⟩

end TopologyByExample.OpenProblems.Solutions.CountableSupportExtension
