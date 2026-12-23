/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.Connected.Clopen
public import TopologyByExample.Theorems.TinyBundle043

/-!
# Self-maps of hereditarily unicoherent continua

A continuous self-map of a hereditarily unicoherent continuum without fixed points maps some
point of an indecomposable subcontinuum back into it. Hence it is enough to exclude such
subcontinua to prove the fixed-point property.

The proof uses maximal rooted continua and minimal continua meeting their images. It is that of
the solution of TBE-OP-0250, written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster, and rewritten for the library's predicates here.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster,
consolidated by Antigravity (Google's AI model) and adapted by Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

-- Source: TbeOp0250/Basic.lean
section _Consolidated_001

/-!
# Subcontinua in a hereditarily unicoherent continuum

We work with closed connected subsets of a compact Hausdorff space, allowing
singletons. A continuum spanning two points is the least one containing them.
We also use compactness to retain intersections with the graph of a map when
taking decreasing intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.SubcontinuumMaps

variable {X : Type} [TopologicalSpace X] {A B C D : Set X} {a b : X}

/-- A subcontinuum in the ambient compact space, possibly a singleton. -/
structure Cont (C : Set X) : Prop where
  /-- Closed in the ambient space. -/
  closed : IsClosed C
  /-- Nonempty and preconnected. -/
  conn : IsConnected C

/-- The least subcontinuum containing a given pair of points. -/
structure Span (a b : X) (C : Set X) : Prop extends Cont C where
  /-- First point. -/
  left : a ∈ C
  /-- Second point. -/
  right : b ∈ C
  /-- Minimality among all continua containing these two points. -/
  least : ∀ ⦃D : Set X⦄, Cont D → a ∈ D → b ∈ D → C ⊆ D

/-- A point of the given set maps into it. -/
def Hit (f : X → X) (C : Set X) : Prop := ∃ x ∈ C, f x ∈ C

/-- Two intersecting continua have a connected union. -/
theorem Cont.union (ha : Cont A) (hb : Cont B) (h : (A ∩ B).Nonempty) : Cont (A ∪ B) :=
  ⟨ha.closed.union hb.closed, ha.conn.union h hb.conn⟩

/-- A continuum meeting both members of a closed cover meets the overlap. -/
theorem Cont.cross (hc : Cont C) (ha : IsClosed A) (hb : IsClosed B)
    (h : C ⊆ A ∪ B) (hca : (C ∩ A).Nonempty) (hcb : (C ∩ B).Nonempty) :
    (C ∩ (A ∩ B)).Nonempty :=
  isPreconnected_closed_iff.mp hc.conn.2 _ _ ha hb h hca hcb

/-- The two members of a cover by subcontinua must meet. -/
theorem Cont.touch (hc : Cont C) (ha : Cont A) (hb : Cont B)
    (h : C ⊆ A ∪ B) (hac : A ⊆ C) (hbc : B ⊆ C) : (A ∩ B).Nonempty := by
  obtain ⟨x, hx⟩ := ha.conn.nonempty
  obtain ⟨y, hy⟩ := hb.conn.nonempty
  obtain ⟨z, _, hz⟩ := hc.cross ha.closed hb.closed h ⟨x, hac hx, hx⟩ ⟨y, hbc hy, hy⟩
  exact ⟨z, hz⟩

omit [TopologicalSpace X] in
/-- A chain under inclusion is directed under reverse inclusion. -/
theorem chain_down {c : Set (Set X)} (h : IsChain (· ⊆ ·) c) :
    Directed (· ⊇ ·) (fun i : c ↦ i.val) := by
  intro i j
  rcases h.total i.property j.property with h | h
  · exact ⟨i, subset_rfl, h⟩
  · exact ⟨j, h, subset_rfl⟩

variable [CompactSpace X] [T2Space X]

/-- A continuous self-map sends a subcontinuum to a subcontinuum. -/
theorem Cont.image {f : X → X} (hc : Cont C) (hf : Continuous f) : Cont (f '' C) :=
  ⟨(hc.closed.isCompact.image hf).isClosed, hc.conn.image f hf.continuousOn⟩

omit [T2Space X] in
/-- Hereditary unicoherence gives subcontinua at nonempty intersections. -/
theorem Cont.inter (ha : Cont A) (hb : Cont B) (hu : HereditarilyUnicoherentSpace X)
    (h : (A ∩ B).Nonempty) : Cont (A ∩ B) :=
  ⟨ha.closed.inter hb.closed, h,
    hu _ _ ha.closed.isCompact ha.conn.isPreconnected hb.closed.isCompact
      hb.conn.isPreconnected⟩

omit [T2Space X] in
/-- A continuum meeting two intersecting subcontinua meets their intersection. -/
theorem Cont.bridge (hc : Cont C) (hu : HereditarilyUnicoherentSpace X)
    (ha : Cont A) (hb : Cont B) (hab : (A ∩ B).Nonempty)
    (hca : (C ∩ A).Nonempty) (hcb : (C ∩ B).Nonempty) :
    (C ∩ (A ∩ B)).Nonempty := by
  obtain ⟨x, hx, hx'⟩ := hca
  obtain ⟨y, hy, hy'⟩ := hcb
  have h := hc.inter (ha.union hb hab) hu ⟨x, hx, .inl hx'⟩
  obtain ⟨z, hz, hz'⟩ := h.cross ha.closed hb.closed inter_subset_right
    ⟨x, ⟨hx, .inl hx'⟩, hx'⟩ ⟨y, ⟨hy, .inr hy'⟩, hy'⟩
  exact ⟨z, hz.1, hz'⟩

variable {ι : Type} [Nonempty ι] {S : ι → Set X}

/-- Directed intersections of subcontinua are subcontinua. -/
theorem cont_iInter (hd : Directed (· ⊇ ·) S) (hs : ∀ i, Cont (S i)) :
    Cont (⋂ i, S i) := by
  have hcl := fun i ↦ (hs i).closed
  have hcp := fun i ↦ (hcl i).isCompact
  have hc := isClosed_iInter hcl
  refine ⟨hc, IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    S hd (fun i ↦ (hs i).conn.nonempty) hcp hcl,
    (isPreconnected_iff_subset_of_fully_disjoint_closed hc).mpr ?_⟩
  intro A B ha hb h hdj
  by_contra! hn
  obtain ⟨a, ha', ha''⟩ := not_subset.mp hn.2
  obtain ⟨b, hb', hb''⟩ := not_subset.mp hn.1
  obtain ⟨U, V, hu, hv, hau, hbv, huv⟩ := normal_separation ha hb hdj
  obtain ⟨i, hi⟩ := exists_subset_nhds_of_isCompact' hd hcp hcl
    ((hu.union hv).mem_nhdsSet.mpr (h.trans (union_subset_union hau hbv)))
  obtain ⟨_, _, hx, hy⟩ := (hs i).conn.2 _ _ hu hv hi
    ⟨a, mem_iInter.mp ha' i, hau ((h ha').resolve_right ha'')⟩
    ⟨b, mem_iInter.mp hb' i, hbv ((h hb').resolve_left hb'')⟩
  exact huv.notMem_of_mem_left hx hy

