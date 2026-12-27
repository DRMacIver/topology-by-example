/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.Club
public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.OpenProblems.Resolved.TightModel.Ideal
public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealSyntax

/-!
# Transporting subsets of a coded type

These lemmas handle quantification over subfamilies, finiteness, countability
and sequences in the universe. For ω₁ the ordinal code also preserves stationarity.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StationaryIdeal


open Set Cardinal TightReflection CohenSymmetry

/-- The universe in the faithfulness interpretation. -/
abbrev U := (Set.univ : Set ZFSet.{0})

variable {X : Type} {A : ZFSet.{0}} (c : UniverseCode X A)

/-- Restriction of a coding to the members of a subset. -/
def members (s : Set X) : UniverseCode s (c.subsetCode s) where
  enc x := c.enc x
  inj _ _ he := Subtype.ext (c.inj he)
  mem_iff _ := c.mem_subsetCode.trans
    ⟨fun ⟨a, ha, he⟩ ↦ ⟨⟨a, ha⟩, he⟩, fun ⟨a, he⟩ ↦ ⟨a.val, a.property, he⟩⟩

/-- Coded subsets are subsets of the codomain. -/
theorem code_sub (s : Set X) : c.subsetCode s ⊆ A :=
  fun _ h ↦ by
    obtain ⟨a, -, rfl⟩ := c.mem_subsetCode.mp h
    exact c.mem a

/-- Inclusion of two coded subsets. -/
theorem subset_iff {s t : Set X} : c.subsetCode s ⊆ c.subsetCode t ↔ s ⊆ t := by
  constructor
  · exact fun h _ ha ↦ c.enc_mem.mp (h (c.enc_mem.mpr ha))
  intro h x hx
  obtain ⟨a, ha, rfl⟩ := c.mem_subsetCode.mp hx
  exact c.enc_mem.mpr (h ha)

/-- Every subset of the representing set is coded. -/
theorem decode {B : ZFSet.{0}} (hb : B ⊆ A) : ∃ s, c.subsetCode s = B :=
  (c.pow.mem_iff B).mp ((TransitiveModel.mem_powersetIn (mem_univ A)).mpr ⟨mem_univ _, hb⟩)

/-- Quantification over all subsets of a coded subset. -/
theorem all_sub {s : Set X} {P : ZFSet.{0} → Prop} :
    (∀ B ∈ U, B ⊆ c.subsetCode s → P B) ↔ ∀ b ⊆ s, P (c.subsetCode b) := by
  refine ⟨fun h b hb ↦ h _ (mem_univ _) ((subset_iff c).mpr hb), fun h B _ hb ↦ ?_⟩
  obtain ⟨b, rfl⟩ := decode c (fun _ hx ↦ code_sub c s (hb hx))
  exact h b ((subset_iff c).mp hb)

/-- Existence of a subset of a coded subset. -/
theorem ex_sub {s : Set X} {P : ZFSet.{0} → Prop} :
    (∃ B ∈ U, B ⊆ c.subsetCode s ∧ P B) ↔ ∃ b ⊆ s, P (c.subsetCode b) := by
  refine ⟨?_, fun ⟨b, hb, h⟩ ↦ ⟨_, mem_univ _, (subset_iff c).mpr hb, h⟩⟩
  rintro ⟨B, _, hb, h⟩
  obtain ⟨b, rfl⟩ := decode c (fun _ hx ↦ code_sub c s (hb hx))
  exact ⟨b, (subset_iff c).mp hb, h⟩

/-- Countability is preserved in both directions. -/
theorem countable_code {s : Set X} :
    HasInjectionIn U (c.subsetCode s) ZFSet.omega ↔ s.Countable := by
  change IsCountableIn U _ ↔ _
  rw [isCountableIn_univ_iff, c.card_subsetCode, le_aleph0_iff_set_countable]

/-- Finiteness is preserved in both directions. -/
theorem finite_code {s : Set X} :
    FiniteAt U ZFSet.omega (c.subsetCode s) ↔ s.Finite := by
  rw [finite_iff]
  have he : {z | z ∈ c.subsetCode s} = c.enc '' s := Set.ext fun _ ↦ c.mem_subsetCode
  exact ⟨fun h ↦ (finite_image_iff c.inj.injOn).mp (he ▸ IsFiniteIn.finite h),
    fun h ↦ isFiniteIn_of_finite (mem_univ _) (he.symm ▸ h.image c.enc)⟩

/-- Inclusion up to a finite set is preserved in both directions. -/
theorem almost_code {s t : Set X} :
    Almost U ZFSet.omega (c.subsetCode s) (c.subsetCode t) ↔ (s \ t).Finite := by
  constructor
  · rintro ⟨F, _, hf, h⟩
    have hsub : c.enc '' (s \ t) ⊆ {z | z ∈ F} := by
      rintro _ ⟨x, ⟨hx, hn⟩, rfl⟩
      exact h _ (c.enc_mem.mpr hx) (fun hm ↦ hn (c.enc_mem.mp hm))
    exact (finite_image_iff c.inj.injOn).mp
      ((IsFiniteIn.finite ((finite_iff _ _).mp hf)).subset hsub)
  intro h
  refine ⟨_, mem_univ _, (finite_code c).mpr h, fun x hx hn ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := c.mem_subsetCode.mp hx
  exact c.enc_mem.mpr ⟨ha, fun h ↦ hn (c.enc_mem.mpr h)⟩

/-- Coding of the ordinal index set. -/
def idxCode : UniverseCode Idx omegaOneOrd.toZFSet where
  enc a := (toZFSetOrderIso omegaOneOrd a).val
  inj _ _ he := toZFSetOrderIso_injective he
  mem_iff _ := ⟨exists_toZFSetOrderIso_eq, fun ⟨a, he⟩ ↦ he ▸ (toZFSetOrderIso _ a).property⟩

/-- Stationarity agrees with the internal predicate under the ordinal coding. -/
theorem stationary_code {S : Set Idx} :
    IsStationaryInAt U omegaOneOrd.toZFSet (idxCode.subsetCode S) ↔ IsStationary S := by
  have he : idxCode.subsetCode S = (setEquivSubset omegaOneOrd S).val :=
    ZFSet.ext fun _ ↦ idxCode.mem_subsetCode.trans mem_setEquivSubset.symm
  rw [he, ← isStationaryIn_univ_iff]
  change _ ↔ IsStationaryInAt U (aleph1In Set.univ) _
  rw [aleph1In_univ_eq_omegaOneOrd]

end TopologyByExample.Forcing.StationaryIdeal
