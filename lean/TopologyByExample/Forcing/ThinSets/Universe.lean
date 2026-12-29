/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Rows
public import TopologyByExample.Theorems.ThinSets.Principle
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.ThinSets.Index

/-!
# Interpretation of the thin set principle

An enumeration of the index set by the first uncountable ordinal translates
the rows and their countable or finite subsets into ordinary sets. In the
universe of all sets this gives the principle on `OmegaOne`.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing

open Set TransitiveModel UniverseCode ThinSets

namespace ThinSetPrincipleIn

private abbrev U : Set ZFSet.{0} := univ

variable {X R e : ZFSet.{0}} (c : UniverseCode OmegaOne X) {s t : Set OmegaOne}

private abbrev ords : UniverseCode OmegaOne (aleph1In U) := ord aleph1In_univ

private def index (h : IsBijection (aleph1In U) X e) : UniverseCode OmegaOne X where
  enc a := apply e (ords.enc a)
  inj _ _ he := ords.inj (h.1.apply_inj (ords.mem _) (ords.mem _) he)
  mem_iff x := by
    refine ⟨fun hx ↦ ?_, fun ⟨a, ha⟩ ↦ ha ▸ apply_mem_codomain h.1.1 (ords.mem a)⟩
    obtain ⟨i, hi, hp⟩ := h.2.2 _ hx
    obtain ⟨a, rfl⟩ := (ords.mem_iff _).mp hi
    exact ⟨a, apply_eq_of_mem (isFunction_of_isFunc h.1.1) hp⟩

private theorem finite_iff :
    c.subsetCode s ∈ finSubsetsIn U X ↔ s.Finite := by
  have he : {x | x ∈ c.subsetCode s} = c.enc '' s := Set.ext fun _ ↦ c.mem_subsetCode
  rw [mem_finSubsetsIn_iff (mem_univ X), and_iff_right (c.subsetCode_subset s), he]
  exact finite_image_iff c.inj.injOn

private theorem cnt_iff : c.subsetCode s ∈ cntSubsetsIn U X ↔ s.Countable := by
  rw [mem_cntSubsetsIn (mem_univ X), and_iff_right (mem_univ _),
    and_iff_right (c.subsetCode_subset s)]
  exact c.countable_iff

private theorem thin_iff :
    Thin (finSubsetsIn U X) X R (c.subsetCode s) ↔ RowThin (c.rel c R) s := by
  rw [Thin, c.all_iff]
  refine forall_congr' fun i ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨z, hz, h⟩
    obtain ⟨t, rfl⟩ := (c.pow.mem_iff z).mp (mem_powersetIn_univ.mpr
      (subset_of_mem_finSubsetsIn (mem_univ X) hz))
    exact ((finite_iff c).mp hz).subset fun x hx ↦
      c.enc_mem.mp (h _ (c.enc_mem.mpr hx.1) hx.2)
  · refine ⟨_, (finite_iff c).mpr h, c.all_subset_iff.mpr fun x hx h' ↦ ?_⟩
    exact c.enc_mem.mpr ⟨hx, h'⟩

private theorem covered_iff :
    Covered (finSubsetsIn U X) R (c.subsetCode s) ↔ RowCovered (c.rel c R) s := by
  constructor
  · rintro ⟨z, hz, h⟩
    obtain ⟨t, rfl⟩ := (c.pow.mem_iff z).mp (mem_powersetIn_univ.mpr
      (subset_of_mem_finSubsetsIn (mem_univ X) hz))
    exact ⟨t, (finite_iff c).mp hz, fun _ hx ↦ c.ex_subset_iff.mp (h _ (c.enc_mem.mpr hx))⟩
  · rintro ⟨t, ht, h⟩
    exact ⟨_, (finite_iff c).mpr ht, c.all_subset_iff.mpr fun x hx ↦ c.ex_subset_iff.mpr (h x hx)⟩

private theorem almost_iff :
    Almost (finSubsetsIn U X) (c.subsetCode s) (c.subsetCode t) ↔ (s \ t).Finite := by
  constructor
  · rintro ⟨z, hz, h⟩
    obtain ⟨b, rfl⟩ := (c.pow.mem_iff z).mp (mem_powersetIn_univ.mpr
      (subset_of_mem_finSubsetsIn (mem_univ X) hz))
    exact ((finite_iff c).mp hz).subset fun _ hx ↦ c.enc_mem.mp (by_contra fun hn ↦
      hx.2 (c.enc_mem.mp (h _ (c.enc_mem.mpr hx.1) hn)))
  · exact fun h ↦ ⟨_, (finite_iff c).mpr h, c.all_subset_iff.mpr fun _ hx hn ↦
      c.enc_mem.mpr (by_contra fun ht ↦ hn (c.enc_mem.mpr ⟨hx, ht⟩))⟩

private theorem ideal_iff :
    c.subsetCode s ∈ ideal U X R ↔ s.Countable ∧ RowThin (c.rel c R) s := by
  rw [ideal, ZFSet.mem_sep, cnt_iff, thin_iff]

private theorem family_iff {A : Set (Set OmegaOne)} :
    c.pow.subsetCode A ∈ cntSubsetsIn U (ideal U X R) ↔
      A.Countable ∧ ∀ s ∈ A, s.Countable ∧ RowThin (c.rel c R) s := by
  rw [mem_cntSubsetsIn (mem_univ _), and_iff_right (mem_univ _), and_comm]
  refine and_congr c.pow.countable_iff ?_
  exact ⟨fun h _ hs ↦ (ideal_iff c).mp (h (c.pow.enc_mem.mpr hs)), fun h _ hx ↦ by
    obtain ⟨s, hs, rfl⟩ := c.pow.mem_subsetCode.mp hx
    exact (ideal_iff c).mpr (h s hs)⟩