omit [T2Space X] in
/-- Compactness preserves intersection with the graph along a directed family. -/
theorem hit_iInter {f : X → X} (hf : Continuous f) (hd : Directed (· ⊇ ·) S)
    (hs : ∀ i, IsClosed (S i)) (hh : ∀ i, Hit f (S i)) : Hit f (⋂ i, S i) := by
  let K := fun i ↦ S i ∩ f ⁻¹' S i
  have hk (i) : IsClosed (K i) := (hs i).inter ((hs i).preimage hf)
  have hm {i j} (h : S i ⊆ S j) : K i ⊆ K j := inter_subset_inter h (preimage_mono h)
  have hkd : Directed (· ⊇ ·) K := by
    intro i j
    obtain ⟨k, hi, hj⟩ := hd i j
    exact ⟨k, hm hi, hm hj⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    K hkd hh (fun i ↦ (hk i).isCompact) hk
  exact ⟨x, mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).1,
    mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).2⟩

/-- Two points of a hereditarily unicoherent continuum span a continuum. -/
theorem exists_span [ConnectedSpace X] (hu : HereditarilyUnicoherentSpace X)
    (a b : X) : ∃ C, Span a b C := by
  let 𝒜 := {C : Set X | Cont C ∧ a ∈ C ∧ b ∈ C}
  have : Nonempty 𝒜 := ⟨⟨univ, ⟨isClosed_univ,
    isConnected_univ⟩, mem_univ _, mem_univ _⟩⟩
  have hd : Directed (· ⊇ ·) (fun i : 𝒜 ↦ i.val) := by
    intro i j
    exact ⟨⟨i.val ∩ j.val, i.property.1.inter j.property.1 hu
      ⟨a, i.property.2.1, j.property.2.1⟩, ⟨i.property.2.1, j.property.2.1⟩,
      i.property.2.2, j.property.2.2⟩, inter_subset_left, inter_subset_right⟩
  exact ⟨_, cont_iInter hd (fun i ↦ i.property.1), mem_iInter.mpr fun i ↦ i.property.2.1,
    mem_iInter.mpr fun i ↦ i.property.2.2,
    fun D hD hA hB ↦ iInter_subset (fun i : 𝒜 ↦ i.val) ⟨D, hD, hA, hB⟩⟩

end TopologyByExample.SubcontinuumMaps

end
end _Consolidated_001

-- Source: TbeOp0250/Rooted.lean
section _Consolidated_002

/-!
# Proper rooted subcontinua and their complementary closures

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.SubcontinuumMaps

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

end TopologyByExample.SubcontinuumMaps

end
end _Consolidated_002

-- Source: TbeOp0250/End.lean
section _Consolidated_003

/-!
# The end of a rooted continuum

The closed remainders of proper rooted parts form a decreasing directed
family. If their intersection is decomposable, every point of it spans the
whole continuum with the root.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.SubcontinuumMaps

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
theorem Rooted.tip_span (h : Rooted a C) (hu : HereditarilyUnicoherentSpace X)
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

end TopologyByExample.SubcontinuumMaps

end
end _Consolidated_003

-- Source: TbeOp0250/Admissible.lean
section _Consolidated_004

/-!
# Admissible rooted continua

For every proper rooted part we ask for a point which can be joined to
its image by a continuum missing the part. Hereditary unicoherence lets
us pass this condition to a larger test by intersecting it with the
continuum where the point was found.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.SubcontinuumMaps

variable {X : Type} [TopologicalSpace X] {a b : X} {C D K L R : Set X} {f : X → X}

/-- A rooted continuum with witnesses avoiding each proper rooted part. -/
structure Adm (f : X → X) (a : X) (C : Set X) : Prop extends Rooted a C where
  /-- Some point can be joined to its image outside the given part. -/
  witness : ∀ ⦃K⦄, Part a C K →
    ∃ x ∈ C, ∃ J, Cont J ∧ x ∈ J ∧ f x ∈ J ∧ Disjoint J K

variable [CompactSpace X]

/-- A witness avoiding the intersection avoids the full test continuum. -/
theorem Adm.escape (h : Adm f a C) (hu : HereditarilyUnicoherentSpace X)
    (hk : Cont K) (ha : a ∈ K) (hn : ¬ C ⊆ K) :
    ∃ x ∈ C, ∃ J, Cont J ∧ x ∈ J ∧ f x ∈ J ∧ Disjoint J K := by
  have hi : Part a C (C ∩ K) :=
    ⟨h.toCont.inter hk hu ⟨a, h.mem, ha⟩, ⟨h.mem, ha⟩, inter_subset_left,
      fun he ↦ hn (he.trans inter_subset_right)⟩
  obtain ⟨x, hx, J, hj, hxj, hfj, hd⟩ := h.witness hi
  refine ⟨x, hx, J, hj, hxj, hfj, disjoint_left.mpr ?_⟩
  intro y hy hyk
  obtain ⟨z, hz, hz'⟩ := hj.bridge hu h.toCont hk ⟨a, h.mem, ha⟩ ⟨x, hxj, hx⟩ ⟨y, hy, hyk⟩
  exact hd.notMem_of_mem_left hz hz'

