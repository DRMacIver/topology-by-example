/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.Principle
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CanjarQSet.Coding
import TopologyByExample.Forcing.CanjarQSet.Ground
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.HereditaryRows.QSetStart
import TopologyByExample.Forcing.HereditaryRows.RuleFilters
import TopologyByExample.Forcing.HereditaryRows.UnboundedBook
import all TopologyByExample.Forcing.CanjarIteration.Cardinals
import all TopologyByExample.Forcing.CanjarQSet.Model
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model

/-!
# A `Q`-set, a small bounding number and a large splitting number with free or bounded sets

Start from a model of the generalised continuum hypothesis, add `ℵ₁` Cohen reals, and iterate with
finite supports in `ω₂` steps. The stages use all posets of size `ℵ₁` with a linked colouring, all
Souslin trees, the posets of finite free sets of all thin relations on `ω₁`, and the posets given by
ultrafilters that keep a family of functions unbounded with labels. In the last model there are an
uncountable `Q`-set and no Souslin trees, the family shows that `𝔟 = ℵ₁`, the numbers `𝔰` and
`cov(ℳ)` are larger than `ℵ₁`, and for each relation on `ω₁` there is an uncountable set which is
free or all of whose finite subsets have upper bounds.

* `exists_largeSplitting_qset_freeOrBounded`: the profile together with the statement on free or
  bounded sets and `𝔠 = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel FreePoset CanjarIteration CanjarQSet

/-- The preorders obtained from ultrafilters have countable antichains. -/
private theorem isCountablePreorder_of_stage {N : Set ZFSet.{u}} [TransitiveModel N]
    {Q B R : ZFSet.{u}} (h : Stage N (aleph1In N) ZFSet.omega Q B R) :
    StageRule.IsCountablePreorder N R := by
  refine ⟨h.refl, fun ξ hξ ↦ h.top ξ hξ ∅ (omega_subset_aleph1In ZFSet.omega_zero) rfl, h.trans,
    fun A hA hAW hanti ↦ ?_⟩
  obtain ⟨c, hc, htot, hcol⟩ := h.colour
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hA (omega_mem (M := N))
    (P := fun ξ k ↦ ZFSet.pair ξ k ∈ c) (by zfdef) fun ξ hξ ↦ htot ξ (hAW hξ)
  refine ⟨g, hg, hgf, fun ξ hξ η hη k hk h1 h2 ↦ by_contra fun hne ↦ ?_⟩
  have key {ξ : ZFSet.{u}} (hξ : ξ ∈ A) (h : ZFSet.pair ξ k ∈ g) : ZFSet.pair ξ k ∈ c :=
    apply_eq_of_mem (isFunction_of_isFunc hgf) h ▸ hgs ξ hξ
  obtain ⟨ζ, hζ, -, h3, h4⟩ := hcol k hk ξ (hAW hξ) η (hAW hη) (key hξ h1) (key hη h2)
  exact hanti ξ hξ η hη hne ⟨ζ, hζ, h3, h4⟩

/-- A family whose sections are closed under smaller values has spines. -/
private theorem spined_of_down {N : Set ZFSet.{u}} [TransitiveModel N] {A k W : ZFSet.{u}}
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ A) :
    Spined N W (ZFSet.prod ZFSet.omega ZFSet.omega) A (starts N k) := by
  intro e he
  obtain ⟨n, hn, -, h1, h2⟩ := (ZFSet.mem_sep.mp he).2
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hnN := TransitiveModel.trans hω hn
  obtain ⟨σ, hσ, hσf, hσs⟩ := exists_selector_of_definable hω (prod_mem hω hω)
    (P := fun m p ↦ p = ZFSet.pair n m) (by zfdef)
      fun m hm ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, rfl⟩
  refine ⟨σ, hσ, hσf, fun k hk ↦ (hσs k hk).symm ▸ h1 k hk, fun i hi ↦ ?_⟩
  obtain ⟨m, hm, rfl⟩ := h2 i hi
  refine ⟨m, hm, fun j hj hmj ξ _ hr ↦ ?_⟩
  rw [hσs j hj] at hr
  by_cases hjm : j = m
  · exact hjm ▸ hr
  · refine hdown ξ n j m ?_ hr
    rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hj) with h | h | h
    exacts [h, (hjm h.symm).elim, (ZFSet.mem_irrefl _ (hmj h)).elim]

/-- The rule of the iteration. -/
private noncomputable def largeSplittingRule (M : CTM.{u}) (d : EscapeData.{u})
    (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (A : ZFSet.{u}) : StageRule.{u} :=
  ⟨d, b3FinSubsetsIn M.carrier (aleph1In M.carrier), d.questions, True, Φ,
    params (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) A d.Z d.F⟩

/-- The iteration, for a given increasing family which is unbounded with labels. The family stays
unbounded at each stage. -/
private theorem exists_iteration {M₀ M : CTM.{u}} {d : EscapeData.{u}} (h : CohenStart M₀ M d)
    {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hAu : LabelledUnbounded M.carrier (aleph1In M.carrier) A d.Z d.F)
    (hinc : Increasing (aleph1In M.carrier) A)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ A)
    (hmono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair k v) ∈ A) :
    ∃ B : Book M, B.Ready d d.questions True ∧
      (∀ α, ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
        LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F) ∧
      (∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
          Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega {∅}
            (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) (B.rel hα K)) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        FreeOrBoundedIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn h.gch
  have h1 := aleph1In_mem (M := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hA' := prod_mem h1 (prod_mem hω hω)
  have hd := h.data
  have hW := h.index
  obtain ⟨Φ, hΦ, hspec⟩ := CanjarQSet.exists_property.{u}
  have hr : (largeSplittingRule M d Φ A).In M.carrier := ⟨hd, hW, b3FinSubsetsIn_mem h1,
    h.questions_mem, pair_mem hω (pair_mem (singleton_mem (empty_mem _)) (pair_mem hA' (pair_mem hA
      (pair_mem hd.Z hd.F))))⟩
  have hiff {B : Book M} {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :=
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    hspec (M.extend _ hK).carrier R (aleph1In M.carrier) _ A d.Z d.F (hMK hA') (hMK hA) (hMK hd.Z)
      (hMK hd.F)
  obtain ⟨B, hB⟩ := StageRule.exists_book M h.gch hr hΦ fun B α hα K hK ↦ by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have ha := B.aleph1_stage (B.index_lt hα) hK
    by_cases hu : LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F
    · obtain ⟨R, hR, hRs, h⟩ := exists_labelledStage (h.sub.trans hMK) (B.chIn_stage hCH hα hK)
        (hMK hA) (ha.symm ▸ hinc) hdown hmono (by rw [ha, ← h.labels, ← h.finite]; exact hu)
      rw [ha] at hRs h
      rw [← ‹CohenStart M₀ M d›.labels, ← ‹CohenStart M₀ M d›.finite] at h
      exact ⟨R, hR, hRs, (hiff hα hK R).mpr fun _ ↦ h⟩
    · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, (hiff hα hK ∅).mpr fun h ↦ (hu h).elim⟩
  have hkept : B.KeptUnbounded A d.Z d.F := by
    intro β hβ hgoodβ K hK
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have h1K := B.aleph1_stage (B.index_lt hβ) hK
    have hR : B.rel hβ K ∈ (M.extend _ hK).carrier :=
      fsEvalRel_mem_ext hMK (Book.name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
    obtain ⟨hrefl, -, -⟩ :=
      (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) (Book.name_mem hβ)).mp hgoodβ.1 _ hK
    have hcat (hu : LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F)
        {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : CatchesLabelled (aleph1In M.carrier) d.Z d.F A
          (starts M.carrier k) (M.extend _ hK).carrier :=
      hu.catches hinc (hMK h1) (hMK hd.Z) (hMK hd.F) h.zero_finite (hMK hA) hk
    rcases hB.cases hβ hK with ⟨c, hc, e, he, -, hL | hS⟩ | ⟨S, hS, e, he, hc⟩ | hN
    · obtain ⟨j, hj, hJ⟩ := h.join
      refine .inl fun hu ↦ .inl fun k hk ↦ ?_
      have hcat := hcat hu hk
      rw [← hW] at hcat ⊢
      exact hL.1.keepsLabels (hd.mono hMK) (hW.trans h1K.symm) (hMK hj) hJ hR hc he
        (hW.symm ▸ hrefl) hcat
    · exact .inr (hW ▸ hS.2)
    · refine .inl fun hu ↦ .inl fun k hk ↦ ?_
      have hcat := hcat hu hk
      have hsp : Spined (M.extend _ hK).carrier (aleph1In M.carrier)
          (ZFSet.prod ZFSet.omega ZFSet.omega) A (starts M.carrier k) :=
        (spined_of_down hdown).mono hMK
      rw [← h1K] at hcat hsp ⊢
      exact hc.keepsLabels hS hR he (hMK hd.Z) (hMK hd.F) (prod_mem omega_mem omega_mem)
        (h.isCountableIn_questions.in_larger_model hMK) (fun _ ↦ h.exists_bound)
        (fun y _ _ hk ↦ h.sdiff_mem hk y) (fun _ he ↦ subset_of_mem_starts he) (hMK hA) hsp hcat
    · exact .inl fun hu ↦ .inr ((hiff hβ hK _).mp hN hu).keep
  have hunb := Book.labelledUnbounded_extend hd.Z hd.F h.zero_finite h.isCountableIn_questions hA
    hinc hkept hAu
  have hgood := hB.good hr fun α hα K hK h ↦ by
    have hs := ((hiff hα hK _).mp h (hunb _ (B.index_lt hα) K hK)).stage
    rw [← B.aleph1_stage (B.index_lt hα) hK] at hs
    exact isCountablePreorder_of_stage hs
  refine ⟨B, h.ready hB.returns, hunb, fun γ hγ ↦ ?_, fun G hG ↦ hB.freeOrBoundedIn hr hgood hG⟩
  obtain ⟨α, hα, hγα, h⟩ := hB.late_default hr hγ
  exact ⟨α, hα, hγα, fun K hK ↦
    ((hiff hα hK _).mp (h K hK) (hunb _ (B.index_lt hα) K hK)).stage⟩

/-- A family which is unbounded with labels is unbounded. -/
private theorem exists_section_of_labelledUnbounded {N : Set ZFSet.{u}} [TransitiveModel N]
    {O A Z F : ZFSet.{u}} (h : LabelledUnbounded N O A Z F) (hZ : ∅ ∈ Z) (hF : ∅ ∈ F) :
    ∀ D ∈ N, (∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair n v ∈ D) →
      ∃ ρ ∈ O, ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ v ∈ ZFSet.omega.{u},
        ZFSet.pair n v ∈ D ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ A := by
  intro D hD htot
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h0 := empty_mem N
  have hF0 : ({∅} : ZFSet.{u}) ∈ N := singleton_mem h0
  have hD' : ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
      x = ZFSet.pair n (ZFSet.pair v ∅) ∧ ZFSet.pair n v ∈ D)
        (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega {∅})) ∈ N :=
    sep_mem_of_definable (by zfdef) (prod_mem hω (prod_mem hω hF0))
  obtain ⟨ρ, hρ, h⟩ := h _ hD'
  refine ⟨ρ, hρ, fun m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, v, hv, ⟨O, -, -, hO⟩, hA⟩ := h ∅ hZ (fun n hn ↦ by
    obtain ⟨v, hv, h⟩ := htot n hn
    exact ⟨v, hv, ∅, hF, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr
        ⟨hv, ZFSet.mem_singleton.mpr rfl⟩⟩, n, hn, v, hv, rfl, h⟩⟩) m hm
  obtain ⟨-, n', -, v', -, he, h⟩ := ZFSet.mem_sep.mp hO
  obtain ⟨h2, he⟩ := ZFSet.pair_inj.mp he
  obtain ⟨h3, -⟩ := ZFSet.pair_inj.mp he
  subst h2 h3
  exact ⟨n, hn, hmn, v, hv, h, hA⟩

/-- **An uncountable `Q`-set, a small bounding number and a large splitting number, without Souslin
trees and with free or bounded sets.** The number `𝔟` is `ℵ₁`, the numbers `𝔰`, `𝔡`, `cov(ℳ)` and
`non(ℳ)` are greater, `𝔠 = 2^ℵ₁ = ℵ₂`, and for each relation on `ω₁` there is an uncountable set
which is free or all of whose finite subsets have upper bounds. -/
theorem exists_largeSplitting_qset_freeOrBounded :
    ∃ N : CTM.{u}, (withQSet false false true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier := by
  obtain ⟨M₀, M, d, h⟩ := exists_cohenStart.{u}
  obtain ⟨A, hA, hAu, hinc, hdown, hmono, T, hT, hTf, hAT⟩ := exists_labelled_family
    (gchIn_implies_chIn h.gch) h.data h.index (fun x hx ↦ by
      rw [h.points] at hx
      exact isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2) h.escapes h.isCountableIn_finite
  obtain ⟨B, hr, hunb, hlate, hF⟩ := exists_iteration h hA hAu hinc hdown hmono
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N := B.aleph1_stage B.index_top hG
  obtain ⟨hc, hp⟩ := hr.cardinals h.gch hG
  have hcov := hr.not_meagreCoveringEqAleph1In hG
  have hST := hr.not_existsBinarySouslinTreeIn trivial h.isCountableIn_questions hG
  have hQ := h.existsQSetIn hr hG
  have hb := boundingNumberEqAleph1In hMN h1N (exists_section_of_labelledUnbounded
    (hunb _ B.index_top G hG) h.zero_label h.zero_finite) hT hTf hAT
  have hs := not_splitting hlate hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hdom := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdom
  refine ⟨_, holds_withQSet ?_ (iff_of_true rfl hST) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb), hc, hF G hG⟩
  constructor <;> simp [withQSet, withTree, *]

end TopologyByExample.Forcing.UniverseProfile
