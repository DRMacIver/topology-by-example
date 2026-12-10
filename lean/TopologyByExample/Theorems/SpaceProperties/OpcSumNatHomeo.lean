/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# TBE-OP-4940: compact-open inversion can fail on a disjoint sum

We prove `disproved : ¬ TransferSumCompactOpenHomeoGroup`. Let `L` be a convergent sequence with
its limit (`OnePoint ℕ`) and `R` a countably infinite discrete space; both homeomorphism groups
are topological groups in the compact-open topology. On `L ⊕ R` the homeomorphisms `shift n`
fix every point of index below `n` and the limit, shift the tail of `L` one step forward, send
the `n`-th point of `R` to the `n`-th point of `L` and shift the tail of `R` one step back. They
converge to the identity in the compact-open topology, but every inverse sends a point of the
compact open set `L` out of `L`, so inversion is not continuous.

The construction and proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.SpaceProperties.OpcSumNatHomeo

open Set Filter Topology
open scoped _root_.OnePoint
open HomeoGroups

private abbrev Space := OnePoint ℕ ⊕ ℕ

private def left (j : ℕ) : Space := Sum.inl (j : OnePoint ℕ)

private def right (j : ℕ) : Space := Sum.inr j

private def limitPoint : Space := Sum.inl ∞

private theorem tendsto_left : Tendsto left atTop (𝓝 limitPoint) := by
  apply (continuous_inl.tendsto (∞ : OnePoint ℕ)).comp
  simpa only [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] using
    (OnePoint.tendsto_coe_infty (X := ℕ))

private def join (a b : ℕ → Space) : Space → Space :=
  Sum.elim (fun p ↦ p.elim limitPoint a) b

private theorem continuous_join {a b : ℕ → Space} (ha : Tendsto a atTop (𝓝 limitPoint)) :
    Continuous (join a b) :=
  (OnePoint.continuous_iff_from_nat _ |>.2 ha).sumElim continuous_of_discreteTopology

private def grow (a : ℕ → Space) (n j : ℕ) : Space :=
  if j < n then a j else a (j + 1)

private def shrink (a b : ℕ → Space) (n j : ℕ) : Space :=
  if j < n then a j else if j = n then b n else a (j - 1)

private def forward (n : ℕ) := join (grow left n) (shrink right left n)

private def backward (n : ℕ) := join (shrink left right n) (grow right n)

