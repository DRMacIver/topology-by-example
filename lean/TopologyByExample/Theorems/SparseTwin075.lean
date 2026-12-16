/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.HomeomorphismGroupCore
import all TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# `TopologyByExample.Theorems.SparseTwin075`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MetricIsolatedActions
section _Consolidated_001

/-!
# Isolated points in spaces with few homeomorphisms

In a sequential Hausdorff space, either the isolated points are closed or
some sequence of them converges to a nonisolated point. In either case, an
infinite set of isolated points yields an infinite discrete subspace whose
permutations extend by the identity. Countability of the underlying space
also suffices, by diagonal selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

open HomeoGroups

variable {X : Type*} [TopologicalSpace X] [T2Space X]

private theorem continuous_supported_perm {A : Set X} (ha : ∀ x ∈ A, IsOpen ({x} : Set X))
    (hb : ∀ x ∉ A, ∀ U ∈ 𝓝 x, Aᶜ ∈ 𝓝 x ∨ (A \ U).Finite)
    (f : Equiv.Perm X) (hf : ∀ x ∉ A, f x = x) : Continuous f := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : x ∈ A
  · rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp (ha _ hx), tendsto_pure_left]
    exact fun _ h ↦ mem_of_mem_nhds h
  rw [ContinuousAt, hf _ hx]
  intro U hu
  change f ⁻¹' U ∈ 𝓝 x
  rcases hb x hx U hu with h | h
  · filter_upwards [hu, h] with y hy hy'
    change f y ∈ U
    rwa [hf y hy']
  have hcl := (h.preimage f.injective.injOn).isClosed
  have hm : x ∈ (f ⁻¹' (A \ U))ᶜ := by simp [hf _ hx, hx]
  filter_upwards [hu, hcl.isOpen_compl.mem_nhds hm] with y hy hy'
  change f y ∈ U
  by_contra he
  have hn : f y ∉ A := fun h ↦ hy' ⟨h, he⟩
  apply he
  rwa [f.injective (hf _ hn)]

private theorem finite_piece [CountableHomeomorphismGroup X] {A : Set X}
    (ha : ∀ x ∈ A, IsOpen ({x} : Set X))
    (hb : ∀ x ∉ A, ∀ U ∈ 𝓝 x, Aᶜ ∈ 𝓝 x ∨ (A \ U).Finite) : A.Finite := by
  have hd : DiscreteTopology A := by
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro x
    have he : Subtype.val ⁻¹' {x.val} = ({x} : Set A) := by
      ext y
      exact Subtype.val_injective.eq_iff
    rw [← he]
    exact (ha x x.property).preimage continuous_subtypeVal
  let f := fun e : A ≃ₜ A ↦ extendPerm Subtype.val Subtype.val_injective e.toEquiv
  have hfix (e : A ≃ₜ A) (x : X) (hx : x ∉ A) : f e x = x := by
    simp [f, extendPerm, hx]
  let g (e : A ≃ₜ A) : X ≃ₜ X :=
    ⟨f e, continuous_supported_perm ha hb (f e) (hfix e),
      continuous_supported_perm ha hb (f e.symm) (hfix e.symm)⟩
  have hg : Function.Injective g := by
    intro e d h
    ext x
    have he := congrArg (fun u : X ≃ₜ X ↦ u x) h
    change f e x = f d x at he
    unfold f at he
    rw [extendPerm_apply, extendPerm_apply] at he
    exact he
  have := CountableHomeomorphismGroup.out (X := X)
  have : CountableHomeomorphismGroup A := ⟨hg.countable⟩
  exact Set.finite_coe_iff.mp discrete_countableHomeo_finite

/-- The isolated points form a finite set in any sequential Hausdorff space with
countably many homeomorphisms. -/
theorem finite_isolated_of_sequential_countableHomeomorphismGroup [SequentialSpace X]
    [CountableHomeomorphismGroup X] : {x : X | IsOpen ({x} : Set X)}.Finite := by
  let A := {x : X | IsOpen ({x} : Set X)}
  have hc : IsClosed A := by
    apply IsSeqClosed.isClosed
    intro u p hu ht
    by_contra hp
    have hpu : p ∉ range u := fun ⟨n, hn⟩ ↦ hp (hn ▸ hu n)
    have hr : (range u).Finite := by
      apply finite_piece
      · rintro _ ⟨n, rfl⟩
        exact hu n
      intro x hx U hU
      by_cases he : x = p
      · subst x
        right
        obtain ⟨N, hN⟩ := eventually_atTop.mp (ht hU)
        apply ((finite_lt_nat N).image u).subset
        rintro _ ⟨⟨n, rfl⟩, hn⟩
        exact ⟨n, lt_of_not_ge fun h ↦ hn (hN n h), rfl⟩
      left
      have hm : x ∉ insert p (range u) := fun h ↦ h.elim he hx
      exact mem_of_superset (ht.isCompact_insert_range.isClosed.isOpen_compl.mem_nhds hm)
        (compl_subset_compl.mpr (subset_insert _ _))
    exact hpu (hr.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n))
  exact finite_piece (A := A) (fun _ h ↦ h) fun _ h _ _ ↦ .inl (hc.isOpen_compl.mem_nhds h)

/-- In particular this applies to first-countable Hausdorff spaces. -/
theorem finite_isolated_of_countableHomeomorphismGroup [FirstCountableTopology X]
    [CountableHomeomorphismGroup X] : {x : X | IsOpen ({x} : Set X)}.Finite :=
  finite_isolated_of_sequential_countableHomeomorphismGroup


/-- Every infinite set of isolated points can be thinned to miss a neighbourhood
of a prescribed point. Otherwise all its permutations extend by the identity. -/
private theorem can_thin [CountableHomeomorphismGroup X] {S : Set X}
    (hs : S.Infinite) (ho : ∀ y ∈ S, IsOpen ({y} : Set X)) (x : X) :
    ∃ U ∈ 𝓝 x, (S \ U).Infinite := by
  by_contra! h
  apply hs
  refine finite_piece ho fun y hy V hv ↦ ?_
  by_cases e : y = x
  · exact Or.inr (h _ (e ▸ hv))
  obtain ⟨A, B, ha, hb, hya, hxb, hd⟩ := t2_separation e
  left
  have hn : y ∉ S \ B := fun he ↦ hy he.1
  have hf : (S \ B).Finite := h B (hb.mem_nhds hxb)
  filter_upwards [ha.mem_nhds hya, hf.isClosed.isOpen_compl.mem_nhds hn] with z hz hn
  exact fun he ↦ hn ⟨he, fun hz' ↦ disjoint_left.mp hd hz hz'⟩

/-- In a countable Hausdorff space a diagonal sequence of isolated points can
avoid a neighbourhood of each point eventually. Its range is then closed and
discrete, so countability of the homeomorphism group rules this out. -/
theorem finite_isolated_of_countable_countableHomeomorphismGroup [Countable X]
    [CountableHomeomorphismGroup X] : {x : X | IsOpen ({x} : Set X)}.Finite := by
  let D := {x : X | IsOpen ({x} : Set X)}
  by_contra hi
  have hinf : D.Infinite := hi
  have : Nonempty X := hinf.nonempty.to_subtype.map Subtype.val
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let C := {S : Set X // S.Infinite ∧ S ⊆ D}
  have step (n : ℕ) (S : C) : ∃ T : C, T.val ⊆ S.val ∧ T.valᶜ ∈ 𝓝 (e n) := by
    obtain ⟨U, hu, h⟩ := can_thin S.property.1 (fun _ hy ↦ S.property.2 hy) (e n)
    exact ⟨⟨_, h, sdiff_subset.trans S.property.2⟩, sdiff_subset,
      mem_of_superset hu (fun _ hz h' ↦ h'.2 hz)⟩
  choose shrink hsub hout using step
  let S : ℕ → C := Nat.rec ⟨D, hinf, subset_rfl⟩ shrink
  have ha : Antitone fun n ↦ (S n).val := antitone_nat_of_succ_le fun n ↦ hsub n (S n)
  choose u hu using fun n ↦ (S n).property.1.nonempty
  have avoid (x : X) : ∃ U ∈ 𝓝 x, ∀ᶠ n in atTop, u n ∉ U := by
    obtain ⟨k, rfl⟩ := he x
    refine ⟨(S (k + 1)).valᶜ, hout k (S k), ?_⟩
    exact (eventually_ge_atTop (k + 1)).mono fun n hn h ↦ h (ha hn (hu n))
  have hr : (range u).Finite := by
    apply finite_piece
    · rintro _ ⟨n, rfl⟩
      exact (S n).property.2 (hu n)
    intro x hx _ _
    left
    obtain ⟨U, hU, ht⟩ := avoid x
    obtain ⟨N, hN⟩ := eventually_atTop.mp ht
    have hn : x ∉ u '' Iio N := fun ⟨n, _, he⟩ ↦ hx ⟨n, he⟩
    filter_upwards [hU, ((finite_lt_nat N).image u).isClosed.isOpen_compl.mem_nhds hn] with y hy hn
    rintro ⟨n, rfl⟩
    exact hn ⟨n, lt_of_not_ge fun h ↦ hN n h hy, rfl⟩
  have hh : ∀ᶠ n in atTop, ∀ x ∈ range u, u n ≠ x := by
    apply (eventually_all_finite hr).mpr
    intro x _
    obtain ⟨U, hU, ht⟩ := avoid x
    exact ht.mono fun _ hn he ↦ hn (he.symm ▸ mem_of_mem_nhds hU)
  obtain ⟨n, hn⟩ := hh.exists
  exact hn _ (mem_range_self n) rfl

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
section _Consolidated_002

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

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo
section _Consolidated_003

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

end _Consolidated_003
