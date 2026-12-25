/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Data.Sym.Sym2
import Mathlib.Topology.Constructions
import Mathlib.Tactic

/-!
# Atoms, windows and threads

We define recursively finite sets of atoms and of windows. A window is a tuple of atoms. The atoms
of the next stage below an atom are the unordered pairs of elements of a finite set of labels. Each
window has several copies in the next stage, and there are fresh windows, consisting of atoms with
a common label below one atom. A point of the inverse limit of the atoms is given by its sequence of
unordered pairs. Threads are sequences of windows, starting with a fresh window, each window being a
copy of the previous one. A thread determines a finite set of points of the inverse limit, and we
identify the points of each such set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Curve

/-- A stage of the construction. -/
structure Stage (ι : Type) where
  /-- The atoms. -/
  A : Type
  /-- The windows. -/
  E : Type
  /-- The atoms of a window. -/
  t : E → Option ι → A

variable {ι : Type} {M q : ℕ}

/-- The labels. -/
abbrev Stage.P (S : Stage ι) (M q : ℕ) : Type := (S.E × Fin M) ⊕ Fin q

/-- The next stage. -/
def Stage.next (S : Stage ι) (M q : ℕ) : Stage ι where
  A := S.A × Sym2 (S.P M q)
  E := (S.E × Fin M) ⊕ (S.A × (Option ι ↪ S.P M q))
  t := Sum.elim (fun e j ↦ (S.t e.1 j, s(.inl e, .inl e))) fun f j ↦ (f.1, s(f.2 none, f.2 j))

variable (ι M q)

/-- The stages. -/
def stage : ℕ → Stage ι
  | 0 => ⟨Unit, Empty, fun e ↦ e.elim⟩
  | n + 1 => (stage n).next M q

/-- The atoms of the stage `n`. -/
abbrev At (n : ℕ) : Type := (stage ι M q n).A

/-- The windows of the stage `n`. -/
abbrev Wd (n : ℕ) : Type := (stage ι M q n).E

/-- The labels of the stage `n`. -/
abbrev Lb (n : ℕ) : Type := (stage ι M q n).P M q

/-- The coordinates. -/
def Cell (n : ℕ) : Type := Sym2 (Lb ι M q n)

/-- The coordinates carry the discrete topology. -/
instance (n : ℕ) : TopologicalSpace (Cell ι M q n) := ⊥

instance (n : ℕ) : DiscreteTopology (Cell ι M q n) := ⟨rfl⟩

/-- The origins of the threads: the fresh windows. -/
abbrev Org : Type := Σ n, At ι M q n × (Option ι ↪ Lb ι M q n)

/-- The inverse limit of the atoms. -/
abbrev Lim : Type := ∀ n, Cell ι M q n

theorem finite_stage [Finite ι] : ∀ n, Finite (At ι M q n) ∧ Finite (Wd ι M q n)
  | 0 => ⟨inferInstanceAs (Finite Unit), inferInstanceAs (Finite Empty)⟩
  | n + 1 => by
    obtain ⟨h1, h2⟩ := finite_stage n
    have : Finite (Sym2 (Lb ι M q n)) := Quot.finite _
    exact ⟨inferInstanceAs (Finite (At ι M q n × Sym2 (Lb ι M q n))),
      inferInstanceAs (Finite ((Wd ι M q n × Fin M) ⊕ (At ι M q n × (Option ι ↪ Lb ι M q n))))⟩

instance [Finite ι] (n : ℕ) : Finite (At ι M q n) := (finite_stage ι M q n).1

instance [Finite ι] (n : ℕ) : Finite (Wd ι M q n) := (finite_stage ι M q n).2

instance [Finite ι] (n : ℕ) : Finite (Cell ι M q n) := Quot.finite _

variable {ι M q}

/-- The atoms of a window. -/
abbrev tup {n : ℕ} (e : Wd ι M q n) (j : Option ι) : At ι M q n := (stage ι M q n).t e j

/-- The copies of a window. -/
def copy {n : ℕ} (e : Wd ι M q n) (m : Fin M) : Wd ι M q (n + 1) := Sum.inl (e, m)

/-- The fresh windows. -/
def fresh {n : ℕ} (f : At ι M q n × (Option ι ↪ Lb ι M q n)) : Wd ι M q (n + 1) := Sum.inr f

