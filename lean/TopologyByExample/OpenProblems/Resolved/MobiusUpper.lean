/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MobiusSystem
public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Resolved.Frames
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.Theorems.CoveringDimCountableSum
import Mathlib.Topology.Maps.OpenQuotient

/-!
# The one-dimensional total space

The set `X` of all points of the iterated function system has covering dimension at most one. For
every `J` the retraction of the double cover of the Möbius band on level `J` gives a continuous map
of `X` to a finite union of arcs, and the fibres of these maps are small.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Uniformity

namespace TopologyByExample.OpenProblems.Resolved.Mobius

/-- The set of all points of the system. -/
noncomputable def X : Set Z := range pt

/-- The constant sequence. -/
def one : ℕ → V := fun _ ↦ (1, 0)

/-- The point `b s` of the square. -/
noncomputable def bQ (s : ℝ) : Q := ⟨b s, by rw [mem_closedBall_zero_iff, norm_b]⟩

theorem continuous_bQ : Continuous bQ := continuous_b.subtype_mk _

/-- The approximation on level `J`. -/
noncomputable def g : ℕ → (ℕ → Letter) → Z
  | 0, k => (bQ (sC (k 0).1 (L fun i ↦ (tl 1 k i).1) +
      sg (k 0).2 * (hC (L fun i ↦ (tl 1 k i).1) / 4)), one)
  | J + 1, k => op (k 0) (g J (tl 1 k))

theorem continuous_g (J : ℕ) : Continuous (g J) := by
  induction J with
  | zero =>
    have h1 : Continuous fun k : ℕ → Letter ↦ (L fun i ↦ (tl 1 k i).1).val :=
      continuous_subtypeVal.comp (continuous_L (continuous_tl 1))
    have h2 : Continuous fun k : ℕ → Letter ↦ sg (k 0).2 :=
      (continuous_of_discreteTopology (f := sg)).comp (continuous_snd.comp (continuous_apply 0))
    have h3 : Continuous fun k : ℕ → Letter ↦ (((k 0).1 : Fin 16) : ℝ) :=
      (continuous_of_discreteTopology (f := fun a : Fin 16 ↦ (a : ℝ))).comp
        (continuous_fst.comp (continuous_apply 0))
    refine (continuous_bQ.comp ?_).prodMk continuous_const
    simp only [sC, hC]
    fun_prop
  | succ J ih => exact continuous_op.comp ((continuous_apply 0).prodMk (ih.comp (continuous_tl 1)))

/-- The first terms of a sequence, continued by a constant. -/
noncomputable def trunc (J : ℕ) (v : ℕ → V) : ℕ → V := fun n ↦ if n < J then v n else (1, 0)

theorem trunc_cons (J : ℕ) (v : V) (w : ℕ → V) :
    cons v (trunc J w) = trunc (J + 1) (cons v w) := by
  funext n
  cases n with
  | zero => simp [cons, trunc]
  | succ n => simp [cons, trunc]

/-- On the boundary of the square the approximation is a truncation. -/
theorem g_boundary (J : ℕ) : ∀ k : ℕ → Letter, ‖(pt k).1.val‖ = 1 →
    g J k = ((pt k).1, trunc J (pt k).2) := by
  have key (k : ℕ → Letter) (h : ‖(pt k).1.val‖ = 1) : hC (pt (tl 1 k)).1 = 0 := by
    rw [pt_eq k] at h
    have h1 := norm_Φ (k 0).1 (pt (tl 1 k)).1
    have h2 : ‖(Φ (k 0).1 (pt (tl 1 k)).1).val‖ = 1 := h
    linarith
  induction J with
  | zero =>
    intro k h
    have h1 := key k h
    refine Prod.ext (Subtype.ext ?_) (funext fun n ↦ by simp [g, one, trunc])
    rw [pt_eq k]
    change b (sC (k 0).1 (pt (tl 1 k)).1 + sg (k 0).2 * (hC (pt (tl 1 k)).1 / 4)) =
      (1 - hC (pt (tl 1 k)).1) • b (sC (k 0).1 (pt (tl 1 k)).1)
    rw [h1]
    simp
  | succ J ih =>
    intro k h
    have h1 := key k h
    have h2 : ‖(pt (tl 1 k)).1.val‖ = 1 := norm_eq_of_snd (by
      rw [show (pt (tl 1 k)).1.val.2 = -1 by rw [hC] at h1; linarith]
      simp)
    rw [g, ih _ h2, pt_eq k]
    exact Prod.ext rfl (trunc_cons J _ _)

