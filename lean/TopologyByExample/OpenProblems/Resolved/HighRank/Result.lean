/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HighRank.Coding
public import TopologyByExample.OpenProblems.Resolved.HighRank.Characters
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer052

/-!
# A countably compact free abelian group above the continuum

The Fraga–Rodrigues construction uses disjoint block labels in each countable
subsystem. By choosing the ultrafilters before the local labels, the same
fusion and extension theorems give a Hausdorff countably compact topology on
the free abelian group of rank `2 ^ 𝔠`. No hypothesis on cardinal arithmetic
is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.HighRank

open scoped Cardinal
open Wallace Wallace.TriangularPreprocess Wallace.FusionSchedule

theorem preprocess (c : Code) (i : Coord) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Prepared (fun n ↦ c.val (φ n) - Finsupp.single i (1 : ℤ)) := by
  let f n := c.val n - Finsupp.single i 1
  have hf : Injective f := fun _ _ h ↦ c.property (sub_left_inj.mp h)
  obtain ⟨φ, hφ, h⟩ := exists_boundedIndependent_subsequence_for_sizes f hf
    blockSize blockSize_pos stageIndependenceBound
  exact ⟨φ, hφ, hf.comp hφ.injective, fun l ↦ (h l).2⟩

/-- The Fraga–Rodrigues separation conditions hold for a generating set
of size `2 ^ 𝔠`. -/
theorem large_package : Nonempty (SeparationPackage Coord) := by
  obtain ⟨e, he⟩ := assign
  obtain ⟨L⟩ := limits_exist blocks embed_codes.some
  choose φ hφ hs using fun c ↦ preprocess c (e c)
  let E : TransfiniteExtension.Data Coord := {
    Code := Code
    codeIndex := e
    prepared := fun c n ↦ c.val (φ c n)
    support_lt := fun c n ↦ he c (φ c n)
    p := L.p }
  choose χ hχ ht using fun x : {x : Word // x ≠ 0} ↦ separate E L rfl hs x.property
  exact ⟨{
    Code := Code
    codeEquiv := Equiv.refl _
    codeIndex := e
    subsequence := φ
    subsequence_strictMono := hφ
    ultrafilter := L.p
    ultrafilter_free := L.free
    character := χ
    character_self_ne_zero := hχ
    character_limit := fun c x ↦ ht x c }⟩

/-- A free abelian group of rank `2 ^ 𝔠` with a Hausdorff countably compact
group topology in which all convergent sequences are eventually constant. -/
theorem large_free_group : FreeAbelianGroupConclusion Coord :=
  large_package.some.freeAbelianGroupConclusion

/-- Tkachenko's question on a free abelian group above the continuum (TBE-OP-1172). -/
theorem high_rank : RecentProgress2.TkachenkoZfcFreeAbelianGroupCardGtCCountablyCompact := by
  obtain ⟨t, _, -, -, hg, ht, hc, -⟩ := large_free_group
  let : TopologicalSpace Word := t
  have : IsTopologicalAddGroup Word := hg
  refine ⟨Coord, Multiplicative Word, inferInstance, inferInstance, freeGen,
    (cantor _).trans_eq coord_size.symm, ?_, inferInstance, ht, hc⟩
  intro H _ f
  exact ⟨freeLift f, freeLift_freeGen f,
    fun _ h ↦ freeHom_ext fun i ↦ (h i).trans (freeLift_freeGen f i).symm⟩

end TopologyByExample.OpenProblems.Resolved.HighRank
