/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Seed profile completions for Lipham spaces

Completes the 19-property Lipham-space profiles of `UltrafilterTopology (Filter.hyperfilter ℕ)`
(homogeneous) and `CompactUltrafilterTopology` (not first countable, not homogeneous).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Having no dispersion point is invariant under homeomorphism. -/
theorem Homeomorph.not_hasDispersionPoint_iff {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) :
    ¬ HasDispersionPoint X ↔ ¬ HasDispersionPoint Y :=
  not_congr (Homeomorph.hasDispersionPoint_iff e)

end TopologyByExample

namespace TopologyByExample.LiphamSpaces

/-- Any transposition of two points in the free ultrafilter topology preserves the ultrafilter
and is therefore an autohomeomorphism. Hence the space is homogeneous. -/
theorem freeUltrafilter_homogeneous :
    HomogeneousSpace (UltrafilterTopology (Filter.hyperfilter ℕ)) := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let e : UltrafilterTopology (Filter.hyperfilter ℕ) ≃
      UltrafilterTopology (Filter.hyperfilter ℕ) := Equiv.swap x y
  have hmem : ∀ s : Set (UltrafilterTopology (Filter.hyperfilter ℕ)),
      s ∈ UltrafilterTopology.filter (Filter.hyperfilter ℕ) →
        e ⁻¹' s ∈ UltrafilterTopology.filter (Filter.hyperfilter ℕ) := by
    intro s hs
    have hcof : ({x, y}ᶜ : Set (UltrafilterTopology (Filter.hyperfilter ℕ))) ∈
        UltrafilterTopology.filter (Filter.hyperfilter ℕ) := by
      have hfin : ({x, y} : Set (UltrafilterTopology (Filter.hyperfilter ℕ))).Finite :=
        (finite_singleton x).union (finite_singleton y)
      exact (UltrafilterTopology.filter (Filter.hyperfilter ℕ)).compl_mem_iff_notMem.mpr
        (UltrafilterTopology.notMem_filter_of_finite hyperfilter_le_cofinite hfin)
    refine Filter.mem_of_superset (Filter.inter_mem hs hcof) fun z ⟨hzs, hzc⟩ ↦ ?_
    have hzx : z ≠ x := fun h ↦ hzc (by simp [h])
    have hzy : z ≠ y := fun h ↦ hzc (by simp [h])
    change e z ∈ s
    simpa [e, Equiv.swap_apply_of_ne_of_ne hzx hzy] using hzs
  have hcont : Continuous e := by
    rw [continuous_def]
    rintro s (hs | rfl)
    · exact Or.inl (hmem s hs)
    · exact Or.inr rfl
  refine ⟨{ e with
    continuous_toFun := hcont
    continuous_invFun := by simpa [e, Equiv.symm_swap] using hcont }, Equiv.swap_apply_left x y⟩

