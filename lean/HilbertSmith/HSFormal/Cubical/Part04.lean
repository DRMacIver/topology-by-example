/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Core.Part02
public import HSFormal.Core.Part05
public import HSFormal.Cubical.Part01
public import HSFormal.Cubical.Part02
public import HSFormal.Cubical.Part03
public import HSFormal.LTheory.Part11
public import HSFormal.LTheory.Part12

/-!
# `HSFormal.Cubical.Part04`

Consolidated from 12 module(s) to reduce build overhead.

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
  simp [TI]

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
    (tendsto_comp_germ (by simpa using d.tendsto_TUbound.add tendsto_mesh_atTop))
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

-- Source: HSFormal.Cubical.ChainModel
section _Consolidated_002

@[expose] public section

/-!
# The chain-model data of §8 (cubical module C6, part 4): `ChainModelData`

The `(ρ̃, f)`-labels of the cells of `W_i` (`labS`, values in `T × Sⁿ = LabelSpace`), honest on the
buffered region `buf = {d(y, f) ≤ u}` (l.544–548, (7.8)):

* `graphTendsto_buf`: a family whose entries from buffered cells land within `δ → 0` of
  `ĥ_{θ}(source)` has graph type `χ(θ)` there, uniformly — by (8.2) `f ĥ = f`, (7.7)
  `ρ̃(h x) = χ(h) ρ̃(x)` and uniform continuity of `ρ̃ ∘ φ⁻¹` at the compact set `φ(H · f⁻¹B̄(y,u))`.
* Buffered graph type of `a_g` (type `g`), `B_{g,h}` (type `gh`), `U_g` (type `1`), `V_g`
  (type `g`, through the inner track identities `ĥ_g ĥ_{g⁻¹} = k` on `|x| ≤ 1/2`), and of
  `d, φ, b, H, H'` (type `1`).
* The far subcomplexes `F_i` (cells whose closed carrier misses `f⁻¹B̄(y, t)`, l.710).

`chainModelData d : ChainModelData d` packages everything with the field layout of
`HSFormal.Prop92.ChainModelInput` (for `cd = d.control`, `π = d.π`), plus `a_z` (8.4) and the
slant homotopies `U` (8.6).  `D` is literally the germ complex of `HSFormal.manifoldGerm` for
`c = f̂` (`D_eq_germ`): mesh `16/(i+2)`, `torusCP.duality`, labels `f̂ ∘ q ∘ centre`.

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

/-! ### `ρ̃` near the buffered region -/

section Rho

variable [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M] [FirstCountableTopology M] [T2Space M]

/-- The buffered points: `d(y, f) ≤ u` (7.8). -/
def bufPt (x : Fin n → AddCircle (16 : ℝ)) : Prop := dist d.yS (d.torusLabel x) ≤ d.u

/-- `K = f⁻¹ B̄(y, u)`, compact inside `int Z⁺` (7.8). -/
abbrev Kf : Set M := d.fS ⁻¹' closedBall d.yS d.u

theorem Kf_subset_Zplus : d.Kf ⊆ d.Zplus := d.label_preimage_closedBall.2.trans interior_subset

/-- The compact chart set `φ(H · K)`, where `ρ̃ ∘ φ⁻¹` is continuous. -/
def Sset : Set (EuclideanSpace ℝ (Fin n)) :=
  (fun q : ℤ_[p] × M ↦ d.φ (q.1 +ᵥ q.2)) '' ((d.H : Set ℤ_[p]) ×ˢ d.Kf)

theorem isCompact_Sset : IsCompact d.Sset := by
  refine ((padicPowerSubgroup_isClosed _).isCompact.prod
    d.label_preimage_closedBall.1).image_of_continuousOn fun q hq ↦ ?_
  have hmem : q.1 +ᵥ q.2 ∈ d.φ.source :=
    d.vadd_mem_source_of_mem_Ω (d.Kf_subset_Zplus hq.2).1 hq.1
  exact (ContinuousAt.comp (g := d.φ) (f := fun q : ℤ_[p] × M ↦ q.1 +ᵥ q.2)
    (d.φ.continuousAt hmem) (continuousAt_fst.vadd continuousAt_snd)).continuousWithinAt

theorem continuousAt_rhoChart {w : EuclideanSpace ℝ (Fin n)} (hw : w ∈ d.Sset) :
    ContinuousAt d.rhoChart w := by
  obtain ⟨⟨a, x⟩, ⟨ha, hx⟩, rfl⟩ := hw
  obtain ⟨U, hU, hZU, hcont, -⟩ := d.ρtilde_spec
  have hZ : a +ᵥ x ∈ d.Zplus := (d.vadd_mem_carrier_iff ha).2 (d.Kf_subset_Zplus hx)
  have hsrc : a +ᵥ x ∈ d.φ.source := d.Ω_subset_source hZ.1
  have h1 : ContinuousAt d.φ.symm (d.φ (a +ᵥ x)) := d.φ.continuousAt_symm (d.φ.map_source hsrc)
  have h2 : ContinuousAt d.ρtilde (d.φ.symm (d.φ (a +ᵥ x))) := by
    rw [d.φ.left_inv hsrc]; exact hcont.continuousAt (hU.mem_nhds (hZU hZ))
  exact h2.comp h1

