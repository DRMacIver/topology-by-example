/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Separation
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Spaces.SeqCompactNonUrysohn
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5227: T2, totally disconnected, not totally separated, countably compact

We prove the row using `T2NotUrysohnSeqCompact.Pt`. It is sequentially compact (hence countably
compact), Hausdorff, and not Urysohn (hence not totally separated). We show it is totally
disconnected: every base point `(α, q)` admits clopen neighbourhoods of the form `[0, α] × U`
separating it from any other point, while the two poles are separated by their disjoint open
parity neighbourhoods. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5227

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.T2NotUrysohnSeqCompact

private theorem isClopen_old_Iic_prod {α : OmegaOne} {U : Set (OnePoint ℕ)} (hU : IsClopen U) :
    IsClopen (Pt.old '' (Set.Iic α ×ˢ U)) := by
  have hIic : IsClopen (Set.Iic α) :=
    ⟨isClosed_Iic, by rw [← Order.Iio_succ]; exact isOpen_Iio⟩
  have hprod : IsClopen (Set.Iic α ×ˢ U) := hIic.prod hU
  refine ⟨?_, isOpen_image_old hprod.isOpen⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, fun i _ ↦ ⟨α, fun p hp ↦ ?_⟩⟩
  · have heq : Pt.old ⁻¹' (Pt.old '' (Set.Iic α ×ˢ U))ᶜ = (Set.Iic α ×ˢ U)ᶜ := by
      ext p; simp [old_injective.eq_iff]
    rw [heq]
    exact hprod.isClosed.isOpen_compl
  · rintro ⟨q, hq, hqp⟩
    have := old_injective hqp
    subst this
    exact not_lt_of_ge (show q.1 ≤ α from hq.1) (show α < q.1 from hp.1)

private theorem exists_clopen_nat (q r : OnePoint ℕ) (hqr : q ≠ r) :
    ∃ U : Set (OnePoint ℕ), IsClopen U ∧ q ∈ U ∧ r ∉ U := by
  induction q using OnePoint.rec with
  | coe n =>
    refine ⟨{(n : OnePoint ℕ)}, ⟨isClosed_singleton, ?_⟩, rfl, fun h ↦ hqr h.symm⟩
    simpa [Set.image_singleton] using
      OnePoint.isOpen_image_coe.2 (isOpen_discrete ({n} : Set ℕ))
  | infty =>
    induction r using OnePoint.rec with
    | infty => exact (hqr rfl).elim
    | coe m =>
      refine ⟨{(m : OnePoint ℕ)}ᶜ, ⟨?_, isClosed_singleton.isOpen_compl⟩,
        (OnePoint.coe_ne_infty m).symm, by simp⟩
      rw [isClosed_compl_iff]
      simpa [Set.image_singleton] using
        OnePoint.isOpen_image_coe.2 (isOpen_discrete ({m} : Set ℕ))

