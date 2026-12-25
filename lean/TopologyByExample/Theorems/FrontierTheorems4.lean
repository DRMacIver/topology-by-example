/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IndiscreteBlowUps
public import TopologyByExample.Theorems.ArtinianQuotient
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.CompactCircleCriteria
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CurveHomologyTransfer
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.FrontierTheorems2
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.KnasterQuotient
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.LeafBundle027
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.QuotientCoverProperties
public import TopologyByExample.Theorems.QuotientCoverTests
public import TopologyByExample.Theorems.QuotientDimensionOne
public import TopologyByExample.Theorems.QuotientFunctionSets
public import TopologyByExample.Theorems.QuotientImplicationsMore
public import TopologyByExample.Theorems.QuotientLocalHomotopy
public import TopologyByExample.Theorems.QuotientPointProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin060
import Mathlib.Tactic.TypeStar

/-!
# Round 2 frontier implications and operator transfers

Proves ZFC implications and operator transfers discovered during frontier
evaluation auditing:

1. Anticompact normal spaces are semilocally simply connected (without `T₁`),
   via a normality focal-point lemma on finite connected subsets.
2. Completely normal locally finite spaces are meta-Lindelöf.
3. No nonempty space has both a compact open basis and local `[0, ∞)` charts.
4. A space with a dispersion point that is not `T_D` is finite.
5. `C`-spaces without nontrivial convergent sequences have the Scott topology,
   and Scott spaces without nontrivial convergent sequences are Alexandrov.
6. Lindelöf locally pseudometrizable spaces have density and weight at most `𝔠`.
7. Locally countable `R₀` spaces satisfy all `TotallyPathDisconnectedSpace`
   homotopy and homology consequences via the Kolmogorov quotient.
8. Noetherian spaces with a countable `k`-network are Markov Rothberger and
   countable-dimensional.
9. Countably compact `Gδ`-spaces have countable spread.
10. Homeomorphism-group transfer for `X ⊕ Y` with `X` discrete and `Y`
    without isolated points.
11. `KnasterQuotient.Space X` is an `ℵ₀`-space when `X` is countable discrete.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample

universe u v

/-! ### 1. Anticompact normal spaces are semilocally simply connected -/

section AnticompactNormal

variable {X : Type*} [TopologicalSpace X]

private theorem nonempty_inter_of_subset_closure_singleton [NormalSpace X]
    {C₁ C₂ : Set X} {x : X} (hC₁ : IsClosed C₁) (hC₂ : IsClosed C₂)
    (hne₁ : C₁.Nonempty) (hne₂ : C₂.Nonempty)
    (hsub₁ : C₁ ⊆ closure ({x} : Set X)) (hsub₂ : C₂ ⊆ closure ({x} : Set X)) :
    (C₁ ∩ C₂).Nonempty := by
  by_contra h
  have hd : Disjoint C₁ C₂ := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp h)
  obtain ⟨U₁, U₂, hU₁, hU₂, hCU₁, hCU₂, hUdis⟩ := normal_separation hC₁ hC₂ hd
  obtain ⟨c₁, hc₁⟩ := hne₁
  obtain ⟨c₂, hc₂⟩ := hne₂
  have hx₁ : x ∈ U₁ := by
    have := mem_closure_iff.mp (hsub₁ hc₁) U₁ hU₁ (hCU₁ hc₁)
    simpa using this
  have hx₂ : x ∈ U₂ := by
    have := mem_closure_iff.mp (hsub₂ hc₂) U₂ hU₂ (hCU₂ hc₂)
    simpa using this
  exact disjoint_left.mp hUdis hx₁ hx₂

private theorem exists_focal_point_of_finite_isPreconnected [NormalSpace X]
    {F : Set X} (hFfin : F.Finite) (hFne : F.Nonempty) (hFconn : IsPreconnected F) :
    ∃ z : X, ∀ a ∈ F, z ∈ closure ({a} : Set X) := by
  classical
  let Fs : Finset X := hFfin.toFinset
  let good : Finset (Finset X) :=
    Fs.powerset.filter fun S ↦ S.Nonempty ∧ (⋂ a ∈ (S : Set X), closure ({a} : Set X)).Nonempty
  obtain ⟨a₀, ha₀⟩ := hFne
  have ha₀mem : ({a₀} : Finset X) ∈ good := by
    refine Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr ?_, Finset.singleton_nonempty a₀, ?_⟩
    · intro x hx
      rw [Finset.mem_singleton.mp hx]
      exact hFfin.mem_toFinset.mpr ha₀
    · refine ⟨a₀, mem_iInter₂.mpr fun a ha ↦ ?_⟩
      have : a = a₀ := by simpa using ha
      rw [this]
      exact subset_closure (mem_singleton a₀)
  obtain ⟨S, hSgood, hSmax⟩ := Finset.exists_max_image good Finset.card ⟨{a₀}, ha₀mem⟩
  have hSsub : (S : Set X) ⊆ F := fun x hx ↦
    hFfin.mem_toFinset.mp (Finset.mem_powerset.mp (Finset.mem_filter.mp hSgood).1 hx)
  obtain ⟨hSne, hKinter⟩ := (Finset.mem_filter.mp hSgood).2
  by_cases hSF : (S : Set X) = F
  · obtain ⟨z, hz⟩ := hKinter
    exact ⟨z, fun a ha ↦ mem_iInter₂.mp hz a (hSF.symm ▸ ha)⟩
  · have hdiff_ne : (F \ (S : Set X)).Nonempty := by
      by_contra h
      exact hSF (Subset.antisymm hSsub (Set.sdiff_eq_empty.mp (not_nonempty_iff_eq_empty.mp h)))
    let U : Set X := ⋃ a ∈ (S : Set X), closure ({a} : Set X)
    let V : Set X := ⋃ b ∈ F \ (S : Set X), closure ({b} : Set X)
    have hUcl : IsClosed U := S.finite_toSet.isClosed_biUnion fun _ _ ↦ isClosed_closure
    have hVcl : IsClosed V :=
      (hFfin.sdiff (t := (S : Set X))).isClosed_biUnion fun _ _ ↦ isClosed_closure
    have hFsub : F ⊆ U ∪ V := fun x hx ↦ by
      by_cases hxS : x ∈ (S : Set X)
      · exact Or.inl (mem_biUnion hxS (subset_closure (mem_singleton x)))
      · exact Or.inr (mem_biUnion ⟨hx, hxS⟩ (subset_closure (mem_singleton x)))
    have hFU : (F ∩ U).Nonempty := by
      obtain ⟨a, ha⟩ := hSne
      exact ⟨a, hSsub ha, mem_biUnion ha (subset_closure (mem_singleton a))⟩
    have hFV : (F ∩ V).Nonempty := by
      obtain ⟨b, hb⟩ := hdiff_ne
      exact ⟨b, hb.1, mem_biUnion hb (subset_closure (mem_singleton b))⟩
    have hUV : (F ∩ (U ∩ V)).Nonempty := by
      by_contra h
      have hdis : Disjoint (F ∩ U) (F ∩ V) := disjoint_left.mpr fun x hxU hxV ↦
        h ⟨x, hxU.1, hxU.2, hxV.2⟩
      have hsubU : F ∩ Vᶜ ⊆ U := fun x ⟨hxF, hxV⟩ ↦ (hFsub hxF).resolve_right hxV
      have hsubV : F ∩ Uᶜ ⊆ V := fun x ⟨hxF, hxU⟩ ↦ (hFsub hxF).resolve_left hxU
      have := hFconn Vᶜ Uᶜ hVcl.isOpen_compl hUcl.isOpen_compl
        (fun x hx ↦ (hFsub hx).elim
          (fun hxU ↦ by
            by_cases hxV : x ∈ V
            · exact absurd ⟨x, hx, hxU, hxV⟩ h
            · exact Or.inl hxV)
          (fun hxV ↦ Or.inr (fun hxU ↦ h ⟨x, hx, hxU, hxV⟩)))
        (let ⟨a, haF, haU⟩ := hFU
         ⟨a, haF, fun haV ↦ h ⟨a, haF, haU, haV⟩⟩)
        (let ⟨b, hbF, hbV⟩ := hFV
         ⟨b, hbF, fun hbU ↦ h ⟨b, hbF, hbU, hbV⟩⟩)
      obtain ⟨x, hxF, hxV, hxU⟩ := this
      exact (hFsub hxF).elim hxU hxV
    obtain ⟨c, _, hcU, hcV⟩ := hUV
    obtain ⟨a, haS, hca⟩ := mem_iUnion₂.mp hcU
    obtain ⟨b, hbFS, hcb⟩ := mem_iUnion₂.mp hcV
    let K : Set X := ⋂ x ∈ (S : Set X), closure ({x} : Set X)
    have hKcl : IsClosed K := isClosed_biInter fun _ _ ↦ isClosed_closure
    have hKsub : K ⊆ closure ({a} : Set X) := biInter_subset_of_mem haS
    have hccl_sub : closure ({c} : Set X) ⊆ closure ({a} : Set X) :=
      closure_minimal (singleton_subset_iff.mpr hca) isClosed_closure
    obtain ⟨z, hzK, hzc⟩ := nonempty_inter_of_subset_closure_singleton hKcl isClosed_closure
      hKinter ⟨c, subset_closure (mem_singleton c)⟩ hKsub hccl_sub
    have hzb : z ∈ closure ({b} : Set X) :=
      closure_minimal (singleton_subset_iff.mpr hcb) isClosed_closure hzc
    have hbnotS : b ∉ S := hbFS.2
    have hS'good : insert b S ∈ good := by
      refine Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr ?_, Finset.insert_nonempty b S, ?_⟩
      · intro x hx
        rcases Finset.mem_insert.mp hx with rfl | hxS
        · exact hFfin.mem_toFinset.mpr hbFS.1
        · exact Finset.mem_powerset.mp (Finset.mem_filter.mp hSgood).1 hxS
      · refine ⟨z, mem_iInter₂.mpr fun x hx ↦ ?_⟩
        rcases Finset.mem_insert.mp (by simpa using hx) with rfl | hxS
        · exact hzb
        · exact mem_iInter₂.mp hzK x hxS
    have hle := hSmax (insert b S) hS'good
    rw [Finset.card_insert_of_notMem hbnotS] at hle
    omega

