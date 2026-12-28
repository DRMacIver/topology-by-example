/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.EssentialSection
import all TopologyByExample.Spaces.RSWPol
import Mathlib.Tactic.Choose

/-!
# An essential section of the Rubin–Schori–Walsh projection

Use the library's compact family of fibers. Each codes a sequence of
disjoint pairs of ambient open sets avoiding opposite faces. For *any*
section, the pairs of faces inherited from the cube form an essential
family. Indeed, open neighborhoods of the faces of the section can
first be extended disjointly, then trimmed by removing the opposite
ambient face. Coding the resulting open sets yields a section point
missing all of them.

The diagonal coding argument below adapts the formalization in
`Spaces/RSWPol` written by Gemini under the direction of David R. MacIver.
We do not need isolated seed points. Our selection of a point per
fiber satisfies the extra Gδ tests required by the marker construction.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.VanMillPol


open RSWPol PolishSpaces

private def parameter (x : XYSet) : CGood := ⟨x.val.2.1, x.property.2.1⟩

private theorem onto : Function.Surjective parameter := by
  intro c
  obtain ⟨x, hx⟩ := nonempty_fiber c.property
  exact ⟨⟨(x, c.val, s₀), rfl, c.property, mem_iInter.mp hx⟩, rfl⟩

private def coord (n : ℕ) (x : XYSet) := x.val.1 n

private theorem cont_coord (n : ℕ) : Continuous (coord n) :=
  (continuous_apply n).comp (continuous_fst.comp continuous_subtypeVal)

