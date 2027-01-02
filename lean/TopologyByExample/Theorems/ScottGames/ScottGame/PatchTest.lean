/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.ColumnPatch
public import TopologyByExample.Theorems.ScottGames.ScottGame.Approximate

/-!
# An equivalent assertion about complete lattices with Corson compact patches

The rational slices of the patch contain a dense union of continuous
images of the compacta built from the complexes. In particular the
patch satisfies the countable chain condition, yet it is nonmetrizable.
The equivalent test for Scott first countability needs no game premise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

open CorsonCcc

namespace CoverFamilies

open Columns

variable (H : CoverFamilies)

/-- Weight the supports at a fixed height. -/
def slice (s : Level) (b : CccComplexSpace (H.normalized.faces s.val)) :
    Patch (X H.columnSystem) :=
  ⟨⟨s.val, {i | b.val i = true}, by exact_mod_cast s.property.1.le, by
    exact_mod_cast s.property.2, fun he ↦ False.elim ((show (0 : ℝ) < s.val by
      exact_mod_cast s.property.1).ne he.symm), fun _ _ ht ↦
        H.normalized.restrict (by exact_mod_cast ht.le) Subset.rfl (below (b := b)), fun _ h _ ↦ h⟩⟩

theorem isEmbedding_vector :
    IsEmbedding (vector (P := H.columnSystem)) := by
  have := patch_compact H.columnSystem
  exact ((continuous_vector H.stable).isClosedEmbedding vector_inj).isEmbedding

theorem continuous_slice (s) : Continuous (H.slice s) := by
  rw [H.isEmbedding_vector.isInducing.continuous_iff]
  apply continuous_pi
  rintro (_ | i)
  · exact continuous_const
  have he := (continuous_apply i).comp (H.normalized.continuous_scaled s)
  apply he.congr
  intro b
  cases h : b.val i <;> simp [vector, slice, scaled, h]

theorem slice_inj (s) : Function.Injective (H.slice s) := by
  intro b c h
  have he : {i | b.val i = true} = {i | c.val i = true} :=
    congrArg (fun z ↦ z.val.E) h
  refine Subtype.ext (funext fun i ↦ ?_)
  have hi : b.val i = true ↔ c.val i = true := Set.ext_iff.mp he i
  exact Bool.eq_iff_iff.mpr hi

theorem patch_nonmetric : ¬MetrizableSpace (Patch (X H.columnSystem)) := by
  intro hm
  let s : Level := ⟨1, by simp⟩
  have := local_compact H.stable
  have hc := complex (H := H.normalized) (fun _ _ ↦ H.small) s.val
  exact hc.not_metrizableSpace
    ((H.continuous_slice s).isClosedEmbedding (H.slice_inj s)).isEmbedding.metrizableSpace

private theorem hit {V : Set (Patch (X H.columnSystem))}
    (hv : IsOpen V) (hn : V.Nonempty) : ∃ s, ((H.slice s) ⁻¹' V).Nonempty := by
  classical
  obtain ⟨z, hz⟩ := hn
  obtain ⟨U, hu, rfl⟩ := H.isEmbedding_vector.isInducing.isOpen_iff.mp hv
  let D : Set OmegaOne := if z.val.ht = 0 then ∅ else z.val.E
  let path (r : ℝ) : Option OmegaOne → ℝ
    | none => r
    | some i => if i ∈ D then r else 0
  have hc : Continuous path := by
    apply continuous_pi
    rintro (_ | i)
    · exact continuous_id
    by_cases h : i ∈ D
    · simp only [path, ite_eq_left h]; exact continuous_id
    simp only [path, ite_eq_right h]; exact continuous_const
  have eq : path z.val.ht = vector z := by
    ext i
    cases i with
    | none => rfl
    | some i => by_cases h : z.val.ht = 0 <;> simp [path, vector, D, h]
  obtain ⟨a, b, ⟨ha, hb⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((hu.preimage hc).mem_nhds (show z.val.ht ∈ path ⁻¹' U from
      (show path z.val.ht ∈ U from eq.symm ▸ (show vector z ∈ U from hz))))
  have he : ∃ s : Level, (s.val : ℝ) ∈ Ioo a b ∧
      ∃ t, s.val < t ∧ H.normalized.allow t D := by
    rcases z.val.pos.eq_or_lt with h | h
    · obtain ⟨s, hl, ht⟩ := exists_rat_btwn (lt_min (h ▸ hb : 0 < b) zero_lt_one)
      obtain ⟨h₁, h₂⟩ := lt_min_iff.mp ht
      refine ⟨⟨s, by exact_mod_cast hl, by exact_mod_cast h₂.le⟩,
        ⟨ha.trans (h ▸ hl), h₁⟩, s + 1, by simp, ?_⟩
      exact H.normalized.restrict le_rfl (by simp [D, h.symm]) (H.normalized.one _ ⊥)
    obtain ⟨s, hl, ht⟩ := exists_rat_btwn (max_lt ha h)
    obtain ⟨ha', hp⟩ := max_lt_iff.mp hl
    obtain ⟨t, he, ht'⟩ := exists_rat_btwn ht
    have hle : (s : ℝ) ≤ 1 := ht.le.trans z.val.bound
    refine ⟨⟨s, by exact_mod_cast hp, by exact_mod_cast hle⟩, ⟨ha', ht.trans hb⟩, t,
      by exact_mod_cast he, ?_⟩
    rw [show D = z.val.E by simp [D, h.ne']]
    exact z.val.fit _ (hp.trans he) ht'
  obtain ⟨s, hs, t, hst, hd⟩ := he
  let w (i) := decide (i ∈ D)
  have hw : w ∈ cccComplexCarrier (H.normalized.faces s.val) :=
    fun _ h ↦ ⟨t, hst, H.normalized.restrict le_rfl (fun _ hi ↦ of_decide_eq_true (h _ hi)) hd⟩
  refine ⟨s, ⟨w, hw⟩, ?_⟩
  change vector (H.slice s ⟨w, hw⟩) ∈ U
  rw [show vector (H.slice s ⟨w, hw⟩) = path s.val by
    ext i; cases i <;> simp [vector, path, slice, w]]
  exact hsub hs

theorem patch_ccc : TopologicalCcc (Patch (X H.columnSystem)) := by
  intro S ho hd
  have he (s : Level) := count_hits (complex (H := H.normalized) (fun _ _ ↦ H.small)
    s.val).ccc_space (H.slice s) (H.continuous_slice s) ho hd
  apply (countable_iUnion he).mono
  intro V hv
  obtain ⟨s, hs⟩ := H.hit (ho V hv).1 (ho V hv).2
  exact mem_iUnion.mpr ⟨s, hv, hs⟩

end CoverFamilies

/-- An equivalent statement without a game or a W-space hypothesis. -/
theorem patch_iff :
    Sobriety ↔ ∀ (X : Type) [CompleteLattice X] [TopologicalSpace X] [IsScott X univ]
      [LocallyCompactSpace X] [CorsonCompactSpace (Patch X)],
      TopologicalCcc (Patch X) → FirstCountableTopology X := by
  constructor
  · intro h X _ _ _ _ _ _
    have : WSpace X := Patch.wSpace
    have : ScottTopologySpace X := FirstCountableScott.scottTopologySpace
    have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
    exact equivalences.2.1.mp h X
  intro h
  apply equivalences.2.2.2.2.2.2.2.mpr
  rintro ⟨H⟩
  have := Columns.local_compact H.stable
  have := Columns.patch_corson H.stable
  exact Columns.not_first H.columnSystem (h _ H.patch_ccc)

end TopologyByExample.ScottGame
