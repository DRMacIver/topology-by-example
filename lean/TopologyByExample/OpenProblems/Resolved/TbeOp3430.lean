/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.OpenProblems.Resolved.TauChoose
import TopologyByExample.OpenProblems.Resolved.BorelTauHeredity
import TopologyByExample.Theorems.GammaPairCardinal
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Heredity of two Borel τ-selection properties

We refine the topology by countably many Borel sets and use the open-cover
equivalence. Both Borel properties imply that a set of reals is a σ-set,
which gives the positive implications under the hypothesis of no uncountable σ-sets.
The latter is motivated by Miller, *On the length of Borel hierarchies*.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3430

open SelectionPrinciples TauSelections
open Opit2Ch01To17 (IsBorelSet borelTauCovers borelGammaCovers)
open scoped MeasureTheory

variable {X : Type} [t : TopologicalSpace X]

private theorem borel_iff {A : Set X} : IsBorelSet A ↔ MeasurableSet[borel X] A := by
  constructor
  · intro h
    exact h {U | MeasurableSet[borel X] U}
      (fun _ hu ↦ MeasurableSpace.measurableSet_generateFrom (s := {u : Set X | IsOpen u}) hu)
      (fun U ha ↦ @MeasurableSet.compl X U (borel X) ha)
      (fun f hf ↦ @MeasurableSet.iUnion X ℕ (borel X) inferInstance f hf)
  · intro h S ho hc hu
    exact MeasurableSpace.generateFrom_induction _ (fun a _ ↦ a ∈ S)
      (fun _ h _ ↦ ho _ h) (ho _ isOpen_empty) (fun _ _ h ↦ hc _ h)
      (fun _ _ h ↦ hu _ h) A h

private theorem refine_topology [T2Space X] [SecondCountableTopology X]
    {F : Set (Set X)} (hc : F.Countable) (hb : ∀ A ∈ F, IsBorelSet A) :
    ∃ s : TopologicalSpace X, @SecondCountableTopology X s ∧ @T2Space X s ∧
      (∀ A : Set X, @IsOpen X s A → @IsBorelSet X t A) ∧ ∀ A ∈ F, @IsOpen X s A := by
  let G := countableBasis X ∪ F
  have hs : @SecondCountableTopology X (generateFrom G) := SecondCountableTopology.mk'
    ((countable_countableBasis X).union hc)
  have hst : (generateFrom G) ≤ t := by
    refine le_trans ?_ (eq_generateFrom_countableBasis X).symm.le
    exact generateFrom_anti subset_union_left
  refine ⟨(generateFrom G), hs, ?_, ?_, fun _ h ↦ isOpen_generateFrom_of_mem (Or.inr h)⟩
  · apply (@t2Space_iff X (generateFrom G)).mpr
    intro x y h
    obtain ⟨U,V,hu,hv,hx,hy,hd⟩ := t2_separation h
    exact ⟨U,V,hst _ hu,hst _ hv,hx,hy,hd⟩
  · intro A ha
    have h : @borel X (generateFrom G) ≤ borel X := by
      rw [borel_eq_generateFrom_of_subbasis (t := (generateFrom G)) (s := G) rfl]
      apply MeasurableSpace.generateFrom_le
      rintro a (h | h)
      · exact MeasurableSpace.measurableSet_generateFrom (isOpen_of_mem_countableBasis h)
      exact borel_iff.mp (hb _ h)
    exact (@borel_iff X t A).mpr (h _ (MeasurableSpace.measurableSet_generateFrom ha))

private theorem open_tau {s : TopologicalSpace X} [@SecondCountableTopology X s]
    (hs : ∀ A : Set X, @IsOpen X s A → @IsBorelSet X t A)
    (h : SelectionS1 (@borelTauCovers X t) (@borelTauCovers X t)) :
    SelectionS1 (@tauCovers X s) (@tauCovers X s) := by
  intro U hu
  choose V hv hV hc using fun n ↦ tauCovers_countable (hu n)
  obtain ⟨W, hw, hw'⟩ := h V fun n ↦ ⟨(hV n).1.toIsCover, hc n,
    fun A ha ↦ hs _ ((hV n).1.isOpen A ha), (hV n).2⟩
  have hm (n) := hv n (hw n)
  refine ⟨W, hm, ⟨hw'.1, ?_⟩, hw'.2.2.2⟩
  rintro _ ⟨n,rfl⟩
  exact (hu n).1.isOpen _ (hm n)

