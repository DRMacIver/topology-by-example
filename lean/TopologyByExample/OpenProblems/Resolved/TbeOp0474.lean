/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.GaugeRescale
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.UniformSpace.CompactConvergence
public import Mathlib.Topology.Connected.PathConnected
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.Consolidated.GeneralLayer036
public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# The Hilbert cube is M-compact

The homeomorphism group of the Hilbert cube `ℕ → unitInterval`, with the compact-open topology, is
a minimal topological group: the positive answer to Dikranjan–Megrelishvili, *Recent Progress in
General Topology III*, Question 4.32 (p. 264), attributed there to Uspenskij.

## Idea of the proof

Suppose a coarser Hausdorff group topology is given, with neighbourhood filter `F` at the identity.
It suffices to show that for each finite set of coordinates and each positive tolerance, some
member of `F` consists entirely of maps moving those coordinates by less than that tolerance
at every point.

* If this fails, compactness gives two distinct points which every member of `F` brings together;
  by Keller homogeneity one of them may be taken to be the centre of the cube.
* The two ends of a segment along the first coordinate are then joined inside an open set near the
  segment whose support group lies in a prescribed neighbourhood, so whole segments can be
  compressed. A spare coordinate records the position along the segment.
* Flows along the first coordinate show that the compact sets which can be compressed in this way
  are closed under finite unions and homeomorphic images, and contain all points and all coordinate
  blocks (by induction, squeezing intervals of alternating parity).
* Finally a Möbius transformation of the ball, which is homeomorphic to the finite cube, pushes half
  of a cube into a corner. This puts a fixed non-trivial flow into every member of `F`,
  contradicting the Hausdorff property.

The argument using paths and compressions was inspired by J. de la Nuez González,
arXiv:2303.11227, §5 (Lemma 5.6 and Corollary 5.7). The proof here is self-contained
with respect to that paper.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology unitInterval Function
open scoped Uniformity

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0474

open TopologyByExample.OpenProblems.Solutions.TbeOp4583

/-- The Hilbert cube. -/
abbrev Q : Type := ℕ → I

/-- Its homeomorphism group. -/
abbrev H : Type := HomeoGroup Q

/-- Regard a homeomorphism as a group element. -/
def toH (h : Q ≃ₜ Q) : H := h

@[simp] lemma toH_apply (h : Q ≃ₜ Q) (x : Q) : toH h x = h x := rfl

lemma cont (g : H) : Continuous g := g.toHomeomorph.continuous

lemma inj (g : H) : Injective g := g.toHomeomorph.injective

/-- Clamp a real number to the unit interval. -/
def ci (t : ℝ) : I := projIcc (0 : ℝ) 1 zero_le_one t

lemma ci_val {t : ℝ} (h : t ∈ Icc (0 : ℝ) 1) : (ci t : ℝ) = t := by
  rw [ci, projIcc_of_mem _ h]

@[simp] lemma ci_coe (t : I) : ci t = t := projIcc_val _ t

@[fun_prop] lemma continuous_ci : Continuous ci :=
  continuous_projIcc (h := (zero_le_one : (0 : ℝ) ≤ 1))

/-! ## Closeness and supports -/

/-- `y` agrees with `x` up to `ρ` in the first `n` coordinates. -/
def Near (n : ℕ) (ρ : ℝ) (x y : Q) : Prop := ∀ i < n, |(y i : ℝ) - x i| < ρ

/-- A homeomorphism moving the first `n` coordinates by less than `δ`. -/
def Small (n : ℕ) (δ : ℝ) (g : H) : Prop := ∀ x, Near n δ x (g x)

/-- `g` fixes everything outside `O`. -/
def Supp (g : H) (O : Set Q) : Prop := ∀ x ∉ O, g x = x

lemma Near.mono {n m : ℕ} {ρ ρ' : ℝ} {x y : Q} (h : Near n ρ x y) (hm : m ≤ n) (hr : ρ ≤ ρ') :
    Near m ρ' x y := fun i hi ↦ (h i (hi.trans_le hm)).trans_le hr

lemma near_self (n : ℕ) {ρ : ℝ} (h : 0 < ρ) (x : Q) : Near n ρ x x := fun i _ ↦ by simpa using h

lemma isOpen_near (n : ℕ) (ρ : ℝ) (x : Q) : IsOpen {y | Near n ρ x y} := by
  have : {y | Near n ρ x y} = ⋂ i ∈ Finset.range n, {y : Q | |(y i : ℝ) - x i| < ρ} := by
    ext y; simp [Near]
  rw [this]
  exact isOpen_biInter_finset fun i _ ↦ isOpen_lt (by fun_prop) continuous_const

lemma Supp.mono {g : H} {O P : Set Q} (h : Supp g O) (hOP : O ⊆ P) : Supp g P :=
  fun x hx ↦ h x fun hO ↦ hx (hOP hO)

lemma Supp.mapsTo {g : H} {O : Set Q} (h : Supp g O) {x : Q} (hx : x ∈ O) : g x ∈ O := by
  by_contra hg
  have := inj g (h _ hg)
  exact hg (this.symm ▸ hx)

lemma Supp.conj {g k : H} {O : Set Q} (h : Supp g (k '' O)) : Supp (k⁻¹ * g * k) O := by
  intro x hx
  have : k x ∉ k '' O := fun ⟨y, hy, e⟩ ↦ hx (inj k e ▸ hy)
  simp [h _ this]

lemma Supp.conj' {g k : H} {O : Set Q} (h : Supp g O) : Supp (k * g * k⁻¹) (k '' O) := by
  intro x hx
  have : k⁻¹ x ∉ O := fun hk ↦ hx ⟨_, hk, k.apply_inv_self x⟩
  simp [h _ this]

lemma Supp.commute {f g : H} {A B : Set Q} (hf : Supp f A) (hg : Supp g B) (h : Disjoint A B) :
    f * g = g * f := by
  refine DFunLike.ext _ _ fun x ↦ ?_
  simp only [HomeoGroup.mul_apply]
  by_cases hA : x ∈ A
  · have hxB : x ∉ B := fun hB ↦ h.le_bot ⟨hA, hB⟩
    have hfB : f x ∉ B := fun hB ↦ h.le_bot ⟨hf.mapsTo hA, hB⟩
    rw [hg x hxB, hg _ hfB]
  · by_cases hB : x ∈ B
    · have hgA : g x ∉ A := fun hA' ↦ h.le_bot ⟨hA', hg.mapsTo hB⟩
      rw [hf x hA, hf _ hgA]
    · rw [hf x hA, hg x hB, hf x hA]

lemma Supp.small {g : H} {O : Set Q} (h : Supp g O) {n : ℕ} {δ : ℝ} (hδ : 0 < δ)
    (hO : ∀ x ∈ O, ∀ y ∈ O, Near n δ x y) : Small n δ g := by
  intro x
  by_cases hx : x ∈ O
  · exact hO _ hx _ (h.mapsTo hx)
  · rw [h x hx]; exact near_self n hδ x

lemma supp_small_box {g : H} {n m : ℕ} {ρ δ : ℝ} {a : Q} (hδ : 0 < δ) (hn : m ≤ n)
    (hr : 2 * ρ ≤ δ) (h : Supp g {y | Near n ρ a y}) : Small m δ g :=
  h.small hδ fun x hx y hy i hi ↦ by
    have h1 := hx i (hi.trans_le hn)
    have h2 := hy i (hi.trans_le hn)
    have h3 := abs_sub_le (y i : ℝ) (a i) (x i)
    rw [abs_sub_comm (a i : ℝ)] at h3
    linarith

