/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Words
public import TopologyByExample.Theorems.HausdorffPathImage

/-!
# A finite word formulation of the weak dimension question

TBE-OP-0090 and TBE-OP-0091 ask whether every weakly infinite-dimensional compact
metrizable space has property C. The equivalent statement `BinaryImpliesFull`
uses only equivalence relations on binary streams, finite words and graph colorings.

One direction uses the compact metrizable quotient associated to a relation.
For the converse the Hausdorff–Alexandroff theorem realizes every nonempty compact
metrizable space as a continuous image of binary streams.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u

variable {X : Type u} [TopologicalSpace X]

open Words

/-- If every pair of equally long prefixes admits related extensions,
the streams themselves are related. -/
def PrefixClosed (R : Bits → Bits → Prop) : Prop :=
  ∀ x y, (∀ n, Touch R (initial n x) (initial n y)) → R x y

/-- The combinatorial problem. The tests with two labels per row are assumed,
and the conclusion asks for the tests with distinct labels in each row. -/
def BinaryImpliesFull : Prop :=
  ∀ R : Bits → Bits → Prop, Equivalence R → PrefixClosed R →
    (wordDiagram R).Binary → (wordDiagram R).Full

private theorem closed_of_prefixClosed {R : Bits → Bits → Prop} (h : PrefixClosed R) :
    IsClosed {p : Bits × Bits | R p.1 p.2} := by
  let T (n : ℕ) := {p : Word n × Word n | Touch R p.1 p.2}
  let f (n : ℕ) (p : Bits × Bits) := (initial n p.1, initial n p.2)
  have he : {p : Bits × Bits | R p.1 p.2} = ⋂ n, f n ⁻¹' T n := by
    ext p
    exact ⟨fun hr ↦ mem_iInter.mpr fun _ ↦ ⟨p.1, p.2, rfl, rfl, hr⟩,
      fun hp ↦ h _ _ (mem_iInter.mp hp)⟩
  rw [he]
  exact isClosed_iInter fun n ↦ (isClosed_discrete (T n)).preimage
    (((initial_continuous n).comp continuous_fst).prodMk
      ((initial_continuous n).comp continuous_snd))