private theorem aux_gamma {s : TopologicalSpace X} {U : ℕ → Set (Set X)}
    (ho : ∀ n, ∀ A ∈ U n, @IsOpen X s A) (hu : ∀ n, U n ∈ @borelTauCovers X t)
    (h : SelectionS1 (@tauCovers X s) (@gammaCovers X s)) :
    ∃ W, (∀ n, W n ∈ U n) ∧ range W ∈ @borelGammaCovers X t := by
  obtain ⟨W, hw, hg⟩ := h U fun n ↦ ⟨⟨(hu n).1, ho n⟩, (hu n).2.2.2⟩
  refine ⟨W, hw, hg.2, countable_range _, ?_⟩
  rintro _ ⟨n,rfl⟩
  exact (hu n).2.2.1 _ (hw n)

/-- The two countable Borel τ-selection properties agree on every second
countable Hausdorff space. -/
public theorem tau_iff [T2Space X] [SecondCountableTopology X] :
    SelectionS1 (borelTauCovers X) (borelTauCovers X) ↔
      SelectionS1 (borelTauCovers X) (borelGammaCovers X) := by
  refine ⟨fun h U hu ↦ ?_, fun h ↦ selectionS1_mono h subset_rfl
    (RandomTowers.borelGammaCovers_subset X)⟩
  obtain ⟨s, hs, ht, hb, ho⟩ := refine_topology (countable_iUnion fun n ↦ (hu n).2.1)
    (by intro A ha; obtain ⟨n,hn⟩ := mem_iUnion.mp ha; exact (hu n).2.2.1 A hn)
  exact aux_gamma (t := t) (s := s) (fun n _ ha ↦ ho _ (mem_iUnion.mpr ⟨n,ha⟩)) hu
    ((@tauTau_iff_tauGamma X s ht hs).mp (open_tau (t := t) hb h))

private theorem select_borel [T2Space X] [SecondCountableTopology X]
    (h : SelectionS1 (borelTauCovers X) (borelTauCovers X)) (G : ℕ → ℕ → Set X)
    (hb : ∀ n m, IsBorelSet (G n m)) (hl : ∀ x n, ∀ᶠ m in atTop, x ∈ G n m) :
    ∃ g : ℕ → ℕ, ∀ x, ∀ᶠ n in atTop, x ∈ G n (g n) := by
  obtain ⟨s, hs, ht, hbo, ho⟩ := refine_topology
    (F := ⋃ n, range (G n)) (countable_iUnion fun _ ↦ countable_range _)
    (by intro A ha; obtain ⟨n, m, rfl⟩ := mem_iUnion.mp ha; exact hb n m)
  have ho' : @SelectsOn X s univ := @selectsOn_univ_of_gammaTau X s ht hs
    (selectionS1_mono (open_tau (t := t) hbo h) (@gammaCovers_subset_tauCovers X s) subset_rfl)
  obtain ⟨g, hg⟩ := ho' G (fun n m ↦ ho _ (mem_iUnion.mpr ⟨n, mem_range_self m⟩)) hl
  exact ⟨g, fun x ↦ hg x trivial⟩

