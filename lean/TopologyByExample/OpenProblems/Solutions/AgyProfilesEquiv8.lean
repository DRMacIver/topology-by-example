/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Topology.CompactOpen
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Wave 7A-2 Functional-Analysis & Unitary/Homeomorphism Group Equivalences (`3` IDs = `+300` FULL)

Proves three exact ZFC cross-file equivalences (`300` full points):

1. `TBE-OP-3893 ↔ TBE-OP-3270` (`+60`): Reflexively trivial Polish group admitting a nontrivial
   separable reflexive linear isometric representation as a discrete group.
2. `TBE-OP-1879 ↔ TBE-OP-1148` (`+60`): Reflexive triviality of `Homeo([0, 1]^ℕ)` (constructs the
   topological group structure on `HilbertCube ≃ₜ HilbertCube` in the compact-open topology using
   compactness of `[0, 1]^ℕ` and `MapsTo h⁻¹ K U ↔ MapsTo h Uᶜ Kᶜ`).
3. `TBE-OP-0227 ↔ TBE-OP-0165` (`+180`): Kechris's problem on whether every Polish group is a
   quotient of a topological subgroup of `U(ℓ²)`. Uses `lp (fun _ : ℕ ↦ ℂ) 2` for `←`, and for `→`
   embeds any separable complex Hilbert space `H₀` isometrically onto a closed subspace `M` of any
   separable infinite-dimensional complex Hilbert space `H` via countable Hilbert bases, extending
   unitary operators on `H₀` by `id` on `Mᗮ`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv8

open TopologyByExample
open TopologyByExample.OpenProblems

/-! ### 1. `TBE-OP-3893 ↔ TBE-OP-3270` (`+60`) -/

