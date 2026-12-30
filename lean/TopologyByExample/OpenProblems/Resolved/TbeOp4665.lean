/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
import TopologyByExample.OpenProblems.Resolved.CpProjectiveProjection
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.TinyBundle001

/-!
# Small closures from second pointwise function spaces

Let `X` and `Y` be Tychonoff spaces with `C_p(C_p(X))` homeomorphic to `C_p(C_p(Y))`, and let `κ`
be an infinite cardinal. If every subset of `X` of size at most `κ` has closure of size at most `κ`,
then the same holds in `Y`.

The functions in `C_p(C_p(X))` which depend only on the values on a set `D` form a copy of the
function space of the space of restrictions to the closure of `D`. A closing-off argument, using
that every member of `C_p(C_p(X))` depends on countably many points, matches such a subspace of
`C_p(C_p(X))` with one of `C_p(C_p(Y))`. The finite-witness decomposition and Baire category then
bound the size of the closure.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp3534
open TopologyByExample.OpenProblems.Solutions.TbeOp0843

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4665

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The functions on `C_p(X)` which only depend on the values on `D`. -/
private def H (D : Set X) : Set (CpSpace (CpSpace X)) :=
  {h | ∀ u v : CpSpace X, (∀ x ∈ D, u.val x = v.val x) → h.val u = h.val v}

private theorem H_mono {D E : Set X} (h : D ⊆ E) : H D ⊆ H E :=
  fun _ hf u v huv ↦ hf u v fun x hx ↦ huv x (h hx)

private theorem isClosed_H (D : Set X) : IsClosed (H D) := by
  have he : H D = ⋂ u : CpSpace X, ⋂ v : CpSpace X, ⋂ (_ : ∀ x ∈ D, u.val x = v.val x),
      {h : CpSpace (CpSpace X) | h.val u = h.val v} := by
    ext h
    simp only [mem_iInter, mem_ofPred_eq, H]
  rw [he]
  exact isClosed_iInter fun u ↦ isClosed_iInter fun v ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_eval u) (continuous_eval v)

private theorem interpolate [T35Space X] (s : Finset X) (f : X → ℝ) :
    ∃ g : CpSpace X, ∀ x ∈ s, g.val x = f x := by
  obtain ⟨g, hg⟩ := PointwiseFunctionSpace.exists_interpolant s.finite_toSet f
  exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, hg⟩

