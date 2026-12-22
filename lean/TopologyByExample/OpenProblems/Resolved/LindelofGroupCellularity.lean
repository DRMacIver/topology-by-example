/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# Cellularity of Lindelöf groups

For each open set containing a point x, cover the group by countably many
sets on each of which the two expressions x b⁻¹ c and c b⁻¹ x stay in that
open set as b and c vary. Given more than continuum many such open sets,
a closing-off argument finds three indices for which the two expressions
agree, producing a point of intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.LindelofGroupCellularity

open Cardinal Set Filter Topology

/-- On a square larger than the continuum, two different rows have coincident
entries in a common column and each other's columns. -/
private theorem corner {I : Type} (h : 𝔠 < #I) (f : I → I → ℕ) :
    ∃ a b c, a ≠ c ∧ f a b = f a c ∧ f c b = f c a := by
  classical
  obtain ⟨i⟩ := mk_ne_zero_iff.mp (ne_of_gt (aleph0_pos.trans (aleph0_le_continuum.trans_lt h)))
  have : Nonempty I := ⟨i⟩
  let col (s : ℕ → I) (b : I) := fun n ↦ f (s n) b
  let F (s : ℕ → I) := range (Function.invFun (col s))
  have hF (s) : #(F s) ≤ 𝔠 := by
    refine mk_range_le.trans ?_
    rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
  obtain ⟨H, hi, hH, hcl⟩ := CardinalFunctions.CountableSpread.exists_closed_under
    aleph0_le_continuum continuum_power_aleph0 F hF i
  obtain ⟨c, hc⟩ : ∃ c, c ∉ H := by
    by_contra! hall
    rw [eq_univ_of_forall hall, mk_univ] at hH
    exact h.not_ge hH
  let g : H → ℕ := fun a ↦ f c a
  have : Nonempty H := ⟨⟨i, hi⟩⟩
  let s : ℕ → I := fun n ↦ (Function.invFun g n).val
  let b := Function.invFun (col s) (col s c)
  have hb : b ∈ H := hcl s (fun n ↦ (Function.invFun g n).property) (mem_range_self _)
  let n := f c b
  refine ⟨s n, b, c, fun he ↦ hc (he ▸ (show s n ∈ H from (Function.invFun g n).property)),
    congrFun (Function.invFun_eq (f := col s) (mem_range_self c)) n, ?_⟩
  exact (Function.invFun_eq (f := g) (mem_range_self (⟨b, hb⟩ : H))).symm

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LindelofSpace G]

private theorem colours {U : Set G} {x : G} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ f : G → ℕ, ∀ b c, f b = f c → x * b⁻¹ * c ∈ U ∧ c * b⁻¹ * x ∈ U := by
  let R := {p : G × G | x * p.1⁻¹ * p.2 ∈ U ∧ p.2 * p.1⁻¹ * x ∈ U}
  have hr : IsOpen R := (hu.preimage (show Continuous (fun p : G × G ↦ x * p.1⁻¹ * p.2) by
    fun_prop)).inter (hu.preimage (show Continuous (fun p : G × G ↦ p.2 * p.1⁻¹ * x) by
      fun_prop))
  have cover (y : G) : ∃ V : Set G, IsOpen V ∧ y ∈ V ∧ V ×ˢ V ⊆ R := by
    have hy : (y, y) ∈ R := by simp [R, hx]
    obtain ⟨A, B, ha, hya, hb, hyb, hab⟩ := mem_nhds_prod_iff'.mp (hr.mem_nhds hy)
    exact ⟨A ∩ B, ha.inter hb, ⟨hya, hyb⟩, fun _ hp ↦ hab ⟨hp.1.1, hp.2.2⟩⟩
  choose V ho hv hs using cover
  obtain ⟨D, hd, hcov⟩ := isLindelof_univ.elim_countable_subcover V ho
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hv y⟩)
  choose p hp hmem using fun z ↦ mem_iUnion₂.mp (hcov (mem_univ z))
  obtain ⟨e⟩ := (show #D ≤ #ℕ by rw [mk_nat]; exact le_aleph0_iff_set_countable.mpr hd)
  refine ⟨fun z ↦ e ⟨p z, hp z⟩, fun b c he ↦ ?_⟩
  have hpc : p b = p c := congrArg Subtype.val (e.injective he)
  exact hs (p b) (show (b, c) ∈ V (p b) ×ˢ V (p b) from ⟨hmem b, hpc.symm ▸ hmem c⟩)

/-- The cellularity of any Lindelöf topological group is at most the continuum. -/
public theorem bound : topCellularity G ≤ 𝔠 := by
  apply csSup_le'
  rintro _ ⟨U, hu, hd, rfl⟩
  by_contra! h
  choose x hx using fun i : U ↦ (hu i i.property).2
  choose f hf using fun i : U ↦ colours (hu i i.property).1 (hx i)
  obtain ⟨a, b, c, hac, hab, hcb⟩ := corner h (fun i j ↦ f i (x j))
  exact disjoint_left.mp (hd a.property c.property (fun he ↦ hac (Subtype.ext he)))
    (hf a _ _ hab).1 (hf c _ _ hcb).2

/-- Under CH this proves the positive direction of TBE-OP-0458. -/
public theorem op0458 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    Opit1GeneralContinuaAlgCp.ComfortLindelofGroupCellularityLeAlephOne := by
  intro Y g t hg ht hl
  exact bound.trans_eq ch

end TopologyByExample.OpenProblems.Resolved.LindelofGroupCellularity
