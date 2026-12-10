/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# TBE-OP-4938: a product of spaces with compact-open topological homeomorphism groups

We disprove `TransferProductCompactOpenHomeoGroup`. The discrete space `ℕ` and its one-point
compactification both have compact-open topological homeomorphism groups
(`HomeoGroups.discrete_compactOpenHomeoGroup`, `HomeoGroups.compact_t2_compactOpenHomeoGroup`),
but their product `ℕ × OnePoint ℕ`, a countable disjoint union of convergent sequences, does
not. The homeomorphism `shift n` moves the tail of the zeroth sequence from index `n` one step
forward and fills the gap at index `n` from the sequence numbered `n + 1`. These maps tend to
the identity in the compact-open topology, but their inverses never map the compact open zeroth
sequence into itself, so inversion is not continuous.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was checked; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.SpaceProperties.NatProdOpcHomeo

private abbrev X := ℕ × OnePoint ℕ

private def forward (n i k : ℕ) : ℕ × ℕ :=
  if i = 0 then (0, if k < n then k else k + 1)
  else if i = n + 1 then (if k = 0 then (0, n) else (i, k - 1))
  else (i, k)

private def backward (n i k : ℕ) : ℕ × ℕ :=
  if i = 0 then
    if k = n then (n + 1, 0) else (0, if k < n then k else k - 1)
  else if i = n + 1 then (i, k + 1)
  else (i, k)

private def extend (f : ℕ → ℕ → ℕ × ℕ) (x : X) : X :=
  x.2.elim (x.1, ∞) fun k ↦ ((f x.1 k).1, ↑(f x.1 k).2)

private theorem extend_coe (f : ℕ → ℕ → ℕ × ℕ) (i k : ℕ) :
    extend f (i, ↑k) = ((f i k).1, ↑(f i k).2) := rfl

private theorem coe_tendsto (i : ℕ) :
    Tendsto (fun k : ℕ ↦ (i, (k : OnePoint ℕ))) atTop (𝓝 (i, ∞)) :=
  tendsto_const_nhds.prodMk_nhds ((OnePoint.continuous_iff_from_nat id).mp continuous_id)

private theorem continuous_extend {f : ℕ → ℕ → ℕ × ℕ}
    (h : ∀ i, ∃ g : ℕ → ℕ, Tendsto g atTop atTop ∧ ∀ᶠ k in atTop, f i k = (i, g k)) :
    Continuous (extend f) := by
  apply continuous_prod_of_discrete_left.mpr
  intro i
  apply (OnePoint.continuous_iff_from_nat _).mpr
  obtain ⟨g, hg, hf⟩ := h i
  apply ((coe_tendsto i).comp hg).congr'
  filter_upwards [hf] with k hk
  simp only [extend_coe, hk, Function.comp_apply]

