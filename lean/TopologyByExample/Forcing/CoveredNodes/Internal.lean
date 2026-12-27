/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Internal
public import TopologyByExample.Forcing.CoveredNodes.Principle
public import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.NSVGammaNDefs

/-!
# Nodes with finite covers in transitive models

The internal form of `TopologyByExample.CompactLSpaces.CoveredNodesPrinciple`. The nodes are given
by a set `S` of triples as in `CompactLSpaceIn`. A family of pairs of finite sets, indexed by a set
of countable ordinals, is given by two sets `Y` and `Z` of pairs `(ξ, x)`.

* `IsCoveredNodes`: the three conditions in a transitive model.
* `CoveredNodesIn`: the principle in a transitive model.
* `CoveredNodesIn.exists_sentence`: a closed sentence which expresses the principle.
* `CoveredNodesIn.coveredNodesPrinciple`: in the universe of all sets the internal form implies the
  principle.
* `CoveredNodesIn.not_forall_separableSpace`: there is then a perfectly normal compact Hausdorff
  space which is not separable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs TopologyByExample.Forcing.CompactLSpaces

namespace CompactLSpaces

/-- The point given by the node with number `n` at `m` has the value `true` at `x`. -/
@[expose] def Point (S m n x : ZFSet.{u}) : Prop := Tr S m n x ∧ (x ∈ m ∨ x = m)

/-- The point given by the node with number `n` at `m` is `true` on the section of `Y` at `ξ` and
`false` on the section of `Z` at `ξ`. -/
@[expose] def Fits (o S Y Z ξ m n : ZFSet.{u}) : Prop :=
  ∀ x ∈ o, (ZFSet.pair ξ x ∈ Y → Point S m n x) ∧ (ZFSet.pair ξ x ∈ Z → ¬ Point S m n x)

/-- Each point given by an active node which fits the sections at `ξ` fits the sections at a member
of `b`. The same is true for the function which is `false` everywhere. -/
@[expose] def CoveredBy (o w S Y Z ξ b : ZFSet.{u}) : Prop :=
  (∀ m ∈ o, ∀ n ∈ w, Tr S m n m → Fits o S Y Z ξ m n → ∃ η ∈ b, Fits o S Y Z η m n) ∧
    ((∀ x ∈ o, ZFSet.pair ξ x ∉ Y) → ∃ η ∈ b, ∀ x ∈ o, ZFSet.pair η x ∉ Y)

/-- The set `S` of triples gives nodes with finite covers in the class `T`. Here `o` is the first
uncountable ordinal and `w` the set of natural numbers. -/
structure IsCoveredNodes (T : Set ZFSet.{u}) (o w S : ZFSet.{u}) : Prop where
  /-- Initial parts of nodes are nodes. -/
  coherent : ∀ d ∈ o, ∀ e ∈ d, ∀ n ∈ w, ∃ k ∈ w, ∀ x ∈ o, x ∈ e ∨ x = e → Same S d n e k x
  /-- There is an active node at each ordinal. -/
  active : ∀ d ∈ o, ∃ n ∈ w, Tr S d n d
  /-- In an uncountable family of pairs of finite sets there is one which is covered by finitely
  many earlier ones. -/
  covered : ∀ I ∈ T, ∀ Y ∈ T, ∀ Z ∈ T, (∀ ξ ∈ I, ξ ∈ o) → (∀ b ∈ o, ∃ ξ ∈ I, b ∈ ξ) →
    (∀ ξ ∈ I, ∃ c ∈ T, FinPart T o w c ∧
      ∀ x ∈ o, ZFSet.pair ξ x ∈ Y ∨ ZFSet.pair ξ x ∈ Z → x ∈ c) →
        ∃ ξ ∈ I, ∃ b ∈ T, FinPart T o w b ∧ (∀ η ∈ b, η ∈ I ∧ η ∈ ξ) ∧ CoveredBy o w S Y Z ξ b

end CompactLSpaces

/-- The transitive model `M` has nodes with finite covers. -/
@[expose] def CoveredNodesIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ S ∈ M, IsCoveredNodes M (aleph1In M) ZFSet.omega S

/-! ### A sentence -/

