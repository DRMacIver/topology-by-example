/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CurveStage
public import TopologyByExample.OpenProblems.Resolved.StackSmall
import Mathlib.Tactic

/-!
# The curve

We identify the points of each thread and obtain a compact metrizable space. The points of threads
with a given origin form a closed zero-dimensional set. A point which does not come from a thread
has only one preimage. We show that each point has small neighbourhoods which cut only threads whose
origins belong to one stage, and that they cut off only one point of such a thread.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Curve

open ClosedUnions

variable {ι : Type} {M q : ℕ}

/-- Two points pass through one window with a given origin at the stage `n`. -/
def Thru (n : ℕ) (g : Org ι M q) (j j' : Option ι) (x y : Lim ι M q) : Prop :=
  ∃ e, org n e = g ∧ atom x n = tup e j ∧ atom y n = tup e j'

/-- Two points pass through one atom or one window at the stage `n`. -/
def Close (n : ℕ) (x y : Lim ι M q) : Prop :=
  atom x n = atom y n ∨ ∃ g j j', Thru n g j j' x y

variable {g g' : Org ι M q} {i i' j j' : Option ι} {x y z : Lim ι M q}

theorem Thru.anti {n k : ℕ} (hk : g.1 < k) (hkn : k ≤ n) (h : Thru n g j j' x y) :
    Thru k g j j' x y := by
  induction n, hkn using Nat.le_induction with
  | base => exact h
  | succ n hn ih =>
    obtain ⟨e, h1, h2, h3⟩ := h
    obtain ⟨e, m, rfl⟩ := exists_copy (e := e) (by rw [h1]; omega)
    exact ih ⟨e, h1, (atom_copy.1 h2).1, (atom_copy.1 h3).1⟩

theorem Thru.lt {n : ℕ} (h : Thru n g j j' x y) : g.1 < n := by
  obtain ⟨e, rfl, -⟩ := h
  exact org_lt e

theorem Thru.origin {n : ℕ} (h : Thru n g j j' x y) : atom x g.1 = atom y g.1 := by
  obtain ⟨e, h1, h2, h3⟩ := h.anti (Nat.lt_succ_self _) h.lt
  rcases wd_cases e with ⟨e, m, rfl⟩ | ⟨f, rfl⟩
  · have := org_lt e
    rw [← org_copy e m, h1] at this
    exact (lt_irrefl _ this).elim
  · exact (atom_fresh.1 h2).1.trans (atom_fresh.1 h3).1.symm

theorem Thru.apply_eq {n k : ℕ} (h : Thru n g j j' x y) (hk : g.1 < k) (hkn : k < n) :
    x k = y k := by
  obtain ⟨e, h1, h2, h3⟩ := h.anti (k := k + 1) (by omega) hkn
  obtain ⟨e, m, rfl⟩ := exists_copy (e := e) (by rw [h1]; omega)
  exact (atom_copy.1 h2).2.trans (atom_copy.1 h3).2.symm

theorem Thru.unique {n : ℕ} (h : Thru (n + 1) g j j' x y) (h' : Thru (n + 1) g' i i' x y)
    (hg : g.1 < n) (hg' : g'.1 < n) : g = g' ∧ j = i ∧ j' = i' := by
  obtain ⟨e, h1, h2, h3⟩ := h
  obtain ⟨e', h1', h2', h3'⟩ := h'
  obtain ⟨e, m, rfl⟩ := exists_copy (e := e) (by rwa [h1])
  obtain ⟨e', m', rfl⟩ := exists_copy (e := e') (by rwa [h1'])
  rw [atom_copy] at h2 h2' h3 h3'
  have h4 := diag_injective (h2.2.symm.trans h2'.2)
  cases h4
  exact ⟨h1.symm.trans h1', (wd_unique (n := n) rfl h2.1 h2'.1).2,
    (wd_unique (n := n) rfl h3.1 h3'.1).2⟩

theorem Rel.close (h : Rel g j j' x y) (n : ℕ) : Close n x y := by
  rcases lt_or_ge g.1 n with hn | hn
  · exact .inr ⟨g, j, j', h n hn⟩
  · exact .inl (atom_eq_iff.2 fun k hk ↦ h.apply_eq (hk.trans_le hn).ne)

theorem Close.anti {n k : ℕ} (hk : k ≤ n) (h : Close n x y) : Close k x y := by
  rcases h with h | ⟨g, j, j', h⟩
  · exact .inl (atom_eq_iff.2 fun i hi ↦ atom_eq_iff.1 h i (hi.trans_le hk))
  · rcases lt_or_ge g.1 k with hg | hg
    · exact .inr ⟨g, j, j', h.anti hg hk⟩
    · exact .inl (atom_eq_iff.2 fun i hi ↦ atom_eq_iff.1 h.origin i (hi.trans_le hg))

/-- Points which pass through one atom or window at each stage are equal or belong to one
thread. -/
theorem eq_or_rel (h : ∀ n, Close n x y) : x = y ∨ ∃ g j j', Rel g j j' x y := by
  by_cases hxy : x = y
  · exact .inl hxy
  obtain ⟨n, hn⟩ := Function.ne_iff.1 hxy
  have key : ∀ k > n, ∃ g j j', g.1 = n ∧ Thru k g j j' x y := by
    intro k hk
    rcases h k with h | ⟨g, j, j', h⟩
    · exact (hn (atom_eq_iff.1 h n hk)).elim
    · refine ⟨g, j, j', ?_, h⟩
      rcases lt_trichotomy g.1 n with hg | hg | hg
      · exact (hn (h.apply_eq hg hk)).elim
      · exact hg
      · exact (hn (atom_eq_iff.1 h.origin n hg)).elim
  obtain ⟨g, j, j', hg, h0⟩ := key (n + 1 + 1) (by omega)
  refine .inr ⟨g, j, j', fun k hk ↦ ?_⟩
  obtain ⟨g', i, i', hg', h1⟩ := key (max k (n + 1 + 1)) (by omega)
  obtain ⟨rfl, rfl, rfl⟩ := h0.unique (h1.anti (by omega) (le_max_right _ _)) (by omega) (by omega)
  exact h1.anti hk (le_max_left _ _)

theorem isClopen_close [Finite ι] (n : ℕ) :
    IsClopen {p : Lim ι M q × Lim ι M q | Close n p.1 p.2} := by
  let s : Set (At ι M q n × At ι M q n) := {a | a.1 = a.2 ∨
    ∃ (g : Org ι M q) (j j' : Option ι) (e : _), org n e = g ∧ a.1 = tup e j ∧ a.2 = tup e j'}
  have h : {p : Lim ι M q × Lim ι M q | Close n p.1 p.2} =
      ⋃ a ∈ s, {p | atom p.1 n ∈ ({a.1} : Set _)} ∩ {p | atom p.2 n ∈ ({a.2} : Set _)} := by
    ext p
    simp only [mem_iUnion, exists_prop]
    exact ⟨fun h ↦ ⟨(atom p.1 n, atom p.2 n), h, rfl, rfl⟩, by
      rintro ⟨⟨a, b⟩, h, h1, h2⟩
      obtain rfl : atom p.1 n = a := h1
      obtain rfl : atom p.2 n = b := h2
      exact h⟩
  rw [h]
  exact s.toFinite.isClopen_biUnion fun a _ ↦
    ((isClopen_atom {a.1}).preimage continuous_fst).inter
      ((isClopen_atom {a.2}).preimage continuous_snd)

theorem isClosed_close [Finite ι] (n : ℕ) :
    IsClosed {p : Lim ι M q × Lim ι M q | Close n p.1 p.2} := (isClopen_close n).1

variable (ι M q)

/-- The identification of the points of each thread. -/
def threads : Setoid (Lim ι M q) where
  r x y := x = y ∨ ∃ g j j', Rel g j j' x y
  iseqv := by
    refine ⟨fun x ↦ .inl rfl, ?_, ?_⟩
    · rintro x y (rfl | ⟨g, j, j', h⟩)
      · exact .inl rfl
      · exact .inr ⟨g, j', j, h.symm⟩
    · rintro x y z (rfl | ⟨g, j, j', h⟩) (rfl | ⟨g', i, i', h'⟩)
      · exact .inl rfl
      · exact .inr ⟨g', i, i', h'⟩
      · exact .inr ⟨g, j, j', h⟩
      · exact .inr ⟨g, j, i', h.trans h'⟩

/-- The curve. -/
def Crv : Type := Quotient (threads ι M q)

instance : TopologicalSpace (Crv ι M q) := inferInstanceAs (TopologicalSpace (Quotient _))

variable {ι M q}

/-- The projection to the curve. -/
def toCrv (x : Lim ι M q) : Crv ι M q := Quotient.mk (threads ι M q) x

theorem continuous_toCrv : Continuous (toCrv (ι := ι) (M := M) (q := q)) := continuous_quotient_mk'

theorem surjective_toCrv : Function.Surjective (toCrv (ι := ι) (M := M) (q := q)) :=
  Quotient.mk_surjective

theorem toCrv_eq : toCrv x = toCrv y ↔ x = y ∨ ∃ g j j', Rel g j j' x y := Quotient.eq

theorem toCrv_eq_iff_close : toCrv x = toCrv y ↔ ∀ n, Close n x y := by
  rw [toCrv_eq]
  refine ⟨?_, eq_or_rel⟩
  rintro (rfl | ⟨g, j, j', h⟩) n
  · exact .inl rfl
  · exact h.close n

section Finite

variable [Finite ι]

instance : CompactSpace (Crv ι M q) := inferInstanceAs (CompactSpace (Quotient _))

instance : T2Space (Crv ι M q) := by
  refine t2Space_quotient (threads ι M q) ?_
  have h : {p : Lim ι M q × Lim ι M q | threads ι M q p.1 p.2} =
      ⋂ n, {p | Close n p.1 p.2} := by
    ext p
    rw [mem_iInter]
    exact Quotient.eq.symm.trans toCrv_eq_iff_close
  rw [h]
  exact isClosed_iInter isClosed_close

end Finite

/-- The exceptional sets. -/
def omg (g : Org ι M q) : Set (Crv ι M q) := toCrv '' Pt g none

theorem mem_omg : toCrv x ∈ omg g ↔ ∃ j, x ∈ Pt g j := by
  constructor
  · rintro ⟨y, hy, h⟩
    rcases toCrv_eq.1 h with rfl | ⟨g', j, j', h⟩
    · exact ⟨_, hy⟩
    · obtain ⟨rfl, rfl⟩ := pt_unique hy h.left
      exact ⟨_, h.right⟩
  · rintro ⟨j, hj⟩
    obtain ⟨y, hy⟩ := pt_exists_rel hj none
    exact ⟨y, hy.right, toCrv_eq.2 (.inr ⟨g, _, _, hy.symm⟩)⟩

/-- The sectors. -/
def sct (g : Org ι M q) (j : Option ι) : Set (Lim ι M q) :=
  {z | atom z g.1 = g.2.1 ∧ z g.1 = pair (g.2.2 none) (g.2.2 j)}

theorem isClopen_sct (g : Org ι M q) (j : Option ι) : IsClopen (sct g j) :=
  (isClopen_atom {g.2.1}).inter
    ((isClopen_discrete {pair (g.2.2 none) (g.2.2 j)}).preimage (continuous_apply g.1))

theorem sct_unique (h : x ∈ sct g j) (h' : x ∈ sct g j') : j = j' :=
  g.2.2.injective (pair_right (h.2.symm.trans h'.2))

theorem pt_subset_sct : Pt g j ⊆ sct g j := fun _ h ↦ pt_origin h

theorem pt_of_sct (h : toCrv x ∈ omg g) (hx : x ∈ sct g j) : x ∈ Pt g j := by
  obtain ⟨i, hi⟩ := mem_omg.1 h
  rwa [sct_unique hx (pt_subset_sct hi)]

theorem eq_of_sct (h : toCrv x = toCrv y) (hg : toCrv x ∈ omg g) (hx : x ∈ sct g j)
    (hy : y ∈ sct g j) : x = y := by
  rcases toCrv_eq.1 h with rfl | ⟨g', i, i', h1⟩
  · rfl
  · obtain ⟨rfl, rfl⟩ := pt_unique (pt_of_sct hg hx) h1.left
    obtain ⟨-, rfl⟩ := pt_unique (pt_of_sct (h ▸ hg) hy) h1.right
    exact h1.eq

theorem disjoint_omg (h : g ≠ g') : Disjoint (omg g) (omg g') := by
  refine disjoint_left.2 fun p hp hp' ↦ ?_
  obtain ⟨x, rfl⟩ := surjective_toCrv p
  obtain ⟨j, hj⟩ := mem_omg.1 hp
  obtain ⟨j', hj'⟩ := mem_omg.1 hp'
  exact h (pt_unique hj hj').1

section Finite

variable [Finite ι]

theorem isClosed_omg (g : Org ι M q) : IsClosed (omg g) :=
  ((isClosed_pt g none).isCompact.image continuous_toCrv).isClosed

theorem cut_omg (g : Org ι M q) : Cut 1 (omg g) := by
  have h1 := (isClosed_pt g none)
  have : CompactSpace (Pt g none) := isCompact_iff_compactSpace.1 h1.isCompact
  have h2 : IsClosedEmbedding fun x : Pt g none ↦ toCrv x.val :=
    (continuous_toCrv.comp continuous_subtypeVal).isClosedEmbedding fun x y h ↦ Subtype.ext
      (eq_of_sct (g := g) h (mem_omg.2 ⟨_, x.property⟩) (pt_subset_sct x.property)
        (pt_subset_sct y.property))
  have h3 := Splits.cut_image h2 (Splits.cut_one_of_totallyDisconnected isClosed_univ)
  rwa [image_univ, show range (fun x : Pt g none ↦ toCrv x.val) = omg g from
    image_eq_range _ _ |>.symm] at h3

/-- Small neighbourhoods. -/
theorem exists_near [Nonempty ι] (p : Crv ι M q) {O : Set (Crv ι M q)} (hO : IsOpen O)
    (hp : p ∈ O) : ∃ (U : Set (Lim ι M q)) (Φ : Finset (Org ι M q)) (l : Org ι M q → ι),
      IsClopen U ∧ toCrv ⁻¹' {p} ⊆ U ∧ MapsTo toCrv U O ∧ ∀ z ∈ U, ∀ z' ∉ U, toCrv z = toCrv z' →
        ∃ e ∈ Φ, toCrv z ∈ omg e ∧ z ∈ sct e (some (l e)) := by
  classical
  obtain ⟨z, rfl⟩ := surjective_toCrv p
  obtain ⟨n, hn⟩ : ∃ n, ∀ y, Close n z y → toCrv y ∈ O := by
    by_contra! hc
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ {y | Close n z y ∧ toCrv y ∉ O}) (fun n y hy ↦ ⟨hy.1.anti n.le_succ, hy.2⟩) hc
      (((isClosed_close 0).preimage (f := fun y ↦ (z, y)) (by fun_prop)).inter
        (hO.isClosed_compl.preimage continuous_toCrv)).isCompact
      fun n ↦ ((isClosed_close n).preimage (f := fun y ↦ (z, y)) (by fun_prop)).inter
        (hO.isClosed_compl.preimage continuous_toCrv)
    rw [mem_iInter] at hy
    exact (hy 0).2 (toCrv_eq_iff_close.2 (fun n ↦ (hy n).1) ▸ hp)
  obtain ⟨n, hn, hng⟩ : ∃ n, (∀ y, Close n z y → toCrv y ∈ O) ∧
      ∀ g j, z ∈ Pt g j → g.1 < n := by
    by_cases h : ∃ g j, z ∈ Pt g j
    · obtain ⟨g, j, h⟩ := h
      refine ⟨max n (g.1 + 1), fun y hy ↦ hn y (hy.anti (le_max_left _ _)), fun g' j' h' ↦ ?_⟩
      rw [← (pt_unique h h').1]
      omega
    · push Not at h
      exact ⟨n, hn, fun g j h' ↦ (h g j h').elim⟩
  obtain ⟨B, v, hzB, hzv, hB1, hB2⟩ : ∃ (B : Set (At ι M q n)) (v : Lb ι M q n), atom z n ∈ B ∧
      Has (z n) v ∧ (∀ y, atom y n ∈ B → Close n z y) ∧
      ∀ e m, v = .inl (e, m) → ∀ j j', tup e j ∈ B → tup e j' ∈ B := by
    obtain ⟨v, hv⟩ := exists_has (z n)
    by_cases h : ∃ e m j, v = .inl (e, m) ∧ atom z n = tup e j
    · obtain ⟨e, m, j, rfl, h⟩ := h
      refine ⟨range (tup e), _, ⟨j, h.symm⟩, hv, ?_, ?_⟩
      · rintro y ⟨j', hj'⟩
        exact .inr ⟨_, j, j', e, rfl, h, hj'.symm⟩
      · intro e' m' h' _ j' _
        cases h'
        exact ⟨j', rfl⟩
    · refine ⟨{atom z n}, v, rfl, hv, fun y hy ↦ .inl hy.symm, fun e m he j _ hj ↦ ?_⟩
      exact (h ⟨e, m, j, he, hj.symm⟩).elim
  let U : Set (Lim ι M q) := {y | atom y n ∈ B} ∩ {y | Has (y n) v}
  have hU : IsClopen U :=
    (isClopen_atom B).inter ((isClopen_discrete {c | Has c v}).preimage (continuous_apply n))
  have key {g : Org ι M q} {j j' : Option ι} {y y' : Lim ι M q} (hy : y ∈ U) (hy' : y' ∉ U)
      (h : Rel g j j' y y') : g.1 = n := by
    rcases lt_trichotomy g.1 n with hg | hg | hg
    · refine (hy' ?_).elim
      obtain ⟨e, h1, h2, h3⟩ := h (n + 1) (by omega)
      obtain ⟨e, m, rfl⟩ := exists_copy (e := e) (by rwa [h1])
      rw [atom_copy] at h2 h3
      have h4 : v = .inl (e, m) := has_diag.1 (h2.2 ▸ hy.2)
      refine ⟨?_, ?_⟩
      · change atom y' n ∈ B
        rw [h3.1]
        refine hB2 e m h4 j j' ?_
        rw [← h2.1]
        exact hy.1
      · change Has (y' n) v
        rw [h3.2]
        exact has_diag.2 h4
    · exact hg
    · refine (hy' ⟨?_, ?_⟩).elim
      · change atom y' n ∈ B
        rw [← atom_eq_iff.2 fun k hk ↦ h.apply_eq (hk.trans hg).ne]
        exact hy.1
      · change Has (y' n) v
        rw [← h.apply_eq hg.ne]
        exact hy.2
  have key' {g : Org ι M q} {j j' : Option ι} {y y' : Lim ι M q} (hy : y ∈ U) (hy' : y' ∉ U)
      (h : Rel g j j' y y') : ∃ c, j = some c ∧ ∀ (hg : g.1 = n), hg ▸ g.2.2 (some c) = v := by
    obtain rfl := key hy hy' h
    have h1 : Has (pair (g.2.2 none) (g.2.2 j)) v := (pt_origin h.left).2 ▸ hy.2
    have h2 : ¬Has (pair (g.2.2 none) (g.2.2 j')) v := fun h2 ↦ hy' ⟨by
      change atom y' g.1 ∈ B
      rw [(pt_origin h.right).1, ← (pt_origin h.left).1]
      exact hy.1, by
      change Has (y' g.1) v
      rwa [(pt_origin h.right).2]⟩
    rw [has_pair] at h1 h2
    push Not at h2
    have h3 := h1.resolve_left h2.1
    cases j with
    | none => exact (h2.1 h3).elim
    | some c => exact ⟨c, rfl, fun _ ↦ h3.symm⟩
  let l (g : Org ι M q) : ι := Classical.epsilon fun c ↦ ∀ (hg : g.1 = n), hg ▸ g.2.2 (some c) = v
  have hfin : {g : Org ι M q | g.1 = n}.Finite := by
    refine (finite_range (Sigma.mk (β := fun n ↦ At ι M q n × (Option ι ↪ Lb ι M q n)) n)).subset ?_
    rintro ⟨n, f⟩ rfl
    exact ⟨f, rfl⟩
  refine ⟨U, hfin.toFinset, l, hU, ?_, fun y hy ↦ hn y (hB1 y hy.1), ?_⟩
  · intro y hy
    by_contra hyU
    rcases toCrv_eq.1 (show toCrv z = toCrv y from hy.symm) with rfl | ⟨g, j, j', h⟩
    · exact hyU ⟨hzB, hzv⟩
    · exact (hng g j h.left).ne (key ⟨hzB, hzv⟩ hyU h)
  · intro y hy y' hy' h
    rcases toCrv_eq.1 h with rfl | ⟨g, j, j', h⟩
    · exact (hy' hy).elim
    obtain ⟨c, rfl, hc⟩ := key' hy hy' h
    have hl : ∀ (hg : g.1 = n), hg ▸ g.2.2 (some (l g)) = v := Classical.epsilon_spec
      (p := fun c ↦ ∀ (hg : g.1 = n), hg ▸ g.2.2 (some c) = v) ⟨c, hc⟩
    refine ⟨g, hfin.mem_toFinset.2 (key hy hy' h), mem_omg.2 ⟨_, h.left⟩, ?_⟩
    have h2 : l g = c := by
      obtain rfl := key hy hy' h
      exact Option.some_injective _ (g.2.2.injective ((hl rfl).trans (hc rfl).symm))
    rw [h2]
    exact pt_subset_sct h.left

end Finite

end TopologyByExample.OpenProblems.Resolved.Curve
