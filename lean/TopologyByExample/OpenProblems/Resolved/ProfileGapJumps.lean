/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileGapUlam
public import TopologyByExample.Spaces.DoubleArrow
import Mathlib.Tactic

/-!
# A first-countable space with uncountably many marked jumps

Use a product of the double arrow, a discrete label space and a convergent
sequence. All but finitely many marked jumps belong to any open neighbourhood
of the diagonal in the square of the double arrow.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FreeMoscow

@[expose] public noncomputable section


open DoubleArrow

/-- The three families of convergent sequences. -/
structure Label where
  /-- Family number. -/
  slot : Fin 3
  /-- The function determining low terms. -/
  f : Index

instance : TopologicalSpace Label := ⊥
instance : DiscreteTopology Label := ⟨rfl⟩
instance : Inhabited Label := ⟨⟨0, fun _ ↦ 0⟩⟩

/-- The common generating space. -/
abbrev X := DoubleArrow × Label × OnePoint ℕ

theorem first_countable : FirstCountableTopology X := by
  have : FirstCountableTopology (OnePoint ℕ) := by
    constructor
    rw [OnePoint.forall]
    constructor
    · rw [OnePoint.nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite,
        Nat.cofinite_eq_atTop]
      infer_instance
    intro n
    rw [OnePoint.nhds_coe_eq]
    infer_instance
  infer_instance

theorem tychonoff : T35Space X := inferInstance

/-- Distinct labels for the marked jumps. -/
def tag : OmegaOne ↪ Ioo (0 : ℝ) 1 := Classical.choice (by
  rw [← Cardinal.le_def, Cardinal.mk_Ioo_real zero_lt_one]
  change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _
  rw [Cardinal.mk_toType, Ordinal.card_omega]
  exact Cardinal.aleph_one_le_continuum)

/-- Position of the marked jump. -/
def r (p : OmegaOne) : unitInterval :=
  ⟨tag p, Ioo_subset_Icc_self (tag p).prop⟩

/-- Lower endpoint at a marked jump. -/
def lo (p : OmegaOne) : DoubleArrow := lower (r p) (tag p).prop.1

/-- Upper endpoint at a marked jump. -/
def up (p : OmegaOne) : DoubleArrow := upper (r p) (tag p).prop.2

theorem jump (p : OmegaOne) : lo p ⋖ up p := lower_covBy_upper

theorem injective_lo : Injective lo := by
  intro p q h
  have he : r p = r q := lower_inj.mp h
  exact tag.injective (Subtype.ext (congrArg (Subtype.val : unitInterval → ℝ) he))

theorem clopen (p : OmegaOne) : IsClopen (Iio (up p)) := by
  have he : Iio (up p) = Iic (lo p) :=
    Set.ext fun _ ↦ ⟨(jump p).le_of_lt, fun h ↦ lt_of_le_of_lt h (jump p).lt⟩
  exact ⟨he.symm ▸ isClosed_Iic, isOpen_Iio⟩

private theorem local_cut {x y : DoubleArrow} (h : x ≠ y) :
    ∃ V : Set (DoubleArrow × DoubleArrow), IsOpen V ∧ (x, y) ∈ V ∧
      {p | (lo p, up p) ∈ V}.Finite := by
  rcases lt_or_gt_of_ne h with h | h
  · obtain ⟨a, b, hxa, hab, hby⟩ := exists_covBy_between h
    refine ⟨Iio b ×ˢ Ioi a, isOpen_Iio.prod isOpen_Ioi,
      ⟨hxa.trans_lt hab.lt, hab.lt.trans_le hby⟩, ?_⟩
    refine ((finite_singleton a).preimage injective_lo.injOn).subset ?_
    intro p hp
    exact le_antisymm (hab.le_of_lt hp.1) ((jump p).le_of_lt hp.2)
  obtain ⟨a, b, hya, hab, hbx⟩ := exists_covBy_between h
  refine ⟨Ioi a ×ˢ Iio b, isOpen_Ioi.prod isOpen_Iio,
    ⟨hab.lt.trans_le hbx, hya.trans_lt hab.lt⟩, finite_empty.subset ?_⟩
  intro p hp
  exact False.elim ((hab.le_of_lt hp.2).not_gt (hp.1.trans (jump p).lt))

/-- The marked jumps converge to the diagonal in the cofinite filter. -/
theorem cofinite_jumps {V : Set (DoubleArrow × DoubleArrow)} (hv : IsOpen V)
    (hd : ∀ x, (x, x) ∈ V) : {p | (lo p, up p) ∉ V}.Finite := by
  have h (q : ↥(Vᶜ)) : q.val.1 ≠ q.val.2 := fun he ↦ q.property
    (show (q.val.1, q.val.2) ∈ V by rw [he]; exact hd _)
  choose W hw hp hf using fun q : ↥(Vᶜ) ↦ local_cut (h q)
  obtain ⟨F, hF⟩ := hv.isClosed_compl.isCompact.elim_finite_subcover W hw
    (fun q hq ↦ mem_iUnion.mpr ⟨⟨q, hq⟩, hp _⟩)
  refine (F.finite_toSet.biUnion (fun q _ ↦ hf q)).subset ?_
  intro p h₀
  obtain ⟨q, hq, he⟩ := mem_iUnion₂.mp (hF (show (lo p, up p) ∈ Vᶜ from h₀))
  exact mem_biUnion hq he

end

end TopologyByExample.OpenProblems.Resolved.FreeMoscow