private theorem ccc_cp [T35Space X] :
    ∀ S : Set (Set (CpSpace X)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  ccc_of_isDenseInducing Resolved.CpProjective.dense_cp
    (ccc_pi_of_separable (Y := fun _ : X ↦ ℝ))

/-- A nonempty open set of small oscillation which is determined by the coordinates in `s`. -/
private def Flat (h : CpSpace (CpSpace X)) (n : ℕ) (U : Set (CpSpace X)) (s : Finset X) : Prop :=
  (∀ w z : CpSpace X, w ∈ U → (∀ x ∈ s, z.val x = w.val x) → z ∈ U) ∧
    ∀ w ∈ U, ∀ z ∈ U, |h.val w - h.val z| < 1 / ((n : ℝ) + 1)

private theorem exists_flat (h : CpSpace (CpSpace X)) (n : ℕ) (u : CpSpace X) :
    ∃ (s : Finset X) (δ : ℝ), 0 < δ ∧
      Flat h n {w | ∀ x ∈ s, |w.val x - u.val x| < δ} s := by
  have hn : (0 : ℝ) < 1 / ((n : ℝ) + 1) / 2 := by positivity
  let O := {w : CpSpace X | |h.val w - h.val u| < 1 / ((n : ℝ) + 1) / 2}
  have hO : IsOpen O := isOpen_lt (h.property.sub continuous_const).abs continuous_const
  have hu : u ∈ O := by
    change |h.val u - h.val u| < _
    rwa [sub_self, abs_zero]
  obtain ⟨s, V, hV, hs⟩ := exists_finset_of_isOpen hO hu
  have hm : (⋂ x ∈ s, (fun t : ℝ ↦ u.val x + t) ⁻¹' V x) ∈ 𝓝 (0 : ℝ) := by
    refine (isOpen_biInter_finset fun x hx ↦
      (hV x hx).1.preimage (continuous_const.add continuous_id)).mem_nhds
      (mem_iInter₂.mpr fun x hx ↦ ?_)
    change u.val x + 0 ∈ V x
    rw [add_zero]
    exact (hV x hx).2
  obtain ⟨δ, hδ, hb⟩ := Metric.mem_nhds_iff.mp hm
  have hsub : ∀ w : CpSpace X, (∀ x ∈ s, |w.val x - u.val x| < δ) → w ∈ O := by
    intro w hw
    refine hs w fun x hx ↦ ?_
    have := mem_iInter₂.mp (hb (show w.val x - u.val x ∈ Metric.ball 0 δ by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero]
      exact hw x hx)) x hx
    simpa only [mem_preimage, add_sub_cancel] using this
  refine ⟨s, δ, hδ, fun w z hw hz x hx ↦ ?_, fun w hw z hz ↦ ?_⟩
  · rw [hz x hx]
    exact hw x hx
  · have h1 : |h.val w - h.val u| < 1 / ((n : ℝ) + 1) / 2 := hsub w hw
    have h2 : |h.val z - h.val u| < 1 / ((n : ℝ) + 1) / 2 := hsub z hz
    have h3 := abs_sub_le (h.val w) (h.val u) (h.val z)
    rw [abs_sub_comm (h.val u)] at h3
    linarith

/-- Every function on `C_p(X)` in `C_p(C_p(X))` depends on countably many points. -/
private theorem countable_support [T35Space X] (h : CpSpace (CpSpace X)) :
    ∃ D : Set X, D.Countable ∧ h ∈ H D := by
  classical
  have fam (n : ℕ) : ∃ D : Set X, D.Countable ∧ ∀ u v : CpSpace X,
      (∀ x ∈ D, u.val x = v.val x) → |h.val u - h.val v| < 3 * (1 / ((n : ℝ) + 1)) := by
    let good : Set (Set (CpSpace X)) := {U | IsOpen U ∧ U.Nonempty ∧ ∃ s, Flat h n U s}
    obtain ⟨M, hM⟩ : ∃ M, Maximal (fun M ↦ M ⊆ good ∧ M.PairwiseDisjoint id) M := by
      refine zorn_subset {M | M ⊆ good ∧ M.PairwiseDisjoint id} fun c hc hch ↦
        ⟨⋃₀ c, ⟨sUnion_subset fun M hM ↦ (hc hM).1, ?_⟩, fun M hM ↦ subset_sUnion_of_mem hM⟩
      exact (pairwiseDisjoint_sUnion hch.directedOn).mpr fun M hM ↦ (hc hM).2
    have hMc : M.Countable :=
      ccc_cp M (fun U hU ↦ ⟨(hM.prop.1 hU).1, (hM.prop.1 hU).2.1⟩) hM.prop.2
    choose! s hs using fun U (hU : U ∈ M) ↦ (hM.prop.1 hU).2.2
    refine ⟨⋃ U ∈ M, ↑(s U), hMc.biUnion fun U _ ↦ (s U).countable_toSet, fun u v huv ↦ ?_⟩
    obtain ⟨s₁, δ₁, hδ₁, f₁⟩ := exists_flat h n u
    obtain ⟨s₂, δ₂, hδ₂, f₂⟩ := exists_flat h n v
    let t := s₁ ∪ s₂
    let δ := min δ₁ δ₂
    have hδ : 0 < δ := lt_min hδ₁ hδ₂
    let B (a : CpSpace X) : Set (CpSpace X) := {w | ∀ x ∈ t, |w.val x - a.val x| < δ}
    have hBo (a : CpSpace X) : IsOpen (B a) := by
      have he : B a = ⋂ x ∈ t, {w : CpSpace X | |w.val x - a.val x| < δ} := by
        ext w
        simp only [B, mem_ofPred_eq, mem_iInter]
      rw [he]
      exact isOpen_biInter_finset fun x _ ↦
        isOpen_lt ((continuous_eval x).sub continuous_const).abs continuous_const
    have hBa (a : CpSpace X) : a ∈ B a := fun x _ ↦ by rwa [sub_self, abs_zero]
    have hflat : ∀ w ∈ B u, ∀ z ∈ B u, |h.val w - h.val z| < 1 / ((n : ℝ) + 1) :=
      fun w hw z hz ↦ f₁.2 w
        (fun x hx ↦ (hw x (Finset.mem_union_left _ hx)).trans_le (min_le_left _ _)) z
        (fun x hx ↦ (hz x (Finset.mem_union_left _ hx)).trans_le (min_le_left _ _))
    have hflat' : ∀ w ∈ B v, ∀ z ∈ B v, |h.val w - h.val z| < 1 / ((n : ℝ) + 1) :=
      fun w hw z hz ↦ f₂.2 w
        (fun x hx ↦ (hw x (Finset.mem_union_right _ hx)).trans_le (min_le_right _ _)) z
        (fun x hx ↦ (hz x (Finset.mem_union_right _ hx)).trans_le (min_le_right _ _))
    have hBg : B u ∈ good := ⟨hBo u, ⟨u, hBa u⟩, t,
      fun w z hw hz x hx ↦ by rw [hz x hx]; exact hw x hx, hflat⟩
    have hmeet : ∃ U ∈ M, (U ∩ B u).Nonempty := by
      by_contra! hn
      have hins : insert (B u) M ⊆ good ∧ (insert (B u) M).PairwiseDisjoint id := by
        refine ⟨insert_subset hBg hM.prop.1, hM.prop.2.insert fun U hU _ ↦ ?_⟩
        exact (disjoint_iff_inter_eq_empty.mpr (hn U hU)).symm
      have hmem : B u ∈ M := hM.le_of_ge hins (subset_insert _ _) (mem_insert _ _)
      exact (hn _ hmem).subset ⟨hBa u, hBa u⟩
    obtain ⟨U, hU, w, hwU, hwu⟩ := hmeet
    obtain ⟨z, hz⟩ := interpolate (s U ∪ t)
      (fun x ↦ if x ∈ s U then w.val x else v.val x)
    have hzU : z ∈ U := (hs U hU).1 w z hwU fun x hx ↦ by
      rw [hz x (Finset.mem_union_left _ hx), ite_eq_left hx]
    have hzv : z ∈ B v := by
      intro x hx
      rw [hz x (Finset.mem_union_right _ hx)]
      split_ifs with hxs
      · rw [← huv x (mem_biUnion hU hxs)]
        exact hwu x hx
      · rwa [sub_self, abs_zero]
    have h1 := hflat u (hBa u) w hwu
    have h2 := (hs U hU).2 w hwU z hzU
    have h3 := hflat' z hzv v (hBa v)
    have h4 := abs_sub_le (h.val u) (h.val w) (h.val v)
    have h5 := abs_sub_le (h.val w) (h.val z) (h.val v)
    linarith
  choose D hD hb using fam
  refine ⟨⋃ n, D n, countable_iUnion hD, fun u v huv ↦ ?_⟩
  by_contra hne
  have hpos : 0 < |h.val u - h.val v| := abs_pos.mpr (sub_ne_zero.mpr hne)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show (0 : ℝ) < |h.val u - h.val v| / 3 by positivity)
  have := hb n u v fun x hx ↦ huv x (mem_iUnion.mpr ⟨n, hx⟩)
  linarith

