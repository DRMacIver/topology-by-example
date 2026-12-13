/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Marks
public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Limit

/-!
# Intersections of subcontinua in the scheduled tree of pseudo-arcs

An active coordinate determines every earlier coordinate. A subcontinuum
crossing from that active set to its complement must therefore contain
the base point of the corresponding copy of the pseudo-arc.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.RigidPseudoArcTree TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

/-- The copy at the given node in the scheduled tree. -/
abbrev sheet := stagePiece parent_lt base attachment

/-- The points whose branch uses a given coordinate. -/
def active (j : ℕ) := {x : Space | x.val j ≠ base}

theorem isOpen_active (j : ℕ) : IsOpen (active j) :=
  isOpen_ne_fun ((continuous_apply j).comp continuous_subtypeVal) continuous_const

variable {x y z p : Space} {i j : ℕ}

/-- An active coordinate determines the preceding prefix. -/
theorem active_trunc (hx : x.val j ≠ base) : trunc parent_lt j x = sheet j base := by
  rw [← trunc_trunc parent_lt (Nat.le_succ j) x,
    eq_stagePiece_of_active parent_lt (fun n _ ↦ attachment_ne_base n)
      (trunc_mem_finiteStage parent_lt (j + 1) x) (by simpa [trunc] using hx),
    trunc_stagePiece]

theorem active_eq (hx : x.val j ≠ base) (hy : y.val j ≠ base) (hij : i < j) :
    x.val i = y.val i := by
  have he := (active_trunc hx).trans (active_trunc hy).symm
  simpa [trunc, hij] using congrArg (fun z : Space ↦ z.val i) he

/-- The active set has at most one boundary point. -/
theorem active_boundary (hx : x ∈ closure (active j)) (hn : x ∉ active j) :
    x = sheet j base := by
  have he : trunc parent_lt j x = sheet j base := by
    exact closure_minimal (t := {z : Space | trunc parent_lt j z = sheet j base})
      (fun _ h ↦ active_trunc h) (isClosed_eq (continuous_trunc parent_lt j) continuous_const) hx
  refine (trunc_eq_self parent_lt ?_).symm.trans he
  intro m hm
  by_contra hm'
  rcases hm.eq_or_lt with h | h
  · subst m
    exact hn hm'
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hx _ (isOpen_active m) hm'
  exact hn (fun hb ↦ hz' ((active_eq hz hm' h).trans hb))

variable {K L : Set Space}

/-- A connected set crossing the boundary contains the point of attachment. -/
theorem crossing (hK : IsPreconnected K) (hx : x ∈ K) (hy : y ∈ K)
    (hxj : x ∈ active j) (hyj : y ∉ active j) : sheet j base ∈ K := by
  by_contra hn
  apply hyj
  apply hK.subset_left_of_subset_union (isOpen_active j) isClosed_closure.isOpen_compl
    (disjoint_compl_right.mono_left subset_closure) _ ⟨x, hx, hxj⟩ hy
  intro z hz
  by_cases h : z ∈ active j
  · exact Or.inl h
  · exact Or.inr fun hc ↦ hn ((active_boundary hc h) ▸ hz)

/-- The projection of the tree to one pseudo-arc. -/
abbrev coord (i : ℕ) (x : Space) := x.val i

theorem continuous_coord (i : ℕ) : Continuous (coord i) :=
  (continuous_apply i).comp continuous_subtypeVal

/-- A set varies at a coordinate if its corresponding projection is nondegenerate. -/
def Varies (K : Set Space) (i : ℕ) := (coord i '' K).Nontrivial

theorem Varies.of_ne (hx : x ∈ K) (hy : y ∈ K) (hne : x.val i ≠ y.val i) :
    Varies K i := ⟨_, mem_image_of_mem _ hx, _, mem_image_of_mem _ hy, hne⟩