/-- For either Borel τ-selection property every relative Gδ is a relative Fσ. -/
public theorem sigma_of_tau {A : Set ℝ}
    (h : SelectionS1 (borelTauCovers A) (borelTauCovers A)) :
    EncyclopediaAndHandbook.IsSigmaSetReal A := by
  intro Y hy
  obtain ⟨U, hu, he⟩ := hy.eq_iInter_nat
  choose V hv hv' using fun i ↦ (hu i).isClosed_compl.isGδ.eq_iInter_nat
  let F (n m : ℕ) := ⋂ i ∈ Iic n, ⋃ j ∈ Iic m, (V i j)ᶜ
  have hf (n m) : IsClosed (F n m) := isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    (finite_Iic m).isClosed_biUnion fun j _ ↦ (hv i j).isClosed_compl
  have hb (n m) : IsBorelSet (F n m ∪ Yᶜ) :=
    borel_iff.mpr (by rw [← BorelSpace.measurable_eq (α := A)]
                      exact (hf n m).measurableSet.union hy.measurableSet.compl)
  have hl (x : A) (n : ℕ) : ∀ᶠ m in atTop, x ∈ F n m ∪ Yᶜ := by
    by_cases hx : x ∈ Y
    · have hh (i : ℕ) : ∃ j, x ∉ V i j := by
        by_contra! hs
        have h' : x ∈ (U i)ᶜ := (hv' i).symm ▸ mem_iInter.mpr hs
        exact h' (mem_iInter.mp (he ▸ hx) i)
      choose j hj using hh
      obtain ⟨M, hM⟩ := ((finite_Iic n).image j).bddAbove
      filter_upwards [eventually_ge_atTop M] with m hm
      exact Or.inl (mem_iInter₂.mpr fun i hi ↦ mem_iUnion₂.mpr
        ⟨j i, (hM (mem_image_of_mem _ hi)).trans hm, hj i⟩)
    exact Eventually.of_forall fun _ ↦ Or.inr hx
  obtain ⟨g, hg⟩ := select_borel h _ hb hl
  refine ⟨fun k ↦ ⋂ n ∈ Ici k, F n (g n), fun _ ↦ isClosed_iInter fun n ↦
    isClosed_iInter fun _ ↦ hf _ _, ?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hg x)
    exact mem_iUnion.mpr ⟨k, mem_iInter₂.mpr fun n hn ↦
      (hk n hn).resolve_right fun h' ↦ h' hx⟩
  intro hx
  obtain ⟨k, hk⟩ := mem_iUnion.mp hx
  rw [he]
  refine mem_iInter.mpr fun i ↦ ?_
  obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp (mem_iInter₂.mp
    (mem_iInter₂.mp hk (max k i) (mem_Ici.mpr (le_max_left k i)))
    i (mem_Iic.mpr (le_max_right k i)))
  by_contra h
  have h' : x ∈ (U i)ᶜ := h
  rw [hv' i] at h'
  exact hj (mem_iInter.mp h' j)

private theorem tau_of_countable [Countable X] :
    SelectionS1 (borelTauCovers X) (borelGammaCovers X) := by
  intro U hu
  let : TopologicalSpace X := ⊥
  exact aux_gamma (t := t) (s := ⊥) (fun _ _ _ ↦ trivial) hu
    (selectionS1_mono (GammaPair.gerlitsNagy_of_countable X) tauCovers_subset_omegaCovers
      subset_rfl)

/-- The absence of uncountable σ-sets of reals. -/
@[expose] public def SmallSigma : Prop :=
  ∀ A : Set ℝ, EncyclopediaAndHandbook.IsSigmaSetReal A → A.Countable

/-- If there are no uncountable σ-sets, Borel τ to γ selection is hereditary. -/
public theorem proved3430 (hs : SmallSigma) :
    Opit2Ch01To17.TsabanS1BorelTauGammaHereditary := by
  intro A Y hsub h
  have : Countable Y := ((hs A (sigma_of_tau (tau_iff.mpr h))).mono hsub).to_subtype
  exact tau_of_countable

/-- If there are no uncountable σ-sets, Borel τ to τ selection is hereditary. -/
public theorem proved3758 (hs : SmallSigma) :
    SpmAndArxivSurveys.TsabanHeredityBorelTauCoversS1 := by
  intro A Y hsub h
  exact tau_iff.mpr (proved3430 hs A Y hsub (tau_iff.mp h))

/-- Both heredity assertions are equivalent in ZFC. -/
public theorem equivalent3758 : SpmAndArxivSurveys.TsabanHeredityBorelTauCoversS1 ↔
    Opit2Ch01To17.TsabanS1BorelTauGammaHereditary :=
  ⟨fun h A Y hs ha ↦ tau_iff.mp (h A Y hs (tau_iff.mpr ha)),
    fun h A Y hs ha ↦ tau_iff.mpr (h A Y hs (tau_iff.mp ha))⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp3430