/-- Codes for interpolation polynomials with rational coefficients. -/
private abbrev Code (D : Type) : Type :=
  Σ n : ℕ, Fin n → ℚ × (Fin n → Option (D × ℚ × ℚ))

private def factor (u : CpSpace X) : Option (X × ℝ × ℝ) → ℝ
  | none => 1
  | some t => (u.val t.1 - t.2.1) * t.2.2

private def value {n : ℕ} (σ : Fin n → Fin n → Option X) (θ : Fin n → ℝ × (Fin n → ℝ × ℝ))
    (u : CpSpace X) : ℝ :=
  ∑ i, (θ i).1 * ∏ j, factor u ((σ i j).map fun d ↦ (d, (θ i).2 j))

private theorem continuous_value_right {n : ℕ} (σ : Fin n → Fin n → Option X)
    (θ : Fin n → ℝ × (Fin n → ℝ × ℝ)) : Continuous (value σ θ) := by
  refine continuous_finsetSum _ fun i _ ↦ continuous_const.mul
    (continuous_finsetProd _ fun j _ ↦ ?_)
  cases σ i j with
  | none => exact continuous_const
  | some d => exact ((continuous_eval d).sub continuous_const).mul continuous_const

private theorem continuous_value_left {n : ℕ} (σ : Fin n → Fin n → Option X) (u : CpSpace X) :
    Continuous fun θ ↦ value σ θ u := by
  refine continuous_finsetSum _ fun i _ ↦ (continuous_apply i).fst.mul
    (continuous_finsetProd _ fun j _ ↦ ?_)
  cases σ i j with
  | none => exact continuous_const
  | some d =>
    change Continuous fun θ : Fin n → ℝ × (Fin n → ℝ × ℝ) ↦
      (u.val d - ((θ i).2 j).1) * ((θ i).2 j).2
    have h : Continuous fun θ : Fin n → ℝ × (Fin n → ℝ × ℝ) ↦ (θ i).2 j :=
      (continuous_apply j).comp (continuous_snd.comp (continuous_apply i))
    exact (continuous_const.sub (continuous_fst.comp h)).mul (continuous_snd.comp h)

private def polyValue {D : Set X} (c : Code D) (u : CpSpace X) : ℝ :=
  ∑ i : Fin c.1, ((c.2 i).1 : ℝ) *
    ∏ j : Fin c.1, factor u (((c.2 i).2 j).map fun t ↦ (t.1.val, (t.2.1 : ℝ), (t.2.2 : ℝ)))

/-- The polynomial with the given code. -/
private def poly {D : Set X} (c : Code D) : CpSpace (CpSpace X) :=
  ⟨polyValue c, by
    refine continuous_finsetSum _ fun i _ ↦ continuous_const.mul
      (continuous_finsetProd _ fun j _ ↦ ?_)
    cases (c.2 i).2 j with
    | none => exact continuous_const
    | some t => exact ((continuous_eval t.1.val).sub continuous_const).mul continuous_const⟩

private theorem poly_mem {D : Set X} (c : Code D) : poly c ∈ H D := by
  intro u v huv
  change polyValue c u = polyValue c v
  refine Finset.sum_congr rfl fun i _ ↦ congrArg _ (Finset.prod_congr rfl fun j _ ↦ ?_)
  cases (c.2 i).2 j with
  | none => rfl
  | some t => exact congrArg (fun r ↦ (r - (t.2.1 : ℝ)) * (t.2.2 : ℝ)) (huv _ t.1.property)

private theorem range_poly_mono {D E : Set X} (h : D ⊆ E) :
    range (poly (D := D)) ⊆ range (poly (D := E)) := by
  rintro _ ⟨c, rfl⟩
  refine ⟨⟨c.1, fun i ↦ ((c.2 i).1, fun j ↦
    ((c.2 i).2 j).map fun t ↦ (inclusion h t.1, t.2))⟩, ?_⟩
  refine Subtype.ext (funext fun u ↦ ?_)
  change polyValue (D := E) _ u = polyValue c u
  refine Finset.sum_congr rfl fun i _ ↦ congrArg _ (Finset.prod_congr rfl fun j _ ↦ ?_)
  change factor u (Option.map _ (Option.map _ _)) = _
  rw [Option.map_map]
  rfl