private theorem inverse_left (n : ℕ) : Function.LeftInverse (backward n) (forward n) := by
  rintro (p | j)
  · induction p using OnePoint.rec with
    | infty => rfl
    | coe j =>
      change backward n (grow left n j) = left j
      by_cases hj : j < n
      · simp [grow, hj, backward, join, left, shrink]
      · have hgt : n < j + 1 := by omega
        simp [grow, hj, backward, join, left, shrink, hgt.ne', hgt.not_gt]
  · change backward n (shrink right left n j) = right j
    rcases lt_trichotomy j n with hj | rfl | hj
    · simp [shrink, hj, backward, join, right, grow]
    · simp [shrink, backward, join, left]
    · have he : j - 1 + 1 = j := by omega
      have hge : ¬ j - 1 < n := by omega
      simp [shrink, hj.not_gt, hj.ne', backward, join, right, grow, hge, he]

private theorem inverse_right (n : ℕ) : Function.RightInverse (backward n) (forward n) := by
  rintro (p | j)
  · induction p using OnePoint.rec with
    | infty => rfl
    | coe j =>
      change forward n (shrink left right n j) = left j
      rcases lt_trichotomy j n with hj | rfl | hj
      · simp [shrink, hj, forward, join, left, grow]
      · simp [shrink, forward, join, right]
      · have he : j - 1 + 1 = j := by omega
        have hge : ¬ j - 1 < n := by omega
        simp [shrink, hj.not_gt, hj.ne', forward, join, left, grow, hge, he]
  · change forward n (grow right n j) = right j
    by_cases hj : j < n
    · simp [grow, hj, forward, join, right, shrink]
    · have hgt : n < j + 1 := by omega
      simp [grow, hj, forward, join, right, shrink, hgt.ne', hgt.not_gt]

private def shift (n : ℕ) : Space ≃ₜ Space where
  toFun := forward n
  invFun := backward n
  left_inv := inverse_left n
  right_inv := inverse_right n
  continuous_toFun := by
    apply continuous_join
    apply (tendsto_left.comp (tendsto_add_atTop_nat 1)).congr'
    filter_upwards [eventually_ge_atTop n] with j hj
    simp [grow, hj.not_gt]
  continuous_invFun := by
    apply continuous_join
    apply (tendsto_left.comp (tendsto_sub_atTop_nat 1)).congr'
    filter_upwards [eventually_gt_atTop n] with j hj
    simp [shrink, hj.not_gt, hj.ne']

private theorem tendsToIdentity :
    let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
    Tendsto shift atTop (𝓝 (Homeomorph.refl Space)) := by
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  have hi : IsInducing (Homeomorph.toContinuousMap : (Space ≃ₜ Space) → C(Space, Space)) := ⟨rfl⟩
  apply hi.tendsto_nhds_iff.mpr
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hU hid
  have hKU : K ⊆ U := hid
  have hright : (right ⁻¹' K).Finite :=
    (Topology.IsClosedEmbedding.inr.isCompact_preimage hK).finite_of_discrete
  obtain ⟨b, hb⟩ := hright.bddAbove
  have hleft : ∀ᶠ j in atTop, left j ∈ K → left (j + 1) ∈ U := by
    by_cases hlim : limitPoint ∈ K
    · exact ((tendsto_left.comp (tendsto_add_atTop_nat 1)).eventually
        (hU.mem_nhds (hKU hlim))).mono fun _ hj _ ↦ hj
    · exact (tendsto_left.eventually (hK.isClosed.isOpen_compl.mem_nhds hlim)).mono
        fun _ hj h ↦ (hj h).elim
  obtain ⟨a, ha⟩ := eventually_atTop.1 hleft
  filter_upwards [eventually_ge_atTop a, eventually_gt_atTop b] with n han hbn
  intro z hz
  rcases z with p | j
  · induction p using OnePoint.rec with
    | infty => exact hKU hz
    | coe j =>
      change grow left n j ∈ U
      unfold grow
      split_ifs with hj
      · exact hKU hz
      · exact ha j (han.trans (le_of_not_gt hj)) hz
  · have hj : j < n := (hb (show j ∈ right ⁻¹' K from hz)).trans_lt hbn
    change shrink right left n j ∈ U
    simpa [shrink, hj, right] using hKU hz

private theorem inversion_fails : ¬ CompactOpenHomeoGroup Space := by
  intro h
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  let K := range (Sum.inl : OnePoint ℕ → Space)
  have hK : IsCompact K := isCompact_range continuous_inl
  have hU : IsOpen K := isOpen_range_inl
  have ht := (h.continuous_symm.tendsto (Homeomorph.refl Space)).comp tendsToIdentity
  have hi : IsInducing (Homeomorph.toContinuousMap : (Space ≃ₜ Space) → C(Space, Space)) := ⟨rfl⟩
  have ht' := hi.tendsto_nhds_iff.mp ht
  have hev := ContinuousMap.tendsto_nhds_compactOpen.mp ht' K hK K hU (fun _ hx ↦ hx)
  obtain ⟨n, hn⟩ := hev.exists
  have hy := hn (show left n ∈ K from mem_range_self (n : OnePoint ℕ))
  change shrink left right n n ∈ K at hy
  simp [shrink, right, K] at hy

/-- The homeomorphism group of `OnePoint ℕ ⊕ ℕ` is not a topological group in the compact-open
topology. -/
public theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ) :=
  inversion_fails

private theorem not_isOpen_singleton_limitPoint : ¬ IsOpen ({limitPoint} : Set Space) := by
  intro ho
  obtain ⟨k, hk⟩ := (tendsto_left.eventually (ho.mem_nhds rfl)).exists
  exact OnePoint.coe_ne_infty k (Sum.inl.inj hk)

private theorem isOpen_singleton_of_ne_limitPoint {x : Space} (hx : x ≠ limitPoint) :
    IsOpen ({x} : Set Space) := by
  cases x with
  | inr n =>
    simpa [Set.image_singleton] using isOpenMap_inr _ (isOpen_discrete ({n} : Set ℕ))
  | inl y =>
    cases y with
    | infty => exact (hx rfl).elim
    | coe n =>
      have h1 : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
        (OnePoint.isOpen_iff_of_notMem (by simp)).mpr (isOpen_discrete _)
      simpa [Set.image_singleton] using isOpenMap_inl _ h1

private theorem homeo_fixes_limitPoint (e : Space ≃ₜ Space) : e limitPoint = limitPoint := by
  by_contra hne
  apply not_isOpen_singleton_limitPoint
  have hpre : e ⁻¹' {e limitPoint} = {limitPoint} := by
    ext z; simp [e.injective.eq_iff]
  rw [← hpre]
  exact (isOpen_singleton_of_ne_limitPoint hne).preimage e.continuous

private noncomputable def swapIsolated (p q : Space) (hp : p ≠ limitPoint) (hq : q ≠ limitPoint) :
    Space ≃ₜ Space := by
  classical
  let e : Space ≃ Space := Equiv.swap p q
  have hcont : Continuous e := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : x = limitPoint
    · subst hx
      rw [ContinuousAt]
      have hfix : e limitPoint = limitPoint := Equiv.swap_apply_of_ne_of_ne hp.symm hq.symm
      rw [hfix]
      refine tendsto_nhds.mpr fun U hU hlim ↦ ?_
      have hcl : IsClosed ({p, q} : Set Space) :=
        (isClosed_singleton (x := p)).union (isClosed_singleton (x := q))
      have hmem : ({p, q}ᶜ : Set Space) ∈ 𝓝 limitPoint :=
        hcl.isOpen_compl.mem_nhds (by simp [hp.symm, hq.symm])
      filter_upwards [hU.mem_nhds hlim, hmem] with y hyU hyne
      simp only [Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at hyne
      simpa [e, Equiv.swap_apply_of_ne_of_ne hyne.1 hyne.2] using hyU
    · exact tendsto_nhds.mpr fun U _ hU ↦
        Filter.mem_of_superset ((isOpen_singleton_of_ne_limitPoint hx).mem_nhds rfl)
          (by rintro _ rfl; exact hU)
  exact ⟨e, hcont, by simpa [e, Equiv.symm_swap] using hcont⟩

/-- `OnePoint ℕ ⊕ ℕ` has only two homeomorphism orbits: `{limitPoint}` and the isolated points. -/
public theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) := by
  refine ⟨Finite.of_surjective
    (fun b : Bool ↦ if b then Quotient.mk (homeoOrbitSetoid Space) (right 0)
      else Quotient.mk (homeoOrbitSetoid Space) limitPoint) ?_⟩
  intro q
  refine Quotient.inductionOn q fun x ↦ ?_
  by_cases hx : x = limitPoint
  · exact ⟨false, by subst hx; rfl⟩
  · refine ⟨true, Quotient.sound ⟨swapIsolated (right 0) x (by simp [right, limitPoint]) hx, ?_⟩⟩
    simp [swapIsolated]

/-- Every homeomorphism of `OnePoint ℕ ⊕ ℕ` fixes the unique non-isolated point `Sum.inl ∞`. -/
public theorem homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) :=
  ⟨fun e ↦ ⟨limitPoint, homeo_fixes_limitPoint e⟩⟩

/-- The orbit `{Sum.inl ∞}` in `OnePoint ℕ ⊕ ℕ` is not open. -/
public theorem not_openOrbitsSpace : ¬ OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ) := by
  intro h
  have ho : IsOpen {y : Space | ∃ e : Space ≃ₜ Space, e limitPoint = y} := h.out limitPoint
  have heq : {y : Space | ∃ e : Space ≃ₜ Space, e limitPoint = y} = {limitPoint} := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff]
    exact ⟨fun ⟨e, he⟩ ↦ he.symm.trans (homeo_fixes_limitPoint e),
      fun hy ↦ ⟨Homeomorph.refl Space, hy.symm⟩⟩
  exact not_isOpen_singleton_limitPoint (heq ▸ ho)

/-- `OnePoint ℕ ⊕ ℕ` is not strongly locally homogeneous. -/
public theorem not_stronglyLocallyHomogeneousSpace :
    ¬ StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ) := by
  intro h
  obtain ⟨U, hU, hmem, -, htrans⟩ := h.out limitPoint univ isOpen_univ trivial
  obtain ⟨k, hk⟩ := (tendsto_left.eventually (hU.mem_nhds hmem)).exists
  obtain ⟨e, he, -⟩ := htrans limitPoint hmem (left k) hk
  exact OnePoint.coe_ne_infty k (Sum.inl.inj (he.symm.trans (homeo_fixes_limitPoint e)))

end TopologyByExample.SpaceProperties.OpcSumNatHomeo
