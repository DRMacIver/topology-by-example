/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosures
public import TopologyByExample.Theorems.FiniteDimensionalFilterLimits
public import TopologyByExample.Theorems.PfaPseudoradial
import all TopologyByExample.Theorems.PfaPseudoradial

/-!
# Refinement of closed sets in finite dimension

Under PFA and countable spread, the closures of countably many members of
an open family cover its union. This gives an alternative obstruction to
separation, allowing one to force simultaneous convergence to a sequence
of minimal points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

universe u v

namespace TopologyByExample.RelativeSpread

open PfaPseudoradial

variable {X : Type u} [TopologicalSpace X]

/-- Relative separation persisting below every refinement would give an
open union not covered by the closures of any countable subfamily. -/
theorem spread_obstruction [CountableSpread X] (hp : SetTheory.PFA)
    {K : Type u} [TopologicalSpace K] {g : K → X} (hg : Continuous g)
    (C : Conditions.{u, v} g) {p : C.P} {A : Set X} (hs : C.Separated A p) : False := by
  obtain ⟨f, hf⟩ := exists_stages hg C (fun _ ↦ ∅) hs
  choose W V hW hw hV hv hd using fun i ↦ (hf i).sep
  let U (i : Idx) := (Subtype.val : A → X) ⁻¹' W i
  have : CountableSpread A := countableSpread_of_embedding IsEmbedding.subtypeVal
  obtain ⟨D, hc, hD⟩ := NoS.pfa_closures hp U fun i ↦ (hW i).preimage continuous_subtypeVal
  obtain ⟨b, hb⟩ := exists_gt_of_countable hc
  let x : A := ⟨g (f b).2, (hf b).mem_piece⟩
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (hD (mem_iUnion.mpr ⟨b, show x ∈ U b from hw b⟩))
  have hx : x ∈ Subtype.val ⁻¹' V i := hv i _ ((hf b).mem_prev i (hb i hi))
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp he _ ((hV i).preimage continuous_subtypeVal) hx
  exact hd i y.val y.property hy' hy

variable [LindelofSpace X] (C : Conditions.{u, v} (id : X → X))
  (hsmall : CountableSpread X ∨ CountablyTightSpace X ∧ (𝔠 : Cardinal.{0}) = ℵ_ 2)

include hsmall
/-- After refining, neighbourhoods of any one point can be added to a filter
clustering on the closed set while preserving this property. -/
theorem refine_cluster (hp : SetTheory.PFA) {p : C.P} {F : Filter X}
    (hF : ∀ a ∈ C.st p, ClusterPt a F) :
    ∃ q ≤ p, ∀ a ∈ C.st q, ∀ b ∈ C.st q, ClusterPt b (𝓝 a ⊓ F) := by
  by_contra! hn
  have hsep : C.Separated {x | ClusterPt x F} p := by
    intro q hq
    obtain ⟨a, ha, b, hb, h⟩ := hn q hq
    rw [clusterPt_iff_nonempty] at h
    push Not at h
    obtain ⟨U, hu, T, ht, hdis⟩ := h
    obtain ⟨V, hv, S, hs, rfl⟩ := mem_inf_iff.mp ht
    obtain ⟨W, hw, hwo, haw⟩ := mem_nhds_iff.mp hv
    obtain ⟨Z, hz, hzo, hbz⟩ := mem_nhds_iff.mp hu
    refine ⟨a, ha, b, hb, hF a (C.anti hq ha), hF b (C.anti hq hb), W, Z,
      hwo, haw, hzo, hbz, ?_⟩
    intro x hx hxw hxz
    obtain ⟨y, ⟨hyw, hyz⟩, hys⟩ := clusterPt_iff_nonempty.mp hx
      ((hwo.inter hzo).mem_nhds ⟨hxw, hxz⟩) hs
    exact (show (U ∩ (V ∩ S)).Nonempty from ⟨y, hz hyz, hw hyw, hys⟩).ne_empty hdis
  rcases hsmall with h | ⟨h, hc⟩
  · exact spread_obstruction hp continuous_id C hsep
  exact C.false_of_separated hp hc continuous_id hsep

variable (hmin : ∀ p : C.P, ∃ x ∈ C.st p,
  ∀ y ∈ closure ({x} : Set X), x ∈ closure ({y} : Set X))

