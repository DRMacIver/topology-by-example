/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedScottSupports
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# The Michael diagonal in a sum of Scott spaces

Adjoin the Smyth powerdomain of the marked subspace. At every marked
branch there are now two corresponding singleton supports. Every compact
target has an open neighbourhood containing both singletons at just
finitely many marked branches. Thus for uncountably many marks there
is a k-cover with no countable subfamily covering all pairs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology PiNat TopologicalSpace

namespace TopologyByExample.MarkedScottSum

open ScottTower (C)
open SmythPowerdomain CoverGames

variable {A : Set C}

/-- Marks whose two singleton representatives both lie in the set. -/
def diagonal (U : Set (Space A)) : Set A :=
  {a | Sum.inl (atom A a.val) ∈ U ∧ Sum.inr (singleton a) ∈ U}

/-- A k-cover by opens containing only finitely many diagonal pairs. -/
theorem finite_diagonal {K : Set (Space A)} (hk : IsCompact K) :
    ∃ U : Set (Space A), IsOpen U ∧ (diagonal U).Finite ∧ K ⊆ U := by
  have hl := IsClosedEmbedding.inl.isCompact_preimage hk
  have hr := isCompact_biUnion_val (IsClosedEmbedding.inr.isCompact_preimage hk)
  choose k h using uniform_isolation hl
  let V (a : A) := (Subtype.val : A → C) ⁻¹' cylinder a.val (k a)
  have vo (a : A) : IsOpen (V a) := (isOpen_cylinder _ _ _).preimage continuous_subtypeVal
  obtain ⟨t, ht⟩ := hr.elim_finite_subcover V vo fun a _ ↦
    mem_iUnion.mpr ⟨a, self_mem_cylinder _ _⟩
  let L := ⋂ a ∈ t, {p : Tower A | Alone a.val (k a) p.val}
  let R := box (⋃ a ∈ t, V a)
  let U : Set (Space A) := {z | Sum.elim (· ∈ L) (· ∈ R) z}
  refine ⟨U, isOpen_sum_iff.mpr ⟨?_, ?_⟩, ?_, ?_⟩
  · exact t.finite_toSet.isOpen_biInter fun a _ ↦ isOpen_isolate a.property (k a)
  · exact isOpen_box (isOpen_biUnion fun a _ ↦ vo a)
  · refine t.finite_toSet.subset fun a ha ↦ ?_
    have hL : atom A a.val ∈ L := ha.1
    have hR : (singleton a).val ⊆ ⋃ b ∈ t, V b := ha.2
    obtain ⟨b, hb, hab⟩ := mem_iUnion₂.mp (hR (mem_singleton a))
    have he : a = b := Subtype.ext (mem_iInter₂.mp hL b hb _ (mem_singleton a.val) hab)
    exact he.symm ▸ hb
  rintro (p | q) hz
  · exact mem_iInter₂.mpr fun a _ ↦ h a p hz
  exact fun a ha ↦ ht (mem_iUnion₂.mpr ⟨q, hz, ha⟩)

private theorem not_thin (hA : ¬ A.Countable) {k : Kind}
    (hkind : k = .omega ∨ k = .compact) : ¬ CountableSubcover k (Space A) := by
  let W := {U : Set (Space A) | IsOpen U ∧ (diagonal U).Finite}
  have hW : Legal k W := by
    refine ⟨⟨∅, isOpen_empty, by simp [diagonal]⟩, fun _ h ↦ h.1, fun _ hu ↦ ?_, ?_⟩
    · apply hA
      simpa [diagonal] using hu.2.countable.image Subtype.val
    intro S hs
    have hc : IsCompact S := by
      rcases hkind with rfl | rfl
      · exact (show S.Finite from hs).isCompact
      exact hs
    obtain ⟨U, ho, hf, hsu⟩ := finite_diagonal hc
    exact ⟨U, ⟨ho, hf⟩, hsu⟩
  intro h
  obtain ⟨V, hV, hv, hc⟩ := h.out W hW
  have hd := hv.biUnion (fun U hU ↦ (hV hU).2.countable)
  apply hA
  refine (hd.image Subtype.val).mono fun a ha ↦ ?_
  let b : A := ⟨a, ha⟩
  let S : Set (Space A) := {Sum.inl (atom A a), Sum.inr (singleton b)}
  have hs : S.Finite := (finite_singleton _).insert _
  have ht : k.target S := by
    rcases hkind with rfl | rfl
    · exact hs
    exact hs.isCompact
  obtain ⟨U, hu, hsU⟩ := hc S ht
  exact ⟨b, mem_iUnion₂.mpr ⟨U, hu, hsU (mem_insert _ _),
    hsU (mem_insert_of_mem _ (mem_singleton _))⟩, rfl⟩

/-- The two-point targets alone rule out a countable ω-subcover. -/
theorem not_omegaLindelof (hA : ¬ A.Countable) :
    ¬ CountableSubcover .omega (Space A) := not_thin hA (.inl rfl)

/-- An uncountable set of marks prevents k-Lindelöfness. -/
theorem not_kLindelof (hA : ¬ A.Countable) :
    ¬ CountableSubcover .compact (Space A) := not_thin hA (.inr rfl)

end TopologyByExample.MarkedScottSum