namespace CompactLSpaces

open PureDelta0

private theorem point_def (S m n x : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Point (ρ S) (ρ m) (ρ n) (ρ x)) :=
  (delta0_tr S m n x).and ((mem x m).or (eq x m))

private theorem fits_def (o S Y Z ξ m n : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Fits (ρ o) (ρ S) (ρ Y) (ρ Z) (ρ ξ) (ρ m) (ρ n)) :=
  ball o (((pair_mem (ξ + 1) 0 (Y + 1)).imp (point_def (S + 1) (m + 1) (n + 1) 0)).and
    ((pair_mem (ξ + 1) 0 (Z + 1)).imp (point_def (S + 1) (m + 1) (n + 1) 0).not))

/-- The covering condition is a bounded formula. -/
theorem coveredBy_def (o w S Y Z ξ b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    CoveredBy (ρ o) (ρ w) (ρ S) (ρ Y) (ρ Z) (ρ ξ) (ρ b)) :=
  (ball o (ball (w + 1) ((delta0_tr (S + 2) 1 0 1).imp
    ((fits_def (o + 2) (S + 2) (Y + 2) (Z + 2) (ξ + 2) 1 0).imp
      (bex (b + 2) (fits_def (o + 3) (S + 3) (Y + 3) (Z + 3) 0 2 1)))))).and
  ((ball o (pair_mem (ξ + 1) 0 (Y + 1)).not).imp
    (bex b (ball (o + 1) (pair_mem 1 0 (Y + 2)).not)))

private theorem isCoveredNodes_def (o w S : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    IsCoveredNodes T (ρ o) (ρ w) (ρ S)) := by
  have h₁ := (ball.{u} o (ball 0 (ball (w + 2) (bex (w + 3)
    (below_def (o + 4) (S + 4) 2 3 1 2 0))))).toPureFormula
  have h₂ := (ball.{u} o (bex (w + 1) (delta0_tr (S + 2) 1 0 1))).toPureFormula
  -- the variables are I, Y, Z, ξ, c, x
  have h₃ := (ball.{u} 2 (mem 0 (o + 4))).toPureFormula
  have h₄ := (ball.{u} (o + 3) (bex 3 (mem 1 0))).toPureFormula
  have h₅ := PureFormula.ball.{u} 2 (.ex ((finPart_def (o + 5) (w + 5) 0).and
    (ball (o + 5) (((pair_mem 2 0 4).or (pair_mem 2 0 3)).imp (mem 0 1))).toPureFormula))
  -- the variables are I, Y, Z, ξ, b, η
  have h₆ := PureFormula.bex.{u} 2 (.ex ((finPart_def (o + 5) (w + 5) 0).and
    ((ball 0 ((mem 0 5).and (mem 0 2))).toPureFormula.and
      (coveredBy_def (o + 5) (w + 5) (S + 5) 3 2 1 0).toPureFormula)))
  exact (h₁.and (h₂.and (.all (.all (.all (h₃.imp (h₄.imp (h₅.imp h₆)))))))).of_iff fun _ _ _ _ ↦
    ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun h ↦ ⟨h.coherent, h.active, h.covered⟩⟩

end CompactLSpaces

/-- A closed sentence expresses the principle in each transitive model. -/
theorem CoveredNodesIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ CoveredNodesIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1
    (P := fun T o w ↦ ∃ S ∈ T, IsCoveredNodes T o w S) (.ex (isCoveredNodes_def 1 2 0))
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

/-! ### The universe -/

section Universe

open TopologyByExample.Forcing.SplittingCompacta OrdinalCombinatorics Set

local notation "ov" => SplittingCompacta.val

local notation "en" => SplittingCompacta.enc

private abbrev U : Set ZFSet.{0} := univ