include hmin
/-- A descending construction forces convergence at one new label at each step. -/
theorem simultaneous_limits (hpfa : SetTheory.PFA) [Nonempty C.P] :
    ∃ F : Filter X, F.NeBot ∧ ∃ x : ℕ → X, (∀ i, F ≤ 𝓝 (x i)) ∧
      (∀ i, ∀ y ∈ closure ({x i} : Set X), x i ∈ closure ({y} : Set X)) ∧
      ∀ i, ∃ U, IsOpen U ∧ x i ∈ U ∧ ∀ j > i, x j ∉ U := by
  let S := {t : C.P × Filter X // ∀ a ∈ C.st t.1, ClusterPt a t.2}
  let s₀ : S := ⟨(Classical.arbitrary C.P, ⊤), fun _ _ ↦ ClusterPt.of_nhds_le le_top⟩
  have step (s : S) : ∃ (t : S) (x : X) (U : Set X), t.val.1 ≤ s.val.1 ∧
      t.val.2 ≤ s.val.2 ∧ t.val.2 ≤ 𝓝 x ∧ IsOpen U ∧ x ∈ U ∧
      (∀ b ∈ C.st t.val.1, b ∉ U) ∧ x ∈ C.st s.val.1 ∧
      ∀ y ∈ closure ({x} : Set X), x ∈ closure ({y} : Set X) := by
    obtain ⟨q, hq, h⟩ := refine_cluster C hsmall hpfa s.property
    obtain ⟨a, ha, hma⟩ := hmin q
    obtain ⟨U, hu, hau, r, hr, hrU⟩ := C.escape q a ha
    refine ⟨⟨(r, 𝓝 a ⊓ s.val.2), ?_⟩, a, U, hr.trans hq, inf_le_right,
      inf_le_left, hu, hau, hrU, C.anti hq ha, hma⟩
    exact fun b hb ↦ h a ha b (C.anti hr hb)
  choose next x U hle hsub hx hopen hmem hout hin hmi using step
  let s (n : ℕ) : S := Nat.rec s₀ (fun _ r ↦ next r) n
  have hp : Antitone fun n ↦ (s n).val.1 := antitone_nat_of_succ_le fun n ↦ hle _
  have hf : Antitone fun n ↦ (s n).val.2 := antitone_nat_of_succ_le fun n ↦ hsub _
  refine ⟨⨅ n, (s n).val.2, iInf_neBot_of_directed' hf.directed_ge ?_, x ∘ s,
    fun n ↦ (iInf_le (fun i ↦ (s i).val.2) (n + 1)).trans (hx _),
    fun n ↦ hmi (s n), ?_⟩
  · intro n
    obtain ⟨a, ha⟩ := C.nonempty (s n).val.1
    exact ((s n).property a ha).neBot.mono inf_le_right
  · intro n
    exact ⟨U (s n), hopen _, hmem _, fun j hj ↦
      hout (s n) _ (C.anti (hp (Nat.succ_le_of_lt hj)) (hin (s j)))⟩

/-- In finite dimension no such nonempty system exists. -/
theorem impossible [FiniteDimensionalSpace X] [Nonempty C.P] (hp : SetTheory.PFA) : False := by
  obtain ⟨F, hF, x, hx, hmin, hsep⟩ := simultaneous_limits C hsmall hmin hp
  let A (i : ℕ) := closure ({x i} : Set X)
  have hdis {i j : ℕ} (hij : i < j) : Disjoint (A i) (A j) := by
    obtain ⟨U, hu, hi, hj⟩ := hsep i
    refine disjoint_left.mpr fun y hiy hjy ↦ hj j hij ?_
    exact (specializes_iff_mem_closure.mpr hjy).mem_open hu
      ((specializes_iff_mem_closure.mpr (hmin i y hiy)).mem_open hu hi)
  have hd {i j : ℕ} (hij : i ≠ j) : Disjoint (A i) (A j) :=
    (lt_or_gt_of_ne hij).elim hdis fun h ↦ (hdis h).symm
  have hinj : Function.Injective A := fun i j h ↦ by
    by_contra hne
    exact disjoint_left.mp (hd hne) (show x i ∈ A i from subset_closure rfl)
      (show x i ∈ A j from h ▸ (show x i ∈ A i from subset_closure rfl))
  apply (infinite_range_of_injective hinj)
  apply TailDimension.disjoint_finite (F := F)
  · rintro _ ⟨i, rfl⟩
    exact ⟨x i, hx i, rfl⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact hd fun h ↦ hij (congrArg A h)

end TopologyByExample.RelativeSpread
