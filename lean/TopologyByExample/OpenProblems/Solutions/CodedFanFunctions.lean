/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CodedFanTests
public import TopologyByExample.OpenProblems.Solutions.TbeOp0640

/-!
# A non-σ-bounded space X with Kσδ pointwise function space

These are negative answers to Tkachuk, *A Cp-Theory Problem Book*, Vol. 2,
Open Problems 4.1.4 (Kσδ version), 4.1.6 and 4.1.7.
A function is encoded by its value at the non-isolated point and deviations
from that value at all other points, with each real number mapped into
the open interval. The tests of CodedFanTests characterize exactly the
range of this embedding. Taking preimages under its Stone–Čech extension
gives the required presentation in the Stone–Čech compactification.

Codex (OpenAI GPT-6) wrote this file under the direction of Evgenii Pavlov,
adapting the interval calculations and Stone–Čech argument from TbeOp0640
written by Antigravity (Google Gemini 4 Neon) under the same direction.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CodedFans

private def tau (t : ℝ) : ℝ := t / (1 + |t|)

private def tauInv (v : ℝ) : ℝ := v / (1 - |v|)

private lemma tau_abs_lt_one (t : ℝ) : |tau t| < 1 := by
  have hpos : 0 < 1 + |t| := by positivity
  rw [tau, abs_div, abs_of_pos hpos, div_lt_one hpos]
  linarith

private lemma tau_mem_Icc (t : ℝ) : tau t ∈ Icc (-1 : ℝ) 1 := by
  have h := abs_lt.mp (tau_abs_lt_one t)
  exact ⟨le_of_lt h.1, le_of_lt h.2⟩

private lemma tauInv_tau (t : ℝ) : tauInv (tau t) = t := by
  have hpos : 0 < 1 + |t| := by positivity
  have habs : |tau t| = |t| / (1 + |t|) := by
    rw [tau, abs_div, abs_of_pos hpos]
  rw [tauInv, habs, tau]
  have h1 : 1 - |t| / (1 + |t|) = 1 / (1 + |t|) := by field_simp; ring
  rw [h1]
  field_simp

private lemma abs_tau_le_inv {t : ℝ} {j : ℕ} (h : |t| ≤ 1 / ((j : ℝ) + 1)) :
    |tau t| ≤ 1 / ((j : ℝ) + 2) := by
  have hpos1 : 0 < 1 + |t| := by positivity
  have hpos2 : 0 < (j : ℝ) + 2 := by positivity
  have hpos3 : 0 < (j : ℝ) + 1 := by positivity
  rw [tau, abs_div, abs_of_pos hpos1, div_le_div_iff₀ hpos1 hpos2]
  have h1 : |t| * ((j : ℝ) + 1) ≤ 1 := by rwa [le_div_iff₀ hpos3] at h
  linarith

private lemma abs_tauInv_le_of_abs_le {v : ℝ} {j : ℕ} (h : |v| ≤ 1 / ((j : ℝ) + 2)) :
    |tauInv v| ≤ 1 / ((j : ℝ) + 1) := by
  have hpos2 : 0 < (j : ℝ) + 2 := by positivity
  have hpos1 : 0 < (j : ℝ) + 1 := by positivity
  have hv1 : |v| < 1 := by
    have : 1 / ((j : ℝ) + 2) < 1 := by
      rw [div_lt_one hpos2]
      linarith
    exact lt_of_le_of_lt h this
  have hden : 0 < 1 - |v| := by linarith
  rw [tauInv, abs_div, abs_of_pos hden, div_le_div_iff₀ hden hpos1]
  have h1 : |v| * ((j : ℝ) + 2) ≤ 1 := by rwa [le_div_iff₀ hpos2] at h
  linarith

private def piFun (z : ↥Good) (x : XSpace) : ℝ :=
  match x.val with
  | none => tauInv (z.val.1 : ℝ)
  | some α => tauInv (z.val.1 : ℝ) + tauInv (z.val.2 α : ℝ)