/-- Every anticompact normal space is semilocally simply connected (without assuming `T₁`). -/
theorem semilocallySimplyConnected_of_anticompact_of_normal
    [AnticompactSpace X] [NormalSpace X] : LocalHomotopy.SemiSimple X := by
  classical
  intro x
  refine ⟨univ, Filter.univ_mem, fun p _ ↦ ?_⟩
  let F : Set X := range p
  have hFfin : F.Finite := AnticompactSpace.finite_of_isCompact F (isCompact_range p.continuous)
  obtain ⟨z, hz⟩ := exists_focal_point_of_finite_isPreconnected
    hFfin ⟨x, 0, p.source⟩ (isPreconnected_range p.continuous)
  have hzx : z ∈ closure ({x} : Set X) := hz x ⟨0, p.source⟩
  -- Reparametrize `p` to `p'`, constant `x` on `[0, 1/2] ∪ [3/4, 1]`.
  let p' : Path x x := (Path.refl x).trans (p.trans (Path.refl x))
  have hp_hom : p.Homotopic p' := by
    have h1 : (p.trans (Path.refl x)).Homotopic p := Path.Homotopic.trans_refl p
    have h2 : p'.Homotopic (p.trans (Path.refl x)) := Path.Homotopic.refl_trans _
    exact (h2.trans h1).symm
  have hp'_end : ∀ t : I, (t : ℝ) ≤ 1 / 2 ∨ 3 / 4 ≤ (t : ℝ) → p' t = x := by
    intro t ht
    change ((Path.refl x).trans (p.trans (Path.refl x))) t = x
    rw [Path.trans_apply]
    split_ifs with h1
    · rfl
    · rw [Path.trans_apply]
      split_ifs with h2
      · have ht34 : (t : ℝ) = 3 / 4 := by
          rcases ht with hle | hge
          · linarith
          · linarith
        have harg : (⟨2 * (2 * (t : ℝ) - 1), by constructor <;> linarith⟩ : I) = 1 :=
          Subtype.ext (by change 2 * (2 * (t : ℝ) - 1) = 1; linarith)
        rw [show (⟨2 * (2 * (t : ℝ) - 1), _⟩ : I) = 1 from harg, p.target]
      · rfl
  have hp'_mem : ∀ t : I, p' t ∈ F := by
    intro t
    by_cases h1 : (t : ℝ) ≤ 1 / 2
    · rw [hp'_end t (Or.inl h1)]; exact ⟨0, p.source⟩
    · by_cases h2 : 3 / 4 ≤ (t : ℝ)
      · rw [hp'_end t (Or.inr h2)]; exact ⟨0, p.source⟩
      · have hval : p' t = p ⟨2 * (2 * (t : ℝ) - 1), by constructor <;> linarith⟩ := by
          change ((Path.refl x).trans (p.trans (Path.refl x))) t = _
          rw [Path.trans_apply]
          have h1' : ¬ (t : ℝ) ≤ 1 / 2 := h1
          rw [dite_eq_right h1', Path.trans_apply]
          have h2' : 2 * (t : ℝ) - 1 ≤ 1 / 2 := by linarith
          rw [dite_eq_left h2']
        exact ⟨_, hval.symm⟩
  let rect : Set (I × I) := {st | (1 / 2 : ℝ) ≤ (st.2 : ℝ) ∧ (st.2 : ℝ) ≤ 3 / 4}
  have hrect_cl : ∀ A : Set I, IsClosed A → IsClosed {st : I × I | st.1 ∈ A ∧ st ∈ rect} :=
    fun A hA ↦ (hA.preimage continuous_fst).inter
      ((isClosed_le continuous_const (continuous_subtypeVal.comp continuous_snd)).inter
        (isClosed_le (continuous_subtypeVal.comp continuous_snd) continuous_const))
  let q : Path x x :=
    { toFun := fun t ↦ if (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4 then z else x
      continuous_toFun := by
        rw [continuous_def]
        intro U hU
        by_cases hzU : z ∈ U
        · have hxU : x ∈ U := by
            obtain ⟨w, hw, hwx⟩ := mem_closure_iff.mp hzx U hU hzU
            have : w = x := hwx
            exact this ▸ hw
          convert isOpen_univ (X := I) using 1
          ext t; simp only [mem_preimage, mem_univ, iff_true]
          split_ifs <;> assumption
        · have hpre : (fun t : I ↦ if (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4 then z else x) ⁻¹' U =
              if x ∈ U then {t : I | (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4}ᶜ else ∅ := by
            ext t
            change (if (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4 then z else x) ∈ U ↔ _
            by_cases ht : (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4
            · rw [ite_eq_left ht]
              by_cases hxU : x ∈ U
              · simp only [hxU, ↓reduceIte, mem_compl_iff, mem_ofPred_eq, ht.1, ht.2, and_self,
                  not_true_eq_false, iff_false]; exact hzU
              · simp only [hxU, ↓reduceIte, mem_empty_iff_false, iff_false]; exact hzU
            · rw [ite_eq_right ht]
              by_cases hxU : x ∈ U
              · simp only [hxU, ↓reduceIte, mem_compl_iff, mem_ofPred_eq, ht, not_false_eq_true]
              · simp only [hxU, ↓reduceIte, mem_empty_iff_false]
          rw [hpre]
          split_ifs
          · exact ((isClosed_le continuous_const continuous_subtypeVal).inter
              (isClosed_le continuous_subtypeVal continuous_const)).isOpen_compl
          · exact isOpen_empty
      source' := by norm_num
      target' := by norm_num }
  have h1 : p'.Homotopic q := by
    refine ⟨{ toFun := fun st ↦
                  if (1 / 2 : ℝ) ≤ (st.1 : ℝ) ∧ st ∈ rect then z else p' st.2
              continuous_toFun := by
                rw [continuous_def]
                intro U hU
                by_cases hzU : z ∈ U
                · convert isOpen_univ (X := I × I) using 1
                  ext st; simp only [mem_preimage, mem_univ, iff_true]
                  split_ifs
                  · exact hzU
                  · obtain ⟨w, hw, hwe⟩ := mem_closure_iff.mp (hz _ (hp'_mem st.2)) U hU hzU
                    have : w = p' st.2 := hwe
                    exact this ▸ hw
                · have hpre : (fun st : I × I ↦
                      if (1 / 2 : ℝ) ≤ (st.1 : ℝ) ∧ st ∈ rect then z else p' st.2) ⁻¹' U =
                      (p' ∘ Prod.snd) ⁻¹' U ∩
                        {st : I × I | st.1 ∈ {s : I | (1 / 2 : ℝ) ≤ (s : ℝ)} ∧ st ∈ rect}ᶜ := by
                    ext st
                    change (if (1 / 2 : ℝ) ≤ (st.1 : ℝ) ∧ st ∈ rect then z else p' st.2) ∈ U ↔ _
                    by_cases hst : (1 / 2 : ℝ) ≤ (st.1 : ℝ) ∧ st ∈ rect
                    · rw [ite_eq_left hst]
                      simp only [mem_inter_iff, mem_preimage, Function.comp_apply, mem_compl_iff,
                        mem_ofPred_eq, hst.1, hst.2, and_self, not_true_eq_false, and_false,
                        iff_false]
                      exact hzU
                    · rw [ite_eq_right hst]
                      simp only [mem_inter_iff, mem_preimage, Function.comp_apply, mem_compl_iff,
                        mem_ofPred_eq, hst, not_false_eq_true, and_true]
                  rw [hpre]
                  exact (hU.preimage (p'.continuous.comp continuous_snd)).inter
                    (hrect_cl _ (isClosed_le continuous_const continuous_subtypeVal)).isOpen_compl
              map_zero_left := fun t ↦ by
                change (if (1 / 2 : ℝ) ≤ (0 : ℝ) ∧ (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4
                  then z else p' t) = p' t
                simp
              map_one_left := fun t ↦ by
                change (if (1 / 2 : ℝ) ≤ (1 : ℝ) ∧ (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4
                  then z else p' t) = if (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4 then z else x
                by_cases ht : (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4
                · simp only [ht, and_true, ↓reduceIte]
                  norm_num
                · have hnot : (t : ℝ) ≤ 1 / 2 ∨ 3 / 4 ≤ (t : ℝ) := by
                    by_contra hc; push Not at hc; exact ht ⟨hc.1.le, hc.2.le⟩
                  simp only [ht, and_false, ↓reduceIte, hp'_end t hnot]
              prop' := fun s t ht ↦ by
                rcases ht with rfl | rfl
                · change (if (1 / 2 : ℝ) ≤ (s : ℝ) ∧ (1 / 2 : ℝ) ≤ (0 : ℝ) ∧ (0 : ℝ) ≤ 3 / 4
                    then z else p' 0) = p' 0
                  norm_num
                · change (if (1 / 2 : ℝ) ≤ (s : ℝ) ∧ (1 / 2 : ℝ) ≤ (1 : ℝ) ∧ (1 : ℝ) ≤ 3 / 4
                    then z else p' 1) = p' 1
                  norm_num }⟩
  have h2 : q.Homotopic (Path.refl x) := by
    refine ⟨{ toFun := fun st ↦
                  if (st.1 : ℝ) ≤ 1 / 2 ∧ st ∈ rect then z else x
              continuous_toFun := by
                rw [continuous_def]
                intro U hU
                by_cases hzU : z ∈ U
                · have hxU : x ∈ U := by
                    obtain ⟨w, hw, hwx⟩ := mem_closure_iff.mp hzx U hU hzU
                    have : w = x := hwx
                    exact this ▸ hw
                  convert isOpen_univ (X := I × I) using 1
                  ext st; simp only [mem_preimage, mem_univ, iff_true]
                  split_ifs <;> assumption
                · have hpre : (fun st : I × I ↦
                      if (st.1 : ℝ) ≤ 1 / 2 ∧ st ∈ rect then z else x) ⁻¹' U =
                      (if x ∈ U then univ else ∅) ∩
                        {st : I × I | st.1 ∈ {s : I | (s : ℝ) ≤ 1 / 2} ∧ st ∈ rect}ᶜ := by
                    ext st
                    change (if (st.1 : ℝ) ≤ 1 / 2 ∧ st ∈ rect then z else x) ∈ U ↔ _
                    by_cases hst : (st.1 : ℝ) ≤ 1 / 2 ∧ st ∈ rect
                    · rw [ite_eq_left hst]
                      simp only [mem_inter_iff, mem_compl_iff, mem_ofPred_eq, hst.1, hst.2,
                        and_self, not_true_eq_false, and_false, iff_false]
                      exact hzU
                    · rw [ite_eq_right hst]
                      by_cases hxU : x ∈ U
                      · simp only [hxU, ↓reduceIte, mem_inter_iff, mem_univ, mem_compl_iff,
                          mem_ofPred_eq, hst, not_false_eq_true, and_self]
                      · simp only [hxU, ↓reduceIte, mem_inter_iff, mem_empty_iff_false, false_and]
                  rw [hpre]
                  split_ifs
                  · exact isOpen_univ.inter
                      (hrect_cl _ (isClosed_le continuous_subtypeVal continuous_const)).isOpen_compl
                  · simp
              map_zero_left := fun t ↦ by
                change (if (0 : ℝ) ≤ 1 / 2 ∧ (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4
                  then z else x) = if (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4 then z else x
                norm_num
              map_one_left := fun t ↦ by
                change (if (1 : ℝ) ≤ 1 / 2 ∧ (1 / 2 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ 3 / 4
                  then z else x) = x
                norm_num
              prop' := fun s t ht ↦ by
                rcases ht with rfl | rfl
                · change (if (s : ℝ) ≤ 1 / 2 ∧ (1 / 2 : ℝ) ≤ (0 : ℝ) ∧ (0 : ℝ) ≤ 3 / 4
                    then z else x) = q 0
                  norm_num [q]
                · change (if (s : ℝ) ≤ 1 / 2 ∧ (1 / 2 : ℝ) ≤ (1 : ℝ) ∧ (1 : ℝ) ≤ 3 / 4
                    then z else x) = q 1
                  norm_num [q] }⟩
  exact hp_hom.trans (h1.trans h2)

end AnticompactNormal

/-! ### 2. Completely normal locally finite spaces are meta-Lindelöf -/

section CompletelyNormalLocallyFinite

variable {X : Type*} [TopologicalSpace X]

/-- Every completely normal locally finite space is meta-Lindelöf (without `T₀` or `T₁`). -/
theorem metaLindelof_of_completelyNormal_of_locallyFinite
    [CompletelyNormalSpace X] [LocallyFiniteSpace X] : MetaLindelofSpace X := by
  classical
  have hmin : ∀ x : X, ∃ M : Set X, IsOpen M ∧ x ∈ M ∧ M.Finite ∧
      ∀ U : Set X, IsOpen U → x ∈ U → M ⊆ U := by
    intro x
    obtain ⟨F, hFnhds, hFfin⟩ := LocallyFiniteSpace.out x
    let F' : Set X := interior F
    have hF'open : IsOpen F' := isOpen_interior
    have hxF' : x ∈ F' := mem_interior_iff_mem_nhds.mpr hFnhds
    have hF'fin : F'.Finite := hFfin.subset interior_subset
    let M : Set X := ⋂₀ {U : Set X | IsOpen U ∧ x ∈ U ∧ U ⊆ F'}
    have hsub_fin : {U : Set X | IsOpen U ∧ x ∈ U ∧ U ⊆ F'}.Finite :=
      hF'fin.powerset.subset fun U hU ↦ hU.2.2
    refine ⟨M, hsub_fin.isOpen_sInter fun U hU ↦ hU.1,
      mem_sInter.mpr fun U hU ↦ hU.2.1,
      hF'fin.subset (sInter_subset_of_mem ⟨hF'open, hxF', subset_rfl⟩), ?_⟩
    intro U hU hxU
    have hmem : U ∩ F' ∈ {W : Set X | IsOpen W ∧ x ∈ W ∧ W ⊆ F'} :=
      ⟨hU.inter hF'open, ⟨hxU, hxF'⟩, inter_subset_right⟩
    exact (sInter_subset_of_mem hmem).trans inter_subset_left
  choose M hMopen hxM hMfin hMmin using hmin
  constructor
  intro U hUo hUcov
  have hpick : ∀ x : X, ∃ u ∈ U, x ∈ u := fun x ↦ mem_sUnion.mp (hUcov.symm ▸ mem_univ x)
  choose u huU hxu using hpick
  let V : Set (Set X) := range M
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, fun y ↦ ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact hMopen x
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨M x, ⟨x, rfl⟩, hxM x⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨u x, huU x, hMmin x (u x) (hUo _ (huU x)) (hxu x)⟩
  · -- For fixed y, sets M x containing y form a chain of finite sets.
    have hchain : ∀ x₁ x₂ : X, y ∈ M x₁ → y ∈ M x₂ → M x₁ ⊆ M x₂ ∨ M x₂ ⊆ M x₁ := by
      intro x₁ x₂ hy₁ hy₂
      by_contra h
      push Not at h
      have hdis1 : Disjoint (closure ({x₁} : Set X)) ({x₂} : Set X) := by
        rw [disjoint_singleton_right]
        intro hmem
        obtain ⟨w, hw, hwe⟩ := mem_closure_iff.mp hmem (M x₂) (hMopen x₂) (hxM x₂)
        have : x₁ ∈ M x₂ := by
          have : w = x₁ := by simpa using hwe
          rwa [← this]
        exact h.1 (hMmin x₁ (M x₂) (hMopen x₂) this)
      have hdis2 : Disjoint ({x₁} : Set X) (closure ({x₂} : Set X)) := by
        rw [disjoint_singleton_left]
        intro hmem
        obtain ⟨w, hw, hwe⟩ := mem_closure_iff.mp hmem (M x₁) (hMopen x₁) (hxM x₁)
        have : x₂ ∈ M x₁ := by
          have : w = x₂ := by simpa using hwe
          rwa [← this]
        exact h.2 (hMmin x₂ (M x₁) (hMopen x₁) this)
      obtain ⟨W₁, W₂, hW₁, hW₂, hx₁W, hx₂W, hWdis⟩ :=
        separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal hdis1 hdis2)
      have hx₁W' : x₁ ∈ W₁ := hx₁W (mem_singleton x₁)
      have hx₂W' : x₂ ∈ W₂ := hx₂W (mem_singleton x₂)
      have hyW₁ : y ∈ W₁ := hMmin x₁ W₁ hW₁ hx₁W' hy₁
      have hyW₂ : y ∈ W₂ := hMmin x₂ W₂ hW₂ hx₂W' hy₂
      exact disjoint_left.mp hWdis hyW₁ hyW₂
    have hinj : InjOn (fun v : Set X ↦ v.ncard) {v ∈ V | y ∈ v} := by
      rintro _ ⟨⟨x₁, rfl⟩, hy₁⟩ _ ⟨⟨x₂, rfl⟩, hy₂⟩ heq
      rcases hchain x₁ x₂ hy₁ hy₂ with hsub | hsub
      · exact eq_of_subset_of_ncard_le hsub heq.ge (hMfin x₂)
      · exact (eq_of_subset_of_ncard_le hsub heq.le (hMfin x₁)).symm
    have : Countable {v ∈ V | y ∈ v} :=
      Function.Injective.countable (f := fun v : {v ∈ V | y ∈ v} ↦ v.val.ncard)
        fun a b h ↦ Subtype.ext (hinj a.property b.property h)
    exact Set.to_countable _

end CompletelyNormalLocallyFinite

/-! ### 3. Compact open basis with local half-line charts forces empty space -/

section PrespectralHalfLine

variable {X : Type*} [TopologicalSpace X]

/-- No nonempty space has both a compact open basis and local `[0, ∞)` charts. -/
theorem isEmpty_of_prespectral_of_locallyHalfLine
    [PrespectralSpace X] (hC : LocalModels.Charts X (Set.Ici (0 : ℝ))) : IsEmpty X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨e, hxe⟩ : ∃ e : OpenPartialHomeomorph X (Set.Ici (0 : ℝ)), x ∈ e.source := hC.out x
  have hBasis : IsTopologicalBasis {K : Set X | IsOpen K ∧ IsCompact K} :=
    PrespectralSpace.isTopologicalBasis
  obtain ⟨K, ⟨hKopen, hKcomp⟩, hxK, hKsub⟩ :=
    hBasis.exists_subset_of_mem_open hxe e.open_source
  have hImgComp : IsCompact (e '' K) := hKcomp.image_of_continuousOn (e.continuousOn.mono hKsub)
  have hImgOpen : IsOpen (e '' K) := e.isOpen_image_of_subset_source hKopen hKsub
  have hImgClopen : IsClopen (e '' K) := ⟨hImgComp.isClosed, hImgOpen⟩
  have hne : (e '' K).Nonempty := ⟨e x, mem_image_of_mem e hxK⟩
  have : PreconnectedSpace (Set.Ici (0 : ℝ)) :=
    isPreconnected_iff_preconnectedSpace.mp isConnected_Ici.isPreconnected
  have huniv : e '' K = univ := by
    rcases isClopen_iff.mp hImgClopen with h0 | h1
    · exfalso; rw [h0] at hne; exact not_nonempty_empty hne
    · exact h1
  have hcomp_Ici : IsCompact (Set.Ici (0 : ℝ)) := by
    have : CompactSpace (Set.Ici (0 : ℝ)) := isCompact_univ_iff.mp (huniv ▸ hImgComp)
    exact isCompact_iff_compactSpace.mpr this
  exact not_bddAbove_Ici (0 : ℝ) hcomp_Ici.bddAbove

/-- Every space with both a compact open basis and local `[0, ∞)` charts is finite (empty). -/
theorem finite_of_prespectral_of_locallyHalfLine
    [PrespectralSpace X] (hC : LocalModels.Charts X (Set.Ici (0 : ℝ))) : Finite X := by
  have := isEmpty_of_prespectral_of_locallyHalfLine (X := X) hC
  infer_instance

end PrespectralHalfLine

/-! ### 4. Dispersion point and not `T_D` forces finiteness -/

section DispersionNotTD

variable {X : Type*} [TopologicalSpace X]

/-- A space with a dispersion point that fails `T_D` is finite (in fact has size 2). -/
theorem finite_of_hasDispersionPoint_of_not_tdSpace
    [hD : HasDispersionPoint X] (hnotTD : ¬ TDSpace X) : Finite X := by
  obtain ⟨p, hp⟩ := hD.exists_point
  have hTDcompl : TotallyDisconnectedSpace ({x : X // x ≠ p}) :=
    ⟨fun s _ hs ↦ by
      have := hp (Subtype.val '' s) (by rintro _ ⟨x, _, rfl⟩; exact x.property)
        (hs.image _ continuous_subtypeVal.continuousOn)
      intro a ha b hb
      exact Subtype.ext (this (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))⟩
  have hp_not_closed : ¬ IsClosed ({p} : Set X) := by
    intro hpc
    apply hnotTD
    refine ⟨fun y ↦ ?_⟩
    by_cases hy : y = p
    · rw [hy]
      exact hpc.isLocallyClosed
    · have hcl : IsClosed ({(⟨y, hy⟩ : {x : X // x ≠ p})} : Set ({x : X // x ≠ p})) :=
        isClosed_singleton
      rw [isClosed_induced_iff] at hcl
      obtain ⟨F, hFcl, hFeq⟩ := hcl
      exact ⟨({p} : Set X)ᶜ, F, hpc.isOpen_compl, hFcl, (Set.ext fun z ↦ ⟨fun hz ↦ by
        have hzp : z ≠ p := hz.1
        have hzmem : (⟨z, hzp⟩ : {x : X // x ≠ p}) ∈ Subtype.val ⁻¹' F := hz.2
        rw [hFeq] at hzmem
        exact congrArg Subtype.val hzmem,
      fun hz ↦ by
        have hzy : z = y := hz
        rw [hzy]
        refine ⟨hy, ?_⟩
        change (⟨y, hy⟩ : {x : X // x ≠ p}) ∈ Subtype.val ⁻¹' F
        rw [hFeq]; rfl⟩).symm⟩
  have hp_not_lc : ¬ IsLocallyClosed ({p} : Set X) := by
    intro hplc
    obtain ⟨U₀, F₀, hU₀, hF₀, hp_eq⟩ := hplc
    apply hnotTD
    refine ⟨fun y ↦ ?_⟩
    by_cases hy : y = p
    · rw [hy]; exact ⟨U₀, F₀, hU₀, hF₀, hp_eq⟩
    · have hcl : IsClosed ({(⟨y, hy⟩ : {x : X // x ≠ p})} : Set ({x : X // x ≠ p})) :=
        isClosed_singleton
      rw [isClosed_induced_iff] at hcl
      obtain ⟨F, hFcl, hFeq⟩ := hcl
      have hy_cl_compl : closure ({y} : Set X) ∩ ({p} : Set X)ᶜ ⊆ {y} := by
        rintro z ⟨hzcl, hzp⟩
        have hmem : (⟨z, hzp⟩ : {x : X // x ≠ p}) ∈ Subtype.val ⁻¹' F :=
          closure_minimal (by
            intro w hw
            have hwy : w = y := hw
            rw [hwy]
            change (⟨y, hy⟩ : {x : X // x ≠ p}) ∈ Subtype.val ⁻¹' F
            rw [hFeq]; rfl) hFcl hzcl
        rw [hFeq] at hmem
        exact congrArg Subtype.val hmem
      have hp_mem : p ∈ U₀ ∩ F₀ := by
        have h1 : p ∈ ({p} : Set X) := mem_singleton p
        exact hp_eq ▸ h1
      by_cases hpy : p ∈ closure ({y} : Set X)
      · have hyU₀ : y ∈ U₀ := by
          obtain ⟨w, hw, hwy⟩ := mem_closure_iff.mp hpy U₀ hU₀ hp_mem.1
          have : w = y := hwy
          rwa [← this]
        have hy_not_F₀ : y ∉ F₀ := fun h ↦ hy (by
          have : y ∈ ({p} : Set X) := hp_eq.symm ▸ ⟨hyU₀, h⟩
          exact this)
        exact ⟨F₀ᶜ, closure ({y} : Set X), hF₀.isOpen_compl, isClosed_closure,
          (Set.ext fun z ↦ ⟨by
              rintro ⟨hzF, hzcl⟩
              exact hy_cl_compl ⟨hzcl, fun h ↦ hzF (h ▸ hp_mem.2)⟩,
            fun hz ↦ by
              have hzy : z = y := hz
              rw [hzy]
              exact ⟨hy_not_F₀, subset_closure (mem_singleton y)⟩⟩).symm⟩
      · exact ⟨Set.univ, closure ({y} : Set X), isOpen_univ, isClosed_closure,
          (Set.ext fun z ↦ ⟨by
              rintro ⟨_, hzcl⟩
              exact hy_cl_compl ⟨hzcl, fun h ↦ hpy (h ▸ hzcl)⟩,
            fun hz ↦ by
              have hzy : z = y := hz
              rw [hzy]
              exact ⟨trivial, subset_closure (mem_singleton y)⟩⟩).symm⟩
  let S : Set X := closure ({p} : Set X) \ {p}
  have hSne : S.Nonempty := by
    by_contra h
    have heq : closure ({p} : Set X) = {p} :=
      Subset.antisymm (Set.sdiff_eq_empty.mp (not_nonempty_iff_eq_empty.mp h)) subset_closure
    exact hp_not_closed (heq ▸ isClosed_closure)
  have hU_hits_S : ∀ U : Set X, IsOpen U → p ∈ U → (U ∩ S).Nonempty := by
    intro U hU hpU
    by_contra h
    apply hp_not_lc
    exact ⟨U, closure ({p} : Set X), hU, isClosed_closure,
      (Set.ext fun z ↦ ⟨by
          rintro ⟨hzU, hzcl⟩
          by_contra hzp
          exact h ⟨z, hzU, hzcl, hzp⟩,
        fun hz ↦ by
          have hzp : z = p := hz
          rw [hzp]
          exact ⟨hpU, subset_closure (mem_singleton p)⟩⟩).symm⟩
  have hSpreconn : IsPreconnected S := by
    intro U V hU hV _ ⟨a, haS, haU⟩ ⟨b, hbS, hbV⟩
    have hpU : p ∈ U := by
      obtain ⟨w, hw, hwp⟩ := mem_closure_iff.mp haS.1 U hU haU
      have : w = p := hwp
      rwa [← this]
    have hpV : p ∈ V := by
      obtain ⟨w, hw, hwp⟩ := mem_closure_iff.mp hbS.1 V hV hbV
      have : w = p := hwp
      rwa [← this]
    obtain ⟨c, hcUV, hcS⟩ := hU_hits_S (U ∩ V) (hU.inter hV) ⟨hpU, hpV⟩
    exact ⟨c, hcS, hcUV.1, hcUV.2⟩
  have hSsub : S.Subsingleton := hp S (fun x hx ↦ hx.2) hSpreconn
  obtain ⟨q, hqS⟩ := hSne
  have hSeq : S = {q} := Subset.antisymm (fun x hx ↦ hSsub hx hqS) (singleton_subset_iff.mpr hqS)
  have hqp : q ≠ p := hqS.2
  have hinsep : Inseparable p q := by
    rw [inseparable_iff_forall_isOpen]
    intro U hU
    constructor
    · intro hpU
      obtain ⟨c, hcU, hcS⟩ := hU_hits_S U hU hpU
      have hcq : c = q := by rwa [hSeq, mem_singleton_iff] at hcS
      rwa [← hcq]
    · intro hqU
      obtain ⟨w, hw, hwp⟩ := mem_closure_iff.mp hqS.1 U hU hqU
      have : w = p := hwp
      rwa [← this]
  classical
  let f : X → {x : X // x ≠ p} := fun x ↦ if hx : x = p then ⟨q, hqp⟩ else ⟨x, hx⟩
  have hfcont : Continuous f := by
    rw [continuous_def]
    intro W hW
    rw [isOpen_induced_iff] at hW
    obtain ⟨V, hVopen, hVeq⟩ := hW
    have hpre : f ⁻¹' W = V := by
      ext x
      change f x ∈ W ↔ x ∈ V
      rw [← hVeq]
      change (f x).val ∈ V ↔ x ∈ V
      by_cases hx : x = p
      · rw [hx]; simp only [f, dite_true]; exact (hinsep.mem_open_iff hVopen).symm
      · simp [f, hx]
    rwa [hpre]
  have hfsurj : Function.Surjective f := fun ⟨y, hy⟩ ↦ ⟨y, by simp [f, hy]⟩
  have hcompl_preconn : PreconnectedSpace ({x : X // x ≠ p}) :=
    ⟨by rw [← hfsurj.range_eq]; exact isPreconnected_range hfcont⟩
  have hsub : Subsingleton ({x : X // x ≠ p}) :=
    ⟨fun a b ↦ hTDcompl.isTotallyDisconnected_univ Set.univ (subset_univ _)
      isPreconnected_univ (mem_univ a) (mem_univ b)⟩
  have hle : ∀ x : X, x = p ∨ x = q := fun x ↦ by
    by_cases hx : x = p
    · exact Or.inl hx
    · exact Or.inr (congrArg Subtype.val (hsub.elim ⟨x, hx⟩ ⟨q, hqp⟩))
  exact Finite.of_surjective (fun b : Bool ↦ bif b then p else q) fun x ↦
    (hle x).elim (fun h ↦ ⟨true, h.symm⟩) (fun h ↦ ⟨false, h.symm⟩)

end DispersionNotTD

/-! ### 5. C-spaces and Scott spaces without nontrivial convergent sequences -/

section DomainNoSeq

variable {X : Type*} [TopologicalSpace X]

/-- Every C-space without a nontrivial convergent sequence carries the Scott topology. -/
theorem scottTopologySpace_of_cSpace_of_not_hasNontrivialConvergentSequence
    [CSpace X] (h : ¬ HasNontrivialConvergentSequence X) : ScottTopologySpace X := by
  have : CSpace (SeparationQuotient X) := KolmogorovQuotient.cSpace_iff.mpr inferInstance
  have hq : ¬ HasNontrivialConvergentSequence (SeparationQuotient X) :=
    fun hs ↦ h (KolmogorovQuotient.hasNontrivialConvergentSequence hs)
  have : DSpace (SeparationQuotient X) := dSpace_of_not_hasNontrivialConvergentSequence hq
  exact KolmogorovQuotient.scottTopologySpace_iff.mp scottTopologySpace_of_cSpace_of_dSpace

/-- Every Scott space without a nontrivial convergent sequence is Alexandrov-discrete. -/
theorem alexandrovDiscrete_of_scott_of_not_hasNontrivialConvergentSequence
    [ScottTopologySpace X] (h : ¬ HasNontrivialConvergentSequence X) : AlexandrovDiscrete X := by
  have : ScottTopologySpace (SeparationQuotient X) :=
    KolmogorovQuotient.scottTopologySpace_iff.mpr inferInstance
  have hq : ¬ HasNontrivialConvergentSequence (SeparationQuotient X) :=
    fun hs ↦ h (KolmogorovQuotient.hasNontrivialConvergentSequence hs)
  have hQalex : AlexandrovDiscrete (SeparationQuotient X) := by
    refine ⟨fun S hS ↦ ?_⟩
    rw [ScottTopologySpace.isOpen_iff_isScottOpenSpec]
    refine ⟨subset_antisymm (fun y hy ↦ mem_sInter.mpr fun U hU ↦
        hy U ⟨hS U hU, sInter_subset_of_mem hU⟩) (subset_saturation _),
      fun D hDne hDdir s hlub hs ↦ ?_⟩
    · have hmax : ∃ m ∈ D, ∀ d ∈ D, SpecLE d m := by
        by_contra hnone
        push Not at hnone
        have hstep : ∀ d ∈ D, ∃ d' ∈ D, SpecLE d d' ∧ ¬ SpecLE d' d := fun d hd ↦ by
          obtain ⟨e, heD, hed⟩ := hnone d hd
          obtain ⟨d', hd'D, hdd', hed'⟩ := hDdir d hd e heD
          exact ⟨d', hd'D, hdd', fun hd'd ↦ hed
            (specLE_iff_specializes.mpr
              ((specLE_iff_specializes.mp hd'd).trans (specLE_iff_specializes.mp hed')))⟩
        classical
        let pack : ℕ → {d : SeparationQuotient X // d ∈ D} :=
          Nat.rec ⟨hDne.choose, hDne.choose_spec⟩ fun _ prev ↦
            ⟨(hstep prev.val prev.property).choose,
              (hstep prev.val prev.property).choose_spec.1⟩
        let f : ℕ → SeparationQuotient X := fun n ↦ (pack n).val
        have hf_le : ∀ n, SpecLE (f n) (f (n + 1)) := fun n ↦
          (hstep (pack n).val (pack n).property).choose_spec.2.1
        have hf_nle : ∀ n, ¬ SpecLE (f (n + 1)) (f n) := fun n ↦
          (hstep (pack n).val (pack n).property).choose_spec.2.2
        exact hq ⟨⟨f, f 0, injective_of_strictSpec hf_le hf_nle, tendsto_of_specLE_succ hf_le⟩⟩
      obtain ⟨m, hmD, hmtop⟩ := hmax
      have hms : m = s := by
        have h1 : SpecLE s m := hlub.2 m hmtop
        have h2 : SpecLE m s := hlub.1 m hmD
        exact (specLE_iff_specializes.mp h1).antisymm (specLE_iff_specializes.mp h2) |>
          fun h ↦ h.eq
      exact ⟨m, hmD, hms ▸ hs⟩
  refine ⟨fun S hS ↦ ?_⟩
  let S' : Set (Set (SeparationQuotient X)) :=
    {V | IsOpen V ∧ SeparationQuotient.mk ⁻¹' V ∈ S}
  have hopen : IsOpen (⋂₀ S') := hQalex.isOpen_sInter S' fun _ hV ↦ hV.1
  have heq : SeparationQuotient.mk ⁻¹' (⋂₀ S') = ⋂₀ S := by
    ext x
    simp only [mem_preimage, mem_sInter, S', mem_ofPred_eq]
    constructor
    · intro hx U hU
      have hsat : SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' U) = U := by
        ext y; constructor
        · rintro ⟨z, hz, hzy⟩
          exact (SeparationQuotient.mk_eq_mk.mp hzy |>.mem_open_iff (hS U hU)).mp hz
        · intro hy; exact ⟨y, hy, rfl⟩
      have hVo : IsOpen (SeparationQuotient.mk '' U) :=
        SeparationQuotient.isQuotientMap_mk.isOpen_preimage.mp (by rw [hsat]; exact hS U hU)
      have := hx (SeparationQuotient.mk '' U) ⟨hVo, by rw [hsat]; exact hU⟩
      exact hsat.subset this
    · rintro hx V ⟨_, hVS⟩
      exact hx _ hVS
  rw [← heq]
  exact hopen.preimage SeparationQuotient.continuous_mk

end DomainNoSeq

/-! ### 6. Lindelöf locally pseudometrizable spaces have density and weight at most `𝔠` -/

section LindelofLocallyPseudo

variable {X : Type u} [TopologicalSpace X]

/-- Every Lindelöf locally pseudometrizable space has weight at most `𝔠`. -/
theorem weightAtMostContinuum_of_lindelof_of_locallyPseudoMetrizable
    [LindelofSpace X] [LocallyPseudoMetrizableSpace X] : WeightAtMostContinuum X := by
  have : LindelofSpace (SeparationQuotient X) :=
    KolmogorovQuotient.lindelofSpace_iff.mpr inferInstance
  have : LocallyPseudoMetrizableSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyPseudoMetrizable_iff.mpr inferInstance
  have : LocallyMetrizableSpace (SeparationQuotient X) :=
    LocallyPseudoMetrizableSpace.locallyMetrizable
  have hcard : #(SeparationQuotient X) ≤ 𝔠 :=
    card_le_continuum_of_lindelof_of_locallyMetrizable
  cases isEmpty_or_nonempty (SeparationQuotient X) with
  | inl _ =>
    exact ⟨⟨∅, isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.elim)
      fun x ↦ isEmptyElim (SeparationQuotient.mk x), by simp⟩⟩
  | inr _ =>
    choose s hs hm using LocallyMetrizableSpace.out (X := SeparationQuotient X)
    let V (y : SeparationQuotient X) : Set (SeparationQuotient X) := interior (s y)
    obtain ⟨c, hc⟩ := isLindelof_univ.indexed_countable_subcover V (fun _ ↦ isOpen_interior)
      (fun y _ ↦ mem_iUnion.mpr ⟨y, mem_interior_iff_mem_nhds.mpr (hs y)⟩)
    let U (n : ℕ) : Set (SeparationQuotient X) := V (c n)
    have hUo : ∀ n, IsOpen (U n) := fun _ ↦ isOpen_interior
    let ms (n : ℕ) : MetricSpace (U n) :=
      let : MetrizableSpace (s (c n)) := hm (c n)
      let : MetrizableSpace (U n) :=
        (IsEmbedding.inclusion (interior_subset : U n ⊆ s (c n))).metrizableSpace
      metrizableSpaceMetric (U n)
    let B (n : ℕ) : Set (Set (SeparationQuotient X)) :=
      ⋃ (y : U n) (k : ℕ), {(Subtype.val '' @Metric.ball (U n) (ms n).toPseudoMetricSpace y
        (1 / ((k : ℝ) + 1)))}
    let Bq : Set (Set (SeparationQuotient X)) := ⋃ n : ℕ, B n
    have hBq_open : ∀ W ∈ Bq, IsOpen W := by
      rintro W hW
      obtain ⟨n, hn⟩ := mem_iUnion.mp hW
      obtain ⟨y, hy⟩ := mem_iUnion.mp hn
      obtain ⟨k, hk⟩ := mem_iUnion.mp hy
      rw [mem_singleton_iff.mp hk]
      exact (hUo n).isOpenEmbedding_subtypeVal.isOpenMap _
        (@Metric.isOpen_ball (U n) (ms n).toPseudoMetricSpace y _)
    have hBq_basis : IsTopologicalBasis Bq := by
      refine isTopologicalBasis_of_isOpen_of_nhds hBq_open fun y W hyW hWo ↦ ?_
      obtain ⟨n, hyn⟩ := mem_iUnion.mp (hc (mem_univ y))
      let : MetricSpace (U n) := ms n
      have hopenSub : IsOpen (Subtype.val ⁻¹' W : Set (U n)) := hWo.preimage continuous_subtypeVal
      obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hopenSub ⟨y, hyn⟩ hyW
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
      refine ⟨Subtype.val '' Metric.ball (⟨y, hyn⟩ : U n) (1 / ((k : ℝ) + 1)), ?_, ?_, ?_⟩
      · exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨⟨y, hyn⟩, mem_iUnion.mpr ⟨k, rfl⟩⟩⟩
      · exact ⟨⟨y, hyn⟩, Metric.mem_ball_self (by positivity), rfl⟩
      · rintro _ ⟨z, hz, rfl⟩
        exact hball (Metric.ball_subset_ball hk.le hz)
    have hBcard : ∀ n, #(B n) ≤ 𝔠 := by
      intro n
      by_cases hne : Nonempty (U n)
      · have hUn : #(U n) ≤ 𝔠 := (mk_subtype_le _).trans hcard
        have hinner : ∀ y : U n, #(⋃ k : ℕ, {(Subtype.val '' @Metric.ball (U n)
            (ms n).toPseudoMetricSpace y (1 / ((k : ℝ) + 1)))}) ≤ 𝔠 := fun y ↦
          ((countable_iUnion fun _ ↦ countable_singleton _).le_aleph0).trans aleph0_le_continuum
        refine mk_iUnion_le_sum_mk.trans ?_
        have hsum : Cardinal.sum (fun y : U n ↦ #(⋃ k : ℕ, {(Subtype.val '' @Metric.ball (U n)
            (ms n).toPseudoMetricSpace y (1 / ((k : ℝ) + 1)))})) ≤
            #(U n) * ⨆ y : U n, #(⋃ k : ℕ, {(Subtype.val '' @Metric.ball (U n)
            (ms n).toPseudoMetricSpace y (1 / ((k : ℝ) + 1)))}) :=
          Cardinal.sum_le_mk_mul_iSup _
        exact hsum.trans ((mul_le_mul' hUn (ciSup_le hinner)).trans_eq
          (mul_eq_self aleph0_le_continuum))
      · have hempty : B n = ∅ := eq_empty_iff_forall_notMem.mpr fun W hW ↦ by
          obtain ⟨y, _⟩ := mem_iUnion.mp hW
          exact hne ⟨y⟩
        rw [hempty]; simp
    have hBq_card : #Bq ≤ 𝔠 := by
      have hBq_eq : Bq = ⋃ n : ULift.{u} ℕ, B n.down := by ext W; simp [Bq]
      rw [hBq_eq]
      calc #(⋃ n : ULift.{u} ℕ, B n.down)
          ≤ Cardinal.sum (fun n : ULift.{u} ℕ ↦ #(B n.down)) := Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : ULift.{u} ℕ ↦ (𝔠 : Cardinal.{u})) :=
            Cardinal.sum_le_sum _ _ fun n ↦ hBcard n.down
        _ = Cardinal.lift.{u, u} #(ULift.{u} ℕ) * Cardinal.lift.{u, u} (𝔠 : Cardinal.{u}) :=
            Cardinal.sum_const _ _
        _ = ℵ₀ * 𝔠 := by simp
        _ = 𝔠 := by
            have hle : (ℵ₀ : Cardinal.{u}) * 𝔠 ≤ 𝔠 * 𝔠 :=
              mul_le_mul' aleph0_le_continuum le_rfl
            have hge : (𝔠 : Cardinal.{u}) ≤ ℵ₀ * 𝔠 := by
              calc (𝔠 : Cardinal.{u}) = 1 * 𝔠 := (one_mul _).symm
                _ ≤ ℵ₀ * 𝔠 := mul_le_mul' one_le_aleph0 le_rfl
            exact le_antisymm (hle.trans_eq (mul_eq_self aleph0_le_continuum)) hge
    refine ⟨⟨(fun W ↦ SeparationQuotient.mk ⁻¹' W) '' Bq, ?_, mk_image_le.trans hBq_card⟩⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨W, hW, rfl⟩
      exact (hBq_open W hW).preimage SeparationQuotient.continuous_mk
    · intro x W hxW hWo
      have hImgOpen : IsOpen (SeparationQuotient.mk '' W) :=
      SeparationQuotient.isQuotientMap_mk.isOpen_preimage.mp (by
        convert hWo using 1
        ext y; constructor
        · rintro ⟨z, hz, hzy⟩
          exact (SeparationQuotient.mk_eq_mk.mp hzy |>.mem_open_iff hWo).mp hz
        · intro hy; exact ⟨y, hy, rfl⟩)
      obtain ⟨V, hVB, hxV, hVsub⟩ := hBq_basis.exists_subset_of_mem_open
        (mem_image_of_mem _ hxW) hImgOpen
      refine ⟨SeparationQuotient.mk ⁻¹' V, ⟨V, hVB, rfl⟩, hxV, fun y hy ↦ ?_⟩
      obtain ⟨z, hzW, hzy⟩ := hVsub hy
      exact (SeparationQuotient.mk_eq_mk.mp hzy |>.mem_open_iff hWo).mp hzW

/-- Every Lindelöf locally pseudometrizable space has density at most `𝔠`. -/
theorem densityAtMostContinuum_of_lindelof_of_locallyPseudoMetrizable
    [LindelofSpace X] [LocallyPseudoMetrizableSpace X] :
    Cardinals.density X ≤ 𝔠 := by
  have : LindelofSpace (SeparationQuotient X) :=
    KolmogorovQuotient.lindelofSpace_iff.mpr inferInstance
  have : LocallyPseudoMetrizableSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyPseudoMetrizable_iff.mpr inferInstance
  have : LocallyMetrizableSpace (SeparationQuotient X) :=
    LocallyPseudoMetrizableSpace.locallyMetrizable
  rw [← KolmogorovQuotient.density_eq]
  exact (Cardinals.density_le_iff aleph0_le_continuum).mpr
    ⟨univ, dense_univ, by simpa using card_le_continuum_of_lindelof_of_locallyMetrizable⟩

end LindelofLocallyPseudo

/-! ### 7. Locally countable `R₀` spaces: homotopy and homology pullbacks -/

section LocallyCountableR0

variable {X : Type u} [TopologicalSpace X] [LocallyCountableSpace X] [R0Space X]

private theorem locallyCountable_r0_tpd :
    TotallyPathDisconnectedSpace (SeparationQuotient X) := by
  have : T1Space (SeparationQuotient X) :=
    KolmogorovQuotient.t1Space_iff_r0Space.2 inferInstance
  have : LocallyCountableSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyCountableSpace inferInstance
  exact no_paths_locally_countable

/-- Every locally countable `R₀` space is aspherical. -/
theorem asphericalSpace_of_locallyCountable_of_r0 : AsphericalSpace X := by
  have := locallyCountable_r0_tpd (X := X)
  exact KolmogorovQuotient.asphericalSpace_iff.mp TotallyPathDisconnectedSpace.asphericalSpace

/-- Every locally countable `R₀` space has abelian fundamental groups. -/
theorem abelianFundamentalGroupSpace_of_locallyCountable_of_r0 :
    AbelianFundamentalGroupSpace X := by
  have := locallyCountable_r0_tpd (X := X)
  exact KolmogorovQuotient.abelianFundamentalGroupSpace_iff.mp
    TotallyPathDisconnectedSpace.abelianFundamentalGroupSpace

/-- Every locally countable `R₀` space has finite fundamental groups. -/
theorem finiteFundamentalGroupSpace_of_locallyCountable_of_r0 :
    FiniteFundamentalGroupSpace X := by
  have := locallyCountable_r0_tpd (X := X)
  exact KolmogorovQuotient.finiteFundamentalGroupSpace_iff.mp
    TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace

/-- Every locally countable `R₀` space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroupSpace_of_locallyCountable_of_r0 :
    TorsionFreeFundamentalGroupSpace X := by
  have := locallyCountable_r0_tpd (X := X)
  exact KolmogorovQuotient.torsionFreeFundamentalGroupSpace_iff.mp
    TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace

/-- Every locally countable `R₀` space has trivial first homology. -/
theorem trivialFirstHomologySpace_of_locallyCountable_of_r0 :
    TrivialFirstHomologySpace X := by
  have := locallyCountable_r0_tpd (X := X)
  exact KolmogorovQuotient.trivialFirstHomologySpace_iff.mp
    TotallyPathDisconnectedSpace.trivialFirstHomologySpace

/-- Every locally countable `R₀` space has torsion-free homology. -/
theorem torsionFreeHomologySpace_of_locallyCountable_of_r0 :
    TorsionFreeHomologySpace X := by
  have := locallyCountable_r0_tpd (X := X)
  exact KolmogorovQuotient.torsionFreeHomologySpace_iff.mp
    TotallyPathDisconnectedSpace.torsionFreeHomologySpace

/-- Every locally countable `R₀` space is semilocally simply connected. -/
theorem semiSimple_of_locallyCountable_of_r0 : LocalHomotopy.SemiSimple X := by
  have := locallyCountable_r0_tpd (X := X)
  exact KolmogorovQuotient.semiSimple_iff.mp LocalHomotopy.semiSimple_of_disconnected

end LocallyCountableR0

/-! ### 8. Noetherian spaces with a countable `k`-network -/

section NoetherianCountableKNetwork

variable {X : Type u} [TopologicalSpace X] [NoetherianSpace X] [CountableKNetwork X]

private theorem noetherian_knetwork_quotient_countable :
    Countable (SeparationQuotient X) := by
  have : NoetherianSpace (SeparationQuotient X) :=
    KolmogorovQuotient.noetherianSpace_iff.mpr inferInstance
  have : CountableKNetwork (SeparationQuotient X) :=
    KolmogorovQuotient.countableKNetwork_iff.mpr inferInstance
  have : SecondCountableTopology (SeparationQuotient X) :=
    secondCountable_of_noetherian_network
  exact countable_of_noetherian_of_secondCountable_of_t0

/-- Every Noetherian space with a countable `k`-network is Markov Rothberger. -/
theorem markovRothberger_of_noetherian_of_countableKNetwork :
    CoverGames.Wins .point .one .current X := by
  have := noetherian_knetwork_quotient_countable (X := X)
  exact (QuotientCoverTests.wins_iff (X := X)).mp CoverGames.markov_of_countable

/-- Every Noetherian space with a countable `k`-network is countable-dimensional. -/
theorem countableDimensional_of_noetherian_of_countableKNetwork :
    CountableDimensionalSpace X := by
  have := noetherian_knetwork_quotient_countable (X := X)
  exact (KolmogorovQuotient.countableDimensional_iff (X := X)).1
    countableDimensionalSpace_of_countable

end NoetherianCountableKNetwork

/-! ### 9. Countably compact `Gδ`-spaces have countable spread -/

section CountablyCompactGDelta

variable {X : Type u} [TopologicalSpace X]

/-- Every countably compact `Gδ`-space has countable spread (without assuming `T₁`). -/
theorem countableSpread_of_countablyCompact_of_gDeltaSpace
    [CountablyCompactSpace X] [GDeltaSpace X] : CountableSpread X := by
  have : R0Space X := GDeltaSpace.r0
  have : T1Space (SeparationQuotient X) :=
    KolmogorovQuotient.t1Space_iff_r0Space.2 inferInstance
  have := (KolmogorovQuotient.countablyCompactSpace_iff (X := X)).2 inferInstance
  have := (KolmogorovQuotient.gDeltaSpace_iff (X := X)).2 inferInstance
  have := GDeltaSpace.countableSpread (X := SeparationQuotient X) (fun s hs ↦
    limitPointCompact_of_countablyCompactSpace (X := SeparationQuotient X) s
      fun hf ↦ hs hf.countable)
  have := KolmogorovQuotient.countableSpread_iff.mp this
  exact this

end CountablyCompactGDelta

/-! ### 10. Sum homeomorphism-group transfer: discrete vs. no isolated points -/

namespace HomeoGroups.DiscreteNoIsolatedSums

/-- If `X` is discrete and `Y` has no isolated points, every homeomorphism of `X ⊕ Y` preserves
`range Sum.inl`. -/
theorem preserves_inl {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    [DiscreteTopology X] (hY : ¬ HasIsolatedPoint Y) (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) :
    h '' range Sum.inl = range Sum.inl := by
  have hiso_iff : ∀ z : X ⊕ Y, IsOpen ({z} : Set (X ⊕ Y)) ↔ ∃ x : X, z = Sum.inl x := by
    rintro (x | y)
    · refine iff_of_true ?_ ⟨x, rfl⟩
      have : ({Sum.inl x} : Set (X ⊕ Y)) = Sum.inl '' {x} := by simp
      rw [this]
      exact isOpenMap_inl _ (isOpen_discrete _)
    · refine iff_of_false ?_ (by rintro ⟨x, h⟩; exact Sum.inr_ne_inl h)
      intro ho
      apply hY
      refine ⟨⟨y, ?_⟩⟩
      have hpre : Sum.inr ⁻¹' ({Sum.inr y} : Set (X ⊕ Y)) = {y} := by ext a; simp
      exact hpre ▸ ho.preimage continuous_inr
  ext z
  constructor
  · rintro ⟨w, ⟨x, rfl⟩, rfl⟩
    have ho : IsOpen ({h (Sum.inl x)} : Set (X ⊕ Y)) := by
      have := h.isOpenMap {Sum.inl x} ((hiso_iff (Sum.inl x)).mpr ⟨x, rfl⟩)
      simpa using this
    obtain ⟨x', hx'⟩ := (hiso_iff (h (Sum.inl x))).mp ho
    exact ⟨x', hx'.symm⟩
  · rintro ⟨x, rfl⟩
    have hw : IsOpen ({h.symm (Sum.inl x)} : Set (X ⊕ Y)) := by
      have := h.symm.isOpenMap {Sum.inl x} ((hiso_iff (Sum.inl x)).mpr ⟨x, rfl⟩)
      simpa using this
    obtain ⟨x', hx'⟩ := (hiso_iff (h.symm (Sum.inl x))).mp hw
    exact ⟨Sum.inl x', ⟨x', rfl⟩, by rw [← hx', Homeomorph.apply_symm_apply]⟩

/-- Homeomorphism-group laws for `X ⊕ Y` when `X` is discrete and `Y` has no isolated points. -/
theorem laws {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology X → ¬ HasIsolatedPoint Y →
      FiniteHomeomorphismGroup X → FiniteHomeomorphismGroup Y →
      FiniteHomeomorphismGroup (X ⊕ Y)) ∧
    (DiscreteTopology X → ¬ HasIsolatedPoint Y →
      CountableHomeomorphismGroup X → CountableHomeomorphismGroup Y →
      CountableHomeomorphismGroup (X ⊕ Y)) ∧
    (DiscreteTopology X → ¬ HasIsolatedPoint Y →
      AbelianHomeomorphismGroup X → AbelianHomeomorphismGroup Y →
      AbelianHomeomorphismGroup (X ⊕ Y)) ∧
    (DiscreteTopology X → ¬ HasIsolatedPoint Y →
      TorsionHomeomorphismGroup X → TorsionHomeomorphismGroup Y →
      TorsionHomeomorphismGroup (X ⊕ Y)) :=
  ⟨fun _ hY _ _ ↦ sum_finiteHomeo_of_inv (preserves_inl hY),
   fun _ hY _ _ ↦ sum_countableHomeo_of_inv (preserves_inl hY),
   fun _ hY _ _ ↦ sum_abelian_of_inv (preserves_inl hY),
   fun _ hY _ _ ↦ sum_torsion_of_inv (preserves_inl hY)⟩

end HomeoGroups.DiscreteNoIsolatedSums

/-! ### 11. Knaster–Kuratowski quotient over countable discrete spaces is an `ℵ₀`-space -/

namespace KnasterQuotient

open KnasterKuratowski

private theorem sat_open {X : Type*} [TopologicalSpace X]
    {W : Set (X × KnasterKuratowskiFan)} (hW : IsOpen W)
    (hsat : (∀ x : X, (x, apexPt) ∈ W) ∨ (∀ x : X, (x, apexPt) ∉ W)) :
    IsOpen (Collapse.mk (fibre X) '' W) := by
  let q := Collapse.mk (fibre X)
  rw [← Collapse.isQuotientMap_mk.isOpen_preimage]
  have hpre : q ⁻¹' (q '' W) = W := by
    ext ⟨x, k⟩
    constructor
    · rintro ⟨⟨x', k'⟩, hmem, heq⟩
      by_cases hk : k = apexPt
      · rcases hsat with hall | hnone
        · rw [hk]; exact hall x
        · have hk' : k' = apexPt := by
            by_contra hne
            have heq' := Collapse.eq_of_mk_eq_mk_of_notMem heq
              (show (x', k') ∉ fibre X from hne)
            exact hne (by simpa [hk] using congrArg Prod.snd heq')
          exact (hnone x' (hk' ▸ hmem)).elim
      · have heq' := Collapse.eq_of_mk_eq_mk_of_notMem heq.symm (show (x, k) ∉ fibre X from hk)
        exact heq' ▸ hmem
    · intro h; exact ⟨⟨x, k⟩, h, rfl⟩
  rwa [hpre]

private theorem disj_img {X : Type*}
    {W₁ W₂ : Set (X × KnasterKuratowskiFan)} (hdis : Disjoint W₁ W₂)
    (hsat : (∀ x : X, (x, apexPt) ∈ W₁) ∨ (∀ x : X, (x, apexPt) ∉ W₁)) :
    Disjoint (Collapse.mk (fibre X) '' W₁) (Collapse.mk (fibre X) '' W₂) := by
  refine disjoint_left.mpr ?_
  rintro z ⟨⟨x₁, k₁⟩, h1, rfl⟩ ⟨⟨x₂, k₂⟩, h2, heq⟩
  by_cases hk₁ : k₁ = apexPt
  · rcases hsat with hall | hnone
    · have hk₂ : k₂ = apexPt := by
        by_contra hne
        have heq' := Collapse.eq_of_mk_eq_mk_of_notMem heq
          (show (x₂, k₂) ∉ fibre X from hne)
        exact hne (by simpa [hk₁] using congrArg Prod.snd heq')
      exact disjoint_left.mp hdis (hk₂ ▸ hall x₂) h2
    · exact hnone x₁ (hk₁ ▸ h1)
  · have heq' := Collapse.eq_of_mk_eq_mk_of_notMem heq.symm (show (x₁, k₁) ∉ fibre X from hk₁)
    exact disjoint_left.mp hdis h1 (heq' ▸ h2)

private theorem t2_of_discrete {X : Type*} [TopologicalSpace X] [DiscreteTopology X] :
    T2Space (Space X) := by
  let q := Collapse.mk (fibre X)
  constructor
  intro a b hab
  obtain ⟨⟨x, k⟩, rfl⟩ := Collapse.surjective_mk a
  obtain ⟨⟨y, l⟩, rfl⟩ := Collapse.surjective_mk b
  by_cases hk : k = apexPt
  · have hl : l ≠ apexPt := fun h ↦ hab (Collapse.mk_eq_mk_of_mem
      (show (x, k) ∈ fibre X from hk) (show (y, l) ∈ fibre X from h))
    obtain ⟨U, V, hU, hV, hpU, hlV, hdis⟩ := t2_separation hl.symm
    have hall : ∀ w : X, (w, apexPt) ∈ Set.univ ×ˢ U := fun _ ↦ ⟨trivial, hpU⟩
    refine ⟨q '' (Set.univ ×ˢ U), q '' ({y} ×ˢ V),
      sat_open (isOpen_univ.prod hU) (Or.inl hall),
      sat_open ((isOpen_discrete {y}).prod hV)
        (Or.inr fun _ h ↦ disjoint_left.mp hdis hpU h.2),
      mem_image_of_mem q ⟨trivial, hk ▸ hpU⟩,
      mem_image_of_mem q ⟨rfl, hlV⟩,
      disj_img (disjoint_left.mpr fun ⟨_, _⟩ h1 h2 ↦ disjoint_left.mp hdis h1.2 h2.2)
        (Or.inl hall)⟩
  · by_cases hl : l = apexPt
    · obtain ⟨U, V, hU, hV, hpU, hkV, hdis⟩ := t2_separation (Ne.symm hk)
      have hall : ∀ w : X, (w, apexPt) ∈ Set.univ ×ˢ U := fun _ ↦ ⟨trivial, hpU⟩
      refine ⟨q '' ({x} ×ˢ V), q '' (Set.univ ×ˢ U),
        sat_open ((isOpen_discrete {x}).prod hV)
          (Or.inr fun _ h ↦ disjoint_left.mp hdis hpU h.2),
        sat_open (isOpen_univ.prod hU) (Or.inl hall),
        mem_image_of_mem q ⟨rfl, hkV⟩,
        mem_image_of_mem q ⟨trivial, by rw [hl]; exact hpU⟩,
        (disj_img (disjoint_left.mpr fun ⟨_, _⟩ h1 h2 ↦ disjoint_left.mp hdis h1.2 h2.2)
          (Or.inl hall)).symm⟩
    · obtain ⟨U, V, hU, hV, hkU, hlV, hdis⟩ :=
        t2_separation (show (x, k) ≠ (y, l) from fun h ↦ hab (congrArg q h))
      have hcompl : IsOpen ({apexPt}ᶜ : Set KnasterKuratowskiFan) :=
        (isClosed_singleton (x := apexPt)).isOpen_compl
      obtain ⟨Ux, Uk, hUxo, hUko, hxUx, hkUk, hUprod⟩ :=
        isOpen_prod_iff.mp (hU.inter (isOpen_univ.prod hcompl)) x k ⟨hkU, trivial, hk⟩
      obtain ⟨Vy, Vl, hVyo, hVlo, hyVy, hlVl, hVprod⟩ :=
        isOpen_prod_iff.mp (hV.inter (isOpen_univ.prod hcompl)) y l ⟨hlV, trivial, hl⟩
      have hnotU : ∀ w : X, (w, apexPt) ∉ Ux ×ˢ Uk := fun _ hw ↦ (hUprod hw).2.2 rfl
      have hnotV : ∀ w : X, (w, apexPt) ∉ Vy ×ˢ Vl := fun _ hw ↦ (hVprod hw).2.2 rfl
      exact ⟨q '' (Ux ×ˢ Uk), q '' (Vy ×ˢ Vl),
        sat_open (hUxo.prod hUko) (Or.inr hnotU),
        sat_open (hVyo.prod hVlo) (Or.inr hnotV),
        mem_image_of_mem q ⟨hxUx, hkUk⟩,
        mem_image_of_mem q ⟨hyVy, hlVl⟩,
        disj_img (hdis.mono (hUprod.trans inter_subset_left) (hVprod.trans inter_subset_left))
          (Or.inr hnotU)⟩

private theorem regular_of_discrete {X : Type*} [TopologicalSpace X] [DiscreteTopology X] :
    RegularSpace (Space X) := by
  let q := Collapse.mk (fibre X)
  have hqcont : Continuous q := Collapse.continuous_mk
  have hsep_reg : ∀ {F : Set KnasterKuratowskiFan} {t : KnasterKuratowskiFan},
      IsClosed F → t ∉ F →
      ∃ V U : Set KnasterKuratowskiFan, IsOpen V ∧ IsOpen U ∧ F ⊆ V ∧ t ∈ U ∧ Disjoint V U := by
    intro F t hF ht
    have hd : Disjoint (𝓝ˢ F) (𝓝 t) := RegularSpace.regular hF ht
    obtain ⟨V', hV', U', hU', hdis⟩ := Filter.disjoint_iff.mp hd
    obtain ⟨V, hVo, hFV, hVV'⟩ := mem_nhdsSet_iff_exists.mp hV'
    obtain ⟨U, hUU', hUo, htU⟩ := mem_nhds_iff.mp hU'
    exact ⟨V, U, hVo, hUo, hFV, htU, hdis.mono hVV' hUU'⟩
  refine ⟨fun {F a} hFcl haF ↦ ?_⟩
  obtain ⟨⟨x, k⟩, rfl⟩ := Collapse.surjective_mk a
  have hpre_cl : IsClosed (q ⁻¹' F) := hFcl.preimage hqcont
  by_cases hk : k = apexPt
  · have hsep : ∀ y : X, ∃ U V : Set KnasterKuratowskiFan, IsOpen U ∧ IsOpen V ∧
        apexPt ∈ U ∧ {t : KnasterKuratowskiFan | (y, t) ∈ q ⁻¹' F} ⊆ V ∧ Disjoint U V := by
      intro y
      have hFy : IsClosed {t : KnasterKuratowskiFan | (y, t) ∈ q ⁻¹' F} :=
        hpre_cl.preimage (continuous_const.prodMk continuous_id)
      have hpy : apexPt ∉ {t : KnasterKuratowskiFan | (y, t) ∈ q ⁻¹' F} := fun h ↦
        haF ((Collapse.mk_eq_mk_of_mem (show (y, apexPt) ∈ fibre X from rfl)
          (show (x, k) ∈ fibre X from hk)) ▸ h)
      obtain ⟨V, U, hVo, hUo, hFV, hpU, hdis⟩ := hsep_reg hFy hpy
      exact ⟨U, V, hUo, hVo, hpU, hFV, hdis.symm⟩
    choose U V hUo hVo hpU hFV hdis using hsep
    let W₁ : Set (X × KnasterKuratowskiFan) := ⋃ y : X, {y} ×ˢ U y
    let W₂ : Set (X × KnasterKuratowskiFan) := ⋃ y : X, {y} ×ˢ V y
    have hW₁o : IsOpen W₁ := isOpen_iUnion fun y ↦ (isOpen_discrete {y}).prod (hUo y)
    have hW₂o : IsOpen W₂ := isOpen_iUnion fun y ↦ (isOpen_discrete {y}).prod (hVo y)
    have hW₁all : ∀ y : X, (y, apexPt) ∈ W₁ := fun y ↦ mem_iUnion.mpr ⟨y, rfl, hpU y⟩
    have hW₂none : ∀ y : X, (y, apexPt) ∉ W₂ := fun y hy ↦ by
      obtain ⟨y', hy', hVy'⟩ := mem_iUnion.mp hy
      have hyy' : y = y' := hy'
      rw [← hyy'] at hVy'
      exact disjoint_left.mp (hdis y) (hpU y) hVy'
    have hdisW : Disjoint W₁ W₂ := disjoint_left.mpr fun ⟨y, t⟩ h1 h2 ↦ by
      obtain ⟨y₁, hy₁, ht₁⟩ := mem_iUnion.mp h1
      obtain ⟨y₂, hy₂, ht₂⟩ := mem_iUnion.mp h2
      have h1' : y = y₁ := hy₁
      have h2' : y = y₂ := hy₂
      rw [← h1'] at ht₁; rw [← h2'] at ht₂
      exact disjoint_left.mp (hdis y) ht₁ ht₂
    have hFsubW₂ : F ⊆ q '' W₂ := by
      intro z hzF
      obtain ⟨⟨y, t⟩, rfl⟩ := Collapse.surjective_mk z
      exact mem_image_of_mem q (mem_iUnion.mpr ⟨y, rfl, hFV y hzF⟩)
    exact Filter.disjoint_iff.mpr
      ⟨q '' W₂, (sat_open hW₂o (Or.inr hW₂none)).mem_nhdsSet.mpr hFsubW₂,
       q '' W₁, (sat_open hW₁o (Or.inl hW₁all)).mem_nhds
         (mem_image_of_mem q (by rw [hk]; exact hW₁all x)),
       (disj_img hdisW (Or.inl hW₁all)).symm⟩
  · have hFx : IsClosed ({t : KnasterKuratowskiFan | (x, t) ∈ q ⁻¹' F} ∪ {apexPt}) :=
      (hpre_cl.preimage (continuous_const.prodMk continuous_id)).union isClosed_singleton
    have hk_not : k ∉ {t : KnasterKuratowskiFan | (x, t) ∈ q ⁻¹' F} ∪ {apexPt} := by
      rintro (h | h)
      · exact haF h
      · exact hk h
    obtain ⟨V, U, hVo, hUo, hFV, hkU, hdis⟩ := hsep_reg hFx hk_not
    have hpV : apexPt ∈ V := hFV (Or.inr rfl)
    let W₁ : Set (X × KnasterKuratowskiFan) := {x} ×ˢ U
    let W₂ : Set (X × KnasterKuratowskiFan) := ({x} ×ˢ V) ∪ (({x}ᶜ : Set X) ×ˢ univ)
    have hW₁o : IsOpen W₁ := (isOpen_discrete {x}).prod hUo
    have hW₂o : IsOpen W₂ := ((isOpen_discrete {x}).prod hVo).union
      ((isOpen_discrete ({x}ᶜ : Set X)).prod isOpen_univ)
    have hW₁none : ∀ y : X, (y, apexPt) ∉ W₁ := fun _ hy ↦
      disjoint_left.mp hdis hpV hy.2
    have hW₂all : ∀ y : X, (y, apexPt) ∈ W₂ := fun y ↦ by
      by_cases hy : y = x
      · exact Or.inl ⟨hy, hpV⟩
      · exact Or.inr ⟨hy, trivial⟩
    have hdisW : Disjoint W₁ W₂ := disjoint_left.mpr fun ⟨_, _⟩ h1 h2 ↦ by
      rcases h2 with h2 | h2
      · exact disjoint_left.mp hdis h2.2 h1.2
      · exact h2.1 h1.1
    have hFsubW₂ : F ⊆ q '' W₂ := by
      intro z hzF
      obtain ⟨⟨y, t⟩, rfl⟩ := Collapse.surjective_mk z
      by_cases hy : y = x
      · subst hy; exact mem_image_of_mem q (Or.inl ⟨rfl, hFV (Or.inl hzF)⟩)
      · exact mem_image_of_mem q (Or.inr ⟨hy, trivial⟩)
    exact Filter.disjoint_iff.mpr
      ⟨q '' W₂, (sat_open hW₂o (Or.inl hW₂all)).mem_nhdsSet.mpr hFsubW₂,
       q '' W₁, (sat_open hW₁o (Or.inr hW₁none)).mem_nhds (mem_image_of_mem q ⟨rfl, hkU⟩),
       (disj_img hdisW (Or.inr hW₁none)).symm⟩

private theorem countableKNetwork_of_countable_discrete {X : Type*} [TopologicalSpace X]
    [Countable X] [DiscreteTopology X] : CountableKNetwork (Space X) := by
  classical
  let q := Collapse.mk (fibre X)
  have hqcont : Continuous q := Collapse.continuous_mk
  have hT2 : T2Space (Space X) := t2_of_discrete
  obtain ⟨ℬ, hℬcnt, _, hℬbasis⟩ := exists_countable_basis KnasterKuratowskiFan
  let 𝒩 : Set (Set (Space X)) :=
    ⋃ (x : X) (B ∈ ℬ), {q '' ({x} ×ˢ B)}
  refine ⟨𝒩, countable_iUnion fun _ ↦ hℬcnt.biUnion fun _ _ ↦ countable_singleton _, ?_⟩
  intro K hKcomp U hUo hKU
  let S : Set X := {x : X | ∃ t : KnasterKuratowskiFan, t ≠ apexPt ∧ q (x, t) ∈ K}
  have hSfin : S.Finite := by
    by_contra hSinf
    choose tf htf_ne htf_mem using fun x : S ↦ x.property
    let Z : Set (Space X) := range fun x : S ↦ q (x.val, tf x)
    have hZ_cl : ∀ T : Set (Space X), T ⊆ Z → IsClosed T := by
      intro T hTZ
      rw [← Collapse.isQuotientMap_mk.isClosed_preimage]
      have hopen_compl : IsOpen (q ⁻¹' T)ᶜ := by
        rw [isOpen_iff_forall_mem_open]
        rintro ⟨y, t⟩ hnot
        by_cases hyS : y ∈ S
        · by_cases hty : t = tf ⟨y, hyS⟩
          · refine ⟨{y} ×ˢ Set.univ, ?_,
              (isOpen_discrete {y}).prod isOpen_univ, rfl, trivial⟩
            rintro ⟨y', t'⟩ ⟨hy', _⟩ hmem
            have hy_eq : y' = y := hy'
            rw [hy_eq] at hmem
            obtain ⟨x, hx⟩ := hTZ hmem
            have heq := Collapse.eq_of_mk_eq_mk_of_notMem hx
              (show (x.val, tf x) ∉ fibre X from htf_ne x)
            have hxval : x = ⟨y, hyS⟩ := Subtype.ext (congrArg Prod.fst heq)
            have htval : t' = tf ⟨y, hyS⟩ := by
              have := (congrArg Prod.snd heq).symm
              simpa [hxval] using this
            rw [htval, ← hty] at hmem
            exact hnot hmem
          · refine ⟨{y} ×ˢ ({tf ⟨y, hyS⟩} : Set KnasterKuratowskiFan)ᶜ, ?_,
              (isOpen_discrete {y}).prod isClosed_singleton.isOpen_compl, rfl, hty⟩
            rintro ⟨y', t'⟩ ⟨hy', ht'⟩ hmem
            have hy_eq : y' = y := hy'
            rw [hy_eq] at hmem
            obtain ⟨x, hx⟩ := hTZ hmem
            have heq := Collapse.eq_of_mk_eq_mk_of_notMem hx
              (show (x.val, tf x) ∉ fibre X from htf_ne x)
            have hxval : x = ⟨y, hyS⟩ := Subtype.ext (congrArg Prod.fst heq)
            exact ht' (by simpa [hxval] using (congrArg Prod.snd heq).symm)
        · refine ⟨{y} ×ˢ Set.univ, ?_, (isOpen_discrete {y}).prod isOpen_univ, rfl, trivial⟩
          rintro ⟨y', t'⟩ ⟨hy', _⟩ hmem
          have hy_eq : y' = y := hy'
          rw [hy_eq] at hmem
          obtain ⟨x, hx⟩ := hTZ hmem
          have heq := Collapse.eq_of_mk_eq_mk_of_notMem hx
            (show (x.val, tf x) ∉ fibre X from htf_ne x)
          have hxy : x.val = y := congrArg Prod.fst heq
          exact hyS (hxy ▸ x.property)
      simpa only [compl_compl] using hopen_compl.isClosed_compl
    have hZ_sub : Z ⊆ K := by rintro _ ⟨x, rfl⟩; exact htf_mem x
    have hZ_comp : IsCompact Z := hKcomp.of_isClosed_subset (hZ_cl Z subset_rfl) hZ_sub
    have hZ_fin : Z.Finite := by
      obtain ⟨F, hFcov⟩ := hZ_comp.elim_finite_subcover
        (fun z : Z ↦ ((Z \ {z.val})ᶜ : Set (Space X)))
        (fun z ↦ (hZ_cl (Z \ {z.val}) Set.sdiff_subset).isOpen_compl)
        (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, fun h ↦ h.2 rfl⟩)
      refine (F.finite_toSet.image Subtype.val).subset fun z hz ↦ ?_
      obtain ⟨w, hwF, hzw⟩ := mem_iUnion₂.mp (hFcov hz)
      by_contra hnot
      exact hzw ⟨hz, fun h ↦ hnot ⟨w, hwF, h.symm⟩⟩
    have hinj : Function.Injective (fun x : S ↦ q (x.val, tf x)) := fun x₁ x₂ h ↦
      Subtype.ext (congrArg Prod.fst (Collapse.eq_of_mk_eq_mk_of_notMem h (htf_ne x₁)))
    have : Finite Z := hZ_fin.to_subtype
    have : Finite S := Finite.of_injective (fun x : S ↦ (⟨q (x.val, tf x), ⟨x, rfl⟩⟩ : Z))
      (fun x₁ x₂ h ↦ hinj (congrArg Subtype.val h))
    exact hSinf (toFinite S)
  let Fset : Set X := S ∪ (if h : ∃ t : X, q (t, apexPt) ∈ K then {h.choose} else ∅)
  have hFfin : Fset.Finite := hSfin.union (by split_ifs <;> simp)
  have hbranch : ∀ x ∈ Fset, ∃ 𝒢 : Set (Set KnasterKuratowskiFan),
      𝒢 ⊆ ℬ ∧ 𝒢.Finite ∧
      {t | q (x, t) ∈ K} ⊆ ⋃₀ 𝒢 ∧ ⋃₀ 𝒢 ⊆ {t | q (x, t) ∈ U} := by
    intro x _
    have hKx : IsCompact {t : KnasterKuratowskiFan | q (x, t) ∈ K} := by
      let g : X × KnasterKuratowskiFan → KnasterKuratowskiFan :=
        fun p ↦ if p.1 = x then p.2 else apexPt
      have hg_cont : Continuous g := by
        rw [continuous_def]
        intro V hV
        by_cases hpV : apexPt ∈ V
        · have hpre : g ⁻¹' V = ({x} ×ˢ V) ∪ (({x}ᶜ : Set X) ×ˢ univ) := by
            ext ⟨y, t⟩; by_cases hy : y = x <;> simp [g, hy, hpV]
          rw [hpre]
          exact ((isOpen_discrete {x}).prod hV).union
            ((isOpen_discrete ({x}ᶜ : Set X)).prod isOpen_univ)
        · have hpre : g ⁻¹' V = {x} ×ˢ V := by
            ext ⟨y, t⟩; by_cases hy : y = x <;> simp [g, hy, hpV]
          rw [hpre]
          exact (isOpen_discrete {x}).prod hV
      let fx : Space X → KnasterKuratowskiFan :=
        Quot.lift g fun p₁ p₂ h ↦ by
          rcases h with rfl | ⟨h1, h2⟩
          · rfl
          · simp [g, show p₁.2 = apexPt from h1, show p₂.2 = apexPt from h2]
      have hfx_cont : Continuous fx :=
        Collapse.isQuotientMap_mk.continuous_iff.mpr hg_cont
      have hpre_eq : {t : KnasterKuratowskiFan | q (x, t) ∈ K} =
          (fx '' K) ∩ {t | q (x, t) ∈ K} := by
        ext t
        constructor
        · intro ht; exact ⟨⟨q (x, t), ht, by change g (x, t) = t; simp [g]⟩, ht⟩
        · exact And.right
      have hpre_cl : IsClosed {t : KnasterKuratowskiFan | q (x, t) ∈ K} :=
        ((@IsCompact.isClosed _ _ hT2 _ hKcomp).preimage hqcont).preimage
          (continuous_const.prodMk continuous_id)
      rw [hpre_eq]
      exact (hKcomp.image hfx_cont).inter_right hpre_cl
    have hUx : IsOpen {t : KnasterKuratowskiFan | q (x, t) ∈ U} :=
      (hUo.preimage hqcont).preimage (continuous_const.prodMk continuous_id)
    let 𝒯 : Set (Set KnasterKuratowskiFan) := {B | B ∈ ℬ ∧ B ⊆ {t | q (x, t) ∈ U}}
    have hcov : {t | q (x, t) ∈ K} ⊆ ⋃ B ∈ 𝒯, B := by
      intro t ht
      obtain ⟨B, hBℬ, htB, hBU⟩ := hℬbasis.exists_subset_of_mem_open (hKU ht) hUx
      exact mem_iUnion₂.mpr ⟨B, ⟨hBℬ, hBU⟩, htB⟩
    obtain ⟨𝒢, h𝒢sub, h𝒢fin, h𝒢cov⟩ := hKx.elim_finite_subcover_image
      (fun B (hB : B ∈ 𝒯) ↦ hℬbasis.isOpen hB.1) hcov
    exact ⟨𝒢, h𝒢sub.trans (fun _ h ↦ h.1), h𝒢fin,
      by simpa [sUnion_eq_biUnion] using h𝒢cov,
      sUnion_subset fun B hB ↦ (h𝒢sub hB).2⟩
  choose 𝒢 h𝒢ℬ h𝒢fin h𝒢cov h𝒢sub using hbranch
  let ℱ : Set (Set (Space X)) :=
    ⋃ (x : Fset), (fun B ↦ q '' ({x.val} ×ˢ B)) '' 𝒢 x.val x.property
  refine ⟨ℱ, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨_, ⟨x, rfl⟩, B, hB, rfl⟩
    exact mem_iUnion.mpr ⟨x.val, mem_iUnion₂.mpr ⟨B, h𝒢ℬ x.val x.property hB, rfl⟩⟩
  · have : Finite Fset := hFfin.to_subtype
    exact finite_iUnion fun x ↦ (h𝒢fin x.val x.property).image _
  · intro z hzK
    obtain ⟨⟨x, t⟩, rfl⟩ := Collapse.surjective_mk z
    by_cases ht : t = apexPt
    · by_cases htip : ∃ t₀ : X, q (t₀, apexPt) ∈ K
      · have hx0 : htip.choose ∈ Fset := Or.inr (by simp [htip])
        have hmem : apexPt ∈ {u | q (htip.choose, u) ∈ K} := htip.choose_spec
        obtain ⟨B, hB, hpB⟩ := mem_sUnion.mp (h𝒢cov htip.choose hx0 hmem)
        refine mem_sUnion.mpr ⟨q '' ({htip.choose} ×ˢ B),
          mem_iUnion.mpr ⟨⟨htip.choose, hx0⟩, B, hB, rfl⟩, ?_⟩
        have heq := Collapse.mk_eq_mk_of_mem (show (htip.choose, apexPt) ∈ fibre X from rfl)
          (show (x, t) ∈ fibre X from ht)
        exact ⟨(htip.choose, apexPt), ⟨rfl, hpB⟩, heq⟩
      · exact (htip ⟨x, ht ▸ hzK⟩).elim
    · have hxS : x ∈ Fset := Or.inl ⟨t, ht, hzK⟩
      obtain ⟨B, hB, htB⟩ := mem_sUnion.mp (h𝒢cov x hxS hzK)
      exact mem_sUnion.mpr ⟨q '' ({x} ×ˢ B),
        mem_iUnion.mpr ⟨⟨x, hxS⟩, B, hB, rfl⟩,
        ⟨(x, t), ⟨rfl, htB⟩, rfl⟩⟩
  · intro z hz
    obtain ⟨W, hW, hzW⟩ := mem_sUnion.mp hz
    obtain ⟨_, ⟨x, rfl⟩, B, hB, rfl⟩ := hW
    obtain ⟨⟨y, t⟩, ⟨hy, ht⟩, rfl⟩ := hzW
    have hy_eq : y = x.val := hy
    rw [hy_eq]
    exact h𝒢sub x.val x.property (mem_sUnion_of_mem ht hB)

/-- For a countable discrete space `X`, `KnasterQuotient.Space X` is a regular Hausdorff space
with a countable `k`-network (an `ℵ₀`-space). -/
theorem alephZero_of_countable_discrete {X : Type*} [TopologicalSpace X]
    [Countable X] [DiscreteTopology X] :
    (RegularSpace (Space X) ∧ T2Space (Space X)) ∧ CountableKNetwork (Space X) :=
  ⟨⟨regular_of_discrete, t2_of_discrete⟩, countableKNetwork_of_countable_discrete⟩

end KnasterQuotient

end TopologyByExample
