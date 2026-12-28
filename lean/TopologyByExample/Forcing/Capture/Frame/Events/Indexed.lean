/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Family
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Extend
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Proper.CountableCover

/-!
# Countable mixtures of open codes

A countable family in the extension of members of a fixed ground set
is covered by a countable ground family. Use the columns of its name
to select just the desired entries from the covering family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {I T A B E F K x p q t : ZFSet.{u}}
variable {P : ForcingPoset V} {G : Set ZFSet.{u}}

/-- Formation of the column of a fixed code is definable. -/
theorem def_column (P : ForcingPoset V) (he : E ∈ V) :
    Definable2 V fun Y t ↦ Y = column P E t := by
  have hp := P.P_mem
  refine definable_op₁ (column P E)
    (fun _ ht ↦ sep_mem_of_definable (by zfdef [def_at]) hp) ?_
  have h : Definable2 V fun p t ↦ p ∈ P.P ∧ At E p t := by zfdef [def_at]
  exact h.of_iff fun _ _ ↦ by simp only [column, ZFSet.mem_sep]

/-- Formation of a cone is definable. -/
theorem def_cone (P : ForcingPoset V) :
    Definable2 V fun Y p ↦ Y = cone P p := by
  have hp := P.P_mem
  refine definable_op₁ (cone P)
    (fun _ ht ↦ sep_mem_of_definable (by zfdef [definable_le P]) hp) ?_
  have h : Definable2 V fun q p ↦ q ∈ P.P ∧ P.Le q p := by zfdef [definable_le P]
  exact h.of_iff fun _ _ ↦ by simp only [cone, ZFSet.mem_sep]

/-- Countable unions given by a definable indexing. -/
theorem Family.indexed (h : Family P T K B) (hb : Basis V T K)
    {f : ZFSet.{u} → ZFSet.{u}} (hi : I ∈ V) (hc : IsCountableIn V I)
    (hd : Definable2 V fun E i ↦ E = f i) (hf : ∀ i ∈ I, f i ∈ B) :
    ∃ E ∈ B, ∀ G t, Happens E G t ↔ ∃ i ∈ I, Happens (f i) G t := by
  have hd' : Definable2 V fun i E ↦ E = f i := by zfdef [hd]
  obtain ⟨a, ha, haf, he⟩ := exists_selector_of_definable hi h.mem hd'
    fun _ h ↦ ⟨_, hf _ h, rfl⟩
  have hs : ran a ⊆ B := by
    intro x hx
    obtain ⟨i, hi, rfl⟩ := (CohenSymmetry.range_iff haf).mp hx
    exact apply_mem_codomain haf hi
  refine ⟨_, h.join hb (ran_mem ha) hs (isCountableIn_ran hi hc ha haf), fun G t ↦ ?_⟩
  rw [happens_union]
  constructor
  · rintro ⟨E, hE, h⟩
    obtain ⟨i, hi, rfl⟩ := (CohenSymmetry.range_iff haf).mp hE
    exact ⟨_, hi, he _ hi ▸ h⟩
  · rintro ⟨i, hi, h⟩
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc haf hi⟩, (he _ hi).symm ▸ h⟩

/-- Use a second code to select which members of a countable family to include. -/
theorem Family.select (h : Family P T K B) (hb : Basis V T K)
    (hi : I ∈ V) (hs : I ⊆ B) (hc : IsCountableIn V I) (he : Code P I E) :
    ∃ F ∈ B, ∀ G, IsFilter P G → ∀ t, Happens F G t ↔ ∃ A ∈ eval I E G, Happens A G t := by
  let f A := mask (column P E A) T A
  have hm : ∀ t ∈ V, column P E t ∈ V := fun _ ht ↦ (region_column he ht).mem
  have hd : Definable2 V fun Y A ↦ Y = f A := by
    unfold f
    zfdef [def_mask hb.domain, def_column P he.mem, hm]
  obtain ⟨F, hf, hh⟩ := h.indexed hb hi hc hd
    fun _ ha ↦ h.masking hb (region_column he (trans hi ha)) (hs ha)
  refine ⟨_, hf, fun G hg t ↦ ?_⟩
  rw [hh]
  refine exists_congr fun A ↦ ?_
  rw [eval, ZFSet.mem_sep, and_assoc]
  refine and_congr_right fun ha ↦ ?_
  unfold f
  rw [happens_mask hg (region_column he (trans hi ha)) (h.code hb (hs ha))]
  refine and_congr ?_ Iff.rfl
  exact exists_congr fun p ↦ and_congr_right fun hp ↦
    ZFSet.mem_sep.trans (and_iff_right (hg.subset hp))

variable {Q : ForcingPoset M.carrier}

/-- Countable cover within a fixed ground set. -/
theorem cover (hc : HasCCC M.carrier Q) (hg : IsGeneric Q G) (hb : B ∈ M.carrier)
    (ha : A ∈ (M.extend Q hg).carrier) (hs : A ⊆ B)
    (ha' : IsCountableIn (M.extend Q hg).carrier A) :
    ∃ I ∈ M.carrier, I ⊆ B ∧ IsCountableIn M.carrier I ∧ A ⊆ I := by
  obtain ⟨I, hi, hh, h⟩ := proper_countable_cover M Q (isProperIn_of_hasCCC Q hc) hg hb ha hs ha'
  have he := inter_mem hi hb
  exact ⟨_, he, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
    isCountableIn_of_subset he hi (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hh,
    fun _ h' ↦ ZFSet.mem_inter.mpr ⟨h h', hs h'⟩⟩

/-- The interpretations of a new countable selection of codes have a union
represented by one member of the old family. -/
theorem Family.merge (h : Family Q T K B) (hb : Basis M.carrier T K)
    (hc : HasCCC M.carrier Q) (hg : IsGeneric Q G) (ha : A ∈ (M.extend Q hg).carrier)
    (hs : A ⊆ B) (ha' : IsCountableIn (M.extend Q hg).carrier A) :
    ∃ F ∈ B, ∀ t, Happens F G t ↔ ∃ E ∈ A, Happens E G t := by
  obtain ⟨I, hi, his, hic, hsub⟩ := cover hc hg h.mem ha hs ha'
  obtain ⟨E, he, rfl⟩ := read hg hi ha hsub
  obtain ⟨F, hf, hh⟩ := h.select hb hi his hic he
  exact ⟨_, hf, hh _ hg.toIsFilter⟩

end TopologyByExample.Forcing.CaptureEvents