/-- When a subcontinuum varies at a coordinate it contains the copy of every
nonbase value of its projection on that sheet. -/
theorem sheet_mem (hK : IsPreconnected K) (hi : Varies K i)
    {t} (ht : t ∈ coord i '' K) (hne : t ≠ base) : sheet i t ∈ K := by
  classical
  obtain ⟨x, hx, rfl⟩ := ht
  have he : trunc parent_lt (i + 1) x = sheet i (coord i x) := by
    rw [eq_stagePiece_of_active parent_lt (fun n _ ↦ attachment_ne_base n)
      (trunc_mem_finiteStage parent_lt (i + 1) x) (by simpa [trunc, coord] using hne)]
    simp [trunc, sheet, coord]
  rw [← he]
  by_cases h : ∃ j, i < j ∧ x.val j ≠ base
  · let j := Nat.find h
    obtain ⟨hij, hxj⟩ := Nat.find_spec h
    have heq : trunc parent_lt (i + 1) x = trunc parent_lt j x := by
      apply Subtype.ext
      funext n
      by_cases hl : n < i + 1
      · simp [trunc, Nat.lt_succ_iff.mp hl, show n < j from hl.trans_le hij]
      by_cases hr : n < j
      · have hn : x.val n = base := by
          by_contra hne'
          exact Nat.find_min h hr ⟨by omega, hne'⟩
        simp [trunc, Nat.lt_succ_iff.not.mp hl, hr, hn]
      · simp [trunc, Nat.lt_succ_iff.not.mp hl, hr]
    rw [heq, active_trunc hxj]
    obtain ⟨u, ⟨a, ha, rfl⟩, v, ⟨b, hb, rfl⟩, huv⟩ := hi
    by_cases hax : a.val j ≠ base
    · exact crossing hK hx hb hxj fun hbx ↦ huv (active_eq hax hbx hij)
    · exact crossing hK hx ha hxj hax
  · have hs : x ∈ finiteStage (i + 1) := by
      intro n hn
      by_contra hn'
      exact h ⟨n, hn, hn'⟩
    rwa [trunc_eq_self parent_lt hs]

private theorem third_point {A : Set PseudoArcConstruction.Space}
    (ha : IsPreconnected A) (hnt : A.Nontrivial) (a : PseudoArcConstruction.Space) :
    ∃ t ∈ A, t ≠ a ∧ t ≠ base := by
  obtain ⟨x, hx, y, hy, hxy⟩ := hnt
  have hx' : (A ∩ {x}ᶜ).Nonempty := ⟨y, hy, hxy.symm⟩
  have hy' : (A ∩ {y}ᶜ).Nonempty := ⟨x, hx, hxy⟩
  obtain ⟨z, hz, hzx, hzy⟩ := ha _ _ isClosed_singleton.isOpen_compl
    isClosed_singleton.isOpen_compl (by
      intro z _
      by_cases h : z = x
      · exact Or.inr (show z ≠ y by rwa [h])
      · exact Or.inl h) hx' hy'
  change z ≠ x at hzx
  change z ≠ y at hzy
  by_contra! h
  have aux (u) (hu : u ∈ A) : u = a ∨ u = base := or_iff_not_imp_left.mpr (h u hu)
  rcases aux x hx with hc | hc <;> rcases aux y hy with h | h <;>
    rcases aux z hz with h' | h' <;> grind

/-- Two subcontinua meeting only at a point cannot both vary at one
coordinate. Their projections would be nested and lift to a second point. -/
theorem separate_variation (hc : IsCompact K) (hK : IsPreconnected K)
    (hd : IsCompact L) (hL : IsPreconnected L) (hp : p ∈ K) (hp' : p ∈ L)
    (h : ∀ x ∈ K, x ∈ L → x = p) (hk : Varies K i) (hl : Varies L i) : False := by
  have hf := continuous_coord i
  have ha := hK.image _ hf.continuousOn
  have hb := hL.image _ hf.continuousOn
  have hor := PseudoArcConstruction.hasNestedSubcontinua _ _ (hc.image hf) ha (hd.image hf) hb
    ⟨coord i p, mem_image_of_mem _ hp, mem_image_of_mem _ hp'⟩
  have hex : ∃ t ∈ coord i '' K ∩ coord i '' L, t ≠ coord i p ∧ t ≠ base := by
    rcases hor with he | he
    · rw [inter_eq_self_of_subset_left he]
      exact third_point ha hk _
    · rw [inter_eq_self_of_subset_right he]
      exact third_point hb hl _
  obtain ⟨t, ⟨ht, ht'⟩, hne, hb'⟩ := hex
  have he := h _ (sheet_mem hK hk ht hb') (sheet_mem hL hl ht' hb')
  exact hne (by rw [← he]; exact (stagePiece_self parent_lt i t).symm)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917
