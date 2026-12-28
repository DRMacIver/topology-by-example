/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.PsiRecord
import all TopologyByExample.OpenProblems.Resolved.CpTagTest
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.SparseTwin022
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic.Choose

/-!
# Local data from pairs of compact fibres

A Lindelöf Σ-presentation supplies at most continuum many compact sets
covering all pairs of points. A uniformly dense family on each compact
set admits global continuous representatives. Countable pseudocharacter
lets us attach a countable set of identifying evaluations to each of them.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

variable {X : Type} [TopologicalSpace X]

private theorem identify {D : Set (CpSpace X)} (h : topPseudocharacter D ≤ ℵ₀) (d : D) :
    ∃ T : Set X, T.Countable ∧ ∀ e : D, EqOn d.val.val e.val.val T → d = e := by
  have : T1Space (CpSpace X) := by unfold CpSpace; infer_instance
  obtain ⟨U, ho, hc, he⟩ := CpTag.point h d
  have hit (V : U) : ∃ F : Finset X, ∀ e : D, (∀ x ∈ F, d.val.val x = e.val.val x) →
      e ∈ V.val := by
    have hd : d ∈ V.val := mem_sInter.mp (he ▸ mem_singleton d) _ V.property
    obtain ⟨W, hw, hW⟩ := isOpen_induced_iff.mp (ho V.val V.property)
    obtain ⟨B, hb, hB⟩ := isOpen_induced_iff.mp hw
    rw [← hW, ← hB] at hd ⊢
    obtain ⟨F, t, ht, hs⟩ := isOpen_pi_iff.mp hb d.val.val hd
    refine ⟨F, fun e h' ↦ hs (mem_pi.mpr fun x hx ↦ ?_)⟩
    rw [← h' x hx]
    exact (ht x hx).2
  choose F hF using hit
  have : Countable U := hc.to_subtype
  refine ⟨⋃ V, (F V : Set X), countable_iUnion fun V ↦ (F V).countable_toSet, fun e hd ↦ ?_⟩
  symm
  refine mem_singleton_iff.mp (show e ∈ ({d} : Set D) from ?_)
  rw [he]
  exact mem_sInter.mpr fun V hV ↦ hF ⟨V, hV⟩ e fun x hx ↦ hd (mem_iUnion.mpr ⟨⟨V, hV⟩, hx⟩)

/-- Cover all pairs of points using at most continuum many compact sets. -/
public theorem cover [Nonempty X] (h : IsLindelofSigmaSpace X) :
    ∃ (A : Type) (H : A → Set X), Infinite A ∧ #A ≤ 𝔠 ∧ (∀ a, IsCompact (H a)) ∧
      ∀ x y, ∃ a, x ∈ H a ∧ y ∈ H a := by
  obtain ⟨_, K, M, tK, tM, F, f, hK, ht, hs, hm, hF, hf, hsur⟩ := h
  let P (z : M) := (Subtype.val : F → K × M) ⁻¹' ((univ : Set K) ×ˢ {z})
  let B (z : M) := f '' P z
  have hc (z : M) : IsCompact (B z) :=
    (hF.isClosedEmbedding_subtypeVal.isCompact_preimage
      (isCompact_univ.prod isCompact_singleton)).image hf
  have hv (x : X) : ∃ z : M, x ∈ B z := by
    obtain ⟨p, rfl⟩ := hsur x
    exact ⟨p.val.2, p, ⟨trivial, rfl⟩, rfl⟩
  have : Nonempty M := ⟨(hv (Classical.arbitrary X)).choose⟩
  let := TopologicalSpace.metrizableSpaceMetric M
  have : SecondCountableTopology M := UniformSpace.secondCountable_of_separable M
  refine ⟨ℕ × M × M, fun a ↦ B a.2.1 ∪ B a.2.2, inferInstance,
    cardinal_mk_le_continuum_of_secondCountable_t0, fun a ↦ (hc _).union (hc _), fun x y ↦ ?_⟩
  obtain ⟨m, hx⟩ := hv x
  obtain ⟨n, hy⟩ := hv y
  exact ⟨(0, m, n), Or.inl hx, Or.inr hy⟩

private theorem extend [NormalSpace X] {H : Set X} (hc : IsClosed H) (f : CpSpace H) :
    ∃ g : CpSpace X, ∀ x : H, g.val x.val = f.val x := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hc (⟨f.val, f.property⟩ : C(H, ℝ))
  exact ⟨⟨g, g.continuous⟩, fun x ↦ DFunLike.congr_fun hg x⟩

/-- Lift the approximating families and their tests to the ambient space. -/
public theorem local_data [NormalSpace X] [T2Space X] {A : Type} (H : A → Set X)
    (hc : ∀ a, IsCompact (H a)) (h : TkachukCpCompactUniformlyPsiSeparable) :
    ∃ P : Family X A, P.H = H := by
  classical
  have comp (a) : CompactSpace (H a) := isCompact_iff_compactSpace.mp (hc a)
  choose D hD hp using fun a ↦ h (H a) (comp a) inferInstance
  choose e he using fun a (d : D a) ↦ extend (hc a).isClosed d.val
  choose T ht hd using fun a (d : D a) ↦ identify (hp a) d
  refine ⟨⟨H, fun a ↦ D a, e, fun a d ↦ Subtype.val '' T a d,
    fun a d ↦ (ht a d).image _, ?_, ?_, ?_⟩, rfl⟩
  · rintro a d _ ⟨x, -, rfl⟩
    exact x.property
  · intro a d d' heq
    apply hd a d d'
    intro x hx
    rw [← he a d x, ← he a d' x]
    exact heq (mem_image_of_mem _ hx)
  · intro a r δ hδ
    let g : CpSpace (H a) := ⟨fun x ↦ r.val x.val, r.property.comp continuous_subtypeVal⟩
    obtain ⟨v, hv, hv'⟩ := hD a g δ hδ
    refine ⟨⟨v, hv⟩, fun x hx ↦ ?_⟩
    have hh := he a ⟨v, hv⟩ ⟨x, hx⟩
    change (e a ⟨v, hv⟩).val x = v.val ⟨x, hx⟩ at hh
    rw [hh, abs_sub_comm]
    exact (hv' ⟨x, hx⟩).le

end TopologyByExample.OpenProblems.Resolved.PsiLift