private theorem mk_code {D : Type} {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hD : #D ≤ κ) :
    #(Code D) ≤ κ := by
  have hq : #ℚ ≤ κ := mk_le_aleph0.trans hk
  have h1 : #(Option (D × ℚ × ℚ)) ≤ κ := by
    simp only [mk_option, mk_prod, lift_id]
    exact add_le_of_le hk (mul_le_of_le hk hD (mul_le_of_le hk hq hq))
      (one_le_aleph0.trans hk)
  have h2 (n : ℕ) : #(Fin n → ℚ × (Fin n → Option (D × ℚ × ℚ))) ≤ κ := by
    refine mk_choices hk fun _ ↦ ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le hk hq (mk_choices hk fun _ ↦ h1)
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le hk (mk_le_aleph0.trans hk) ?_)
  exact ciSup_le' h2

/-- Polynomials in finitely many points of `D` are dense in `H D`. -/
private theorem dense_poly {D : Set X} {h : CpSpace (CpSpace X)} (hh : h ∈ H D)
    {O : Set (CpSpace (CpSpace X))} (hO : IsOpen O) (hhO : h ∈ O) :
    ∃ s : Finset X, ↑s ⊆ D ∧ (O ∩ range (poly (D := (s : Set X)))).Nonempty := by
  classical
  obtain ⟨T, V, hV, hT⟩ := exists_finset_of_isOpen hO hhO
  let r (u : CpSpace X) : D → ℝ := fun d ↦ u.val d.val
  let W : Finset (D → ℝ) := T.image r
  let e := W.equivFin
  have hrep (i : Fin W.card) : ∃ u : CpSpace X, r u = (e.symm i).val := by
    obtain ⟨u, -, hu⟩ := Finset.mem_image.mp (e.symm i).property
    exact ⟨u, hu⟩
  choose a ha using hrep
  have hsep (i j : Fin W.card) (hij : i ≠ j) : ∃ d : D, r (a i) d ≠ r (a j) d := by
    by_contra! hc
    refine hij (e.symm.injective (Subtype.ext ?_))
    rw [← ha i, ← ha j]
    exact funext hc
  choose d hd using hsep
  let σ (i j : Fin W.card) : Option X := if hij : i = j then none else some (d i j hij).val
  let θ (i : Fin W.card) : ℝ × (Fin W.card → ℝ × ℝ) :=
    (h.val (a i), fun j ↦ if hij : i = j then (0, 0) else
      ((a j).val (d i j hij).val, ((a i).val (d i j hij).val - (a j).val (d i j hij).val)⁻¹))
  have hval : ∀ u ∈ T, value σ θ u = h.val u := by
    intro u hu
    let k : Fin W.card := e ⟨r u, Finset.mem_image_of_mem r hu⟩
    have hk : r (a k) = r u := by rw [ha k]; simp only [k, Equiv.symm_apply_apply]
    have hku (x : X) (hx : x ∈ D) : u.val x = (a k).val x := (congrFun hk ⟨x, hx⟩).symm
    have hhk : h.val u = h.val (a k) := hh u (a k) hku
    rw [hhk, value, Finset.sum_eq_single k]
    · have : (∏ j, factor u ((σ k j).map fun x ↦ (x, (θ k).2 j))) = 1 := by
        refine Finset.prod_eq_one fun j _ ↦ ?_
        by_cases hkj : k = j
        · simp only [σ, dite_eq_left hkj, Option.map_none, factor]
        · simp only [σ, θ, dite_eq_right hkj, Option.map_some, factor]
          rw [hku _ (d k j hkj).property]
          exact mul_inv_cancel₀ (sub_ne_zero.mpr (hd k j hkj))
      rw [this, mul_one]
    · intro i _ hik
      refine mul_eq_zero_of_right _ (Finset.prod_eq_zero (Finset.mem_univ k) ?_)
      simp only [σ, θ, dite_eq_right hik, Option.map_some, factor]
      rw [hku _ (d i k hik).property, sub_self, zero_mul]
    · exact fun hk' ↦ (hk' (Finset.mem_univ k)).elim
  let cast (q : Fin W.card → ℚ × (Fin W.card → ℚ × ℚ)) :
      Fin W.card → ℝ × (Fin W.card → ℝ × ℝ) :=
    Pi.map (fun _ ↦ Prod.map ((↑) : ℚ → ℝ)
      (Pi.map fun _ : Fin W.card ↦ Prod.map ((↑) : ℚ → ℝ) ((↑) : ℚ → ℝ))) q
  have hdense : DenseRange cast :=
    DenseRange.piMap fun _ ↦ Rat.denseRange_cast.prodMap
      (DenseRange.piMap fun _ ↦ Rat.denseRange_cast.prodMap Rat.denseRange_cast)
  let U : Set (Fin W.card → ℝ × (Fin W.card → ℝ × ℝ)) := ⋂ u ∈ T, {t | value σ t u ∈ V u}
  have hUo : IsOpen U := isOpen_biInter_finset fun u hu ↦
    (hV u hu).1.preimage (continuous_value_left σ u)
  have hθ : θ ∈ U := mem_iInter₂.mpr fun u hu ↦ by
    change value σ θ u ∈ V u
    rw [hval u hu]
    exact (hV u hu).2
  obtain ⟨q, hq⟩ := hdense.exists_mem_open hUo ⟨θ, hθ⟩
  let s : Finset X := (Finset.univ.biUnion fun i ↦ Finset.univ.biUnion fun j ↦ (σ i j).toFinset)
  have hs (i j : Fin W.card) (x : X) (hx : σ i j = some x) : x ∈ s :=
    Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, Finset.mem_biUnion.mpr
      ⟨j, Finset.mem_univ _, by rw [hx]; exact Finset.mem_singleton_self x⟩⟩
  have hsD : (s : Set X) ⊆ D := by
    intro x hx
    obtain ⟨i, -, hx⟩ := Finset.mem_biUnion.mp hx
    obtain ⟨j, -, hx⟩ := Finset.mem_biUnion.mp hx
    rw [Option.mem_toFinset] at hx
    by_cases hij : i = j
    · simp only [σ, dite_eq_left hij, Option.mem_def, reduceCtorEq] at hx
    · simp only [σ, dite_eq_right hij, Option.mem_def, Option.some.injEq] at hx
      exact hx ▸ (d i j hij).property
  let c : Code (s : Set X) := ⟨W.card, fun i ↦ ((q i).1, fun j ↦
    (σ i j).pmap (fun x hx ↦ (⟨x, hx⟩, (q i).2 j)) fun x hx ↦ hs i j x hx)⟩
  refine ⟨s, hsD, poly c, hT _ fun u hu ↦ ?_, c, rfl⟩
  have he : (poly c).val u = value σ (cast q) u := by
    change polyValue c u = value σ (cast q) u
    refine Finset.sum_congr rfl fun i _ ↦ congrArg _ (Finset.prod_congr rfl fun j _ ↦ ?_)
    have key (o : Option X) (ho : ∀ x ∈ o, x ∈ (s : Set X)) :
        (o.pmap (fun x hx ↦ ((⟨x, hx⟩ : (s : Set X)), (q i).2 j)) ho).map
          (fun t ↦ (t.1.val, (t.2.1 : ℝ), (t.2.2 : ℝ))) =
        o.map fun d ↦ (d, (cast q i).2 j) := by
      cases o <;> rfl
    exact congrArg (factor u) (key (σ i j) _)
  rw [he]
  exact mem_iInter₂.mp hq u hu

