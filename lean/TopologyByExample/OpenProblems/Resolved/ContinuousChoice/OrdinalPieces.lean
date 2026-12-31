/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Topology.Order.Basic

/-!
# Assembling orders with clopen initial segments

Give each clopen piece ordinal labels. Order the pieces lexicographically,
retaining a singleton at a limit of earlier pieces if the inclusive
initial segment is clopen. The lexicographic labels can be compressed to
ordinals in the universe of the space by taking the order type of each
strict initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ContinuousChoice

open RecentProgress3Part2


variable {X : Type} [TopologicalSpace X]

/-- An ordinal labelling, injective on the given set, whose inclusive initial
segments are clopen in the ambient space. -/
def Good (V : Set X) := ∃ f : X → Ordinal.{0}, InjOn f V ∧
  ∀ x ∈ V, IsClopen {y | y ∈ V ∧ f y ≤ f x}

namespace Good

variable {V A B : Set X}

theorem of_subsingleton (hv : IsClopen V) (hs : V.Subsingleton) : Good V := by
  refine ⟨fun _ => 0, fun _ hx _ hy _ => hs hx hy, fun x _ => ?_⟩
  simpa using hv

theorem empty : Good (∅ : Set X) :=
  of_subsingleton isClopen_empty subsingleton_empty

/-- Compress labels of any well-ordered type. -/
theorem of_label {L : Type*} [LinearOrder L] [WellFoundedLT L] (f : X → L)
    (hi : InjOn f V) (h : ∀ x ∈ V, IsClopen {y | y ∈ V ∧ f y ≤ f x}) : Good V := by
  classical
  let q (x : V) := f x.val
  have hq : Injective q := fun _ _ he => Subtype.ext (hi (Subtype.property _)
    (Subtype.property _) he)
  let _ : LinearOrder V := LinearOrder.lift' q hq
  have : WellFoundedLT V := ⟨(InvImage.wf q wellFounded_lt).apply⟩
  let g (x : X) := if hx : x ∈ V then Ordinal.typein ((· < ·) : V → V → Prop) ⟨x, hx⟩ else 0
  refine ⟨g, ?_, fun x hx => ?_⟩
  · intro x hx y hy he
    simp only [g, hx, hy, ↓reduceDIte, Ordinal.typein_inj] at he
    exact congrArg Subtype.val he
  have e : {y | y ∈ V ∧ g y ≤ g x} = {y | y ∈ V ∧ f y ≤ f x} := by
    ext y
    by_cases hy : y ∈ V
    · simp only [mem_ofPred, g, hx, hy, ↓reduceDIte, true_and, Ordinal.typein_le_typein]
      exact not_lt
    · simp [hy]
  rw [e]
  exact h x hx

