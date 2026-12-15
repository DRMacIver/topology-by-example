/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# Exact and negated equivalences across 24 duplicate open problem pairs

This module proves 24 logical equivalences (direct and negated) between independently recorded
open problems in the catalogue:

* 6 A-tier pairs (`TBE-OP-0148 ↔ TBE-OP-0048`, `TBE-OP-0278 ↔ ¬TBE-OP-0130`,
  `TBE-OP-0294 ↔ ¬TBE-OP-0195`, `TBE-OP-0789 ↔ TBE-OP-0195`,
  `TBE-OP-0712 ↔ ¬TBE-OP-0707`, `TBE-OP-0929 ↔ TBE-OP-0720`);
* 18 B-tier pairs (`TBE-OP-1017 ↔ TBE-OP-0400`, `TBE-OP-1999 ↔ TBE-OP-0315`,
  `TBE-OP-2921 ↔ TBE-OP-0337`, `TBE-OP-1569 ↔ ¬TBE-OP-0451`, `TBE-OP-0969 ↔ TBE-OP-0739`,
  `TBE-OP-1263 ↔ TBE-OP-0779`, `TBE-OP-2928 ↔ TBE-OP-0916`, `TBE-OP-2538 ↔ TBE-OP-0976`,
  `TBE-OP-4409 ↔ TBE-OP-2846`, `TBE-OP-3839 ↔ ¬TBE-OP-1042`, `TBE-OP-1866 ↔ TBE-OP-1094`,
  `TBE-OP-2927 ↔ TBE-OP-1206`, `TBE-OP-1868 ↔ TBE-OP-1449`, `TBE-OP-3479 ↔ TBE-OP-1802`,
  `TBE-OP-2488 ↔ TBE-OP-2080`, `TBE-OP-3638 ↔ TBE-OP-2495`, `TBE-OP-3692 ↔ TBE-OP-2691`,
  `TBE-OP-3851 ↔ TBE-OP-3460`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv3

private theorem compactSpace_betaNatRemainder : CompactSpace BetaNatRemainder := by
  have hcl : IsClosed {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} := by
    have hEq : {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} =
        ⋂ n : ℕ, {u : Ultrafilter ℕ | {n}ᶜ ∈ u} := by
      ext u
      simp only [mem_ofPred_eq, mem_iInter, SetTheory.IsFreeUltrafilter,
        le_cofinite_iff_compl_singleton_mem, Ultrafilter.mem_coe]
    rw [hEq]
    exact isClosed_iInter fun n ↦ ultrafilter_isClosed_basic _
  exact isCompact_iff_compactSpace.mp hcl.isCompact

private theorem smallInductiveDimLe_of_largeInductiveDimLe :
    ∀ (n : ℕ) {X : Type*} [TopologicalSpace X] [T1Space X],
      LargeInductiveDimLe n X → SmallInductiveDimLe n X
  | 0, _, _, _, h => fun x U hU hx ↦ by
    obtain ⟨V, hV, hsub, hVU, hfr⟩ :=
      h {x} U isClosed_singleton hU (singleton_subset_iff.mpr hx)
    exact ⟨V, hV, hsub (mem_singleton x), hVU, hfr⟩
  | n + 1, _, _, _, h => fun x U hU hx ↦ by
    obtain ⟨V, hV, hsub, hVU, hfr⟩ :=
      h {x} U isClosed_singleton hU (singleton_subset_iff.mpr hx)
    exact ⟨V, hV, hsub (mem_singleton x), hVU, smallInductiveDimLe_of_largeInductiveDimLe n hfr⟩

private theorem isHomogeneousSpace_of_homeomorph {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) (h : IsHomogeneousSpace X) :
    IsHomogeneousSpace Y := by
  intro y₁ y₂
  obtain ⟨φ, hφ⟩ := h (e.symm y₁) (e.symm y₂)
  exact ⟨e.symm.trans (φ.trans e), by simp [hφ]⟩

private noncomputable def stoneCechNatHomeomorph : Ultrafilter ℕ ≃ₜ StoneCech ℕ where
  toFun := Ultrafilter.extend (stoneCechUnit : ℕ → StoneCech ℕ)
  invFun := stoneCechExtend (continuous_of_discreteTopology (f := (pure : ℕ → Ultrafilter ℕ)))
  left_inv := by
    have hcomp :
        (stoneCechExtend (continuous_of_discreteTopology (f := (pure : ℕ → Ultrafilter ℕ)))) ∘
          Ultrafilter.extend (stoneCechUnit : ℕ → StoneCech ℕ) = id := by
      apply denseRange_pure.equalizer
        ((continuous_stoneCechExtend _).comp (continuous_ultrafilter_extend _)) continuous_id
      funext n
      change stoneCechExtend _ (Ultrafilter.extend stoneCechUnit (pure n)) = pure n
      rw [ultrafilter_extend_pure]
      exact congrFun (stoneCechExtend_extends _) n
    exact congrFun hcomp
  right_inv := by
    have hcomp :
        Ultrafilter.extend (stoneCechUnit : ℕ → StoneCech ℕ) ∘
          stoneCechExtend (continuous_of_discreteTopology (f := (pure : ℕ → Ultrafilter ℕ))) = id :=
      by
      apply denseRange_stoneCechUnit.equalizer
        ((continuous_ultrafilter_extend _).comp (continuous_stoneCechExtend _)) continuous_id
      funext n
      change Ultrafilter.extend stoneCechUnit (stoneCechExtend _ (stoneCechUnit n)) =
        stoneCechUnit n
      have h1 : stoneCechExtend
          (continuous_of_discreteTopology (f := (pure : ℕ → Ultrafilter ℕ)))
          (stoneCechUnit n) = pure n :=
        congrFun (stoneCechExtend_extends _) n
      rw [h1, ultrafilter_extend_pure]
    exact congrFun hcomp
  continuous_toFun := continuous_ultrafilter_extend _
  continuous_invFun := continuous_stoneCechExtend _

private theorem isCoveringMap_opit_iff_pearl {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Opit1GeneralContinuaAlgCp.IsCoveringMap f ↔ PearlTopologyProceedings2.IsCoveringMap f := by
  constructor
  · rintro ⟨hfC, hfS, hloc⟩
    refine ⟨hfC, hfS, fun y ↦ ?_⟩
    obtain ⟨U, F, _, hU, hyU, hFdisc, h, hh⟩ := hloc y
    let V : F → Set X := fun i ↦ Subtype.val '' (h ⁻¹' (univ ×ˢ {i}))
    have hVopen : ∀ i, IsOpen (V i) := fun i ↦ by
      have hpre : IsOpen (h ⁻¹' (univ ×ˢ ({i} : Set F))) :=
        (isOpen_univ.prod (isOpen_discrete {i})).preimage h.continuous
      exact (hU.preimage hfC).isOpenMap_subtypeVal _ hpre
    have hVdisj : Pairwise fun i j ↦ Disjoint (V i) (V j) := by
      intro i j hij
      rw [Set.disjoint_left]
      rintro x ⟨⟨x₁, hx₁⟩, hx₁h, rfl⟩ ⟨⟨x₂, hx₂⟩, hx₂h, hEq⟩
      have hsub : (⟨x₁, hx₁⟩ : f ⁻¹' U) = ⟨x₂, hx₂⟩ := Subtype.ext hEq.symm
      rw [hsub] at hx₁h
      exact hij ((mem_singleton_iff.mp hx₁h.2).symm.trans (mem_singleton_iff.mp hx₂h.2))
    have hVcov : f ⁻¹' U = ⋃ i, V i := by
      ext x
      constructor
      · intro hx
        refine mem_iUnion.mpr ⟨(h ⟨x, hx⟩).2, ⟨x, hx⟩, ⟨trivial, rfl⟩, rfl⟩
      · intro hx
        obtain ⟨i, ⟨y, hy⟩, _, rfl⟩ := mem_iUnion.mp hx
        exact hy
    refine ⟨U, hU, hyU, F, V, hVopen, hVdisj, hVcov, fun i ↦ ?_⟩
    have hsubV : V i ⊆ f ⁻¹' U := by rw [hVcov]; exact subset_iUnion V i
    refine ⟨{
      toFun := fun x ↦ (h ⟨x.val, hsubV x.property⟩).1
      invFun := fun u ↦ ⟨(h.symm (u, i)).val, h.symm (u, i), by simp, rfl⟩
      left_inv := fun ⟨x, hx⟩ ↦ by
        obtain ⟨⟨z, hz⟩, hzh, rfl⟩ := hx
        have hi : (h ⟨z, hz⟩).2 = i := mem_singleton_iff.mp hzh.2
        apply Subtype.ext
        change (h.symm ((h ⟨z, hz⟩).1, i)).val = z
        rw [← hi]
        exact congrArg Subtype.val (h.symm_apply_apply ⟨z, hz⟩)
      right_inv := fun u ↦ by
        change (h (h.symm (u, i))).1 = u
        simp
      continuous_toFun := continuous_fst.comp (h.continuous.comp (continuous_inclusion hsubV))
      continuous_invFun := Continuous.subtype_mk
        (continuous_subtypeVal.comp
          (h.symm.continuous.comp (continuous_id.prodMk continuous_const)))
        _ }, fun x ↦ hh ⟨x.val, hsubV x.property⟩⟩
  · rintro ⟨hfC, hfS, hloc⟩
    refine ⟨hfC, hfS, fun y ↦ ?_⟩
    obtain ⟨U, hU, hyU, ι, V, hVopen, hVdisj, hVcov, hhomeo⟩ := hloc y
    choose hi hhi using hhomeo
    let : TopologicalSpace ι := ⊥
    have : DiscreteTopology ι := ⟨rfl⟩
    have hmem : ∀ x : f ⁻¹' U, ∃ i, x.val ∈ V i := fun x ↦
      mem_iUnion.mp (hVcov ▸ x.property)
    choose idx hidx using hmem
    have hidx_eq : ∀ (x : f ⁻¹' U) (i : ι), x.val ∈ V i → idx x = i := fun x i hxi ↦ by
      by_contra hne
      exact Set.disjoint_left.mp (hVdisj hne) (hidx x) hxi
    let toF : ↥(f ⁻¹' U) → ↥U × ι := fun x ↦ (hi (idx x) ⟨x.val, hidx x⟩, idx x)
    let invF : ↥U × ι → ↥(f ⁻¹' U) := fun p ↦
      ⟨((hi p.2).symm p.1).val, by
        rw [hVcov]; exact mem_iUnion.mpr ⟨p.2, ((hi p.2).symm p.1).property⟩⟩
    have htoCont : Continuous toF := by
      rw [continuous_iff_continuousAt]
      intro x
      let i := idx x
      let W : Set ↥(f ⁻¹' U) := Subtype.val ⁻¹' V i
      have hWopen : IsOpen W := (hVopen i).preimage continuous_subtypeVal
      have hxW : x ∈ W := hidx x
      have hcont_i : Continuous (fun z : ↥(V i) ↦ (hi i z, i)) :=
        (hi i).continuous.prodMk continuous_const
      have hcontW : ContinuousOn toF W := by
        let emb : W → ↥(V i) := fun z ↦ ⟨z.val.val, z.property⟩
        have hemb : Continuous emb :=
          (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
        rw [continuousOn_iff_continuous_domRestrict]
        have hEqW : W.domRestrict toF = (fun z : ↥(V i) ↦ (hi i z, i)) ∘ emb := by
          funext ⟨z, hz⟩
          dsimp only [domRestrict_apply, Function.comp_apply, emb, toF]
          have hzi : idx z = i := hidx_eq z i hz
          refine Prod.ext ?_ hzi
          generalize_proofs hpf
          revert hpf
          rw [hzi]
          intro hpf
          rfl
        rw [hEqW]
        exact hcont_i.comp hemb
      exact hcontW.continuousAt (hWopen.mem_nhds hxW)
    have hinvCont : Continuous invF := by
      rw [continuous_iff_continuousAt]
      rintro ⟨u, i⟩
      have hopen : IsOpen ((univ : Set ↥U) ×ˢ ({i} : Set ι)) :=
        isOpen_univ.prod (isOpen_discrete {i})
      have hcont_i : Continuous (fun p : ↥U × ι ↦
          (⟨((hi i).symm p.1).val, by
            rw [hVcov]; exact mem_iUnion.mpr ⟨i, ((hi i).symm p.1).property⟩⟩ : ↥(f ⁻¹' U))) :=
        Continuous.subtype_mk
          (continuous_subtypeVal.comp ((hi i).symm.continuous.comp continuous_fst)) _
      refine hcont_i.continuousAt.congr ?_
      filter_upwards [hopen.mem_nhds ⟨trivial, rfl⟩] with p hp
      have hpi : p.2 = i := mem_singleton_iff.mp hp.2
      cases hpi
      rfl
    refine ⟨U, ι, inferInstance, hU, hyU, inferInstance,
      { toFun := toF
        invFun := invF
        left_inv := fun x ↦ by
          apply Subtype.ext
          change ((hi (idx x)).symm (hi (idx x) ⟨x.val, hidx x⟩)).val = x.val
          rw [(hi (idx x)).symm_apply_apply]
        right_inv := fun ⟨u, i⟩ ↦ by
          have hmemV : (invF (u, i)).val ∈ V i := ((hi i).symm u).property
          have hidx' : idx (invF (u, i)) = i := hidx_eq _ i hmemV
          refine Prod.ext ?_ hidx'
          dsimp only [toF]
          generalize_proofs hpf
          revert hpf
          rw [hidx']
          intro hpf
          exact (hi i).apply_symm_apply u
        continuous_toFun := htoCont
        continuous_invFun := hinvCont },
      fun x ↦ hhi (idx x) ⟨x.val, hidx x⟩⟩

private theorem isInverselyCompact_pearl_iff_opit {X : Type} [TopologicalSpace X] :
    PearlTopologyProceedings2.IsInverselyCompact X ↔ Opit2Ch57To70.IsInverselyCompact X := by
  classical
  constructor
  · intro h ℱ hFcl hfin
    by_contra hempty
    have hcov : ⋃₀ (compl '' ℱ) = univ := by
      ext x
      simp only [mem_sUnion, mem_image, mem_univ, iff_true]
      by_contra hall
      push Not at hall
      exact hempty ⟨x, fun F hF ↦ not_not.mp (hall Fᶜ ⟨F, hF, rfl⟩)⟩
    obtain ⟨p, hp, Ffin, hFsub, hFcov⟩ := h (compl '' ℱ)
      (by rintro _ ⟨F, hF, rfl⟩; exact (hFcl F hF).isOpen_compl) hcov
    let A : Set (Set X) := {K | K ∈ ℱ ∧ Kᶜ ∈ Ffin ∧ p Kᶜ = Kᶜ}
    let B : Set (Set X) := {K | K ∈ ℱ ∧ Kᶜ ∈ Ffin ∧ p Kᶜ ≠ Kᶜ}
    have hAfin : A.Finite := (Ffin.finite_toSet.image compl).subset fun K hK ↦
      ⟨Kᶜ, hK.2.1, compl_compl K⟩
    have hBfin : B.Finite := (Ffin.finite_toSet.image compl).subset fun K hK ↦
      ⟨Kᶜ, hK.2.1, compl_compl K⟩
    have hdisj : Disjoint A B := Set.disjoint_left.mpr fun _ hA hB ↦ hB.2.2 hA.2.2
    obtain ⟨x, hxA, hxB⟩ := hfin A B hAfin hBfin (fun _ h ↦ h.1) (fun _ h ↦ h.1) hdisj
    have hxU : x ∈ ⋃ U ∈ Ffin, p U := hFcov ▸ mem_univ x
    obtain ⟨U, hUF, hxp⟩ := mem_iUnion₂.mp hxU
    obtain ⟨K, hKF, rfl⟩ := hFsub U hUF
    by_cases hpK : p Kᶜ = Kᶜ
    · have hxK : x ∈ K := mem_iInter₂.mp hxA K ⟨hKF, hUF, hpK⟩
      rw [hpK] at hxp
      exact hxp hxK
    · have hpK' : p Kᶜ = K := by
        rcases hp Kᶜ ⟨K, hKF, rfl⟩ with h1 | h2
        · exact (hpK h1).elim
        · simpa [compl_compl] using h2
      have hxKc : x ∈ Kᶜ := mem_iInter₂.mp hxB K ⟨hKF, hUF, hpK⟩
      rw [hpK'] at hxp
      exact hxKc hxp
  · intro h 𝒰 hUopen hUcov
    let ℱ : Set (Set X) := compl '' 𝒰
    have hFcl : ∀ F ∈ ℱ, IsClosed F := by
      rintro _ ⟨U, hU, rfl⟩; exact (hUopen U hU).isClosed_compl
    have hInter : ¬(⋂₀ ℱ).Nonempty := by
      rintro ⟨x, hx⟩
      have hxU : x ∈ ⋃₀ 𝒰 := hUcov ▸ mem_univ x
      obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hxU
      exact hx Uᶜ ⟨U, hU, rfl⟩ hxU
    have hnot : ¬∀ A B : Set (Set X), A.Finite → B.Finite → A ⊆ ℱ → B ⊆ ℱ →
        Disjoint A B → ((⋂ F ∈ A, F) ∩ (⋂ G ∈ B, Gᶜ)).Nonempty :=
      fun hall ↦ hInter (h ℱ hFcl hall)
    push Not at hnot
    obtain ⟨A, B, hAfin, hBfin, hAsub, hBsub, hdisj, hempty⟩ := hnot
    let p : Set X → Set X := fun U ↦ if Uᶜ ∈ A then U else Uᶜ
    refine ⟨p, fun U _ ↦ by dsimp only [p]; split_ifs <;> simp,
      (hAfin.union hBfin).image compl |>.toFinset, ?_, ?_⟩
    · intro U hU
      rw [Set.Finite.mem_toFinset] at hU
      obtain ⟨K, hK, rfl⟩ := hU
      rcases hK with hKA | hKB
      · obtain ⟨V, hV, hVK⟩ := hAsub hKA
        rw [← hVK, compl_compl]
        exact hV
      · obtain ⟨V, hV, hVK⟩ := hBsub hKB
        rw [← hVK, compl_compl]
        exact hV
    · ext x
      simp only [mem_iUnion, mem_univ, iff_true]
      by_contra hall
      push Not at hall
      have hxA : x ∈ ⋂ F ∈ A, F := mem_iInter₂.mpr fun K hK ↦ by
        have hmem : Kᶜ ∈ ((hAfin.union hBfin).image compl).toFinset := by
          rw [Set.Finite.mem_toFinset]
          exact ⟨K, Or.inl hK, rfl⟩
        have hnotx := hall Kᶜ hmem
        simp only [p, compl_compl, hK, ↓reduceIte] at hnotx
        exact not_not.mp hnotx
      have hxB : x ∈ ⋂ G ∈ B, Gᶜ := mem_iInter₂.mpr fun K hK ↦ by
        have hmem : Kᶜ ∈ ((hAfin.union hBfin).image compl).toFinset := by
          rw [Set.Finite.mem_toFinset]
          exact ⟨K, Or.inr hK, rfl⟩
        have hnotx := hall Kᶜ hmem
        have hnotA : K ∉ A := Set.disjoint_right.mp hdisj hK
        simp only [p, compl_compl, hnotA, ↓reduceIte] at hnotx
        exact hnotx
      have hne : ((⋂ F ∈ A, F) ∩ (⋂ G ∈ B, Gᶜ)).Nonempty := ⟨x, hxA, hxB⟩
      rw [hempty] at hne
      exact not_nonempty_empty hne

private theorem isWeaklyPerfectSpace_rp2_iff_opit {X : Type*} [TopologicalSpace X] :
    RecentProgress2.IsWeaklyPerfectSpace X ↔ Opit2Ch01To17.IsWeaklyPerfectSpace X := by
  constructor
  · intro h F hF
    obtain ⟨G, hG, hGF, hFG⟩ := h F hF
    exact ⟨G, hG, hGF, Subset.antisymm (hF.closure_subset_iff.mpr hGF) hFG⟩
  · intro h F hF
    obtain ⟨G, hG, hGF, hEq⟩ := h F hF
    exact ⟨G, hG, hGF, hEq.ge⟩

public section

/-- `TBE-OP-0148` is equivalent to `TBE-OP-0048`. -/
theorem op0148_iff_op0048 :
    PearlTopologyProceedings2.ArhangelskiiP26ChImpliesCompactCountablyTightNotSequential ↔
      PearlTopologyProceedings1.PearlClassic6ChImpliesCompactCtNonSequential :=
  Iff.rfl

/-- `TBE-OP-0278` is equivalent to the negation of `TBE-OP-0130`. -/
theorem op0278_iff_not_op0130 :
    BetaNatAndUltrafilters.ZfcNonseparableExtremallyDisconnectedImageBetaNatRemainder ↔
      ¬SetTheoreticFlagship.DowExtremallyDisconnectedImageBetaNat := by
  constructor
  · rintro ⟨Y, _, _, hT2, hED, hNS, hf⟩ hDow
    exact hNS (hDow Y hT2 hED hf)
  · intro hNot
    have h1 : ¬∀ (X : Type) [TopologicalSpace X], T2Space X → ExtremallyDisconnected X →
        (∃ f : BetaNatRemainder → X, Continuous f ∧ Function.Surjective f) →
        SeparableSpace X := hNot
    push Not at h1
    obtain ⟨Y, inst, hT2, hED, ⟨f, hfC, hfS⟩, hNS⟩ := h1
    have : CompactSpace BetaNatRemainder := compactSpace_betaNatRemainder
    have hC : CompactSpace Y :=
      ⟨by rw [← hfS.range_eq]; exact isCompact_range hfC⟩
    exact ⟨Y, inst, hC, hT2, hED, hNS, f, hfC, hfS⟩

/-- `TBE-OP-0294` is equivalent to the negation of `TBE-OP-0195`. -/
theorem op0294_iff_not_op0195 :
    QagtPartQ2.ArhangelskiiBetaNatImageOfHomogeneous ↔
      ¬PearlTopologyProceedings1.PearlC03CompactMappingOntoBetaNatNonHomogeneous := by
  let e := stoneCechNatHomeomorph
  constructor
  · rintro ⟨H, _, f, hC, hT2, hHom, hfC, hfS⟩ hNot
    exact hNot H hC hT2
      ⟨e.symm ∘ f, e.symm.continuous.comp hfC, e.symm.surjective.comp hfS⟩ hHom
  · intro hNot
    have h1 : ¬∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
        (∃ f : X → Ultrafilter ℕ, Continuous f ∧ Function.Surjective f) →
        ¬IsHomogeneousSpace X := hNot
    push Not at h1
    obtain ⟨H, inst, hC, hT2, ⟨f, hfC, hfS⟩, hHom⟩ := h1
    exact ⟨H, inst, e ∘ f, hC, hT2, hHom, e.continuous.comp hfC, e.surjective.comp hfS⟩

/-- `TBE-OP-0789` is equivalent to `TBE-OP-0195`. -/
theorem op0789_iff_op0195 :
    PearlTopologyProceedings2.RudinD23CompactMappingOntoBetaNatNonhomogeneous ↔
      PearlTopologyProceedings1.PearlC03CompactMappingOntoBetaNatNonHomogeneous := by
  let e := stoneCechNatHomeomorph
  constructor
  · intro h X _ hC hT2 ⟨f, hfC, hfS⟩
    exact h X hC hT2 ⟨e ∘ f, e.continuous.comp hfC, e.surjective.comp hfS⟩
  · intro h X _ hC hT2 ⟨f, hfC, hfS⟩
    exact h X hC hT2 ⟨e.symm ∘ f, e.symm.continuous.comp hfC, e.symm.surjective.comp hfS⟩

/-- `TBE-OP-0712` is equivalent to the negation of `TBE-OP-0707`. -/
theorem op0712_iff_not_op0707 :
    Opit2Ch57To70.PasynkovHomogeneousCompactIndEqLargeInd ↔
      ¬Opit1GeneralContinuaAlgCp.PolHomogeneousCompactIndEqLargeInd := by
  constructor
  · rintro h ⟨X, _, n, hC, hT2, hHom, hind, hInd⟩
    exact hInd ((h X hC hT2 hHom n).mp hind)
  · intro hNot X _ hC hT2 hHom n
    constructor
    · intro hind
      by_contra hInd
      exact hNot ⟨X, inferInstance, n, hC, hT2, hHom, hind, hInd⟩
    · exact smallInductiveDimLe_of_largeInductiveDimLe n

/-- `TBE-OP-0929` is equivalent to `TBE-OP-0720`. -/
theorem op0929_iff_op0720 :
    Opit1GeneralContinuaAlgCp.RogersTypeTwoCurveInverseLimitMengerCoverings ↔
      PearlTopologyProceedings2.Lewis88RogersTypeTwoCurveInverseLimitMengerCoveringMaps := by
  constructor
  · intro h X _ hT
    obtain ⟨f, hf, hEq⟩ := h X hT
    exact ⟨f, fun n ↦ isCoveringMap_opit_iff_pearl.mp (hf n), hEq⟩
  · intro h X _ hT
    obtain ⟨f, hf, hEq⟩ := h X hT
    exact ⟨f, fun n ↦ isCoveringMap_opit_iff_pearl.mpr (hf n), hEq⟩

/-- `TBE-OP-1017` is equivalent to `TBE-OP-0400`. -/
theorem op1017_iff_op0400 :
    PearlTopologyProceedings1.PearlH36ZeroDimCompactProductFactorHomogeneous ↔
      Opit1GeneralContinuaAlgCp.KunenEveryZdCompactumFactorOfHomogeneous := by
  constructor
  · intro h X _ _ hC hT2 hZD
    obtain ⟨Y, inst, hne, hCY, hT2Y, hHom⟩ := h X hC hT2 hZD
    exact ⟨Y, inst, hne, hCY, hT2Y,
      isHomogeneousSpace_of_homeomorph (Homeomorph.prodComm Y X) hHom⟩
  · intro h Y _ hC hT2 hZD
    by_cases hne : Nonempty Y
    · obtain ⟨X, inst, hneX, hCX, hT2X, hHom⟩ := h Y hne hC hT2 hZD
      exact ⟨X, inst, hneX, hCX, hT2X,
        isHomogeneousSpace_of_homeomorph (Homeomorph.prodComm Y X) hHom⟩
    · refine ⟨PUnit, inferInstance, ⟨PUnit.unit⟩, inferInstance, inferInstance, ?_⟩
      intro x _
      exact (hne ⟨x.2⟩).elim

/-- `TBE-OP-1999` is equivalent to `TBE-OP-0315`. -/
theorem op1999_iff_op0315 :
    RecentProgress2.TkachenkoContinuousHomImageRFactorizableIsRFactorizable ↔
      ArhangelskiiTkachenkoGroups2.HomomorphicImageRFactorizableGroupRFactorizable :=
  Iff.rfl

/-- `TBE-OP-2921` is equivalent to `TBE-OP-0337`. -/
theorem op2921_iff_op0337 :
    PearlTopologyProceedings2.Lewis112RogersWeakChainabilityIsWhitneyProperty ↔
      HoustonAndNadlerContinua.KatoWeakChainabilityIsWhitneyProperty :=
  ⟨fun h X _ μ hWC hW t ht hex ↦ h X μ t hWC hW ht hex,
   fun h X _ μ t hWC hW ht hex ↦ h X μ hWC hW t ht hex⟩

/-- `TBE-OP-1569` is equivalent to the negation of `TBE-OP-0451`. -/
theorem op1569_iff_not_op0451 :
    RecentProgress2.ArhangelskiiZfcNonmetrizableRaikovCompleteFrechetGroup ↔
      ¬ArhangelskiiTkachenkoGroups1.At361RaikovCompleteFrechetGroupMetrizable := by
  constructor
  · rintro ⟨G, _, _, hRC, hFU, hNM⟩ hAll
    exact hNM (hAll G hRC hFU)
  · intro hNot
    have h1 : ¬∀ (G : Type) [Group G] [TopologicalSpace G],
        IsRaikovCompleteGroup G → FrechetUrysohnSpace G → MetrizableSpace G := hNot
    push Not at h1
    exact h1

/-- `TBE-OP-0969` is equivalent to `TBE-OP-0739`. -/
theorem op0969_iff_op0739 :
    PearlTopologyProceedings2.OxfordArhangelskiiDiscretelyLindelofLocallyCompactIsLindelof ↔
      Opit2Ch18To37.ArhangelskiiLocallyCompactDiscretelyLindelofIsLindelof :=
  ⟨fun h X _ hT2 hLC hDL ↦ h X hLC hT2 hDL,
   fun h X _ hLC hT2 hDL ↦ h X hT2 hLC hDL⟩

/-- `TBE-OP-1263` is equivalent to `TBE-OP-0779`. -/
theorem op1263_iff_op0779 :
    Opit1SetTheoretic.VaughanVanDouwenCompactCClosedSequential ↔
      EncyclopediaAndHandbook.IsmailNyikosCountablyCompactClosedEquivSequentialZfc :=
  Iff.rfl

/-- `TBE-OP-2928` is equivalent to `TBE-OP-0916`. -/
theorem op2928_iff_op0916 :
    PearlTopologyProceedings2.Lewis13OpenImageOfCircleLikeIsChainableOrCircleLike ↔
      HoustonAndNadlerContinua.FugateOpenImageCircleLikeIsCircleOrArcLike :=
  ⟨fun h X Y _ _ f hCL hMC hfC hfO hfS ↦ (h X Y f hCL hMC hfC hfO hfS).symm,
   fun h X Y _ _ f hCL hMC hfC hfO hfS ↦ (h X Y f hCL hMC hfC hfO hfS).symm⟩

/-- `TBE-OP-2538` is equivalent to `TBE-OP-0976`. -/
theorem op2538_iff_op0976 :
    CardinalInvariantsAndPartitions.FirstCountablePointCountableBaseReflection ↔
      SetTheoreticFlagship.BaloghPointCountableBaseReflection :=
  Iff.rfl

/-- `TBE-OP-4409` is equivalent to `TBE-OP-2846`. -/
theorem op4409_iff_op2846 :
    ArhangelskiiTkachenkoGroups2.ArbitraryProductBoundedSetsParatopologicalGroups ↔
      QagtPartQ1.SanchisParatopGroupProductBoundedSubsets :=
  ⟨fun h ι G _ _ B hB ↦ h ι G B fun i ↦ ⟨(hB i).2.1, (hB i).1, (hB i).2.2⟩,
   fun h ι G _ _ B hB ↦ h ι G B fun i ↦ ⟨(hB i).2.1, (hB i).1, (hB i).2.2⟩⟩

/-- `TBE-OP-3839` is equivalent to the negation of `TBE-OP-1042`. -/
theorem op3839_iff_not_op1042 :
    PearlTopologyProceedings2.OxfordMatveev5HausdorffInverselyCompactNotCompact ↔
      ¬Opit2Ch57To70.GeorgeMasonHausdorffInverselyCompactIsCompact := by
  constructor
  · rintro ⟨X, _, hT2, hIC, hNC⟩ hAll
    exact hNC (hAll X hT2 (isInverselyCompact_pearl_iff_opit.mp hIC))
  · intro hNot
    have h1 : ¬∀ (X : Type) [TopologicalSpace X],
        T2Space X → Opit2Ch57To70.IsInverselyCompact X → CompactSpace X := hNot
    push Not at h1
    obtain ⟨X, inst, hT2, hIC, hNC⟩ := h1
    exact ⟨X, inst, hT2, isInverselyCompact_pearl_iff_opit.mpr hIC, hNC⟩

/-- `TBE-OP-1866` is equivalent to `TBE-OP-1094`. -/
theorem op1866_iff_op1094 :
    Opit1MobiOrderedCpMauldin.CountableTightnessClosedInCountablyTightTvs ↔
      TkachukCpOpenProblems.CountablyTightClosedEmbedsInCountablyTightTvs :=
  Iff.rfl

/-- `TBE-OP-2927` is equivalent to `TBE-OP-1206`. -/
theorem op2927_iff_op1206 :
    PearlTopologyProceedings2.Lewis136BellamyPlanarHiEmbedsTwoPseudoArcs ↔
      Opit2Ch18To37.BellamyPlanarHiEmbedsProductTwoPseudoArcs :=
  ⟨fun h X _ hMC hHI hP ↦ h X hMC hP hHI,
   fun h X _ hMC hP hHI ↦ h X hMC hHI hP⟩

/-- `TBE-OP-1868` is equivalent to `TBE-OP-1449`. -/
theorem op1868_iff_op1449 :
    Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCountablyTightTvs ↔
      TkachukCpOpenProblems.CountablyTightEmbedsInCountablyTightTvs :=
  Iff.rfl

/-- `TBE-OP-3479` is equivalent to `TBE-OP-1802`. -/
theorem op3479_iff_op1802 :
    PearlTopologyProceedings2.RudinF9NormalProductClassClosedUnderClosedMapsParacompactPSpace ↔
      EncyclopediaAndHandbook.RudinStarbirdClosedImageNormalProductParacompactP := by
  constructor
  · intro h X Y T _ _ _ f hT2X hT2Y hP hN hfC hfS hfCl
    have : NormalSpace (X × T) := hN
    have : NormalSpace (T × X) := (Homeomorph.prodComm T X).isClosedEmbedding.normalSpace
    have : NormalSpace (T × Y) := h T X Y f hP hT2X hT2Y inferInstance hfC hfCl hfS
    exact (Homeomorph.prodComm Y T).isClosedEmbedding.normalSpace
  · intro h X Y Z _ _ _ f hP hT2Y hT2Z hN hfC hfCl hfS
    have : NormalSpace (X × Y) := hN
    have : NormalSpace (Y × X) := (Homeomorph.prodComm Y X).isClosedEmbedding.normalSpace
    have : NormalSpace (Z × X) := h Y Z X f hT2Y hT2Z hP inferInstance hfC hfS hfCl
    exact (Homeomorph.prodComm X Z).isClosedEmbedding.normalSpace

/-- `TBE-OP-2488` is equivalent to `TBE-OP-2080`. -/
theorem op2488_iff_op2080 :
    Opit2Ch18To37.CharatonikPrajsArForHereditarilyUnicoherentIsTreeLike ↔
      PearlTopologyProceedings2.PrajsArForHereditarilyUnicoherentIsTreeLike :=
  Iff.rfl

/-- `TBE-OP-3638` is equivalent to `TBE-OP-2495`. -/
theorem op3638_iff_op2495 :
    PearlTopologyProceedings2.Lewis100BellamyArcwiseConnectedHomogeneousSmallCircles ↔
      Opit2Ch18To37.LumArcwiseConnectedHomogeneousSmallSimpleClosedCurves :=
  ⟨fun h X _ hMC hHom hAC hNC ↦ h X hMC hAC hHom hNC,
   fun h X _ hMC hAC hHom hNC ↦ h X hMC hHom hAC hNC⟩

/-- `TBE-OP-3692` is equivalent to `TBE-OP-2691`. -/
theorem op3692_iff_op2691 :
    Opit1SetTheoretic.WatsonParaLindelofScreenableNormalParacompact ↔
      PearlTopologyProceedings2.NyikosSurveyWatson111ParaLindelofScreenableNormalParacompact :=
  ⟨fun h X _ hPL hSc hN hT1 ↦ h X hN hT1 hPL hSc,
   fun h X _ hN hT1 hPL hSc ↦ h X hPL hSc hN hT1⟩

/-- `TBE-OP-3851` is equivalent to `TBE-OP-3460`. -/
theorem op3851_iff_op3460 :
    RecentProgress2.BennettLutzerWeaklyPerfectGOHereditarilyWeaklyPerfect ↔
      Opit2Ch01To17.BennettHeathLutzerWeaklyPerfectGOHereditary :=
  ⟨fun h X _ hGO hWP Y ↦
      isWeaklyPerfectSpace_rp2_iff_opit.mp (h X Y hGO (isWeaklyPerfectSpace_rp2_iff_opit.mpr hWP)),
   fun h X _ Y hGO hWP ↦
      isWeaklyPerfectSpace_rp2_iff_opit.mpr (h X hGO (isWeaklyPerfectSpace_rp2_iff_opit.mp hWP) Y)⟩

end

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv3
