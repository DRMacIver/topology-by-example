/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Theorems.FanGuessing.Guessing
import TopologyByExample.Theorems.FanGuessing.CountableAntichains

/-!
# Fan guessing implies that there is a Souslin tree

The levels of `TreeLevels`, for guesses which solve the task of `CountableAntichains`, form a normal
binary Souslin tree. So the fan guessing principle fails in every model without Souslin trees.

That the parametrised diamond principle for the uniformity of the ideal of meagre sets implies the
existence of a Souslin tree is a theorem of J. T. Moore, M. Hrušák and M. Džamonja, *Parametrized ◇
principles*, Trans. Amer. Math. Soc. 356 (2004), 2281–2306.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order

namespace TopologyByExample.Capturing

/-- The two orders of type `ω₁` are isomorphic. -/
private theorem exists_orderIso : Nonempty (OmegaOne ≃o OrdinalCombinatorics.OmegaOne) := by
  have h : Ordinal.type (α := OmegaOne) (· < ·) =
      Ordinal.type (α := OrdinalCombinatorics.OmegaOne) (· < ·) := by
    change Ordinal.type (α := (Ordinal.omega 1).ToType) (· < ·) =
      Ordinal.type (α := (Ordinal.omega _).ToType) (· < ·)
    simp [Ordinal.type_toType]
  exact (Ordinal.type_eq.mp h).map OrderIso.ofRelIsoLT

/-- **The fan guessing principle implies that there is a Souslin tree.** -/
theorem FanGuessing.existsBinarySouslinTree (h : FanGuessing) :
    SuslinLine.ExistsBinarySouslinTree := by
  obtain ⟨T, hT⟩ := h treeTask
  obtain ⟨φ⟩ := exists_orderIso
  let pull (t : Lex (OmegaOne → ℤ)) : Seq := fun x ↦ ofLex t (φ.symm x)
  let push (s : Seq) : Lex (OmegaOne → ℤ) := toLex fun a ↦ s (φ a)
  have hpp (s : Seq) : pull (push s) = s := funext fun x ↦ congrArg s (φ.apply_symm_apply x)
  have hval (t : Lex (OmegaOne → ℤ)) (a : OmegaOne) : pull t (φ a) = t a :=
    congrArg (ofLex t) (φ.symm_apply_apply a)
  let N : Set (Lex (OmegaOne → ℤ)) := {t | ∃ α, pull t ∈ tower T α}
  choose l hl using fun t : N ↦ t.property
  let mk (s : Seq) (α : OrdinalCombinatorics.OmegaOne) (hs : s ∈ tower T α) : N :=
    ⟨push s, α, (hpp s).symm ▸ hs⟩
  have hmk {s : Seq} {α : OrdinalCombinatorics.OmegaOne} (hs : s ∈ tower T α) :
      l (mk s α hs) = α := level_unique T (hl (mk s α hs)) ((hpp s).symm ▸ hs)
  let ht (t : N) : OmegaOne := φ.symm (l t)
  have hlt {t : N} {a : OmegaOne} : a < ht t ↔ φ a < l t := φ.lt_symm_apply
  have hcut {s t : N} (hs : l s ≤ l t) (hc : cut (pull t.val) (l s) = pull s.val) :
      SuslinLine.IsPrefix ht s t := by
    refine ⟨φ.symm.monotone hs, fun a ha ↦ ?_⟩
    exact (hval s.val a).symm.trans (((congrFun hc _).symm.trans
      (cut_of_lt (hlt.mp ha))).trans (hval t.val a))
  refine ⟨{
    nodes := N
    nonempty := (tower_spec T (φ ⊥)).2.1.elim fun t ht ↦ ⟨_, (mk t _ ht).property⟩
    height := ht
    binary := fun t a ha ↦ hval t.val a ▸
      (isCofinal_of_mem_tower T (hl t)).binary _ (hlt.mp ha)
    zero := fun t a ha ↦ hval t.val a ▸
      (isCofinal_of_mem_tower T (hl t)).zero _ (φ.symm_apply_le.mp ha)
    initial := fun t a ha ↦ ?_
    split := fun t e he ↦ ?_
    normal := fun t a ha ↦ ?_
    antichains := fun A hA ↦ ?_ }⟩
  · have ha := φ.le_symm_apply.mp ha
    have hmem : cut (pull t.val) (φ a) ∈ tower T (φ a) := by
      rcases ha.lt_or_eq with ha | ha
      · exact (isCofinal_of_mem_tower T (hl t)).cut_mem _ ha
      · rw [ha, (isCofinal_of_mem_tower T (hl t)).cut_self]
        exact hl t
    refine ⟨mk _ _ hmem, ?_, hcut ((hmk hmem).trans_le ha) ?_⟩
    · exact (congrArg φ.symm (hmk hmem)).trans (φ.symm_apply_apply a)
    · rw [hmk hmem]
      exact (hpp _).symm
  · obtain ⟨h₁, h₂⟩ := update_mem T (hl t) he
    refine ⟨mk _ _ h₁, ?_, hcut ((le_succ _).trans_eq (hmk h₁).symm) ?_, ?_⟩
    · exact (congrArg φ.symm (hmk h₁)).trans (φ.symm.map_succ _)
    · exact (congrArg (cut · (l t)) (hpp _)).trans h₂
    · refine (hval _ _).symm.trans ((congrFun (hpp _) _).trans ?_)
      simp only [ht, φ.apply_symm_apply, Function.update_self]
  · have ha := φ.symm_apply_le.mp ha
    obtain ⟨s, hs, hc⟩ := (tower_spec T (φ a)).2.2 _ ha _ (hl t)
    refine ⟨mk s _ hs, ?_, hcut (ha.trans_eq (hmk hs).symm) ?_⟩
    · exact (congrArg φ.symm (hmk hs)).trans (φ.symm_apply_apply a)
    · exact (congrArg (cut · (l t)) (hpp _)).trans hc
  · have hinj : Function.Injective fun t : N ↦ pull t.val := fun s t h ↦
      Subtype.ext (funext fun a ↦ (hval _ a).symm.trans ((congrFun h _).trans (hval _ a)))
    refine (countable_antichain hT (A := (fun t : N ↦ pull t.val) '' A) ?_ ?_).preimage hinj |>.mono
      (subset_preimage_image _ A)
    · rintro _ ⟨t, -, rfl⟩
      exact t.property
    · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht', rfl⟩ hle
      by_contra hne
      obtain ⟨h₁, h₂⟩ := hle.level_le (hl s) (hl t)
      exact hA s hs t ht' (fun h ↦ hne (h ▸ rfl)) (hcut h₁ h₂)

end TopologyByExample.Capturing
