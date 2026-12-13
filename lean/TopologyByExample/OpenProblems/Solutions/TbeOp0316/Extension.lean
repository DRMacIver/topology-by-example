/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Perfect
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Enrich
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Lower
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Comparisons
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Inductive
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Factorization

/-!
# Lindelöf groups admitting a perfect map to a metric space

Use a compact factor of the Stone–Čech compactification to choose a separator.
The pullback on its frontier is perfect onto its range and collapses no nondegenerate
continuum. The small inductive dimension comparison supplies the next covering
dimension bound, and the same argument iterates on the closed frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

private abbrev Hilbert := ℕ → unitInterval

private theorem factor_separator {X : Type} [TopologicalSpace X] [NormalSpace X]
    {n : ℕ} (hdim : CoveringDimLe n X) (p : X → Hilbert) (hp : Continuous p)
    (u : X → unitInterval) (hu : Continuous u) :
    ∃ (M : Type) (_ : TopologicalSpace M), T2Space M ∧ CompactSpace M ∧
      SecondCountableTopology M ∧ CoveringDimLe n M ∧
      ∃ (f : X → M) (q : M → Hilbert) (v : M → unitInterval),
        Continuous f ∧ Continuous q ∧ Continuous v ∧ (∀ x, q (f x) = p x) ∧
        (∀ x, v (f x) = u x) := by
  let U : C(StoneCech X, unitInterval) :=
    ⟨stoneCechExtend hu, continuous_stoneCechExtend hu⟩
  have hi (i : ℕ) : Continuous (fun x ↦ p x i) := (continuous_apply i).comp hp
  let P (i : ℕ) : C(StoneCech X, unitInterval) :=
    ⟨stoneCechExtend (hi i), continuous_stoneCechExtend (hi i)⟩
  obtain ⟨M, t, ht, hc, hs, hd, g, hg, _, hfact⟩ :=
    factor (K := StoneCech X) (cozero_iff.mpr hdim) (insert U (range P))
      ((countable_range P).insert U)
  obtain ⟨v, hv, he⟩ := hfact U (mem_insert _ _)
  choose a ha hpa using fun i ↦ hfact (P i) (mem_insert_of_mem _ (mem_range_self _))
  refine ⟨M, t, ht, hc, hs, hd, g ∘ stoneCechUnit, fun z i ↦ a i z, v,
    hg.comp continuous_stoneCechUnit, continuous_pi ha, hv, fun x ↦ funext fun i ↦ ?_, ?_⟩
  · exact (hpa i (stoneCechUnit x)).trans (stoneCechExtend_stoneCechUnit (hi i) x)
  · exact fun x ↦ (he (stoneCechUnit x)).trans (stoneCechExtend_stoneCechUnit hu x)

