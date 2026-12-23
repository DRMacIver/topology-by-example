/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Networks
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Tamano

/-!
# From weak approximation to an open base in spaces with a countable network

Weak approximation makes the locus of relative approach points closed. Exhaust the
space using frontiers from a countable network. When a layer is settled, a monotone
separator keeps all subsequent additions away from it, uniformly in each subfamily.

That every stratifiable space with weak approximation by points is an M₁-space, without the
countable network, is a theorem of Mizokami, Shimane and Kitamura (JP J. Geom. Topol. 1 (2001),
37–51). The case with a countable network suffices here.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

section

open Set Filter Topology TopologicalSpace M1M3
open CountableTopologyNetworks SequentialTamano RelativeTamanoWindows RelativeTamanoRows

variable {X : Type} [t : TopologicalSpace X]

/-- Each nonclosed set contains a subset whose closure adds exactly one outside point. -/
def WeakApprox (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, ¬ IsClosed A → ∃ B ⊆ A, ∃ p, closure B \ A = {p}

/-- Points satisfying the relative positive condition after adjoining themselves. -/
def good (D : Set X) : Set X := {x | PositiveAt (insert x D) x}

theorem good_mono {D E : Set X} (de : D ⊆ E) : good E ⊆ good D := by
  rintro x ⟨H, cp, h⟩
  refine ⟨H, cp, fun O => ⟨(h O).1, (h O).2.1, (h O).2.2.1, ?_⟩⟩
  exact (inter_subset_inter (insert_subset_insert de) Subset.rfl).trans (h O).2.2.2

variable [T1Space X]

theorem outside_good (G : ClosedStratification t) {D : Set X} (cl : IsClosed D) :
    Dᶜ ⊆ good D := by
  intro p hp
  obtain ⟨H, cp, h⟩ := closedCP_shrink_closedTargets G
    (closedQuasiBase_of_closedStratification G) {p} isClosed_singleton
    (fun O : OpenAt p => O.val ∩ Dᶜ) (fun O => O.property.1.inter cl.isOpen_compl)
    (fun O => singleton_subset_iff.mpr ⟨O.property.2, hp⟩)
  refine ⟨H, cp, fun O => ⟨(h O).1, interior_subset ((h O).2.1 (mem_singleton _)),
    (h O).2.2.trans inter_subset_left, ?_⟩⟩
  rintro x ⟨(rfl|xd), xh⟩
  · exact subset_closure ((h O).2.1 (mem_singleton _))
  · exact (((h O).2.2 xh).2 xd).elim

theorem good_closed (G : ClosedStratification t) (wap : WeakApprox X)
    {D : Set X} (cd : IsClosed D) : IsClosed (good D) := by
  classical
  by_contra bad
  obtain ⟨B, bg, p, eq⟩ := wap (good D) bad
  have pp : p ∈ closure B \ good D := eq.symm ▸ mem_singleton _
  have pd : p ∈ D := by
    by_contra hn
    exact pp.2 (outside_good G cd hn)
  obtain ⟨N, cpN, hN⟩ := closedCP_shrink_closedTargets G
    (closedQuasiBase_of_closedStratification G) {p} isClosed_singleton
    (fun O : OpenAt p => O.val) (fun O => O.property.1)
    (fun O => singleton_subset_iff.mpr O.property.2)
  let F (O : OpenAt p) := N O ∩ closure B
  have cf O : IsClosed (F O) := (hN O).1.inter isClosed_closure
  have cpf : IndexedCP F := by
    intro J
    have union_eq : (⋃ i ∈ J, F i) = (⋃ i ∈ J, N i) ∩ closure B := by
      simp only [F, iUnion_inter]
    have cc := (isClosed_subunion_of_indexedCP N (fun i => (hN i).1) cpN J).inter
      (isClosed_closure (s := B))
    simp only [(cf _).closure_eq]
    rw [union_eq, cc.closure_eq]
  obtain ⟨L, cp, h⟩ := repair_in_open G D (good D) (fun _ ha => ha) F
    (fun O => O.val) cf cpf (fun O => O.property.1)
    (fun O => inter_subset_right.trans (inter_subset_left.trans (hN O).2.2))
  apply pp.2
  change PositiveAt (insert p D) p
  rw [insert_eq_of_mem pd]
  have inn O : p ∈ interior (N O) := (hN O).2.1 (mem_singleton p)
  refine ⟨L, cp, fun O => ⟨(h O).1, (h O).2.1 ⟨interior_subset (inn O), pp.1⟩,
    (h O).2.2.1.trans (union_subset (inter_subset_left.trans (hN O).2.2) Subset.rfl), ?_⟩⟩
  rintro x ⟨xd, xl⟩
  by_contra hx
  obtain ⟨⟨xf, _⟩, miss⟩ := (h O).2.2.2 ⟨xd, xl, hx⟩
  by_cases xg : x ∈ good D
  · exact miss (subset_closure ⟨xg, xf⟩)
  have e : x = p := show x ∈ ({p} : Set X) from eq ▸ (show x ∈ closure B \ good D from ⟨xf.2, xg⟩)
  subst x
  apply miss
  apply mem_closure_iff.mpr
  intro V vo pv
  obtain ⟨y, ⟨yv, yn⟩, yb⟩ := mem_closure_iff.mp pp.1 _ (vo.inter isOpen_interior) ⟨pv, inn O⟩
  exact ⟨y, yv, bg yb, interior_subset yn, subset_closure yb⟩

omit [T1Space X] in
private theorem local_of_network [RegularSpace X] (N : Network X)
    (B : ℕ → Set X) (e : insert ∅ N.sets = range B) (p : X)
    (avoids : ∀ n, p ∉ frontier (closure (B n))) : p ∈ good univ := by
  classical
  let V (i : ℕ) := if p ∈ closure (B i) then closure (B i) else univ
  have cv i : IsClosed (V i) := by
    dsimp [V]
    split
    · exact isClosed_closure
    · exact isClosed_univ
  have inn i : p ∈ interior (V i) := by
    dsimp [V]
    split
    next h => exact of_not_not fun hm => avoids i ((mem_frontier_iff_notMem_interior h).mpr hm)
    next => simp
  let C (n : ℕ) := ⋂ i ∈ Finset.range (n + 1), V i
  have cc n : IsClosed (C n) := isClosed_biInter fun _ _ => cv _
  have pc n : p ∈ interior (C n) := by
    rw [mem_interior_iff_mem_nhds]
    exact (biInter_mem (Finset.range (n + 1)).finite_toSet).mpr
      (fun i _ => mem_interior_iff_mem_nhds.mp (inn i))
  have dec : Antitone C := fun _ _ le => iInter₂_mono' fun i hi =>
    ⟨i, Finset.range_mono (Nat.succ_le_succ le) hi, Subset.rfl⟩
  have base (O : OpenAt p) : ∃ n, C n ⊆ O.val := by
    obtain ⟨U, uo, pu, sub⟩ := isCompact_singleton.exists_isOpen_closure_subset
      (O.property.1.mem_nhdsSet.mpr (singleton_subset_iff.mpr O.property.2))
    obtain ⟨A, ha, pa, au⟩ := N.refine uo p (pu (mem_singleton _))
    obtain ⟨n, rfl⟩ := (show A ∈ range B from e ▸ (show A ∈ insert ∅ N.sets from Or.inr ha))
    refine ⟨n, Subset.trans (iInter₂_subset n (Finset.mem_range.mpr (Nat.lt_succ_self n))) ?_⟩
    simpa only [V, ite_eq_left (subset_closure pa)] using (closure_mono au).trans sub
  choose k hk using base
  refine ⟨fun O => closure (interior (C (k O))), indexedCP_reindex _
    (indexedCP_antitone_closed (fun n => closure (interior (C n)))
      (fun _ => isClosed_closure) (fun _ _ h => closure_mono (interior_mono (dec h)))) k,
    fun O => ⟨isClosed_closure, subset_closure (pc _),
      (closure_minimal interior_subset (cc _)).trans (hk O), ?_⟩⟩
  exact inter_subset_right.trans (closure_mono (interior_maximal subset_closure isOpen_interior))

theorem positive_layers (G : ClosedStratification t) (wap : WeakApprox X) (N : Network X) :
    ∃ D : ℕ → Set X, (∀ n, IsClosed (D n)) ∧ Monotone D ∧
      (∀ x, ∃ n, x ∈ D n) ∧ ∀ n x, x ∈ good (D n) := by
  classical
  let : T4Space X := { toNormalSpace := StratifiablePunctureBands.normalSpace G }
  obtain ⟨B, e⟩ := (N.countable.insert ∅).exists_eq_range (insert_nonempty _ _)
  let F (n : ℕ) := ⋃ i ∈ Finset.range n, frontier (closure (B i))
  have cf n : IsClosed (F n) := (Finset.finite_toSet _).isClosed_biUnion
    fun _ _ => isClosed_frontier
  have small n : IsNowhereDense (F n) := by
    apply IsNowhereDense.biUnion
    intro i _
    rw [IsNowhereDense, isClosed_frontier.closure_eq, interior_frontier isClosed_closure]
  let D n := good (univ : Set X) ∪ F n
  have cd n : IsClosed (D n) := (good_closed G wap isClosed_univ).union (cf n)
  refine ⟨D, cd, fun m n le => union_subset_union Subset.rfl
    (iUnion₂_mono' fun i hi => ⟨i, Finset.range_mono le hi, Subset.rfl⟩), ?_, ?_⟩
  · intro x
    by_cases h : ∀ i, x ∉ frontier (closure (B i))
    · exact ⟨0, Or.inl (local_of_network N B e x h)⟩
    push Not at h
    obtain ⟨i, hi⟩ := h
    exact ⟨i+1, Or.inr (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_self _), hi⟩)⟩
  intro n x
  have sub : (F n)ᶜ ⊆ good (D n) := by
    intro y hy
    by_cases h : y ∈ good (univ : Set X)
    · exact good_mono (subset_univ _) h
    · exact outside_good G (cd n) (fun ha => ha.elim h hy)
  have inn : interior (F n) = ∅ := by
    simpa only [IsNowhereDense, (cf n).closure_eq] using small n
  exact closure_minimal sub (good_closed G wap (cd n)) (interior_eq_empty_iff_dense_compl.mp inn x)

end

section

open Set Topology M1M3
open SequentialTamano RelativeTamanoWindows RelativeTamanoRows RelativeTamanoBase
open CountableTopologyNetworks

variable {X : Type} [t : TopologicalSpace X]

private def side (G : ClosedStratification t) (A B : Set X) :=
  ⋃ n, G.neigh n A \ closure (G.neigh n B)

private theorem side_open (G : ClosedStratification t) {A B : Set X} (ha : IsClosed A) :
    IsOpen (side G A B) :=
  isOpen_iUnion fun n => (G.open_neigh n _ ha).sdiff isClosed_closure

private theorem side_in (G : ClosedStratification t) {A B : Set X} (ha : IsClosed A)
    (hb : IsClosed B) : A \ B ⊆ side G A B := by
  intro x hx
  by_contra h
  apply hx.2
  rw [← G.separates _ hb]
  exact mem_iInter.mpr fun n => Classical.byContradiction fun hn =>
    h (mem_iUnion.mpr ⟨n, G.contains n A ha hx.1, hn⟩)

private theorem side_away (G : ClosedStratification t) {A B C : Set X}
    (ha : IsClosed A) (hb : IsClosed B) (hc : IsClosed C) (ac : A ⊆ C) :
    Disjoint (side G B C) (side G A B) := by
  have anti (E : Set X) (ce : IsClosed E) : Antitone (G.neigh · E) :=
    antitone_nat_of_succ_le fun n => G.decreasing n E ce
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp hy
  rcases le_total n m with le | le
  · exact hn.2 (subset_closure (G.mono n _ _ ha hc ac (anti _ ha le hm.1)))
  · exact hm.2 (subset_closure (anti _ hb le hn.1))

private structure Row (G : ClosedStratification t) (p : X) (D : Set X) where
  F : OpenAt p → Set X
  V : OpenAt p → Set X
  cp : IndexedCP F
  closed : ∀ i, IsClosed (F i)
  center : ∀ i, p ∈ F i
  fits : ∀ i, F i ⊆ i.val
  regular : ∀ i, D ∩ F i ⊆ closure (interior (F i))
  op : ∀ i, IsOpen (V i)
  allowed : ∀ i, F i \ D ⊆ V i
  target : ∀ i, V i ⊆ i.val
  guard : ∀ i, V i ⊆ side G (F i) D

variable [T1Space X]

private def start (G : ClosedStratification t) (p : X) : Row G p ∅ where
  F := fun _ => {p}
  V := fun i => i.val ∩ side G {p} ∅
  cp := by
    apply (indexedCP_iff_certificate _).mpr
    intro x
    by_cases h : x = p
    · subst x
      exact ⟨univ, isOpen_univ, trivial, fun _ miss => (miss (subset_closure rfl)).elim⟩
    · exact ⟨{p}ᶜ, isClosed_singleton.isOpen_compl, h, fun _ _ => disjoint_compl_left⟩
  closed := fun _ => isClosed_singleton
  center := fun _ => rfl
  fits := fun i => singleton_subset_iff.mpr i.property.2
  regular := fun _ => inter_subset_left.trans (empty_subset _)
  op := fun i => i.property.1.inter (side_open G isClosed_singleton)
  allowed := fun i _ h => ⟨singleton_subset_iff.mpr i.property.2 h.1,
    side_in G isClosed_singleton isClosed_empty h⟩
  target := fun _ => inter_subset_left
  guard := fun _ => inter_subset_right

private theorem extend_row (G : ClosedStratification t) (p : X) {D E : Set X}
    (ce : IsClosed E) (de : D ⊆ E) (all : ∀ x, x ∈ good E) (r : Row G p D) :
    ∃ s : Row G p E, ∀ i, r.F i ⊆ s.F i ∧ s.F i ⊆ r.F i ∪ r.V i ∧ s.V i ⊆ r.V i := by
  obtain ⟨L, cp, h⟩ := repair_in_open G E Dᶜ (fun x _ => all x) r.F r.V
    r.closed r.cp r.op (fun i x hx => r.allowed i ⟨hx.2, hx.1⟩)
  have reg i : E ∩ L i ⊆ closure (interior (L i)) := by
    intro x hx
    by_contra hn
    obtain ⟨⟨xf, fail⟩, miss⟩ := (h i).2.2.2 ⟨hx.1, hx.2, hn⟩
    exact miss (subset_closure ⟨fun xd => fail (r.regular i ⟨xd, xf⟩), xf⟩)
  have allow i : L i \ E ⊆ r.V i ∩ side G (L i) E := by
    intro x hx
    refine ⟨?_, side_in G (h i).1 ce hx⟩
    exact ((h i).2.2.1 hx.1).elim (fun f => r.allowed i ⟨f, fun d => hx.2 (de d)⟩) id
  exact ⟨⟨L, fun i => r.V i ∩ side G (L i) E, cp, fun i => (h i).1,
    fun i => (h i).2.1 (r.center i),
    fun i => (h i).2.2.1.trans (union_subset (r.fits i) (r.target i)), reg,
    fun i => (r.op i).inter (side_open G (h i).1), allow,
    fun i => inter_subset_left.trans (r.target i), fun _ => inter_subset_right⟩,
    fun i => ⟨(h i).2.1, (h i).2.2.1, inter_subset_left⟩⟩

omit [T1Space X] in
private theorem fuse (G : ClosedStratification t) (p : X) (D : ℕ → Set X)
    (c : ∀ n, IsClosed (D n)) (mono : Monotone D) (cover : ∀ x, ∃ n, x ∈ D n)
    (r : ∀ n, Row G p (D n))
    (step : ∀ n i, (r n).F i ⊆ (r (n + 1)).F i ∧
      (r (n + 1)).F i ⊆ (r n).F i ∪ (r n).V i ∧ (r (n + 1)).V i ⊆ (r n).V i) :
    PositiveAt univ p := by
  classical
  let L i := ⋃ n, (r n).F i
  have sub n i : (r n).F i ⊆ L i := subset_iUnion (fun m => (r m).F i) n
  have inc i : Monotone (fun n => (r n).F i) :=
    monotone_nat_of_le_succ fun n => (step n i).1
  have dec i : Antitone (fun n => (r n).F i ∪ (r n).V i) :=
    antitone_nat_of_succ_le fun n =>
      union_subset (step n i).2.1 ((step n i).2.2.trans subset_union_right)
  have bound n i : L i ⊆ (r n).F i ∪ (r n).V i := by
    apply iUnion_subset
    intro m
    rcases le_total m n with h | h
    · exact (inc i h).trans subset_union_left
    · exact subset_union_left.trans (dec i h)
  have closed (J : Set (OpenAt p)) : IsClosed (⋃ i ∈ J, L i) := by
    rw [← isOpen_compl_iff]
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨n, xd⟩ := cover x
    let C := ⋃ i ∈ J, (r n).F i
    have cc : IsClosed C := isClosed_subunion_of_indexedCP _ (r n).closed (r n).cp J
    have miss : x ∉ C := fun h => by
      obtain ⟨i, ij, hi⟩ := mem_iUnion₂.mp h
      exact hx (mem_iUnion₂.mpr ⟨i, ij, sub n i hi⟩)
    refine Filter.mem_of_superset ((cc.isOpen_compl.inter (side_open G (c n))).mem_nhds
      ⟨miss, side_in G (c n) cc ⟨xd, miss⟩⟩) ?_
    intro z hz h
    obtain ⟨i, ij, zi⟩ := mem_iUnion₂.mp h
    have ic : (r n).F i ⊆ C := fun _ f => mem_iUnion₂.mpr ⟨i, ij, f⟩
    rcases bound n i zi with f | v
    · exact hz.1 (ic f)
    · exact disjoint_left.mp (side_away G ((r n).closed i) (c n) cc ic) hz.2 ((r n).guard i v)
  have cl i : IsClosed (L i) := by simpa using closed {i}
  refine ⟨L, fun J => by simp only [(cl _).closure_eq, (closed J).closure_eq],
    fun i => ⟨cl i, sub 0 i ((r 0).center i), iUnion_subset fun n => (r n).fits i, ?_⟩⟩
  rintro x ⟨_, xl⟩
  obtain ⟨n, xn⟩ := mem_iUnion.mp xl
  obtain ⟨m, xm⟩ := cover x
  let k := max m n
  exact closure_mono (interior_mono (sub k i))
    ((r k).regular i ⟨mono (le_max_left m n) xm, inc i (le_max_right m n) xn⟩)

/-- The countable-network case of the WAP implication. -/
theorem sigmaCP_of_wap (G : ClosedStratification t) (wap : WeakApprox X) (N : Network X) :
    HasSigmaCPBase (X := X) := by
  classical
  obtain ⟨B, cb, mb, hb, all⟩ := positive_layers G wap N
  let D : ℕ → Set X := fun n => Nat.casesOn n ∅ B
  have c n : IsClosed (D n) := by
    cases n with
    | zero => exact isClosed_empty
    | succ n => exact cb n
  have mono : Monotone D := by
    apply monotone_nat_of_le_succ
    intro n
    cases n with
    | zero => exact empty_subset _
    | succ n => exact mb (Nat.le_succ n)
  have cover x : ∃ n, x ∈ D n := by
    obtain ⟨n, hn⟩ := hb x
    exact ⟨n + 1, hn⟩
  let : T4Space X := { toNormalSpace := StratifiablePunctureBands.normalSpace G }
  apply sigmaCPBase_of_tamanoAt G
  intro p
  rw [← positiveAt_univ_iff]
  choose nextRow spec using fun n (r : Row G p (D n)) =>
    extend_row G p (c (n + 1)) (mono (Nat.le_succ n)) (all n) r
  let r : ∀ n, Row G p (D n) := Nat.rec (start G p) nextRow
  exact fuse G p D c mono cover r (fun n => spec n (r n))

end

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