/-- The compactified free ultrafilter topology on `ℕ` is not homogeneous: every open neighbourhood
of `∞` has finite complement, whereas `0` admits an open neighbourhood with infinite complement. -/
theorem compactUltrafilter_not_homogeneous :
    ¬ HomogeneousSpace CompactUltrafilterTopology := by
  intro hhom
  obtain ⟨h, h0⟩ := hhom.out CompactUltrafilterTopology.infty (CompactUltrafilterTopology.nat 0)
  -- Split ℕ into even and odd; one of them lies in hyperfilter ℕ, so its complement is infinite.
  let evens : Set ℕ := {n | Even n}
  have hev_inf : evens.Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ 2 * k)
      (fun a b hab ↦ by dsimp at hab; omega) (fun k ↦ ⟨k, by omega⟩)
  have hodd_inf : evensᶜ.Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ 2 * k + 1)
      (fun a b hab ↦ by dsimp at hab; omega) (fun k ⟨m, hm⟩ ↦ by omega)
  have hA : ∃ A : Set ℕ, A ∈ (hyperfilter ℕ : Filter ℕ) ∧ (A ∪ {0})ᶜ.Infinite := by
    rcases (hyperfilter ℕ).mem_or_compl_mem evens with hmem | hmem
    · refine ⟨evens, hmem, hodd_inf.sdiff (finite_singleton 0) |>.mono fun n hn h ↦ ?_⟩
      rcases h with he | rfl
      · exact hn.1 he
      · exact hn.2 rfl
    · refine ⟨evensᶜ, hmem, hev_inf.sdiff (finite_singleton 0) |>.mono fun n hn h ↦ ?_⟩
      rcases h with ho | rfl
      · exact ho hn.1
      · exact hn.2 rfl
  obtain ⟨A, hA_mem, hA_compl_inf⟩ := hA
  let U : Set CompactUltrafilterTopology := CompactUltrafilterTopology.nat '' (A ∪ {0})
  have hU_open : IsOpen U := by
    right
    refine ⟨Filter.mem_of_superset hA_mem fun n hn ↦ ⟨n, Or.inl hn, rfl⟩, fun hinf ↦ ?_⟩
    obtain ⟨n, _, hn⟩ := hinf
    exact (CompactUltrafilterTopology.nat_ne_infty n hn).elim
  have h0U : CompactUltrafilterTopology.nat 0 ∈ U := ⟨0, Or.inr rfl, rfl⟩
  have hpre_open : IsOpen (h ⁻¹' U) := hU_open.preimage h.continuous
  have hinf_pre : CompactUltrafilterTopology.infty ∈ h ⁻¹' U := by
    change h CompactUltrafilterTopology.infty ∈ U
    rw [h0]
    exact h0U
  rcases hpre_open with hemp | ⟨_, hfin_nat⟩
  · exact (Set.eq_empty_iff_forall_notMem.mp hemp _ hinf_pre).elim
  · have hfin_pre : (h ⁻¹' U)ᶜ.Finite := by
      have hsub : (h ⁻¹' U)ᶜ ⊆
          CompactUltrafilterTopology.nat ''
            {n | CompactUltrafilterTopology.nat n ∉ h ⁻¹' U} := by
        intro x hx
        rcases x with ⟨_ | n⟩
        · exact (hx hinf_pre).elim
        · exact ⟨n, hx, rfl⟩
      exact ((hfin_nat hinf_pre).image CompactUltrafilterTopology.nat).subset hsub
    have hfin_U : Uᶜ.Finite := by
      have heq : Uᶜ = h '' (h ⁻¹' U)ᶜ := by
        ext z
        constructor
        · intro hz
          exact ⟨h.symm z, by simpa using hz, h.apply_symm_apply z⟩
        · rintro ⟨w, hw, rfl⟩
          exact hw
      rw [heq]
      exact hfin_pre.image h
    have hnat_inf : (CompactUltrafilterTopology.nat '' (A ∪ {0})ᶜ).Infinite :=
      hA_compl_inf.image CompactUltrafilterTopology.nat_injective.injOn
    have hsub2 : CompactUltrafilterTopology.nat '' (A ∪ {0})ᶜ ⊆ Uᶜ := by
      rintro _ ⟨n, hn, rfl⟩ ⟨m, hm, hnm⟩
      exact hn (CompactUltrafilterTopology.nat_injective hnm ▸ hm)
    exact hnat_inf (hfin_U.subset hsub2)

/-- The compactified free ultrafilter topology on `ℕ` is not first countable: the open subspace
`ℕ` is homeomorphic to the free ultrafilter topology, which is not first countable. -/
theorem compactUltrafilter_not_firstCountable :
    ¬ FirstCountableTopology CompactUltrafilterTopology := by
  intro hfc
  let f : UltrafilterTopology (Filter.hyperfilter ℕ) → CompactUltrafilterTopology :=
    fun n ↦ CompactUltrafilterTopology.nat ((UltrafilterTopology.equivNat _) n)
  have hf_inj : Function.Injective f :=
    CompactUltrafilterTopology.nat_injective.comp (UltrafilterTopology.equivNat _).injective
  have hf_ind : Topology.IsInducing f := by
    rw [Topology.isInducing_iff]
    ext s
    constructor
    · rintro (hs | rfl)
      · refine ⟨CompactUltrafilterTopology.nat '' ((UltrafilterTopology.equivNat _) '' s), ?_, ?_⟩
        · right
          refine ⟨Filter.mem_of_superset (UltrafilterTopology.mem_filter.mp hs) fun n hn ↦
            ⟨n, ⟨(UltrafilterTopology.equivNat _).symm n, hn, by simp⟩, rfl⟩, fun hinf ↦ ?_⟩
          obtain ⟨n, _, hn⟩ := hinf
          exact (CompactUltrafilterTopology.nat_ne_infty n hn).elim
        · ext x
          simp only [mem_preimage, f]
          constructor
          · rintro ⟨n, ⟨y, hy, rfl⟩, hEq⟩
            have hyx := CompactUltrafilterTopology.nat_injective hEq
            exact ((UltrafilterTopology.equivNat _).injective hyx) ▸ hy
          · intro hx
            exact ⟨_, ⟨x, hx, rfl⟩, rfl⟩
      · exact ⟨∅, isOpen_empty, rfl⟩
    · rintro ⟨U, hU, rfl⟩
      rcases hU with rfl | ⟨hU_mem, _⟩
      · exact Or.inr rfl
      · exact Or.inl (UltrafilterTopology.mem_filter.mpr hU_mem)
  have : FirstCountableTopology (UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    hf_ind.firstCountableTopology
  -- A first-countable anticompact T₁ space is discrete, contradicting hyperconnectedness.
  let e := UltrafilterTopology.equivNat (Filter.hyperfilter ℕ)
  obtain ⟨u, hu_basis, hu_anti⟩ :=
    Filter.exists_antitone_basis (𝓝 (e.symm 0))
  -- Pick strictly increasing x_k ∈ u k \ {0}.
  have hex : ∀ k : ℕ, ∃ m : ℕ, k < m ∧ e.symm m ∈ u k := by
    intro k
    have huk : u k ∈ UltrafilterTopology.filter (Filter.hyperfilter ℕ) := by
      obtain ⟨V, hVu, hVopen, h0V⟩ := mem_nhds_iff.mp (hu_basis.mem_of_mem trivial)
      exact Filter.mem_of_superset (UltrafilterTopology.mem_filter_of_isOpen hVopen ⟨_, h0V⟩) hVu
    have hfin : (e.symm '' Set.Iic k).Finite := (Set.finite_Iic k).image e.symm
    have hne : (u k \ e.symm '' Set.Iic k).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hempty
      exact UltrafilterTopology.notMem_filter_of_finite hyperfilter_le_cofinite
        (hfin.subset hempty) huk
    obtain ⟨x, hxu, hxnot⟩ := hne
    refine ⟨e x, ?_, by simpa using hxu⟩
    by_contra hle
    exact hxnot ⟨e x, Nat.le_of_not_lt hle, by simp⟩
  choose seq hseq_gt hseq_mem using hex
  have hrange_inf : (Set.range seq).Infinite := by
    apply Set.infinite_of_not_bddAbove
    rintro ⟨B, hB⟩
    have h1 := hB ⟨B, rfl⟩
    exact not_lt_of_ge h1 (hseq_gt B)
  -- Since the space is anticompact T₁, the range of `seq` plus 0 cannot be compact,
  -- yet `seq k → 0` because `seq k ∈ u k` and `u` is a decreasing neighbourhood base at 0!
  have htend : Tendsto (fun k ↦ e.symm (seq k)) atTop (𝓝 (e.symm 0)) := by
    rw [hu_basis.tendsto_right_iff]
    intro k _
    filter_upwards [Filter.eventually_ge_atTop k] with j hj
    exact hu_anti hj (hseq_mem j)
  have hcomp : IsCompact (insert (e.symm 0) (Set.range (fun k ↦ e.symm (seq k)))) :=
    htend.isCompact_insert_range
  have hfin : (insert (e.symm 0) (Set.range (fun k ↦ e.symm (seq k)))).Finite :=
    UltrafilterTopology.anticompactSpace_hyperfilter.finite_of_isCompact _ hcomp
  have hfin_range : (Set.range seq).Finite := by
    have hsub : Set.range seq ⊆ e '' insert (e.symm 0) (Set.range (fun k ↦ e.symm (seq k))) := by
      rintro _ ⟨k, rfl⟩
      exact ⟨e.symm (seq k), Or.inr ⟨k, rfl⟩, by simp⟩
    exact (hfin.image e).subset hsub
  exact hrange_inf hfin_range

end TopologyByExample.LiphamSpaces