/-- **Uniform continuity of `ρ̃` at the buffered region** (l.548). -/
theorem exists_rhoChart_close {ε : ℝ} (hε : 0 < ε) : ∃ δ > 0, ∀ w ∈ d.Sset,
    ∀ w', dist w w' < δ → dist (d.rhoChart w) (d.rhoChart w') < ε := by
  have := d.isCompact_Sset.uniformContinuousAt_of_continuousAt d.rhoChart
    (fun w hw ↦ d.continuousAt_rhoChart hw) (Metric.dist_mem_uniformity hε)
  obtain ⟨δ, hδ, hsub⟩ := Metric.mem_uniformity_dist.mp this
  exact ⟨δ, hδ, fun w hw w' hww' ↦ hsub hww' hw⟩

/-- A base point of `T` (`Z⁺ ≠ ∅` by degree one, `sphereSelfMapSurjective`). -/
def basePt : sphere (0 : EuclideanSpace ℂ (Fin d.m)) 1 :=
  ⟨d.ρtilde (d.Zplus_nonempty sphereSelfMapSurjective).some,
    d.ρtilde_mem_T (d.Zplus_nonempty sphereSelfMapSurjective).some_mem⟩

/-- Radial projection to `T` (the base point at `0`); the identity on `T`. -/
def toT (v : EuclideanSpace ℂ (Fin d.m)) : sphere (0 : EuclideanSpace ℂ (Fin d.m)) 1 :=
  if h : v = 0 then d.basePt else ⟨‖v‖⁻¹ • v, by simp [norm_smul, norm_ne_zero_iff.mpr h]⟩

theorem toT_of_norm_eq_one {v : EuclideanSpace ℂ (Fin d.m)} (hv : ‖v‖ = 1) :
    (d.toT v : EuclideanSpace ℂ (Fin d.m)) = v := by
  have : v ≠ 0 := fun h ↦ by simp [h] at hv
  simp [toT, this, hv]

theorem dist_toT_le {v w : EuclideanSpace ℂ (Fin d.m)} (hw : ‖w‖ = 1) :
    dist (d.toT v : EuclideanSpace ℂ (Fin d.m)) w ≤ 2 * dist v w := by
  by_cases hv : v = 0
  · subst hv
    have e : d.toT 0 = d.basePt := by simp [toT]
    rw [e, dist_zero_left, hw, mul_one]
    have := d.basePt.2
    rw [mem_sphere_zero_iff_norm] at this
    rw [dist_eq_norm]
    linarith [norm_sub_le (d.basePt : EuclideanSpace ℂ (Fin d.m)) w]
  · simp only [toT, dite_eq_right hv]
    have hv' : 0 < ‖v‖ := norm_pos_iff.mpr hv
    have e : ‖(‖v‖⁻¹ • v : EuclideanSpace ℂ (Fin d.m)) - v‖ = |1 - ‖v‖| := by
      rw [show (‖v‖⁻¹ • v : EuclideanSpace ℂ (Fin d.m)) - v = (‖v‖⁻¹ - 1) • v by
        rw [sub_smul, one_smul], norm_smul, Real.norm_eq_abs]
      rw [show ‖v‖⁻¹ - 1 = (1 - ‖v‖) / ‖v‖ by field_simp, abs_div, abs_of_pos hv',
        div_mul_cancel₀ _ hv'.ne']
    have h₁ : |1 - ‖v‖| ≤ dist v w := by
      rw [← hw, dist_eq_norm, abs_sub_comm]; exact abs_norm_sub_norm_le v w
    rw [dist_eq_norm] at h₁
    rw [dist_eq_norm, dist_eq_norm]
    calc ‖(‖v‖⁻¹ • v : EuclideanSpace ℂ (Fin d.m)) - w‖
        ≤ ‖(‖v‖⁻¹ • v : EuclideanSpace ℂ (Fin d.m)) - v‖ + ‖v - w‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
      _ ≤ 2 * ‖v - w‖ := by rw [e]; linarith

/-- **The `(ρ̃, f)`-label** of a point of the torus, in `T × Sⁿ` (§9, l.721). -/
def labS (x : Fin n → AddCircle (16 : ℝ)) : LabelSpace d.m n :=
  (d.toT (d.rhoChart (liftVec 16 x)), d.torusLabel x)

theorem norm_liftVec_of_bufPt {x : Fin n → AddCircle (16 : ℝ)} (hx : d.bufPt x) :
    ‖liftVec 16 x‖ ≤ d.ρ + 2 * d.D := by
  by_contra h
  push Not at h
  have h' : d.torusLabel x = RoundSphere.infty := d.fhat_eq_infty h
  have hu : d.u < 2 := d.u_lt.trans_eq d.roundDist_y_infty
  rw [bufPt, h', d.dist_yS_infty] at hx
  linarith

theorem symm_mem_Kf {x : Fin n → AddCircle (16 : ℝ)} (hx : d.bufPt x) :
    d.φ.symm (liftVec 16 x) ∈ d.Kf := by
  have hv := d.norm_liftVec_of_bufPt hx
  have h4 : ‖liftVec 16 x‖ ≤ 2 := by linarith [d.ρ_add_two_D_lt]
  change dist (d.fS (d.φ.symm (liftVec 16 x))) d.yS ≤ d.u
  rw [dist_comm]
  have e : d.fS (d.φ.symm (liftVec 16 x)) = d.torusLabel x := by
    change RoundSphere.toOnePoint.symm (d.f _) = d.fhat (liftVec 16 x)
    rw [d.fhat_coe_of_mem_target (d.mem_target_of_norm_lt h4 (by norm_num))]; rfl
  rw [e]; exact hx

theorem chartAct_mem_Sset {a : ℤ_[p]} (ha : a ∈ d.H) {x : Fin n → AddCircle (16 : ℝ)}
    (hx : d.bufPt x) : d.chartAct a (liftVec 16 x) ∈ d.Sset :=
  ⟨(a, d.φ.symm (liftVec 16 x)), ⟨ha, d.symm_mem_Kf hx⟩, rfl⟩

theorem norm_rhoChart_of_bufPt {x : Fin n → AddCircle (16 : ℝ)} (hx : d.bufPt x) :
    ‖d.rhoChart (liftVec 16 x)‖ = 1 := by
  obtain ⟨U, -, hZU, -, hnorm⟩ := d.ρtilde_spec
  exact hnorm _ (hZU (d.Kf_subset_Zplus (d.symm_mem_Kf hx)))


theorem coe_smul_labS_fst {c : PadicTail p d.j} {x : Fin n → AddCircle (16 : ℝ)} (hx : d.bufPt x) :
    (((d.χ c • d.labS x).1 : sphere (0 : EuclideanSpace ℂ (Fin d.m)) 1) :
      EuclideanSpace ℂ (Fin d.m)) = d.rhoChart (d.chartAct c.val (liftVec 16 x)) := by
  have hv := d.norm_liftVec_of_bufPt hx
  rw [d.rhoChart_chartAct c.val_mem (by linarith [d.ρ_add_two_D_lt])]
  change ((d.χ c : Circle) : ℂ) • ((d.toT (d.rhoChart (liftVec 16 x)) :
    sphere (0 : EuclideanSpace ℂ (Fin d.m)) 1) : EuclideanSpace ℂ (Fin d.m)) = _
  rw [d.toT_of_norm_eq_one (d.norm_rhoChart_of_bufPt hx), coe_χ]

/-- **Buffered graph type from carrier bounds** (l.544–548): if every entry `y ← x` from a
buffered `x` lands within `δ` of `ĥ_{θ}(x)`, eventually for every `δ > 0`, the family has graph
type `χ(θ)` on the buffer in the `(ρ̃, f)`-labels, uniformly. -/
theorem graphTendsto_buf {J α β : ℕ → Type*} (src : ∀ i, α i → Fin n → AddCircle (16 : ℝ))
    (tgt : ∀ i, β i → Fin n → AddCircle (16 : ℝ)) (u : ∀ i, J i → Matrix (β i) (α i) ℚ)
    (θ : ∀ i, J i → PadicTail p d.j)
    (h : ∀ δ > 0, ∀ᶠ i in atTop, ∀ j y x, d.bufPt (src i x) → u i j y x ≠ 0 →
      dist (tgt i y) (d.hatT (θ i j).val (src i x)) < δ) :
    GraphTendsto (fun i x ↦ d.bufPt (src i x)) (fun i j ↦ d.χ (θ i j)) u
      (fun i x ↦ d.labS (src i x)) (fun i y ↦ d.labS (tgt i y)) := by
  refine ENNReal.tendsto_nhds_zero.mpr fun ε hε ↦ ?_
  obtain ⟨r, hr, hrε⟩ := exists_real_le hε
  obtain ⟨δf, hδf, hf⟩ := Metric.uniformContinuous_iff.mp d.uniformContinuous_torusLabel r hr
  obtain ⟨δρ, hδρ, hρ⟩ := d.exists_rhoChart_close (half_pos hr)
  have hn : 0 < √n + 1 := by positivity
  set δ := min δf (min (δρ / (√n + 1)) 1) with hδdef
  have hδ : 0 < δ := lt_min hδf (lt_min (div_pos hδρ hn) one_pos)
  filter_upwards [h δ hδ] with i hi
  refine graphErr_le_iff.mpr fun j y x hx hu ↦ ?_
  have hyx := hi j y x hx hu
  have ha : (θ i j).val ∈ d.H := (θ i j).val_mem
  have hv := d.norm_liftVec_of_bufPt hx
  have hv1 : ‖liftVec 16 (src i x)‖ ≤ 1 := by linarith [d.ρ_add_two_D_lt]
  have hw := d.liftVec_hatT_of_le_one ha hv1
  have hfd : dist (d.torusLabel (tgt i y)) (d.torusLabel (src i x)) < r := by
    rw [← d.torusLabel_hatT ha (src i x)]; exact hf (hyx.trans_le (min_le_left _ _))
  have hw6 : ‖liftVec 16 (d.hatT (θ i j).val (src i x))‖ ≤ 6 := by
    rw [hw]; linarith [d.norm_chartAct_le ha (by linarith : ‖liftVec 16 (src i x)‖ ≤ 2), d.D_lt]
  have hδ1 : δ ≤ 1 := (min_le_right _ _).trans (min_le_right _ _)
  have hδρ' : √n * δ < δρ := by
    have : δ ≤ δρ / (√n + 1) := (min_le_right _ _).trans (min_le_left _ _)
    rw [le_div_iff₀ hn] at this
    nlinarith
  have hlift := norm_liftVec_sub_le hw6 (hyx.le.trans hδ1)
  have hρd : dist (d.rhoChart (d.chartAct (θ i j).val (liftVec 16 (src i x))))
      (d.rhoChart (liftVec 16 (tgt i y))) < r / 2 := by
    refine hρ _ (d.chartAct_mem_Sset ha hx) _ ?_
    rw [← hw, dist_eq_norm, norm_sub_rev]
    calc _ ≤ √n * dist (tgt i y) (d.hatT (θ i j).val (src i x)) := hlift
      _ ≤ √n * δ := by gcongr
      _ < δρ := hδρ'
  have hunit : ‖d.rhoChart (d.chartAct (θ i j).val (liftVec 16 (src i x)))‖ = 1 := by
    rw [d.rhoChart_chartAct ha (by linarith), norm_smul, Circle.norm_coe, one_mul,
      d.norm_rhoChart_of_bufPt hx]
  have hρ' : dist (d.labS (tgt i y)).1 (d.χ (θ i j) • d.labS (src i x)).1 < r := by
    rw [Subtype.dist_eq, d.coe_smul_labS_fst hx]
    refine (d.dist_toT_le hunit).trans_lt ?_
    rw [dist_comm]; linarith
  rw [Prod.edist_eq]
  refine max_le ?_ ?_
  · rw [edist_dist]
    exact (ENNReal.ofReal_le_ofReal hρ'.le).trans hrε
  · change edist (d.torusLabel (tgt i y)) (d.χ (θ i j) • d.torusLabel (src i x)) ≤ ε
    rw [RoundSphere.smul_eq, edist_dist]
    exact (ENNReal.ofReal_le_ofReal hfd.le).trans hrε

/-- A single sequence on the buffer, as type-`1` control (`PropTendstoOn`). -/
theorem propTendstoOn_buf {α β : ℕ → Type*} (src : ∀ i, α i → Fin n → AddCircle (16 : ℝ))
    (tgt : ∀ i, β i → Fin n → AddCircle (16 : ℝ)) (u : ∀ i, Matrix (β i) (α i) ℚ)
    (h : ∀ δ > 0, ∀ᶠ i in atTop, ∀ y x, d.bufPt (src i x) → u i y x ≠ 0 →
      dist (tgt i y) (src i x) < δ) :
    PropTendstoOn (fun i x ↦ d.bufPt (src i x)) u (fun i x ↦ d.labS (src i x))
      (fun i y ↦ d.labS (tgt i y)) := by
  have hG := d.graphTendsto_buf (J := fun _ ↦ Unit) src tgt (fun i _ ↦ u i) (fun _ _ ↦ 1)
    fun δ hδ ↦ (h δ hδ).mono fun i hi _ y x hx hu ↦ by
      rw [PadicTail.val_one, hatT_zero]; exact hi y x hx hu
  refine tendsto_zero_of_le hG fun i ↦ ?_
  refine le_trans ?_ (graphPropOn_le_graphErr (θ := fun _ _ ↦ d.χ 1) (u := fun i _ ↦ u i) i ())
  rw [map_one, graphPropOn_one]

end Rho

/-! ### The `(ρ̃, f)`-labels of `W_i` and buffered control -/

section Buffered

variable [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M] [FirstCountableTopology M] [T2Space M]

/-- The `T`-coordinate `ρ̃` of the cells of `W_i`. -/
def rhoW (i : ℕ) (q : (W n i).X) : sphere (0 : EuclideanSpace ℂ (Fin d.m)) 1 :=
  d.toT (d.rhoChart (liftVec 16 (cW i q)))

/-- The buffered cells of `W_i`. -/
def bufW (i : ℕ) (q : (W n i).X) : Prop := d.bufPt (cW i q)

/-- The `(ρ̃, f)`-labels of the cells (`pairLabel ρ̃ D.label` of `Prop92`). -/
abbrev labW (i : ℕ) (q : (W n i).X) : LabelSpace d.m n := (d.rhoW i q, d.seqW.label i q)

theorem labW_eq (i : ℕ) : d.labW i = fun q ↦ d.labS (cW i q) := rfl

theorem dist_of_prop_le {α β : Type*} {u : Matrix β α ℚ} {a : α → Fin n → AddCircle (16 : ℝ)}
    {b : β → Fin n → AddCircle (16 : ℝ)} {r : ℝ} (hr : 0 ≤ r)
    (h : prop u a b ≤ ENNReal.ofReal r) {y : β} {x : α} (hu : u y x ≠ 0) : dist (b y) (a x) ≤ r := by
  have := (edist_le_prop hu).trans h
  rwa [edist_dist, ENNReal.ofReal_le_ofReal_iff hr] at this

theorem tendsto_mesh_germ : Tendsto (fun i ↦ mesh 16 (germMesh i)) atTop (𝓝 0) :=
  tendsto_comp_germ tendsto_mesh_atTop

/-- A matrix sequence whose entries have centres within `r · η_i` is type-`1` on the buffer. -/
theorem propTendstoOn_bufW_of_prop {u : ∀ i, Matrix (W n i).X (W n i).X ℚ} {r : ℝ} (hr : 0 ≤ r)
    (h : ∀ i, prop (u i) (cW i) (cW i) ≤ ENNReal.ofReal (r * mesh 16 (germMesh i))) :
    PropTendstoOn d.bufW u d.labW d.labW := by
  refine d.propTendstoOn_buf (fun i ↦ cW i) (fun i ↦ cW i) u fun δ hδ ↦ ?_
  have := (tendsto_mesh_germ.const_mul r).eventually (gt_mem_nhds (by simpa using hδ))
  filter_upwards [this] with i hi y x _ hu
  exact (dist_of_prop_le (mul_nonneg hr (mesh_nonneg _)) (h i) hu).trans_lt hi

theorem prop_dW (i : ℕ) : prop (W n i).d (cW i) (cW i) ≤
    ENNReal.ofReal ((1 / 2) * mesh 16 (germMesh i)) := by
  rw [one_div_mul_eq_div]; exact torusCP.prop_d_le 16 (germMesh i) n

/-- `d` is `(ρ̃, f)`-controlled on the buffer. -/
theorem d_buf : PropTendstoOn d.bufW (fun i ↦ (W n i).d) d.labW d.labW :=
  d.propTendstoOn_bufW_of_prop (by norm_num) fun i ↦ prop_dW i

/-- `φ, b, H, H'` are `(ρ̃, f)`-controlled on the buffer (radii `η/2`, `η/2`, `η`, `η`). -/
theorem phi_buf : PropTendstoOn d.bufW (fun i ↦ (torusCP.duality (germMesh i) n).hom.f)
    d.labW d.labW :=
  d.propTendstoOn_bufW_of_prop (r := 1 / 2) (by norm_num) fun i ↦ by
    rw [one_div_mul_eq_div]; exact (torusCP.propLE 16 (germMesh i) n).hom

theorem inv_buf : PropTendstoOn d.bufW (fun i ↦ (torusCP.duality (germMesh i) n).inv.f)
    d.labW d.labW :=
  d.propTendstoOn_bufW_of_prop (r := 1 / 2) (by norm_num) fun i ↦ by
    rw [one_div_mul_eq_div]; exact (torusCP.propLE 16 (germMesh i) n).inv

theorem homInv_buf : PropTendstoOn d.bufW (fun i ↦ (torusCP.duality (germMesh i) n).homInv.h)
    d.labW d.labW :=
  d.propTendstoOn_bufW_of_prop (r := 1) (by norm_num) fun i ↦ by
    rw [one_mul]; exact (torusCP.propLE 16 (germMesh i) n).homInv

theorem invHom_buf : PropTendstoOn d.bufW (fun i ↦ (torusCP.duality (germMesh i) n).invHom.h)
    d.labW d.labW :=
  d.propTendstoOn_bufW_of_prop (r := 1) (by norm_num) fun i ↦ by
    rw [one_mul]; exact (torusCP.propLE 16 (germMesh i) n).invHom

theorem phiW_dist {i : ℕ} {y x : (W n i).X} (h : (torusCP.duality (germMesh i) n).hom.f y x ≠ 0) :
    dist (cW i y) (cW i x) ≤ mesh 16 (germMesh i) / 2 :=
  dist_of_prop_le (by linarith [mesh_nonneg (germMesh i)]) (torusCP.propLE 16 (germMesh i) n).hom h

/-- **`a_g` has graph type `g` on the buffer**, uniformly. -/
theorem a_buf : GraphTendsto d.bufW (fun i g ↦ d.π i g) (fun i g ↦ (d.aI i g).f) d.labW d.labW := by
  refine (d.graphTendsto_buf (fun i ↦ cW i) (fun i ↦ cW i) _ (fun i g ↦ d.rep i g)
    fun δ hδ ↦ ?_).congr (funext₂ fun i g ↦ d.χ_rep i g) rfl
  filter_upwards [d.tendsto_RA_germ.eventually (gt_mem_nhds hδ), d.eventually_good_germ]
    with i hi hG g y x _ hu
  exact (d.aI_dist hG hu).trans_lt hi

theorem hatT_rep_one_val (i : ℕ) {g : d.G i} (hg : g = 1) (x : Fin n → AddCircle (16 : ℝ)) :
    d.hatT (d.rep i g).val x = x := by
  rw [hg, rep_one, PadicTail.val_one, hatT_zero]

theorem norm_le_half_of_bufPt {x : Fin n → AddCircle (16 : ℝ)} (hx : d.bufPt x) :
    ‖liftVec 16 x‖ ≤ 1 / 2 := by
  linarith [d.norm_liftVec_of_bufPt hx, d.ρ_add_two_D_lt]

/-- **`B_{g,h}` has graph type `gh` on the buffer**, uniformly (Lemma 8.2). -/
theorem B_buf : GraphTendsto d.bufW (fun i q ↦ d.π i (q.1 * q.2)) (fun i q ↦ (d.BI i q).h)
    d.labW d.labW := by
  refine (d.graphTendsto_buf (fun i ↦ cW i) (fun i ↦ cW i) _ (fun i q ↦ d.rep i (q.1 * q.2))
    fun δ hδ ↦ ?_).congr (funext₂ fun i q ↦ d.χ_rep i _) rfl
  obtain ⟨δ₁, -, hev⟩ := d.eventually_B_params hδ
  filter_upwards [hev] with i ⟨hG, h₁, _, h₃⟩ q y x hx hu
  have := d.BT_inner hG _ _ _ (d.cocycle i q.1 q.2).val_mem (d.rep_add_rep i q.1 q.2)
    (d.BI_ne_zero hG hu) (d.norm_le_half_of_bufPt hx)
  have := d.hatModulus_mono (norm_nonneg _) (h₃ q.1 q.2 _ (by
    linarith [d.norm_le_half_of_bufPt hx]))
  linarith

/-- **`U_g` is local (type `1`) on the buffer.** -/
theorem U_buf : GraphTendsto d.bufW (fun _ (_ : d.G _) ↦ (1 : d.Cp)) (fun i g ↦ (d.UI i g).h)
    d.labW d.labW := by
  refine (d.graphTendsto_buf (fun i ↦ cW i) (fun i ↦ cW i) _ (fun _ _ ↦ 1)
    fun δ hδ ↦ ?_).congr (funext₂ fun _ _ ↦ map_one _) rfl
  filter_upwards [d.tendsto_TU_germ.eventually (gt_mem_nhds hδ), d.eventually_good_germ]
    with i hi hG g y x _ hu
  rw [PadicTail.val_one, hatT_zero]
  exact (d.UI_dist hG hu).trans_lt hi


theorem l2_cW_le_of_bufPt {i : ℕ} {x : (W n i).X} (hx : d.bufW i x) :
    l2 (cW i x) 0 ≤ d.ρ + 2 * d.D := by
  rw [← norm_liftVec_eq]; exact d.norm_liftVec_of_bufPt hx

/-- The second term `U b^*` of `V` lands near `ĥ_g(x)` (via `ĥ_g ĥ_{g⁻¹} = k_{g,g⁻¹}`). -/
theorem V_term₂_dist {i : ℕ} (hG : d.Good (germMesh i)) {g : d.G i} {δ δ₃ : ℝ} (hδ : 0 < δ)
    (hδB' : √n * (d.RA (germMesh i) * mesh 16 (germMesh i)) < 1 / 32)
    (hωRAδ : d.hatModulus (d.RA (germMesh i) * mesh 16 (germMesh i)) < δ / 4)
    (hTU : ((d.TU (germMesh i) : ℝ) + 1) * mesh 16 (germMesh i) < δ / 4) (hδ₃ : δ₃ ≤ δ / 4)
    (hdisp : ∀ v : EuclideanSpace ℝ (Fin n), ‖v‖ ≤ 2 →
      ‖d.chartAct (d.cocycle i g g⁻¹).val v - v‖ < δ₃)
    {y x l : (W n i).X} (hx : d.bufW i x) (hU : (d.UI i g).h y l ≠ 0)
    (hb : (d.aI i g⁻¹).f x l ≠ 0) : dist (cW i y) (d.hatT (d.rep i g).val (cW i x)) < δ := by
  have hρ := d.ρ_lt.trans d.ρplus_lt
  have hD := d.D_lt
  have hx2 := d.l2_cW_le_of_bufPt hx
  have e₁ := d.UI_dist hG hU
  have e₂ := d.aI_dist hG hb
  have hl : ‖liftVec 16 (cW i l)‖ ≤ 1 / 2 := by
    rw [norm_liftVec_eq]
    have h₁ := l2_triangle (cW i l) (d.hatT (d.rep i g⁻¹).val (cW i l)) 0
    have h₂ := l2_triangle (d.hatT (d.rep i g⁻¹).val (cW i l)) (cW i x) 0
    have h₃ := d.l2_hatT_le (d.rep i g⁻¹).val_mem (cW i l)
    have h₄ := l2_le_sqrt_mul_dist (d.hatT (d.rep i g⁻¹).val (cW i l)) (cW i x)
    have h₅ : √n * dist (d.hatT (d.rep i g⁻¹).val (cW i l)) (cW i x) ≤
        √n * (d.RA (germMesh i) * mesh 16 (germMesh i)) := by
      rw [dist_comm]; gcongr
    have h₆ := l2_comm (cW i l) (d.hatT (d.rep i g⁻¹).val (cW i l))
    linarith
  have hcomp := d.hatT_hatT_of_le (d.rep i g).val_mem (d.rep i g⁻¹).val_mem
    (d.cocycle i g g⁻¹).val_mem (d.rep_add_rep i g g⁻¹) hl
  rw [d.hatT_rep_one_val i (mul_inv_cancel g)] at hcomp
  set w := toTorus (d.chartAct (d.cocycle i g g⁻¹).val (liftVec 16 (cW i l)))
  have e₃ : dist w (cW i l) < δ₃ :=
    (d.dist_toTorus_chartAct_le _ (cW i l)).trans_lt (hdisp _ (by linarith))
  have e₄ := d.dist_hatT_le_hatModulus (d.rep i g).val_mem e₂
  rw [hcomp] at e₄
  have h₇ := dist_triangle4 (cW i y) (cW i l) w (d.hatT (d.rep i g).val (cW i x))
  have h₈ := dist_comm w (cW i l)
  have h₉ := dist_comm (d.hatT (d.rep i g).val (cW i x)) w
  linarith

/-- The first term `-a φ K` of `V` lands near `ĥ_g(x)` (via `ĥ_{g⁻¹} ĥ_g = k_{g⁻¹,g}`). -/
theorem V_term₁_dist {i : ℕ} (hG : d.Good (germMesh i)) {g : d.G i} {δ δ₁ δ₂ : ℝ}
    (hω₂ : d.hatModulus δ₂ ≤ δ / 2) (hω₁ : d.hatModulus δ₁ ≤ δ₂ / 3)
    (hδB : d.δB (germMesh i) < δ₂ / 3) (hδB' : √n * d.δB (germMesh i) < 1 / 32)
    (hRAδ : d.RA (germMesh i) * mesh 16 (germMesh i) < δ / 2)
    (hη : mesh 16 (germMesh i) < 2 * δ₂ / 3)
    (hdisp : ∀ v : EuclideanSpace ℝ (Fin n), ‖v‖ ≤ 2 →
      ‖d.chartAct (d.cocycle i g⁻¹ g).val v - v‖ < δ₁)
    {y x κ l : (W n i).X} (hx : d.bufW i x) (hT : (d.TI i g).h x κ ≠ 0)
    (ha : (d.aI i g).f y l ≠ 0) (hφ : (phiI n i).f l κ ≠ 0) :
    dist (cW i y) (d.hatT (d.rep i g).val (cW i x)) < δ := by
  have hρ := d.ρ_lt.trans d.ρplus_lt
  have hD := d.D_lt
  have hx2 := d.l2_cW_le_of_bufPt hx
  rw [TI_h] at hT
  have hBT := d.BI_ne_zero (q := (g⁻¹, g)) hG hT
  have hl2 := d.BT_l2 hG _ _ _ hBT
  have hκ : ‖liftVec 16 (cW i κ)‖ ≤ 1 / 2 := by
    rw [norm_liftVec_eq]
    have h₁ := l2_triangle (cW i κ) (cW i x) 0
    have h₂ := l2_comm (cW i x) (cW i κ)
    linarith
  have hin := d.BT_inner hG _ _ _ (d.cocycle i g⁻¹ g).val_mem (d.rep_add_rep i g⁻¹ g) hBT hκ
  rw [d.hatT_rep_one_val i (inv_mul_cancel g)] at hin
  have hωd := d.hatModulus_mono (norm_nonneg _) (hdisp _ (by linarith)).le
  have e₁ := d.aI_dist hG ha
  have e₂ := phiW_dist hφ
  have hlx : dist (cW i l) (cW i x) ≤ δ₂ := by
    have h₁ := dist_triangle (cW i l) (cW i κ) (cW i x)
    have h₂ := dist_comm (cW i x) (cW i κ)
    linarith
  have e₃ := d.dist_hatT_le_hatModulus (d.rep i g).val_mem hlx
  have h₄ := dist_triangle (cW i y) (d.hatT (d.rep i g).val (cW i l))
    (d.hatT (d.rep i g).val (cW i x))
  linarith

theorem TI_ne_zero_of {i : ℕ} {g : d.G i} {κ x : (W n i).X} {c : ℚ}
    (h : (-(c • ((d.TI i g).hᵀ * (W n i).sgn))) κ x ≠ 0) : (d.TI i g).h x κ ≠ 0 := by
  intro h0
  apply h
  rw [Matrix.neg_apply, Matrix.smul_apply, sgn, mul_diagonal, transpose_apply, h0, zero_mul, smul_zero, neg_zero]

/-- **`V_g` has graph type `g` on the buffer**, uniformly (l.705): on the inner region the tracks
`ĥ_g ĥ_{g⁻¹} = k_{g,g⁻¹}` and `ĥ_{g⁻¹} ĥ_g = k_{g⁻¹,g}` are `d_i`-small, so both `-a φ K` and
`U b^*` land near `ĥ_g(x)`. -/
theorem V_buf : GraphTendsto d.bufW (fun i g ↦ d.π i g) (fun i g ↦ (d.VI i g).h) d.labW d.labW := by
  refine (d.graphTendsto_buf (fun i ↦ cW i) (fun i ↦ cW i) _ (fun i g ↦ d.rep i g)
    fun δ hδ ↦ ?_).congr (funext₂ fun i g ↦ d.χ_rep i g) rfl
  obtain ⟨δ₂, hδ₂, hω₂⟩ := d.exists_hatModulus_le (half_pos hδ)
  obtain ⟨δ₁, hδ₁, hω₁⟩ := d.exists_hatModulus_le (show 0 < δ₂ / 3 by positivity)
  have hδ₃ : 0 < min δ₁ (δ / 4) := lt_min hδ₁ (by positivity)
  have hB := tendsto_comp_germ d.tendsto_δB
  have hRA := d.tendsto_RA_germ
  have hωRA := d.tendsto_hatModulus (fun i ↦ d.RA_mul_nonneg _) hRA
  filter_upwards [d.eventually_good_germ, hB.eventually (gt_mem_nhds (show (0 : ℝ) < δ₂ / 3 by
      positivity)),
    (hB.const_mul √n).eventually (gt_mem_nhds (by simp : (√n * 0 : ℝ) < 1 / 32)),
    (hRA.const_mul √n).eventually (gt_mem_nhds (by simp : (√n * 0 : ℝ) < 1 / 32)),
    hRA.eventually (gt_mem_nhds (half_pos hδ)),
    hωRA.eventually (gt_mem_nhds (show (0 : ℝ) < δ / 4 by positivity)),
    d.tendsto_TU_germ.eventually (gt_mem_nhds (show (0 : ℝ) < δ / 4 by positivity)),
    tendsto_mesh_germ.eventually (gt_mem_nhds (show (0 : ℝ) < 2 * δ₂ / 3 by positivity)),
    d.eventually_cocycle_chartAct_lt hδ₃]
    with i hG hδB hδB' hRA' hRAδ hωRAδ hTU hη hdisp g y x hx hu
  rw [VI_h, Matrix.add_apply] at hu
  by_cases h1 : (((d.aI i g).f * (phiI n i).f) * (-(((-(-1 : ℚ) ^ (n + 4)) •
      ((d.TI i g).hᵀ * (W n i).sgn))))) y x = 0
  · rw [h1, zero_add] at hu
    obtain ⟨l, hU, hb⟩ := exists_mul_apply_ne_zero hu
    rw [transpose_apply] at hb
    exact d.V_term₂_dist hG hδ hRA' hωRAδ hTU (min_le_right _ _) (hdisp g g⁻¹) hx hU hb
  · obtain ⟨κ, haφ, hK⟩ := exists_mul_apply_ne_zero h1
    obtain ⟨l, ha, hφ⟩ := exists_mul_apply_ne_zero haφ
    exact d.V_term₁_dist hG hω₂ hω₁ hδB hδB' hRAδ hη
      (fun v hv ↦ (hdisp g⁻¹ g v hv).trans_le (min_le_left _ _)) hx (d.TI_ne_zero_of hK) ha hφ

end Buffered

/-! ### The far subcomplexes `F_i` (l.710) -/

section Far

variable [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M] [FirstCountableTopology M]

/-- The far cells: closed torus carrier missing `f⁻¹B̄(y, t)` (l.710). -/
def farW (i : ℕ) (q : (W n i).X) : Prop :=
  (torus.geometry 16 (germMesh i) n).carrierFar {x | dist d.yS (d.torusLabel x) ≤ d.t} q.1

theorem isSub_farW (i : ℕ) : (W n i).IsSub (d.farW i) :=
  isSub_fst (Geometry.isSub_carrierFar _ _)

theorem farW_dist {i : ℕ} {q : (W n i).X} (h : d.farW i q) : d.t < dist d.yS (d.seqW.label i q) := by
  have := Geometry.center_notMem_of_carrierFar h
  rw [torus.geometry_center] at this
  exact not_le.mp this

/-- The retained cells are eventually buffered (`t < u`, l.721). -/
theorem near_bufW : ∀ᶠ i in atTop, ∀ q, ¬d.farW i q → d.bufPt (cW i q) := by
  obtain ⟨δ, hδ, hf⟩ := Metric.uniformContinuous_iff.mp d.uniformContinuous_torusLabel
    (d.u - d.t) (by linarith [d.t_lt_u])
  filter_upwards [tendsto_mesh_germ.eventually (gt_mem_nhds (show (0 : ℝ) < δ by linarith))]
    with i hi q hq
  obtain ⟨x, hx, hxK⟩ := Set.not_disjoint_iff.mp hq
  have h₁ := torus.dist_center_le_of_mem 16 (germMesh i) n hx
  have h₂ : dist (d.torusLabel (cW i q)) (d.torusLabel x) < d.u - d.t :=
    hf (by rw [dist_comm]; linarith [mesh_nonneg (germMesh i)])
  have h₃ := dist_triangle d.yS (d.torusLabel x) (d.torusLabel (cW i q))
  have h₄ : dist d.yS (d.torusLabel x) ≤ d.t := hxK
  change dist d.yS (d.torusLabel (cW i q)) ≤ d.u
  linarith [dist_comm (d.torusLabel (cW i q)) (d.torusLabel x)]

end Far

/-! ### `ChainModelData` -/

section Data

variable [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M] [FirstCountableTopology M]

theorem seqW_dimLE : d.seqW.DimLE (n + 4) := fun i ↦ torusCP.dimLE (germMesh i) n

/-- **Lemma 8.1** on `W_i`: the controlled strictly symmetric duality `φ_i = torusCP.duality`
(the germ's duality), with `b`, `H`, `H'` all `f`-controlled. -/
def seqWDuality : d.seqW.SymDuality (n + 4) d.seqW_dimLE :=
  let e := torusCP.controlledDuality 16 n germMesh tendsto_germMesh d.torusLabel
    d.continuous_torusLabel
  ControlledSeq.SymDuality.ofSeq (fun i ↦ torusCP.duality (germMesh i) n) e.hom.tendsto
    e.inv.tendsto e.homInv.tendsto e.invHom.tendsto

theorem seqWDuality_hom (i : ℕ) : (d.seqWDuality.hom.f i) = (torusCP.duality (germMesh i) n).hom :=
  rfl

/-- `f`-control of a family in the form of `Prop92.UnifPropTendsto`. -/
theorem unifProp_of_graphTendsto {J : ℕ → Type*} {θ : ∀ i, J i → d.Cp}
    {u : ∀ i, J i → Matrix (W n i).X (W n i).X ℚ}
    (h : GraphTendsto (fun _ _ ↦ True) θ u d.seqW.label d.seqW.label) :
    Tendsto (fun i ↦ ⨆ j, prop (u i j) (d.seqW.label i) (d.seqW.label i)) atTop (𝓝 0) :=
  tendsto_zero_of_le h fun i ↦ iSup_le fun j ↦ by
    have := graphPropOn_le_graphErr (buf := fun _ _ ↦ True) (θ := θ) (u := u)
      (a := d.seqW.label) (b := d.seqW.label) i j
    exact (propOn_true (u := u i j) (source := d.seqW.label i)
      (target := d.seqW.label i)).symm.le.trans this

end Data

/-- **The chain-model data of §8** (Lemmas 8.1–8.2, (8.1)–(8.7)) for the fixed data `d`, on the
germ chain models `D_i = W_i = Tⁿ_{i+2} ⊗ CPcell` (`seqW`, labels `f̂ ∘ lift ∘ centre`), with the
field layout of `HSFormal.Prop92.ChainModelInput` for `cd = d.control`, `π = d.π`
(`(ρ̃, f)`-labels `(ρ i σ, seqW.label i σ)`; the pair `gh = (g, h)` for `B`), plus (8.4) and the
slant homotopies `U_g`. All bounds are uniform in `g, h ∈ G_i`. -/
structure ChainModelData (d : FixedData p n M) [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M]
    [FirstCountableTopology M] where
  /-- The `T`-coordinate `ρ̃` of the cells. -/
  ρ : ∀ i, (W n i).X → sphere (0 : EuclideanSpace ℂ (Fin d.m)) 1
  /-- The buffered region. -/
  buf : ∀ i, (W n i).X → Prop
  /-- The far subcomplexes `F_i`. -/
  far : ∀ i, (W n i).X → Prop
  [decFar : ∀ i, DecidablePred (far i)]
  isSub_far : ∀ i, (W n i).IsSub (far i)
  /-- The radius `t` of (7.8). -/
  t : ℝ
  R_lt_t : d.R < t
  far_dist : ∀ i σ, far i σ → t < dist d.yS (d.seqW.label i σ)
  near_buf : ∀ᶠ i in atTop, ∀ σ, ¬far i σ → buf i σ
  d_buf : PropTendstoOn buf (fun i ↦ (W n i).d) (fun i σ ↦ (ρ i σ, d.seqW.label i σ))
    (fun i σ ↦ (ρ i σ, d.seqW.label i σ))
  φ_buf : PropTendstoOn buf (fun i ↦ (d.seqWDuality.hom.f i).f)
    (fun i σ ↦ (ρ i σ, d.seqW.label i σ)) (fun i σ ↦ (ρ i σ, d.seqW.label i σ))
  b_buf : PropTendstoOn buf (fun i ↦ (d.seqWDuality.inv.f i).f)
    (fun i σ ↦ (ρ i σ, d.seqW.label i σ)) (fun i σ ↦ (ρ i σ, d.seqW.label i σ))
  homInv_buf : PropTendstoOn buf (fun i ↦ (d.seqWDuality.homInv.h i).h)
    (fun i σ ↦ (ρ i σ, d.seqW.label i σ)) (fun i σ ↦ (ρ i σ, d.seqW.label i σ))
  invHom_buf : PropTendstoOn buf (fun i ↦ (d.seqWDuality.invHom.h i).h)
    (fun i σ ↦ (ρ i σ, d.seqW.label i σ)) (fun i σ ↦ (ρ i σ, d.seqW.label i σ))
  /-- The chain approximations `a_g` of `ĥ_g × 1`, (8.1)–(8.3). -/
  a : ∀ i, d.G i → Hom (W n i) (W n i)
  a_one : ∀ i, a i 1 = Hom.id (W n i)
  /-- (8.4) `a_g z = z` exactly. -/
  a_z : ∀ i g, (a i g).f *ᵥ torusCP.z (germMesh i) n = torusCP.z (germMesh i) n
  a_f : Tendsto (fun i ↦ ⨆ g, prop (a i g).f (d.seqW.label i) (d.seqW.label i)) atTop (𝓝 0)
  a_buf : GraphTendsto buf (fun i g ↦ d.π i g) (fun i g ↦ (a i g).f)
    (fun i σ ↦ (ρ i σ, d.seqW.label i σ)) (fun i σ ↦ (ρ i σ, d.seqW.label i σ))
  /-- Lemma 8.2, (8.5): `a_g a_h - a_{gh} = dB_{g,h} + B_{g,h}d`. -/
  B : ∀ i (gh : d.G i × d.G i), Htpy ((a i gh.1).comp (a i gh.2)) (a i (gh.1 * gh.2))
  B_f : Tendsto (fun i ↦ ⨆ gh, prop (B i gh).h (d.seqW.label i) (d.seqW.label i)) atTop (𝓝 0)
  B_buf : GraphTendsto buf (fun i gh ↦ d.π i (gh.1 * gh.2)) (fun i gh ↦ (B i gh).h)
    (fun i σ ↦ (ρ i σ, d.seqW.label i σ)) (fun i σ ↦ (ρ i σ, d.seqW.label i σ))
  /-- (8.6): `a_g φ a_g^* - φ = dU_g + U_g δ`. -/
  U : ∀ i (g : d.G i), Htpy (((a i g).comp (d.seqWDuality.hom.f i)).comp
    ((a i g).dual (n + 4) (d.seqW_dimLE i) (d.seqW_dimLE i))) (d.seqWDuality.hom.f i)
  U_f : Tendsto (fun i ↦ ⨆ g, prop (U i g).h (d.seqW.label i) (d.seqW.label i)) atTop (𝓝 0)
  U_buf : GraphTendsto buf (fun _ (_ : d.G _) ↦ (1 : d.Cp)) (fun i g ↦ (U i g).h)
    (fun i σ ↦ (ρ i σ, d.seqW.label i σ)) (fun i σ ↦ (ρ i σ, d.seqW.label i σ))
  /-- (8.7): `a_g φ - φ a_{g⁻¹}^* = dV_g + V_g δ`, `V = -a φ K + U b^*`. -/
  V : ∀ i (g : d.G i), Htpy ((a i g).comp (d.seqWDuality.hom.f i))
    ((d.seqWDuality.hom.f i).comp ((a i g⁻¹).dual (n + 4) (d.seqW_dimLE i) (d.seqW_dimLE i)))
  V_f : Tendsto (fun i ↦ ⨆ g, prop (V i g).h (d.seqW.label i) (d.seqW.label i)) atTop (𝓝 0)
  V_buf : GraphTendsto buf (fun i g ↦ d.π i g) (fun i g ↦ (V i g).h)
    (fun i σ ↦ (ρ i σ, d.seqW.label i σ)) (fun i σ ↦ (ρ i σ, d.seqW.label i σ))

variable [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M] [FirstCountableTopology M] [T2Space M]

open scoped Classical in
/-- **The chain-model data exist** (Lemmas 8.1–8.2 on the cubical germ models). -/
def chainModelData : ChainModelData d where
  ρ := d.rhoW
  buf := d.bufW
  far := d.farW
  isSub_far := d.isSub_farW
  t := d.t
  R_lt_t := d.R_lt_t
  far_dist _ _ h := d.farW_dist h
  near_buf := d.near_bufW
  d_buf := d.d_buf
  φ_buf := d.phi_buf
  b_buf := d.inv_buf
  homInv_buf := d.homInv_buf
  invHom_buf := d.invHom_buf
  a := d.aI
  a_one := d.aI_one
  a_z := d.aI_z
  a_f := d.unifProp_of_graphTendsto d.graphTendsto_aI
  a_buf := d.a_buf
  B := d.BI
  B_f := d.unifProp_of_graphTendsto d.graphTendsto_BI
  B_buf := d.B_buf
  U := d.UI
  U_f := d.unifProp_of_graphTendsto d.graphTendsto_UI
  U_buf := d.U_buf
  V := d.VI
  V_f := d.unifProp_of_graphTendsto d.graphTendsto_VI
  V_buf := d.V_buf

/-- The chain models are literally the germ complexes of `HSFormal.manifoldGerm` for `c = f̂`. -/
theorem seqW_label_germ (i : ℕ) (σ : (W n i).X) :
    d.seqW.label i σ = d.fhatS (germCollapse n (torus.center 16 (germMesh i) n σ.1)) :=
  (d.fhatS_germCollapse _).symm

end HSFormal.FixedData

end
end

end _Consolidated_002

-- Source: HSFormal.Cubical.CutClass
section _Consolidated_003

@[expose] public section

/-!
# The L-class equations of a cut (cubical module C8, the step of Lemma 11.2)

For a cut `K : SeqCut X` of a controlled Poincaré complex `(W, ψ)` the A-pair (`SeqCut.toSymPair`)
is mapped to `𝒜(X)` (`SeqCut.Xamb`) and the excision isometry R3 is checked on the realized
matrices: the complement `1 - t i` of the A-side and the cap defect `i (cutTop ψ W_A) i^* - ψ` are
carried by the cells off `W_A` (and their `ψ`-neighbours), hence lie in `I_S` as soon as those
cells are labelled near `S` (`SeqCut.r3_hc`, `SeqCut.r3_hcap`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Filter Matrix CategoryTheory CategoryTheory.Limits HSFormal.LTheory HSFormal.Compression
  Metric AsymptoticCategory AsymptoticObject
open scoped ENNReal Topology Pointwise

namespace BasedComplex

open ControlledSeq

namespace SeqCut

variable {X : Type} [PseudoEMetricSpace X] (K : SeqCut X)
  {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H X] [IsIsometricSMul H X]

/-- The realized inclusion `W_A → W` in `𝒜(X)`. -/
abbrev iAmb : (asymptoticQuotInv π X).mapC (K.WA.toComplex π) ⟶
    (asymptoticQuotInv π X).mapC (K.W.toComplex π) :=
  (asymptoticQuotInv π X).mapH ((K.W.inclSeq K.hA).toComplex π)

/-- Its degreewise retraction. -/
abbrev tAmb (r : ℤ) : AsymptoticCategory.functor.obj (K.W.obj π r) ⟶
    AsymptoticCategory.functor.obj (K.WA.obj π r) :=
  AsymptoticCategory.functor.map ((K.W.splitSeq π K.hA).t r)

theorem r3_ht (r : ℤ) : (K.iAmb π).f r ≫ K.tAmb π r = 𝟙 _ := by
  change AsymptoticCategory.functor.map _ ≫ AsymptoticCategory.functor.map _ = _
  rw [← CategoryTheory.Functor.map_comp, (K.W.splitSeq π K.hA).it, CategoryTheory.Functor.map_id]
  rfl

/-- The complement `1 - t i` is the realized projection onto the cells off `W_A`. -/
theorem r3_hc {S : Set X} (hS : ∀ h : H, h • S = S) (hc : K.WnA.LabelsNear S) (r : ℤ) :
    InIdeal S (𝟙 _ - K.tAmb π r ≫ (K.iAmb π).f r) := by
  have e : 𝟙 _ - K.tAmb π r ≫ (K.iAmb π).f r = AsymptoticCategory.functor.map
      (((K.W.projSeq K.hA).toComplex π).f r ≫ (K.W.splitSeq π K.hA).s r) := by
    have := (K.W.splitSeq π K.hA).total r
    change _ = AsymptoticCategory.functor.map _
    rw [← sub_eq_of_eq_add' this.symm, CategoryTheory.Functor.map_sub,
      CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_comp]
    rfl
  rw [e, Hom.toComplex_f]
  change InIdeal S (AsymptoticCategory.functor.map (hom (A := K.W) (B := K.WnA) π _ _ r r ≫
    hom (A := K.WnA) (B := K.W) π (fun i ↦ (projHom (K.hA i)).fᵀ)
      (K.W.projSeq_transpose_tendsto K.hA) r r))
  erw [hom_comp (A := K.W) (B := K.WnA) (B' := K.W) _ _ _ _ fun i κ σ h hσ ↦ by
    exact ((projHom (K.hA i)).deg0 κ σ h).trans ((add_zero _).trans hσ)]
  refine inIdeal_hom π _ _ r r hS (tendsto_zero_of_le hc fun i ↦ iSup_le fun κ ↦ iSup_le fun σ ↦
    iSup_le fun h ↦ ?_)
  change ((projHom (K.hA i)).fᵀ * (projHom (K.hA i)).f) κ σ ≠ 0 at h
  rw [projHom_transpose_mul_apply] at h
  by_cases hκ : K.SA i κ
  · rw [dite_eq_right (not_not.mpr hκ)] at h
    exact absurd rfl h
  · rw [dite_eq_left hκ] at h
    have hκσ : κ = σ := by
      by_contra hne
      exact h (by simp [projHom, hne])
    subst hκσ
    rw [max_self]
    exact le_iSup_of_le (⟨κ, hκ⟩ : (K.WnA.C i).X) le_rfl

/-- The A-pair in `𝒜(X)`. -/
abbrev Xamb (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR)) :
    SymPair (asymptoticInvCat π X).inv K.N :=
  (K.toSymPair π hψ hR).map (asymptoticQuotInv π X)

/-- The closed complex `(W, ψ)` in `𝒜(X)`. -/
abbrev Wamb (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ)) :
    SymPoincare (asymptoticInvCat π X).inv ((K.N : ℤ) + 1) :=
  (symPoincareOf π K.hW K.ψ K.hψ hψ).map (asymptoticQuotInv π X)

/-- The realized inclusion `W_A → W` from the A-pair to the closed complex. -/
abbrev iX (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR)) :
    (K.Xamb π hψ hR).D ⟶ (K.Wamb π hψ).C := K.iAmb π

/-- `ψ` as a square matrix. -/
abbrev psiM (i : ℕ) : Matrix (K.W.C i).X (K.W.C i).X ℚ := (K.ψ.f i).f

theorem hom_sub {A B : ControlledSeq X} (u v : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu hv)
    (r r' : ℤ) : hom π (fun i ↦ u i - v i) (hu.sub hv) r r' = hom π u hu r r' - hom π v hv r r' := by
  rw [sub_eq_add_neg, ← neg_one_smul ℚ (hom π v hv r r'), smul_hom, ← hom_add]
  exact hom_congr (funext fun i ↦ by simp [sub_eq_add_neg]) _ _ _ _

/-- The cap defect `i T i^* - ψ` of the A-side on all cells. -/
theorem capDefect_apply (i : ℕ) (κ σ : (K.W.C i).X) :
    ((inclHom (K.hA i)).f * (cutTop (K.hW i) (K.ψ.f i) (K.SA i) *
        ((1 : Matrix {σ // K.SA i σ} {σ // K.SA i σ} ℚ) * (inclHom (K.hA i)).fᵀ)) -
        K.psiM i) κ σ =
      if K.SA i κ ∧ K.SA i σ then 0 else -K.psiM i κ σ := by
  rw [Matrix.one_mul, Matrix.sub_apply, inclHom_mul_apply]
  by_cases hκ : K.SA i κ
  · rw [dite_eq_left hκ, mul_inclHom_transpose_apply]
    by_cases hσ : K.SA i σ
    · rw [dite_eq_left hσ, ite_eq_left ⟨hκ, hσ⟩]; simp [cutTop]
    · rw [dite_eq_right hσ, ite_eq_right fun h ↦ hσ h.2]; ring
  · rw [dite_eq_right hκ, ite_eq_right fun h ↦ hκ h.1]; ring

attribute [local implicit_reducible] ControlledSeq.restrict ControlledSeq.inclSeq in
/-- **The cap defect lies in `I_S`** when the cells off `W_A` are labelled near `S`. -/
theorem r3_hcap (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR)) {S : Set X}
    (hS : ∀ h : H, h • S = S) (hc : K.WnA.LabelsNear S) (r : ℤ) :
    InIdeal S ((dualHom (asymptoticInvCat π X).inv ((K.N : ℤ) + 1) (K.iX π hψ hR)).f r ≫
      (K.Xamb π hψ hR).top r ≫ (K.iX π hψ hR).f r - (K.Wamb π hψ).φ.f r) := by
  have e₁ : (dualHom (asymptoticInvCat π X).inv ((K.N : ℤ) + 1) (K.iX π hψ hR)).f r =
      AsymptoticCategory.functor.map (hom (A := K.W) (B := K.WA) π
        (fun i ↦ (inclHom (K.hA i)).fᵀ) (K.W.inclSeq_transpose_tendsto K.hA)
        ((K.N : ℤ) + 1 - r) ((K.N : ℤ) + 1 - r)) := by
    change AsymptoticCategory.functor.map (AsymptoticObject.transpose
      (((K.W.inclSeq K.hA).toComplex π).f ((K.N : ℤ) + 1 - r))) = _
    rw [Hom.toComplex_f, transpose_hom]
    rfl
  have e₂ : (K.Wamb π hψ).φ.f r = AsymptoticCategory.functor.map (hom (A := K.W) (B := K.W) π
      (fun i ↦ K.psiM i) K.ψ.tendsto ((K.N : ℤ) + 1 - r) r) := by
    change AsymptoticCategory.functor.map ((dualityMap π K.hW K.ψ).f r) = _
    rw [dualityMap_f]
    rfl
  have e₃ : (K.Xamb π hψ hR).top r = AsymptoticCategory.functor.map
      (hom (A := K.WA) (B := K.WA) π (fun i ↦ cutTop (K.hW i) (K.ψ.f i) (K.SA i) *
        (1 : Matrix {σ // K.SA i σ} {σ // K.SA i σ} ℚ)) (K.Apair.T_tendsto.mul PropTendsto.one)
        ((K.N : ℤ) + 1 - r) r) := by
    rw [SymPair.map_top]
    change AsymptoticCategory.functor.map (relTop (K.Apair.δφ π) r) = _
    simp only [relTop, HomologicalComplex.XIsoOfEq, eqToIso.hom,
      eqToHom_toComplex_X K.Apair.D (show (K.N : ℤ) + 1 - r = K.N - (r - 1) by ring),
      SeqPair.δφ_hom, SeqPair.topHom]
    change AsymptoticCategory.functor.map (hom (A := K.Apair.D) (B := K.Apair.D) π (fun _ ↦ 1)
      PropTendsto.one ((K.N : ℤ) + 1 - r) ((K.N : ℤ) - (r - 1)) ≫
      hom (A := K.Apair.D) (B := K.Apair.D) π K.Apair.T K.Apair.T_tendsto ((K.N : ℤ) - (r - 1))
        r) = _
    rw [hom_comp (A := K.Apair.D) (B := K.Apair.D) (B' := K.Apair.D) _ _ _ _ fun i κ σ h hσ ↦ by
      obtain rfl := eq_of_one_ne_zero h; omega]
    rfl
  have e₄ : (K.iX π hψ hR).f r = AsymptoticCategory.functor.map
      (hom (A := K.WA) (B := K.W) π (fun i ↦ (inclHom (K.hA i)).f) (K.W.inclSeq K.hA).tendsto
        r r) := rfl
  have := AsymptoticCategory.functor_additive (π := π) (X := X)
  have hψt : PropTendsto (fun i ↦ K.psiM i) K.W.label K.W.label := K.ψ.tendsto
  suffices H : InIdeal S (AsymptoticCategory.functor.map (hom (A := K.W) (B := K.WA) π
        (fun i ↦ (inclHom (K.hA i)).fᵀ) (K.W.inclSeq_transpose_tendsto K.hA)
        ((K.N : ℤ) + 1 - r) ((K.N : ℤ) + 1 - r)) ≫
      AsymptoticCategory.functor.map (hom (A := K.WA) (B := K.WA) π
        (fun i ↦ cutTop (K.hW i) (K.ψ.f i) (K.SA i) *
          (1 : Matrix {σ // K.SA i σ} {σ // K.SA i σ} ℚ))
        (K.Apair.T_tendsto.mul PropTendsto.one) ((K.N : ℤ) + 1 - r) r) ≫
      AsymptoticCategory.functor.map (hom (A := K.WA) (B := K.W) π
        (fun i ↦ (inclHom (K.hA i)).f) (K.W.inclSeq K.hA).tendsto r r) -
      AsymptoticCategory.functor.map (hom (A := K.W) (B := K.W) π
        (fun i ↦ K.psiM i) hψt ((K.N : ℤ) + 1 - r) r)) by
    exact (congrArg (InIdeal S)
      (congrArg₂ (· - ·) (congrArg₂ (· ≫ ·) e₁ (congrArg₂ (· ≫ ·) e₃ e₄)) e₂)).mpr H
  rw [← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp,
    ← CategoryTheory.Functor.map_sub,
    hom_comp (A := K.WA) (B := K.WA) (B' := K.W) _ _ _ _ fun i κ σ h hσ ↦ by
      have h' := K.Apair.T_deg i κ σ
        (by simpa using h : cutTop (K.hW i) (K.ψ.f i) (K.SA i) κ σ ≠ 0)
      change ((K.W.C i).deg κ.1 : ℤ) = r
      change ((K.W.C i).deg σ.1 : ℤ) = (K.N : ℤ) + 1 - r at hσ
      change (K.W.C i).deg κ.1 + (K.W.C i).deg σ.1 = K.N + 1 at h'
      omega,
    hom_comp (A := K.W) (B := K.WA) (B' := K.W) _ _ _ _ fun i κ σ h hσ ↦
      ((inclHom (K.hA i)).deg0.transpose0 κ σ h).trans ((add_zero _).trans hσ),
    ← hom_sub]
  refine inIdeal_hom π _ _ _ _ hS (tendsto_zero_of_le (by simpa using hc.add K.ψ.tendsto)
    fun i ↦ iSup_le fun κ ↦ iSup_le fun σ ↦ iSup_le fun h ↦ ?_)
  have hM : ((inclHom (K.hA i)).f * (cutTop (K.hW i) (K.ψ.f i) (K.SA i) *
      ((1 : Matrix {σ // K.SA i σ} {σ // K.SA i σ} ℚ) * (inclHom (K.hA i)).fᵀ)) - K.psiM i) κ σ ≠ 0 := by
    simpa [Matrix.mul_assoc] using h
  rw [capDefect_apply] at hM
  split_ifs at hM with hκσ
  · exact absurd rfl hM
  have hψ0 : (K.ψ.f i).f κ σ ≠ 0 := fun h0 ↦ hM (by simp [psiM, h0])
  have hp := edist_le_prop (source := K.W.label i) (target := K.W.label i) hψ0
  set c := ⨆ τ, infEDist (K.WnA.label i τ) S
  set p := prop (K.ψ.f i).f ((K.W.dual (K.N + 1) K.hW).label i) (K.W.label i)
  have hp' : edist (K.W.label i κ) (K.W.label i σ) ≤ p := hp
  rcases not_and_or.mp hκσ with hκ | hσ
  · have h₁ : infEDist (K.W.label i κ) S ≤ c := le_iSup_of_le (⟨κ, hκ⟩ : (K.WnA.C i).X) le_rfl
    refine max_le (h₁.trans le_self_add) ?_
    calc infEDist (K.W.label i σ) S ≤ infEDist (K.W.label i κ) S + edist (K.W.label i σ)
          (K.W.label i κ) := infEDist_le_infEDist_add_edist
      _ ≤ c + p := add_le_add h₁ (by rw [edist_comm]; exact hp')
  · have h₁ : infEDist (K.W.label i σ) S ≤ c := le_iSup_of_le (⟨σ, hσ⟩ : (K.WnA.C i).X) le_rfl
    refine max_le ?_ (h₁.trans le_self_add)
    calc infEDist (K.W.label i κ) S ≤ infEDist (K.W.label i σ) S + edist (K.W.label i κ)
          (K.W.label i σ) := infEDist_le_infEDist_add_edist
      _ ≤ c + p := add_le_add h₁ hp'

/-! ### The Mayer–Vietoris step -/

/-- Realized objects of a sequence labelled near `S` lie in `𝒜_S`. -/
theorem supp_mapC {A : ControlledSeq X} {S : Set X} (hS : IsClosedInv H S)
    (hA : A.LabelsNear S) (r : ℤ) :
    (supportKaroubiFiltration π S).U (((asymptoticQuotInv π X).mapC (A.toComplex π)).X r) :=
  supportProperty_obj π hS.2 hA r

theorem _root_.HSFormal.LTheory.SymPoincare.lift_neg {A : InvCat} {U : ObjectProperty A}
    [IsAdditiveSub U] {N : ℤ} (P : SymPoincare A.inv N) (h : ∀ r, U (P.C.X r)) :
    P.neg.lift h = (P.lift h).neg := rfl

variable [CompactSpace X] (𝕃 : LowerLTheory)

/-- **The Mayer–Vietoris step of Lemma 11.2** for a cut `K` of a controlled Poincaré complex
`(W, ψ)` supported near `Y'` along the cover `Y' ⊆ a ∪ b`: the hemisphere boundary of `[W]` is
`-bsign` times the class of the next complex `L` (the boundary of the B-side, `bd_isometric`). -/
theorem mvStep (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR))
    {a b Y Y' : Set X} (ha : IsClosedInv H a) (hb : IsClosedInv H b) (hY : IsClosedInv H Y)
    (hY' : IsClosedInv H Y') (hsucc : Y' ⊆ a ∪ b) (hinter : a ∩ b ⊆ Y)
    (hW : K.W.LabelsNear Y') (hWA : K.WA.LabelsNear a) (hBd : K.Apair.Bd.LabelsNear (a ∩ b))
    (hWnA : K.WnA.LabelsNear b)
    {L : ControlledSeq X} {hL : L.DimLE K.N} {ψL : ControlledSeq.Hom (L.dual K.N hL) L}
    (hψL : ControlledSeq.IsSymm hL ψL) (hPL : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π hL ψL))
    (e : ∀ i, CellIso (K.Sig.C i) (L.C i))
    (hl : ∀ i σ, L.label i ((e i).toEquiv σ) = K.W.label i σ.1)
    (hmatch : ∀ i σ τ, (ψL.f i).f ((e i).toEquiv σ) ((e i).toEquiv τ) = (K.bdB i).f σ τ)
    (hLY : L.LabelsNear Y) :
    𝕃.map (supportIncl hinter) K.N (mvBdry41 π 𝕃 ha hb K.N
      (𝕃.map (supportIncl hsucc) ((K.N : ℤ) + 1) (𝕃.cls _ ((K.N : ℤ) + 1)
        (Lconc.cls ((K.Wamb π hψ).lift (supp_mapC π hY' hW)))))) =
      (-𝕃.bsign K.N) • 𝕃.cls _ K.N (Lconc.cls
        (((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).lift
          (supp_mapC π hY hLY))) := by
  have hp : (K.Xamb π hψ hR).bd.p = 𝟙 _ := by
    change (asymptoticQuotInv π X).mapH (𝟙 _) = _
    exact CategoryTheory.Functor.map_id _ _
  have hpD : (K.Xamb π hψ hR).pD = 𝟙 _ := by
    change (asymptoticQuotInv π X).mapH (𝟙 _) = _
    exact CategoryTheory.Functor.map_id _ _
  have hC : ∀ r, (supportKaroubiFiltration π a).U ((K.Xamb π hψ hR).bd.C.X r) := fun r ↦
    supp_mapC π ha (hBd.mono Set.inter_subset_left) r
  have hD : ∀ r, (supportKaroubiFiltration π a).U ((K.Xamb π hψ hR).D.X r) := fun r ↦
    supp_mapC π ha hWA r
  have hYV : ∀ r, (supportRestrictFiltration π (a ∩ b) a).U
      (((K.Xamb π hψ hR).liftSub hp hpD hC hD).bd.C.X r) := fun r ↦
    supp_mapC π (ha.inter hb) hBd r
  have hP := SymPair.isometric_toQuot_liftSub_sub (K.Xamb π hψ hR) hp hpD hC hD
    (U₂ := (supportKaroubiFiltration π (a ∪ b)).U) (U₃ := (supportKaroubiFiltration π Y').U)
    (fun _ h ↦ IsSupported.mono Set.subset_union_left h) (fun _ h ↦ IsSupported.mono hsucc h)
    (supportKaroubiFiltration π b) (fun _ h ↦ IsSupported.mono Set.subset_union_right h)
    (fun r ↦ (excisionHom π a b).map_mem _ (hYV r)) (K.Wamb π hψ) (supp_mapC π hY' hW)
    (K.iX π hψ hR) (by
      change (asymptoticQuotInv π X).mapH (𝟙 _) = _; exact CategoryTheory.Functor.map_id _ _) (K.tAmb π) (K.r3_ht π) (K.r3_hc π hb.2 hWnA)
    (K.r3_hcap π hψ hR hb.2 hWnA)
  have hcls := mvSystem_bdry_cls (π := π) 𝕃 ⟨a, ha⟩ ⟨b, hb⟩
    ((K.Xamb π hψ hR).liftSub hp hpD hC hD) hYV _ hP
  have hbd := K.bd_isometric π hψ hR hψL hPL e hl hmatch
  have hbd' : SymPoincare.Isometric (K.Xamb π hψ hR).bd
      ((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).neg := by
    have h2 : SymPoincare.Isometric ((K.toSymPair π hψ hR).bd.map (asymptoticQuotInv π X))
        ((symPoincareOf π hL ψL hψL hPL).neg.map (asymptoticQuotInv π X)) :=
      ⟨hbd.some.map _⟩
    rw [SymPoincare.map_neg] at h2
    exact h2
  have hYY : ∀ r, (supportKaroubiFiltration π Y).U ((K.Xamb π hψ hR).bd.C.X r) := fun r ↦
    supp_mapC π hY (hBd.mono hinter) r
  have hlift : Lconc.cls (A := (supportKaroubiFiltration π Y).sub) (N := K.N)
      ((K.Xamb π hψ hR).bd.lift hYY) = -Lconc.cls (A := (supportKaroubiFiltration π Y).sub)
      (((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).lift
        (supp_mapC π hY hLY)) := by
    rw [← Lconc.cls_neg]
    exact Lconc.cls_eq_of_isometric (hbd'.lift _ _)
  rw [← 𝕃.cls_map, Lconc.map_cls]
  change 𝕃.map (supportIncl hinter) K.N ((mvSystem π 𝕃).bdry ⟨a, ha⟩ ⟨b, hb⟩ K.N _) = _
  refine (congrArg (𝕃.map (supportIncl hinter) K.N) hcls).trans ?_
  rw [Units.smul_def, map_zsmul, ← 𝕃.cls_map, Lconc.map_cls]
  change 𝕃.bsign K.N • 𝕃.cls (supportKaroubiFiltration π Y).sub K.N
    (Lconc.cls (A := (supportKaroubiFiltration π Y).sub) ((K.Xamb π hψ hR).bd.lift hYY)) = _
  rw [hlift, map_neg, Units.smul_def, Units.smul_def, Units.val_neg, neg_smul, smul_neg]

/-- **The exterior step of Lemma 11.2** (the cut (4.2) of `X = A ∪ B`, `Z ⊆ A`, `Z ∩ B = ∅`): the
exterior cut of the class of `(W, ψ)` in `ℬ_Z` is `-bsign` times the class of `L` (the boundary of
the B-side, `bd_isometric`). -/
theorem extStep (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR))
    {A B Z Y : Set X} (hA : IsClosedInv H A) (hB : IsClosedInv H B) (hZ : IsClosedInv H Z)
    (hY : IsClosedInv H Y) (hcover : A ∪ B = Set.univ) (hZA : Z ⊆ A) (hZB : Disjoint Z B)
    (htop : A ∩ B ⊆ Y)
    (hWA : K.WA.LabelsNear A) (hBd : K.Apair.Bd.LabelsNear (A ∩ B)) (hWnA : K.WnA.LabelsNear B)
    {L : ControlledSeq X} {hL : L.DimLE K.N} {ψL : ControlledSeq.Hom (L.dual K.N hL) L}
    (hψL : ControlledSeq.IsSymm hL ψL) (hPL : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π hL ψL))
    (e : ∀ i, CellIso (K.Sig.C i) (L.C i))
    (hl : ∀ i σ, L.label i ((e i).toEquiv σ) = K.W.label i σ.1)
    (hmatch : ∀ i σ τ, (ψL.f i).f ((e i).toEquiv σ) ((e i).toEquiv τ) = (K.bdB i).f σ τ)
    (hLY : L.LabelsNear Y) :
    𝕃.map (supportIncl htop) K.N (cutBdry 𝕃 hA hB hZ hcover hZA hZB K.N
      (𝕃.cls _ ((K.N : ℤ) + 1)
        (Lconc.cls ((K.Wamb π hψ).map (supportKaroubiFiltration π Z).proj)))) =
      (-𝕃.bsign K.N) • 𝕃.cls _ K.N (Lconc.cls
        (((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).lift
          (supp_mapC π hY hLY))) := by
  have hp : (K.Xamb π hψ hR).bd.p = 𝟙 _ := by
    change (asymptoticQuotInv π X).mapH (𝟙 _) = _
    exact CategoryTheory.Functor.map_id _ _
  have hpD : (K.Xamb π hψ hR).pD = 𝟙 _ := by
    change (asymptoticQuotInv π X).mapH (𝟙 _) = _
    exact CategoryTheory.Functor.map_id _ _
  have hC : ∀ r, (supportKaroubiFiltration π A).U ((K.Xamb π hψ hR).bd.C.X r) := fun r ↦
    supp_mapC π hA (hBd.mono Set.inter_subset_left) r
  have hD : ∀ r, (supportKaroubiFiltration π A).U ((K.Xamb π hψ hR).D.X r) := fun r ↦
    supp_mapC π hA hWA r
  have hYV : ∀ r, (supportRestrictFiltration π (A ∩ B) A).U
      (((K.Xamb π hψ hR).liftSub hp hpD hC hD).bd.C.X r) := fun r ↦
    supp_mapC π (hA.inter hB) hBd r
  have hBZ : IsClosedInv H (B ∪ Z) := hB.union hZ
  have hQ := SymPair.isometric_toQuot_liftSub (K.Xamb π hψ hR) hp hpD hC hD
    (supportKaroubiFiltration π (B ∪ Z))
    (fun r ↦ IsSupported.mono (Set.inter_subset_right.trans Set.subset_union_left) (hYV r))
    (K.Wamb π hψ) (K.iX π hψ hR) (by
      change (asymptoticQuotInv π X).mapH (𝟙 _) = _; exact CategoryTheory.Functor.map_id _ _) (K.tAmb π) (K.r3_ht π)
    (K.r3_hc π hBZ.2 (hWnA.mono Set.subset_union_left))
    (K.r3_hcap π hψ hR hBZ.2 (hWnA.mono Set.subset_union_left))
  have hWZ : (K.Wamb π hψ).map (supportKaroubiFiltration π (B ∪ Z)).proj =
      ((K.Wamb π hψ).map (supportKaroubiFiltration π Z).proj).map
        (supportFiltrationHom (π := π) (Set.subset_union_right : Z ⊆ B ∪ Z)).quot := rfl
  rw [hWZ] at hQ
  have hcls := cutBdry_cls (π := π) 𝕃 hA hB hZ hcover hZA hZB
    ((K.Xamb π hψ hR).liftSub hp hpD hC hD) hYV _ hQ
  have hbd := K.bd_isometric π hψ hR hψL hPL e hl hmatch
  have hbd' : SymPoincare.Isometric (K.Xamb π hψ hR).bd
      ((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).neg := by
    have h2 : SymPoincare.Isometric ((K.toSymPair π hψ hR).bd.map (asymptoticQuotInv π X))
        ((symPoincareOf π hL ψL hψL hPL).neg.map (asymptoticQuotInv π X)) :=
      ⟨hbd.some.map _⟩
    rw [SymPoincare.map_neg] at h2
    exact h2
  have hYY : ∀ r, (supportKaroubiFiltration π Y).U ((K.Xamb π hψ hR).bd.C.X r) := fun r ↦
    supp_mapC π hY (hBd.mono htop) r
  have hlift : Lconc.cls (A := (supportKaroubiFiltration π Y).sub) (N := K.N)
      ((K.Xamb π hψ hR).bd.lift hYY) = -Lconc.cls (A := (supportKaroubiFiltration π Y).sub)
      (((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).lift
        (supp_mapC π hY hLY)) := by
    rw [← Lconc.cls_neg]
    exact Lconc.cls_eq_of_isometric (hbd'.lift _ _)
  refine (congrArg (𝕃.map (supportIncl htop) K.N) hcls).trans ?_
  rw [Units.smul_def, map_zsmul, ← 𝕃.cls_map, Lconc.map_cls]
  change 𝕃.bsign K.N • 𝕃.cls (supportKaroubiFiltration π Y).sub K.N
    (Lconc.cls (A := (supportKaroubiFiltration π Y).sub) ((K.Xamb π hψ hR).bd.lift hYY)) = _
  rw [hlift, map_neg, Units.smul_def, Units.smul_def, Units.val_neg, neg_smul, smul_neg]

end SeqCut

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_003

-- Source: HSFormal.Cubical.EndClass
section _Consolidated_004

@[expose] public section

/-!
# The end class `[pt ⊗ CPcell]` and `σ_tail = 1` (manuscript (11.5), §12; S12a)

The last stage of the cube-cut iteration (`CubeCutSteps.last`, `PinchSignature.lean`): the class
of the constant sequence `pt ⊗ CPcell`, pushed to `𝒜_1(pt)` (scalar group `scalarHom H`), has
`σ_tail = 1`, for every `LowerLTheory`.

* `ControlledSeq.cpConst ℓ` / `cpConstDuality ℓ`: the constant sequence `CPcell` over `Y`, all
  cells of the `i`-th term at `ℓ i`, with `CPcell.duality` at every index.
* `SymDuality.symPoincare_map_forgetControl`: forgetting control of a chain model is the chain
  model with labels at the point (`toPt`), by `rfl`.
* `FreeQG.evalFactorIso`: `evalQG i ≫ factorFS i ≅ factor i` (unitary); `factorIsometry`: the
  `i`-th factor of a chain model over the point is the based realization (`matRealization`) of
  its `i`-th term in `Free(ℚ) = PermRep Unit Unit`.
* `SymDuality.basedSig`: the ordinary signature of a based `4`-dimensional symmetric duality;
  `CPcell.basedSig_duality : σ(CPcell) = 1` (`cpSymPoincare_unit_sign₄_one`), invariance under
  bijections of cells (`basedSig_eq_of_equiv`).
* **`σtail_forgetControl_symPoincare`**: `σ_tail` of a chain model over any `Y`, pushed to the
  point, is the germ of the signatures of its terms (`toPoint`, `σtail_toPoint`, `coord_cls`).
* **`endClass`**, **`σtail_endClass`** (`= 1`), **`endClass_isSignTail`**, and the forms used at
  the last stage of `CubeCutSteps`: `isSignTail_σtail_map_forgetControl(_cpConst)`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Filter Matrix CategoryTheory HSFormal.LTheory HSFormal.Compression AsymptoticCategory

namespace BasedComplex

/-- Every action on a point is isometric. -/
instance EndClass.isIsometricSMul_punit (H : Type*) [SMul H PUnit] [PseudoEMetricSpace PUnit] :
    IsIsometricSMul H PUnit := ⟨fun _ ↦ isometry_subsingleton⟩

namespace ControlledSeq

/-- Over a point every matrix sequence is controlled. -/
theorem PropTendsto.punit {C D : ℕ → BasedComplex} (u : ∀ i, Matrix (D i).X (C i).X ℚ)
    (a : ∀ i, (C i).X → PUnit.{1}) (b : ∀ i, (D i).X → PUnit.{1}) : PropTendsto u a b :=
  tendsto_zero_of_forall_eq_zero fun _ ↦ prop_punit _ _ _

variable {Y : Type} [PseudoEMetricSpace Y]

/-- Forgetting the control of a sequence: the same complexes, labelled by the point. -/
def toPt (A : ControlledSeq Y) : ControlledSeq PUnit.{1} where
  C := A.C
  label _ _ := PUnit.unit
  tendsto_d := PropTendsto.punit _ _ _

variable {A : ControlledSeq Y} {N : ℕ} {hN : A.DimLE N}

/-- The same symmetric duality on the sequence with forgotten control. -/
def SymDuality.toPt (P : A.SymDuality N hN) : A.toPt.SymDuality N hN :=
  SymDuality.ofSeq P.term (PropTendsto.punit _ _ _) (PropTendsto.punit _ _ _)
    (PropTendsto.punit _ _ _) (PropTendsto.punit _ _ _)

/-- Matrix sequences between cells all labelled by the same point `ℓ i` have propagation `0`. -/
theorem PropTendsto.const {C D : ℕ → BasedComplex} (u : ∀ i, Matrix (D i).X (C i).X ℚ)
    (ℓ : ℕ → Y) : PropTendsto u (fun i (_ : (C i).X) ↦ ℓ i) (fun i (_ : (D i).X) ↦ ℓ i) :=
  tendsto_zero_of_forall_eq_zero fun _ ↦
    le_antisymm (prop_le_iff.mpr fun _ _ _ ↦ by simp) bot_le

/-- **The constant sequence `pt ⊗ CPcell`** over `Y`, all cells of the `i`-th term at `ℓ i`. -/
def cpConst (ℓ : ℕ → Y) : ControlledSeq Y where
  C _ := CPcell
  label i _ := ℓ i
  tendsto_d := PropTendsto.const _ ℓ

theorem cpConst_dimLE (ℓ : ℕ → Y) : (cpConst ℓ).DimLE 4 := fun _ ↦ CPcell.dimLE

/-- Its symmetric duality, `CPcell.duality` at every index. -/
def cpConstDuality (ℓ : ℕ → Y) : (cpConst ℓ).SymDuality 4 (cpConst_dimLE ℓ) :=
  SymDuality.ofSeq (fun _ ↦ CPcell.duality) (PropTendsto.const _ ℓ) (PropTendsto.const _ ℓ)
    (PropTendsto.const _ ℓ) (PropTendsto.const _ ℓ)

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H Y] [IsIsometricSMul H Y]

/-- Forgetting control on the controlled Poincaré complex of a chain model. -/
theorem SymDuality.symPoincare_map_forgetControl (P : A.SymDuality N hN) :
    (P.symPoincare π).map (forgetControl π Y) = P.toPt.symPoincare π :=
  rfl

end ControlledSeq

end BasedComplex
end HSFormal.Cubical

/-! ### The `i`-th factor through the coordinate projection -/

namespace HSFormal.LTheory.FreeQG

open CategoryTheory AsymptoticObject

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)] [∀ i, DecidableEq (G i)]

lemma factor_map_idem_self (M : prodFreeQG G) (i : ℕ) :
    (factor G i).F.map (idem M {i}) = 𝟙 _ := by
  classical
  refine PermRep.hom_ext ?_
  change (idem M {i}).1 i = _
  rw [idem_val, ite_eq_left (Set.mem_singleton i)]
  exact one_eq_one

/-- The coordinate projection followed by the factor `L^p_*(ℚ[Gᵢ]) → Free(ℚ[Gᵢ])` is unitarily
isomorphic to the `i`-th factor itself (via `inc`/`prj`). -/
def evalFactorIso (i : ℕ) :
    InvCat.UnitaryIso (evalQG G i ≫ factorFS G i) (factor G i) where
  iso := NatIso.ofComponents (fun M ↦
    { hom := (factor G i).F.map (inc M {i})
      inv := (factor G i).F.map (prj M {i})
      hom_inv_id := by
        erw [← CategoryTheory.Functor.map_comp, inc_prj]; exact (factor G i).F.map_id _
      inv_hom_id := by
        erw [← CategoryTheory.Functor.map_comp, prj_inc, factor_map_idem_self] })
    fun {M N} f ↦ by
      change (factor G i).F.map (inc M {i} ≫ f ≫ prj N {i}) ≫ (factor G i).F.map (inc N {i}) =
        (factor G i).F.map (inc M {i}) ≫ (factor G i).F.map f
      rw [← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp, Category.assoc,
        Category.assoc, prj_inc, ← idem_comm, ← Category.assoc, inc_idem]
  star_hom M := by
    change (PermRep.invCat (G i) (G i)).inv.star ((factor G i).F.map (inc M {i})) =
      (factor G i).F.map (prj M {i})
    rw [← (factor G i).map_star, star_inc]

end HSFormal.LTheory.FreeQG

/-! ### The factors of a sequence over a point are the based realizations -/

namespace HSFormal.Cubical.BasedComplex.ControlledSeq

open CategoryTheory HSFormal.LTheory HSFormal.LTheory.FreeQG HSFormal.Compression
open scoped Kronecker

/-- The trivial homomorphisms `Unit →* Unit` of `∏ᵢ Free(ℚ)`. -/
abbrev πpt : ∀ _ : ℕ, Unit →* Unit := fun _ ↦ 1

variable {A B : ControlledSeq PUnit.{1}}

/-- The `i`-th factor of a controlled matrix sequence over a point is the based realization
`blk u_i ⊗ 1` of its `i`-th term in `Free(ℚ) = PermRep Unit Unit`. -/
theorem factor_map_hom (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu : PropTendsto u A.label B.label)
    (r r' : ℤ) (i : ℕ) :
    (factor (fun _ ↦ Unit) i).F.map (hom πpt u hu r r') =
      (PermRep.matRealization Unit Unit).mat (MatRealization.blk (u i)
        (fun σ ↦ ((A.C i).deg σ : ℤ) = r) fun σ ↦ ((B.C i).deg σ : ℤ) = r') := by
  refine PermRep.hom_ext ?_
  ext ⟨k, ⟨⟩⟩ ⟨k', ⟨⟩⟩
  change (hom πpt u hu r r').1 i (k, ()) (k', ()) = PermRep.kronOne Unit _ (k, ()) (k', ())
  simp [hom_val, block, PermRep.kronOne, cellEquiv]

variable {N : ℕ} {hN : A.DimLE N}

/-- The controlled Poincaré complex of a chain model over a point, as a complex over
`∏ᵢ Free(ℚ)`. -/
abbrev SymDuality.prodSymPoincare (P : A.SymDuality N hN) :
    SymPoincare (prodFreeQG fun _ ↦ Unit).inv N :=
  P.symPoincareObj πpt

lemma SymDuality.prodSymPoincare_map_factor_p (P : A.SymDuality N hN) (i : ℕ) :
    (P.prodSymPoincare.map (factor (fun _ ↦ Unit) i)).p = 𝟙 _ := by
  ext r : 1
  exact (factor (fun _ ↦ Unit) i).F.map_id _

/-- **The `i`-th factor** of the controlled Poincaré complex of a chain model over a point is the
based realization of its `i`-th term in `Free(ℚ)` (identity components). -/
def SymDuality.factorIsometry (P : A.SymDuality N hN) (i : ℕ) :
    (P.prodSymPoincare.map (factor (fun _ ↦ Unit) i)).HomotopyIsometry
      ((PermRep.matRealization Unit Unit).symPoincare (P.term i)) := by
  let e : (P.prodSymPoincare.map (factor (fun _ ↦ Unit) i)).C ≅
      ((PermRep.matRealization Unit Unit).symPoincare (P.term i)).C :=
    HomologicalComplex.Hom.isoOfComponents (fun r ↦ Iso.refl _) fun r r' _ ↦ by
      change 𝟙 _ ≫ (PermRep.matRealization Unit Unit).mat _ =
        (factor _ i).F.map (hom πpt _ A.tendsto_d r r') ≫ 𝟙 _
      erw [factor_map_hom, Category.id_comp, Category.comp_id]
  have hp := P.prodSymPoincare_map_factor_p i
  have hp' : ((PermRep.matRealization Unit Unit).symPoincare (P.term i)).p = 𝟙 _ := rfl
  refine SymPoincare.HomotopyIsometry.ofEq e.hom e.inv ?_ ?_ ?_ ?_ ?_
  · rw [hp, hp', Category.id_comp, Category.comp_id]
  · rw [hp, hp', Category.id_comp, Category.comp_id]
  · rw [e.hom_inv_id, hp]
  · rw [e.inv_hom_id, hp']
  · ext r : 1
    change (PermRep.inv Unit Unit).star (𝟙 _) ≫ (factor _ i).F.map ((dualityMap πpt hN P.hom).f r) ≫
      𝟙 _ = ((PermRep.matRealization Unit Unit).dualityMap (P.term i).hom).f r
    erw [(PermRep.inv Unit Unit).star_id, Category.id_comp, Category.comp_id, dualityMap_f,
      MatRealization.dualityMap_f, factor_map_hom]
    rfl

end HSFormal.Cubical.BasedComplex.ControlledSeq

/-! ### `σ_tail` of a chain model over a point -/

namespace HSFormal.Cubical.BasedComplex

open HSFormal.LTheory

/-- The ordinary signature of a based `4`-dimensional symmetric duality, i.e. of its realization
in `Free(ℚ) = PermRep Unit Unit`. -/
def SymDuality.basedSig {C : BasedComplex} {hC : C.DimLE 4} (D : SymDuality C 4 hC) : ℤ :=
  PermRep.sigHom 2 (by norm_num) even_two
    (Lconc.cls ((PermRep.matRealization Unit Unit).symPoincare D))

/-- `σ(CPcell) = 1`. -/
theorem CPcell.basedSig_duality : CPcell.duality.basedSig = 1 := by
  apply Int.cast_injective (α := ℂ)
  rw [SymDuality.basedSig, ← PermRep.signHom_apply_one, PermRep.signHom_cls, Int.cast_one]
  exact PermRep.cpSymPoincare_unit_sign₄_one

end HSFormal.Cubical.BasedComplex

/-! ### Invariance of the based signature under bijections of cells -/

namespace HSFormal.Cubical

open Matrix CategoryTheory HSFormal.Compression HSFormal.LTheory

namespace BasedComplex

variable {C C' : BasedComplex}

/-- The permutation matrix `e_* : ℚ^{C.X} → ℚ^{C'.X}` of a bijection of cells. -/
def permMat (e : C.X ≃ C'.X) : Matrix C'.X C.X ℚ := Matrix.of fun a b ↦ if a = e b then 1 else 0

theorem mul_permMat (e : C.X ≃ C'.X) {κ : Type*} (M : Matrix κ C'.X ℚ) :
    M * permMat e = Matrix.of fun a b ↦ M a (e b) := by
  ext a b; simp [permMat, Matrix.mul_apply]

theorem permMat_mul (e : C.X ≃ C'.X) {κ : Type*} (M : Matrix C.X κ ℚ) :
    permMat e * M = Matrix.of fun a b ↦ M (e.symm a) b := by
  ext a b
  simp only [permMat, Matrix.mul_apply, of_apply, ite_mul, one_mul, zero_mul]
  rw [Finset.sum_eq_single (e.symm a) (fun x _ hx ↦ ite_eq_right fun h ↦ hx (by simp [h]))
    (by simp), ite_eq_left (e.apply_symm_apply a).symm]

theorem permMat_transpose (e : C.X ≃ C'.X) : (permMat e)ᵀ = permMat e.symm := by
  ext a b; simp [permMat, Equiv.eq_symm_apply, eq_comm]

/-- The based isomorphism of a degree- and boundary-preserving bijection of cells. -/
def Hom.ofEquiv (e : C.X ≃ C'.X) (hdeg : ∀ σ, C'.deg (e σ) = C.deg σ)
    (hd : ∀ σ τ, C'.d (e σ) (e τ) = C.d σ τ) : Hom C C' where
  f := permMat e
  deg0 σ τ h := by
    obtain rfl : σ = e τ := by by_contra h'; exact h (by simp [permMat, h'])
    simp [hdeg]
  comm := by
    rw [mul_permMat, permMat_mul]
    ext a b
    simp only [of_apply]
    rw [← hd, e.apply_symm_apply]

end BasedComplex
end HSFormal.Cubical

namespace HSFormal.Cubical.MatRealization

open CategoryTheory Matrix HSFormal.Compression HSFormal.LTheory BasedComplex

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V}
  (R : MatRealization J) {N : ℕ} {C C' : BasedComplex} {hC : C.DimLE N} {hC' : C'.DimLE N}

/-- A based isomorphism `F` (exact inverse `G`) with `F φ Fᵀ = φ'` realizes to a homotopy
isometry of the realized symmetric Poincaré complexes. -/
def symPoincareIsometry (D : SymDuality C N hC) (D' : SymDuality C' N hC') (F : Hom C C')
    (G : Hom C' C) (hGF : G.f * F.f = 1) (hFG : F.f * G.f = 1)
    (hφ : F.f * D.hom.f * F.fᵀ = D'.hom.f) :
    (R.symPoincare D).HomotopyIsometry (R.symPoincare D') :=
  SymPoincare.HomotopyIsometry.ofEq (R.hom F) (R.hom G)
    (by change 𝟙 _ ≫ R.hom F ≫ 𝟙 _ = _; simp)
    (by change 𝟙 _ ≫ R.hom G ≫ 𝟙 _ = _; simp)
    (by erw [← R.hom_comp, show G.comp F = Hom.id C from Hom.ext hGF, R.hom_id]; rfl)
    (by erw [← R.hom_comp, show F.comp G = Hom.id C' from Hom.ext hFG, R.hom_id]; rfl)
    (by
      ext r
      simp only [HomologicalComplex.comp_f, dualHom_f, symPoincare_φ, dualityMap_f, hom_f,
        R.star_mat, blk_transpose]
      erw [← R.mat_mul, ← R.mat_mul, blk_mul _ _ fun κ σ h hσ ↦ ?_, blk_mul _ _ fun κ σ h hσ ↦ ?_,
        ← hφ, Matrix.mul_assoc]
      · have h₁ := F.deg0 σ κ h
        change (C'.deg σ : ℤ) = _ at hσ
        change (C.deg κ : ℤ) = _
        omega
      · have h₁ : (C.deg κ : ℤ) = ((N - C.deg σ : ℕ) : ℤ) + 0 := D.hom.deg0 κ σ h
        have h₂ := hC σ
        change (C.deg σ : ℤ) = _ at hσ
        change (C.deg κ : ℤ) = _
        omega)

end HSFormal.Cubical.MatRealization

namespace HSFormal.Cubical.BasedComplex

open Matrix HSFormal.LTheory

variable {C C' : BasedComplex}

theorem permMat_symm_mul (e : C.X ≃ C'.X) : permMat e.symm * permMat e = 1 := by
  rw [permMat_mul]
  ext a b
  simp [permMat, Matrix.one_apply, e.injective.eq_iff]

/-- **Invariance of the based signature** under a bijection of cells preserving degrees, boundary
and duality. -/
theorem SymDuality.basedSig_eq_of_equiv {hC : C.DimLE 4} {hC' : C'.DimLE 4}
    (D : SymDuality C 4 hC) (D' : SymDuality C' 4 hC') (e : C.X ≃ C'.X)
    (hdeg : ∀ σ, C'.deg (e σ) = C.deg σ) (hd : ∀ σ τ, C'.d (e σ) (e τ) = C.d σ τ)
    (hφ : ∀ σ τ, D'.hom.f (e σ) (e τ) = D.hom.f σ τ) : D'.basedSig = D.basedSig := by
  have hdeg' (σ : C'.X) : C.deg (e.symm σ) = C'.deg σ := by
    rw [← hdeg, e.apply_symm_apply]
  have hd' (σ τ : C'.X) : C.d (e.symm σ) (e.symm τ) = C'.d σ τ := by
    rw [← hd, e.apply_symm_apply, e.apply_symm_apply]
  refine (congrArg (PermRep.sigHom 2 (by norm_num) even_two) (Lconc.cls_eq_of_isometry
    ((PermRep.matRealization Unit Unit).symPoincareIsometry D D' (Hom.ofEquiv e hdeg hd)
      (Hom.ofEquiv e.symm hdeg' hd') (permMat_symm_mul e) (by simpa [Hom.ofEquiv] using permMat_symm_mul e.symm)
      ?_))).symm
  have key (M : Matrix C.X C.X ℚ) :
      permMat e * M * (permMat e)ᵀ = of fun a b ↦ M (e.symm a) (e.symm b) := by
    rw [permMat_transpose, mul_permMat, permMat_mul]
    rfl
  refine (key D.hom.f).trans ?_
  ext a b
  rw [of_apply, ← hφ, e.apply_symm_apply, e.apply_symm_apply]

/-- A based symmetric duality isomorphic (by a bijection of cells) to `CPcell` has signature `1`. -/
theorem SymDuality.basedSig_eq_one_of_equiv_CPcell {hC' : C'.DimLE 4} (D' : SymDuality C' 4 hC')
    (e : CPcell.X ≃ C'.X) (hdeg : ∀ σ, C'.deg (e σ) = CPcell.deg σ)
    (hd : ∀ σ τ, C'.d (e σ) (e τ) = CPcell.d σ τ)
    (hφ : ∀ σ τ, D'.hom.f (e σ) (e τ) = CPcell.φ.f σ τ) : D'.basedSig = 1 :=
  (SymDuality.basedSig_eq_of_equiv CPcell.duality D' e hdeg hd hφ).trans CPcell.basedSig_duality

end HSFormal.Cubical.BasedComplex

namespace HSFormal.LTheory.LowerLTheory

open CategoryTheory Filter HSFormal.Cubical HSFormal.Cubical.BasedComplex
  HSFormal.Cubical.BasedComplex.ControlledSeq
  FreeQG AsymptoticCategory

variable (𝕃 : LowerLTheory) {H : Type} [Group H]

/-- **`σ_tail` of a chain model over a point** (scalar group): the sequence of the signatures of
its terms. -/
theorem σtail_symPoincare_pt {A : ControlledSeq PUnit.{1}} {hN : A.DimLE 4}
    (P : A.SymDuality 4 hN) :
    𝕃.σtail (scalarHom H) (𝕃.cls _ 4 (Lconc.cls (P.symPoincare (scalarHom H)))) =
      ((fun i ↦ (P.term i).basedSig : ℕ → ℤ) : Germ atTop ℤ) := by
  have h : P.symPoincare (scalarHom H) = P.prodSymPoincare.map (toPoint _ (scalarHom H)) := rfl
  rw [h, ← Lconc.map_cls, 𝕃.cls_map, σtail_toPoint]
  congr 1
  funext i
  rw [coord_cls, sigAt, AddMonoidHom.comp_apply, ← AddMonoidHom.comp_apply (Lconc.map _),
    ← Lconc.map_comp, Lconc.map_eq_of_unitaryIso (evalFactorIso i), Lconc.map_cls,
    Lconc.cls_eq_of_isometry (P.factorIsometry i)]
  rfl

/-- **`σ_tail` after forgetting control** (scalar group): for the controlled Poincaré complex of
a chain model over any `Y`, pushed to the point, `σ_tail` is the sequence of the signatures of
its terms. -/
theorem σtail_forgetControl_symPoincare {Y : Type} [PseudoEMetricSpace Y] [MulAction H Y]
    [IsIsometricSMul H Y] {A : ControlledSeq Y} {hN : A.DimLE 4} (P : A.SymDuality 4 hN) :
    𝕃.σtail (scalarHom H) (𝕃.map (forgetControl (scalarHom H) Y) 4
        (𝕃.cls _ 4 (Lconc.cls (P.symPoincare (scalarHom H))))) =
      ((fun i ↦ (P.term i).basedSig : ℕ → ℤ) : Germ atTop ℤ) := by
  erw [← 𝕃.cls_map, Lconc.map_cls, P.symPoincare_map_forgetControl, σtail_symPoincare_pt]
  rfl

/-- A chain model over `Y` whose terms have signature `±1` eventually has a sign tail after
forgetting control. -/
theorem isSignTail_σtail_forgetControl {Y : Type} [PseudoEMetricSpace Y] [MulAction H Y]
    [IsIsometricSMul H Y] {A : ControlledSeq Y} {hN : A.DimLE 4} (P : A.SymDuality 4 hN)
    (h : ∀ᶠ i in atTop, IsUnit (P.term i).basedSig) :
    IsSignTail (𝕃.σtail (scalarHom H) (𝕃.map (forgetControl (scalarHom H) Y) 4
        (𝕃.cls _ 4 (Lconc.cls (P.symPoincare (scalarHom H)))))) := by
  rw [σtail_forgetControl_symPoincare]
  exact isSignTail_coe.mpr h

/-! ### The end class `[pt ⊗ CPcell]` -/

variable (H) in
/-- **The end class** `[pt ⊗ CPcell] ∈ L_4(𝒜_1(pt))` of the cube-cut iteration (11.5): the class of
the constant sequence `CPcell` over the point (scalar group `1 → H`). -/
def endClass : 𝕃.L (asymptoticInvCat (scalarHom H) PUnit) 4 :=
  𝕃.cls _ 4 (Lconc.cls ((cpConstDuality fun _ ↦ PUnit.unit).symPoincare (scalarHom H)))

/-- Forgetting the control of the constant sequence `pt ⊗ CPcell` at points `ℓ i` of any `Y`
gives the end class. -/
theorem map_forgetControl_cpConst {Y : Type} [PseudoEMetricSpace Y] [MulAction H Y]
    [IsIsometricSMul H Y] (ℓ : ℕ → Y) :
    𝕃.map (forgetControl (scalarHom H) Y) 4
        (𝕃.cls _ 4 (Lconc.cls ((cpConstDuality ℓ).symPoincare (scalarHom H)))) =
      𝕃.endClass H := by
  rw [← 𝕃.cls_map, Lconc.map_cls]
  rfl

/-- **(11.5), equality form**: `σ_tail[pt ⊗ CPcell] = 1` (the constant germ `1`), for every
`LowerLTheory`. -/
theorem σtail_endClass : 𝕃.σtail (scalarHom H) (𝕃.endClass H) = 1 := by
  rw [endClass, σtail_symPoincare_pt]
  exact congrArg _ (funext fun _ ↦ CPcell.basedSig_duality)

/-- **(11.5)**: `σ_tail[pt ⊗ CPcell]` is a sign tail (the last stage of `CubeCutSteps`). -/
theorem endClass_isSignTail : IsSignTail (𝕃.σtail (scalarHom H) (𝕃.endClass H)) := by
  rw [σtail_endClass]
  exact isSignTail_coe.mpr (Eventually.of_forall fun _ ↦ isUnit_one)

/-- **The last stage of `CubeCutSteps`, general form**: if a class `z` maps (e.g. under the
inclusion `𝒜_P(Y) ⊂ 𝒜_1(Y)` of a support filtration) to `±` the class of a chain model whose terms
eventually have signature `±1`, then `σ_tail` of `z` pushed to the point is a sign tail. -/
theorem isSignTail_σtail_map_forgetControl {Y : Type} [PseudoEMetricSpace Y] [MulAction H Y]
    [IsIsometricSMul H Y] {B : InvCat} (Φ : B ⟶ asymptoticInvCat (scalarHom H) Y)
    (z : 𝕃.L B 4) {A : ControlledSeq Y} {hN : A.DimLE 4} (P : A.SymDuality 4 hN) (u : ℤˣ)
    (hz : 𝕃.map Φ 4 z = u • 𝕃.cls _ 4 (Lconc.cls (P.symPoincare (scalarHom H))))
    (h : ∀ᶠ i in atTop, IsUnit (P.term i).basedSig) :
    IsSignTail (𝕃.σtail (scalarHom H) (𝕃.map (Φ ≫ forgetControl (scalarHom H) Y) 4 z)) := by
  rw [← map_map, hz, Units.smul_def, map_zsmul, map_zsmul, ← Units.smul_def]
  exact (𝕃.isSignTail_σtail_forgetControl P h).units_smul u

/-- **The last stage of `CubeCutSteps`**: if `z` maps to `±[pt ⊗ CPcell]` (the constant sequence
`CPcell` at points `ℓ i` of `Y`), then `σ_tail` of `z` pushed to the point is a sign tail. -/
theorem isSignTail_σtail_map_forgetControl_cpConst {Y : Type} [PseudoEMetricSpace Y]
    [MulAction H Y] [IsIsometricSMul H Y] {B : InvCat} (Φ : B ⟶ asymptoticInvCat (scalarHom H) Y)
    (z : 𝕃.L B 4) (ℓ : ℕ → Y) (u : ℤˣ)
    (hz : 𝕃.map Φ 4 z = u • 𝕃.cls _ 4 (Lconc.cls ((cpConstDuality ℓ).symPoincare (scalarHom H)))) :
    IsSignTail (𝕃.σtail (scalarHom H) (𝕃.map (Φ ≫ forgetControl (scalarHom H) Y) 4 z)) :=
  𝕃.isSignTail_σtail_map_forgetControl Φ z _ u hz
    (Eventually.of_forall fun _ ↦ CPcell.basedSig_duality ▸ isUnit_one)

end HSFormal.LTheory.LowerLTheory

end
end

end _Consolidated_004

-- Source: HSFormal.Cubical.PinchSignature
section _Consolidated_005

@[expose] public section

/-!
# The cube flag and the reduction of `PinchSignature` to single cuts (cubical module C8)

* `RoundSphere.chartV v`: the chart point of `Sⁿ = OnePoint ℝⁿ` with sup-norm coordinates
  `v : Fin n → ℝ` (the coordinates of `germCollapse`, which is the chart lift on `‖v‖_∞ ≤ 4`).
* `ControlData.cubeRadius`: a radius `0 < r_Q ≤ 1`, chosen from `cd` alone, with the cube
  `‖v‖_∞ ≤ r_Q` inside `{d(y, ·) < R}`.
* **`ControlData.cubeFlag`**: the cube cut flag of the cubical route (simplicial-design §2.5) as a
  `CutFlag` of `Theorem63`, a function of `cd` alone: the first cut `B = Q = [-r_Q, r_Q]ⁿ`,
  `A = Sⁿ ∖ int Q` (so `Z₀ ⊆ A`, `Z₀ ∩ B = ∅`), interface `∂Q`; the `k`-th cut of
  `Y (k+1) = ∂Φ_{k+2}` into the top face `b k = Φ_{k+1}` (the next coordinate `= +r_Q`) and the
  rest `a k`, where `Φ_j` is the face of `Q` with the first `n - j` coordinates `= r_Q`; this is
  the order of `cube.topEmb` (first tensor factor first).  `P`, `Q` are the end points
  `v_{n-1} = ±r_Q` of the edge `Φ₁`.  `cubeFlagChoice : FlagChoice`.
* **`pinchSignature_of_cutSteps`**: `PinchSignature (fibreSignatureOf 𝕃 cubeFlagChoice)
  manifoldGerm` follows from single cut steps of classes `x k` (up to signs `u k`, the `bsign`s of
  Lemma 4.1 and the A/B side sign of `PinchPair.cutBdHtpy`) and the value of `σ_tail` on the last
  class (`pt ⊗ CPcell`, `σ = 1`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Metric Topology CategoryTheory

namespace HSFormal

namespace RoundSphere

variable {n : ℕ}

/-- The chart point with sup-norm coordinates `v`. -/
def chartV (v : Fin n → ℝ) : RoundSphere n :=
  toOnePoint.symm ((WithLp.toLp 2 v : EuclideanSpace ℝ (Fin n)) : OnePoint _)

theorem continuous_chartV : Continuous (chartV (n := n)) :=
  toOnePoint.symm.continuous.comp (OnePoint.continuous_coe.comp (PiLp.continuous_toLp 2 _))

theorem chartV_injective : Function.Injective (chartV (n := n)) := fun v w h ↦ by
  have := OnePoint.coe_injective (toOnePoint.symm.injective h)
  simpa using congrArg WithLp.ofLp this

theorem isOpenMap_chartV : IsOpenMap (chartV (n := n)) :=
  toOnePoint.symm.isOpenMap.comp (OnePoint.isOpenEmbedding_coe.isOpenMap.comp
    (PiLp.homeomorph 2 _).symm.isOpenMap)

theorem isClosed_image_chartV {K : Set (Fin n → ℝ)} {r : ℝ} (hK : IsClosed K)
    (hr : K ⊆ closedBall 0 r) : IsClosed (chartV '' K) :=
  ((isCompact_closedBall 0 r).of_isClosed_subset hK hr).image continuous_chartV |>.isClosed

theorem eq_infty_or_chartV (z : RoundSphere n) : z = infty ∨ ∃ v, chartV v = z := by
  induction h : toOnePoint z using OnePoint.rec with
  | infty => left; exact toOnePoint.injective (by rw [h]; rfl)
  | coe w => right; exact ⟨WithLp.ofLp w, by simp [chartV, ← h]⟩

theorem chartV_ne_infty (v : Fin n → ℝ) : chartV v ≠ infty := fun h ↦
  OnePoint.coe_ne_infty _ (toOnePoint.symm.injective h)

/-- The centre `y` of `ControlData` is the chart origin. -/
theorem dist_y_eq {y : RoundSphere n} (hy : dist y infty = 2) (z : RoundSphere n) :
    dist y z = dist (chartV 0) z := by
  have h0 : dist (chartV (n := n) 0) infty = 2 := by
    simpa [chartV] using dist_zero_infty (n := n)
  rw [dist_eq_norm_amb, dist_eq_norm_amb, amb_eq_neg_northPole hy, amb_eq_neg_northPole h0]

end RoundSphere

open RoundSphere

/-! ### Faces of the sup-norm cube -/

section CubeSets

variable {n : ℕ} (r : ℝ)

/-- The face of the cube `‖v‖_∞ ≤ r` with the first `j` coordinates equal to `r`. -/
def cubeFaceV (j : ℕ) : Set (Fin n → ℝ) := {v | ‖v‖ ≤ r ∧ ∀ i : Fin n, (i : ℕ) < j → v i = r}

/-- Its boundary: one of the remaining coordinates is `±r`. -/
def cubeBdryV (j : ℕ) : Set (Fin n → ℝ) :=
  {v | v ∈ cubeFaceV r j ∧ ∃ i : Fin n, j ≤ (i : ℕ) ∧ |v i| = r}

/-- The rest of the boundary of the face `j`: the bottom of coordinate `j`, or a later coordinate
at `±r`. -/
def cubeRestV (j : ℕ) : Set (Fin n → ℝ) :=
  {v | v ∈ cubeFaceV r j ∧ ((∃ i : Fin n, (i : ℕ) = j ∧ v i = -r) ∨
    ∃ i : Fin n, j < (i : ℕ) ∧ |v i| = r)}

/-- An end point of the last edge `Φ₁`: `v_{n-1} = s`. -/
def cubeEndV (s : ℝ) : Set (Fin n → ℝ) :=
  {v | v ∈ cubeFaceV r (n - 1) ∧ ∃ i : Fin n, (i : ℕ) = n - 1 ∧ v i = s}

variable {r}

theorem cubeFaceV_subset (j : ℕ) : cubeFaceV (n := n) r j ⊆ closedBall 0 r :=
  fun _ hv ↦ mem_closedBall_zero_iff.mpr hv.1

theorem isClosed_cubeFaceV (j : ℕ) : IsClosed (cubeFaceV (n := n) r j) := by
  simp only [cubeFaceV, Set.ofPred_and, Set.ofPred_forall]
  exact (isClosed_le continuous_norm continuous_const).inter
    (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply i) continuous_const)

theorem isClosed_abs_eq (i : Fin n) : IsClosed {v : Fin n → ℝ | |v i| = r} :=
  isClosed_eq (continuous_abs.comp (continuous_apply i)) continuous_const

theorem isClosed_cubeBdryV (j : ℕ) : IsClosed (cubeBdryV (n := n) r j) := by
  simp only [cubeBdryV, Set.ofPred_and, Set.ofPred_exists, Set.ofPred_mem_eq]
  exact (isClosed_cubeFaceV j).inter (isClosed_iUnion_of_finite fun i ↦
    isClosed_const.inter (isClosed_abs_eq i))

theorem isClosed_cubeRestV (j : ℕ) : IsClosed (cubeRestV (n := n) r j) := by
  simp only [cubeRestV, Set.ofPred_and, Set.ofPred_or, Set.ofPred_exists, Set.ofPred_mem_eq]
  exact (isClosed_cubeFaceV j).inter ((isClosed_iUnion_of_finite fun i ↦
    isClosed_const.inter (isClosed_eq (continuous_apply i) continuous_const)).union
    (isClosed_iUnion_of_finite fun i ↦ isClosed_const.inter (isClosed_abs_eq i)))

theorem isClosed_cubeEndV (s : ℝ) : IsClosed (cubeEndV (n := n) r s) := by
  simp only [cubeEndV, Set.ofPred_and, Set.ofPred_exists, Set.ofPred_mem_eq]
  exact (isClosed_cubeFaceV _).inter (isClosed_iUnion_of_finite fun i ↦
    isClosed_const.inter (isClosed_eq (continuous_apply i) continuous_const))

/-- A point of sup norm `r > 0` has a coordinate `±r`. -/
theorem exists_abs_eq_of_norm_eq {v : Fin n → ℝ} (hr : 0 < r) (hv : ‖v‖ = r) :
    ∃ i, |v i| = r := by
  by_contra h
  push Not at h
  have : ‖v‖ < r := (pi_norm_lt_iff hr).mpr fun i ↦
    lt_of_le_of_ne (hv ▸ norm_le_pi_norm v i) (by rw [Real.norm_eq_abs]; exact h i)
  exact this.ne hv

end CubeSets

/-! ### The cube flag fixed by the control data -/

namespace ControlData

variable {p : ℕ} (cd : ControlData p)

theorem exists_cubeRadius : ∃ r : ℝ, 0 < r ∧ r ≤ 1 ∧
    ∀ v : Fin cd.n → ℝ, ‖v‖ ≤ r → dist cd.y (chartV v) < cd.R := by
  have hc : Continuous fun v : Fin cd.n → ℝ ↦ dist cd.y (chartV v) :=
    continuous_const.dist continuous_chartV
  have h0 : dist cd.y (chartV 0) = 0 := by rw [dist_y_eq cd.dist_y_infty, dist_self]
  obtain ⟨δ, hδ, h⟩ := Metric.continuousAt_iff.1 hc.continuousAt cd.R (cd.r_pos.trans cd.r_lt_R)
  refine ⟨min (δ / 2) 1, by positivity, min_le_right _ _, fun v hv ↦ ?_⟩
  have := h (x := v) (by
    rw [dist_zero_right]; exact hv.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hδ)))
  rw [h0, Real.dist_eq, sub_zero] at this
  exact (le_abs_self _).trans_lt this

/-- **The radius `r_Q` of the cut cube**, a function of `cd` alone. -/
def cubeRadius : ℝ := Classical.choose cd.exists_cubeRadius

theorem cubeRadius_pos : 0 < cd.cubeRadius := (Classical.choose_spec cd.exists_cubeRadius).1

theorem cubeRadius_le_one : cd.cubeRadius ≤ 1 := (Classical.choose_spec cd.exists_cubeRadius).2.1

theorem dist_lt_of_norm_le {v : Fin cd.n → ℝ} (hv : ‖v‖ ≤ cd.cubeRadius) :
    dist cd.y (chartV v) < cd.R :=
  (Classical.choose_spec cd.exists_cubeRadius).2.2 v hv

/-- The closure of the complement of the open cube. -/
def cubeOut : Set (RoundSphere cd.n) := {z | ∀ v, chartV v = z → cd.cubeRadius ≤ ‖v‖}

theorem isClosed_cubeOut : IsClosed cd.cubeOut := by
  have : cd.cubeOutᶜ = chartV '' ball 0 cd.cubeRadius := by
    ext z
    simp only [cubeOut, Set.mem_compl_iff, Set.mem_ofPred_eq, not_forall, not_le, Set.mem_image,
      mem_ball_zero_iff, exists_prop]
    exact ⟨fun ⟨v, hv, h⟩ ↦ ⟨v, h, hv⟩, fun ⟨v, h, hv⟩ ↦ ⟨v, hv, h⟩⟩
  rw [← isOpen_compl_iff, this]
  exact isOpenMap_chartV _ isOpen_ball

theorem image_inter {S T : Set (Fin cd.n → ℝ)} {z : RoundSphere cd.n} (hS : z ∈ chartV '' S)
    (hT : z ∈ chartV '' T) : ∃ v ∈ S ∩ T, chartV v = z := by
  obtain ⟨v, hv, rfl⟩ := hS
  obtain ⟨w, hw, hwv⟩ := hT
  exact ⟨v, ⟨hv, chartV_injective hwv ▸ hw⟩, rfl⟩

/-- **The cube cut flag** (simplicial-design §2.5), fixed by `cd`. -/
def cubeFlag : LTheory.CutFlag cd.Cp (RoundSphere cd.n) cd.Z₀ (cd.n - 1) where
  A := cd.cubeOut
  B := chartV '' cubeFaceV cd.cubeRadius 0
  Y k := chartV '' cubeBdryV cd.cubeRadius (cd.n - 1 - k)
  a k := chartV '' cubeRestV cd.cubeRadius (cd.n - 2 - k)
  b k := chartV '' cubeFaceV cd.cubeRadius (cd.n - 1 - k)
  P := chartV '' cubeEndV cd.cubeRadius cd.cubeRadius
  Q := chartV '' cubeEndV cd.cubeRadius (-cd.cubeRadius)
  hZ := cd.isClosedInv_dist_ge cd.R
  hA := cd.isClosedInv_of_isClosed cd.isClosed_cubeOut
  hB := cd.isClosedInv_of_isClosed
    (isClosed_image_chartV (isClosed_cubeFaceV _) (cubeFaceV_subset _))
  ha k := cd.isClosedInv_of_isClosed (isClosed_image_chartV (isClosed_cubeRestV _)
    fun _ hv ↦ cubeFaceV_subset _ hv.1)
  hb k := cd.isClosedInv_of_isClosed
    (isClosed_image_chartV (isClosed_cubeFaceV _) (cubeFaceV_subset _))
  hP := cd.isClosedInv_of_isClosed (isClosed_image_chartV (isClosed_cubeEndV _)
    fun _ hv ↦ cubeFaceV_subset _ hv.1)
  hQ := cd.isClosedInv_of_isClosed (isClosed_image_chartV (isClosed_cubeEndV _)
    fun _ hv ↦ cubeFaceV_subset _ hv.1)
  cover := Set.eq_univ_of_forall fun z ↦ by
    rcases eq_infty_or_chartV z with rfl | ⟨v, rfl⟩
    · exact .inl fun v hv ↦ (chartV_ne_infty v hv).elim
    · rcases le_or_gt cd.cubeRadius ‖v‖ with h | h
      · exact .inl fun w hw ↦ chartV_injective hw ▸ h
      · exact .inr ⟨v, ⟨h.le, fun i hi ↦ absurd hi (Nat.not_lt_zero _)⟩, rfl⟩
  ZA z hz v hv := by
    by_contra h
    exact absurd hz (not_le.mpr (hv ▸ cd.dist_lt_of_norm_le (not_le.mp h).le))
  ZB := Set.disjoint_left.mpr fun z hz ⟨v, hv, hvz⟩ ↦
    absurd hz (not_le.mpr (hvz ▸ cd.dist_lt_of_norm_le hv.1))
  top z hz := by
    obtain ⟨v, hv, rfl⟩ := hz.2
    have hn : ‖v‖ = cd.cubeRadius := le_antisymm hv.1 (hz.1 v rfl)
    obtain ⟨i, hi⟩ := exists_abs_eq_of_norm_eq cd.cubeRadius_pos hn
    exact ⟨v, ⟨⟨hv.1, fun i hi ↦ absurd hi (by omega)⟩, i, by omega, hi⟩, rfl⟩
  succ k z hz := by
    obtain ⟨v, ⟨hv, i, hi, hvi⟩, rfl⟩ := hz
    have hj : cd.n - 1 - (k + 1) = cd.n - 2 - k := by omega
    rw [hj] at hv hi
    rcases lt_or_eq_of_le hi with hi' | hi'
    · exact .inl ⟨v, ⟨hv, .inr ⟨i, hi', hvi⟩⟩, rfl⟩
    · rcases abs_eq cd.cubeRadius_pos.le |>.mp hvi with h | h
      · refine .inr ⟨v, ⟨hv.1, fun i' hi'' ↦ ?_⟩, rfl⟩
        rcases lt_or_eq_of_le (show (i' : ℕ) ≤ cd.n - 2 - k by omega) with h' | h'
        · exact hv.2 i' h'
        · rwa [show i' = i from Fin.ext (h'.trans hi')]
      · exact .inl ⟨v, ⟨hv, .inl ⟨i, hi'.symm, h⟩⟩, rfl⟩
  inter k z hz := by
    obtain ⟨v, ⟨hrest, hface⟩, rfl⟩ := cd.image_inter hz.1 hz.2
    refine ⟨v, ⟨hface, ?_⟩, rfl⟩
    rcases hrest.2 with ⟨i, hi, hvi⟩ | ⟨i, hi, hvi⟩
    · by_cases hlt : (i : ℕ) < cd.n - 1 - k
      · have := hface.2 i hlt
        have := cd.cubeRadius_pos
        linarith
      · exact ⟨i, by omega, by rw [hvi, abs_neg, abs_of_pos cd.cubeRadius_pos]⟩
    · exact ⟨i, by omega, hvi⟩
  PY := Set.image_mono fun v ⟨hv, i, hi, hvi⟩ ↦
    ⟨by rwa [Nat.sub_zero], i, by omega, by rw [hvi, abs_of_pos cd.cubeRadius_pos]⟩
  QY := Set.image_mono fun v ⟨hv, i, hi, hvi⟩ ↦
    ⟨by rwa [Nat.sub_zero], i, by omega, by rw [hvi, abs_neg, abs_of_pos cd.cubeRadius_pos]⟩
  YPQ z hz := by
    obtain ⟨v, ⟨hv, i, hi, hvi⟩, rfl⟩ := hz
    rw [Nat.sub_zero] at hv hi
    have hi' : (i : ℕ) = cd.n - 1 := by omega
    rcases abs_eq cd.cubeRadius_pos.le |>.mp hvi with h | h
    · exact .inl ⟨v, ⟨hv, i, hi', h⟩, rfl⟩
    · exact .inr ⟨v, ⟨hv, i, hi', h⟩, rfl⟩
  PQ := Set.disjoint_left.mpr fun z hP hQ ↦ by
    obtain ⟨v, ⟨⟨-, i, hi, hvi⟩, ⟨-, i', hi', hvi'⟩⟩, -⟩ := cd.image_inter hP hQ
    have : i = i' := Fin.ext (hi.trans hi'.symm)
    subst this
    have := cd.cubeRadius_pos
    linarith

end ControlData

/-- **The cube flag choice** (simplicial-design §2.5): `cd ↦ cd.cubeFlag`. -/
def cubeFlagChoice : FlagChoice := fun _ cd ↦ cd.cubeFlag

/-! ### `PinchSignature` from single cut steps -/

open LTheory AsymptoticCategory

variable (𝕃 : LowerLTheory)

/-- The class `[𝔪_id] ∈ L_N(ℬ_{1,Z₀}(Sⁿ))` of the germ of the identity control map (labels
`q ∘ centre`, `Germ.lean`) after the exterior quotient. -/
abbrev germClass {p : ℕ} (cd : ControlData p) : 𝕃.L cd.B1S cd.N :=
  𝕃.cls cd.B1S cd.N (Lconc.map cd.proj (manifoldGerm cd (ContinuousMap.id _)))

/-- **The single cut steps of Lemma 11.2 on the cube flag**: classes `x k ∈ L_{k+4}(𝒜_{Y k}(Sⁿ))`
(intended: `[∂Φ_{k+1} ⊗ CPcell]` with the boundary structure `𝒟(cubeTop)` of `PinchFace`), the
exterior cut of the germ class and each hemisphere cut equal to `±` the next class (Lemma 4.1 with
the A/B relation `cutBdHtpy`, the B-pair being the cube pair `⊗ CPcell` by `PinchFlag`/`PinchFace`,
controlled by `PinchControl`), and `σ_tail` of the positive end point (`pt ⊗ CPcell`) a sign tail
(`σ(CPcell) = 1`, `cpSymPoincare_unit_sign₄_one`). -/
structure CubeCutSteps {p : ℕ} (cd : ControlData p) where
  x : ∀ k : ℕ, 𝕃.L (cd.cubeFlag.C (scalarHom cd.Cp) k) ((k : ℤ) + 4)
  u₀ : ℤˣ
  u : ℕ → ℤˣ
  cut : cd.cubeFlag.cut (scalarHom cd.Cp) 𝕃 (((cd.n - 1 : ℕ) : ℤ) + 4)
      (𝕃.castDeg _ cd.N_eq (germClass 𝕃 cd)) = u₀ • x (cd.n - 1)
  mvCut : ∀ k, cd.cubeFlag.mvCut (scalarHom cd.Cp) 𝕃 k ((k : ℤ) + 4)
      (𝕃.castDeg _ (LowerLTheory.natDeg_succ k 4) (x (k + 1))) = u k • x k
  last : IsSignTail (𝕃.σtail (scalarHom cd.Cp)
      (𝕃.map ((supportKaroubiFiltration (scalarHom cd.Cp) cd.cubeFlag.P).incl ≫
        forgetControl (scalarHom cd.Cp) (RoundSphere cd.n)) 4
        (projSep 𝕃 cd.cubeFlag.hP cd.cubeFlag.hQ cd.cubeFlag.PY cd.cubeFlag.QY cd.cubeFlag.YPQ
          cd.cubeFlag.PQ 4 (𝕃.castDeg _ (by simp) (x 0)))))

/-- **`PinchSignature` from the cut steps** (Lemma 11.2, (11.4)–(11.5)): for the fibre signature
of the cube flag, `σ(Δ_1[𝔪_id])` is `±` the value on the last class. -/
theorem pinchSignature_of_cutSteps
    (h : ∀ ⦃p : ℕ⦄ [Fact p.Prime] (cd : ControlData p), Nonempty (CubeCutSteps 𝕃 cd)) :
    PinchSignature (fibreSignatureOf 𝕃 cubeFlagChoice) manifoldGerm := by
  intro p _ cd
  obtain ⟨S⟩ := h cd
  change IsSignTail (𝕃.σtail (scalarHom cd.Cp) (cd.delta1 𝕃 cd.cubeFlag (germClass 𝕃 cd)))
  simp only [ControlData.delta1, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
  rw [CutFlag.delta_apply, S.cut, Units.smul_def, map_zsmul,
    𝕃.iterDown_eq_of_steps _ 4 _ S.x S.u S.mvCut, Units.smul_def, map_zsmul, map_zsmul, map_zsmul,
    map_zsmul, map_zsmul, map_zsmul, ← Units.smul_def, ← Units.smul_def]
  exact (S.last.units_smul _).units_smul _

end HSFormal

end
end

end _Consolidated_005

-- Source: HSFormal.Cubical.PinchReduction
section _Consolidated_006

@[expose] public section

/-!
# The corrected reduction of `PinchSignature` to cut steps (cubical module C8)

`CubeCutSteps` (`PinchSignature`) asks for the cut equation `mvCut k (x (k+1)) = u k • x k` for
**every** `k : ℕ`.  The cube flag has `m = n - 1` cuts; the step `k = n - 1` lies past the flag:
there `a (n-1) = cubeRestV r 0 ⊆ b (n-1) = cubeFaceV r 0` (the whole cube), so the
Mayer–Vietoris boundary of that degenerate cut factors through `L(𝒜_{a∪b}/𝒜_b) = 0`
(`LowerLTheory.eq_zero_of_forall_U`), `mvCut (n-1) = 0`, all `x k` (`k ≤ n - 1`) vanish, and
the field `last` would assert `IsSignTail 0`.  Hence **`CubeCutSteps 𝕃 cd` is empty**
(`CubeCutSteps.false`) and `pinchSignature_of_cutSteps` is vacuous.

The fix: `CubeCutSteps'` asks for the cut equations only for the `n - 1` cuts of the flag,
`k < n - 1`, which is all that the iterated boundary `Δ_1` uses
(`LowerLTheory.iterDown_eq_of_steps_lt`); `pinchSignature_of_cutSteps'` is the reduction.
Edge cases: `n ≥ 1` (`ControlData.n_pos`); for `n = 1` there are no cuts after the exterior one
(`n - 1 = 0`), `Y 0 = ∂Q = {±r}` and only `cut` and `last` matter.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open CategoryTheory

namespace HSFormal

namespace LTheory.LowerLTheory

variable (𝕃 : LowerLTheory)

/-- **Iterated cuts with the step equations only below `n`.** -/
theorem iterDown_eq_of_steps_lt (C : ℕ → InvCat) (d : ℤ)
    (f : ∀ k : ℕ, 𝕃.L (C (k + 1)) ((k : ℤ) + d + 1) →+ 𝕃.L (C k) ((k : ℤ) + d))
    (x : ∀ k : ℕ, 𝕃.L (C k) ((k : ℤ) + d)) (u : ℕ → ℤˣ) (n : ℕ)
    (hx : ∀ k < n, f k (𝕃.castDeg _ (natDeg_succ k d) (x (k + 1))) = u k • x k) :
    𝕃.iterDown C d f n (x n) =
      (∏ k ∈ Finset.range n, u k) • 𝕃.castDeg (C 0) (by simp) (x 0) := by
  induction n with
  | zero => simp [iterDown]
  | succ n ih =>
    simp only [iterDown, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
    rw [hx n (Nat.lt_succ_self n), Units.smul_def, map_zsmul,
      ih fun k hk ↦ hx k (Nat.lt_succ_of_lt hk), ← Units.smul_def, smul_smul,
      Finset.prod_range_succ, mul_comm]

/-- If every object of `A` lies in `U`, then `L(A/U) = 0`: the identity of `A/U` is the empty
unitary sum (all objects of `A/U` are zero). -/
theorem eq_zero_of_forall_U {A : InvCat} (F : KaroubiFiltration A) (hU : ∀ X, F.U X) {n : ℤ}
    (x : 𝕃.L F.quot n) : x = 0 := by
  have hz : ∀ X : F.quot, (𝟙 X : X ⟶ X) = 0 := fun X ↦
    (F.isZero_proj_obj (hU X.as)).eq_of_src _ _
  have hS : InvCat.IsFinSum (fun i : Empty ↦ i.elim) (𝟙 F.quot) :=
    { inc := fun i ↦ i.elim
      inc_star_self := fun i ↦ i.elim
      inc_star_ne := fun i ↦ i.elim
      total := fun X ↦ by
        rw [Finset.univ_eq_empty, Finset.sum_empty]; exact (hz X).symm }
  have h := 𝕃.map_finSum hS n
  rw [𝕃.map_id, Finset.univ_eq_empty, Finset.sum_empty] at h
  exact DFunLike.congr_fun h x

end LTheory.LowerLTheory

open LTheory AsymptoticCategory

variable (𝕃 : LowerLTheory)

/-- **The single cut steps of Lemma 11.2 on the cube flag** (corrected `CubeCutSteps`): the
equations of the hemisphere cuts only for the `n - 1` cuts `k < n - 1` of the flag. -/
structure CubeCutSteps' {p : ℕ} (cd : ControlData p) where
  x : ∀ k : ℕ, 𝕃.L (cd.cubeFlag.C (scalarHom cd.Cp) k) ((k : ℤ) + 4)
  u₀ : ℤˣ
  u : ℕ → ℤˣ
  cut : cd.cubeFlag.cut (scalarHom cd.Cp) 𝕃 (((cd.n - 1 : ℕ) : ℤ) + 4)
      (𝕃.castDeg _ cd.N_eq (germClass 𝕃 cd)) = u₀ • x (cd.n - 1)
  mvCut : ∀ k < cd.n - 1, cd.cubeFlag.mvCut (scalarHom cd.Cp) 𝕃 k ((k : ℤ) + 4)
      (𝕃.castDeg _ (LowerLTheory.natDeg_succ k 4) (x (k + 1))) = u k • x k
  last : IsSignTail (𝕃.σtail (scalarHom cd.Cp)
      (𝕃.map ((supportKaroubiFiltration (scalarHom cd.Cp) cd.cubeFlag.P).incl ≫
        forgetControl (scalarHom cd.Cp) (RoundSphere cd.n)) 4
        (projSep 𝕃 cd.cubeFlag.hP cd.cubeFlag.hQ cd.cubeFlag.PY cd.cubeFlag.QY cd.cubeFlag.YPQ
          cd.cubeFlag.PQ 4 (𝕃.castDeg _ (by simp) (x 0)))))

/-- **`PinchSignature` from the corrected cut steps** (Lemma 11.2, (11.4)–(11.5)). -/
theorem pinchSignature_of_cutSteps'
    (h : ∀ ⦃p : ℕ⦄ [Fact p.Prime] (cd : ControlData p), Nonempty (CubeCutSteps' 𝕃 cd)) :
    PinchSignature (fibreSignatureOf 𝕃 cubeFlagChoice) manifoldGerm := by
  intro p _ cd
  obtain ⟨S⟩ := h cd
  change IsSignTail (𝕃.σtail (scalarHom cd.Cp) (cd.delta1 𝕃 cd.cubeFlag (germClass 𝕃 cd)))
  simp only [ControlData.delta1, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
  rw [CutFlag.delta_apply, S.cut, Units.smul_def, map_zsmul,
    𝕃.iterDown_eq_of_steps_lt _ 4 _ S.x S.u _ S.mvCut, Units.smul_def, map_zsmul, map_zsmul,
    map_zsmul, map_zsmul, map_zsmul, map_zsmul, ← Units.smul_def, ← Units.smul_def]
  exact (S.last.units_smul _).units_smul _

namespace ControlData

variable {p : ℕ} (cd : ControlData p)

/-- The step `k = n - 1` of `CubeCutSteps` is past the flag: `a ⊆ b` there. -/
theorem cubeFlag_a_subset_b : cd.cubeFlag.a (cd.n - 1) ⊆ cd.cubeFlag.b (cd.n - 1) := by
  intro z hz
  obtain ⟨v, hv, rfl⟩ := hz
  refine ⟨v, ?_, rfl⟩
  have h1 : cd.n - 2 - (cd.n - 1) = 0 := by omega
  have h2 : cd.n - 1 - (cd.n - 1) = 0 := by omega
  simp only [h1, h2] at hv ⊢
  exact hv.1

/-- The degenerate cut past the flag is zero. -/
theorem cubeFlag_mvCut_last (d : ℤ) (y : 𝕃.L (cd.cubeFlag.C (scalarHom cd.Cp) (cd.n - 1 + 1))
    (d + 1)) : cd.cubeFlag.mvCut (scalarHom cd.Cp) 𝕃 (cd.n - 1) d y = 0 := by
  rw [CutFlag.mvCut_apply]
  simp only [mvBdry41, LowerLTheory.mvBdryOf, MVNilpotence.mvBdry_apply]
  rw [𝕃.eq_zero_of_forall_U _ (fun X ↦ ?_) (𝕃.map _ _ _), map_zero, map_zero, map_zero]
  have h : X.obj.as.IsSupported (cd.cubeFlag.a (cd.n - 1) ∪ cd.cubeFlag.b (cd.n - 1)) := X.2
  exact AsymptoticObject.IsSupported.mono (Set.union_subset cd.cubeFlag_a_subset_b le_rfl) h

end ControlData

theorem units_smul_eq_zero {M : Type*} [AddCommGroup M] {u : ℤˣ} {x : M} (h : u • x = 0) :
    x = 0 := by
  have := congrArg (u⁻¹ • ·) h
  simpa [smul_smul] using this

/-- **`CubeCutSteps` is empty**: the step equation past the flag (`k = n - 1`) forces all
classes to vanish, and `IsSignTail 0` is false. -/
theorem CubeCutSteps.false {p : ℕ} {cd : ControlData p} (S : CubeCutSteps 𝕃 cd) : False := by
  have hx : ∀ j ≤ cd.n - 1, S.x (cd.n - 1 - j) = 0 := by
    intro j
    induction j with
    | zero =>
      intro _
      have h := S.mvCut (cd.n - 1)
      rw [cd.cubeFlag_mvCut_last 𝕃] at h
      exact units_smul_eq_zero h.symm
    | succ j ih =>
      intro hj
      have h := S.mvCut (cd.n - 1 - (j + 1))
      have e : cd.n - 1 - (j + 1) + 1 = cd.n - 1 - j := by omega
      have h' : S.x (cd.n - 1 - (j + 1) + 1) = 0 := by
        rw [e]; exact ih (by omega)
      rw [h', map_zero, map_zero] at h
      exact units_smul_eq_zero h.symm
  have h0 := hx (cd.n - 1) le_rfl
  rw [Nat.sub_self] at h0
  have h := S.last
  rw [h0, map_zero, map_zero, map_zero, map_zero] at h
  have h' : IsSignTail ((fun _ ↦ (0 : ℤ) : ℕ → ℤ) : Tail) := h
  rw [isSignTail_coe] at h'
  obtain ⟨i, hi⟩ := h'.exists
  exact not_isUnit_zero hi

end HSFormal

end
end

end _Consolidated_006

-- Source: HSFormal.Cubical.CubeGeom
section _Consolidated_007

@[expose] public section

/-!
# The box of the cube cut and the labels of its faces (cubical module C8, geometry)

For the mesh `η = 16/M` of the torus `(ℝ/16ℤ)ⁿ` (`M = germMesh i = i + 2`) and the radius
`r = r_Q ∈ (0, 1]` of the cut cube `Q = [-r, r]ⁿ` (chart coordinates), the box of the cut is
`∏ [a, a + m + 1]` with `a = -s`, `s = ⌈r/η⌉`, `m + 1 = min (2s) (M - 1)` (`= 2s` for `M ≥ 3`):
its chart coordinates run from `-sη` to `(m + 1 - s)η`, within `η` of `±r`.

* `CubeGeom.ivVal`: the chart coordinate of a cell of the box side `I_{m+1}` (vertex `v ↦ (v-s)η`,
  edge `e ↦ (e + ½ - s)η`).
* `CubeGeom.cubeCoords n j x`: the chart point of a cell `x` of the `j`-dimensional top face of the
  box (the first `n - j` coordinates at the top vertex, the remaining ones those of `x`), and
  `CubeGeom.cubeLabel = chartV ∘ cubeCoords`: the labels of the face complexes `∂I^j ⊗ CPcell` of
  the cut flag.
* `CubeGeom.clampV`: the coordinatewise projection onto `[-r, r]`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical.BasedComplex.CubeGeom

open Filter Metric Topology HSFormal.RoundSphere
open scoped ENNReal

variable (r : ℝ) (M : ℕ)

/-- `s = ⌈r/η⌉`, the half side of the box in mesh steps. -/
def sSteps : ℕ := ⌈r / mesh 16 M⌉₊

/-- `m` with `m + 1 = min (2s) (M - 1)` the number of edges of a side of the box. -/
def mBox : ℕ := min (2 * sSteps r M) (M - 1) - 1

variable {r M}

theorem one_le_sSteps (hr : 0 < r) (hM : M ≠ 0) : 1 ≤ sSteps r M := by
  have : 0 < mesh 16 M := by
    have : NeZero M := ⟨hM⟩
    exact mesh_pos 16 M
  exact Nat.one_le_iff_ne_zero.mpr fun h ↦ by
    rw [sSteps, Nat.ceil_eq_zero] at h
    exact absurd h (not_le.mpr (div_pos hr this))

theorem mBox_succ (hr : 0 < r) (hM : 2 ≤ M) :
    mBox r M + 1 = min (2 * sSteps r M) (M - 1) := by
  have := one_le_sSteps hr (by omega : M ≠ 0)
  unfold mBox
  omega

theorem mBox_lt (hr : 0 < r) (hM : 2 ≤ M) : mBox r M + 1 < M := by
  rw [mBox_succ hr hM]; omega

variable (r M)

/-- The chart coordinate of a cell of a side `I_{m+1}` of the box. -/
def ivVal : (interval (mBox r M + 1)).X → ℝ
  | .inl v => ((v : ℝ) - sSteps r M) * mesh 16 M
  | .inr e => ((e : ℝ) + 1 / 2 - sSteps r M) * mesh 16 M

/-- The chart point of a cell of the `j`-dimensional top face of the box in `ℝⁿ`: the first
`n - j` coordinates at the top vertex, the others those of the cell. -/
def cubeCoords (n j : ℕ) (x : (cube (mBox r M + 1) j).X) : Fin n → ℝ := fun t ↦
  if h : n - j ≤ t.val then ivVal r M (coord j x ⟨t.val - (n - j), by have := t.isLt; omega⟩)
  else ivVal r M (.inl (Fin.last _))

/-- The torus point `(ℝ/16ℤ)ⁿ` of a cell of the `j`-dimensional top face of the box. -/
def facePt (n j : ℕ) (x : (cube (mBox r M + 1) j).X) : Fin n → AddCircle (16 : ℝ) :=
  fun t ↦ (cubeCoords r M n j x t : AddCircle (16 : ℝ))

/-- The label of a cell of the `j`-dimensional top face of the box: the germ collapse of its
torus point (the chart point `chartV (cubeCoords …)` for fine meshes, `cubeLabel_eq_chartV`). -/
def cubeLabel (n j : ℕ) (x : (cube (mBox r M + 1) j).X) : RoundSphere n :=
  germCollapse n (facePt r M n j x)

/-- The coordinatewise projection onto `[-r, r]`. -/
def clampV {n : ℕ} (w : Fin n → ℝ) : Fin n → ℝ := fun t ↦ max (-r) (min r (w t))

/-- The first vertex `a = -s` of a side of the box. -/
def aBox [NeZero M] : Fin M := -(Fin.ofNat M (sSteps r M))

variable {r M}

/-! ### Helper lemmas for the geometry of the cut -/

theorem prodLabel_eq_coord {E : Type*} : (n : ℕ) → {C : Fin n → BasedComplex} →
    (a : ∀ i, (C i).X → E) → (σ : (prodComplex n C).X) → (k : Fin n) →
    prodLabel n a σ k = a k (coord n σ k)
  | 0, _, _, _, k => k.elim0
  | n + 1, _, a, σ, k => by
    induction k using Fin.cases with
    | zero => rfl
    | succ k => exact prodLabel_eq_coord n (fun i ↦ a i.succ) σ.2 k

theorem fin_val_add_modEq {N : ℕ} (x y : Fin N) :
    (((x + y : Fin N) : ℕ) : ℤ) ≡ (x : ℤ) + (y : ℤ) [ZMOD N] := by
  rw [Fin.val_add]; push_cast; exact Int.mod_modEq _ _

theorem val_modEq_aBox [NeZero M] (u : Fin M) :
    ((u : ℕ) : ℤ) ≡ (((u - aBox r M : Fin M) : ℕ) : ℤ) - sSteps r M [ZMOD M] := by
  have h1 := fin_val_add_modEq (u - aBox r M) (aBox r M)
  rw [sub_add_cancel] at h1
  have h0 : aBox r M + Fin.ofNat M (sSteps r M) = 0 := neg_add_cancel _
  have h2 := fin_val_add_modEq (aBox r M) (Fin.ofNat M (sSteps r M))
  rw [h0, Fin.val_ofNat] at h2
  have h3 : (((sSteps r M % M : ℕ) : ℤ)) + M * ((sSteps r M / M : ℕ) : ℤ) = sSteps r M := by
    exact_mod_cast Nat.mod_add_div (sSteps r M) M
  rw [Int.modEq_iff_dvd] at h1 h2 ⊢
  obtain ⟨k1, hk1⟩ := h1
  obtain ⟨k2, hk2⟩ := h2
  refine ⟨k1 - k2 - ((sSteps r M / M : ℕ) : ℤ), ?_⟩
  simp only [Fin.val_zero, Nat.cast_zero, sub_zero] at hk2
  linear_combination hk1 - hk2 + h3

theorem coe_add_mul_period (z : ℝ) (k : ℤ) :
    (((z + k * 16 : ℝ)) : AddCircle (16 : ℝ)) = (z : AddCircle (16 : ℝ)) := by
  have : (((k * 16 : ℝ)) : AddCircle (16 : ℝ)) = 0 :=
    (AddCircle.coe_eq_zero_iff (16 : ℝ)).mpr ⟨k, by simp [zsmul_eq_mul]⟩
  rw [AddCircle.coe_add, this, add_zero]

theorem coe_center_eq [NeZero M] (u : Fin M) (c : ℝ) :
    ((mesh 16 M * ((u : ℝ) + c) : ℝ) : AddCircle (16 : ℝ)) =
      (((((u - aBox r M : Fin M) : ℕ) : ℝ) - sSteps r M + c) * mesh 16 M : ℝ) := by
  obtain ⟨k, hk⟩ := (val_modEq_aBox (r := r) u).dvd
  have hk' : ((((u - aBox r M : Fin M) : ℕ) : ℝ) - sSteps r M - (u : ℝ)) = M * k := by
    exact_mod_cast hk
  have hmM := mesh_mul 16 M
  have : (((((u - aBox r M : Fin M) : ℕ) : ℝ) - sSteps r M + c) * mesh 16 M) =
      mesh 16 M * ((u : ℝ) + c) + k * 16 := by
    linear_combination (mesh 16 M) * hk' + (k : ℝ) * hmM
  rw [this, coe_add_mul_period]

theorem norm_coe_of_abs_le {t : ℝ} (h : |t| ≤ 8) : ‖(t : AddCircle (16 : ℝ))‖ = |t| :=
  (AddCircle.norm_coe_eq_abs_iff 16 (by norm_num)).mpr (by norm_num; linarith)

theorem le_norm_coe {a t : ℝ} (ha : 0 ≤ a) (h1 : a ≤ t) (h2 : t ≤ 16 - a) :
    a ≤ ‖(t : AddCircle (16 : ℝ))‖ := by
  rcases le_total t 8 with h | h
  · rw [norm_coe_of_abs_le (by rw [abs_le]; constructor <;> linarith), abs_of_nonneg (by linarith)]
    exact h1
  · have : ((t : ℝ) : AddCircle (16 : ℝ)) = ((t - 16 : ℝ) : AddCircle (16 : ℝ)) := by
      rw [← AddCircle.coe_add_period (16 : ℝ) (t - 16), sub_add_cancel]
    rw [this, norm_coe_of_abs_le (by rw [abs_le]; constructor <;> linarith),
      abs_of_nonpos (by linarith)]
    linarith

theorem liftHalf_coe {t : ℝ} (h1 : -8 ≤ t) (h2 : t < 8) :
    liftHalf 16 (t : AddCircle (16 : ℝ)) = t := by
  unfold liftHalf
  rw [AddCircle.equivIco_coe_eq (show t ∈ Set.Ico (-((16 : ℝ) / 2)) (-(16 / 2) + 16) by
    constructor <;> linarith)]

/-- For fine meshes (`M ≥ 32`) the box side is `2s` and `sη ∈ [r, r + η)`. -/
theorem eventually_good (hr : 0 < r) (hr1 : r ≤ 1) :
    ∀ᶠ i in atTop, mBox r (germMesh i) + 1 = 2 * sSteps r (germMesh i) ∧
      r ≤ sSteps r (germMesh i) * mesh 16 (germMesh i) ∧
      sSteps r (germMesh i) * mesh 16 (germMesh i) < r + mesh 16 (germMesh i) ∧
      0 < mesh 16 (germMesh i) ∧ mesh 16 (germMesh i) ≤ 1 / 2 := by
  filter_upwards [eventually_ge_atTop 30] with i hi
  have hM' : 32 ≤ germMesh i := by rw [germMesh]; omega
  have hM : (32 : ℝ) ≤ germMesh i := by exact_mod_cast hM'
  have hη : mesh 16 (germMesh i) = 16 / germMesh i := rfl
  have hηpos : 0 < mesh 16 (germMesh i) := mesh_pos 16 _
  have hηle : mesh 16 (germMesh i) ≤ 1 / 2 := by
    rw [hη, div_le_iff₀ (by linarith)]; linarith
  have hrη : 0 ≤ r / mesh 16 (germMesh i) := (div_pos hr hηpos).le
  have hs1 : r / mesh 16 (germMesh i) ≤ sSteps r (germMesh i) := Nat.le_ceil _
  have hs2 : (sSteps r (germMesh i) : ℝ) < r / mesh 16 (germMesh i) + 1 := Nat.ceil_lt_add_one hrη
  have hsη1 : r ≤ sSteps r (germMesh i) * mesh 16 (germMesh i) := by
    rwa [div_le_iff₀ hηpos] at hs1
  have hsη2 : (sSteps r (germMesh i) : ℝ) * mesh 16 (germMesh i) < r + mesh 16 (germMesh i) := by
    have := mul_lt_mul_of_pos_right hs2 hηpos
    rwa [add_mul, div_mul_cancel₀ _ hηpos.ne', one_mul] at this
  have hrM : r / mesh 16 (germMesh i) = r * germMesh i / 16 := by
    rw [hη]; field_simp
  have h2s : 2 * sSteps r (germMesh i) + 1 < germMesh i := by
    have : (2 * sSteps r (germMesh i) + 1 : ℝ) < germMesh i := by
      rw [hrM] at hs2
      have : r * germMesh i ≤ germMesh i := by nlinarith
      linarith
    exact_mod_cast this
  refine ⟨?_, hsη1, hsη2, hηpos, hηle⟩
  rw [mBox_succ hr (by omega)]
  omega

theorem cubeCoords_of_lt {n j : ℕ} (x : (cube (mBox r M + 1) j).X) (t : Fin n)
    (h : (t : ℕ) < n - j) : cubeCoords r M n j x t = ivVal r M (.inl (Fin.last _)) := by
  unfold cubeCoords; rw [dite_eq_right (by omega)]

theorem cubeCoords_of_eq {n j : ℕ} (x : (cube (mBox r M + 1) j).X) (t : Fin n) (u : Fin j)
    (h : (t : ℕ) = u + (n - j)) : cubeCoords r M n j x t = ivVal r M (coord j x u) := by
  unfold cubeCoords; rw [dite_eq_left (by omega)]
  congr 2
  exact Fin.ext (by simp only; omega)

theorem ivVal_last (hm : mBox r M + 1 = 2 * sSteps r M) :
    ivVal r M (.inl (Fin.last _)) = sSteps r M * mesh 16 M := by
  have : ((mBox r M + 1 : ℕ) : ℝ) = 2 * sSteps r M := by exact_mod_cast hm
  show (((Fin.last (mBox r M + 1) : ℕ) : ℝ) - _) * _ = _
  rw [Fin.val_last, this]; ring

theorem ivVal_zero : ivVal r M (.inl 0) = -(sSteps r M * mesh 16 M) := by
  show ((((0 : Fin _) : ℕ) : ℝ) - _) * _ = _
  simp

theorem abs_ivVal_le (hm : mBox r M + 1 ≤ 2 * sSteps r M) (hη : 0 < mesh 16 M)
    (y : (interval (mBox r M + 1)).X) : |ivVal r M y| ≤ sSteps r M * mesh 16 M := by
  rcases y with v | e
  · have hv : (v : ℕ) ≤ 2 * sSteps r M := by have := v.isLt; omega
    have hv' : ((v : ℕ) : ℝ) ≤ 2 * sSteps r M := by exact_mod_cast hv
    show |(((v : ℕ) : ℝ) - sSteps r M) * mesh 16 M| ≤ _
    rw [abs_mul, abs_of_pos hη]
    refine mul_le_mul_of_nonneg_right ?_ hη.le
    rw [abs_le]; constructor <;> linarith [(Nat.cast_nonneg (v : ℕ) : (0 : ℝ) ≤ _)]
  · have he : (e : ℕ) + 1 ≤ 2 * sSteps r M := by have := e.isLt; omega
    have he' : ((e : ℕ) : ℝ) + 1 ≤ 2 * sSteps r M := by exact_mod_cast he
    show |(((e : ℕ) : ℝ) + 1 / 2 - sSteps r M) * mesh 16 M| ≤ _
    rw [abs_mul, abs_of_pos hη]
    refine mul_le_mul_of_nonneg_right ?_ hη.le
    rw [abs_le]; constructor <;> linarith [(Nat.cast_nonneg (e : ℕ) : (0 : ℝ) ≤ _)]

theorem abs_cubeCoords_le (hm : mBox r M + 1 ≤ 2 * sSteps r M) (hη : 0 < mesh 16 M) {n j : ℕ}
    (x : (cube (mBox r M + 1) j).X) (t : Fin n) :
    |cubeCoords r M n j x t| ≤ sSteps r M * mesh 16 M := by
  unfold cubeCoords; split_ifs <;> exact abs_ivVal_le hm hη _

theorem clampV_apply {n : ℕ} (w : Fin n → ℝ) (t : Fin n) :
    clampV r w t = max (-r) (min r (w t)) := rfl

theorem clamp_eq_of_le {a : ℝ} (hr : 0 ≤ r) (h : r ≤ a) : max (-r) (min r a) = r := by
  rw [min_eq_left h, max_eq_right (by linarith)]

theorem clamp_eq_of_le_neg {a : ℝ} (hr : 0 ≤ r) (h : a ≤ -r) : max (-r) (min r a) = -r := by
  rw [min_eq_right (by linarith), max_eq_left h]

theorem abs_clamp_le (hr : 0 ≤ r) (a : ℝ) : |max (-r) (min r a)| ≤ r := by
  rw [abs_le]
  exact ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩

theorem norm_clampV_le (hr : 0 ≤ r) {n : ℕ} (w : Fin n → ℝ) : ‖clampV r w‖ ≤ r :=
  (pi_norm_le_iff_of_nonneg hr).mpr fun t ↦ by
    rw [Real.norm_eq_abs, clampV_apply]; exact abs_clamp_le hr _

theorem abs_sub_clamp_le {a η : ℝ} (hr : 0 ≤ r) (hη : 0 ≤ η) (h : |a| ≤ r + η) :
    |a - max (-r) (min r a)| ≤ η := by
  rw [abs_le] at h ⊢
  rcases le_total a r with h1 | h1
  · rw [min_eq_right h1]
    rcases le_total (-r) a with h2 | h2
    · rw [max_eq_right h2]; constructor <;> linarith
    · rw [max_eq_left h2]; constructor <;> linarith
  · rw [min_eq_left h1, max_eq_right (by linarith)]; constructor <;> linarith

/-- (G5) for a fixed fine mesh. -/
theorem clampV_mem_face_of (hr : 0 < r) (hm : mBox r M + 1 = 2 * sSteps r M)
    (hs : r ≤ sSteps r M * mesh 16 M) {n j : ℕ} (x : (cube (mBox r M + 1) j).X) :
    clampV r (cubeCoords r M n j x) ∈ cubeFaceV r (n - j) :=
  ⟨norm_clampV_le hr.le _, fun t ht ↦ by
    rw [clampV_apply, cubeCoords_of_lt x t ht, ivVal_last hm]; exact clamp_eq_of_le hr.le hs⟩

theorem clamp_ivVal_end (hr : 0 < r) (hm : mBox r M + 1 = 2 * sSteps r M)
    (hs : r ≤ sSteps r M * mesh 16 M) {y : (interval (mBox r M + 1)).X}
    (hy : interval.IsVEnd _ y) : |max (-r) (min r (ivVal r M y))| = r := by
  rcases hy with rfl | rfl
  · rw [ivVal_zero, clamp_eq_of_le_neg hr.le (by linarith), abs_neg, abs_of_pos hr]
  · rw [ivVal_last hm, clamp_eq_of_le hr.le hs, abs_of_pos hr]

theorem cubeCoords_topEmb {n j : ℕ} (hj : j + 1 ≤ n) (x : (cube (mBox r M + 1) j).X) :
    cubeCoords r M n (j + 1) ((cube.topEmb (mBox r M + 1)).toFun x) = cubeCoords r M n j x := by
  funext t
  have ht := t.isLt
  by_cases h1 : n - j ≤ (t : ℕ)
  · have hu : (t : ℕ) - (n - j) < j := by omega
    rw [cubeCoords_of_eq _ t (⟨t - (n - j), hu⟩ : Fin j).succ (by simp only [Fin.val_succ]; omega),
      cubeCoords_of_eq x t ⟨t - (n - j), hu⟩ (by simp only; omega)]
    rfl
  · rw [cubeCoords_of_lt x t (by omega)]
    by_cases h2 : (t : ℕ) < n - (j + 1)
    · rw [cubeCoords_of_lt _ t h2]
    · rw [cubeCoords_of_eq _ t 0 (by simp only [Fin.val_zero]; omega)]; rfl

/-- (G3) for a fixed fine mesh. -/
theorem le_norm_of_offBox [NeZero M] (hm : mBox r M + 1 = 2 * sSteps r M)
    (hs : r ≤ sSteps r M * mesh 16 M) (hs8 : sSteps r M * mesh 16 M ≤ 8) (hη : 0 < mesh 16 M)
    {n : ℕ} (σ : (torus M n).X)
    (hσ : torus.OffBox M n (fun _ ↦ aBox r M) (fun _ ↦ mBox r M + 1) σ) (v : Fin n → ℝ)
    (hv : chartV v = germCollapse n (torus.center 16 M n σ)) : r ≤ ‖v‖ := by
  have hMη := mesh_mul 16 M
  obtain ⟨t, ht⟩ := hσ
  have hsη0 : 0 ≤ (sSteps r M : ℝ) * mesh 16 M := by positivity
  have key : sSteps r M * mesh 16 M ≤ ‖torus.center 16 M n σ t‖ := by
    rw [torus.center, prodLabel_eq_coord]
    generalize coord n σ t = y at ht ⊢
    rcases y with u | e
    · change ((u - aBox r M : Fin M) : ℕ) = 0 ∨ mBox r M + 1 ≤ ((u - aBox r M : Fin M) : ℕ) at ht
      have hc := coe_center_eq (r := r) u 0
      rw [add_zero, add_zero] at hc
      show _ ≤ ‖((mesh 16 M * (u : ℝ) : ℝ) : AddCircle (16 : ℝ))‖
      rw [hc]
      have hk := (u - aBox r M).isLt
      rcases ht with h | h
      · have habs : |-((sSteps r M : ℝ) * mesh 16 M)| = sSteps r M * mesh 16 M := by
          rw [abs_neg, abs_of_nonneg hsη0]
        rw [h, Nat.cast_zero, zero_sub, neg_mul, norm_coe_of_abs_le (by rw [habs]; exact hs8), habs]
      · have h1 : (2 * sSteps r M : ℝ) ≤ ((u - aBox r M : Fin M) : ℕ) := by exact_mod_cast hm ▸ h
        have h2 : (((u - aBox r M : Fin M) : ℕ) : ℝ) + 1 ≤ M := by exact_mod_cast hk
        apply le_norm_coe hsη0
        · nlinarith
        · nlinarith
    · change mBox r M + 1 ≤ ((e - aBox r M : Fin M) : ℕ) at ht
      have hc := coe_center_eq (r := r) e (1 / 2)
      show _ ≤ ‖((mesh 16 M * ((e : ℝ) + 1 / 2) : ℝ) : AddCircle (16 : ℝ))‖
      rw [hc]
      have hk := (e - aBox r M).isLt
      have h1 : (2 * sSteps r M : ℝ) ≤ ((e - aBox r M : Fin M) : ℕ) := by exact_mod_cast hm ▸ ht
      have h2 : (((e - aBox r M : Fin M) : ℕ) : ℝ) + 1 ≤ M := by exact_mod_cast hk
      apply le_norm_coe hsη0
      · nlinarith
      · nlinarith
  calc r ≤ sSteps r M * mesh 16 M := hs
    _ ≤ ‖torus.center 16 M n σ t‖ := key
    _ ≤ ‖torus.center 16 M n σ‖ := norm_le_pi_norm _ t
    _ ≤ ‖v‖ := by simpa using norm_le_of_germCollapse_eq (w := WithLp.toLp 2 v) hv.symm

/-- (G2') for a fixed fine mesh. -/
theorem cubeLabel_eq_chartV_of (hm : mBox r M + 1 ≤ 2 * sSteps r M) (hη : 0 < mesh 16 M)
    (hs : sSteps r M * mesh 16 M ≤ 2) {n j : ℕ} (x : (cube (mBox r M + 1) j).X) :
    cubeLabel r M n j x = chartV (cubeCoords r M n j x) := by
  have hc : ∀ t, |cubeCoords r M n j x t| ≤ 2 := fun t ↦ (abs_cubeCoords_le hm hη x t).trans hs
  have hl : liftVec 16 (facePt r M n j x) = WithLp.toLp 2 (cubeCoords r M n j x) := by
    unfold liftVec facePt
    congr 1
    funext t
    have := abs_le.mp (hc t)
    exact liftHalf_coe (by linarith) (by linarith)
  unfold cubeLabel
  rw [germCollapse_of_norm_le, hl]
  · rfl
  · refine (pi_norm_le_iff_of_nonneg (by norm_num)).mpr fun t ↦ ?_
    unfold facePt
    rw [norm_coe_of_abs_le (by linarith [hc t])]
    linarith [hc t]

/-! ### Statements of the geometry of the cut (to be proved) -/

/-- **(G1)** Labels are compatible with the top-face embedding. -/
theorem cubeLabel_topEmb {n j : ℕ} (hj : j + 1 ≤ n) (x : (cube (mBox r M + 1) j).X) :
    cubeLabel r M n (j + 1) ((cube.topEmb (mBox r M + 1)).toFun x) = cubeLabel r M n j x := by
  unfold cubeLabel facePt
  rw [cubeCoords_topEmb hj]

/-- **(G2)** The torus centres of the box cells are the face points: the arc labels are the
chart coordinates mod `16` (`a = -s`, `M η = 16`). -/
theorem prodLabel_arcLabel_eq (hr : 0 < r) (hM : 2 ≤ M) [NeZero M] {n j : ℕ} (hj : j ≤ n)
    (x : (cube (mBox r M + 1) j).X) (t : Fin j) :
    prodLabel j (fun _ ↦ interval.arcLabel 16 M (mBox r M) (mBox_lt hr hM) (aBox r M)) x t =
      facePt r M n j x ⟨t + (n - j), by omega⟩ := by
  rw [prodLabel_eq_coord]
  unfold facePt
  rw [cubeCoords_of_eq x _ t rfl]
  generalize coord j x t = y
  rcases y with v | e
  · have hc := coe_center_eq (r := r) (aBox r M + Fin.castLE (mBox_lt hr hM) v) 0
    rw [add_sub_cancel_left, add_zero, add_zero, Fin.val_castLE] at hc
    exact hc
  · have hc := coe_center_eq (r := r) (aBox r M + Fin.castLE (mBox_lt hr hM).le e) (1 / 2)
    rw [add_sub_cancel_left, Fin.val_castLE] at hc
    refine hc.trans ?_
    show _ = (((((e : ℕ) : ℝ) + 1 / 2 - sSteps r M) * mesh 16 M : ℝ) : AddCircle (16 : ℝ))
    congr 2; ring

/-- **(G2')** For fine meshes the face labels are the chart points of the face coordinates (the
box lies in the cube `‖·‖_∞ ≤ 4` on which `germCollapse` is the chart lift). -/
theorem cubeLabel_eq_chartV (hr : 0 < r) (hr1 : r ≤ 1) (n j : ℕ) :
    ∀ᶠ i in atTop, ∀ x : (cube (mBox r (germMesh i) + 1) j).X,
      cubeLabel r (germMesh i) n j x = chartV (cubeCoords r (germMesh i) n j x) := by
  filter_upwards [eventually_good hr hr1] with i ⟨hm, _, hs2, hη, hη2⟩ x
  exact cubeLabel_eq_chartV_of hm.le hη (by linarith) x

/-- **(G3)** The cells off the open box are labelled outside the open cube `‖v‖_∞ < r`. -/
theorem germCollapse_center_offBox (hr : 0 < r) (hr1 : r ≤ 1) (n : ℕ) :
    ∀ᶠ i in atTop, ∀ σ : (torus (germMesh i) n).X,
      torus.OffBox (germMesh i) n (fun _ ↦ aBox r (germMesh i)) (fun _ ↦ mBox r (germMesh i) + 1)
        σ → ∀ v, chartV v = germCollapse n (torus.center 16 (germMesh i) n σ) → r ≤ ‖v‖ := by
  filter_upwards [eventually_good hr hr1] with i ⟨hm, hs1, hs2, hη, hη2⟩ σ hσ v hv
  exact le_norm_of_offBox hm hs1 (by linarith) hη σ hσ v hv

/-- **(G4)** Face labels approach a set `T` of chart points when the clamped coordinates of the
cells lie in `T` (the coordinates are within one mesh of their clamps, and `chartV` is uniformly
continuous on bounded sets). -/
theorem tendsto_cubeLabel (hr : 0 < r) (hr1 : r ≤ 1) (n j : ℕ)
    (P : ∀ i, (cube (mBox r (germMesh i) + 1) j).X → Prop) (T : Set (Fin n → ℝ))
    (hT : ∀ᶠ i in atTop, ∀ x, P i x → clampV r (cubeCoords r (germMesh i) n j x) ∈ T) :
    Tendsto (fun i ↦ ⨆ (x) (_ : P i x), infEDist (cubeLabel r (germMesh i) n j x) (chartV '' T))
      atTop (𝓝 0) := by
  have hK : IsCompact (closedBall (0 : Fin n → ℝ) 2) := isCompact_closedBall 0 2
  have hU := EMetric.uniformContinuousOn_iff.mp
    (hK.uniformContinuousOn_of_continuous continuous_chartV.continuousOn)
  rw [ENNReal.tendsto_nhds_zero]
  intro ε hε
  obtain ⟨δ, hδ, hU⟩ := hU ε hε
  have hηδ := (tendsto_ofReal_mesh 16 tendsto_germMesh).eventually_lt_const hδ
  filter_upwards [hT, eventually_good hr hr1, hηδ] with i hTi ⟨hm, hs1, hs2, hη, hη2⟩ hηi
  refine iSup₂_le fun x hx ↦ ?_
  rw [cubeLabel_eq_chartV_of hm.le hη (by linarith) x]
  have hc := abs_cubeCoords_le (n := n) hm.le hη x
  refine (infEDist_le_edist_of_mem (Set.mem_image_of_mem chartV (hTi x hx))).trans
    (hU ?_ ?_ ?_).le
  · rw [mem_closedBall_zero_iff]
    refine (pi_norm_le_iff_of_nonneg (by norm_num)).mpr fun t ↦ ?_
    rw [Real.norm_eq_abs]; linarith [hc t]
  · rw [mem_closedBall_zero_iff]; linarith [norm_clampV_le hr.le (cubeCoords r (germMesh i) n j x)]
  · refine lt_of_le_of_lt ?_ hηi
    rw [edist_dist]
    refine ENNReal.ofReal_le_ofReal ((dist_pi_le_iff hη.le).mpr fun t ↦ ?_)
    rw [Real.dist_eq, clampV_apply]
    exact abs_sub_clamp_le hr.le hη.le ((hc t).trans hs2.le)

/-- **(G5)** Clamped face coordinates lie on the face `Φ_j` (first `n - j` coordinates `= r`). -/
theorem clampV_mem_face (hr : 0 < r) (hr1 : r ≤ 1) {n j : ℕ} (_hj : j ≤ n) :
    ∀ᶠ i in atTop, ∀ x : (cube (mBox r (germMesh i) + 1) j).X,
      clampV r (cubeCoords r (germMesh i) n j x) ∈ cubeFaceV r (n - j) := by
  filter_upwards [eventually_good hr hr1] with i ⟨hm, hs1, _⟩ x
  exact clampV_mem_face_of hr hm hs1 x

/-- **(G6)** Boundary cells of the face clamp into its boundary `∂Φ_j`. -/
theorem clampV_mem_bdry (hr : 0 < r) (hr1 : r ≤ 1) {n j : ℕ} (hj : j ≤ n) :
    ∀ᶠ i in atTop, ∀ x : (cube (mBox r (germMesh i) + 1) j).X, cube.Bdry _ x →
      clampV r (cubeCoords r (germMesh i) n j x) ∈ cubeBdryV r (n - j) := by
  filter_upwards [eventually_good hr hr1] with i ⟨hm, hs1, _⟩ x hx
  refine ⟨clampV_mem_face_of hr hm hs1 x, ?_⟩
  obtain ⟨u, hu⟩ := hx
  have := u.isLt
  refine ⟨⟨u + (n - j), by omega⟩, by simp, ?_⟩
  rw [clampV_apply, cubeCoords_of_eq x _ u rfl]
  exact clamp_ivVal_end hr hm hs1 hu

/-- **(G7)** In `∂Φ_{k+1}`, the cells of the rest clamp into `cubeRestV`, those of the top face
into the next face. -/
theorem clampV_mem_rest (hr : 0 < r) (hr1 : r ≤ 1) {n k : ℕ} (hk : k + 1 ≤ n) :
    ∀ᶠ i in atTop, ∀ x : (cube (mBox r (germMesh i) + 1) (k + 1)).X, cube.Rest _ x →
      clampV r (cubeCoords r (germMesh i) n (k + 1) x) ∈ cubeRestV r (n - (k + 1)) := by
  filter_upwards [eventually_good hr hr1] with i ⟨hm, hs1, _⟩
  intro (x : (cube (mBox r (germMesh i) + 1) (k + 1)).X) hx
  refine ⟨clampV_mem_face_of hr hm hs1 x, ?_⟩
  rcases hx with h | ⟨u, hu⟩
  · left
    refine ⟨⟨n - (k + 1), by omega⟩, rfl, ?_⟩
    rw [clampV_apply, cubeCoords_of_eq x _ 0 (by simp)]
    rw [show coord (k + 1) x 0 = x.1 from rfl, h, ivVal_zero,
      clamp_eq_of_le_neg hr.le (by linarith)]
  · right
    have := u.isLt
    refine ⟨⟨u.succ + (n - (k + 1)), by simp only [Fin.val_succ]; omega⟩,
      by simp only [Fin.val_succ]; omega, ?_⟩
    rw [clampV_apply, cubeCoords_of_eq x _ u.succ rfl,
      show coord (k + 1) x u.succ = coord k x.2 u from rfl]
    exact clamp_ivVal_end hr hm hs1 hu

theorem clampV_mem_top (hr : 0 < r) (hr1 : r ≤ 1) {n k : ℕ} (hk : k + 1 ≤ n) :
    ∀ᶠ i in atTop, ∀ x : (cube (mBox r (germMesh i) + 1) (k + 1)).X, cube.Top _ x →
      clampV r (cubeCoords r (germMesh i) n (k + 1) x) ∈ cubeFaceV r (n - k) := by
  filter_upwards [eventually_good hr hr1] with i ⟨hm, hs1, _⟩
  intro (x : (cube (mBox r (germMesh i) + 1) (k + 1)).X) hx
  refine ⟨norm_clampV_le hr.le _, fun t ht ↦ ?_⟩
  rw [clampV_apply]
  by_cases h : (t : ℕ) < n - (k + 1)
  · rw [cubeCoords_of_lt x t h, ivVal_last hm, clamp_eq_of_le hr.le hs1]
  · rw [cubeCoords_of_eq x t 0 (by simp only [Fin.val_zero]; omega),
      show coord (k + 1) x 0 = x.1 from rfl, show x.1 = _ from hx, ivVal_last hm,
      clamp_eq_of_le hr.le hs1]

/-- **(G8)** The end points of the last edge `Φ₁`. -/
theorem clampV_mem_end (hr : 0 < r) (hr1 : r ≤ 1) {n : ℕ} (hn : 1 ≤ n) :
    ∀ᶠ i in atTop,
      clampV r (cubeCoords r (germMesh i) n 1 (.inl (Fin.last _), ())) ∈ cubeEndV r r ∧
      clampV r (cubeCoords r (germMesh i) n 1 (.inl 0, ())) ∈ cubeEndV r (-r) := by
  filter_upwards [eventually_good hr hr1] with i ⟨hm, hs1, _⟩
  refine ⟨⟨clampV_mem_face_of hr hm hs1 _, ⟨n - 1, by omega⟩, rfl, ?_⟩,
    ⟨clampV_mem_face_of hr hm hs1 _, ⟨n - 1, by omega⟩, rfl, ?_⟩⟩
  · rw [clampV_apply, cubeCoords_of_eq _ _ 0 (by simp only [Fin.val_zero]; omega)]
    show max (-r) (min r (ivVal r (germMesh i) (.inl (Fin.last _)))) = r
    rw [ivVal_last hm]
    exact clamp_eq_of_le hr.le hs1
  · rw [clampV_apply, cubeCoords_of_eq _ _ 0 (by simp only [Fin.val_zero]; omega)]
    show max (-r) (min r (ivVal r (germMesh i) (.inl 0))) = -r
    rw [ivVal_zero]
    exact clamp_eq_of_le_neg hr.le (by linarith)

end HSFormal.Cubical.BasedComplex.CubeGeom

end
end

end _Consolidated_007

-- Source: HSFormal.Cubical.CubeLevels
section _Consolidated_008

@[expose] public section

/-!
# The levels of the cube cut flag as controlled Poincaré complexes (cubical module C8)

For the radius `r ∈ (0, 1]` of the cut cube and the germ meshes `M_i = germMesh i`, the
`j`-dimensional top face of the box of the cut is the controlled sequence
`K_j = I_{m_i+1}^{⊗j} ⊗ CPcell` (`m_i = mBox r M_i`) labelled by `cubeLabel` (`faceSeq`).

* Labels: the face points are the arc labels of the box padded by the constant top coordinates,
  so propagation bounds in the arc labels (`PinchControl`, `CubeFaceBased`) carry over
  (`edist_facePt_le`, `HtpyEquiv.PropLE.facePt`), and through the uniformly continuous
  `germCollapse` to `Sⁿ` (`ControlledSeq.HtpyEquiv.ofPropLE`).
* `facePair j`: the controlled based pair `(K_j, ∂K_j)` with top `cubeTop` (a `SeqPair`), whose
  relative cap is a controlled equivalence (`facePair_hrel`, from `cubePair_relEquiv`).
* **`levelPoincare`**: the boundary `∂K_j` with the boundary structure `cubeCP.bdHom` (the
  `(j-1)`-th level of the flag) is Poincaré in the prequotient.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical.BasedComplex.CubeGeom

open Filter Matrix Metric Topology HSFormal.RoundSphere HSFormal.LTheory CategoryTheory
open scoped ENNReal
open ControlledSeq

variable {r : ℝ}

/-! ### Face labels -/

section Labels

variable {M : ℕ} [NeZero M]

/-- The arc labels of the sides of the box at mesh `M`. -/
abbrev arcs (hr : 0 < r) (hM : 2 ≤ M) (j : ℕ) :
    Fin j → (interval (mBox r M + 1)).X → AddCircle (16 : ℝ) :=
  fun _ ↦ interval.arcLabel 16 M (mBox r M) (mBox_lt hr hM) (aBox r M)

/-- The face points are the arc labels padded by constant coordinates: `1`-Lipschitz. -/
theorem edist_facePt_le (hr : 0 < r) (hM : 2 ≤ M) {n j : ℕ} (hj : j ≤ n)
    (x y : (cube (mBox r M + 1) j).X) :
    edist (facePt r M n j x) (facePt r M n j y) ≤
      edist (prodLabel j (arcs hr hM j) x) (prodLabel j (arcs hr hM j) y) := by
  refine edist_pi_le_iff.mpr fun t ↦ ?_
  by_cases h : n - j ≤ t.val
  · have ht : (⟨t.val - (n - j) + (n - j), by omega⟩ : Fin n) = t := Fin.ext (by simp; omega)
    have ex := prodLabel_arcLabel_eq hr hM hj x ⟨t.val - (n - j), by omega⟩
    have ey := prodLabel_arcLabel_eq hr hM hj y ⟨t.val - (n - j), by omega⟩
    rw [ht] at ex ey
    rw [← ex, ← ey]
    exact edist_le_pi_edist _ _ _
  · have : facePt r M n j x t = facePt r M n j y t := by
      simp only [facePt, cubeCoords, dite_eq_right h]
    rw [this, edist_self]
    exact zero_le

/-- Propagation in face points is bounded by propagation in arc labels. -/
theorem prop_facePt_le (hr : 0 < r) (hM : 2 ≤ M) {n j : ℕ} (hj : j ≤ n) {A B : Type*}
    {u : Matrix B A ℚ} (α : A → (cube (mBox r M + 1) j).X) (β : B → (cube (mBox r M + 1) j).X) :
    prop u (fun x ↦ facePt r M n j (α x)) (fun x ↦ facePt r M n j (β x)) ≤
      prop u (fun x ↦ prodLabel j (arcs hr hM j) (α x))
        (fun x ↦ prodLabel j (arcs hr hM j) (β x)) :=
  prop_le_iff.mpr fun _ _ h ↦ (edist_facePt_le hr hM hj _ _).trans
    (edist_le_prop (source := fun x ↦ prodLabel j (arcs hr hM j) (α x))
      (target := fun x ↦ prodLabel j (arcs hr hM j) (β x)) h)

/-- Radii of homotopy equivalences carry over from arc labels to face points. -/
theorem _root_.HSFormal.Cubical.BasedComplex.HtpyEquiv.PropLE.facePt (hr : 0 < r) (hM : 2 ≤ M)
    {n j : ℕ} (hj : j ≤ n) {C D : BasedComplex} {e : HtpyEquiv C D}
    {α : C.X → (cube (mBox r M + 1) j).X} {β : D.X → (cube (mBox r M + 1) j).X} {ρ s : ℝ≥0∞}
    (he : e.PropLE (fun x ↦ prodLabel j (arcs hr hM j) (α x))
      (fun x ↦ prodLabel j (arcs hr hM j) (β x)) ρ s) :
    e.PropLE (fun x ↦ facePt r M n j (α x)) (fun x ↦ facePt r M n j (β x)) ρ s :=
  ⟨(prop_facePt_le hr hM hj α β).trans he.hom, (prop_facePt_le hr hM hj β α).trans he.inv,
    (prop_facePt_le hr hM hj α α).trans he.homInv, (prop_facePt_le hr hM hj β β).trans he.invHom⟩

theorem prop_cellInj_d_le {C D : BasedComplex} (f : CellInj C D) {E : Type*}
    [PseudoEMetricSpace E] (lab : D.X → E) :
    prop C.d (lab ∘ f.toFun) (lab ∘ f.toFun) ≤ prop D.d lab lab :=
  prop_le_iff.mpr fun κ σ h ↦ edist_le_prop (u := D.d) (by rwa [f.d_eq])

/-- The box inclusion `K_j → Tʲ ⊗ CPcell`. -/
abbrev boxCP (hr : 0 < r) (hM : 2 ≤ M) (j : ℕ) :
    CellInj ((cube (mBox r M + 1) j).tensor CPcell) (torusCP M j) :=
  (torus.boxInj M (mBox r M) (mBox_lt hr hM) fun _ ↦ aBox r M).tensor (CellInj.id CPcell)

theorem prodLabel_arcs_eq_center (hr : 0 < r) (hM : 2 ≤ M) (j : ℕ)
    (q : ((cube (mBox r M + 1) j).tensor CPcell).X) :
    prodLabel j (arcs hr hM j) q.1 = torus.center 16 M j ((boxCP hr hM j).toFun q).1 :=
  torus.prodLabel_boxInj 16 M (mBox r M) (mBox_lt hr hM) j _ q.1

/-- The boundary of `K_j` has radius `η/2` in the arc labels. -/
theorem prop_faceCP_d_le (hr : 0 < r) (hM : 2 ≤ M) (j : ℕ) :
    prop ((cube (mBox r M + 1) j).tensor CPcell).d (fun q ↦ prodLabel j (arcs hr hM j) q.1)
      (fun q ↦ prodLabel j (arcs hr hM j) q.1) ≤ ENNReal.ofReal (mesh 16 M / 2) := by
  have e : (fun q : ((cube (mBox r M + 1) j).tensor CPcell).X ↦ prodLabel j (arcs hr hM j) q.1) =
      (fun q ↦ torus.center 16 M j q.1) ∘ (boxCP hr hM j).toFun :=
    funext (prodLabel_arcs_eq_center hr hM j)
  rw [e]
  exact (prop_cellInj_d_le _ _).trans (torusCP.prop_d_le 16 M j)

/-- The cube top has radius `η/2` in the arc labels (it is the torus duality on the box). -/
theorem prop_cubeTop_le (hr : 0 < r) (hM : 2 ≤ M) (j : ℕ) :
    prop (cubeTop (mBox r M) j) (fun q ↦ prodLabel j (arcs hr hM j) q.1)
      (fun q ↦ prodLabel j (arcs hr hM j) q.1) ≤ ENNReal.ofReal (mesh 16 M / 2) := by
  classical
  have hP := (torusCP.isSub_WB M j (fun _ ↦ aBox r M) (fun _ ↦ mBox r M + 1)
    fun _ ↦ mBox_lt hr hM).isLocallyClosed
  refine prop_le_iff.mpr fun x y hxy ↦ ?_
  rw [← torusCP.cutTop_boxIso (mBox r M) M (mBox_lt hr hM) (fun _ ↦ aBox r M) hP] at hxy
  rw [prodLabel_arcs_eq_center hr hM j x, prodLabel_arcs_eq_center hr hM j y]
  exact (edist_le_prop (u := (torusCP.duality M j).hom.f)
    (source := fun q ↦ torus.center 16 M j q.1) (target := fun q ↦ torus.center 16 M j q.1)
    hxy).trans (torusCP.propLE 16 M j).hom

end Labels

/-! ### The face sequences and pairs -/

section Faces

variable (hr : 0 < r) (n : ℕ)

theorem ucont_germCollapse : UniformContinuous (germCollapse n) :=
  CompactSpace.uniformContinuous_of_continuous (germCollapse n).continuous

theorem tendsto_halfMesh :
    Tendsto (fun i ↦ ENNReal.ofReal (mesh 16 (germMesh i) / 2)) atTop (𝓝 0) :=
  tendsto_zero_of_le (tendsto_ofReal_mesh 16 tendsto_germMesh) fun _ ↦ interval.half_le_mesh

/-- **The `j`-dimensional top face** `K_j = I^j ⊗ CPcell` of the box, labelled by `cubeLabel`. -/
def faceSeq (j : ℕ) (hj : j ≤ n) : ControlledSeq (RoundSphere n) where
  C i := (cube (mBox r (germMesh i) + 1) j).tensor CPcell
  label i q := cubeLabel r (germMesh i) n j q.1
  tendsto_d := PropTendsto.of_uniformContinuous (ucont_germCollapse n)
    (a := fun i (q : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X) ↦
      facePt r (germMesh i) n j q.1)
    (b := fun i (q : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X) ↦
      facePt r (germMesh i) n j q.1)
    (tendsto_zero_of_le (tendsto_halfMesh) fun i ↦
      (prop_facePt_le hr (two_le_germMesh i) hj
        (u := ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).d) Prod.fst Prod.fst).trans
        (prop_faceCP_d_le hr (two_le_germMesh i) j))

/-- **The based cube pair** `(K_j, ∂K_j)` with top `cubeTop`. -/
def facePair (j : ℕ) (hj : j ≤ n) : SeqPair (RoundSphere n) where
  D := faceSeq hr n j hj
  N := j + 3
  hD _ := cubeTop_dimLE _ j
  S i x := cube.Bdry (mBox r (germMesh i) + 1) x.1
  hS _ := cubeCP.isSub_bdry _ j
  hSN _ σ hσ := cubeCP.dimLE_bdry _ j ⟨σ, hσ⟩
  T _ := cubeTop _ j
  T_deg _ _ _ h := cubeTop_deg _ j h
  T_symm _ σ τ := cubeTop_symm _ j σ τ
  T_tendsto := PropTendsto.of_uniformContinuous (ucont_germCollapse n)
    (a := fun i (q : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X) ↦
      facePt r (germMesh i) n j q.1)
    (b := fun i (q : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X) ↦
      facePt r (germMesh i) n j q.1)
    (tendsto_zero_of_le (tendsto_halfMesh) fun i ↦
      (prop_facePt_le hr (two_le_germMesh i) hj (u := cubeTop _ j) Prod.fst Prod.fst).trans
        (prop_cubeTop_le hr (two_le_germMesh i) j))
  supp _ _ _ h := cubeTop_defect_supp _ j h

/-- The relative cap of the face pair as a controlled equivalence (`cubePair_relEquiv`). -/
def facePair_relEquiv (j : ℕ) (hj : j ≤ n) :
    ControlledSeq.HtpyEquiv ((facePair hr n j hj).Rel.dual ((facePair hr n j hj).N + 1)
      (facePair hr n j hj).hRel) (facePair hr n j hj).D :=
  ControlledSeq.HtpyEquiv.ofPropLE (fun i ↦ cubePair_relEquiv (mBox r (germMesh i)) j)
    (ucont_germCollapse n)
    (a := fun i (q : {x : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X //
      ¬cube.Bdry (mBox r (germMesh i) + 1) x.1}) ↦ facePt r (germMesh i) n j q.1.1)
    (b := fun i (q : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X) ↦
      facePt r (germMesh i) n j q.1) (fun _ ↦ rfl) (fun _ ↦ rfl)
    (tendsto_halfMesh) (tendsto_ofReal_mesh 16 tendsto_germMesh) fun i ↦
      (cubePair_relEquiv_propLE (mBox r (germMesh i)) 16 (germMesh i)
        (mBox_lt hr (two_le_germMesh i)) j fun _ ↦ aBox r (germMesh i)).facePt hr
        (two_le_germMesh i) hj

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H (RoundSphere n)]
  [@IsIsometricSMul H (RoundSphere n) _ (@SemigroupAction.toSMul _ _ _ MulAction.toSemigroupAction)]

theorem facePair_hrel (j : ℕ) (hj : j ≤ n) :
    IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π (facePair hr n j hj).hRel (facePair hr n j hj).relHom) := by
  have h := ControlledSeq.isKarEquiv_dualityMap π (facePair hr n j hj).hRel
    (facePair_relEquiv hr n j hj)
  rwa [ControlledSeq.dualityMap_congr π _ fun i ↦
    (cubePair_relEquiv_hom_f (mBox r (germMesh i)) j).trans
      ((facePair hr n j hj).relHom_f i).symm] at h

/-- **The levels of the flag are Poincaré**: `∂K_j` with the boundary structure of the face pair. -/
theorem levelPoincare (j : ℕ) (hj : j ≤ n) :
    IsKarEquiv (𝟙 _) (𝟙 _)
      (dualityMap π (facePair hr n j hj).hBd (facePair hr n j hj).bdHom) := by
  have h := ((facePair hr n j hj).toSymPair π (facePair_hrel hr n π j hj)).bd.poincare
  rw [isPoincare_iff] at h
  simpa using h

end Faces

/-! ### Supports of the levels -/

section Supports

variable (hr : 0 < r) (hr1 : r ≤ 1) (n : ℕ)

include hr hr1 in
/-- Labels of cells carried to face cells satisfying `P` approach `chartV '' T` (G4). -/
theorem labelsNear_of_face {A : ControlledSeq (RoundSphere n)} {j : ℕ}
    (f : ∀ i, (A.C i).X → (cube (mBox r (germMesh i) + 1) j).X)
    (hf : ∀ i σ, A.label i σ = cubeLabel r (germMesh i) n j (f i σ))
    (P : ∀ i, (cube (mBox r (germMesh i) + 1) j).X → Prop) (hP : ∀ i σ, P i (f i σ))
    (T : Set (Fin n → ℝ))
    (hT : ∀ᶠ i in atTop, ∀ x, P i x → clampV r (cubeCoords r (germMesh i) n j x) ∈ T) :
    A.LabelsNear (chartV '' T) :=
  tendsto_zero_of_le (tendsto_cubeLabel hr hr1 n j P T hT) fun i ↦ iSup_le fun σ ↦ by
    rw [hf]
    exact le_iSup₂_of_le (f := fun x (_ : P i x) ↦
      infEDist (cubeLabel r (germMesh i) n j x) (chartV '' T)) (f i σ) (hP i σ) le_rfl

include hr1 in
/-- **The level `∂K_j` lies near `∂Φ_j`** (G6). -/
theorem labelsNear_bd (j : ℕ) (hj : j ≤ n) :
    (facePair hr n j hj).Bd.LabelsNear (chartV '' cubeBdryV r (n - j)) :=
  labelsNear_of_face hr hr1 n (A := (facePair hr n j hj).Bd) (j := j) (fun _ σ ↦ σ.1.1)
    (fun _ _ ↦ rfl)
    (fun i x ↦ cube.Bdry (mBox r (germMesh i) + 1) x) (fun _ σ ↦ σ.2) _
    (clampV_mem_bdry hr hr1 hj)

end Supports

end HSFormal.Cubical.BasedComplex.CubeGeom

end
end

end _Consolidated_008

-- Source: HSFormal.Cubical.CubeMV
section _Consolidated_009

@[expose] public section

/-!
# The hemisphere cuts of the cube flag (cubical module C8, Lemma 11.2)

The `k`-th hemisphere cut of the flag cuts the level `∂K_{k+2}` (`facePair (k+2)`) into the rest
`R` and the top face `F` (`mvSeqCut`, a `SeqCut` with the data of `CubeFaceBased` (c)); the
B-pair of the top face is the controlled cube pair duality (`mvSeqCut_hR`), the interface
`R ∩ F ≅ ∂K_{k+1}` carries the B-side boundary structure to the next level (`cubeFace_sigIso_bdHom`)
and the labels match (G1).  The supports of all pieces are near the flag sets (G6, G7).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical.BasedComplex.CubeGeom

open Filter Matrix Metric Topology HSFormal.RoundSphere HSFormal.LTheory CategoryTheory
open scoped ENNReal
open ControlledSeq

variable {r : ℝ} (hr : 0 < r) (n : ℕ)

/-- **The `k`-th hemisphere cut** `∂K_{k+2} = R ∪ F` of the level `∂K_{k+2}`. -/
def mvSeqCut (k : ℕ) (hk : k + 2 ≤ n) : SeqCut (RoundSphere n) where
  W := (facePair hr n (k + 2) hk).Bd
  N := k + 4
  hW := (facePair hr n (k + 2) hk).hBd
  ψ := (facePair hr n (k + 2) hk).bdHom
  hψ := (facePair hr n (k + 2) hk).bdHom_symm
  SA i σ := cube.Rest (mBox r (germMesh i) + 1) σ.1.1
  SB i σ := cube.Top (mBox r (germMesh i) + 1) σ.1.1
  hA _ := cubeFace.isSub_rest _ k
  hB _ := cubeFace.isSub_top _ k
  cover _ σ := cubeFace.cover _ k σ
  loc _ σ τ h hτ := cubeCP.bdHom_loc _ k σ τ h hτ
  loc' _ σ τ h hτ := cubeCP.bdHom_loc' _ k σ τ h hτ
  hSig _ σ hA hB := cubeFace.hSig _ k σ hA hB

/-- The B-pair of the top face as a controlled equivalence (`cubeFace_ladderEquiv`). -/
def mvSeqCut_ladderEquiv (k : ℕ) (hk : k + 2 ≤ n) :
    ControlledSeq.HtpyEquiv ((mvSeqCut hr n k hk).WB.dual ((mvSeqCut hr n k hk).N + 1)
      (mvSeqCut hr n k hk).hWB) (mvSeqCut hr n k hk).WnA :=
  ControlledSeq.HtpyEquiv.ofPropLE (fun i ↦ cubeFace_ladderEquiv (mBox r (germMesh i)) k)
    (ucont_germCollapse n)
    (a := fun i (q : {x : (cubeCP.bdry (mBox r (germMesh i)) (k + 2)).X //
      cube.Top (mBox r (germMesh i) + 1) x.1.1}) ↦ facePt r (germMesh i) n (k + 2) q.1.1.1)
    (b := fun i (q : {x : (cubeCP.bdry (mBox r (germMesh i)) (k + 2)).X //
      ¬cube.Rest (mBox r (germMesh i) + 1) x.1.1}) ↦ facePt r (germMesh i) n (k + 2) q.1.1.1)
    (fun _ ↦ rfl) (fun _ ↦ rfl) (tendsto_halfMesh) (tendsto_ofReal_mesh 16 tendsto_germMesh)
    fun i ↦ (cubeFace_ladderEquiv_propLE (mBox r (germMesh i)) k 16 (germMesh i)
      (mBox_lt hr (two_le_germMesh i)) fun _ ↦ aBox r (germMesh i)).facePt hr
        (two_le_germMesh i) hk

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H (RoundSphere n)] [@IsIsometricSMul H (RoundSphere n) _
    (@SemigroupAction.toSMul _ _ _ MulAction.toSemigroupAction)]

/-- **The B-pair of the top-face cut is Poincaré** (realized). -/
theorem mvSeqCut_hR (k : ℕ) (hk : k + 2 ≤ n) :
    IsKarEquiv (𝟙 _) (𝟙 _)
      (dualityMap π (mvSeqCut hr n k hk).hWB (mvSeqCut hr n k hk).ladderR) := by
  have h := ControlledSeq.isKarEquiv_dualityMap π (mvSeqCut hr n k hk).hWB
    (mvSeqCut_ladderEquiv hr n k hk)
  have e : ∀ i, ((mvSeqCut_ladderEquiv hr n k hk).hom.f i).f =
      ((mvSeqCut hr n k hk).ladderR.f i).f := fun i ↦ by
    have e := congrArg BasedComplex.Hom.f (cubeFace_ladderEquiv_hom (mBox r (germMesh i)) k)
    exact e
  rwa [ControlledSeq.dualityMap_congr π _ e] at h

/-- The cut complex is the level `∂K_{k+2}`, Poincaré. -/
theorem mvSeqCut_hψ (k : ℕ) (hk : k + 2 ≤ n) :
    IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π (mvSeqCut hr n k hk).hW (mvSeqCut hr n k hk).ψ) :=
  levelPoincare hr n π (k + 2) hk

/-- The interface labels: `R ∩ F ≅ ∂K_{k+1}` preserves labels (G1). -/
theorem mvSeqCut_hl (k : ℕ) (hk : k + 2 ≤ n) (i : ℕ) (σ) :
    (facePair hr n (k + 1) (by omega)).Bd.label i
        ((cubeFace_sigIso (mBox r (germMesh i)) k).toEquiv σ) =
      (mvSeqCut hr n k hk).W.label i σ.1 := by
  change cubeLabel r (germMesh i) n (k + 1)
      ((cubeFace_sigIso (mBox r (germMesh i)) k).toEquiv σ).1.1 =
    cubeLabel r (germMesh i) n (k + 2) σ.1.1.1
  rw [cubeFace_sigIso_label]
  obtain ⟨⟨⟨⟨x₀, x'⟩, c⟩, hb⟩, hR, hT⟩ := σ
  change x₀ = _ at hT
  subst hT
  exact (cubeLabel_topEmb (by omega) x').symm

/-! ### Supports of the hemisphere cut (G6, G7) -/

section Supports

variable (hr1 : r ≤ 1)

include hr1

theorem mvSeqCut_W_near (k : ℕ) (hk : k + 2 ≤ n) :
    (mvSeqCut hr n k hk).W.LabelsNear (chartV '' cubeBdryV r (n - (k + 2))) :=
  labelsNear_bd hr hr1 n (k + 2) hk

theorem mvSeqCut_WA_near (k : ℕ) (hk : k + 2 ≤ n) :
    (mvSeqCut hr n k hk).WA.LabelsNear (chartV '' cubeRestV r (n - (k + 2))) :=
  labelsNear_of_face hr hr1 n (A := (mvSeqCut hr n k hk).WA) (j := k + 2) (fun _ σ ↦ σ.1.1.1)
    (fun _ _ ↦ rfl) (fun i x ↦ cube.Rest (mBox r (germMesh i) + 1) x) (fun _ σ ↦ σ.2) _
    (clampV_mem_rest hr hr1 (k := k + 1) hk)

theorem mvSeqCut_Bd_near (k : ℕ) (hk : k + 2 ≤ n) :
    (mvSeqCut hr n k hk).Apair.Bd.LabelsNear
      (chartV '' cubeRestV r (n - (k + 2)) ∩ chartV '' cubeFaceV r (n - (k + 1))) :=
  LabelsNear.mono (labelsNear_of_face hr hr1 n (A := (mvSeqCut hr n k hk).Apair.Bd) (j := k + 2)
    (fun _ σ ↦ σ.1.1.1.1) (fun _ _ ↦ rfl)
    (fun i x ↦ cube.Rest (mBox r (germMesh i) + 1) x ∧ cube.Top (mBox r (germMesh i) + 1) x)
    (fun _ σ ↦ ⟨σ.1.2, σ.2⟩) (cubeRestV r (n - (k + 2)) ∩ cubeFaceV r (n - (k + 1)))
    (by
      filter_upwards [clampV_mem_rest hr hr1 (k := k + 1) hk, clampV_mem_top hr hr1 (k := k + 1) hk]
        with i h₁ h₂ x hx
      exact ⟨h₁ x hx.1, h₂ x hx.2⟩)) (Set.image_inter_subset _ _ _)

theorem mvSeqCut_WnA_near (k : ℕ) (hk : k + 2 ≤ n) :
    (mvSeqCut hr n k hk).WnA.LabelsNear (chartV '' cubeFaceV r (n - (k + 1))) :=
  labelsNear_of_face hr hr1 n (A := (mvSeqCut hr n k hk).WnA) (j := k + 2) (fun _ σ ↦ σ.1.1.1)
    (fun _ _ ↦ rfl) (fun i x ↦ cube.Top (mBox r (germMesh i) + 1) x)
    (fun _ σ ↦ (cubeFace.cover _ k σ.1).resolve_left σ.2) _
    (clampV_mem_top hr hr1 (k := k + 1) hk)

end Supports

/-! ### The hemisphere step -/

/-- The realized level `∂K_j` with its boundary structure, in `𝒜(Sⁿ)`. -/
abbrev levelAmb (j : ℕ) (hj : j ≤ n) :
    SymPoincare (asymptoticInvCat π (RoundSphere n)).inv
      (((facePair hr n j hj).N : ℕ) : ℤ) :=
  (symPoincareOf π (facePair hr n j hj).hBd (facePair hr n j hj).bdHom
    (facePair hr n j hj).bdHom_symm (levelPoincare hr n π j hj)).map
      (asymptoticQuotInv π (RoundSphere n))

/-- **The hemisphere step on the cube flag**: the `k`-th hemisphere boundary of the level
`[∂K_{k+2}]` (near `Y'`) is `-bsign` times the level `[∂K_{k+1}]` (near `Y`). -/
theorem mvStep_cube (hr1 : r ≤ 1) (𝕃 : LowerLTheory) (k : ℕ) (hk : k + 2 ≤ n)
    {a b Y Y' : Set (RoundSphere n)} (ha : IsClosedInv H a) (hb : IsClosedInv H b)
    (hY : IsClosedInv H Y) (hY' : IsClosedInv H Y') (hsucc : Y' ⊆ a ∪ b) (hinter : a ∩ b ⊆ Y)
    (hYe : chartV '' cubeBdryV r (n - (k + 1)) ⊆ Y)
    (hY'e : chartV '' cubeBdryV r (n - (k + 2)) ⊆ Y')
    (hae : chartV '' cubeRestV r (n - (k + 2)) ⊆ a)
    (hbe : chartV '' cubeFaceV r (n - (k + 1)) ⊆ b) :
    𝕃.map (supportIncl hinter) ((k + 4 : ℕ) : ℤ) (mvBdry41 π 𝕃 ha hb ((k + 4 : ℕ) : ℤ)
      (𝕃.map (supportIncl hsucc) (((k + 4 : ℕ) : ℤ) + 1) (𝕃.cls _ (((k + 4 : ℕ) : ℤ) + 1)
        (Lconc.cls ((levelAmb hr n π (k + 2) hk).lift (SeqCut.supp_mapC π hY'
          ((labelsNear_bd hr hr1 n (k + 2) hk).mono hY'e))))))) =
      (-𝕃.bsign ((k + 4 : ℕ) : ℤ)) • 𝕃.cls _ ((k + 4 : ℕ) : ℤ) (Lconc.cls
        ((levelAmb hr n π (k + 1) (by omega)).lift (SeqCut.supp_mapC π hY
          ((labelsNear_bd hr hr1 n (k + 1) (by omega)).mono hYe)))) :=
  (mvSeqCut hr n k hk).mvStep π 𝕃 (mvSeqCut_hψ hr n π k hk) (mvSeqCut_hR hr n π k hk) ha hb hY hY'
    hsucc hinter ((mvSeqCut_W_near hr n hr1 k hk).mono hY'e)
    ((mvSeqCut_WA_near hr n hr1 k hk).mono hae)
    ((mvSeqCut_Bd_near hr n hr1 k hk).mono (Set.inter_subset_inter hae hbe))
    ((mvSeqCut_WnA_near hr n hr1 k hk).mono hbe) (facePair hr n (k + 1) (by omega)).bdHom_symm
    (levelPoincare hr n π (k + 1) (by omega)) (fun i ↦ cubeFace_sigIso (mBox r (germMesh i)) k)
    (mvSeqCut_hl hr n k hk) (fun i σ τ ↦ cubeFace_sigIso_bdHom (mBox r (germMesh i)) k σ τ)
    ((labelsNear_bd hr hr1 n (k + 1) (by omega)).mono hYe)

end HSFormal.Cubical.BasedComplex.CubeGeom

end
end

end _Consolidated_009

-- Source: HSFormal.Cubical.CubeExt
section _Consolidated_010

@[expose] public section

/-!
# The exterior cut of the germ along the box (cubical module C8, Lemma 11.2)

The germ `W_i = Tⁿ_{M_i} ⊗ CPcell` of the identity control map is cut along the box
`∏ [a, a + m_i + 1]` of the cube cut (`CubeGeom`): `W_A` the cells off the open box, `W_B` the
cells of the box (`extSeqCut`).  The interface `Σ = W_A ∩ W_B` is the boundary `∂K_n` of the
`n`-dimensional face pair (`boxSigIso`), with the same labels (G2) and boundary structures
(`torusCP.cutTop_boxIso`); the B-pair is the controlled cube pair duality (`extSeqCut_hR`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical.BasedComplex

/-- Iterated tensor products of composites. -/
theorem CellInj.prod_comp_apply : (k : ℕ) → {C D E : Fin k → BasedComplex} →
    (f : ∀ i, CellInj (D i) (E i)) → (g : ∀ i, CellInj (C i) (D i)) →
    (p : (prodComplex k C).X) →
    (CellInj.prod k fun i ↦ (f i).comp (g i)).toFun p =
      (CellInj.prod k f).toFun ((CellInj.prod k g).toFun p)
  | 0, _, _, _, _, _, _ => rfl
  | k + 1, _, _, _, f, g, ⟨p, p'⟩ => by
    change ((f 0).toFun ((g 0).toFun p), _) = ((f 0).toFun ((g 0).toFun p), _)
    rw [CellInj.prod_comp_apply k (fun i ↦ f i.succ) (fun i ↦ g i.succ) p']
    rfl

section Box

variable (M m : ℕ) [NeZero M] (h : m + 1 < M) {n : ℕ} (a : Fin n → Fin M)

theorem torus.boxRelInj_eq (p : (cubeRel m n).X) :
    (torus.boxRelInj M m h a).toFun p =
      (torus.boxInj M m h a).toFun ((cubeRelInj m n).toFun p) :=
  CellInj.prod_comp_apply n _ _ p

/-- The cells of the interface `Σ = W_A ∩ W_B` of the box cut, as `∂K_n`. -/
def boxSigInj : CellInj (cubeCP.bdry m n) (torusCP M n) :=
  ((torus.boxInj M m h a).tensor (CellInj.id CPcell)).comp (CellInj.subtype _ _)

theorem boxSigInj_apply (y : (cubeCP.bdry m n).X) :
    (boxSigInj M m h a).toFun y = ((torus.boxInj M m h a).toFun y.1.1, y.1.2) := rfl

theorem boxSig_range_iff (σ : (torusCP M n).X) :
    (torusCP.WA M n a (fun _ ↦ m + 1) σ ∧ torusCP.WB M n a (fun _ ↦ m + 1) σ) ↔
      ∃ y, (boxSigInj M m h a).toFun y = σ := by
  obtain ⟨τ, c⟩ := σ
  constructor
  · rintro ⟨hO, hI⟩
    obtain ⟨x, hx⟩ := (torus.boxInj_range_iff M m h a τ).mpr hI
    have hb : cube.Bdry (m + 1) x := by
      by_contra hb
      obtain ⟨p, rfl⟩ := (cube.not_bdry_iff m n x).mp hb
      exact (torus.boxRelInj_range_iff M m h a τ).mp ⟨p, (torus.boxRelInj_eq M m h a p).trans hx⟩
        hO
    exact ⟨⟨(x, c), hb⟩, Prod.ext hx rfl⟩
  · rintro ⟨⟨⟨x, c'⟩, hb⟩, hy⟩
    rw [boxSigInj_apply] at hy
    obtain ⟨h₁, -⟩ := Prod.mk.inj hy
    subst h₁
    refine ⟨?_, (torus.boxInj_range_iff M m h a _).mp ⟨x, rfl⟩⟩
    by_contra hO
    obtain ⟨p, hp⟩ := (torus.boxRelInj_range_iff M m h a _).mpr hO
    rw [torus.boxRelInj_eq] at hp
    exact (cube.not_bdry_iff m n x).mpr ⟨p, (torus.boxInj M m h a).inj hp⟩ hb

variable [DecidablePred (torusCP.WA M n a fun _ ↦ m + 1)]
  [DecidablePred (torusCP.WB M n a fun _ ↦ m + 1)]

/-- **The interface of the box cut is `∂K_n`.** -/
def boxSigIso : CellIso (cubeCP.bdry m n)
    ((torusCP M n).restrict
      (fun σ ↦ torusCP.WA M n a (fun _ ↦ m + 1) σ ∧ torusCP.WB M n a (fun _ ↦ m + 1) σ)
      ((torusCP.isSub_WA M n a _).and (torusCP.isSub_WB M n a _ fun _ ↦ h)).isLocallyClosed) :=
  (boxSigInj M m h a).toIso _ _ (boxSig_range_iff M m h a)

theorem boxSigIso_apply (y : (cubeCP.bdry m n).X) :
    ((boxSigIso M m h a).toEquiv y).1 = ((torus.boxInj M m h a).toFun y.1.1, y.1.2) := rfl

end Box

namespace CubeGeom

open Filter Matrix Metric Topology HSFormal.RoundSphere HSFormal.LTheory CategoryTheory
open scoped ENNReal
open ControlledSeq

variable {r : ℝ} (hr : 0 < r) (n : ℕ)

/-- The face points of the full box are the arc labels (G2 for `j = n`). -/
theorem facePt_full {M : ℕ} [NeZero M] (hM : 2 ≤ M) (x : (cube (mBox r M + 1) n).X) :
    facePt r M n n x = prodLabel n (arcs hr hM n) x := by
  funext t
  have e := prodLabel_arcLabel_eq hr hM le_rfl x t
  rw [e]
  congr 1
  exact Fin.ext (by simp)

theorem center_boxInj {M : ℕ} [NeZero M] (hM : 2 ≤ M) (x : (cube (mBox r M + 1) n).X) :
    torus.center 16 M n ((torus.boxInj M (mBox r M) (mBox_lt hr hM) fun _ ↦ aBox r M).toFun x) =
      facePt r M n n x :=
  (torus.prodLabel_boxInj 16 M (mBox r M) (mBox_lt hr hM) n _ x).symm.trans
    (facePt_full hr n hM x).symm

/-- The germ duality of the identity control map. -/
abbrev germDual : IsControlledDuality (fun i ↦ torusCP.duality (germMesh i) n)
    fun i σ ↦ (ContinuousMap.id (RoundSphere n)) (germCollapse n (torus.center 16 (germMesh i) n σ.1)) :=
  germ_isControlledDuality n (ContinuousMap.id _)

variable (r) in
/-- The first vertices of the box. -/
abbrev boxA (i : ℕ) : Fin n → Fin (germMesh i) := fun _ ↦ aBox r (germMesh i)

open Classical in
/-- **The exterior (box) cut** of the germ `W = Tⁿ ⊗ CPcell`: `W_A` the cells off the open box,
`W_B` the cells of the box. -/
def extSeqCut : SeqCut (RoundSphere n) where
  W := (germDual n).seq
  N := n + 3
  hW i := torusCP.dimLE (germMesh i) n
  ψ := (germDual n).symDuality.hom
  hψ := (germDual n).symDuality.symm
  SA i := torusCP.WA (germMesh i) n (boxA r n i) fun _ ↦ mBox r (germMesh i) + 1
  SB i := torusCP.WB (germMesh i) n (boxA r n i) fun _ ↦ mBox r (germMesh i) + 1
  hA _ := torusCP.isSub_WA _ n _ _
  hB i := torusCP.isSub_WB _ n _ _ fun _ ↦ mBox_lt hr (two_le_germMesh i)
  cover _ σ := torus.offBox_or_inBox _ n _ _ σ.1
  loc i σ τ h hτ := (torusCP.boxCut_local (two_le_germMesh i)
    (fun _ ↦ mBox_lt hr (two_le_germMesh i)) σ τ h).1 hτ
  loc' i σ τ h hτ := (torusCP.boxCut_local (two_le_germMesh i)
    (fun _ ↦ mBox_lt hr (two_le_germMesh i)) σ τ h).2 hτ
  hSig i σ hA hB := by
    obtain ⟨y, hy⟩ := (boxSig_range_iff (germMesh i) (mBox r (germMesh i))
      (mBox_lt hr (two_le_germMesh i)) (boxA r n i) σ).mp ⟨hA, hB⟩
    rw [← hy, (boxSigInj _ _ _ _).deg_eq]
    exact cubeCP.dimLE_bdry _ n y

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H (RoundSphere n)] [@IsIsometricSMul H (RoundSphere n) _
    (@SemigroupAction.toSMul _ _ _ MulAction.toSemigroupAction)]

theorem extSeqCut_hψ :
    IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π (extSeqCut hr n).hW (extSeqCut hr n).ψ) :=
  ControlledSeq.isKarEquiv_dualityMap π _ (germDual n).symDuality.toHtpyEquiv

open Classical in
/-- The B-pair of the box cut as a controlled equivalence (the local cube pair duality). -/
def extSeqCut_ladderEquiv :
    ControlledSeq.HtpyEquiv ((extSeqCut hr n).WB.dual ((extSeqCut hr n).N + 1)
      (extSeqCut hr n).hWB) (extSeqCut hr n).WnA :=
  ControlledSeq.HtpyEquiv.ofPropLE (fun i ↦ (cubeCP.symAbsDualityLoc (mBox r (germMesh i)) n).transport
      (torusCP.boxIso (germMesh i) (mBox r (germMesh i)) (mBox_lt hr (two_le_germMesh i))
        (boxA r n i) (torusCP.isSub_WB _ n _ _ fun _ ↦ mBox_lt hr (two_le_germMesh i)).isLocallyClosed)
      (torusCP.boxRelIso (germMesh i) (mBox r (germMesh i)) (mBox_lt hr (two_le_germMesh i))
        (boxA r n i) (torusCP.isSub_WA _ n _ _).isLocallyClosed_compl)
      ((torusCP.dimLE (germMesh i) n).restrict _ _))
    (ucont_germCollapse n)
    (a := fun i (q : {σ : (torusCP (germMesh i) n).X //
      torusCP.WB (germMesh i) n (boxA r n i) (fun _ ↦ mBox r (germMesh i) + 1) σ}) ↦
        torus.center 16 (germMesh i) n q.1.1)
    (b := fun i (q : {σ : (torusCP (germMesh i) n).X //
      ¬torusCP.WA (germMesh i) n (boxA r n i) (fun _ ↦ mBox r (germMesh i) + 1) σ}) ↦
        torus.center 16 (germMesh i) n q.1.1)
    (fun _ ↦ rfl) (fun _ ↦ rfl) (tendsto_halfMesh) (tendsto_ofReal_mesh 16 tendsto_germMesh)
    fun i ↦ (cubeCP.symAbsDualityLoc_propLE 16 (germMesh i) (mBox r (germMesh i))
      (mBox_lt hr (two_le_germMesh i)) n (boxA r n i)).transport
      (torusCP.boxIso (germMesh i) (mBox r (germMesh i)) (mBox_lt hr (two_le_germMesh i))
        (boxA r n i) (torusCP.isSub_WB _ n _ _ fun _ ↦ mBox_lt hr (two_le_germMesh i)).isLocallyClosed)
      (torusCP.boxRelIso (germMesh i) (mBox r (germMesh i)) (mBox_lt hr (two_le_germMesh i))
        (boxA r n i) (torusCP.isSub_WA _ n _ _).isLocallyClosed_compl)
      ((torusCP.dimLE (germMesh i) n).restrict _ _)
      (fun x ↦ (torus.prodLabel_boxInj 16 (germMesh i) (mBox r (germMesh i))
        (mBox_lt hr (two_le_germMesh i)) n (boxA r n i) x.1).symm)
      (fun x ↦ prodLabel_cellInj n _ _ x.1)

open Classical in
theorem extSeqCut_hR :
    IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π (extSeqCut hr n).hWB (extSeqCut hr n).ladderR) := by
  have h := ControlledSeq.isKarEquiv_dualityMap π (extSeqCut hr n).hWB (extSeqCut_ladderEquiv hr n)
  have e : ∀ i, ((extSeqCut_ladderEquiv hr n).hom.f i).f = ((extSeqCut hr n).ladderR.f i).f :=
    fun i ↦ by
      ext ρ σ
      obtain ⟨x, rfl⟩ := (torusCP.boxRelIso (germMesh i) (mBox r (germMesh i))
        (mBox_lt hr (two_le_germMesh i)) (boxA r n i)
        (torusCP.isSub_WA _ n _ _).isLocallyClosed_compl).toEquiv.surjective ρ
      obtain ⟨y, rfl⟩ := (torusCP.boxIso (germMesh i) (mBox r (germMesh i))
        (mBox_lt hr (two_le_germMesh i)) (boxA r n i)
        (torusCP.isSub_WB _ n _ _ fun _ ↦ mBox_lt hr (two_le_germMesh i)).isLocallyClosed).toEquiv.surjective σ
      refine (HtpyEquiv.transport_hom_f_apply _ _ _ _ x y).trans ?_
      rw [cubeCP.symAbsDualityLoc_hom_f]
      exact (torusCP.boxCut_ladderRight_apply _ _ _ _ ((extSeqCut hr n).loc i) x y).symm
  rwa [ControlledSeq.dualityMap_congr π _ e] at h

/-- The interface isomorphism `Σ ≅ ∂K_n` at mesh `i`. -/
abbrev extSig (i : ℕ) :=
  open Classical in
  boxSigIso (germMesh i) (mBox r (germMesh i)) (mBox_lt hr (two_le_germMesh i)) (boxA r n i)

open Classical in
/-- The interface labels match (G2). -/
theorem extSeqCut_hl (i : ℕ) (σ : ((extSeqCut hr n).Sig.C i).X) :
    (facePair hr n n le_rfl).Bd.label i ((extSig hr n i).symm.toEquiv σ) =
      (extSeqCut hr n).W.label i σ.1 := by
  obtain ⟨y, rfl⟩ := (extSig hr n i).toEquiv.surjective σ
  rw [CellIso.symm_apply_apply]
  change cubeLabel r (germMesh i) n n y.1.1 = germCollapse n (torus.center 16 (germMesh i) n
    ((torus.boxInj (germMesh i) (mBox r (germMesh i)) (mBox_lt hr (two_le_germMesh i))
      (boxA r n i)).toFun y.1.1))
  rw [center_boxInj hr n (two_le_germMesh i)]
  rfl

open Classical in
/-- **The interface carries the next boundary structure** (`torusCP.cutTop_boxIso`). -/
theorem extSeqCut_hmatch (i : ℕ) (σ τ : ((extSeqCut hr n).Sig.C i).X) :
    ((facePair hr n n le_rfl).bdHom.f i).f ((extSig hr n i).symm.toEquiv σ)
      ((extSig hr n i).symm.toEquiv τ) = ((extSeqCut hr n).bdB i).f σ τ := by
  obtain ⟨y, rfl⟩ := (extSig hr n i).toEquiv.surjective σ
  obtain ⟨y', rfl⟩ := (extSig hr n i).toEquiv.surjective τ
  rw [CellIso.symm_apply_apply, CellIso.symm_apply_apply, SeqPair.bdHom_f]
  have hB := (torusCP.isSub_WB (germMesh i) n (boxA r n i) (fun _ ↦ mBox r (germMesh i) + 1)
    fun _ ↦ mBox_lt hr (two_le_germMesh i)).isLocallyClosed
  have h1 := congr_fun (congr_fun (defect_submatrix (torusCP.boxIso (germMesh i)
    (mBox r (germMesh i)) (mBox_lt hr (two_le_germMesh i)) (boxA r n i) hB)
    (cubeTop_dimLE _ n) ((torusCP.dimLE (germMesh i) n).restrict _ hB)
    (cutTop (torusCP.dimLE (germMesh i) n) (torusCP.duality (germMesh i) n).hom
      (torusCP.WB (germMesh i) n (boxA r n i) fun _ ↦ mBox r (germMesh i) + 1))) y.1) y'.1
  have h2 : (cutTop (torusCP.dimLE (germMesh i) n) (torusCP.duality (germMesh i) n).hom
      (torusCP.WB (germMesh i) n (boxA r n i) fun _ ↦ mBox r (germMesh i) + 1)).submatrix
      (torusCP.boxIso (germMesh i) (mBox r (germMesh i)) (mBox_lt hr (two_le_germMesh i))
        (boxA r n i) hB).toEquiv
      (torusCP.boxIso (germMesh i) (mBox r (germMesh i)) (mBox_lt hr (two_le_germMesh i))
        (boxA r n i) hB).toEquiv = cubeTop (mBox r (germMesh i)) n := by
    ext p q
    exact torusCP.cutTop_boxIso _ _ _ _ hB p q
  rw [h2, submatrix_apply] at h1
  exact h1

/-! ### Supports of the box cut (G3, G5, G6) -/

theorem _root_.HSFormal.Cubical.BasedComplex.ControlledSeq.labelsNear_of_eventually_mem
    {X : Type} [PseudoEMetricSpace X] {A : ControlledSeq X} {S : Set X}
    (h : ∀ᶠ i in atTop, ∀ σ, A.label i σ ∈ S) : A.LabelsNear S :=
  tendsto_const_nhds.congr' (by
    filter_upwards [h] with i hi
    exact (le_antisymm (iSup_le fun σ ↦ (infEDist_zero_of_mem (hi σ)).le) (zero_le)).symm)

section Supports

variable (hr1 : r ≤ 1)

include hr1

/-- The cells off the open box are labelled outside the open cube (G3). -/
theorem extSeqCut_WA_near :
    (extSeqCut hr n).WA.LabelsNear {z | ∀ v, chartV v = z → r ≤ ‖v‖} :=
  labelsNear_of_eventually_mem (by
    filter_upwards [germCollapse_center_offBox hr hr1 n] with i hi σ
    exact hi σ.1.1 σ.2)

open Classical in
theorem extSeqCut_Bd_near :
    (extSeqCut hr n).Apair.Bd.LabelsNear (chartV '' cubeBdryV r (n - n)) :=
  labelsNear_of_face hr hr1 n (A := (extSeqCut hr n).Apair.Bd) (j := n)
    (fun i x ↦ ((extSig hr n i).symm.toEquiv ⟨x.1.1, x.1.2, x.2⟩).1.1)
    (fun i x ↦ (extSeqCut_hl hr n i ⟨x.1.1, x.1.2, x.2⟩).symm)
    (fun i y ↦ cube.Bdry (mBox r (germMesh i) + 1) y)
    (fun i x ↦ ((extSig hr n i).symm.toEquiv ⟨x.1.1, x.1.2, x.2⟩).2) _
    (clampV_mem_bdry hr hr1 le_rfl)

open Classical in
theorem extSeqCut_WnA_near :
    (extSeqCut hr n).WnA.LabelsNear (chartV '' cubeFaceV r (n - n)) := by
  refine labelsNear_of_face hr hr1 n (A := (extSeqCut hr n).WnA) (j := n)
    (fun i σ ↦ ((torusCP.boxIso (germMesh i) (mBox r (germMesh i))
      (mBox_lt hr (two_le_germMesh i)) (boxA r n i)
      ((extSeqCut hr n).hB i).isLocallyClosed).symm.toEquiv
        ⟨σ.1, ((extSeqCut hr n).cover i σ.1).resolve_left σ.2⟩).1) (fun i σ ↦ ?_)
    (fun _ _ ↦ True) (fun _ _ ↦ trivial) _ ?_
  · set w : {σ : (torusCP (germMesh i) n).X //
        torusCP.WB (germMesh i) n (boxA r n i) (fun _ ↦ mBox r (germMesh i) + 1) σ} :=
      ⟨σ.1, ((extSeqCut hr n).cover i σ.1).resolve_left σ.2⟩
    have hw := (torusCP.boxIso (germMesh i) (mBox r (germMesh i))
      (mBox_lt hr (two_le_germMesh i)) (boxA r n i)
      ((extSeqCut hr n).hB i).isLocallyClosed).apply_symm_apply w
    have hσ : σ.1.1 = (torus.boxInj (germMesh i) (mBox r (germMesh i))
        (mBox_lt hr (two_le_germMesh i)) (boxA r n i)).toFun
        ((torusCP.boxIso (germMesh i) (mBox r (germMesh i))
          (mBox_lt hr (two_le_germMesh i)) (boxA r n i)
          ((extSeqCut hr n).hB i).isLocallyClosed).symm.toEquiv w).1 := by
      have := congrArg (fun q ↦ q.1.1) hw
      exact this.symm
    change germCollapse n (torus.center 16 (germMesh i) n σ.1.1) = _
    rw [hσ, center_boxInj hr n (two_le_germMesh i)]
    rfl
  · filter_upwards [clampV_mem_face hr hr1 (le_refl n)] with i hi x _
    exact hi x

end Supports

/-! ### The exterior step -/

/-- **The exterior step on the cube flag**: the exterior cut of the germ class is `-bsign` times
the level `[∂K_n]`. -/
theorem extStep_cube (hr1 : r ≤ 1) (𝕃 : LowerLTheory) {A B Z Y : Set (RoundSphere n)}
    (hA : IsClosedInv H A) (hB : IsClosedInv H B) (hZ : IsClosedInv H Z) (hY : IsClosedInv H Y)
    (hcover : A ∪ B = Set.univ) (hZA : Z ⊆ A) (hZB : Disjoint Z B) (htop : A ∩ B ⊆ Y)
    (hAe : {z | ∀ v, chartV v = z → r ≤ ‖v‖} ⊆ A) (hBe : chartV '' cubeFaceV r (n - n) ⊆ B)
    (hABe : chartV '' cubeBdryV r (n - n) ⊆ A ∩ B) (hYe : chartV '' cubeBdryV r (n - n) ⊆ Y) :
    𝕃.map (supportIncl htop) ((n + 3 : ℕ) : ℤ) (cutBdry 𝕃 hA hB hZ hcover hZA hZB ((n + 3 : ℕ) : ℤ)
      (𝕃.cls _ (((n + 3 : ℕ) : ℤ) + 1) (Lconc.cls
        (((germDual n).toAsymptotic π).map (supportKaroubiFiltration π Z).proj)))) =
      (-𝕃.bsign ((n + 3 : ℕ) : ℤ)) • 𝕃.cls _ ((n + 3 : ℕ) : ℤ) (Lconc.cls
        ((levelAmb hr n π n le_rfl).lift (SeqCut.supp_mapC π hY
          ((labelsNear_bd hr hr1 n n le_rfl).mono hYe)))) :=
  (extSeqCut hr n).extStep π 𝕃 (extSeqCut_hψ hr n π) (extSeqCut_hR hr n π) hA hB hZ hY hcover
    hZA hZB htop ((extSeqCut_WA_near hr n hr1).mono hAe)
    ((extSeqCut_Bd_near hr n hr1).mono hABe) ((extSeqCut_WnA_near hr n hr1).mono hBe)
    (facePair hr n n le_rfl).bdHom_symm (levelPoincare hr n π n le_rfl)
    (fun i ↦ (extSig hr n i).symm) (extSeqCut_hl hr n) (extSeqCut_hmatch hr n)
    ((labelsNear_bd hr hr1 n n le_rfl).mono hYe)

end CubeGeom

end HSFormal.Cubical.BasedComplex

end
end

end _Consolidated_010

-- Source: HSFormal.Cubical.CubeEnd
section _Consolidated_011

@[expose] public section

/-!
# The last stage of the cube flag: `∂Φ₁ ⊗ CPcell` and the positive end point

The level `∂K_1 = ∂I ⊗ CPcell` of the flag is the sum of the constant complexes `pt ⊗ CPcell`
at the two end points; its boundary structure is `φ_CP` at the positive end
(`defect_cubeTop_one_last`).  In `𝒜_{Y₀}/𝒜_Q` the inclusion of the positive end is an
isometry (`SymPoincare.isometric_proj_of_split`), so the projection `projSep` to `𝒜_P` of the
class of `∂K_1` is the class of the constant sequence `pt ⊗ CPcell` (`cpConstDuality`), whose
`σ_tail` is a sign tail (`EndClass`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.LTheory

open CategoryTheory HSFormal.Compression

/-- **Isometry in a quotient from a split inclusion**: `t : P → Q`, `i : Q → P` with `i t = 1`,
`1 - t i` through `U` and `t^* φ_P t = φ_Q` give `P ≃ Q` in `A/U`. -/
theorem SymPoincare.isometric_proj_of_split {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}
    (P Q : SymPoincare A.inv N) (hP : P.p = 𝟙 _) (hQ : Q.p = 𝟙 _) (t : P.C ⟶ Q.C)
    (i : Q.C ⟶ P.C) (hit : i ≫ t = 𝟙 _) (hc : ∀ r, FactorsThrough F.U (𝟙 _ - t.f r ≫ i.f r))
    (hφ : dualHom A.inv N t ≫ P.φ ≫ t = Q.φ) :
    SymPoincare.Isometric (P.map F.proj) (Q.map F.proj) := by
  refine ⟨⟨F.proj.mapH t, F.proj.mapH i, ?_, ?_, Homotopy.ofEq ?_, Homotopy.ofEq ?_,
    Homotopy.ofEq ?_⟩⟩
  · simp [hP, hQ]
  · simp [hP, hQ]
  · ext r
    simp only [hP, InvFunctor.mapH, HomologicalComplex.comp_f,
      Functor.mapHomologicalComplex_map_f, HomologicalComplex.id_f]
    rw [← CategoryTheory.Functor.map_comp]
    exact ((F.proj_map_eq_iff _ _).mpr (by
      have := (hc r).neg
      rwa [neg_sub] at this))
  · rw [SymPoincare.map_p, hQ, InvFunctor.mapH, InvFunctor.mapH, ← CategoryTheory.Functor.map_comp,
      hit]
  · ext r
    have h := congrArg (fun g ↦ F.proj.F.map (HomologicalComplex.Hom.f g r)) hφ
    simp only [HomologicalComplex.comp_f, CategoryTheory.Functor.map_comp] at h
    refine Eq.trans ?_ h
    change F.quot.inv.star (F.proj.F.map (t.f (N - r))) ≫ F.proj.F.map (P.φ.f r) ≫
      F.proj.F.map (t.f r) = _
    rw [← F.proj.map_star]
    rfl

theorem SymPoincare.lift_p_eq_id {A : InvCat} {U : ObjectProperty A} [IsAdditiveSub U] {N : ℤ}
    (P : SymPoincare A.inv N) (h : ∀ r, U (P.C.X r)) (hp : P.p = 𝟙 _) : (P.lift h).p = 𝟙 _ := by
  ext r
  change P.p.f r = 𝟙 _
  rw [hp]
  rfl

end HSFormal.LTheory

namespace HSFormal.Cubical.BasedComplex

open Filter Matrix Metric Topology HSFormal.RoundSphere HSFormal.LTheory CategoryTheory HSFormal.Compression
open scoped ENNReal

/-! ### The cells of `∂K_1 = ∂I ⊗ CPcell` -/

section Bdry1

variable (m : ℕ)

/-- The cells of `∂K_1` have even degree (a vertex times a cell of `CPcell`). -/
theorem bdry1_deg (y : (cubeCP.bdry m 1).X) : (cubeCP.bdry m 1).deg y = 2 * (y.1.2 : ℕ) := by
  obtain ⟨⟨⟨x₀, ⟨⟩⟩, c⟩, ⟨t, ht⟩⟩ := y
  obtain rfl : t = 0 := Subsingleton.elim _ _
  rcases ht with h | h <;>
  · change x₀ = _ at h
    subst h
    change 0 + (cube (m + 1) 0).deg () + 2 * (c : ℕ) = 2 * (c : ℕ)
    rw [show (cube (m + 1) 0).deg () = 0 from rfl]
    simp

theorem bdry1_d : (cubeCP.bdry m 1).d = 0 := by
  ext y y'
  by_contra h
  have := (cubeCP.bdry m 1).d_deg y y' h
  rw [bdry1_deg, bdry1_deg] at this
  omega

/-- The cell `v₊ ⊗ c` of the positive end. -/
def bdry1Pt (c : CPcell.X) : (cubeCP.bdry m 1).X :=
  ⟨((.inl (Fin.last (m + 1)), ()), c), ⟨0, Or.inr rfl⟩⟩

theorem bdry1Pt_inj {c c' : CPcell.X} (h : bdry1Pt m c = bdry1Pt m c') : c = c' :=
  (Prod.mk.inj (congrArg Subtype.val h)).2

/-- The inclusion `pt ⊗ CPcell → ∂K_1` of the positive end. -/
def bdry1Incl : Hom CPcell (cubeCP.bdry m 1) where
  f := Matrix.of fun y c ↦ if y = bdry1Pt m c then 1 else 0
  deg0 y c h := by
    have hy : y = bdry1Pt m c := by by_contra h'; exact h (by simp [h'])
    subst hy
    rw [bdry1_deg]
    simp [bdry1Pt]
  comm := by rw [bdry1_d]; simp

/-- The projection `∂K_1 → pt ⊗ CPcell` onto the positive end. -/
def bdry1Proj : Hom (cubeCP.bdry m 1) CPcell where
  f := Matrix.of fun c y ↦ if y = bdry1Pt m c then 1 else 0
  deg0 c y h := by
    have hy : y = bdry1Pt m c := by by_contra h'; exact h (by simp [h'])
    subst hy
    rw [bdry1_deg]
    simp [bdry1Pt]
  comm := by rw [bdry1_d]; simp

theorem bdry1Proj_mul_incl : (bdry1Proj m).f * (bdry1Incl m).f = 1 := by
  ext c c'
  rw [Matrix.mul_apply, Finset.sum_eq_single (bdry1Pt m c)]
  · by_cases h : c = c'
    · subst h; simp [bdry1Proj, bdry1Incl]
    · have hne : bdry1Pt m c ≠ bdry1Pt m c' := fun h' ↦ h (bdry1Pt_inj m h')
      simp [bdry1Proj, bdry1Incl, one_apply_ne h, hne]
  · intro y _ hy
    simp [bdry1Proj, hy]
  · simp

/-- `1 - i t` is the projection onto the cells off the positive end. -/
theorem one_sub_incl_mul_proj_apply (y y' : (cubeCP.bdry m 1).X) :
    ((1 : Matrix (cubeCP.bdry m 1).X (cubeCP.bdry m 1).X ℚ) - (bdry1Incl m).f * (bdry1Proj m).f) y y' =
      if y = y' ∧ y.1.1.1 ≠ .inl (Fin.last (m + 1)) then 1 else 0 := by
  rw [Matrix.sub_apply, Matrix.mul_apply]
  by_cases hP : y.1.1.1 = .inl (Fin.last (m + 1))
  · have hy : y = bdry1Pt m y.1.2 := by
      obtain ⟨⟨⟨x₀, ⟨⟩⟩, c⟩, hb⟩ := y
      change x₀ = _ at hP
      subst hP
      rfl
    rw [Finset.sum_eq_single y.1.2]
    · simp only [bdry1Incl, bdry1Proj, of_apply]
      by_cases hyy : y = y'
      · subst hyy
        simp [hP, ← hy]
      · simp [one_apply_ne hyy, hyy, ← hy, Ne.symm hyy]
    · intro c _ hc
      simp only [bdry1Incl, of_apply]
      rw [ite_eq_right (fun h ↦ hc ((bdry1Pt_inj m (hy.symm.trans h)).symm)), zero_mul]
    · simp
  · rw [Finset.sum_eq_zero fun c _ ↦ by
      simp only [bdry1Incl, of_apply]
      rw [ite_eq_right (fun h ↦ hP (by rw [h]; rfl)), zero_mul]]
    by_cases hyy : y = y'
    · subst hyy; simp [hP]
    · simp [one_apply_ne hyy, hyy]

/-- The boundary structure of `∂K_1` at the positive end is `φ_CP`. -/
theorem bdry1_bdHom_pt (c c' : CPcell.X) :
    defect ((cube (m + 1) 1).tensor CPcell) (1 + 3 + 1) (cubeTop_dimLE m 1) (cubeTop m 1)
      (bdry1Pt m c).1 (bdry1Pt m c').1 = CPcell.φ.f c c' :=
  defect_cubeTop_one_last m c c'

theorem bdry1_neg_end {y : (cubeCP.bdry m 1).X} (h : y.1.1.1 ≠ .inl (Fin.last (m + 1))) :
    y.1.1 = (.inl 0, ()) := by
  obtain ⟨⟨⟨x₀, ⟨⟩⟩, c⟩, ⟨t, ht⟩⟩ := y
  obtain rfl : t = 0 := Subsingleton.elim _ _
  rcases ht with h' | h'
  · change x₀ = _ at h'
    subst h'
    rfl
  · exact absurd h' h

theorem bdry1Proj_conj (M : Matrix (cubeCP.bdry m 1).X (cubeCP.bdry m 1).X ℚ) (c c' : CPcell.X) :
    ((bdry1Proj m).f * M * ((bdry1Proj m).f)ᵀ) c c' = M (bdry1Pt m c) (bdry1Pt m c') := by
  rw [Matrix.mul_apply, Finset.sum_eq_single (bdry1Pt m c')]
  · rw [transpose_apply, Matrix.mul_apply, Finset.sum_eq_single (bdry1Pt m c)]
    · simp [bdry1Proj]
    · intro y _ hy; simp [bdry1Proj, hy]
    · simp
  · intro y _ hy; simp [bdry1Proj, hy]
  · simp

end Bdry1

namespace CubeGeom

open ControlledSeq

variable {r : ℝ} (hr : 0 < r) (n : ℕ) (h1 : 1 ≤ n)

variable (r) in
/-- The labels `ℓ_i` of the positive end point `v₊` of the last edge. -/
def endLabel (i : ℕ) : RoundSphere n := cubeLabel r (germMesh i) n 1 (.inl (Fin.last _), ())

/-- The inclusion of the positive end `pt ⊗ CPcell → ∂K_1`, controlled (propagation `0`). -/
def endIncl : ControlledSeq.Hom (cpConst (endLabel r n)) (facePair hr n 1 h1).Bd where
  f i := bdry1Incl (mBox r (germMesh i))
  tendsto := tendsto_zero_of_forall_eq_zero fun i ↦ le_antisymm (prop_le_iff.mpr fun y c h ↦ by
    have hy : y = bdry1Pt _ c := by
      by_contra h'
      exact h (ite_eq_right h')
    subst hy
    change edist (endLabel r n i) (endLabel r n i) ≤ 0
    rw [edist_self]) bot_le

/-- The projection `∂K_1 → pt ⊗ CPcell` onto the positive end, controlled. -/
def endProj : ControlledSeq.Hom (facePair hr n 1 h1).Bd (cpConst (endLabel r n)) where
  f i := bdry1Proj (mBox r (germMesh i))
  tendsto := tendsto_zero_of_forall_eq_zero fun i ↦ le_antisymm (prop_le_iff.mpr fun c y h ↦ by
    have hy : y = bdry1Pt _ c := by
      by_contra h'
      exact h (ite_eq_right h')
    subst hy
    change edist (endLabel r n i) (endLabel r n i) ≤ 0
    rw [edist_self]) bot_le

theorem endProj_comp_incl :
    (endProj hr n h1).comp (endIncl hr n h1) = ControlledSeq.Hom.id _ :=
  Hom.ext_f fun _ ↦ BasedComplex.Hom.ext (bdry1Proj_mul_incl _)

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H (RoundSphere n)] [@IsIsometricSMul H (RoundSphere n) _
    (@SemigroupAction.toSMul _ _ _ MulAction.toSemigroupAction)]

/-- The realized boundary structure of `∂K_1` restricted to the positive end is `φ_CP`. -/
theorem end_dual_eq :
    dualHom (asymptoticObjInvolution π (RoundSphere n)) (((facePair hr n 1 h1).N : ℕ) : ℤ)
      ((endProj hr n h1).toComplex π) ≫
      dualityMap π (facePair hr n 1 h1).hBd (facePair hr n 1 h1).bdHom ≫
        (endProj hr n h1).toComplex π =
    dualityMap π (cpConst_dimLE (endLabel r n)) (cpConstDuality (endLabel r n)).hom := by
  rw [dualityMap_comp_toComplex, dualHom_toComplex_comp_dualityMap π (facePair hr n 1 h1).hBd
    (cpConst_dimLE _)]
  refine dualityMap_congr π _ fun i ↦ ?_
  ext c c'
  change ((bdry1Proj (mBox r (germMesh i))).f *
    (@id (Matrix (cubeCP.bdry (mBox r (germMesh i)) 1).X (cubeCP.bdry (mBox r (germMesh i)) 1).X ℚ)
      ((facePair hr n 1 h1).bdHom.f i).f) *
    ((bdry1Proj (mBox r (germMesh i))).f)ᵀ) c c' = CPcell.φ.f c c'
  exact (bdry1Proj_conj _ _ c c').trans (bdry1_bdHom_pt _ c c')

section Supports

variable (hr1 : r ≤ 1)

include hr hr1 h1

/-- The positive end point lies near `P` (G8). -/
theorem endLabel_near {P : Set (RoundSphere n)} (hPe : chartV '' cubeEndV r r ⊆ P) :
    (cpConst (endLabel r n)).LabelsNear P :=
  (labelsNear_of_face hr hr1 n (A := cpConst (endLabel r n)) (j := 1)
    (fun _ _ ↦ (.inl (Fin.last _), ())) (fun _ _ ↦ rfl)
    (fun _ x ↦ x = (.inl (Fin.last _), ())) (fun _ _ ↦ rfl) (cubeEndV r r) (by
      filter_upwards [clampV_mem_end hr hr1 h1] with i hi x hx
      subst hx
      exact hi.1)).mono hPe

/-- The negative end point lies near `Q` (G8). -/
theorem endQ_tendsto {Q : Set (RoundSphere n)} (hQe : chartV '' cubeEndV r (-r) ⊆ Q) :
    Tendsto (fun i ↦ infEDist (cubeLabel r (germMesh i) n 1 (.inl 0, ())) Q) atTop (𝓝 0) :=
  tendsto_zero_of_le (tendsto_cubeLabel hr hr1 n 1 (fun _ x ↦ x = (.inl 0, ())) (cubeEndV r (-r))
    (by
      filter_upwards [clampV_mem_end hr hr1 h1] with i hi x hx
      subst hx
      exact hi.2)) fun i ↦ (infEDist_anti hQe).trans
    (le_iSup₂_of_le (f := fun x (_ : x = ((.inl 0, ()) : (cube (mBox r (germMesh i) + 1) 1).X)) ↦
      infEDist (cubeLabel r (germMesh i) n 1 x) (chartV '' cubeEndV r (-r))) (.inl 0, ()) rfl le_rfl)

end Supports

/-! ### The last stage -/

/-- **The last stage of the flag**: `projSep` of the level `[∂K_1]` to `𝒜_P`, included into
`𝒜(Sⁿ)`, is the class `[pt ⊗ CPcell]` of the constant sequence at the positive end point. -/
theorem endStep (hr1 : r ≤ 1) (𝕃 : LowerLTheory) {P Q Y₀ : Set (RoundSphere n)}
    (hP : IsClosedInv H P) (hQ : IsClosedInv H Q) (hY₀ : IsClosedInv H Y₀) (PY : P ⊆ Y₀)
    (QY : Q ⊆ Y₀) (YPQ : Y₀ ⊆ P ∪ Q) (PQ : Disjoint P Q)
    (hYe : chartV '' cubeBdryV r (n - 1) ⊆ Y₀) (hPe : chartV '' cubeEndV r r ⊆ P)
    (hQe : chartV '' cubeEndV r (-r) ⊆ Q) :
    𝕃.map (supportKaroubiFiltration π P).incl 4 (projSep 𝕃 hP hQ PY QY YPQ PQ 4
      (𝕃.cls _ 4 (Lconc.cls (A := (supportKaroubiFiltration π Y₀).sub) (N := 4)
        ((levelAmb hr n π 1 h1).lift (SeqCut.supp_mapC π hY₀
          ((labelsNear_bd hr hr1 n 1 h1).mono hYe)))))) =
      𝕃.cls _ 4 (Lconc.cls ((cpConstDuality (endLabel r n)).symPoincare π)) := by
  have hnP := endLabel_near hr n h1 hr1 hPe
  have hCP : ∀ r', (supportKaroubiFiltration π Y₀).U
      (((cpConstDuality (endLabel r n)).symPoincare π).C.X r') :=
    SeqCut.supp_mapC π hY₀ (hnP.mono PY)
  have hL0 : ∀ r', (supportKaroubiFiltration π Y₀).U ((levelAmb hr n π 1 h1).C.X r') :=
    SeqCut.supp_mapC π hY₀ ((labelsNear_bd hr hr1 n 1 h1).mono hYe)
  set P' : SymPoincare (supportKaroubiFiltration π Y₀).sub.inv 4 :=
    (levelAmb hr n π 1 h1).lift hL0 with hP'def
  let Q' : SymPoincare (supportKaroubiFiltration π Y₀).sub.inv 4 :=
    ((cpConstDuality (endLabel r n)).symPoincare π).lift hCP
  let t : P'.C ⟶ Q'.C :=
    liftHom ((asymptoticQuotInv π (RoundSphere n)).mapH ((endProj hr n h1).toComplex π))
  let i : Q'.C ⟶ P'.C :=
    liftHom ((asymptoticQuotInv π (RoundSphere n)).mapH ((endIncl hr n h1).toComplex π))
  have hp : P'.p = 𝟙 _ := SymPoincare.lift_p_eq_id _ _ (by
    change (asymptoticQuotInv π (RoundSphere n)).mapH (𝟙 _) = _
    exact CategoryTheory.Functor.map_id _ _)
  have hq : Q'.p = 𝟙 _ := SymPoincare.lift_p_eq_id _ _ (by
    change (asymptoticQuotInv π (RoundSphere n)).mapH (𝟙 _) = _
    exact CategoryTheory.Functor.map_id _ _)
  have hit : i ≫ t = 𝟙 _ := by
    ext r'
    apply ObjectProperty.hom_ext
    change AsymptoticCategory.functor.map (((endIncl hr n h1).toComplex π).f r') ≫
      AsymptoticCategory.functor.map (((endProj hr n h1).toComplex π).f r') = 𝟙 _
    rw [← CategoryTheory.Functor.map_comp, ← HomologicalComplex.comp_f, ← Hom.toComplex_comp,
      endProj_comp_incl, Hom.toComplex_id]
    exact CategoryTheory.Functor.map_id _ _
  have hc : ∀ r', FactorsThrough (supportRestrictFiltration π Q Y₀).U (𝟙 _ - t.f r' ≫ i.f r') := by
    intro r'
    refine (KaroubiFiltration.factorsThrough_restrict_iff (supportKaroubiFiltration π Q)
      (V := (supportKaroubiFiltration π Y₀).U)
      (fun _ h ↦ AsymptoticObject.IsSupported.mono QY h) _).mpr ?_
    have := AsymptoticCategory.functor_additive (π := π) (X := RoundSphere n)
    have e : (𝟙 _ - t.f r' ≫ i.f r').hom = AsymptoticCategory.functor.map
        (hom (A := (facePair hr n 1 h1).Bd) (B := (facePair hr n 1 h1).Bd) π
          (fun i ↦ 1 - ((endIncl hr n h1).f i).f * ((endProj hr n h1).f i).f)
          (PropTendsto.one.sub ((endIncl hr n h1).tendsto.mul (endProj hr n h1).tendsto)) r' r') := by
      rw [SeqCut.hom_sub π _ _ PropTendsto.one
        ((endIncl hr n h1).tendsto.mul (endProj hr n h1).tendsto), CategoryTheory.Functor.map_sub,
        hom_one, CategoryTheory.Functor.map_id]
      change 𝟙 (AsymptoticCategory.functor.obj (((facePair hr n 1 h1).Bd.toComplex π).X r')) -
        AsymptoticCategory.functor.map (((endProj hr n h1).toComplex π).f r') ≫
        AsymptoticCategory.functor.map (((endIncl hr n h1).toComplex π).f r') = _
      rw [← CategoryTheory.Functor.map_comp, ← HomologicalComplex.comp_f, ← Hom.toComplex_comp]
      rfl
    rw [e]
    refine inIdeal_hom π _ _ r' r' hQ.2 (tendsto_zero_of_le (endQ_tendsto hr n h1 hr1 hQe)
      fun i' ↦ iSup_le fun κ ↦ iSup_le fun σ ↦ iSup_le fun hne ↦ ?_)
    change ((1 : Matrix (cubeCP.bdry (mBox r (germMesh i')) 1).X
      (cubeCP.bdry (mBox r (germMesh i')) 1).X ℚ) -
      (bdry1Incl (mBox r (germMesh i'))).f * (bdry1Proj (mBox r (germMesh i'))).f) κ σ ≠ 0 at hne
    rw [one_sub_incl_mul_proj_apply _ κ σ] at hne
    split_ifs at hne with hκσ
    · obtain ⟨rfl, hκ⟩ := hκσ
      rw [max_self]
      change infEDist (cubeLabel r (germMesh i') n 1 κ.1.1) Q ≤ _
      rw [bdry1_neg_end _ hκ]
    · exact absurd rfl hne
  have hφ : dualHom (supportKaroubiFiltration π Y₀).sub.inv 4 t ≫ P'.φ ≫ t = Q'.φ := by
    ext r'
    apply ObjectProperty.hom_ext
    have h := congrArg (fun g ↦ (asymptoticQuotInv π (RoundSphere n)).F.map
      (HomologicalComplex.Hom.f g r')) (end_dual_eq hr n h1 π)
    simp only [HomologicalComplex.comp_f, CategoryTheory.Functor.map_comp] at h
    refine Eq.trans ?_ h
    rw [HomologicalComplex.comp_f, HomologicalComplex.comp_f,
      ObjectProperty.FullSubcategory.comp_hom, ObjectProperty.FullSubcategory.comp_hom]
    congr 1
  have hcls := Lconc.cls_eq_of_isometric (SymPoincare.isometric_proj_of_split
    (supportRestrictFiltration π Q Y₀) P' Q' hp hq t i hit hc hφ)
  let CPP : SymPoincare (supportKaroubiFiltration π P).sub.inv 4 :=
    ((cpConstDuality (endLabel r n)).symPoincare π).lift (SeqCut.supp_mapC π hP hnP)
  have key : 𝕃.map (supportRestrictFiltration π Q Y₀).proj 4 (𝕃.cls _ 4 (Lconc.cls P')) =
      𝕃.map (supportRestrictFiltration π Q Y₀).proj 4
        (𝕃.map (supportIncl PY) 4 (𝕃.cls _ 4 (Lconc.cls CPP))) := by
    rw [← 𝕃.cls_map, ← 𝕃.cls_map, ← 𝕃.cls_map, Lconc.map_cls, Lconc.map_cls, Lconc.map_cls]
    exact congrArg (𝕃.cls _ 4) hcls
  have hsep : projSep 𝕃 hP hQ PY QY YPQ PQ 4 (𝕃.cls _ 4 (Lconc.cls P')) =
      𝕃.cls _ 4 (Lconc.cls CPP) := by
    rw [← projSep_incl 𝕃 hP hQ PY QY YPQ PQ 4 (𝕃.cls _ 4 (Lconc.cls CPP))]
    simp only [projSep, LowerLTheory.projSepOf, AddMonoidHom.comp_apply]
    exact congrArg _ key
  rw [hsep, ← 𝕃.cls_map, Lconc.map_cls]
  rfl

end CubeGeom

end HSFormal.Cubical.BasedComplex

end
end

end _Consolidated_011

-- Source: HSFormal.Cubical.CubeCutSteps
section _Consolidated_012

@[expose] public section

/-!
# The cut steps of the cube flag and `PinchSignature` (cubical module C8, Lemma 11.2)

For control data `cd` (radius `r = r_Q`, sphere `Sⁿ`, scalar group `C_p`) the classes
`x k = [∂K_{k+1}] ∈ L_{k+4}(𝒜_{Y k}(Sⁿ))` of the levels of the cube flag (`CubeLevels`) satisfy
the exterior cut equation (`extStep_cube`), the hemisphere cut equations (`mvStep_cube`) and the
last stage (`endStep`, `EndClass`): **`cubeCutSteps : CubeCutSteps' 𝕃 cd`**, hence
**`pinchSignature : PinchSignature (fibreSignatureOf 𝕃 cubeFlagChoice) manifoldGerm`**
(`pinchSignature_of_cutSteps'`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix Metric Topology HSFormal.RoundSphere HSFormal.LTheory CategoryTheory
  HSFormal.Cubical HSFormal.Cubical.BasedComplex HSFormal.Cubical.BasedComplex.CubeGeom
  AsymptoticCategory
open scoped ENNReal

namespace LTheory.CutFlag

variable {H : Type} [Group H] {X : Type} [MulAction H X] [PseudoEMetricSpace X] [CompactSpace X]
  [IsIsometricSMul H X] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) (𝕃 : LowerLTheory) {Z : Set X} {m : ℕ} (F : CutFlag H X Z m)

theorem mvCut_castDeg (k : ℕ) {d n₁ n₂ : ℤ} (h : n₁ = n₂) (h₁ : d = n₁ + 1) (h₂ : d = n₂ + 1)
    (y : 𝕃.L (F.C π (k + 1)) d) :
    F.mvCut π 𝕃 k n₂ (𝕃.castDeg _ h₂ y) = 𝕃.castDeg _ h (F.mvCut π 𝕃 k n₁ (𝕃.castDeg _ h₁ y)) := by
  subst h
  rfl

theorem cut_castDeg {d n₁ n₂ : ℤ} (h : n₁ = n₂) (h₁ : d = n₁ + 1) (h₂ : d = n₂ + 1)
    (y : 𝕃.L (exteriorInvCat π Z) d) :
    F.cut π 𝕃 n₂ (𝕃.castDeg _ h₂ y) = 𝕃.castDeg _ h (F.cut π 𝕃 n₁ (𝕃.castDeg _ h₁ y)) := by
  subst h
  rfl

end LTheory.CutFlag

theorem LTheory.LowerLTheory.castDeg_self (𝕃 : LowerLTheory) (A : InvCat) {n : ℤ} (h : n = n)
    (x : 𝕃.L A n) : 𝕃.castDeg A h x = x := rfl

theorem CubeGeom.cast_levelAmb {r : ℝ} (hr : 0 < r) {n : ℕ} {H : Type} [Group H] {G : ℕ → Type}
    [∀ i, Group (G i)] [∀ i, Fintype (G i)] (π : ∀ i, G i →* H) [MulAction H (RoundSphere n)]
    [@IsIsometricSMul H (RoundSphere n) _
    (@SemigroupAction.toSMul _ _ _ MulAction.toSemigroupAction)]
    (𝕃 : LowerLTheory) {Y : Set (RoundSphere n)} {d : ℤ}
    (j j' : ℕ) (h : j = j') (hj : j ≤ n) (hj' : j' ≤ n)
    (hS : ∀ r', (supportKaroubiFiltration π Y).U ((levelAmb hr n π j hj).C.X r'))
    (hS' : ∀ r', (supportKaroubiFiltration π Y).U ((levelAmb hr n π j' hj').C.X r'))
    (e : ((((facePair hr n j hj).N : ℕ)) : ℤ) = d) (e' : ((((facePair hr n j' hj').N : ℕ)) : ℤ) = d) :
    𝕃.castDeg _ e (𝕃.cls (supportKaroubiFiltration π Y).sub _
      (Lconc.cls ((levelAmb hr n π j hj).lift hS))) =
    𝕃.castDeg _ e' (𝕃.cls (supportKaroubiFiltration π Y).sub _
      (Lconc.cls ((levelAmb hr n π j' hj').lift hS'))) := by
  subst h
  rfl

namespace ControlData

variable {p : ℕ} (cd : ControlData p) (𝕃 : LowerLTheory)

theorem cubeFlag_Y (k : ℕ) :
    cd.cubeFlag.Y k = chartV '' cubeBdryV cd.cubeRadius (cd.n - (k + 1)) := by
  change chartV '' cubeBdryV cd.cubeRadius (cd.n - 1 - k) = _
  rw [show cd.n - 1 - k = cd.n - (k + 1) by omega]

theorem cubeFlag_hY (k : ℕ) : IsClosedInv cd.Cp (cd.cubeFlag.Y k) :=
  cd.isClosedInv_of_isClosed (isClosed_image_chartV (isClosed_cubeBdryV _)
    fun _ hv ↦ cubeFaceV_subset _ hv.1)

/-- The level class `[∂K_{k+1}] ∈ L(𝒜_{Y k}(Sⁿ))`. -/
def levelCls (k : ℕ) (hk : k + 1 ≤ cd.n) :
    𝕃.L (cd.cubeFlag.C (scalarHom cd.Cp) k) ((((facePair cd.cubeRadius_pos cd.n (k + 1) hk).N : ℕ) : ℤ)) :=
  𝕃.cls _ _ (Lconc.cls ((levelAmb cd.cubeRadius_pos cd.n (scalarHom cd.Cp) (k + 1) hk).lift
    (SeqCut.supp_mapC (scalarHom cd.Cp) (cd.cubeFlag_hY k)
      ((labelsNear_bd cd.cubeRadius_pos cd.cubeRadius_le_one cd.n (k + 1) hk).mono
        (cd.cubeFlag_Y k).symm.subset))))

theorem levelDeg (k : ℕ) (hk : k + 1 ≤ cd.n) :
    ((((facePair cd.cubeRadius_pos cd.n (k + 1) hk).N : ℕ) : ℤ)) = (k : ℤ) + 4 := by
  change (((k + 1 + 3 : ℕ)) : ℤ) = _
  push_cast
  ring

/-- **The classes of the cut steps**: `x k = [∂K_{k+1}]` for `k ≤ n - 1`. -/
def cubeX (k : ℕ) : 𝕃.L (cd.cubeFlag.C (scalarHom cd.Cp) k) ((k : ℤ) + 4) :=
  if hk : k + 1 ≤ cd.n then 𝕃.castDeg _ (cd.levelDeg k hk) (cd.levelCls 𝕃 k hk) else 0

theorem cubeX_of_le (k : ℕ) (hk : k + 1 ≤ cd.n) :
    cd.cubeX 𝕃 k = 𝕃.castDeg _ (cd.levelDeg k hk) (cd.levelCls 𝕃 k hk) :=
  dite_eq_left hk

/-- **The hemisphere cut equations** for `k < n - 1` (`mvStep_cube`). -/
theorem cubeX_mvCut (k : ℕ) (hk : k < cd.n - 1) :
    cd.cubeFlag.mvCut (scalarHom cd.Cp) 𝕃 k ((k : ℤ) + 4)
      (𝕃.castDeg _ (LowerLTheory.natDeg_succ k 4) (cd.cubeX 𝕃 (k + 1))) =
    (-𝕃.bsign ((k + 4 : ℕ) : ℤ)) • cd.cubeX 𝕃 k := by
  have hk2 : k + 2 ≤ cd.n := by omega
  have hstep : cd.cubeFlag.mvCut (scalarHom cd.Cp) 𝕃 k ((k + 4 : ℕ) : ℤ)
      (𝕃.castDeg _ (rfl : ((((facePair cd.cubeRadius_pos cd.n (k + 1 + 1) (by omega)).N : ℕ) : ℤ)) =
        ((k + 4 : ℕ) : ℤ) + 1) (cd.levelCls 𝕃 (k + 1) (by omega))) =
      (-𝕃.bsign ((k + 4 : ℕ) : ℤ)) • cd.levelCls 𝕃 k (by omega) := by
    have ha := cd.cubeFlag.ha k
    have hb := cd.cubeFlag.hb k
    exact mvStep_cube cd.cubeRadius_pos cd.n (scalarHom cd.Cp) cd.cubeRadius_le_one 𝕃 k hk2 ha hb
      (cd.cubeFlag_hY k) (cd.cubeFlag_hY (k + 1)) (cd.cubeFlag.succ k) (cd.cubeFlag.inter k)
      (cd.cubeFlag_Y k).symm.subset (cd.cubeFlag_Y (k + 1)).symm.subset
      (by
        change chartV '' cubeRestV cd.cubeRadius (cd.n - (k + 2)) ⊆
          chartV '' cubeRestV cd.cubeRadius (cd.n - 2 - k)
        rw [show cd.n - 2 - k = cd.n - (k + 2) by omega])
      (by
        change chartV '' cubeFaceV cd.cubeRadius (cd.n - (k + 1)) ⊆
          chartV '' cubeFaceV cd.cubeRadius (cd.n - 1 - k)
        rw [show cd.n - 1 - k = cd.n - (k + 1) by omega])
  rw [cd.cubeX_of_le 𝕃 (k + 1) (by omega), cd.cubeX_of_le 𝕃 k (by omega), 𝕃.castDeg_trans,
    LTheory.CutFlag.mvCut_castDeg (scalarHom cd.Cp) 𝕃 cd.cubeFlag k
      (d := (((facePair cd.cubeRadius_pos cd.n (k + 1 + 1) (by omega)).N : ℕ) : ℤ))
      (show ((k + 4 : ℕ) : ℤ) = (k : ℤ) + 4 by push_cast; ring) rfl]
  refine (congrArg (𝕃.castDeg _ _) hstep).trans ?_
  rw [Units.smul_def]
  exact (map_zsmul _ _ _).trans (Units.smul_def _ _).symm

theorem cubeBdry_zero_subset :
    chartV '' cubeBdryV cd.cubeRadius (cd.n - cd.n) ⊆ cd.cubeFlag.A ∩ cd.cubeFlag.B := by
  rintro _ ⟨v, ⟨hv, i, -, hi⟩, rfl⟩
  rw [Nat.sub_self] at hv
  refine ⟨fun w hw ↦ ?_, ⟨v, hv, rfl⟩⟩
  rw [chartV_injective hw]
  calc cd.cubeRadius = |v i| := hi.symm
    _ = ‖v i‖ := (Real.norm_eq_abs _).symm
    _ ≤ ‖v‖ := norm_le_pi_norm v i

/-- **The exterior cut equation** (`extStep_cube`). -/
theorem cubeX_cut :
    cd.cubeFlag.cut (scalarHom cd.Cp) 𝕃 (((cd.n - 1 : ℕ) : ℤ) + 4)
      (𝕃.castDeg _ cd.N_eq (germClass 𝕃 cd)) =
    (-𝕃.bsign ((cd.n + 3 : ℕ) : ℤ)) • cd.cubeX 𝕃 (cd.n - 1) := by
  have hn := cd.n_pos
  have hk : cd.n - 1 + 1 ≤ cd.n := by omega
  have hg : germClass 𝕃 cd = 𝕃.cls _ cd.N (Lconc.cls
      (((germDual cd.n).toAsymptotic (scalarHom cd.Cp)).map
        (supportKaroubiFiltration (scalarHom cd.Cp) cd.Z₀).proj)) := by
    rw [germClass, manifoldGerm_def, Lconc.map_cls]
    rfl
  have hYe : chartV '' cubeBdryV cd.cubeRadius (cd.n - cd.n) ⊆ cd.cubeFlag.Y (cd.n - 1) := by
    rw [cd.cubeFlag_Y, show cd.n - (cd.n - 1 + 1) = cd.n - cd.n by omega]
  have hstep : cd.cubeFlag.cut (scalarHom cd.Cp) 𝕃 ((cd.n + 3 : ℕ) : ℤ)
      (𝕃.castDeg _ (rfl : cd.N = ((cd.n + 3 : ℕ) : ℤ) + 1) (germClass 𝕃 cd)) =
      (-𝕃.bsign ((cd.n + 3 : ℕ) : ℤ)) • 𝕃.cls _ ((cd.n + 3 : ℕ) : ℤ) (Lconc.cls
        ((levelAmb cd.cubeRadius_pos cd.n (scalarHom cd.Cp) cd.n le_rfl).lift
          (SeqCut.supp_mapC (scalarHom cd.Cp) (cd.cubeFlag_hY (cd.n - 1))
            ((labelsNear_bd cd.cubeRadius_pos cd.cubeRadius_le_one cd.n cd.n le_rfl).mono
              hYe)))) := by
    rw [hg]
    exact extStep_cube cd.cubeRadius_pos cd.n (scalarHom cd.Cp) cd.cubeRadius_le_one 𝕃
      cd.cubeFlag.hA cd.cubeFlag.hB cd.cubeFlag.hZ (cd.cubeFlag_hY (cd.n - 1)) cd.cubeFlag.cover
      cd.cubeFlag.ZA cd.cubeFlag.ZB cd.cubeFlag.top (fun _ hz ↦ hz)
      (by
        change chartV '' cubeFaceV cd.cubeRadius (cd.n - cd.n) ⊆
          chartV '' cubeFaceV cd.cubeRadius 0
        rw [Nat.sub_self])
      cd.cubeBdry_zero_subset hYe
  rw [LTheory.CutFlag.cut_castDeg (scalarHom cd.Cp) 𝕃 cd.cubeFlag (d := cd.N)
    (show ((cd.n + 3 : ℕ) : ℤ) = ((cd.n - 1 : ℕ) : ℤ) + 4 by omega) rfl]
  refine (congrArg (𝕃.castDeg _ _) hstep).trans ?_
  rw [Units.smul_def, map_zsmul, ← Units.smul_def, cd.cubeX_of_le 𝕃 (cd.n - 1) hk]
  congr 1
  exact CubeGeom.cast_levelAmb cd.cubeRadius_pos (scalarHom cd.Cp) 𝕃 _ _ (by omega) _ _ _ _ _ _

/-- **The last stage** (`endStep`, `EndClass`): `σ_tail` of the positive end of `[∂K_1]`. -/
theorem cubeX_last :
    IsSignTail (𝕃.σtail (scalarHom cd.Cp)
      (𝕃.map ((supportKaroubiFiltration (scalarHom cd.Cp) cd.cubeFlag.P).incl ≫
        forgetControl (scalarHom cd.Cp) (RoundSphere cd.n)) 4
        (projSep 𝕃 cd.cubeFlag.hP cd.cubeFlag.hQ cd.cubeFlag.PY cd.cubeFlag.QY cd.cubeFlag.YPQ
          cd.cubeFlag.PQ 4 (𝕃.castDeg _ (by simp) (cd.cubeX 𝕃 0))))) := by
  have h1 : 1 ≤ cd.n := cd.n_pos
  have hYe : chartV '' cubeBdryV cd.cubeRadius (cd.n - 1) ⊆ cd.cubeFlag.Y 0 := by
    rw [cd.cubeFlag_Y]
  have hz := endStep cd.cubeRadius_pos cd.n h1 (scalarHom cd.Cp) cd.cubeRadius_le_one 𝕃
    cd.cubeFlag.hP cd.cubeFlag.hQ (cd.cubeFlag_hY 0) cd.cubeFlag.PY cd.cubeFlag.QY
    cd.cubeFlag.YPQ cd.cubeFlag.PQ hYe le_rfl le_rfl
  have hx0 : 𝕃.castDeg _ (by simp) (cd.cubeX 𝕃 0) =
      𝕃.cls _ 4 (Lconc.cls (A := (supportKaroubiFiltration (scalarHom cd.Cp) (cd.cubeFlag.Y 0)).sub)
        (N := 4) ((levelAmb cd.cubeRadius_pos cd.n (scalarHom cd.Cp) 1 h1).lift
          (SeqCut.supp_mapC (scalarHom cd.Cp) (cd.cubeFlag_hY 0)
            ((labelsNear_bd cd.cubeRadius_pos cd.cubeRadius_le_one cd.n 1 h1).mono hYe)))) := by
    rw [cd.cubeX_of_le 𝕃 0 (by omega), 𝕃.castDeg_trans]
    rfl
  rw [hx0]
  exact 𝕃.isSignTail_σtail_map_forgetControl_cpConst _ _ (endLabel cd.cubeRadius cd.n) 1
    (by rw [one_smul]; exact hz)

/-- **The cut steps of Lemma 11.2 on the cube flag.** -/
def cubeCutSteps : CubeCutSteps' 𝕃 cd where
  x := cd.cubeX 𝕃
  u₀ := -𝕃.bsign ((cd.n + 3 : ℕ) : ℤ)
  u k := -𝕃.bsign ((k + 4 : ℕ) : ℤ)
  cut := cd.cubeX_cut 𝕃
  mvCut k hk := cd.cubeX_mvCut 𝕃 k hk
  last := cd.cubeX_last 𝕃

end ControlData

variable (𝕃 : LowerLTheory)

/-- **`PinchSignature`** (Lemma 11.2, (11.4)–(11.5)) for the cube flag and the cubical manifold
germ, for every lower L-theory. -/
theorem pinchSignature : PinchSignature (fibreSignatureOf 𝕃 cubeFlagChoice) manifoldGerm :=
  pinchSignature_of_cutSteps' 𝕃 fun _ _ cd ↦ ⟨cd.cubeCutSteps 𝕃⟩

end HSFormal

end
end

end _Consolidated_012
