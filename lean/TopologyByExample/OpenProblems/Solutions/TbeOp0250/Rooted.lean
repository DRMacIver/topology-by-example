/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0250.Basic

/-!
# Proper rooted subcontinua and their complementary closures

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

variable {X : Type} [TopologicalSpace X] {C D K L A B : Set X} {a b x : X}

/-- A proper subcontinuum containing the given root. -/
structure Part (a : X) (C K : Set X) : Prop extends Cont K where
  /-- The root belongs to this part. -/
  mem : a ∈ K
  /-- The part is contained in the original continuum. -/
  sub : K ⊆ C
  /-- It is a proper part. -/
  proper : ¬ C ⊆ K

/-- Two proper parts with the given root cannot cover the continuum. -/
structure Rooted (a : X) (C : Set X) : Prop extends Cont C where
  /-- The root belongs to the continuum. -/
  mem : a ∈ C
  /-- Proper parts cannot cover the continuum in pairs. -/
  avoid : ∀ ⦃K L⦄, Part a C K → Part a C L → ¬ C ⊆ K ∪ L

/-- Interchanging the endpoints preserves the spanning property. -/
theorem Span.symm (h : Span a b C) : Span b a C :=
  ⟨h.toCont, h.right, h.left, fun _ hd hb ha ↦ h.least hd ha hb⟩

/-- Every proper part rooted at one endpoint misses the other endpoint. -/
theorem Span.out (h : Span a b C) (hk : Part a C K) : b ∉ K :=
  fun hbk ↦ hk.proper (h.least hk.toCont hk.mem hbk)

/-- Either endpoint of a spanning pair can serve as the root. -/
theorem Span.root (h : Span a b C) : Rooted a C :=
  ⟨h.toCont, h.left, fun _ _ hk hl he ↦ (he h.right).elim (h.out hk) (h.out hl)⟩

/-- Two parts with a common root have a proper union. -/
theorem Rooted.join (h : Rooted a C) (hk : Part a C K) (hl : Part a C L) :
    Part a C (K ∪ L) :=
  ⟨hk.toCont.union hl.toCont ⟨a, hk.mem, hl.mem⟩, .inl hk.mem, union_subset hk.sub hl.sub,
    h.avoid hk hl⟩

/-- The root alone is a proper part in the nondegenerate case. -/
theorem Part.singleton [T1Space X] (ha : a ∈ C) (hn : C.Nontrivial) : Part a C {a} :=
  ⟨⟨isClosed_singleton, isConnected_singleton⟩, mem_singleton a, singleton_subset_iff.mpr ha,
    fun h ↦ hn.not_subsingleton (fun _ hx _ hy ↦ (h hx : _ = a).trans (h hy : _ = a).symm)⟩

/-- The closed remainder of the continuum after removal of a part. -/
def tail (C K : Set X) := closure (C \ K)

/-- The closed remainder is contained in the original continuum. -/
theorem tail_sub (hc : Cont C) : tail C K ⊆ C :=
  closure_minimal sdiff_subset hc.closed

/-- The removed set and the closed remainder cover the continuum. -/
theorem tail_cover : C ⊆ K ∪ tail C K :=
  fun _ hz ↦ or_iff_not_imp_left.mpr fun h ↦ subset_closure ⟨hz, h⟩

/-- Removing a larger set gives a smaller closed remainder. -/
theorem tail_anti (h : K ⊆ L) : tail C L ⊆ tail C K :=
  closure_mono (sdiff_subset_sdiff subset_rfl h)

/-- Any closed set covering the complement contains the closed remainder. -/
theorem tail_le (h : C ⊆ K ∪ L) (hl : IsClosed L) : tail C K ⊆ L :=
  closure_minimal (fun _ hz ↦ (h hz.1).resolve_left hz.2) hl

