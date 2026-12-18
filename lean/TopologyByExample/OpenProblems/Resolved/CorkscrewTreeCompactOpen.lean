/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
public import TopologyByExample.OpenProblems.Resolved.CompactOpenQuestions
public import TopologyByExample.Spaces.CorkscrewDispersionTreeUnit
public import TopologyByExample.Spaces.CorkscrewDispersionTreeRudin
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces

/-!
# Compact-open inversion fails on the corkscrew trees

This file answers four questions about the compact-open topology on the homeomorphism groups of
the ultrafilter corkscrew trees `UltrafilterCorkscrewTree B` (for every seed `B`) and the Tychonoff
corkscrew dispersion trees `CorkscrewDispersionTree B` (for every nonempty seed `B`): inversion is
not continuous.

**The criterion.** By `BridgeTreeInversion.not_compactOpenHomeoGroup_of_inversion`, it suffices to
find a compact set `K₀` inside an open set `W₀` such that every basic compact-open neighbourhood
of the identity contains a homeomorphism `h` with `h⁻¹(K₀) ⊄ W₀`.

**The witness.** Fix a root corkscrew of the tree and in it a sequence of isolated ordinary points
`a j = (j, 0)` (finite ordinals in the first coordinate) converging to `a∞ = (ω, 0)`; all of them
lie in the open set `V` of points `(α, 0)` with `α < ω₁` of one level, which contains no point
glued to another vertex. `K₀` consists of the children of the root over `a∞` and the `a j`, and
`W₀` is the open set of vertices lying above a child of the root over a point of `V`.

**The homeomorphisms.** For a spare point `x = (i, 1)` of the root corkscrew and `m : ℕ`, the
homeomorphism `chainHomeo` moves the vertices along the chain
`⋯ ↦ (x, a 2) ↦ (x, a 1) ↦ (x, a 0) ↦ a m ↦ a (m + 1) ↦ ⋯`, where `(x, a j)` is the child over
`a j` in the corkscrew attached at the child over `x`, carrying every subtree along and fixing
everything else. Both shifts of the chain are continuous since the `a j` are isolated and
converge to a fixed point. Its inverse sends the child over `a m` to the child over `a 0` above
`x`, which leaves `W₀` because `x ∉ V`.

**Choosing `x` and `m`.** A compact set meets the ordinary points of only finitely many
corkscrews, so only finitely many points of the root corkscrew carry such a corkscrew in their
subtrees; `x` and all `a j` with `j ≥ m` are taken off this finite set. Then the only points of a
compact `K` that move are children of the root over `a j` with `j ≥ m`; these move to the child
over `a (j + 1)`, which lies in `U ⊇ K` for `m` large: either the child over `a∞` lies in `K`, and
`U` is a neighbourhood of it, or only finitely many children over the `a j` lie in `K`.

The answers are `CompactOpenQuestions.op5966`, `op5967`, `op6012` and `op6013`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OpenProblems.Solutions.CorkscrewTreeInversion

open BridgeTreeInversion (not_compactOpenHomeoGroup_of_inversion
  finite_of_isCompact_of_forall_isClosed)

/-! ### Finite ordinals converging to `ω` -/

/-- The finite ordinal `j` as a countable ordinal. -/
def fin (j : ℕ) : OmegaOne :=
  OmegaOne.mk ⟨j, (Ordinal.natCast_lt_omega0 j).trans Ordinal.omega0_lt_omega_one⟩

/-- The ordinal `ω` as a countable ordinal. -/
def om : OmegaOne := OmegaOne.mk ⟨Ordinal.omega0, Ordinal.omega0_lt_omega_one⟩

theorem toOrd_fin (j : ℕ) : OmegaOne.toOrd (fin j) = j := OmegaOne.toOrd_mk _

theorem toOrd_om : OmegaOne.toOrd om = Ordinal.omega0 := OmegaOne.toOrd_mk _

theorem fin_injective : Function.Injective fin := fun i j h ↦ by
  have := congrArg OmegaOne.toOrd h
  rw [toOrd_fin, toOrd_fin] at this
  exact_mod_cast this

theorem fin_lt_om (j : ℕ) : fin j < om := by
  rw [← OmegaOne.toOrd_lt_toOrd, toOrd_fin, toOrd_om]
  exact Ordinal.natCast_lt_omega0 j

theorem fin_ne_om (j : ℕ) : fin j ≠ om := (fin_lt_om j).ne

theorem tendsto_fin : Tendsto fin atTop (𝓝 om) := by
  refine tendsto_order.2 ⟨fun a ha ↦ ?_, fun b hb ↦ Eventually.of_forall fun j ↦
    (fin_lt_om j).trans hb⟩
  rw [← OmegaOne.toOrd_lt_toOrd, toOrd_om] at ha
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 ha
  filter_upwards [eventually_gt_atTop n] with j hj
  rw [← OmegaOne.toOrd_lt_toOrd, toOrd_fin, hn]
  exact_mod_cast hj

theorem eq_fin_of_toOrd_lt {x : OmegaOne} {n : ℕ} (h : OmegaOne.toOrd x < n) :
    ∃ i < n, x = fin i := by
  obtain ⟨i, hi⟩ := Ordinal.lt_omega0.1 (h.trans (Ordinal.natCast_lt_omega0 n))
  refine ⟨i, by rw [hi] at h; exact_mod_cast h, OmegaOne.toOrd_injective ?_⟩
  rw [toOrd_fin, hi]

theorem isOpen_singleton_fin (j : ℕ) : IsOpen ({fin j} : Set OmegaOne) := by
  cases j with
  | zero =>
    have : ({fin 0} : Set OmegaOne) = Iio (fin 1) := by
      ext x
      simp only [mem_singleton_iff, mem_Iio]
      constructor
      · rintro rfl
        rw [← OmegaOne.toOrd_lt_toOrd, toOrd_fin, toOrd_fin]
        exact_mod_cast Nat.zero_lt_one
      · intro h
        rw [← OmegaOne.toOrd_lt_toOrd, toOrd_fin] at h
        obtain ⟨i, hi, rfl⟩ := eq_fin_of_toOrd_lt h
        rw [Nat.lt_one_iff.1 hi]
    rw [this]; exact isOpen_Iio
  | succ i =>
    have : ({fin (i + 1)} : Set OmegaOne) = Ioo (fin i) (fin (i + 2)) := by
      ext x
      simp only [mem_singleton_iff, mem_Ioo]
      constructor
      · rintro rfl
        simp only [← OmegaOne.toOrd_lt_toOrd, toOrd_fin]
        constructor <;> exact_mod_cast (by omega)
      · rintro ⟨h1, h2⟩
        rw [← OmegaOne.toOrd_lt_toOrd, toOrd_fin] at h2
        obtain ⟨k, hk, rfl⟩ := eq_fin_of_toOrd_lt h2
        rw [← OmegaOne.toOrd_lt_toOrd, toOrd_fin, toOrd_fin] at h1
        have h1' : i < k := by exact_mod_cast h1
        rw [show k = i + 1 by omega]
    rw [this]; exact isOpen_Ioo

theorem isOpen_singleton_coe_fin (j : ℕ) : IsOpen ({((fin j : OmegaOne) : OnePoint OmegaOne)} :
    Set (OnePoint OmegaOne)) := by
  rw [← image_singleton]
  exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_singleton_fin j)

/-! ### Shifting along a convergent sequence of isolated points -/

section Shift

variable {X : Type*}

open scoped Classical in
/-- Move `s j` to `s (φ j)` and fix every point outside the range of `s`. -/
def shift (s : ℕ → X) (φ : ℕ → ℕ) (y : X) : X :=
  if h : ∃ j, y = s j then s (φ h.choose) else y

variable {s : ℕ → X} {φ ψ : ℕ → ℕ}

theorem shift_apply (hs : Function.Injective s) (j : ℕ) : shift s φ (s j) = s (φ j) := by
  have h : ∃ i, s j = s i := ⟨j, rfl⟩
  rw [shift, dite_eq_left h, ← hs h.choose_spec]

theorem shift_of_not_mem {y : X} (hy : ∀ j, y ≠ s j) : shift s φ y = y := by
  rw [shift, dite_eq_right fun ⟨j, hj⟩ ↦ hy j hj]

theorem shift_shift (hs : Function.Injective s) (y : X) :
    shift s φ (shift s ψ y) = shift s (φ ∘ ψ) y := by
  by_cases hy : ∃ j, y = s j
  · obtain ⟨j, rfl⟩ := hy
    rw [shift_apply hs, shift_apply hs, shift_apply hs]; rfl
  · push Not at hy
    rw [shift_of_not_mem hy, shift_of_not_mem hy, shift_of_not_mem hy]

theorem shift_eq_self (hs : Function.Injective s) {y : X} (h : ∀ j, y = s j → φ j = j) :
    shift s φ y = y := by
  by_cases hy : ∃ j, y = s j
  · obtain ⟨j, rfl⟩ := hy
    rw [shift_apply hs, h j rfl]
  · push Not at hy
    exact shift_of_not_mem hy

variable [TopologicalSpace X] [T1Space X]