/-- The coordinate of a copy of a window. -/
def diag {n : ℕ} (u : Lb ι M q n) : Cell ι M q n := s(u, u)

/-- The coordinates of a fresh window. -/
def pair {n : ℕ} (u v : Lb ι M q n) : Cell ι M q n := s(u, v)

/-- The labels in a coordinate. -/
def Has {n : ℕ} (c : Cell ι M q n) (u : Lb ι M q n) : Prop := u ∈ (show Sym2 (Lb ι M q n) from c)

theorem has_pair {n : ℕ} {u v w : Lb ι M q n} : Has (pair v w) u ↔ u = v ∨ u = w := Sym2.mem_iff

theorem has_diag {n : ℕ} {u v : Lb ι M q n} : Has (diag v) u ↔ u = v := by
  rw [diag, ← pair, has_pair, or_self]

theorem exists_has {n : ℕ} (c : Cell ι M q n) : ∃ u, Has c u := by
  induction c using Sym2.inductionOn with
  | hf u v => exact ⟨u, Sym2.mem_mk_left u v⟩

theorem diag_injective {n : ℕ} : Function.Injective (diag (ι := ι) (M := M) (q := q) (n := n)) :=
  fun _ _ h ↦ has_diag.1 (h ▸ has_diag.2 rfl)

theorem pair_right {n : ℕ} {u v w : Lb ι M q n} (h : pair u v = pair u w) : v = w :=
  Sym2.congr_right.1 h

theorem wd_cases {n : ℕ} (e : Wd ι M q (n + 1)) :
    (∃ e' m, e = copy e' m) ∨ ∃ f, e = fresh f := by
  rcases e with ⟨e', m⟩ | f
  · exact .inl ⟨e', m, rfl⟩
  · exact .inr ⟨f, rfl⟩

/-- The atom of a point of the limit at a given stage. -/
def atom (z : Lim ι M q) : ∀ n, At ι M q n
  | 0 => ()
  | n + 1 => (atom z n, z n)