private lemma continuous_piFun (z : ↥Good) : Continuous (piFun z) := by
  rw [continuous_iff_continuousAt]
  intro x
  rcases x with ⟨o⟩
  cases o with
  | some α =>
    have hnhds : ({⟨some α⟩} : Set XSpace) ∈ 𝓝 (⟨some α⟩ : XSpace) :=
      (isOpen_singleton_some α).mem_nhds rfl
    rw [ContinuousAt, tendsto_iff_forall_eventually_mem]
    intro U hU
    filter_upwards [hnhds] with y hy
    rw [mem_singleton_iff.mp hy]
    exact mem_of_mem_nhds hU
  | none =>
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    rcases exists_nat_one_div_lt hε with ⟨j, hj⟩
    let V : Set XSpace :=
      {y : XSpace | match y.val with | none => True | some α => α ∉ large z.val j}
    have hVopen : IsOpen V := by
      rw [isOpen_XSpace_iff]
      intro _
      refine inIdeal_mono ?_ (z.property.2.2 j)
      intro α hα
      exact not_not.mp hα
    have hVnhds : V ∈ 𝓝 (⟨none⟩ : XSpace) := hVopen.mem_nhds trivial
    filter_upwards [hVnhds] with y hy
    rcases y with ⟨o⟩
    cases o with
    | none => simpa only [dist_self] using hε
    | some α =>
      have hdist : dist (piFun z ⟨some α⟩) (piFun z ⟨none⟩) = |tauInv (z.val.2 α : ℝ)| := by
        simp only [piFun, Real.dist_eq, add_sub_cancel_left]
      rw [hdist]
      have hle : |(z.val.2 α : ℝ)| ≤ 1 / ((j : ℝ) + 2) := le_of_not_gt hy
      exact lt_of_le_of_lt (abs_tauInv_le_of_abs_le hle) hj

private def piMap (z : ↥Good) : CpSpace XSpace :=
  ⟨piFun z, continuous_piFun z⟩

private lemma continuous_piMap : Continuous piMap := by
  refine Continuous.subtype_mk (continuous_pi fun x => ?_) _
  have hc_cont : Continuous (fun z : ↥Good => tauInv (z.val.1 : ℝ)) := by
    refine Continuous.div (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal))
      (continuous_const.sub (continuous_abs.comp
        (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)))) ?_
    intro z
    exact ne_of_gt (sub_pos.mpr (z.property.1))
  rcases x with ⟨o⟩
  cases o with
  | none => exact hc_cont
  | some α =>
    refine hc_cont.add ?_
    refine Continuous.div
      (continuous_subtypeVal.comp ((continuous_apply α).comp
        (continuous_snd.comp continuous_subtypeVal)))
      (continuous_const.sub (continuous_abs.comp
        (continuous_subtypeVal.comp ((continuous_apply α).comp
          (continuous_snd.comp continuous_subtypeVal))))) ?_
    intro z
    exact ne_of_gt (sub_pos.mpr (z.property.2.1 α))

private def compress (u : ℝ) : Icc (-1 : ℝ) 1 := ⟨tau u, tau_mem_Icc _⟩

private def encode (f : CpSpace XSpace) : Cube :=
  (compress (f.val ⟨none⟩), fun α => compress (f.val ⟨some α⟩ - f.val ⟨none⟩))

private lemma continuous_encode : Continuous encode := by
  have hc : Continuous compress := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_id.div (continuous_const.add continuous_abs) (fun x => by positivity)
  have ev (x : XSpace) : Continuous (fun f : CpSpace XSpace => f.val x) :=
    (continuous_apply _).comp continuous_subtypeVal
  exact (hc.comp (ev ⟨none⟩)).prodMk (continuous_pi fun α =>
    hc.comp ((ev ⟨some α⟩).sub (ev ⟨none⟩)))

private lemma encode_mem (f : CpSpace XSpace) : encode f ∈ Good := by
  have hideal_tol : ∀ j : ℕ,
      InIdeal {α : Gamma | 1 / ((j : ℝ) + 1) < |f.val ⟨some α⟩ - f.val ⟨none⟩|} := by
    intro j
    let U : Set XSpace := {x : XSpace | |f.val x - f.val ⟨none⟩| < 1 / ((j : ℝ) + 1)}
    have hUopen : IsOpen U :=
      isOpen_lt (continuous_abs.comp (f.property.sub continuous_const)) continuous_const
    have hUnone : (⟨none⟩ : XSpace) ∈ U := by
      simp only [U, mem_ofPred_eq, sub_self, abs_zero]
      positivity
    have hI := (isOpen_XSpace_iff.mp hUopen) hUnone
    refine inIdeal_mono (fun α hα => ?_) hI
    simp only [mem_ofPred_eq, U, not_lt]
    exact le_of_lt hα
  refine ⟨tau_abs_lt_one _, fun _ => tau_abs_lt_one _, fun j => ?_⟩
  refine inIdeal_mono ?_ (hideal_tol j)
  intro α hα
  exact lt_of_not_ge fun hle => (not_le.mpr hα) (abs_tau_le_inv hle)

