/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.TableSet

/-!
# Regularity of the space forcing tables

Each record specifies a unique inner sequence. Taking the
complements of the indicated terms gives an internal simultaneous
test. The record laws imply the small-set ideal laws.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace Catalogue

open BasicSpace SpaceData TreePoset StageChoice

variable {I J g i j x y u z t n β α γ D F H U W A B r s c : ZFSet.{u}}

variable {T : SpaceData V}

/-- The equations relative to a fixed full enumeration, allowing subfamilies. -/
structure Data (T : SpaceData V) (I g : ZFSet.{u}) : Prop where
  /-- The enumerating function is internal. -/
  mem : g ∈ V
  /-- The enumeration covers all good records. -/
  full : Full V I g
  /-- Only labels with a record are used. -/
  subset : T.I ⊆ I
  /-- All four tables have the intended meaning. -/
  tables : Tables V T.I g T.core T.ideal T.rules T.inner

/-- Restriction preserves the equations. -/
theorem Data.select (h : Data T I g) (hj : J ∈ V) (hs : J ⊆ T.I) :
    Data (T.select hj hs) I g :=
  ⟨h.mem, h.full, fun _ hi ↦ h.subset (hs hi), h.tables.select (T := T) hj hs⟩

/-- Read a point of a closed row. -/
theorem Data.core (h : Data T I g) (hi : i ∈ T.I) (e : Entry V g i D F H)
    (hb : β ∈ aleph1In V) (hx : x ∈ aleph1In V) :
    T.InCore i β x ↔ ZFSet.pair β x ∈ F :=
  (h.tables.1 i hi _ (ZFSet.pair_mem_prod.mpr ⟨hb, hx⟩)).trans (e.read h.full)

/-- Read an entry of the small-set table. -/
theorem Data.ideal (h : Data T I g) (hi : i ∈ T.I) (e : Entry V g i D F H) (hs : s ∈ sections V) :
    ZFSet.pair i s ∈ T.ideal ↔ Tiny (aleph1In V) D F s :=
  (h.tables.2.1 i hi _ hs).trans (e.read h.full)

/-- Combine the chosen neighbourhoods at a fixed index into a single test. -/
theorem Data.total (h : Data T I g) (hu : u ∈ T.supports) (hb : β ∈ aleph1In V)
    (hn : n ∈ ZFSet.omega) : ∃ z ∈ T.scheme.sets, T.Inner u β n z := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hv := trans T.supports_mem hu
  have hg := h.mem
  have hb' := trans h1 hb
  have hn' : n ∈ V := trans omega_mem hn
  have hs : sections V ∈ V := sections_mem
  have hd : bases V ∈ V := bases_mem
  have hf : filters V ∈ V := filters_mem
  have hh : choices V ∈ V := choices_mem
  have hc : sequences V ∈ V := sequences_mem
  let z := ZFSet.pairSep (fun i x ↦ ∃ U ∈ sections V, TermAt V g i β n U ∧ x ∉ U)
    u (aleph1In V)
  have hz : z ∈ V := pairSep_mem (by unfold TermAt Read; zfdef) hv h1
  have hsub : z ⊆ ZFSet.prod u (aleph1In V) := by
    intro t ht
    obtain ⟨i, hi, x, hx, rfl, _⟩ := ZFSet.mem_pairSep.mp ht
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
  have hu' := ((mem_finSubsetsIn_iff T.labels).mp hu).1
  have hz' : z ∈ T.scheme.sets := by
    refine T.scheme.mem_sets.mpr ⟨hz, fun _ ht ↦ ?_⟩
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hsub ht)
    exact ZFSet.pair_mem_prod.mpr ⟨hu' hi, hx⟩
  refine ⟨z, hz', (h.tables.2.2.2 _ hu _ hb _ hn _ hz').mpr ⟨hsub, fun i hi ↦ ?_⟩⟩
  obtain ⟨D, F, H, e⟩ := h.full.entry (h.subset (hu' hi))
  have ht := (e.term h.full hb hn).mpr rfl
  have hm := basic_mem e.base (e.good.open_mem hb hn)
  refine ⟨_, hm, ht, fun x hx ↦ ?_⟩
  rw [show ZFSet.pair i x ∈ z ↔ _ from pair_mem_sep]
  refine ⟨fun ⟨_, _, U, _, he, hx'⟩ ↦ ?_, fun he ↦ ⟨hi, hx, _, hm, ht, he⟩⟩
  rwa [← (e.term h.full hb hn).mp he]

/-- Each of the simultaneous inner tests is a legal test. -/
theorem Data.legal (h : Data T I g) (hu : u ∈ T.supports) (hb : β ∈ aleph1In V)
    (hn : n ∈ ZFSet.omega) (hz : z ∈ T.scheme.sets) (ht : T.Inner u β n z) :
    ZFSet.pair u (ZFSet.pair β z) ∈ T.rules := by
  obtain ⟨hs, he⟩ := (h.tables.2.2.2 _ hu _ hb _ hn _ hz).mp ht
  refine (h.tables.2.2.1 _ hu _ hb _ hz).mpr ⟨hs, fun i hi ↦ ?_⟩
  obtain ⟨D, F, H, e⟩ := h.full.entry (h.subset (((mem_finSubsetsIn_iff T.labels).mp hu).1 hi))
  obtain ⟨U, _, ht, hc⟩ := he i hi
  obtain rfl := (e.term h.full hb hn).mp ht
  have hs := e.good.at_row hb
  have hw := e.good.open_mem hb hn
  exact (e.read h.full).mpr ⟨_, hw, hs.2.1 _ hn _ hw (edge hs.1 hn), hc⟩

/-- Any subfamily satisfies the basic regularity conditions. -/
theorem Data.regular (h : Data T I g) : T.Regular := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  refine ⟨fun _ hu _ hb _ hz ht _ _ _ _ hm ↦
    (ZFSet.pair_mem_prod.mp (((h.tables.2.2.1 _ hu _ hb _ hz).mp ht).1 hm)).1,
    fun _ hu _ hb _ hn ↦ h.total hu hb hn, fun _ hu _ hb _ hn _ hz ↦ h.legal hu hb hn hz,
    ?_, ?_⟩
  · intro i hi a ha b hb h₁ h₂
    obtain ⟨D, F, H, e⟩ := h.full.entry (h.subset hi)
    obtain ⟨hv, hs⟩ := (mem_powersetIn h1).mp ha
    obtain ⟨hv', hs'⟩ := (mem_powersetIn h1).mp hb
    have hm : a ∪ b ∈ sections V := (mem_powersetIn h1).mpr
      ⟨union_mem hv hv', fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ hs h) fun h ↦ hs' h⟩
    exact (h.ideal hi e hm).mpr (tiny_union isLimitOrdinal_aleph1In e.good.2.1 e.good.1
      ((h.ideal hi e ha).mp h₁) ((h.ideal hi e hb).mp h₂))
  intro i hi x hx
  obtain ⟨D, F, H, e⟩ := h.full.entry (h.subset hi)
  exact (h.ideal hi e ((mem_powersetIn h1).mpr ⟨singleton_mem (trans h1 hx),
    fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hx⟩)).mpr (tiny_single e.good.1 hx)

end Catalogue

end TopologyByExample.Forcing.ENS