/-- A continuum containing the root and meeting an attached continuum must
contain all of the first continuum when the attachment is at opposite ends. -/
theorem contains_base (hu : HereditarilyUnicoherentSpace X)
    (hc : Cont C) (hd : Cont D) (h : (C ∩ D).Nonempty)
    (hspan : ∀ x ∈ C ∩ D, Span a x C) (hk : Cont K) (ha : a ∈ C) (ha' : a ∈ K)
    (hkd : (K ∩ D).Nonempty) : C ⊆ K := by
  obtain ⟨x, hx, hx'⟩ := hk.bridge hu hc hd h ⟨a, ha', ha⟩ hkd
  exact (hspan x hx').least hk ha' hx

/-- Admissibility passes to a union attached at opposite ends. -/
theorem Adm.attach (h : Adm f a C) (hu : HereditarilyUnicoherentSpace X)
    (hd : Adm f b D) (hb : b ∈ C) (hs : ∀ x ∈ C ∩ D, Span a x C) :
    Adm f a (C ∪ D) := by
  have hm : (C ∩ D).Nonempty := ⟨b, hb, hd.mem⟩
  have base {K} (hk : Part a (C ∪ D) K) (hn : (K ∩ D).Nonempty) : C ⊆ K :=
    contains_base hu h.toCont hd.toCont hm hs hk.toCont h.mem hk.mem hn
  have proper {K} (hk : Part a (C ∪ D) K) : ¬ D ⊆ K := by
    intro he
    exact hk.proper (union_subset (base hk ⟨b, he hd.mem, hd.mem⟩) he)
  have part {K} (hk : Part a (C ∪ D) K) (hn : (K ∩ D).Nonempty) : Part b D (K ∩ D) :=
    ⟨hk.toCont.inter hd.toCont hu hn, ⟨base hk hn hb, hd.mem⟩, inter_subset_right,
      fun e ↦ proper hk (e.trans inter_subset_left)⟩
  refine ⟨⟨h.toCont.union hd.toCont hm, .inl h.mem, ?_⟩, ?_⟩
  · intro K L hk hl he
    obtain ⟨x, hx, hxk⟩ := not_subset.mp (proper hk)
    obtain ⟨y, hy, hyl⟩ := not_subset.mp (proper hl)
    apply hd.avoid (part hk ⟨y, (he (.inr hy)).resolve_right hyl, hy⟩)
      (part hl ⟨x, (he (.inr hx)).resolve_left hxk, hx⟩)
    intro z hz
    exact (he (.inr hz)).elim (fun hh ↦ .inl ⟨hh, hz⟩) (fun hh ↦ .inr ⟨hh, hz⟩)
  intro K hk
  by_cases hm' : (K ∩ D).Nonempty
  · obtain ⟨x, hx, h'⟩ := hd.escape hu hk.toCont (base hk hm' hb) (proper hk)
    exact ⟨x, .inr hx, h'⟩
  have hn : ¬ C ⊆ K := fun he ↦ hm' ⟨b, he hb, hd.mem⟩
  obtain ⟨x, hx, h'⟩ := h.escape hu hk.toCont hk.mem hn
  exact ⟨x, .inl hx, h'⟩

/-- The closure of an increasing union preserves admissibility. -/
theorem adm_chain (hu : HereditarilyUnicoherentSpace X) {𝒞 : Set (Set X)}
    (h : ∀ C ∈ 𝒞, Adm f a C) (hd : IsChain (· ⊆ ·) 𝒞) (hn : 𝒞.Nonempty) :
    Adm f a (closure (⋃₀ 𝒞)) := by
  obtain ⟨C, hc⟩ := hn
  have ha : a ∈ ⋃₀ 𝒞 := mem_sUnion.mpr ⟨C, hc, (h C hc).mem⟩
  have hh : Cont (closure (⋃₀ 𝒞)) := ⟨isClosed_closure, IsConnected.closure ⟨⟨a, ha⟩,
    isPreconnected_sUnion a 𝒞 (fun _ hp ↦ (h _ hp).mem) (fun _ hp ↦ (h _ hp).conn.2)⟩⟩
  have escape {K} (hk : Part a (closure (⋃₀ 𝒞)) K) : ∃ C ∈ 𝒞, ¬ C ⊆ K := by
    by_contra! he
    exact hk.proper (closure_minimal (sUnion_subset he) hk.closed)
  refine ⟨⟨hh, subset_closure ha, ?_⟩, ?_⟩
  · intro K L hk hl he
    obtain ⟨P, hp, hpk⟩ := escape hk
    obtain ⟨Q, hq, hql⟩ := escape hl
    obtain ⟨S, hs, hps, hqs⟩ := hd.directedOn _ hp _ hq
    have hc := h S hs
    have part {K} (hk : Part a (closure (⋃₀ 𝒞)) K) (hn : ¬ S ⊆ K) : Part a S (S ∩ K) :=
      ⟨hc.toCont.inter hk.toCont hu ⟨a, hc.mem, hk.mem⟩, ⟨hc.mem, hk.mem⟩, inter_subset_left,
        fun h' ↦ hn (h'.trans inter_subset_right)⟩
    apply hc.avoid (part hk (fun h' ↦ hpk (hps.trans h'))) (part hl (fun h' ↦ hql (hqs.trans h')))
    intro z hz
    exact (he (subset_closure (mem_sUnion.mpr ⟨S, hs, hz⟩))).elim
      (fun h' ↦ .inl ⟨hz, h'⟩) fun h' ↦ .inr ⟨hz, h'⟩
  intro K hk
  obtain ⟨P, hp, hpk⟩ := escape hk
  obtain ⟨x, hx, h'⟩ := (h P hp).escape hu hk.toCont hk.mem hpk
  exact ⟨x, subset_closure (mem_sUnion.mpr ⟨P, hp, hx⟩), h'⟩

/-- Extend a given admissible continuum maximally within a closed set. -/
theorem maximal_adm (hu : HereditarilyUnicoherentSpace X)
    (hr : IsClosed R) (h : Adm f a C) (hc : C ⊆ R) :
    ∃ D, C ⊆ D ∧ Adm f a D ∧ D ⊆ R ∧ ∀ E, Adm f a E → E ⊆ R → D ⊆ E → E ⊆ D := by
  let 𝒞 := {D | Adm f a D ∧ D ⊆ R}
  obtain ⟨D, hd, hmax⟩ := zorn_subset_nonempty 𝒞 (fun c hs hch hn ↦
    ⟨closure (⋃₀ c), ⟨adm_chain hu (fun _ h' ↦ (hs h').1) hch hn,
      closure_minimal (sUnion_subset fun _ h' ↦ (hs h').2) hr⟩,
      fun _ h' ↦ (subset_sUnion_of_mem h').trans subset_closure⟩) C ⟨h, hc⟩
  exact ⟨D, hd, hmax.1.1, hmax.1.2, fun _ he he' ↦ hmax.2 ⟨he, he'⟩⟩

end TopologyByExample.SubcontinuumMaps

end
end _Consolidated_004

-- Source: TbeOp0250/Minimal.lean
section _Consolidated_005

/-!
# Minimal continua meeting their images

In addition to ordinary minimality we need minimality among continua
satisfying an extra condition on the admissible continua that leave them.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.SubcontinuumMaps

variable {X : Type} [TopologicalSpace X] {a b : X} {C K L R M : Set X} {f : X → X}

/-- Whenever an admissible continuum starts in the set and escapes, its
outside part accumulates at every point of the set. -/
def Boundary (f : X → X) (R : Set X) : Prop :=
  ∀ ⦃a : X⦄ ⦃C : Set X⦄, a ∈ R → Adm f a C → ¬ C ⊆ R → R ⊆ tail C R