/-- Concatenate two disjoint pieces. -/
theorem concat (ha : Good A) (hb : Good B) (hd : Disjoint A B)
    (hc : IsClopen A) : Good (A ∪ B) := by
  classical
  obtain ⟨f, hf, hf'⟩ := ha
  obtain ⟨g, hg, hg'⟩ := hb
  let l (x : X) : ℕ ×ₗ Ordinal.{0} := if x ∈ A then toLex (0, f x) else toLex (1, g x)
  apply of_label l
  · rintro x (hx | hx) y (hy | hy) he
    · exact hf hx hy (by simpa [l, hx, hy, toLex.injective.eq_iff] using he)
    · simp [l, hx, disjoint_right.mp hd hy, toLex.injective.eq_iff] at he
    · simp [l, hy, disjoint_right.mp hd hx, toLex.injective.eq_iff] at he
    · exact hg hx hy (by simpa [l, disjoint_right.mp hd hx, disjoint_right.mp hd hy,
        toLex.injective.eq_iff] using he)
  rintro x (hx | hx)
  · have e : {y | y ∈ A ∪ B ∧ l y ≤ l x} = {y | y ∈ A ∧ f y ≤ f x} := by
      ext y
      by_cases hy : y ∈ A <;> simp [l, hx, hy, Prod.Lex.toLex_le_toLex]
    rw [e]
    exact hf' _ hx
  have e : {y | y ∈ A ∪ B ∧ l y ≤ l x} = A ∪ {y | y ∈ B ∧ g y ≤ g x} := by
    ext y
    by_cases hy : y ∈ A <;>
      simp [l, disjoint_right.mp hd hx, hy, Prod.Lex.toLex_le_toLex]
  rw [e]
  exact hc.union (hg' _ hx)

/-- Concatenate pieces in a well-order, allowing singleton pieces at
limits even if they are not open. -/
theorem assemble {I : Type} [LinearOrder I] [WellFoundedLT I] (l : X → I)
    (hc : ∀ x ∈ V, IsClopen {y | y ∈ V ∧ l y ≤ l x})
    (h : ∀ d, {x | x ∈ V ∧ l x = d}.Subsingleton ∨
      IsClopen {x | x ∈ V ∧ l x < d} ∧ Good {x | x ∈ V ∧ l x = d}) : Good V := by
  classical
  let W (d : I) := {x | x ∈ V ∧ l x = d}
  have piece (d : I) : ∃ f : X → Ordinal.{0}, InjOn f (W d) ∧
      ((W d).Subsingleton ∨ IsClopen {x | x ∈ V ∧ l x < d} ∧
      ∀ x ∈ W d, IsClopen {y | y ∈ W d ∧ f y ≤ f x}) := by
    rcases h d with hs | ⟨hs, f, hi, he⟩
    · exact ⟨fun _ => 0, fun _ hx _ hy _ => hs hx hy, Or.inl hs⟩
    exact ⟨f, hi, Or.inr ⟨hs, he⟩⟩
  choose f hi hf using piece
  let g (x : X) : I ×ₗ Ordinal.{0} := toLex (l x, f (l x) x)
  apply of_label g
  · intro x hx y hy he
    have e := toLex.injective he
    have e' : l x = l y := congrArg Prod.fst e
    have h' : f (l x) x = f (l y) y := congrArg Prod.snd e
    rw [← e'] at h'
    exact hi (l x) ⟨hx, rfl⟩ ⟨hy, e'.symm⟩ h'
  intro x hx
  rcases hf (l x) with hs | ⟨hlo, hpiece⟩
  · have he : {y | y ∈ V ∧ g y ≤ g x} = {y | y ∈ V ∧ l y ≤ l x} := by
      ext y
      refine and_congr_right fun hy => ?_
      by_cases e : l y = l x
      · rw [hs (show y ∈ W (l x) from ⟨hy, e⟩) (show x ∈ W (l x) from ⟨hx, rfl⟩)]
        simp
      · simp [g, Prod.Lex.toLex_lt_toLex, e, le_iff_lt_or_eq]
    rw [he]
    exact hc _ hx
  have he : {y | y ∈ V ∧ g y ≤ g x} =
      {y | y ∈ V ∧ l y < l x} ∪ {y | y ∈ W (l x) ∧ f (l x) y ≤ f (l x) x} := by
    ext y
    by_cases e : l y = l x
    · simp [g, Prod.Lex.toLex_le_toLex, W, e]
    simp [g, Prod.Lex.toLex_le_toLex, W, e]
  rw [he]
  exact hlo.union (hpiece x ⟨hx, rfl⟩)

end Good


/-- On a compact space the ordering supplied by a good labelling induces
the original topology. -/
theorem ordinal_of_good {Y : Type} [t : TopologicalSpace Y] [CompactSpace Y]
    (hg : Good (univ : Set Y)) : IsOrdinalSpace Y := by
  obtain ⟨f, hi, h⟩ := hg
  let o : LinearOrder Y := LinearOrder.lift' f (injOn_univ.mp hi)
  have hw : WellFoundedLT Y := ⟨(InvImage.wf f wellFounded_lt).apply⟩
  have hc (y : Y) : IsClopen (Iic y) := by
    change IsClopen {z | f z ≤ f y}
    simpa using h y (mem_univ _)
  have hle : t ≤ (Preorder.topology Y) := by
    apply le_generateFrom
    rintro _ ⟨a, rfl | rfl⟩
    · rw [← compl_Iic]
      exact (hc a).1.isOpen_compl
    · apply isOpen_iff_mem_nhds.mpr
      intro x hx
      exact mem_of_superset ((hc x).2.mem_nhds self_mem_Iic)
        (fun y he => (show y ≤ x from he).trans_lt (show x < a from hx))
  have hu : @T2Space Y (Preorder.topology Y) := by
    let _ := (Preorder.topology Y)
    have : OrderTopology Y := ⟨rfl⟩
    infer_instance
  have hmap : @IsClosedMap Y Y t (Preorder.topology Y) id :=
    @Continuous.isClosedMap Y Y t (Preorder.topology Y) _ hu _ (continuous_id_iff_le.mpr hle)
  refine ⟨o, hw, ⟨le_antisymm hle ?_⟩⟩
  intro U hU
  have hd : IsClosed[(Preorder.topology Y)] Uᶜ := by
    simpa using hmap Uᶜ hU.isClosed_compl
  exact (@isClosed_compl_iff Y (Preorder.topology Y) U).mp hd

end TopologyByExample.OpenProblems.Resolved.ContinuousChoice
