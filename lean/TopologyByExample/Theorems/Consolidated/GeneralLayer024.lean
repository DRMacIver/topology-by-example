/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.LinearAlgebra.Matrix.Permutation
public import TopologyByExample.Theorems.Consolidated.GeneralLayer022
public import TopologyByExample.Theorems.Consolidated.GeneralLayer023
import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer024`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Shani/Analytic.lean
section _Consolidated_001

/-!
# Shani's two-column coloring of the countable ordinals

This formalizes Theorem 14 of Assaf Shani, *On Moore's partition*. A color records which
semicircle contains the sum of a row angle multiplied by its oscillation and a column angle.
Two distinct column indices give a difference of angles outside the 2-torsion subgroup,
even when a row index coincides with one of them. This lets each row realize all four pairs
of colors. A compactness argument makes a finite Kronecker bound persist on a neighborhood
of the row angles. Countable bases provide the tags required by the oscillation theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OpenProblems.Solutions.ShaniAnalytic

/-- The additive circle of circumference one. -/
abbrev C := UnitAddCircle

/-- The upper semicircle has color true. Its left endpoint belongs to it. -/
noncomputable def bit (x : C) : Bool := decide (1 / 2 ≤ (AddCircle.equivIco (1 : ℝ) 0 x).val)

/-- The open semicircle on which the indicated bit is constant. -/
noncomputable def arc (b : Bool) : Set C :=
  ((↑) : ℝ → C) '' (if b then Ioo (1 / 2) 1 else Ioo 0 (1 / 2))

/-- Each prescribed bit has an open set of witnesses. -/
theorem arc_open (b : Bool) : IsOpen (arc b) := by
  apply QuotientAddGroup.isOpenMap_coe
  cases b <;> exact isOpen_Ioo

/-- Every point of the open semicircle has its prescribed color. -/
theorem bit_of_arc {b : Bool} {x : C} (h : x ∈ arc b) : bit x = b := by
  obtain ⟨t, ht, rfl⟩ := h
  have hI : t ∈ Ico 0 (0 + 1 : ℝ) := by
    cases b <;> simp at ht <;> constructor <;> linarith [ht.1, ht.2]
  rw [bit, AddCircle.equivIco_coe_eq hI]
  cases b <;> simp at ht ⊢ <;> linarith [ht.1, ht.2]

private theorem hit_pos (t : ℝ) (ht : 0 < t) (ht' : t < 1 / 2) (a b : Bool) :
    ∃ x : C, x ∈ arc a ∧ x + (t : C) ∈ arc b := by
  cases a <;> cases b
  · let x : ℝ := (1 / 2 - t) / 2
    refine ⟨(x : C), ⟨x, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, rfl⟩,
      x + t, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, AddCircle.coe_add ..⟩
  · let x : ℝ := 1 / 2 - t / 2
    refine ⟨(x : C), ⟨x, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, rfl⟩,
      x + t, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, AddCircle.coe_add ..⟩
  · let x : ℝ := 1 - t / 2
    refine ⟨(x : C), ⟨x, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, rfl⟩,
      x + t - 1, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, ?_⟩
    rw [AddCircle.coe_sub, AddCircle.coe_add, AddCircle.coe_period, sub_zero]
  · let x : ℝ := 1 / 2 + (1 / 2 - t) / 2
    refine ⟨(x : C), ⟨x, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, rfl⟩,
      x + t, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, AddCircle.coe_add ..⟩

/-- Any two prescribed open semicircles can be hit at the specified relative shift,
provided doubling the shift is nonzero. -/
theorem hit_arcs (z : C) (hz : (2 : ℕ) • z ≠ 0) (a b : Bool) :
    ∃ x : C, x ∈ arc a ∧ x + z ∈ arc b := by
  let t : ℝ := AddCircle.equivIco (1 : ℝ) 0 z
  have hc : (t : C) = z := AddCircle.coe_equivIco
  have ht := (AddCircle.equivIco (1 : ℝ) 0 z).property
  change 0 ≤ t ∧ t < 0 + 1 at ht
  have hne : t ≠ 0 := by
    intro h
    apply hz
    rw [← hc, h]
    simp only [QuotientAddGroup.mk_zero, nsmul_zero]
  have hh : t ≠ 1 / 2 := by
    intro h
    apply hz
    rw [← hc, ← AddCircle.coe_nsmul, h, nsmul_eq_mul]
    norm_num
  rcases lt_or_gt_of_ne hh with h | h
  · exact hc ▸ hit_pos t (lt_of_le_of_ne ht.1 hne.symm) h a b
  · obtain ⟨u, hu, hv⟩ := hit_pos (1 - t) (by linarith [ht.2]) (by linarith) b a
    refine ⟨_, hv, ?_⟩
    rwa [← hc, add_assoc, ← AddCircle.coe_add, sub_add_cancel, AddCircle.coe_period,
      add_zero]

private theorem offset_disjoint {ι : Type*} {z : ι → C} (hz : LinearIndependent ℤ z)
    {a u v : ι} (hau : a ≠ u) (hav : a ≠ v) (huv : u ≠ v) (d e : ℕ) :
    (2 : ℕ) • (e • z a + z v - (d • z a + z u)) ≠ 0 := by
  let t : Fin 3 → ι := ![a, u, v]
  have ht : Function.Injective t := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all [t]
  have hz' := hz.comp t ht
  let coeff : Fin 3 → ℤ := ![2 * (e - d), -2, 2]
  intro h
  have hs : ∑ i : Fin 3, coeff i • (z ∘ t) i = 0 := by
    simp only [Fin.sum_univ_three, coeff, t, Matrix.cons_val_zero,
      Matrix.cons_val_one, Function.comp_apply]
    push_cast
    simp only [two_mul, add_zsmul, sub_zsmul, natCast_zsmul, neg_zsmul]
    simp only [two_nsmul] at h
    abel_nf at h ⊢
    simpa only [add_comm, add_left_comm, add_assoc] using h
  have hx := Fintype.linearIndependent_iff.mp hz' coeff hs 2
  norm_num [coeff] at hx

private theorem two_relation {ι : Type*} {z : ι → C} (hz : LinearIndependent ℤ z)
    {u v : ι} (huv : u ≠ v) (x y : ℤ) (h : x • z u + y • z v = 0) : x = 0 ∧ y = 0 := by
  let t : Fin 2 → ι := ![u, v]
  have ht : Function.Injective t := by intro i j hij; fin_cases i <;> fin_cases j <;> simp_all [t]
  have he := Fintype.linearIndependent_iff.mp (hz.comp t ht) ![x, y] (by
    simpa [Fin.sum_univ_two, t] using h)
  exact ⟨he 0, he 1⟩

/-- The offset between the two columns is not killed by doubling.
Only the two column indices must differ. -/
theorem offset_not_twoTorsion {ι : Type*} {z : ι → C} (hz : LinearIndependent ℤ z)
    {a u v : ι} (huv : u ≠ v) (d e : ℕ) :
    (2 : ℕ) • (e • z a + z v - (d • z a + z u)) ≠ 0 := by
  by_cases hau : a = u
  · subst a
    intro h
    have hh := two_relation hz huv (2 * ((e : ℤ) - d - 1)) 2 (by
      simp only [two_mul, add_zsmul, sub_zsmul, one_zsmul, natCast_zsmul]
      simp only [two_nsmul] at h
      abel_nf at h ⊢
      simpa only [add_comm, add_left_comm, add_assoc] using h)
    norm_num at hh
  by_cases hav : a = v
  · subst a
    intro h
    have hh := two_relation hz huv (-2) (2 * ((e : ℤ) - d + 1)) (by
      simp only [two_mul, add_zsmul, sub_zsmul, one_zsmul, natCast_zsmul]
      simp only [two_nsmul] at h
      abel_nf at h ⊢
      simpa only [add_comm, add_left_comm, add_assoc] using h)
    norm_num at hh
  exact offset_disjoint hz hau hav huv d e

private theorem row_hit {ι : Type*} {z : ι → C} (hz : LinearIndependent ℤ z) {l : ℕ}
    (hl : l ≤ 2) (a : ι) (b : Fin l → ι) (hb : Function.Injective b)
    (D : Fin l → ℕ) (φ : Fin l → Bool) :
    ∃ x : C, ∀ j, x + (D j • z a + z (b j)) ∈ arc (φ j) := by
  interval_cases l
  · exact ⟨0, fun j => Fin.elim0 j⟩
  · obtain ⟨x, hx, _⟩ := hit_pos (1 / 4) (by norm_num) (by norm_num) (φ 0) false
    exact ⟨x - (D 0 • z a + z (b 0)), fun j => by fin_cases j; simpa using hx⟩
  · let v (j : Fin 2) := D j • z a + z (b j)
    have hne : (2 : ℕ) • (v 1 - v 0) ≠ 0 :=
      offset_not_twoTorsion hz (hb.ne (by decide)) _ _
    obtain ⟨y, hy0, hy1⟩ := hit_arcs (v 1 - v 0) hne (φ 0) (φ 1)
    refine ⟨y - v 0, fun j => ?_⟩
    change y - v 0 + v j ∈ arc (φ j)
    fin_cases j
    · simpa only [Fin.zero_eta, Fin.isValue, sub_add_cancel] using hy0
    · change y - v 0 + v 1 ∈ arc (φ 1)
      rwa [show y - v 0 + v 1 = y + (v 1 - v 0) by abel]

/-- The torus of row or column angles of a finite tuple. -/
abbrev Torus (k : ℕ) := Fin k → C

/-- The uniform orbit length for hitting an open target can be chosen on a neighborhood
of the independent row angles. -/
theorem stable_kronecker {k : ℕ} {z : Torus k} (hz : LinearIndependent ℤ z)
    {U : Set (Torus k)} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ (N : ℕ) (V : Set (Torus k)), IsOpen V ∧ z ∈ V ∧
      ∀ w ∈ V, ∀ u : Torus k, ∃ m ≤ N, u + m • w ∈ U := by
  obtain ⟨N, hN⟩ := uniformKronecker k z hz U ho hne
  let W : Set (Torus k × Torus k) :=
    ⋃ m : Fin (N + 1), {q | q.2 + (m : ℕ) • q.1 ∈ U}
  have hW : IsOpen W := isOpen_iUnion fun m => ho.preimage
    (continuous_snd.add (continuous_fst.const_smul (m : ℕ)))
  have hc : ({z} : Set _) ×ˢ (univ : Set (Torus k)) ⊆ W := by
    intro ⟨w, u⟩ h
    obtain ⟨m, hm, hu⟩ := hN u
    have hw : w = z := h.1
    subst w
    exact mem_iUnion.mpr ⟨⟨m, Nat.lt_succ_of_le hm⟩, hu⟩
  obtain ⟨V, B, hV, _, hzV, hB, hVB⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hW hc
  refine ⟨N, V, hV, hzV (mem_singleton _), fun w hw u => ?_⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp (hVB (show (w, u) ∈ V ×ˢ B from ⟨hw, hB trivial⟩))
  exact ⟨m, Nat.le_of_lt_succ m.isLt, hm⟩

/-- Open coordinate conditions on the shifted angles persist on a product of
neighborhoods of the three input tuples. -/
theorem pattern_boxes {k l : ℕ} (D : Fin k → Fin l → ℕ) (φ : Fin k → Fin l → Bool)
    {r : Torus k} {s : Torus l} (v : Torus k)
    (hv : ∀ i j, v i + (D i j • r i + s j) ∈ arc (φ i j)) :
    ∃ (U V : Set (Torus k)) (W : Set (Torus l)), IsOpen U ∧ v ∈ U ∧
      IsOpen V ∧ r ∈ V ∧ IsOpen W ∧ s ∈ W ∧
      ∀ u ∈ U, ∀ r' ∈ V, ∀ s' ∈ W, ∀ i j, u i + (D i j • r' i + s' j) ∈ arc (φ i j) := by
  let F : Set (Torus k × (Torus k × Torus l)) :=
    ⋂ i, ⋂ j, {q | q.1 i + (D i j • q.2.1 i + q.2.2 j) ∈ arc (φ i j)}
  have hF : IsOpen F := isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun j =>
    (arc_open _).preimage (by fun_prop)
  have hx : (v, (r, s)) ∈ F := mem_iInter.mpr fun i => mem_iInter.mpr (hv i)
  obtain ⟨U, B, hU, hvU, hB, hrs, hUB⟩ := mem_nhds_prod_iff'.mp (hF.mem_nhds hx)
  obtain ⟨V, W, hV, hr, hW, hs, hVW⟩ := mem_nhds_prod_iff'.mp (hB.mem_nhds hrs)
  refine ⟨U, V, W, hU, hvU, hV, hr, hW, hs, fun u hu v' hv' w' hw' i j => ?_⟩
  exact mem_iInter.mp (mem_iInter.mp (hUB (show (u, v', w') ∈ U ×ˢ B from
     ⟨hu, hVW ⟨hv', hw'⟩⟩)) i) j

open TopologyByExample.OpenProblems.Solutions.Shani

/-- Shani’s coloring of increasing pairs, extended to all ordered pairs. -/
noncomputable def coloring (z : Ω → C) (O : Ω → Ω → ℕ) (a b : Ω) :=
  bit (O a b • z a + z b)

/-- The simultaneous oscillation and Kronecker theorems realize each prescribed
pattern on a rectangle with at most two columns. -/
theorem realize {k l : ℕ} (hl : l ≤ 2) {z : Ω → C} (hz : LinearIndependent ℤ z)
    (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (A : Set (Tup k)) (B : Set (Tup l)) (hA : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i)
    (hB : ∀ γ, ∃ b ∈ B, ∀ j, γ < b j) (hinA : ∀ a ∈ A, Function.Injective a)
    (hinB : ∀ b ∈ B, Function.Injective b) (φ : Fin k → Fin l → Bool) :
    ∃ a ∈ A, ∃ b ∈ B, (∀ i j, a i < b j) ∧ ∀ i j, coloring z (osc e L) (a i) (b j) = φ i j := by
  classical
  obtain ⟨ba, hba⟩ := TopologicalSpace.exists_seq_basis (Torus k)
  obtain ⟨bb, hbb⟩ := TopologicalSpace.exists_seq_basis (Torus l)
  let u (s : ℕ) (a : Tup k) : ℕ := if z ∘ a ∈ ba s.unpair.1 then 1 else 0
  let v (s : ℕ) (b : Tup l) : ℕ := if z ∘ b ∈ bb s.unpair.2 then 1 else 0
  obtain ⟨a₀, ha₀, b₀, hb₀, D, h⟩ := tagged e L A B he hL
    (fun γ => by obtain ⟨a, ha, hw⟩ := hA γ; exact ⟨a, ha, fun i => (hw i).le⟩)
    (fun γ => by obtain ⟨b, hb, hw⟩ := hB γ; exact ⟨b, hb, fun i => (hw i).le⟩) u v
  choose y hy using fun i => row_hit hz hl (a₀ i) b₀ (hinB b₀ hb₀) (D i) (φ i)
  obtain ⟨U, V, W, hU, hyU, hV, haV, hW, hbW, hbox⟩ :=
    pattern_boxes (r := z ∘ a₀) (s := z ∘ b₀) D φ y hy
  obtain ⟨N, K, hK, haK, hstep⟩ := stable_kronecker (hz.comp a₀ (hinA a₀ ha₀)) hU ⟨y, hyU⟩
  obtain ⟨_, ⟨iₐ, rfl⟩, ha₁, ha₂⟩ := hba.exists_subset_of_mem_open
    (show z ∘ a₀ ∈ V ∩ K from ⟨haV, haK⟩) (hV.inter hK)
  obtain ⟨_, ⟨iᵦ, rfl⟩, hb₁, hb₂⟩ := hbb.exists_subset_of_mem_open hbW hW
  obtain ⟨a, ha, b, hb, uta, vtb, hab, t, ht⟩ := h (Nat.pair iₐ iᵦ) N
  have ha' : z ∘ a ∈ ba iₐ := by simpa [u, Nat.unpair_pair, ha₁] using uta
  have hb' (m) : z ∘ b m ∈ bb iᵦ := by simpa [v, Nat.unpair_pair, hb₁] using vtb m
  let st : Torus k := fun i => t i • z (a i)
  obtain ⟨m, hm, hms⟩ := hstep _ (ha₂ ha').2 st
  let jₘ : Fin (N + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  refine ⟨a, ha, b jₘ, hb _, fun i j => hab i jₘ j, fun i j => bit_of_arc ?_⟩
  have hhit := hbox _ hms _ (ha₂ ha').1 _ (hb₂ (hb' jₘ)) i j
  change _ ∈ arc (φ i j)
  rw [ht i jₘ j, add_nsmul, add_nsmul]
  change t i • z (a i) + D i j • z (a i) + m • z (a i) + z (b jₘ j) ∈ _
  simpa only [add_comm, Pi.add_apply, Pi.smul_apply, Function.comp_apply, add_left_comm,
      add_assoc] using hhit

/-- Shani’s coloring realizes every Boolean pattern with at most two columns. -/
theorem exists_rectangles :
    ∃ c : Ω → Ω → Bool, ∀ (k l : ℕ), l ≤ 2 →
      ∀ (A : Set (Tup k)) (B : Set (Tup l)),
      (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
      (∀ a ∈ A, Function.Injective a) → (∀ b ∈ B, Function.Injective b) →
      ∀ φ : Fin k → Fin l → Bool, ∃ a ∈ A, ∃ b ∈ B,
        (∀ i j, a i < b j) ∧ ∀ i j, c (a i) (b j) = φ i j := by
  obtain ⟨z, hz⟩ := exists_linearIndependent_omegaOne
  exact ⟨_, fun _ _ hl => realize hl hz _ _ coherentFTO_coherentSeq lowerTraceAxioms⟩

end TopologyByExample.OpenProblems.Solutions.ShaniAnalytic

end

end _Consolidated_001

-- Source: TbeOp0163/Detect.lean
section _Consolidated_002

/-!
# Free groups are maximally almost periodic

Every nontrivial element of a free group acts nontrivially in some finite permutation
representation (`exists_perm_ne_one`), hence in some finite-dimensional unitary representation
(`exists_unitary_ne_one`). For a reduced word `x₀ x₁ ⋯ x_{r-1}` we let the letters act on the
points `0, …, r` so that `x_i` sends `i + 1` to `i`; reducedness says that these partial maps are
injective, and we extend them to permutations. The word then sends `r` to `0`. This is the
classical proof that free groups are residually finite.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open FreeGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0163

variable (L : List (Fin 2 × Bool))

/-- In a reduced word no letter is followed by its inverse. -/
theorem no_cancel (hL : IsReduced L) {p : ℕ} {s : Fin 2} {b : Bool} (h1 : L[p]? = some (s, b))
    (h2 : L[p + 1]? = some (s, !b)) : False := by
  obtain ⟨hp1, e1⟩ := List.getElem?_eq_some_iff.1 h1
  obtain ⟨hp2, e2⟩ := List.getElem?_eq_some_iff.1 h2
  have := List.IsChain.getElem hL p hp2
  rw [e1, e2] at this
  cases b <;> simp at this

/-- The letter `(s, true)` sits just below the point `p` (so `s` moves `p` down). -/
def Fwd (s : Fin 2) (p : ℕ) : Prop := 1 ≤ p ∧ L[p - 1]? = some (s, true)

/-- The letter `(s, false)` sits just above the point `p` (so `s` moves `p` up). -/
def Bwd (s : Fin 2) (p : ℕ) : Prop := L[p]? = some (s, false)

/-- `Fwd` is decidable. -/
instance (s : Fin 2) (p : ℕ) : Decidable (Fwd L s p) := by unfold Fwd; infer_instance

/-- A point moved up lies below the end of the word. -/
theorem lt_of_bwd {s : Fin 2} {p : ℕ} (h : Bwd L s p) : p < L.length :=
  (List.getElem?_eq_some_iff.1 h).1

/-- The partial map by which `s` acts on the points `0, …, r`. -/
def stepFun (s : Fin 2) (p : {p : Fin (L.length + 1) // Fwd L s p ∨ Bwd L s p}) :
    Fin (L.length + 1) :=
  if h : Fwd L s p.val then ⟨p.val.val - 1, by omega⟩
  else ⟨p.val.val + 1, by have := lt_of_bwd L (p.property.resolve_left h); omega⟩

/-- The partial maps are injective, because the word is reduced. -/
theorem stepFun_injective (hL : IsReduced L) (s : Fin 2) : Function.Injective (stepFun L s) := by
  rintro ⟨p, hp⟩ ⟨p', hp'⟩ heq
  apply Subtype.ext
  apply Fin.ext
  change (p : ℕ) = p'
  simp only [stepFun] at heq
  split_ifs at heq with h1 h2 h2
  · have := h1.1; have := h2.1
    have e : (p : ℕ) - 1 = (p' : ℕ) - 1 := by simpa only [Fin.ext_iff] using heq
    omega
  · have hb := hp'.resolve_left h2
    have e : (p : ℕ) - 1 = (p' : ℕ) + 1 := by simpa only [Nat.pred_eq_succ_iff,
        Fin.ext_iff] using heq
    have h1' := h1.2
    rw [e] at h1'
    exact (no_cancel L hL (b := false) hb h1').elim
  · have hb := hp.resolve_left h1
    have e : (p' : ℕ) - 1 = (p : ℕ) + 1 := by simpa only [Nat.pred_eq_succ_iff,
        Fin.ext_iff] using heq.symm
    have h2' := h2.2
    rw [e] at h2'
    exact (no_cancel L hL (b := false) hb h2').elim
  · have e : (p : ℕ) + 1 = (p' : ℕ) + 1 := by simpa only [Nat.add_right_cancel_iff,
      Fin.ext_iff] using heq
    omega

/-- The permutation by which the generator `s` acts. -/
noncomputable def stepPerm (hL : IsReduced L) (s : Fin 2) : Equiv.Perm (Fin (L.length + 1)) := by
  classical
  exact (Equiv.ofInjective _ (stepFun_injective L hL s)).extendSubtype

/-- `s` moves `p` down when `(s, true)` sits just below `p`. -/
theorem stepPerm_of_fwd (hL : IsReduced L) {s : Fin 2} {p : Fin (L.length + 1)} (h : Fwd L s p) :
    stepPerm L hL s p = ⟨p.val - 1, by omega⟩ := by
  classical
  unfold stepPerm
  refine (Equiv.extendSubtype_apply_of_mem _ p (Or.inl h)).trans ?_
  simp only [Equiv.ofInjective_apply, stepFun, h, ↓reduceDIte]

/-- `s` moves `p` up when `(s, false)` sits just above `p`. -/
theorem stepPerm_of_bwd (hL : IsReduced L) {s : Fin 2} {p : Fin (L.length + 1)} (h : Bwd L s p) :
    stepPerm L hL s p = ⟨p.val + 1, by have := lt_of_bwd L h; omega⟩ := by
  classical
  have hf : ¬ Fwd L s p := by
    rintro ⟨h1, h2⟩
    have e : p.val - 1 + 1 = p.val := by omega
    exact no_cancel L hL (b := true) h2 (by rw [e]; exact h)
  unfold stepPerm
  refine (Equiv.extendSubtype_apply_of_mem _ p (Or.inr h)).trans ?_
  simp only [Equiv.ofInjective_apply, stepFun, hf, ↓reduceDIte]

/-- The action of `F(α)` on the points `0, …, r` determined by the reduced word `L`. -/
noncomputable def wordAction (hL : IsReduced L) :
    FreeGroup (Fin 2) →* Equiv.Perm (Fin (L.length + 1)) :=
  FreeGroup.lift (stepPerm L hL)

/-- The element of a word with a first letter. -/
theorem mk_cons (x : Fin 2 × Bool) (l : List (Fin 2 × Bool)) :
    mk (x :: l) = (if x.2 then of x.1 else (of x.1)⁻¹) * mk l := by
  rcases x with ⟨s, b⟩
  rw [show (s, b) :: l = [(s, b)] ++ l from rfl, ← mul_mk]
  cases b
  · simp only [mul_mk, List.cons_append, List.nil_append, Bool.false_eq_true, ↓reduceIte, of,
      inv_mk, invRev, List.map_cons, Bool.not_true, List.map_nil, List.reverse_cons,
      List.reverse_nil]
  · simp only [mul_mk, List.cons_append, List.nil_append, ↓reduceIte, of]

/-- The suffix of `L` from position `i` sends the last point `r` to `i`. -/
theorem wordAction_drop (hL : IsReduced L) : ∀ j i (h : i + j = L.length),
    wordAction L hL (mk (L.drop i)) (Fin.last _) = ⟨i, by omega⟩
  | 0, i, h => by
    have : L.drop i = [] := List.drop_eq_nil_of_le (by omega)
    rw [this, ← one_eq_mk, _root_.map_one, Equiv.Perm.one_apply]
    ext; simp; omega
  | j + 1, i, h => by
    have hi : i < L.length := by omega
    rw [List.drop_eq_getElem_cons hi, mk_cons, _root_.map_mul, Equiv.Perm.mul_apply,
      wordAction_drop hL j (i + 1) (by omega)]
    have hx : L[i]? = some L[i] := List.getElem?_eq_getElem hi
    generalize L[i] = x at hx ⊢
    rcases x with ⟨s, b⟩
    cases b
    · simp only [Bool.false_eq_true, ↓reduceIte, _root_.map_inv, wordAction,
        FreeGroup.lift_apply_of]
      rw [Equiv.Perm.inv_eq_iff_eq, stepPerm_of_bwd L hL (p := ⟨i, by omega⟩) hx]
    · simp only [↓reduceIte, wordAction, FreeGroup.lift_apply_of]
      rw [stepPerm_of_fwd L hL (p := ⟨i + 1, by omega⟩) ⟨by simp, by simpa using hx⟩]
      simp only [add_tsub_cancel_right]

/-- A nonempty reduced word acts nontrivially. -/
theorem wordAction_ne_one (hL : IsReduced L) (hne : L ≠ []) : wordAction L hL (mk L) ≠ 1 := by
  intro h
  have := wordAction_drop L hL L.length 0 (by simp)
  rw [List.drop_zero, h, Equiv.Perm.one_apply] at this
  have := congrArg Fin.val this
  simp only [Fin.val_last] at this
  exact hne (List.length_eq_zero_iff.1 this)

/-- Every nontrivial element of `F₂` acts nontrivially in a finite permutation representation. -/
theorem exists_perm_ne_one {g : FreeGroup (Fin 2)} (hg : g ≠ 1) :
    ∃ d, ∃ ρ : FreeGroup (Fin 2) →* Equiv.Perm (Fin d), ρ g ≠ 1 := by
  refine ⟨_, wordAction g.toWord isReduced_toWord, ?_⟩
  have := wordAction_ne_one g.toWord isReduced_toWord (by rwa [Ne, toWord_eq_nil_iff])
  rwa [mk_toWord] at this

/-- Permutation matrices as unitary matrices. -/
noncomputable def permUnitary (d : ℕ) : Equiv.Perm (Fin d) →* Matrix.unitaryGroup (Fin d) ℂ where
  toFun σ := ⟨Matrix.permMatrixHom σ, by
    rw [Matrix.mem_unitaryGroup_iff, Matrix.star_eq_conjTranspose, Matrix.permMatrixHom_apply,
      Matrix.conjTranspose_permMatrix, ← Matrix.permMatrix_mul, inv_inv, mul_inv_cancel,
      Matrix.permMatrix_one]⟩
  map_one' := Subtype.ext (_root_.map_one Matrix.permMatrixHom)
  map_mul' σ τ := Subtype.ext (_root_.map_mul Matrix.permMatrixHom σ τ)

/-- The matrix of `permUnitary d σ`. -/
theorem permUnitary_apply {d : ℕ} (σ : Equiv.Perm (Fin d)) :
    ((permUnitary d σ : Matrix.unitaryGroup (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ) =
      (σ⁻¹).permMatrix ℂ := by
  simp only [permUnitary, Matrix.permMatrixHom_apply, MonoidHom.coe_mk, OneHom.coe_mk]

/-- `permUnitary` is injective. -/
theorem permUnitary_ne_one {d : ℕ} {σ : Equiv.Perm (Fin d)} (hσ : σ ≠ 1) :
    permUnitary d σ ≠ 1 := by
  intro h
  apply hσ
  have h1 : ((permUnitary d σ : Matrix.unitaryGroup (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ) = 1 := by
    rw [h]; rfl
  rw [permUnitary_apply] at h1
  rw [← Matrix.permMatrix_one (n := Fin d) (R := ℂ)] at h1
  have h2 := PEquiv.toMatrix_injective h1
  have h3 : σ⁻¹ = 1 := by
    refine Equiv.ext fun x => ?_
    have := congrArg (fun f => f x) h2
    simpa only [Equiv.Perm.coe_inv, Equiv.Perm.coe_one, id_eq, Equiv.toPEquiv_apply,
        Option.some.injEq] using this
  simpa only [inv_eq_one] using h3

/-- **`F₂` is maximally almost periodic.** Every nontrivial element acts nontrivially in some
finite-dimensional unitary representation. -/
theorem exists_unitary_ne_one {g : FreeGroup (Fin 2)} (hg : g ≠ 1) :
    ∃ d, ∃ ρ : FreeGroup (Fin 2) →* Matrix.unitaryGroup (Fin d) ℂ, ρ g ≠ 1 := by
  obtain ⟨d, ρ, hρ⟩ := exists_perm_ne_one hg
  exact ⟨d, (permUnitary d).comp ρ, permUnitary_ne_one hρ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0163

end

end _Consolidated_002

-- Source: TbeOp0328/Topology.lean
section _Consolidated_003

/-!
# The topology of the field `K`

`K` carries the topology induced by the ring embedding `e : K → ℝ × ℂ` of
`TopologyByExample.OpenProblems.Solutions.TbeOp0328.Construction`. This file proves that `K` is
a Hausdorff field with continuous addition, negation and multiplication and with inversion
continuous away from `0`; that it is totally disconnected (the real coordinate is injective and
its image misses the dense set `c₀ + ℚ`); and that it is not zero-dimensional (no clopen
neighbourhood of `0` lies inside the preimage of the unit ball, because `e (K)` meets the boundary
of every open `V ∋ 0` inside the unit ball and `ℝ × ℂ` is completely normal).

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; the separation step via complete normality of
`ℝ × ℂ` (instead of explicit distance functions) is the agents' simplification. Not claimed as new;
not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

/-- The topology on `K` induced by `e`. -/
noncomputable instance : TopologicalSpace K := TopologicalSpace.induced e inferInstance

/-- The topology of `K` is induced by `e`. -/
theorem isInducing_e : IsInducing e := ⟨rfl⟩

/-- The embedding `e` is continuous. -/
theorem continuous_e : Continuous e := isInducing_e.continuous

/-- The real embedding `σ` is continuous. -/
theorem continuous_σ : Continuous σ := continuous_fst.comp continuous_e

/-- The complex embedding `τ` is continuous. -/
theorem continuous_τ : Continuous τ := continuous_snd.comp continuous_e

/-- The embedding `e` is injective. -/
theorem e_injective : Function.Injective e := fun _ _ h => σ.injective (congrArg Prod.fst h)

instance : T2Space K := (IsEmbedding.mk isInducing_e e_injective).t2Space

/-- Addition on `K` is continuous. -/
theorem continuous_add_K : Continuous (fun p : K × K => p.1 + p.2) := by
  rw [isInducing_e.continuous_iff]
  have : (e ∘ fun p : K × K => p.1 + p.2) = fun p => e p.1 + e p.2 := by
    funext p; simp only [Function.comp_apply, map_add]
  rw [this]
  exact (continuous_e.comp continuous_fst).add (continuous_e.comp continuous_snd)

/-- Negation on `K` is continuous. -/
theorem continuous_neg_K : Continuous (fun x : K => -x) := by
  rw [isInducing_e.continuous_iff]
  have : (e ∘ fun x : K => -x) = fun x => -e x := by
    funext x; simp only [Function.comp_apply, map_neg]
  rw [this]
  exact continuous_e.neg

/-- Multiplication on `K` is continuous. -/
theorem continuous_mul_K : Continuous (fun p : K × K => p.1 * p.2) := by
  rw [isInducing_e.continuous_iff]
  have : (e ∘ fun p : K × K => p.1 * p.2) = fun p => e p.1 * e p.2 := by
    funext p; simp only [Function.comp_apply, map_mul]
  rw [this]
  exact (continuous_e.comp continuous_fst).mul (continuous_e.comp continuous_snd)

/-- Inversion on `K` is continuous on the nonzero elements. -/
theorem continuousOn_inv_K : ContinuousOn (fun x : K => x⁻¹) {x : K | x ≠ 0} := by
  rw [isInducing_e.continuousOn_iff]
  have : (e ∘ fun x : K => x⁻¹) = fun x => ((σ x)⁻¹, (τ x)⁻¹) := by
    funext x; simp only [e, Function.comp_apply, RingHom.prod_apply, map_inv₀]
  rw [this]
  refine ContinuousOn.prodMk ?_ ?_
  · exact continuous_σ.continuousOn.inv₀ fun x hx => (map_ne_zero σ).mpr hx
  · exact continuous_τ.continuousOn.inv₀ fun x hx => (map_ne_zero τ).mpr hx

/-- No value of `σ` lies in `c₀ + ℚ`. -/
theorem σ_ne_c_add (k : K) (r : ℚ) : σ k ≠ c₀ + r := by
  intro h
  apply σ_ne_c (k - r)
  rw [map_sub, h, map_ratCast]
  ring

/-- `K` is totally disconnected. -/
theorem totallyDisconnected_K : TotallyDisconnectedSpace K := by
  refine ⟨fun t _ ht x hx y hy => ?_⟩
  by_contra hxy
  have hpre := ht.image σ continuous_σ.continuousOn
  have key : ∀ u ∈ t, ∀ v ∈ t, σ u < σ v → False := by
    intro u hu v hv huv
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (sub_lt_sub_right huv c₀)
    have hmem : c₀ + r ∈ σ '' t :=
      hpre.Icc_subset (mem_image_of_mem σ hu) (mem_image_of_mem σ hv)
        ⟨by linarith, by linarith⟩
    obtain ⟨k, -, hk⟩ := hmem
    exact σ_ne_c_add k r hk
  rcases lt_or_gt_of_ne (fun h => hxy (σ.injective h)) with h | h
  · exact key x hx y hy h
  · exact key y hy x hx h

/-- The image under `e` of a closed set of `K` has closure disjoint from the image of its
complement. -/
theorem disjoint_closure_image {B : Set K} (hB : IsClosed B) :
    Disjoint (closure (e '' B)) (e '' Bᶜ) := by
  obtain ⟨F, hF, rfl⟩ := isInducing_e.isClosed_iff.mp hB
  have hsub : closure (e '' (e ⁻¹' F)) ⊆ F :=
    closure_minimal (image_preimage_subset e F) hF
  refine Set.disjoint_left.mpr fun p hp hq => ?_
  obtain ⟨y, hy, rfl⟩ := hq
  exact hy (hsub hp)

/-- `K` is not zero-dimensional: no clopen neighbourhood of `0` lies inside the preimage
of the unit ball of `ℝ × ℂ`. -/
theorem not_zeroDimensional_K : ¬ ZeroDimensionalSpace K := by
  intro hZ
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen] at hZ
  have hN : e ⁻¹' Metric.ball 0 1 ∈ 𝓝 (0 : K) :=
    continuous_e.continuousAt.preimage_mem_nhds (by
      rw [map_zero]; exact Metric.ball_mem_nhds 0 one_pos)
  obtain ⟨A, hA, h0A, hAN⟩ := hZ.mem_nhds_iff.mp hN
  have h1 : Disjoint (closure (e '' A)) (e '' Aᶜ) := disjoint_closure_image hA.isClosed
  have h2 : Disjoint (e '' A) (closure (e '' Aᶜ)) := by
    have := disjoint_closure_image hA.isOpen.isClosed_compl
    rw [compl_compl] at this
    exact this.symm
  obtain ⟨O, W, hO, hW, hAO, hAW, hOW⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal h1 h2)
  have hV : IsOpen (O ∩ Metric.ball 0 1) := hO.inter Metric.isOpen_ball
  have h0 : (0 : ℝ × ℂ) ∈ O ∩ Metric.ball 0 1 :=
    ⟨hAO ⟨0, h0A, map_zero e⟩, Metric.mem_ball_self one_pos⟩
  obtain ⟨α, hα⟩ := U_surjective ⟨O ∩ Metric.ball 0 1, hV, h0, inter_subset_right⟩
  have hfr := (pt_spec α).1
  rw [hα] at hfr
  set k := algebraMap (MvPolynomial Idx ℚ) K (MvPolynomial.X α)
  rw [← e_X α] at hfr
  change e k ∈ frontier (O ∩ Metric.ball 0 1) at hfr
  rw [hV.frontier_eq] at hfr
  by_cases hk : k ∈ A
  · exact hfr.2 ⟨hAO ⟨k, hk, rfl⟩, hAN hk⟩
  · have hd : Disjoint (closure (O ∩ Metric.ball 0 1)) W :=
      (hOW.mono_left inter_subset_left).closure_left hW
    exact Set.disjoint_left.mp hd hfr.1 (hAW ⟨k, hk, rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0328

end

end _Consolidated_003

-- Source: TbeOp0375/Levels.lean
section _Consolidated_004

/-!
# The levels of Kunen's inverse system

The level sets are `K 0 = ℕ` and `K (n + 1) = K n × Set (K n)`, so `|K (n + 1)| = 2^|K n|`
(the cardinals `ℶ_n`). The bonding maps are the first projections. On `K 0` we take any free
ultrafilter, and `p (n + 1)` is a pair-good ultrafilter on `K (n + 1)` projecting onto `p n`.
Kunen instead takes good ultrafilters on the cardinals `ℶ_n` and finds onto maps between them
carrying one to the next; projecting from a product avoids that step.

We also build, for every point `a` of a level `K N`, a thread `(t m)_m` with `t N = a` and
`(t (m + 1)).1 = t m`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

/-- The level sets: `K 0 = ℕ` and `K (n + 1) = K n × Set (K n)`. -/
abbrev K : ℕ → Type
  | 0 => ℕ
  | n + 1 => Pt (K n)

/-- Every level is infinite. -/
instance instInfiniteK : ∀ n, Infinite (K n)
  | 0 => (inferInstance : Infinite ℕ)
  | n + 1 => by
    have := instInfiniteK n
    exact (inferInstance : Infinite (Pt (K n)))

/-- The chosen ultrafilters: a free ultrafilter on `ℕ`, then pair-good extensions. -/
def p : ∀ n, Ultrafilter (K n)
  | 0 => Ultrafilter.of (cofinite : Filter ℕ)
  | n + 1 => goodExt (p n)

theorem p_succ (n : ℕ) : p (n + 1) = goodExt (p n) := rfl

/-- The bonding maps carry each chosen ultrafilter to the previous one. -/
theorem map_fst_p (n : ℕ) : (p (n + 1)).map (Prod.fst : K (n + 1) → K n) = p n :=
  goodExt_map_fst (p n)

/-- No chosen ultrafilter is principal. -/
theorem p_ne_pure : ∀ (n : ℕ) (a : K n), p n ≠ pure a
  | 0, a, h => by
    have h1 : ({a}ᶜ : Set ℕ) ∈ p 0 := Ultrafilter.of_le _ (by simp)
    rw [h] at h1
    exact h1 rfl
  | n + 1, a, h => by
    apply p_ne_pure n a.1
    rw [← map_fst_p n, h, Ultrafilter.map_pure]

theorem card_K_succ (n : ℕ) : #(K (n + 1)) = #(Set (K n)) := card_pt (K n)

theorem card_K_lt_succ (n : ℕ) : #(K n) < #(K (n + 1)) := by
  rw [card_K_succ, mk_set]; exact cantor _

theorem card_K_mono {m n : ℕ} (h : m ≤ n) : #(K m) ≤ #(K n) := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ih.trans (card_K_lt_succ _).le

/-- Every chosen ultrafilter above level `0` is pair-good for index types of at most its size. -/
theorem p_pairGood (n : ℕ) (ι : Type) (hι : #ι ≤ #(K (n + 1))) : PairGood (p (n + 1)) ι := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hι
  exact (goodExt_pairGood (p n)).of_injective e e.injective

/-- A set of fewer than `|K (n + 1)|` ultrafilters other than `p (n + 1)` is avoided by a member
of `p (n + 1)`. -/
theorem p_avoid (n : ℕ) (S : Set (Ultrafilter (K (n + 1)))) (hpS : p (n + 1) ∉ S)
    (hS : #S < #(K (n + 1))) : ∃ A ∈ p (n + 1), ∀ u ∈ S, A ∉ u :=
  exists_avoid (p_pairGood n) S hpS hS

/-! ### Threads through a point -/

/-- The projection from a higher level to a lower one. -/
def down {m N : ℕ} (h : m ≤ N) : K N → K m :=
  Nat.leRecOn (motive := fun k ↦ K k → K m) h (fun f x ↦ f x.1) id

/-- The section from a lower level to a higher one, padding with empty sets. -/
def up {N m : ℕ} (h : N ≤ m) (x : K N) : K m :=
  Nat.leRecOn (motive := K) h (fun y ↦ ((y, ∅) : Pt _)) x

theorem down_self {m : ℕ} (x : K m) : down (le_refl m) x = x := by
  simp only [down, Nat.leRecOn_self, id_eq]

theorem down_succ {m N : ℕ} (h : m ≤ N) (x : K (N + 1)) :
    down (h.trans (Nat.le_succ N)) x = down h x.1 := by
  simp only [down]
  rw [Nat.leRecOn_succ h]

theorem down_fst {m N : ℕ} (h : m + 1 ≤ N) (x : K N) :
    (down h x).1 = down (Nat.le_of_succ_le h) x := by
  induction N, h using Nat.le_induction with
  | base => rw [down_self]; exact ((down_succ (le_refl m) x).trans (down_self _)).symm
  | succ N hN ih =>
    rw [down_succ hN, ih, ← down_succ]

theorem up_self {m : ℕ} (x : K m) : up (le_refl m) x = x := by
  simp only [up, Nat.leRecOn_self]

theorem up_succ {N m : ℕ} (h : N ≤ m) (x : K N) :
    up (h.trans (Nat.le_succ m)) x = ((up h x, ∅) : Pt (K m)) := by
  simp only [up]
  rw [Nat.leRecOn_succ h]

/-- The thread through a point `a` of level `N`. -/
def thread {N : ℕ} (a : K N) (m : ℕ) : K m :=
  if h : m ≤ N then down h a else up (le_of_not_ge h) a

theorem thread_self {N : ℕ} (a : K N) : thread a N = a := by
  simp only [thread, Std.le_refl, ↓reduceDIte, down_self]

theorem thread_fst {N : ℕ} (a : K N) (m : ℕ) : (thread a (m + 1)).1 = thread a m := by
  by_cases h1 : m + 1 ≤ N
  · simp only [thread, dite_eq_left h1, dite_eq_left (Nat.le_of_succ_le h1)]
    exact down_fst h1 a
  · have h2 : N ≤ m := Nat.le_of_lt_succ (lt_of_not_ge h1)
    simp only [thread, dite_eq_right h1]
    rcases lt_or_eq_of_le h2 with h3 | rfl
    · simp only [dite_eq_right (not_le.mpr h3)]
      rw [up_succ h2]
    · simp only [dite_eq_left (le_refl N), down_self]
      rw [up_succ (le_refl N), up_self]

end TopologyByExample.OpenProblems.Solutions.TbeOp0375

end

end _Consolidated_004

-- Source: TbeOp2446/Main.lean
section _Consolidated_005

/-!
# `F_σ` characterized subgroups of the additive circle are countable

Let `u : ℕ → ℤ` have infinitely many nonzero terms, and suppose that the characterized subgroup
`H = {x | u n • x → 0}` of `UnitAddCircle` is a countable union of closed sets. Then `H` is
countable.

If `|u n|` is bounded, some value `c ≠ 0` is taken infinitely often, and `H` lies in the finite
`c`-torsion. Otherwise suppose `H` uncountable. In the complete metric
`N(x) = max(‖x‖, sup_n ‖u n • x‖)` on `H` the Baire category theorem gives `p ∈ H` and `r > 0`
with `p + x` in one of the closed sets whenever `N(x) < r`. With `η = min(r / 4, 1 / 8)` and
`e j = η / 16 · 2^(-j)`, iterate the block construction to get indices `1 = b 0 < b 1 < ⋯` and
`y j ∈ H` with `N(y j) ≤ 2η`, the coordinates of `y j` outside the block `[b j, b (j + 1))` of
norm `< e j`, and one coordinate inside it of norm `> η / 2`. The partial sums of the `y j`
have norm `≤ 2η + η / 8 < r`, so their translates by `p` lie in the closed set; the sum
`y = ∑ y j` converges in the circle, and `p + y` and hence `y` lie in `H`. But the coordinate of
index in block `j` of every long partial sum, hence of `y`, has norm `≥ 3η / 8`, against
`u n • y → 0`.

The question is Question 4.4 of D. Dikranjan and D. Impieri, *Questions on the Borel complexity
of characterized subgroups*, arXiv:1309.6228. The answer also follows from P. Leonetti,
*Complexity and Polishability of characterized subgroups on the unit circle*,
arXiv:2608.23801 (2026, preprint), Theorem 2.19 and the remark after it. The argument
formalized here (a Baire-category argument in the complete metric `N` followed by a block-sum
construction) was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology BoundedContinuousFunction

namespace TopologyByExample.CharacterizedFSigma

/-- A finite sum of nonnegative terms all bounded by `e i` except one bounded by `A ≥ 0` is at
most `A + ∑ e i`. -/
theorem sum_le_add_sum_of_le {a e : ℕ → ℝ} {A : ℝ} (i₀ J : ℕ) (hA : 0 ≤ A)
    (he : ∀ i, 0 ≤ e i) (hae : ∀ i, i ≠ i₀ → a i ≤ e i) (hai : a i₀ ≤ A) :
    ∑ i ∈ Finset.range J, a i ≤ A + ∑ i ∈ Finset.range J, e i := by
  by_cases hi : i₀ ∈ Finset.range J
  · rw [← Finset.add_sum_erase _ _ hi]
    refine add_le_add hai ((Finset.sum_le_sum fun i hi' => hae i (Finset.ne_of_mem_erase hi')).trans
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _) fun i _ _ => he i))
  · have : ∑ i ∈ Finset.range J, a i ≤ ∑ i ∈ Finset.range J, e i :=
      Finset.sum_le_sum fun i hi' => hae i fun h => hi (h ▸ hi')
    linarith

/-- If the sequence `u` is bounded and has infinitely many nonzero terms, its characterized
subgroup of the circle is countable. -/
theorem charSet_countable_of_bounded {u : ℕ → ℤ} (hu : {n | u n ≠ 0}.Infinite) {B : ℝ}
    (hB : ∀ n, |(u n : ℝ)| ≤ B) : (charSet u).Countable := by
  have hc : ∃ c : ℤ, c ≠ 0 ∧ {n | u n = c}.Infinite := by
    by_contra! h
    refine hu (((Set.finite_Icc (-⌈B⌉) ⌈B⌉).sdiff (s := Set.Icc (-⌈B⌉) ⌈B⌉) (t := {0})).biUnion
      (fun c hc => h c hc.2) |>.subset fun n hn => ?_)
    have hle := abs_le.1 (hB n)
    have h1 : (u n : ℝ) ≤ ⌈B⌉ := hle.2.trans (Int.le_ceil B)
    have h2 : -(⌈B⌉ : ℝ) ≤ u n := by linarith [Int.le_ceil B]
    refine mem_iUnion₂.2 ⟨u n, ⟨⟨?_, ?_⟩, hn⟩, rfl⟩
    · exact_mod_cast h2
    · exact_mod_cast h1
  obtain ⟨c, hc0, hc⟩ := hc
  exact (countable_zsmul_eq_zero hc0).mono fun x hx => zsmul_eq_zero_of_tendsto hx hc

/-- If the characterized subgroup of the additive circle is a countable union of closed sets
and `u` has infinitely many nonzero terms, it is countable. -/
theorem charSet_countable {u : ℕ → ℤ} (hu : {n | u n ≠ 0}.Infinite) {F : ℕ → Set UnitAddCircle}
    (hF : ∀ m, IsClosed (F m)) (hH : charSet u = ⋃ m, F m) : (charSet u).Countable := by
  by_cases hb : ∃ B : ℝ, ∀ n, |(u n : ℝ)| ≤ B
  · obtain ⟨B, hB⟩ := hb
    exact charSet_countable_of_bounded hu hB
  push Not at hb
  by_contra hcount
  have hS : ¬ (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)).Countable := fun h =>
    hcount ((h.image _).mono (charSet_subset_image u))
  obtain ⟨m, p, hp, r, hr, hball⟩ := exists_ball_subset hF hH
  set η : ℝ := min (r / 4) (1 / 8) with hηdef
  have hη : 0 < η := lt_min (by positivity) (by norm_num)
  have hη8 : η ≤ 1 / 8 := min_le_right _ _
  have hηr : η ≤ r / 4 := min_le_left _ _
  set e : ℕ → ℝ := fun j => η / 16 * (1 / 2) ^ j with hedef
  have he : ∀ j, 0 < e j := fun j => by positivity
  have heη : ∀ j, e j < η / 2 := fun j => by
    have : ((1 : ℝ) / 2) ^ j ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
    have := mul_le_mul_of_nonneg_left this (by positivity : (0 : ℝ) ≤ η / 16)
    simp only [hedef]
    linarith
  have hesum : ∀ J, ∑ i ∈ Finset.range J, e i ≤ η / 8 := fun J => by
    rw [← Finset.mul_sum]
    have := mul_le_mul_of_nonneg_left (sum_geometric_two_le J) (by positivity : (0 : ℝ) ≤ η / 16)
    linarith
  have hesummable : Summable e := summable_geometric_two.mul_left (η / 16)
  have step := fun j b => exists_step hS hb hη hη8 (he j) (heη j) b
  choose g hgS b' hbb' hgn hhead htail hlarge using step
  let bs : ℕ → ℕ := fun j => Nat.rec (motive := fun _ => ℕ) 1 (fun j bj => b' j bj) j
  have hbs0 : bs 0 = 1 := rfl
  have hbs : ∀ j, bs (j + 1) = b' j (bs j) := fun _ => rfl
  have hmono : StrictMono bs := strictMono_nat_of_lt_succ fun j => (hbs j) ▸ hbb' j (bs j)
  have hbs1 : ∀ j, 1 ≤ bs j := fun j => hbs0 ▸ hmono.monotone (Nat.zero_le j)
  let G : ℕ → ℕ →ᵇ UnitAddCircle := fun j => g j (bs j)
  -- Coordinates in the block of `j` are small for every other `i`.
  have hoff : ∀ i j k, i ≠ j → bs j ≤ k → k < bs (j + 1) → ‖G i k‖ < e i := by
    intro i j k hij hjk hkj
    rcases lt_or_gt_of_ne hij with h | h
    · exact htail i (bs i) k ((hbs i ▸ hmono.monotone h).trans hjk)
    · exact hhead i (bs i) k (hkj.trans_le (hmono.monotone h))
  set P : ℕ → ℕ →ᵇ UnitAddCircle := fun J => ∑ i ∈ Finset.range J, G i with hPdef
  have hPS : ∀ J, P J ∈ seqSubgroup u := fun J =>
    AddSubgroup.sum_mem _ fun i _ => hgS i (bs i)
  have hPapply : ∀ J k, P J k = ∑ i ∈ Finset.range J, G i k := fun J k => by simp only [hPdef,
      sum_apply]
  have hPnorm : ∀ J, ‖P J‖ < r := by
    intro J
    refine ((norm_le (by positivity : (0 : ℝ) ≤ 2 * η + η / 8)).2 fun k => ?_).trans_lt
      (by linarith)
    rw [hPapply]
    refine (norm_sum_le _ _).trans ?_
    have hGle : ∀ i, ‖G i k‖ ≤ 2 * η := fun i => (norm_coe_le_norm _ k).trans (hgn i (bs i))
    by_cases hk : ∃ j, bs j ≤ k ∧ k < bs (j + 1)
    · obtain ⟨j, hj1, hj2⟩ := hk
      exact (sum_le_add_sum_of_le j J (by positivity) (fun i => (he i).le)
        (fun i hi => (hoff i j k hi hj1 hj2).le) (hGle j)).trans (by linarith [hesum J])
    · push Not at hk
      refine (sum_le_add_sum_of_le 0 J (by positivity) (fun i => (he i).le) (fun i _ => ?_)
        (hGle 0)).trans (by linarith [hesum J])
      by_cases hik : bs i ≤ k
      · exact (htail i (bs i) k (hbs i ▸ hk i hik)).le
      · exact (hhead i (bs i) k (not_le.1 hik)).le
  have hbase : ∀ J, p 0 + ∑ i ∈ Finset.range J, G i 0 ∈ F m := fun J => by
    rw [← hPapply]
    exact hball (P J) (hPS J) (hPnorm J)
  have hG0 : ∀ i, ‖G i 0‖ ≤ e i := fun i => (hhead i (bs i) 0 (hbs1 i)).le
  have hsum : Summable fun i => G i 0 := Summable.of_norm_bounded hesummable hG0
  set y := ∑' i, G i 0 with hydef
  have htend : Tendsto (fun J => ∑ i ∈ Finset.range J, G i 0) atTop (𝓝 y) :=
    hsum.hasSum.tendsto_sum_nat
  have hyF : p 0 + y ∈ F m :=
    (hF m).mem_of_tendsto (tendsto_const_nhds.add htend) (Eventually.of_forall hbase)
  have hyH : y ∈ charSet u := by
    have h1 : p 0 + y ∈ charSet u := hH ▸ mem_iUnion.2 ⟨m, hyF⟩
    have h2 : p 0 ∈ charSet u := apply_zero_mem hp
    have h3 := (show Tendsto (fun n => u n • (p 0 + y)) atTop (𝓝 0) from h1).sub
      (show Tendsto (fun n => u n • p 0) atTop (𝓝 0) from h2)
    change Tendsto (fun n => u n • y) atTop (𝓝 0)
    simpa only [smul_add, add_sub_cancel_left, sub_self] using h3
  have hyc : Tendsto (fun k => coef u k • y) atTop (𝓝 0) := (tendsto_add_atTop_iff_nat 1).1 hyH
  have hlow : ∀ j, ∃ k, j ≤ k ∧ 3 * η / 8 ≤ ‖coef u k • y‖ := by
    intro j
    obtain ⟨k, hk1, hk2, hk3⟩ := hlarge j (bs j)
    refine ⟨k, (hmono.id_le j).trans hk1, ?_⟩
    have htk : Tendsto (fun J => coef u k • ∑ i ∈ Finset.range J, G i 0) atTop
        (𝓝 (coef u k • y)) := ((continuous_zsmul _).tendsto y).comp htend
    refine ge_of_tendsto htk.norm ?_
    filter_upwards [eventually_gt_atTop j] with J hJ
    have hPk := (mem_seqSubgroup.1 (hPS J)).1 k
    rw [hPapply, hPapply] at hPk
    rw [← hPk, ← Finset.add_sum_erase _ _ (Finset.mem_range.2 hJ)]
    have hrest : ‖∑ i ∈ (Finset.range J).erase j, G i k‖ ≤ η / 8 := by
      refine (norm_sum_le _ _).trans ?_
      refine (Finset.sum_le_sum fun i hi => (hoff i j k (Finset.ne_of_mem_erase hi) hk1
        (hbs j ▸ hk2)).le).trans ?_
      exact (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _)
        fun i _ _ => (he i).le).trans (hesum J)
    have htri := norm_sub_le (G j k + ∑ i ∈ (Finset.range J).erase j, G i k)
      (∑ i ∈ (Finset.range J).erase j, G i k)
    rw [add_sub_cancel_right] at htri
    linarith
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hyc (3 * η / 8) (by positivity)
  obtain ⟨k, hk, hk'⟩ := hlow N
  have := hN k hk
  rw [dist_zero_right] at this
  linarith

end TopologyByExample.CharacterizedFSigma

end

end _Consolidated_005

-- Source: TbeOp3453/Core.lean
section _Consolidated_006

/-!
# Matching countable dense sets inside a countably controlled set

The main theorem of this file, `exists_homeomorph_match`: if `P ⊆ ℕ → ℕ → Bool` is closed under
moves and countably controlled, then any two countable dense subsets of the cube contained in `P`
are matched by a self-homeomorphism of the cube which maps `P` onto itself. The control family is
taken for the (countable) closure of `A ∪ B` under all moves, and the back-and-forth stages of
`Fusion` are run along enumerations of `A`, `B` and the control family.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

/-- Apply a list of moves, the last one first. -/
def moves (l : List (List (List Bool) × List (List Bool))) (z : Z) : Z :=
  l.foldr (fun p z ↦ move p.1 p.2 z) z

/-- **Matching theorem.** Let `P ⊆ ℕ → ℕ → Bool` be closed under moves and countably controlled.
Then any two countable dense subsets `A`, `B` of the cube contained in `P` are matched by a
homeomorphism of the cube which maps `P` onto itself. -/
theorem exists_homeomorph_match {P A B : Set Z}
    (hPm : ∀ qs ps z, z ∈ P → move qs ps z ∈ P) (hA : A ⊆ P) (hB : B ⊆ P)
    (hAc : A.Countable) (hBc : B.Countable) (hAd : Dense A) (hBd : Dense B)
    (hctrl : ∀ D : Set Z, D.Countable → D ⊆ P → ∃ K : ℕ → Set Z, (∀ j, IsClosed (K j)) ∧
      (∀ j, Disjoint (K j) D) ∧ ∀ z ∉ P, ∃ j, z ∈ K j) :
    ∃ h : Z ≃ₜ Z, h '' P = P ∧ h '' A = B := by
  classical
  -- the closure of `A ∪ B` under moves
  let D : Set Z := ⋃ l, moves l '' (A ∪ B)
  have hDc : D.Countable := countable_iUnion fun _ ↦ (hAc.union hBc).image _
  have hAD : A ⊆ D := fun z hz ↦ mem_iUnion.2 ⟨[], z, Or.inl hz, rfl⟩
  have hBD : B ⊆ D := fun z hz ↦ mem_iUnion.2 ⟨[], z, Or.inr hz, rfl⟩
  have hDm : ∀ qs ps z, z ∈ D → move qs ps z ∈ D := by
    intro qs ps z hz
    obtain ⟨l, z₀, hz₀, rfl⟩ := mem_iUnion.1 hz
    exact mem_iUnion.2 ⟨(qs, ps) :: l, z₀, hz₀, rfl⟩
  have hDP : D ⊆ P := by
    intro z hz
    obtain ⟨l, z₀, hz₀, rfl⟩ := mem_iUnion.1 hz
    induction l with
    | nil => exact hz₀.elim (fun h ↦ hA h) fun h ↦ hB h
    | cons p l ih => exact hPm p.1 p.2 _ (ih (mem_iUnion.2 ⟨l, z₀, hz₀, rfl⟩))
  obtain ⟨K, hKc, hKD, hKP⟩ := hctrl D hDc hDP
  obtain ⟨a, ha⟩ := hAc.exists_eq_range hAd.nonempty
  obtain ⟨b, hb⟩ := hBc.exists_eq_range hBd.nonempty
  have haA : ∀ k, a k ∈ A := fun k ↦ ha ▸ mem_range_self k
  have hbB : ∀ k, b k ∈ B := fun k ↦ hb ▸ mem_range_self k
  have step : ∀ (k : ℕ) (s : Stage P A B), ∃ t : Stage P A B, Extends k s t ∧ K k ⊆ t.L ∧
      K k ⊆ t.e '' t.L ∧ a k ∈ t.L ∧ b k ∈ t.e '' t.L := by
    intro k s
    obtain ⟨t₁, h₁, k₁⟩ := exists_freeze hPm hDm hAD hBD s k (hKc k) (hKD k)
    obtain ⟨t₂, h₂, k₂⟩ := exists_freeze_image hPm hDm hAD hBD t₁ k (hKc k) (hKD k)
    obtain ⟨t₃, h₃, k₃⟩ := exists_forth hA hB hBd t₂ k (haA k)
    obtain ⟨t₄, h₄, k₄⟩ := exists_back hA hB hAd t₃ k (hbB k)
    exact ⟨t₄, h₁.trans (h₂.trans (h₃.trans h₄)), k₁.trans (h₂.sub.trans (h₃.sub.trans h₄.sub)),
      k₂.trans (h₃.image_subset.trans h₄.image_subset), h₄.sub k₃, k₄⟩
  choose next hnext using step
  let s₀ : Stage P A B := ⟨Homeomorph.refl Z, ∅, isClosed_empty, by simp, by simp⟩
  let seq : ℕ → Stage P A B := fun k ↦ Nat.rec s₀ (fun k s ↦ next k s) k
  have hseq : ∀ k, Extends k (seq k) (seq (k + 1)) ∧ K k ⊆ (seq (k + 1)).L ∧
      K k ⊆ (seq (k + 1)).e '' (seq (k + 1)).L ∧ a k ∈ (seq (k + 1)).L ∧
      b k ∈ (seq (k + 1)).e '' (seq (k + 1)).L := fun k ↦ hnext k (seq k)
  have chain : ∀ k m, k ≤ m → (seq k).L ⊆ (seq m).L ∧
      ∀ x ∈ (seq k).L, (seq m).e x = (seq k).e x := by
    intro k m hkm
    induction m, hkm using Nat.le_induction with
    | base => exact ⟨subset_rfl, fun _ _ ↦ rfl⟩
    | succ m _ ih =>
      exact ⟨ih.1.trans (hseq m).1.sub, fun x hx ↦
        ((hseq m).1.eq x (ih.1 hx)).trans (ih.2 x hx)⟩
  obtain ⟨h, hh⟩ := exists_limit (fun k ↦ (seq k).e) (fun k x ↦ (hseq k).1.near x)
    (fun k y ↦ (hseq k).1.near_symm y)
  have hL : ∀ m, ∀ x ∈ (seq m).L, h x = (seq m).e x := by
    intro m x hx
    funext i j
    rw [hh x i j (max (max i j + 1) m) (le_max_left _ _),
      (chain m _ (le_max_right _ _)).2 x hx]
  have hR : ∀ m y, y ∈ (seq m).e '' (seq m).L → h.symm y ∈ (seq m).L := by
    rintro m _ ⟨x, hx, rfl⟩
    rw [← hL m x hx, h.symm_apply_apply]
    exact hx
  have hPiff : ∀ x, h x ∈ P ↔ x ∈ P := by
    intro x
    by_cases hx : ∃ m, x ∈ (seq m).L
    · obtain ⟨m, hm⟩ := hx
      rw [hL m x hm]
      exact ((seq m).hP x hm).symm
    · simp only [not_exists] at hx
      have hxP : x ∈ P := by
        by_contra hxP
        obtain ⟨j, hj⟩ := hKP x hxP
        exact hx (j + 1) ((hseq j).2.1 hj)
      refine ⟨fun _ ↦ hxP, fun _ ↦ ?_⟩
      by_contra hhx
      obtain ⟨j, hj⟩ := hKP _ hhx
      have := hR (j + 1) (h x) ((hseq j).2.2.1 hj)
      rw [h.symm_apply_apply] at this
      exact hx (j + 1) this
  refine ⟨h, ?_, ?_⟩
  · ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact (hPiff x).2 hx
    · intro hy
      exact ⟨h.symm y, (hPiff _).1 (by rwa [h.apply_symm_apply]), h.apply_symm_apply y⟩
  · ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨k, rfl⟩ : x ∈ range a := ha ▸ hx
      rw [hL (k + 1) _ (hseq k).2.2.2.1]
      exact ((seq (k + 1)).hAB _ (hseq k).2.2.2.1).1 hx
    · intro hy
      obtain ⟨k, rfl⟩ : y ∈ range b := hb ▸ hy
      obtain ⟨x, hx, hxy⟩ := (hseq k).2.2.2.2
      exact ⟨x, ((seq (k + 1)).hAB x hx).2 (hxy ▸ hy), (hL (k + 1) x hx).trans hxy⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3453

end

end _Consolidated_006

-- Source: TbeOp4041/WedgeRefinement.lean
section _Consolidated_007

/-!
# Tree-likeness of the finite wedge

Refine the pullbacks of a cover simultaneously on the three copies. Choose
the member at the base point so it refines the same set on all three copies.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologyByExample.TreeLike
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

/-- Three copies of a continuum with tree covers, joined at a point, have tree covers. -/
theorem hasTreeCovers {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ConnectedSpace X] [Nontrivial X] (p : X) (hX : HasTreeCovers X) :
    HasTreeCovers (Space p) := by
  classical
  intro k W hWo hW
  have covered := Set.iUnion_eq_univ_iff.mp hW
  obtain ⟨k₀, hk₀⟩ := covered (none : Nodes p)
  let J := Fin 3 → Fin k
  let F (s : J) : Set X := (⋂ i, branch p i ⁻¹' W (s i)) ∩
    (if (∀ i, s i = k₀) then univ else {p}ᶜ)
  have hFo (s : J) : IsOpen (F s) := by
    apply IsOpen.inter (isOpen_iInter_of_finite fun i => (hWo (s i)).preimage (continuous_put p i))
    split <;> simp
  have hF (x : X) : ∃ s, x ∈ F s := by
    by_cases hx : x = p
    · subst x
      refine ⟨fun _ => k₀, Set.mem_iInter.mpr (fun i => ?_), by simp⟩
      simpa only [Set.mem_preimage, branch, put_root] using hk₀
    · choose s hs using (fun i : Fin 3 => covered (branch p i x))
      exact ⟨s, Set.mem_iInter.mpr hs, by split <;> simp [hx]⟩
  let e := Fintype.equivFin J
  obtain ⟨V, _, G, U, hU, hsub⟩ := hX _ (fun i => F (e.symm i)) (fun i => hFo _)
    (Set.iUnion_eq_univ_iff.mpr fun x => by
      obtain ⟨s, hs⟩ := hF x
      exact ⟨e s, by simpa using hs⟩)
  choose f hf using hsub
  let s (a : V) := e.symm (f a)
  have hs (a : V) : U a ⊆ F (s a) := hf a
  obtain ⟨r, hr⟩ := Set.iUnion_eq_univ_iff.mp hU.iUnion_eq p
  have hc (i : Fin 3) : s r i = k₀ := by
    have hh := (hs r hr).2
    split at hh
    · exact ‹∀ i, s r i = k₀› i
    · exact (hh rfl).elim
  let U' := clean p r U
  have hp (a : V) : p ∈ U' a ↔ a = r := by
    change (_ ∧ (a = r ∨ p ≠ p)) ↔ a = r
    exact ⟨fun ha => ha.2.resolve_right (not_not_intro rfl), fun ha => ⟨ha ▸ hr, Or.inl ha⟩⟩
  let _ := Fintype.ofFinite (Nodes r)
  refine ⟨Nodes r, inferInstance, graph G r, member p r U',
    member_treeCover (clean_treeCover hU hr) hp, ?_⟩
  intro v
  obtain ⟨i, a, rfl⟩ := exists_put v
  by_cases ha : a = r
  · subst a
    refine ⟨k₀, ?_⟩
    rintro z ⟨j, b, x, hb, hx, rfl⟩
    have hbr := (put_eq.mp hb).1
    subst b
    have hy := Set.mem_iInter.mp (hs r hx.1).1 j
    exact hc j ▸ hy
  · refine ⟨s a i, ?_⟩
    rintro z ⟨j, b, x, hb, hx, rfl⟩
    obtain ⟨rfl, hij | hbr⟩ := put_eq.mp hb
    · subst i
      exact Set.mem_iInter.mp (hs b hx.1).1 j
    · exact (ha hbr).elim

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

end
end

end _Consolidated_007
