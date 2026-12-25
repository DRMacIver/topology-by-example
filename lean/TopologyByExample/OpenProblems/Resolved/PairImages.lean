/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ThreePoints
import TopologyByExample.OpenProblems.Resolved.LineProducts
import all TopologyByExample.OpenProblems.Resolved.ThreePoints
import all TopologyByExample.OpenProblems.Resolved.Separation
import all TopologyByExample.OpenProblems.Resolved.GenericPoints
import all TopologyByExample.OpenProblems.Resolved.Descent
import all TopologyByExample.OpenProblems.Resolved.NoIrreducible
import all TopologyByExample.OpenProblems.Resolved.FanProducts
import all TopologyByExample.OpenProblems.Resolved.ExplicitCells
import all TopologyByExample.OpenProblems.Resolved.FanCover
import all TopologyByExample.OpenProblems.Resolved.Transfer
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# Images of pairs with a vertex in the third symmetric product

Let `Φ` be a homeomorphism of `F_3(X)` onto `F_3(Y)` for dendrites `X` and `Y`, and let `r` be a
vertex of a simple triod in `X`. We prepare the proof that the images of the sets `{r, x}` have at
most two elements. Otherwise there is an `x` such that the image has three elements and not all of
them are vertices. Exactly two of them, `a` and `b`, are vertices (`exists_two_vertices`), the
images of the sets `{r, s, x}` with `s` near `r` contain exactly one of them, and by connectedness
the sets for which the image contains `a` have the point `s` in at most one direction at `r`
(`not_two_pages`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval Metric
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {m n c d : ℕ}

/-- The legs of a fan represented by a connected family of finite sets. -/
public theorem exists_same_leg (hY : DendriteSpace Y) {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → Y}
    {y : Fin c → Y} (h : IsFanSystem ℓ y) {e : Fin c} {D : Set (SymmetricProductSpace Y n)}
    (hD : IsPreconnected D) (hDℓ : ∀ C ∈ D, pts C ⊆ ⋃ j, legs (ℓ j)) (hDe : ∀ C ∈ D, y e ∉ pts C)
    {C₁ C₂ : SymmetricProductSpace Y n} (h1 : C₁ ∈ D) (h2 : C₂ ∈ D) {i : Fin (k e)} {s : ℝ}
    (hs : 0 ≤ s) (hs1 : ℓ e i s ∈ pts C₁) : 0 < s ∧ ∃ t, 0 < t ∧ ℓ e i t ∈ pts C₂ := by
  obtain ⟨U, hU, hℓU, hd⟩ := h.sep
  have hs0 : 0 < s := by
    refine lt_of_le_of_ne hs fun hs0 ↦ hDe _ h1 ?_
    rw [← hs0, (h.fan e).zero] at hs1
    exact hs1
  have hne : ℓ e i s ≠ y e := fun h3 ↦ hDe _ h1 (h3 ▸ hs1)
  obtain ⟨z, hz, hzU, hzy, hz'⟩ := exists_sameSide hY hD (b := y e) (Or.inl hDe) (hU e)
    (U' := ⋃ j ∈ {j | j ≠ e}, U j) (isOpen_biUnion fun j _ ↦ hU j)
    (disjoint_iUnion₂_right.2 fun j hj ↦ hd e j (Ne.symm hj)) (fun C hC z hz ↦ by
      obtain ⟨j, i, t, -, rfl⟩ := mem_iUnion.1 (hDℓ C hC hz)
      by_cases hj : j = e
      · subst hj
        exact Or.inl (hℓU _ _ _)
      · exact Or.inr (mem_iUnion₂.2 ⟨j, hj, hℓU _ _ _⟩)) h1 h2 hs1 (hℓU _ _ _) hne
  obtain ⟨j, i', t, ht, rfl⟩ := mem_iUnion.1 (hDℓ _ h2 hz)
  have hj : j = e := by
    by_contra hj
    exact disjoint_left.1 (hd j e hj) (hℓU _ _ _) hzU
  subst hj
  have ht0 : 0 < t := by
    refine lt_of_le_of_ne ht fun ht0 ↦ hzy ?_
    rw [← ht0, (h.fan j).zero]
  have hii : i = i' := by
    by_contra hii
    exact hz' ((h.fan j).mem_arcHull hY hii hs ht)
  subst hii
  exact ⟨hs0, t, ht0, hz⟩

/-- A fan at a point which is not a vertex is an arc. -/
theorem IsFan.exists_fanArc {k : ℕ} {ℓ : Fin k → ℝ → X} {a : X} (h : IsFan ℓ a)
    (ha : ¬ IsVertex a) {i j : Fin k} (hij : i ≠ j) (o : Fin k) {t : ℝ} (ht : 0 ≤ t) :
    ∃ v, |v| = t ∧ fanArc ℓ i j v = ℓ o t := by
  have hk3 : ¬ 3 ≤ k := fun hk3 ↦ ha (h.isVertex hk3)
  by_cases ho : o = i
  · exact ⟨t, abs_of_nonneg ht, by rw [fanArc_of_nonneg ht, ho]⟩
  · have ho' : o = j := by
      have h1 : (o : ℕ) ≠ i := fun h ↦ ho (Fin.ext h)
      have h2 : (i : ℕ) ≠ j := fun h ↦ hij (Fin.ext h)
      have := o.isLt
      have := i.isLt
      have := j.isLt
      ext
      omega
    exact ⟨-t, by rw [abs_neg, abs_of_nonneg ht], by rw [h.fanArc_neg ht, ho']⟩

theorem pts_tuple₃ [T1Space X] (a b c : X) : pts (tuple ![a, b, c]) = {a, b, c} := by
  rw [pts_tuple]
  simp only [Matrix.range_cons, Matrix.range_empty, union_empty]
  rfl

omit [TopologicalSpace X] in
theorem ncard_triple {a b c : X} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ({a, b, c} : Set X).ncard = 3 := ncard_eq_three.2 ⟨a, b, c, hab, hac, hbc, rfl⟩

theorem eq_tuple₃ [T1Space X] {a b c : X} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    {A : SymmetricProductSpace X 3} (ha : a ∈ pts A) (hb : b ∈ pts A) (hc : c ∈ pts A) :
    tuple ![a, b, c] = A := by
  refine pts_injective ((pts_tuple₃ a b c).trans (eq_of_subset_of_ncard_le ?_ ?_ (pts_finite A)))
  · exact insert_subset ha (insert_subset hb (singleton_subset_iff.2 hc))
  · rw [ncard_triple hab hac hbc]
    exact pts_ncard A

/-- If the image of a pair of a vertex and another point has three elements which are not
all vertices, then exactly two of them are vertices. -/
public theorem exists_two_vertices (hX : DendriteSpace X) (hY : DendriteSpace Y)
    (Φ : SymmetricProductSpace X 3 ≃ₜ SymmetricProductSpace Y 3) {r x₀ : X} (hr : IsVertex r)
    (hx : r ≠ x₀) (hxm : IsMiddle x₀) {A : SymmetricProductSpace X 3} (hA : pts A = {r, x₀})
    (hn : (pts (Φ A)).ncard = 3) (hq : ∃ w ∈ pts (Φ A), ¬ IsVertex w) :
    ∃ y : Fin 3 → Y, Function.Injective y ∧ range y = pts (Φ A) ∧ IsVertex (y 0) ∧
      IsVertex (y 1) ∧ ¬ IsVertex (y 2) := by
  have := hX.1
  have := hX.2.1
  have hxi : Function.Injective ![r, x₀] := fun i j hij ↦ by
    fin_cases i <;> fin_cases j
    · rfl
    · exact (hx hij).elim
    · exact (hx hij.symm).elim
    · rfl
  have hA' : pts A = range ![r, x₀] := by
    rw [hA]
    simp only [Matrix.range_cons, Matrix.range_empty, union_empty]
    rfl
  obtain ⟨k, ℓ, h, -⟩ := exists_fanSystem_arcs hX hxi (fun j ↦ by
    fin_cases j
    · exact hr.isMiddle
    · exact hxm) (E := ∅) finite_empty
  have hc : IsLarge 2 3 := Or.inr ⟨rfl, le_rfl⟩
  have hAℓ : pts A ⊆ ⋃ j, legs (ℓ j) := by
    rw [hA']
    rintro _ ⟨j, rfl⟩
    exact mem_iUnion.2 ⟨j, ⟨0, by have := h.two j; omega⟩, 0, le_rfl, (h.fan j).zero _⟩
  obtain ⟨a, ha, hav, -⟩ := (eventually_vertex (m := 2) lineEmbeds_two hY Φ h hA'
    hc).self_of_nhds hAℓ 0 hr (hA ▸ Or.inl rfl)
  obtain ⟨b, hb, hbv, -, hba⟩ := (eventually_not_single hX hY Φ h hA' hc).self_of_nhds hAℓ 0 0 1 x₀
    hr hr (by decide) (by decide) ⟨⟨0, by have := h.two 1; omega⟩, 0, le_rfl, (h.fan 1).zero _⟩
    (hA.trans (insert_eq_of_mem (mem_insert _ _)).symm) hn a ha hav ha
  obtain ⟨w, hw, hwv⟩ := hq
  have haw : a ≠ w := fun h ↦ hwv (h ▸ hav)
  have hbw : b ≠ w := fun h ↦ hwv (h ▸ hbv)
  have := hY.2.1
  have h1 := eq_tuple₃ hba.symm haw hbw ha hb hw
  refine ⟨![a, b, w], fun i j hij ↦ ?_, ?_, hav, hbv, hwv⟩
  · fin_cases i <;> fin_cases j
    · rfl
    · exact (hba.symm hij).elim
    · exact (haw hij).elim
    · exact (hba hij).elim
    · rfl
    · exact (hbw hij).elim
    · exact (haw hij.symm).elim
    · exact (hbw hij.symm).elim
    · rfl
  · rw [← h1, pts_tuple]

/-- Small sets of the form `{r, ℓ i s, x₀}` with `s` in two different directions at `r` do not have
images which contain the same vertex and avoid the other one. -/
public theorem not_two_pages [T2Space X] [T2Space Y] (hX : DendriteSpace X) (hY : DendriteSpace Y)
    (Φ : SymmetricProductSpace X 3 ≃ₜ SymmetricProductSpace Y 3)
    {k : Fin 2 → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X} {r x₀ : X} (h : IsFanSystem ℓ ![r, x₀])
    {U : Fin 2 → Set X} (hU : ∀ j, IsOpen (U j)) (hℓU : ∀ j i t, ℓ j i t ∈ U j)
    (hd : ∀ i j, i ≠ j → Disjoint (U i) (U j)) {k' : Fin 3 → ℕ}
    {ℓ' : ∀ j, Fin (k' j) → ℝ → Y} {y : Fin 3 → Y} (h' : IsFanSystem ℓ' y)
    (hy2 : ¬ IsVertex (y 2)) {e e' : Fin 3} (hee : e ≠ e') (he : e ≠ 2) (he' : e' ≠ 2) {ε δ : ℝ}
    (hδ : 0 < δ) {i₁ i₂ : Fin (k 0)} (hi : i₁ ≠ i₂) {o o' : Fin (k' 2)} (ho : o ≠ o')
    (h1 : ∀ s t, 0 ≤ s → s ≤ δ → 0 ≤ t → t ≤ δ →
      (pts (Φ (tuple ![ℓ 0 i₁ s, ℓ 0 i₂ t, x₀])) ⊆ ⋃ j, legs (ℓ' j)) ∧
      (y e' ∈ pts (Φ (tuple ![ℓ 0 i₁ s, ℓ 0 i₂ t, x₀])) → s = 0 ∨ t = 0) ∧
      (∀ j, ∃ i t', 0 ≤ t' ∧ ℓ' j i t' ∈ pts (Φ (tuple ![ℓ 0 i₁ s, ℓ 0 i₂ t, x₀]))) ∧
      ∀ j i t', 0 ≤ t' → ℓ' j i t' ∈ pts (Φ (tuple ![ℓ 0 i₁ s, ℓ 0 i₂ t, x₀])) → t' < ε)
    (h2 : ∀ i u v, 0 < u → u < ε → |v| < ε →
      r ∈ pts (Φ.symm (tuple ![y e, ℓ' e' i u, fanArc (ℓ' 2) o o' v])) ∧
      (pts (Φ.symm (tuple ![y e, ℓ' e' i u, fanArc (ℓ' 2) o o' v]))).ncard = 3 ∧
      pts (Φ.symm (tuple ![y e, ℓ' e' i u, fanArc (ℓ' 2) o o' v])) ⊆ ⋃ j, U j)
    (h3 : y e ∈ pts (Φ (tuple ![ℓ 0 i₁ δ, ℓ 0 i₂ 0, x₀])))
    (h3' : y e' ∉ pts (Φ (tuple ![ℓ 0 i₁ δ, ℓ 0 i₂ 0, x₀])))
    (h4 : y e ∈ pts (Φ (tuple ![ℓ 0 i₁ 0, ℓ 0 i₂ δ, x₀])))
    (h4' : y e' ∉ pts (Φ (tuple ![ℓ 0 i₁ 0, ℓ 0 i₂ δ, x₀]))) : False := by
  have := hX.1
  have := hX.2.1
  have := hY.1
  have := hY.2.1
  let G : ℝ × ℝ → SymmetricProductSpace X 3 := fun z ↦ tuple ![ℓ 0 i₁ z.1, ℓ 0 i₂ z.2, x₀]
  let G' : Fin (k' e') → ℝ × ℝ → SymmetricProductSpace Y 3 := fun i z ↦
    tuple ![y e, ℓ' e' i z.1, fanArc (ℓ' 2) o o' z.2]
  have hG : Continuous G := by
    refine continuous_tuple.comp (continuous_pi fun l ↦ ?_)
    fin_cases l
    · exact ((h.fan 0).continuous _).comp continuous_fst
    · exact ((h.fan 0).continuous _).comp continuous_snd
    · exact continuous_const
  have hJ := (h'.fan 2).isArcAt ho
  have hG' : ∀ i, Continuous (G' i) := fun i ↦ by
    refine continuous_tuple.comp (continuous_pi fun l ↦ ?_)
    fin_cases l
    · exact continuous_const
    · exact ((h'.fan e').continuous _).comp continuous_fst
    · exact hJ.continuous.comp continuous_snd
  -- the connected family of sets which avoid `r`
  let S : Set (ℝ × ℝ) := insert (δ, 0) (insert (0, δ) (Ioc 0 δ ×ˢ Ioc 0 δ))
  have hS : IsPreconnected S := by
    refine (isPreconnected_Ioc.prod isPreconnected_Ioc).subset_closure
      (fun z hz ↦ Or.inr (Or.inr hz)) ?_
    rw [closure_prod_eq, closure_Ioc hδ.ne]
    exact insert_subset ⟨right_mem_Icc.2 hδ.le, left_mem_Icc.2 hδ.le⟩
      (insert_subset ⟨left_mem_Icc.2 hδ.le, right_mem_Icc.2 hδ.le⟩
        (prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self))
  have hSI : ∀ z ∈ S, 0 ≤ z.1 ∧ z.1 ≤ δ ∧ 0 ≤ z.2 ∧ z.2 ≤ δ := by
    rintro z (rfl | rfl | hz)
    · exact ⟨hδ.le, le_rfl, le_rfl, hδ.le⟩
    · exact ⟨le_rfl, hδ.le, hδ.le, le_rfl⟩
    · exact ⟨hz.1.1.le, hz.1.2, hz.2.1.le, hz.2.2⟩
  have h5 : IsPreconnected ((fun z ↦ Φ (G z)) '' S) :=
    hS.image _ (Φ.continuous.comp hG).continuousOn
  have h6 : ∀ C ∈ (fun z ↦ Φ (G z)) '' S, pts C ⊆ ⋃ j, legs (ℓ' j) := by
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨a1, a2, a3, a4⟩ := hSI z hz
    exact (h1 _ _ a1 a2 a3 a4).1
  have h7 : ∀ C ∈ (fun z ↦ Φ (G z)) '' S, y e' ∉ pts C := by
    rintro _ ⟨z, hz, rfl⟩ hzy
    rcases hz with rfl | rfl | hz
    · exact h3' hzy
    · exact h4' hzy
    · rcases (h1 _ _ hz.1.1.le hz.1.2 hz.2.1.le hz.2.2).2.1 hzy with h8 | h8
      · exact hz.1.1.ne' h8
      · exact hz.2.1.ne' h8
  have hb1 := h1 δ 0 hδ.le le_rfl le_rfl hδ.le
  have hb2 := h1 0 δ le_rfl hδ.le hδ.le le_rfl
  obtain ⟨i, u₁, hu₁, hi₁⟩ := hb1.2.2.1 e'
  obtain ⟨hu₁', u₂, hu₂, hi₂⟩ := exists_same_leg hY h' h5 h6 h7 (C₁ := Φ (G (δ, 0)))
    (C₂ := Φ (G (0, δ))) ⟨_, Or.inl rfl, rfl⟩ ⟨_, Or.inr (Or.inl rfl), rfl⟩ hu₁ hi₁
  obtain ⟨o₁, t₁, ht₁, ho₁⟩ := hb1.2.2.1 2
  obtain ⟨o₂, t₂, ht₂, ho₂⟩ := hb2.2.2.1 2
  have hu₁ε := hb1.2.2.2 _ _ _ hu₁ hi₁
  have hu₂ε := hb2.2.2.2 _ _ _ hu₂.le hi₂
  have ht₁ε := hb1.2.2.2 _ _ _ ht₁ ho₁
  have ht₂ε := hb2.2.2.2 _ _ _ ht₂ ho₂
  obtain ⟨v₁, hv₁, hv₁'⟩ := (h'.fan 2).exists_fanArc hy2 ho o₁ ht₁
  obtain ⟨v₂, hv₂, hv₂'⟩ := (h'.fan 2).exists_fanArc hy2 ho o₂ ht₂
  rw [← hv₁'] at ho₁
  rw [← hv₂'] at ho₂
  rw [← hv₁] at ht₁ε
  rw [← hv₂] at ht₂ε
  obtain ⟨U', hU', hℓU', hd'⟩ := h'.sep
  have hyU : y e ∈ U' e := (h'.fan e).zero ⟨0, by have := h'.two e; omega⟩ ▸ hℓU' e _ 0
  have hGe : ∀ (C : SymmetricProductSpace Y 3) u v, y e ∈ pts C → ℓ' e' i u ∈ pts C →
      fanArc (ℓ' 2) o o' v ∈ pts C → G' i (u, v) = C := fun C u v c1 c2 c3 ↦
    eq_tuple₃ (fun h8 : y e = ℓ' e' i u ↦ disjoint_left.1 (hd' e e' hee) hyU
        (by rw [h8]; exact hℓU' _ _ _))
      (fun h8 : y e = fanArc (ℓ' 2) o o' v ↦ disjoint_left.1 (hd' e 2 he) hyU
        (by rw [h8]; exact fanArc_mem (hℓU' 2) _))
      (fun h8 ↦ disjoint_left.1 (hd' e' 2 he') (hℓU' _ _ _) (h8 ▸ fanArc_mem (hℓU' 2) _))
      c1 c2 c3
  -- the connected family of sets with the element `r`
  let T : Set (ℝ × ℝ) := uIcc u₁ u₂ ×ˢ uIcc v₁ v₂
  have hT : IsPreconnected T := isPreconnected_uIcc.prod isPreconnected_uIcc
  have hTI : ∀ z ∈ T, 0 < z.1 ∧ z.1 < ε ∧ |z.2| < ε := by
    rintro ⟨u, v⟩ ⟨hu, hv⟩
    refine ⟨(lt_min hu₁' hu₂).trans_le hu.1, hu.2.trans_lt (max_lt hu₁ε hu₂ε), ?_⟩
    rw [abs_lt] at ht₁ε ht₂ε ⊢
    exact ⟨(lt_min ht₁ε.1 ht₂ε.1).trans_le hv.1, hv.2.trans_lt (max_lt ht₁ε.2 ht₂ε.2)⟩
  have hx1 : x₀ ∈ U 1 := by
    have h8 : ℓ 1 ⟨0, by have := h.two 1; omega⟩ 0 = x₀ := (h.fan 1).zero _
    rw [← h8]
    exact hℓU _ _ _
  have hr0 : ∀ i, ℓ 0 i 0 = r := (h.fan 0).zero
  have hne : ℓ 0 i₁ δ ≠ r := fun h8 ↦
    hδ.ne' ((h.fan 0).inj i₁ i₁ δ 0 hδ.le le_rfl (h8.trans (hr0 _).symm)).1
  have hD : ∀ B ∈ (fun z ↦ Φ.symm (G' i z)) '' T, r ∈ pts B ∧ (pts B).ncard = 3 := by
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨a1, a2, a3⟩ := hTI z hz
    exact ⟨(h2 i _ _ a1 a2 a3).1, (h2 i _ _ a1 a2 a3).2.1⟩
  obtain ⟨z, hz, hzU, hzr, hz'⟩ := exists_sameSide hX (b := r) (y := ℓ 0 i₁ δ)
    (B₁ := G (δ, 0)) (B₂ := G (0, δ))
    (hT.image _ (Φ.symm.continuous.comp (hG' i)).continuousOn) (Or.inr hD) (hU 0) (hU 1)
    (hd 0 1 (by decide)) (by
      rintro _ ⟨z, hz, rfl⟩ w hw
      obtain ⟨a1, a2, a3⟩ := hTI z hz
      obtain ⟨j, hj⟩ := mem_iUnion.1 ((h2 i _ _ a1 a2 a3).2.2 hw)
      fin_cases j
      · exact Or.inl hj
      · exact Or.inr hj)
    ⟨(u₁, v₁), ⟨left_mem_uIcc, left_mem_uIcc⟩, by
      change Φ.symm (G' i (u₁, v₁)) = _
      rw [hGe _ _ _ h3 hi₁ ho₁, Φ.symm_apply_apply]⟩
    ⟨(u₂, v₂), ⟨right_mem_uIcc, right_mem_uIcc⟩, by
      change Φ.symm (G' i (u₂, v₂)) = _
      rw [hGe _ _ _ h4 hi₂ ho₂, Φ.symm_apply_apply]⟩
    (by rw [pts_tuple₃]; exact Or.inl rfl) (hℓU _ _ _) hne
  rw [pts_tuple₃] at hz
  rcases hz with hz | hz | hz
  · exact hzr (hz.trans (hr0 _))
  · have hz2 : z = ℓ 0 i₂ δ := hz
    rw [hz2] at hz'
    exact hz' ((h.fan 0).mem_arcHull hX hi hδ.le hδ.le)
  · exact disjoint_left.1 (hd 0 1 (by decide)) hzU ((mem_singleton_iff.1 hz) ▸ hx1)

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