/-- A homeomorphism carries `H A` into `H B` if it does so for the polynomials. -/
private theorem maps_H (e : CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y))
    (A : ℕ → Set X) (hA : Monotone A) (B : Set Y)
    (h : ∀ n, ∀ p ∈ range (poly (D := A n)), e p ∈ H B) :
    MapsTo e (H (⋃ n, A n)) (H B) := by
  intro f hf
  refine (isClosed_H B).closure_subset (mem_closure_iff.mpr fun O hO hfO ↦ ?_)
  obtain ⟨s, hs, p, hpO, hp⟩ := dense_poly hf (hO.preimage e.continuous) hfO
  obtain ⟨n, hn⟩ := hA.directed_le.exists_mem_subset_of_finset_subset_biUnion hs
  exact ⟨e p, hpO, h n p (range_poly_mono hn hp)⟩

private def res (F : Set X) (u : CpSpace X) : F → ℝ := fun x ↦ u.val x.val

/-- The restrictions to `F` of the continuous functions. -/
private abbrev Tr (F : Set X) : Type := range (res F)

private def toTr (F : Set X) : CpSpace X → Tr F := rangeFactorization (res F)

private theorem continuous_toTr (F : Set X) : Continuous (toTr F) :=
  (continuous_pi fun x : F ↦ continuous_eval x.val).subtype_mk _

private theorem surjective_toTr (F : Set X) : Surjective (toTr F) :=
  rangeFactorization_surjective