private def shift (n : ℕ) : X ≃ₜ X where
  toFun := extend (forward n)
  invFun := extend (backward n)
  left_inv := by
    rintro ⟨i, t⟩
    cases t with
    | infty => rfl
    | coe k =>
      simp only [extend_coe, forward, backward]
      split_ifs <;> simp_all <;> omega
  right_inv := by
    rintro ⟨i, t⟩
    cases t with
    | infty => rfl
    | coe k =>
      simp only [extend_coe, forward, backward]
      split_ifs <;> simp_all <;> omega
  continuous_toFun := by
    apply continuous_extend
    intro i
    rcases eq_or_ne i 0 with rfl | hi
    · refine ⟨_, tendsto_add_atTop_nat 1, ?_⟩
      filter_upwards [eventually_ge_atTop n] with k hk
      simp [forward, hk.not_gt]
    · by_cases he : i = n + 1
      · refine ⟨_, tendsto_sub_atTop_nat 1, ?_⟩
        filter_upwards [eventually_gt_atTop 0] with k hk
        simp [forward, he, hk.ne']
      · exact ⟨id, tendsto_id, .of_forall fun k ↦ by simp [forward, hi, he]⟩
  continuous_invFun := by
    apply continuous_extend
    intro i
    rcases eq_or_ne i 0 with rfl | hi
    · refine ⟨_, tendsto_sub_atTop_nat 1, ?_⟩
      filter_upwards [eventually_gt_atTop n] with k hk
      simp [backward, hk.ne', hk.le.not_gt]
    · by_cases he : i = n + 1
      · exact ⟨_, tendsto_add_atTop_nat 1, .of_forall fun k ↦ by simp [backward, he]⟩
      · exact ⟨id, tendsto_id, .of_forall fun k ↦ by simp [backward, hi, he]⟩

local instance : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

private theorem shift_tendsto : Tendsto shift atTop (𝓝 (Homeomorph.refl X)) := by
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hK U hU hKU
  obtain ⟨M, hM⟩ := (hK.image continuous_fst).finite_of_discrete.bddAbove
  have tail : ∃ N : ℕ, ∀ k ≥ N, (0, (k : OnePoint ℕ)) ∈ K →
      (0, ((k + 1 : ℕ) : OnePoint ℕ)) ∈ U := by
    by_cases hlim : (0, ∞) ∈ K
    · obtain ⟨N, hN⟩ := eventually_atTop.mp ((coe_tendsto 0) (hU.mem_nhds (hKU hlim)))
      exact ⟨N, fun k hk _ ↦ hN _ (hk.trans (Nat.le_succ k))⟩
    · obtain ⟨N, hN⟩ := eventually_atTop.mp
        ((coe_tendsto 0) (hK.isClosed.isOpen_compl.mem_nhds hlim))
      exact ⟨N, fun k hk h ↦ (hN k hk h).elim⟩
  obtain ⟨N, hN⟩ := tail
  filter_upwards [eventually_ge_atTop (max M N)] with n hn
  rintro ⟨i, t⟩ hit
  have hiM : i ≤ M := hM ⟨(i, t), hit, rfl⟩
  have hi : i ≠ n + 1 := by omega
  cases t with
  | infty => exact hKU hit
  | coe k =>
    change extend (forward n) (i, ↑k) ∈ U
    rcases eq_or_ne i 0 with rfl | hiz
    · by_cases hk : k < n
      · simpa [extend_coe, forward, hk] using (show (0, (k : OnePoint ℕ)) ∈ U from hKU hit)
      · simpa [extend_coe, forward, hk] using hN k (by omega) hit
    · simpa [extend_coe, forward, hiz, hi] using (show (i, (k : OnePoint ℕ)) ∈ U from hKU hit)

/-- The homeomorphism group of `ℕ × OnePoint ℕ` is not a topological group in the compact-open
topology. -/
public theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup (ℕ × OnePoint ℕ) := by
  intro hX
  have hinv : Tendsto (fun n ↦ (shift n).symm) atTop (𝓝 (Homeomorph.refl X)) :=
    (hX.continuous_symm.tendsto (Homeomorph.refl X)).comp shift_tendsto
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hinv
  let K : Set X := ({0} : Set ℕ) ×ˢ univ
  have hK : IsCompact K := isCompact_singleton.prod isCompact_univ
  have hO : IsOpen K := (isOpen_discrete _).prod isOpen_univ
  obtain ⟨n, hn⟩ := (hinv K hK K hO (fun _ hx ↦ hx)).exists
  have hx : (0, (n : OnePoint ℕ)) ∈ K := ⟨rfl, trivial⟩
  have him := hn hx
  change extend (backward n) (0, ↑n) ∈ K at him
  simp [extend_coe, backward, K] at him

private theorem not_isOpen_singleton_infty (i : ℕ) :
    ¬ IsOpen ({(i, (∞ : OnePoint ℕ))} : Set X) := by
  intro ho
  have hmem : ({(i, (∞ : OnePoint ℕ))} : Set X) ∈ 𝓝 (i, ∞) := ho.mem_nhds rfl
  obtain ⟨k, hk⟩ := ((coe_tendsto i).eventually hmem).exists
  exact OnePoint.coe_ne_infty k (congrArg Prod.snd hk)

private theorem isOpen_singleton_coe (i k : ℕ) : IsOpen ({(i, (k : OnePoint ℕ))} : Set X) := by
  have h1 : IsOpen ({i} : Set ℕ) := isOpen_discrete _
  have h2 : IsOpen ({(k : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
    (OnePoint.isOpen_iff_of_notMem (by simp)).mpr (isOpen_discrete _)
  simpa [Set.singleton_prod_singleton] using h1.prod h2

private def swapFst (i : ℕ) : X ≃ₜ X :=
  (Homeomorph.mk (Equiv.swap (0 : ℕ) i) continuous_of_discreteTopology
    continuous_of_discreteTopology).prodCongr (Homeomorph.refl (OnePoint ℕ))

private noncomputable def swapSndCoe (k : ℕ) : OnePoint ℕ ≃ₜ OnePoint ℕ := by
  classical
  let e : OnePoint ℕ ≃ OnePoint ℕ := Equiv.swap ((0 : ℕ) : OnePoint ℕ) (k : OnePoint ℕ)
  have hcont : Continuous e := by
    rw [continuous_iff_continuousAt]
    intro x
    cases x with
    | infty =>
      rw [ContinuousAt, Equiv.swap_apply_of_ne_of_ne (OnePoint.coe_ne_infty 0).symm
        (OnePoint.coe_ne_infty k).symm]
      refine tendsto_nhds.mpr fun U hU hinf ↦ ?_
      have hcl : IsClosed ({((0 : ℕ) : OnePoint ℕ), (k : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
        (isClosed_singleton (x := ((0 : ℕ) : OnePoint ℕ))).union
          (isClosed_singleton (x := (k : OnePoint ℕ)))
      have hmem : ({((0 : ℕ) : OnePoint ℕ), (k : OnePoint ℕ)}ᶜ : Set (OnePoint ℕ)) ∈ 𝓝 ∞ :=
        hcl.isOpen_compl.mem_nhds (by simp)
      filter_upwards [hU.mem_nhds hinf, hmem] with y hyU hyne
      simp only [Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at hyne
      simpa [e, Equiv.swap_apply_of_ne_of_ne hyne.1 hyne.2] using hyU
    | coe n =>
      have ho : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
        (OnePoint.isOpen_iff_of_notMem (by simp)).mpr (isOpen_discrete _)
      exact tendsto_nhds.mpr fun U _ hU ↦
        Filter.mem_of_superset (ho.mem_nhds rfl) (by rintro _ rfl; exact hU)
  exact ⟨e, hcont, by simpa [e, Equiv.symm_swap] using hcont⟩

/-- `ℕ × OnePoint ℕ` has only two homeomorphism orbits: the isolated points and the limit points. -/
public theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := by
  refine ⟨Finite.of_surjective
    (fun b : Bool ↦ if b then Quotient.mk (homeoOrbitSetoid X) (0, ((0 : ℕ) : OnePoint ℕ))
      else Quotient.mk (homeoOrbitSetoid X) (0, ∞)) ?_⟩
  intro q
  refine Quotient.inductionOn q fun ⟨i, x⟩ ↦ ?_
  cases x with
  | infty =>
    refine ⟨false, Quotient.sound ⟨swapFst i, ?_⟩⟩
    simp [swapFst]
  | coe k =>
    refine ⟨true, Quotient.sound ⟨(swapFst i).trans
      ((Homeomorph.refl ℕ).prodCongr (swapSndCoe k)), ?_⟩⟩
    simp [swapFst, swapSndCoe]

/-- The orbit of `(0, ∞)` in `ℕ × OnePoint ℕ` is not open. -/
public theorem not_openOrbitsSpace : ¬ OpenOrbitsSpace (ℕ × OnePoint ℕ) := by
  intro h
  have ho : IsOpen {y : X | ∃ e : X ≃ₜ X, e (0, ∞) = y} := h.out (0, ∞)
  have hmem : {y : X | ∃ e : X ≃ₜ X, e (0, ∞) = y} ∈ 𝓝 (0, ∞) :=
    ho.mem_nhds ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨k, e, he⟩ := ((coe_tendsto 0).eventually hmem).exists
  apply not_isOpen_singleton_infty 0
  have hpre : e ⁻¹' {(0, (k : OnePoint ℕ))} = {(0, ∞)} := by
    ext z
    simp [← he, e.injective.eq_iff]
  rw [← hpre]
  exact (isOpen_singleton_coe 0 k).preimage e.continuous

/-- `ℕ × OnePoint ℕ` is not strongly locally homogeneous. -/
public theorem not_stronglyLocallyHomogeneousSpace :
    ¬ StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ) := by
  intro h
  obtain ⟨U, hU, hmem, -, htrans⟩ := h.out (0, ∞) univ isOpen_univ trivial
  obtain ⟨k, hk⟩ := ((coe_tendsto 0).eventually (hU.mem_nhds hmem)).exists
  obtain ⟨e, he, -⟩ := htrans (0, ∞) hmem (0, (k : OnePoint ℕ)) hk
  apply not_isOpen_singleton_infty 0
  have hpre : e ⁻¹' {(0, (k : OnePoint ℕ))} = {(0, ∞)} := by
    ext z
    simp [← he, e.injective.eq_iff]
  rw [← hpre]
  exact (isOpen_singleton_coe 0 k).preimage e.continuous

end TopologyByExample.SpaceProperties.NatProdOpcHomeo