private theorem code_of_ideal {a : ZFSet.{0}} (h : a ∈ ideal U X R) :
    ∃ s, c.subsetCode s = a :=
  (c.pow.mem_iff _).mp (mem_powersetIn_univ.mpr ((mem_ideal (mem_univ X)).mp h).2.1)

private theorem code_of_cnt {a : ZFSet.{0}} (h : a ∈ cntSubsetsIn U X) :
    ∃ s, c.subsetCode s = a :=
  (c.pow.mem_iff _).mp (mem_powersetIn_univ.mpr ((mem_cntSubsetsIn (mem_univ X)).mp h).2.1)

private theorem admits_iff : Admits U X R ↔ AdmitsThinSets (c.rel c R) := by
  constructor
  · intro h
    refine ⟨fun i ↦ h.self _ (c.mem i), fun A hc ha ↦ ?_, fun s hc hs ↦ ?_, fun b hb ↦ ?_⟩
    · obtain ⟨d, hd, h⟩ := h.upper _ ((family_iff c).mpr ⟨hc, ha⟩)
      obtain ⟨d, rfl⟩ := code_of_ideal c hd
      obtain ⟨hd, ht⟩ := (ideal_iff c).mp hd
      exact ⟨d, hd, ht, fun _ hs ↦ (almost_iff c).mp (h _ (c.pow.enc_mem.mpr hs))⟩
    · obtain ⟨d, hd, hds, hi⟩ := h.thin _ ((cnt_iff c).mpr hc) ((covered_iff c).not.mpr hs)
      obtain ⟨d, rfl⟩ := code_of_ideal c hd
      exact ⟨d, c.subsetCode_subset_iff.mp hds, (finite_iff c).not.mp hi, ((ideal_iff c).mp hd).2⟩
    · obtain ⟨s, hs, hsb, h⟩ := h.uncovered _ (c.pow.mem b) (c.countable_iff.not.mpr hb)
      obtain ⟨s, rfl⟩ := code_of_cnt c hs
      exact ⟨s, c.subsetCode_subset_iff.mp hsb, (cnt_iff c).mp hs, (covered_iff c).not.mp h⟩
  · intro h
    refine ⟨c.all_iff.mpr h.self, fun A hA ↦ ?_, fun s hs hu ↦ ?_, fun b hb hu ↦ ?_⟩
    · have hs := ((mem_cntSubsetsIn (mem_univ _)).mp hA).2.1
      obtain ⟨A, rfl⟩ : ∃ a, c.pow.subsetCode a = A := (c.pow.pow.mem_iff _).mp
        (mem_powersetIn_univ.mpr fun _ ha ↦ mem_powersetIn_univ.mpr
          ((mem_ideal (mem_univ X)).mp (hs ha)).2.1)
      obtain ⟨hc, ha⟩ := (family_iff c).mp hA
      obtain ⟨d, hd, ht, h⟩ := h.upper A hc ha
      exact ⟨_, (ideal_iff c).mpr ⟨hd, ht⟩, c.pow.all_subset_iff.mpr fun s hs ↦
        (almost_iff c).mpr (h s hs)⟩
    · obtain ⟨s, rfl⟩ := code_of_cnt c hs
      have hc := (cnt_iff c).mp hs
      obtain ⟨d, hds, hi, ht⟩ := h.thin _ hc ((covered_iff c).not.mp hu)
      exact ⟨_, (ideal_iff c).mpr ⟨hc.mono hds, ht⟩, c.subsetCode_subset_iff.mpr hds,
        (finite_iff c).not.mpr hi⟩
    · obtain ⟨b, rfl⟩ := (c.pow.mem_iff _).mp hb
      obtain ⟨s, hsb, hs, hh⟩ := h.uncovered _ (c.countable_iff.not.mp hu)
      exact ⟨_, (cnt_iff c).mpr hs, c.subsetCode_subset_iff.mpr hsb, (covered_iff c).not.mpr hh⟩

private theorem hasThinSet_iff : HasThinSet U X R ↔
    ∃ b : Set OmegaOne, ¬ b.Countable ∧ RowThin (c.rel c R) b := by
  rw [HasThinSet, c.pow.ex_iff]
  exact exists_congr fun _ ↦ and_congr c.countable_iff.not (thin_iff c)

/-- In the universe of all sets, the internal principle is the ordinary one. -/
theorem univ_iff : ThinSetPrincipleIn (univ : Set ZFSet.{0}) ↔ ThinSetPrinciple := by
  constructor
  · rintro ⟨X, -, -, ⟨e, -, he⟩, h⟩ R hR
    let c := index he
    let z := (c.pairs c).subsetCode {p | p.2 ∈ R p.1}
    have hz : c.rel c z = R :=
      funext fun a ↦ Set.ext fun b ↦ (c.pairs c).enc_mem (a := (a, b))
    obtain h := (hasThinSet_iff c).mp (h z (mem_univ _) ((c.pairs c).subsetCode_subset _)
      ((admits_iff c).mpr (hz.symm ▸ hR)))
    rwa [hz] at h
  · intro h
    obtain ⟨X, hX, hs, e, he, hE⟩ := exists_index U
    exact ⟨X, hX, hs, ⟨e, he, hE⟩, fun _ _ _ hR ↦ (hasThinSet_iff (index hE)).mpr
      (h _ ((admits_iff (index hE)).mp hR))⟩

end ThinSetPrincipleIn

end TopologyByExample.Forcing