theorem g_eq (J : ℕ) : ∀ k k' : ℕ → Letter, pt k = pt k' → g J k = g J k' := by
  have key (k k' : ℕ → Letter) (h : pt k = pt k') := by
    rw [pt_eq k, pt_eq k'] at h
    have h1 : Φ (k 0).1 (pt (tl 1 k)).1 = Φ (k' 0).1 (pt (tl 1 k')).1 := congrArg Prod.fst h
    have h2 : sg (k 0).2 • U (k 0).1 (pt (tl 1 k)).1 = sg (k' 0).2 • U (k' 0).1 (pt (tl 1 k')).1 :=
      congrFun (congrArg Prod.snd h) 0
    have h3 : (pt (tl 1 k)).2 = (pt (tl 1 k')).2 :=
      funext fun n ↦ congrFun (congrArg Prod.snd h) (n + 1)
    exact And.intro h1 (And.intro h2 h3)
  induction J with
  | zero =>
    intro k k' h
    obtain ⟨h1, h2, h3⟩ := key k k' h
    exact Prod.ext (Subtype.ext (cell h2 h1).1) rfl
  | succ J ih =>
    intro k k' h
    obtain ⟨h1, h2, h3⟩ := key k k' h
    rcases (cell h2 h1).2 with ⟨h4, h5, h6⟩ | ⟨h4, h5⟩
    · rw [g, g, ih _ _ (Prod.ext h6 h3), Prod.ext h4 h5]
    · rw [g, g, g_boundary J _ h4, g_boundary J _ h5, h3]
      exact Prod.ext h1 (congrArg (cons · _) h2)

/-- The first `J` letters. -/
def pre : ℕ → (ℕ → Letter) → List Letter
  | 0, _ => []
  | J + 1, k => k 0 :: pre J (tl 1 k)

theorem length_pre (J : ℕ) (k : ℕ → Letter) : (pre J k).length = J := by
  induction J generalizing k with
  | zero => rfl
  | succ J ih => rw [pre, List.length_cons, ih]

theorem opl_pre (J : ℕ) (k : ℕ → Letter) : ∃ s, pt k = opl (pre J k) (pt (tl J k)) ∧
    g J k = opl (pre J k) (bQ s, one) := by
  induction J generalizing k with
  | zero => exact ⟨_, rfl, rfl⟩
  | succ J ih =>
    obtain ⟨s, h1, h2⟩ := ih (tl 1 k)
    refine ⟨s, ?_, ?_⟩
    · rw [tl_tl] at h1
      rw [pt_eq k, h1]
      rfl
    · rw [g, h2]
      rfl

theorem act_true (z : Z) : act (fun _ ↦ true) z = z :=
  Prod.ext rfl (funext fun n ↦ by simp [act, sg])

theorem g_small {E : Set (Z × Z)} (hE : E ∈ 𝓤 Z) : ∃ J, ∀ k, (pt k, g J k) ∈ E := by
  obtain ⟨J, hJ⟩ := exists_small hE
  refine ⟨J, fun k ↦ ?_⟩
  obtain ⟨s, h1, h2⟩ := opl_pre J k
  have h3 := hJ (pre J k) (length_pre J k).ge (fun _ ↦ true) (pt (tl J k)) (bQ s, one)
  rwa [act_true, act_true, ← h1, ← h2] at h3

/-- The arcs. -/
noncomputable def arc (p : List Letter × Fin 4) (t : unitInterval) : Z :=
  opl p.1 (bQ (((p.2 : ℕ) + (t : ℝ)) / 4), one)

theorem isClosedEmbedding_arc (p : List Letter × Fin 4) : IsClosedEmbedding (arc p) := by
  refine Continuous.isClosedEmbedding ?_ fun t t' h ↦ ?_
  · refine (continuous_opl p.1).comp ((continuous_bQ.comp ?_).prodMk continuous_const)
    fun_prop
  · have h1 : b (((p.2 : ℕ) + (t : ℝ)) / 4) = b (((p.2 : ℕ) + (t' : ℝ)) / 4) :=
      congrArg (fun z : Z ↦ z.1.val) (opl_injective p.1 h)
    obtain ⟨n, hn⟩ := exists_int h1
    have h2 := t.property.1
    have h3 := t.property.2
    have h4 := t'.property.1
    have h5 := t'.property.2
    have h6 : (-1 : ℝ) < n := by linarith
    have h7 : (n : ℝ) < 1 := by linarith
    have h8 : -1 < n := by exact_mod_cast h6
    have h9 : n < 1 := by exact_mod_cast h7
    obtain rfl : n = 0 := by lia
    refine Subtype.ext ?_
    push_cast at hn
    linarith

theorem exists_quarter (s : ℝ) : ∃ (i : Fin 4) (t : unitInterval),
    b s = b (((i : ℕ) + (t : ℝ)) / 4) := by
  obtain ⟨t, h0, h1, n, rfl⟩ := exists_reduce s
  rw [b_add_int]
  have h2 : ⌊4 * t⌋₊ < 4 := (Nat.floor_lt (by linarith)).2 (by push_cast; linarith)
  have h3 := Nat.floor_le (show 0 ≤ 4 * t by linarith)
  have h4 := Nat.lt_floor_add_one (4 * t)
  refine ⟨⟨⌊4 * t⌋₊, h2⟩, ⟨4 * t - ⌊4 * t⌋₊, by linarith, by linarith⟩, congrArg b ?_⟩
  change t = ((⌊4 * t⌋₊ : ℝ) + (4 * t - ⌊4 * t⌋₊)) / 4
  ring

theorem range_g_subset (J : ℕ) : range (g J) ⊆ ⋃ p, range (arc p) := by
  rintro _ ⟨k, rfl⟩
  obtain ⟨s, -, h⟩ := opl_pre J k
  obtain ⟨i, t, h1⟩ := exists_quarter s
  refine mem_iUnion.2 ⟨(pre J k, i), t, ?_⟩
  rw [h, arc]
  exact congrArg (fun q ↦ opl (pre J k) (q, one)) (Subtype.ext h1.symm)

theorem isCompact_X : IsCompact X := isCompact_range continuous_pt

theorem coveringDimLe_range_g (J : ℕ) : CoveringDimLe 1 (range (g J)) := by
  refine DimBasic.coveringDimLe_iff.2 (Frames.coveringDimLe_of_subset_iUnion
    (isCompact_range (continuous_g J)).isClosed (fun p ↦ range (arc p))
    (fun p ↦ (isClosedEmbedding_arc p).isClosed_range) (range_g_subset J) fun p ↦ ?_)
  exact PolishSpaces.coveringDimLe_range (isClosedEmbedding_arc p).isEmbedding
    (Frames.coveringDimLe_one_of_small Frames.small_interval)

/-- The space of points of the system has covering dimension at most one. -/
theorem coveringDimLe_X : CoveringDimLe 1 X := by
  intro m O hO hcov
  have hXc : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_X
  obtain ⟨E, hE, hEO⟩ := lebesgue_number_lemma (isCompact_univ (X := X)) hO hcov.ge
  rw [uniformity_subtype] at hE
  obtain ⟨E', hE', hEE'⟩ := hE
  obtain ⟨D, hD, hDs, hDE⟩ := comp_symm_mem_uniformity_sets hE'
  obtain ⟨J, hJ⟩ := g_small hD
  let π : (ℕ → Letter) → X := rangeFactorization pt
  have hπ : Continuous π := continuous_pt.subtype_mk _
  have hπq : IsQuotientMap π := hπ.isClosedMap.isQuotientMap hπ rangeFactorization_surjective
  choose κ hκ using (rangeFactorization_surjective : Surjective π)
  let F : X → range (g J) := fun x ↦ ⟨g J (κ x), κ x, rfl⟩
  have hF (k : ℕ → Letter) : F (π k) = ⟨g J k, k, rfl⟩ :=
    Subtype.ext (g_eq J _ _ (congrArg Subtype.val (hκ (π k))))
  have hFc : Continuous F := by
    rw [hπq.continuous_iff, show F ∘ π = fun k ↦ (⟨g J k, k, rfl⟩ : range (g J)) from funext hF]
    exact (continuous_g J).subtype_mk _
  have hsmall (x y : X) (hxy : F x = F y) : (x, y) ∈ E := by
    refine hEE' (hDE ?_)
    have h1 := hJ (κ x)
    have h2 := hJ (κ y)
    have h3 : g J (κ x) = g J (κ y) := congrArg Subtype.val hxy
    have h4 (x : X) : pt (κ x) = x := congrArg Subtype.val (hκ x)
    rw [h4] at h1 h2
    exact SetRel.prodMk_mem_comp h1 (hDs.symm _ _ (h3 ▸ h2))
  let W (i : Fin m) : Set (range (g J)) := (F '' (O i)ᶜ)ᶜ
  have hW (i : Fin m) : IsOpen (W i) := (hFc.isClosedMap _ (hO i).isClosed_compl).isOpen_compl
  have hWO (i : Fin m) : F ⁻¹' W i ⊆ O i := fun x hx ↦ of_not_not fun h ↦ hx ⟨x, h, rfl⟩
  have hWc : ⋃ i, W i = univ := by
    refine eq_univ_of_forall ?_
    rintro ⟨_, k, rfl⟩
    obtain ⟨i, hi⟩ := hEO (π k) (mem_univ _)
    refine mem_iUnion.2 ⟨i, ?_⟩
    rintro ⟨y, hy, h1⟩
    exact hy (hi (hsmall _ _ (h1.trans (hF k).symm)))
  obtain ⟨n, P, hP, hPc, hPo⟩ := coveringDimLe_range_g J m W hW hWc
  refine ⟨n, fun j ↦ F ⁻¹' P j, fun j ↦ ⟨(hP j).1.preimage hFc, ?_⟩, ?_, fun x ↦ hPo (F x)⟩
  · obtain ⟨i, hi⟩ := (hP j).2
    exact ⟨i, (preimage_mono hi).trans (hWO i)⟩
  · rw [← preimage_iUnion, hPc, preimage_univ]

end TopologyByExample.OpenProblems.Resolved.Mobius
