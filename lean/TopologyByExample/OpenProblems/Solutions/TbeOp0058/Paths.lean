/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Leaves

/-!
# Root paths and compact levels

Use an intrinsic definition of a vertex on the path from the root. Such a vertex
must occur on every walk to the endpoint. In a tree every pair of adjacent vertices
is comparable in this order. We derive the predecessor and continuity results needed
for the compact graph construction from these two facts.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

variable {V : Type} [TopologicalSpace V] (G : RootedGraph V)

/-- An initial segment of a sequence which follows the adjacency relation. -/
def Walk (x : V) (n : ℕ) (p : ℕ → V) : Prop :=
  p 0 = x ∧ ∀ i < n, G.adj (p i) (p (i + 1))

/-- Intrinsic tree conditions in terms of walks. -/
structure Paths : Prop where
  /-- Every vertex is reached from the root. -/
  reach : ∀ x, ∃ (n : ℕ) (p : ℕ → V), G.Walk G.root n p ∧ p n = x
  /-- The ancestors are exactly the unavoidable vertices. -/
  unavoidable : ∀ x y, G.ancestor y x ↔
    ∀ n p, G.Walk G.root n p → p n = x → ∃ i ≤ n, p i = y
  /-- Adjacent vertices are comparable. -/
  comparable : ∀ x y, G.adj x y → G.ancestor x y ∨ G.ancestor y x

variable {G} {n : ℕ} {p : ℕ → V} {x y : V}

/-- Shortening a walk at its far end. -/
theorem Walk.trunc (h : G.Walk x n p) {m : ℕ} (hm : m ≤ n) : G.Walk x m p :=
  ⟨h.1, fun i hi ↦ h.2 i (hi.trans_le hm)⟩

/-- Append one edge to a walk. -/
theorem Walk.snoc (h : G.Walk x n p) (hy : G.adj (p n) y) :
    G.Walk x (n + 1) (Function.update p (n + 1) y) := by
  refine ⟨?_, ?_⟩
  · rw [Function.update_of_ne (by omega : 0 ≠ n + 1)]
    exact h.1
  intro i hi
  rw [Function.update_of_ne (by omega : i ≠ n+1)]
  rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl | e
  · rwa [Function.update_self]
  rw [Function.update_of_ne (by omega : i+1 ≠ n+1)]
  exact h.2 _ e

namespace Paths

variable (t : G.Paths)

/-- Graph distance from the root. -/
noncomputable def height (x : V) : ℕ := by
  classical
  exact Nat.find (t.reach x)

/-- Every vertex has a shortest walk from the root. -/
theorem shortest (x : V) : ∃ p, G.Walk G.root (t.height x) p ∧ p (t.height x) = x := by
  classical
  exact Nat.find_spec (t.reach x)

/-- Any walk bounds the distance to its endpoint. -/
theorem height_le (h : G.Walk G.root n p) : t.height (p n) ≤ n := by
  classical
  exact Nat.find_min' (t.reach (p n)) ⟨p, h, rfl⟩

include t in
/-- Each vertex is its own ancestor. -/
theorem refl (x : V) : G.ancestor x x :=
  (t.unavoidable _ _).mpr fun n _ _ e ↦ ⟨n, le_rfl, e⟩

include t in
/-- An ancestor of an ancestor is an ancestor. -/
theorem trans (x y z : V) (h : G.ancestor x y) (k : G.ancestor y z) : G.ancestor x z := by
  apply (t.unavoidable _ _).mpr
  intro n p hp e
  obtain ⟨i, hi, he⟩ := (t.unavoidable _ _).mp k _ _ hp e
  obtain ⟨j, hj, hjx⟩ := (t.unavoidable _ _).mp h _ _ (hp.trunc hi) he
  exact ⟨j, hj.trans hi, hjx⟩

/-- Strict ancestors have smaller height. -/
theorem lower (h : G.ancestor x y) (hne : x ≠ y) : t.height x < t.height y := by
  obtain ⟨p, hp, he⟩ := t.shortest y
  obtain ⟨i, hi, hix⟩ := (t.unavoidable _ _).mp h _ _ hp he
  have hl := t.height_le (hp.trunc hi)
  rw [hix] at hl
  exact hl.trans_lt (lt_of_le_of_ne hi fun e ↦ hne (hix.symm.trans (e ▸ he)))

include t in
/-- Antisymmetry follows by comparing distances. -/
theorem antisymm (x y : V) (h : G.ancestor x y) (k : G.ancestor y x) : x = y := by
  by_contra hn
  exact (t.lower h hn).asymm (t.lower k (Ne.symm hn))