theorem continuous_shift (hs : Function.Injective s) (hiso : ∀ j, IsOpen ({s j} : Set X))
    {s₀ : X} (hlim : Tendsto s atTop (𝓝 s₀)) (hcl : IsClosed (insert s₀ (range s)))
    (hne : ∀ j, s j ≠ s₀) (hφ : Tendsto φ atTop atTop) : Continuous (shift s φ) := by
  refine continuous_iff_continuousAt.2 fun y ↦ ?_
  by_cases hy : ∃ j, y = s j
  · obtain ⟨j, rfl⟩ := hy
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).1 (hiso j)]
    exact tendsto_pure_nhds _ _
  push Not at hy
  by_cases hy0 : y = s₀
  · subst hy0
    intro U hU
    rw [shift_of_not_mem hy] at hU
    obtain ⟨N, hN⟩ := eventually_atTop.1 ((hlim.comp hφ).eventually hU)
    have hfin : (s '' Iio N).Finite := (finite_Iio N).image s
    have hmem : U \ s '' Iio N ∈ 𝓝 y := by
      refine sdiff_mem hU (hfin.isClosed.isOpen_compl.mem_nhds ?_)
      rintro ⟨j, -, hj⟩
      exact hne j hj
    refine Filter.mem_map.2 (mem_of_superset hmem fun z hz ↦ ?_)
    by_cases hz' : ∃ j, z = s j
    · obtain ⟨j, rfl⟩ := hz'
      have hj : N ≤ j := not_lt.1 fun h ↦ hz.2 ⟨j, h, rfl⟩
      change shift s φ (s j) ∈ U
      rw [shift_apply hs]
      exact hN j hj
    · push Not at hz'
      change shift s φ z ∈ U
      rw [shift_of_not_mem hz']
      exact hz.1
  · have hmem : (insert s₀ (range s))ᶜ ∈ 𝓝 y := hcl.isOpen_compl.mem_nhds (by
      rintro (h | ⟨j, hj⟩)
      · exact hy0 h
      · exact hy j hj.symm)
    have : shift s φ =ᶠ[𝓝 y] id := by
      filter_upwards [hmem] with z hz
      exact shift_of_not_mem fun j h ↦ hz (Or.inr ⟨j, h.symm⟩)
    exact (continuousAt_congr this).2 continuousAt_id

end Shift

/-- Shift up from index `m`. -/
def upφ (m j : ℕ) : ℕ := if m ≤ j then j + 1 else j

/-- Undo `upφ m` off `m`. -/
def upInvφ (m j : ℕ) : ℕ := if m + 1 ≤ j then j - 1 else j

theorem tendsto_upφ (m : ℕ) : Tendsto (upφ m) atTop atTop :=
  tendsto_atTop_mono (fun j ↦ show j ≤ upφ m j by unfold upφ; split_ifs <;> omega) tendsto_id

theorem tendsto_upInvφ (m : ℕ) : Tendsto (upInvφ m) atTop atTop :=
  tendsto_atTop_mono (fun j ↦ show j - 1 ≤ upInvφ m j by unfold upInvφ; split_ifs <;> omega)
    (tendsto_sub_atTop_nat 1)

theorem tendsto_pred : Tendsto (fun j : ℕ ↦ j - 1) atTop atTop := tendsto_sub_atTop_nat 1

theorem tendsto_succ' : Tendsto (fun j : ℕ ↦ j + 1) atTop atTop := tendsto_add_atTop_nat 1

/-! ## The ultrafilter corkscrew trees -/

namespace UT

open UltrafilterCorkscrew
open UltrafilterCorkscrew.HalfCorkscrew (chart topPt topPts slot)

/-- The ultrafilter half-corkscrew. -/
abbrev HC := UltrafilterCorkscrew.HalfCorkscrew

/-- Its ordinary points. -/
abbrev HOrd := UltrafilterCorkscrew.HalfCorkscrew.Ord

/-! ### Points of the half-corkscrew off the glued edges -/

/-- A point of the plank on neither glued edge. -/
def Good (y : UltrafilterPlank) : Prop := y ∉ UltrafilterPlank.H ∧ y ∉ UltrafilterPlank.K

theorem slot_good {y : UltrafilterPlank} (hy : Good y) (k : ℕ) : slot k y = k := by
  simp only [slot, hy.1, ↓reduceIte, hy.2]

theorem eq_of_chart_eq {k : ℕ} {y y' : UltrafilterPlank} (hy : Good y)
    (h : chart k y' = chart 1 y) : k = 1 ∧ y' = y := by
  obtain ⟨rfl, hs⟩ := (HalfCorkscrew.chart_eq_point_iff k (slot 1 y) y y').1 h
  rw [slot_good hy, slot_good hy] at hs
  exact ⟨hs, rfl⟩

theorem preimage_chart_image {C : Set UltrafilterPlank} (hC : ∀ y ∈ C, Good y) (k : ℕ) :
    chart k ⁻¹' (chart 1 '' C) = if k = 1 then C else ∅ := by
  ext y'
  constructor
  · rintro ⟨y, hy, h⟩
    obtain ⟨rfl, rfl⟩ := eq_of_chart_eq (hC y hy) h.symm
    simpa only [↓reduceIte] using hy
  · intro h
    split_ifs at h with hk
    · subst hk; exact ⟨y', h, rfl⟩
    · exact h.elim

theorem isOpen_chart_image {O : Set UltrafilterPlank} (hO : IsOpen O) (hG : ∀ y ∈ O, Good y) :
    IsOpen (chart 1 '' O) := by
  refine HalfCorkscrew.isOpen_iff.2 ⟨fun k ↦ ?_, fun h ↦ ?_⟩
  · rw [preimage_chart_image hG]; split_ifs; exacts [hO, isOpen_empty]
  · obtain ⟨y, -, h⟩ := h
    simp only [chart, reduceCtorEq] at h

theorem isClosed_chart_image {C : Set UltrafilterPlank} (hC : IsClosed C)
    (hG : ∀ y ∈ C, Good y) : IsClosed (chart 1 '' C) := by
  refine HalfCorkscrew.isClosed_iff.2 ⟨fun k ↦ ?_, fun _ ↦ ⟨2, fun k hk y hy ↦ ?_⟩⟩
  · rw [preimage_chart_image hG]; split_ifs; exacts [hC, isClosed_empty]
  · obtain ⟨z, hz, h⟩ := hy
    have := (eq_of_chart_eq (hG z hz) h.symm).1
    omega

/-- An ordinary point of the half-corkscrew in the first level. -/
def ordOf (y : UltrafilterPlank) (hy : y.val.1 ≠ ∞) : HOrd :=
  ⟨chart 1 y, by simp [chart], fun n h ↦ hy (by
    have := (HalfCorkscrew.point.inj h).2
    rw [this]; rfl)⟩

/-- The plank point `(j, r)` for a finite ordinal `j`. -/
def pl (j r : ℕ) : UltrafilterPlank := UltrafilterPlank.mkCoe (fin j) (UltrafilterNat.ofNat r)

/-- The plank point `(ω, 0)`. -/
def plω : UltrafilterPlank := UltrafilterPlank.mkCoe om (UltrafilterNat.ofNat 0)

theorem good_mkCoe (x : OmegaOne) (r : ℕ) :
    Good (UltrafilterPlank.mkCoe x (UltrafilterNat.ofNat r)) :=
  ⟨UltrafilterNat.ofNat_ne_infty r, OnePoint.coe_ne_infty x⟩

/-- The chain points `(j, 0)` of the first level. -/
def A (j : ℕ) : HOrd := ordOf (pl j 0) (OnePoint.coe_ne_infty _)

/-- The spare points `(i, 1)` of the first level. -/
def X (i : ℕ) : HOrd := ordOf (pl i 1) (OnePoint.coe_ne_infty _)

theorem pl_injective {i j r r' : ℕ} (h : pl i r = pl j r') : i = j ∧ r = r' := by
  have h1 := congrArg (fun y : UltrafilterPlank ↦ y.val.1) h
  have h2 := congrArg (fun y : UltrafilterPlank ↦ y.val.2) h
  exact ⟨fin_injective (OnePoint.coe_injective h1), UltrafilterNat.ofNat_injective h2⟩

theorem A_injective : Function.Injective A := fun _ _ h ↦
  (pl_injective (HalfCorkscrew.chart_injective 1 (congrArg Subtype.val h))).1

theorem X_injective : Function.Injective X := fun _ _ h ↦
  (pl_injective (HalfCorkscrew.chart_injective 1 (congrArg Subtype.val h))).1

theorem X_ne_A (i j : ℕ) : X i ≠ A j := fun h ↦ by
  have := (pl_injective (HalfCorkscrew.chart_injective 1 (congrArg Subtype.val h))).2
  omega

theorem isOpen_singleton_pl (j r : ℕ) : IsOpen ({pl j r} : Set UltrafilterPlank) := by
  have : ({pl j r} : Set UltrafilterPlank) = Subtype.val ⁻¹'
      (({((fin j : OmegaOne) : OnePoint OmegaOne)} : Set (OnePoint OmegaOne)) ×ˢ
        ({UltrafilterNat.ofNat r} : Set UltrafilterNat)) := by
    ext y
    simp only [mem_singleton_iff, mem_preimage, mem_prod]
    constructor
    · rintro rfl; exact ⟨rfl, rfl⟩
    · rintro ⟨h1, h2⟩; exact Subtype.ext (Prod.ext h1 h2)
  rw [this]
  exact ((isOpen_singleton_coe_fin j).prod (UltrafilterNat.isOpen_singleton_ofNat r)).preimage
    continuous_subtypeVal

theorem isOpen_A (j : ℕ) : IsOpen ({(A j).val} : Set HC) := by
  rw [show ({(A j).val} : Set HC) = chart 1 '' {pl j 0} by rw [image_singleton]; rfl]
  exact isOpen_chart_image (isOpen_singleton_pl j 0) fun y hy ↦ hy ▸ good_mkCoe _ _

theorem tendsto_pl : Tendsto (fun j ↦ pl j 0) atTop (𝓝 plω) :=
  ((UltrafilterPlank.continuous_mkCoe_left _).tendsto om).comp tendsto_fin

theorem tendsto_A : Tendsto (fun j ↦ (A j).val) atTop (𝓝 (chart 1 plω)) :=
  ((HalfCorkscrew.continuous_chart 1).tendsto plω).comp tendsto_pl

theorem isClosed_A : IsClosed (insert (chart 1 plω) (range fun j ↦ (A j).val)) := by
  have hC : IsClosed (insert plω (range fun j ↦ pl j 0)) :=
    tendsto_pl.isCompact_insert_range.isClosed
  have := isClosed_chart_image hC (by
    rintro y (rfl | ⟨j, rfl⟩) <;> exact good_mkCoe _ _)
  rwa [image_insert_eq, ← range_comp] at this

theorem A_ne (j : ℕ) : (A j).val ≠ chart 1 plω := fun h ↦
  fin_ne_om j (OnePoint.coe_injective (congrArg (fun y : UltrafilterPlank ↦ y.val.1)
    (HalfCorkscrew.chart_injective 1 h)))

/-- The open set of first-level points on the row `0`. -/
def V : Set HC := chart 1 '' {y | y.val.2 = UltrafilterNat.ofNat 0 ∧ y.val.1 ≠ ∞}

theorem isOpen_V : IsOpen V := by
  refine isOpen_chart_image (((UltrafilterNat.isOpen_singleton_ofNat 0).preimage
    (continuous_snd.comp continuous_subtypeVal)).inter
      (isOpen_compl_singleton.preimage (continuous_fst.comp continuous_subtypeVal))) ?_
  rintro y ⟨h1, h2⟩
  exact ⟨fun h ↦ UltrafilterNat.ofNat_ne_infty 0 (h1.symm.trans h), h2⟩

theorem A_mem_V (j : ℕ) : (A j).val ∈ V := ⟨pl j 0, ⟨rfl, OnePoint.coe_ne_infty _⟩, rfl⟩

theorem plω_mem_V : chart 1 plω ∈ V := ⟨plω, ⟨rfl, OnePoint.coe_ne_infty _⟩, rfl⟩

theorem X_not_mem_V (i : ℕ) : (X i).val ∉ V := by
  rintro ⟨y, ⟨h1, -⟩, h⟩
  have := HalfCorkscrew.chart_injective 1 h
  subst this
  exact absurd (UltrafilterNat.ofNat_injective h1) (by norm_num)

/-! ### Subtrees above the root half-corkscrew -/

open UltrafilterCorkscrewTree (copy copy_neg copy_topPt copy_ord halfCorkscrew_cases
  continuous_copy continuous_base)

variable {B : Type}

/-- The root vertex. -/
abbrev root : UltrafilterCorkscrewTree B := .apex 0

/-- `v` lies in the subtree of a child of the root over a point of `S`. -/
def InSub (S : Set HC) : UltrafilterCorkscrewTree B → Prop
  | .apex _ => False
  | .base _ => False
  | .child w x => (w = root ∧ x.val ∈ S) ∨ InSub S w

/-- `S` contains no port of the half-corkscrew. -/
def PortFree (S : Set HC) : Prop := HalfCorkscrew.neg ∉ S ∧ ∀ n, topPt n ∉ S

theorem portFree_V : PortFree V := by
  refine ⟨fun ⟨y, _, h⟩ ↦ by simp [chart] at h, fun n ⟨y, ⟨_, h2⟩, h⟩ ↦ h2 ?_⟩
  have := (HalfCorkscrew.point.inj h).2
  rw [this]; rfl

theorem inSub_copy {S : Set HC} (hS : PortFree S) (w : UltrafilterCorkscrewTree B) (x : HC) :
    InSub S (copy w x) ↔ (x ∉ range topPt ∧ InSub S w) ∨ (w = root ∧ x ∈ S) := by
  rcases halfCorkscrew_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · simp only [copy_neg, hS.1, and_false, or_false]
    exact ⟨fun h ↦ ⟨fun ⟨n, hn⟩ ↦ HalfCorkscrew.topPt_ne_neg n hn, h⟩, fun h ↦ h.2⟩
  · simp only [copy_topPt, InSub, mem_range_self, not_true_eq_false, false_and, hS.2 n,
      and_false, or_false]
  · rw [copy_ord, InSub]
    have : p.val ∉ range topPt := fun ⟨n, hn⟩ ↦ p.property.2 n hn.symm
    simp only [this, not_false_eq_true, true_and]
    tauto

theorem inSub_copy_root {S : Set HC} (hS : PortFree S) (x : HC) :
    InSub S (copy (root : UltrafilterCorkscrewTree B) x) ↔ x ∈ S := by
  rw [inSub_copy hS]
  simp only [mem_range, not_exists, InSub, and_false, true_and, false_or]

section Topo

variable [TopologicalSpace B]

theorem isOpen_inSub {S : Set HC} (hS : IsOpen S) (hPF : PortFree S) :
    IsOpen {v : UltrafilterCorkscrewTree B | InSub S v} := by
  classical
  refine UltrafilterCorkscrewTree.isOpen_iff.2 ⟨?_, fun w ↦ ?_⟩
  · have : UltrafilterCorkscrewTree.base ⁻¹' {v : UltrafilterCorkscrewTree B | InSub S v} = ∅ := by
      ext; simp only [preimage_ofPred_eq, InSub, ofPred_false, mem_empty_iff_false]
    rw [this]; exact isOpen_empty
  · have hT : IsOpen (range topPt)ᶜ := by
      rw [← image_univ]; exact (HalfCorkscrew.isClosed_topPts univ).isOpen_compl
    have : copy w ⁻¹' {v | InSub S v} =
        {x | x ∉ range topPt ∧ InSub S w} ∪ {x | w = root ∧ x ∈ S} := by
      ext x; exact inSub_copy hPF w x
    rw [this]
    refine IsOpen.union ?_ ?_
    · by_cases h : InSub S w
      · have : {x | x ∉ range topPt ∧ InSub S w} = (range topPt)ᶜ := by
          ext x; exact and_iff_left h
        rw [this]; exact hT
      · have : {x : HC | x ∉ range topPt ∧ InSub S w} = ∅ := by
          ext x; exact iff_of_false (fun hx ↦ h hx.2) id
        rw [this]; exact isOpen_empty
    · by_cases h : w = root
      · have : {x | w = root ∧ x ∈ S} = S := by ext x; exact and_iff_right h
        rw [this]; exact hS
      · have : {x : HC | w = root ∧ x ∈ S} = ∅ := by
          ext x; exact iff_of_false (fun hx ↦ h hx.1) id
        rw [this]; exact isOpen_empty

omit [TopologicalSpace B] in
theorem inSub_singleton_unique {x x' : HC} {w : UltrafilterCorkscrewTree B}
    (h : InSub {x} w) (h' : InSub {x'} w) : x = x' := by
  induction w with
  | apex n => exact h.elim
  | base b => exact h.elim
  | child w y ih =>
    rcases h with ⟨hw, hx⟩ | h
    · rcases h' with ⟨-, hx'⟩ | h'
      · exact (mem_singleton_iff.1 hx).symm.trans (mem_singleton_iff.1 hx')
      · subst hw; exact h'.elim
    · rcases h' with ⟨hw, -⟩ | h'
      · subst hw; exact h.elim
      · exact ih h h'

omit [TopologicalSpace B] in
theorem exists_of_inSub {S : Set HC} {w : UltrafilterCorkscrewTree B} (h : InSub S w) :
    ∃ x ∈ S, InSub {x} w := by
  induction w with
  | apex n => exact h.elim
  | base b => exact h.elim
  | child w y ih =>
    rcases h with ⟨hw, hy⟩ | h
    · exact ⟨y.val, hy, Or.inl ⟨hw, rfl⟩⟩
    · obtain ⟨x, hx, hxw⟩ := ih h
      exact ⟨x, hx, Or.inr hxw⟩

instance : Nonempty HOrd := ⟨A 0⟩

/-- A compact set of the tree meets the ordinary points of only finitely many half-corkscrews. -/
theorem finite_bodies {K : Set (UltrafilterCorkscrewTree B)} (hK : IsCompact K) :
    {w | ∃ y : HOrd, UltrafilterCorkscrewTree.child w y ∈ K}.Finite := by
  classical
  set D := {w | ∃ y : HOrd, UltrafilterCorkscrewTree.child w y ∈ K}
  choose! y hy using fun w (hw : w ∈ D) ↦ hw
  set S := (fun w ↦ UltrafilterCorkscrewTree.child w (y w)) '' D
  have hcl : ∀ T ⊆ S, IsClosed T := by
    intro T hT
    refine UltrafilterCorkscrewTree.isClosed_iff.2 ⟨?_, fun w ↦ ?_⟩
    · have : UltrafilterCorkscrewTree.base ⁻¹' T = ∅ := by
        ext b
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        intro hb
        obtain ⟨w, -, hw⟩ := hT hb
        cases hw
      rw [this]; exact isClosed_empty
    · refine (((finite_singleton HalfCorkscrew.neg).insert (y w).val).subset ?_).isClosed
      intro x hx
      rcases halfCorkscrew_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
      · exact Or.inr rfl
      · obtain ⟨w', -, hw'⟩ := hT hx
        simp only [copy_topPt, reduceCtorEq] at hw'
      · obtain ⟨w', -, hw'⟩ := hT hx
        rw [copy_ord] at hw'
        simp only [UltrafilterCorkscrewTree.child.injEq] at hw'
        obtain ⟨rfl, rfl⟩ := hw'
        exact Or.inl rfl
  have hSK : S ⊆ K := by
    rintro _ ⟨w, hw, rfl⟩
    exact hy w hw
  have hS := finite_of_isCompact_of_forall_isClosed (hK.of_isClosed_subset (hcl S le_rfl) hSK) hcl
  refine hS.of_finite_image fun w _ w' _ h ↦ ?_
  simp only [UltrafilterCorkscrewTree.child.injEq] at h
  exact h.1

/-- A map out of the tree is continuous when it is continuous on the seed and on every
half-corkscrew. -/
theorem continuous_of_forall {Y : Type*} [TopologicalSpace Y]
    {f : UltrafilterCorkscrewTree B → Y} (hb : Continuous (f ∘ UltrafilterCorkscrewTree.base))
    (hc : ∀ w, Continuous (f ∘ copy w)) : Continuous f :=
  continuous_def.2 fun _ hU ↦ ⟨hU.preimage hb, fun w ↦ hU.preimage (hc w)⟩

end Topo

/-! ### The chain homeomorphism -/

section Chain

variable (m : ℕ) (x : HOrd)

open scoped Classical in
/-- Move the chain `… ↦ X(1) ↦ X(0)` of the half-corkscrew over the spare vertex into the root
half-corkscrew, `X(0) ↦ A(m) ↦ A(m + 1) ↦ ⋯`, carrying subtrees along. -/
def F : UltrafilterCorkscrewTree B → UltrafilterCorkscrewTree B
  | .apex n => .apex n
  | .base b => .base b
  | .child w p => if w = root then .child root (shift A (upφ m) p)
      else if w = .child root x then
        (if p = A 0 then .child root (A m) else .child (.child root x) (shift A (· - 1) p))
      else .child (F w) p

open scoped Classical in
/-- The inverse of `F`. -/
def G : UltrafilterCorkscrewTree B → UltrafilterCorkscrewTree B
  | .apex n => .apex n
  | .base b => .base b
  | .child w p => if w = root then
        (if p = A m then .child (.child root x) (A 0) else .child root (shift A (upInvφ m) p))
      else if w = .child root x then .child (.child root x) (shift A (· + 1) p)
      else .child (G w) p

variable {m x}

theorem F_eq_root {w : UltrafilterCorkscrewTree B} (h : F m x w = root) : w = root := by
  cases w with
  | apex n => exact h
  | base b => cases h
  | child w p => simp only [F] at h; split_ifs at h

theorem G_eq_root {w : UltrafilterCorkscrewTree B} (h : G m x w = root) : w = root := by
  cases w with
  | apex n => exact h
  | base b => cases h
  | child w p => simp only [G] at h; split_ifs at h

theorem wb_ne_root : (.child root x : UltrafilterCorkscrewTree B) ≠ root := by
  intro h; cases h

theorem F_wb (hx : ∀ j, x ≠ A j) : F m x (.child root x : UltrafilterCorkscrewTree B) =
    .child root x := by
  simp only [F, ↓reduceIte]
  rw [shift_of_not_mem hx]

theorem G_wb (hx : ∀ j, x ≠ A j) : G m x (.child root x : UltrafilterCorkscrewTree B) =
    .child root x := by
  simp only [G, (hx m), ↓reduceIte]
  rw [shift_of_not_mem hx]

theorem F_G (hx : ∀ j, x ≠ A j) (v : UltrafilterCorkscrewTree B) : F m x (G m x v) = v := by
  induction v with
  | apex n => rfl
  | base b => rfl
  | child w p ih =>
    by_cases h1 : w = root
    · subst h1
      by_cases h2 : p = A m
      · subst h2
        simp only [G, ↓reduceIte, F, wb_ne_root]
      · simp only [G, F, h2, ↓reduceIte]
        rw [shift_shift A_injective, shift_eq_self A_injective]
        rintro j rfl
        have : j ≠ m := fun h ↦ h2 (h ▸ rfl)
        simp only [Function.comp, upφ, upInvφ]
        split_ifs <;> omega
    · by_cases h3 : w = .child root x
      · subst h3
        have hq : shift A (· + 1) p ≠ A 0 := by
          by_cases hp : ∃ j, p = A j
          · obtain ⟨j, rfl⟩ := hp
            rw [shift_apply A_injective]
            exact fun h ↦ by have := A_injective h; omega
          · push Not at hp
            rw [shift_of_not_mem hp]
            exact hp 0
        simp only [G, F, wb_ne_root, hq, ↓reduceIte]
        rw [shift_shift A_injective, shift_eq_self A_injective]
        intro j _
        simp only [Function.comp_apply, add_tsub_cancel_right]
      · have hg1 : G m x w ≠ root := fun h ↦ h1 (G_eq_root h)
        have hg2 : G m x w ≠ .child root x := fun h ↦ h3 (by rw [← ih, h, F_wb hx])
        simp only [G, F, h1, h3, hg1, hg2, ih, ↓reduceIte]

theorem G_F (hx : ∀ j, x ≠ A j) (v : UltrafilterCorkscrewTree B) : G m x (F m x v) = v := by
  induction v with
  | apex n => rfl
  | base b => rfl
  | child w p ih =>
    by_cases h1 : w = root
    · subst h1
      have hq : shift A (upφ m) p ≠ A m := by
        by_cases hp : ∃ j, p = A j
        · obtain ⟨j, rfl⟩ := hp
          rw [shift_apply A_injective]
          intro h
          have := A_injective h
          unfold upφ at this; split_ifs at this <;> omega
        · push Not at hp
          rw [shift_of_not_mem hp]
          exact hp m
      simp only [F, G, hq, ↓reduceIte]
      rw [shift_shift A_injective, shift_eq_self A_injective]
      intro j _
      simp only [Function.comp, upφ, upInvφ]
      split_ifs <;> omega
    · by_cases h3 : w = .child root x
      · subst h3
        by_cases h2 : p = A 0
        · subst h2
          simp only [F, wb_ne_root, ↓reduceIte, G]
        · simp only [F, G, wb_ne_root, h2, ↓reduceIte]
          rw [shift_shift A_injective, shift_eq_self A_injective]
          rintro j rfl
          have : j ≠ 0 := fun h ↦ h2 (h ▸ rfl)
          simp only [Function.comp]
          omega
      · have hg1 : F m x w ≠ root := fun h ↦ h1 (F_eq_root h)
        have hg2 : F m x w ≠ .child root x := fun h ↦ h3 (by rw [← ih, h, G_wb hx])
        simp only [F, G, h1, h3, hg1, hg2, ih, ↓reduceIte]

/-- The chain points of the half-corkscrew. -/
abbrev a' (j : ℕ) : HC := (A j).val

theorem a'_injective : Function.Injective a' := fun _ _ h ↦ A_injective (Subtype.ext h)

theorem val_shift (φ : ℕ → ℕ) (p : HOrd) : (shift A φ p).val = shift a' φ p.val := by
  by_cases hp : ∃ j, p = A j
  · obtain ⟨j, rfl⟩ := hp
    rw [shift_apply A_injective, shift_apply a'_injective]
  · push Not at hp
    rw [shift_of_not_mem hp, shift_of_not_mem fun j h ↦ hp j (Subtype.ext h)]

theorem neg_ne_a' (j : ℕ) : HalfCorkscrew.neg ≠ a' j := fun h ↦ (A j).property.1 h.symm

theorem topPt_ne_a' (n j : ℕ) : topPt n ≠ a' j := fun h ↦ (A j).property.2 n h.symm

theorem shift_neg (φ : ℕ → ℕ) : shift a' φ HalfCorkscrew.neg = HalfCorkscrew.neg :=
  shift_of_not_mem (neg_ne_a')

theorem shift_topPt (φ : ℕ → ℕ) (n : ℕ) : shift a' φ (topPt n) = topPt n :=
  shift_of_not_mem (topPt_ne_a' n)

theorem F_copy_root (y : HC) :
    F m x (copy (root : UltrafilterCorkscrewTree B) y) = copy root (shift a' (upφ m) y) := by
  rcases halfCorkscrew_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · rw [shift_neg, copy_neg]; rfl
  · rw [shift_topPt, copy_topPt]; rfl
  · rw [copy_ord, ← val_shift, copy_ord]
    simp only [F, ↓reduceIte]

open scoped Classical in
theorem F_copy_wb (hx : ∀ j, x ≠ A j) (y : HC) :
    F m x (copy (.child root x : UltrafilterCorkscrewTree B) y) =
      if y = a' 0 then .child root (A m) else copy (.child root x) (shift a' (· - 1) y) := by
  rcases halfCorkscrew_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · rw [ite_eq_right (neg_ne_a' 0), shift_neg, copy_neg, F_wb hx]
  · rw [ite_eq_right (topPt_ne_a' n 0), shift_topPt, copy_topPt]; rfl
  · rw [copy_ord, ← val_shift, copy_ord]
    have : (p.val = a' 0) ↔ p = A 0 := Subtype.ext_iff.symm
    simp only [F, wb_ne_root, this, ↓reduceIte]

theorem F_copy_other {w : UltrafilterCorkscrewTree B} (h1 : w ≠ root) (h3 : w ≠ .child root x)
    (y : HC) : F m x (copy w y) = copy (F m x w) y := by
  rcases halfCorkscrew_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · rw [copy_neg, copy_neg]
  · rw [copy_topPt, copy_topPt]; rfl
  · rw [copy_ord, copy_ord]
    simp only [F, h1, h3, ↓reduceIte]

open scoped Classical in
theorem G_copy_root (y : HC) :
    G m x (copy (root : UltrafilterCorkscrewTree B) y) =
      if y = a' m then .child (.child root x) (A 0) else
        copy root (shift a' (upInvφ m) y) := by
  rcases halfCorkscrew_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · rw [ite_eq_right (neg_ne_a' m), shift_neg, copy_neg]; rfl
  · rw [ite_eq_right (topPt_ne_a' n m), shift_topPt, copy_topPt]; rfl
  · rw [copy_ord, ← val_shift, copy_ord]
    have : (p.val = a' m) ↔ p = A m := Subtype.ext_iff.symm
    simp only [G, this, ↓reduceIte]

theorem G_copy_wb (hx : ∀ j, x ≠ A j) (y : HC) :
    G m x (copy (.child root x : UltrafilterCorkscrewTree B) y) =
      copy (.child root x) (shift a' (· + 1) y) := by
  rcases halfCorkscrew_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · rw [shift_neg, copy_neg, G_wb hx]
  · rw [shift_topPt, copy_topPt]; rfl
  · rw [copy_ord, ← val_shift, copy_ord]
    simp only [G, wb_ne_root, ↓reduceIte]

theorem G_copy_other {w : UltrafilterCorkscrewTree B} (h1 : w ≠ root) (h3 : w ≠ .child root x)
    (y : HC) : G m x (copy w y) = copy (G m x w) y := by
  rcases halfCorkscrew_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · rw [copy_neg, copy_neg]
  · rw [copy_topPt, copy_topPt]; rfl
  · rw [copy_ord, copy_ord]
    simp only [G, h1, h3, ↓reduceIte]

theorem continuous_shift_a' {φ : ℕ → ℕ} (hφ : Tendsto φ atTop atTop) :
    Continuous (shift a' φ) :=
  continuous_shift a'_injective isOpen_A tendsto_A isClosed_A A_ne hφ

theorem isClopen_a' (j : ℕ) : IsClopen {y : HC | y = a' j} :=
  ⟨isClosed_singleton, isOpen_A j⟩

section Topo

variable [TopologicalSpace B]

theorem continuous_F (hx : ∀ j, x ≠ A j) :
    Continuous (F m x : UltrafilterCorkscrewTree B → UltrafilterCorkscrewTree B) := by
  classical
  refine continuous_of_forall (by
    have : F m x ∘ UltrafilterCorkscrewTree.base = UltrafilterCorkscrewTree.base (B := B) :=
      funext fun _ ↦ rfl
    rw [this]; exact continuous_base) fun w ↦ ?_
  by_cases h1 : w = root
  · subst h1
    rw [show F m x ∘ copy root = copy root ∘ shift a' (upφ m) from funext F_copy_root]
    exact (continuous_copy _).comp (continuous_shift_a' (tendsto_upφ m))
  · by_cases h3 : w = .child root x
    · subst h3
      rw [show F m x ∘ copy (.child root x) = fun y ↦ if y = a' 0 then .child root (A m) else
          copy (.child root x) (shift a' (· - 1) y) from funext (F_copy_wb hx)]
      refine Continuous.if (fun y hy ↦ ?_) continuous_const
        ((continuous_copy _).comp (continuous_shift_a' tendsto_pred))
      rw [(isClopen_a' 0).frontier_eq] at hy
      exact hy.elim
    · rw [show F m x ∘ copy w = copy (F m x w) from funext (F_copy_other h1 h3)]
      exact continuous_copy _

theorem continuous_G (hx : ∀ j, x ≠ A j) :
    Continuous (G m x : UltrafilterCorkscrewTree B → UltrafilterCorkscrewTree B) := by
  classical
  refine continuous_of_forall (by
    have : G m x ∘ UltrafilterCorkscrewTree.base = UltrafilterCorkscrewTree.base (B := B) :=
      funext fun _ ↦ rfl
    rw [this]; exact continuous_base) fun w ↦ ?_
  by_cases h1 : w = root
  · subst h1
    have hfun := funext (G_copy_root (m := m) (x := x) (B := B))
    change Continuous fun y ↦ G m x (copy root y)
    rw [hfun]
    refine Continuous.if (fun y hy ↦ ?_) continuous_const
      ((continuous_copy _).comp (continuous_shift_a' (tendsto_upInvφ m)))
    rw [(isClopen_a' m).frontier_eq] at hy
    exact hy.elim
  · by_cases h3 : w = .child root x
    · subst h3
      rw [show G m x ∘ copy (.child root x) = copy (.child root x) ∘ shift a' (· + 1) from
        funext (G_copy_wb hx)]
      exact (continuous_copy _).comp (continuous_shift_a' tendsto_succ')
    · rw [show G m x ∘ copy w = copy (G m x w) from funext (G_copy_other h1 h3)]
      exact continuous_copy _

/-- The chain homeomorphism of the tree. -/
def chainHomeo (hx : ∀ j, x ≠ A j) : UltrafilterCorkscrewTree B ≃ₜ UltrafilterCorkscrewTree B where
  toFun := F m x
  invFun := G m x
  left_inv := G_F hx
  right_inv := F_G hx
  continuous_toFun := continuous_F hx
  continuous_invFun := continuous_G hx

end Topo

variable (m x) in
/-- The vertices moved by `F`: the subtrees above `A j`, `j ≥ m`, in the root half-corkscrew and
above the chain points of the spare half-corkscrew. -/
def Mv : UltrafilterCorkscrewTree B → Prop
  | .apex _ => False
  | .base _ => False
  | .child w p => (w = root ∧ ∃ j, m ≤ j ∧ p = A j) ∨ (w = .child root x ∧ ∃ j, p = A j) ∨
      Mv w

theorem F_of_not_Mv {v : UltrafilterCorkscrewTree B} (hv : ¬ Mv m x v) :
    F m x v = v := by
  induction v with
  | apex n => rfl
  | base b => rfl
  | child w p ih =>
    simp only [Mv, not_or, not_and, not_exists] at hv
    obtain ⟨h1, h2, h3⟩ := hv
    by_cases hw : w = root
    · subst hw
      simp only [F, ↓reduceIte]
      rw [shift_eq_self A_injective]
      rintro j rfl
      have : j < m := not_le.1 fun h ↦ h1 rfl j h rfl
      simp only [upφ]; split_ifs <;> omega
    · by_cases hb : w = .child root x
      · subst hb
        have hp : ∀ j, p ≠ A j := fun j h ↦ h2 rfl j h
        simp only [F, wb_ne_root, hp 0, ↓reduceIte]
        rw [shift_of_not_mem hp]
      · simp only [F, hw, hb, ↓reduceIte, ih h3]

theorem inSub_of_Mv {w : UltrafilterCorkscrewTree B} (h : Mv m x w) :
    InSub {y | (∃ j, m ≤ j ∧ y = a' j) ∨ y = x.val} w := by
  induction w with
  | apex n => exact h.elim
  | base b => exact h.elim
  | child w p ih =>
    rcases h with ⟨rfl, j, hj, rfl⟩ | ⟨rfl, -⟩ | h
    · exact Or.inl ⟨rfl, Or.inl ⟨j, hj, rfl⟩⟩
    · exact Or.inr (Or.inl ⟨rfl, Or.inr rfl⟩)
    · exact Or.inr (ih h)

end Chain

/-- The children of the root over a closed set of ordinary points form a closed set. -/
theorem isClosed_copy_root_image [TopologicalSpace B] {C : Set HC} (hC : IsClosed C)
    (hPF : PortFree C) : IsClosed (copy (root : UltrafilterCorkscrewTree B) '' C) := by
  classical
  have hord : ∀ y ∈ C, ∃ q : HOrd, y = q.val := fun y hy ↦ by
    rcases halfCorkscrew_cases y with rfl | ⟨n, rfl⟩ | ⟨q, rfl⟩
    · exact (hPF.1 hy).elim
    · exact (hPF.2 n hy).elim
    · exact ⟨q, rfl⟩
  have key : ∀ (w : UltrafilterCorkscrewTree B) (z : HC), copy w z ∈ copy root '' C ↔
      (z = HalfCorkscrew.neg ∧ w ∈ copy root '' C) ∨ (w = root ∧ z ∈ C) := by
    intro w z
    rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
    · simp only [copy_neg, true_and, hPF.1, and_false, or_false]
    · simp only [copy_topPt, (HalfCorkscrew.topPt_ne_neg n), false_and, hPF.2 n, and_false,
        or_false, iff_false]
      rintro ⟨y, hy, h⟩
      obtain ⟨q, rfl⟩ := hord y hy
      rw [copy_ord] at h
      cases h
    · rw [copy_ord]
      constructor
      · rintro ⟨y, hy, h⟩
        obtain ⟨q, rfl⟩ := hord y hy
        rw [copy_ord] at h
        simp only [UltrafilterCorkscrewTree.child.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        exact Or.inr ⟨rfl, hy⟩
      · rintro (⟨h, -⟩ | ⟨rfl, h⟩)
        · exact (p.property.1 h).elim
        · exact ⟨p.val, h, copy_ord _ _⟩
  refine UltrafilterCorkscrewTree.isClosed_iff.2 ⟨?_, fun w ↦ ?_⟩
  · have : UltrafilterCorkscrewTree.base ⁻¹' (copy (root : UltrafilterCorkscrewTree B) '' C) =
        ∅ := by
      ext b
      simp only [mem_preimage, mem_empty_iff_false, iff_false]
      rintro ⟨y, hy, h⟩
      obtain ⟨q, rfl⟩ := hord y hy
      rw [copy_ord] at h
      cases h
    rw [this]; exact isClosed_empty
  · have : copy w ⁻¹' (copy root '' C) =
        {z | z = HalfCorkscrew.neg ∧ w ∈ copy root '' C} ∪ {z | w = root ∧ z ∈ C} := by
      ext z; exact key w z
    rw [this]
    refine IsClosed.union ?_ ?_
    · by_cases h : w ∈ copy root '' C
      · have : {z | z = HalfCorkscrew.neg ∧ w ∈ copy root '' C} = {HalfCorkscrew.neg} := by
          ext z; exact and_iff_left h
        rw [this]; exact isClosed_singleton
      · have : {z : HC | z = HalfCorkscrew.neg ∧ w ∈ copy root '' C} = ∅ := by
          ext z; exact iff_of_false (fun hz ↦ h hz.2) id
        rw [this]; exact isClosed_empty
    · by_cases h : w = root
      · have : {z | w = root ∧ z ∈ C} = C := by ext z; exact and_iff_right h
        rw [this]; exact hC
      · have : {z : HC | w = root ∧ z ∈ C} = ∅ := by
          ext z; exact iff_of_false (fun hz ↦ h hz.1) id
        rw [this]; exact isClosed_empty

theorem PortFree.mono {S T : Set HC} (h : PortFree T) (hST : S ⊆ T) : PortFree S :=
  ⟨fun hn ↦ h.1 (hST hn), fun n hn ↦ h.2 n (hST hn)⟩

theorem portFree_a' (j : ℕ) : PortFree {a' j} :=
  portFree_V.mono (singleton_subset_iff.2 (A_mem_V j))

/-- Inversion is discontinuous for the compact-open topology on the homeomorphism group of any
ultrafilter corkscrew tree. -/
theorem not_compactOpenHomeoGroup (B : Type) [TopologicalSpace B] :
    ¬ CompactOpenHomeoGroup (UltrafilterCorkscrewTree B) := by
  classical
  set S₀ : Set HC := insert (chart 1 plω) (range a')
  have hS₀V : S₀ ⊆ V := by
    rintro y (rfl | ⟨j, rfl⟩)
    exacts [plω_mem_V, A_mem_V j]
  have hS₀ : PortFree S₀ := portFree_V.mono hS₀V
  refine not_compactOpenHomeoGroup_of_inversion
    (tendsto_A.isCompact_insert_range.image (continuous_copy (root : UltrafilterCorkscrewTree B)))
    (isOpen_inSub isOpen_V portFree_V) ?_ fun P hP hPK ↦ ?_
  · rintro _ ⟨y, hy, rfl⟩
    exact (inSub_copy_root portFree_V y).2 (hS₀V hy)
  -- The points of the root half-corkscrew under which some body met by some `K` lies.
  set Bad : Set HC := ⋃ p ∈ P, ⋃ w ∈ {w : UltrafilterCorkscrewTree B |
    ∃ q : HOrd, UltrafilterCorkscrewTree.child w q ∈ p.1}, {y | InSub {y} w}
  have hBad : Bad.Finite := hP.biUnion fun p hp ↦ (finite_bodies (hPK p hp).1).biUnion
    fun w _ ↦ Subsingleton.finite fun _ hy _ hy' ↦ inSub_singleton_unique hy hy'
  obtain ⟨i, hi⟩ : ∃ i, (X i).val ∉ Bad := by
    by_contra! h
    exact infinite_range_of_injective (f := fun i ↦ (X i).val)
      (fun _ _ h ↦ X_injective (Subtype.ext h)) (hBad.subset (range_subset_iff.2 h))
  have hev : ∀ᶠ j in atTop, (∀ p ∈ P, copy (root : UltrafilterCorkscrewTree B) (a' j) ∈ p.1 →
      copy (root : UltrafilterCorkscrewTree B) (a' (j + 1)) ∈ p.2) ∧ a' j ∉ Bad := by
    refine Eventually.and ((eventually_all_finite hP).2 fun p hp ↦ ?_) ?_
    · obtain ⟨hK, hU, hKU⟩ := hPK p hp
      by_cases h₀ : copy (root : UltrafilterCorkscrewTree B) (chart 1 plω) ∈ p.1
      · have : Tendsto (fun j ↦ copy (root : UltrafilterCorkscrewTree B) (a' (j + 1))) atTop
            (𝓝 (copy root (chart 1 plω))) :=
          ((continuous_copy _).tendsto _).comp (tendsto_A.comp tendsto_succ')
        filter_upwards [this.eventually (hU.mem_nhds (hKU h₀))] with j hj _ using hj
      · have hC : IsClosed (copy (root : UltrafilterCorkscrewTree B) '' S₀) :=
          isClosed_copy_root_image isClosed_A hS₀
        obtain ⟨t, ht⟩ := (hK.inter_right hC).elim_finite_subcover
          (fun j ↦ {v : UltrafilterCorkscrewTree B | InSub {a' j} v})
          (fun j ↦ isOpen_inSub (isOpen_A j) (portFree_a' j)) (by
            rintro v ⟨hvK, y, hy, rfl⟩
            rcases hy with rfl | ⟨j, rfl⟩
            · exact absurd hvK h₀
            · exact mem_iUnion.2 ⟨j, (inSub_copy_root (portFree_a' j) _).2 rfl⟩)
        filter_upwards [eventually_gt_atTop (t.sup id)] with j hj hjK
        obtain ⟨j', hj't, hin⟩ := mem_iUnion₂.1 (ht ⟨hjK, a' j, Or.inr ⟨j, rfl⟩, rfl⟩)
        have := a'_injective ((inSub_copy_root (portFree_a' j') _).1 hin)
        subst this
        exact absurd (Finset.le_sup (f := id) hj't) (not_le.2 hj)
    · have := (hBad.preimage a'_injective.injOn).compl_mem_cofinite
      rwa [Nat.cofinite_eq_atTop] at this
  obtain ⟨m, hm⟩ := eventually_atTop.1 hev
  have hx : ∀ j, X i ≠ A j := X_ne_A i
  refine ⟨chainHomeo (m := m) hx, fun p hp v hv ↦ ?_, fun hmaps ↦ ?_⟩
  · change F m (X i) v ∈ p.2
    by_cases hMv : Mv m (X i) v
    · cases v with
      | apex n => exact hMv.elim
      | base b => exact hMv.elim
      | child w q =>
        rcases hMv with ⟨rfl, j, hj, rfl⟩ | ⟨rfl, j, rfl⟩ | hw
        · rw [← copy_ord] at hv ⊢
          rw [F_copy_root, shift_apply a'_injective]
          have : upφ m j = j + 1 := by simp [upφ, hj]
          rw [this]
          exact (hm j hj).1 p hp hv
        · exact (hi (mem_iUnion₂.2 ⟨p, hp, mem_iUnion₂.2
            ⟨.child root (X i), ⟨A j, hv⟩, Or.inl ⟨rfl, rfl⟩⟩⟩)).elim
        · obtain ⟨y, hy, hyw⟩ := exists_of_inSub (inSub_of_Mv hw)
          have hyB : y ∈ Bad := mem_iUnion₂.2 ⟨p, hp, mem_iUnion₂.2 ⟨w, ⟨q, hv⟩, hyw⟩⟩
          rcases hy with ⟨j, hj, rfl⟩ | rfl
          · exact ((hm j hj).2 hyB).elim
          · exact (hi hyB).elim
    · rw [F_of_not_Mv hMv]
      exact (hPK p hp).2.2 hv
  · have h := hmaps ⟨a' m, Or.inr ⟨m, rfl⟩, rfl⟩
    change InSub V (G m (X i) (copy root (a' m))) at h
    rw [G_copy_root, ite_eq_left rfl] at h
    rcases h with ⟨h, -⟩ | ⟨-, h⟩ | h
    · exact wb_ne_root h
    · exact X_not_mem_V i h
    · exact h.elim

end UT

/-! ## The corkscrew dispersion trees -/

namespace CDT

open CorkscrewDispersionTree (Node copy continuous_copy continuous_base)
open TychonoffCorkscrew (gluing)
open DeletedTychonoffPlank (mkCoe)

/-- The double-ended Tychonoff corkscrew. -/
abbrev Cork := TychonoffCorkscrew.Space

/-! ### Points of the corkscrew off the glued edges -/

/-- The plank point `(j, r)` for a finite ordinal `j`. -/
def pl (j r : ℕ) : DeletedTychonoffPlank := mkCoe (fin j) ((r : ℕ) : OnePoint ℕ)

/-- The plank point `(ω, 0)`. -/
def plω : DeletedTychonoffPlank := mkCoe om ((0 : ℕ) : OnePoint ℕ)

/-- A point of the plank on neither glued edge. -/
def Good (y : DeletedTychonoffPlank) : Prop := y ∉ gluing.H ∧ y ∉ gluing.K

theorem good_mkCoe (x : OmegaOne) (r : ℕ) : Good (mkCoe x (r : OnePoint ℕ)) :=
  ⟨fun h ↦ OnePoint.coe_ne_infty r h, fun h ↦ OnePoint.coe_ne_infty x h⟩

theorem chart_good {y : DeletedTychonoffPlank} (hy : Good y) :
    gluing.chart 0 y = (.point 0 y : Cork) := by
  simp only [DoubleJones.Data.chart, DoubleJones.Data.slot, hy.1, ↓reduceIte, hy.2]

theorem chart_pl (j r : ℕ) : gluing.chart 0 (pl j r) = (.point 0 (pl j r) : Cork) :=
  chart_good (good_mkCoe _ _)

theorem chart_plω : gluing.chart 0 plω = (.point 0 plω : Cork) := chart_good (good_mkCoe _ _)

theorem chart_comp_pl : (gluing.chart 0 ∘ fun j ↦ pl j 0) = fun j ↦ (.point 0 (pl j 0) : Cork) :=
  funext fun j ↦ chart_pl j 0

theorem isOpen_singleton_coe_nat (r : ℕ) : IsOpen ({(r : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  rw [← image_singleton]
  exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)

theorem isOpen_singleton_pl (j r : ℕ) : IsOpen ({pl j r} : Set DeletedTychonoffPlank) := by
  have : ({pl j r} : Set DeletedTychonoffPlank) = Subtype.val ⁻¹'
      (({((fin j : OmegaOne) : OnePoint OmegaOne)} : Set (OnePoint OmegaOne)) ×ˢ
        ({(r : OnePoint ℕ)} : Set (OnePoint ℕ))) := by
    ext y
    simp only [mem_singleton_iff, mem_preimage, mem_prod]
    constructor
    · rintro rfl; exact ⟨rfl, rfl⟩
    · rintro ⟨h1, h2⟩; exact Subtype.ext (Prod.ext h1 h2)
  rw [this]
  exact ((isOpen_singleton_coe_fin j).prod (isOpen_singleton_coe_nat r)).preimage
    continuous_subtypeVal

theorem pl_injective {i j r r' : ℕ} (h : pl i r = pl j r') : i = j ∧ r = r' := by
  have h1 := congrArg (fun y : DeletedTychonoffPlank ↦ y.val.1) h
  have h2 := congrArg (fun y : DeletedTychonoffPlank ↦ y.val.2) h
  exact ⟨fin_injective (OnePoint.coe_injective h1), Nat.cast_injective (OnePoint.coe_injective h2)⟩

/-- The chain points `(j, 0)` of level `0`. -/
def a' (j : ℕ) : Cork := .point 0 (pl j 0)

/-- Their limit `(ω, 0)`. -/
def aω : Cork := .point 0 plω

/-- The spare points `(i, 1)` of level `0`. -/
def xP (i : ℕ) : Cork := .point 0 (pl i 1)

theorem a'_injective : Function.Injective a' := fun _ _ h ↦
  (pl_injective (DoubleJones.Space.point.inj h).2).1

theorem xP_ne_a' (i j : ℕ) : xP i ≠ a' j := fun h ↦ by
  have := (pl_injective (DoubleJones.Space.point.inj h).2).2
  omega

theorem isOpen_a' (j : ℕ) : IsOpen ({a' j} : Set Cork) := by
  rw [show ({a' j} : Set Cork) = gluing.chart 0 '' {pl j 0} by
    rw [image_singleton, chart_pl]; rfl]
  exact gluing.isOpen_chart_image (isOpen_singleton_pl j 0)
    (disjoint_left.2 fun y hy ↦ hy ▸ (good_mkCoe _ _).1)
    (disjoint_left.2 fun y hy ↦ hy ▸ (good_mkCoe _ _).2) 0

theorem tendsto_pl : Tendsto (fun j ↦ pl j 0) atTop (𝓝 plω) :=
  ((DeletedTychonoffPlank.continuous_mkCoe_left _).tendsto om).comp tendsto_fin

theorem tendsto_a' : Tendsto a' atTop (𝓝 aω) := by
  have h := ((gluing.continuous_chart 0).tendsto plω).comp tendsto_pl
  rw [chart_comp_pl, chart_plω] at h
  exact h

theorem isClosed_a' : IsClosed (insert aω (range a')) := by
  have hC : IsClosed (insert plω (range fun j ↦ pl j 0)) :=
    tendsto_pl.isCompact_insert_range.isClosed
  have := (gluing.closedEmbedding_chart 0).isClosedMap _ hC
  rw [image_insert_eq, ← range_comp, chart_comp_pl, chart_plω] at this
  exact this

theorem a'_ne (j : ℕ) : a' j ≠ aω := fun h ↦
  fin_ne_om j (OnePoint.coe_injective (congrArg (fun y : DeletedTychonoffPlank ↦ y.val.1)
    (DoubleJones.Space.point.inj h).2))

/-- The open set of level-`0` points on the row `0`. -/
def V : Set Cork := gluing.chart 0 '' {y | y.val.2 = ((0 : ℕ) : OnePoint ℕ) ∧ y.val.1 ≠ ∞}

theorem isOpen_V : IsOpen V := by
  refine gluing.isOpen_chart_image (((isOpen_singleton_coe_nat 0).preimage
    (continuous_snd.comp continuous_subtypeVal)).inter
      (isOpen_compl_singleton.preimage (continuous_fst.comp continuous_subtypeVal)))
    (disjoint_left.2 ?_) (disjoint_left.2 ?_) 0
  · rintro y ⟨h1, -⟩ h
    exact OnePoint.coe_ne_infty _ (h1.symm.trans h)
  · rintro y ⟨-, h2⟩ h
    exact h2 h

theorem mem_V {x : OmegaOne} : (.point 0 (mkCoe x ((0 : ℕ) : OnePoint ℕ)) : Cork) ∈ V :=
  ⟨_, ⟨rfl, OnePoint.coe_ne_infty _⟩, chart_good (good_mkCoe _ _)⟩

theorem a'_mem_V (j : ℕ) : a' j ∈ V := mem_V

theorem aω_mem_V : aω ∈ V := mem_V

theorem xP_not_mem_V (i : ℕ) : xP i ∉ V := by
  rintro ⟨y, ⟨h1, -⟩, h⟩
  have := (DoubleJones.Space.point.inj h).2
  subst this
  exact absurd (Nat.cast_injective (OnePoint.coe_injective h1)) (by norm_num)

/-- `S` contains neither end of the corkscrew. -/
def PortFree (S : Set Cork) : Prop := (.neg : Cork) ∉ S ∧ (.pos : Cork) ∉ S

theorem PortFree.mono {S T : Set Cork} (h : PortFree T) (hST : S ⊆ T) : PortFree S :=
  ⟨fun hn ↦ h.1 (hST hn), fun hn ↦ h.2 (hST hn)⟩

theorem portFree_V : PortFree V :=
  ⟨fun ⟨y, _, h⟩ ↦ by simp [DoubleJones.Data.chart] at h,
    fun ⟨y, _, h⟩ ↦ by simp [DoubleJones.Data.chart] at h⟩

theorem portFree_a' (j : ℕ) : PortFree {a' j} :=
  portFree_V.mono (singleton_subset_iff.2 (a'_mem_V j))

/-- An ordinary point of the corkscrew. -/
def IsPt (q : Cork) : Prop := ∃ k y, q = .point k y

theorem isPt_a' (j : ℕ) : IsPt (a' j) := ⟨_, _, rfl⟩

theorem a'_ne_neg (j : ℕ) : (.neg : Cork) ≠ a' j := nofun

theorem a'_ne_pos (j : ℕ) : (.pos : Cork) ≠ a' j := nofun

theorem isPt_shift {φ : ℕ → ℕ} {q : Cork} (hq : IsPt q) : IsPt (shift a' φ q) := by
  by_cases h : ∃ j, q = a' j
  · obtain ⟨j, rfl⟩ := h
    rw [shift_apply a'_injective]; exact isPt_a' _
  · push Not at h
    rwa [shift_of_not_mem h]

theorem shift_neg (φ : ℕ → ℕ) : shift a' φ .neg = .neg := shift_of_not_mem a'_ne_neg

theorem shift_pos (φ : ℕ → ℕ) : shift a' φ .pos = .pos := shift_of_not_mem a'_ne_pos

theorem continuous_shift_a' {φ : ℕ → ℕ} (hφ : Tendsto φ atTop atTop) :
    Continuous (shift a' φ) :=
  continuous_shift a'_injective isOpen_a' tendsto_a' isClosed_a' a'_ne hφ

/-! ### The tree -/

variable {B : Type} [Nonempty B]

/-- The root node. -/
abbrev root : Node B := .base (Classical.arbitrary B)

/-- The spare node, the child of the root over `xP i`. -/
abbrev wb (i : ℕ) : Node B := .child root 0 (pl i 1)

/-- The child of `w` over an ordinary point `q`. -/
def childAt (w : Node B) : Cork → Node B
  | .point k y => .child w k y
  | _ => w

omit [Nonempty B] in
theorem copy_eq {w : Node B} {q : Cork} (hq : IsPt q) : copy w q = .node (childAt w q) := by
  obtain ⟨k, y, rfl⟩ := hq; rfl

/-- `w` lies in the subtree of a child of the root over a point of `S`. -/
def InSub (S : Set Cork) : Node B → Prop
  | .base _ => False
  | .child w k y => (w = root ∧ (.point k y : Cork) ∈ S) ∨ InSub S w

/-- `v` lies in the subtree of a child of the root over a point of `S`. -/
def InSubV (S : Set Cork) : CorkscrewDispersionTree B → Prop
  | .apex => False
  | .node w => InSub S w

theorem inSub_copy {S : Set Cork} (hS : PortFree S) (w : Node B) (q : Cork) :
    InSubV S (copy w q) ↔ (q ≠ .pos ∧ InSub S w) ∨ (w = root ∧ q ∈ S) := by
  cases q with
  | neg =>
    constructor
    · intro h; exact Or.inl ⟨nofun, h⟩
    · rintro (⟨-, h⟩ | ⟨-, h⟩)
      · exact h
      · exact (hS.1 h).elim
  | pos =>
    constructor
    · intro h; exact h.elim
    · rintro (⟨h, -⟩ | ⟨-, h⟩)
      · exact (h rfl).elim
      · exact (hS.2 h).elim
  | point k y =>
    constructor
    · rintro (h | h)
      · exact Or.inr h
      · exact Or.inl ⟨nofun, h⟩
    · rintro (⟨-, h⟩ | h)
      · exact Or.inr h
      · exact Or.inl h

theorem inSub_copy_root {S : Set Cork} (hS : PortFree S) (q : Cork) :
    InSubV S (copy (root : Node B) q) ↔ q ∈ S := by
  rw [inSub_copy hS]
  constructor
  · rintro (⟨-, h⟩ | ⟨-, h⟩)
    · exact h.elim
    · exact h
  · intro h; exact Or.inr ⟨rfl, h⟩

theorem inSub_singleton_unique {x x' : Cork} {w : Node B}
    (h : InSub {x} w) (h' : InSub {x'} w) : x = x' := by
  induction w with
  | base b => exact h.elim
  | child w k y ih =>
    rcases h with ⟨hw, hx⟩ | h
    · rcases h' with ⟨-, hx'⟩ | h'
      · exact (mem_singleton_iff.1 hx).symm.trans (mem_singleton_iff.1 hx')
      · subst hw; exact h'.elim
    · rcases h' with ⟨hw, -⟩ | h'
      · subst hw; exact h.elim
      · exact ih h h'

theorem exists_of_inSub {S : Set Cork} {w : Node B} (h : InSub S w) :
    ∃ x ∈ S, InSub {x} w := by
  induction w with
  | base b => exact h.elim
  | child w k y ih =>
    rcases h with ⟨hw, hy⟩ | h
    · exact ⟨_, hy, Or.inl ⟨hw, rfl⟩⟩
    · obtain ⟨x, hx, hxw⟩ := ih h
      exact ⟨x, hx, Or.inr hxw⟩

section Topo

variable [TopologicalSpace B]

theorem isOpen_inSub {S : Set Cork} (hS : IsOpen S) (hPF : PortFree S) :
    IsOpen {v : CorkscrewDispersionTree B | InSubV S v} := by
  refine CorkscrewDispersionTree.isOpen_iff.2 ⟨?_, fun w ↦ ?_⟩
  · have : CorkscrewDispersionTree.base ⁻¹' {v : CorkscrewDispersionTree B | InSubV S v} = ∅ := by
      ext b; exact iff_of_false id id
    rw [this]; exact isOpen_empty
  · have : copy w ⁻¹' {v | InSubV S v} =
        {q | q ≠ .pos ∧ InSub S w} ∪ {q | w = root ∧ q ∈ S} := by
      ext q; exact inSub_copy hPF w q
    rw [this]
    refine IsOpen.union ?_ ?_
    · by_cases h : InSub S w
      · have : {q : Cork | q ≠ .pos ∧ InSub S w} = {.pos}ᶜ := by
          ext q; exact and_iff_left h
        rw [this]; exact isOpen_compl_singleton
      · have : {q : Cork | q ≠ .pos ∧ InSub S w} = ∅ := by
          ext q; exact iff_of_false (fun hq ↦ h hq.2) id
        rw [this]; exact isOpen_empty
    · by_cases h : w = root
      · have : {q | w = root ∧ q ∈ S} = S := by ext q; exact and_iff_right h
        rw [this]; exact hS
      · have : {q : Cork | w = root ∧ q ∈ S} = ∅ := by
          ext q; exact iff_of_false (fun hq ↦ h hq.1) id
        rw [this]; exact isOpen_empty

omit [Nonempty B] in
/-- A compact set of the tree meets the ordinary points of only finitely many corkscrews. -/
theorem finite_bodies {K : Set (CorkscrewDispersionTree B)} (hK : IsCompact K) :
    {w : Node B | ∃ k y, (.node (.child w k y) : CorkscrewDispersionTree B) ∈ K}.Finite := by
  classical
  set D := {w : Node B | ∃ k y, (.node (.child w k y) : CorkscrewDispersionTree B) ∈ K}
  choose! k y hy using fun w (hw : w ∈ D) ↦ hw
  set S := (fun w ↦ (.node (.child w (k w) (y w)) : CorkscrewDispersionTree B)) '' D
  have hcl : ∀ T ⊆ S, IsClosed T := by
    intro T hT
    refine CorkscrewDispersionTree.isClosed_iff.2 ⟨?_, fun w ↦ ?_⟩
    · have : CorkscrewDispersionTree.base ⁻¹' T = ∅ := by
        ext b
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        intro hb
        obtain ⟨w, -, hw⟩ := hT hb
        cases hw
      rw [this]; exact isClosed_empty
    · refine (((finite_singleton (.neg : Cork)).insert (.point (k w) (y w))).subset ?_).isClosed
      intro q hq
      cases q with
      | neg => exact Or.inr rfl
      | pos =>
        obtain ⟨w', -, hw'⟩ := hT hq
        cases hw'
      | point k' y' =>
        obtain ⟨w', -, hw'⟩ := hT hq
        simp only [copy, CorkscrewDispersionTree.node.injEq, Node.child.injEq] at hw'
        obtain ⟨rfl, rfl, rfl⟩ := hw'
        exact Or.inl rfl
  have hSK : S ⊆ K := by
    rintro _ ⟨w, hw, rfl⟩
    exact hy w hw
  have hS := finite_of_isCompact_of_forall_isClosed (hK.of_isClosed_subset (hcl S le_rfl) hSK) hcl
  refine hS.of_finite_image fun w _ w' _ h ↦ ?_
  simp only [CorkscrewDispersionTree.node.injEq, Node.child.injEq] at h
  exact h.1

omit [Nonempty B] in
/-- A map out of the tree is continuous when it is continuous on the seed and on every
corkscrew. -/
theorem continuous_of_forall {Y : Type*} [TopologicalSpace Y]
    {f : CorkscrewDispersionTree B → Y} (hb : Continuous (f ∘ CorkscrewDispersionTree.base))
    (hc : ∀ w, Continuous (f ∘ copy w)) : Continuous f :=
  continuous_def.2 fun _ hU ↦ ⟨hU.preimage hb, fun w ↦ hU.preimage (hc w)⟩

/-- The children of the root over a closed set of ordinary points form a closed set. -/
theorem isClosed_copy_root_image {C : Set Cork} (hC : IsClosed C) (hPF : PortFree C) :
    IsClosed (copy (root : Node B) '' C) := by
  have hpt : ∀ c ∈ C, IsPt c := fun c hc ↦ by
    cases c with
    | neg => exact (hPF.1 hc).elim
    | pos => exact (hPF.2 hc).elim
    | point k y => exact ⟨k, y, rfl⟩
  have key : ∀ (w : Node B) (q : Cork), copy w q ∈ copy root '' C ↔
      (q = .neg ∧ copy w q ∈ copy root '' C) ∨ (w = root ∧ q ∈ C) := by
    intro w q
    constructor
    · intro h
      cases q with
      | neg => exact Or.inl ⟨rfl, h⟩
      | pos =>
        obtain ⟨c, hc, hc'⟩ := h
        obtain ⟨k, y, rfl⟩ := hpt c hc
        cases hc'
      | point k y =>
        obtain ⟨c, hc, hc'⟩ := h
        obtain ⟨k', y', rfl⟩ := hpt c hc
        simp only [copy, CorkscrewDispersionTree.node.injEq, Node.child.injEq] at hc'
        obtain ⟨rfl, rfl, rfl⟩ := hc'
        exact Or.inr ⟨rfl, hc⟩
    · rintro (⟨-, h⟩ | ⟨rfl, h⟩)
      · exact h
      · exact ⟨q, h, rfl⟩
  refine CorkscrewDispersionTree.isClosed_iff.2 ⟨?_, fun w ↦ ?_⟩
  · have : CorkscrewDispersionTree.base ⁻¹' (copy (root : Node B) '' C) = ∅ := by
      ext b
      simp only [mem_preimage, mem_empty_iff_false, iff_false]
      rintro ⟨c, hc, h⟩
      obtain ⟨k, y, rfl⟩ := hpt c hc
      cases h
    rw [this]; exact isClosed_empty
  · by_cases hw : copy w .neg ∈ copy (root : Node B) '' C
    · have : copy w ⁻¹' (copy root '' C) = insert .neg {q | w = root ∧ q ∈ C} := by
        ext q
        rw [mem_preimage, key]
        constructor
        · rintro (⟨rfl, -⟩ | h)
          · exact Or.inl rfl
          · exact Or.inr h
        · rintro (rfl | h)
          · exact Or.inl ⟨rfl, hw⟩
          · exact Or.inr h
      rw [this, insert_eq]
      refine isClosed_singleton.union ?_
      by_cases h : w = root
      · have : {q | w = root ∧ q ∈ C} = C := by ext q; exact and_iff_right h
        rw [this]; exact hC
      · have : {q : Cork | w = root ∧ q ∈ C} = ∅ := by
          ext q; exact iff_of_false (fun hq ↦ h hq.1) id
        rw [this]; exact isClosed_empty
    · have : copy w ⁻¹' (copy root '' C) = {q | w = root ∧ q ∈ C} := by
        ext q
        rw [mem_preimage, key]
        constructor
        · rintro (⟨rfl, h⟩ | h)
          · exact (hw h).elim
          · exact h
        · exact Or.inr
      rw [this]
      by_cases h : w = root
      · have : {q | w = root ∧ q ∈ C} = C := by ext q; exact and_iff_right h
        rw [this]; exact hC
      · have : {q : Cork | w = root ∧ q ∈ C} = ∅ := by
          ext q; exact iff_of_false (fun hq ↦ h hq.1) id
        rw [this]; exact isClosed_empty

end Topo

/-! ### The chain homeomorphism -/

section Chain

theorem wb_ne_root (i : ℕ) : (wb i : Node B) ≠ root := nofun

theorem childAt_ne_root (w : Node B) {q : Cork} (hq : IsPt q) : childAt w q ≠ root := by
  obtain ⟨k, y, rfl⟩ := hq; nofun

variable (m i : ℕ)

open scoped Classical in
/-- Move the chain `… ↦ a'(1) ↦ a'(0)` of the corkscrew over the spare node into the root
corkscrew, `a'(0) ↦ a'(m) ↦ a'(m + 1) ↦ ⋯`, carrying subtrees along. -/
def F : Node B → Node B
  | .base b => .base b
  | .child w k y => if w = root then childAt root (shift a' (upφ m) (.point k y))
      else if w = wb i then
        (if (.point k y : Cork) = a' 0 then childAt root (a' m)
          else childAt (wb i) (shift a' (· - 1) (.point k y)))
      else .child (F w) k y

open scoped Classical in
/-- The inverse of `F`. -/
def G : Node B → Node B
  | .base b => .base b
  | .child w k y => if w = root then
        (if (.point k y : Cork) = a' m then childAt (wb i) (a' 0)
          else childAt root (shift a' (upInvφ m) (.point k y)))
      else if w = wb i then childAt (wb i) (shift a' (· + 1) (.point k y))
      else .child (G w) k y

variable {m i}

theorem F_eq_root {w : Node B} (h : F m i w = root) : w = root := by
  cases w with
  | base b => exact h
  | child w k y =>
    simp only [F] at h
    split_ifs at h
    · exact (childAt_ne_root _ (isPt_shift ⟨k, y, rfl⟩) h).elim
    · exact (childAt_ne_root _ (isPt_a' m) h).elim
    · exact (childAt_ne_root _ (isPt_shift ⟨k, y, rfl⟩) h).elim

theorem G_eq_root {w : Node B} (h : G m i w = root) : w = root := by
  cases w with
  | base b => exact h
  | child w k y =>
    simp only [G] at h
    split_ifs at h
    · exact (childAt_ne_root _ (isPt_a' 0) h).elim
    · exact (childAt_ne_root _ (isPt_shift ⟨k, y, rfl⟩) h).elim
    · exact (childAt_ne_root _ (isPt_shift ⟨k, y, rfl⟩) h).elim

theorem F_wb : F m i (wb i : Node B) = wb i := by
  have hx : ∀ j, (.point 0 (pl i 1) : Cork) ≠ a' j := xP_ne_a' i
  simp only [F, ↓reduceIte]
  rw [shift_of_not_mem hx]
  rfl

theorem G_wb : G m i (wb i : Node B) = wb i := by
  have hx : ∀ j, (.point 0 (pl i 1) : Cork) ≠ a' j := xP_ne_a' i
  simp only [G, ↓reduceIte]
  rw [ite_eq_right (hx m), shift_of_not_mem hx]
  rfl

theorem F_childAt_root {q : Cork} (hq : IsPt q) :
    F m i (childAt root q) = childAt (root : Node B) (shift a' (upφ m) q) := by
  obtain ⟨k, y, rfl⟩ := hq
  simp only [childAt, F, ↓reduceIte]

open scoped Classical in
theorem F_childAt_wb {q : Cork} (hq : IsPt q) :
    F m i (childAt (wb i) q) = if q = a' 0 then childAt (root : Node B) (a' m)
      else childAt (wb i) (shift a' (· - 1) q) := by
  obtain ⟨k, y, rfl⟩ := hq
  simp only [childAt, F, wb_ne_root, ↓reduceIte]

theorem F_childAt_other {w : Node B} (h1 : w ≠ root) (h3 : w ≠ wb i) {q : Cork}
    (hq : IsPt q) : F m i (childAt w q) = childAt (F m i w) q := by
  obtain ⟨k, y, rfl⟩ := hq
  simp only [childAt, F, h1, h3, ↓reduceIte]

open scoped Classical in
theorem G_childAt_root {q : Cork} (hq : IsPt q) :
    G m i (childAt root q) = if q = a' m then childAt (wb i : Node B) (a' 0)
      else childAt root (shift a' (upInvφ m) q) := by
  obtain ⟨k, y, rfl⟩ := hq
  simp only [childAt, G, ↓reduceIte]

theorem G_childAt_wb {q : Cork} (hq : IsPt q) :
    G m i (childAt (wb i) q) = childAt (wb i : Node B) (shift a' (· + 1) q) := by
  obtain ⟨k, y, rfl⟩ := hq
  simp only [childAt, G, wb_ne_root, ↓reduceIte]

theorem G_childAt_other {w : Node B} (h1 : w ≠ root) (h3 : w ≠ wb i) {q : Cork}
    (hq : IsPt q) : G m i (childAt w q) = childAt (G m i w) q := by
  obtain ⟨k, y, rfl⟩ := hq
  simp only [childAt, G, h1, h3, ↓reduceIte]

theorem F_G (v : Node B) : F m i (G m i v) = v := by
  induction v with
  | base b => rfl
  | child w k y ih =>
    have hq : IsPt (.point k y : Cork) := ⟨k, y, rfl⟩
    rw [show Node.child w k y = childAt w (.point k y) from rfl]
    by_cases h1 : w = root
    · subst h1
      rw [G_childAt_root hq]
      split_ifs with h2
      · rw [F_childAt_wb (isPt_a' 0), ite_eq_left rfl, h2]
      · rw [F_childAt_root (isPt_shift hq), shift_shift a'_injective,
          shift_eq_self a'_injective]
        intro j hj
        have : j ≠ m := fun h ↦ h2 (h ▸ hj)
        simp only [Function.comp, upφ, upInvφ]
        split_ifs <;> omega
    · by_cases h3 : w = wb i
      · subst h3
        have hne : shift a' (· + 1) (.point k y) ≠ a' 0 := by
          by_cases hp : ∃ j, (.point k y : Cork) = a' j
          · obtain ⟨j, hj⟩ := hp
            rw [hj, shift_apply a'_injective]
            exact fun h ↦ by have := a'_injective h; omega
          · push Not at hp
            rw [shift_of_not_mem hp]
            exact hp 0
        rw [G_childAt_wb hq, F_childAt_wb (isPt_shift hq), ite_eq_right hne,
          shift_shift a'_injective, shift_eq_self a'_injective]
        intro j _
        simp only [Function.comp_apply, add_tsub_cancel_right]
      · have hg1 : G m i w ≠ root := fun h ↦ h1 (G_eq_root h)
        have hg2 : G m i w ≠ wb i := fun h ↦ h3 (by rw [← ih, h, F_wb])
        rw [G_childAt_other h1 h3 hq, F_childAt_other hg1 hg2 hq, ih]

theorem G_F (v : Node B) : G m i (F m i v) = v := by
  induction v with
  | base b => rfl
  | child w k y ih =>
    have hq : IsPt (.point k y : Cork) := ⟨k, y, rfl⟩
    rw [show Node.child w k y = childAt w (.point k y) from rfl]
    by_cases h1 : w = root
    · subst h1
      have hne : shift a' (upφ m) (.point k y) ≠ a' m := by
        by_cases hp : ∃ j, (.point k y : Cork) = a' j
        · obtain ⟨j, hj⟩ := hp
          rw [hj, shift_apply a'_injective]
          intro h
          have := a'_injective h
          unfold upφ at this; split_ifs at this <;> omega
        · push Not at hp
          rw [shift_of_not_mem hp]
          exact hp m
      rw [F_childAt_root hq, G_childAt_root (isPt_shift hq), ite_eq_right hne,
        shift_shift a'_injective, shift_eq_self a'_injective]
      intro j _
      simp only [Function.comp, upφ, upInvφ]
      split_ifs <;> omega
    · by_cases h3 : w = wb i
      · subst h3
        rw [F_childAt_wb hq]
        split_ifs with h2
        · rw [G_childAt_root (isPt_a' m), ite_eq_left rfl, h2]
        · rw [G_childAt_wb (isPt_shift hq), shift_shift a'_injective,
            shift_eq_self a'_injective]
          intro j hj
          have : j ≠ 0 := fun h ↦ h2 (h ▸ hj)
          simp only [Function.comp]
          omega
      · have hg1 : F m i w ≠ root := fun h ↦ h1 (F_eq_root h)
        have hg2 : F m i w ≠ wb i := fun h ↦ h3 (by rw [← ih, h, G_wb])
        rw [F_childAt_other h1 h3 hq, G_childAt_other hg1 hg2 hq, ih]

variable (m i) in
/-- `F` on the vertices of the tree. -/
def Fv : CorkscrewDispersionTree B → CorkscrewDispersionTree B
  | .apex => .apex
  | .node w => .node (F m i w)

variable (m i) in
/-- `G` on the vertices of the tree. -/
def Gv : CorkscrewDispersionTree B → CorkscrewDispersionTree B
  | .apex => .apex
  | .node w => .node (G m i w)

theorem Fv_Gv (v : CorkscrewDispersionTree B) : Fv m i (Gv m i v) = v := by
  cases v with
  | apex => rfl
  | node w => exact congrArg _ (F_G w)

theorem Gv_Fv (v : CorkscrewDispersionTree B) : Gv m i (Fv m i v) = v := by
  cases v with
  | apex => rfl
  | node w => exact congrArg _ (G_F w)

theorem Fv_copy_root (q : Cork) :
    Fv m i (copy (root : Node B) q) = copy root (shift a' (upφ m) q) := by
  cases q with
  | neg => rw [shift_neg]; rfl
  | pos => rw [shift_pos]; rfl
  | point k y =>
    change CorkscrewDispersionTree.node (F m i (childAt root (.point k y))) = _
    rw [F_childAt_root ⟨k, y, rfl⟩, copy_eq (isPt_shift ⟨k, y, rfl⟩)]

open scoped Classical in
theorem Fv_copy_wb (q : Cork) :
    Fv m i (copy (wb i : Node B) q) =
      if q = a' 0 then copy root (a' m) else copy (wb i) (shift a' (· - 1) q) := by
  cases q with
  | neg =>
    rw [ite_eq_right (a'_ne_neg 0), shift_neg]
    exact congrArg _ F_wb
  | pos => rw [ite_eq_right (a'_ne_pos 0), shift_pos]; rfl
  | point k y =>
    change CorkscrewDispersionTree.node (F m i (childAt (wb i) (.point k y))) = _
    rw [F_childAt_wb ⟨k, y, rfl⟩]
    split_ifs
    · rw [copy_eq (isPt_a' m)]
    · rw [copy_eq (isPt_shift ⟨k, y, rfl⟩)]

theorem Fv_copy_other {w : Node B} (h1 : w ≠ root) (h3 : w ≠ wb i) (q : Cork) :
    Fv m i (copy w q) = copy (F m i w) q := by
  cases q with
  | neg => rfl
  | pos => rfl
  | point k y =>
    change CorkscrewDispersionTree.node (F m i (childAt w (.point k y))) = _
    rw [F_childAt_other h1 h3 ⟨k, y, rfl⟩]
    rfl

open scoped Classical in
theorem Gv_copy_root (q : Cork) :
    Gv m i (copy (root : Node B) q) =
      if q = a' m then copy (wb i) (a' 0) else copy root (shift a' (upInvφ m) q) := by
  cases q with
  | neg => rw [ite_eq_right (a'_ne_neg m), shift_neg]; rfl
  | pos => rw [ite_eq_right (a'_ne_pos m), shift_pos]; rfl
  | point k y =>
    change CorkscrewDispersionTree.node (G m i (childAt root (.point k y))) = _
    rw [G_childAt_root ⟨k, y, rfl⟩]
    split_ifs
    · rw [copy_eq (isPt_a' 0)]
    · rw [copy_eq (isPt_shift ⟨k, y, rfl⟩)]

theorem Gv_copy_wb (q : Cork) :
    Gv m i (copy (wb i : Node B) q) = copy (wb i) (shift a' (· + 1) q) := by
  cases q with
  | neg =>
    rw [shift_neg]
    exact congrArg _ G_wb
  | pos => rw [shift_pos]; rfl
  | point k y =>
    change CorkscrewDispersionTree.node (G m i (childAt (wb i) (.point k y))) = _
    rw [G_childAt_wb ⟨k, y, rfl⟩, copy_eq (isPt_shift ⟨k, y, rfl⟩)]

theorem Gv_copy_other {w : Node B} (h1 : w ≠ root) (h3 : w ≠ wb i) (q : Cork) :
    Gv m i (copy w q) = copy (G m i w) q := by
  cases q with
  | neg => rfl
  | pos => rfl
  | point k y =>
    change CorkscrewDispersionTree.node (G m i (childAt w (.point k y))) = _
    rw [G_childAt_other h1 h3 ⟨k, y, rfl⟩]
    rfl

theorem isClopen_a' (j : ℕ) : IsClopen {q : Cork | q = a' j} :=
  ⟨isClosed_singleton, isOpen_a' j⟩

section Topo

variable [TopologicalSpace B]

theorem continuous_Fv : Continuous (Fv m i : CorkscrewDispersionTree B → _) := by
  classical
  refine continuous_of_forall (by
    have : Fv m i ∘ CorkscrewDispersionTree.base = CorkscrewDispersionTree.base (B := B) :=
      funext fun _ ↦ rfl
    rw [this]; exact continuous_base) fun w ↦ ?_
  by_cases h1 : w = root
  · subst h1
    rw [show Fv m i ∘ copy root = copy root ∘ shift a' (upφ m) from funext Fv_copy_root]
    exact (continuous_copy _).comp (continuous_shift_a' (tendsto_upφ m))
  · by_cases h3 : w = wb i
    · subst h3
      have hfun := funext (Fv_copy_wb (m := m) (i := i) (B := B))
      change Continuous fun q ↦ Fv m i (copy (wb i) q)
      rw [hfun]
      refine Continuous.if (fun q hq ↦ ?_) continuous_const
        ((continuous_copy _).comp (continuous_shift_a' tendsto_pred))
      rw [(isClopen_a' 0).frontier_eq] at hq
      exact hq.elim
    · rw [show Fv m i ∘ copy w = copy (F m i w) from funext (Fv_copy_other h1 h3)]
      exact continuous_copy _

theorem continuous_Gv : Continuous (Gv m i : CorkscrewDispersionTree B → _) := by
  classical
  refine continuous_of_forall (by
    have : Gv m i ∘ CorkscrewDispersionTree.base = CorkscrewDispersionTree.base (B := B) :=
      funext fun _ ↦ rfl
    rw [this]; exact continuous_base) fun w ↦ ?_
  by_cases h1 : w = root
  · subst h1
    have hfun := funext (Gv_copy_root (m := m) (i := i) (B := B))
    change Continuous fun q ↦ Gv m i (copy root q)
    rw [hfun]
    refine Continuous.if (fun q hq ↦ ?_) continuous_const
      ((continuous_copy _).comp (continuous_shift_a' (tendsto_upInvφ m)))
    rw [(isClopen_a' m).frontier_eq] at hq
    exact hq.elim
  · by_cases h3 : w = wb i
    · subst h3
      rw [show Gv m i ∘ copy (wb i) = copy (wb i) ∘ shift a' (· + 1) from funext Gv_copy_wb]
      exact (continuous_copy _).comp (continuous_shift_a' tendsto_succ')
    · rw [show Gv m i ∘ copy w = copy (G m i w) from funext (Gv_copy_other h1 h3)]
      exact continuous_copy _

variable (m i) in
/-- The chain homeomorphism of the tree. -/
def chainHomeo : CorkscrewDispersionTree B ≃ₜ CorkscrewDispersionTree B where
  toFun := Fv m i
  invFun := Gv m i
  left_inv := Gv_Fv
  right_inv := Fv_Gv
  continuous_toFun := continuous_Fv
  continuous_invFun := continuous_Gv

end Topo

variable (m i) in
/-- The nodes moved by `F`. -/
def Mv : Node B → Prop
  | .base _ => False
  | .child w k y => (w = root ∧ ∃ j, m ≤ j ∧ (.point k y : Cork) = a' j) ∨
      (w = wb i ∧ ∃ j, (.point k y : Cork) = a' j) ∨ Mv w

theorem F_of_not_Mv {v : Node B} (hv : ¬ Mv m i v) : F m i v = v := by
  induction v with
  | base b => rfl
  | child w k y ih =>
    have hq : IsPt (.point k y : Cork) := ⟨k, y, rfl⟩
    simp only [Mv, not_or, not_and, not_exists] at hv
    obtain ⟨h1, h2, h3⟩ := hv
    rw [show Node.child w k y = childAt w (.point k y) from rfl]
    by_cases hw : w = root
    · subst hw
      rw [F_childAt_root hq, shift_eq_self a'_injective]
      intro j hj
      have : j < m := not_le.1 fun h ↦ h1 rfl j h hj
      simp only [upφ]; split_ifs <;> omega
    · by_cases hb : w = wb i
      · subst hb
        have hp : ∀ j, (.point k y : Cork) ≠ a' j := fun j h ↦ h2 rfl j h
        rw [F_childAt_wb hq, ite_eq_right (hp 0), shift_of_not_mem hp]
      · rw [F_childAt_other hw hb hq, ih h3]

theorem inSub_of_Mv {w : Node B} (h : Mv m i w) :
    InSub {q | (∃ j, m ≤ j ∧ q = a' j) ∨ q = xP i} w := by
  induction w with
  | base b => exact h.elim
  | child w k y ih =>
    rcases h with ⟨rfl, j, hj, hq⟩ | ⟨rfl, -⟩ | h
    · exact Or.inl ⟨rfl, Or.inl ⟨j, hj, hq⟩⟩
    · exact Or.inr (Or.inl ⟨rfl, Or.inr rfl⟩)
    · exact Or.inr (ih h)

end Chain

/-- Inversion is discontinuous for the compact-open topology on the homeomorphism group of the
Tychonoff corkscrew dispersion tree over any nonempty seed. -/
theorem not_compactOpenHomeoGroup (B : Type) [TopologicalSpace B] [Nonempty B] :
    ¬ CompactOpenHomeoGroup (CorkscrewDispersionTree B) := by
  classical
  set S₀ : Set Cork := insert aω (range a')
  have hS₀V : S₀ ⊆ V := by
    rintro y (rfl | ⟨j, rfl⟩)
    exacts [aω_mem_V, a'_mem_V j]
  have hS₀ : PortFree S₀ := portFree_V.mono hS₀V
  refine not_compactOpenHomeoGroup_of_inversion
    (tendsto_a'.isCompact_insert_range.image (continuous_copy (root : Node B)))
    (isOpen_inSub isOpen_V portFree_V) ?_ fun P hP hPK ↦ ?_
  · rintro _ ⟨y, hy, rfl⟩
    exact (inSub_copy_root portFree_V y).2 (hS₀V hy)
  set Bad : Set Cork := ⋃ p ∈ P, ⋃ w ∈ {w : Node B |
    ∃ k y, (.node (.child w k y) : CorkscrewDispersionTree B) ∈ p.1}, {q | InSub {q} w}
  have hBad : Bad.Finite := hP.biUnion fun p hp ↦ (finite_bodies (hPK p hp).1).biUnion
    fun w _ ↦ Subsingleton.finite fun _ hy _ hy' ↦ inSub_singleton_unique hy hy'
  obtain ⟨i, hi⟩ : ∃ i, xP i ∉ Bad := by
    by_contra! h
    exact infinite_range_of_injective (f := xP)
      (fun _ _ h ↦ (pl_injective (DoubleJones.Space.point.inj h).2).1)
      (hBad.subset (range_subset_iff.2 h))
  have hev : ∀ᶠ j in atTop, (∀ p ∈ P, copy (root : Node B) (a' j) ∈ p.1 →
      copy (root : Node B) (a' (j + 1)) ∈ p.2) ∧ a' j ∉ Bad := by
    refine Eventually.and ((eventually_all_finite hP).2 fun p hp ↦ ?_) ?_
    · obtain ⟨hK, hU, hKU⟩ := hPK p hp
      by_cases h₀ : copy (root : Node B) aω ∈ p.1
      · have : Tendsto (fun j ↦ copy (root : Node B) (a' (j + 1))) atTop
            (𝓝 (copy root aω)) :=
          ((continuous_copy _).tendsto _).comp (tendsto_a'.comp tendsto_succ')
        filter_upwards [this.eventually (hU.mem_nhds (hKU h₀))] with j hj _ using hj
      · have hC : IsClosed (copy (root : Node B) '' S₀) := isClosed_copy_root_image isClosed_a' hS₀
        obtain ⟨t, ht⟩ := (hK.inter_right hC).elim_finite_subcover
          (fun j ↦ {v : CorkscrewDispersionTree B | InSubV {a' j} v})
          (fun j ↦ isOpen_inSub (isOpen_a' j) (portFree_a' j)) (by
            rintro v ⟨hvK, y, hy, rfl⟩
            rcases hy with rfl | ⟨j, rfl⟩
            · exact absurd hvK h₀
            · exact mem_iUnion.2 ⟨j, (inSub_copy_root (portFree_a' j) _).2 rfl⟩)
        filter_upwards [eventually_gt_atTop (t.sup id)] with j hj hjK
        obtain ⟨j', hj't, hin⟩ := mem_iUnion₂.1 (ht ⟨hjK, a' j, Or.inr ⟨j, rfl⟩, rfl⟩)
        have := a'_injective ((inSub_copy_root (portFree_a' j') _).1 hin)
        subst this
        exact absurd (Finset.le_sup (f := id) hj't) (not_le.2 hj)
    · have := (hBad.preimage a'_injective.injOn).compl_mem_cofinite
      rwa [Nat.cofinite_eq_atTop] at this
  obtain ⟨m, hm⟩ := eventually_atTop.1 hev
  refine ⟨chainHomeo m i, fun p hp v hv ↦ ?_, fun hmaps ↦ ?_⟩
  · change Fv m i v ∈ p.2
    cases v with
    | apex => exact (hPK p hp).2.2 hv
    | node w =>
      by_cases hMv : Mv m i w
      · cases w with
        | base b => exact hMv.elim
        | child w k y =>
          rcases hMv with ⟨rfl, j, hj, hq⟩ | ⟨rfl, j, hq⟩ | hw
          · have hv' : copy (root : Node B) (a' j) ∈ p.1 := by rw [← hq]; exact hv
            change Fv m i (copy root (.point k y)) ∈ p.2
            rw [hq, Fv_copy_root, shift_apply a'_injective]
            have : upφ m j = j + 1 := by simp [upφ, hj]
            rw [this]
            exact (hm j hj).1 p hp hv'
          · exact (hi (mem_iUnion₂.2 ⟨p, hp, mem_iUnion₂.2
              ⟨wb i, ⟨k, y, hv⟩, Or.inl ⟨rfl, rfl⟩⟩⟩)).elim
          · obtain ⟨q, hq, hqw⟩ := exists_of_inSub (inSub_of_Mv hw)
            have hqB : q ∈ Bad := mem_iUnion₂.2 ⟨p, hp, mem_iUnion₂.2 ⟨w, ⟨k, y, hv⟩, hqw⟩⟩
            rcases hq with ⟨j, hj, rfl⟩ | rfl
            · exact ((hm j hj).2 hqB).elim
            · exact (hi hqB).elim
      · change CorkscrewDispersionTree.node (F m i w) ∈ p.2
        rw [F_of_not_Mv hMv]
        exact (hPK p hp).2.2 hv
  · have h := hmaps ⟨a' m, Or.inr ⟨m, rfl⟩, rfl⟩
    change InSubV V (Gv m i (copy root (a' m))) at h
    rw [Gv_copy_root, ite_eq_left rfl] at h
    rcases h with ⟨h, -⟩ | ⟨-, h⟩ | h
    · exact wb_ne_root i h
    · exact xP_not_mem_V i h
    · exact h.elim

end CDT

open CompactOpenQuestions

/-- **TBE-OP-5966.** Inversion is discontinuous on the homeomorphism group of the Tychonoff
corkscrew dispersion tree. -/
theorem op5966 : ¬ CompactOpenGroupCorkscrewDispersionTree :=
  CDT.not_compactOpenHomeoGroup _

/-- **TBE-OP-5967.** Inversion is discontinuous on the homeomorphism group of the Tychonoff
corkscrew dispersion tree over Rudin's Dowker space. -/
theorem op5967 : ¬ CompactOpenGroupCorkscrewDispersionTreeRudin :=
  CDT.not_compactOpenHomeoGroup _

/-- **TBE-OP-6012.** Inversion is discontinuous on the homeomorphism group of the ultrafilter
corkscrew tree over Rudin's Dowker space. -/
theorem op6012 : ¬ CompactOpenGroupUltrafilterCorkscrewTreeRudin :=
  UT.not_compactOpenHomeoGroup _

/-- **TBE-OP-6013.** Inversion is discontinuous on the homeomorphism group of the ultrafilter
corkscrew tree. -/
theorem op6013 : ¬ CompactOpenGroupUltrafilterCorkscrewTreeUnit :=
  UT.not_compactOpenHomeoGroup _

end TopologyByExample.OpenProblems.Solutions.CorkscrewTreeInversion