private theorem ambient_pairs {S : Set XYSet} (n : ℕ) (L : Set S)
    (hL : IsPartitionBetween L {x | coord n x.val = 0} {x | coord n x.val = 1}) :
    ∃ UV : Set AmbY × Set AmbY, IsOpen UV.1 ∧ IsOpen UV.2 ∧ Disjoint UV.1 UV.2 ∧
      (∀ y ∈ UV.1, y.1 n ≠ 1) ∧ (∀ y ∈ UV.2, y.1 n ≠ 0) ∧
      ∀ x ∉ L, x.val.val ∈ UV.1 ∪ UV.2 := by
  obtain ⟨_, U, V, hu, hv, hd, ha, hb, he⟩ := hL
  let := metrizableSpaceMetric AmbY
  obtain ⟨U', V', hu', hv', hd', heu, hev⟩ := extend_disjoint_open hu hv hd
  obtain ⟨U'', V'', hu'', hv'', hd'', heu', hev'⟩ := extend_disjoint_open hu' hv' hd'
  have hc : Continuous (fun y : AmbY ↦ y.1 n) := (continuous_apply n).comp continuous_fst
  refine ⟨(U'' ∩ {y | y.1 n ≠ 1}, V'' ∩ {y | y.1 n ≠ 0}),
    hu''.inter (isOpen_ne_fun hc continuous_const), hv''.inter (isOpen_ne_fun hc continuous_const),
    hd''.mono inter_subset_left inter_subset_left, fun _ h ↦ h.2, fun _ h ↦ h.2,
    fun x hx ↦ ?_⟩
  rcases (show x ∈ U ∪ V from he.symm.subset hx) with h | h
  · left
    refine ⟨?_, fun h1 ↦ disjoint_left.mp hd h (hb h1)⟩
    rw [← heu, ← heu'] at h
    exact h
  · right
    refine ⟨?_, fun h0 ↦ disjoint_left.mp hd (ha h0) h⟩
    rw [← hev, ← hev'] at h
    exact h

private theorem meets {s : CGood → XYSet} (hi : Function.LeftInverse parameter s)
    (L : ℕ → Set (range s))
    (hl : ∀ n, IsPartitionBetween (L n) {x | coord n x.val = 0} {x | coord n x.val = 1}) :
    ∃ y, ∀ n, y ∈ L n := by
  classical
  choose UV hUo hVo hUV hAU hBV hUVL using fun n ↦ ambient_pairs n _ (hl n)
  let Utilde : ℕ → Set AmbY := fun n ↦ (UV n).1
  let Vtilde : ℕ → Set AmbY := fun n ↦ (UV n).2
  let cstar : CantorCode := fun a ↦
    if a.2.2 then decide (basisW a.2.1 ⊆ Vtilde a.1) else decide (basisW a.2.1 ⊆ Utilde a.1)
  have hsliceU : ∀ n x, x ∈ sliceU cstar n ↔ (x, cstar, s₀) ∈ Utilde n := by
    intro n x
    simp only [sliceU, cstar, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_basisW_subset (hUo n) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hsliceV : ∀ n x, x ∈ sliceV cstar n ↔ (x, cstar, s₀) ∈ Vtilde n := by
    intro n x
    simp only [sliceV, cstar, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_basisW_subset (hVo n) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hcstar : cstar ∈ CGood := by
    intro n
    refine ⟨Set.disjoint_left.2 fun x hxU hxV ↦
      Set.disjoint_left.1 (hUV n) ((hsliceU n x).1 hxU) ((hsliceV n x).1 hxV), ?_, ?_⟩
    · exact disjoint_left.mpr fun x hu hb ↦ hAU n _ ((hsliceU n x).mp hu) hb
    · exact disjoint_left.mpr fun x hv ha ↦ hBV n _ ((hsliceV n x).mp hv) ha
  let c : CGood := ⟨cstar, hcstar⟩
  let y : range s := ⟨s c, mem_range_self c⟩
  let x := (s c).val.1
  have he : (s c).val.2.1 = cstar := congrArg Subtype.val (hi c)
  have hy : y.val.val = (x, cstar, s₀) := Prod.ext rfl (Prod.ext he (s c).property.1)
  refine ⟨y, fun n ↦ ?_⟩
  by_contra h
  have hh := hUVL n y h
  rw [hy] at hh
  have hx : x ∈ sliceL cstar n := by
    rw [← he]
    exact (s c).property.2.2 n
  exact hx (hh.imp ((hsliceU n x).mpr) ((hsliceV n x).mpr))

private theorem essential {s : CGood → XYSet} (hi : Function.LeftInverse parameter s)
    (L : Set XYSet) (hl : IsPartitionBetween L {x | coord 0 x = 0} {x | coord 0 x = 1}) :
    ¬ CountableDimensionalSpace (L ∩ range s : Set XYSet) := by
  intro hc
  let := metrizableSpaceMetric AmbY
  let J := L ∩ range s
  let i : J → range s := Set.inclusion inter_subset_right
  have hi' : IsEmbedding i := IsEmbedding.inclusion _
  let A (n : ℕ) : Set (range s) := {x | coord n x.val = 0}
  let B (n : ℕ) : Set (range s) := {x | coord n x.val = 1}
  have hd (n) : IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n) := by
    have h := (cont_coord n).comp
      (continuous_subtypeVal : Continuous (Subtype.val : range s → XYSet))
    refine ⟨isClosed_eq h continuous_const, isClosed_eq h continuous_const,
      disjoint_left.mpr fun x hx hy ↦ ?_⟩
    exact zero_ne_one ((show coord n x.val = 0 from hx).symm.trans hy)
  obtain ⟨P, hp, hP⟩ := avoid hi' hc (fun n ↦ A (n + 1)) (fun n ↦ B (n + 1))
    (fun n ↦ hd (n + 1))
  let Q : ℕ → Set (range s)
    | 0 => Subtype.val ⁻¹' L
    | n + 1 => P n
  have hq (n) : IsPartitionBetween (Q n) (A n) (B n) := by
    cases n with
    | zero => exact pull_partition continuous_subtypeVal hl
    | succ n => exact hp n
  obtain ⟨x, hx⟩ := meets hi Q hq
  exact disjoint_left.mp hP (mem_iInter.mpr fun n ↦ hx (n + 1))
    ⟨⟨x.val, hx 0, x.property⟩, rfl⟩

/-- Van Mill and Pol's dimension separation, using one section of
the Rubin–Schori–Walsh family. -/
theorem seed : Seed := by
  have : CompactSpace ConvSeq := isCompact_iff_compactSpace.mp isClosed_convSeqSet.isCompact
  have : CompactSpace XYSet := isCompact_iff_compactSpace.mp isClosed_XYSet.isCompact
  have : CompactSpace CGood := isCompact_iff_compactSpace.mp isClosed_CGood.isCompact
  have : PunctiformSpace CGood := totallyDisconnected_punctiform
  have : ZeroDimensionalSpace CGood := sigmaCompact_regular_t1_punctiform_zeroDimensional
  have : CountableDimensionalSpace CGood := zeroDimensional_countableDimensional
  obtain ⟨y, _⟩ := onto ⟨zeroCode, zeroCode_mem_CGood⟩
  have : Nonempty XYSet := ⟨y⟩
  have hp : Continuous parameter :=
    (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)).subtype_mk _
  let R : Set (CGood × XYSet) := {q | parameter q.2 = q.1}
  have hr : IsClosed R := isClosed_eq (hp.comp continuous_snd) continuous_fst
  have hd : domain R = univ := eq_univ_of_forall fun c ↦ onto c
  obtain ⟨s, ht, hs, _⟩ := select hr
  rw [hd] at ht hs
  have hi : Function.LeftInverse parameter s := fun c ↦ hs c trivial
  exact from_section parameter hp s hi ht (coord 0) (cont_coord 0) (essential hi)

end TopologyByExample.OpenProblems.Resolved.VanMillPol