private theorem isOpenMap_toTr [T35Space X] {F : Set X} (hF : IsClosed F) :
    IsOpenMap (toTr F) := by
  classical
  intro U hU
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ ⟨u, hu, rfl⟩
  obtain ⟨s, V, hV, hs⟩ := exists_finset_of_isOpen hU hu
  have bump (x : X) : ∃ φ : X → ℝ, Continuous φ ∧ (x ∉ F → φ x = 1) ∧
      (∀ y ∈ F, x ∉ F → φ y = 0) ∧ ∀ y ∈ s, y ≠ x → x ∉ F → φ y = 0 := by
    by_cases hx : x ∈ F
    · exact ⟨0, continuous_const, fun h ↦ (h hx).elim, fun _ _ h ↦ (h hx).elim,
        fun _ _ _ h ↦ (h hx).elim⟩
    have hc : IsClosed (F ∪ ↑(s.erase x)) := hF.union (s.erase x).finite_toSet.isClosed
    obtain ⟨g, hg, h0, h1⟩ := CompletelyRegularSpace.completely_regular x _ hc
      (by simp [hx])
    have hz : ∀ y ∈ F ∪ ↑(s.erase x), 1 - (g y : ℝ) = 0 := fun y hy ↦ by
      rw [h1 hy, Pi.one_apply, Icc.coe_one, sub_self]
    refine ⟨fun y ↦ 1 - (g y : ℝ), continuous_const.sub (continuous_subtypeVal.comp hg),
      fun _ ↦ by simp only [h0, Icc.coe_zero, sub_zero], fun y hy _ ↦ hz y (Or.inl hy),
      fun y hy hne _ ↦ hz y (Or.inr (Finset.mem_erase.mpr ⟨hne, hy⟩))⟩
  choose φ hφ h1 hF0 hs0 using bump
  let W : Set (Tr F) := ⋂ x ∈ s, {p | ∀ hx : x ∈ F, p.val ⟨x, hx⟩ ∈ V x}
  have hWo : IsOpen W := by
    refine isOpen_biInter_finset fun x hx ↦ ?_
    by_cases hxF : x ∈ F
    · have he : {p : Tr F | ∀ h : x ∈ F, p.val ⟨x, h⟩ ∈ V x} =
          (fun p : Tr F ↦ p.val ⟨x, hxF⟩) ⁻¹' V x := by
        ext p
        exact ⟨fun h ↦ h hxF, fun h _ ↦ h⟩
      rw [he]
      exact (hV x hx).1.preimage ((continuous_apply _).comp continuous_subtypeVal)
    · have he : {p : Tr F | ∀ h : x ∈ F, p.val ⟨x, h⟩ ∈ V x} = Set.univ :=
        eq_univ_of_forall fun _ h ↦ (hxF h).elim
      rw [he]
      exact isOpen_univ
  refine mem_of_superset (hWo.mem_nhds (mem_iInter₂.mpr fun x hx _ ↦ (hV x hx).2)) ?_
  intro p hp
  obtain ⟨v, rfl⟩ := surjective_toTr F p
  let w : CpSpace X := ⟨fun y ↦ v.val y +
      ∑ x ∈ s.filter (· ∉ F), (u.val x - v.val x) * φ x y,
    v.property.add (continuous_finsetSum _ fun x _ ↦ continuous_const.mul (hφ x))⟩
  have hwF : ∀ y ∈ F, w.val y = v.val y := by
    intro y hy
    change v.val y + _ = _
    rw [Finset.sum_eq_zero, add_zero]
    intro x hx
    rw [hF0 x y hy (Finset.mem_filter.mp hx).2, mul_zero]
  refine ⟨w, hs w fun y hy ↦ ?_, Subtype.ext (funext fun x ↦ hwF x.val x.property)⟩
  by_cases hyF : y ∈ F
  · rw [hwF y hyF]
    exact mem_iInter₂.mp hp y hy hyF
  have hwy : w.val y = u.val y := by
    change v.val y + _ = _
    rw [Finset.sum_eq_single y]
    · rw [h1 y hyF, mul_one, add_sub_cancel]
    · intro x hx hxy
      rw [hs0 x y hy hxy.symm (Finset.mem_filter.mp hx).2, mul_zero]
    · exact fun h ↦ (h (Finset.mem_filter.mpr ⟨hy, hyF⟩)).elim
  rw [hwy]
  exact (hV y hy).2

private def pull (F : Set X) (g : CpSpace (Tr F)) : CpSpace (CpSpace X) :=
  ⟨fun u ↦ g.val (toTr F u), g.property.comp (continuous_toTr F)⟩

private theorem isEmbedding_pull (F : Set X) : IsEmbedding (pull F) := by
  refine ⟨?_, fun g g' h ↦ Subtype.ext (funext fun p ↦ ?_)⟩
  · have hc : Continuous (pull F) :=
      (continuous_pi fun u ↦ continuous_eval (toTr F u)).subtype_mk _
    choose σ hσ using surjective_toTr F
    have h : IsEmbedding fun (φ : Tr F → ℝ) (u : CpSpace X) ↦ φ (toTr F u) :=
      Function.LeftInverse.isEmbedding (f := fun ψ p ↦ ψ (σ p))
        (fun φ ↦ funext fun p ↦ congrArg φ (hσ p))
        (continuous_pi fun p ↦ continuous_apply (σ p))
        (continuous_pi fun u ↦ continuous_apply (toTr F u))
    have hv : IsInducing fun g : CpSpace (Tr F) ↦ g.val := ⟨rfl⟩
    exact IsInducing.of_comp hc continuous_subtypeVal (h.isInducing.comp hv)
  · obtain ⟨u, rfl⟩ := surjective_toTr F p
    exact congrArg (fun f : CpSpace (CpSpace X) ↦ f.val u) h

private theorem range_pull [T35Space X] {F : Set X} (hF : IsClosed F) :
    range (pull F) = H F := by
  refine Subset.antisymm ?_ fun h hh ↦ ?_
  · rintro _ ⟨g, rfl⟩ u v huv
    exact congrArg g.val (Subtype.ext (funext fun x ↦ huv x.val x.property))
  · choose σ hσ using surjective_toTr F
    have he (u : CpSpace X) : h.val (σ (toTr F u)) = h.val u :=
      hh _ _ fun x hx ↦ congrFun (congrArg Subtype.val (hσ (toTr F u))) ⟨x, hx⟩
    have hq : IsQuotientMap (toTr F) :=
      (isOpenMap_toTr hF).isQuotientMap (continuous_toTr F) (surjective_toTr F)
    have hc : Continuous fun p ↦ h.val (σ p) := by
      refine hq.continuous_iff.mpr ?_
      exact h.property.congr fun u ↦ (he u).symm
    exact ⟨⟨_, hc⟩, Subtype.ext (funext he)⟩

