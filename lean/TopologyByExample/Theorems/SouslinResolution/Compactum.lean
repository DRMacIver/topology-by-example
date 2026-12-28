/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SouslinResolution.Space
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.SouslinResolution.SplittingStep

/-!
# A countably tight compactum which is not sequentially compact

Let a Souslin tree and a guess be given: finite sets `H c n` of stages and intervals of natural
numbers for each stage `c`, such that for every function `φ` there is a stage `c` where `φ (H c n)`
is bounded by the end of the interval for infinitely many `n` of each colour. Then there is a
compact Hausdorff space of countable tightness which is not sequentially compact.

We take the limit space of the tree with resolutions which split sequences, and the closed subspace
of the points `y` with `y o = ∞` and of one point `y` with `y o = m` for each natural number `m`.
If a subsequence of these points converged to `x`, then let `φ s l` be a member `m > l` of the
subsequence such that the coordinates at the stages in `s` are close to those of `x`. At the
stage given by the guess the map which resolves `x` would have two limits along the subsequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SouslinResolution

variable {Ω : Type*} [LinearOrder Ω]

/-- The isolated point with the number `m`. -/
private noncomputable def isolated (o : Ω) (m : ℕ) : Ω → ℕ∞ :=
  Function.update (fun _ ↦ 0) o m

private theorem isolated_apply (o : Ω) (m : ℕ) : isolated o m o = m := Function.update_self _ _ _

/-- The isolated points and the points with the value `∞` at `o`. -/
private def Trimmed (o : Ω) : Set (Ω → ℕ∞) := {y | ∀ m : ℕ, y o = m → y = isolated o m}

private theorem isolated_mem (o : Ω) (m : ℕ) : isolated o m ∈ Trimmed o := fun k hk ↦ by
  rw [isolated_apply, ENat.natCast_inj] at hk
  rw [hk]

variable [WellFoundedLT Ω]

/-- **A guess and a Souslin tree give a countably tight compactum which is not sequentially
compact.** -/
theorem exists_compact_countablyTight_not_seqCompact_of_fan {Ω : Type} [LinearOrder Ω]
    [WellFoundedLT Ω] [NoMaxOrder Ω] {o : Ω} (ho : IsBot o) (hc : ∀ g : Ω, (Iio g).Countable)
    (hb : ∀ s : Set Ω, s.Countable → BddAbove s) {T : Levels Ω} (hT : T.IsSouslin)
    (H : Ω → ℕ → Finset Ω) (lo hi : Ω → ℕ → ℕ) (col : ℕ → Bool)
    (hguess : ∀ φ : Finset Ω → ℕ → ℕ, ∃ c, o < c ∧ IsFan H lo hi c ∧
      ∀ j k, ∃ n, k ≤ n ∧ col n = j ∧ φ (H c n) (lo c n) ≤ hi c n) :
    ∃ (K : Type) (_ : TopologicalSpace K), CompactSpace K ∧ T2Space K ∧ CountablyTightSpace K ∧
      ¬ SeqCompactSpace K := by
  classical
  let w (j : Bool) : ℕ∞ := if j then 1 else 0
  have hw : w true ≠ w false := by simp [w]
  obtain ⟨F, hF, hv⟩ := T.exists_isStep_all_caught hc ho H lo hi fun n ↦ w (col n)
  let _ := stage F univ
  have := Levels.compactSpace_univ hF
  have : T2Space (Ω → ℕ∞) := Levels.t2Space_univ
  have : Nonempty Ω := ⟨o⟩
  have := Levels.countablyTightSpace_univ hF hc hb hT
  have hcoord (c : Ω) (x : Ω → ℕ∞) : Continuous (coord F c x) := continuous_coord (mem_univ c) x
  have hco : Continuous fun y : Ω → ℕ∞ ↦ y o := by
    have h := hcoord o (fun _ ↦ 0)
    rwa [show coord F o (fun _ ↦ 0) = fun y ↦ y o from funext (coord_of_isBot ho _)] at h
  have hcl : IsClosed (Trimmed o) := by
    simp only [Trimmed, ofPred_forall]
    refine isClosed_iInter fun m ↦ ?_
    have : {y : Ω → ℕ∞ | y o = m → y = isolated o m} =
        (fun y ↦ y o) ⁻¹' {(m : ℕ∞)}ᶜ ∪ {isolated o m} := by
      ext y
      simp [imp_iff_not_or, or_comm]
    rw [this]
    exact ((ENat.isOpen_singleton (ENat.natCast_ne_top m)).isClosed_compl.preimage hco).union
      isClosed_singleton
  refine ⟨Trimmed o, inferInstance, isCompact_iff_compactSpace.mp hcl.isCompact, inferInstance,
    CountablyTightSpace.subtype _, fun hseq ↦ ?_⟩
  obtain ⟨⟨p, hpK⟩, ψ, hψ, hp⟩ := hseq.tendsto_subseq fun m ↦ ⟨isolated o m, isolated_mem o m⟩
  have hp' : Tendsto (fun i ↦ isolated o (ψ i)) atTop (𝓝 p) :=
    (continuous_subtypeVal.tendsto _).comp hp
  have hpo : p o = ⊤ := by
    refine tendsto_nhds_unique ((hco.tendsto p).comp hp')
      ((ENat.tendsto_natCast_nhds_top.comp hψ.tendsto_atTop).congr fun i ↦ ?_)
    exact (isolated_apply o _).symm
  have hlim (c : Ω) : Tendsto (fun i ↦ coord F c p (isolated o (ψ i))) atTop (𝓝 (p c)) := by
    have := ((hcoord c p).tendsto p).comp hp'
    rwa [coord_of_eqOn (eqOn_refl p _)] at this
  have hex (s : Finset Ω) (l : ℕ) : ∃ i, l < ψ i ∧
      ∀ e ∈ s, Near l (p e) (coord F e p (isolated o (ψ i))) := by
    have h1 : ∀ᶠ i in atTop, ∀ e ∈ s, Near l (p e) (coord F e p (isolated o (ψ i))) :=
      (Finset.eventually_all s).mpr fun e _ ↦
        (hlim e).eventually ((isClopen_near l (p e)).isOpen.mem_nhds (Or.inl rfl))
    exact ((hψ.tendsto_atTop.eventually_gt_atTop l).and h1).exists
  choose i hi1 hi2 using hex
  obtain ⟨c, hoc, hfan, hc'⟩ := hguess fun s l ↦ ψ (i s l)
  have hval (j : Bool) : p c = w j := by
    by_contra hne
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((hlim c).eventually (isOpen_ne.mem_nhds hne))
    obtain ⟨k, hk⟩ := hfan.exists_le (ψ N)
    obtain ⟨n, hkn, rfl, hn⟩ := hc' j k
    let a := i (H c n) (lo c n)
    have h1 : lo c n < ψ a := hi1 _ _
    have ha : N ≤ a := (hψ.lt_iff_lt.mp ((hk.trans (hfan.monotone_lo hkn)).trans_lt h1)).le
    refine hN a ha ?_
    have hcaught : Caught F H lo hi o c p n (isolated o (ψ a)) := by
      refine ⟨hpo, ?_, ?_, hi2 _ _⟩
      · rw [isolated_apply]
        exact ENat.natCast_lt_natCast.mpr h1
      · rw [isolated_apply]
        exact ENat.natCast_le_natCast.mpr hn
    rw [coord_of_not_eqOn fun h ↦ hcaught.ne (h hoc).symm, hv c hoc hfan _ _ _ hcaught]
  exact hw ((hval true).symm.trans (hval false))

end TopologyByExample.SouslinResolution
