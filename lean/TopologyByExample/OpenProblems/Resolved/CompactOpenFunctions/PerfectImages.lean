/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.FunctionSpaces

/-!
# Three perfect-image questions with the same counterexample

The M₀, covering-dimension and cozero-cover hypotheses each give a clopen base.
Together with the network from a stratification, this rules out the three representations.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

section

open Set Topology TopologicalSpace M1M3
open PerfectSigmaNetworks ZeroDimensionalPerfectNetworks EncirclingFunctionObstruction
open TopologyByExample.OpenProblems

variable {Z : Type} [t : TopologicalSpace Z]

theorem ofStratifiable (h : IsStratifiableSpace Z) : Nonempty (ClosedStratification t) := by
  obtain ⟨t1, G, o, c, m⟩ := h
  let I := {U : Set Z // IsOpen U}
  apply closedStratification_of_cushionedPairBase
  apply IndexedCushionedPairBase.assemble (fun n (i : I) => G n i.val) (fun _ i => i.val)
  · exact fun n i => (o n _ i.property).1
  · exact fun n i => subset_closure.trans (o n _ i.property).2
  · intro n x
    let V := ({x} : Set Z)ᶜ
    have ov : IsOpen V := isClosed_singleton.isOpen_compl
    refine ⟨(closure (G n V))ᶜ, isClosed_closure.isOpen_compl,
      fun h => (o n _ ov).2 h rfl, ?_⟩
    intro i miss
    apply disjoint_left.mpr
    intro y hy yi
    exact hy (subset_closure (m n _ V i.property ov
      (fun z hz e => miss ((show z = x from e) ▸ hz)) yi))
  · intro x U ou xu
    obtain ⟨n, hn⟩ := mem_iUnion.mp ((c U ou).ge xu)
    exact ⟨n, ⟨U, ou⟩, hn, Subset.rfl⟩

theorem ofM1 (h : IsM1Space Z) : Nonempty (ClosedStratification t) := by
  obtain ⟨reg, t1, I, B, cp, base⟩ := h
  apply closedStratification_of_closedQuasiBase
  let Q n := fun i => closure (B n i)
  refine ⟨fun n => range (Q n), fun n => indexedCP_range _ (indexedCP_closures _ (cp n)), ?_, ?_⟩
  · rintro n _ ⟨i, rfl⟩
    exact isClosed_closure
  intro x U ou xu
  obtain ⟨W, ow, xw, wu⟩ := isCompact_singleton.exists_isOpen_closure_subset
    (ou.mem_nhdsSet.mpr (singleton_subset_iff.mpr xu))
  obtain ⟨V, hv, xv, vw⟩ := base.exists_subset_of_mem_open (xw (mem_singleton _)) ow
  have ov := base.isOpen hv
  obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hv
  exact ⟨n, _, _, mem_range_self i, ov, xv, subset_closure, (closure_mono vw).trans wu⟩

/-- Use the closed profile partition on each CP row of a closed quasi-base. -/
theorem sigma_of_stratification (G : ClosedStratification t) :
    Nonempty (SigmaNetwork Z) := by
  classical
  obtain ⟨Q, cp, cl, base⟩ := closedQuasiBase_of_closedStratification G
  let F n := fun a : Q n => a.val
  let L n := closedProfileLayer G (F n)
  have spec n := closedProfileLayer_spec G (F n) (fun i => cl n _ i.property) (cp n)
  let rows k := range (L (Nat.unpair k).1 (Nat.unpair k).2)
  refine ⟨⟨rows, ?_, ?_⟩⟩
  · intro k x
    let n := (Nat.unpair k).1
    let m := (Nat.unpair k).2
    obtain ⟨V, ov, xv, only⟩ := (spec n).2.2.2 m x
    let b : rows k := ⟨L n m (closedRowProfile (F n) x), mem_range_self _⟩
    refine ⟨V, ov.mem_nhds xv, (finite_singleton b).subset ?_⟩
    rintro ⟨B, ⟨p, rfl⟩⟩ h
    exact Subtype.ext (congrArg (L n m) (only p h))
  intro U ou x xu
  obtain ⟨n, B, W, bq, _, xw, wb, bu⟩ := base x U ou xu
  obtain ⟨m, hm⟩ := (spec n).2.1 x
  let p := closedRowProfile (F n) x
  refine ⟨Nat.pair n m, L n m p, ?_, hm, ?_⟩
  · have e : rows (Nat.pair n m) = range (L n m) :=
      congrArg (fun k : ℕ × ℕ => range (L k.1 k.2)) (Nat.unpair_pair n m)
    rw [e]
    exact mem_range_self p
  · intro y hy
    exact bu (mem_iInter₂.mp hy.1 (⟨B, bq⟩ : Q n) (wb xw : (⟨B, bq⟩ : Q n) ∈ p))

theorem no_perfect [T1Space Z] (G : ClosedStratification t) (base : HasClopenBase Z)
    (f : Z → IrrC) : ¬ IsPerfectMap f := by
  have : T4Space Z := {toNormalSpace := StratifiablePunctureBands.normalSpace G}
  obtain ⟨N⟩ := sigma_of_stratification G
  rintro ⟨cont, cl, onto, fib⟩
  exact baire_no_zero_dimensional_perfect_preimage N base f cont cl onto fib

theorem clopen_of_dimension [T1Space Z] (d : CoveringDimLe 0 Z) : HasClopenBase Z := by
  intro U ou x xu
  let W (i : Fin 2) := if i = 0 then U else ({x} : Set Z)ᶜ
  have op (i) : IsOpen (W i) := by
    unfold W
    split
    · exact ou
    · exact isClosed_singleton.isOpen_compl
  have cov : ⋃ i, W i = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases e : y = x
    · exact mem_iUnion.mpr ⟨0, by simpa [W, e] using xu⟩
    · exact mem_iUnion.mpr ⟨1, by simpa [W] using e⟩
  obtain ⟨m, V, h, c, ord⟩ := d 2 W op cov
  obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp c x
  obtain ⟨o, i, sub⟩ := h j
  have ie : i = 0 := by
    by_contra ne
    have hx := sub hj
    simp [W, ne] at hx
  refine ⟨V j, ⟨?_, o⟩, hj, by simpa [W, ie] using sub⟩
  rw [← isOpen_compl_iff]
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  obtain ⟨k, hk⟩ := iUnion_eq_univ_iff.mp c y
  refine ⟨V k, ?_, (h k).1, hk⟩
  intro z zk zj
  have e : k = j := (ncard_le_one_iff_subsingleton.mp (ord z)) (x := k) (y := j) zk zj
  exact hy (e ▸ hk)

theorem clopen_of_strong [T1Space Z] [NormalSpace Z] (d : StronglyZeroDimensional Z) :
    HasClopenBase Z := by
  intro U ou x xu
  obtain ⟨f, f0, f1, _⟩ := exists_continuous_zero_one_of_isClosed ou.isClosed_compl
    (isClosed_singleton (x := x)) (disjoint_singleton_right.mpr (not_not.mpr xu))
  have one : f x = 1 := f1 (mem_singleton x)
  let g (i : Fin 2) := if i = 0 then f else (1 - f)
  have cov : (⋃ i, {y | g i y ≠ 0}) = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases h : f y = 0
    · exact mem_iUnion.mpr ⟨1, by simp [g, h]⟩
    · exact mem_iUnion.mpr ⟨0, by simpa [g] using h⟩
  obtain ⟨m, V, h, c⟩ := d 2 g cov
  obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp c x
  obtain ⟨o, i, sub⟩ := h j
  have ie : i = 0 := by
    by_contra ne
    have hx := sub hj
    simp [g, ne, one] at hx
  refine ⟨V j, o, hj, ?_⟩
  intro y hy
  by_contra hn
  have bad : f y ≠ 0 := by simpa [g, ie] using sub hy
  exact bad (f0 hn)

theorem no_m0 (h : PearlTopologyProceedings1.IsM0Space Z) (f : Z → IrrC) :
    ¬ IsPerfectMap f := by
  obtain ⟨reg, t1, I, B, cp, b⟩ := h
  obtain ⟨G⟩ := ofM1 (Z := Z) ⟨reg, t1, I, B, fun n => (cp n).1, b⟩
  apply no_perfect G _ f
  intro U ou x xu
  obtain ⟨V, hv, xv, sub⟩ := b.exists_subset_of_mem_open xu ou
  obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hv
  exact ⟨_, (cp n).2 i, xv, sub⟩

theorem no_em3 : ¬ PearlTopologyProceedings1.IsEm3Space IrrC := by
  rintro ⟨Z, tZ, f, s, d, p⟩
  have := s.1
  obtain ⟨G⟩ := ofStratifiable s
  exact no_perfect G (clopen_of_dimension d) f p

theorem no_strong_m1 (h : IsM1Space Z) (d : StronglyZeroDimensional Z) (f : Z → IrrC) :
    ¬ IsPerfectMap f := by
  have := h.2.1
  obtain ⟨G⟩ := ofM1 h
  have := StratifiablePunctureBands.normalSpace G
  exact no_perfect G (clopen_of_strong d) f

theorem op0264 : ¬ PearlTopologyProceedings1.PearlClassic4EveryM1IsPerfectImageOfM0 := by
  intro h
  obtain ⟨_, _, f, m0, p⟩ := h IrrC op0217
  exact no_m0 m0 f p

theorem op0368 : ¬ PearlTopologyProceedings1.PearlClassic4EveryStratifiableIsEm3 :=
  fun h => no_em3 (h IrrC irr_stratifiable)

theorem op1384 : ¬ Opit2Ch01To17.GruenhageM1PerfectImageStronglyZeroDimM1 := by
  intro h
  obtain ⟨_, _, f, m1, d, p⟩ := h IrrC op0217
  exact no_strong_m1 m1 d f p

/-- All four assertions hold for one and the same compact-open space. -/
theorem corollary22_1 :
    (∀ H : Set IrrC, IsM1Space H) ∧
    ¬ PearlTopologyProceedings1.IsEm3Space IrrC ∧
    (¬ ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y → IrrC),
      PearlTopologyProceedings1.IsM0Space Y ∧ IsPerfectMap f) ∧
    (¬ ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y → IrrC),
      IsM1Space Y ∧ StronglyZeroDimensional Y ∧ IsPerfectMap f) := by
  refine ⟨fun H => hereditary_m1 H, no_em3, ?_, ?_⟩
  · rintro ⟨Y, tY, f, h, hf⟩
    exact no_m0 h f hf
  · rintro ⟨Y, tY, f, h, d, hf⟩
    exact no_strong_m1 h d f hf

end

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