/-- The boundary condition persists at intersections. -/
private theorem boundary_iInter {ι : Type} {S : ι → Set X}
    (h : ∀ i, Boundary f (S i)) : Boundary f (⋂ i, S i) := by
  intro a C ha hc he
  obtain ⟨x, hx, hnx⟩ := not_subset.mp he
  obtain ⟨i, hi⟩ := not_forall.mp (mt mem_iInter.mpr hnx)
  have hs := iInter_subset S i
  exact hs.trans ((h i (hs ha) hc (fun hh ↦ hi (hh hx))).trans (tail_anti hs))

/-- An image avoiding the retained side supplies a witness for each test. -/
theorem Span.cut_adm [CompactSpace X] [T2Space X] (h : Span a b C) (hk : Part b C K)
    (hf : Continuous f) (hl : Cont L) (hb : b ∈ f '' L)
    (hx : ∃ x ∈ K ∩ tail C K, x ∈ L) (hd : Disjoint (f '' L) (tail C K)) :
    Adm f a (tail C K) := by
  obtain ⟨x, hx, hxl⟩ := hx
  refine ⟨(h.cut hk hx).root, ?_⟩
  intro P hp
  refine ⟨x, hx.2, K ∪ f '' L, hk.toCont.union (hl.image hf) ⟨b, hk.mem, hb⟩,
    .inl hx.1, .inr (mem_image_of_mem f hxl), disjoint_union_left.mpr ?_⟩
  exact ⟨(h.cut_disjoint hk hp).symm, hd.mono_right hp.sub⟩

variable [CompactSpace X] [T2Space X]

/-- Minimize among hits with the indicated intersection property. -/
private theorem min_hit (hf : Continuous f) (P : Set X → Prop)
    (hP : ∀ {ι : Type} [Nonempty ι] {S : ι → Set X}, (∀ i, P (S i)) → P (⋂ i, S i))
    (hr : Cont R) (hh : Hit f R) (hp : P R) :
    ∃ C ⊆ R, Cont C ∧ Hit f C ∧ P C ∧
      ∀ D, Cont D → Hit f D → P D → D ⊆ C → C ⊆ D := by
  let 𝒜 := {C | Cont C ∧ Hit f C ∧ P C}
  have lower : ∀ c ⊆ 𝒜, IsChain (· ⊆ ·) c → c.Nonempty → ∃ D ∈ 𝒜, ∀ C ∈ c, D ⊆ C := by
    intro c hs hc hn
    have := hn.to_subtype
    have hd := chain_down hc
    exact ⟨_, ⟨cont_iInter hd (fun i ↦ (hs i.property).1),
      hit_iInter hf hd (fun i ↦ (hs i.property).1.closed) (fun i ↦ (hs i.property).2.1),
      hP (fun i ↦ (hs i.property).2.2)⟩, fun C hC ↦ iInter_subset _ (⟨C, hC⟩ : c)⟩
  obtain ⟨C, hC, hm⟩ := zorn_superset_nonempty 𝒜 lower R ⟨hr, hh, hp⟩
  exact ⟨C, hC, hm.1.1, hm.1.2.1, hm.1.2.2, fun _ hd hh hp ↦ hm.2 ⟨hd, hh, hp⟩⟩

/-- Choose a minimal hit subject to the boundary condition. -/
theorem minimal_boundary [ConnectedSpace X] (hf : Continuous f) :
    ∃ R, Cont R ∧ Hit f R ∧ Boundary f R ∧
      ∀ D, Cont D → Hit f D → Boundary f D → D ⊆ R → R ⊆ D := by
  obtain ⟨x⟩ := ‹ConnectedSpace X›.toNonempty
  obtain ⟨R, _, h⟩ := min_hit hf (Boundary f) (fun hi ↦ boundary_iInter hi)
    (show Cont univ from ⟨isClosed_univ, isConnected_univ⟩)
    ⟨x, mem_univ _, mem_univ _⟩ (fun _ _ _ _ hn ↦ (hn (subset_univ _)).elim)
  exact ⟨R, h⟩

/-- A minimal hit is spanned by a point and its image. Cutting it at a
proper part containing the image gives a nondegenerate admissible continuum. -/
theorem seed (hu : HereditarilyUnicoherentSpace X) (hf : Continuous f)
    (hs : Splits f) (hr : Cont R) (hh : Hit f R) :
    ∃ a C, Adm f a C ∧ C.Nontrivial ∧ C ⊆ R := by
  obtain ⟨M, hm, hc, ⟨a, ha, hfa⟩, _, hmin⟩ :=
    min_hit hf (fun _ ↦ True) (fun _ ↦ trivial) hr hh trivial
  have hspan : Span a (f a) M := by
    refine ⟨hc, ha, hfa, ?_⟩
    intro D hd hda hdf
    have hi := hc.inter hd hu ⟨a, ha, hda⟩
    exact (hmin _ hi ⟨a, ⟨ha, hda⟩, hfa, hdf⟩ trivial inter_subset_left).trans inter_subset_right
  obtain ⟨A, B, hA, hB, hAM, hBM, hcov⟩ := hs hc ⟨a, ha, hfa⟩
  have cut (K L : Set X) (hk : Part (f a) M K) (hl : Cont L)
      (hn : ¬ M ⊆ L) (hcover : M ⊆ K ∪ L) :
      ∃ C, Adm f a C ∧ C.Nontrivial ∧ C ⊆ R := by
    have ht := hspan.symm.root.tail_cont hk
    obtain ⟨x, hxk, hx⟩ := hspan.symm.root.touch hk
    have has := (hspan.cut hk ⟨hxk, hx⟩).left
    have hd : Disjoint (f '' tail M K) (tail M K) := by
      apply disjoint_left.mpr
      rintro _ ⟨z, hz, rfl⟩ hfz
      exact hn ((hmin _ ht ⟨z, hz, hfz⟩ trivial (tail_sub hc)).trans (tail_le hcover hl.closed))
    refine ⟨_, hspan.cut_adm hk hf ht (mem_image_of_mem f has) ⟨x, ⟨hxk, hx⟩, hx⟩ hd,
      nontrivial_of_mem_mem_ne has hx ?_, (tail_sub hc).trans hm⟩
    exact fun he ↦ hspan.symm.out hk (he.symm ▸ hxk)
  refine ⟨a, ?_⟩
  rcases hcov hfa with h | h
  · exact cut A B ⟨hA, h, hAM.1, hAM.2⟩ hB hBM.2 hcov
  exact cut B A ⟨hB, h, hBM.1, hBM.2⟩ hA hAM.2 (by rwa [union_comm])