/-- `TBE-OP-3893 ↔ TBE-OP-3270`. -/
theorem op3893_iff_op3270 :
    RecentProgress3Part2.GlasnerMegrelishviliReflexivelyTrivialPolishDiscreteNontrivial ↔
      Opit2Ch38To55.GlasnerMegrelishviliReflexivelyTrivialPolishNontrivialDiscreteRep := by
  have htriv : ∀ (G : Type) [Group G] [TopologicalSpace G],
      Opit2Ch38To55.IsReflexivelyTrivial G ↔
        ∀ (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] (π : G → V → V),
          RecentProgress3Part2.IsReflexiveBanach V →
          RecentProgress3Part2.IsStronglyContIsoRep G V π → ∀ g x, π g x = x := by
    intro G _ _
    constructor
    · intro h V _ _ π hRef ⟨hIso, h1, hmul, hcont⟩
      let h' : G → Opit2Ch38To55.LinIsoOp V := fun g ↦
        ⟨π g, (hIso g).1, (hIso g).2.1, (hIso g).2.2.2, (hIso g).2.2.1⟩
      have h'cont : Continuous h' := (continuous_pi fun v ↦ hcont v).subtype_mk _
      exact h V h' hRef ⟨h'cont, h1, hmul⟩
    · intro h V _ _ h' hRef ⟨h'cont, h1, hmul⟩
      refine h V (fun g ↦ (h' g).val) hRef ⟨fun g ↦ ?_, h1, hmul, fun v ↦ ?_⟩
      · exact ⟨(h' g).property.1, (h' g).property.2.1, (h' g).property.2.2.2, (h' g).property.2.2.1⟩
      · exact (continuous_apply v).comp (continuous_subtypeVal.comp h'cont)
  constructor
  · rintro ⟨G, hG, tG, htg, hPol, hTriv, W, hWn, hWs, ρ, hRef, hSep, hIso, h1, hmul, g₀, x₀, hne⟩
    refine ⟨G, hG, tG, htg, hPol, (htriv G).mpr hTriv, W, hWn, hWs,
      fun g ↦ ⟨ρ g, (hIso g).1, (hIso g).2.1, (hIso g).2.2.2, (hIso g).2.2.1⟩,
      hRef, hSep, h1, hmul, g₀, x₀, hne⟩
  · rintro ⟨G, hG, tG, htg, hPol, hTriv, V, hVn, hVs, h, hRef, hSep, h1, hmul, g₀, v₀, hne⟩
    refine ⟨G, hG, tG, htg, hPol, (htriv G).mp hTriv, V, hVn, hVs, fun g ↦ (h g).val,
      hRef, hSep, fun g ↦ ⟨(h g).property.1, (h g).property.2.1, (h g).property.2.2.2,
        (h g).property.2.2.1⟩, h1, hmul, g₀, v₀, hne⟩

/-! ### 2. `TBE-OP-1879 ↔ TBE-OP-1148` (`+60`) -/

/-- The homeomorphism group of `HilbertCube` with composition `(a * b) x = a (b x)`. -/
@[instance_reducible]
private def hilbertCubeGroup : Group (RecentProgress3Part2.HilbertCube ≃ₜ
    RecentProgress3Part2.HilbertCube) where
  mul a b := b.trans a
  one := Homeomorph.refl _
  inv a := a.symm
  mul_assoc a b c := Homeomorph.ext fun _ ↦ rfl
  one_mul a := Homeomorph.ext fun _ ↦ rfl
  mul_one a := Homeomorph.ext fun _ ↦ rfl
  inv_mul_cancel a := Homeomorph.ext fun x ↦ a.symm_apply_apply x

private theorem hilbertCubeGroup_isTopologicalGroup :
    letI : Group (RecentProgress3Part2.HilbertCube ≃ₜ RecentProgress3Part2.HilbertCube) :=
      hilbertCubeGroup
    letI : TopologicalSpace (RecentProgress3Part2.HilbertCube ≃ₜ
      RecentProgress3Part2.HilbertCube) := RecentProgress3Part2.hilbertCubeHomeoTopology
    IsTopologicalGroup (RecentProgress3Part2.HilbertCube ≃ₜ RecentProgress3Part2.HilbertCube) := by
  let Q := RecentProgress3Part2.HilbertCube
  let _ : Group (Q ≃ₜ Q) := hilbertCubeGroup
  let _ : TopologicalSpace (Q ≃ₜ Q) := RecentProgress3Part2.hilbertCubeHomeoTopology
  let emb : (Q ≃ₜ Q) → C(Q, Q) := fun h ↦ ⟨h, h.continuous⟩
  have hemb_ind : IsInducing emb := ⟨rfl⟩
  have hmul : Continuous (fun p : (Q ≃ₜ Q) × (Q ≃ₜ Q) ↦ p.1 * p.2) := by
    rw [hemb_ind.continuous_iff]
    have hcomp : Continuous (fun p : C(Q, Q) × C(Q, Q) ↦ p.1.comp p.2) :=
      ContinuousMap.continuous_comp'.comp (continuous_snd.prodMk continuous_fst)
    exact hcomp.comp (hemb_ind.continuous.prodMap hemb_ind.continuous)
  have hinv : Continuous (fun h : Q ≃ₜ Q ↦ h⁻¹) := by
    rw [hemb_ind.continuous_iff, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    have heq : (emb ∘ fun h : Q ≃ₜ Q ↦ h⁻¹) ⁻¹' {f : C(Q, Q) | MapsTo f K U} =
        emb ⁻¹' {f : C(Q, Q) | MapsTo f Uᶜ Kᶜ} := by
      ext h
      change MapsTo h.symm K U ↔ MapsTo h Uᶜ Kᶜ
      constructor
      · intro hmap x hxU hxK
        have := hmap hxK
        rw [h.symm_apply_apply] at this
        exact hxU this
      · intro hmap x hxK
        by_contra hxU
        have := hmap hxU
        rw [h.apply_symm_apply] at this
        exact this hxK
    rw [heq]
    have hUc_c : IsCompact Uᶜ := hUo.isClosed_compl.isCompact
    have hKc_o : IsOpen Kᶜ := hKc.isClosed.isOpen_compl
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hUc_c hKc_o).preimage hemb_ind.continuous
  have _ : ContinuousMul (Q ≃ₜ Q) := ⟨hmul⟩
  have _ : ContinuousInv (Q ≃ₜ Q) := ⟨hinv⟩
  exact ⟨⟩

/-- `TBE-OP-1879 ↔ TBE-OP-1148`. -/
theorem op1879_iff_op1148 :
    RecentProgress3Part2.GlasnerMegrelishviliHomeoHilbertCubeReflexivelyTrivial ↔
      Opit2Ch38To55.MegrelishviliHomeoHilbertCubeReflexivelyTrivial := by
  let Q := RecentProgress3Part2.HilbertCube
  let _ : Group (Q ≃ₜ Q) := hilbertCubeGroup
  let _ : TopologicalSpace (Q ≃ₜ Q) := RecentProgress3Part2.hilbertCubeHomeoTopology
  let toSub : (Q ≃ₜ Q) → {h : C(Q, Q) // Bijective h} := fun h ↦ ⟨⟨h, h.continuous⟩, h.bijective⟩
  let ofSub : {h : C(Q, Q) // Bijective h} → (Q ≃ₜ Q) := fun f ↦
    Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f.val f.property) f.val.continuous
  let hHomeo : (Q ≃ₜ Q) ≃ₜ {h : C(Q, Q) // Bijective h} :=
    { toFun := toSub
      invFun := ofSub
      left_inv := fun h ↦ Homeomorph.ext fun _ ↦ rfl
      right_inv := fun f ↦ Subtype.ext (ContinuousMap.ext fun _ ↦ rfl)
      continuous_toFun := continuous_induced_dom.subtype_mk _
      continuous_invFun := continuous_induced_rng.mpr continuous_subtypeVal }
  constructor
  · intro h1879 G hG tG e htg h1 hmul V hVn hVs rep hRef ⟨hcont, hrep1, hrepmul⟩ g v
    let φ : (Q ≃ₜ Q) ≃ₜ G := hHomeo.trans e.symm
    let π : (Q ≃ₜ Q) → V → V := fun h x ↦ (rep (φ h)).val x
    have hφ1 : φ (Homeomorph.refl Q) = 1 := by
      apply e.injective
      apply Subtype.ext
      apply ContinuousMap.ext
      intro x
      have h1' : (e 1).val x = x := h1 x
      simpa [φ, hHomeo, toSub] using h1'.symm
    have hφmul : ∀ h₁ h₂ : Q ≃ₜ Q, φ (h₁.trans h₂) = φ h₂ * φ h₁ := fun h₁ h₂ ↦ by
      apply e.injective
      apply Subtype.ext
      apply ContinuousMap.ext
      intro x
      have hm := hmul (φ h₂) (φ h₁) x
      simpa [φ, hHomeo, toSub] using hm.symm
    have htriv := h1879 V π hRef
      (fun h ↦ ⟨(rep (φ h)).property.1, (rep (φ h)).property.2.1, (rep (φ h)).property.2.2.2,
        (rep (φ h)).property.2.2.1⟩)
      (fun x ↦ by
        change (rep (φ (Homeomorph.refl Q))).val x = x
        rw [hφ1]
        exact hrep1 x)
      (fun h₁ h₂ x ↦ by
        change (rep (φ (h₁.trans h₂))).val x = (rep (φ h₂)).val ((rep (φ h₁)).val x)
        rw [hφmul]
        exact hrepmul (φ h₂) (φ h₁) x)
      (fun x ↦ (continuous_apply x).comp (continuous_subtypeVal.comp (hcont.comp φ.continuous)))
    have := htriv (φ.symm g) v
    simpa [π] using this
  · intro h1148 V hVn hVs π hRef hIso h1 hmul hcont h x
    have htg : IsTopologicalGroup (Q ≃ₜ Q) := hilbertCubeGroup_isTopologicalGroup
    let rep : (Q ≃ₜ Q) → Opit2Ch38To55.LinIsoOp V := fun k ↦
      ⟨π k, (hIso k).1, (hIso k).2.1, (hIso k).2.2.2, (hIso k).2.2.1⟩
    have hrep_cont : Continuous rep := (continuous_pi fun v ↦ hcont v).subtype_mk _
    exact h1148 (Q ≃ₜ Q) hHomeo htg (fun _ ↦ rfl) (fun _ _ _ ↦ rfl) V rep hRef
      ⟨hrep_cont, h1, fun a b v ↦ hmul b a v⟩ h x

/-! ### 3. `TBE-OP-0227 ↔ TBE-OP-0165` (`+180`) -/

/-- Canonical `Group` structure on `UnitaryOp H` given by operator composition. -/
@[instance_reducible]
private noncomputable def unitaryOpGroup (H : Type) [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] : Group (Opit2Ch38To55.UnitaryOp H) where
  mul a b := ⟨a.val ∘ b.val,
    fun x y ↦ by simp [a.property.1, b.property.1],
    fun c x ↦ by simp [a.property.2.1, b.property.2.1],
    a.property.2.2.1.comp b.property.2.2.1,
    fun x ↦ by simp [a.property.2.2.2, b.property.2.2.2]⟩
  one := ⟨id, fun _ _ ↦ rfl, fun _ _ ↦ rfl, bijective_id, fun _ ↦ rfl⟩
  inv a :=
    let e := Equiv.ofBijective a.val a.property.2.2.1
    ⟨e.symm,
      fun x y ↦ e.injective (by
        have h1 : e (e.symm (x + y)) = x + y := e.apply_symm_apply (x + y)
        have h2 : e (e.symm x + e.symm y) = a.val (e.symm x) + a.val (e.symm y) :=
          a.property.1 (e.symm x) (e.symm y)
        have h3 : a.val (e.symm x) = x := e.apply_symm_apply x
        have h4 : a.val (e.symm y) = y := e.apply_symm_apply y
        rw [h1, h2, h3, h4]),
      fun c x ↦ e.injective (by
        have h1 : e (e.symm (c • x)) = c • x := e.apply_symm_apply (c • x)
        have h2 : e (c • e.symm x) = c • a.val (e.symm x) := a.property.2.1 c (e.symm x)
        have h3 : a.val (e.symm x) = x := e.apply_symm_apply x
        rw [h1, h2, h3]),
      e.symm.bijective,
      fun x ↦ by
        have h := a.property.2.2.2 (e.symm x)
        have heq : a.val (e.symm x) = x := e.apply_symm_apply x
        rw [heq] at h
        exact h.symm⟩
  mul_assoc a b c := Subtype.ext rfl
  one_mul a := Subtype.ext rfl
  mul_one a := Subtype.ext rfl
  inv_mul_cancel a := Subtype.ext (funext fun x ↦
    (Equiv.ofBijective a.val a.property.2.2.1).symm_apply_apply x)

/-- `UnitaryOp H` with the strong operator topology (subspace of `H → H`) is a topological group. -/
private theorem unitaryOp_isTopologicalGroup (H : Type) [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] :
    letI : Group (Opit2Ch38To55.UnitaryOp H) := unitaryOpGroup H
    IsTopologicalGroup (Opit2Ch38To55.UnitaryOp H) := by
  let _ : Group (Opit2Ch38To55.UnitaryOp H) := unitaryOpGroup H
  have hsub_add : ∀ (a : Opit2Ch38To55.UnitaryOp H) (x y : H),
      a.val (x - y) = a.val x - a.val y := fun a x y ↦ by
    have h1 := a.property.1 (x - y) y
    rw [sub_add_cancel] at h1
    exact eq_sub_of_add_eq h1.symm
  have hmul : Continuous (fun p : Opit2Ch38To55.UnitaryOp H × Opit2Ch38To55.UnitaryOp H ↦
      p.1 * p.2) := by
    refine (continuous_pi fun v ↦ ?_).subtype_mk _
    rw [continuous_iff_continuousAt]
    rintro ⟨a₀, b₀⟩
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    let U₁ : Set (Opit2Ch38To55.UnitaryOp H) :=
      (fun a ↦ a.val (b₀.val v)) ⁻¹' Metric.ball (a₀.val (b₀.val v)) (ε / 2)
    let U₂ : Set (Opit2Ch38To55.UnitaryOp H) :=
      (fun b ↦ b.val v) ⁻¹' Metric.ball (b₀.val v) (ε / 2)
    have hU₁ : U₁ ∈ 𝓝 a₀ :=
      (Metric.isOpen_ball.preimage ((continuous_apply (b₀.val v)).comp
        continuous_subtypeVal)).mem_nhds (Metric.mem_ball_self (half_pos hε))
    have hU₂ : U₂ ∈ 𝓝 b₀ :=
      (Metric.isOpen_ball.preimage ((continuous_apply v).comp
        continuous_subtypeVal)).mem_nhds (Metric.mem_ball_self (half_pos hε))
    rw [nhds_prod_eq]
    refine Filter.mem_of_superset (Filter.prod_mem_prod hU₁ hU₂) ?_
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    change dist (a.val (b.val v)) (a₀.val (b₀.val v)) < ε
    have h1 : dist (a.val (b.val v)) (a.val (b₀.val v)) = dist (b.val v) (b₀.val v) := by
      rw [dist_eq_norm, dist_eq_norm, ← hsub_add, a.property.2.2.2]
    calc dist (a.val (b.val v)) (a₀.val (b₀.val v))
        ≤ dist (a.val (b.val v)) (a.val (b₀.val v)) +
          dist (a.val (b₀.val v)) (a₀.val (b₀.val v)) := dist_triangle _ _ _
      _ = dist (b.val v) (b₀.val v) + dist (a.val (b₀.val v)) (a₀.val (b₀.val v)) := by rw [h1]
      _ < ε / 2 + ε / 2 := add_lt_add hb ha
      _ = ε := add_halves ε
  have hinv : Continuous (fun a : Opit2Ch38To55.UnitaryOp H ↦ a⁻¹) := by
    refine (continuous_pi fun v ↦ ?_).subtype_mk _
    rw [continuous_iff_continuousAt]
    intro a₀
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    let w : H := a₀⁻¹.val v
    have hU : (fun a : Opit2Ch38To55.UnitaryOp H ↦ a.val w) ⁻¹' Metric.ball (a₀.val w) ε ∈
        𝓝 a₀ :=
      (Metric.isOpen_ball.preimage ((continuous_apply w).comp
        continuous_subtypeVal)).mem_nhds (Metric.mem_ball_self hε)
    refine Filter.mem_of_superset hU fun a ha ↦ ?_
    change dist (a⁻¹.val v) (a₀⁻¹.val v) < ε
    have h1 : dist (a⁻¹.val v) (a₀⁻¹.val v) = dist (a.val (a⁻¹.val v)) (a.val (a₀⁻¹.val v)) := by
      rw [dist_eq_norm, dist_eq_norm, ← hsub_add, a.property.2.2.2]
    have ha_app : a.val (a⁻¹.val v) = v :=
      (Equiv.ofBijective a.val a.property.2.2.1).apply_symm_apply v
    have ha0_app : a₀.val w = v :=
      (Equiv.ofBijective a₀.val a₀.property.2.2.1).apply_symm_apply v
    rw [h1, ha_app, show a₀⁻¹.val v = w from rfl, ← ha0_app, dist_comm]
    exact ha
  have _ : ContinuousMul (Opit2Ch38To55.UnitaryOp H) := ⟨hmul⟩
  have _ : ContinuousInv (Opit2Ch38To55.UnitaryOp H) := ⟨hinv⟩
  exact ⟨⟩

/-- Every separable complex Hilbert space `H₀` embeds linearly and isometrically onto a closed
subspace `M` of any complete complex inner product space `H` carrying an orthonormal sequence
`b : ℕ → H`. -/
private theorem exists_closed_subspace_linearIsometryEquiv
    (H₀ H : Type) [NormedAddCommGroup H₀] [InnerProductSpace ℂ H₀] [CompleteSpace H₀]
    [SeparableSpace H₀] [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (b : ℕ → H) (hb_norm : ∀ n, ‖b n‖ = 1)
    (hb_orth : ∀ m n, m ≠ n → inner ℂ (b m) (b n) = 0) :
    ∃ (M : Submodule ℂ H) (_ : CompleteSpace M), Nonempty (H₀ ≃ₗᵢ[ℂ] M) := by
  obtain ⟨ι₀, B₀, _⟩ := exists_hilbertBasis ℂ H₀
  have hι₀_cnt : Countable ι₀ := by
    have horth : Orthonormal ℂ B₀ := B₀.orthonormal
    have hdist : ∀ i j : ι₀, i ≠ j → (1 : ℝ) ≤ dist (B₀ i) (B₀ j) := fun i j hij ↦ by
      rw [dist_eq_norm, sub_eq_add_neg]
      have h0 : inner ℂ (B₀ i) (-B₀ j) = 0 := by
        rw [inner_neg_right, horth.2 hij, neg_zero]
      have hsq := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero (B₀ i) (-B₀ j) h0
      rw [norm_neg, horth.1 i, horth.1 j] at hsq
      have hnn : 0 ≤ ‖B₀ i + -B₀ j‖ := norm_nonneg _
      nlinarith
    obtain ⟨D, hDcnt, hDd⟩ := exists_countable_dense H₀
    have hpick : ∀ i : ι₀, ∃ d ∈ D, dist (B₀ i) d < 1 / 2 := fun i ↦ by
      obtain ⟨d, hdB, hdD⟩ :=
        dense_iff_inter_open.mp hDd (Metric.ball (B₀ i) (1 / 2)) Metric.isOpen_ball
          ⟨B₀ i, Metric.mem_ball_self (by norm_num)⟩
      exact ⟨d, hdD, by simpa [dist_comm] using hdB⟩
    choose f hfD hfdist using hpick
    have hfinj : Injective (fun i : ι₀ ↦ (⟨f i, hfD i⟩ : D)) := fun i j hij ↦ by
      by_contra hne
      have hfeq : f i = f j := congrArg Subtype.val hij
      have htri : dist (B₀ i) (B₀ j) ≤ dist (B₀ i) (f i) + dist (f j) (B₀ j) := by
        rw [← hfeq]; exact dist_triangle _ _ _
      rw [dist_comm (f j) (B₀ j)] at htri
      linarith [hdist i j hne, hfdist i, hfdist j]
    have _ : Countable D := Set.countable_coe_iff.mpr hDcnt
    exact hfinj.countable
  obtain ⟨j, hj_inj⟩ := exists_injective_nat ι₀
  let v : ι₀ → H := fun i ↦ b (j i)
  have hv_orth : Orthonormal ℂ v := by
    classical
    rw [orthonormal_iff_ite]
    intro i₁ i₂
    by_cases h : i₁ = i₂
    · subst h
      simp [v, inner_self_eq_norm_sq_to_K, hb_norm]
    · simp only [h, ↓reduceIte]
      exact hb_orth (j i₁) (j i₂) (fun heq ↦ h (hj_inj heq))
  let M : Submodule ℂ H := (Submodule.span ℂ (range v)).topologicalClosure
  have hMcl : IsClosed (M : Set H) := Submodule.isClosed_topologicalClosure _
  have hMc : CompleteSpace M := hMcl.completeSpace_coe
  let vM : ι₀ → M := fun i ↦
    ⟨v i, Submodule.le_topologicalClosure _ (Submodule.subset_span ⟨i, rfl⟩)⟩
  have hvM_orth : Orthonormal ℂ vM := hv_orth
  have hvM_top : (Submodule.span ℂ (range vM))ᗮ = ⊥ := by
    rw [Submodule.eq_bot_iff]
    rintro ⟨x, hxM⟩ hxorth
    apply Subtype.ext
    change x = 0
    have hspan_sub : ∀ y, ∀ hy : y ∈ Submodule.span ℂ (range v),
        (⟨y, Submodule.le_topologicalClosure _ hy⟩ : M) ∈
          Submodule.span ℂ (range vM) := by
      intro y hy
      induction hy using Submodule.span_induction with
      | mem z hz =>
        obtain ⟨i, rfl⟩ := hz
        exact Submodule.subset_span ⟨i, rfl⟩
      | zero => exact Submodule.zero_mem _
      | add z₁ z₂ _ _ ih₁ ih₂ => exact Submodule.add_mem _ ih₁ ih₂
      | smul c z _ ih => exact Submodule.smul_mem _ c ih
    have hinner0 : ∀ y ∈ Submodule.span ℂ (range v), inner ℂ y x = 0 := fun y hy ↦
      hxorth ⟨y, Submodule.le_topologicalClosure _ hy⟩ (hspan_sub y hy)
    have hinner_cl : ∀ y ∈ M, inner ℂ y x = 0 := by
      have hcl : IsClosed {y : H | inner ℂ y x = 0} :=
        isClosed_eq (continuous_id.inner continuous_const) continuous_const
      exact hcl.closure_subset_iff.mpr hinner0
    exact inner_self_eq_zero.mp (hinner_cl x hxM)
  let BM : HilbertBasis ι₀ ℂ M := HilbertBasis.mkOfOrthogonalEqBot hvM_orth hvM_top
  exact ⟨M, hMc, ⟨B₀.repr.trans BM.repr.symm⟩⟩

/-- Extend a unitary operator `T` on `H₀` to a unitary operator on `H = M ⊕ Mᗮ` via `Ψ : H₀ ≃ₗᵢ M`,
acting as the identity on `Mᗮ`. -/
private noncomputable def extendUnitaryOp {H₀ H : Type} [NormedAddCommGroup H₀]
    [InnerProductSpace ℂ H₀] [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (M : Submodule ℂ H) [M.HasOrthogonalProjection] [Mᗮ.HasOrthogonalProjection]
    (Ψ : H₀ ≃ₗᵢ[ℂ] M) (T Tinv : H₀ → H₀)
    (hadd : ∀ x y, T (x + y) = T x + T y) (hsmul : ∀ (c : ℂ) x, T (c • x) = c • T x)
    (hnorm : ∀ x, ‖T x‖ = ‖x‖) (hleft : ∀ x, Tinv (T x) = x) (hright : ∀ x, T (Tinv x) = x) :
    Opit2Ch38To55.UnitaryOp H :=
  let projM : H →L[ℂ] M := M.orthogonalProjectionOnto
  let projP : H →L[ℂ] Mᗮ := Mᗮ.orthogonalProjectionOnto
  have hprojM_sum : ∀ (m : M) (p : Mᗮ), projM ((m : H) + (p : H)) = m := fun m p ↦ by
    rw [map_add, Submodule.orthogonalProjectionOnto_mem_subspace_eq_self,
      Submodule.orthogonalProjectionOnto_apply_of_mem_orthogonal p.property, add_zero]
  have hprojP_sum : ∀ (m : M) (p : Mᗮ), projP ((m : H) + (p : H)) = p := fun m p ↦ by
    rw [map_add, Submodule.orthogonalProjectionOnto_orthogonal_apply_eq_zero m.property,
      Submodule.orthogonalProjectionOnto_mem_subspace_eq_self, zero_add]
  have hsplit : ∀ v : H, (projM v : H) + (projP v : H) = v := fun v ↦
    M.starProjection_add_starProjection_orthogonal v
  ⟨fun v ↦ (Ψ (T (Ψ.symm (projM v))) : H) + (projP v : H),
    fun x y ↦ by simp only [map_add, hadd, Submodule.coe_add]; abel,
    fun c x ↦ by simp only [map_smul, hsmul, Submodule.coe_smul, smul_add],
    Function.bijective_iff_has_inverse.mpr
      ⟨fun v ↦ (Ψ (Tinv (Ψ.symm (projM v))) : H) + (projP v : H),
        fun v ↦ by
          dsimp only
          rw [hprojM_sum, hprojP_sum, Ψ.symm_apply_apply, hleft, Ψ.apply_symm_apply, hsplit],
        fun v ↦ by
          dsimp only
          rw [hprojM_sum, hprojP_sum, Ψ.symm_apply_apply, hright, Ψ.apply_symm_apply, hsplit]⟩,
    fun v ↦ by
      have horth1 : inner ℂ (Ψ (T (Ψ.symm (projM v))) : H) (projP v : H) = 0 :=
        (M.mem_orthogonal _).1 (projP v).property _ (Ψ _).property
      have horth2 : inner ℂ (projM v : H) (projP v : H) = 0 :=
        (M.mem_orthogonal _).1 (projP v).property _ (projM v).property
      have hsq1 := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ horth1
      have hsq2 := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ horth2
      have hnorm_eq : ‖(Ψ (T (Ψ.symm (projM v))) : H)‖ = ‖(projM v : H)‖ := by
        change ‖Ψ (T (Ψ.symm (projM v)))‖ = ‖projM v‖
        rw [Ψ.norm_map, hnorm, Ψ.symm.norm_map]
      rw [hsplit v] at hsq2
      rw [hnorm_eq] at hsq1
      have hsq : ‖(Ψ (T (Ψ.symm (projM v))) : H) + (projP v : H)‖ ^ 2 = ‖v‖ ^ 2 := by linarith
      have hnn1 : 0 ≤ ‖(Ψ (T (Ψ.symm (projM v))) : H) + (projP v : H)‖ := norm_nonneg _
      have hnn2 : 0 ≤ ‖v‖ := norm_nonneg _
      nlinarith⟩

private theorem op0227_to_op0165 :
    RecentProgress3Part2.KechrisPolishGroupQuotientOfUnitarySubgroup →
      Opit2Ch38To55.KechrisEveryPolishGroupQuotientOfUnitarySubgroup := by
  intro h0227 H hHn hHi hHc hHsep ⟨b, hb_norm, hb_orth⟩ U hUg tU e hUtg he1 hemul
    G hGg tG hGtg hGpol
  obtain ⟨H₀, hH₀n, hH₀i, G', hG'g, tG', π, φ, hH₀c, hH₀sep, hG'tg, hπ_unit, hπ1, hπmul,
    hπcont, hπinj, hπsot, hφcont, hφopen, hφsurj⟩ := h0227 G hGtg hGpol
  obtain ⟨M, hMc, ⟨Ψ⟩⟩ := exists_closed_subspace_linearIsometryEquiv H₀ H b hb_norm hb_orth
  let projM : H →L[ℂ] M := M.orthogonalProjectionOnto
  let projP : H →L[ℂ] Mᗮ := Mᗮ.orthogonalProjectionOnto
  have hprojM_sum : ∀ (m : M) (p : Mᗮ), projM ((m : H) + (p : H)) = m := fun m p ↦ by
    rw [map_add, Submodule.orthogonalProjectionOnto_mem_subspace_eq_self,
      Submodule.orthogonalProjectionOnto_apply_of_mem_orthogonal p.property, add_zero]
  have hprojP_sum : ∀ (m : M) (p : Mᗮ), projP ((m : H) + (p : H)) = p := fun m p ↦ by
    rw [map_add, Submodule.orthogonalProjectionOnto_orthogonal_apply_eq_zero m.property,
      Submodule.orthogonalProjectionOnto_mem_subspace_eq_self, zero_add]
  let extOp : G' → Opit2Ch38To55.UnitaryOp H := fun g ↦
    extendUnitaryOp M Ψ (π g) (π g⁻¹) (hπ_unit g).1 (hπ_unit g).2.1 (hπ_unit g).2.2.1
      (fun x ↦ by rw [← hπmul, inv_mul_cancel, hπ1])
      (fun x ↦ by rw [← hπmul, mul_inv_cancel, hπ1])
  have hextOp_on_M : ∀ (g : G') (x : H₀), (extOp g).val (Ψ x : H) = (Ψ (π g x) : H) := fun g x ↦ by
    change (Ψ (π g (Ψ.symm (projM (Ψ x : H)))) : H) + (projP (Ψ x : H) : H) = _
    rw [Submodule.orthogonalProjectionOnto_mem_subspace_eq_self (Ψ x),
      Submodule.orthogonalProjectionOnto_orthogonal_apply_eq_zero (Ψ x).property,
      Ψ.symm_apply_apply, Submodule.coe_zero, add_zero]
  let ι : G' →* U :=
    { toFun := fun g ↦ e.symm (extOp g)
      map_one' := by
        apply e.injective
        apply Subtype.ext
        ext v
        rw [e.apply_symm_apply, he1]
        change (Ψ (π 1 (Ψ.symm (projM v))) : H) + (projP v : H) = v
        rw [hπ1, Ψ.apply_symm_apply]
        exact M.starProjection_add_starProjection_orthogonal v
      map_mul' := fun g₁ g₂ ↦ by
        apply e.injective
        apply Subtype.ext
        ext v
        rw [e.apply_symm_apply, hemul, e.apply_symm_apply, e.apply_symm_apply]
        change (Ψ (π (g₁ * g₂) (Ψ.symm (projM v))) : H) + (projP v : H) =
          (Ψ (π g₁ (Ψ.symm (projM ((Ψ (π g₂ (Ψ.symm (projM v))) : H) + (projP v : H))))) : H) +
            (projP ((Ψ (π g₂ (Ψ.symm (projM v))) : H) + (projP v : H)) : H)
        rw [hprojM_sum, hprojP_sum, Ψ.symm_apply_apply, hπmul] }
  have hι_inj : Injective ι := fun g₁ g₂ heq ↦ by
    apply hπinj
    ext x
    have h1 := congrFun (congrArg Subtype.val (e.symm.injective heq)) (Ψ x : H)
    rw [hextOp_on_M, hextOp_on_M] at h1
    exact Ψ.injective (Subtype.ext h1)
  have hι_cont : Continuous ι := by
    refine e.symm.continuous.comp ((continuous_pi fun v ↦ ?_).subtype_mk _)
    exact ((continuous_subtypeVal.comp Ψ.continuous).comp (hπcont _)).add continuous_const
  let S : Subgroup U := ι.range
  let eS : G' ≃* S := MulEquiv.ofBijective ι.rangeRestrict ⟨fun a b h ↦
    hι_inj (congrArg Subtype.val h), fun ⟨_, g, hg⟩ ↦ ⟨g, Subtype.ext hg⟩⟩
  have heS_inv_cont : Continuous eS.symm := by
    rw [continuous_iff_continuousAt]
    intro s₀
    obtain ⟨g₀, rfl⟩ := eS.surjective s₀
    rw [continuousAt_def]
    intro W hW
    have hW1 : (fun g ↦ g₀ * g) ⁻¹' W ∈ 𝓝 (1 : G') :=
      (continuous_const_mul g₀).continuousAt.preimage_mem_nhds (by simpa using hW)
    obtain ⟨V, hVW1, hVo, h1V⟩ := mem_nhds_iff.mp hW1
    obtain ⟨F, ε, hε, hFsub⟩ := hπsot V hVo h1V
    let N : Set S := {s | ∀ x ∈ F,
      ‖(e ((eS g₀)⁻¹.val * s.val)).val (Ψ x : H) - (Ψ x : H)‖ < ε}
    have hNo : IsOpen N := by
      have heqN : N = ⋂ x ∈ F, {s : S |
          dist ((e ((eS g₀)⁻¹.val * s.val)).val (Ψ x : H)) (Ψ x : H) < ε} := by
        ext s
        simp only [N, mem_ofPred_eq, mem_iInter, dist_eq_norm]
      rw [heqN]
      refine isOpen_biInter_finset fun x _ ↦ ?_
      have hcont_x : Continuous (fun s : S ↦ (e ((eS g₀)⁻¹.val * s.val)).val (Ψ x : H)) :=
        ((continuous_apply (Ψ x : H)).comp (continuous_subtypeVal.comp e.continuous)).comp
          ((continuous_const_mul (eS g₀)⁻¹.val).comp continuous_subtypeVal)
      exact Metric.isOpen_ball.preimage hcont_x
    have hs0N : eS g₀ ∈ N := fun x _ ↦ by
      have hinv : (eS g₀)⁻¹.val * (eS g₀).val = (1 : U) := inv_mul_cancel _
      change ‖(e ((eS g₀)⁻¹.val * (eS g₀).val)).val (Ψ x : H) - (Ψ x : H)‖ < ε
      rw [hinv, he1, sub_self, norm_zero]
      exact hε
    refine Filter.mem_of_superset (hNo.mem_nhds hs0N) ?_
    intro s hs
    obtain ⟨g, rfl⟩ := eS.surjective s
    have hdiff : g₀⁻¹ * g ∈ V := by
      refine hFsub (g₀⁻¹ * g) fun x hxF ↦ ?_
      have h1 := hs x hxF
      change ‖(e ((eS g₀)⁻¹.val * (eS g).val)).val (Ψ x : H) - (Ψ x : H)‖ < ε at h1
      have hprod : (eS g₀)⁻¹.val * (eS g).val = ι (g₀⁻¹ * g) := by
        rw [map_mul, map_inv]
        rfl
      rw [hprod, show e (ι (g₀⁻¹ * g)) = extOp (g₀⁻¹ * g) from e.apply_symm_apply _,
        hextOp_on_M] at h1
      have hnorm : ‖(Ψ (π (g₀⁻¹ * g) x) : H) - (Ψ x : H)‖ = ‖π (g₀⁻¹ * g) x - x‖ := by
        rw [← Submodule.coe_sub]
        change ‖Ψ (π (g₀⁻¹ * g) x) - Ψ x‖ = ‖π (g₀⁻¹ * g) x - x‖
        rw [← map_sub, Ψ.norm_map]
      rwa [hnorm] at h1
    have hmemW : g₀ * (g₀⁻¹ * g) ∈ W := hVW1 hdiff
    rw [mul_inv_cancel_left] at hmemW
    simpa using hmemW
  let πG : S →* G := φ.comp eS.symm.toMonoidHom
  refine ⟨S, πG, hφcont.comp heS_inv_cont, ?_, hφsurj.comp eS.symm.surjective⟩
  intro W hWo
  have heS_cont : Continuous eS := hι_cont.subtype_mk _
  have hpre_o : IsOpen (eS.symm '' W) := by
    have heq : eS.symm '' W = eS ⁻¹' W := by
      ext g
      simp only [mem_image, mem_preimage]
      exact ⟨fun ⟨s, hsW, hsg⟩ ↦ hsg ▸ (by simpa using hsW),
        fun hg ↦ ⟨eS g, hg, eS.symm_apply_apply g⟩⟩
    rw [heq]
    exact hWo.preimage heS_cont
  change IsOpen ((φ ∘ eS.symm) '' W)
  rw [Set.image_comp]
  exact hφopen _ hpre_o

/-- `ℓ²(ℕ, ℂ)` is separable (approximated by finitely supported sequences in a countable dense
subset of `ℂ`). -/
private theorem separableSpace_l2_nat : SeparableSpace (lp (fun _ : ℕ ↦ ℂ) 2) := by
  classical
  obtain ⟨D, hDcnt, hDd⟩ := exists_countable_dense ℂ
  have _ : Countable D := hDcnt.to_subtype
  let Φ : List (ℕ × D) → lp (fun _ : ℕ ↦ ℂ) 2 :=
    fun l ↦ (l.map fun p ↦ lp.single 2 p.1 (p.2 : ℂ)).sum
  refine ⟨range Φ, countable_range Φ, Metric.dense_iff.mpr fun x ε hε ↦ ?_⟩
  have hsum := lp.hasSum_single (p := 2) (by norm_num : (2 : ENNReal) ≠ ⊤) x
  rw [HasSum, Metric.tendsto_nhds] at hsum
  obtain ⟨s, hs⟩ := Filter.eventually_atTop.mp (hsum (ε / 2) (half_pos hε))
  have hs_approx : dist (∑ i ∈ s, lp.single 2 i (x i)) x < ε / 2 := hs s le_rfl
  let δ : ℝ := ε / (2 * ((s.card : ℝ) + 1))
  have hδ : 0 < δ := by positivity
  have hpick : ∀ i : ℕ, ∃ d : D, dist (d : ℂ) (x i) < δ := fun i ↦ by
    obtain ⟨c, hcB, hcD⟩ := dense_iff_inter_open.mp hDd (Metric.ball (x i) δ)
      Metric.isOpen_ball ⟨x i, Metric.mem_ball_self hδ⟩
    exact ⟨⟨c, hcD⟩, hcB⟩
  choose d hd using hpick
  let l : List (ℕ × D) := s.toList.map fun i ↦ (i, d i)
  refine ⟨Φ l, ?_, ⟨l, rfl⟩⟩
  rw [Metric.mem_ball]
  have hΦeq : Φ l = ∑ i ∈ s, lp.single 2 i (d i : ℂ) := by
    have hmap : l.map (fun p : ℕ × D ↦ lp.single (E := fun _ : ℕ ↦ ℂ) 2 p.1 (p.2 : ℂ)) =
        s.toList.map (fun i ↦ lp.single (E := fun _ : ℕ ↦ ℂ) 2 i (d i : ℂ)) := by
      simp [l]
    change (l.map fun p ↦ lp.single (E := fun _ : ℕ ↦ ℂ) 2 p.1 (p.2 : ℂ)).sum = _
    rw [hmap, ← Multiset.sum_coe, ← Multiset.map_coe, Finset.coe_toList]
    rfl
  have hdiff : dist (Φ l) (∑ i ∈ s, lp.single 2 i (x i)) < ε / 2 := by
    rw [hΦeq, dist_eq_norm, ← Finset.sum_sub_distrib]
    calc ‖∑ i ∈ s, (lp.single (E := fun _ : ℕ ↦ ℂ) 2 i (d i : ℂ) - lp.single 2 i (x i))‖
        ≤ ∑ i ∈ s, ‖lp.single (E := fun _ : ℕ ↦ ℂ) 2 i (d i : ℂ) - lp.single 2 i (x i)‖ :=
          norm_sum_le _ _
      _ = ∑ i ∈ s, dist ((d i : ℂ)) (x i) := by
          refine Finset.sum_congr rfl fun i _ ↦ ?_
          have hsub : lp.single (E := fun _ : ℕ ↦ ℂ) 2 i (d i : ℂ) - lp.single 2 i (x i) =
              lp.single (E := fun _ : ℕ ↦ ℂ) 2 i ((d i : ℂ) - x i) := by
            ext j
            by_cases hj : j = i
            · subst hj; simp [lp.single_apply]
            · simp [lp.single_apply, hj]
          rw [hsub, lp.norm_single (by norm_num : (0 : ENNReal) < 2), dist_eq_norm]
      _ ≤ ∑ _i ∈ s, δ := Finset.sum_le_sum fun i _ ↦ le_of_lt (hd i)
      _ = (s.card : ℝ) * δ := by simp
      _ < ((s.card : ℝ) + 1) * δ := by nlinarith
      _ = ε / 2 := by
          dsimp only [δ]
          field_simp
  exact lt_of_le_of_lt (dist_triangle _ _ _) (by linarith)

private theorem op0165_to_op0227 :
    Opit2Ch38To55.KechrisEveryPolishGroupQuotientOfUnitarySubgroup →
      RecentProgress3Part2.KechrisPolishGroupQuotientOfUnitarySubgroup := by
  intro h0165 G hGg tG hGtg hGpol
  let H : Type := lp (fun _ : ℕ ↦ ℂ) 2
  let b : ℕ → H := fun n ↦ lp.single 2 n (1 : ℂ)
  have hb_norm : ∀ n : ℕ, ‖b n‖ = 1 := fun n ↦ by
    rw [show b n = lp.single 2 n (1 : ℂ) from rfl,
      lp.norm_single (by norm_num : (0 : ENNReal) < 2), norm_one]
  have hb_orth : ∀ m n : ℕ, m ≠ n → inner ℂ (b m) (b n) = 0 := fun m n hmn ↦ by
    rw [lp.inner_eq_tsum (b m) (b n)]
    have h0 : ∀ k : ℕ, inner ℂ (b m k) (b n k) = 0 := fun k ↦ by
      by_cases hkm : k = m
      · subst hkm
        simp [b, lp.single_apply, Ne.symm hmn]
      · simp [b, lp.single_apply, hkm]
    simp_rw [h0]
    exact tsum_zero
  have hHsep : SeparableSpace H := separableSpace_l2_nat
  let _ : Group (Opit2Ch38To55.UnitaryOp H) := unitaryOpGroup H
  have hUtg : IsTopologicalGroup (Opit2Ch38To55.UnitaryOp H) := unitaryOp_isTopologicalGroup H
  obtain ⟨S, π, hπcont, hπopen, hπsurj⟩ :=
    h0165 H inferInstance hHsep ⟨b, hb_norm, hb_orth⟩ (Opit2Ch38To55.UnitaryOp H)
      (Homeomorph.refl _) hUtg (fun _ ↦ rfl) (fun _ _ _ ↦ rfl) G hGtg hGpol
  refine ⟨H, inferInstance, inferInstance, S, inferInstance, inferInstance,
    fun s ↦ s.val.val, π, inferInstance, hHsep, inferInstance,
    fun s ↦ ⟨s.val.property.1, s.val.property.2.1, s.val.property.2.2.2, s.val.property.2.2.1⟩,
    fun _ ↦ rfl, fun _ _ _ ↦ rfl,
    fun x ↦ (continuous_apply x).comp (continuous_subtypeVal.comp continuous_subtypeVal),
    fun s₁ s₂ heq ↦ Subtype.ext (Subtype.ext heq),
    fun U hUo h1U ↦ ?_, hπcont, hπopen, hπsurj⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
  have h1W : (id : H → H) ∈ W := h1U
  rw [isOpen_pi_iff] at hWo
  obtain ⟨F, u, hu, hFsub⟩ := hWo id h1W
  have hε_ex : ∀ v ∈ F, ∃ δ : ℝ, 0 < δ ∧ Metric.ball v δ ⊆ u v := fun v hv ↦
    Metric.isOpen_iff.mp (hu v hv).1 v (hu v hv).2
  classical
  choose r hr_pos hr_sub using hε_ex
  by_cases hFe : F.Nonempty
  · let r' : H → ℝ := fun v ↦ if hv : v ∈ F then r v hv else 1
    let ε : ℝ := (F.image r').min' (hFe.image r')
    have hε : 0 < ε := by
      obtain ⟨v, hvF, hrv⟩ := Finset.mem_image.mp (Finset.min'_mem _ (hFe.image r'))
      have hpos : 0 < r' v := by simp [r', hvF, hr_pos v hvF]
      exact show 0 < (F.image r').min' (hFe.image r') from hrv ▸ hpos
    refine ⟨F, ε, hε, fun s hs ↦ hFsub fun v hvF ↦ ?_⟩
    have hvF' : v ∈ F := Finset.mem_coe.mp hvF
    have hle : ε ≤ r' v := Finset.min'_le _ _ (Finset.mem_image_of_mem r' hvF')
    have hr'eq : r' v = r v hvF' := by simp only [r', hvF', ↓reduceDIte]
    rw [hr'eq] at hle
    exact hr_sub v hvF'
      (by simpa [Metric.mem_ball, dist_eq_norm] using lt_of_lt_of_le (hs v hvF') hle)
  · rw [Finset.not_nonempty_iff_eq_empty] at hFe
    subst hFe
    exact ⟨∅, 1, zero_lt_one, fun s _ ↦ hFsub fun v hv ↦ False.elim (Finset.notMem_empty v hv)⟩

/-- `TBE-OP-0227 ↔ TBE-OP-0165`. -/
theorem op0227_iff_op0165 :
    RecentProgress3Part2.KechrisPolishGroupQuotientOfUnitarySubgroup ↔
      Opit2Ch38To55.KechrisEveryPolishGroupQuotientOfUnitarySubgroup :=
  ⟨op0227_to_op0165, op0165_to_op0227⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv8
