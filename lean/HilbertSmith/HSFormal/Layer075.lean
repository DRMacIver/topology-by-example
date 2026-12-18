/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer044
public import HSFormal.Layer065
public import HSFormal.Layer066
public import HSFormal.Layer067

/-!
# `HSFormal.Layer075`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.Cubical.ChainModelBounds
section _Consolidated_001

@[expose] public section

/-!
# The chain models along the index: meshes and `f`-control (cubical module C6, part 3)

**Meshes and choice order** (manuscript (7.9), `cubical-review.md` fix 6): the meshes are the
germ meshes `m_i = i + 2` of `HSFormal.manifoldGerm` (`η_i = 16/(i+2) → 0`), so that `D_i` is
literally the germ complex.  The fixed data `d` (chart, `H`, `D`, `f`, `ρ̃`, radii) come first; the
groups `K_i = H_{j+i+1}` (`TailGroups`) and the meshes are both fixed sequences, chosen
independently: the constructions need only that all boxes be proper (`Good m_i`, true for all
large `i`, `eventually_good_germ`; at the finitely many coarse indices `a = 1`, `B = 0`, `U = 0`),
and the errors depend only on `η_i → 0` and the cocycle displacement `d_i → 0`.  No coupling of
`η_i` with `K_i` is needed.  (The dyadic constraint of fix 6, `[-2^{-k₀}, 2^{-k₀}]ⁿ` a grid
subcomplex, is not used here; it concerns the cut flag of §11.)

* `aI`, `BI`, `UI`, `VI`: `a_g`, `B_{g,h}`, `U_g`, `V_g` at index `i` on `W_i = Tⁿ_{i+2} ⊗ CPcell`,
  with
  `aI_one : a_1 = 1`, `aI_z : a_g z = z`, and the exact equations (8.5)–(8.7) by construction.
* Global `f`-control (`f`-labels `f̂ ∘ lift ∘ centre`, `C_p` acting trivially on `Sⁿ`):
  `graphTendsto_aI`, `graphTendsto_BI`, `graphTendsto_UI`, `graphTendsto_VI`, uniformly in
  `g, h ∈ G_i`.  For `B` the inner region `|x| ≤ 3/8` uses the cocycle displacement `d_i → 0`,
  the outer region the exact equality `f = ∞` on both ends (margin `3/8 - ρ - 6D > 1/32`, in
  `ℓ²`, `BT_l2`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

set_option linter.unusedSectionVars false

open Filter Metric Topology Set Matrix
open HSFormal.Cubical HSFormal.Cubical.BasedComplex
open scoped Kronecker ENNReal

namespace HSFormal.FixedData

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]
  (d : FixedData p n M)

/-! ### Metric bounds for `B` at a fixed mesh -/

section MeshBounds

variable [ContinuousVAdd ℤ_[p] M] {m : ℕ} [NeZero m] (hG : d.Good m)

/-- The error `δ_B = (SB + n sB + 2) η` of the boxes of `B`. -/
def δB (m : ℕ) : ℝ := (d.SB m + n * d.sB m + 2) * mesh 16 m

theorem δB_nonneg (m : ℕ) : 0 ≤ d.δB m := mul_nonneg (by positivity) (mesh_nonneg m)

/-- **`B` on the inner region**: for `|x| ≤ 1/2` and `a + b = c + k`, the carrier of `B` lies
within `ω(|k v - v|) + δ_B` of `ĥ_c x`. -/
theorem BT_inner {a b c k : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H) (hk : k ∈ d.H)
    (habc : a + b = c + k) {ρ σ : (torus m n).X} (h : (d.BT hG ha hb hc).h ρ σ ≠ 0)
    (hσ : ‖liftVec 16 (torus.center 16 m n σ)‖ ≤ 1 / 2) :
    dist (torus.center 16 m n ρ) (d.hatT c (torus.center 16 m n σ)) ≤
      d.hatModulus ‖d.chartAct k (liftVec 16 (torus.center 16 m n σ)) -
        liftVec 16 (torus.center 16 m n σ)‖ + d.δB m := by
  have hη := mesh_pos 16 m
  set x := torus.center 16 m n σ
  have hcomp := d.hatT_hatT_of_le ha hb hk habc hσ
  have hψ : ∀ j, d.psi a b c x j ≤ d.hatModulus ‖d.chartAct k (liftVec 16 x) - liftVec 16 x‖ :=
    fun j ↦ by
      refine (dist_le_pi_dist _ _ j).trans ?_
      rw [hcomp]
      exact d.dist_hatT_le_hatModulus hc (d.dist_toTorus_chartAct_le k x)
  refine (dist_pi_le_iff (by linarith [d.hatModulus_nonneg (norm_nonneg
    (d.chartAct k (liftVec 16 x) - liftVec 16 x)), d.δB_nonneg m])).mpr fun j ↦ ?_
  have := d.BT_dist hG ha hb hc h j
  rw [δB]
  linarith [hψ j]

/-- **`B` in `ℓ²`**: the carrier of `B` lies within `4D + √n δ_B` of the cell, in the `ℓ²`
distance of the lifts (the cubical-route replacement of the convex hull of the track). -/
theorem BT_l2 {a b c : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H)
    {ρ σ : (torus m n).X} (h : (d.BT hG ha hb hc).h ρ σ ≠ 0) :
    l2 (torus.center 16 m n ρ) (torus.center 16 m n σ) ≤ 4 * d.D + √n * d.δB m := by
  set x := torus.center 16 m n σ
  have h₁ : l2 (torus.center 16 m n ρ) (d.hatT c x) ≤
      ‖(WithLp.toLp 2 (d.psi a b c x) : EuclideanSpace ℝ (Fin n))‖ + √n * d.δB m :=
    l2_le_of_coord_le (d.δB_nonneg m) fun j ↦ by
      have := d.BT_dist hG ha hb hc h j; rw [δB]; linarith
  have h₂ : ‖(WithLp.toLp 2 (d.psi a b c x) : EuclideanSpace ℝ (Fin n))‖ ≤
      l2 (d.hatT a (d.hatT b x)) (d.hatT c x) :=
    norm_toLp_le_l2 fun j ↦ ⟨d.psi_nonneg a b c x j, le_rfl⟩
  have h₃ := l2_triangle (d.hatT a (d.hatT b x)) (d.hatT b x) (d.hatT c x)
  have h₄ := l2_triangle (d.hatT b x) x (d.hatT c x)
  have h₅ := l2_triangle (torus.center 16 m n ρ) (d.hatT c x) x
  linarith [d.l2_hatT_le ha (d.hatT b x), d.l2_hatT_le hb x, d.l2_hatT_le hc x,
    l2_comm x (d.hatT c x)]

theorem torusLabel_eq_infty {x : Fin n → AddCircle (16 : ℝ)}
    [LocallyCompactSpace M] [FirstCountableTopology M]
    (hx : d.ρ + 2 * d.D < l2 x 0) : d.torusLabel x = RoundSphere.infty := by
  change d.fhat (liftVec 16 x) = OnePoint.infty
  exact d.fhat_eq_infty (by rwa [norm_liftVec_eq])

/-- **`B` in the outer region**: if `|x| > 3/8` and `√n δ_B < 1/32`, both ends of every entry of
`B` have `f = ∞` (margin `3/8 - ρ - 6D > 1/32`, `cubical-review.md` fix 5). -/
theorem BT_outer [LocallyCompactSpace M] [FirstCountableTopology M] {a b c : ℤ_[p]}
    (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H) {ρ σ : (torus m n).X}
    (h : (d.BT hG ha hb hc).h ρ σ ≠ 0) (hσ : 3 / 8 < l2 (torus.center 16 m n σ) 0)
    (hδ : √n * d.δB m < 1 / 32) :
    d.torusLabel (torus.center 16 m n ρ) = d.torusLabel (torus.center 16 m n σ) := by
  have hρ := d.ρ_lt.trans d.ρplus_lt
  have hD := d.D_lt
  have h₁ := d.BT_l2 hG ha hb hc h
  have h₂ := l2_triangle (torus.center 16 m n σ) (torus.center 16 m n ρ) 0
  have h₃ := l2_comm (torus.center 16 m n σ) (torus.center 16 m n ρ)
  rw [d.torusLabel_eq_infty (by linarith), d.torusLabel_eq_infty (by linarith)]

end MeshBounds

/-! ### The germ meshes and the maps at index `i` -/

section Index

open scoped Classical

variable [ContinuousVAdd ℤ_[p] M]

/-- All boxes are proper at the germ meshes `m_i = i + 2` (`HSFormal.germMesh`), for large `i`. -/
theorem eventually_good_germ : ∀ᶠ i in atTop, d.Good (germMesh i) :=
  tendsto_germMesh.eventually d.eventually_good