include t in
/-- A root path is finite. -/
theorem finite (x : V) : {y | G.ancestor y x}.Finite := by
  obtain ⟨p, hp, he⟩ := t.shortest x
  refine ((finite_Iic (t.height x)).image p).subset ?_
  intro y hy
  obtain ⟨i, hi, hiy⟩ := (t.unavoidable _ _).mp hy _ _ hp he
  exact ⟨i, hi, hiy⟩

/-- The height increases by at most one on an edge. -/
theorem height_edge (h : G.adj x y) : t.height y ≤ t.height x + 1 := by
  obtain ⟨p, hp, he⟩ := t.shortest x
  have h' := t.height_le (hp.snoc (y := y) (by rwa [he]))
  rwa [Function.update_self] at h'

/-- Every position on a shortest walk realizes its own distance. -/
theorem exact_height (hp : G.Walk G.root n p) (he : t.height (p n) = n)
    (i : ℕ) (hi : i ≤ n) : t.height (p i) = i := by
  induction hi using Nat.decreasingInduction with
  | self => exact he
  | of_succ i hi ih =>
    have h := t.height_edge (hp.2 i hi)
    have k := t.height_le (hp.trunc hi.le)
    omega

/-- All steps of a shortest walk point away from the root. -/
theorem along (hp : G.Walk G.root n p) (he : t.height (p n) = n)
    (i j : ℕ) (hij : i ≤ j) (hj : j ≤ n) : G.ancestor (p i) (p j) := by
  induction j, hij using Nat.le_induction with
  | base => exact t.refl _
  | succ j hij ih =>
    have hx := t.exact_height hp he j (by omega)
    have hy := t.exact_height hp he (j+1) hj
    apply t.trans _ (p j) _ (ih (by omega))
    rcases t.comparable _ _ (hp.2 j hj) with h | h
    · exact h
    by_cases eq : p (j+1) = p j
    · rw [eq]
      exact t.refl _
    have := t.lower h eq
    omega

include t in
/-- An edge-preserving map fixing the root takes a subtree to a subtree. -/
theorem image_down (K : Set V) (f : V → V) (hd : G.Down K) (hfix : f G.root = G.root)
    (hf : ∀ a ∈ K, ∀ b ∈ K, G.adj a b → G.adj (f a) (f b)) : G.Down (f '' K) := by
  rintro _ y ⟨x, hx, rfl⟩ hy
  obtain ⟨p, hp, he⟩ := t.shortest x
  have h (i : ℕ) (hi : i ≤ t.height x) : p i ∈ K :=
    hd (show p (t.height x) ∈ K from he.symm ▸ hx) (t.along hp (by rw [he]) i _ hi le_rfl)
  have hw : G.Walk G.root (t.height x) (f ∘ p) :=
    ⟨(congrArg f hp.1).trans hfix, fun i hi ↦ hf _ (h i hi.le) _ (h (i+1) hi) (hp.2 i hi)⟩
  obtain ⟨i, hi, hiy⟩ := (t.unavoidable _ _).mp hy _ _ hw (congrArg f he)
  exact ⟨p i, h i hi, hiy⟩

include t in
/-- The ancestors of each vertex form a chain. -/
theorem chain (x y z : V) (hy : G.ancestor y x) (hz : G.ancestor z x) :
    G.ancestor y z ∨ G.ancestor z y := by
  obtain ⟨p, hp, he⟩ := t.shortest x
  obtain ⟨i, hi, rfl⟩ := (t.unavoidable _ _).mp hy _ _ hp he
  obtain ⟨j, hj, rfl⟩ := (t.unavoidable _ _).mp hz _ _ hp he
  rcases le_total i j with h | h
  · exact .inl (t.along hp (by rw [he]) i j h hj)
  · exact .inr (t.along hp (by rw [he]) j i h hi)

/-- Least-height ancestor outside the prescribed subtree. -/
noncomputable def first (S : Set V) (x : V) : V := by
  classical
  exact if hx : x ∈ S then x else
    (Set.exists_min_image {y | G.ancestor y x ∧ y ∉ S} t.height
      ((t.finite x).subset (fun _ h ↦ h.1)) ⟨x, t.refl x, hx⟩).choose