end TopologyByExample.SubcontinuumMaps

end
end _Consolidated_005

-- Source: TbeOp0250/Attachment.lean
section _Consolidated_006

/-!
# Extending beyond a missed end

If the end misses its image, any point of that image can be joined to
the original continuum while avoiding a prescribed proper rooted part.
The continuum spanned by the root and the image point contains the whole
original continuum. Its closed remainder attaches only at opposite ends.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.SubcontinuumMaps

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {a d : X} {C B K : Set X} {f : X → X}

/-- A continuum starting in the image of the end and attached to the
original continuum at points spanning it with the root. -/
structure Extension (a d : X) (C B : Set X) : Prop extends Span a d B where
  /-- The new endpoint is outside the old continuum. -/
  outside : d ∉ C
  /-- The old continuum lies in the extension. -/
  sub : C ⊆ B
  /-- The remainder does not contain the root. -/
  omit_root : a ∉ tail B C
  /-- The attachment to the old continuum occurs only at spanning points. -/
  attach : ∀ x ∈ C ∩ tail B C, Span a x C

/-- A missed end allows joining its image to the continuum away from any part. -/
private theorem Adm.reach (h : Adm f a C) (hu : HereditarilyUnicoherentSpace X)
    (hn : C.Nontrivial) (hf : Continuous f) (hm : ¬ Hit f (tip a C)) :
    Disjoint (f '' tip a C) C ∧
    ∀ d ∈ f '' tip a C, ∀ K, Part a C K →
      ∃ J, Cont J ∧ (J ∩ C).Nonempty ∧ d ∈ J ∧ Disjoint J K := by
  obtain ⟨L, hl, hmiss⟩ := h.toRooted.miss hn hf hm
  have aux (K) (hk : Part a C K) (hlk : L ⊆ K) :
      Disjoint (f '' tail C K) C ∧
      ∃ J, Cont J ∧ (J ∩ C).Nonempty ∧ f '' tip a C ⊆ J ∧ Disjoint J K := by
    let F := tail C K
    have hF := h.toRooted.tail_cont hk
    have hff : Disjoint (f '' F) F := by
      apply disjoint_left.mpr
      rintro _ ⟨x, hx, rfl⟩ hfx
      exact hmiss ⟨x, tail_anti hlk hx, tail_anti hlk hfx⟩
    obtain ⟨x, hx, J, hj, hxj, hfx, hd⟩ := h.witness hk
    have hxt : x ∈ F := subset_closure ⟨hx, hd.notMem_of_mem_left hxj⟩
    have hu' := hj.union (hF.image hf) ⟨f x, hfx, mem_image_of_mem f hxt⟩
    have he : Disjoint (f '' F) C := by
      refine disjoint_left.mpr fun y hy hyc ↦ ?_
      have hyk : y ∈ K := (tail_cover hyc).resolve_right (hff.notMem_of_mem_left hy)
      obtain ⟨z, hz, hzk, hzt⟩ := hu'.bridge hu hk.toCont hF (h.toRooted.touch hk)
        ⟨y, .inr hy, hyk⟩ ⟨x, .inl hxj, hxt⟩
      exact hz.elim (fun h ↦ hd.notMem_of_mem_left h hzk) fun h ↦ hff.notMem_of_mem_left h hzt
    exact ⟨he, _, hu', ⟨x, .inl hxj, hx⟩, (image_mono (tip_le hk)).trans subset_union_right,
      disjoint_union_left.mpr ⟨hd, he.mono_right hk.sub⟩⟩
  refine ⟨(aux L hl subset_rfl).1.mono_left (image_mono (tip_le hl)), ?_⟩
  intro d hd K hk
  obtain ⟨J, hj, hjc, hJ, hdj⟩ := (aux _ (h.join hl hk) subset_union_left).2
  exact ⟨J, hj, hjc, hJ hd, hdj.mono_right subset_union_right⟩