private lemma decode_encode (f : CpSpace XSpace) : piMap ⟨encode f, encode_mem f⟩ = f := by
  apply Subtype.ext
  funext x
  rcases x with ⟨o⟩
  cases o <;> simp only [piMap, piFun, encode, compress, tauInv_tau, add_sub_cancel]

/-- The cube tests pull back to the Stone–Čech compactification. -/
theorem cp_isKSigmaDelta : IsKSigmaDeltaSpace (CpSpace XSpace) := by
  obtain ⟨E, hE, heq⟩ := good_presentation
  refine ⟨inferInstanceAs (T35Space {f : XSpace → ℝ // Continuous f}), ?_⟩
  let β : StoneCech (CpSpace XSpace) → Cube := stoneCechExtend continuous_encode
  have hβ : Continuous β := continuous_stoneCechExtend continuous_encode
  have hunit (f : CpSpace XSpace) : β (stoneCechUnit f) = encode f :=
    stoneCechExtend_stoneCechUnit continuous_encode f
  refine ⟨fun n m => β ⁻¹' (E n m), fun n m => ((hE n m).isClosed.preimage hβ).isCompact, ?_⟩
  ext p
  simp only [mem_range, mem_iInter, mem_iUnion, mem_preimage]
  constructor
  · rintro ⟨f, rfl⟩ n
    rw [hunit]
    have hf := encode_mem f
    rw [heq] at hf
    exact mem_iUnion.mp (mem_iInter.mp hf n)
  · intro hp
    have hg : β p ∈ Good := by
      rw [heq]
      exact mem_iInter.mpr fun n => mem_iUnion.mpr (hp n)
    let z : ↥Good := ⟨β p, hg⟩
    refine ⟨piMap z, ?_⟩
    by_contra hne
    obtain ⟨V, U, hV, hU, hzV, hpU, hd⟩ := t2_separation hne
    have hopen : IsOpen (piMap ⁻¹' (stoneCechUnit ⁻¹' V)) :=
      (hV.preimage continuous_stoneCechUnit).preimage continuous_piMap
    rw [isOpen_induced_iff] at hopen
    obtain ⟨W, hW, he⟩ := hopen
    have hz : β p ∈ W := by
      have : z ∈ Subtype.val ⁻¹' W := he ▸ hzV
      exact this
    have hO : IsOpen (U ∩ β ⁻¹' W) := hU.inter (hW.preimage hβ)
    obtain ⟨f, hf⟩ := denseRange_stoneCechUnit.exists_mem_open hO ⟨p, hpU, hz⟩
    have hw : encode f ∈ W := hunit f ▸ (show β (stoneCechUnit f) ∈ W from hf.2)
    have hmem : (⟨encode f, encode_mem f⟩ : ↥Good) ∈ Subtype.val ⁻¹' W := hw
    rw [he] at hmem
    have hfv : stoneCechUnit (piMap ⟨encode f, encode_mem f⟩) ∈ V := hmem
    rw [decode_encode] at hfv
    exact Set.disjoint_left.mp hd hfv hf.1

/-- The Kσδ property of the pointwise function space does not imply σ-compactness. -/
theorem op0440 : ¬ TkachukCpOpenProblems.CpKSigmaDeltaImpliesSigmaCompact := by
  intro h
  exact not_sigmaCompactSpace_XSpace (h XSpace inferInstance cp_isKSigmaDelta)

/-- Taking the function space itself as a frame need not give σ-boundedness. -/
theorem op1458 : ¬ TkachukCpOpenProblems.CpKSigmaDeltaFramedImpliesSigmaBounded := by
  intro h
  exact not_isSigmaBounded_XSpace
    (h XSpace inferInstance ⟨{f : XSpace → ℝ | Continuous f}, Subset.rfl, cp_isKSigmaDelta⟩)

/-- For the Lindelöf framed variant even the original example of Leiderman
(Theorem 2 and Example 2, as formalized for 0640) suffices. -/
theorem op1104 : ¬ TkachukCpOpenProblems.LindelofCpKAnalyticFramedImpliesSigmaCompact := by
  intro h
  apply TbeOp0640.disproved
  intro X t hX hL hc
  exact h X hX hL ⟨{f : X → ℝ | Continuous f}, Subset.rfl, hc⟩

end TopologyByExample.OpenProblems.Solutions.CodedFans