/-- Basic properties of the first exit. -/
theorem first_spec {S : Set V} (hx : x ∉ S) :
    (G.ancestor (t.first S x) x ∧ t.first S x ∉ S) ∧
      ∀ y ∉ S, G.ancestor y x → G.ancestor (t.first S x) y := by
  classical
  have h : (G.ancestor (t.first S x) x ∧ t.first S x ∉ S) ∧
      ∀ y ∈ {z | G.ancestor z x ∧ z ∉ S}, t.height (t.first S x) ≤ t.height y := by
    rw [first, dite_eq_right hx]
    exact (Set.exists_min_image {y | G.ancestor y x ∧ y ∉ S} t.height
      ((t.finite x).subset (fun _ h ↦ h.1)) ⟨x, t.refl x, hx⟩).choose_spec
  refine ⟨h.1, ?_⟩
  intro y hy hyx
  rcases t.chain x _ _ h.1.1 hyx with e | e
  · exact e
  by_cases he : y = t.first S x
  · rw [he]
    exact t.refl _
  exact ((t.lower e he).not_ge (h.2 y ⟨hyx, hy⟩)).elim

/-- The first exit is uniquely characterized by being an outside ancestor adjacent
to the subtree. -/
theorem first_iff {S : Set V} (hd : G.Down S) (ho : G.root ∈ S) (hx : x ∉ S) (y : V) :
    t.first S x = y ↔ G.ancestor y x ∧ y ∉ S ∧ ∃ s ∈ S, G.adj s y := by
  have h := t.first_spec hx
  constructor
  · rintro rfl
    refine ⟨h.1.1, h.1.2, ?_⟩
    obtain ⟨p, hp, he⟩ := t.shortest (t.first S x)
    have hn : t.height (t.first S x) ≠ 0 := by
      intro e
      rw [e] at he
      exact h.1.2 ((he.symm.trans hp.1).symm ▸ ho)
    obtain ⟨i, hi⟩ := Nat.exists_eq_succ_of_ne_zero hn
    have hlt : i < t.height (t.first S x) := by omega
    refine ⟨p i, ?_, ?_⟩
    · by_contra hpi
      have ha := t.along hp (by rw [he]) i _ hlt.le le_rfl
      rw [he] at ha
      have e := t.antisymm _ _ ha (h.2 _ hpi (t.trans _ _ _ ha h.1.1))
      have := t.exact_height hp (by rw [he]) i hlt.le
      rw [e] at this
      omega
    · have ha := hp.2 i hlt
      rw [hi] at he
      rwa [he] at ha
  · rintro ⟨hyx, hy, s, hs, hsy⟩
    obtain ⟨p, hp, he⟩ := t.shortest s
    have hw := hp.snoc (y := y) (by rwa [he])
    obtain ⟨i, hi, heq⟩ :=
      (t.unavoidable _ _).mp (h.2 _ hy hyx) _ _ hw (Function.update_self _ _ _)
    rcases Nat.eq_or_lt_of_le hi with rfl | e
    · exact (heq.symm.trans (Function.update_self _ _ _))
    rw [Function.update_of_ne e.ne] at heq
    have ha := t.along hp (by rw [he]) i _ (Nat.le_of_lt_succ e) le_rfl
    rw [he, heq] at ha
    exact (h.1.2 (hd hs ha)).elim

/-- Along edges avoiding the fixed subtree, the first exit is constant. -/
theorem first_edge {S : Set V} (hd : G.Down S) (ho : G.root ∈ S)
    (hx : x ∉ S) (hy : y ∉ S) (hxy : G.adj x y) : t.first S x = t.first S y := by
  have aux (a b : V) (ha : a ∉ S) (hb : b ∉ S) (hab : G.ancestor a b) :
      t.first S b = t.first S a := by
    obtain ⟨h, h', k⟩ := (t.first_iff hd ho ha _).mp rfl
    exact (t.first_iff hd ho hb _).mpr ⟨t.trans _ _ _ h hab, h', k⟩
  exact (t.comparable x y hxy).elim (fun h ↦ (aux _ _ hx hy h).symm) (aux _ _ hy hx)

variable [CompactSpace V] [T2Space V]