private theorem totallyDisconnectedSpace_pt : TotallyDisconnectedSpace Pt := by
  refine ⟨fun S _ hS x hx y hy ↦ ?_⟩
  by_contra hxy
  have hnotOld : ∀ (b : Base), Pt.old b ∈ S → ∀ z ∈ S, z = Pt.old b := by
    intro ⟨α, q⟩ hmem z hz
    by_contra hne
    rcases z with ⟨α', q'⟩ | i
    · by_cases hα : α ≠ α'
      · rcases lt_or_gt_of_ne hα with hlt | hgt
        · exact (by
            have hcl : IsClopen (Pt.old '' (Set.Iic α ×ˢ (Set.univ : Set (OnePoint ℕ)))) :=
              isClopen_old_Iic_prod isClopen_univ
            rcases isPreconnected_iff_subset_of_disjoint.1 hS _ _ hcl.isOpen
              hcl.isClosed.isOpen_compl (fun w _ ↦ em _) (by simp) with
              h1 | h2
            · rcases h1 hz with ⟨⟨β, r⟩, ⟨hβα, _⟩, heq⟩
              have hα'β : α' = β := congrArg Prod.fst (old_injective heq).symm
              exact not_lt_of_ge (hα'β ▸ hβα) hlt
            · exact h2 hmem ⟨(α, q), ⟨show α ≤ α from le_rfl, trivial⟩, rfl⟩)
        · exact (by
            have hcl : IsClopen (Pt.old '' (Set.Iic α' ×ˢ (Set.univ : Set (OnePoint ℕ)))) :=
              isClopen_old_Iic_prod isClopen_univ
            rcases isPreconnected_iff_subset_of_disjoint.1 hS _ _ hcl.isOpen
              hcl.isClosed.isOpen_compl (fun w _ ↦ em _) (by simp) with
              h1 | h2
            · rcases h1 hmem with ⟨⟨β, r⟩, ⟨hβα', _⟩, heq⟩
              have hαβ : α = β := congrArg Prod.fst (old_injective heq).symm
              exact not_lt_of_ge (hαβ ▸ hβα') hgt
            · exact h2 hz ⟨(α', q'), ⟨show α' ≤ α' from le_rfl, trivial⟩, rfl⟩)
      · push Not at hα
        subst hα
        have hqq' : q ≠ q' := fun h ↦ hne (by simp [h])
        obtain ⟨U, hU, hqU, hq'U⟩ := exists_clopen_nat q q' hqq'
        have hcl := isClopen_old_Iic_prod (α := α) hU
        rcases isPreconnected_iff_subset_of_disjoint.1 hS _ _ hcl.isOpen
          hcl.isClosed.isOpen_compl (fun w _ ↦ em _) (by simp) with
          h1 | h2
        · rcases h1 hz with ⟨⟨β, r⟩, ⟨_, hrU⟩, heq⟩
          have hq'r : q' = r := congrArg Prod.snd (old_injective heq).symm
          exact hq'U (hq'r ▸ hrU)
        · exact h2 hmem ⟨(α, q), ⟨show α ≤ α from le_rfl, hqU⟩, rfl⟩
    · have hcl : IsClopen (Pt.old '' (Set.Iic α ×ˢ (Set.univ : Set (OnePoint ℕ)))) :=
        isClopen_old_Iic_prod isClopen_univ
      rcases isPreconnected_iff_subset_of_disjoint.1 hS _ _ hcl.isOpen
        hcl.isClosed.isOpen_compl (fun w _ ↦ em _) (by simp) with
        h1 | h2
      · rcases h1 hz with ⟨_, _, heq⟩
        cases heq
      · exact h2 hmem ⟨(α, q), ⟨show α ≤ α from le_rfl, trivial⟩, rfl⟩
  rcases x with b | i
  · exact hxy (hnotOld b hx y hy).symm
  · rcases y with b | j
    · exact hxy (hnotOld b hy (Pt.pole i) hx)
    · have hij : i ≠ j := fun h ↦ hxy (by rw [h])
      obtain ⟨U, V, hUo, hVo, hiU, hjV, hUV⟩ := t2_separation hxy
      have hcov : S ⊆ U ∪ V := fun z hz ↦ by
        rcases z with b | k
        · exact (by cases hnotOld b hz (Pt.pole i) hx)
        · cases i <;> cases j <;> cases k
          all_goals first | exact Or.inl hiU | exact Or.inr hjV | exact (hij rfl).elim
      rcases isPreconnected_iff_subset_of_disjoint.1 hS U V hUo hVo hcov
        (Set.eq_empty_of_subset_empty (Set.inter_subset_right.trans
          (Set.disjoint_iff_inter_eq_empty.1 hUV).subset)) with h1 | h2
      · exact Set.disjoint_left.1 hUV (h1 hy) hjV
      · exact Set.disjoint_left.1 hUV hiU (h2 hx)

/-- TBE-OP-5227 holds: `T2NotUrysohnSeqCompact.Pt` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA4x099T2AndTotallyDisconnectedAndNotTotallySeparatedAHEAC8E0 := by
  refine ⟨Pt, inferInstance,
    inferInstance, inferInstance,
    totallyDisconnectedSpace_pt,
    fun _ ↦ not_t25Space inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5227