private theorem H_closure (D : Set X) : H (closure D) = H D := by
  refine Subset.antisymm (fun h hh u v huv ↦ ?_) (H_mono subset_closure)
  exact hh u v (EqOn.closure (show EqOn u.val v.val D from huv) u.property v.property)

private noncomputable def cpHomeo [T35Space X] (D : Set X) : CpSpace (Tr (closure D)) ≃ₜ H D :=
  (isEmbedding_pull (closure D)).toHomeomorph.trans
    (Homeomorph.setCongr ((range_pull isClosed_closure).trans (H_closure D)))

private theorem character_of_inducing {P Q : Type} [TopologicalSpace P] [TopologicalSpace Q]
    {κ : Cardinal.{0}} {f : P → Q} (hf : IsInducing f) (h : CharacterBound (Set.univ : Set Q) κ) :
    CharacterBound (Set.univ : Set P) κ := by
  intro a _
  obtain ⟨I, hI, V, hV, hb⟩ := h (f a) (mem_univ _)
  refine ⟨I, hI, fun i ↦ f ⁻¹' V i, fun i ↦ ⟨(hV i).1.preimage hf.continuous, (hV i).2⟩,
    fun O hO ha ↦ ?_⟩
  obtain ⟨W, hW, rfl⟩ := hf.isOpen_iff.mp hO
  obtain ⟨i, hi⟩ := hb W hW ha
  exact ⟨i, fun p hp ↦ hi ⟨hp.1, mem_univ _⟩⟩