/-- The pairs `(ξ, x)` with `x ∈ y ξ`. -/
private noncomputable def graph (y : OmegaOne → Finset OmegaOne) : ZFSet.{0} :=
  ZFSet.range fun p : {p : OmegaOne × OmegaOne // p.2 ∈ y p.1} ↦
    ZFSet.pair (ov p.val.1) (ov p.val.2)

private theorem mem_graph {y : OmegaOne → Finset OmegaOne} {ξ x : OmegaOne} :
    ZFSet.pair (ov ξ) (ov x) ∈ graph y ↔ x ∈ y ξ := by
  refine ZFSet.mem_range.trans ⟨?_, fun h ↦ ⟨⟨(ξ, x), h⟩, rfl⟩⟩
  rintro ⟨⟨⟨ξ', x'⟩, hx⟩, he⟩
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
  exact val_injective h1 ▸ val_injective h2 ▸ hx

private theorem nodePoint_iff {S : ZFSet.{0}} {d x : OmegaOne} {n : ℕ} :
    TopologyByExample.CompactLSpaces.nodePoint (nodes S) d n x = true ↔
      Point S (ov d) (zfNat n) (ov x) := by
  unfold TopologyByExample.CompactLSpaces.nodePoint Point
  rw [mem_or_eq]
  split_ifs with h
  · rw [nodes_iff, and_iff_left h]
  · exact iff_of_false (by simp) fun h' ↦ h h'.2

private theorem fits_iff {S : ZFSet.{0}} {y z : OmegaOne → Finset OmegaOne} {ξ d : OmegaOne}
    {n : ℕ} : TopologyByExample.CompactLSpaces.Fits
        (TopologyByExample.CompactLSpaces.nodePoint (nodes S) d n) (y ξ) (z ξ) ↔
      Fits (aleph1In U) S (graph y) (graph z) (ov ξ) (ov d) (zfNat n) := by
  constructor
  · intro ⟨h1, h2⟩ x hx
    obtain ⟨x, rfl⟩ := (mem_aleph1 x).mp hx
    exact ⟨fun h ↦ nodePoint_iff.mp (h1 x (mem_graph.mp h)), fun h h' ↦
      Bool.false_ne_true ((h2 x (mem_graph.mp h)).symm.trans (nodePoint_iff.mpr h'))⟩
  · exact fun h ↦ ⟨fun x hx ↦ nodePoint_iff.mpr ((h _ (val_mem x)).1 (mem_graph.mpr hx)),
      fun x hx ↦ Bool.eq_false_iff.mpr fun h' ↦
        (h _ (val_mem x)).2 (mem_graph.mpr hx) (nodePoint_iff.mp h')⟩

private theorem empty_iff {y : OmegaOne → Finset OmegaOne} {ξ : OmegaOne} :
    y ξ = ∅ ↔ ∀ x ∈ aleph1In U, ZFSet.pair (ov ξ) x ∉ graph y := by
  rw [Finset.eq_empty_iff_forall_notMem]
  refine ⟨fun h x hx hx' ↦ ?_, fun h x hx ↦ h _ (val_mem x) (mem_graph.mpr hx)⟩
  obtain ⟨x, rfl⟩ := (mem_aleph1 x).mp hx
  exact h x (mem_graph.mp hx')

private theorem covered_nodes {S : ZFSet.{0}} (h : IsCoveredNodes U (aleph1In U) ZFSet.omega S)
    (I : Set OmegaOne) (y z : OmegaOne → Finset OmegaOne) (hI : ∀ b, ∃ ξ ∈ I, b < ξ) :
    ∃ ξ ∈ I, ∃ B : Finset OmegaOne, (∀ η ∈ B, η ∈ I ∧ η < ξ) ∧
      (∀ d n, nodes S d n d = true → TopologyByExample.CompactLSpaces.Fits
        (TopologyByExample.CompactLSpaces.nodePoint (nodes S) d n) (y ξ) (z ξ) →
          ∃ η ∈ B, TopologyByExample.CompactLSpaces.Fits
            (TopologyByExample.CompactLSpaces.nodePoint (nodes S) d n) (y η) (z η)) ∧
        (y ξ = ∅ → ∃ η ∈ B, y η = ∅) := by
  classical
  obtain ⟨ξ, hξ, b, -, hb, hbI, hc, h0⟩ := h.covered (en ov I) (mem_univ _) (graph y) (mem_univ _)
    (graph z) (mem_univ _) (fun ξ hξ ↦ let ⟨x, _, hx⟩ := mem_enc.mp hξ; (mem_aleph1 _).mpr ⟨x, hx⟩)
    (fun b hb ↦ by
      obtain ⟨b, rfl⟩ := (mem_aleph1 b).mp hb
      obtain ⟨ξ, hξ, hbξ⟩ := hI b
      exact ⟨ov ξ, (code_mem_enc val_injective).mpr hξ, val_mem_val.mpr hbξ⟩) fun ξ hξ ↦ by
        obtain ⟨ξ, -, rfl⟩ := mem_enc.mp hξ
        refine ⟨_, mem_univ _, finPart_enc (y ξ ∪ z ξ), fun x hx hxy ↦ ?_⟩
        obtain ⟨x, rfl⟩ := (mem_aleph1 x).mp hx
        exact mem_enc_finset.mpr (Finset.mem_union.mpr (hxy.imp mem_graph.mp mem_graph.mp))
  obtain ⟨ξ, hξI, rfl⟩ := mem_enc.mp hξ
  have hbf : {x | x ∈ b}.Finite :=
    CohenSymmetry.finite_out ((isFiniteIn_iff_exists_hasInjectionIn_omega (mem_univ _)).mpr hb.2)
  have hB : {η | ov η ∈ b}.Finite := hbf.preimage val_injective.injOn
  have hBm {η : OmegaOne} : η ∈ hB.toFinset ↔ ov η ∈ b := hB.mem_toFinset.trans mem_ofPred_eq.to_iff
  have hBb {η : ZFSet.{0}} (hη : η ∈ b) : ∃ η' ∈ hB.toFinset, ov η' = η := by
    obtain ⟨η, -, rfl⟩ := mem_enc.mp (hbI η hη).1
    exact ⟨η, hBm.mpr hη, rfl⟩
  refine ⟨ξ, hξI, hB.toFinset, fun η hη ↦ ?_, fun d n hd hf ↦ ?_, fun hy ↦ ?_⟩
  · obtain ⟨h1, h2⟩ := hbI _ (hBm.mp hη)
    exact ⟨(code_mem_enc val_injective).mp h1, val_mem_val.mp h2⟩
  · obtain ⟨η, hη, h⟩ := hc _ (val_mem d) _ (zfNat_mem_omega n) (nodes_iff.mp hd) (fits_iff.mp hf)
    obtain ⟨η, hη', rfl⟩ := hBb hη
    exact ⟨η, hη', fits_iff.mpr h⟩
  · obtain ⟨η, hη, h⟩ := h0 (empty_iff.mp hy)
    obtain ⟨η, hη', rfl⟩ := hBb hη
    exact ⟨η, hη', empty_iff.mpr h⟩

/-- **The principle in the universe.** If the internal form holds in the universe of all sets, then
the principle holds. -/
theorem CoveredNodesIn.coveredNodesPrinciple (h : CoveredNodesIn (univ : Set ZFSet.{0})) :
    TopologyByExample.CompactLSpaces.CoveredNodesPrinciple := by
  obtain ⟨S, -, h⟩ := h
  refine ⟨nodes S, ⟨fun e d hed n ↦ ?_, fun d ↦ ?_, covered_nodes h⟩⟩
  · obtain ⟨k, hk, hn⟩ := h.coherent _ (val_mem d) _ (val_mem_val.mpr hed) _ (zfNat_mem_omega n)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, fun x hx ↦ nodes_eq_iff.mpr (hn _ (val_mem x) (mem_or_eq.mpr hx))⟩
  · obtain ⟨n, hn, h⟩ := h.active _ (val_mem d)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, nodes_iff.mpr h⟩

open TopologicalSpace in
/-- If the internal form holds in the universe, then some perfectly normal compact Hausdorff space
is not separable. -/
theorem CoveredNodesIn.not_forall_separableSpace (h : CoveredNodesIn (univ : Set ZFSet.{0})) :
    ¬∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → PerfectlyNormalSpace X →
      SeparableSpace X :=
  h.coveredNodesPrinciple.not_forall_separableSpace

end Universe

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.CoveredNodesIn.not_forall_separableSpace
assert_standard_axioms TopologyByExample.Forcing.CoveredNodesIn.exists_sentence
