/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0250.Rooted

/-!
# The end of a rooted continuum

The closed remainders of proper rooted parts form a decreasing directed
family. If their intersection is decomposable, every point of it spans the
whole continuum with the root.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

variable {X : Type} [TopologicalSpace X] {a b : X} {C K L T : Set X} {f : X → X}

/-- Every continuum containing some point and its image is decomposable. -/
def Splits (f : X → X) : Prop :=
  ∀ ⦃C : Set X⦄, Cont C → Hit f C → ∃ A B : Set X,
    Cont A ∧ Cont B ∧ A ⊂ C ∧ B ⊂ C ∧ C ⊆ A ∪ B

/-- The end opposite the root. -/
def tip (a : X) (C : Set X) := ⋂ K : {K // Part a C K}, tail C K.val

/-- The end lies in each closed remainder. -/
theorem tip_le (hk : Part a C K) : tip a C ⊆ tail C K :=
  iInter_subset (fun K : {K // Part a C K} ↦ tail C K.val) ⟨K, hk⟩

/-- The second endpoint belongs to the end opposite the first. -/
theorem Span.mem_tip (h : Span a b C) : b ∈ tip a C :=
  mem_iInter.mpr fun K ↦ subset_closure ⟨h.right, h.out K.property⟩

/-- The closed remainders are directed under reverse inclusion. -/
theorem Rooted.directed (h : Rooted a C) :
    Directed (· ⊇ ·) (fun K : {K // Part a C K} ↦ tail C K.val) := by
  intro i j
  exact ⟨⟨_, h.join i.property j.property⟩, tail_anti subset_union_left,
    tail_anti subset_union_right⟩

/-- The end lies in the continuum when a proper rooted part exists. -/
theorem Rooted.tip_sub [T1Space X] (h : Rooted a C) (hn : C.Nontrivial) : tip a C ⊆ C :=
  (tip_le (Part.singleton h.mem hn)).trans (tail_sub h.toCont)

variable [CompactSpace X] [T2Space X]

/-- The end is a continuum by compactness and directedness. -/
theorem Rooted.tip_cont (h : Rooted a C) (hn : C.Nontrivial) : Cont (tip a C) := by
  have : Nonempty {K // Part a C K} := ⟨⟨_, Part.singleton h.mem hn⟩⟩
  exact cont_iInter h.directed fun K ↦ h.tail_cont K.property

/-- If the end misses its image, some closed remainder misses its image. -/
theorem Rooted.miss (h : Rooted a C) (hn : C.Nontrivial) (hf : Continuous f)
    (hm : ¬ Hit f (tip a C)) : ∃ K, Part a C K ∧ ¬ Hit f (tail C K) := by
  have : Nonempty {K // Part a C K} := ⟨⟨_, Part.singleton h.mem hn⟩⟩
  by_contra! hx
  exact hm (hit_iInter hf h.directed (fun _ ↦ isClosed_closure) (fun K ↦ hx _ K.property))

omit [CompactSpace X] [T2Space X] in
/-- A part meeting the end already has the end as its closed remainder. -/
private theorem Rooted.tail_le_tip (h : Rooted a C) (hk : Part a C K)
    (hx : (K ∩ tip a C).Nonempty) : tail C K ⊆ tip a C := by
  obtain ⟨x, hxk, hxt⟩ := hx
  apply subset_iInter
  intro L
  let J := K ∪ L.val
  have hj : Part a C J := h.join hk L.property
  have hcov : C ⊆ K ∪ tail C J := by
    by_contra hn
    have hpart : Part a C (K ∪ tail C J) :=
      ⟨hk.toCont.union (h.tail_cont hj) ⟨x, hxk, tip_le hj hxt⟩, .inl hk.mem,
        union_subset hk.sub (tail_sub h.toCont), hn⟩
    exact h.avoid hj hpart (tail_cover.trans (union_subset_union subset_rfl subset_union_right))
  exact (tail_le hcov isClosed_closure).trans (tail_anti subset_union_right)

/-- A decomposable end cannot meet a proper rooted part. -/
theorem Rooted.tip_disjoint (h : Rooted a C) (hn : C.Nontrivial) (hs : Splits f)
    (ht : Hit f (tip a C)) (hk : Part a C K) : Disjoint K (tip a C) := by
  obtain ⟨A, B, hA, hB, ha, hb, hcov⟩ := hs (h.tip_cont hn) ht
  refine disjoint_left.mpr fun x hx hxt ↦ ?_
  have he := h.tail_le_tip hk ⟨x, hx, hxt⟩
  have aux (P Q : Set X) (hp : Cont P) (hq : Cont Q)
      (hP : P ⊂ tip a C) (hQ : Q ⊂ tip a C) (hPQ : tip a C ⊆ P ∪ Q) (hxp : x ∈ P) :
      False := by
    have hj : Part a C (K ∪ P) :=
      ⟨hk.toCont.union hp ⟨x, hx, hxp⟩, .inl hk.mem,
        union_subset hk.sub (hP.1.trans (h.tip_sub hn)),
        fun hh ↦ hP.2 ((tip_le hk).trans (tail_le hh hp.closed))⟩
    apply hQ.2
    refine (tip_le hj).trans (tail_le ?_ hq.closed)
    intro y hy
    rcases tail_cover (K := K) hy with hy | hy
    · exact .inl (.inl hy)
    exact (hPQ (he hy)).elim (fun h ↦ .inl (.inr h)) Or.inr
  exact (hcov hxt).elim (aux A B hA hB ha hb hcov)
    (aux B A hB hA hb ha (by rwa [union_comm]))

/-- Each point of an end meeting its image spans the continuum with the root. -/
theorem Rooted.tip_span (h : Rooted a C) (hu : IsHereditarilyUnicoherent X)
    (hn : C.Nontrivial) (hs : Splits f) (ht : Hit f (tip a C)) (hb : b ∈ tip a C) :
    Span a b C := by
  have hb' := h.tip_sub hn hb
  refine ⟨h.toCont, h.mem, hb', ?_⟩
  intro D hd ha hdb
  by_contra he
  have hk : Part a C (C ∩ D) :=
    ⟨h.toCont.inter hd hu ⟨a, h.mem, ha⟩, ⟨h.mem, ha⟩, inter_subset_left,
      fun hh ↦ he (hh.trans inter_subset_right)⟩
  exact (h.tip_disjoint hn hs ht hk).notMem_of_mem_left ⟨hb', hdb⟩ hb

/-- If the end meets its image, its complement is dense in the continuum. -/
theorem Rooted.tip_dense (h : Rooted a C) (hn : C.Nontrivial) (hs : Splits f)
    (ht : Hit f (tip a C)) : C ⊆ closure (C \ tip a C) := by
  let 𝒦 := {K | Part a C K}
  let D := closure (⋃₀ 𝒦)
  have ha : a ∈ ⋃₀ 𝒦 := mem_sUnion.mpr ⟨_, Part.singleton h.mem hn, mem_singleton _⟩
  have hd : Cont D := ⟨isClosed_closure, IsConnected.closure ⟨⟨a, ha⟩,
    isPreconnected_sUnion a 𝒦 (fun _ hk ↦ hk.mem) (fun _ hk ↦ hk.conn.2)⟩⟩
  have hd' : D ⊆ C := closure_minimal (sUnion_subset fun _ hk ↦ hk.sub) h.closed
  have hcov : C ⊆ D ∪ tip a C := by
    intro x hx
    apply or_iff_not_imp_left.mpr
    intro hxd
    exact mem_iInter.mpr fun K ↦ subset_closure
      ⟨hx, fun hh ↦ hxd (subset_closure (mem_sUnion.mpr ⟨_, K.property, hh⟩))⟩
  have hcd : C ⊆ D := by
    by_contra hh
    obtain ⟨x, hxd, hxt⟩ := h.toCont.touch hd (h.tip_cont hn) hcov hd' (h.tip_sub hn)
    exact (h.tip_disjoint hn hs ht (show Part a C D from
      ⟨hd, subset_closure ha, hd', hh⟩)).notMem_of_mem_left hxd hxt
  apply hcd.trans
  apply closure_mono
  rintro x ⟨K, hk, hx⟩
  exact ⟨hk.sub hx, (h.tip_disjoint hn hs ht hk).notMem_of_mem_left hx⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0250
