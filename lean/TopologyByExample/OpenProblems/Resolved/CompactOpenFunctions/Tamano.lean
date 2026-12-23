/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import Mathlib.Topology.Sequences
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.QuasiBases

/-!
# Relative approach families and the Tamano criterion

A closed neighbourhood can have a boundary invisible from the interior. Repair that
boundary at sampled points by adding small sets inside designated open targets.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

namespace M1M3

open Set Filter
open scoped Topology

variable {X : Type} [t : TopologicalSpace X] [T1Space X]

/-- All subsets of an ambient closed discrete set are closed in the ambient space. -/
def AmbientClosedDiscrete (D : Set X) : Prop := ∀ B ⊆ D, IsClosed B

end M1M3

namespace M1M3.IrregularitySamples

open Set Filter
open scoped Topology

variable {X : Type} [t : TopologicalSpace X] [T1Space X]

/-- Mark one point of A in each realized profile of one closed CP row.
At every mosaic level all chosen points are ambient closed discrete. -/
theorem sample_one_row {ι : Type} (S : ClosedStratification t) (A : Set X)
    (F : ι → Set X) (cl : ∀ i, IsClosed (F i)) (cp : IndexedCP F) :
    ∃ D : ℕ → Set X, (∀ l, D l ⊆ A ∧ AmbientClosedDiscrete (D l)) ∧
      ∀ x ∈ A, ∃ l y, y ∈ D l ∧ closedRowProfile F y = closedRowProfile F x := by
  classical
  have spec := closedProfileLayer_spec S F cl cp
  let L (l : ℕ) := closedProfileLayer S F l
  let P (l : ℕ) := {p : Set ι // (A ∩ L l p).Nonempty}
  let mark (l : ℕ) (p : P l) : X := p.property.choose
  have marked (l : ℕ) (p : P l) : mark l p ∈ A ∩ L l p.val := p.property.choose_spec
  let D (l : ℕ) := range (mark l)
  refine ⟨D, ?_, ?_⟩
  · intro l
    refine ⟨?_ , ?_⟩
    · rintro x ⟨p, rfl⟩
      exact (marked l p).1
    · intro B sub
      let E (p : P l) := B ∩ {mark l p}
      have eq : B = ⋃ p, E p := by
        ext x
        constructor
        · intro hx
          obtain ⟨p, rfl⟩ := sub hx
          exact mem_iUnion.mpr ⟨p, hx, rfl⟩
        · intro hx
          obtain ⟨p, hp⟩ := mem_iUnion.mp hx
          exact hp.1
      have lf : LocallyFinite E := by
        intro x
        obtain ⟨V, op, hx, one⟩ := spec.2.2.2 l x
        refine ⟨V, op.mem_nhds hx, Set.Subsingleton.finite ?_⟩
        intro p hp q hq
        obtain ⟨y, hy, hyV⟩ := hp
        obtain ⟨z, hz, hzV⟩ := hq
        have a : p.val = closedRowProfile F x :=
          one p.val ⟨y, (show y = mark l p from hy.2) ▸ (marked l p).2, hyV⟩
        have b : q.val = closedRowProfile F x :=
          one q.val ⟨z, (show z = mark l q from hz.2) ▸ (marked l q).2, hzV⟩
        exact Subtype.ext (a.trans b.symm)
      rw [eq]
      exact lf.isClosed_iUnion (fun p => ((finite_singleton _).subset inter_subset_right).isClosed)
  · intro x hx
    obtain ⟨l, hl⟩ := spec.2.1 x
    let p : P l := ⟨closedRowProfile F x, x, hx, hl⟩
    exact ⟨l, mark l p, mem_range_self _, spec.2.2.1 l p.val _ (marked l p).2⟩

/-- From stage k on, a single sample sequence for x agrees with x on every label
of all of the first k prescribed rows. The same sequence converges in X. -/
theorem simultaneous_profile_sequences (S : ClosedStratification t) (A : Set X)
    (R : ℕ → Set (Set X)) (rcl : ∀ n F, F ∈ R n → IsClosed F)
    (rcp : ∀ n, IndexedCP (fun F : R n => F.val)) :
    ∃ D : ℕ → ℕ → Set X, (∀ k l, D k l ⊆ A ∧ AmbientClosedDiscrete (D k l)) ∧
      ∃ s : A → ℕ → X, (∀ x k, ∃ l, s x k ∈ D k l) ∧
        (∀ x, Tendsto (s x) atTop (𝓝 x.val)) ∧
        ∀ x k n, n ≤ k → ∀ F ∈ R n, (s x k ∈ F ↔ x.val ∈ F) := by
  classical
  obtain ⟨Q, qcp, qcl, base⟩ := closedQuasiBase_of_closedStratification S
  let I (k : ℕ) := (j : Fin (k+1)) × (Q j.val ⊕ R j.val)
  let F (k : ℕ) (i : I k) : Set X := Sum.elim Subtype.val Subtype.val i.2
  have closed (k : ℕ) (i : I k) : IsClosed (F k i) := by
    obtain ⟨j, b|c⟩ := i
    · exact qcl j.val b.val b.property
    · exact rcl j.val c.val c.property
  have qc (j : ℕ) := (indexedCP_iff_certificate _).mp (qcp j)
  have rc (j : ℕ) := (indexedCP_iff_certificate _).mp (rcp j)
  choose U uopen umem uavoid using qc
  choose W wopen wmem wavoid using rc
  have cp (k : ℕ) : IndexedCP (F k) := by
    apply (indexedCP_iff_certificate _).mpr
    intro x
    let V := ⋂ j : Fin (k+1), U j.val x ∩ W j.val x
    refine ⟨V, isOpen_iInter_of_finite (fun j => (uopen j.val x).inter (wopen j.val x)),
      mem_iInter.mpr (fun j => ⟨umem j.val x, wmem j.val x⟩), ?_⟩
    rintro ⟨j, b|c⟩ bad
    · exact (uavoid j.val x b bad).mono_left
        ((iInter_subset (fun h : Fin (k+1) => U h.val x ∩ W h.val x) j).trans inter_subset_left)
    · exact (wavoid j.val x c bad).mono_left
        ((iInter_subset (fun h : Fin (k+1) => U h.val x ∩ W h.val x) j).trans inter_subset_right)
  choose D ds meet using fun k => sample_one_row S A (F k) (closed k) (cp k)
  choose l s mem same using fun (x : A) k => meet k x.val x.property
  refine ⟨D, ds, s, fun x k => ⟨l x k, mem x k⟩, ?_, ?_⟩
  · intro x
    apply tendsto_nhds.mpr
    intro O op hxO
    obtain ⟨j, B, N, hB, _, hxN, NB, BO⟩ := base x.val O op hxO
    filter_upwards [eventually_ge_atTop j] with k hj
    let i : I k := ⟨⟨j, Nat.lt_succ_of_le hj⟩, Sum.inl ⟨B, hB⟩⟩
    have old : i ∈ closedRowProfile (F k) x.val := NB hxN
    have new : i ∈ closedRowProfile (F k) (s x k) := (same x k).symm ▸ old
    exact BO new
  · intro x k n hn B hB
    let i : I k := ⟨⟨n, Nat.lt_succ_of_le hn⟩, Sum.inr ⟨B, hB⟩⟩
    exact Set.ext_iff.mp (same x k) i

end M1M3.IrregularitySamples

namespace M1M3.SequentialTamano

open Set Filter Topology

variable {X : Type} [t : TopologicalSpace X] {I J : Type*}

/-- Open neighbourhoods of the given point. -/
def OpenAt (p : X) := {O : Set X // IsOpen O ∧ p ∈ O}

/-- A closure-preserving family of open sets approaching the point inside each open set. -/
def TamanoAt (p : X) : Prop := ∃ U : OpenAt p → Set X,
  IndexedCP U ∧ ∀ O, IsOpen (U O) ∧ p ∈ closure (U O) ∧ U O ⊆ O.val

end M1M3.SequentialTamano

namespace M1M3.SingleClusterFattening

open Set Filter
open scoped Topology

variable {X : Type} [t : TopologicalSpace X] {Y : Type} [TopologicalSpace Y]
variable {I J : Type*}

/-- Keep all labels when their closed anchor sets vary by stage.
Adding those anchors back at each stage suffices for all partial unions. -/
theorem indexedCP_of_padded_layers (S : ClosedStratification t)
    (C : I → Set X) (P A : ℕ → I → Set X) (cc : ∀ i, IsClosed (C i))
    (cp : IndexedCP C) (anchor : ∀ n i, A n i ⊆ C i)
    (bound : ∀ n i, P n i ⊆ S.neigh n (C i))
    (row : ∀ n, IndexedCP fun i => A n i ∪ P n i)
    (rc : ∀ n i, IsClosed (A n i ∪ P n i)) :
    IndexedCP (fun i => C i ∪ ⋃ n, P n i) ∧
    ∀ i, IsClosed (C i ∪ ⋃ n, P n i) := by
  classical
  have subclosed (K : Set I) : IsClosed (⋃ i ∈ K, (C i ∪ ⋃ n, P n i)) := by
    let H := ⋃ i ∈ K, C i
    let R n := ⋃ i ∈ K, (A n i ∪ P n i)
    have hc : IsClosed H := by
      apply closure_eq_iff_isClosed.mp
      rw [show closure H = ⋃ i ∈ K, closure (C i) from cp K]
      simp only [(cc _).closure_eq, H]
    have hr n : IsClosed (R n) := by
      apply closure_eq_iff_isClosed.mp
      rw [show closure (R n) = ⋃ i ∈ K, closure (A n i ∪ P n i) from row n K]
      simp only [(rc n _).closure_eq, R]
    have incl {i : I} (hi : i ∈ K) : C i ⊆ H :=
      fun _ h => mem_iUnion₂.mpr ⟨i, hi, h⟩
    have capped n : R n ⊆ closure (S.neigh n H) := by
      intro x hx
      obtain ⟨i, hi, hit⟩ := mem_iUnion₂.mp hx
      apply subset_closure
      exact hit.elim (fun h => S.contains n H hc (incl hi (anchor n i h)))
        (fun h => S.mono n (C i) H (cc i) hc (incl hi) (bound n i h))
    have eq : (⋃ i ∈ K, (C i ∪ ⋃ n, P n i)) = H ∪ ⋃ n, R n := by
      ext x
      constructor
      · intro hx
        obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hx
        rcases hx with h | h
        · exact Or.inl (incl hi h)
        · obtain ⟨n, hn⟩ := mem_iUnion.mp h
          exact Or.inr (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨i, hi, Or.inr hn⟩⟩)
      · rintro (hx | hx)
        · obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hx
          exact mem_iUnion₂.mpr ⟨i, hi, Or.inl h⟩
        · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
          obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hn
          exact mem_iUnion₂.mpr ⟨i, hi, h.elim (fun z => Or.inl (anchor n i z))
            (fun z => Or.inr (mem_iUnion.mpr ⟨n, z⟩))⟩
    rw [eq]
    exact closed_of_stratified_closed_layers S H hc R hr capped
  have one (i : I) : IsClosed (C i ∪ ⋃ n, P n i) := by simpa using subclosed {i}
  refine ⟨fun K => ?_, one⟩
  rw [(subclosed K).closure_eq]
  simp only [(one _).closure_eq]

end M1M3.SingleClusterFattening

namespace M1M3.RelativeTamanoWindows

open Set Filter SequentialTamano
open scoped Topology

variable {X : Type} [t : TopologicalSpace X] {I J : Type*}

/-- The closures carry a single CP row. Only points of the specified layer
that belong to a member have to be adherent to that member's interior. -/
def PositiveAt (D : Set X) (p : X) : Prop :=
  ∃ H : OpenAt p → Set X, IndexedCP H ∧ ∀ O,
    IsClosed (H O) ∧ p ∈ H O ∧ H O ⊆ O.val ∧ D ∩ H O ⊆ closure (interior (H O))

/-- Using a smaller target before taking closures converts an actual Tamano
family into a regular-closed local network, and taking interiors converts it back. -/
theorem positiveAt_univ_iff [RegularSpace X] (p : X) :
    PositiveAt univ p ↔ TamanoAt p := by
  classical
  constructor
  · rintro ⟨H, cp, prop⟩
    have eq (O : OpenAt p) : closure (interior (H O)) = H O :=
      subset_antisymm (closure_minimal interior_subset (prop O).1)
        (fun _ h => (prop O).2.2.2 ⟨mem_univ _, h⟩)
    refine ⟨fun O => interior (H O), ?_, fun O =>
      ⟨isOpen_interior, (eq O).symm ▸ (prop O).2.1, interior_subset.trans (prop O).2.2.1⟩⟩
    apply (indexedCP_iff_certificate _).mpr
    intro x
    obtain ⟨V, op, xv, avoid⟩ := (indexedCP_iff_certificate _).mp cp x
    refine ⟨V, op, xv, fun O miss => (avoid O ?_).mono_right interior_subset⟩
    rw [(prop O).1.closure_eq]
    rw [eq O] at miss
    exact miss
  · rintro ⟨U, cp, props⟩
    choose V op pin small using fun O : OpenAt p =>
      (isCompact_singleton (x := p)).exists_isOpen_closure_subset
        (O.property.1.mem_nhdsSet.mpr (singleton_subset_iff.mpr O.property.2))
    let target (O : OpenAt p) : OpenAt p := ⟨V O, op O, pin O (mem_singleton p)⟩
    refine ⟨fun O => closure (U (target O)),
      indexedCP_closures _ (indexedCP_reindex U cp target), fun O =>
      ⟨isClosed_closure, (props _).2.1, (closure_mono (props _).2.2).trans (small O), ?_⟩⟩
    intro x hx
    exact closure_mono (interior_maximal subset_closure (props _).1) hx.2

/-- Fill the missing labels in an indexed subfamily by the empty set. -/
noncomputable def fillEmpty (A : Set I) (E : A → Set X) (i : I) : Set X := by
  classical
  exact if h : i ∈ A then E ⟨i, h⟩ else ∅

theorem indexedCP_fillEmpty (A : Set I) (E : A → Set X) (cp : IndexedCP E) :
    IndexedCP (fillEmpty A E) := by
  classical
  apply (indexedCP_iff_certificate _).mpr
  intro x
  obtain ⟨V, op, xv, avoid⟩ := (indexedCP_iff_certificate _).mp cp x
  refine ⟨V, op, xv, fun i miss => ?_⟩
  by_cases h : i ∈ A
  · simp only [fillEmpty, dite_eq_left h] at miss ⊢
    exact avoid ⟨i, h⟩ miss
  · simp [fillEmpty, h]

end M1M3.RelativeTamanoWindows

namespace M1M3.RelativeTamanoRows

open Set Filter SequentialTamano RelativeTamanoWindows
open scoped Topology

variable {X : Type} [t : TopologicalSpace X] {I J : Type*}

/-- Aggregate different closed rows in one locally finite family of windows. -/
theorem union_window_rows (W : J → Set X) (E : J → I → Set X) (lf : LocallyFinite W)
    (cp : ∀ j, IndexedCP (E j)) (cl : ∀ j i, IsClosed (E j i))
    (sub : ∀ j i, E j i ⊆ W j) :
    IndexedCP (fun i => ⋃ j, E j i) ∧ ∀ i, IsClosed (⋃ j, E j i) := by
  have closed i : IsClosed (⋃ j, E j i) :=
    (lf.subset (fun j => sub j i)).isClosed_iUnion (fun j => cl j i)
  refine ⟨fun A => ?_, closed⟩
  let F j := ⋃ i ∈ A, E j i
  have cF j : IsClosed (F j) := isClosed_subunion_of_indexedCP _ (cl j) (cp j) A
  have fW j : F j ⊆ W j := iUnion₂_subset fun i _ => sub j i
  have swap : (⋃ i ∈ A, ⋃ j, E j i) = ⋃ j, F j := by
    ext x
    simp only [F, mem_iUnion]
    tauto
  simp only [(closed _).closure_eq]
  rw [swap, ((lf.subset fW).isClosed_iUnion cF).closure_eq]

/-- Closed discrete points have locally finite open windows, indexed by their
own subtype without repetitions. -/
theorem sample_windows [T1Space X] (G : ClosedStratification t)
    (T : Set X) (cd : AmbientClosedDiscrete T) :
    ∃ W : T → Set X, LocallyFinite W ∧ ∀ s, IsOpen (W s) ∧ s.val ∈ W s := by
  let F (s : T) : Set X := {s.val}
  have lf : LocallyFinite F := by
    intro x
    let B := T \ {x}
    have cB : IsClosed B := cd B sdiff_subset
    refine ⟨Bᶜ, cB.isOpen_compl.mem_nhds (fun h => h.2 rfl), Set.Subsingleton.finite ?_⟩
    rintro a ⟨u, ua, ub⟩ b ⟨v, vb, vc⟩
    have eu : u = a.val := ua
    have ev : v = b.val := vb
    subst u v
    have ax : a.val = x := by
      by_contra h
      exact ub ⟨a.property, h⟩
    have bx : b.val = x := by
      by_contra h
      exact vc ⟨b.property, h⟩
    exact Subtype.ext (ax.trans bx.symm)
  have dis a b (ne : a ≠ b) : Disjoint (F a) (F b) :=
    disjoint_singleton.mpr (fun e => ne (Subtype.ext e))
  obtain ⟨W, fl, hw⟩ := stratification_expand_disjoint_closed G F
    (fun _ => isClosed_singleton) lf dis
  exact ⟨W, fl, fun s => ⟨(hw s).1, (hw s).2 (mem_singleton _)⟩⟩

/-- Approximate every marked trace of a whole indexed row with the same
countable sequence of ambient closed discrete sets. -/
theorem sample_closed_profiles [T1Space X] (G : ClosedStratification t)
    (A : Set X) (F : I → Set X) (cl : ∀ i, IsClosed (F i)) (cp : IndexedCP F) :
    ∃ T : ℕ → Set X, (∀ n, T n ⊆ A ∧ AmbientClosedDiscrete (T n)) ∧
      ∀ i, A ∩ F i ⊆ closure ((⋃ n, T n) ∩ F i) := by
  classical
  let R (_ : ℕ) := range F
  have rc n H (h : H ∈ R n) : IsClosed H := by obtain ⟨i, rfl⟩ := h; exact cl i
  obtain ⟨L, props, s, mem, lim, profile⟩ :=
    IrregularitySamples.simultaneous_profile_sequences G A R rc (fun _ => indexedCP_range F cp)
  let T (n : ℕ) := L n.unpair.1 n.unpair.2
  refine ⟨T, fun n => props _ _, fun i x hx => ?_⟩
  let a : A := ⟨x, hx.1⟩
  apply mem_closure_of_tendsto (lim a)
  apply Filter.Eventually.of_forall
  intro k
  obtain ⟨l, ml⟩ := mem a k
  refine ⟨mem_iUnion.mpr ⟨Nat.pair k l, ?_⟩,
    (profile a k 0 (Nat.zero_le k) (F i) (mem_range_self i)).2 hx.2⟩
  simpa only [T, Nat.unpair_pair] using ml

/-- Outside the old root all new layer contacts are regular. On the root we
also repair every point adherent to its marked positive trace. -/
theorem repair_in_open [T1Space X] (G : ClosedStratification t)
    (D A : Set X) (positive : ∀ a ∈ A, PositiveAt (insert a D) a)
    (F O : I → Set X) (cl : ∀ i, IsClosed (F i)) (cp : IndexedCP F)
    (op : ∀ i, IsOpen (O i)) (inside : ∀ i, A ∩ F i ⊆ O i) :
    ∃ L : I → Set X, IndexedCP L ∧ ∀ i, IsClosed (L i) ∧ F i ⊆ L i ∧ L i ⊆ F i ∪ O i ∧
      D ∩ (L i \ closure (interior (L i))) ⊆
        (F i \ closure (interior (F i))) \ closure (A ∩ F i) := by
  classical
  obtain ⟨T, td, approx⟩ := sample_closed_profiles G A F cl cp
  choose W lf hw using fun n => sample_windows G (T n) (td n).2
  choose H cpH hs using fun n (s : T n) => positive s.val ((td n).1 s.property)
  let B n (s : T n) := {i | s.val ∈ F i}
  let target n (s : T n) (i : B n s) : OpenAt s.val :=
    ⟨W n s ∩ (O i.val ∩ G.neigh n (F i.val)),
      (hw n s).1.inter ((op _).inter (G.open_neigh _ _ (cl _))),
      (hw n s).2, inside _ ⟨(td n).1 s.property, i.property⟩, G.contains _ _ (cl _) i.property⟩
  let E n (s : T n) := fillEmpty (B n s) (fun i => H n s (target n s i))
  have ec n (s : T n) i : IsClosed (E n s i) := by
    by_cases h : i ∈ B n s
    · simpa only [E, fillEmpty, dite_eq_left h] using (hs n s (target n s ⟨i, h⟩)).1
    · simp [E, fillEmpty, h]
  have ecp n (s : T n) : IndexedCP (E n s) :=
    indexedCP_fillEmpty _ _ (indexedCP_reindex _ (cpH n s) (target n s))
  have ef n (s : T n) i : E n s i ⊆ W n s ∩ (O i ∩ G.neigh n (F i)) := by
    by_cases h : i ∈ B n s
    · simpa only [E, fillEmpty, dite_eq_left h] using (hs n s (target n s ⟨i, h⟩)).2.2.1
    · simp [E, fillEmpty, h]
  have er n (s : T n) i : insert s.val D ∩ E n s i ⊆ closure (interior (E n s i)) := by
    by_cases h : i ∈ B n s
    · simpa only [E, fillEmpty, dite_eq_left h] using (hs n s (target n s ⟨i, h⟩)).2.2.2
    · simp [E, fillEmpty, h]
  let P n i := ⋃ s : T n, E n s i
  have pr n := union_window_rows (W n) (E n) (lf n) (ecp n) (ec n)
    (fun s i => (ef n s i).trans inter_subset_left)
  have pt n i : P n i ⊆ O i ∩ G.neigh n (F i) :=
    iUnion_subset (fun s => (ef n s i).trans inter_subset_right)
  let L i := F i ∪ ⋃ n, P n i
  have eL n (s : T n) i : E n s i ⊆ L i :=
    (subset_iUnion (fun a : T n => E n a i) s).trans
      ((subset_iUnion (P · i) n).trans subset_union_right)
  have rL n (s : T n) i : insert s.val D ∩ E n s i ⊆ closure (interior (L i)) :=
    (er n s i).trans (closure_mono (interior_mono (eL n s i)))
  obtain ⟨row, closed⟩ := SingleClusterFattening.indexedCP_of_padded_layers G F P
    (fun _ _ => ∅) cl cp (fun _ _ => empty_subset _)
    (fun n i => (pt n i).trans inter_subset_right)
    (by simpa only [empty_union] using (fun n => (pr n).1))
    (by simpa only [empty_union] using (fun n => (pr n).2))
  have mark i : (⋃ n, T n) ∩ F i ⊆ closure (interior (L i)) := by
    rintro x ⟨xt, xf⟩
    obtain ⟨n, xn⟩ := mem_iUnion.mp xt
    let s : T n := ⟨x, xn⟩
    have h : i ∈ B n s := xf
    have inE : x ∈ E n s i := by
      simpa only [E, fillEmpty, dite_eq_left h] using (hs n s (target n s ⟨i, h⟩)).2.1
    exact rL n s i ⟨Or.inl rfl, inE⟩
  refine ⟨L, row, fun i => ⟨closed i, subset_union_left,
    union_subset_union Subset.rfl (iUnion_subset fun n => (pt n i).trans inter_subset_left), ?_⟩⟩
  rintro x ⟨xd, xL, bad⟩
  have xf : x ∈ F i := by
    rcases xL with f | tail
    · exact f
    · obtain ⟨n, xn⟩ := mem_iUnion.mp tail
      obtain ⟨s, xs⟩ := mem_iUnion.mp xn
      exact (bad (rL n s i ⟨Or.inr xd, xs⟩)).elim
  have aL : A ∩ F i ⊆ closure (interior (L i)) :=
    (approx i).trans (closure_minimal (mark i) isClosed_closure)
  exact ⟨⟨xf, fun old => bad (closure_mono
    (interior_mono (show F i ⊆ L i from subset_union_left)) old)⟩,
    fun h => bad (closure_minimal aL isClosed_closure h)⟩

theorem repair_closed_row [T1Space X] (G : ClosedStratification t)
    (D A : Set X) (ad : A ⊆ D) (positive : ∀ a ∈ A, PositiveAt D a)
    (F O : I → Set X) (cl : ∀ i, IsClosed (F i)) (cp : IndexedCP F)
    (op : ∀ i, IsOpen (O i)) (inside : ∀ i, F i ⊆ O i) :
    ∃ L : I → Set X, IndexedCP L ∧ ∀ i, IsClosed (L i) ∧ F i ⊆ L i ∧ L i ⊆ O i ∧
      D ∩ (L i \ closure (interior (L i))) ⊆
        (F i \ closure (interior (F i))) \ closure (A ∩ F i) := by
  obtain ⟨L, c, h⟩ := repair_in_open G D A (fun a ha => by
    rw [insert_eq_of_mem (ad ha)]
    exact positive a ha) F O cl cp op (fun i => inter_subset_right.trans (inside i))
  exact ⟨L, c, fun i => ⟨(h i).1, (h i).2.1,
    (h i).2.2.1.trans (union_subset (inside i) Subset.rfl), (h i).2.2.2⟩⟩

end M1M3.RelativeTamanoRows

namespace M1M3.RelativeTamanoBase

open Set Filter SequentialTamano RelativeTamanoWindows RelativeTamanoRows
open scoped Topology

variable {X : Type} [t : TopologicalSpace X] {I : Type*}

/-- A full closed quasi-base with every boundary contact on D approximable
from the ambient interior of the same member. -/
def HasLayerQuasiBase (D : Set X) : Prop :=
  ∃ Q : ℕ → Set (Set X),
    (∀ n, IndexedCP (fun F : Q n => F.val)) ∧
    (∀ n F, F ∈ Q n → IsClosed F ∧ D ∩ F ⊆ closure (interior F)) ∧
    ∀ x O, IsOpen O → x ∈ O →
      ∃ n F, F ∈ Q n ∧ x ∈ interior F ∧ F ⊆ O

/-- Pointwise positive closed networks regular along D suffice for a single
global sigma-CP closed quasi-base regular along D. -/
theorem layerQuasiBase_of_positive [T1Space X] (G : ClosedStratification t)
    (D : Set X) (good : ∀ x ∈ D, PositiveAt D x) : HasLayerQuasiBase D := by
  classical
  obtain ⟨Q, cpQ, clQ, base⟩ := closedQuasiBase_of_closedStratification G
  let J n := {a : Q n × Set X // IsOpen a.2 ∧ a.1.val ⊆ a.2}
  let F n (i : J n) := i.val.1.val
  let O n (i : J n) := i.val.2
  choose L cp property using fun n => repair_closed_row G D D Subset.rfl good
    (F n) (O n) (fun i => clQ n _ i.val.1.property)
    (indexedCP_reindex _ (cpQ n) (fun i : J n => i.val.1))
    (fun i => i.property.1) (fun i => i.property.2)
  refine ⟨fun n => range (L n), fun n => indexedCP_range _ (cp n), ?_, ?_⟩
  · rintro n E ⟨i, rfl⟩
    refine ⟨(property n i).1, ?_⟩
    rintro x ⟨xd, xL⟩
    by_contra bad
    have hit := (property n i).2.2.2 ⟨xd, xL, bad⟩
    exact hit.2 (subset_closure ⟨xd, hit.1.1⟩)
  · intro x U op xu
    obtain ⟨n, P, N, pQ, no, xn, NP, PU⟩ := base x U op xu
    let i : J n := ⟨(⟨P, pQ⟩, U), op, PU⟩
    exact ⟨n, L n i, mem_range_self _, interior_maximal (NP.trans (property n i).2.1) no xn,
      (property n i).2.2.1⟩

/-- On the full layer, interiors of the regular-closed quasi-base form an
actual sigma-CP open base. -/
theorem sigmaCPBase_of_full_layer (layer : HasLayerQuasiBase (univ : Set X)) :
    HasSigmaCPBase (X := X) := by
  classical
  obtain ⟨Q, cp, props, base⟩ := layer
  let U n (e : Q n) := interior e.val
  have eq n (e : Q n) : closure (U n e) = e.val :=
    subset_antisymm (closure_minimal interior_subset (props n _ e.property).1)
      (fun _ h => (props n _ e.property).2 ⟨mem_univ _, h⟩)
  have cu n : IndexedCP (U n) := by
    apply (indexedCP_iff_certificate _).mpr
    intro x
    obtain ⟨V, op, xv, avoid⟩ := (indexedCP_iff_certificate _).mp (cp n) x
    refine ⟨V, op, xv, fun e miss => (avoid e ?_).mono_right interior_subset⟩
    rw [(props n _ e.property).1.closure_eq]
    rwa [eq n e] at miss
  refine ⟨fun n => range (U n), fun n => indexedCP_range _ (cu n), ?_, ?_⟩
  · rintro n E ⟨i, rfl⟩
    exact isOpen_interior
  · intro x O op xo
    obtain ⟨n, F, qF, xi, fo⟩ := base x O op xo
    let e : Q n := ⟨F, qF⟩
    exact ⟨n, U n e, mem_range_self _, xi, interior_subset.trans fo⟩

/-- Tamano's pointwise approach criterion implies the original M1 open-base
property. Neither first countability nor a character bound is assumed. -/
theorem sigmaCPBase_of_tamanoAt [T1Space X] (G : ClosedStratification t)
    (good : ∀ p : X, TamanoAt p) : HasSigmaCPBase (X := X) := by
  let : T4Space X := { toNormalSpace := StratifiablePunctureBands.normalSpace G }
  exact sigmaCPBase_of_full_layer (layerQuasiBase_of_positive G univ
    (fun p _ => (positiveAt_univ_iff p).mpr (good p)))

end M1M3.RelativeTamanoBase

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
