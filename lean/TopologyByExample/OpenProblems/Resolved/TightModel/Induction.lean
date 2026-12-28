/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Capture
public import TopologyByExample.OpenProblems.Resolved.TightModel.Trace

/-!
# Enlargement at arbitrary cardinals

For a singular bound, first enlarge to a relatively clopen set by iterating
the closure bound for ω₁ steps. Partition that set via the components of
the earlier covers. For regular bounds use good cuts. This implements the
large-cover stages with diamond and either the continuum bound or square.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] [CountablyTightSpace X] [FrechetUrysohnSpace X]
    {Y : Set X} {κ : Cardinal.{0}}

/-- The induction step at singular κ. A small continuum suffices at cf κ = ω. -/
theorem singular_step (hd : WiderDiamond)
    (hsq : SingularSquare ∨ continuum.{0} = ℵ_ 2) (hy : IsOpen Y)
    (hκ : ℵ₁ < κ) (hs : κ.IsSingular) (ih : Below Y κ) : Enlarge Y κ := by
  classical
  have hk := hs.aleph0_le
  have hr := isRegular_succ hk
  have hnext := lt_succ κ
  have := no_max hr.aleph0_le
  have hm : ∃ μ : Cardinal.{0}, ℵ₀ ≤ μ ∧ μ < κ ∧
      ∃ M : Next κ → Set (Set (Next κ)), Capturing κ M μ := by
    have := no_max hk
    have : Nonempty κ.ord.ToType := mk_ne_zero_iff.mp ((mk_ord_toType _).trans_ne hs.pos.ne')
    have hcf : ℵ₀ ≤ κ.ord.cof := by rw [← Ordinal.cof_toType]; exact aleph0_le_cof
    rcases hcf.eq_or_lt with h | h
    · rcases hsq with hsq | hcont
      · obtain ⟨C, hc⟩ := hsq κ hs h.symm
        exact ⟨ℵ₀, le_rfl, aleph0_lt_aleph_one.trans hκ, hc.capturing hκ h.symm⟩
      exact ⟨𝔠, aleph0_lt_continuum.le, continuum_lt_singular hcont hκ hs,
        capture_continuum hk h.symm⟩
    exact ⟨ℵ₀, le_rfl, aleph0_lt_aleph_one.trans hκ, capture_uncountable hk h⟩
  obtain ⟨μ, hμ, hμκ, M, hm⟩ := hm
  intro V hv
  let P (D : Set X) := IsOpen D ∧ D ⊆ Y ∧ Covered Y κ D
  let R (_ : Idx) (E D : Set X) := Y ∩ closure E ⊆ D ∧ V ⊆ D
  have step (a : Idx) (v : Iio a → Set X) (h : ∀ b, P (v b)) :
      ∃ D, P D ∧ R a (⋃ b, v b) D := by
    have hsize : #(Iio a) ≤ κ := (mk_set_le _).trans (card_index.trans_le hκ.le)
    have hc := covered_union hk hsize (F := v) fun b ↦ (h b).2.2
    obtain ⟨W, ho, hwy, -, hw, hcw⟩ := hc.open_superset hy
    have hcl := hm.closure_cover hμ hμκ hκ ih (next_initial hk)
      (hnext.trans_eq (next_cof hk).symm)
      (hd _ (hκ.trans hnext) hr) hy ho hwy hw
    obtain ⟨D, hdo, hdy, hdc, -, hsub⟩ := (hcl.union hk hv).open_superset hy
    exact ⟨D, ⟨hdo, hdy, hdc⟩, fun _ h ↦ hsub (.inl ⟨h.1, closure_mono hcw h.2⟩),
      subset_union_right.trans hsub⟩
  obtain ⟨U, hu⟩ := choose_stages P R step
  have hp : Patch Y (⋃ a, U a) := by
    refine ⟨isOpen_iUnion fun a ↦ (hu a).1.1, iUnion_subset fun a ↦ (hu a).1.2.1,
      closed_long_chain (fun a ↦ (hu a).2.1) ?_⟩
    intro u
    obtain ⟨a, ha⟩ := exists_bound_of_countable (countable_range u)
    exact ⟨a, fun n ↦ ha (mem_range_self _)⟩
  have hc := covered_union hk (card_index.trans_le hκ.le) (F := U) fun a ↦ (hu a).1.2.2
  exact ⟨_, divide_singular hκ hs ih hp hc,
    ((hu (Classical.arbitrary Idx)).2.2).trans (subset_iUnion _ _)⟩

/-- The partition enlargement theorem at every uncountable cardinal. -/
theorem enlarge_all (h : SmallInputs) (hd : WiderDiamond)
    (hsq : SingularSquare ∨ continuum.{0} = ℵ_ 2)
    (hy : IsOpen Y) (hk : ℵ₁ ≤ κ) : Enlarge Y κ := by
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    rcases hk.eq_or_lt with h₁ | h₁
    · subst κ
      exact enlarge_one h hy
    have hw : Below Y κ := fun μ hm hmk ↦ ih μ hmk hm
    by_cases hr : κ.IsRegular
    · exact regular_step hd h₁ hr hw
    have hs : κ.IsSingular := ⟨(aleph0_lt_aleph_one.trans h₁).le,
      fun he ↦ hr ⟨(aleph0_lt_aleph_one.trans h₁).le, he.ge⟩⟩
    exact singular_step hd hsq hy h₁ hs hw

/-- The partition argument allows either square or a continuum bound. -/
def IterationPrinciples : Prop :=
  SmallInputs ∧ WiderDiamond ∧ (SingularSquare ∨ continuum.{0} = ℵ_ 2)

omit [FrechetUrysohnSpace X] in
/-- The topological implication at arbitrary weight using the two tree principles,
the small-domain hypotheses, diamond and one of the two trace bounds. -/
theorem hereditary_iteration (h : IterationPrinciples) : HereditarilyParacompactSpace X := by
  obtain ⟨h, hd, hs⟩ := h
  have : FrechetUrysohnSpace X :=
    frechet_of_small h.1.2.2.1 h.2.1 h.2.2 h.1.1 h.1.2.1
  apply hereditarilyParacompactSpace_iff_open_paracompact.mpr
  intro Y hy
  have hc : Covered Y (max ℵ₁ #Y) Y := by
    refine ⟨Y, le_max_right _ _, fun x ↦ {x.val},
      fun x ↦ ⟨isLindelof_singleton, singleton_subset_iff.mpr x.property⟩, fun x hx ↦ ?_⟩
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, rfl⟩
  obtain ⟨Z, hz, hsub⟩ := enlarge_all h hd hs hy (le_max_left _ _) _ hc
  exact (hz.restrict ⟨hy, Subset.rfl, inter_subset_left⟩ hsub).paracompact

end TopologyByExample.TightReflection