private theorem restrict_cube {X : Type} [TopologicalSpace X] (p : X → Hilbert)
    (hp : Continuous p) (hc : IsClosedMap (rangeFactorization p))
    (hk : ∀ y, IsCompact (p ⁻¹' {y})) (F : Set X) (hF : IsClosed F) :
    IsClosedMap (rangeFactorization (p ∘ (Subtype.val : F → X))) ∧
      ∀ y, IsCompact ((p ∘ (Subtype.val : F → X)) ⁻¹' {y}) := by
  have hm : MapsTo p F univ := mapsTo_univ _ _
  obtain ⟨hclosed, hcomp⟩ := perfect_restrict p hc hk F hF univ hm
  exact enrich _ (hp.restrict hm) hclosed hcomp (p ∘ Subtype.val)
    (hp.comp continuous_subtypeVal) (fun y ↦ ⟨y, mem_univ _⟩)
    (continuous_id.subtype_mk _) (fun _ ↦ rfl)

private theorem perfect_large {X : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    [LindelofSpace X] {n : ℕ} (hdim : CoveringDimLe n X)
    (p : X → Hilbert) (hp : Continuous p) (hc : IsClosedMap (rangeFactorization p))
    (hk : ∀ y, IsCompact (p ⁻¹' {y}))
    (hl : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton) :
    LargeInductiveDimLe n X := by
  induction n generalizing X with
  | zero => exact TbeOp1242.largeInductiveDimLe_zero_of_coveringDimLe_zero hdim
  | succ n ih =>
    intro A O hA ho hao
    obtain ⟨w, h0, h1, hw⟩ := exists_continuous_zero_one_of_isClosed hA ho.isClosed_compl
      (disjoint_compl_right.mono_left hao)
    let u (x : X) : unitInterval := ⟨w x, hw x⟩
    obtain ⟨M, t, ht, hcomp, hs, hd, f, q, v, hf, hq, hv, he, hev⟩ :=
      factor_separator hdim p hp u (w.continuous.subtype_mk _)
    obtain ⟨hfc, hfk⟩ := enrich p hp hc hk f hf q hq he
    have h01 : v ⁻¹' {0} ⊆ (v ⁻¹' {1})ᶜ := by
      intro z hz h
      exact zero_ne_one ((show v z = 0 from hz).symm.trans h)
    obtain ⟨W, hwopen, hw0, hw1, hwfr⟩ := compact_large hd _ _
      (isClosed_singleton.preimage hv) (isClosed_singleton.preimage hv).isOpen_compl h01
    let V := f ⁻¹' W
    have hav : A ⊆ V := by
      intro x hx
      exact hw0 (show v (f x) = 0 from (hev x).trans (Subtype.ext (h0 hx)))
    have hvo : V ⊆ O := by
      intro x hx
      by_contra ho'
      exact hw1 hx (show v (f x) = 1 from (hev x).trans (Subtype.ext (h1 ho')))
    refine ⟨V, hwopen.preimage hf, hav, hvo, ?_⟩
    let F := frontier V
    have hF : IsClosed F := isClosed_frontier
    let : LindelofSpace F := isLindelof_iff_lindelofSpace.mp hF.isLindelof
    let : NormalSpace F := hF.isClosedEmbedding_subtypeVal.normalSpace
    have hm : MapsTo f F (frontier W) := hf.frontier_preimage_subset W
    let r := MapsTo.restrict f F (frontier W) hm
    obtain ⟨hrc, hrk⟩ := perfect_restrict f hfc hfk F hF (frontier W) hm
    have hpl : ∀ C : Set F, IsCompact C → IsConnected C →
        (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton := by
      intro C hc' hconn heq
      have h := hl (Subtype.val '' C) (hc'.image continuous_subtypeVal)
        (hconn.image _ continuous_subtypeVal.continuousOn) (by
          rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
          exact heq x hx y hy)
      intro x hx y hy
      exact Subtype.ext (h ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)
    have hrl : ∀ C : Set F, IsCompact C → IsConnected C →
        (∀ x ∈ C, ∀ y ∈ C, r x = r y) → C.Subsingleton := by
      intro C hc' hconn heq
      apply hpl C hc' hconn
      intro x hx y hy
      exact (he x).symm.trans ((congrArg q (congrArg Subtype.val (heq x hx y hy))).trans (he y))
    have hsm := small_of_perfect_light
      (TbeOp1242.smallInductiveDimLe_of_largeInductiveDimLe hwfr) r
      (hf.restrict hm) hrc hrk hrl
    obtain ⟨hcc, hck⟩ := restrict_cube p hp hc hk F hF
    exact ih (dim_of_small hsm) (p ∘ Subtype.val) (hp.comp continuous_subtypeVal) hcc hck hpl

/-- The covering bound implies the large inductive bound for a Lindelöf group with
a perfect map onto a subspace of the countable cube. -/
theorem large_of_perfect_map {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [LindelofSpace G] [LindelofSpace (G × G)] {n : ℕ}
    (hdim : CoveringDimLe n G) (π : G → (ℕ → unitInterval)) (hπ : Continuous π)
    (hc : IsClosedMap (rangeFactorization π)) (hk : ∀ y, IsCompact (π ⁻¹' {y})) :
    LargeInductiveDimLe n G := by
  obtain ⟨p, hp, hl⟩ := light_map hdim
  let f (x : G) (k : ℕ) :=
    if (Nat.unpair k).1 = 0 then π x (Nat.unpair k).2 else p x (Nat.unpair k).2
  have hf : Continuous f := by
    apply continuous_pi
    intro k
    by_cases ht : (Nat.unpair k).1 = 0
    · simpa [f, ht, Function.comp_def] using (continuous_apply (Nat.unpair k).2).comp hπ
    · simpa [f, ht, Function.comp_def] using (continuous_apply (Nat.unpair k).2).comp hp
  let q (z : Hilbert) (i : ℕ) := z (Nat.pair 0 i)
  obtain ⟨hfc, hfk⟩ := enrich π hπ hc hk f hf q (continuous_pi fun i ↦ continuous_apply _)
    (fun x ↦ funext fun i ↦ by simp [q, f])
  refine perfect_large hdim f hf hfc hfk fun C hC hconn h ↦ hl C hC hconn ?_
  intro x hx y hy
  exact funext fun i ↦ by simpa [f] using congrFun (h x hx y hy) (Nat.pair 1 i)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