omit [CompactSpace V] in
private theorem walks_closed (G : RootedGraph V) (n : ℕ) :
    IsClosed {p | G.Walk G.root n p} := by
  have he : {p | G.Walk G.root n p} = {p : ℕ → V | p 0 = G.root} ∩
      ⋂ i < n, {p : ℕ → V | G.adj (p i) (p (i+1))} := by
    ext p
    rw [mem_inter_iff, mem_iInter₂]
    rfl
  rw [he]
  exact (isClosed_eq (continuous_apply _) continuous_const).inter
    (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      (show IsClosed ((fun p : ℕ → V ↦ (p i, p (i+1))) ⁻¹' {z | G.adj z.1 z.2}) from
        G.closed.preimage ((continuous_apply i).prodMk (continuous_apply (i+1)))))

private theorem height_closed (n : ℕ) : IsClosed {x | t.height x ≤ n} := by
  let W (i : ℕ) := {p | G.Walk G.root i p}
  have he : {x | t.height x ≤ n} = ⋃ i ∈ Iic n, (fun p : ℕ → V ↦ p i) '' W i := by
    ext x
    constructor
    · intro hx
      obtain ⟨p, hp, e⟩ := t.shortest x
      exact mem_iUnion₂.mpr ⟨_, hx, p, hp, e⟩
    · intro hx
      obtain ⟨i, hi, p, hp, rfl⟩ := mem_iUnion₂.mp hx
      exact (t.height_le hp).trans hi
  rw [he]
  exact (finite_Iic _).isClosed_biUnion fun i _ ↦
    ((walks_closed G i).isCompact.image (continuous_apply i)).isClosed

private theorem relation_closed (n : ℕ) {C : Set V} (hc : IsClosed C)
    (h : ∀ x ∈ C, t.height x = n) :
    IsClosed {p : V × V | p.2 ∈ C ∧ G.ancestor p.1 p.2} := by
  let W := {p | G.Walk G.root n p} ∩ (fun p : ℕ → V ↦ p n) ⁻¹' C
  have hw : IsClosed W := (walks_closed G n).inter (hc.preimage (continuous_apply n))
  have he : {p : V × V | p.2 ∈ C ∧ G.ancestor p.1 p.2} =
      ⋃ i ∈ Iic n, (fun p : ℕ → V ↦ (p i, p n)) '' W := by
    ext ⟨y, x⟩
    constructor
    · rintro ⟨hx, hy⟩
      obtain ⟨p, hp, e⟩ := t.shortest x
      rw [h x hx] at hp e
      obtain ⟨i, hi, hiy⟩ := (t.unavoidable _ _).mp hy _ _ hp e
      exact mem_iUnion₂.mpr ⟨i, hi, p, ⟨hp, show p n ∈ C from e.symm ▸ hx⟩, Prod.ext hiy e⟩
    · intro hz
      obtain ⟨i, hi, p, hp, he⟩ := mem_iUnion₂.mp hz
      have e : p n = x := congrArg Prod.snd he
      have e' : p i = y := congrArg Prod.fst he
      rw [← e, ← e']
      exact ⟨hp.2, t.along hp.1 (h _ hp.2) i n hi le_rfl⟩
  rw [he]
  exact (finite_Iic _).isClosed_biUnion fun i _ ↦
    (hw.isCompact.image ((continuous_apply i).prodMk (continuous_apply n))).isClosed

variable [SecondCountableTopology V]

include t in
/-- The height levels split into countably many closed pieces with closed
ancestor relation, by compactness of the spaces of finite walks. -/
theorem levels : G.ClosedLevels := by
  have aux (n : ℕ) : IsSigmaCompact {x | t.height x = n} := by
    let U := {x | n ≤ t.height x}
    have hu : IsOpen U := by
      cases n with
      | zero =>
        rw [show U = univ from eq_univ_of_forall fun _ ↦ Nat.zero_le _]
        exact isOpen_univ
      | succ n =>
        have he : U = {x | t.height x ≤ n}ᶜ := by
          ext x
          change n+1 ≤ t.height x ↔ ¬ t.height x ≤ n
          omega
        rw [he]
        exact (t.height_closed n).isOpen_compl
    let : LocallyCompactSpace U := hu.locallyCompactSpace
    obtain ⟨A, ha, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr (inferInstance :
      SigmaCompactSpace U)
    refine ⟨fun i ↦ A i ∩ {x | t.height x ≤ n},
      fun i ↦ (ha i).inter_right (t.height_closed n), ?_⟩
    rw [← iUnion_inter, he]
    ext x
    exact ⟨fun h ↦ le_antisymm h.2 h.1, fun h ↦ ⟨le_of_eq (Eq.symm h), le_of_eq h⟩⟩
  choose A ha he using aux
  let C (k : ℕ) := A k.unpair.1 k.unpair.2
  have hc (k : ℕ) : IsClosed (C k) := (ha _ _).isClosed
  have hh (k : ℕ) (x : V) (hx : x ∈ C k) : t.height x = k.unpair.1 := by
    change x ∈ {y | t.height y = k.unpair.1}
    rw [← he]
    exact mem_iUnion.mpr ⟨_, hx⟩
  refine ⟨C, hc, ?_, fun k ↦ t.relation_closed _ (hc k) (hh k), ?_⟩
  · apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ i, A (t.height x) i := by rw [he]; exact rfl
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    refine mem_iUnion.mpr ⟨Nat.pair (t.height x) i, ?_⟩
    simpa only [C, Nat.unpair_pair] using hi
  · intro k x hx y hy hxy
    by_contra h
    have := t.lower hxy h
    rw [hh k x hx, hh k y hy] at this
    exact this.false

end Paths
end TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph
