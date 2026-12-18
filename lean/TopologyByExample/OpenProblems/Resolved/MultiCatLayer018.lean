/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpacesPart02
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer017
public import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCpPart02
public import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.UnitInterval
import Mathlib.Algebra.Order.Star.Real
import TopologyByExample.Theorems.Consolidated.TreeLikePart02

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer018`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0027.lean
section _Consolidated_001

/-!
# Covering dimension of t-equivalent compact Hausdorff spaces

This is the compact Hausdorff case of Arhangel'skii's Problem 20, Chapter 31 of
*Open Problems in Topology* (1990), p. 608. For each finite output coordinate family
we construct paired countable coordinate images. They remain t-equivalent, and the
input image inherits the original dimension bound. The compact metrizable theorem
then bounds the output image, which suffices to refine the given finite cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0027

open CpDimensionQuotients

/-- Descend the t-equivalence to a countable pair of evaluation images while
preserving the input dimension bound and any prescribed finite output coordinates. -/
theorem cofinal_compatible {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] {n : ℕ}
    (h : AreTEquivalent X Y) (hx : CoveringDimLe n X) (S : Set (CpSpace Y)) (hS : S.Finite) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y)), A.Countable ∧ B.Countable ∧
      S ⊆ B ∧ CoveringDimLe n (Image A) ∧ AreTEquivalent (Image A) (Image B) := by
  obtain ⟨e⟩ := h
  obtain ⟨A, B, hA, hB, upA, upB, incl, nextA, nextB, extraA, hmap⟩ :=
    paired_tower e.toEquiv S hS.countable
      (fun q : ℚ ↦ cpConst (q : ℝ)) cpAdd cpMul (fun q : ℚ ↦ cpConst (q : ℝ)) cpAdd cpMul
      (enlarge hx) (enlarge_countable hx)
  obtain ⟨ar, aa, am⟩ := union_algebra _ _ _ A upA nextA
  obtain ⟨br, ba, bm⟩ := union_algebra _ _ _ B upB nextB
  refine ⟨⋃ i, A i, ⋃ i, B i, countable_iUnion hA, countable_iUnion hB,
    incl.trans (subset_iUnion B 0), dim_limit hx A hA upA extraA, ?_⟩
  apply quotient_t_equivalent _ _ (quotient_project _) (quotient_project _) e
  rw [← closed_hull_eq _ ar aa am, ← closed_hull_eq _ br ba bm, e.image_closure]
  exact congrArg closure hmap

/-- Covering dimension is preserved by t-equivalence of compact Hausdorff spaces. -/
theorem proved : CpTheoryAndFunctionSpaces.TEquivPreservesCoveringDimCompact :=
  compact_of_paired_models fun e h S hS ↦ cofinal_compatible e h S hS
end TopologyByExample.OpenProblems.Solutions.TbeOp0027

end

end _Consolidated_001

-- Source: TbeOp0780.lean
section _Consolidated_002

/-!
# Homogeneous compacta of countable tightness are `p`-sequential for some `p ∈ ω*`

Problem TBE-OP-0780 asks Comfort and García-Ferreira's question (Comfort's Question 1A.13(b) in
*Open Problems in Topology*, p. 320; García-Ferreira's Question 3.13) whether every compact
Hausdorff homogeneous space of countable tightness is `p`-sequential for some free ultrafilter `p`
on `ℕ`. The answer is yes. García-Ferreira (Comment. Math. Univ. Carolin. 32 (1991), Theorem 3.12)
showed that a space of countable tightness with at most `𝔠` points is `FU(p)`, hence
`p`-sequential, for some `p ∈ ω*`, using the fact that any `𝔠` ultrafilters on `ℕ` have a common
Rudin–Keisler upper bound (Comfort–Negrepontis); and de la Vega's theorem (TBE-OP-0080) supplies
the cardinality bound. Both sources of the question remark that Arhangel'skiĭ's conjectured
cardinality bound would answer it in this way.

## Main results

* `exists_isPSequential_of_mk_le_continuum` (in `TbeOp0780/PSequential.lean`): a countably tight
  space with at most `𝔠` points is `p`-sequential for some `p ∈ ω*`.
* `proved`: the problem statement.

García-Ferreira's paper and the source question were read directly in writing these files; the
Rudin–Keisler upper bound is proved here with our own finite-pattern argument.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0780

/-- **TBE-OP-0780** holds: every compact Hausdorff homogeneous space of countable tightness is
`p`-sequential for some free ultrafilter `p` on `ℕ`. -/
theorem proved : Opit1GeneralContinuaAlgCp.ComfortCompactHomogeneousCountablyTightIsPSequential :=
  fun X _ _ _ hX _ ↦
    exists_isPSequential_of_mk_le_continuum X (TbeOp0080.mk_le_continuum_of_isHomogeneousSpace hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp0780

end

end _Consolidated_002

-- Source: TbeOp0928/Block.lean
section _Consolidated_003

/-!
# Compact labels for successive turns of the ray

Each successive unit of the ray has two labels, its initial height and its
residue modulo three. At the limiting triod all three residues occur.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

/-- A unit arc of the ray, or one of three limiting edges. -/
abbrev Block := {b : unitInterval × L //
  b.1.val = 0 ∨ ∃ k : ℕ, b.1.val = z k ∧ b.2 = (k : L)}

/-- Height label of a block. -/
def R (b : Block) : ℝ := b.val.1.val

/-- Residue label of a block. -/
def I (b : Block) : L := b.val.2

theorem R_c : Continuous R := continuous_subtypeVal.comp continuous_subtypeVal.fst

theorem I_c : Continuous I := continuous_subtypeVal.snd

/-- The block at time `k`. -/
def block (k : ℕ) : Block :=
  ⟨(⟨z k, z_mem (by positivity)⟩, k), Or.inr ⟨k, rfl, rfl⟩⟩

/-- The limiting edge labelled `i`. -/
def rim (i : L) : Block := ⟨(0, i), Or.inl rfl⟩

@[simp] theorem R_block (k : ℕ) : R (block k) = z k := rfl
@[simp] theorem I_block (k : ℕ) : I (block k) = k := rfl
@[simp] theorem R_rim (i : L) : R (rim i) = 0 := rfl
@[simp] theorem I_rim (i : L) : I (rim i) = i := rfl

theorem block_cases (b : Block) : R b = 0 ∨ ∃ k, b = block k :=
  b.property.imp_right fun ⟨k, h1, h2⟩ => ⟨k, Subtype.ext (Prod.ext (Subtype.ext h1) h2)⟩

/-- The two nonzero barycentric weights along the indicated edge of the triangle. -/
def weights (i : L) (u : unitInterval) : V := arm i (1 - (u : ℝ)) + arm (i + 1) u

theorem weights_c (i : L) : Continuous (weights i) :=
  ((arm_c i).comp (continuous_const.sub continuous_subtypeVal)).add
    ((arm_c _).comp continuous_subtypeVal)

instance : CompactSpace Block := by
  change CompactSpace ↥{b : unitInterval × L | b.1.val = 0 ∨
    ∃ k : ℕ, b.1.val = z k ∧ b.2 = (k : L)}
  apply isCompact_iff_compactSpace.mp
  apply IsClosed.isCompact
  let C (n : ℕ) : Set (unitInterval × L) :=
    {b | b.1.val ≤ z n} ∪ range (fun k : Fin n => (block k.val).val)
  have hc (n) : IsClosed (C n) :=
    (isClosed_le (continuous_subtypeVal.comp continuous_fst) continuous_const).union
      (finite_range _).isClosed
  convert! isClosed_iInter hc using 1
  ext b
  rw [mem_iInter]
  constructor
  · rintro (h | ⟨k, hk, hi⟩) n
    · exact Or.inl (h.trans_le (z_mem (by positivity : 0 ≤ (n : ℝ))).1)
    · rcases lt_or_ge k n with hkn | hkn
      · exact Or.inr ⟨⟨k, hkn⟩, Prod.ext (Subtype.ext hk.symm) hi.symm⟩
      · exact Or.inl (hk.trans_le (z_anti.antitoneOn
          (show 0 ≤ (n : ℝ) by positivity) (by change 0 ≤ (k : ℝ); positivity)
          (Nat.cast_le.mpr hkn)))
  · intro h
    by_cases hz : b.1.val = 0
    · exact Or.inl hz
    have ht : Tendsto (fun n : ℕ => z n) atTop (𝓝 0) := by
      simpa only [z, add_comm (1 : ℝ), one_div] using
        (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
    obtain ⟨n, hn⟩ := (ht.eventually
      (gt_mem_nhds (lt_of_le_of_ne b.1.property.1 (Ne.symm hz)))).exists
    obtain ⟨k, rfl⟩ := (h n).resolve_left hn.not_ge
    exact (block k.val).property

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_003

-- Source: TbeOp0928/Coordinates.lean
section _Consolidated_004

/-!
# Coordinates along the family of selected intervals

In one block t is the displacement of the interval centre, u the
fraction of missing length assigned to the next tip, and ρ one eighth
of the cone radius. The three linear pieces join end to end. The
weighted average of u and t determines a point of this path uniquely
for every positive block weight r. At the limiting triod only u matters.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped unitInterval

/-- The three pieces of the path across one block. -/
def PathData (ρ t u : ℝ) : Prop :=
  (u = 0 ∧ 2 * t ≤ 1 - ρ) ∨ 2 * t = 1 - ρ + 2 * ρ * u ∨
    (u = 1 ∧ 1 + ρ ≤ 2 * t)

/-- Left endpoint relative to the block index. -/
def left (ρ t u : ℝ) := ρ + min (2 * t) (1 - ρ) + ρ * u

/-- Right endpoint relative to the block index. -/
def right (ρ t u : ℝ) := 3 - ρ + max 0 (2 * t - 1 - ρ) + ρ * u

/-- The parameter is strictly increasing even on pieces with constant u. -/
def avg (r t u : unitInterval) : unitInterval :=
  ⟨((u : ℝ) + r * (t : ℝ)) / (1 + r), by
    have hr := r.property.1
    have ht := t.property.1
    have hu := u.property.1
    refine ⟨by positivity, (div_le_one (by positivity)).mpr ?_⟩
    nlinarith [t.property.2, u.property.2]⟩

theorem avg_eq (r t u v : unitInterval) :
    avg r t u = v ↔ (u : ℝ) + r * (t : ℝ) = v * (1 + (r : ℝ)) :=
  Subtype.ext_iff.trans (div_eq_iff (by linarith [r.property.1] : (1 : ℝ) + r ≠ 0))

theorem avg_zero (r t u : unitInterval) (hr : 0 < (r : ℝ)) (he : avg r t u = 0) :
    t = 0 ∧ u = 0 := by
  have h := (avg_eq ..).mp he
  change (u : ℝ) + r * (t : ℝ) = 0 * _ at h
  have ht := t.property.1
  have hu := u.property.1
  constructor <;> apply Subtype.ext
  · change (t : ℝ) = 0
    nlinarith
  · change (u : ℝ) = 0
    nlinarith

theorem avg_one (r t u : unitInterval) (hr : 0 < (r : ℝ)) (he : avg r t u = 1) :
    t = 1 ∧ u = 1 := by
  have h := (avg_eq ..).mp he
  change (u : ℝ) + r * (t : ℝ) = 1 * _ at h
  have ht := t.property.2
  have hu := u.property.2
  constructor <;> apply Subtype.ext
  · change (t : ℝ) = 1
    nlinarith
  · change (u : ℝ) = 1
    nlinarith

theorem path_unique {ρ : ℝ} (hp : 0 ≤ ρ) {r t u t' u' : unitInterval}
    (hr : 0 < (r : ℝ)) (h : PathData ρ t u) (h' : PathData ρ t' u')
    (he : avg r t u = avg r t' u') : t = t' ∧ u = u' := by
  have E : (u : ℝ) + r * (t : ℝ) = (u' : ℝ) + r * (t' : ℝ) :=
    ((avg_eq ..).mp he).trans ((avg_eq ..).mp rfl).symm
  have mono {s v s' v' : unitInterval} (h : PathData ρ s v) (h' : PathData ρ s' v')
      (hv : (v : ℝ) < v') : (s : ℝ) ≤ s' := by
    have hu := v.property.1
    have hv' := v'.property.2
    rcases h with ⟨h, he⟩ | h | ⟨h, he⟩ <;>
      rcases h' with ⟨h', he'⟩ | h' | ⟨h', he'⟩ <;> nlinarith
  have hu : (u : ℝ) = u' := by
    rcases lt_trichotomy (u : ℝ) u' with hl | he | hg
    · nlinarith [mono h h' hl]
    · exact he
    · nlinarith [mono h' h hg]
  rw [hu] at E
  exact ⟨Subtype.ext (mul_left_cancel₀ hr.ne' (add_left_cancel E)), Subtype.ext hu⟩

theorem path_exists {ρ : ℝ} (hp : 0 ≤ ρ) (hp' : ρ ≤ 1)
    (r v : unitInterval) : ∃ t u : unitInterval, PathData ρ t u ∧ avg r t u = v := by
  have hr := r.property.1
  let y := (v : ℝ) * (1 + r)
  have hy : 0 ≤ y := mul_nonneg v.property.1 (by linarith)
  have hy' : y ≤ 1 + r := mul_le_of_le_one_left (by linarith) v.property.2
  by_cases h : 2 * y < (r : ℝ) * (1 - ρ)
  · have hr' : 0 < (r : ℝ) := by nlinarith
    have he : 2 * (y / r) ≤ 1 - ρ := by rw [← mul_div_assoc, div_le_iff₀ hr']; nlinarith
    refine ⟨⟨y / r, div_nonneg hy hr, by linarith⟩, 0, Or.inl ⟨rfl, he⟩,
      (avg_eq ..).mpr ?_⟩
    change 0 + r * (y / r) = y
    rw [zero_add, mul_div_cancel₀ _ hr'.ne']
  by_cases h' : 2 + (r : ℝ) * (1 + ρ) < 2 * y
  · have hr' : 0 < (r : ℝ) := by nlinarith
    have he : 1 + ρ ≤ 2 * ((y - 1) / r) := by
      rw [← mul_div_assoc, le_div_iff₀ hr']
      nlinarith
    refine ⟨⟨(y - 1) / r, by linarith, (div_le_one hr').mpr (by linarith)⟩, 1,
      Or.inr (Or.inr ⟨rfl, he⟩), (avg_eq ..).mpr ?_⟩
    change 1 + r * ((y - 1) / r) = y
    rw [mul_div_cancel₀ _ hr'.ne']
    ring
  have hd : 0 < 2 + 2 * (r : ℝ) * ρ := by positivity
  let u := (2 * y - (r : ℝ) * (1 - ρ)) / (2 + 2 * (r : ℝ) * ρ)
  have hu : 0 ≤ u := div_nonneg (by linarith) hd.le
  have hu' : u ≤ 1 := (div_le_one hd).mpr (by linarith)
  let t := (1 - ρ + 2 * ρ * u) / 2
  have ht : 2 * t = 1 - ρ + 2 * ρ * u := by unfold t; ring
  refine ⟨⟨t, by nlinarith, by nlinarith⟩, ⟨u, hu, hu'⟩, Or.inr (Or.inl ht),
    (avg_eq ..).mpr ?_⟩
  change u + r * t = y
  have he : u * (2 + 2 * (r : ℝ) * ρ) = 2 * y - r * (1 - ρ) := div_mul_cancel₀ _ hd.ne'
  linear_combination he / 2 + (r : ℝ) * ht / 2

theorem path_bounds {ρ t u : ℝ} (hp : 0 ≤ ρ) (hp' : ρ ≤ 1 / 8)
    (ht : t ∈ unitInterval) (hu : u ∈ unitInterval) (h : PathData ρ t u) :
    let a := left ρ t u
    let b := right ρ t u
    a + b = 3 + 2 * t ∧ 0 ≤ a ∧ a ≤ 1 + ρ ∧ 3 - ρ ≤ b ∧ b ≤ 4 ∧
    a ≥ ρ * (1 - u) ∧ b ≤ 4 - ρ * u ∧
    max 0 (3 - b) = ρ * (1 - u) ∧ max 0 (a - 1) = ρ * u := by
  have hn := mul_nonneg hp hu.1
  have hm := mul_le_of_le_one_right hp hu.2
  dsimp only [left, right]
  rcases h with ⟨rfl, he⟩ | he | ⟨rfl, he⟩
  · rw [min_eq_left he, max_eq_left (by linarith)]
    have := ht.1
    rw [max_eq_right (by linarith), max_eq_left (by linarith)]
    exact ⟨by linarith, by linarith, by linarith, by linarith, by linarith,
      by linarith, by linarith, by linarith, by linarith⟩
  · rw [min_eq_right (by linarith), max_eq_left (by linarith)]
    rw [max_eq_right (by linarith), max_eq_right (by linarith)]
    repeat' first | constructor | linarith
  · rw [min_eq_right (by linarith), max_eq_right (by linarith)]
    have := ht.2
    rw [max_eq_left (by linarith), max_eq_right (by linarith)]
    repeat' first | constructor | linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_004

-- Source: TbeOp0928/Hyp.lean
section _Consolidated_005

/-!
# Coordinates of the subcontinua of the winding ray

The heights and the extreme points along each arm vary continuously.
A subcontinuum of the limiting triod that meets the interior of every
arm is determined by its three extreme points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

/-- The hyperspace of subcontinua. -/
abbrev A := {K : NonemptyCompacts X // IsConnected (K : Set X)}

instance : CompactSpace A :=
  isCompact_iff_compactSpace.mp TbeOp0932.isClosed_connected_compacts.isCompact

/-- The underlying set of a subcontinuum. -/
def pts (a : A) : Set X := a.val

theorem pts_ext {a b : A} (he : pts a = pts b) : a = b :=
  Subtype.ext (NonemptyCompacts.ext he)

/-- Lowest height. -/
def lo (a : A) := sInf (ht '' pts a)

/-- Highest height. -/
def hi (a : A) := sSup (ht '' pts a)

/-- Greatest coordinate in the direction of a given arm. -/
def tip (a : A) (i : L) := sSup ((fun x => pos x i) '' pts a)

/-- Deficits of the three extreme coordinates from one. -/
def loss (a : A) (i : L) : ℝ := 1 - tip a i

theorem lo_min (a : A) : IsLeast (ht '' pts a) (lo a) :=
  (a.val.isCompact.image ht_c).isLeast_sInf (a.val.nonempty.image _)

theorem hi_max (a : A) : IsGreatest (ht '' pts a) (hi a) :=
  (a.val.isCompact.image ht_c).isGreatest_sSup (a.val.nonempty.image _)

theorem tip_max (a : A) (i : L) : IsGreatest ((fun x => pos x i) '' pts a) (tip a i) :=
  (a.val.isCompact.image ((continuous_apply i).comp pos_c)).isGreatest_sSup (a.val.nonempty.image _)

private theorem extreme_c {Y : Type*} [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y]
    {f : X → Y} {m : A → Y} (hf : Continuous f)
    (hm : ∀ a : A, IsGreatest (f '' pts a) (m a)) : Continuous m := by
  apply OrderTopology.continuous_iff.mpr
  intro y
  constructor
  · have e : m ⁻¹' Ioi y = {a : A | (pts a ∩ f ⁻¹' Ioi y).Nonempty} := by
      ext a
      change y < m a ↔ _
      constructor
      · intro h
        obtain ⟨x, hx, he⟩ := (hm a).1
        exact ⟨x, hx, show y < f x by rwa [he]⟩
      · rintro ⟨x, hx, hy⟩
        exact lt_of_lt_of_le (show y < f x from hy) ((hm a).2 ⟨x, hx, rfl⟩)
    rw [e]
    exact (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen
      (isOpen_Ioi.preimage hf)).preimage continuous_subtypeVal
  · have e : m ⁻¹' Iio y = {a : A | pts a ⊆ f ⁻¹' Iio y} := by
      ext a
      change m a < y ↔ _
      constructor
      · exact fun h x hx => lt_of_le_of_lt ((hm a).2 ⟨x, hx, rfl⟩) h
      · intro h
        obtain ⟨x, hx, he⟩ := (hm a).1
        exact he ▸ (show f x < y from h hx)
    rw [e]
    exact (NonemptyCompacts.isOpen_subsets_of_isOpen
      (isOpen_Iio.preimage hf)).preimage continuous_subtypeVal

theorem lo_c : Continuous lo :=
  extreme_c (Y := ℝᵒᵈ) (f := ht) (m := lo) ht_c lo_min

theorem hi_c : Continuous hi := extreme_c ht_c hi_max

theorem loss_c : Continuous loss :=
  continuous_pi fun i => continuous_const.sub
    (extreme_c ((continuous_apply i).comp pos_c) (fun a => tip_max a i))

private theorem coords {x : X} {i : L} (hx : pos x i ≠ 0) :
    pos x = arm i (pos x i) ∧ 0 < pos x i := by
  have hf : pos x ∈ fork := x.property.1.2
  obtain ⟨j, t, ht, he⟩ := mem_iUnion.mp hf
  rw [← he] at hx ⊢
  by_cases h : i = j
  · subst j
    simp only [arm, Pi.single_eq_same] at hx ⊢
    exact ⟨trivial, ht.1.lt_of_ne (Ne.symm hx)⟩
  · exact (hx (Pi.single_eq_of_ne h _)).elim

private theorem full_arm (a : A) (h : ∀ i, loss a i < 1) (i : L) :
    Icc (0 : ℝ) (tip a i) ⊆ arm i ⁻¹' (pos '' pts a) := by
  have hp (j : L) : 0 < tip a j := by simpa only [loss, sub_lt_self_iff] using h j
  obtain ⟨j, hj⟩ := exists_ne i
  obtain ⟨x, hx, hx'⟩ := (tip_max a j).1
  obtain ⟨y, hy, hy'⟩ := (tip_max a i).1
  change pos x j = tip a j at hx'
  change pos y i = tip a i at hy'
  have hx0 : pos x i = 0 := by
    rw [(coords (hx'.trans_ne (hp j).ne')).1]
    exact Pi.single_eq_of_ne hj.symm _
  rw [← closure_Ioc (hp i).ne]
  apply closure_minimal _ ((a.val.isCompact.image pos_c).isClosed.preimage (arm_c i))
  rintro t ⟨ht, ht'⟩
  obtain ⟨w, hw, he⟩ := a.property.2.intermediate_value hx hy
    ((continuous_apply i).comp pos_c).continuousOn
    (show t ∈ Icc (pos x i) (pos y i) by rw [hx0, hy']; exact ⟨ht.le, ht'⟩)
  change pos w i = t at he
  exact ⟨w, hw, (coords (he.trans_ne ht.ne')).1.trans (congrArg (arm i) he)⟩

private theorem limit_subset {a b : A} (ha : hi a = 0) (hb : hi b = 0)
    (he : loss a = loss b) (h : ∀ i, loss b i < 1) : pts a ⊆ pts b := by
  intro x hx
  have hf : pos x ∈ fork := x.property.1.2
  obtain ⟨i, t, htm, heq⟩ := mem_iUnion.mp hf
  have htip : tip a i = tip b i := sub_right_inj.mp (congrFun he i)
  have hl : t ≤ tip b i := by
    rw [← htip]
    exact (tip_max a i).2 ⟨x, hx, by simp [← heq, arm]⟩
  obtain ⟨y, hy, hye⟩ := full_arm b h i ⟨htm.1, hl⟩
  have hzero (k : A) (hk : hi k = 0) (u : X) (hu : u ∈ pts k) : ht u = 0 :=
    le_antisymm (((hi_max k).2 ⟨u, hu, rfl⟩).trans_eq hk) u.property.1.1.1
  have hexy : y = x := Subtype.ext (Prod.ext
    ((hzero b hb y hy).trans (hzero a ha x hx).symm) (hye.trans heq))
  exact hexy ▸ hy

/-- A subcontinuum reaching all three arms is determined on the triod by its deficits. -/
theorem limit_ext {a b : A} (ha : hi a = 0) (hb : hi b = 0)
    (he : loss a = loss b) (h : ∀ i, loss a i < 1) : a = b :=
  pts_ext (Subset.antisymm (limit_subset ha hb he (he ▸ h)) (limit_subset hb ha he.symm h))

/-- Each triple of deficits is realized on the limiting triod. -/
theorem limit_exists (d : V) (h : ∀ i, d i ∈ Icc (0 : ℝ) 1) :
    ∃ a : A, hi a = 0 ∧ loss a = d := by
  have hp (i : L) : 0 ≤ 1 - d i := sub_nonneg.mpr (h i).2
  let s (i : L) := Icc (0 : ℝ) (1 - d i)
  have h0 (i : L) : 0 ∈ s i := ⟨le_rfl, hp i⟩
  let g (i : L) (t : ↥(s i)) := base (arm i t) (mem_fork
    ⟨t.property.1, t.property.2.trans (sub_le_self _ (h i).1)⟩)
  have gc (i : L) : Continuous (g i) :=
    (continuous_const.prodMk ((arm_c i).comp continuous_subtypeVal)).subtype_mk _
  have hs (i : L) : IsCompact (range (g i)) ∧ IsPreconnected (range (g i)) := by
    have : CompactSpace ↥(s i) := isCompact_iff_compactSpace.mp isCompact_Icc
    have : PreconnectedSpace ↥(s i) := isPreconnected_iff_preconnectedSpace.mp
      isPreconnected_Icc
    exact ⟨isCompact_range (gc i), isPreconnected_range (gc i)⟩
  let K := ⋃ i, range (g i)
  have hn : (⋂ i, range (g i)).Nonempty := by
    refine ⟨g 0 ⟨0, h0 0⟩, mem_iInter.mpr fun i => ⟨⟨0, h0 i⟩, ?_⟩⟩
    apply Subtype.ext
    change ((0 : ℝ), arm i 0) = (0, arm 0 0)
    simp only [arm, Pi.single_zero, Fin.isValue]
  have ne : K.Nonempty := hn.mono ((iInter_subset _ 0).trans (subset_iUnion _ 0))
  let a : A := ⟨⟨⟨K, isCompact_iUnion fun i => (hs i).1⟩, ne⟩,
    ne, isPreconnected_iUnion hn fun i => (hs i).2⟩
  refine ⟨a, ?_, ?_⟩
  · obtain ⟨x, hx, he⟩ := (hi_max a).1
    obtain ⟨i, t, rfl⟩ := mem_iUnion.mp (show x ∈ K from hx)
    exact he.symm
  · funext i
    have he : tip a i = 1 - d i := by
      apply le_antisymm
      · obtain ⟨x, hx, he⟩ := (tip_max a i).1
        obtain ⟨j, t, rfl⟩ := mem_iUnion.mp (show x ∈ K from hx)
        rw [← he]
        change arm j t i ≤ 1 - d i
        by_cases hij : i = j
        · subst j
          simpa only [arm, Pi.single_eq_same] using t.property.2
        · rw [arm, Pi.single_eq_of_ne hij]
          exact hp i
      · let t : ↥(s i) := ⟨1 - d i, hp i, le_rfl⟩
        refine (tip_max a i).2 ⟨g i t, mem_iUnion.mpr ⟨i, t, rfl⟩, ?_⟩
        change arm i (1 - d i) i = 1 - d i
        simp only [arm, Pi.single_eq_same]
    simp only [loss, he, sub_sub_cancel]

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_005

-- Source: TbeOp0928/Tree.lean
section _Consolidated_006

/-!
# Tree covers of the winding ray

At step n we lower the tail to the triod at height z(n + 1).
The image is a triod with an arc attached at one point. These
projections distinguish points and refine one another.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open TreeLike TreeLike.PeriodicPointFree

theorem tree_interval : HasTreeCovers unitInterval := by
  let G := SimpleGraph.pathGraph 2
  have he : G.Adj 0 1 := SimpleGraph.pathGraph_adj.mpr (by decide)
  let f : Realization G → unitInterval := fun x =>
    ⟨x.val 1, nonneg_of_mem_realization x.property _, le_one_of_mem_realization x.property _⟩
  have hc : Continuous f := ((continuous_apply _).comp continuous_subtypeVal).subtype_mk _
  have hs : Surjective f := fun u =>
    ⟨⟨_, segPoint_mem_realization he u.property.1 u.property.2⟩,
      Subtype.ext (segPoint_apply_right (by decide : (0 : Fin 2) ≠ 1) _)⟩
  have hi : Injective f := by
    have eq (x : Realization G) : x.val = segPoint 0 1 (f x) :=
      eq_segPoint_of_support x.property (by decide) (by intro u h k; fin_cases u <;> contradiction)
    intro x y e
    exact Subtype.ext ((eq x).trans ((congrArg (fun u : unitInterval => segPoint 0 1 u) e).trans
      (eq y).symm))
  exact hasTreeCovers_of_homeomorph
    (Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hi, hs⟩) hc)
    (hasTreeCovers_realization (SimpleGraph.isTree_pathGraph.mpr (by decide)))

private theorem tree_range {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {f : unitInterval → Y} (hf : Continuous f) (hi : Injective f) :
    HasTreeCovers (range f) :=
  hasTreeCovers_of_homeomorph
    (Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofInjective f hi) (hf.subtype_mk _))
    tree_interval

private def spoke (i : L) : unitInterval → V := fun t => arm i t

private theorem spoke_c (i : L) : Continuous (spoke i) := (arm_c i).comp continuous_subtypeVal

private theorem spoke_i (i : L) : Injective (spoke i) := by
  intro s t e
  exact Subtype.ext (by simpa [spoke, arm] using congrFun e i)

private theorem spoke_inter {i j : L} (h : i ≠ j) :
    range (spoke i) ∩ range (spoke j) = {0} := by
  ext v
  constructor
  · rintro ⟨⟨u, rfl⟩, t, e⟩
    have h0 : (0 : ℝ) = u := by simpa only [spoke, arm, ne_eq, h, not_false_eq_true,
        Pi.single_eq_of_ne, Pi.single_eq_same] using congrFun e i
    simp only [spoke, arm, ← h0, Pi.single_zero, mem_singleton_iff]
  · rintro rfl
    exact ⟨⟨0, by simp [spoke, arm]⟩, ⟨0, by simp [spoke, arm]⟩⟩

theorem tree_fork : HasTreeCovers fork := by
  have he : fork = range (spoke 0) ∪ range (spoke 1) ∪ range (spoke 2) := by
    have hr (i : L) : arm i '' Icc 0 1 = range (spoke i) := by
      exact (range_domRestrict (s := Icc (0 : ℝ) 1) (f := arm i)).symm
    simp only [fork, hr]
    ext v
    rw [mem_iUnion]
    constructor
    · rintro ⟨i, h⟩
      fin_cases i
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr h)
      · exact Or.inr h
    · rintro ((h | h) | h)
      · exact ⟨0, h⟩
      · exact ⟨1, h⟩
      · exact ⟨2, h⟩
  have hc (i) := (isCompact_range (spoke_c i)).isClosed
  have ht (i) := tree_range (spoke_c i) (spoke_i i)
  rw [he]
  apply hasTreeCovers_union ((hc 0).union (hc 1)) (hc 2) (p := 0) _
    (hasTreeCovers_union (hc 0) (hc 1) (spoke_inter (by decide)) (ht 0) (ht 1)) (ht 2)
  rw [union_inter_distrib_right, spoke_inter (by decide), spoke_inter (by decide), union_self]

private def front (r : ℝ) (u : unitInterval) : ℝ × V := (run (r * u)).val

private theorem front_c (r : ℝ) : Continuous (front r) :=
  continuous_subtypeVal.comp (run_c.comp (continuous_const.mul continuous_subtypeVal))

private theorem front_i {r : ℝ} (hr : 0 < r) : Injective (front r) := by
  intro u v e
  have hu := mul_nonneg hr.le u.property.1
  have hv := mul_nonneg hr.le v.property.1
  have he : ht (run (r * u)) = ht (run (r * v)) := congrArg Prod.fst e
  rw [run_ht hu, run_ht hv] at he
  exact Subtype.ext (mul_left_cancel₀ hr.ne' (z_anti.injOn hu hv he))

private def back (r : ℝ) (w : fork) : ℝ × V := (z r, w.val)

private theorem back_c (r : ℝ) : Continuous (back r) :=
  continuous_const.prodMk continuous_subtypeVal

private theorem tree_back (r : ℝ) : HasTreeCovers (range (back r)) := by
  let := isCompact_iff_compactSpace.mp compact_fork
  exact hasTreeCovers_of_homeomorph
    (Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofInjective (back r)
      (fun _ _ e => Subtype.ext (congrArg Prod.snd e))) ((back_c r).subtype_mk _)) tree_fork

private theorem tree_finite {r : ℝ} (hr : 0 < r) :
    HasTreeCovers ↥(range (front r) ∪ range (back r)) := by
  let := isCompact_iff_compactSpace.mp compact_fork
  refine hasTreeCovers_union (isCompact_range (front_c r)).isClosed
    (isCompact_range (back_c r)).isClosed (p := (run r).val) ?_
    (tree_range (front_c r) (front_i hr)) (tree_back r)
  ext x
  constructor
  · rintro ⟨⟨u, rfl⟩, w, e⟩
    have hu := mul_nonneg hr.le u.property.1
    have he : z r = ht (run (r * u)) := congrArg Prod.fst e
    rw [run_ht hu] at he
    rw [front, ← z_anti.injOn hr.le hu he]
    rfl
  · rintro rfl
    exact ⟨⟨1, by simp [front]⟩, ⟨⟨_, (run r).property.1.2⟩, Prod.ext (run_ht hr.le).symm rfl⟩⟩

private def cut (r : ℝ) (x : X) : ℝ × V := (max (z r) (ht x), pos x)

private theorem cut_range {r : ℝ} (hr : 0 < r) :
    range (cut r) = range (front r) ∪ range (back r) := by
  ext w
  constructor
  · rintro ⟨x, rfl⟩
    rcases le_or_gt (ht x) (z r) with h | h
    · exact Or.inr ⟨⟨_, x.property.1.2⟩, Prod.ext (max_eq_left h).symm rfl⟩
    rcases cases_X x with h0 | ⟨t, ht', rfl⟩
    · linarith [z_pos hr.le]
    have htr : t ≤ r := by
      rw [run_ht ht'] at h
      by_contra! h'
      exact (z_anti hr.le ht' h').asymm h
    refine Or.inl ⟨⟨t / r, div_nonneg ht' hr.le, (div_le_one hr).mpr htr⟩, ?_⟩
    change (run (r * (t / r))).val = _
    rw [mul_div_cancel₀ _ hr.ne']
    exact Prod.ext (max_eq_right h.le).symm rfl
  · rintro (⟨u, rfl⟩ | ⟨w, rfl⟩)
    · have hu := mul_nonneg hr.le u.property.1
      have he : r * u ≤ r := mul_le_of_le_one_right hr.le u.property.2
      refine ⟨run (r * u), Prod.ext (max_eq_right ?_) rfl⟩
      rw [run_ht hu]
      exact z_anti.antitoneOn hu hr.le he
    · exact ⟨base w w.property, Prod.ext (max_eq_left (z_pos hr.le).le) rfl⟩

theorem tree : HasTreeCovers X := by
  let r (n : ℕ) := (n : ℝ) + 1
  have rp (n : ℕ) : 0 < r n := by unfold r; positivity
  let σ (n : ℕ) : C(X, range (cut (r n))) :=
    ⟨rangeFactorization _, ((continuous_const.max ht_c).prodMk pos_c).subtype_mk _⟩
  refine hasTreeCovers_of_separating σ (fun _ => rangeFactorization_surjective) ?_ ?_ ?_
  · intro k x y e
    have he : cut (r (k + 1)) x = cut (r (k + 1)) y := congrArg Subtype.val e
    have hl := z_anti.antitoneOn (rp k).le (rp (k + 1)).le
      (by unfold r; push_cast; linarith)
    refine Subtype.ext (Prod.ext ?_ (by have e' := congrArg Prod.snd he; exact e'))
    change max (z (r k)) (ht x) = max (z (r k)) (ht y)
    simpa only [cut, ← max_assoc, max_eq_left hl] using
      congrArg (fun p => max (z (r k)) p.1) he
  · intro x y hn
    by_contra! he
    have he' (k : ℕ) : cut (r k) x = cut (r k) y := congrArg Subtype.val (he k)
    have hh {x y : X} (h : ∀ k, cut (r k) x = cut (r k) y) : ht x ≤ ht y := by
      by_contra! hxy
      have hx : 0 < ht x := lt_of_le_of_lt y.property.1.1.1 hxy
      obtain ⟨k, hk⟩ := exists_nat_gt (ht x)⁻¹
      have hlt : z (r k) < ht x := (inv_lt_comm₀ (by unfold r; positivity) hx).mpr
        (by unfold r; linarith)
      exact (lt_irrefl (ht x)) (calc
        ht x ≤ max (z (r k)) (ht x) := le_max_right ..
        _ = max (z (r k)) (ht y) := congrArg Prod.fst (h k)
        _ < ht x := max_lt hlt hxy)
    exact hn (Subtype.ext (Prod.ext (le_antisymm (hh he') (hh fun k => (he' k).symm))
      (by have e' := congrArg Prod.snd (he' 0); exact e')))
  · intro k
    rw [cut_range (rp k)]
    exact tree_finite (rp k)

instance : Nontrivial X :=
  ⟨⟨run 0, base _ (walk_mem (by norm_num : (0 : ℝ) ≤ 0)), fun e =>
    (z_pos le_rfl).ne' ((run_ht le_rfl).symm.trans (congrArg ht e))⟩⟩

theorem tree_like : Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X :=
  isTreeLikeContinuum_of_hasTreeCovers tree

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_006