/-- In a closed cover by two sets, a continuum in the first set which contains
the whole overlap prevents a separation of the first set. -/
private theorem connected_side (hc : Cont C) (ha : IsClosed A) (hb : IsClosed B)
    (hsub : A ⊆ C) (hcov : C ⊆ A ∪ B) (hk : Cont K) (hka : K ⊆ A)
    (hmeet : A ∩ B ⊆ K) : Cont A := by
  have hne := hk.conn.nonempty.mono hka
  refine ⟨ha, hne, (isPreconnected_iff_subset_of_fully_disjoint_closed ha).mpr ?_⟩
  intro U V hu hv hUV hd
  have step (P Q : Set X) (hp : IsClosed P) (hq : IsClosed Q)
      (hpq : A ⊆ P ∪ Q) (hdj : Disjoint P Q) (hkp : K ⊆ P) : A ⊆ P := by
    intro x hx
    by_contra hx'
    obtain ⟨k, hk'⟩ := hk.conn.nonempty
    have hs : C ⊆ (P ∪ B) ∪ (A ∩ Q) := by
      intro y hy
      rcases hcov hy with hy | hy
      · exact (hpq hy).elim (fun h ↦ .inl (.inl h)) fun h ↦ .inr ⟨hy, h⟩
      exact .inl (.inr hy)
    obtain ⟨y, _, hpb, ha', hq'⟩ := hc.cross (hp.union hb) (ha.inter hq) hs
      ⟨k, hsub (hka hk'), .inl (hkp hk')⟩ ⟨x, hsub hx, hx, (hpq hx).resolve_left hx'⟩
    exact hdj.notMem_of_mem_right hq' (hpb.elim id (fun h ↦ hkp (hmeet ⟨ha', h⟩)))
  rcases (isPreconnected_iff_subset_of_fully_disjoint_closed hk.closed).mp hk.conn.2
    U V hu hv (hka.trans hUV) hd with h | h
  · exact .inl (step U V hu hv hUV hd h)
  · exact .inr (step V U hv hu (by rwa [union_comm]) hd.symm h)

/-- Removing a proper rooted part leaves a connected closure. -/
theorem Rooted.tail_cont (h : Rooted a C) (hk : Part a C K) : Cont (tail C K) := by
  obtain ⟨x, hx, hxk⟩ := not_subset.mp hk.proper
  refine ⟨isClosed_closure, ⟨x, subset_closure ⟨hx, hxk⟩⟩,
    (isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_closure).mpr ?_⟩
  intro A B ha hb hcov hd
  have aux (U V : Set X) (hu : IsClosed U) (hv : IsClosed V)
      (hc : tail C K ⊆ U ∪ V) (hdj : Disjoint U V) (hn : ¬ tail C K ⊆ U) :
      Part a C (K ∪ (tail C K ∩ U)) := by
    have hs : K ∪ (tail C K ∩ U) ⊆ C :=
      union_subset hk.sub (inter_subset_left.trans (tail_sub h.toCont))
    have hcl : IsClosed (tail C K) := isClosed_closure
    refine ⟨connected_side h.toCont (hk.closed.union (hcl.inter hu)) hv hs ?_
      hk.toCont subset_union_left ?_, .inl hk.mem, hs, ?_⟩
    · intro z hz
      rcases tail_cover (K := K) hz with hz | hz
      · exact .inl (.inl hz)
      exact (hc hz).elim (fun h ↦ .inl (.inr ⟨hz, h⟩)) Or.inr
    · rintro z ⟨hz | hz, hv'⟩
      · exact hz
      exact (hdj.notMem_of_mem_left hz.2 hv').elim
    · intro hfull
      exact hn (tail_le (hfull.trans (union_subset_union_right K inter_subset_right)) hu)
  by_contra! hn
  apply h.avoid (aux A B ha hb hcov hd hn.1) (aux B A hb ha
    (by rwa [union_comm]) hd.symm hn.2)
  intro z hz
  rcases tail_cover (K := K) hz with hz | hz
  · exact .inl (.inl hz)
  exact (hcov hz).elim (fun h ↦ .inl (.inr ⟨hz, h⟩)) fun h ↦ .inr (.inr ⟨hz, h⟩)

/-- A proper rooted part meets its closed remainder. -/
theorem Rooted.touch (h : Rooted a C) (hk : Part a C K) :
    (K ∩ tail C K).Nonempty :=
  h.toCont.touch hk.toCont (h.tail_cont hk) tail_cover hk.sub (tail_sub h.toCont)

/-- Cutting a spanning continuum at a part containing its second endpoint. -/
theorem Span.cut (h : Span a b C) (hk : Part b C K)
    (hx : x ∈ K ∩ tail C K) : Span a x (tail C K) := by
  refine ⟨h.symm.root.tail_cont hk, subset_closure ⟨h.left, h.symm.out hk⟩, hx.2, ?_⟩
  intro D hd ha hx'
  exact tail_le (h.least (hk.toCont.union hd ⟨x, hx.1, hx'⟩) (.inr ha) (.inl hk.mem)) hd.closed

/-- A proper rooted part of the retained side avoids the removed side. -/
theorem Span.cut_disjoint (h : Span a b C) (hk : Part b C K)
    (hl : Part a (tail C K) L) : Disjoint L K :=
  disjoint_left.mpr fun _ hx h' ↦ (h.cut hk ⟨h', hl.sub hx⟩).out hl hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0250