lemma uniformity_basis {E : Set (Q × Q)} (hE : E ∈ 𝓤 Q) :
    ∃ n : ℕ, ∃ δ > 0, ∀ x y : Q, Near n δ x y → (x, y) ∈ E := by
  have hb : (⨅ p : ℕ × {δ : ℝ // 0 < δ}, 𝓟 {q : Q × Q | Near p.1 p.2.val q.1 q.2}).HasBasis
      (fun _ ↦ True) (fun p : ℕ × {δ : ℝ // 0 < δ} ↦ {q : Q × Q | Near p.1 p.2.val q.1 q.2}) := by
    have : Nonempty {δ : ℝ // 0 < δ} := ⟨⟨1, one_pos⟩⟩
    refine hasBasis_iInf_principal fun a b ↦ ?_
    refine ⟨(max a.1 b.1, ⟨min a.2.val b.2.val, lt_min a.2.property b.2.property⟩), ?_, ?_⟩
    · exact fun q hq ↦ Near.mono hq (le_max_left _ _) (min_le_left _ _)
    · exact fun q hq ↦ Near.mono hq (le_max_right _ _) (min_le_right _ _)
  have hle : (⨅ p : ℕ × {δ : ℝ // 0 < δ}, 𝓟 {q : Q × Q | Near p.1 p.2.val q.1 q.2}) ≤ 𝓤 Q := by
    rw [Pi.uniformity]
    refine le_iInf fun i ↦ ?_
    rw [← tendsto_iff_comap, Metric.uniformity_basis_dist.tendsto_right_iff]
    intro ε hε
    refine Filter.mem_of_superset (hb.mem_of_mem (i := (i + 1, ⟨ε, hε⟩)) trivial) fun q hq ↦ ?_
    have := hq i (Nat.lt_succ_self i)
    rw [abs_sub_comm] at this
    exact this
  obtain ⟨p, -, hp⟩ := hb.mem_iff.1 (hle hE)
  refine ⟨p.1, p.2.val, p.2.property, fun x y h ↦ hp ?_⟩
  exact h

lemma compact_in_open {K O : Set Q} (hK : IsCompact K) (hO : IsOpen O) (h : K ⊆ O) :
    ∃ n : ℕ, ∃ δ > 0, ∀ x ∈ K, ∀ y, Near n δ x y → y ∈ O := by
  obtain ⟨E, hE, -, hEO⟩ := lebesgue_number_of_compact_open hK hO h
  obtain ⟨n, δ, hδ, hb⟩ := uniformity_basis hE
  refine ⟨n, δ, hδ, fun x hx y hy ↦ hEO x hx (show (y, x) ∈ E from hb y x fun i hi ↦ ?_)⟩
  rw [abs_sub_comm]
  exact hy i hi

lemma box_in_open {O : Set Q} (hO : IsOpen O) {a : Q} (h : a ∈ O) :
    ∃ n : ℕ, ∃ δ > 0, ∀ y, Near n δ a y → y ∈ O := by
  obtain ⟨n, δ, hδ, hb⟩ := compact_in_open isCompact_singleton hO (singleton_subset_iff.2 h)
  exact ⟨n, δ, hδ, hb a rfl⟩

lemma nhds_one_small {U : Set H} (hU : U ∈ 𝓝 (1 : H)) :
    ∃ n : ℕ, ∃ δ > 0, ∀ g : H, Small n δ g → g ∈ U := by
  have : Nonempty {δ : ℝ // 0 < δ} := ⟨⟨1, one_pos⟩⟩
  have hb : (⨅ p : ℕ × {δ : ℝ // 0 < δ}, 𝓟 {g : H | Small p.1 p.2.val g}).HasBasis
      (fun _ ↦ True) (fun p : ℕ × {δ : ℝ // 0 < δ} ↦ {g : H | Small p.1 p.2.val g}) := by
    refine hasBasis_iInf_principal fun a b ↦ ?_
    refine ⟨(max a.1 b.1, ⟨min a.2.val b.2.val, lt_min a.2.property b.2.property⟩), ?_, ?_⟩
    · exact fun g hg x ↦ Near.mono (hg x) (le_max_left _ _) (min_le_left _ _)
    · exact fun g hg x ↦ Near.mono (hg x) (le_max_right _ _) (min_le_right _ _)
  have hle : (⨅ p : ℕ × {δ : ℝ // 0 < δ}, 𝓟 {g : H | Small p.1 p.2.val g}) ≤ 𝓝 1 := by
    rw [nhds_induced, ← tendsto_iff_comap, ContinuousMap.tendsto_iff_tendstoUniformly]
    intro E hE
    obtain ⟨n, δ, hδ, h⟩ := uniformity_basis hE
    refine Filter.mem_of_superset (hb.mem_of_mem (i := (n, ⟨δ, hδ⟩)) trivial) fun g hg x ↦ ?_
    exact h _ _ (hg x)
  obtain ⟨p, -, hp⟩ := hb.mem_iff.1 (hle hU)
  exact ⟨p.1, p.2.val, p.2.property, fun g hg ↦ hp hg⟩

/-! ## The bump maps of the interval -/

/-- The piecewise linear map fixing everything outside `(α, β)` and sending `m` to `m'`. -/
noncomputable def bump (α β m m' t : ℝ) : ℝ :=
  t + (m' - m) * max 0 (min ((t - α) / (m - α)) ((β - t) / (β - m)))

/-- The parameters of a bump map are admissible. -/
structure Adm (α β m : ℝ) : Prop where
  l : α < m
  r : m < β

section Bump

variable {α β m m' t : ℝ}

lemma bump_of_le (h : Adm α β m) (ht : t ≤ α) : bump α β m m' t = t := by
  have : (t - α) / (m - α) ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith [h.l])
  rw [bump, max_eq_left ((min_le_left _ _).trans this), mul_zero, add_zero]

lemma bump_of_ge (h : Adm α β m) (ht : β ≤ t) : bump α β m m' t = t := by
  have : (β - t) / (β - m) ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith [h.r])
  rw [bump, max_eq_left ((min_le_right _ _).trans this), mul_zero, add_zero]

lemma bump_left (h : Adm α β m) (h1 : α ≤ t) (h2 : t ≤ m) :
    bump α β m m' t = α + (t - α) * ((m' - α) / (m - α)) := by
  have a : 0 < m - α := by linarith [h.l]
  have b : 0 < β - m := by linarith [h.r]
  have e1 : (t - α) / (m - α) ≤ 1 := (div_le_one a).2 (by linarith)
  have e2 : 1 ≤ (β - t) / (β - m) := (one_le_div b).2 (by linarith)
  rw [bump, min_eq_left (e1.trans e2), max_eq_right (div_nonneg (by linarith) a.le)]
  field_simp
  ring

lemma bump_right (h : Adm α β m) (h1 : m ≤ t) (h2 : t ≤ β) :
    bump α β m m' t = β - (β - t) * ((β - m') / (β - m)) := by
  have a : 0 < m - α := by linarith [h.l]
  have b : 0 < β - m := by linarith [h.r]
  have e1 : (β - t) / (β - m) ≤ 1 := (div_le_one b).2 (by linarith)
  have e2 : 1 ≤ (t - α) / (m - α) := (one_le_div a).2 (by linarith)
  rw [bump, min_eq_right (e1.trans e2), max_eq_right (div_nonneg (by linarith) b.le)]
  field_simp
  ring

lemma bump_mid (h : Adm α β m) : bump α β m m' m = m' := by
  have a : m - α ≠ 0 := by linarith [h.l]
  rw [bump_left h h.l.le le_rfl]
  field_simp
  ring

lemma bump_self : bump α β m m t = t := by simp [bump]

lemma bump_strictMono (h : Adm α β m) (h' : Adm α β m') : StrictMono (bump α β m m') := by
  have a : 0 < m - α := by linarith [h.l]
  have b : 0 < β - m := by linarith [h.r]
  have s1 : 0 < (m' - α) / (m - α) := div_pos (by linarith [h'.l]) a
  have s2 : 0 < (β - m') / (β - m) := div_pos (by linarith [h'.r]) b
  have h1 : StrictMonoOn (bump α β m m') (Iic α) := fun x hx y hy hxy ↦ by
    rwa [bump_of_le h hx, bump_of_le h hy]
  have h2 : StrictMonoOn (bump α β m m') (Icc α m) := fun x hx y hy hxy ↦ by
    rw [bump_left h hx.1 hx.2, bump_left h hy.1 hy.2]
    have := mul_lt_mul_of_pos_right (show x - α < y - α by linarith) s1
    linarith
  have h3 : StrictMonoOn (bump α β m m') (Icc m β) := fun x hx y hy hxy ↦ by
    rw [bump_right h hx.1 hx.2, bump_right h hy.1 hy.2]
    have := mul_lt_mul_of_pos_right (show β - y < β - x by linarith) s2
    linarith
  have h4 : StrictMonoOn (bump α β m m') (Ici β) := fun x hx y hy hxy ↦ by
    rwa [bump_of_ge h hx, bump_of_ge h hy]
  have h12 : StrictMonoOn (bump α β m m') (Iic m) := by
    rw [← Iic_union_Icc_eq_Iic h.l.le]
    exact h1.union h2 isGreatest_Iic (isLeast_Icc h.l.le)
  have h123 : StrictMonoOn (bump α β m m') (Iic β) := by
    rw [← Iic_union_Icc_eq_Iic h.r.le]
    exact h12.union h3 isGreatest_Iic (isLeast_Icc h.r.le)
  exact h123.Iic_union_Ici h4

lemma bump_inv (h : Adm α β m) (h' : Adm α β m') (t : ℝ) :
    bump α β m' m (bump α β m m' t) = t := by
  have mono := bump_strictMono h h'
  have eα : bump α β m m' α = α := bump_of_le h le_rfl
  have eβ : bump α β m m' β = β := bump_of_ge h le_rfl
  have em : bump α β m m' m = m' := bump_mid h
  rcases le_total t α with h1 | h1
  · rw [bump_of_le h h1, bump_of_le h' h1]
  rcases le_total t m with h2 | h2
  · have l := mono.monotone h1
    have r := mono.monotone h2
    rw [eα] at l
    rw [em] at r
    rw [bump_left h' l r, bump_left h h1 h2]
    have a : m - α ≠ 0 := by linarith [h.l]
    have b : m' - α ≠ 0 := by linarith [h'.l]
    field_simp
    ring
  rcases le_total t β with h3 | h3
  · have l := mono.monotone h2
    have r := mono.monotone h3
    rw [em] at l
    rw [eβ] at r
    rw [bump_right h' l r, bump_right h h2 h3]
    have a : β - m ≠ 0 := by linarith [h.r]
    have b : β - m' ≠ 0 := by linarith [h'.r]
    field_simp
    ring
  · rw [bump_of_ge h h3, bump_of_ge h' h3]

lemma bump_mem (h : Adm α β m) (h' : Adm α β m') (h0 : 0 ≤ α) (h1 : β ≤ 1)
    (ht : t ∈ Icc (0 : ℝ) 1) : bump α β m m' t ∈ Icc (0 : ℝ) 1 := by
  have mono := (bump_strictMono h h').monotone
  have e0 : bump α β m m' 0 = 0 := bump_of_le h h0
  have e1 : bump α β m m' 1 = 1 := bump_of_ge h h1
  exact ⟨e0 ▸ mono ht.1, e1 ▸ mono ht.2⟩

lemma abs_bump_sub_le (h : Adm α β m) : |bump α β m m' t - t| ≤ |m' - m| := by
  have a : 0 < m - α := by linarith [h.l]
  have b : 0 < β - m := by linarith [h.r]
  have e : max 0 (min ((t - α) / (m - α)) ((β - t) / (β - m))) ≤ 1 := by
    refine max_le zero_le_one ?_
    rcases le_total t m with k | k
    · exact (min_le_left _ _).trans ((div_le_one a).2 (by linarith))
    · exact (min_le_right _ _).trans ((div_le_one b).2 (by linarith))
  rw [bump, add_sub_cancel_left, abs_mul, abs_of_nonneg (le_max_left (0 : ℝ) _)]
  exact mul_le_of_le_one_right (abs_nonneg _) e

end Bump

/-! ## Homeomorphisms of the cube built from bump maps -/

lemma continuous_bump {X : Type*} [TopologicalSpace X] {α β : ℝ} {m m' t : X → ℝ}
    (hm : Continuous m) (hm' : Continuous m') (ht : Continuous t) (h : ∀ x, Adm α β (m x)) :
    Continuous fun x ↦ bump α β (m x) (m' x) (t x) := by
  unfold bump
  have h1 : ∀ x, m x - α ≠ 0 := fun x ↦ by linarith [(h x).l]
  have h2 : ∀ x, β - m x ≠ 0 := fun x ↦ by linarith [(h x).r]
  exact ht.add ((hm'.sub hm).mul (continuous_const.max
    (((ht.sub continuous_const).div (hm.sub continuous_const) h1).min
      ((continuous_const.sub ht).div (continuous_const.sub hm) h2))))

/-- The data of a triangular homeomorphism: the coordinates in `S` are moved by bump maps whose
parameters depend only on the coordinates outside `S`. -/
structure Shear where
  /-- The coordinates which move. -/
  S : Set ℕ
  /-- Left ends of the supports. -/
  α : ℕ → ℝ
  /-- Right ends of the supports. -/
  β : ℕ → ℝ
  /-- The point which is moved. -/
  m : ℕ → Q → ℝ
  /-- Its image. -/
  m' : ℕ → Q → ℝ
  cont : ∀ i ∈ S, Continuous (m i)
  cont' : ∀ i ∈ S, Continuous (m' i)
  bounds : ∀ i ∈ S, 0 ≤ α i ∧ β i ≤ 1
  adm : ∀ i ∈ S, ∀ x, Adm (α i) (β i) (m i x)
  adm' : ∀ i ∈ S, ∀ x, Adm (α i) (β i) (m' i x)
  indep : ∀ i ∈ S, ∀ x y : Q, (∀ j ∉ S, x j = y j) → m i x = m i y ∧ m' i x = m' i y

open Classical in
/-- The underlying map of a triangular homeomorphism. -/
def Shear.fn (D : Shear) (x : Q) : Q := fun i ↦
  if i ∈ D.S then ci (bump (D.α i) (D.β i) (D.m i x) (D.m' i x) (x i)) else x i

/-- The inverse data. -/
def Shear.swap (D : Shear) : Shear where
  S := D.S
  α := D.α
  β := D.β
  m := D.m'
  m' := D.m
  cont := D.cont'
  cont' := D.cont
  bounds := D.bounds
  adm := D.adm'
  adm' := D.adm
  indep i hi x y h := (D.indep i hi x y h).symm

lemma Shear.fn_of_not_mem (D : Shear) {x : Q} {i : ℕ} (hi : i ∉ D.S) : D.fn x i = x i := by
  simp [Shear.fn, hi]

lemma Shear.fn_val (D : Shear) (x : Q) {i : ℕ} (hi : i ∈ D.S) :
    (D.fn x i : ℝ) = bump (D.α i) (D.β i) (D.m i x) (D.m' i x) (x i) := by
  rw [Shear.fn, ite_eq_left hi]
  exact ci_val (bump_mem (D.adm i hi x) (D.adm' i hi x) (D.bounds i hi).1 (D.bounds i hi).2
    (x i).property)

lemma Shear.swap_fn (D : Shear) (x : Q) : D.swap.fn (D.fn x) = x := by
  funext i
  by_cases hi : i ∈ D.S
  · have h := D.indep i hi (D.fn x) x fun j hj ↦ D.fn_of_not_mem hj
    apply Subtype.ext
    rw [D.swap.fn_val _ (show i ∈ D.swap.S from hi)]
    change bump (D.α i) (D.β i) (D.m' i (D.fn x)) (D.m i (D.fn x)) (D.fn x i) = x i
    rw [h.1, h.2, D.fn_val x hi]
    exact bump_inv (D.adm i hi x) (D.adm' i hi x) _
  · rw [D.swap.fn_of_not_mem (show i ∉ D.swap.S from hi), D.fn_of_not_mem hi]

lemma Shear.continuous_fn (D : Shear) : Continuous D.fn := by
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i ∈ D.S
  · have : (fun x ↦ D.fn x i) =
        fun x ↦ ci (bump (D.α i) (D.β i) (D.m i x) (D.m' i x) (x i)) := by
      funext x; simp [Shear.fn, hi]
    rw [this]
    exact continuous_ci.comp (continuous_bump (D.cont i hi) (D.cont' i hi) (by fun_prop)
      (D.adm i hi))
  · have : (fun x ↦ D.fn x i) = fun x ↦ x i := by
      funext x; simp [Shear.fn, hi]
    rw [this]
    exact continuous_apply i

/-- The triangular homeomorphism. -/
def Shear.homeo (D : Shear) : Q ≃ₜ Q where
  toFun := D.fn
  invFun := D.swap.fn
  left_inv := D.swap_fn
  right_inv := D.swap.swap_fn
  continuous_toFun := D.continuous_fn
  continuous_invFun := D.swap.continuous_fn

/-- The triangular homeomorphism as a group element. -/
def Shear.elt (D : Shear) : H := toH D.homeo

@[simp] lemma Shear.elt_apply (D : Shear) (x : Q) : D.elt x = D.fn x := rfl

lemma Shear.fixes (D : Shear) {x : Q}
    (h : ∀ i ∈ D.S, (x i : ℝ) ∈ Ioo (D.α i) (D.β i) → D.m i x = D.m' i x) : D.elt x = x := by
  funext i
  by_cases hi : i ∈ D.S
  · apply Subtype.ext
    rw [Shear.elt_apply, D.fn_val x hi]
    by_cases hx : (x i : ℝ) ∈ Ioo (D.α i) (D.β i)
    · rw [h i hi hx, bump_self]
    · rcases not_and_or.1 hx with k | k
      · exact bump_of_le (D.adm i hi x) (not_lt.1 k)
      · exact bump_of_ge (D.adm i hi x) (not_lt.1 k)
  · exact D.fn_of_not_mem hi

lemma Shear.abs_sub (D : Shear) (x : Q) {i : ℕ} (hi : i ∈ D.S) :
    |(D.elt x i : ℝ) - x i| ≤ |D.m' i x - D.m i x| := by
  rw [Shear.elt_apply, D.fn_val x hi]
  exact abs_bump_sub_le (D.adm i hi x)

/-- A triangular homeomorphism moving a single coordinate. -/
def push (k : ℕ) (α β : ℝ) (m m' : Q → ℝ) (cm : Continuous m) (cm' : Continuous m')
    (h0 : 0 ≤ α) (h1 : β ≤ 1) (a : ∀ x, Adm α β (m x)) (a' : ∀ x, Adm α β (m' x))
    (ind : ∀ x y : Q, (∀ j ≠ k, x j = y j) → m x = m y ∧ m' x = m' y) : Shear where
  S := {k}
  α _ := α
  β _ := β
  m _ := m
  m' _ := m'
  cont _ _ := cm
  cont' _ _ := cm'
  bounds _ _ := ⟨h0, h1⟩
  adm _ _ := a
  adm' _ _ := a'
  indep _ _ x y h := ind x y fun j hj ↦ h j hj

/-! ### One-dimensional maps and coordinatewise lifts -/

/-- A bump map as a homeomorphism of the interval. -/
def bumpI (α β m m' : ℝ) (h : Adm α β m) (h' : Adm α β m') (h0 : 0 ≤ α) (h1 : β ≤ 1) :
    I ≃ₜ I where
  toFun t := ci (bump α β m m' t)
  invFun t := ci (bump α β m' m t)
  left_inv t := by
    apply Subtype.ext
    rw [ci_val (bump_mem h' h h0 h1 (ci _).property),
      ci_val (bump_mem h h' h0 h1 t.property), bump_inv h h']
  right_inv t := by
    apply Subtype.ext
    rw [ci_val (bump_mem h h' h0 h1 (ci _).property),
      ci_val (bump_mem h' h h0 h1 t.property), bump_inv h' h]
  continuous_toFun := continuous_ci.comp (continuous_bump continuous_const continuous_const
    continuous_subtypeVal fun _ ↦ h)
  continuous_invFun := continuous_ci.comp (continuous_bump continuous_const continuous_const
    continuous_subtypeVal fun _ ↦ h')

lemma bumpI_val {α β m m' : ℝ} (h : Adm α β m) (h' : Adm α β m') (h0 : 0 ≤ α) (h1 : β ≤ 1)
    (t : I) : (bumpI α β m m' h h' h0 h1 t : ℝ) = bump α β m m' t :=
  ci_val (bump_mem h h' h0 h1 t.property)

lemma bumpI_mono {α β m m' : ℝ} (h : Adm α β m) (h' : Adm α β m') (h0 : 0 ≤ α) (h1 : β ≤ 1) :
    Monotone (bumpI α β m m' h h' h0 h1) := fun s t hst ↦ by
  rw [← Subtype.coe_le_coe, bumpI_val, bumpI_val]
  exact (bump_strictMono h h').monotone hst

/-- Permute the coordinates and apply a homeomorphism of the interval in each. -/
def coordMap (e : ℕ ≃ ℕ) (φ : ℕ → I ≃ₜ I) : Q ≃ₜ Q where
  toFun x i := φ i (x (e i))
  invFun y j := (φ (e.symm j)).symm (y (e.symm j))
  left_inv x := by
    funext j
    simp
  right_inv y := by
    funext i
    simp
  continuous_toFun := continuous_pi fun i ↦ (φ i).continuous.comp (continuous_apply _)
  continuous_invFun := continuous_pi fun j ↦ (φ _).symm.continuous.comp (continuous_apply _)

/-- Three prescribed values of an increasing homeomorphism of the interval. -/
lemma three_points {r b₁ b₂ b₃ : ℝ} (hr : 0 < r) (hr' : r < 1 / 2) (h₁ : 0 < b₁) (h₁₂ : b₁ < b₂)
    (h₂₃ : b₂ < b₃) (h₃ : b₃ < 1) :
    ∃ φ : I ≃ₜ I, Monotone φ ∧ (φ (ci (1 / 2 - r)) : ℝ) = b₁ ∧ (φ (ci (1 / 2)) : ℝ) = b₂ ∧
      (φ (ci (1 / 2 + r)) : ℝ) = b₃ := by
  have A : Adm 0 1 (1 / 2 : ℝ) := ⟨by norm_num, by norm_num⟩
  have A' : Adm 0 1 b₂ := ⟨by linarith, by linarith⟩
  set f := bumpI 0 1 (1 / 2) b₂ A A' le_rfl le_rfl
  have fm : Monotone f := bumpI_mono _ _ _ _
  have mono := bump_strictMono A A'
  have v1 : (f (ci (1 / 2 - r)) : ℝ) = bump 0 1 (1 / 2) b₂ (1 / 2 - r) := by
    rw [bumpI_val, ci_val ⟨by linarith, by linarith⟩]
  have v2 : (f (ci (1 / 2)) : ℝ) = b₂ := by
    rw [bumpI_val, ci_val ⟨by norm_num, by norm_num⟩, bump_mid A]
  have v3 : (f (ci (1 / 2 + r)) : ℝ) = bump 0 1 (1 / 2) b₂ (1 / 2 + r) := by
    rw [bumpI_val, ci_val ⟨by linarith, by linarith⟩]
  set a₁ := bump 0 1 (1 / 2) b₂ (1 / 2 - r) with ha₁
  set a₃ := bump 0 1 (1 / 2) b₂ (1 / 2 + r) with ha₃
  have e0 : bump 0 1 (1 / 2) b₂ 0 = 0 := bump_of_le A le_rfl
  have e1 : bump 0 1 (1 / 2) b₂ 1 = 1 := bump_of_ge A le_rfl
  have em : bump 0 1 (1 / 2) b₂ (1 / 2) = b₂ := bump_mid A
  have k1 : 0 < a₁ := e0 ▸ mono (show (0 : ℝ) < 1 / 2 - r by linarith)
  have k2 : a₁ < b₂ :=
    lt_of_lt_of_eq (mono (show 1 / 2 - r < (1 : ℝ) / 2 by linarith)) em
  have k3 : b₂ < a₃ :=
    lt_of_eq_of_lt em.symm (mono (show (1 : ℝ) / 2 < 1 / 2 + r by linarith))
  have k4 : a₃ < 1 := e1 ▸ mono (show 1 / 2 + r < (1 : ℝ) by linarith)
  have B : Adm 0 b₂ a₁ := ⟨k1, k2⟩
  have B' : Adm 0 b₂ b₁ := ⟨h₁, h₁₂⟩
  have C : Adm b₂ 1 a₃ := ⟨k3, k4⟩
  have C' : Adm b₂ 1 b₃ := ⟨h₂₃, h₃⟩
  set g := bumpI 0 b₂ a₁ b₁ B B' le_rfl (by linarith)
  set h := bumpI b₂ 1 a₃ b₃ C C' (by linarith) le_rfl
  have gm : Monotone g := bumpI_mono _ _ _ _
  have hm : Monotone h := bumpI_mono _ _ _ _
  refine ⟨(f.trans g).trans h, (hm.comp gm).comp fm, ?_, ?_, ?_⟩
  · simp only [Homeomorph.trans_apply, h, g, bumpI_val, v1]
    rw [bump_mid B, bump_of_le C (by linarith)]
  · simp only [Homeomorph.trans_apply, h, g, bumpI_val, v2]
    rw [bump_of_ge B le_rfl, bump_of_le C le_rfl]
  · simp only [Homeomorph.trans_apply, h, g, bumpI_val, v3]
    rw [bump_of_ge B (by linarith), bump_mid C]

/-! ## Points, segments and cut-off functions -/

/-- All coordinates are interior. -/
def Inner (x : Q) : Prop := ∀ i, (x i : ℝ) ∈ Ioo (0 : ℝ) 1

/-- The centre of the cube. -/
def o : Q := fun _ ↦ ci (1 / 2)

lemma o_val (i : ℕ) : (o i : ℝ) = 1 / 2 := ci_val ⟨by norm_num, by norm_num⟩

lemma inner_o : Inner o := fun i ↦ by rw [o_val]; norm_num

/-- The segment from `x` to `a`. -/
def mix (x a : Q) (t : ℝ) : Q := fun i ↦ ci (x i + t * (a i - x i))

lemma mix_val (x a : Q) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (i : ℕ) :
    (mix x a t i : ℝ) = x i + t * (a i - x i) := by
  refine ci_val ?_
  have h := (convex_Icc (0 : ℝ) 1) (x i).property (a i).property (sub_nonneg.2 ht.2) ht.1 (by ring)
  have e : (1 - t) • (x i : ℝ) + t • (a i : ℝ) = x i + t * (a i - x i) := by
    simp only [smul_eq_mul]; ring
  rwa [e] at h

lemma mix_zero (x a : Q) : mix x a 0 = x := by
  funext i; simp [mix]

lemma mix_one (x a : Q) : mix x a 1 = a := by
  funext i; simp [mix]

@[fun_prop] lemma continuous_mix (x a : Q) : Continuous (mix x a) :=
  continuous_pi fun i ↦ continuous_ci.comp (by fun_prop)

lemma mix_mem_Ioo {α β a b t : ℝ} (ha : a ∈ Ioo α β) (hb : b ∈ Ioo α β) (ht : t ∈ Icc (0 : ℝ) 1) :
    a + t * (b - a) ∈ Ioo α β := by
  have h := (convex_Ioo α β) ha hb (sub_nonneg.2 ht.2) ht.1 (by ring)
  have e : (1 - t) • a + t • b = a + t * (b - a) := by
    simp only [smul_eq_mul]; ring
  rwa [e] at h

lemma near_mix {n : ℕ} {ρ : ℝ} {c x y : Q} (hx : Near n ρ c x) (hy : Near n ρ c y) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) : Near n ρ c (mix x y t) := by
  intro i hi
  have h1 := abs_lt.1 (hx i hi)
  have h2 := abs_lt.1 (hy i hi)
  have := mix_mem_Ioo (α := (c i : ℝ) - ρ) (β := c i + ρ) (a := x i) (b := y i)
    ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ ht
  rw [mix_val x y ht, abs_lt]
  exact ⟨by linarith [this.1], by linarith [this.2]⟩

lemma exists_pos {P : ℝ → Prop} (h : ∀ᶠ r in 𝓝 (0 : ℝ), P r) : ∃ r > 0, P r := by
  have h' : ∀ᶠ r in 𝓝[>] (0 : ℝ), P r := h.filter_mono nhdsWithin_le_nhds
  obtain ⟨r, hr, hr'⟩ := (h'.and self_mem_nhdsWithin).exists
  exact ⟨r, hr', hr⟩

/-- A cut-off function depending on the coordinates in `s`. -/
def cut (s : Finset ℕ) (c : Q) (r : ℝ) (y : Q) : ℝ :=
  ∏ i ∈ s, max 0 (1 - |(y i : ℝ) - c i| / r)

@[fun_prop] lemma continuous_cut (s : Finset ℕ) (c : Q) (r : ℝ) : Continuous (cut s c r) :=
  continuous_finsetProd _ fun i _ ↦ by fun_prop

lemma cut_mem (s : Finset ℕ) (c : Q) {r : ℝ} (hr : 0 < r) (y : Q) : cut s c r y ∈ Icc (0 : ℝ) 1 :=
  ⟨Finset.prod_nonneg fun _ _ ↦ le_max_left _ _,
    Finset.prod_le_one₀ (fun _ _ ↦ le_max_left _ _) fun _ _ ↦
      max_le zero_le_one (sub_le_self _ (by positivity))⟩

lemma cut_self (s : Finset ℕ) (c : Q) (r : ℝ) : cut s c r c = 1 :=
  Finset.prod_eq_one fun i _ ↦ by simp

lemma cut_ne_zero {s : Finset ℕ} {c : Q} {r : ℝ} (hr : 0 < r) {y : Q} (h : cut s c r y ≠ 0)
    {i : ℕ} (hi : i ∈ s) : |(y i : ℝ) - c i| < r := by
  by_contra hc
  refine h (Finset.prod_eq_zero hi (max_eq_left (sub_nonpos.2 ?_)))
  rw [one_le_div hr]
  exact not_lt.1 hc

lemma cut_congr {s : Finset ℕ} {c : Q} {r : ℝ} {x y : Q} (h : ∀ i ∈ s, x i = y i) :
    cut s c r x = cut s c r y :=
  Finset.prod_congr rfl fun i hi ↦ by rw [h i hi]

lemma Supp.mul {f g : H} {O : Set Q} (hf : Supp f O) (hg : Supp g O) : Supp (f * g) O :=
  fun x hx ↦ by rw [HomeoGroup.mul_apply, hg x hx, hf x hx]

lemma supp_one (O : Set Q) : Supp 1 O := fun _ _ ↦ rfl

/-! ## Moving points inside a box, and noncommuting maps -/

lemma move_tail (N : ℕ) {ρ : ℝ} {a x : Q} (ha : Inner a) (hx : Inner x) (h : Near N ρ a x) :
    ∃ g : H, Supp g {y | Near N ρ a y} ∧ (∀ i < N, g x i = x i) ∧ ∀ i ≥ N, g x i = a i := by
  classical
  obtain ⟨r, hr, hr'⟩ : ∃ r > (0 : ℝ), ∀ i ∈ Finset.range N, |(x i : ℝ) - a i| + r < ρ := by
    refine exists_pos ((Finset.eventually_all _).2 fun i hi ↦ ?_)
    have : Tendsto (fun r : ℝ ↦ |(x i : ℝ) - a i| + r) (𝓝 0) (𝓝 (|(x i : ℝ) - a i| + 0)) :=
      tendsto_const_nhds.add tendsto_id
    rw [add_zero] at this
    exact this.eventually (gt_mem_nhds (h i (Finset.mem_range.1 hi)))
  let l : Q → ℝ := cut (Finset.range N) x r
  have lm : ∀ y, l y ∈ Icc (0 : ℝ) 1 := cut_mem _ _ hr
  let D : Shear :=
    { S := {i | N ≤ i}
      α := fun _ ↦ 0
      β := fun _ ↦ 1
      m := fun i _ ↦ x i
      m' := fun i y ↦ x i + l y * (a i - x i)
      cont := fun _ _ ↦ continuous_const
      cont' := fun _ _ ↦ by fun_prop
      bounds := fun _ _ ↦ ⟨le_rfl, le_rfl⟩
      adm := fun i _ _ ↦ ⟨(hx i).1, (hx i).2⟩
      adm' := fun i _ y ↦
        have := mix_mem_Ioo (hx i) (ha i) (lm y)
        ⟨this.1, this.2⟩
      indep := fun i _ y z hyz ↦ by
        have : l y = l z := cut_congr fun j hj ↦ hyz j (by simpa using Finset.mem_range.1 hj)
        simp [this] }
  have lx : l x = 1 := cut_self _ _ _
  refine ⟨D.elt, fun y hy ↦ D.fixes fun i _ _ ↦ ?_, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · have : l y = 0 := by
      by_contra hc
      refine hy fun j hj ↦ ?_
      have h1 := cut_ne_zero hr hc (Finset.mem_range.2 hj)
      have h2 := hr' j (Finset.mem_range.2 hj)
      have h3 := abs_sub_le (y j : ℝ) (x j) (a j)
      linarith
    change (x i : ℝ) = x i + l y * (a i - x i)
    rw [this]; ring
  · exact D.fn_of_not_mem (show i ∉ D.S from not_le.2 hi)
  · apply Subtype.ext
    rw [Shear.elt_apply, D.fn_val x (show i ∈ D.S from hi)]
    change bump 0 1 (x i) (x i + l x * (a i - x i)) (x i) = a i
    rw [bump_mid ⟨(hx i).1, (hx i).2⟩, lx]; ring

lemma move_one (N k : ℕ) (hk : k < N) {ρ : ℝ} {a w : Q} (ha : Inner a) (hw : Inner w)
    (h : Near N ρ a w) :
    ∃ g : H, Supp g {y | Near N ρ a y} ∧ g w = update w k (a k) := by
  classical
  obtain ⟨r, hr, hr'⟩ : ∃ r > (0 : ℝ), ∀ i ∈ Finset.range N, |(w i : ℝ) - a i| + r < ρ := by
    refine exists_pos ((Finset.eventually_all _).2 fun i hi ↦ ?_)
    have : Tendsto (fun r : ℝ ↦ |(w i : ℝ) - a i| + r) (𝓝 0) (𝓝 (|(w i : ℝ) - a i| + 0)) :=
      tendsto_const_nhds.add tendsto_id
    rw [add_zero] at this
    exact this.eventually (gt_mem_nhds (h i (Finset.mem_range.1 hi)))
  let l : Q → ℝ := cut ((Finset.range N).erase k) w r
  have lm : ∀ y, l y ∈ Icc (0 : ℝ) 1 := cut_mem _ _ hr
  have hwk := abs_lt.1 (h k hk)
  have hρ : 0 < ρ := (abs_nonneg _).trans_lt (h k hk)
  have am : (a k : ℝ) ∈ Ioo (max 0 ((a k : ℝ) - ρ)) (min 1 (a k + ρ)) :=
    ⟨max_lt (ha k).1 (by linarith), lt_min (ha k).2 (by linarith)⟩
  have wm : (w k : ℝ) ∈ Ioo (max 0 ((a k : ℝ) - ρ)) (min 1 (a k + ρ)) :=
    ⟨max_lt (hw k).1 (by linarith), lt_min (hw k).2 (by linarith)⟩
  let D : Shear := push k (max 0 ((a k : ℝ) - ρ)) (min 1 (a k + ρ)) (fun _ ↦ w k)
    (fun y ↦ w k + l y * (a k - w k)) continuous_const (by fun_prop) (le_max_left _ _)
    (min_le_left _ _) (fun _ ↦ ⟨wm.1, wm.2⟩)
    (fun y ↦ ⟨(mix_mem_Ioo wm am (lm y)).1, (mix_mem_Ioo wm am (lm y)).2⟩)
    fun y z hyz ↦ by
      have : l y = l z := cut_congr fun j hj ↦ hyz j (Finset.ne_of_mem_erase hj)
      simp [this]
  have lw : l w = 1 := cut_self _ _ _
  refine ⟨D.elt, fun y hy ↦ D.fixes fun i hi hyi ↦ ?_, ?_⟩
  · have hik : i = k := hi
    have h0 : (y k : ℝ) ∈ Ioo (max 0 ((a k : ℝ) - ρ)) (min 1 (a k + ρ)) := by
      rw [hik] at hyi
      exact hyi
    have : l y = 0 := by
      by_contra hc
      refine hy fun j hj ↦ ?_
      by_cases hjk : j = k
      · subst hjk
        have h3 := (le_max_right _ _).trans_lt h0.1
        have h4 := h0.2.trans_le (min_le_right _ _)
        rw [abs_lt]; constructor <;> linarith
      · have h1 := cut_ne_zero hr hc (Finset.mem_erase.2 ⟨hjk, Finset.mem_range.2 hj⟩)
        have h2 := hr' j (Finset.mem_range.2 hj)
        have h3 := abs_sub_le (y j : ℝ) (w j) (a j)
        linarith
    change (w k : ℝ) = w k + l y * (a k - w k)
    rw [this]; ring
  · funext i
    by_cases hi : i = k
    · subst hi
      apply Subtype.ext
      rw [update_self, Shear.elt_apply, D.fn_val w (show i ∈ D.S from rfl)]
      change bump (max 0 ((a i : ℝ) - ρ)) (min 1 (a i + ρ)) (w i) (w i + l w * (a i - w i)) (w i)
        = a i
      rw [bump_mid ⟨wm.1, wm.2⟩, lw]; ring
    · rw [update_of_ne hi]
      exact D.fn_of_not_mem (show i ∉ D.S from hi)

lemma move (N : ℕ) {ρ : ℝ} {a x : Q} (ha : Inner a) (hx : Inner x) (h : Near N ρ a x) :
    ∃ g : H, Supp g {y | Near N ρ a y} ∧ g x = a := by
  have key : ∀ k ≤ N, ∃ g : H, Supp g {y | Near N ρ a y} ∧
      ∀ i, g x i = if i < N ∧ k ≤ i then x i else a i := by
    intro k
    induction k with
    | zero =>
      intro _
      obtain ⟨g, hg, h1, h2⟩ := move_tail N ha hx h
      refine ⟨g, hg, fun i ↦ ?_⟩
      split_ifs with c
      · exact h1 i c.1
      · exact h2 i (by omega)
    | succ k ih =>
      intro hk
      obtain ⟨g, hg, hv⟩ := ih (by omega)
      have hw : Inner (g x) := fun i ↦ by
        rw [hv i]; split_ifs
        exacts [hx i, ha i]
      have hn : Near N ρ a (g x) := fun i hi ↦ by
        rw [hv i]; split_ifs
        · exact h i hi
        · simpa using (abs_nonneg _).trans_lt (h i hi)
      obtain ⟨f, hf, hfv⟩ := move_one N k (by omega) ha hw hn
      refine ⟨f * g, hf.mul hg, fun i ↦ ?_⟩
      rw [HomeoGroup.mul_apply, hfv]
      by_cases hik : i = k
      · subst hik
        rw [update_self, ite_eq_right (by omega)]
      · rw [update_of_ne hik, hv i]
        exact if_congr (by omega) rfl rfl
  obtain ⟨g, hg, hv⟩ := key N le_rfl
  refine ⟨g, hg, funext fun i ↦ ?_⟩
  rw [hv i, ite_eq_right (by omega)]

lemma noncomm {n : ℕ} (_hn : 0 < n) {ρ : ℝ} (hρ : 0 < ρ) {a : Q} (ha : Inner a) :
    ∃ u v : H, Supp u {y | Near n ρ a y} ∧ Supp v {y | Near n ρ a y} ∧ u * v ≠ v * u := by
  obtain ⟨r, hr, hrρ, hr0, hr1⟩ : ∃ r > (0 : ℝ), r < ρ ∧ r < a 0 ∧ (a 0 : ℝ) + r < 1 := by
    refine exists_pos ((gt_mem_nhds hρ).and ((gt_mem_nhds (ha 0).1).and ?_))
    have : Tendsto (fun r : ℝ ↦ (a 0 : ℝ) + r) (𝓝 0) (𝓝 ((a 0 : ℝ) + 0)) :=
      tendsto_const_nhds.add tendsto_id
    rw [add_zero] at this
    exact this.eventually (gt_mem_nhds (ha 0).2)
  let l : Q → ℝ := cut ((Finset.range n).erase 0) a r
  have lm : ∀ y, l y ∈ Icc (0 : ℝ) 1 := cut_mem _ _ hr
  have li : ∀ y z : Q, (∀ j ≠ 0, y j = z j) → l y = l z := fun y z h ↦
    cut_congr fun j hj ↦ h j (Finset.ne_of_mem_erase hj)
  have key : ∀ s s' : ℝ, 0 < s → s ≤ r → 0 < s' → s' < s →
      ∃ D : Shear, D.S = {0} ∧ (∀ i, D.α i = a 0 - s) ∧ (∀ i, D.β i = a 0 + s) ∧
        (∀ i y, D.m i y = a 0) ∧ (∀ i y, D.m' i y = a 0 + l y * s') := by
    intro s s' hs hsr hs' hss
    have A : Adm ((a 0 : ℝ) - s) (a 0 + s) (a 0) := ⟨by linarith, by linarith⟩
    have A' : ∀ y, Adm ((a 0 : ℝ) - s) (a 0 + s) (a 0 + l y * s') := fun y ↦ by
      have h1 := mul_nonneg (lm y).1 hs'.le
      have h2 := mul_le_of_le_one_left hs'.le (lm y).2
      exact ⟨by linarith, by linarith⟩
    exact ⟨push 0 (a 0 - s) (a 0 + s) (fun _ ↦ a 0) (fun y ↦ a 0 + l y * s') continuous_const
      (by fun_prop) (by linarith) (by linarith) (fun _ ↦ A) A'
      (fun y z h ↦ by simp [li y z h]), rfl, fun _ ↦ rfl, fun _ ↦ rfl, fun _ _ ↦ rfl,
      fun _ _ ↦ rfl⟩
  obtain ⟨U, US, Uα, Uβ, Um, Um'⟩ := key r (r / 2) hr le_rfl (by linarith) (by linarith)
  obtain ⟨V, VS, Vα, Vβ, Vm, Vm'⟩ :=
    key (r / 8) (r / 16) (by linarith) (by linarith) (by linarith) (by linarith)
  have supp : ∀ (D : Shear) (s s' : ℝ), D.S = {0} → (∀ i, D.α i = a 0 - s) →
      (∀ i, D.β i = a 0 + s) → s ≤ r → (∀ i y, D.m i y = a 0) →
      (∀ i y, D.m' i y = a 0 + l y * s') → Supp D.elt {y | Near n ρ a y} := by
    intro D s s' DS Dα Dβ hsr Dm Dm' y hy
    refine D.fixes fun i hi hyi ↦ ?_
    rw [DS, mem_singleton_iff] at hi
    subst hi
    have : l y = 0 := by
      by_contra hc
      refine hy fun j hj ↦ ?_
      by_cases hj0 : j = 0
      · subst hj0
        rw [Dα, Dβ] at hyi
        rw [abs_lt]; constructor <;> linarith [hyi.1, hyi.2]
      · exact (cut_ne_zero hr hc (Finset.mem_erase.2 ⟨hj0, Finset.mem_range.2 hj⟩)).trans hrρ
    rw [Dm, Dm', this]; ring
  refine ⟨U.elt, V.elt, supp U r _ US Uα Uβ le_rfl Um Um',
    supp V (r / 8) _ VS Vα Vβ (by linarith) Vm Vm', fun hc ↦ ?_⟩
  have U0 : (0 : ℕ) ∈ U.S := by rw [US]; rfl
  have V0 : (0 : ℕ) ∈ V.S := by rw [VS]; rfl
  have la : l a = 1 := cut_self _ _ _
  have AU : Adm ((a 0 : ℝ) - r) (a 0 + r) (a 0) := ⟨by linarith, by linarith⟩
  have AU' : Adm ((a 0 : ℝ) - r) (a 0 + r) (a 0 + r / 2) := ⟨by linarith, by linarith⟩
  have AV : Adm ((a 0 : ℝ) - r / 8) (a 0 + r / 8) (a 0) := ⟨by linarith, by linarith⟩
  have ua : (U.elt a 0 : ℝ) = a 0 + r / 2 := by
    rw [Shear.elt_apply, U.fn_val a U0, Uα, Uβ, Um, Um', la, one_mul, bump_mid AU]
  have va : (V.elt a 0 : ℝ) = a 0 + r / 16 := by
    rw [Shear.elt_apply, V.fn_val a V0, Vα, Vβ, Vm, Vm', la, one_mul, bump_mid AV]
  have vu : (V.elt (U.elt a) 0 : ℝ) = a 0 + r / 2 := by
    rw [Shear.elt_apply V, V.fn_val _ V0, Vα, Vm, ua]
    have : Adm ((a 0 : ℝ) - r / 8) (a 0 + V.β 0 - a 0) (a 0) := by
      rw [Vβ]; exact ⟨by linarith, by linarith⟩
    rw [Vβ] at this ⊢
    exact bump_of_ge AV (by linarith)
  have uv : (U.elt (V.elt a) 0 : ℝ) = bump (a 0 - r) (a 0 + r) (a 0) (a 0 + r / 2)
      (a 0 + r / 16) := by
    have : l (V.elt a) = 1 := by
      rw [← la]
      exact li _ _ fun j hj ↦ V.fn_of_not_mem (by rw [VS]; exact hj)
    rw [Shear.elt_apply U, U.fn_val _ U0, Uα, Uβ, Um, Um', this, one_mul, va]
  have lt := bump_strictMono AU AU' (show (a 0 : ℝ) < a 0 + r / 16 by linarith)
  rw [bump_mid AU, ← uv, ← vu] at lt
  exact lt.ne' (congrArg (fun g : H ↦ (g a 0 : ℝ)) hc)

/-! ## Neighbourhoods of the identity for a coarser group topology -/

/-- The properties of the neighbourhoods of the identity in a Hausdorff group topology on the
homeomorphism group which is coarser than the compact-open one. -/
structure Good (F : Filter H) : Prop where
  prod : ∀ U ∈ F, ∀ k : ℕ, ∃ V ∈ F, (∀ g ∈ V, g⁻¹ ∈ V) ∧
    ∀ l : List H, l.length ≤ k → (∀ g ∈ l, g ∈ V) → l.prod ∈ U
  conj : ∀ g : H, ∀ U ∈ F, {x | g * x * g⁻¹ ∈ U} ∈ F
  small : ∀ U ∈ F, ∃ n : ℕ, ∃ δ > 0, ∀ g, Small n δ g → g ∈ U
  sep : ∀ g : H, g ≠ 1 → ∃ U ∈ F, g ∉ U
  comm : ∀ u v : H, u * v ≠ v * u → ∀ᶠ g in F, g * u * g⁻¹ * v ≠ v * (g * u * g⁻¹)

/-- If the neighbourhoods are not uniformly small, two distinct points can be brought together by
elements of every neighbourhood. -/
lemma far_pair {F : Filter H} (hF : Good F) {n : ℕ} {ε : ℝ} (hε : 0 < ε)
    (bad : ∀ W ∈ F, ∃ g ∈ W, ¬ Small n ε g) :
    ∃ q : Q, q ≠ o ∧ ∀ W ∈ F, ∀ P R : Set Q, IsOpen P → IsOpen R → o ∈ P → q ∈ R →
      ∃ g ∈ W, ∃ x ∈ P, g x ∈ R := by
  let C : Set (Q × Q) := ⋃ i ∈ Finset.range n, {p | ε ≤ |(p.2 i : ℝ) - p.1 i|}
  have hC : IsClosed C := isClosed_biUnion_finset fun i _ ↦
    isClosed_le continuous_const (by fun_prop)
  let A : Set H → Set (Q × Q) := fun W ↦ {p | (∃ g ∈ W, g p.1 = p.2) ∧ p ∈ C}
  let G : Filter (Q × Q) := F.lift' A
  have hmono : Monotone A := fun W W' h p hp ↦
    ⟨hp.1.imp fun g hg ↦ ⟨h hg.1, hg.2⟩, hp.2⟩
  have : G.NeBot := by
    refine (lift'_neBot_iff hmono).2 fun W hW ↦ ?_
    obtain ⟨g, hg, hs⟩ := bad W hW
    simp only [Small, Near, not_forall, not_lt] at hs
    obtain ⟨x, i, hi, hx⟩ := hs
    exact ⟨(x, g x), ⟨g, hg, rfl⟩, mem_biUnion (Finset.mem_range.2 hi) hx⟩
  obtain ⟨⟨a, b⟩, hab⟩ := exists_clusterPt_of_compactSpace G
  have habC : (a, b) ∈ C := by
    refine hC.closure_subset (mem_closure_iff_clusterPt.2 (hab.mono ?_))
    exact le_principal_iff.2 (mem_of_superset (mem_lift' univ_mem) fun p hp ↦ hp.2)
  have hne : b ≠ a := by
    intro h
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.1 habC
    change ε ≤ |(b i : ℝ) - a i| at hi
    rw [h, sub_self, abs_zero] at hi
    linarith
  have base : ∀ W ∈ F, ∀ P R : Set Q, IsOpen P → IsOpen R → a ∈ P → b ∈ R →
      ∃ g ∈ W, ∃ x ∈ P, g x ∈ R := by
    intro W hW P R hP hR ha hb
    obtain ⟨p, hp, hp'⟩ := clusterPt_iff_nonempty.1 hab
      ((hP.prod hR).mem_nhds ⟨ha, hb⟩) (mem_lift' hW)
    obtain ⟨⟨g, hg, hgp⟩, -⟩ := hp'
    exact ⟨g, hg, p.1, hp.1, hgp ▸ hp.2⟩
  obtain ⟨k, hk⟩ :=
    TopologyByExample.PolishSpaces.hilbertCube_homogeneous.out a o
  let K : H := toH k
  have Ka : K a = o := hk
  refine ⟨K b, fun h ↦ hne (inj K (h.trans Ka.symm)), fun W hW P R hP hR ho hq ↦ ?_⟩
  obtain ⟨g, hg, x, hx, hgx⟩ := base _ (hF.conj K W hW) (K ⁻¹' P) (K ⁻¹' R)
    (hP.preimage (cont K)) (hR.preimage (cont K))
    (show K a ∈ P from Ka.symm ▸ ho) hq
  refine ⟨K * g * K⁻¹, hg, K x, hx, ?_⟩
  simpa using hgx

/-- The point with first coordinate `s` and remaining coordinates `z`. -/
def cons (a : I) (z : Q) : Q := fun i ↦ Nat.casesOn i a z

/-- The point of the cube with first coordinate `s`. -/
def pt (s : ℝ) (z : Q) : Q := cons (ci s) z

@[simp] lemma pt_zero (s : ℝ) (z : Q) : pt s z 0 = ci s := rfl

@[simp] lemma pt_succ (s : ℝ) (z : Q) (i : ℕ) : pt s z (i + 1) = z i := rfl

@[fun_prop] lemma continuous_pt (z : Q) : Continuous fun s ↦ pt s z := by
  refine continuous_pi fun i ↦ ?_
  rcases i with - | i
  · exact continuous_ci
  · exact continuous_const

lemma inner_pt {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1) {z : Q} (hz : Inner z) : Inner (pt s z) := by
  intro i
  rcases i with - | i
  · rw [pt_zero, ci_val (Ioo_subset_Icc_self hs)]
    exact hs
  · exact hz i

lemma exists_inner_joined {O : Set Q} (hO : IsOpen O) {x : Q} (hx : x ∈ O) :
    ∃ y ∈ O, Inner y ∧ JoinedIn O y x := by
  have h : ∀ᶠ t in 𝓝 (0 : ℝ), mix x o t ∈ O :=
    (continuous_mix x o).continuousAt.preimage_mem_nhds (hO.mem_nhds (by rwa [mix_zero]))
  obtain ⟨e, he, h'⟩ := Metric.eventually_nhds_iff.1 h
  set d := min (e / 2) 1 with hd
  have d0 : 0 < d := lt_min (by linarith) one_pos
  have d1 : d ≤ 1 := min_le_right _ _
  have hmem : ∀ t ∈ Icc (0 : ℝ) 1, mix x o (d * t) ∈ O := by
    intro t ht
    refine h' ?_
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (mul_nonneg d0.le ht.1)]
    have := mul_le_of_le_one_right d0.le ht.2
    have : d ≤ e / 2 := min_le_left _ _
    linarith
  have hin : Inner (mix x o d) := fun i ↦ by
    rw [mix_val x o ⟨d0.le, d1⟩]
    have h0 := (x i).property
    have h1 : (o i : ℝ) = 1 / 2 := o_val i
    rw [h1]
    constructor <;> nlinarith [h0.1, h0.2]
  refine ⟨mix x o d, by simpa using hmem 1 ⟨zero_le_one, le_rfl⟩, hin, ?_⟩
  refine (JoinedIn.ofLine (f := fun t ↦ mix x o (d * t)) (by fun_prop) (x := x)
    (y := mix x o d) (by simp [mix_zero]) (by simp) ?_).symm
  exact image_subset_iff.2 fun t ht ↦ hmem t ht

/-- The points whose first `M` coordinates are within `τ` of the centre. -/
def cylinder (M : ℕ) (τ : ℝ) : Set Q := {x | ∀ i < M, |(x i : ℝ) - 1 / 2| ≤ τ}

/-- For each face of a cylinder about the centre, a homeomorphism taking the cylinder along the
segment, the centre to one end and the face near the other end. -/
lemma cylinder_maps {z : Q} (hz : Inner z) {c d : ℝ} (hc : 1 / 4 ≤ c) (hcd : c < d)
    (hd : d ≤ 3 / 4) {N M : ℕ} (Npos : 0 < N) (NM : N ≤ M) {ρ : ℝ} (hρ : 0 < ρ) (ρ4 : ρ < 1 / 4)
    (ρz : ∀ i ∈ Finset.range N, ρ < z i ∧ (z i : ℝ) + ρ < 1) {τ : ℝ} (hτ : 0 < τ)
    (τ2 : τ < 1 / 2) :
    ∃ k : ℕ → Bool → H, (∀ i b, k i b o = pt c z) ∧
      (∀ i < M, ∀ b, ∀ x ∈ cylinder M τ, k i b x ∈ ⋃ s ∈ Icc c d, {y | Near N ρ (pt s z) y}) ∧
      ∀ i < M, ∀ b, ∀ x ∈ cylinder M τ, (x i : ℝ) = (if b then 1 / 2 + τ else 1 / 2 - τ) →
        k i b x ∈ {y | Near N ρ (pt d z) y} := by
  classical
  have Mpos : 0 < M := Npos.trans_le NM
  have hc1 : c ∈ Ioo (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  have hd1 : d ∈ Ioo (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  have hcz := inner_pt hc1 hz
  have c0 : (pt c z 0 : ℝ) = c := ci_val (Ioo_subset_Icc_self hc1)
  have d0 : (pt d z 0 : ℝ) = d := ci_val (Ioo_subset_Icc_self hd1)
  let B : Set Q := ⋃ s ∈ Icc c d, {y | Near N ρ (pt s z) y}
  let B₂ : Set Q := {y | Near N ρ (pt d z) y}
  let D : Set Q := cylinder M τ
  have lo : (ci (1 / 2 - τ) : ℝ) = 1 / 2 - τ := ci_val ⟨by linarith, by linarith⟩
  have hi : (ci (1 / 2 + τ) : ℝ) = 1 / 2 + τ := ci_val ⟨by linarith, by linarith⟩
  have face : ∀ j, ∃ φ : I ≃ₜ I, φ (ci (1 / 2)) = pt c z j ∧ (j < N → Monotone φ ∧
      (φ (ci (1 / 2 - τ)) : ℝ) = pt c z j - ρ / 2 ∧
      (φ (ci (1 / 2 + τ)) : ℝ) = if j = 0 then d else pt c z j + ρ / 2) := by
    intro j
    by_cases hj : j < N
    · have hz' : ρ < pt c z j ∧ (pt c z j : ℝ) + ρ < 1 := by
        rcases j with - | j
        · rw [c0]
          exact ⟨by linarith, by linarith⟩
        · exact ρz j (Finset.mem_range.2 (by omega))
      obtain ⟨φ, mono, h1, h2, h3⟩ := three_points (r := τ) (b₁ := pt c z j - ρ / 2)
        (b₂ := pt c z j) (b₃ := if j = 0 then d else pt c z j + ρ / 2) hτ τ2
        (by linarith [hz'.1]) (by linarith)
        (by
          split_ifs with h
          · subst h
            rw [c0]
            exact hcd
          · linarith)
        (by
          split_ifs
          · exact hd1.2
          · linarith [hz'.2])
      exact ⟨φ, Subtype.ext h2, fun _ ↦ ⟨mono, h1, h3⟩⟩
    · have A : Adm 0 1 (1 / 2 : ℝ) := ⟨by norm_num, by norm_num⟩
      have A' : Adm 0 1 (pt c z j : ℝ) := ⟨(hcz j).1, (hcz j).2⟩
      refine ⟨bumpI 0 1 (1 / 2) (pt c z j) A A' le_rfl le_rfl, Subtype.ext ?_,
        fun h ↦ absurd h hj⟩
      rw [bumpI_val, ci_val ⟨by norm_num, by norm_num⟩, bump_mid A]
  choose φ φo φN using face
  have A : Adm 0 1 (1 / 2 : ℝ) := ⟨by norm_num, by norm_num⟩
  let flip : I ≃ₜ I := unitInterval.symmHomeomorph
  have flipv : ∀ t : I, (flip t : ℝ) = 1 - t := fun t ↦ rfl
  let k : ℕ → Bool → H := fun i b ↦ toH (coordMap (Equiv.swap 0 i)
    fun j ↦ if j = 0 ∧ b = false then flip.trans (φ j) else φ j)
  have kval : ∀ i b y j, k i b y j =
      φ j (if j = 0 ∧ b = false then flip (y (Equiv.swap 0 i j)) else y (Equiv.swap 0 i j)) := by
    intro i b y j
    change (if j = 0 ∧ b = false then flip.trans (φ j) else φ j) (y (Equiv.swap 0 i j)) = _
    split_ifs <;> rfl
  have ko : ∀ i b, k i b o = pt c z := by
    intro i b
    funext j
    rw [kval]
    have : flip (ci (1 / 2)) = ci (1 / 2) := by
      apply Subtype.ext
      rw [flipv, ci_val ⟨by norm_num, by norm_num⟩]
      norm_num
    change φ j (if j = 0 ∧ b = false then flip (ci (1 / 2)) else ci (1 / 2)) = _
    rw [this, ite_self, φo]
  -- the image of the cylinder
  have range : ∀ i < M, ∀ b, ∀ x ∈ D, ∀ j < N,
      (pt c z j : ℝ) - ρ / 2 ≤ k i b x j ∧
        (k i b x j : ℝ) ≤ if j = 0 then d else pt c z j + ρ / 2 := by
    intro i hiM b x hx j hj
    obtain ⟨mono, h1, h3⟩ := φN j hj
    have hsw : Equiv.swap 0 i j < M := by
      rw [Equiv.swap_apply_def]
      split_ifs
      exacts [hiM, Mpos, hj.trans_le NM]
    have hx' := abs_le.1 (hx _ hsw)
    set w := if j = 0 ∧ b = false then flip (x (Equiv.swap 0 i j)) else x (Equiv.swap 0 i j)
      with hw
    have hwr : ci (1 / 2 - τ) ≤ w ∧ w ≤ ci (1 / 2 + τ) := by
      rw [← Subtype.coe_le_coe, ← Subtype.coe_le_coe, lo, hi, hw]
      split_ifs
      · rw [flipv]
        exact ⟨by linarith [hx'.2], by linarith [hx'.1]⟩
      · exact ⟨by linarith [hx'.1], by linarith [hx'.2]⟩
    rw [kval, ← hw, ← h1, ← h3]
    exact ⟨mono hwr.1, mono hwr.2⟩
  have kD : ∀ i < M, ∀ b, ∀ x ∈ D, k i b x ∈ B := by
    intro i hiM b x hx
    have h0 := range i hiM b x hx 0 Npos
    rw [ite_eq_left rfl, c0] at h0
    set s := max c (k i b x 0 : ℝ) with hs
    have hsI : s ∈ Icc c d := ⟨le_max_left _ _, max_le hcd.le h0.2⟩
    refine mem_biUnion hsI fun j hj ↦ ?_
    rcases j with - | j
    · rw [pt_zero, ci_val ⟨by linarith [hsI.1], by linarith [hsI.2]⟩, abs_lt]
      have : s ≤ (k i b x 0 : ℝ) + ρ / 2 := max_le (by linarith [h0.1]) (by linarith)
      exact ⟨by linarith, by linarith [le_max_right c (k i b x 0 : ℝ)]⟩
    · have h := range i hiM b x hx (j + 1) hj
      rw [ite_eq_right (Nat.succ_ne_zero _), pt_succ] at h
      rw [pt_succ, abs_lt]
      exact ⟨by linarith [h.1], by linarith [h.2]⟩
  have kface : ∀ i < M, ∀ b, ∀ x ∈ D, (x i : ℝ) = (if b then 1 / 2 + τ else 1 / 2 - τ) →
      k i b x ∈ B₂ := by
    intro i hiM b x hx hxi j hj
    rcases j with - | j
    · have : k i b x 0 = φ 0 (ci (1 / 2 + τ)) := by
        rw [kval, Equiv.swap_apply_left]
        congr 1
        apply Subtype.ext
        rw [hi]
        cases b
        · rw [ite_eq_left ⟨rfl, rfl⟩, flipv, hxi, ite_eq_right Bool.false_ne_true]
          ring
        · rw [ite_eq_right (fun h ↦ Bool.noConfusion h.2), hxi, ite_eq_left rfl]
      rw [this, (φN 0 Npos).2.2, ite_eq_left rfl, d0, sub_self, abs_zero]
      exact hρ
    · have h := range i hiM b x hx (j + 1) hj
      rw [ite_eq_right (Nat.succ_ne_zero _), pt_succ] at h
      rw [pt_succ, abs_lt]
      exact ⟨by linarith [h.1], by linarith [h.2]⟩
  exact ⟨k, ko, kD, kface⟩

/-- **The short path lemma**: the two ends of a horizontal segment can be joined inside any
neighbourhood of the segment by a path lying in an open set whose support group is small. -/
lemma short_path {F : Filter H} (hF : Good F) {q : Q} (hq : q ≠ o)
    (far : ∀ W ∈ F, ∀ P R : Set Q, IsOpen P → IsOpen R → o ∈ P → q ∈ R →
      ∃ g ∈ W, ∃ x ∈ P, g x ∈ R)
    {U : Set H} (hU : U ∈ F) {z : Q} (hz : Inner z) {c d : ℝ} (hc : 1 / 4 ≤ c) (hcd : c < d)
    (hd : d ≤ 3 / 4) (n₀ : ℕ) {η : ℝ} (hη : 0 < η) :
    ∃ O : Set Q, IsOpen O ∧ (∀ x ∈ O, ∃ s ∈ Icc c d, Near n₀ η (pt s z) x) ∧
      JoinedIn O (pt c z) (pt d z) ∧ ∀ g, Supp g O → g ∈ U := by
  classical
  obtain ⟨W, hW, Winv, Wprod⟩ := hF.prod U hU 5
  obtain ⟨n₁, δ₁, hδ₁, hsmall⟩ := hF.small W hW
  set N := max (max n₀ n₁) 1 with hN
  have Npos : 0 < N := lt_of_lt_of_le one_pos (le_max_right _ _)
  have Nn₀ : n₀ ≤ N := (le_max_left _ _).trans (le_max_left _ _)
  have Nn₁ : n₁ ≤ N := (le_max_right _ _).trans (le_max_left _ _)
  have lim : ∀ (a b : ℝ), a < b → ∀ᶠ r : ℝ in 𝓝 0, a + r < b := fun a b h ↦ by
    have : Tendsto (fun r : ℝ ↦ a + r) (𝓝 0) (𝓝 (a + 0)) := tendsto_const_nhds.add tendsto_id
    rw [add_zero] at this
    exact this.eventually (gt_mem_nhds h)
  obtain ⟨ρ, hρ, ρη, ρδ, ρcd, ρ4, ρz⟩ : ∃ ρ > (0 : ℝ), ρ < η ∧ ρ + ρ < δ₁ ∧ ρ + ρ < d - c ∧
      ρ < 1 / 4 ∧ ∀ i ∈ Finset.range N, ρ < z i ∧ (z i : ℝ) + ρ < 1 := by
    have two : ∀ b : ℝ, 0 < b → ∀ᶠ r : ℝ in 𝓝 0, r + r < b := fun b hb ↦ by
      filter_upwards [gt_mem_nhds (show (0 : ℝ) < b / 2 by linarith)] with r hr
      linarith
    refine exists_pos ((gt_mem_nhds hη).and ((two _ hδ₁).and ((two _ (sub_pos.2 hcd)).and
      ((gt_mem_nhds (by norm_num : (0 : ℝ) < 1 / 4)).and
        ((Finset.eventually_all _).2 fun i _ ↦ ?_)))))
    exact (gt_mem_nhds (hz i).1).and (lim _ _ (hz i).2)
  have hc1 : c ∈ Ioo (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  have hd1 : d ∈ Ioo (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  have hcz := inner_pt hc1 hz
  have hdz := inner_pt hd1 hz
  have c0 : (pt c z 0 : ℝ) = c := ci_val (Ioo_subset_Icc_self hc1)
  have d0 : (pt d z 0 : ℝ) = d := ci_val (Ioo_subset_Icc_self hd1)
  let B₁ : Set Q := {y | Near N ρ (pt c z) y}
  let B₂ : Set Q := {y | Near N ρ (pt d z) y}
  let B : Set Q := ⋃ s ∈ Icc c d, {y | Near N ρ (pt s z) y}
  have B₁B : B₁ ⊆ B := fun y hy ↦ mem_biUnion (left_mem_Icc.2 hcd.le) hy
  have B₂B : B₂ ⊆ B := fun y hy ↦ mem_biUnion (right_mem_Icc.2 hcd.le) hy
  have hB : IsOpen B := isOpen_biUnion fun s _ ↦ isOpen_near _ _ _
  have disj : ∀ y, y ∈ B₁ → y ∉ B₂ := by
    intro y h1 h2
    have a := abs_lt.1 (h1 0 Npos)
    have b := abs_lt.1 (h2 0 Npos)
    rw [c0] at a
    rw [d0] at b
    linarith [a.2, b.1]
  obtain ⟨i₁, hi₁⟩ := Function.ne_iff.1 hq
  have hi₁' : 0 < |(q i₁ : ℝ) - 1 / 2| := by
    rw [abs_pos, sub_ne_zero]
    exact fun h ↦ hi₁ (Subtype.ext (h.trans (o_val i₁).symm))
  set M := max N (i₁ + 1) with hM
  have NM : N ≤ M := le_max_left _ _
  have Mpos : 0 < M := Npos.trans_le NM
  obtain ⟨τ, hτ, τq, τ2⟩ : ∃ τ > (0 : ℝ), τ < |(q i₁ : ℝ) - 1 / 2| ∧ τ < 1 / 2 :=
    exists_pos ((gt_mem_nhds hi₁').and (gt_mem_nhds (by norm_num)))
  obtain ⟨k, ko, kD, kface⟩ := cylinder_maps hz hc hcd hd Npos NM hρ ρ4 ρz hτ τ2
  let D : Set Q := cylinder M τ
  have hD : IsClosed D := by
    have : D = ⋂ i ∈ Finset.range M, {x : Q | |(x i : ℝ) - 1 / 2| ≤ τ} := by
      ext x; simp [D, cylinder]
    rw [this]
    exact isClosed_biInter fun i _ ↦ isClosed_le (by fun_prop) continuous_const
  have qD : q ∉ D := fun h ↦
    absurd (h i₁ (lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _))) (not_le.2 τq)
  -- neighbourhoods
  have h1 : {g : H | ∀ i ∈ Finset.range M, ∀ b : Bool, k i b * g * (k i b)⁻¹ ∈ W} ∈ F :=
    (Filter.eventually_all_finset _).2 fun i _ ↦
      Filter.eventually_all.2 fun b ↦ hF.conj (k i b) W hW
  obtain ⟨V, hV, Vinv, Vprod⟩ := hF.prod _ h1 3
  obtain ⟨n₂, δ₂, hδ₂, hV'⟩ := hF.small V hV
  have kopen : IsOpen (⋂ i ∈ Finset.range M, ⋂ b : Bool, k i b ⁻¹' B₁) :=
    isOpen_biInter_finset fun i _ ↦ isOpen_iInter_of_finite fun b ↦
      (isOpen_near _ _ _).preimage (cont _)
  have ko' : o ∈ ⋂ i ∈ Finset.range M, ⋂ b : Bool, k i b ⁻¹' B₁ :=
    mem_iInter₂.2 fun i _ ↦ mem_iInter.2 fun b ↦ by
      rw [mem_preimage, ko]
      exact near_self _ hρ _
  obtain ⟨n₃, δ₃, hδ₃, h3⟩ := box_in_open kopen ko'
  set Mp := max (max n₂ n₃) M with hMp
  obtain ⟨ρp, hρp, ρp2, ρp3, ρpτ⟩ : ∃ r > (0 : ℝ), r + r < δ₂ ∧ r < δ₃ ∧ r < τ := by
    have : ∀ᶠ r : ℝ in 𝓝 0, r + r < δ₂ := by
      filter_upwards [gt_mem_nhds (show (0 : ℝ) < δ₂ / 2 by linarith)] with r hr
      linarith
    exact exists_pos (this.and ((gt_mem_nhds hδ₃).and (gt_mem_nhds hτ)))
  let P : Set Q := {y | Near Mp ρp o y}
  have hP : IsOpen P := isOpen_near _ _ _
  have oP : o ∈ P := near_self _ hρp _
  have PV : ∀ g, Supp g P → g ∈ V := fun g hg ↦
    hV' g (supp_small_box hδ₂ ((le_max_left _ _).trans (le_max_left _ _)) (by linarith) hg)
  have PD : ∀ y ∈ P, ∀ i < M, |(y i : ℝ) - 1 / 2| < τ := fun y hy i hiM ↦ by
    have := hy i (hiM.trans_le (le_max_right _ _))
    rw [o_val] at this
    exact this.trans ρpτ
  have kP : ∀ y ∈ P, ∀ i < M, ∀ b, k i b y ∈ B₁ := fun y hy i hiM b ↦ by
    have := h3 y (Near.mono hy ((le_max_right _ _).trans (le_max_left _ _)) ρp3.le)
    exact mem_iInter.1 (mem_iInter₂.1 this i (Finset.mem_range.2 hiM)) b
  obtain ⟨u, v, hu, hv, huv⟩ := noncomm (n := Mp) (Mpos.trans_le (le_max_right _ _)) hρp inner_o
  obtain ⟨g, ⟨hgV, hgc⟩, x, hxP, hxD⟩ := far _ (inter_mem hV (hF.comm u v huv)) P Dᶜ hP
    hD.isOpen_compl oP qD
  obtain ⟨y, hyP, hgy⟩ : ∃ y ∈ P, g y ∈ P := by
    by_contra h
    push Not at h
    refine hgc (Supp.commute hu.conj' hv (disjoint_left.2 ?_))
    rintro _ ⟨y, hy, rfl⟩ hgy
    exact h y hy hgy
  -- the first exit from the cylinder
  let γ : ℝ → Q := fun t ↦ g (mix y x t)
  have hγ : Continuous γ := (cont g).comp (continuous_mix y x)
  have hne : (Finset.range M).Nonempty := Finset.nonempty_range_iff.2 Mpos.ne'
  let f : ℝ → ℝ := fun t ↦ (Finset.range M).sup' hne fun i ↦ |(γ t i : ℝ) - 1 / 2|
  have hf : Continuous f := Continuous.finset_sup'_apply hne fun i _ ↦ by fun_prop
  have f0 : f 0 < τ := by
    refine (Finset.sup'_lt_iff hne).2 fun i hiM ↦ ?_
    simp only [γ, mix_zero]
    exact PD _ hgy i (Finset.mem_range.1 hiM)
  have f1 : τ ≤ f 1 := by
    by_contra h
    refine hxD fun i hiM ↦ le_of_lt ?_
    have := (Finset.sup'_lt_iff hne).1 (not_le.1 h) i (Finset.mem_range.2 hiM)
    simpa only [γ, mix_one] using this
  obtain ⟨t₁, ⟨t₁I, ht₁⟩, least⟩ : ∃ t, IsLeast (Icc (0 : ℝ) 1 ∩ {t | τ ≤ f t}) t :=
    (isCompact_Icc.inter_right (isClosed_le continuous_const hf)).exists_isLeast
      ⟨1, right_mem_Icc.2 zero_le_one, f1⟩
  have below : ∀ t ∈ Icc 0 t₁, f t ≤ τ := by
    intro t ht
    by_contra h
    push Not at h
    obtain ⟨s, hs, hfs⟩ := intermediate_value_Icc ht.1 hf.continuousOn ⟨f0.le, h.le⟩
    have h1 : t₁ ≤ s := least ⟨⟨hs.1, hs.2.trans (ht.2.trans t₁I.2)⟩, hfs.ge⟩
    have : s = t := le_antisymm hs.2 (ht.2.trans h1)
    rw [this] at hfs
    linarith
  have ft : f t₁ = τ := le_antisymm (below _ ⟨t₁I.1, le_rfl⟩) ht₁
  obtain ⟨i, hiM, hit⟩ := Finset.exists_mem_eq_sup' hne fun i ↦ |(γ t₁ i : ℝ) - 1 / 2|
  obtain ⟨b, hb⟩ : ∃ b : Bool, (γ t₁ i : ℝ) = if b then 1 / 2 + τ else 1 / 2 - τ := by
    have : |(γ t₁ i : ℝ) - 1 / 2| = τ := hit.symm.trans ft
    rcases (abs_eq hτ.le).1 this with h | h
    · exact ⟨true, by rw [ite_eq_left rfl]; linarith⟩
    · exact ⟨false, by rw [ite_eq_right Bool.false_ne_true]; linarith⟩
  have iM := Finset.mem_range.1 hiM
  have inD : ∀ t ∈ Icc 0 t₁, γ t ∈ D := fun t ht j hj ↦
    (Finset.le_sup' (fun i ↦ |(γ t i : ℝ) - 1 / 2|) (Finset.mem_range.2 hj)).trans (below t ht)
  let K : H := k i b
  let Ω : Set Q := B ∩ (K * g) '' P
  have hΩ : IsOpen Ω := hB.inter ((K * g).toHomeomorph.isOpenMap _ hP)
  have Kγ : ∀ t ∈ Icc 0 t₁, K (γ t) ∈ Ω := fun t ht ↦
    ⟨kD i iM b _ (inD t ht), mix y x t, near_mix hyP hxP ⟨ht.1, ht.2.trans t₁I.2⟩, rfl⟩
  have path : JoinedIn Ω (K (γ 0)) (K (γ t₁)) := by
    refine JoinedIn.ofLine (f := fun t ↦ K (γ (t * t₁)))
      ((cont K).comp (hγ.comp (by fun_prop))).continuousOn (by simp) (by simp) ?_
    exact image_subset_iff.2 fun t ht ↦
      Kγ _ ⟨mul_nonneg ht.1 t₁I.1, mul_le_of_le_one_left t₁I.1 ht.2⟩
  have end0 : K (γ 0) ∈ B₁ := by
    simp only [γ, mix_zero]
    exact kP _ hgy i iM b
  have end1 : K (γ t₁) ∈ B₂ := kface i iM b _ (inD t₁ ⟨t₁I.1, le_rfl⟩) hb
  have small : ∀ h : H, Supp h ((K * g) '' P) → h ∈ W := by
    intro h hh
    have h' := PV _ hh.conj
    have m : g * ((K * g)⁻¹ * h * (K * g)) * g⁻¹ ∈
        {g : H | ∀ i ∈ Finset.range M, ∀ b : Bool, k i b * g * (k i b)⁻¹ ∈ W} := by
      have := Vprod [g, (K * g)⁻¹ * h * (K * g), g⁻¹] (by simp) fun a ha ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
        rcases ha with rfl | rfl | rfl
        exacts [hgV, h', Vinv g hgV]
      simpa only [List.prod_cons, List.prod_nil, mul_one, mul_assoc] using this
    have e : K * (g * ((K * g)⁻¹ * h * (K * g)) * g⁻¹) * K⁻¹ = h := by group
    exact e ▸ m i hiM b
  -- adjust the end points
  obtain ⟨x₁, hx₁, ix₁, path₁⟩ := exists_inner_joined (hΩ.inter (isOpen_near N ρ (pt c z)))
    ⟨Kγ 0 ⟨le_rfl, t₁I.1⟩, end0⟩
  obtain ⟨x₂, hx₂, ix₂, path₂⟩ := exists_inner_joined (hΩ.inter (isOpen_near N ρ (pt d z)))
    ⟨Kγ t₁ ⟨t₁I.1, le_rfl⟩, end1⟩
  obtain ⟨j₁, s₁, v₁⟩ := move N hcz ix₁ hx₁.2
  obtain ⟨j₂, s₂, v₂⟩ := move N hdz ix₂ hx₂.2
  have jc : (j₂ * j₁) x₁ = pt c z := by
    rw [HomeoGroup.mul_apply, v₁]
    exact s₂ _ (disj _ (near_self _ hρ _))
  have jd : (j₂ * j₁) x₂ = pt d z := by
    rw [HomeoGroup.mul_apply, s₁ x₂ fun h ↦ disj _ h hx₂.2, v₂]
  have jB : Supp (j₂ * j₁) B := (s₂.mono B₂B).mul (s₁.mono B₁B)
  refine ⟨(j₂ * j₁) '' Ω, (j₂ * j₁).toHomeomorph.isOpenMap _ hΩ, ?_, ?_, ?_⟩
  · rintro _ ⟨w, hw, rfl⟩
    obtain ⟨s, hs, h⟩ := mem_iUnion₂.1 (jB.mapsTo hw.1)
    exact ⟨s, hs, Near.mono h Nn₀ ρη.le⟩
  · rw [← jc, ← jd]
    exact ((path₁.mono inter_subset_left).trans
      (path.trans (path₂.mono inter_subset_left).symm)).map (cont (j₂ * j₁)).continuousOn
  · intro h hh
    have m := small _ (hh.conj.mono inter_subset_right)
    have m₁ : j₁ ∈ W := hsmall _ (supp_small_box hδ₁ Nn₁ (by linarith) s₁)
    have m₂ : j₂ ∈ W := hsmall _ (supp_small_box hδ₁ Nn₁ (by linarith) s₂)
    have := Wprod [j₂, j₁, (j₂ * j₁)⁻¹ * h * (j₂ * j₁), j₁⁻¹, j₂⁻¹] (by simp) fun a ha ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with rfl | rfl | rfl | rfl | rfl
      exacts [m₂, m₁, m, Winv _ m₁, Winv _ m₂]
    have e : [j₂, j₁, (j₂ * j₁)⁻¹ * h * (j₂ * j₁), j₁⁻¹, j₂⁻¹].prod = h := by
      simp only [List.prod_cons, List.prod_nil]
      group
    exact e ▸ this

/-! ## Compressing a straight segment -/

/-- Paths in finitely many sets, concatenated along the division points `1 / 4 + i * ℓ`. -/
lemma chain_path {ℓ : ℝ} (hℓ : 0 < ℓ) (P : ℕ → ℝ → Q → Prop) (z : Q) (m : ℕ)
    (h : ∀ i < m, ∃ γ : ℝ → Q, Continuous γ ∧ γ (1 / 4 + i * ℓ) = pt (1 / 4 + i * ℓ) z ∧
      γ (1 / 4 + (i + 1 : ℕ) * ℓ) = pt (1 / 4 + (i + 1 : ℕ) * ℓ) z ∧
      ∀ s ∈ Icc (1 / 4 + i * ℓ) (1 / 4 + (i + 1 : ℕ) * ℓ), P i s (γ s)) :
    ∃ L : ℝ → Q, Continuous L ∧ L (1 / 4 + m * ℓ) = pt (1 / 4 + m * ℓ) z ∧
      ∀ i < m, ∀ s ∈ Icc (1 / 4 + i * ℓ) (1 / 4 + (i + 1 : ℕ) * ℓ), P i s (L s) := by
  induction m with
  | zero =>
    exact ⟨fun _ ↦ pt (1 / 4 + (0 : ℕ) * ℓ) z, continuous_const, rfl,
      fun i hi ↦ absurd hi (Nat.not_lt_zero i)⟩
  | succ m ih =>
    obtain ⟨L, hL, Le, LP⟩ := ih fun i hi ↦ h i (Nat.lt_succ_of_lt hi)
    obtain ⟨γ, hγ, γ0, γ1, γP⟩ := h m (Nat.lt_succ_self m)
    have glue : L (1 / 4 + m * ℓ) = γ (1 / 4 + m * ℓ) := Le.trans γ0.symm
    have mono : ∀ a b : ℕ, a ≤ b → 1 / 4 + (a : ℝ) * ℓ ≤ 1 / 4 + (b : ℝ) * ℓ := fun a b hab ↦ by
      have := mul_le_mul_of_nonneg_right (Nat.cast_le (α := ℝ).2 hab) hℓ.le
      linarith
    refine ⟨fun s ↦ if s ≤ 1 / 4 + m * ℓ then L s else γ s, ?_, ?_, ?_⟩
    · exact Continuous.if_le hL hγ continuous_id continuous_const fun s hs ↦ by rw [hs, glue]
    · have : ¬ 1 / 4 + ((m + 1 : ℕ) : ℝ) * ℓ ≤ 1 / 4 + m * ℓ := by
        push_cast
        linarith
      dsimp only
      rw [ite_eq_right this, γ1]
    · intro i hi s hs
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi' | rfl
      · have : s ≤ 1 / 4 + m * ℓ := hs.2.trans (mono _ _ hi')
        dsimp only
        rw [ite_eq_left this]
        exact LP i hi' s hs
      · by_cases c : s ≤ 1 / 4 + i * ℓ
        · have e : s = 1 / 4 + i * ℓ := le_antisymm c hs.1
          dsimp only
          rw [ite_eq_left c, e, glue]
          exact γP _ (e ▸ hs)
        · dsimp only
          rw [ite_eq_right c]
          exact γP s hs

/-- Clamp to the middle half of the interval. -/
def mid (t : ℝ) : ℝ := max (1 / 4) (min t (3 / 4))

lemma mid_mem (t : ℝ) : mid t ∈ Icc (1 / 4 : ℝ) (3 / 4) :=
  ⟨le_max_left _ _, max_le (by norm_num) (min_le_right _ _)⟩

lemma mid_of_mem {t : ℝ} (h : t ∈ Icc (1 / 4 : ℝ) (3 / 4)) : mid t = t := by
  rw [mid, min_eq_left h.2, max_eq_right h.1]

@[fun_prop] lemma continuous_mid : Continuous mid := by
  unfold mid
  fun_prop

/-- A single small homeomorphism taking the points `(s, z)` onto the path `L`, up to the first
`l` coordinates, with a spare coordinate `r` recording `s`. -/
lemma straighten {z : Q} (hz : Inner z) {L : ℝ → Q} (hL : Continuous L)
    (hLi : ∀ s ∈ Icc (1 / 4 : ℝ) (3 / 4), Inner (L s)) {n l r : ℕ} (hr : 0 < r) (hlr : l ≤ r)
    (hnr : n ≤ r) {δ : ℝ} (hδ : 0 < δ)
    (close : ∀ s ∈ Icc (1 / 4 : ℝ) (3 / 4), Near n δ (pt s z) (L s)) :
    ∃ h : H, Small n δ h ∧ ∀ s ∈ Icc (1 / 4 : ℝ) (3 / 4), ∀ j < l, h (pt s z) j = L s j := by
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_lt hr
  rw [Nat.zero_add] at hlr hnr
  have I01 : ∀ t, mid t ∈ Ioo (0 : ℝ) 1 := fun t ↦
    ⟨by linarith [(mid_mem t).1], by linarith [(mid_mem t).2]⟩
  let D₁ : Shear := push (r + 1) 0 1 (fun _ ↦ z r) (fun x ↦ mid (x 0)) continuous_const
    (by fun_prop) le_rfl le_rfl (fun _ ↦ ⟨(hz r).1, (hz r).2⟩)
    (fun x ↦ ⟨(I01 _).1, (I01 _).2⟩)
    fun x y h ↦ by
      have : x 0 = y 0 := h 0 (by omega)
      simp [this]
  have inn : ∀ x : Q, Inner (pt (mid (x (r + 1))) z) := fun x ↦ inner_pt (I01 _) hz
  have inn' : ∀ x : Q, Inner (L (mid (x (r + 1)))) := fun x ↦ hLi _ (mid_mem _)
  let D₂ : Shear :=
    { S := {j | j < l}
      α := fun _ ↦ 0
      β := fun _ ↦ 1
      m := fun j x ↦ pt (mid (x (r + 1))) z j
      m' := fun j x ↦ L (mid (x (r + 1))) j
      cont := fun j _ ↦ continuous_subtypeVal.comp ((continuous_apply j).comp
        ((continuous_pt z).comp (by fun_prop)))
      cont' := fun j _ ↦ continuous_subtypeVal.comp ((continuous_apply j).comp
        (hL.comp (by fun_prop)))
      bounds := fun _ _ ↦ ⟨le_rfl, le_rfl⟩
      adm := fun j _ x ↦ ⟨(inn x j).1, (inn x j).2⟩
      adm' := fun j _ x ↦ ⟨(inn' x j).1, (inn' x j).2⟩
      indep := fun j _ x y h ↦ by
        have : x (r + 1) = y (r + 1) := h (r + 1) (show ¬ r + 1 < l by omega)
        simp [this] }
  refine ⟨D₂.elt * D₁.elt, fun x i hi ↦ ?_, fun s hs j hj ↦ ?_⟩
  · have e1 : D₁.elt x i = x i := D₁.fn_of_not_mem (show i ∉ D₁.S from
      (show i ≠ r + 1 by omega))
    rw [HomeoGroup.mul_apply]
    by_cases hil : i < l
    · have h1 := D₂.abs_sub (D₁.elt x) (i := i) hil
      rw [e1] at h1
      refine h1.trans_lt ?_
      exact close _ (mid_mem _) i hi
    · have : D₂.elt (D₁.elt x) i = D₁.elt x i := D₂.fn_of_not_mem (show i ∉ D₂.S from hil)
      rw [this, e1]
      simpa using hδ
  · have s01 : s ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hs.1], by linarith [hs.2]⟩
    have m0 : mid (pt s z 0 : ℝ) = s := by rw [pt_zero, ci_val s01, mid_of_mem hs]
    have e2 : (D₁.elt (pt s z) (r + 1) : ℝ) = s := by
      rw [Shear.elt_apply, D₁.fn_val _ (show r + 1 ∈ D₁.S from rfl)]
      change bump 0 1 (z r) (mid (pt s z 0)) (z r) = s
      rw [bump_mid ⟨(hz r).1, (hz r).2⟩, m0]
    have e3 : D₁.elt (pt s z) j = pt s z j :=
      D₁.fn_of_not_mem (show j ∉ D₁.S from (show j ≠ r + 1 by omega))
    have e4 : mid (D₁.elt (pt s z) (r + 1)) = s := by rw [e2, mid_of_mem hs]
    rw [HomeoGroup.mul_apply]
    apply Subtype.ext
    rw [Shear.elt_apply D₂, D₂.fn_val _ (show j ∈ D₂.S from hj)]
    change bump 0 1 (pt (mid (D₁.elt (pt s z) (r + 1))) z j)
      (L (mid (D₁.elt (pt s z) (r + 1))) j) (D₁.elt (pt s z) j) = L s j
    rw [e4, e3]
    have := inner_pt (s := s) ⟨by linarith [hs.1], by linarith [hs.2]⟩ hz j
    exact bump_mid ⟨this.1, this.2⟩

/-- Pushing the segment along its own direction. -/
lemma slide {n : ℕ} {κ : ℝ} (hκ : 0 < κ) (z : Q) {t t' e : ℝ}
    (htt : t < t') (ht' : t' < e) (he : e ≤ 3 / 4) {α : ℝ} (hα : 0 ≤ α)
    (hαt : α < t) :
    ∃ f : H, (∀ x, f x ≠ x → (x 0 : ℝ) ∈ Ioo α e ∧ ∀ j, j + 1 < n → |(x (j + 1) : ℝ) - z j| < κ) ∧
      ∀ s ∈ Icc t (3 / 4), ∃ s' ∈ Icc t' (3 / 4), f (pt s z) = pt s' z := by
  let c : Q := pt 0 z
  let J : Finset ℕ := (Finset.range n).erase 0
  let l : Q → ℝ := cut J c κ
  have lm : ∀ y, l y ∈ Icc (0 : ℝ) 1 := cut_mem _ _ hκ
  have A : Adm α e t := ⟨hαt, htt.trans ht'⟩
  have A' : ∀ y, Adm α e (t + l y * (t' - t)) := fun y ↦ by
    have := mix_mem_Ioo (α := α) (β := e) (a := t) (b := t') ⟨hαt, htt.trans ht'⟩
      ⟨hαt.trans htt, ht'⟩ (lm y)
    exact ⟨this.1, this.2⟩
  let D : Shear := push 0 α e (fun _ ↦ t) (fun y ↦ t + l y * (t' - t)) continuous_const
    (by fun_prop) hα (by linarith) (fun _ ↦ A) A' fun x y h ↦ by
      have : l x = l y := cut_congr fun j hj ↦ h j (Finset.ne_of_mem_erase hj)
      simp [this]
  refine ⟨D.elt, fun x hx ↦ ?_, fun s hs ↦ ?_⟩
  · have h0 : (x 0 : ℝ) ∈ Ioo α e ∧ l x ≠ 0 := by
      by_contra hc
      refine hx (D.fixes fun i hi hxi ↦ ?_)
      have hi0 : i = 0 := hi
      rw [hi0] at hxi
      have : l x = 0 := by
        by_contra h
        exact hc ⟨hxi, h⟩
      change t = t + l x * (t' - t)
      rw [this]
      ring
    refine ⟨h0.1, fun j hj ↦ ?_⟩
    exact cut_ne_zero hκ h0.2 (i := j + 1)
      (Finset.mem_erase.2 ⟨Nat.succ_ne_zero _, Finset.mem_range.2 hj⟩)
  · have s01 : s ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hs.1], by linarith [hs.2]⟩
    have s0 : (pt s z 0 : ℝ) = s := by rw [pt_zero, ci_val s01]
    have l1 : l (pt s z) = 1 := by
      have : l (pt s z) = l c := cut_congr fun j hj ↦ by
        obtain ⟨j', rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Finset.ne_of_mem_erase hj)
        rfl
      rw [this]
      exact cut_self _ _ _
    set s' := bump α e t t' s with hs'
    have A1 : Adm α e t' := ⟨hαt.trans htt, ht'⟩
    have mono := bump_strictMono A A1
    have low : t' ≤ s' := (bump_mid (m' := t') A).symm.le.trans (mono.monotone hs.1)
    have high : s' ≤ 3 / 4 := by
      rcases le_total s e with h | h
      · have := mono.monotone h
        rw [bump_of_ge A le_rfl] at this
        exact this.trans he
      · rw [hs', bump_of_ge A h]
        exact hs.2
    refine ⟨s', ⟨low, high⟩, funext fun i ↦ ?_⟩
    rcases i with - | i
    · apply Subtype.ext
      rw [pt_zero, ci_val ⟨by linarith, by linarith⟩, Shear.elt_apply,
        D.fn_val _ (show 0 ∈ D.S from rfl)]
      change bump α e t (t + l (pt s z) * (t' - t)) (pt s z 0) = s'
      rw [l1, one_mul, s0, add_sub_cancel]
    · exact D.fn_of_not_mem (show i + 1 ∉ D.S from Nat.succ_ne_zero i)

/-- A single small homeomorphism taking each piece of the segment into the corresponding open
set. -/
lemma align {z : Q} (hz : Inner z) {ℓ : ℝ} (hℓ : 0 < ℓ) {δ : ℝ} (hδ : 0 < δ) (ℓδ : ℓ < δ / 4)
    {m : ℕ} (end_ : 1 / 4 + (m : ℝ) * ℓ = 3 / 4) {n : ℕ} {V : Set H}
    (hsmall : ∀ g, Small n δ g → g ∈ V) (O : ℕ → Set Q) (Oopen : ∀ i < m, IsOpen (O i))
    (Otube : ∀ i < m, ∀ x ∈ O i, ∃ s ∈ Icc (1 / 4 + i * ℓ) (1 / 4 + (i + 1 : ℕ) * ℓ),
      Near n (δ / 4) (pt s z) x)
    (Ojoin : ∀ i < m, JoinedIn (O i) (pt (1 / 4 + i * ℓ) z) (pt (1 / 4 + (i + 1 : ℕ) * ℓ) z)) :
    ∃ h : H, h ∈ V ∧ ∀ i < m, ∀ s ∈ Icc (1 / 4 + i * ℓ) (1 / 4 + (i + 1 : ℕ) * ℓ),
      h (pt s z) ∈ O i := by
  classical
  have mpos : (0 : ℝ) < m := by
    by_contra h
    have : (m : ℝ) = 0 := le_antisymm (not_lt.1 h) (Nat.cast_nonneg m)
    rw [this] at end_
    norm_num at end_
  let a : ℕ → ℝ := fun i ↦ 1 / 4 + i * ℓ
  have amono : ∀ i j : ℕ, i ≤ j → a i ≤ a j := fun i j h ↦ by
    have := mul_le_mul_of_nonneg_right (Nat.cast_le (α := ℝ).2 h) hℓ.le
    change 1 / 4 + (i : ℝ) * ℓ ≤ 1 / 4 + (j : ℝ) * ℓ
    linarith
  have a0 : ∀ i, 1 / 4 ≤ a i := fun i ↦ by
    have := amono 0 i (Nat.zero_le _)
    simpa [a] using this
  have a1 : ∀ i ≤ m, a i ≤ 3 / 4 := fun i hi ↦ (amono i m hi).trans end_.le
  have astep : ∀ i : ℕ, a (i + 1) = a i + ℓ := fun i ↦ by
    change 1 / 4 + ((i + 1 : ℕ) : ℝ) * ℓ = 1 / 4 + (i : ℝ) * ℓ + ℓ
    push_cast
    ring
  have asub : ∀ i < m, Icc (a i) (a (i + 1)) ⊆ Icc (1 / 4 : ℝ) (3 / 4) := fun i hi ↦
    Icc_subset_Icc (a0 i) (a1 _ hi)
  have paths : ∀ i < m, ∃ γ : ℝ → Q, Continuous γ ∧ γ (a i) = pt (a i) z ∧
      γ (a (i + 1)) = pt (a (i + 1)) z ∧
      ∀ s ∈ Icc (a i) (a (i + 1)), γ s ∈ O i := by
    intro i hi
    obtain ⟨p, hp⟩ := Ojoin i hi
    refine ⟨fun s ↦ p.extend ((s - a i) / ℓ), p.continuous_extend.comp (by fun_prop), ?_, ?_, ?_⟩
    · simp only [sub_self, zero_div, Path.extend_zero]
      rfl
    · have : (a (i + 1) - a i) / ℓ = 1 := by
        rw [astep, add_sub_cancel_left, div_self hℓ.ne']
      simp only [this, Path.extend_one]
      rfl
    · intro s hs
      have h : (s - a i) / ℓ ∈ Icc (0 : ℝ) 1 := by
        rw [astep] at hs
        exact ⟨div_nonneg (by linarith [hs.1]) hℓ.le, (div_le_one hℓ).2 (by linarith [hs.2])⟩
      change p.extend _ ∈ O i
      rw [p.extend_apply h]
      exact hp _
  obtain ⟨L, hL, -, LO⟩ := chain_path hℓ (fun i _ x ↦ x ∈ O i) z m paths
  have cover : ∀ s ∈ Icc (1 / 4 : ℝ) (3 / 4), ∃ i < m, s ∈ Icc (a i) (a (i + 1)) := by
    intro s hs
    have : ∀ k ≤ m, 0 < k → s ≤ a k → ∃ i < k, s ∈ Icc (a i) (a (i + 1)) := by
      intro k
      induction k with
      | zero => exact fun _ h ↦ absurd h (lt_irrefl 0)
      | succ k ih =>
        intro hk _ hsk
        by_cases c : a k ≤ s
        · exact ⟨k, Nat.lt_succ_self _, c, hsk⟩
        · rcases Nat.eq_zero_or_pos k with rfl | kpos
          · exact absurd (by simpa [a] using hs.1) c
          · obtain ⟨i, hi, h⟩ := ih (by omega) kpos (le_of_not_ge c)
            exact ⟨i, Nat.lt_succ_of_lt hi, h⟩
    exact this m le_rfl (by exact_mod_cast mpos) (hs.2.trans end_.ge)
  have LOm : ∀ s ∈ Icc (1 / 4 : ℝ) (3 / 4), ∃ i < m, s ∈ Icc (a i) (a (i + 1)) ∧ L s ∈ O i := by
    intro s hs
    obtain ⟨i, hi, h⟩ := cover s hs
    exact ⟨i, hi, h, LO i hi s h⟩
  -- tolerances
  have tol : ∀ i, i < m → ∃ l : ℕ, ∃ τ > 0, ∀ s ∈ Icc (a i) (a (i + 1)), ∀ y,
      Near l τ (L s) y → y ∈ O i := fun i hi ↦ by
    obtain ⟨l, τ, hτ, h⟩ := compact_in_open ((isCompact_Icc (a := a i) (b := a (i + 1))).image hL)
      (Oopen i hi) (image_subset_iff.2 fun s hs ↦ LO i hi s hs)
    exact ⟨l, τ, hτ, fun s hs y hy ↦ h _ (mem_image_of_mem _ hs) y hy⟩
  choose! l τ τpos htol using tol
  set l₀ := (Finset.range m).sup l with hl₀
  obtain ⟨e, epos, eτ, eδ⟩ : ∃ e > (0 : ℝ), (∀ i ∈ Finset.range m, e < τ i) ∧ e < δ / 4 := by
    exact exists_pos (((Finset.eventually_all _).2 fun i hi ↦
      gt_mem_nhds (τpos i (Finset.mem_range.1 hi))).and (gt_mem_nhds (by positivity)))
  obtain ⟨d, dpos, d1, de⟩ : ∃ d > (0 : ℝ), d < 1 ∧ d < e :=
    exists_pos ((gt_mem_nhds one_pos).and (gt_mem_nhds epos))
  have dI : d ∈ Icc (0 : ℝ) 1 := ⟨dpos.le, d1.le⟩
  let L' : ℝ → Q := fun s ↦ mix (L s) (pt s z) d
  have hL' : Continuous L' := by
    refine continuous_pi fun i ↦ continuous_ci.comp ?_
    have h1 : Continuous fun s ↦ (L s i : ℝ) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp hL)
    have h2 : Continuous fun s ↦ (pt s z i : ℝ) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp (continuous_pt z))
    exact h1.add (continuous_const.mul (h2.sub h1))
  have inn : ∀ s ∈ Icc (1 / 4 : ℝ) (3 / 4), Inner (pt s z) := fun s hs ↦
    inner_pt ⟨by linarith [hs.1], by linarith [hs.2]⟩ hz
  have L'i : ∀ s ∈ Icc (1 / 4 : ℝ) (3 / 4), Inner (L' s) := by
    intro s hs j
    rw [mix_val _ _ dI]
    have h1 := (L s j).property
    have h2 := inn s hs j
    constructor
    · nlinarith [h1.1, h2.1]
    · nlinarith [h1.2, h2.2]
  have L'L : ∀ s j, |(L' s j : ℝ) - L s j| ≤ d := by
    intro s j
    rw [mix_val _ _ dI, add_sub_cancel_left, abs_mul, abs_of_nonneg dpos.le]
    refine mul_le_of_le_one_right dpos.le (abs_sub_le_iff.2 ⟨?_, ?_⟩)
    · linarith [(pt s z j).property.2, (L s j).property.1]
    · linarith [(pt s z j).property.1, (L s j).property.2]
  have close : ∀ s ∈ Icc (1 / 4 : ℝ) (3 / 4), Near n δ (pt s z) (L' s) := by
    intro s hs j hj
    obtain ⟨i, hi, hsi, hLO⟩ := LOm s hs
    obtain ⟨s', hs', near⟩ := Otube i hi _ hLO
    have s01 : s ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hs.1], by linarith [hs.2]⟩
    have s'm := asub i hi hs'
    have s'01 : s' ∈ Icc (0 : ℝ) 1 := ⟨by linarith [s'm.1], by linarith [s'm.2]⟩
    have h3 : |(pt s' z j : ℝ) - pt s z j| ≤ ℓ := by
      rcases j with - | j
      · rw [pt_zero, pt_zero, ci_val s01, ci_val s'01, abs_le]
        change s' ∈ Icc (a i) (a (i + 1)) at hs'
        rw [astep] at hsi hs'
        exact ⟨by linarith [hsi.2, hs'.1], by linarith [hsi.1, hs'.2]⟩
      · simpa using hℓ.le
    have h1 := L'L s j
    have h2 := near j hj
    have t1 := abs_sub_le (L' s j : ℝ) (L s j) (pt s z j)
    have t2 := abs_sub_le (L s j : ℝ) (pt s' z j) (pt s z j)
    linarith
  set r := max (max l₀ n) 1 with hr
  obtain ⟨h, hsm, hval⟩ := straighten hz hL' L'i (n := n) (l := max l₀ n) (r := r)
    (lt_of_lt_of_le one_pos (le_max_right _ _)) (le_max_left _ _)
    ((le_max_right _ _).trans (le_max_left _ _)) hδ close
  have hV' : h ∈ V := hsmall h hsm
  have inside : ∀ i < m, ∀ s ∈ Icc (a i) (a (i + 1)), h (pt s z) ∈ O i := by
    intro i hi s hs
    refine htol i hi s hs _ fun j hj ↦ ?_
    have hjl : j < max l₀ n :=
      lt_of_lt_of_le hj ((Finset.le_sup (Finset.mem_range.2 hi)).trans (le_max_left _ _))
    rw [hval s (asub i hi hs) j hjl]
    exact (L'L s j).trans_lt (de.trans (eτ i (Finset.mem_range.2 hi)))
  exact ⟨h, hV', inside⟩

/-- Every neighbourhood contains the support group of a neighbourhood of the segment. -/
lemma squeeze_segment {F : Filter H} (hF : Good F) {q : Q} (hq : q ≠ o)
    (far : ∀ W ∈ F, ∀ P R : Set Q, IsOpen P → IsOpen R → o ∈ P → q ∈ R →
      ∃ g ∈ W, ∃ x ∈ P, g x ∈ R)
    {U : Set H} (hU : U ∈ F) {z : Q} (hz : Inner z) :
    ∃ N : Set Q, IsOpen N ∧ (∀ s ∈ Icc (1 / 4 : ℝ) (3 / 4), pt s z ∈ N) ∧
      ∀ g, Supp g N → g ∈ U := by
  classical
  obtain ⟨V, hV, Vinv, Vprod⟩ := hF.prod U hU 7
  obtain ⟨n, δ, hδ, hsmall⟩ := hF.small V hV
  obtain ⟨m, hm⟩ := exists_nat_gt (max 1 (4 / δ))
  have m1 : (1 : ℝ) < m := (le_max_left _ _).trans_lt hm
  have mpos : (0 : ℝ) < m := one_pos.trans m1
  set ℓ : ℝ := 1 / (2 * m) with hℓdef
  have hℓ : 0 < ℓ := by positivity
  have ℓδ : ℓ < δ / 4 := by
    have h1 : 4 / δ < m := (le_max_right _ _).trans_lt hm
    rw [div_lt_iff₀ hδ] at h1
    rw [hℓdef, div_lt_iff₀ (by positivity)]
    nlinarith
  have end_ : 1 / 4 + (m : ℝ) * ℓ = 3 / 4 := by
    rw [hℓdef]
    field_simp
    ring
  let a : ℕ → ℝ := fun i ↦ 1 / 4 + i * ℓ
  have amono : ∀ i j : ℕ, i ≤ j → a i ≤ a j := fun i j h ↦ by
    have := mul_le_mul_of_nonneg_right (Nat.cast_le (α := ℝ).2 h) hℓ.le
    change 1 / 4 + (i : ℝ) * ℓ ≤ 1 / 4 + (j : ℝ) * ℓ
    linarith
  have a0 : ∀ i, 1 / 4 ≤ a i := fun i ↦ by
    have := amono 0 i (Nat.zero_le _)
    simpa [a] using this
  have a1 : ∀ i ≤ m, a i ≤ 3 / 4 := fun i hi ↦ (amono i m hi).trans end_.le
  have astep : ∀ i : ℕ, a (i + 1) = a i + ℓ := fun i ↦ by
    change 1 / 4 + ((i + 1 : ℕ) : ℝ) * ℓ = 1 / 4 + (i : ℝ) * ℓ + ℓ
    push_cast
    ring
  have asub : ∀ i < m, Icc (a i) (a (i + 1)) ⊆ Icc (1 / 4 : ℝ) (3 / 4) := fun i hi ↦
    Icc_subset_Icc (a0 i) (a1 _ hi)
  obtain ⟨W, hW, Winv, Wprod⟩ := hF.prod V hV m
  have short : ∀ i, i < m → ∃ O : Set Q, IsOpen O ∧
      (∀ x ∈ O, ∃ s ∈ Icc (a i) (a (i + 1)), Near n (δ / 4) (pt s z) x) ∧
      JoinedIn O (pt (a i) z) (pt (a (i + 1)) z) ∧ ∀ g, Supp g O → g ∈ W := fun i hi ↦
    short_path hF hq far hW hz (a0 i) (by rw [astep]; linarith) (a1 _ hi) n (by positivity)
  choose! O Oopen Otube Ojoin OW using short
  obtain ⟨h, hV', inside⟩ := align hz hℓ hδ ℓδ end_ hsmall O Oopen Otube Ojoin
  have box : ∀ i, i < m → ∃ n' : ℕ, ∃ κ > 0, ∀ s ∈ Icc (a i) (a (i + 1)), ∀ x,
      Near n' κ (pt s z) x → h x ∈ O i := fun i hi ↦ by
    obtain ⟨n', κ, hκ, hh⟩ := compact_in_open
      ((isCompact_Icc (a := a i) (b := a (i + 1))).image (continuous_pt z))
      ((Oopen i hi).preimage (cont h)) (image_subset_iff.2 fun s hs ↦ inside i hi s hs)
    exact ⟨n', κ, hκ, fun s hs x hx ↦ hh _ (mem_image_of_mem _ hs) x hx⟩
  choose! n' κ κpos hbox using box
  set n₂ := (Finset.range m).sup n' with hn₂
  obtain ⟨κ₀, κ0pos, κκ, κℓ, κ16, κδ⟩ : ∃ k > (0 : ℝ), (∀ i ∈ Finset.range m, k + k < κ i) ∧
      k + k < ℓ ∧ k < 1 / 32 ∧ k < δ / 4 := by
    have two : ∀ b : ℝ, 0 < b → ∀ᶠ k : ℝ in 𝓝 0, k + k < b := fun b hb ↦ by
      filter_upwards [gt_mem_nhds (show (0 : ℝ) < b / 2 by linarith)] with k hk
      linarith
    exact exists_pos (((Finset.eventually_all _).2 fun i hi ↦
      two _ (κpos i (Finset.mem_range.1 hi))).and ((two _ hℓ).and
        ((gt_mem_nhds (by norm_num)).and (gt_mem_nhds (by positivity)))))
  let t : ℕ → ℝ := fun i ↦ a i - κ₀
  have tstep : ∀ i, t (i + 1) = t i + ℓ := fun i ↦ by
    change a (i + 1) - κ₀ = a i - κ₀ + ℓ
    rw [astep]
    ring
  have move1 : ∀ i, i < m → ∃ f : H, Supp f (h ⁻¹' O i) ∧
      ∀ s ∈ Icc (t i) (3 / 4), ∃ s' ∈ Icc (t (i + 1)) (3 / 4), f (pt s z) = pt s' z := by
    intro i hi
    have hκi := κκ i (Finset.mem_range.2 hi)
    have ai := a0 i
    obtain ⟨f, fs, fv⟩ := slide (n := n₂) κ0pos z (t := t i) (t' := t (i + 1))
      (e := a (i + 1)) (by rw [tstep]; linarith)
      (by change a (i + 1) - κ₀ < a (i + 1); linarith) (a1 _ hi) (α := a i - (κ₀ + κ₀))
      (by linarith) (by change a i - (κ₀ + κ₀) < a i - κ₀; linarith)
    refine ⟨f, fun x hx ↦ ?_, fv⟩
    by_contra hfx
    obtain ⟨h0, hj⟩ := fs x hfx
    set s := max (a i) (x 0 : ℝ) with hs
    have hsI : s ∈ Icc (a i) (a (i + 1)) :=
      ⟨le_max_left _ _, max_le (amono _ _ (Nat.le_succ _)) h0.2.le⟩
    refine hx (hbox i hi s hsI x fun j hjn ↦ ?_)
    rcases j with - | j
    · have s01 : s ∈ Icc (0 : ℝ) 1 := by
        have := asub i hi hsI
        exact ⟨by linarith [this.1], by linarith [this.2]⟩
      rw [pt_zero, ci_val s01, abs_lt]
      have : s ≤ (x 0 : ℝ) + (κ₀ + κ₀) := max_le (by linarith [h0.1]) (by linarith)
      exact ⟨by linarith, by linarith [le_max_right (a i) (x 0 : ℝ)]⟩
    · have : n' i ≤ n₂ := Finset.le_sup (Finset.mem_range.2 hi)
      exact (hj j (hjn.trans_le this)).trans (by linarith)
  choose! f fsupp fval using move1
  have prod : ∀ k ≤ m, ∃ lst : List H, lst.length = k ∧
      (∀ g ∈ lst, ∃ i < m, g = f i) ∧
      ∀ s ∈ Icc (t 0) (3 / 4), ∃ s' ∈ Icc (t k) (3 / 4), lst.prod (pt s z) = pt s' z := by
    intro k
    induction k with
    | zero => exact fun _ ↦ ⟨[], rfl, by simp, fun s hs ↦ ⟨s, hs, rfl⟩⟩
    | succ k ih =>
      intro hk
      obtain ⟨lst, len, mem, val⟩ := ih (by omega)
      refine ⟨f k :: lst, by simp [len], fun g hg ↦ ?_, fun s hs ↦ ?_⟩
      · rcases List.mem_cons.1 hg with rfl | hg
        exacts [⟨k, by omega, rfl⟩, mem g hg]
      · obtain ⟨s', hs', e⟩ := val s hs
        obtain ⟨s'', hs'', e'⟩ := fval k (by omega) s' hs'
        exact ⟨s'', hs'', by rw [List.prod_cons, HomeoGroup.mul_apply, e, e']⟩
  obtain ⟨lst, len, mem, val⟩ := prod m le_rfl
  set g₀ := lst.prod with hg₀
  have conjW : h * g₀ * h⁻¹ ∈ V := by
    have : h * g₀ * h⁻¹ = (lst.map (MulAut.conj h)).prod := by
      rw [hg₀, ← map_list_prod, MulAut.conj_apply]
    rw [this]
    refine Wprod _ (by simp [len]) fun g hg ↦ ?_
    obtain ⟨g', hg', rfl⟩ := List.mem_map.1 hg
    obtain ⟨i, hi, rfl⟩ := mem g' hg'
    rw [MulAut.conj_apply]
    refine OW i hi _ ?_
    refine (fsupp i hi).conj'.mono (image_subset_iff.2 fun x hx ↦ hx)
  let E : Set Q := {y | Near n (δ / 2) (pt (3 / 4) z) y}
  refine ⟨g₀ ⁻¹' E, (isOpen_near _ _ _).preimage (cont _), fun s hs ↦ ?_, fun g hg ↦ ?_⟩
  · have ts : t 0 ≤ s := by
      change a 0 - κ₀ ≤ s
      have : a 0 = 1 / 4 := by simp [a]
      linarith [hs.1]
    obtain ⟨s', hs', e⟩ := val s ⟨ts, hs.2⟩
    have tm : t m = 3 / 4 - κ₀ := by
      change a m - κ₀ = 3 / 4 - κ₀
      rw [show a m = 3 / 4 from end_]
    rw [tm] at hs'
    change Near n (δ / 2) (pt (3 / 4) z) (g₀ (pt s z))
    rw [e]
    intro j _
    rcases j with - | j
    · rw [pt_zero, pt_zero, ci_val ⟨by linarith [hs'.1], by linarith [hs'.2]⟩,
        ci_val ⟨by norm_num, by norm_num⟩, abs_lt]
      exact ⟨by linarith [hs'.1], by linarith [hs'.2]⟩
    · simpa using half_pos hδ
  · have gE : Supp (g₀ * g * g₀⁻¹) E :=
      (hg.conj' (k := g₀)).mono (image_subset_iff.2 fun x hx ↦ hx)
    have e1 : g₀ * g * g₀⁻¹ ∈ V :=
      hsmall _ (supp_small_box hδ le_rfl (by linarith) gE)
    have := Vprod [h⁻¹, (h * g₀ * h⁻¹)⁻¹, h, g₀ * g * g₀⁻¹, h⁻¹, h * g₀ * h⁻¹, h] (by simp)
      fun b hb ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hb
        rcases hb with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        exacts [Vinv _ hV', Vinv _ conjW, hV', e1, Vinv _ hV', conjW, hV']
    have e : [h⁻¹, (h * g₀ * h⁻¹)⁻¹, h, g₀ * g * g₀⁻¹, h⁻¹, h * g₀ * h⁻¹, h].prod = g := by
      simp only [List.prod_cons, List.prod_nil]
      group
    exact e ▸ this

/-! ## A flow along the first coordinate -/

/-- A Möbius transformation of `[1 / 4, 3 / 4]` fixing its ends, extended by the identity. -/
def uf (l s : ℝ) : ℝ :=
  s + ((1 / 4 * (3 / 4 - mid s) + 3 / 4 * (l * (mid s - 1 / 4))) /
    ((3 / 4 - mid s) + l * (mid s - 1 / 4)) - mid s)

lemma uf_den {l c : ℝ} (hl : 0 < l) (hc : c ∈ Icc (1 / 4 : ℝ) (3 / 4)) :
    0 < (3 / 4 - c) + l * (c - 1 / 4) := by
  rcases lt_or_eq_of_le hc.2 with h | h
  · exact add_pos_of_pos_of_nonneg (by linarith) (mul_nonneg hl.le (by linarith [hc.1]))
  · rw [h]
    linarith

lemma uf_of_not_mem {l s : ℝ} (hl : 0 < l) (hs : s ∉ Ioo (1 / 4 : ℝ) (3 / 4)) : uf l s = s := by
  have : l ≠ 0 := hl.ne'
  rcases not_and_or.1 hs with h | h
  · have : mid s = 1 / 4 := max_eq_left ((min_le_left _ _).trans (not_lt.1 h))
    rw [uf, this]
    norm_num
  · have : mid s = 3 / 4 := by
      rw [mid, min_eq_right (not_lt.1 h), max_eq_right (by norm_num)]
    rw [uf, this, sub_self, zero_add, mul_zero, zero_add,
      mul_div_cancel_right₀ _ (mul_ne_zero hl.ne' (by norm_num : (3 / 4 - 1 / 4 : ℝ) ≠ 0)),
      sub_self, add_zero]

lemma uf_of_mem {l s : ℝ} (hs : s ∈ Icc (1 / 4 : ℝ) (3 / 4)) :
    uf l s = (1 / 4 * (3 / 4 - s) + 3 / 4 * (l * (s - 1 / 4))) /
      ((3 / 4 - s) + l * (s - 1 / 4)) := by
  rw [uf, mid_of_mem hs]
  ring

lemma uf_mem {l s : ℝ} (hl : 0 < l) (hs : s ∈ Icc (1 / 4 : ℝ) (3 / 4)) :
    uf l s ∈ Icc (1 / 4 : ℝ) (3 / 4) := by
  have d := uf_den hl hs
  have h1 : 0 ≤ l * (s - 1 / 4) := mul_nonneg hl.le (by linarith [hs.1])
  rw [uf_of_mem hs]
  constructor
  · rw [le_div_iff₀ d]
    nlinarith [hs.2]
  · rw [div_le_iff₀ d]
    nlinarith [hs.2]

lemma uf_unit {l s : ℝ} (hl : 0 < l) (hs : s ∈ Icc (0 : ℝ) 1) : uf l s ∈ Icc (0 : ℝ) 1 := by
  by_cases h : s ∈ Ioo (1 / 4 : ℝ) (3 / 4)
  · have := uf_mem hl (Ioo_subset_Icc_self h)
    exact ⟨by linarith [this.1], by linarith [this.2]⟩
  · rwa [uf_of_not_mem hl h]

lemma uf_comp {l m s : ℝ} (hl : 0 < l) (hm : 0 < m) : uf l (uf m s) = uf (l * m) s := by
  by_cases h : s ∈ Ioo (1 / 4 : ℝ) (3 / 4)
  · have hs := Ioo_subset_Icc_self h
    have d := (uf_den hm hs).ne'
    have d' := (uf_den (mul_pos hl hm) hs).ne'
    have two := mul_ne_zero (two_ne_zero (α := ℝ)) d
    have e1 : 3 / 4 - uf m s = (3 / 4 - s) / (2 * ((3 / 4 - s) + m * (s - 1 / 4))) := by
      rw [uf_of_mem hs, sub_div' d, div_eq_div_iff d two]
      ring
    have e2 : uf m s - 1 / 4 = m * (s - 1 / 4) / (2 * ((3 / 4 - s) + m * (s - 1 / 4))) := by
      rw [uf_of_mem hs, div_sub' d, div_eq_div_iff d two]
      ring
    have e4 : (3 / 4 - uf m s) + l * (uf m s - 1 / 4) =
        ((3 / 4 - s) + l * m * (s - 1 / 4)) / (2 * ((3 / 4 - s) + m * (s - 1 / 4))) := by
      rw [e1, e2]
      ring
    have e5 : 1 / 4 * (3 / 4 - uf m s) + 3 / 4 * (l * (uf m s - 1 / 4)) =
        (1 / 4 * (3 / 4 - s) + 3 / 4 * (l * m * (s - 1 / 4))) /
          (2 * ((3 / 4 - s) + m * (s - 1 / 4))) := by
      rw [e1, e2]
      ring
    rw [uf_of_mem (uf_mem hm hs), uf_of_mem hs (l := l * m), e4, e5,
      div_div_div_cancel_right₀ two]
  · rw [uf_of_not_mem hm h, uf_of_not_mem hl h, uf_of_not_mem (mul_pos hl hm) h]

lemma uf_one (s : ℝ) : uf 1 s = s := by
  have : (1 / 4 * (3 / 4 - mid s) + 3 / 4 * (1 * (mid s - 1 / 4))) /
      ((3 / 4 - mid s) + 1 * (mid s - 1 / 4)) = mid s := by
    rw [div_eq_iff (by rw [one_mul]; ring_nf; norm_num)]
    ring
  rw [uf, this, sub_self, add_zero]

lemma continuous_uf {X : Type*} [TopologicalSpace X] {l s : X → ℝ} (hl : Continuous l)
    (hs : Continuous s) (h : ∀ x, 0 < l x) : Continuous fun x ↦ uf (l x) (s x) := by
  have hm : Continuous fun x ↦ mid (s x) := continuous_mid.comp hs
  have d : ∀ x, (3 / 4 - mid (s x)) + l x * (mid (s x) - 1 / 4) ≠ 0 := fun x ↦
    (uf_den (h x) (mid_mem _)).ne'
  unfold uf
  exact hs.add ((Continuous.div (by fun_prop) (by fun_prop) d).sub hm)

/-- Forget the first coordinate. -/
def tail (x : Q) : Q := fun i ↦ x (i + 1)

@[fun_prop] lemma continuous_tail : Continuous tail :=
  continuous_pi fun i ↦ continuous_apply (i + 1)

lemma cons_tail (x : Q) : cons (x 0) (tail x) = x := by
  funext i
  rcases i with - | i <;> rfl

@[fun_prop] lemma continuous_cons {X : Type*} [TopologicalSpace X] {a : X → I} {z : X → Q}
    (ha : Continuous a) (hz : Continuous z) : Continuous fun x ↦ cons (a x) (z x) := by
  refine continuous_pi fun i ↦ ?_
  rcases i with - | i
  · exact ha
  · exact (continuous_apply i).comp hz

/-- The map underlying the flow. -/
def flowFn (v : Q → ℝ) (x : Q) : Q :=
  cons (ci (uf (Real.exp (v (tail x))) (x 0))) (tail x)

lemma flowFn_add (v w : Q → ℝ) (x : Q) : flowFn v (flowFn w x) = flowFn (v + w) x := by
  have t : tail (flowFn w x) = tail x := rfl
  have z : flowFn w x 0 = ci (uf (Real.exp (w (tail x))) (x 0)) := rfl
  rw [flowFn, t, z, ci_val (uf_unit (Real.exp_pos _) (x 0).property),
    uf_comp (Real.exp_pos _) (Real.exp_pos _), ← Real.exp_add]
  rfl

lemma flowFn_zero (x : Q) : flowFn 0 x = x := by
  rw [flowFn, Pi.zero_apply, Real.exp_zero, uf_one, ci_coe, cons_tail]

lemma continuous_flowFn {v : Q → ℝ} (hv : Continuous v) : Continuous (flowFn v) := by
  refine continuous_cons (continuous_ci.comp ?_) continuous_tail
  exact continuous_uf (Real.continuous_exp.comp (hv.comp continuous_tail))
    (continuous_subtypeVal.comp (continuous_apply 0)) fun _ ↦ Real.exp_pos _

/-- The flow with speed `v` along the first coordinate. -/
def flow (v : Q → ℝ) (hv : Continuous v) : H :=
  toH
    { toFun := flowFn v
      invFun := flowFn (-v)
      left_inv := fun x ↦ by rw [flowFn_add, neg_add_cancel, flowFn_zero]
      right_inv := fun x ↦ by rw [flowFn_add, add_neg_cancel, flowFn_zero]
      continuous_toFun := continuous_flowFn hv
      continuous_invFun := continuous_flowFn hv.neg }

@[simp] lemma flow_apply (v : Q → ℝ) (hv : Continuous v) (x : Q) : flow v hv x = flowFn v x := rfl

lemma flow_add {v w : Q → ℝ} (hv : Continuous v) (hw : Continuous w) :
    flow v hv * flow w hw = flow (v + w) (hv.add hw) :=
  DFunLike.ext _ _ fun x ↦ flowFn_add v w x

lemma flow_zero (hv : Continuous (0 : Q → ℝ)) : flow 0 hv = 1 :=
  DFunLike.ext _ _ fun x ↦ flowFn_zero x

lemma flow_one_ne : flow (fun _ ↦ 1) continuous_const ≠ 1 := by
  intro h
  have h' := congrArg (fun g : H ↦ (g (pt (1 / 2) o) 0 : ℝ)) h
  have s : (pt (1 / 2) o 0 : ℝ) = 1 / 2 := by rw [pt_zero, ci_val ⟨by norm_num, by norm_num⟩]
  change (ci (uf (Real.exp 1) (pt (1 / 2) o 0)) : ℝ) = (pt (1 / 2) o 0 : ℝ) at h'
  rw [s, ci_val (uf_unit (Real.exp_pos _) ⟨by norm_num, by norm_num⟩),
    uf_of_mem ⟨by norm_num, by norm_num⟩, div_eq_iff
      (uf_den (Real.exp_pos 1) ⟨by norm_num, by norm_num⟩).ne'] at h'
  have : 1 < Real.exp 1 := Real.one_lt_exp_iff.2 one_pos
  linarith

/-- The homeomorphism acting by `κ` on the coordinates after the first. -/
def liftTail (κ : Q ≃ₜ Q) : H :=
  toH
    { toFun := fun x ↦ cons (x 0) (κ (tail x))
      invFun := fun x ↦ cons (x 0) (κ.symm (tail x))
      left_inv := fun x ↦ by
        change cons (x 0) (κ.symm (κ (tail x))) = x
        rw [κ.symm_apply_apply, cons_tail]
      right_inv := fun x ↦ by
        change cons (x 0) (κ (κ.symm (tail x))) = x
        rw [κ.apply_symm_apply, cons_tail]
      continuous_toFun := continuous_cons (continuous_apply 0) (κ.continuous.comp continuous_tail)
      continuous_invFun :=
        continuous_cons (continuous_apply 0) (κ.symm.continuous.comp continuous_tail) }

@[simp] lemma liftTail_apply (κ : Q ≃ₜ Q) (x : Q) : liftTail κ x = cons (x 0) (κ (tail x)) := rfl

lemma liftTail_conj (κ : Q ≃ₜ Q) {v : Q → ℝ} (hv : Continuous v) :
    liftTail κ * flow v hv * (liftTail κ)⁻¹ = flow (v ∘ κ.symm) (hv.comp κ.symm.continuous) := by
  rw [mul_inv_eq_iff_eq_mul]
  refine DFunLike.ext _ _ fun x ↦ ?_
  change cons (ci (uf (Real.exp (v (tail x))) (x 0))) (κ (tail x)) =
    cons (ci (uf (Real.exp (v (κ.symm (κ (tail x))))) (x 0))) (κ (tail x))
  rw [κ.symm_apply_apply]

/-! ## Negligible sets -/

/-- All flows with speed supported near `K` belong to `U`. -/
def Tame (U : Set H) (K : Set Q) : Prop :=
  ∃ N : Set Q, IsOpen N ∧ K ⊆ N ∧ ∀ v (hv : Continuous v), (∀ z ∉ N, v z = 0) → flow v hv ∈ U

/-- A set all of whose neighbourhoods are respected by the filter. -/
def Negligible (F : Filter H) (K : Set Q) : Prop := ∀ U ∈ F, Tame U K

lemma split {K₁ K₂ N₁ N₂ : Set Q} (h₁ : IsCompact K₁) (h₂ : IsCompact K₂) (o₁ : IsOpen N₁)
    (o₂ : IsOpen N₂) (s₁ : K₁ ⊆ N₁) (s₂ : K₂ ⊆ N₂) :
    ∃ N : Set Q, IsOpen N ∧ K₁ ∪ K₂ ⊆ N ∧ ∀ v : Q → ℝ, Continuous v → (∀ z ∉ N, v z = 0) →
      ∃ v₁ v₂ : Q → ℝ, Continuous v₁ ∧ Continuous v₂ ∧ v₁ + v₂ = v ∧
        (∀ z ∉ N₁, v₁ z = 0) ∧ ∀ z ∉ N₂, v₂ z = 0 := by
  obtain ⟨f, f0, f1, fr⟩ := exists_continuous_zero_one_of_isClosed o₁.isClosed_compl h₁.isClosed
    (disjoint_compl_left_iff_subset.2 s₁)
  obtain ⟨g, g0, g1, gr⟩ := exists_continuous_zero_one_of_isClosed o₂.isClosed_compl h₂.isClosed
    (disjoint_compl_left_iff_subset.2 s₂)
  have pos : ∀ z, max (f z + g z) (1 / 2) ≠ 0 := fun z ↦
    (lt_of_lt_of_le (by norm_num) (le_max_right _ _)).ne'
  refine ⟨{z | 1 / 2 < f z + g z}, isOpen_lt continuous_const (by fun_prop), ?_, ?_⟩
  · rintro z (hz | hz)
    · have := f1 hz
      simp only [Pi.one_apply] at this
      change 1 / 2 < f z + g z
      linarith [(gr z).1]
    · have := g1 hz
      simp only [Pi.one_apply] at this
      change 1 / 2 < f z + g z
      linarith [(fr z).1]
  · intro v hv v0
    refine ⟨fun z ↦ v z * f z / max (f z + g z) (1 / 2),
      fun z ↦ v z * g z / max (f z + g z) (1 / 2),
      Continuous.div (by fun_prop) (by fun_prop) pos,
      Continuous.div (by fun_prop) (by fun_prop) pos, ?_, fun z hz ↦ ?_, fun z hz ↦ ?_⟩
    · funext z
      change v z * f z / max (f z + g z) (1 / 2) + v z * g z / max (f z + g z) (1 / 2) = v z
      by_cases h : 1 / 2 < f z + g z
      · have ne : f z + g z ≠ 0 := by linarith
        rw [max_eq_left h.le, ← add_div, ← mul_add, mul_div_cancel_right₀ _ ne]
      · rw [v0 z h]
        simp
    · have : f z = 0 := f0 hz
      simp [this]
    · have : g z = 0 := g0 hz
      simp [this]

section Negligible

variable {F : Filter H} (hF : Good F)
include hF

lemma Good.one_mem {U : Set H} (hU : U ∈ F) : (1 : H) ∈ U := by
  obtain ⟨n, δ, hδ, h⟩ := hF.small U hU
  exact h 1 fun x ↦ near_self n hδ x

lemma negligible_union {K₁ K₂ : Set Q} (c₁ : IsCompact K₁) (c₂ : IsCompact K₂)
    (h₁ : Negligible F K₁) (h₂ : Negligible F K₂) : Negligible F (K₁ ∪ K₂) := by
  intro U hU
  obtain ⟨V, hV, -, Vprod⟩ := hF.prod U hU 2
  obtain ⟨N₁, o₁, s₁, t₁⟩ := h₁ V hV
  obtain ⟨N₂, o₂, s₂, t₂⟩ := h₂ V hV
  obtain ⟨N, hN, sN, sp⟩ := split c₁ c₂ o₁ o₂ s₁ s₂
  refine ⟨N, hN, sN, fun v hv v0 ↦ ?_⟩
  obtain ⟨v₁, v₂, c1, c2, rfl, z1, z2⟩ := sp v hv v0
  have := Vprod [flow v₁ c1, flow v₂ c2] (by simp) fun a ha ↦ by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl
    exacts [t₁ v₁ c1 z1, t₂ v₂ c2 z2]
  rw [List.prod_cons, List.prod_singleton, flow_add] at this
  exact this

lemma negligible_biUnion (s : Finset ℕ) (K : ℕ → Set Q) (c : ∀ i ∈ s, IsCompact (K i))
    (h : ∀ i ∈ s, Negligible F (K i)) : Negligible F (⋃ i ∈ s, K i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    intro U hU
    refine ⟨∅, isOpen_empty, by simp, fun v hv v0 ↦ ?_⟩
    have : v = 0 := funext fun z ↦ v0 z (notMem_empty z)
    subst this
    rw [flow_zero]
    exact hF.one_mem hU
  | insert a s ha ih =>
    rw [Finset.set_biUnion_insert]
    refine negligible_union hF (c a (Finset.mem_insert_self _ _))
      (s.isCompact_biUnion fun i hi ↦ c i (Finset.mem_insert_of_mem hi))
      (h a (Finset.mem_insert_self _ _))
      (ih (fun i hi ↦ c i (Finset.mem_insert_of_mem hi))
        fun i hi ↦ h i (Finset.mem_insert_of_mem hi))

omit hF in
lemma negligible_image (hF : Good F) (κ : Q ≃ₜ Q) {K : Set Q} (h : Negligible F K) :
    Negligible F (κ '' K) := by
  intro U hU
  obtain ⟨N, hN, sN, t⟩ := h _ (hF.conj (liftTail κ) U hU)
  refine ⟨κ '' N, κ.isOpenMap _ hN, image_mono sN, fun v hv v0 ↦ ?_⟩
  have z : ∀ z ∉ N, (v ∘ κ) z = 0 := fun z hz ↦
    v0 _ fun ⟨w, hw, e⟩ ↦ hz (κ.injective e ▸ hw)
  have := t (v ∘ κ) (hv.comp κ.continuous) z
  rw [mem_ofPred_eq, liftTail_conj] at this
  have e : (v ∘ κ) ∘ κ.symm = v := funext fun x ↦ by simp
  simpa only [e] using this

omit hF in
/-- If conjugation by a small `L` moves `K` into a tame neighbourhood, flows near `K` are
products of three elements. -/
lemma conj_tame {V : Set H} {N' : Set Q}
    (t : ∀ v (hv : Continuous v), (∀ z ∉ N', v z = 0) → flow v hv ∈ V) (κ : Q ≃ₜ Q)
    {v : Q → ℝ} (hv : Continuous v) (v0 : ∀ z ∉ κ ⁻¹' N', v z = 0) :
    ∃ g ∈ V, flow v hv = (liftTail κ)⁻¹ * g * liftTail κ := by
  refine ⟨_, t (v ∘ κ.symm) (hv.comp κ.symm.continuous) fun z hz ↦ v0 _ ?_, ?_⟩
  · rwa [mem_preimage, κ.apply_symm_apply]
  · rw [← liftTail_conj κ hv]
    group

end Negligible

/-! ## Squeezing intervals -/

/-- The point to which the `k`-th of `M` intervals is squeezed. -/
def centre (M k : ℕ) : ℝ := if k = 0 then 0 else if k = M - 1 then 1 else (k + 1 / 2) / M

lemma squeeze_one {M : ℕ} (hM : 4 ≤ M) {k : ℕ} (hk : k < M) {τ : ℝ} (hτ : 0 < τ) :
    ∃ φ : I ≃ₜ I, (∀ t : I, (t : ℝ) ∉ Ioo (max 0 (((k : ℝ) - 1 / 4) / M))
        (min 1 (((k : ℝ) + 5 / 4) / M)) → φ t = t) ∧
      ∀ t : I, (t : ℝ) ∈ Icc ((k : ℝ) / M) (((k : ℝ) + 1) / M) → |(φ t : ℝ) - centre M k| < τ := by
  have hM' : (4 : ℝ) ≤ M := by exact_mod_cast hM
  have M0 : (0 : ℝ) < M := by linarith
  have q : 0 < 1 / (M : ℝ) := by positivity
  obtain ⟨e, e0, eτ, eM⟩ : ∃ e > (0 : ℝ), e < τ ∧ e < 1 / M / 2 :=
    exists_pos ((gt_mem_nhds hτ).and (gt_mem_nhds (by positivity)))
  have eq1 : ∀ x : ℝ, x / M = x * (1 / M) := fun x ↦ by ring
  have Mq : (M : ℝ) * (1 / M) = 1 := by field_simp
  have q4 : 1 / (M : ℝ) ≤ 1 / 4 := one_div_le_one_div_of_le (by norm_num) hM'
  have fixes : ∀ (α β m m' : ℝ) (A : Adm α β m) (A' : Adm α β m') (h0 : 0 ≤ α) (h1 : β ≤ 1)
      (t : I), (t : ℝ) ∉ Ioo α β → bumpI α β m m' A A' h0 h1 t = t := by
    intro α β m m' A A' h0 h1 t ht
    apply Subtype.ext
    rw [bumpI_val]
    rcases not_and_or.1 ht with h | h
    · exact bump_of_le A (not_lt.1 h)
    · exact bump_of_ge A (not_lt.1 h)
  by_cases k0 : k = 0
  · subst k0
    have a0 : max 0 ((((0 : ℕ) : ℝ) - 1 / 4) / M) = 0 := by
      refine max_eq_left (div_nonpos_of_nonpos_of_nonneg (by norm_num) M0.le)
    have b0 : min 1 ((((0 : ℕ) : ℝ) + 5 / 4) / M) = 5 / 4 * (1 / M) := by
      rw [Nat.cast_zero, zero_add, eq1]
      exact min_eq_right (by linarith)
    have A : Adm 0 (5 / 4 * (1 / M)) (1 / (M : ℝ)) := ⟨q, by linarith⟩
    have A' : Adm 0 (5 / 4 * (1 / M)) e := ⟨e0, by linarith⟩
    refine ⟨bumpI _ _ _ _ A A' le_rfl (by linarith), fun t ht ↦ fixes _ _ _ _ _ _ _ _ t
      (by rwa [a0, b0] at ht), fun t ht ↦ ?_⟩
    rw [Nat.cast_zero, zero_div, zero_add] at ht
    have mono := (bump_strictMono A A').monotone
    have l := mono ht.1
    have r := mono ht.2
    rw [bump_of_le A le_rfl] at l
    rw [bump_mid A] at r
    rw [bumpI_val, centre, ite_eq_left rfl, sub_zero, abs_of_nonneg l]
    exact r.trans_lt eτ
  by_cases k1 : k = M - 1
  · have kr : (k : ℝ) = M - 1 := by
      rw [k1, Nat.cast_sub (by omega), Nat.cast_one]
    have c1 : ((k : ℝ) + 1) / M = 1 := by
      rw [kr, sub_add_cancel, div_self M0.ne']
    have c0 : (k : ℝ) / M = 1 - 1 / M := by
      rw [kr, sub_div, div_self M0.ne']
    have a0 : max 0 (((k : ℝ) - 1 / 4) / M) = 1 - 5 / 4 * (1 / M) := by
      have : ((k : ℝ) - 1 / 4) / M = 1 - 5 / 4 * (1 / M) := by
        rw [kr]
        field_simp
        ring
      rw [this]
      exact max_eq_right (by linarith)
    have b0 : min 1 (((k : ℝ) + 5 / 4) / M) = 1 := by
      refine min_eq_left ((one_le_div M0).2 ?_)
      rw [kr]
      linarith
    have A : Adm (1 - 5 / 4 * (1 / M)) 1 (1 - 1 / (M : ℝ)) := ⟨by linarith, by linarith⟩
    have A' : Adm (1 - 5 / 4 * (1 / M)) 1 (1 - e) := ⟨by linarith, by linarith⟩
    refine ⟨bumpI _ _ _ _ A A' (by linarith) le_rfl, fun t ht ↦ fixes _ _ _ _ _ _ _ _ t
      (by rwa [a0, b0] at ht), fun t ht ↦ ?_⟩
    rw [c0, c1] at ht
    have mono := (bump_strictMono A A').monotone
    have l := mono ht.1
    have r := mono ht.2
    rw [bump_of_ge A le_rfl] at r
    rw [bump_mid A] at l
    rw [bumpI_val, centre, ite_eq_right k0, ite_eq_left k1, abs_lt]
    exact ⟨by linarith, by linarith⟩
  · have k1' : (1 : ℝ) ≤ k := by exact_mod_cast Nat.one_le_iff_ne_zero.2 k0
    have k2 : (k : ℝ) + 2 ≤ M := by exact_mod_cast (show k + 2 ≤ M by omega)
    set α : ℝ := (k - 1 / 4) * (1 / M) with hα
    set β : ℝ := (k + 5 / 4) * (1 / M) with hβ
    set c : ℝ := (k + 1 / 2) * (1 / M) with hc
    set x : ℝ := k * (1 / M) with hx
    set y : ℝ := (k + 1) * (1 / M) with hy
    have α0 : 0 ≤ α := mul_nonneg (by linarith) q.le
    have β1 : β ≤ 1 := by
      have := mul_le_mul_of_nonneg_right (show (k : ℝ) + 5 / 4 ≤ M by linarith) q.le
      rwa [Mq] at this
    have a0 : max 0 (((k : ℝ) - 1 / 4) / M) = α := by
      rw [eq1]
      exact max_eq_right α0
    have b0 : min 1 (((k : ℝ) + 5 / 4) / M) = β := by
      rw [eq1]
      exact min_eq_right β1
    have d1 : x - α = 1 / 4 * (1 / M) := by rw [hx, hα]; ring
    have d2 : c - x = 1 / 2 * (1 / M) := by rw [hc, hx]; ring
    have d3 : y - c = 1 / 2 * (1 / M) := by rw [hy, hc]; ring
    have d4 : β - y = 1 / 4 * (1 / M) := by rw [hβ, hy]; ring
    have A : Adm α c x := ⟨by linarith, by linarith⟩
    have A' : Adm α c (c - e) := ⟨by linarith, by linarith⟩
    have B : Adm c β y := ⟨by linarith, by linarith⟩
    have B' : Adm c β (c + e) := ⟨by linarith, by linarith⟩
    set f := bumpI α c x (c - e) A A' α0 (by linarith)
    set g := bumpI c β y (c + e) B B' (by linarith) β1
    refine ⟨f.trans g, fun t ht ↦ ?_, fun t ht ↦ ?_⟩
    · rw [a0, b0] at ht
      have h1 : f t = t := fixes _ _ _ _ _ _ _ _ t fun h ↦ ht ⟨h.1, h.2.trans (by linarith)⟩
      have h2 : g t = t := fixes _ _ _ _ _ _ _ _ t fun h ↦ ht ⟨lt_trans (by linarith) h.1, h.2⟩
      rw [Homeomorph.trans_apply, h1, h2]
    · rw [eq1, eq1 ((k : ℝ) + 1)] at ht
      rw [centre, ite_eq_right k0, ite_eq_right k1, eq1, ← hc, Homeomorph.trans_apply, abs_lt]
      simp only [f, g, bumpI_val]
      rcases le_total (t : ℝ) c with h | h
      · have mono := (bump_strictMono A A').monotone
        have l := mono ht.1
        have r := mono h
        rw [bump_mid A] at l
        rw [bump_of_ge A le_rfl] at r
        rw [bump_of_le B r]
        exact ⟨by linarith, by linarith⟩
      · have mono := (bump_strictMono B B').monotone
        rw [bump_of_ge A h]
        have l := mono h
        have r := mono ht.2
        rw [bump_of_le B le_rfl] at l
        rw [bump_mid B] at r
        exact ⟨by linarith, by linarith⟩

lemma squeeze_many {M : ℕ} (hM : 4 ≤ M) (b : ℕ) {τ : ℝ} (hτ : 0 < τ) :
    ∃ κ : I ≃ₜ I, (∀ t : I, |(κ t : ℝ) - t| ≤ 2 / M) ∧ ∀ k < M, k % 2 = b → ∀ t : I,
      (t : ℝ) ∈ Icc ((k : ℝ) / M) (((k : ℝ) + 1) / M) → |(κ t : ℝ) - centre M k| < τ := by
  have hM' : (4 : ℝ) ≤ M := by exact_mod_cast hM
  have M0 : (0 : ℝ) < M := by linarith
  have one : ∀ k, ∃ φ : I ≃ₜ I, k < M → (∀ t : I, (t : ℝ) ∉ Ioo (max 0 (((k : ℝ) - 1 / 4) / M))
        (min 1 (((k : ℝ) + 5 / 4) / M)) → φ t = t) ∧
      ∀ t : I, (t : ℝ) ∈ Icc ((k : ℝ) / M) (((k : ℝ) + 1) / M) → |(φ t : ℝ) - centre M k| < τ := by
    intro k
    by_cases hk : k < M
    · obtain ⟨φ, h⟩ := squeeze_one hM hk hτ
      exact ⟨φ, fun _ ↦ h⟩
    · exact ⟨Homeomorph.refl I, fun h ↦ absurd h hk⟩
  choose φ hφ using one
  set A : ℕ → ℝ := fun k ↦ max 0 (((k : ℝ) - 1 / 4) / M) with hA
  set B : ℕ → ℝ := fun k ↦ min 1 (((k : ℝ) + 5 / 4) / M) with hB
  have stay : ∀ k < M, ∀ t : I, (t : ℝ) ∈ Icc (A k) (B k) → (φ k t : ℝ) ∈ Icc (A k) (B k) := by
    intro k hk t ht
    by_cases h : (t : ℝ) ∈ Ioo (A k) (B k)
    · by_contra hc
      have := (hφ k hk).1 (φ k t) fun h' ↦ hc (Ioo_subset_Icc_self h')
      rw [(φ k).injective this] at hc
      exact hc ht
    · rwa [(hφ k hk).1 t h]
  have disj : ∀ k l, k % 2 = l % 2 → k ≠ l → ∀ x : ℝ, x ∈ Icc (A k) (B k) →
      x ∉ Icc (A l) (B l) := by
    have key : ∀ k l : ℕ, k + 2 ≤ l → B k < A l := by
      intro k l h
      have h' : (k : ℝ) + 2 ≤ l := by exact_mod_cast h
      refine (min_le_right _ _).trans_lt (lt_of_lt_of_le ?_ (le_max_right _ _))
      exact div_lt_div_of_pos_right (by linarith) M0
    intro k l h hne x hk hl
    rcases lt_or_gt_of_ne hne with c | c
    · have := key k l (by omega)
      linarith [hk.2, hl.1]
    · have := key l k (by omega)
      linarith [hk.1, hl.2]
  have many : ∀ s : Finset ℕ, (∀ k ∈ s, k < M ∧ k % 2 = b) → ∃ κ : I ≃ₜ I,
      (∀ k ∈ s, ∀ t : I, (t : ℝ) ∈ Icc (A k) (B k) → κ t = φ k t) ∧
        ∀ t : I, (∀ k ∈ s, (t : ℝ) ∉ Icc (A k) (B k)) → κ t = t := by
    intro s
    induction s using Finset.induction_on with
    | empty => exact fun _ ↦ ⟨Homeomorph.refl I, by simp, fun _ _ ↦ rfl⟩
    | insert a s ha ih =>
      intro hs
      have hsa := hs a (Finset.mem_insert_self _ _)
      obtain ⟨κ, h1, h2⟩ := ih fun k hk ↦ hs k (Finset.mem_insert_of_mem hk)
      have sep : ∀ k ∈ s, ∀ x : ℝ, x ∈ Icc (A a) (B a) → x ∉ Icc (A k) (B k) := fun k hk ↦
        disj a k (hsa.2.trans (hs k (Finset.mem_insert_of_mem hk)).2.symm)
          fun e ↦ ha (e ▸ hk)
      have fix : ∀ t : I, (t : ℝ) ∉ Icc (A a) (B a) → φ a t = t := fun t ht ↦
        (hφ a hsa.1).1 t fun h ↦ ht (Ioo_subset_Icc_self h)
      refine ⟨κ.trans (φ a), fun k hk t ht ↦ ?_, fun t ht ↦ ?_⟩
      · rcases Finset.mem_insert.1 hk with rfl | hk
        · rw [Homeomorph.trans_apply, h2 t fun l hl ↦ sep l hl _ ht]
        · rw [Homeomorph.trans_apply, h1 k hk t ht]
          have hsk := hs k (Finset.mem_insert_of_mem hk)
          exact fix _ fun h ↦ sep k hk _ h (stay k hsk.1 t ht)
      · rw [Homeomorph.trans_apply, h2 t fun l hl ↦ ht l (Finset.mem_insert_of_mem hl)]
        exact fix _ (ht a (Finset.mem_insert_self _ _))
  obtain ⟨κ, h1, h2⟩ := many ((Finset.range M).filter fun k ↦ k % 2 = b) fun k hk ↦
    ⟨Finset.mem_range.1 (Finset.mem_filter.1 hk).1, (Finset.mem_filter.1 hk).2⟩
  have mem : ∀ k < M, k % 2 = b → k ∈ (Finset.range M).filter fun k ↦ k % 2 = b :=
    fun k hk hb ↦ Finset.mem_filter.2 ⟨Finset.mem_range.2 hk, hb⟩
  have width : ∀ k : ℕ, B k - A k ≤ 2 / M := by
    intro k
    have h1 : B k ≤ ((k : ℝ) + 5 / 4) / M := min_le_right _ _
    have h2 : ((k : ℝ) - 1 / 4) / M ≤ A k := le_max_right _ _
    have h3 : ((k : ℝ) + 5 / 4) / M - ((k : ℝ) - 1 / 4) / M ≤ 2 / M := by
      rw [← sub_div]
      exact div_le_div_of_nonneg_right (by linarith) M0.le
    linarith
  refine ⟨κ, fun t ↦ ?_, fun k hk hb t ht ↦ ?_⟩
  · by_cases h : ∃ k ∈ (Finset.range M).filter fun k ↦ k % 2 = b, (t : ℝ) ∈ Icc (A k) (B k)
    · obtain ⟨k, hk, ht⟩ := h
      have hkM := Finset.mem_range.1 (Finset.mem_filter.1 hk).1
      have h3 := stay k hkM t ht
      rw [h1 k hk t ht]
      refine le_trans ?_ (width k)
      rw [abs_sub_le_iff]
      exact ⟨by linarith [h3.2, ht.1], by linarith [h3.1, ht.2]⟩
    · rw [h2 t fun k hk ht ↦ h ⟨k, hk, ht⟩, sub_self, abs_zero]
      positivity
  · have ht' : (t : ℝ) ∈ Icc (A k) (B k) := by
      refine ⟨max_le t.property.1 (le_trans ?_ ht.1), le_min t.property.2 (ht.2.trans ?_)⟩
      · exact div_le_div_of_nonneg_right (by linarith) M0.le
      · exact div_le_div_of_nonneg_right (by linarith) M0.le
    rw [h1 k (mem k hk hb) t ht']
    exact (hφ k hk).2 t ht

/-! ## Coordinate blocks are negligible -/

/-- The points agreeing with `z` from the `n`-th coordinate on. -/
def block (n : ℕ) (z : Q) : Set Q := {y | ∀ i, n ≤ i → y i = z i}

lemma isCompact_block (n : ℕ) (z : Q) : IsCompact (block n z) := by
  have : block n z = ⋂ i, ⋂ _ : n ≤ i, {y : Q | y i = z i} := by
    ext y; simp [block]
  rw [this]
  exact (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const).isCompact

/-- Apply a homeomorphism of the interval to one coordinate. -/
def onCoord (n : ℕ) (κ : I ≃ₜ I) : Q ≃ₜ Q :=
  coordMap (Equiv.refl ℕ) (Function.update (fun _ ↦ Homeomorph.refl I) n κ)

lemma onCoord_apply (n : ℕ) (κ : I ≃ₜ I) (x : Q) (i : ℕ) :
    onCoord n κ x i = if i = n then κ (x i) else x i := by
  change (Function.update (fun _ ↦ Homeomorph.refl I) n κ i) (x i) = _
  by_cases h : i = n
  · subst h
    rw [update_self, ite_eq_left rfl]
  · rw [update_of_ne h, ite_eq_right h]
    rfl

section Blocks

variable {F : Filter H} (hF : Good F) {q : Q} (hq : q ≠ o)
    (far : ∀ W ∈ F, ∀ P R : Set Q, IsOpen P → IsOpen R → o ∈ P → q ∈ R →
      ∃ g ∈ W, ∃ x ∈ P, g x ∈ R)
include hF hq far

lemma negligible_point (z : Q) : Negligible F {z} := by
  have inner : ∀ w : Q, Inner w → Negligible F {w} := by
    intro w hw U hU
    obtain ⟨N', hN', seg, small⟩ := squeeze_segment hF hq far hU hw
    obtain ⟨n, δ, hδ, h⟩ := compact_in_open
      ((isCompact_Icc (a := (1 / 4 : ℝ)) (b := 3 / 4)).image (continuous_pt w)) hN'
      (image_subset_iff.2 fun s hs ↦ seg s hs)
    refine ⟨{y | Near n δ w y}, isOpen_near _ _ _,
      singleton_subset_iff.2 (near_self _ hδ _), fun v hv v0 ↦ small _ fun x hx ↦ ?_⟩
    by_contra hne
    have h0 : (x 0 : ℝ) ∈ Ioo (1 / 4 : ℝ) (3 / 4) ∧ v (tail x) ≠ 0 := by
      refine ⟨?_, fun hv0 ↦ hne ?_⟩
      · by_contra h
        refine hne ?_
        rw [flow_apply, flowFn, uf_of_not_mem (Real.exp_pos _) h, ci_coe, cons_tail]
      · rw [flow_apply, flowFn, hv0, Real.exp_zero, uf_one, ci_coe, cons_tail]
    have near : Near n δ w (tail x) := by
      by_contra h
      exact h0.2 (v0 _ h)
    refine hx (h _ (mem_image_of_mem _ (Ioo_subset_Icc_self h0.1)) x fun i hi ↦ ?_)
    rcases i with - | i
    · rw [pt_zero, ci_coe, sub_self, abs_zero]
      exact hδ
    · exact near i (by omega)
  obtain ⟨κ, hκ⟩ := TopologyByExample.PolishSpaces.hilbertCube_homogeneous.out o z
  have := negligible_image hF κ (inner o inner_o)
  rwa [image_singleton, hκ] at this

lemma negligible_block (n : ℕ) (z : Q) : Negligible F (block n z) := by
  induction n generalizing z with
  | zero =>
    have : block 0 z = {z} := by
      ext y
      exact ⟨fun h ↦ funext fun i ↦ h i (Nat.zero_le _), fun h i _ ↦ congrFun h i⟩
    rw [this]
    exact negligible_point hF hq far z
  | succ n ih =>
    intro U hU
    obtain ⟨V, hV, Vinv, Vprod⟩ := hF.prod U hU 6
    obtain ⟨n₁, δ, hδ, hsmall⟩ := hF.small V hV
    obtain ⟨M, hM⟩ := exists_nat_gt (max 4 (4 / δ))
    have M4' : (4 : ℝ) < M := (le_max_left _ _).trans_lt hM
    have M4 : 4 ≤ M := by exact_mod_cast M4'.le
    have M0 : (0 : ℝ) < M := by linarith
    have Mδ : 2 / (M : ℝ) < δ := by
      have h1 : 4 / δ < M := (le_max_right _ _).trans_lt hM
      rw [div_lt_iff₀ hδ] at h1
      rw [div_lt_iff₀ M0]
      nlinarith
    let K : ℕ → Set Q := fun b ↦ block (n + 1) z ∩
      ⋃ k ∈ (Finset.range M).filter fun k ↦ k % 2 = b,
        {y : Q | (y n : ℝ) ∈ Icc ((k : ℝ) / M) (((k : ℝ) + 1) / M)}
    have Kc : ∀ b, IsCompact (K b) := fun b ↦
      (isCompact_block _ _).inter_right (isClosed_biUnion_finset fun k _ ↦
        isClosed_Icc.preimage (continuous_subtypeVal.comp (continuous_apply n)))
    have main : ∀ b, ∃ (N : Set Q) (L : H), IsOpen N ∧ K b ⊆ N ∧ L ∈ V ∧
        ∀ v (hv : Continuous v), (∀ y ∉ N, v y = 0) → ∃ g ∈ V, flow v hv = L⁻¹ * g * L := by
      intro b
      set s := (Finset.range M).filter fun k ↦ k % 2 = b with hs
      let A : Set Q := ⋃ k ∈ s, block n (update z n (ci (centre M k)))
      have Ac : IsCompact A := s.isCompact_biUnion fun k _ ↦ isCompact_block _ _
      have An : Negligible F A :=
        negligible_biUnion hF s _ (fun _ _ ↦ isCompact_block _ _) fun _ _ ↦ ih _
      obtain ⟨N', hN', AN, t⟩ := An V hV
      obtain ⟨n₂, τ, hτ, box⟩ := compact_in_open Ac hN' AN
      obtain ⟨κ, κd, κc⟩ := squeeze_many M4 b hτ
      refine ⟨onCoord n κ ⁻¹' N', liftTail (onCoord n κ), hN'.preimage (onCoord n κ).continuous,
        fun y hy ↦ ?_, hsmall _ fun x i hi ↦ ?_, fun v hv v0 ↦ conj_tame t _ hv v0⟩
      · obtain ⟨hyb, hyk⟩ := hy
        obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.1 hyk
        have hkM := Finset.mem_range.1 (Finset.mem_filter.1 hk).1
        have close := κc k hkM (Finset.mem_filter.1 hk).2 (y n) hyk
        have c01 : centre M k ∈ Icc (0 : ℝ) 1 := by
          unfold centre
          split_ifs with h1 h2
          · exact ⟨le_rfl, zero_le_one⟩
          · exact ⟨zero_le_one, le_rfl⟩
          · refine ⟨by positivity, (div_le_one M0).2 ?_⟩
            have : (k : ℝ) + 1 ≤ M := by exact_mod_cast hkM
            linarith
        set w := onCoord n κ y with hw
        have pA : update w n (ci (centre M k)) ∈ A := by
          refine mem_biUnion hk fun i hi ↦ ?_
          by_cases hin : i = n
          · subst hin
            rw [update_self, update_self]
          · rw [update_of_ne hin, update_of_ne hin, hw, onCoord_apply, ite_eq_right hin]
            exact hyb i (by omega)
        refine box _ pA w fun i _ ↦ ?_
        by_cases hin : i = n
        · subst hin
          rw [update_self, ci_val c01, hw, onCoord_apply, ite_eq_left rfl]
          exact close
        · rw [update_of_ne hin, sub_self, abs_zero]
          exact hτ
      · rcases i with - | i
        · change |(x 0 : ℝ) - x 0| < δ
          simpa using hδ
        · change |(onCoord n κ (tail x) i : ℝ) - tail x i| < δ
          rw [onCoord_apply]
          split_ifs
          · exact (κd _).trans_lt Mδ
          · simpa using hδ
    obtain ⟨N₀, L₀, o₀, s₀, m₀, t₀⟩ := main 0
    obtain ⟨N₁, L₁, o₁, s₁, m₁, t₁⟩ := main 1
    obtain ⟨N, hN, sN, sp⟩ := split (Kc 0) (Kc 1) o₀ o₁ s₀ s₁
    have cover : block (n + 1) z ⊆ K 0 ∪ K 1 := by
      intro y hy
      set k := min ⌊(y n : ℝ) * M⌋₊ (M - 1) with hk
      have kM : k < M := by omega
      have y0 := (y n).property.1
      have y1 := (y n).property.2
      have mem : (y n : ℝ) ∈ Icc ((k : ℝ) / M) (((k : ℝ) + 1) / M) := by
        constructor
        · rw [div_le_iff₀ M0]
          have : (k : ℝ) ≤ ⌊(y n : ℝ) * M⌋₊ := by exact_mod_cast min_le_left _ _
          exact this.trans (Nat.floor_le (by positivity))
        · rw [le_div_iff₀ M0]
          rcases le_total ⌊(y n : ℝ) * M⌋₊ (M - 1) with h | h
          · rw [hk, min_eq_left h]
            exact (Nat.lt_floor_add_one _).le
          · have : (k : ℝ) + 1 = M := by
              rw [hk, min_eq_right h]
              exact_mod_cast (show M - 1 + 1 = M by omega)
            rw [this]
            exact mul_le_of_le_one_left M0.le y1
      have memK : y ∈ K (k % 2) := ⟨hy, mem_biUnion
        (Finset.mem_filter.2 ⟨Finset.mem_range.2 kM, rfl⟩) mem⟩
      rcases Nat.mod_two_eq_zero_or_one k with h | h
      · exact Or.inl (h ▸ memK)
      · exact Or.inr (h ▸ memK)
    refine ⟨N, hN, cover.trans sN, fun v hv v0 ↦ ?_⟩
    obtain ⟨v₀, v₁, c0, c1, rfl, z0, z1⟩ := sp v hv v0
    obtain ⟨g₀, mg₀, e₀⟩ := t₀ v₀ c0 z0
    obtain ⟨g₁, mg₁, e₁⟩ := t₁ v₁ c1 z1
    have := Vprod [L₀⁻¹, g₀, L₀, L₁⁻¹, g₁, L₁] (by simp) fun a ha ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with rfl | rfl | rfl | rfl | rfl | rfl
      exacts [Vinv _ m₀, mg₀, m₀, Vinv _ m₁, mg₁, m₁]
    have e : [L₀⁻¹, g₀, L₀, L₁⁻¹, g₁, L₁].prod = flow (v₀ + v₁) hv := by
      rw [← flow_add c0 c1, e₀, e₁]
      simp only [List.prod_cons, List.prod_nil, mul_one, mul_assoc]
    exact e ▸ this

end Blocks

/-! ## Compressing half of a finite cube into a corner -/

section Ball

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The Möbius transformation of the unit ball with axis `u`. -/
def moebius (u : E) (c : ℝ) (x : E) : E :=
  (1 - c * inner ℝ u x)⁻¹ • ((inner ℝ u x - c) • u + √(1 - c ^ 2) • (x - inner ℝ u x • u))

variable {u : E} (hu : ‖u‖ = 1) {c : ℝ} (hc : |c| < 1)
include hu

lemma abs_inner_le {x : E} (hx : ‖x‖ ≤ 1) : |inner ℝ u x| ≤ 1 :=
  (abs_real_inner_le_norm u x).trans (by rw [hu, one_mul]; exact hx)

include hc

lemma moebius_den {x : E} (hx : ‖x‖ ≤ 1) : 0 < 1 - c * inner ℝ u x := by
  have h : |c * inner ℝ u x| < 1 := by
    rw [abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg c) (abs_inner_le hu hx)).trans_lt hc
  linarith [(abs_lt.1 h).2]

omit hc in
lemma inner_moebius (x : E) :
    inner ℝ u (moebius u c x) = (inner ℝ u x - c) / (1 - c * inner ℝ u x) := by
  have uu : inner ℝ u u = (1 : ℝ) := by rw [real_inner_self_eq_norm_sq, hu, one_pow]
  rw [moebius, real_inner_smul_right, inner_add_right, real_inner_smul_right,
    real_inner_smul_right, inner_sub_right, real_inner_smul_right, uu]
  ring

lemma norm_moebius_le {x : E} (hx : ‖x‖ ≤ 1) : ‖moebius u c x‖ ≤ 1 := by
  have d := moebius_den hu hc hx
  have uu : inner ℝ u u = (1 : ℝ) := by rw [real_inner_self_eq_norm_sq, hu, one_pow]
  have c2 : 0 ≤ 1 - c ^ 2 := by
    have := (sq_lt_one_iff_abs_lt_one c).2 hc
    linarith
  set t : ℝ := inner ℝ u x with ht
  set w : E := x - t • u with hw
  have uw : inner ℝ u w = (0 : ℝ) := by
    rw [hw, inner_sub_right, real_inner_smul_right, uu, ← ht]
    ring
  have pyth : ∀ a b : ℝ, ‖a • u + b • w‖ ^ 2 = a ^ 2 + b ^ 2 * ‖w‖ ^ 2 := by
    intro a b
    rw [norm_add_sq_real, real_inner_smul_left, real_inner_smul_right, uw, norm_smul, norm_smul,
      hu, mul_pow, mul_pow, Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, sq_abs]
    ring
  have xw : ‖x‖ ^ 2 = t ^ 2 + ‖w‖ ^ 2 := by
    have := pyth t 1
    rw [one_smul, one_pow, one_mul] at this
    rwa [show t • u + w = x by rw [hw]; abel] at this
  have x1 : ‖x‖ ^ 2 ≤ 1 := by
    have := pow_le_pow_left₀ (norm_nonneg x) hx 2
    rwa [one_pow] at this
  have key : ‖(t - c) • u + √(1 - c ^ 2) • w‖ ^ 2 ≤ (1 - c * t) ^ 2 := by
    rw [pyth, Real.sq_sqrt c2]
    have : (1 - c * t) ^ 2 - ((t - c) ^ 2 + (1 - c ^ 2) * ‖w‖ ^ 2) =
        (1 - c ^ 2) * (1 - ‖x‖ ^ 2) := by rw [xw]; ring
    nlinarith [mul_nonneg c2 (sub_nonneg.2 x1)]
  have := (sq_le_sq₀ (norm_nonneg _) d.le).1 key
  rw [moebius, ← ht, ← hw, norm_smul, norm_inv, Real.norm_of_nonneg d.le, inv_mul_le_one₀ d]
  exact this

lemma moebius_inv {x : E} (hx : ‖x‖ ≤ 1) : moebius u (-c) (moebius u c x) = x := by
  have d := (moebius_den hu hc hx).ne'
  have c2 : 0 < 1 - c ^ 2 := by
    have := (sq_lt_one_iff_abs_lt_one c).2 hc
    linarith
  have sq : √(1 - c ^ 2) * √(1 - c ^ 2) = 1 - c ^ 2 := Real.mul_self_sqrt c2.le
  have iy := inner_moebius (c := c) hu x
  set t : ℝ := inner ℝ u x with ht
  set y : E := moebius u c x with hy
  have d' : 1 - -c * inner ℝ u y = (1 - c ^ 2) / (1 - c * t) := by
    rw [iy, eq_div_iff d, sub_mul, one_mul, mul_assoc, div_mul_cancel₀ _ d]
    ring
  have wy : y - inner ℝ u y • u = ((1 - c * t)⁻¹ * √(1 - c ^ 2)) • (x - t • u) := by
    rw [iy, hy, moebius, ← ht, smul_add, smul_smul, smul_smul, div_eq_inv_mul]
    abel
  have a : inner ℝ u y - -c = (1 - c ^ 2) / (1 - c * t) * t := by
    rw [iy, div_mul_eq_mul_div, eq_div_iff d, sub_mul, div_mul_cancel₀ _ d]
    ring
  have b : √(1 - (-c) ^ 2) * ((1 - c * t)⁻¹ * √(1 - c ^ 2)) = (1 - c ^ 2) / (1 - c * t) := by
    rw [neg_sq, mul_left_comm, sq, div_eq_inv_mul]
  rw [moebius, d', wy, a, smul_smul (√(1 - (-c) ^ 2)), b, ← smul_smul _ t, ← smul_add,
    add_sub_cancel, inv_smul_smul₀]
  exact div_ne_zero c2.ne' d

lemma norm_moebius_add {x : E} (hx : ‖x‖ ≤ 1) {θ : ℝ} (hθ : θ < 1) (h : inner ℝ u x ≤ θ)
    (θ0 : 0 ≤ θ) (c0 : 0 ≤ c) : ‖moebius u c x + u‖ ^ 2 ≤ 4 * (1 - c) / (1 - θ) := by
  have d := moebius_den hu hc hx
  have c1 : c < 1 := (abs_lt.1 hc).2
  have ta := abs_le.1 (abs_inner_le hu hx)
  have n := norm_moebius_le hu hc hx
  have n2 : ‖moebius u c x‖ ^ 2 ≤ 1 := by
    have := pow_le_pow_left₀ (norm_nonneg _) n 2
    rwa [one_pow] at this
  rw [norm_add_sq_real, real_inner_comm, inner_moebius hu, hu]
  set t : ℝ := inner ℝ u x
  have e : (t - c) / (1 - c * t) + 1 = (1 + t) * (1 - c) / (1 - c * t) := by
    rw [div_add_one d.ne']
    ring
  have le : (t - c) / (1 - c * t) + 1 ≤ 2 * (1 - c) / (1 - θ) := by
    rw [e]
    have hd : 1 - θ ≤ 1 - c * t := by
      rcases le_total 0 t with k | k
      · have := mul_le_of_le_one_left k c1.le
        linarith
      · have := mul_nonpos_of_nonneg_of_nonpos c0 k
        linarith
    exact div_le_div₀ (by linarith) (mul_le_mul_of_nonneg_right (by linarith [ta.2])
      (by linarith)) (by linarith) hd
  have : 4 * (1 - c) / (1 - θ) = 2 * (2 * (1 - c) / (1 - θ)) := by ring
  rw [this]
  linarith

omit hc in
lemma continuousOn_moebius (hc : |c| < 1) :
    ContinuousOn (moebius u c) (Metric.closedBall 0 1) := by
  refine ContinuousOn.smul (ContinuousOn.inv₀ (by fun_prop) fun x hx ↦ ?_) (by fun_prop)
  exact (moebius_den hu hc (mem_closedBall_zero_iff.1 hx)).ne'

/-- The Möbius transformation as a homeomorphism of the ball. -/
def moebiusHomeo : Metric.closedBall (0 : E) 1 ≃ₜ Metric.closedBall (0 : E) 1 where
  toFun x := ⟨moebius u c x, mem_closedBall_zero_iff.2
    (norm_moebius_le hu hc (mem_closedBall_zero_iff.1 x.property))⟩
  invFun x := ⟨moebius u (-c) x, mem_closedBall_zero_iff.2
    (norm_moebius_le hu (by rwa [abs_neg]) (mem_closedBall_zero_iff.1 x.property))⟩
  left_inv x := Subtype.ext (moebius_inv hu hc (mem_closedBall_zero_iff.1 x.property))
  right_inv x := Subtype.ext <| by
    have := moebius_inv hu (c := -c) (by rwa [abs_neg]) (mem_closedBall_zero_iff.1 x.property)
    rwa [neg_neg] at this
  continuous_toFun := ((continuousOn_moebius hu hc).domRestrict).subtype_mk _
  continuous_invFun := ((continuousOn_moebius hu (by rwa [abs_neg])).domRestrict).subtype_mk _

end Ball

/-- The Euclidean space containing the finite cube. -/
abbrev Eu (n : ℕ) : Type := EuclideanSpace ℝ (Fin (n + 1))

/-- Half of a finite cube can be pushed into an arbitrarily small corner. -/
lemma compress (n : ℕ) {τ : ℝ} (hτ : 0 < τ) :
    ∃ h : (Fin (n + 1) → I) ≃ₜ (Fin (n + 1) → I),
      ∀ y, (y 0 : ℝ) ≤ 1 / 2 → ∀ i, (h y i : ℝ) < τ := by
  let C : Set (Eu n) := {x | ∀ i, |x i| ≤ 1}
  let B : Set (Eu n) := Metric.closedBall 0 1
  have Ceq : C = ⋂ i, {x : (Eu n) | |x i| ≤ 1} := by
    ext x; simp [C]
  have Cconv : Convex ℝ C := by
    intro x hx y hy a b ha hb hab i
    have := (convex_Icc (-1 : ℝ) 1) (abs_le.1 (hx i)) (abs_le.1 (hy i)) ha hb hab
    exact abs_le.2 this
  have Cclosed : IsClosed C := by
    rw [Ceq]
    exact isClosed_iInter fun i ↦ isClosed_le (by fun_prop) continuous_const
  have C0 : C ∈ 𝓝 (0 : (Eu n)) := by
    have : Metric.ball (0 : (Eu n)) 1 ⊆ C := fun x hx i ↦
      (PiLp.norm_apply_le x i).trans (mem_ball_zero_iff.1 hx).le
    exact mem_of_superset (Metric.ball_mem_nhds _ one_pos) this
  have Cbdd : Bornology.IsBounded C := by
    refine (Metric.isBounded_closedBall (x := (0 : (Eu n))) (r := n + 1)).subset fun x hx ↦ ?_
    rw [mem_closedBall_zero_iff, EuclideanSpace.norm_eq, Real.sqrt_le_iff]
    refine ⟨by positivity, ?_⟩
    have : ∑ i, ‖x i‖ ^ 2 ≤ ∑ _i : Fin (n + 1), (1 : ℝ) :=
      Finset.sum_le_sum fun i _ ↦ by
        have := pow_le_pow_left₀ (norm_nonneg (x i)) (show ‖x i‖ ≤ 1 from hx i) 2
        rwa [one_pow] at this
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one] at this
    push_cast at this
    nlinarith [Nat.cast_nonneg (α := ℝ) n]
  have Cvn := NormedSpace.isVonNBounded_of_isBounded ℝ Cbdd
  have Bconv : Convex ℝ B := convex_closedBall _ _
  have B0 : B ∈ 𝓝 (0 : (Eu n)) := Metric.closedBall_mem_nhds _ one_pos
  have Bvn : Bornology.IsVonNBounded ℝ B :=
    NormedSpace.isVonNBounded_of_isBounded ℝ Metric.isBounded_closedBall
  let G : (Eu n) ≃ₜ (Eu n) := gaugeRescaleHomeomorph C B Cconv C0 Cvn Bconv B0 Bvn
  have GC : G '' C = B := by
    have := image_gaugeRescaleHomeomorph_closure Cconv C0 Cvn Bconv B0 Bvn
    rwa [Cclosed.closure_eq, Metric.isClosed_closedBall.closure_eq] at this
  have Gint : G '' interior C = interior B :=
    image_gaugeRescaleHomeomorph_interior Cconv C0 Cvn Bconv B0 Bvn
  have Gsm : ∀ x, ∃ k : ℝ, 0 ≤ k ∧ G x = k • x := fun x ↦
    ⟨gauge C x / gauge B x, div_nonneg (gauge_nonneg _) (gauge_nonneg _), rfl⟩
  let GCB : C ≃ₜ B := (G.image C).trans (Homeomorph.setCongr GC)
  have GCBv : ∀ x : C, (GCB x : (Eu n)) = G x := fun x ↦ rfl
  have GCBs : ∀ b : B, G (GCB.symm b : (Eu n)) = b := fun b ↦ by
    rw [← GCBv, GCB.apply_symm_apply]
  -- the axis of the Möbius transformation
  set s : ℝ := √((n : ℝ) + 1) with hs
  have s0 : 0 < s := by positivity
  have s2 : s ^ 2 = n + 1 := Real.sq_sqrt (by positivity)
  let u : (Eu n) := WithLp.toLp 2 fun _ ↦ s⁻¹
  have hu : ‖u‖ = 1 := by
    rw [EuclideanSpace.norm_eq, Real.sqrt_eq_one]
    change ∑ _i : Fin (n + 1), ‖s⁻¹‖ ^ 2 = 1
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Real.norm_eq_abs,
      sq_abs, inv_pow, s2]
    push_cast
    field_simp
  let corner : (Eu n) := WithLp.toLp 2 fun _ ↦ -1
  have cu : corner = -(s • u) := by
    ext i
    change (-1 : ℝ) = -(s * s⁻¹)
    rw [mul_inv_cancel₀ s0.ne']
  have cC : corner ∈ C := fun i ↦ by
    change |(-1 : ℝ)| ≤ 1
    norm_num
  have cI : corner ∉ interior C := by
    intro h
    have hc : Continuous fun t : ℝ ↦ t • corner := by fun_prop
    have h1 : ∀ᶠ t in 𝓝 (1 : ℝ), t • corner ∈ interior C :=
      hc.continuousAt.preimage_mem_nhds (isOpen_interior.mem_nhds (by rwa [one_smul]))
    obtain ⟨e, he, h2⟩ := Metric.eventually_nhds_iff.1 h1
    have : dist (1 + e / 2) 1 < e := by
      rw [Real.dist_eq, add_sub_cancel_left, abs_of_pos (by linarith)]
      linarith
    have h3 := interior_subset (h2 this) 0
    change |(1 + e / 2) * (-1 : ℝ)| ≤ 1 at h3
    rw [mul_neg_one, abs_neg, abs_of_pos (by linarith)] at h3
    linarith
  have Gcorner : G corner = -u := by
    obtain ⟨k, k0, hk⟩ := Gsm corner
    have m1 : G corner ∈ B := GC ▸ mem_image_of_mem G cC
    have m2 : G corner ∉ interior B := by
      rw [← Gint]
      rintro ⟨x, hx, e⟩
      exact cI (G.injective e ▸ hx)
    have m3 : ‖G corner‖ = 1 := by
      refine le_antisymm (mem_closedBall_zero_iff.1 m1) (not_lt.1 fun h ↦ m2 ?_)
      rw [interior_closedBall _ one_ne_zero]
      exact mem_ball_zero_iff.2 h
    rw [hk, cu, norm_smul, norm_neg, norm_smul, hu, mul_one, Real.norm_of_nonneg k0,
      Real.norm_of_nonneg s0.le] at m3
    rw [hk, cu, smul_neg, smul_smul, m3, one_smul]
  -- the half ball stays away from the pole
  let K : Set (Eu n) := B ∩ {b | b 0 ≤ 0}
  have Kc : IsCompact K :=
    (isCompact_closedBall (0 : (Eu n)) 1).inter_right (isClosed_le (by fun_prop) continuous_const)
  have Kne : K.Nonempty :=
    ⟨0, Metric.mem_closedBall_self zero_le_one, by change (0 : ℝ) ≤ 0; exact le_rfl⟩
  obtain ⟨p, hp, pmax⟩ := Kc.exists_isMaxOn Kne
    (f := fun b ↦ inner ℝ u b) (by fun_prop)
  set θ : ℝ := inner ℝ u p with hθ
  have θ0 : 0 ≤ θ := by
    have h0 : (0 : EuclideanSpace ℝ (Fin (n + 1))) ∈ K :=
      ⟨Metric.mem_closedBall_self zero_le_one, by change (0 : ℝ) ≤ 0; exact le_rfl⟩
    have := pmax h0
    simpa only [mem_ofPred_eq, inner_zero_right] using this
  have θ1 : θ < 1 := by
    have hp1 : ‖p‖ ≤ 1 := mem_closedBall_zero_iff.1 hp.1
    refine lt_of_le_of_ne (abs_le.1 (abs_inner_le hu hp1)).2 fun h ↦ ?_
    have h1 : ‖p - u‖ ^ 2 ≤ 0 := by
      have p2 := pow_le_pow_left₀ (norm_nonneg p) hp1 2
      rw [norm_sub_sq_real, real_inner_comm, ← hθ, h, hu]
      linarith
    have h2 : p = u := by
      rw [← sub_eq_zero, ← norm_eq_zero]
      exact pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm h1 (sq_nonneg _))
    have h3 : p 0 ≤ 0 := hp.2
    rw [h2] at h3
    change s⁻¹ ≤ 0 at h3
    exact absurd h3 (not_le.2 (inv_pos.2 s0))
  obtain ⟨η, hη, near⟩ : ∃ η > (0 : ℝ), ∀ z : Eu n, dist z (-u) < η →
      dist (G.symm z) corner < τ := by
    have : G.symm (-u) = corner := by rw [← Gcorner, G.symm_apply_apply]
    obtain ⟨η, hη, h⟩ := Metric.continuous_iff.1 G.symm.continuous (-u) τ hτ
    exact ⟨η, hη, fun z hz ↦ this ▸ h z hz⟩
  obtain ⟨e, e0, e1, eη⟩ : ∃ e > (0 : ℝ), e < 1 ∧ 4 * e / (1 - θ) < η ^ 2 := by
    refine exists_pos ((gt_mem_nhds one_pos).and ?_)
    have : Tendsto (fun e : ℝ ↦ 4 * e / (1 - θ)) (𝓝 0) (𝓝 (4 * 0 / (1 - θ))) :=
      (tendsto_const_nhds.mul tendsto_id).div_const _
    rw [mul_zero, zero_div] at this
    exact this.eventually (gt_mem_nhds (by positivity))
  set c : ℝ := 1 - e with hcdef
  have hc : |c| < 1 := abs_lt.2 ⟨by linarith, by linarith⟩
  -- the homeomorphism of the cube
  let toC : (Fin (n + 1) → I) ≃ₜ C :=
    { toFun := fun y ↦ ⟨WithLp.toLp 2 fun i ↦ 2 * (y i : ℝ) - 1, fun i ↦ by
        change |2 * (y i : ℝ) - 1| ≤ 1
        rw [abs_le]
        exact ⟨by linarith [(y i).property.1], by linarith [(y i).property.2]⟩⟩
      invFun := fun x i ↦ ci (((x : (Eu n)) i + 1) / 2)
      left_inv := fun y ↦ by
        funext i
        change ci ((2 * (y i : ℝ) - 1 + 1) / 2) = y i
        rw [show (2 * (y i : ℝ) - 1 + 1) / 2 = y i by ring, ci_coe]
      right_inv := fun x ↦ by
        apply Subtype.ext
        ext i
        have h := abs_le.1 (x.property i)
        change 2 * (ci (((x : (Eu n)) i + 1) / 2) : ℝ) - 1 = (x : (Eu n)) i
        rw [ci_val ⟨by linarith [h.1], by linarith [h.2]⟩]
        ring
      continuous_toFun := by
        refine Continuous.subtype_mk ((PiLp.continuous_toLp 2 _).comp ?_) _
        fun_prop
      continuous_invFun := by
        refine continuous_pi fun i ↦ continuous_ci.comp ?_
        have : Continuous fun x : C ↦ (x : (Eu n)) i :=
          (PiLp.continuous_apply 2 _ i).comp continuous_subtypeVal
        fun_prop }
  refine ⟨((toC.trans GCB).trans (moebiusHomeo hu hc)).trans (GCB.symm.trans toC.symm),
    fun y hy i ↦ ?_⟩
  set b : B := GCB (toC y) with hb
  have bK : (b : (Eu n)) 0 ≤ 0 := by
    obtain ⟨k, k0, hk⟩ := Gsm (toC y : (Eu n))
    rw [hb, GCBv, hk]
    change k * (2 * (y 0 : ℝ) - 1) ≤ 0
    exact mul_nonpos_of_nonneg_of_nonpos k0 (by linarith)
  set b' : B := moebiusHomeo hu hc b with hb'
  have close : dist (b' : (Eu n)) (-u) < η := by
    have h := norm_moebius_add hu hc (mem_closedBall_zero_iff.1 b.property) θ1
      (pmax ⟨b.property, bK⟩) θ0 (show 0 ≤ c by linarith)
    have : 4 * (1 - c) / (1 - θ) = 4 * e / (1 - θ) := by rw [hcdef, sub_sub_cancel]
    rw [this] at h
    rw [dist_eq_norm, sub_neg_eq_add]
    exact (sq_lt_sq₀ (norm_nonneg _) hη.le).1 (h.trans_lt eη)
  have far' := near _ close
  have e2 : G.symm (b' : (Eu n)) = (GCB.symm b' : (Eu n)) := by
    rw [← GCBs b', G.symm_apply_apply]
  rw [e2, dist_eq_norm] at far'
  have coord := (PiLp.norm_apply_le ((GCB.symm b' : (Eu n)) - corner) i).trans_lt far'
  have mem := abs_le.1 ((GCB.symm b').property i)
  change |(GCB.symm b' : (Eu n)) i - (-1)| < τ at coord
  rw [sub_neg_eq_add, abs_lt] at coord
  change (ci (((GCB.symm b' : (Eu n)) i + 1) / 2) : ℝ) < τ
  rw [ci_val ⟨by linarith [mem.1], by linarith [mem.2]⟩]
  linarith [coord.2]

/-- Apply a homeomorphism of a finite cube to a block of coordinates. -/
def blockMap (n r : ℕ) (h : (Fin r → I) ≃ₜ (Fin r → I)) : Q ≃ₜ Q where
  toFun x i := if hi : n ≤ i ∧ i - n < r then h (fun j ↦ x (n + j)) ⟨i - n, hi.2⟩ else x i
  invFun x i := if hi : n ≤ i ∧ i - n < r then h.symm (fun j ↦ x (n + j)) ⟨i - n, hi.2⟩
    else x i
  left_inv x := by
    funext i
    have key : (fun j : Fin r ↦ if hi : n ≤ n + j.val ∧ n + j.val - n < r then
        h (fun j ↦ x (n + j)) ⟨n + j.val - n, hi.2⟩ else x (n + j)) = h fun j ↦ x (n + j) := by
      funext j
      rw [dite_eq_left ⟨Nat.le_add_right _ _, by omega⟩]
      exact congrArg _ (Fin.ext (Nat.add_sub_cancel_left _ _))
    by_cases hi : n ≤ i ∧ i - n < r
    · dsimp only
      rw [dite_eq_left hi, key, h.symm_apply_apply]
      change x (n + (i - n)) = x i
      rw [Nat.add_sub_cancel' hi.1]
    · dsimp only
      rw [dite_eq_right hi, dite_eq_right hi]
  right_inv x := by
    funext i
    have key : (fun j : Fin r ↦ if hi : n ≤ n + j.val ∧ n + j.val - n < r then
        h.symm (fun j ↦ x (n + j)) ⟨n + j.val - n, hi.2⟩ else x (n + j)) =
          h.symm fun j ↦ x (n + j) := by
      funext j
      rw [dite_eq_left ⟨Nat.le_add_right _ _, by omega⟩]
      exact congrArg _ (Fin.ext (Nat.add_sub_cancel_left _ _))
    by_cases hi : n ≤ i ∧ i - n < r
    · dsimp only
      rw [dite_eq_left hi, key, h.apply_symm_apply]
      change x (n + (i - n)) = x i
      rw [Nat.add_sub_cancel' hi.1]
    · dsimp only
      rw [dite_eq_right hi, dite_eq_right hi]
  continuous_toFun := continuous_pi fun i ↦ by
    by_cases hi : n ≤ i ∧ i - n < r
    · refine (continuous_congr fun x ↦ dite_eq_left hi).2 ?_
      exact (continuous_apply _).comp (h.continuous.comp (by fun_prop))
    · refine (continuous_congr fun x ↦ dite_eq_right hi).2 ?_
      exact continuous_apply i
  continuous_invFun := continuous_pi fun i ↦ by
    by_cases hi : n ≤ i ∧ i - n < r
    · refine (continuous_congr fun x ↦ dite_eq_left hi).2 ?_
      exact (continuous_apply _).comp (h.symm.continuous.comp (by fun_prop))
    · refine (continuous_congr fun x ↦ dite_eq_right hi).2 ?_
      exact continuous_apply i

lemma blockMap_lt {n r : ℕ} (h : (Fin r → I) ≃ₜ (Fin r → I)) (x : Q) {i : ℕ} (hi : i < n) :
    blockMap n r h x i = x i := by
  change (if hi : n ≤ i ∧ i - n < r then _ else x i) = x i
  rw [dite_eq_right (by omega)]

lemma blockMap_add {n r : ℕ} (h : (Fin r → I) ≃ₜ (Fin r → I)) (x : Q) (j : Fin r) :
    blockMap n r h x (n + j) = h (fun j ↦ x (n + j)) j := by
  change (if hi : n ≤ n + j.val ∧ n + j.val - n < r then
    h (fun j ↦ x (n + j)) ⟨n + j.val - n, hi.2⟩ else x (n + j)) = _
  rw [dite_eq_left ⟨Nat.le_add_right _ _, by omega⟩]
  exact congrArg _ (Fin.ext (Nat.add_sub_cancel_left _ _))

/-! ## The theorem -/

/-- A filter of neighbourhoods as above consists of uniformly small elements. -/
lemma uniformly_small {F : Filter H} (hF : Good F) (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ W ∈ F, ∀ g ∈ W, Small n ε g := by
  by_contra bad
  push Not at bad
  obtain ⟨q, hq, far⟩ := far_pair hF hε bad
  refine flow_one_ne (by_contra fun ne ↦ ?_)
  obtain ⟨U, hU, out⟩ := hF.sep _ ne
  refine out ?_
  obtain ⟨V, hV, Vinv, Vprod⟩ := hF.prod U hU 6
  obtain ⟨m, δ, hδ, hsmall⟩ := hF.small V hV
  set z₀ : Q := fun _ ↦ ci 0 with hz₀
  obtain ⟨N', hN', BN, t⟩ := negligible_block hF hq far m z₀ V hV
  obtain ⟨n₂, τ, hτ, box⟩ := compact_in_open (isCompact_block m z₀) hN' BN
  obtain ⟨h, hh⟩ := compress n₂ hτ
  let flip : (Fin (n₂ + 1) → I) ≃ₜ (Fin (n₂ + 1) → I) := Homeomorph.piCongrRight fun j ↦
    if j = 0 then unitInterval.symmHomeomorph else Homeomorph.refl I
  have main : ∀ h' : (Fin (n₂ + 1) → I) ≃ₜ (Fin (n₂ + 1) → I),
      ∃ (N : Set Q) (L : H), IsOpen N ∧ L ∈ V ∧
        (∀ y : Q, (∀ j, (h' (fun j ↦ y (m + j)) j : ℝ) < τ) → y ∈ N) ∧
        ∀ v (hv : Continuous v), (∀ y ∉ N, v y = 0) → ∃ g ∈ V, flow v hv = L⁻¹ * g * L := by
    intro h'
    set κ := blockMap m (n₂ + 1) h' with hκ
    refine ⟨κ ⁻¹' N', liftTail κ, hN'.preimage κ.continuous, hsmall _ fun x i hi ↦ ?_,
      fun y hy ↦ ?_, fun v hv v0 ↦ conj_tame t _ hv v0⟩
    · rcases i with - | i
      · change |(x 0 : ℝ) - x 0| < δ
        simpa using hδ
      · change |(κ (tail x) i : ℝ) - tail x i| < δ
        rw [hκ, blockMap_lt h' _ (show i < m by omega)]
        simpa using hδ
    · set w := κ y with hw
      let p : Q := fun i ↦ if i < m then w i else z₀ i
      have pB : p ∈ block m z₀ := fun i hi ↦ ite_eq_right (not_lt.2 hi)
      refine box p pB w fun i hi ↦ ?_
      by_cases him : i < m
      · have : p i = w i := ite_eq_left him
        rw [this, sub_self, abs_zero]
        exact hτ
      · have : p i = z₀ i := ite_eq_right him
        rw [this, hz₀]
        change |(w i : ℝ) - (ci 0 : ℝ)| < τ
        rw [ci_val ⟨le_rfl, zero_le_one⟩, sub_zero, abs_of_nonneg (w i).property.1]
        obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.1 him)
        have hj : j < n₂ + 1 := by omega
        have := hy ⟨j, hj⟩
        rw [← blockMap_add (n := m) h' y ⟨j, hj⟩] at this
        exact this
  obtain ⟨N₁, L₁, o₁, m₁, s₁, t₁⟩ := main h
  obtain ⟨N₂, L₂, o₂, m₂, s₂, t₂⟩ := main (flip.trans h)
  have c₁ : IsCompact {y : Q | (y m : ℝ) ≤ 1 / 2} :=
    (isClosed_le (by fun_prop) continuous_const).isCompact
  have c₂ : IsCompact {y : Q | 1 / 2 ≤ (y m : ℝ)} :=
    (isClosed_le continuous_const (by fun_prop)).isCompact
  have i₁ : {y : Q | (y m : ℝ) ≤ 1 / 2} ⊆ N₁ := fun y hy ↦
    s₁ y (hh _ (show (y (m + 0) : ℝ) ≤ 1 / 2 by simpa using hy))
  have i₂ : {y : Q | 1 / 2 ≤ (y m : ℝ)} ⊆ N₂ := fun y hy ↦ by
    refine s₂ y (hh _ ?_)
    change (unitInterval.symm (y (m + 0)) : ℝ) ≤ 1 / 2
    rw [unitInterval.coe_symm_eq, add_zero]
    change 1 / 2 ≤ (y m : ℝ) at hy
    linarith
  obtain ⟨N, -, sN, sp⟩ := split c₁ c₂ o₁ o₂ i₁ i₂
  have all : ∀ y : Q, y ∈ N := fun y ↦ sN ((le_total (y m : ℝ) (1 / 2)).imp id id)
  obtain ⟨v₁, v₂, d₁, d₂, e, z₁, z₂⟩ := sp (fun _ ↦ 1) continuous_const
    fun y hy ↦ absurd (all y) hy
  obtain ⟨g₁, mg₁, e₁⟩ := t₁ v₁ d₁ z₁
  obtain ⟨g₂, mg₂, e₂⟩ := t₂ v₂ d₂ z₂
  have := Vprod [L₁⁻¹, g₁, L₁, L₂⁻¹, g₂, L₂] (by simp) fun a ha ↦ by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl | rfl | rfl | rfl | rfl
    exacts [Vinv _ m₁, mg₁, m₁, Vinv _ m₂, mg₂, m₂]
  have e' : [L₁⁻¹, g₁, L₁, L₂⁻¹, g₂, L₂].prod = flow (fun _ ↦ 1) continuous_const := by
    have : flow v₁ d₁ * flow v₂ d₂ = flow (fun _ ↦ 1) continuous_const := by
      rw [flow_add]
      congr 1
    rw [← this, e₁, e₂]
    simp only [List.prod_cons, List.prod_nil, mul_one, mul_assoc]
  exact e' ▸ this

/-- A Hausdorff group topology coarser than the compact-open one has good neighbourhoods. -/
lemma good_nhds (t' : TopologicalSpace H)
    (le : ∀ a : H, @nhds H HomeoGroup.instTopologicalSpace a ≤ @nhds H t' a)
    (tg : @IsTopologicalGroup H t' _) (t2 : @T2Space H t') : Good (@nhds H t' 1) := by
  have small : ∀ U ∈ @nhds H t' 1, ∃ n : ℕ, ∃ δ > 0, ∀ g, Small n δ g → g ∈ U := fun U hU ↦
    nhds_one_small (le 1 hU)
  let _ := t'
  refine ⟨fun U hU k ↦ ?_, fun g U hU ↦ ?_, small, fun g hg ↦ ?_, fun u v huv ↦ ?_⟩
  · have step : ∀ k : ℕ, ∃ V ∈ 𝓝 (1 : H), ∀ l : List H, l.length ≤ k → (∀ g ∈ l, g ∈ V) →
        l.prod ∈ U := by
      intro k
      induction k generalizing U with
      | zero =>
        refine ⟨univ, univ_mem, fun l hl _ ↦ ?_⟩
        rw [List.length_eq_zero_iff.1 (Nat.le_zero.1 hl), List.prod_nil]
        exact mem_of_mem_nhds hU
      | succ k ih =>
        obtain ⟨W, hW, hWW⟩ := exists_nhds_one_split hU
        obtain ⟨V, hV, h⟩ := ih W hW
        refine ⟨V ∩ W, inter_mem hV hW, fun l hl hm ↦ ?_⟩
        rcases l with - | ⟨a, l⟩
        · exact mem_of_mem_nhds hU
        · rw [List.prod_cons]
          exact hWW a (hm a List.mem_cons_self).2 _ (h l (by simpa using hl)
            fun g hg ↦ (hm g (List.mem_cons_of_mem _ hg)).1)
    obtain ⟨V, hV, h⟩ := step k
    have hV' : (fun g : H ↦ g⁻¹) ⁻¹' V ∈ 𝓝 (1 : H) :=
      continuous_inv.continuousAt.preimage_mem_nhds (by rwa [inv_one])
    refine ⟨V ∩ (fun g : H ↦ g⁻¹) ⁻¹' V, inter_mem hV hV',
      fun g hg ↦ ⟨hg.2, by simpa using hg.1⟩, fun l hl hm ↦ h l hl fun g hg ↦ (hm g hg).1⟩
  · have : Continuous fun x : H ↦ g * x * g⁻¹ := by fun_prop
    exact this.continuousAt.preimage_mem_nhds (by simpa using hU)
  · exact ⟨{g}ᶜ, isOpen_compl_singleton.mem_nhds hg.symm, fun h ↦ h rfl⟩
  · have c : Continuous fun g : H ↦ g * u * g⁻¹ * v * (v * (g * u * g⁻¹))⁻¹ := by fun_prop
    have h1 : (1 : H) * u * 1⁻¹ * v * (v * (1 * u * 1⁻¹))⁻¹ ≠ 1 := by
      intro h
      refine huv (mul_inv_eq_one.1 ?_)
      rwa [inv_one, one_mul, mul_one] at h
    filter_upwards [c.continuousAt.preimage_mem_nhds (isOpen_compl_singleton.mem_nhds h1)]
      with g hg
    exact fun h ↦ hg (mul_inv_eq_one.2 h)

/-- The homeomorphism group of the Hilbert cube is minimal. -/
theorem minimal_homeoGroup : TopologyByExample.OpenProblems.IsMinimalGroup H := by
  refine ⟨inferInstance, ?_, fun t' le tg t2 ↦ ?_⟩
  · refine ⟨fun a b hab ↦ ?_⟩
    obtain ⟨x, hx⟩ : ∃ x, a x ≠ b x := by
      by_contra h
      push Not at h
      exact hab (DFunLike.ext _ _ h)
    obtain ⟨U, V, hU, hV, ha, hb, d⟩ := t2_separation hx
    have ev : Continuous fun g : H ↦ g x :=
      (continuous_eval_const (F := C(Q, Q)) x).comp HomeoGroup.continuous_toContinuousMap
    exact ⟨_, _, hU.preimage ev, hV.preimage ev, ha, hb, d.preimage _⟩
  · have F := good_nhds t' (fun a ↦ nhds_mono le) tg t2
    have key : @nhds H t' 1 ≤ @nhds H HomeoGroup.instTopologicalSpace 1 := by
      intro U hU
      obtain ⟨n, δ, hδ, h⟩ := nhds_one_small hU
      obtain ⟨W, hW, small⟩ := uniformly_small F n hδ
      exact mem_of_superset hW fun g hg ↦ h g (small g hg)
    exact IsTopologicalGroup.ext tg
      (inferInstance : @IsTopologicalGroup H HomeoGroup.instTopologicalSpace _)
      (le_antisymm key (nhds_mono le))

/-- **TBE-OP-0474** (Uspenskij; Dikranjan–Megrelishvili, Question 4.32): the Hilbert cube is
M-compact. -/
theorem proved : TopologyByExample.OpenProblems.RecentProgress3Part1.HilbertCubeIsMCompact := by
  intro G _ tG e hG h1 hmul
  let f : G ≃ₜ H := e.trans HomeoGroup.homeoBij.symm
  have fe : ∀ (a : G) (x : Q), f a x = (e a).val x := fun a x ↦ by
    have : HomeoGroup.homeoBij (f a) = e a := HomeoGroup.homeoBij.apply_symm_apply (e a)
    exact congrArg (fun h : {h : C(Q, Q) // Bijective h} ↦ h.val x) this
  let m : G ≃* H :=
    { f.toEquiv with
      map_mul' := fun a b ↦ DFunLike.ext _ _ fun x ↦ by
        change f (a * b) x = (f a * f b) x
        rw [HomeoGroup.mul_apply, fe, fe, fe, hmul] }
  obtain ⟨-, t2, hmin⟩ := minimal_homeoGroup
  have fs : Continuous m.symm := f.symm.continuous
  refine ⟨hG, f.symm.t2Space, fun t' le tg t2' ↦ ?_⟩
  have push : TopologicalSpace.coinduced m t' = HomeoGroup.instTopologicalSpace := by
    have ind : TopologicalSpace.coinduced m t' = TopologicalSpace.induced m.symm t' :=
      congrFun (Equiv.coinduced_symm m.toEquiv.symm) t'
    rw [ind]
    refine hmin _ ?_ (isTopologicalGroup_induced m.symm) ?_
    · rw [← continuous_iff_le_induced]
      exact continuous_le_rng le fs
    · exact @T2Space.of_injective_continuous H G (TopologicalSpace.induced m.symm t') t' t2'
        m.symm m.symm.injective continuous_induced_dom
  refine le_antisymm ?_ le
  have h2 : @Continuous G H t' HomeoGroup.instTopologicalSpace m :=
    continuous_iff_coinduced_le.2 push.le
  have h3 : @Continuous G G t' tG (m.symm ∘ m) :=
    @Continuous.comp G H G t' HomeoGroup.instTopologicalSpace tG m m.symm fs h2
  have e' : (m.symm ∘ m : G → G) = id := funext m.symm_apply_apply
  rw [e'] at h3
  exact continuous_id_iff_le.1 h3

end TopologyByExample.OpenProblems.Resolved.TbeOp0474

end