omit [T2Space X] in
/-- Each span to the image of a missed end gives an extension. -/
private theorem extend_span (hu : HereditarilyUnicoherentSpace X) (h : Rooted a C)
    (hn : Part a C {a}) (hd : d ∉ C) (hb : Span a d B)
    (reach : ∀ K, Part a C K → ∃ J, Cont J ∧ (J ∩ C).Nonempty ∧ d ∈ J ∧ Disjoint J K) :
    Extension a d C B := by
  have hc : C ⊆ B := by
    by_contra he
    have hk : Part a C (C ∩ B) := ⟨h.toCont.inter hb.toCont hu ⟨a, h.mem, hb.left⟩,
      ⟨h.mem, hb.left⟩, inter_subset_left, fun hh ↦ he (hh.trans inter_subset_right)⟩
    obtain ⟨J, hj, hjc, hdj, hd'⟩ := reach _ hk
    obtain ⟨x, hx, hx'⟩ := hj.bridge hu h.toCont hb.toCont ⟨a, h.mem, hb.left⟩ hjc
      ⟨d, hdj, hb.right⟩
    exact hd'.notMem_of_mem_left hx hx'
  have disj {K} (hk : Part a C K) : Disjoint (tail B C) K := by
    obtain ⟨J, hj, ⟨x, hx, hx'⟩, hdj, hdis⟩ := reach _ hk
    have hbj := hb.least (h.toCont.union hj ⟨x, hx', hx⟩) (.inl h.mem) (.inr hdj)
    exact hdis.mono_left (tail_le hbj hj.closed)
  refine ⟨hb, hd, hc, (disj hn).notMem_of_mem_right hn.mem, ?_⟩
  intro x hx
  refine ⟨h.toCont, h.mem, hx.1, ?_⟩
  intro D hD ha hxd
  by_contra he
  have hk : Part a C (C ∩ D) :=
    ⟨h.toCont.inter hD hu ⟨a, h.mem, ha⟩, ⟨h.mem, ha⟩, inter_subset_left,
      fun hh ↦ he (hh.trans inter_subset_right)⟩
  exact (disj hk).notMem_of_mem_left hx.2 ⟨hx.1, hxd⟩

/-- Choose an attachment point whose own image is the far endpoint. -/
theorem Adm.extension [ConnectedSpace X] (h : Adm f a C) (hu : HereditarilyUnicoherentSpace X)
    (hn : C.Nontrivial) (hf : Continuous f) (hm : ¬ Hit f (tip a C)) :
    Disjoint (f '' tip a C) C ∧
    ∃ t B, Extension a (f t) C B ∧ t ∈ C ∩ tail B C := by
  obtain ⟨hd, hr⟩ := h.reach hu hn hf hm
  have ht := (h.tip_cont hn).image hf
  have ext (d) (hd' : d ∈ f '' tip a C) : ∃ B, Extension a d C B := by
    obtain ⟨B, hb⟩ := exists_span hu a d
    exact ⟨B, extend_span hu h.toRooted (Part.singleton h.mem hn)
      (hd.notMem_of_mem_left hd') hb (hr d hd')⟩
  obtain ⟨d, hd'⟩ := ht.conn.nonempty
  obtain ⟨B, hb⟩ := ext d hd'
  have pc : Part a B C := ⟨h.toCont, h.mem, hb.sub, fun hh ↦ hb.outside (hh hb.right)⟩
  obtain ⟨t, htc, htb⟩ := hb.toSpan.root.touch pc
  have htt := (hb.attach t ⟨htc, htb⟩).mem_tip
  obtain ⟨D, hD⟩ := ext (f t) (mem_image_of_mem f htt)
  have hbd := hb.least (hD.toCont.union ht ⟨f t, hD.right, mem_image_of_mem f htt⟩)
    (.inl hD.left) (.inr hd')
  have hs : tail B C ⊆ tail D C ∪ f '' tip a C := by
    apply tail_le _ (isClosed_closure.union ht.closed)
    intro y hy
    rcases hbd hy with hy | hy
    · exact (tail_cover hy).elim Or.inl (fun hh ↦ .inr (.inl hh))
    exact .inr (.inr hy)
  exact ⟨hd, t, D, hD, htc, (hs htb).resolve_right (hd.notMem_of_mem_right htc)⟩

end TopologyByExample.SubcontinuumMaps

end
end _Consolidated_006

-- Source: TbeOp0250/Extend.lean
section _Consolidated_007

/-!
# An admissible extension at an attachment point

Consider the end of the new piece rooted at the image of the attachment
point. If this end misses its image, cut the new piece at a proper part.
Otherwise minimize a continuum in the end starting at the attachment
point and containing a point mapping back into the end.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.SubcontinuumMaps

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {a t : X} {C B H U : Set X} {f : X → X}

/-- Minimize a subcontinuum containing a given point and returning to the set. -/
private theorem minimal_return (hf : Continuous f) (ht : t ∈ U)
    (hu : Cont U) (hh : Hit f U) :
    ∃ L ⊆ U, Cont L ∧ t ∈ L ∧ (∃ x ∈ L, f x ∈ U) ∧
      ∀ D, Cont D → t ∈ D → (∃ x ∈ D, f x ∈ U) → D ⊆ L → L ⊆ D := by
  let 𝒜 := {L | Cont L ∧ t ∈ L ∧ ∃ x ∈ L, f x ∈ U}
  have lower : ∀ c ⊆ 𝒜, IsChain (· ⊆ ·) c → c.Nonempty → ∃ D ∈ 𝒜, ∀ C ∈ c, D ⊆ C := by
    intro c hs hc hn
    have := hn.to_subtype
    let K (i : c) := i.val ∩ f ⁻¹' U
    have hd := chain_down hc
    have hm : Directed (· ⊇ ·) K := by
      intro i j
      obtain ⟨k, hi, hj⟩ := hd i j
      exact ⟨k, inter_subset_inter hi subset_rfl, inter_subset_inter hj subset_rfl⟩
    have hcl (i : c) : IsClosed (K i) :=
      (hs i.property).1.closed.inter (hu.closed.preimage hf)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      K hm (fun i ↦ (hs i.property).2.2) (fun i ↦ (hcl i).isCompact) hcl
    obtain ⟨i⟩ := hn.to_subtype
    exact ⟨_, ⟨cont_iInter hd (fun i ↦ (hs i.property).1),
      mem_iInter.mpr (fun i ↦ (hs i.property).2.1), x,
      mem_iInter.mpr (fun i ↦ (mem_iInter.mp hx i).1), (mem_iInter.mp hx i).2⟩,
      fun C hC ↦ iInter_subset _ (⟨C, hC⟩ : c)⟩
  obtain ⟨L, hl, hm⟩ := zorn_superset_nonempty 𝒜 lower U ⟨hu, ht, hh⟩
  exact ⟨L, hl, hm.1.1, hm.1.2.1, hm.1.2.2, fun _ hd ht hh ↦ hm.2 ⟨hd, ht, hh⟩⟩

/-- If the new end is hit, attach a minimal returning subcontinuum. -/
private theorem extend_hit
    (hu : HereditarilyUnicoherentSpace X) (hf : Continuous f) (hs : Splits f)
    (h : Adm f a C) (he : Extension a (f t) C B) (ht : t ∈ C ∩ H)
    (hh : H ⊆ B) (hspan : ∀ x ∈ C ∩ H, Span a x C)
    (htip : t ∈ U) (hU : Cont U) (huH : U ⊆ H) (hsp : ∀ x ∈ U, Span (f t) x H)
    (hd : Disjoint (f '' tip a C) C) (hit : Hit f U) (hn : C.Nontrivial) :
    ∃ D, Adm f a D ∧ C ⊂ D ∧ D ⊆ B := by
  have ht' := h.tip_cont hn
  have hdis : Disjoint (f '' tip a C) U := by
    refine disjoint_left.mpr fun x hx hxu ↦ ?_
    have hft := mem_image_of_mem f (hspan t ht).mem_tip
    have hs' := (hsp x hxu).least (ht'.image hf) hft hx
    exact hd.notMem_of_mem_right ht.1 (hs' ht.2)
  obtain ⟨L, hlu, hl, htl, ⟨s, hsl, hfs⟩, hmin⟩ := minimal_return hf htip hU hit
  have hsc : s ∉ C := fun hsc ↦ hdis.notMem_of_mem_right hfs
    (mem_image_of_mem f (hspan s ⟨hsc, huH (hlu hsl)⟩).mem_tip)
  have hln := nontrivial_of_mem_mem_ne htl hsl (fun eq ↦ hsc (eq ▸ ht.1))
  have ret (x) (hx : x ∈ L) (hfx : f x ∈ U) : Span t x L := by
    refine ⟨hl, htl, hx, ?_⟩
    intro D hd ht' hx'
    have hi := hl.inter hd hu ⟨t, htl, ht'⟩
    exact (hmin _ hi ⟨htl, ht'⟩ ⟨x, ⟨hx, hx'⟩, hfx⟩ inter_subset_left).trans inter_subset_right
  have hr := (ret s hsl hfs).root
  have hll := hr.tip_sub hln
  have htc := hr.tip_cont hln
  have him := (hsp (f s) hfs).least (hl.image hf)
    (mem_image_of_mem f htl) (mem_image_of_mem f hsl)
  have htL : Hit f (tip t L) := by
    obtain ⟨x, hx⟩ := htc.conn.nonempty
    obtain ⟨y, hy, rfl⟩ := him (huH (hlu (hll hx)))
    exact ⟨y, (ret y hy (hlu (hll hx))).mem_tip, hx⟩
  have hmeet : (C ∩ L).Nonempty := ⟨t, ht.1, htl⟩
  have hboth := h.toCont.union hl hmeet
  have span (y) (hy : y ∈ tip t L) : Span a y (C ∪ L) := by
    refine ⟨hboth, .inl h.mem, .inr (hll hy), ?_⟩
    intro D hD ha hy'
    have hcd := contains_base hu h.toCont hl hmeet
      (fun z hz ↦ hspan z ⟨hz.1, huH (hlu hz.2)⟩) hD h.mem ha ⟨y, hy', hll hy⟩
    exact union_subset hcd ((hr.tip_span hu hln hs htL hy).least hD (hcd ht.1) hy')
  obtain ⟨y, hy, hfy⟩ := htL
  refine ⟨C ∪ L, ⟨(span y hy).root, ?_⟩,
    ⟨subset_union_left, fun sub ↦ hsc (sub (.inr hsl))⟩,
    union_subset he.sub (hlu.trans (huH.trans hh))⟩
  intro K hk
  exact ⟨y, .inr (hll hy), _, htc, hy, hfy,
    disjoint_left.mpr fun z hz hz' ↦ (span z hz).out hk hz'⟩

/-- If the new end is missed, cut back the extension at a proper part. -/
private theorem extend_miss (hf : Continuous f) (he : Extension a (f t) C B)
    (ht : t ∈ C ∩ tail B C) (hc : Cont C)
    (hr : Rooted (f t) (tail B C)) (hn : (tail B C).Nontrivial)
    (hspan : ∀ x ∈ C ∩ tail B C, Span (f t) x (tail B C))
    (hm : ¬ Hit f (tip (f t) (tail B C))) :
    ∃ D, Adm f a D ∧ C ⊂ D ∧ D ⊆ B := by
  let H := tail B C
  obtain ⟨K, hk, hk'⟩ := hr.miss hn hf hm
  have hkb : K ⊆ B := hk.sub.trans (tail_sub he.toCont)
  have hkc : Disjoint K C := disjoint_left.mpr fun x hx hxc ↦
    (hspan x ⟨hxc, hk.sub hx⟩).out hk hx
  have hp : Part (f t) B K :=
    ⟨hk.toCont, hk.mem, hkb, fun e ↦ he.omit_root (hk.sub (e he.left))⟩
  have hF := hr.tail_cont hk
  obtain ⟨y, hyk, hyf⟩ := hr.touch hk
  have htF := (hspan t ht).mem_tip
  have hft := mem_image_of_mem f (tip_le hk htF)
  have hfy : tail H K ⊆ tail B K := closure_mono (sdiff_subset_sdiff (tail_sub he.toCont)
    subset_rfl)
  have hdis : Disjoint (f '' tail H K) (tail H K) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ hfx
    exact hk' ⟨x, hx, hfx⟩
  have hdc : Disjoint (f '' tail H K) C := by
    refine disjoint_left.mpr fun x hx hxc ↦ ?_
    have he' := he.least (hc.union (hF.image hf) ⟨x, hxc, hx⟩)
      (.inl (he.attach t ht).left) (.inr hft)
    have hsub := tail_le he' (hF.image hf).closed
    exact hdis.notMem_of_mem_right hyf (hsub (hk.sub hyk))
  have hcov : tail B K ⊆ C ∪ tail H K := by
    apply tail_le _ (hc.closed.union isClosed_closure)
    intro z hz
    rcases tail_cover (K := C) hz with hz | hz
    · exact .inr (.inl hz)
    exact (tail_cover hz).elim Or.inl fun hh ↦ .inr (.inr hh)
  refine ⟨_, he.toSpan.cut_adm hp hf hF hft ⟨y, ⟨hyk, hfy hyf⟩, hyf⟩
    ((disjoint_union_right.mpr ⟨hdc, hdis⟩).mono_right hcov), ?_, tail_sub he.toCont⟩
  exact ⟨fun _ hx ↦ subset_closure ⟨he.sub hx, hkc.notMem_of_mem_right hx⟩,
    fun h ↦ hkc.notMem_of_mem_left hyk (h (hfy hyf))⟩

/-- Either case for the new end provides a strictly larger admissible continuum. -/
theorem Adm.extend [ConnectedSpace X] (h : Adm f a C) (hu : HereditarilyUnicoherentSpace X)
    (hn : C.Nontrivial) (hf : Continuous f) (hs : Splits f) (hm : ¬ Hit f (tip a C)) :
    ∃ D, Adm f a D ∧ C ⊂ D ∧ a ∉ tail D C := by
  obtain ⟨hd, t, B, he, ht⟩ := h.extension hu hn hf hm
  let H := tail B C
  have pc : Part a B C := ⟨h.toCont, h.mem, he.sub, fun e ↦ he.outside (e he.right)⟩
  have sp (x) (hx : x ∈ C ∩ H) : Span (f t) x H := he.toSpan.symm.cut pc hx
  have hr := (sp t ht).root
  have hnt : H.Nontrivial := nontrivial_of_mem_mem_ne hr.mem ht.2
    (fun eq ↦ he.outside (eq.symm ▸ ht.1))
  have step : ∃ D, Adm f a D ∧ C ⊂ D ∧ D ⊆ B := by
    by_cases hit : Hit f (tip (f t) H)
    · exact extend_hit hu hf hs h he ht (tail_sub he.toCont) he.attach (sp t ht).mem_tip
        (hr.tip_cont hnt) (hr.tip_sub hnt) (fun _ hx ↦ hr.tip_span hu hnt hs hit hx) hd hit hn
    exact extend_miss hf he ht h.toCont hr hnt sp hit
  obtain ⟨D, ha, hcd, hdb⟩ := step
  exact ⟨D, ha, hcd, fun hh ↦ he.omit_root (closure_mono (sdiff_subset_sdiff hdb subset_rfl) hh)⟩

end TopologyByExample.SubcontinuumMaps

end
end _Consolidated_007

-- Source: TbeOp0250/Descent.lean
section _Consolidated_008

/-!
# Descending to a proper end

An admissible continuum maximal inside a minimal boundary set must have
an end meeting its image. This end satisfies the same boundary condition,
giving a contradiction to minimality.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.SubcontinuumMaps

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {a : X} {C R : Set X} {f : X → X}

/-- The end of a maximal admissible continuum inherits the boundary condition. -/
private theorem descend (hu : HereditarilyUnicoherentSpace X) (hs : Splits f)
    (hr : Boundary f R) (h : Adm f a C) (hn : C.Nontrivial) (hcr : C ⊆ R)
    (hmax : ∀ E, Adm f a E → E ⊆ R → C ⊆ E → E ⊆ C)
    (hit : Hit f (tip a C)) : Boundary f (tip a C) := by
  intro b D hb hd hesc
  have sub := h.tip_sub hn
  have hb' := h.tip_span hu hn hs hit hb
  by_cases hover : C ∩ D ⊆ tip a C
  · have hcd : ¬ D ⊆ C := fun he ↦ hesc (fun _ hx ↦ hover ⟨he hx, hx⟩)
    have attach := h.attach hu hd (sub hb) fun _ hx ↦ h.tip_span hu hn hs hit (hover hx)
    have hex : ¬ C ∪ D ⊆ R := fun he ↦
      hcd (subset_union_right.trans (hmax _ attach he subset_union_left))
    refine (sub.trans hcr).trans ((hr (hcr h.mem) attach hex).trans (closure_mono ?_))
    rintro x ⟨hx | hx, hxr⟩
    · exact (hxr (hcr hx)).elim
    exact ⟨hx, fun hh ↦ hxr (hcr (sub hh))⟩
  obtain ⟨z, ⟨hzc, hzd⟩, hzt⟩ := not_subset.mp hover
  obtain ⟨k, hk⟩ := not_forall.mp (mt mem_iInter.mpr hzt)
  let K := k.val
  have hp : Part a C K := k.property
  have hzk : z ∈ K := (tail_cover hzc).resolve_right hk
  have hc := hb'.least (hp.toCont.union hd.toCont ⟨z, hzk, hzd⟩) (.inl hp.mem) (.inr hd.mem)
  have hdense : C ⊆ K ∪ tail D (tip a C) := by
    apply (h.tip_dense hn hs hit).trans
    apply closure_minimal _ (hp.closed.union isClosed_closure)
    intro x hx
    exact (hc hx.1).elim Or.inl fun h ↦ .inr (subset_closure ⟨h, hx.2⟩)
  exact fun _ hx ↦ (hdense (sub hx)).resolve_left
    ((h.tip_disjoint hn hs hit hp).notMem_of_mem_right hx)

/-- In a hereditarily unicoherent continuum it is impossible for every
continuum meeting its image to split into two proper subcontinua. -/
theorem not_splits [ConnectedSpace X]
    (hu : HereditarilyUnicoherentSpace X) (hf : Continuous f) : ¬ Splits f := by
  intro hs
  obtain ⟨R, hr, hh, hb, hmin⟩ := minimal_boundary hf
  obtain ⟨a, P, hp, hn, hpr⟩ := seed hu hf hs hr hh
  obtain ⟨C, hpc, hc, hcr, hmax⟩ := maximal_adm hu hr.closed hp hpr
  have hnc := hn.mono hpc
  have hit : Hit f (tip a C) := by
    by_contra hm
    obtain ⟨D, hd, hcd, hskip⟩ := hc.extend hu hnc hf hs hm
    have hex : ¬ D ⊆ R := fun h ↦ hcd.2 (hmax D hd h hcd.1)
    have ha := hcr hc.mem
    exact hskip (tail_anti hcr (hb ha hd hex ha))
  have htip := descend hu hs hb hc hnc hcr hmax hit
  have hr' := hmin _ (hc.tip_cont hnc) hit htip ((hc.tip_sub hnc).trans hcr)
  have hk := Part.singleton hc.mem hnc
  exact (hc.tip_disjoint hnc hs hit hk).notMem_of_mem_left hk.mem (hr' (hcr hc.mem))

end TopologyByExample.SubcontinuumMaps

end
end _Consolidated_008

section _Consolidated_009

@[expose] public section

open Set Topology
namespace TopologyByExample.SubcontinuumMaps

variable {X : Type} [TopologicalSpace X]

/-- Lift a proper subcontinuum from a subtype into the ambient space. -/
private theorem lift_part [T2Space X] {W : Set X} (A : Set W)
    (ha : IsCompact A) (hc : IsConnected A) (hn : A ≠ univ) :
    Cont (Subtype.val '' A) ∧ Subtype.val '' A ⊂ W := by
  refine ⟨⟨(ha.image continuous_subtypeVal).isClosed,
    hc.image _ continuous_subtypeVal.continuousOn⟩,
    image_subset_iff.mpr (fun x _ ↦ x.property), ?_⟩
  intro he
  apply hn
  apply eq_univ_of_forall
  intro x
  obtain ⟨y, hy, hxy⟩ := he x.property
  exact Subtype.val_injective hxy ▸ hy

/-- A continuous self-map of a hereditarily unicoherent continuum has a fixed point or maps some
point of a nondegenerate indecomposable subcontinuum back into it. -/
theorem exists_fixed_or_indecomposable [CompactSpace X] [T2Space X] [ConnectedSpace X]
    (hu : HereditarilyUnicoherentSpace X) {f : X → X} (hf : Continuous f) :
    (∃ x : X, f x = x) ∨
    ∃ W : Set X, IsCompact W ∧ IsConnected W ∧ W.Nontrivial ∧ IndecomposableSpace W ∧
      (f '' W ∩ W).Nonempty := by
  by_cases hp : ∃ x, f x = x
  · exact .inl hp
  right
  by_contra hn
  apply not_splits hu hf
  intro W hw hh
  obtain ⟨x, hx, hfx⟩ := hh
  have hne := nontrivial_of_mem_mem_ne hfx hx (fun he ↦ hp ⟨x, he⟩)
  have : ConnectedSpace W := isConnected_iff_connectedSpace.mp hw.conn
  have hd : ¬ IndecomposableSpace W := fun hd ↦
    hn ⟨W, hw.closed.isCompact, hw.conn, hne, hd, f x, mem_image_of_mem f hx, hfx⟩
  unfold IndecomposableSpace at hd
  push Not at hd
  obtain ⟨A, B, ha, hca, hb, hcb, he, hna, hnb⟩ := hd
  have hneA : A.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.mp h, empty_union] at he
    exact hnb he
  have hneB : B.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.mp h, union_empty] at he
    exact hna he
  obtain ⟨hA, hsA⟩ := lift_part A ha ⟨hneA, hca⟩ hna
  obtain ⟨hB, hsB⟩ := lift_part B hb ⟨hneB, hcb⟩ hnb
  refine ⟨_, _, hA, hB, hsA, hsB, ?_⟩
  rw [← image_union, he, image_univ, Subtype.range_coe]

end TopologyByExample.SubcontinuumMaps

end
end _Consolidated_009
