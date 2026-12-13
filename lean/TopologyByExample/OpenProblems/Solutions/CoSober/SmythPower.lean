/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.CoSober.SmythBlocks

/-!
# The Smyth power space of the block space is not co-sober

This file completes the counterexample of Xu, Xu, Ji and Qiu, *Smyth power space of a co-sober
space is not always co-sober* (arXiv:2608.02047, preprint; Sections 4 and 5 were read directly).
Let `(M, τ)` be a compact `T₁` space with at least two points which is `k`-irreducible in itself,
and let `X` be the block space of `SmythBlocks`, which is co-sober. In the Smyth power space
`P_S(X)` (the catalogue's `SmythCarrier` with `smythTopology`, the upper Vietoris topology):

* `Smyth.specLe_smyth_iff`: the specialization order is reverse inclusion.
* `Smyth.continuous_kptS`, `Smyth.isInducing_kptS`: the map `φ : m ↦ K_m` is continuous and
  inducing, hence a homeomorphism onto its image `M*` (Lemma 4.5(1) of the preprint).
* `Smyth.isCompact_setA`, `Smyth.isSaturatedSet_setA`: the upper set `A` of `M*` is compact and
  saturated (Lemma 4.5(2)).
* `Smyth.mem_range_of_mem_closure`: a point of `A` in the closure of `M*` lies in `M*`, that is,
  `M*` is closed in `A` (Lemma 4.5(2)).
* `Smyth.isKIrr_setA`: `A` is `k`-irreducible (Theorem 5.1(6)).
* `Smyth.not_isCoSoberSpace_smyth`: `A` is not the upper set of a point, so `P_S(X)` is not
  co-sober (Theorem 5.1(6)).
* `Smyth.not_xuZhaoSmythPowerCoSober_of`: hence any such `M` refutes the catalogue statement.

Departures from the preprint: we do not state that `φ` is a homeomorphism onto `M*` but use that
it is continuous and inducing; for the compactness of `A` we cover the compact image of `φ`
directly instead of quoting the compactness of the upper set of a compact set; and at the end, in
place of the preprint's use of the minimal elements of `A`, we argue directly that if `A` were
the upper set of `K` then every `K_m` would be contained in one fixed `K_{m₀}`, forcing `m = m₀`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CoSober.Smyth

open SpmAndArxivSurveys

attribute [local instance] smythTopology

section General

variable {Y : Type*} [TopologicalSpace Y]

/-- The basic open sets `□U = {K | K ⊆ U}` of the upper Vietoris topology. -/
theorem isOpen_smyth_basic {U : Set Y} (hU : IsOpen U) :
    IsOpen {K : SmythCarrier Y | K.val ⊆ U} :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨U, hU, rfl⟩

/-- Open sets of the upper Vietoris topology are closed under passing to smaller sets. -/
theorem smyth_mem_of_subset {G : Set (SmythCarrier Y)} (hG : IsOpen G)
    {K L : SmythCarrier Y} (hK : K ∈ G) (hLK : L.val ⊆ K.val) : L ∈ G := by
  change TopologicalSpace.GenerateOpen _ G at hG
  induction hG generalizing K with
  | basic s hs =>
    obtain ⟨U, _, rfl⟩ := hs
    exact hLK.trans hK
  | univ => trivial
  | inter s t _ _ ihs iht => exact ⟨ihs hK.1 hLK, iht hK.2 hLK⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hKs⟩ := hK
    exact ⟨s, hs, ih s hs hKs hLK⟩

/-- The specialization order of the Smyth power space is reverse inclusion. -/
theorem specLe_smyth_iff {K L : SmythCarrier Y} : SpecLe K L ↔ L.val ⊆ K.val := by
  constructor
  · intro h y hy
    have hsat := K.property.2.2
    unfold IsSaturatedSet at hsat
    rw [hsat]
    rintro U ⟨hU, hKU⟩
    exact specLe_iff_forall_isOpen.mp h _ (isOpen_smyth_basic hU) hKU hy
  · exact fun h ↦ specLe_iff_forall_isOpen.mpr fun G hG hK ↦ smyth_mem_of_subset hG hK h

end General

variable {M : Type} [TopologicalSpace M]

open Carrier

/-- The point `K_m` of the Smyth power space of the block space. -/
def kptS (m : M) : SmythCarrier (Carrier M) :=
  ⟨kpt m, ⟨inf, inf_mem_kpt m⟩, isCompact_kpt m, isSaturatedSet_of_t1Space _⟩

/-- `K_m' ⊆ K_m` forces `m' = m` (look at the block indexed by the whole space). -/
theorem eq_of_kpt_subset {m m' : M} (h : kpt m' ⊆ kpt m) : m' = m :=
  pt_mem_kpt_iff.mp (h (pt_mem_kpt ⟨univ, isOpen_univ⟩ m'))

/-- In a `T₁` space every `δ_U`-open set is open (Lemma 4.1(2) of the preprint). -/
theorem isOpen_of_dOpen [T1Space M] {U V : Set M} (hU : IsOpen U) (h : DOpen U V) :
    IsOpen V := by
  rcases h with rfl | h | ⟨hVU, hfin⟩
  · exact isOpen_empty
  · simpa using h.isClosed.isOpen_compl
  · rw [← sdiff_sdiff_cancel_left hVU]
    exact hU.sdiff hfin.isClosed

/-- The map `φ : m ↦ K_m` is continuous (Lemma 4.5(1) of the preprint). -/
theorem continuous_kptS [T1Space M] : Continuous (kptS : M → SmythCarrier (Carrier M)) := by
  rw [continuous_generateFrom_iff]
  rintro s ⟨W, hW, rfl⟩
  by_cases hinf : inf ∈ W
  · have : kptS ⁻¹' {K | K.val ⊆ W} = ⋂ U ∈ {U | trace W U ≠ univ}, trace W U := by
      ext m
      simp only [mem_preimage, mem_ofPred_eq, mem_iInter]
      constructor
      · exact fun h U _ ↦ h (pt_mem_kpt U m)
      · intro h x hx
        rcases hx with rfl | ⟨U, rfl⟩
        · exact hinf
        · by_cases hU : trace W U = univ
          · have : m ∈ trace W U := hU ▸ mem_univ m
            exact this
          · exact h U hU
    rw [this]
    exact (hW.2 hinf).isOpen_biInter fun U _ ↦ isOpen_of_dOpen U.property (hW.1 U)
  · have : kptS ⁻¹' {K | K.val ⊆ W} = ∅ :=
      eq_empty_of_forall_notMem fun m hm ↦ hinf (hm (inf_mem_kpt m))
    rw [this]
    exact isOpen_empty

/-- The open set `W_V = X \ ((M \ V) × {V})` of the preprint's proof of Lemma 4.5(1). -/
def wV (V : Idx M) : Set (Carrier M) := (pt V '' V.valᶜ)ᶜ

/-- The trace of `W_V` on the blocks. -/
theorem trace_wV (V U : Idx M) : trace (wV V) U = if U = V then V.val else univ := by
  ext m
  simp only [trace, wV, mem_ofPred_eq, mem_compl_iff, mem_image, pt.injEq, not_exists, not_and]
  split_ifs with h
  · subst h
    exact ⟨fun h' ↦ by_contra fun hm ↦ h' m hm rfl rfl, fun h' m' hm' _ hmm ↦ hm' (hmm ▸ h')⟩
  · exact ⟨fun _ ↦ trivial, fun _ _ _ hUV ↦ absurd hUV.symm h⟩

/-- The set `W_V` is open. -/
theorem isOpen_wV (V : Idx M) : IsOpen (wV V) := by
  refine ⟨fun U ↦ ?_, fun _ ↦ (finite_singleton V).subset fun U hU ↦ ?_⟩
  · rw [trace_wV]
    split_ifs with h
    · subst h
      exact Or.inr (Or.inr ⟨subset_rfl, by simp⟩)
    · exact dOpen_univ _
  · by_contra hne
    simp only [mem_singleton_iff] at hne
    exact hU (by simp [trace_wV, hne])

/-- The preimage of `□W_V` under `φ` is `V`. -/
theorem preimage_wV (V : Idx M) :
    kptS ⁻¹' {K : SmythCarrier (Carrier M) | K.val ⊆ wV V} = V.val := by
  ext m
  simp only [mem_preimage, mem_ofPred_eq]
  constructor
  · intro h
    have : m ∈ trace (wV V) V := h (pt_mem_kpt V m)
    simpa [trace_wV] using this
  · intro hm x hx
    rcases hx with rfl | ⟨U, rfl⟩
    · rintro ⟨_, _, h⟩
      cases h
    · change m ∈ trace (wV V) U
      rw [trace_wV]
      split_ifs
      · exact hm
      · trivial

/-- The map `φ : m ↦ K_m` is inducing, so it is a homeomorphism onto its image `M*`
(Lemma 4.5(1) of the preprint). -/
theorem isInducing_kptS [T1Space M] : IsInducing (kptS : M → SmythCarrier (Carrier M)) := by
  refine ⟨le_antisymm (continuous_iff_le_induced.mp continuous_kptS) fun V hV ↦ ?_⟩
  exact isOpen_induced_iff.mpr ⟨_, isOpen_smyth_basic (isOpen_wV ⟨V, hV⟩), preimage_wV ⟨V, hV⟩⟩

/-- The upper set `A` of `M* = {K_m | m ∈ M}` in the Smyth power space. -/
def setA : Set (SmythCarrier (Carrier M)) := {K | ∃ m, K.val ⊆ kpt m}

/-- Every `K_m` lies in `A`. -/
theorem kptS_mem_setA (m : M) : kptS m ∈ setA := ⟨m, subset_rfl⟩

/-- `A` is compact when `M` is compact (Lemma 4.5(2) of the preprint). -/
theorem isCompact_setA [T1Space M] [CompactSpace M] :
    IsCompact (setA : Set (SmythCarrier (Carrier M))) := by
  apply isCompact_of_finite_subcover
  intro ι G hG hcov
  obtain ⟨t, ht⟩ := (isCompact_range continuous_kptS).elim_finite_subcover G hG
    (by rintro _ ⟨m, rfl⟩; exact hcov (kptS_mem_setA m))
  refine ⟨t, fun K ⟨m, hKm⟩ ↦ ?_⟩
  obtain ⟨i, hi, hKi⟩ := mem_iUnion₂.mp (ht ⟨m, rfl⟩)
  exact mem_iUnion₂.mpr ⟨i, hi, smyth_mem_of_subset (hG i) hKi hKm⟩

/-- `A` is saturated. -/
theorem isSaturatedSet_setA : IsSaturatedSet (setA : Set (SmythCarrier (Carrier M))) :=
  isSaturatedSet_iff.mpr fun _ ⟨m, hm⟩ _ hKL ↦ ⟨m, (specLe_smyth_iff.mp hKL).trans hm⟩

/-- A point of `A` outside `M*` has an open neighbourhood missing `M*` (Lemma 4.5(2) of the
preprint). -/
theorem exists_isOpen_of_notMem_range {K : SmythCarrier (Carrier M)} (hKA : K ∈ setA)
    (hK : K ∉ range kptS) : ∃ G, IsOpen G ∧ K ∈ G ∧ ∀ m, kptS m ∉ G := by
  obtain ⟨m₀, hKm⟩ := hKA
  by_cases hinf : inf ∈ K.val
  · have : ∃ U, pt U m₀ ∉ K.val := by
      by_contra hc
      push Not at hc
      exact hK ⟨m₀, Subtype.ext (subset_antisymm
        (insert_subset hinf (range_subset_iff.mpr hc)) hKm)⟩
    obtain ⟨U, hU⟩ := this
    refine ⟨{L | L.val ⊆ (block U)ᶜ}, isOpen_smyth_basic (isOpen_compl_block U), ?_, ?_⟩
    · rintro x hx ⟨m, rfl⟩
      obtain rfl := pt_mem_kpt_iff.mp (hKm hx)
      exact hU hx
    · exact fun m h ↦ h (pt_mem_kpt U m) ⟨m, rfl⟩
  · refine ⟨{L | L.val ⊆ {inf}ᶜ}, isOpen_smyth_basic isOpen_compl_singleton,
      fun x hx hxi ↦ hinf (hxi ▸ hx), fun m h ↦ h (inf_mem_kpt m) rfl⟩

/-- `M*` is closed in `A`: a point of `A` in the closure of `M*` lies in `M*`. -/
theorem mem_range_of_mem_closure {K : SmythCarrier (Carrier M)} (hKA : K ∈ setA)
    (hK : K ∈ closure (range kptS)) : K ∈ range kptS := by
  by_contra hn
  obtain ⟨G, hG, hKG, hGm⟩ := exists_isOpen_of_notMem_range hKA hn
  obtain ⟨_, hG', ⟨m, rfl⟩⟩ := mem_closure_iff.mp hK G hG hKG
  exact hGm m hG'

/-- If `M` is `T₁` and `k`-irreducible in itself, then `A` is `k`-irreducible
(Theorem 5.1(6) of the preprint). -/
theorem isKIrr_setA [T1Space M] (hM : IsKIrr (univ : Set M)) :
    IsKIrr (setA : Set (SmythCarrier (Carrier M))) := by
  intro A₁ A₂ _ hc₁ hs₁ _ hc₂ hs₂ hA
  have h₁A : A₁ ⊆ setA := by rw [hA]; exact subset_union_left
  have h₂A : A₂ ⊆ setA := by rw [hA]; exact subset_union_right
  have hpiece : ∀ B : Set (SmythCarrier (Carrier M)), IsCompact B → B ⊆ setA →
      IsCompact (kptS ⁻¹' B) := by
    intro B hB hBA
    rw [isInducing_kptS.isCompact_iff, image_preimage_eq_inter_range]
    have : B ∩ range kptS = B ∩ closure (range kptS) :=
      subset_antisymm (inter_subset_inter_right _ subset_closure)
        fun K ⟨hKB, hKc⟩ ↦ ⟨hKB, mem_range_of_mem_closure (hBA hKB) hKc⟩
    rw [this]
    exact hB.inter_right isClosed_closure
  have hun : (univ : Set M) = kptS ⁻¹' A₁ ∪ kptS ⁻¹' A₂ := by
    ext m
    simp only [mem_univ, mem_union, mem_preimage, true_iff]
    have := kptS_mem_setA m
    rwa [hA] at this
  have hsub : ∀ B : Set (SmythCarrier (Carrier M)), IsSaturatedSet B → B ⊆ setA →
      univ = kptS ⁻¹' B → setA = B := by
    intro B hsB hBA hB
    refine subset_antisymm (fun K ⟨m, hKm⟩ ↦ ?_) hBA
    have hmB : m ∈ kptS ⁻¹' B := hB ▸ mem_univ m
    exact isSaturatedSet_iff.mp hsB _ hmB K (specLe_smyth_iff.mpr hKm)
  rcases hM.eq_or_eq (hpiece A₁ hc₁ h₁A) (isSaturatedSet_of_t1Space _) (hpiece A₂ hc₂ h₂A)
    (isSaturatedSet_of_t1Space _) hun with h | h
  · exact Or.inl (hsub A₁ hs₁ h₁A h)
  · exact Or.inr (hsub A₂ hs₂ h₂A h)

/-- If `M` is a compact `T₁` space with at least two points which is `k`-irreducible in itself,
then the Smyth power space of the block space is not co-sober (Theorem 5.1(6) of the
preprint). -/
theorem not_isCoSoberSpace_smyth [T1Space M] [CompactSpace M] [Nontrivial M]
    (hM : IsKIrr (univ : Set M)) : ¬IsCoSoberSpace (SmythCarrier (Carrier M)) := by
  intro h
  obtain ⟨m₀, m₁, hne⟩ := exists_pair_ne M
  obtain ⟨K, hK, -⟩ := h.2 setA ⟨kptS m₀, kptS_mem_setA m₀⟩ isCompact_setA isSaturatedSet_setA
    (isKIrr_setA hM)
  have hKA : K ∈ setA := by rw [hK]; exact specLe_refl K
  obtain ⟨m, hKm⟩ := hKA
  have heq : ∀ m', m' = m := fun m' ↦ by
    have : kptS m' ∈ {L | SpecLe K L} := hK ▸ kptS_mem_setA m'
    exact eq_of_kpt_subset ((specLe_smyth_iff.mp this).trans hKm)
  exact hne ((heq m₀).trans (heq m₁).symm)

/-- The counterexample of Xu, Xu, Ji and Qiu (Theorem 5.1 of the preprint): for a compact `T₁`
space `M` with at least two points which is `k`-irreducible in itself, the block space is
co-sober but its Smyth power space is not. -/
theorem smyth_counterexample (M : Type) [TopologicalSpace M] [T1Space M] [CompactSpace M]
    [Nontrivial M] (hM : IsKIrr (univ : Set M)) :
    IsCoSoberSpace (Carrier M) ∧ ¬@IsCoSoberSpace (SmythCarrier (Carrier M)) (smythTopology _) :=
  ⟨isCoSoberSpace_carrier, not_isCoSoberSpace_smyth hM⟩

/-- Any compact `T₁` space with at least two points which is `k`-irreducible in itself refutes
the catalogue statement that Smyth power spaces of co-sober spaces are co-sober. -/
theorem not_xuZhaoSmythPowerCoSober_of (M : Type) [TopologicalSpace M] [T1Space M]
    [CompactSpace M] [Nontrivial M] (hM : IsKIrr (univ : Set M)) :
    ¬XuZhaoSmythPowerCoSober := fun h ↦
  (smyth_counterexample M hM).2 (h _ (smyth_counterexample M hM).1)

end TopologyByExample.OpenProblems.Solutions.CoSober.Smyth