private theorem t2_of_closed_kernel {Y : Type} [TopologicalSpace Y] {q : Bits → Y}
    (hq : IsQuotientMap q) (h : IsClosed {p : Bits × Bits | q p.1 = q p.2}) :
    T2Space Y := by
  have hc : IsClosedMap q := by
    intro S hs
    apply hq.isCoinducing.isClosed_preimage.mp
    have he : q ⁻¹' (q '' S) =
        Prod.snd '' ((Prod.fst ⁻¹' S) ∩ {p : Bits × Bits | q p.1 = q p.2}) := by
      ext x
      constructor
      · rintro ⟨y, hy, he⟩
        exact ⟨(y, x), ⟨hy, he⟩, rfl⟩
      · rintro ⟨⟨y, z⟩, ⟨hy, he⟩, rfl⟩
        exact ⟨y, hy, he⟩
    rw [he]
    exact ((hs.preimage continuous_fst).inter h).isCompact.image continuous_snd |>.isClosed
  have hf (z : Y) : IsClosed (q ⁻¹' {z}) := by
    obtain ⟨x, rfl⟩ := hq.surjective z
    exact h.preimage (continuous_id.prodMk (continuous_const (y := x)))
  refine ⟨fun x y hxy ↦ ?_⟩
  have hd : Disjoint (q ⁻¹' {x}) (q ⁻¹' {y}) :=
    Set.disjoint_left.mpr fun _ hx hy ↦ hxy (Eq.trans (Eq.symm hx) hy)
  obtain ⟨A, B, ha, hb, hxa, hyb, hdab⟩ := normal_separation (hf x) (hf y) hd
  refine ⟨(q '' Aᶜ)ᶜ, (q '' Bᶜ)ᶜ, (hc _ ha.isClosed_compl).isOpen_compl,
    (hc _ hb.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨z, hz, he⟩
    exact hz (hxa he)
  · rintro ⟨z, hz, he⟩
    exact hz (hyb he)
  · apply Set.disjoint_left.mpr
    intro z hz₁ hz₂
    obtain ⟨a, rfl⟩ := hq.surjective z
    exact Set.disjoint_left.mp hdab (Classical.byContradiction fun hn ↦ hz₁ ⟨a, hn, rfl⟩)
      (Classical.byContradiction fun hn ↦ hz₂ ⟨a, hn, rfl⟩)

/-- A prefix-closed equivalence relation has a compact metrizable realization. -/
theorem quotient_realization {R : Bits → Bits → Prop} (he : Equivalence R)
    (hr : PrefixClosed R) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (q : Bits → Y),
      CompactSpace Y ∧ MetrizableSpace Y ∧ Continuous q ∧ Function.Surjective q ∧
      R = Function.onFun (· = ·) q := by
  let s : Setoid Bits := ⟨R, he⟩
  let q : Bits → Quotient s := Quotient.mk'
  have hq : IsQuotientMap q := isQuotientMap_quotient_mk'
  have hk : R = Function.onFun (· = ·) q :=
    funext fun x ↦ funext fun y ↦ propext (@Quotient.eq' Bits s x y).symm
  have hc := closed_of_prefixClosed hr
  rw [hk] at hc
  have := t2_of_closed_kernel hq hc
  have := secondCountable_of_compact_surjection hq.continuous hq.surjective
  exact ⟨Quotient s, inferInstance, q, inferInstance, metrizableSpace_of_t3_secondCountable _,
    hq.continuous, hq.surjective, hk⟩

/-- Kernel equivalence of a continuous map into a metrizable space is
determined by the pairs of words that have equivalent extensions. -/
theorem prefixClosed_of_continuous [MetrizableSpace X] {q : Bits → X} (hq : Continuous q) :
    PrefixClosed (Function.onFun (· = ·) q) := by
  let := metrizableSpaceMetric X
  intro x y h
  change q x = q y
  by_contra hn
  obtain ⟨n, hdist⟩ := small_prefix hq (half_pos (dist_pos.mpr hn))
  obtain ⟨a, b, ha, hb, he⟩ := h n
  change q a = q b at he
  have h₁ := hdist x a ha.symm
  have h₂ := hdist b y hb
  rw [he] at h₁
  linarith [dist_triangle (q x) (q b) (q y)]

/-- TBE-OP-0091 is equivalent to the binary word problem. -/
theorem tbe_op_0091_iff : WeaklyInfiniteDimCompactMetricIsCSpace ↔ BinaryImpliesFull := by
  constructor
  · intro h R he hr
    obtain ⟨Y, t, q, hc, hm, hq, hs, rfl⟩ := quotient_realization he hr
    obtain ⟨h₁, h₂⟩ := word_tests hq hs
    exact fun hb ↦ h₂.mp (h Y hc hm (h₁.mpr hb))
  · intro h Y t hc hm hw
    rcases isEmpty_or_nonempty Y with he | hne
    · exact fun _ _ ↦ ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp, by simp⟩, eq_univ_of_forall isEmptyElim⟩
    obtain ⟨q, hq, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace Y
    obtain ⟨h₁, h₂⟩ := word_tests hq hs
    exact h₂.mpr (h _ (Setoid.ker q).iseqv (prefixClosed_of_continuous hq) (h₁.mp hw))

/-- The two versions of the open-cover conclusion differ only in the
arrangement of the openness, refinement and pairwise disjointness conditions. -/
theorem propertyC_iff_isCSpace : RecentProgress2.HasPropertyC X ↔ IsCSpace X := by
  constructor
  · intro h U hu
    obtain ⟨V, hv, hcov⟩ := h U hu
    refine ⟨V, fun n ↦ ⟨fun v hmv ↦ ⟨(hv n).1 v hmv, (hv n).2.1 v hmv⟩, ?_⟩, hcov⟩
    intro v hvm w hwm hne
    exact (hv n).2.2 (i := ⟨v, hvm⟩) (j := ⟨w, hwm⟩) (fun e ↦ hne (congrArg Subtype.val e))
  · intro h U hu
    obtain ⟨V, hv, hcov⟩ := h U hu
    refine ⟨V, fun n ↦ ⟨fun v hmv ↦ ((hv n).1 v hmv).1, fun v hmv ↦ ((hv n).1 v hmv).2,
      ?_⟩, hcov⟩
    intro v w hne
    exact (hv n).2 v.property w.property (fun e ↦ hne (Subtype.ext e))

/-- TBE-OP-0090 is equivalent to the same binary word problem. -/
theorem tbe_op_0090_iff :
    RecentProgress2.PolTorunczykWeaklyInfiniteDimCompactHasPropertyC ↔ BinaryImpliesFull := by
  rw [← tbe_op_0091_iff]
  exact ⟨fun h X _ hc hm hw ↦ propertyC_iff_isCSpace.mp (h X hc hm hw),
    fun h X _ hc hm hw ↦ propertyC_iff_isCSpace.mpr (h X hc hm hw)⟩

end TopologyByExample.OpenProblems.CoverTests
