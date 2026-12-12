/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Threads

/-!
# The quotient of threads by adjacency

When adjacency is transitive, its graph is a closed equivalence relation. The
quotient is a compact connected metrizable space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq

variable (S : GraphSeq)
    (ht : ∀ {x y z : S.Point}, S.Adj x y → S.Adj y z → S.Adj x z)

/-- Adjacency as an equivalence relation. -/
def rel : Setoid S.Point where
  r := S.Adj
  iseqv := ⟨fun x n => (S.obj n).refl (x.val n), fun e n => (S.obj n).symm (e n), ht⟩

/-- Realize the graph sequence as its adjacency quotient. -/
abbrev Space := Quotient (S.rel ht)

/-- The quotient map. -/
def q : S.Point → S.Space ht := Quotient.mk _

theorem q_eq_iff {x y : S.Point} : S.q ht x = S.q ht y ↔ S.Adj x y :=
  Quotient.eq

theorem isQuotientMap_q : IsQuotientMap (S.q ht) := isQuotientMap_quotient_mk'

theorem continuous_q : Continuous (S.q ht) := (S.isQuotientMap_q ht).continuous

theorem surjective_q : Surjective (S.q ht) := (S.isQuotientMap_q ht).surjective

instance : Nonempty (S.Space ht) :=
  ⟨S.q ht (Classical.arbitrary _)⟩

instance : CompactSpace (S.Space ht) :=
  (S.surjective_q ht).compactSpace (S.continuous_q ht)

theorem isClosedMap_q : IsClosedMap (S.q ht) := by
  intro U hu
  apply (S.isQuotientMap_q ht).isCoinducing.isClosed_preimage.mp
  have e : S.q ht ⁻¹' (S.q ht '' U) =
      Prod.snd '' ({p : S.Point × S.Point | S.Adj p.1 p.2} ∩ Prod.fst ⁻¹' U) := by
    ext y
    constructor
    · rintro ⟨x, hx, he⟩
      exact ⟨(x,y), ⟨(S.q_eq_iff ht).mp he, hx⟩, rfl⟩
    · rintro ⟨⟨x,y⟩, ⟨he,hx⟩, rfl⟩
      exact ⟨x, hx, (S.q_eq_iff ht).mpr he⟩
  rw [e]
  exact ((S.closed_adj.inter (hu.preimage continuous_fst)).isCompact.image continuous_snd).isClosed

theorem isProperMap_q : IsProperMap (S.q ht) := by
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨S.continuous_q ht, S.isClosedMap_q ht, ?_⟩
  intro y
  obtain ⟨x,rfl⟩ := S.surjective_q ht y
  have e : S.q ht ⁻¹' {S.q ht x} = {p : S.Point | S.Adj p x} := by
    ext z
    exact S.q_eq_iff ht
  rw [e]
  exact (S.closed_adj.preimage (continuous_id.prodMk continuous_const)).isCompact

instance : T2Space (S.Space ht) := by
  apply t2_iff_isClosed_diagonal.mpr
  have e : diagonal (S.Space ht) =
      Prod.map (S.q ht) (S.q ht) '' {p : S.Point × S.Point | S.Adj p.1 p.2} := by
    ext ⟨x,y⟩
    constructor
    · intro h
      obtain ⟨a,rfl⟩ := S.surjective_q ht x
      obtain ⟨b,rfl⟩ := S.surjective_q ht y
      exact ⟨(a,b), (S.q_eq_iff ht).mp h, rfl⟩
    · rintro ⟨⟨a,b⟩, hab, e⟩
      exact e ▸ (show Prod.map (S.q ht) (S.q ht) (a,b) ∈ diagonal _ from (S.q_eq_iff ht).mpr hab)
  rw [e]
  exact ((S.isProperMap_q ht).prodMap (S.isProperMap_q ht)).isClosedMap _ S.closed_adj

instance : SecondCountableTopology (S.Space ht) := by
  let I := Σ n, Set (S.obj n).V
  let C (i : I) : Set S.Point := {x | x.val i.1 ∈ i.2}
  let G (i : I) : Set (S.Space ht) := (S.q ht '' (C i)ᶜ)ᶜ
  apply IsTopologicalBasis.secondCountableTopology _ (countable_range G)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨i,rfl⟩
    exact (S.isClosedMap_q ht _ (((isOpen_discrete i.2).preimage
      (S.continuous_proj i.1)).isClosed_compl)).isOpen_compl
  intro a U ha hu
  have h1 : IsOpen (S.q ht ⁻¹' {a}ᶜ) :=
    isClosed_singleton.isOpen_compl.preimage (S.continuous_q ht)
  have h2 := hu.preimage (S.continuous_q ht)
  obtain ⟨n, _, hn⟩ := S.same_stage
    ((h1.preimage continuous_fst).union (h2.preimage continuous_snd))
    (fun x => by
      by_cases h : S.q ht x = a
      · exact Or.inr (show S.q ht x ∈ U from h.symm ▸ ha)
      · exact Or.inl h) 0
  let i : I := ⟨n, (fun x : S.Point => x.val n) '' (S.q ht ⁻¹' {a})⟩
  refine ⟨G i, mem_range_self i, ?_, ?_⟩
  · rintro ⟨x,hx,he⟩
    exact hx ⟨x, he, rfl⟩
  · intro b hb
    obtain ⟨y,rfl⟩ := S.surjective_q ht b
    have hy : y ∈ C i := by
      by_contra h
      exact hb ⟨y,h,rfl⟩
    obtain ⟨x,hx,he⟩ := hy
    exact (hn x y he).resolve_left (fun h => h hx)

instance : MetrizableSpace (S.Space ht) := metrizableSpace_of_t3_secondCountable _

instance : ConnectedSpace (S.Space ht) := by
  refine connectedSpace_iff_clopen.mpr ⟨inferInstance, fun U hu => ?_⟩
  obtain ⟨n, _, hn⟩ := S.clopen_stage (hu.preimage (S.continuous_q ht)) 0
  let P (v : (S.obj n).V) := ∃ x : S.Point, x.val n = v ∧ S.q ht x ∈ U
  have ke (x : S.Point) : P (x.val n) ↔ S.q ht x ∈ U := by
    constructor
    · rintro ⟨y, h, e⟩
      exact (hn y x h).mp e
    · exact fun h => ⟨x, rfl, h⟩
  have hc : ∀ a b, (S.obj n).adj a b → (P a ↔ P b) := by
    intro a b h
    obtain ⟨x, y, rfl, rfl, e⟩ := S.edge_lift n a b h
    rw [ke, ke, (S.q_eq_iff ht).mpr e]
  rcases U.eq_empty_or_nonempty with h | ⟨a,ha⟩
  · exact Or.inl h
  refine Or.inr (eq_univ_of_forall fun b => ?_)
  obtain ⟨x,rfl⟩ := S.surjective_q ht a
  obtain ⟨y,rfl⟩ := S.surjective_q ht b
  exact (ke y).mp (((S.obj n).conn P hc _ _).mp ((ke x).mpr ha))

end TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq
