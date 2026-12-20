/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottCompactTests
public import TopologyByExample.Theorems.RadialMore
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Radial closure on a Cantor cube and pseudoradiality of Scott dcpos

A radially closed subset of a Cantor cube containing every finite support
contains every support. Apply this to the preimages in the finite-support
test for Scott openness on d-spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

namespace TopologyByExample

universe u

open ScottCube RadialMore

/-- Radial closure of the finite-support points contains every characteristic point
of a Cantor cube. This makes no pseudoradiality assumption about the cube. -/
theorem ScottCube.bits_mem_of_finite {ι : Type u} {A : Set (ι → Bool)}
    (ha : ChainClosed A) (hf : ∀ F : Finset ι, bits (F : Set ι) ∈ A) (S : Set ι) :
    bits S ∈ A := by
  classical
  suffices h : ∀ κ : Cardinal.{u}, ∀ S : Set ι, #S = κ → bits S ∈ A from h _ S rfl
  intro κ
  induction κ using (wellFounded_lt (α := Cardinal.{u})).induction with
  | h κ ih =>
    intro S he
    subst κ
    rcases S.finite_or_infinite with hs | hs
    · simpa using hf hs.toFinset
    have : Infinite S := hs.to_subtype
    obtain ⟨ord, wf, ho⟩ := exists_ord_eq_type_lt S
    let T (i : S) := (Subtype.val : S → ι) '' Iic i
    have hT (i : S) : bits (T i) ∈ A :=
      ih _ (mk_image_le.trans_lt (mk_Iic_lt i ho (aleph0_le_mk _))) _ rfl
    apply ha.mem hT
    refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
    by_cases hj : j ∈ S
    · filter_upwards [eventually_ge_atTop (⟨j, hj⟩ : S)] with i hi
      exact ((bits_eq_true _ _).mpr hj).trans
        ((bits_eq_true (T i) j).mpr ⟨⟨j, hj⟩, hi, rfl⟩).symm
    · refine Eventually.of_forall fun i ↦ ?_
      have hn : j ∉ T i := by
        rintro ⟨a, _, rfl⟩
        exact hj a.property
      simp [bits, hn, hj]

/-- Scott d-spaces are pseudoradial. -/
theorem pseudoradial_of_scott_dSpace {X : Type*} [TopologicalSpace X]
    [DSpace X] [ScottTopologySpace X] : Pseudo X := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp <|
    isOpen_iff_finite_support.mpr fun ι f hf hx ↦ ?_⟩
  by_contra! hn
  exact hx (bits_mem_of_finite (ha.preimage hf) (by simpa using hn) univ)

end TopologyByExample