private theorem character_tr (F : Set X) {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hF : #F ≤ κ) :
    CharacterBound (Set.univ : Set (Tr F)) κ := by
  let t : TopologicalSpace F := ⊥
  have : DiscreteTopology F := ⟨rfl⟩
  let f (p : Tr F) : CpSpace F := ⟨p.val, continuous_of_discreteTopology⟩
  have hf : IsInducing f := by
    have hc : Continuous f := continuous_subtypeVal.subtype_mk _
    have hv : Continuous fun g : CpSpace F ↦ g.val := continuous_subtypeVal
    exact IsInducing.of_comp hc hv IsInducing.subtypeVal
  exact character_of_inducing hf (character_cp F hk hF)

/-- A bound on character on the members of a countable cover of the space of restrictions to `F`
bounds the size of `F`. -/
private theorem mk_le_of_trace_cover [T35Space Y] {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (F : Set Y)
    (S : ℕ × ℕ → Set (Tr F)) (h : ∀ i, CharacterBound (S i) κ) (cover : ∀ p, ∃ i, p ∈ S i) :
    #F ≤ κ := by
  classical
  obtain ⟨i, a, ha, r, hr, hsp⟩ := spikes (fun i ↦ toTr F ⁻¹' S i)
    (fun f ↦ cover (toTr F f))
  obtain ⟨I, hI, V, hV, hbase⟩ := h i (toTr F a) ha
  choose W hW he using fun j ↦ isOpen_induced_iff.mp (hV j).1
  choose G u hu hG using fun j ↦ isOpen_pi_iff.mp (hW j) (toTr F a).val
    ((he j).symm.subset (hV j).2)
  have hsub : (Set.univ : Set F) ⊆ ⋃ j, (↑(G j) : Set F) := by
    intro x _
    obtain ⟨j, hj⟩ := hbase {p : Tr F | p.val x < a.val x.val + r / 2}
      (isOpen_lt ((continuous_apply x).comp continuous_subtypeVal) continuous_const) (by
        change a.val x.val < a.val x.val + r / 2
        linarith)
    refine mem_iUnion.mpr ⟨j, ?_⟩
    by_contra hx
    let w : Y → ℝ := update a.val x.val (a.val x.val + r)
    have hw : (fun y : F ↦ w y.val) ∈ W j := by
      apply hG j
      intro y hy
      have hne : y.val ≠ x.val := fun e ↦ hx (Subtype.ext e ▸ hy)
      change update a.val x.val (a.val x.val + r) y.val ∈ u j y
      rw [update_of_ne hne]
      exact (hu j y hy).2
    have hres : Continuous fun (g : Y → ℝ) (y : F) ↦ g y.val :=
      continuous_pi fun y ↦ continuous_apply y.val
    obtain ⟨_, ⟨hw', hgt⟩, b, hb, rfl⟩ := mem_closure_iff.mp (hsp x.val)
      ((fun g : Y → ℝ ↦ fun y : F ↦ g y.val) ⁻¹' W j ∩ {g | a.val x.val + r / 2 < g x.val})
      (((hW j).preimage hres).inter (isOpen_lt continuous_const (continuous_apply x.val)))
      ⟨hw, by
        change a.val x.val + r / 2 < update a.val x.val (a.val x.val + r) x.val
        rw [update_self]
        linarith⟩
    have hbV : toTr F b ∈ V j := (he j).subset hw'
    have hlt : b.val x.val < a.val x.val + r / 2 := hj ⟨hbV, hb⟩
    exact not_lt_of_ge hlt.le hgt
  have := mk_le_mk_of_subset hsub
  rw [mk_univ] at this
  exact this.trans ((mk_iUnion_le _).trans (mul_le_of_le hk hI
    (ciSup_le' fun j ↦ mk_le_aleph0.trans hk)))

theorem proved : TkachukCpVol4.CpCpHomeoPreservesKappaScattered := by
  rintro X Y _ _ κ _ _ hk hX ⟨e⟩ B₀ hB₀
  choose dX hdXc hdX using countable_support (X := X)
  choose dY hdYc hdY using countable_support (X := Y)
  let step (p : Set X × Set Y) : Set X × Set Y :=
    (p.1 ∪ ⋃ q ∈ range (poly (D := p.2)), dX (e.symm q),
      p.2 ∪ ⋃ q ∈ range (poly (D := p.1)), dY (e q))
  let s (n : ℕ) : Set X × Set Y := step^[n] (∅, B₀)
  have hs (n : ℕ) : s (n + 1) = step (s n) := iterate_succ_apply' step n _
  have hcard (n : ℕ) : #(s n).1 ≤ κ ∧ #(s n).2 ≤ κ := by
    induction n with
    | zero => exact ⟨by simp [s], hB₀⟩
    | succ n ih =>
      have union {Z W : Type} {A : Set W} {P : Set Z} (hA : #A ≤ κ) (hP : #P ≤ κ)
          (d : Z → Set W) (hd : ∀ z, (d z).Countable) : #(A ∪ ⋃ z ∈ P, d z : Set W) ≤ κ := by
        refine (mk_union_le _ _).trans (add_le_of_le hk hA ?_)
        refine (mk_biUnion_le _ _).trans (mul_le_of_le hk hP ?_)
        exact ciSup_le' fun z ↦ (hd z.val).le_aleph0.trans hk
      rw [hs]
      exact ⟨union ih.1 (mk_range_le.trans (mk_code hk ih.2)) _ fun _ ↦ hdXc _,
        union ih.2 (mk_range_le.trans (mk_code hk ih.1)) _ fun _ ↦ hdYc _⟩
  have hmono₁ : Monotone fun n ↦ (s n).1 := monotone_nat_of_le_succ fun n ↦ by
    change (s n).1 ⊆ (s (n + 1)).1
    rw [hs]
    exact subset_union_left
  have hmono₂ : Monotone fun n ↦ (s n).2 := monotone_nat_of_le_succ fun n ↦ by
    change (s n).2 ⊆ (s (n + 1)).2
    rw [hs]
    exact subset_union_left
  let A : Set X := ⋃ n, (s n).1
  let B : Set Y := ⋃ n, (s n).2
  have hunion {Z : Type} (f : ℕ → Set Z) (hf : ∀ n, #(f n) ≤ κ) : #(⋃ n, f n : Set Z) ≤ κ := by
    refine (mk_iUnion_le _).trans (mul_le_of_le hk (mk_le_aleph0.trans hk) ?_)
    exact ciSup_le' hf
  have hA : #A ≤ κ := hunion _ fun n ↦ (hcard n).1
  have h₁ : MapsTo e (H A) (H B) := by
    refine maps_H e _ hmono₁ B fun n q hq ↦ ?_
    have hsub : dY (e q) ⊆ (s (n + 1)).2 := by
      rw [hs]
      exact (subset_biUnion_of_mem (u := fun q ↦ dY (e q)) hq).trans subset_union_right
    exact H_mono (hsub.trans (subset_iUnion (fun n ↦ (s n).2) (n + 1))) (hdY _)
  have h₂ : MapsTo e.symm (H B) (H A) := by
    refine maps_H e.symm _ hmono₂ A fun n q hq ↦ ?_
    have hsub : dX (e.symm q) ⊆ (s (n + 1)).1 := by
      rw [hs]
      exact (subset_biUnion_of_mem (u := fun q ↦ dX (e.symm q)) hq).trans subset_union_right
    exact H_mono (hsub.trans (subset_iUnion (fun n ↦ (s n).1) (n + 1))) (hdX _)
  let e₀ : H A ≃ₜ H B :=
    { toFun := h₁.restrict e _ _
      invFun := h₂.restrict e.symm _ _
      left_inv := fun q ↦ Subtype.ext (e.symm_apply_apply q.val)
      right_inv := fun q ↦ Subtype.ext (e.apply_symm_apply q.val)
      continuous_toFun := e.continuous.restrict h₁
      continuous_invFun := e.symm.continuous.restrict h₂ }
  let e' : CpSpace (Tr (closure A)) ≃ₜ CpSpace (Tr (closure B)) :=
    (cpHomeo A).trans (e₀.trans (cpHomeo B).symm)
  have hB : #(closure B) ≤ κ := by
    refine mk_le_of_trace_cover hk (closure B)
      (fun i : ℕ × ℕ ↦ Stratum e' (1 / ((i.1 : ℝ) + 1)) i.2) (fun i ↦ ?_) fun p ↦ ?_
    · exact character_stratum e' hk (by positivity) (character_tr _ hk (hX A hA)) _
    · obtain ⟨m, n, h⟩ := mem_stratum e' p
      exact ⟨(m, n), h⟩
  exact (mk_le_mk_of_subset (closure_mono (subset_iUnion (fun n ↦ (s n).2) 0))).trans hB

end TopologyByExample.OpenProblems.Resolved.TbeOp4665