theorem tendsto_comp_germ {f : ℕ → ℝ} {c : ℝ} (hf : Tendsto f atTop (𝓝 c)) :
    Tendsto (fun i ↦ f (germMesh i)) atTop (𝓝 c) :=
  hf.comp tendsto_germMesh

/-- `W_i = Tⁿ_{m_i} ⊗ CPcell` at the germ mesh `m_i = i + 2`. -/
abbrev W (n i : ℕ) : BasedComplex := torusCP (germMesh i) n

/-- **`a_g` at index `i`**: the approximation of `ĥ_{h_g}`, `h_g = rep i g` (l.610), once the mesh
is valid; the identity at the finitely many coarse indices. -/
def aI (i : ℕ) (g : d.G i) : Hom (W n i) (W n i) :=
  if hG : d.Good (germMesh i) then d.aW hG (d.rep i g).val_mem else Hom.id _

theorem aI_of_good {i : ℕ} (hG : d.Good (germMesh i)) (g : d.G i) :
    d.aI i g = d.aW hG (d.rep i g).val_mem := by
  simp only [aI, dite_eq_left hG]

theorem aI_of_not_good {i : ℕ} (hG : ¬d.Good (germMesh i)) (g : d.G i) :
    d.aI i g = Hom.id _ := by
  simp only [aI, dite_eq_right hG]

/-- **`a_1 = 1` exactly.** -/
theorem aI_one (i : ℕ) : d.aI i 1 = Hom.id (W n i) := by
  by_cases hG : d.Good (germMesh i)
  · rw [aI_of_good d hG, d.aW_congr _ (by rw [rep_one, PadicTail.val_one]) _ (zero_mem _),
      aW_zero]
  · exact d.aI_of_not_good hG 1

/-- **(8.4) `a_g z = z` exactly.** -/
theorem aI_z (i : ℕ) (g : d.G i) :
    (d.aI i g).f *ᵥ torusCP.z (germMesh i) n = torusCP.z (germMesh i) n := by
  by_cases hG : d.Good (germMesh i)
  · rw [aI_of_good d hG]; exact d.aW_z _ _
  · rw [aI_of_not_good d hG, Hom.id_f, one_mulVec]

/-- **(8.5)** `B_{g,h} : a_g a_h ≃ a_{gh}` at index `i`, for the pair `q = (g, h)`. -/
def BI (i : ℕ) (q : d.G i × d.G i) :
    Htpy ((d.aI i q.1).comp (d.aI i q.2)) (d.aI i (q.1 * q.2)) :=
  if hG : d.Good (germMesh i) then
    (d.BW hG (d.rep i q.1).val_mem (d.rep i q.2).val_mem (d.rep i (q.1 * q.2)).val_mem).congr
      (by rw [aI_of_good d hG, aI_of_good d hG]) (by rw [aI_of_good d hG])
  else Htpy.ofEq (by rw [aI_of_not_good d hG, aI_of_not_good d hG, aI_of_not_good d hG,
    Hom.id_comp])

theorem BI_h_of_good {i : ℕ} (hG : d.Good (germMesh i)) (q : d.G i × d.G i) :
    (d.BI i q).h = (d.BW hG (d.rep i q.1).val_mem (d.rep i q.2).val_mem
      (d.rep i (q.1 * q.2)).val_mem).h := by
  simp only [BI, dite_eq_left hG, Htpy.congr_h]

/-- The duality `φ_i` of `W_i` (`torusCP.duality`, as in the germ). -/
abbrev phiI (n i : ℕ) : Hom ((W n i).dual (n + 4) (torusCP.dimLE _ n)) (W n i) :=
  (torusCP.duality (germMesh i) n).hom

/-- `a_g φ a_g^*`. -/
abbrev aphiaI (i : ℕ) (g : d.G i) : Hom ((W n i).dual (n + 4) (torusCP.dimLE _ n)) (W n i) :=
  ((d.aI i g).comp (phiI n i)).comp ((d.aI i g).dual (n + 4) (torusCP.dimLE _ n) (torusCP.dimLE _ n))

/-- **(8.6)** `U_g : a_g φ a_g^* ≃ φ` at index `i`. -/
def UI (i : ℕ) (g : d.G i) : Htpy (d.aphiaI i g) (phiI n i) :=
  if hG : d.Good (germMesh i) then
    (d.UW hG (d.rep i g).val_mem).congr (by rw [aphiaI, aI_of_good d hG]; rfl) rfl
  else Htpy.ofEq (by rw [aphiaI, aI_of_not_good d hG, Hom.dual_id, Hom.comp_id, Hom.id_comp])

theorem UI_h_of_good {i : ℕ} (hG : d.Good (germMesh i)) (g : d.G i) :
    (d.UI i g).h = (d.UW hG (d.rep i g).val_mem).h := by
  simp only [UI, dite_eq_left hG, Htpy.congr_h]

/-- `T_g : a_{g⁻¹} a_g ≃ 1` (`B_{g⁻¹,g}` and `a_1 = 1`), the input of (8.7). -/
def TI (i : ℕ) (g : d.G i) : Htpy ((d.aI i g⁻¹).comp (d.aI i g)) (Hom.id (W n i)) :=
  (d.BI i (g⁻¹, g)).congr rfl (by rw [inv_mul_cancel, aI_one])

theorem TI_h (i : ℕ) (g : d.G i) : (d.TI i g).h = (d.BI i (g⁻¹, g)).h := by
  simp only [TI, Htpy.congr_h]

/-- **(8.7)** `V_g = -a φ K + U b^* : a_g φ ≃ φ a_{g⁻¹}^*` at index `i`, `K` the shifted dual of
`T_g` (`K_r = (-1)^{r+1} T^*_{N-r-1}`, l.700). -/
def VI (i : ℕ) (g : d.G i) : Htpy ((d.aI i g).comp (phiI n i))
    ((phiI n i).comp ((d.aI i g⁻¹).dual (n + 4) (torusCP.dimLE _ n) (torusCP.dimLE _ n))) :=
  let K : Htpy (((d.aI i g).dual (n + 4) (torusCP.dimLE _ n) (torusCP.dimLE _ n)).comp
      ((d.aI i g⁻¹).dual (n + 4) (torusCP.dimLE _ n) (torusCP.dimLE _ n))) (Hom.id _) :=
    ((d.TI i g).dual (torusCP.dimLE _ n) (torusCP.dimLE _ n)).congr
      (Hom.dual_comp _ _ _ _ _) (Hom.dual_id _)
  ((K.symm.compLeft ((d.aI i g).comp (phiI n i))).congr (Hom.comp_id _)
    (Hom.comp_assoc _ _ _).symm).trans
    ((d.UI i g).compRight ((d.aI i g⁻¹).dual (n + 4) (torusCP.dimLE _ n) (torusCP.dimLE _ n)))

theorem VI_h (i : ℕ) (g : d.G i) : (d.VI i g).h =
    ((d.aI i g).f * (phiI n i).f) * (-(((-(-1 : ℚ) ^ (n + 4)) •
      ((d.TI i g).hᵀ * (W n i).sgn)))) + (d.UI i g).h * ((d.aI i g⁻¹).f)ᵀ := by
  simp only [VI, Htpy.trans_h, Htpy.congr_h, Htpy.compLeft_h, Htpy.symm_h, Htpy.compRight_h,
    Hom.dual_f, Hom.comp_f]
  rfl

/-- The cocycle relation of the representatives, `h_g + h_h = h_{gh} + k_{g,h}` (l.610). -/
theorem rep_add_rep (i : ℕ) (g h : d.G i) :
    (d.rep i g).val + (d.rep i h).val = (d.rep i (g * h)).val + (d.cocycle i g h).val :=
  d.val_rep_add_val_rep i g h

theorem rep_inv_add_rep (i : ℕ) (g : d.G i) :
    (d.rep i g⁻¹).val + (d.rep i g).val = 0 + (d.cocycle i g⁻¹ g).val := by
  rw [d.rep_add_rep, inv_mul_cancel, rep_one, PadicTail.val_one]

end Index

/-! ### Global `f`-control -/

theorem exists_real_le {ε : ℝ≥0∞} (hε : 0 < ε) : ∃ r : ℝ, 0 < r ∧ ENNReal.ofReal r ≤ ε := by
  obtain ⟨r, -, hr1, hr2⟩ := ENNReal.lt_iff_exists_real_btwn.mp hε
  exact ⟨r, ENNReal.ofReal_pos.mp hr1, hr2.le⟩