theorem atom_succ {z z' : Lim ι M q} {n : ℕ} :
    atom z (n + 1) = atom z' (n + 1) ↔ atom z n = atom z' n ∧ z n = z' n :=
  Prod.ext_iff

theorem atom_copy {z : Lim ι M q} {n : ℕ} {e : Wd ι M q n} {m : Fin M} {j : Option ι} :
    atom z (n + 1) = tup (copy e m) j ↔ atom z n = tup e j ∧ z n = diag (.inl (e, m)) :=
  Prod.ext_iff

theorem atom_fresh {z : Lim ι M q} {n : ℕ} {f : At ι M q n × (Option ι ↪ Lb ι M q n)}
    {j : Option ι} :
    atom z (n + 1) = tup (fresh f) j ↔ atom z n = f.1 ∧ z n = pair (f.2 none) (f.2 j) :=
  Prod.ext_iff

theorem atom_eq_iff {z z' : Lim ι M q} : ∀ {n : ℕ}, atom z n = atom z' n ↔ ∀ i < n, z i = z' i
  | 0 => ⟨fun _ _ h ↦ (Nat.not_lt_zero _ h).elim, fun _ ↦ rfl⟩
  | n + 1 => by
    rw [atom_succ, atom_eq_iff]
    constructor
    · rintro ⟨h, h'⟩ i hi
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
      exacts [h i hi, h']
    · exact fun h ↦ ⟨fun i hi ↦ h i (hi.trans n.lt_succ_self), h n n.lt_succ_self⟩

theorem surjective_atom (d : Lim ι M q) : ∀ n (a : At ι M q n),
    ∃ z : Lim ι M q, atom z n = a ∧ ∀ i ≥ n, z i = d i
  | 0, _ => ⟨d, rfl, fun _ _ ↦ rfl⟩
  | n + 1, (a, c) => by
    obtain ⟨z, rfl, hz⟩ := surjective_atom d n a
    let c' : Cell ι M q n := c
    refine ⟨Function.update z n c', Prod.ext ?_ (Function.update_self _ _ _), fun i hi ↦ ?_⟩
    · exact atom_eq_iff.2 fun i hi ↦ Function.update_of_ne hi.ne _ _
    · have h1 : i ≠ n := by have : i ≥ n + 1 := hi; omega
      rw [Function.update_of_ne h1]
      exact hz i (n.le_succ.trans hi)

theorem isClopen_atom {n : ℕ} (s : Set (At ι M q n)) : IsClopen {z : Lim ι M q | atom z n ∈ s} := by
  have h : ∀ s : Set (At ι M q n), IsOpen {z : Lim ι M q | atom z n ∈ s} := by
    refine fun s ↦ isOpen_iff_mem_nhds.2 fun z hz ↦ ?_
    have h1 : ∀ᶠ z' : Lim ι M q in 𝓝 z, ∀ i < n, z' i = z i := by
      refine (Filter.eventually_all_finite (finite_lt_nat n)).2 fun i _ ↦ ?_
      exact (continuous_apply i).continuousAt.preimage_mem_nhds
        ((isOpen_discrete {z i}).mem_nhds rfl)
    filter_upwards [h1] with z' h1
    exact (atom_eq_iff.2 h1).symm ▸ hz
  exact ⟨⟨h sᶜ⟩, h s⟩

/-- The origin of a window. -/
def org : ∀ n, Wd ι M q n → Org ι M q
  | 0, e => Empty.elim e
  | _ + 1, .inl e => org _ e.1
  | n + 1, .inr f => ⟨n, f⟩

theorem org_copy {n : ℕ} (e : Wd ι M q n) (m : Fin M) : org _ (copy e m) = org _ e := rfl

theorem org_fresh {n : ℕ} (f : At ι M q n × (Option ι ↪ Lb ι M q n)) :
    org _ (fresh f) = ⟨n, f⟩ := rfl

theorem org_lt : ∀ {n : ℕ} (e : Wd ι M q n), (org n e).1 < n
  | 0, e => Empty.elim e
  | n + 1, e => by
    rcases wd_cases e with ⟨e', m, rfl⟩ | ⟨f, rfl⟩
    · exact (org_lt e').trans n.lt_succ_self
    · exact n.lt_succ_self

theorem exists_copy {n : ℕ} {e : Wd ι M q (n + 1)} (h : (org _ e).1 < n) :
    ∃ e' m, e = copy e' m := by
  rcases wd_cases e with h' | ⟨f, rfl⟩
  · exact h'
  · exact (lt_irrefl _ h).elim

/-- A window and the place in it are determined by a point and the origin. -/
theorem wd_unique {z : Lim ι M q} : ∀ {n : ℕ} {e e' : Wd ι M q n} {j j' : Option ι},
    org n e = org n e' → atom z n = tup e j → atom z n = tup e' j' → e = e' ∧ j = j'
  | 0, e, _, _, _ => Empty.elim e
  | n + 1, e, e', j, j' => by
    rcases wd_cases e with ⟨e, m, rfl⟩ | ⟨f, rfl⟩ <;>
    rcases wd_cases e' with ⟨e', m', rfl⟩ | ⟨f', rfl⟩ <;> intro h h1 h2
    · rw [atom_copy] at h1 h2
      have h3 := diag_injective (h1.2.symm.trans h2.2)
      cases h3
      exact ⟨rfl, (wd_unique (n := n) rfl h1.1 h2.1).2⟩
    · have := org_lt e
      rw [← org_copy e m, h, org_fresh] at this
      exact (lt_irrefl _ this).elim
    · have := org_lt e'
      rw [← org_copy e' m', ← h, org_fresh] at this
      exact (lt_irrefl _ this).elim
    · obtain rfl : f = f' := eq_of_heq (Sigma.mk.inj h).2
      rw [atom_fresh] at h1 h2
      exact ⟨rfl, f.2.injective (pair_right (h1.2.symm.trans h2.2))⟩

/-- The points with number `j` of the threads with a given origin. -/
def Pt (g : Org ι M q) (j : Option ι) : Set (Lim ι M q) :=
  {z | ∀ k > g.1, ∃ e, org k e = g ∧ atom z k = tup e j}

/-- Two points belong to one thread. -/
def Rel (g : Org ι M q) (j j' : Option ι) (z z' : Lim ι M q) : Prop :=
  ∀ k > g.1, ∃ e, org k e = g ∧ atom z k = tup e j ∧ atom z' k = tup e j'

variable {g g' : Org ι M q} {i i' j j' : Option ι} {x y z : Lim ι M q}

theorem Rel.symm (h : Rel g j j' x y) : Rel g j' j y x := fun k hk ↦ by
  obtain ⟨e, h1, h2, h3⟩ := h k hk
  exact ⟨e, h1, h3, h2⟩

theorem Rel.left (h : Rel g j j' x y) : x ∈ Pt g j := fun k hk ↦ by
  obtain ⟨e, h1, h2, h3⟩ := h k hk
  exact ⟨e, h1, h2⟩

theorem Rel.right (h : Rel g j j' x y) : y ∈ Pt g j' := h.symm.left

theorem pt_unique (h : x ∈ Pt g j) (h' : x ∈ Pt g' j') : g = g' ∧ j = j' := by
  obtain ⟨e, h1, h2⟩ := h (max g.1 g'.1 + 1 + 1) (by omega)
  obtain ⟨e', h1', h2'⟩ := h' (max g.1 g'.1 + 1 + 1) (by omega)
  obtain ⟨e, m, rfl⟩ := exists_copy (e := e) (by rw [h1]; omega)
  obtain ⟨e', m', rfl⟩ := exists_copy (e := e') (by rw [h1']; omega)
  rw [atom_copy] at h2 h2'
  have h3 := diag_injective (h2.2.symm.trans h2'.2)
  cases h3
  exact ⟨h1.symm.trans h1', (wd_unique rfl h2.1 h2'.1).2⟩

theorem Rel.trans (h : Rel g j j' x y) (h' : Rel g' i i' y z) : Rel g j i' x z := by
  obtain ⟨rfl, rfl⟩ := pt_unique h.right h'.left
  intro k hk
  obtain ⟨e, h1, h2, h3⟩ := h k hk
  obtain ⟨e', h1', h2', h3'⟩ := h' k hk
  obtain ⟨rfl, -⟩ := wd_unique (h1.trans h1'.symm) h3 h2'
  exact ⟨e, h1, h2, h3'⟩

theorem Rel.refl (h : x ∈ Pt g j) : Rel g j j x x := fun k hk ↦ by
  obtain ⟨e, h1, h2⟩ := h k hk
  exact ⟨e, h1, h2, h2⟩

/-- The first window of a thread. -/
theorem pt_origin (h : x ∈ Pt g j) :
    atom x g.1 = g.2.1 ∧ x g.1 = pair (g.2.2 none) (g.2.2 j) := by
  obtain ⟨e, h1, h2⟩ := h (g.1 + 1) (Nat.lt_succ_self _)
  rcases wd_cases e with ⟨e, m, rfl⟩ | ⟨f, rfl⟩
  · have := org_lt e
    rw [← org_copy e m, h1] at this
    exact (lt_irrefl _ this).elim
  · obtain ⟨n, g⟩ := g
    change (⟨n, f⟩ : Org ι M q) = ⟨n, g⟩ at h1
    cases h1
    exact atom_fresh.1 h2

/-- Related points have the same coordinates, except for one. -/
theorem Rel.apply_eq (h : Rel g j j' x y) {k : ℕ} (hk : k ≠ g.1) : x k = y k := by
  rcases hk.lt_or_gt with hk | hk
  · exact atom_eq_iff.1 ((pt_origin h.left).1.trans (pt_origin h.right).1.symm) k hk
  · obtain ⟨e, h1, h2, h3⟩ := h (k + 1) (by omega)
    obtain ⟨e, m, rfl⟩ := exists_copy (e := e) (by rw [h1]; omega)
    exact (atom_copy.1 h2).2.trans (atom_copy.1 h3).2.symm

theorem Rel.eq (h : Rel g j j x y) : x = y := by
  funext k
  by_cases hk : k = g.1
  · subst hk
    exact (pt_origin h.left).2.trans (pt_origin h.right).2.symm
  · exact h.apply_eq hk

theorem atom_update : ∀ {n : ℕ} {e : Wd ι M q n} (j' : Option ι), atom x n = tup e j →
    atom (Function.update x (org n e).1
      (pair ((org n e).2.2 none) ((org n e).2.2 j'))) n = tup e j'
  | 0, e, _, _ => Empty.elim e
  | n + 1, e, j', h => by
    rcases wd_cases e with ⟨e, m, rfl⟩ | ⟨f, rfl⟩
    · rw [atom_copy] at h ⊢
      refine ⟨atom_update j' h.1, ?_⟩
      rw [Function.update_of_ne]
      · exact h.2
      · exact (org_lt e).ne'
    · rw [atom_fresh] at h ⊢
      refine ⟨(atom_eq_iff.2 fun i hi ↦ ?_).trans h.1, Function.update_self _ _ _⟩
      exact Function.update_of_ne hi.ne _ _

/-- Each thread has a point with each number. -/
theorem pt_exists_rel (h : x ∈ Pt g j) (j' : Option ι) : ∃ y, Rel g j j' x y := by
  refine ⟨Function.update x g.1 (pair (g.2.2 none) (g.2.2 j')), fun k hk ↦ ?_⟩
  obtain ⟨e, h1, h2⟩ := h k hk
  subst h1
  exact ⟨e, rfl, h2, atom_update j' h2⟩

theorem isClosed_pt (g : Org ι M q) (j : Option ι) : IsClosed (Pt g j) := by
  have h : Pt g j = ⋂ k, ⋂ (_ : k > g.1),
      {z | atom z k ∈ {a | ∃ e, org k e = g ∧ a = tup e j}} := by
    ext z
    simp [Pt]
  rw [h]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ (isClopen_atom _).1

/-- Each window belongs to a thread. -/
theorem exists_thread [Finite ι] (hM : 0 < M) (hq : 0 < q) {n : ℕ} (e : Wd ι M q n) :
    ∃ z ∈ Pt (org n e) none, atom z n = tup e none := by
  let T (i : ℕ) : Set (Lim ι M q) := {z | atom z n = tup e none} ∩
    {z | atom z (n + i) ∈ {a | ∃ e', org _ e' = org n e ∧ a = tup e' none}}
  have hsucc {k : ℕ} {z : Lim ι M q} (hk : (org n e).1 < k)
      (h : ∃ e', org (k + 1) e' = org n e ∧ atom z (k + 1) = tup e' none) :
      ∃ e', org k e' = org n e ∧ atom z k = tup e' none := by
    obtain ⟨e', h1, h2⟩ := h
    obtain ⟨e', m, rfl⟩ := exists_copy (e := e') (by rwa [h1])
    exact ⟨e', h1, (atom_copy.1 h2).1⟩
  have hT (i) : IsClosed (T i) :=
    (isClopen_atom (n := n) {tup e none}).1.inter (isClopen_atom _).1
  have hne : ∀ i, (T i).Nonempty := by
    intro i
    induction i with
    | zero =>
      obtain ⟨z, hz, -⟩ := surjective_atom (fun _ ↦ diag (.inr ⟨0, hq⟩)) n (tup e none)
      exact ⟨z, hz, e, rfl, hz⟩
    | succ i ih =>
      obtain ⟨z, hz, e', h1, h2⟩ := ih
      refine ⟨Function.update z (n + i) (diag (.inl (e', ⟨0, hM⟩))), ?_, copy e' ⟨0, hM⟩, h1, ?_⟩
      · exact (atom_eq_iff.2 fun k hk ↦ Function.update_of_ne (by omega) _ _).trans hz
      · refine (atom_copy (n := n + i)).2 ⟨?_, Function.update_self _ _ _⟩
        exact (atom_eq_iff.2 fun k hk ↦ Function.update_of_ne hk.ne _ _).trans h2
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T
    (fun i z hz ↦ ⟨hz.1, hsucc (k := n + i) ((org_lt e).trans_le (Nat.le_add_right _ _)) hz.2⟩)
    hne (hT 0).isCompact hT
  rw [mem_iInter] at hz
  refine ⟨z, fun k hk ↦ ?_, (hz 0).1⟩
  have h1 : ∀ N ≥ k, (∃ e', org N e' = org n e ∧ atom z N = tup e' none) →
      ∃ e', org k e' = org n e ∧ atom z k = tup e' none := by
    intro N hN
    induction N, hN using Nat.le_induction with
    | base => exact id
    | succ N hN ih => exact fun h ↦ ih (hsucc (hk.trans_le hN) h)
  exact h1 (n + k) (Nat.le_add_left _ _) (hz k).2

end TopologyByExample.OpenProblems.Resolved.Curve
