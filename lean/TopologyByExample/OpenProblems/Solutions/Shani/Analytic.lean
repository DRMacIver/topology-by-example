/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Shani.Tagged
public import TopologyByExample.Spaces.MooreLSpace.Walks
public import Mathlib.Tactic.IntervalCases
public import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
public import Mathlib.Topology.Instances.AddCircle.Defs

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
    simp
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
    · simpa using hy0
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
  simpa [st, add_assoc, add_comm, add_left_comm] using hhit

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