/-- `C_p` acts trivially on `Sⁿ`: the graph type is irrelevant for `f`-labels. -/
theorem graphTendsto_retype {J α β : ℕ → Type*} {buf : ∀ i, α i → Prop} {θ θ' : ∀ i, J i → d.Cp}
    {u : ∀ i, J i → Matrix (β i) (α i) ℚ} {a : ∀ i, α i → RoundSphere n}
    {b : ∀ i, β i → RoundSphere n} (hu : GraphTendsto buf θ u a b) :
    GraphTendsto buf θ' u a b := by
  have : graphErr buf θ' u a b = graphErr buf θ u a b :=
    funext fun i ↦ rfl
  rwa [GraphTendsto, this]

section FLabels

variable [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M] [FirstCountableTopology M]

theorem uniformContinuous_torusLabel : UniformContinuous d.torusLabel :=
  CompactSpace.uniformContinuous_of_continuous d.continuous_torusLabel

/-- **`f`-control from carrier bounds**: if every entry `y ← x` has `y` within `δ` of a point
with the same `f`-label as `x`, eventually for every `δ > 0`, the family is `f`-controlled. -/
theorem graphTendsto_f {J α β : ℕ → Type*} {θ : ∀ i, J i → d.Cp}
    (src : ∀ i, α i → Fin n → AddCircle (16 : ℝ)) (tgt : ∀ i, β i → Fin n → AddCircle (16 : ℝ))
    (u : ∀ i, J i → Matrix (β i) (α i) ℚ)
    (h : ∀ δ > 0, ∀ᶠ i in atTop, ∀ j y x, u i j y x ≠ 0 →
      ∃ z, dist (tgt i y) z < δ ∧ d.torusLabel z = d.torusLabel (src i x)) :
    GraphTendsto (fun _ _ ↦ True) θ u (fun i ↦ d.torusLabel ∘ src i)
      (fun i ↦ d.torusLabel ∘ tgt i) := by
  refine ENNReal.tendsto_nhds_zero.mpr fun ε hε ↦ ?_
  obtain ⟨δ, hδ, hδε⟩ := EMetric.uniformContinuous_iff.mp d.uniformContinuous_torusLabel ε hε
  obtain ⟨r, hr, hrδ⟩ := exists_real_le hδ
  filter_upwards [h r hr] with i hi
  refine graphErr_le_iff.mpr fun j y x _ hu ↦ ?_
  obtain ⟨z, hz, hlab⟩ := hi j y x hu
  change edist ((d.torusLabel ∘ tgt i) y) ((d.torusLabel ∘ src i) x) ≤ ε
  simp only [Function.comp_apply]
  rw [← hlab]
  refine (hδε ?_).le
  rw [edist_dist]
  exact ((ENNReal.ofReal_lt_ofReal_iff_of_nonneg dist_nonneg).mpr hz).trans_le hrδ

/-- **The chain models** `D_i = W_i`, `f`-labelled: exactly the germ complex of
`HSFormal.manifoldGerm` for `c = f̂` (`FixedData.fhatS_germCollapse`), mesh `16/(i+2)`. -/
abbrev seqW : ControlledSeq (RoundSphere n) :=
  torusCP.controlledSeq 16 n germMesh tendsto_germMesh d.torusLabel d.continuous_torusLabel

/-- The torus centre of a cell of `W_i`. -/
abbrev cW (i : ℕ) (q : (W n i).X) : Fin n → AddCircle (16 : ℝ) :=
  torus.center 16 (germMesh i) n q.1

theorem seqW_label (i : ℕ) : d.seqW.label i = d.torusLabel ∘ cW i := rfl

/-- The dual sequence `D^{N-*}` (same cells and labels). -/
abbrev seqWdual : ControlledSeq (RoundSphere n) :=
  d.seqW.dual (n + 4) fun i ↦ torusCP.dimLE (germMesh i) n

theorem tendsto_RA_germ :
    Tendsto (fun i ↦ (d.RA (germMesh i) : ℝ) * mesh 16 (germMesh i)) atTop (𝓝 0) :=
  tendsto_comp_germ d.tendsto_RA_mul

theorem tendsto_δB : Tendsto (fun m ↦ d.δB m) atTop (𝓝 0) := by
  have hlim := (d.tendsto_SB.add (d.tendsto_sB.const_mul (n : ℝ))).add
    (tendsto_mesh_atTop.const_mul 2)
  simp only [mul_zero, add_zero] at hlim
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim d.δB_nonneg fun m ↦ ?_
  have h₁ := d.SB_mul_le m
  have h₂ := d.sB_mul_le m
  simp only [δB]
  nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

theorem tendsto_TU_germ : Tendsto (fun i ↦ ((d.TU (germMesh i) : ℝ) + 1) *
    mesh 16 (germMesh i)) atTop (𝓝 0) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (tendsto_comp_germ (by simpa only [add_zero] using d.tendsto_TUbound.add tendsto_mesh_atTop))
    (fun i ↦ mul_nonneg (by positivity) (mesh_nonneg _)) fun i ↦ ?_
  have := d.TU_mul_le (germMesh i)
  simp only
  linarith

/-- The carrier bound of `a_g` at index `i` (for valid meshes). -/
theorem aI_dist {i : ℕ} (hG : d.Good (germMesh i)) {g : d.G i} {y x : (W n i).X}
    (hu : (d.aI i g).f y x ≠ 0) :
    dist (cW i y) (d.hatT (d.rep i g).val (cW i x)) ≤ d.RA (germMesh i) * mesh 16 (germMesh i) := by
  rw [aI_of_good d hG] at hu
  exact d.aT_dist hG (d.rep i g).val_mem (d.aW_ne_zero hG (d.rep i g).val_mem hu)

/-- **`a_g` is `f`-controlled uniformly in `g`** (carrier `RA η → 0` and `f ĥ = f`). -/
theorem graphTendsto_aI :
    GraphTendsto (fun _ _ ↦ True) (fun i g ↦ d.π i g) (fun i g ↦ (d.aI i g).f)
      d.seqW.label d.seqW.label := by
  refine d.graphTendsto_f cW cW _ fun δ hδ ↦ ?_
  filter_upwards [d.tendsto_RA_germ.eventually (gt_mem_nhds hδ), d.eventually_good_germ]
    with i hi hG g y x hu
  exact ⟨_, (d.aI_dist hG hu).trans_lt hi, d.torusLabel_hatT (d.rep i g).val_mem _⟩

/-- **`B` at a mesh, `f`-control on one entry**: inner region by the cocycle displacement, outer
region by `f = ∞`. -/
theorem B_entry_f {m : ℕ} [NeZero m] (hG : d.Good m) {a b c k : ℤ_[p]} (ha : a ∈ d.H)
    (hb : b ∈ d.H) (hc : c ∈ d.H) (hk : k ∈ d.H) (habc : a + b = c + k) {δ δ₁ : ℝ}
    (hδ₁ : d.hatModulus δ₁ + d.δB m < δ) (hδB : √n * d.δB m < 1 / 32)
    (hdisp : ∀ v : EuclideanSpace ℝ (Fin n), ‖v‖ ≤ 2 → ‖d.chartAct k v - v‖ ≤ δ₁)
    {ρ σ : (torus m n).X} (h : (d.BT hG ha hb hc).h ρ σ ≠ 0) :
    ∃ z, dist (torus.center 16 m n ρ) z < δ ∧
      d.torusLabel z = d.torusLabel (torus.center 16 m n σ) := by
  by_cases hσ : l2 (torus.center 16 m n σ) 0 ≤ 3 / 8
  · have hσ' : ‖liftVec 16 (torus.center 16 m n σ)‖ ≤ 1 / 2 := by
      rw [norm_liftVec_eq]; linarith
    refine ⟨_, (d.BT_inner hG ha hb hc hk habc h hσ').trans_lt ?_, d.torusLabel_hatT hc _⟩
    have := d.hatModulus_mono (norm_nonneg _) (hdisp _ (by linarith))
    linarith
  · push Not at hσ
    refine ⟨_, ?_, d.BT_outer hG ha hb hc h hσ hδB⟩
    rw [dist_self]
    linarith [d.hatModulus_nonneg (le_trans (norm_nonneg _) (hdisp 0 (by simp))), d.δB_nonneg m]

theorem eventually_B_params {δ : ℝ} (hδ : 0 < δ) : ∃ δ₁ > 0,
    ∀ᶠ i in atTop, d.Good (germMesh i) ∧ d.hatModulus δ₁ + d.δB (germMesh i) < δ ∧
      √n * d.δB (germMesh i) < 1 / 32 ∧
      ∀ g h : d.G i, ∀ v : EuclideanSpace ℝ (Fin n), ‖v‖ ≤ 2 →
        ‖d.chartAct (d.cocycle i g h).val v - v‖ ≤ δ₁ := by
  obtain ⟨δ₁, hδ₁, hω⟩ := d.exists_hatModulus_le (half_pos hδ)
  refine ⟨δ₁, hδ₁, ?_⟩
  have hB := tendsto_comp_germ d.tendsto_δB
  filter_upwards [d.eventually_good_germ, hB.eventually (gt_mem_nhds (half_pos hδ)),
    (hB.const_mul √n).eventually (gt_mem_nhds (by simp : (√n * 0 : ℝ) < 1 / 32)),
    d.eventually_cocycle_chartAct_lt hδ₁] with i hG h₁ h₂ h₃
  exact ⟨hG, by linarith, h₂, fun g h v hv ↦ (h₃ g h v hv).le⟩

theorem BI_ne_zero {i : ℕ} (hG : d.Good (germMesh i)) {q : d.G i × d.G i}
    {y x : (W n i).X} (hu : (d.BI i q).h y x ≠ 0) :
    (d.BT hG (d.rep i q.1).val_mem (d.rep i q.2).val_mem (d.rep i (q.1 * q.2)).val_mem).h
      y.1 x.1 ≠ 0 := by
  rw [BI_h_of_good d hG] at hu
  exact d.BW_ne_zero _ _ _ _ hu

/-- **`B_{g,h}` is `f`-controlled uniformly in `g, h`** (Lemma 8.2). -/
theorem graphTendsto_BI :
    GraphTendsto (fun _ _ ↦ True) (fun i q ↦ d.π i (q.1 * q.2)) (fun i q ↦ (d.BI i q).h)
      d.seqW.label d.seqW.label := by
  refine d.graphTendsto_f cW cW _ fun δ hδ ↦ ?_
  obtain ⟨δ₁, -, hev⟩ := d.eventually_B_params hδ
  filter_upwards [hev] with i ⟨hG, h₁, h₂, h₃⟩ q y x hu
  exact d.B_entry_f hG _ _ _ (d.cocycle i q.1 q.2).val_mem (d.rep_add_rep i q.1 q.2) h₁ h₂
    (h₃ q.1 q.2) (d.BI_ne_zero hG hu)

/-- The carrier bound of `U_g` at index `i` (for valid meshes). -/
theorem UI_dist {i : ℕ} (hG : d.Good (germMesh i)) {g : d.G i} {y x : (W n i).X}
    (hu : (d.UI i g).h y x ≠ 0) :
    dist (cW i y) (cW i x) ≤ (d.TU (germMesh i) + 1) * mesh 16 (germMesh i) := by
  rw [UI_h_of_good d hG] at hu
  exact d.UT_dist _ _ (d.UW_ne_zero _ _ hu)

/-- **`U_g` is `f`-controlled (local) uniformly in `g`.** -/
theorem graphTendsto_UI :
    GraphTendsto (fun _ _ ↦ True) (fun _ (_ : d.G _) ↦ (1 : d.Cp)) (fun i g ↦ (d.UI i g).h)
      d.seqWdual.label d.seqW.label := by
  refine d.graphTendsto_f cW cW _ fun δ hδ ↦ ?_
  filter_upwards [d.tendsto_TU_germ.eventually (gt_mem_nhds hδ), d.eventually_good_germ]
    with i hi hG g y x hu
  exact ⟨_, (d.UI_dist hG hu).trans_lt hi, rfl⟩

/-- `T_g` is `f`-controlled uniformly in `g`. -/
theorem graphTendsto_TI :
    GraphTendsto (fun _ _ ↦ True) (fun _ (_ : d.G _) ↦ (1 : d.Cp)) (fun i g ↦ (d.TI i g).h)
      d.seqW.label d.seqW.label := by
  refine d.graphTendsto_f cW cW _ fun δ hδ ↦ ?_
  obtain ⟨δ₁, -, hev⟩ := d.eventually_B_params hδ
  filter_upwards [hev] with i ⟨hG, h₁, h₂, h₃⟩ g y x hu
  rw [TI_h] at hu
  exact d.B_entry_f hG _ _ _ (d.cocycle i g⁻¹ g).val_mem (d.rep_add_rep i g⁻¹ g) h₁ h₂
    (h₃ g⁻¹ g) (d.BI_ne_zero (q := (g⁻¹, g)) hG hu)

/-- **`V_g` is `f`-controlled uniformly in `g`**: `V = -a φ K + U b^*` with `K` the shifted dual
of `T_g`; transposes keep `f`-control. -/
theorem graphTendsto_VI :
    GraphTendsto (fun _ _ ↦ True) (fun _ (_ : d.G _) ↦ (1 : d.Cp)) (fun i g ↦ (d.VI i g).h)
      d.seqWdual.label d.seqW.label := by
  have hA := d.graphTendsto_retype (θ' := fun _ _ ↦ (1 : d.Cp)) d.graphTendsto_aI
  have hφ : PropTendstoOn (fun _ _ ↦ True) (fun i ↦ (phiI n i).f) d.seqW.label
      d.seqW.label :=
    ((torusCP.controlledDuality 16 n germMesh tendsto_germMesh d.torusLabel
      d.continuous_torusLabel).hom.tendsto).on _
  have hAφ := (hφ.graphTendsto (J := d.G) (H := d.Cp)).mul hA
    (Eventually.of_forall fun _ _ _ _ _ _ ↦ trivial)
  have hT := d.graphTendsto_TI.transpose
  have hsgn : PropTendstoOn (fun _ _ ↦ True) (fun i ↦ (W n i).sgn) d.seqW.label
      d.seqW.label := (BasedComplex.PropTendsto.sgn).on _
  have hK := ((hT.mul_right hsgn (Eventually.of_forall fun _ _ _ _ _ ↦ trivial)).smul
    (fun _ _ ↦ -(-1 : ℚ) ^ (n + 4))).neg
  have h₁ := d.graphTendsto_retype (θ' := fun _ _ ↦ (1 : d.Cp))
    (hK.mul hAφ (Eventually.of_forall fun _ _ _ _ _ _ ↦ trivial))
  have hb := (hA.reindex fun i g ↦ g⁻¹).transpose
  have h₂ := d.graphTendsto_retype (θ' := fun _ _ ↦ (1 : d.Cp))
    (hb.mul d.graphTendsto_UI (Eventually.of_forall fun _ _ _ _ _ _ ↦ trivial))
  exact (h₁.add h₂).congr rfl (funext₂ fun i g ↦ (d.VI_h i g).symm)

end FLabels

end HSFormal.FixedData

end
end

end _Consolidated_001

-- Source: HSFormal.InducedClass
section _Consolidated_002

@[expose] public section

/-!
# The induced class `𝔡` and `Res 𝔡 = [C]` (manuscript §10, (10.1)–(10.4), Lemmas 5.1–5.2)

For `S : cd.SheetData π` (the hypotheses of (★)):

* `Ech`: the averaged projector `E = q⁻¹ ∑_{g ∈ G_i} A_g ⊗ R_{g⁻¹}` (10.2) on `Ind C`, a chain map
  of `ℬ_{G,Z}(T × Sⁿ)` (`Eg_comm`); `idemH : E² ≃ E` with homotopy `q⁻² ∑_{g,h} B̂_{g,h}` and
  `adjH : ΦE ≃ E^*Φ` with homotopy `q⁻¹ ∑_g V̂_g`.  Each equation holds sequencewise by
  `SheetData` (`R0_seq`, `R2_seq`, `R3_seq`); the worst-sequence lemma turns this into uniform
  endpoint estimates, so the shifted sums satisfy the equations (`extM_eq_of_sum_unif`).
* `proj`, `split`, `corner`: Lemma 5.1, the normalized corner `(D, q⁻¹ r Φ r^*)` (10.3) of a
  truncated Balmer–Schlichting splitting, with `q = (|G_i|)_i` (`qG`).
* `rowColumn`: the data (5.6)–(5.7) of Lemma 5.2 after `Res`, with row `u = q Res(E) ε` and column
  `v = η Res(E)` through the sheet `1` (`u_b = A_b`, `v_a = q⁻¹ A_{a⁻¹}`).  `uv`, `uE` and `conj`
  follow formally from `E² ≃ E`, `ΦE ≃ E^*Φ` and `A_1 = 1`; `vu` uses the blocks `q⁻¹ B̂_{s'⁻¹,s}`
  (`vuH`), which are `T`-controlled after forgetting `G`.
* `res_cls_corner`: `Res 𝔡 = [C]` (Lemma 5.2, (5.8)), hence `inducedClass : InducedClass` and the
  weak form `inducedClass_weak` (equality after `push`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric LTheory AsymptoticObject
  AsymptoticCategory Compression
open scoped ENNReal Topology Pointwise

theorem sum_sheet_prod_mul {Γ B A : Type*} [Group Γ] [Fintype Γ] (a : Γ → Matrix B A ℚ) :
    ∑ p : Γ × Γ, sheet (p.1 * p.2) (a (p.1 * p.2)) =
      (Fintype.card Γ : ℚ) • ∑ k, sheet k (a k) := by
  rw [Fintype.sum_prod_type]
  have h : ∀ g : Γ, ∑ h, sheet (g * h) (a (g * h)) = ∑ k, sheet k (a k) := fun g ↦
    Fintype.sum_equiv (Equiv.mulLeft g) _ _ fun _ ↦ rfl
  simp only [h, Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℚ]

section HomotopySucc

variable {V : Type*} [Category V] [Preadditive V]

/-- A homotopy on `ℤ`-indexed chain complexes from its components `k m : K_m ⟶ L_{m+1}`. -/
def homotopyOfSucc {K L : ChainComplex V ℤ} {f g : K ⟶ L} (k : ∀ m, K.X m ⟶ L.X (m + 1))
    (hk : ∀ m, f.f (m + 1) = K.d (m + 1) m ≫ k m + k (m + 1) ≫ L.d (m + 1 + 1) (m + 1) +
      g.f (m + 1)) : Homotopy f g where
  hom i j := if h : i + 1 = j then k i ≫ eqToHom (by rw [h]) else 0
  zero i j hij := dite_eq_right fun h ↦ hij h
  comm i := by
    obtain ⟨m, rfl⟩ : ∃ m, i = m + 1 := ⟨i - 1, by ring⟩
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel (m + 1) m from rfl),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (m + 1 + 1) (m + 1) from rfl), dite_eq_left rfl,
      dite_eq_left rfl]
    simpa only [eqToHom_refl, Category.comp_id] using hk m

end HomotopySucc

namespace ControlData

variable {p : ℕ} {cd : ControlData p} {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* cd.Cp}

namespace SheetData

variable (S : cd.SheetData π)

/-- The scalar based module in degree `r`. -/
abbrev Mo (r : ℤ) : AsymptoticObject (scalarHom cd.Cp) cd.X := (S.toAction.C.C.X r).as.as

/-- Its free sheets `Ind`, (10.1). -/
abbrev Mg (r : ℤ) : AsymptoticObject π cd.X := cd.sheetObj π (S.toAction.C.C.X r)

/-- A controlled representative of the differential `d̂`. -/
def δ (r r' : ℤ) : S.Mo r ⟶ S.Mo r' := repM (S.toAction.C.C.d r r')

/-- A controlled representative of `φ̂`. -/
def Φr (r : ℤ) : S.Mo (cd.N - r) ⟶ S.Mo r := repM (S.toAction.C.φ.f r)

/-- The matrices of `d̂` on the orbit representatives. -/
abbrev Dm (r r' : ℤ) : ScalarFamily (S.Mg r) (S.Mg r') := scalarMatrix π (S.δ r r').1

/-- The matrices of `φ̂` on the orbit representatives. -/
abbrev Pm (r : ℤ) : ScalarFamily (S.Mg (cd.N - r)) (S.Mg r) := scalarMatrix π (S.Φr r).1

theorem CG_d (r r' : ℤ) :
    S.toAction.CG.d r r' = extM cd.Z ((AsymptoticObject.freeSheet π).map (S.δ r r')) := by
  change (cd.ind π).F.map (S.toAction.C.C.d r r') = _
  rw [← extM_repM (S.toAction.C.C.d r r')]
  rfl

theorem ind_d (r r' : ℤ) : (cd.ind π).F.map (S.toAction.C.C.d r r') =
    extM cd.Z ((AsymptoticObject.freeSheet π).map (S.δ r r')) :=
  S.CG_d r r'

theorem φG_f (r : ℤ) :
    S.toAction.φG.f r = extM cd.Z ((AsymptoticObject.freeSheet π).map (S.Φr r)) := by
  change (cd.ind π).F.map (S.toAction.C.φ.f r) = _
  rw [← extM_repM (S.toAction.C.φ.f r)]
  rfl

/-- The normalizing sequence `q = (|G_i|)_i`. -/
def qs (i : ℕ) : ℚ := (Fintype.card (G i) : ℚ)

theorem qs_ne_zero (i : ℕ) : qs (G := G) i ≠ 0 :=
  Nat.cast_ne_zero.mpr Fintype.card_ne_zero

/-- The averaged projector `E_r = q⁻¹ ∑_g A_g ⊗ R_{g⁻¹}` of (10.2) in degree `r`. -/
abbrev Eg (r : ℤ) : S.Mg r ⟶ S.Mg r := graphAverage (S.toAction.A r) (S.toAction.hA r)

theorem Eg_val (r : ℤ) (i : ℕ) :
    (S.Eg r).1 i = ∑ g, sheet g ((qs (G := G) i)⁻¹ • S.toAction.A r i g) :=
  rfl

/-- The residual of `A_g d = d A_g`. -/
def R0 (r r' : ℤ) : GraphFamily G (S.Mg r) (S.Mg r') :=
  fun i g ↦ S.Dm r r' i * S.toAction.A r i g - S.toAction.A r' i g * S.Dm r r' i

theorem R0_seq (r r' : ℤ) (g : ∀ i, G i) :
    Tendsto (fun i ↦ matEd cd.Z (S.R0 r r' i (g i)) ((S.Mg r).label i) ((S.Mg r').label i))
      atTop (𝓝 0) := by
  have h := S.toAction.comm g r r'
  rw [CG_d] at h
  simp only [ControlData.shift] at h
  erw [extM_comp, extM_comp] at h
  refine tendsto_matEd_of_extM_eq (fun h ↦ cd.smul_Z h) h g _ fun i ↦ ?_
  simp only [comp_val, freeSheet_map, sheetHom_val, Pi.one_apply, sheet_mul, one_mul, mul_one,
    ← sheet_sub, R0]

theorem Eg_comm (r r' : ℤ) :
    extM cd.Z (S.Eg r) ≫ S.toAction.CG.d r r' = S.toAction.CG.d r r' ≫ extM cd.Z (S.Eg r') := by
  erw [CG_d, extM_comp, extM_comp]
  refine extM_eq_of_sum_unif (fun h ↦ cd.smul_Z h) (fun _ ↦ id) (S.R0 r r')
    (fun i _ ↦ (qs (G := G) i)⁻¹) (tendsto_iSup_of_forall_seq (S.R0_seq r r')) fun i ↦ ?_
  simp only [comp_val, Eg_val, freeSheet_map, sheetHom_val, Pi.one_apply, Matrix.mul_sum,
    Matrix.sum_mul, sheet_mul, one_mul, mul_one, ← Finset.sum_sub_distrib, ← sheet_sub, R0,
    Matrix.mul_smul, Matrix.smul_mul, smul_sub, id]

/-- The averaged projector `E` of (10.2) as a chain map of `ℬ_{G,Z}(T × Sⁿ)`. -/
def Ech : S.toAction.CG ⟶ S.toAction.CG where
  f r := extM cd.Z (S.Eg r)
  comm' r r' _ := S.Eg_comm r r'

/-- The residual of `A_g A_h ≃ A_{gh}` with the homotopy `B̂_{g,h}`, in degree `m + 1`. -/
def R2 (m : ℤ) : GraphFamily (fun i ↦ G i × G i) (S.Mg (m + 1)) (S.Mg (m + 1)) :=
  fun i p ↦ S.toAction.A (m + 1) i p.1 * S.toAction.A (m + 1) i p.2 -
    (S.B m i p * S.Dm (m + 1) m i + S.Dm (m + 1 + 1) (m + 1) i * S.B (m + 1) i p +
      S.toAction.A (m + 1) i (p.1 * p.2))

theorem R2_seq (m : ℤ) (gh : ∀ i, G i × G i) :
    Tendsto (fun i ↦ matEd cd.Z (S.R2 m i (gh i)) ((S.Mg (m + 1)).label i)
      ((S.Mg (m + 1)).label i)) atTop (𝓝 0) := by
  obtain ⟨H, hH⟩ := S.mul (fun i ↦ (gh i).1) (fun i ↦ (gh i).2)
  have h := HomotopyIdempotent.comm_succ H m
  rw [hH m, hH (m + 1), CG_d, CG_d] at h
  dsimp only [HomologicalComplex.comp_f, SheetAction.act, ControlData.shift] at h
  erw [extM_comp, extM_comp, extM_comp] at h
  erw [extM_add] at h
  refine tendsto_matEd_of_extM_eq (fun h ↦ cd.smul_Z h) h (fun i ↦ (gh i).1 * (gh i).2) _
    fun i ↦ ?_
  erw [add_val, add_val, comp_val, comp_val]
  simp only [comp_val, freeSheet_map, sheetHom_val, Pi.one_apply, Pi.mul_apply,
    sheet_mul, one_mul, mul_one, ← sheet_add, R2, Prod.mk.eta]
  erw [← sheet_add, ← sheet_sub]

theorem Eg_val_prod (r : ℤ) (i : ℕ) :
    (S.Eg r).1 i = ∑ p : G i × G i,
      sheet (p.1 * p.2) (((qs (G := G) i)⁻¹ ^ 2) • S.toAction.A r i (p.1 * p.2)) := by
  rw [sum_sheet_prod_mul (fun k ↦ ((qs (G := G) i)⁻¹ ^ 2) • S.toAction.A r i k), Eg_val,
    Finset.smul_sum]
  refine Finset.sum_congr rfl fun k _ ↦ ?_
  rw [← sheet_smul, smul_smul]
  congr 2
  have := qs_ne_zero (G := G) i
  rw [qs] at this ⊢
  field_simp

theorem Eg_mul_Eg (r : ℤ) (i : ℕ) :
    (S.Eg r).1 i * (S.Eg r).1 i = ∑ p : G i × G i, sheet (p.1 * p.2)
      (((qs (G := G) i)⁻¹ ^ 2) • (S.toAction.A r i p.1 * S.toAction.A r i p.2)) := by
  rw [Eg_val, Matrix.sum_mul, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun g _ ↦ ?_
  rw [Matrix.mul_sum]
  refine Finset.sum_congr rfl fun h _ ↦ ?_
  rw [sheet_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, pow_two]

/-- The homotopy `q⁻² ∑_{g,h} B̂_{g,h} ⊗ R_{(gh)⁻¹}` of (10.2). -/
abbrev K1 (m : ℤ) : S.Mg m ⟶ S.Mg (m + 1) :=
  graphSum _ _ ((S.hB m).smul fun i _ ↦ (qs (G := G) i)⁻¹ ^ 2)

/-- (10.2): `E² ≃ E` in `ℬ_{G,Z}(T × Sⁿ)`. -/
def idemH : Homotopy (S.Ech ≫ S.Ech) S.Ech :=
  homotopyOfSucc (fun m ↦ extM cd.Z (S.K1 m)) fun m ↦ by
    rw [HomologicalComplex.comp_f, CG_d, CG_d]
    dsimp only [Ech]
    erw [extM_comp, extM_comp, extM_comp]
    erw [extM_add]
    refine extM_eq_of_sum_unif (fun h ↦ cd.smul_Z h) (fun _ p ↦ p.1 * p.2) (S.R2 m)
      (fun i _ ↦ (qs (G := G) i)⁻¹ ^ 2) (tendsto_iSup_of_forall_seq (S.R2_seq m)) fun i ↦ ?_
    erw [comp_val, add_val, add_val, comp_val, comp_val, Eg_mul_Eg, Eg_val_prod, graphSum_val,
      graphSum_val, freeSheet_map, freeSheet_map, sheetHom_val, sheetHom_val, Matrix.sum_mul,
      Matrix.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib,
      ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun p _ ↦ ?_
    simp only [Pi.one_apply, sheet_mul, one_mul, mul_one, ← sheet_add]
    erw [← sheet_add, ← sheet_sub]
    congr 1
    simp only [R2, smul_sub, smul_add, Matrix.smul_mul, Matrix.mul_smul]

/-- The sign `(-1)^{m+1}` of the dual differential. -/
def sg (m : ℤ) : ℚ := (((m + 1).negOnePow : ℤˣ) : ℤ)

/-- The residual of `A_g φ̂ ≃ φ̂ A_{g⁻¹}^*` with the homotopy `V̂_g`, in degree `m + 1`. -/
def R3 (m : ℤ) : GraphFamily G (S.Mg (cd.N - (m + 1))) (S.Mg (m + 1)) :=
  fun i g ↦ S.toAction.A (m + 1) i g * S.Pm (m + 1) i -
    (sg m • (S.V m i g * (S.Dm (cd.N - m) (cd.N - (m + 1)) i)ᵀ) +
      S.Dm (m + 1 + 1) (m + 1) i * S.V (m + 1) i g +
      S.Pm (m + 1) i * (S.toAction.A (cd.N - (m + 1)) i g⁻¹)ᵀ)

theorem R3_seq (m : ℤ) (g : ∀ i, G i) :
    Tendsto (fun i ↦ matEd cd.Z (S.R3 m i (g i)) ((S.Mg (cd.N - (m + 1))).label i)
      ((S.Mg (m + 1)).label i)) atTop (𝓝 0) := by
  obtain ⟨H, hH⟩ := S.adj g
  have h := HomotopyIdempotent.comm_succ H m
  rw [hH m, hH (m + 1)] at h
  simp only [HomologicalComplex.comp_f, CG_d, φG_f, dualHom_f] at h
  dsimp only [SheetAction.act, ControlData.shift] at h
  erw [extM_star, extM_star, extM_units_smul_rat, extM_comp, extM_comp, extM_comp, extM_comp] at h
  erw [extM_add] at h
  refine tendsto_matEd_of_extM_eq (fun h ↦ cd.smul_Z h) h g _ fun i ↦ ?_
  erw [add_val, add_val, comp_val, comp_val, comp_val, smul_val]
  simp only [comp_val, freeSheet_map, sheetHom_val, Pi.one_apply,
    Pi.inv_apply, transpose_val, sheet_transpose, inv_one, inv_inv, sheet_mul, one_mul, mul_one,
    Matrix.mul_smul, ← sheet_smul, ← sheet_add, R3, sg]
  erw [← sheet_add, ← sheet_sub]

/-- The homotopy `q⁻¹ ∑_g V̂_g ⊗ R_{g⁻¹}` of (10.2). -/
abbrev K2 (m : ℤ) : S.Mg (cd.N - m) ⟶ S.Mg (m + 1) :=
  graphSum _ _ ((S.hV m).smul fun i _ ↦ (qs (G := G) i)⁻¹)

theorem dual_part (m : ℤ) (i : ℕ) :
    sheet (1 : G i) (S.Pm (m + 1) i) * ((S.Eg (cd.N - (m + 1))).1 i)ᵀ = ∑ g, sheet g
      ((qs (G := G) i)⁻¹ • (S.Pm (m + 1) i * (S.toAction.A (cd.N - (m + 1)) i g⁻¹)ᵀ)) := by
  rw [Eg_val, Matrix.transpose_sum, Matrix.mul_sum]
  exact Fintype.sum_equiv (Equiv.inv (G i)) _ _ fun g ↦ by
    simp [sheet_transpose, sheet_mul, Matrix.transpose_smul, Matrix.mul_smul, sheet_smul]

/-- (10.2): `ΦE ≃ E^*Φ` in `ℬ_{G,Z}(T × Sⁿ)`. -/
def adjH :
    Homotopy (S.toAction.φG ≫ S.Ech) (dualHom (cd.BG π).inv cd.N S.Ech ≫ S.toAction.φG) :=
  homotopyOfSucc (fun m ↦ extM cd.Z (S.K2 m)) fun m ↦ by
    simp only [HomologicalComplex.comp_f, CG_d, φG_f, dualHom_f]
    dsimp only [Ech]
    erw [extM_star, extM_star, extM_units_smul_rat, extM_comp, extM_comp, extM_comp, extM_comp]
    erw [extM_add]
    refine extM_eq_of_sum_unif (fun h ↦ cd.smul_Z h) (fun _ ↦ id) (S.R3 m)
      (fun i _ ↦ (qs (G := G) i)⁻¹) (tendsto_iSup_of_forall_seq (S.R3_seq m)) fun i ↦ ?_
    erw [comp_val, add_val, add_val, comp_val, comp_val, comp_val, smul_val, transpose_val,
      transpose_val, freeSheet_map, freeSheet_map, freeSheet_map, sheetHom_val, sheetHom_val,
      sheetHom_val, Pi.one_apply, dual_part, Eg_val, graphSum_val,
      graphSum_val, Matrix.sum_mul, Matrix.sum_mul, Matrix.mul_sum, ← Finset.sum_add_distrib,
      ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun g _ ↦ ?_
    simp only [sheet_transpose, inv_one, Matrix.mul_smul, sheet_mul, one_mul, mul_one, id,
      ← sheet_smul, ← sheet_add]
    erw [← sheet_add, ← sheet_sub]
    congr 1
    simp only [R3, sg, smul_sub, smul_add, Matrix.smul_mul]
    rw [smul_comm ((qs (G := G) i)⁻¹)]

/-- `W = Ind(C, φ̂) = (C ⊗ ℚ[G], Φ)`, (10.1)–(10.2). -/
abbrev W : SymPoincare (cd.BG π).inv cd.N := S.toAction.C.map (cd.ind π)

theorem W_p : S.W.p = 𝟙 _ := by
  rw [SymPoincare.map_p, S.toAction.p_eq]
  exact CategoryTheory.Functor.map_id _ _

/-- The hypotheses of Lemma 5.1 for the averaged projector (10.2). -/
def proj : HomotopyProjector (cd.BG π).inv cd.N S.W where
  E := S.Ech
  E_kar := by rw [W_p, Category.id_comp, Category.comp_id]
  idem := S.idemH
  adj := S.adjH

/-- `q = (|G_i|)_i` on `ℬ_{G,Z}(T × Sⁿ)`. -/
abbrev qG (_ : cd.SheetData π) : CentralUnit (cd.BG π).inv :=
  seqUnit cd.Z (π := π) (qs (G := G)) qs_ne_zero

/-- `q = (|G_i|)_i` on `ℬ_{1,Z}(T × Sⁿ)`. -/
abbrev q1 (_ : cd.SheetData π) : CentralUnit cd.B1.inv :=
  seqUnit cd.Z (π := scalarHom cd.Cp) (qs (G := G)) qs_ne_zero

/-- A truncated Balmer–Schlichting splitting (5.4) of `E`. -/
def split : HomotopySplitting S.proj := S.proj.exists_splitting.choose

theorem split_supp : SupportedIn S.split.e 0 cd.N := S.proj.exists_splitting.choose_spec

/-- The normalized corner `(D, q⁻¹ r Φ r^*)` of (10.3). -/
def corner : SymPoincare (cd.BG π).inv cd.N :=
  HomotopySplitting.corner S.split S.qG S.split_supp

theorem hq (A : cd.BG π) : (cd.res π).F.map (S.qG.inv A) = S.q1.inv ((cd.res π).F.obj A) :=
  congrArg (extM cd.Z) (forgetHom_seqScalar _ _)

/-- `Res E`. -/
abbrev ResE : (cd.res π).mapC S.toAction.CG ⟶ (cd.res π).mapC S.toAction.CG :=
  (cd.res π).mapH S.Ech

/-- The inclusion of the sheet `1`, `η : C → Res Ind C`. -/
abbrev ηC := sheetInclC π (fun h ↦ cd.smul_Z h) S.toAction.C.C

/-- The projection onto the sheet `1`, `ε : Res Ind C → C`. -/
abbrev εC := sheetProjC π (fun h ↦ cd.smul_Z h) S.toAction.C.C

/-- The `(1, 1)` block of `E` is `q⁻¹ A_1 = q⁻¹` (manuscript (5.3) with `A_1 = 1`). -/
theorem ηC_ResE_εC : S.ηC ≫ S.ResE ≫ S.εC = S.q1.symm.chain S.toAction.C.C := by
  ext r
  change extM _ _ ≫ extM _ (forgetHom (S.Eg r)) ≫ extM _ _ = extM _ _
  rw [extM_comp, extM_comp]
  congr 1
  refine hom_ext fun i ↦ ?_
  dsimp only [Eg, graphAverage]
  rw [sheetIncl_graphSum_sheetProj, seqScalar_val]
  ext c b
  rw [Matrix.of_apply, Matrix.smul_apply, Matrix.smul_apply, id_val_scalar_apply,
    S.toAction.A_one]
  rfl

local notation "𝐊" => HomotopyCategory.quotient _ (ComplexShape.down ℤ)

/-- The homotopy of `vu ≃ E` (5.6): the block `(s', s)` is `q⁻¹ B̂_{s'⁻¹, s}`. -/
def Kvu (m : ℤ) : forgetObj (S.Mg m) ⟶ forgetObj (S.Mg (m + 1)) :=
  blockHom (S.B m) (S.hB m) fun i ↦ (qs (G := G) i)⁻¹

theorem Kvu_val (m : ℤ) (i : ℕ) :
    (S.Kvu m).1 i = blockMat (M := S.Mg m) (N := S.Mg (m + 1))
      (fun i s' s ↦ (qs (G := G) i)⁻¹ • S.B m i (s'⁻¹, s)) i :=
  rfl

/-- The row `u = q Res(E) ε` of (5.6), `u_b = A_b`. -/
abbrev u : (cd.res π).mapC S.toAction.CG ⟶ S.toAction.C.C :=
  S.ResE ≫ S.εC ≫ S.q1.chain S.toAction.C.C

/-- The column `v = η Res(E)` of (5.6), `v_a = q⁻¹ A_{a⁻¹}`. -/
abbrev v : S.toAction.C.C ⟶ (cd.res π).mapC S.toAction.CG := S.ηC ≫ S.ResE

theorem kResE_idem : 𝐊.map S.ResE ≫ 𝐊.map S.ResE = 𝐊.map S.ResE := by
  rw [← Functor.map_comp]
  exact HomotopyCategory.eq_of_homotopy _ _ (S.proj.map (cd.res π)).idem

theorem kResE_adj : 𝐊.map ((S.W.map (cd.res π)).φ ≫ S.ResE) =
    𝐊.map (dualHom cd.B1.inv cd.N S.ResE ≫ (S.W.map (cd.res π)).φ) :=
  HomotopyCategory.eq_of_homotopy _ _ (S.proj.map (cd.res π)).adj

theorem Wres_p : (S.W.map (cd.res π)).p = 𝟙 _ := by
  rw [SymPoincare.map_p, W_p]
  exact CategoryTheory.Functor.map_id _ _

theorem kdual_ResE :
    𝐊.map (dualHom cd.B1.inv cd.N S.ResE ≫ (S.W.map (cd.res π)).φ ≫ S.ResE) =
      𝐊.map ((S.W.map (cd.res π)).φ ≫ S.ResE) := by
  calc 𝐊.map (dualHom cd.B1.inv cd.N S.ResE ≫ (S.W.map (cd.res π)).φ ≫ S.ResE)
      = 𝐊.map (dualHom cd.B1.inv cd.N S.ResE) ≫
          𝐊.map ((S.W.map (cd.res π)).φ ≫ S.ResE) := Functor.map_comp _ _ _
    _ = 𝐊.map (dualHom cd.B1.inv cd.N S.ResE) ≫
          𝐊.map (dualHom cd.B1.inv cd.N S.ResE ≫ (S.W.map (cd.res π)).φ) := by rw [kResE_adj]
    _ = 𝐊.map (dualHom cd.B1.inv cd.N (S.ResE ≫ S.ResE)) ≫ 𝐊.map (S.W.map (cd.res π)).φ := by
        rw [dualHom_comp]; simp only [Functor.map_comp, Category.assoc]
    _ = 𝐊.map (dualHom cd.B1.inv cd.N S.ResE) ≫ 𝐊.map (S.W.map (cd.res π)).φ := by
        rw [kmap_dualHom, kmap_dualHom, Functor.map_comp, kResE_idem]
    _ = 𝐊.map ((S.W.map (cd.res π)).φ ≫ S.ResE) := by rw [← Functor.map_comp, kResE_adj]

theorem vu_residual (m : ℤ) (i : ℕ) :
    (forgetHom (S.Eg (m + 1)) ≫ sheetProj π (S.Mo (m + 1)) ≫ seqScalar (qs (G := G)) (S.Mo (m + 1)) ≫
        sheetIncl π (S.Mo (m + 1)) ≫ forgetHom (S.Eg (m + 1))).1 i -
      ((forgetHom ((AsymptoticObject.freeSheet π).map (S.δ (m + 1) m)) ≫ S.Kvu m :
          forgetObj (S.Mg (m + 1)) ⟶ forgetObj (S.Mg (m + 1))) +
        (S.Kvu (m + 1) ≫ forgetHom ((AsymptoticObject.freeSheet π).map (S.δ (m + 1 + 1) (m + 1))) :
          forgetObj (S.Mg (m + 1)) ⟶ forgetObj (S.Mg (m + 1))) +
        forgetHom (S.Eg (m + 1))).1 i =
      blockMat (M := S.Mg (m + 1)) (N := S.Mg (m + 1))
        (fun i s' s ↦ (qs (G := G) i)⁻¹ • S.R2 m i (s'⁻¹, s)) i := by
  dsimp only [Eg, graphAverage]
  rw [forgetHom_sheetOne_comp, add_val, add_val, comp_val, comp_val, Kvu_val, Kvu_val,
    freeSheet_map, freeSheet_map, blockMat_mul_freeSheet, freeSheet_mul_blockMat,
    forgetHom_graphSum, blockMat_add, blockMat_add, blockMat_sub]
  congr 1
  funext i s' s
  have hq := qs_ne_zero (G := G) i
  simp only [R2, Matrix.smul_mul, Matrix.mul_smul, smul_smul, smul_sub, smul_add]
  simp only [qs] at hq ⊢
  rw [show (Fintype.card (G i) : ℚ) * ((Fintype.card (G i) : ℚ)⁻¹ * (Fintype.card (G i) : ℚ)⁻¹) =
    (Fintype.card (G i) : ℚ)⁻¹ by field_simp]

theorem vu_eq (m : ℤ) :
    extM cd.Z (forgetHom (S.Eg (m + 1)) ≫ sheetProj π (S.Mo (m + 1)) ≫
        seqScalar (qs (G := G)) (S.Mo (m + 1)) ≫ sheetIncl π (S.Mo (m + 1)) ≫
          forgetHom (S.Eg (m + 1))) =
      extM cd.Z ((forgetHom ((AsymptoticObject.freeSheet π).map (S.δ (m + 1) m)) ≫ S.Kvu m :
          forgetObj (S.Mg (m + 1)) ⟶ forgetObj (S.Mg (m + 1))) +
        (S.Kvu (m + 1) ≫ forgetHom ((AsymptoticObject.freeSheet π).map (S.δ (m + 1 + 1) (m + 1))) :
          forgetObj (S.Mg (m + 1)) ⟶ forgetObj (S.Mg (m + 1))) +
        forgetHom (S.Eg (m + 1))) := by
  refine extM_eq_of_forget_entries (r := fun i ↦ ⨆ p, matEd cd.Z (S.R2 m i p)
    ((S.Mg (m + 1)).label i) ((S.Mg (m + 1)).label i)) (tendsto_iSup_of_forall_seq (S.R2_seq m))
    fun i x y hxy ↦ ?_
  rw [S.vu_residual m i, blockMat_apply, Matrix.smul_apply, smul_eq_mul] at hxy
  have h := infEDist_le_matEd (Z := cd.Z) (source := (S.Mg (m + 1)).label i)
    (target := (S.Mg (m + 1)).label i) (right_ne_zero_of_mul hxy)
  simp only [fullLabel, infEDist_smul_of_invariant (fun h ↦ cd.smul_Z h)]
  exact ⟨h.1.trans (le_iSup_of_le _ le_rfl), h.2.trans (le_iSup_of_le _ le_rfl)⟩

theorem res_map_extM {M N : AsymptoticObject π cd.X} (f : M ⟶ N) :
    (cd.res π).F.map (extM cd.Z f) = extM cd.Z (forgetHom f) :=
  rfl

/-- `vu ≃ E` (5.6) after forgetting the action, with the homotopy `Kvu`. -/
def vuH : Homotopy (S.u ≫ S.v) (S.proj.map (cd.res π)).E :=
  homotopyOfSucc (fun m ↦ extM cd.Z (S.Kvu m)) fun m ↦ by
    simp only [HomologicalComplex.comp_f, Functor.mapHomologicalComplex_obj_d,
      Functor.mapHomologicalComplex_map_f, HomotopyProjector.map_E, CentralUnit.chain_f, seqUnit_hom]
    dsimp only [proj, Ech, sheetInclE, sheetProjE]
    erw [ind_d, ind_d, res_map_extM, res_map_extM, res_map_extM, sheetProjC_f, sheetInclC_f]
    dsimp only [sheetInclE, sheetProjE]
    repeat erw [extM_comp]
    erw [extM_add]
    refine Eq.trans ?_ (S.vu_eq m)
    congr 1
    erw [Category.assoc, Category.assoc]; rfl

/-- **Lemma 5.2, (5.6)–(5.7)** for the averaged projector, after forgetting the action. -/
def rowColumn : RowColumn cd.B1.inv cd.N (S.proj.map (cd.res π)) S.toAction.C S.q1 where
  u := S.u
  v := S.v
  u_kar := by rw [Wres_p, S.toAction.p_eq, Category.id_comp, Category.comp_id]
  v_kar := by rw [Wres_p, S.toAction.p_eq, Category.id_comp, Category.comp_id]
  uv := HomotopyCategory.homotopyOfEq _ _ (by
    rw [S.toAction.p_eq]
    calc 𝐊.map (S.v ≫ S.u) = 𝐊.map S.ηC ≫ (𝐊.map S.ResE ≫ 𝐊.map S.ResE) ≫
          𝐊.map (S.εC ≫ S.q1.chain S.toAction.C.C) := by
          simp only [Functor.map_comp, Category.assoc]
      _ = 𝐊.map ((S.ηC ≫ S.ResE ≫ S.εC) ≫ S.q1.chain S.toAction.C.C) := by
          erw [kResE_idem]; simp only [Functor.map_comp, Category.assoc]
      _ = 𝐊.map (𝟙 _) := by rw [ηC_ResE_εC, CentralUnit.symm_chain_chain])
  vu := S.vuH
  uE := HomotopyCategory.homotopyOfEq _ _ (by
    calc 𝐊.map (S.ResE ≫ S.u) = (𝐊.map S.ResE ≫ 𝐊.map S.ResE) ≫
          𝐊.map (S.εC ≫ S.q1.chain S.toAction.C.C) := by
          simp only [Functor.map_comp, Category.assoc]
      _ = 𝐊.map S.u := by rw [kResE_idem]; simp only [Functor.map_comp])
  conj := HomotopyCategory.homotopyOfEq _ _ (by
    have hε := dualHom_sheetProjC_comp (π := π) (hZ := fun h ↦ cd.smul_Z h) (N := cd.N)
      S.toAction.C.φ
    calc 𝐊.map (dualHom cd.B1.inv cd.N S.u ≫ (S.W.map (cd.res π)).φ ≫ S.u)
        = 𝐊.map (S.q1.chain _ ≫ dualHom cd.B1.inv cd.N S.εC) ≫
            𝐊.map (dualHom cd.B1.inv cd.N S.ResE ≫ (S.W.map (cd.res π)).φ ≫ S.ResE) ≫
            𝐊.map (S.εC ≫ S.q1.chain S.toAction.C.C) := by
          simp only [u, dualHom_comp, CentralUnit.dualHom_chain, Functor.map_comp,
            Category.assoc]
      _ = 𝐊.map (S.q1.chain _ ≫ (dualHom cd.B1.inv cd.N S.εC ≫ (S.W.map (cd.res π)).φ) ≫
            S.ResE ≫ S.εC ≫ S.q1.chain S.toAction.C.C) := by
          erw [kdual_ResE]; simp only [Functor.map_comp, Category.assoc]
      _ = 𝐊.map (S.q1.chain _ ≫ S.toAction.C.φ ≫ (S.ηC ≫ S.ResE ≫ S.εC) ≫
            S.q1.chain S.toAction.C.C) := by
          erw [hε]; simp only [Category.assoc]
      _ = 𝐊.map (S.toAction.C.φ ≫ S.q1.chain S.toAction.C.C) := by
          rw [ηC_ResE_εC, CentralUnit.symm_chain_chain, Category.comp_id,
            CentralUnit.chain_comp])

/-- **(10.3)–(10.4)**: `Res 𝔡 = [C]` already over `T × Sⁿ`, by Lemma 5.2 (5.8). -/
theorem res_cls_corner : Lconc.map (cd.res π) (Lconc.cls S.corner) = Lconc.cls S.toAction.C := by
  rw [Lconc.map_cls, corner, S.split.corner_map (cd.res π) S.qG S.q1 S.hq S.split_supp]
  exact Lconc.cls_eq_of_isometry (S.rowColumn.lemma_5_2 _ _)

/-- The corner class `𝔡 ∈ Lconc_N(ℬ_{G,Z}(T × Sⁿ))` of (10.3) with `Res 𝔡 = [C]`. -/
theorem exists_induced :
    ∃ 𝔡 : Lconc (cd.BG π) cd.N, Lconc.map (cd.res π) 𝔡 = Lconc.cls S.toAction.C :=
  ⟨_, S.res_cls_corner⟩

end SheetData

end ControlData

/-- **S4–S6** (Lemmas 5.1–5.2, (10.1)–(10.4)): the step `InducedClass` of `Assembly`. -/
theorem inducedClass : InducedClass :=
  fun _ _ _ _ S ↦ S.exists_induced

/-- The weak form of `InducedClass` used by (★): equality after forgetting `T` as well. -/
theorem inducedClass_weak (p : ℕ) [Fact p.Prime] (cd : ControlData p) (Γ : TailGroups p cd.Cp)
    (S : cd.SheetData Γ.π) :
    ∃ 𝔡 : Lconc (cd.BG Γ.π) cd.N,
      Lconc.map (cd.res Γ.π ≫ cd.push) 𝔡 = Lconc.map cd.push (Lconc.cls S.toAction.C) := by
  obtain ⟨𝔡, h⟩ := S.exists_induced
  exact ⟨𝔡, by rw [Lconc.map_comp, AddMonoidHom.comp_apply, h]⟩

end HSFormal

end
end

end _Consolidated_002
