/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Constructions
public import Mathlib.SetTheory.Ordinal.Family
import Mathlib.Tactic.TypeStar

/-!
# Compact bounds detected by countably many closed tests

Each test is a sequence of closed relations, one at every finite arity.
The interiors give a sufficient condition for a compact bound. A compact
bound in turn implies that one common test holds at all arities. Finitely
many sets passing tests can be avoided inside any open region with no
compact bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.Hausdorff

variable {P X : Type*} [TopologicalSpace P] [TopologicalSpace X]

/-- A countable family of finite-arity tests for compact bounds of images. -/
structure Tests (x : P → X) where
  /-- Test number and tuple length. -/
  check : ℕ → (n : ℕ) → Set (Fin n → P)
  /-- Failure has an open witness. -/
  closed : ∀ h n, IsClosed (check h n)
  /-- A single test accepts all tuples with image in a given compactum. -/
  hit : ∀ K : Set X, IsCompact K → ∃ h, ∀ n (v : Fin n → P),
    (∀ i, x (v i) ∈ K) → v ∈ check h n
  /-- The image of a set has a compact bound if one test robustly accepts
  tuples containing each of its finite subsets. -/
  bound : ∀ h (A : Set P), (∀ n (v : Fin n → P), (∀ i, v i ∈ A) →
      ∃ k, ∃ u ∈ interior (check h k), range v ⊆ range u) →
    ∃ K : Set X, IsCompact K ∧ x '' A ⊆ K

namespace Tests

variable {x : P → X} (T : Tests x)

/-- A common test accepts all tuples from a small set. -/
def Small (B : Set P) : Prop :=
  ∃ m, ∀ n (v : Fin n → P), (∀ i, v i ∈ B) → v ∈ T.check m n

/-- A small set has compactly bounded image on the interior of its closure. -/
theorem bound_interior {B : Set P} (hb : T.Small B) :
    ∃ K : Set X, IsCompact K ∧ x '' interior (closure B) ⊆ K := by
  obtain ⟨h, hh⟩ := hb
  refine T.bound h _ fun n v hv ↦ ⟨n, v, ?_, subset_rfl⟩
  let U := (univ : Set (Fin n)).pi fun _ ↦ interior (closure B)
  have hu : IsOpen U := isOpen_set_pi finite_univ fun _ _ ↦ isOpen_interior
  refine interior_maximal ?_ hu (show v ∈ U from fun i _ ↦ hv i)
  intro w hw
  by_contra hn
  obtain ⟨O, ho, hs⟩ := isOpen_pi_iff'.mp (T.closed h n).isOpen_compl w hn
  have hmeet (i) : (O i ∩ B).Nonempty :=
    mem_closure_iff.mp (interior_subset (hw i trivial)) _ (ho i).1 (ho i).2
  choose z hz using hmeet
  exact hs (show z ∈ univ.pi O from fun i _ ↦ (hz i).1) (hh n z fun i ↦ (hz i).2)

private theorem open_avoid {V : Set P} (hv : IsOpen V) (hne : V.Nonempty)
    {S : Set (Set P)} (hf : S.Finite) (hd : ∀ B ∈ S, Disjoint V (interior (closure B))) :
    ∃ W ⊆ V, IsOpen W ∧ W.Nonempty ∧ ∀ B ∈ S, Disjoint W B := by
  induction S, hf using Set.Finite.induction_on with
  | empty => exact ⟨V, subset_rfl, hv, hne, fun _ h ↦ h.elim⟩
  | @insert B S _ _ ih =>
    obtain ⟨W, hs, hw, hn, ha⟩ := ih fun U hu ↦ hd U (mem_insert_of_mem _ hu)
    have hnot : ¬ W ⊆ closure B := by
      intro h
      obtain ⟨w, hmem⟩ := hn
      exact disjoint_left.mp (hd _ (mem_insert _ _)) (hs hmem) (interior_maximal h hw hmem)
    obtain ⟨z, hz, hout⟩ := not_subset.mp hnot
    refine ⟨W ∩ (closure B)ᶜ, inter_subset_left.trans hs, hw.inter isClosed_closure.isOpen_compl,
      ⟨z, hz, hout⟩, ?_⟩
    rintro U (rfl | hu)
    · exact disjoint_left.mpr fun _ h h' ↦ h.2 (subset_closure h')
    exact (ha U hu).mono_left inter_subset_left

/-- Inside any open set with unbounded image, some nonempty open subset
misses all the members of a given finite family of small sets. -/
theorem avoid [T2Space X] (hx : Continuous x) {V : Set P} (hv : IsOpen V)
    (hu : ∀ K : Set X, IsCompact K → ¬ x '' V ⊆ K)
    {S : Set (Set P)} (hf : S.Finite) (hs : ∀ B ∈ S, T.Small B) :
    ∃ W ⊆ V, IsOpen W ∧ W.Nonempty ∧ ∀ B ∈ S, Disjoint W B := by
  choose! C hc hb using fun B h ↦ T.bound_interior (hs B h)
  let K := ⋃ B ∈ S, C B
  have hk : IsCompact K := hf.isCompact_biUnion hc
  obtain ⟨_, ⟨z, hz, rfl⟩, hout⟩ := not_subset.mp (hu K hk)
  have hd (B) (h : B ∈ S) : Disjoint (V ∩ x ⁻¹' Kᶜ) (interior (closure B)) :=
    disjoint_left.mpr fun _ hy h' ↦ hy.2 (mem_iUnion₂.mpr
      ⟨B, h, hb B h (mem_image_of_mem x h')⟩)
  obtain ⟨W, hw, hm⟩ := open_avoid (hv.inter (hk.isClosed.isOpen_compl.preimage hx))
    ⟨z, hz, hout⟩ hf hd
  exact ⟨W, hw.trans inter_subset_left, hm⟩

end Tests

end TopologyByExample.CoverGames.Hausdorff

/-!
## Pruning the open parts of finite-arity tests

At each stage require that, densely near each surviving tuple, its
one-point extensions refute any prescribed test. A nonempty stable
relation would allow repeated extension. If every stable relation is
empty, every nonempty open region can be shrunk to one where the test
fails, or to one where staying at the current stage restricts the next
point to a small set.
-/

namespace TopologyByExample.CoverGames.Hausdorff

universe u

/-- Add a point at the end of a tuple. -/
abbrev extendTuple {P : Type u} {n : ℕ} (v : Fin n → P) (p : P) : Fin (n + 1) → P :=
  Fin.snoc (α := fun _ ↦ P) v p

namespace Tests

variable {P : Type u} {X : Type*} [TopologicalSpace P] [TopologicalSpace X] {x : P → X}
  (T : Tests x)

/-- The next points allowed by the relation include a tuple failing test m. -/
@[expose] def refutes (R : (n : ℕ) → Set (Fin n → P)) (n m : ℕ) : Set (Fin n → P) :=
  {s | ∃ k, ∃ v : Fin k → P, v ∉ T.check m k ∧ ∀ i, extendTuple s (v i) ∈ R (n + 1)}

/-- A finite witness that the extensions refute a test persists on an open set. -/
theorem isOpen_refutes {R : (n : ℕ) → Set (Fin n → P)} (ho : ∀ n, IsOpen (R n)) (n m) :
    IsOpen (T.refutes R n m) := by
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro s ⟨k, v, hv, hs⟩
  let O (i : Fin k) := (fun t : Fin n → P ↦ extendTuple t (v i)) ⁻¹' R (n + 1)
  have hO (i) : IsOpen (O i) :=
    (ho _).preimage (Continuous.finSnoc (A := fun _ ↦ P) continuous_id continuous_const)
  exact ⟨⋂ i, O i, fun t ht ↦ ⟨k, v, hv, mem_iInter.mp ht⟩, isOpen_iInter_of_finite hO,
    mem_iInter.mpr hs⟩

/-- Each tuple in a stable open relation passes the test robustly, and is
arbitrarily close to tuples whose extensions refute any prescribed test. -/
structure Stable (h : ℕ) (R : (n : ℕ) → Set (Fin n → P)) : Prop where
  /-- Openness at each arity. -/
  open_rel : ∀ n, IsOpen (R n)
  /-- The initial test. -/
  sub : ∀ n, R n ⊆ interior (T.check h n)
  /-- Availability of refutations. -/
  extend : ∀ n m, R n ⊆ closure (T.refutes R n m)

/-- A tuple survives a stage on an open region where all the previous
extension requirements are dense. -/
noncomputable def layer (h : ℕ) (α : Ordinal.{u}) : (n : ℕ) → Set (Fin n → P) :=
  wellFounded_lt.fix (C := fun _ ↦ (n : ℕ) → Set (Fin n → P))
    (fun a rec n ↦ interior (T.check h n ∩
      ⋂ b, ⋂ hb : b < a, ⋂ m, closure (T.refutes (rec b hb) n m))) α

private theorem layer_def (h : ℕ) (α : Ordinal.{u}) (n : ℕ) :
    T.layer h α n = interior (T.check h n ∩
      ⋂ b < α, ⋂ m, closure (T.refutes (T.layer h b) n m)) := by
  unfold layer
  rw [WellFounded.fix_eq]

/-- The surviving regions are open. -/
theorem isOpen_layer (h : ℕ) (α : Ordinal.{u}) (n : ℕ) : IsOpen (T.layer h α n) := by
  rw [layer_def]
  exact isOpen_interior

/-- Later stages impose more requirements. -/
theorem layer_anti (h : ℕ) {α β : Ordinal.{u}} (hab : α ≤ β) (n : ℕ) :
    T.layer h β n ⊆ T.layer h α n := by
  rw [layer_def, layer_def T h α]
  refine interior_mono (inter_subset_inter_right _ ?_)
  exact fun _ hs ↦ mem_iInter₂.mpr fun b hb ↦ mem_iInter₂.mp hs b (hb.trans_le hab)

-- A first failure for each tuple that ever fails gives a common bound on the
-- stages needed. In fact any one failure per tuple suffices.
private theorem stable_layer (h : ℕ) : ∃ α, T.Stable h (T.layer h α) := by
  classical
  let S := (n : ℕ) × (Fin n → P)
  choose! a ha using fun s : S ↦
    fun hs : ∃ a, s.2 ∉ T.layer h a s.1 ↦ hs
  let α := ⨆ s, a s
  have hall (n) : T.layer h α n ⊆ T.layer h (α + 1) n := by
    intro v hv
    by_contra hn
    exact ha ⟨n, v⟩ ⟨_, hn⟩ (T.layer_anti h (Ordinal.le_iSup a ⟨n, v⟩) n hv)
  refine ⟨α, T.isOpen_layer h α, fun n ↦ ?_, fun n m v hv ↦ ?_⟩
  · rw [layer_def]
    exact interior_mono inter_subset_left
  have hv' := hall n hv
  rw [layer_def] at hv'
  exact mem_iInter.mp (mem_iInter₂.mp (interior_subset hv').2 α (lt_add_one α)) m

/-- On some open subregion the test fails throughout, or membership in a
fixed stage holds throughout and continuing at that stage requires a small set. -/
theorem region (h : ℕ) (hempty : ∀ R, T.Stable h R → ∀ n, R n = ∅)
    {n : ℕ} {U : Set (Fin n → P)} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ V ⊆ U, IsOpen V ∧ V.Nonempty ∧ (Disjoint V (T.check h n) ∨
      ∃ α, V ⊆ T.layer h α n ∧
        ∀ v ∈ V, T.Small {p | extendTuple v p ∈ T.layer h α (n + 1)}) := by
  by_cases hs : U ⊆ T.check h n
  case neg =>
    obtain ⟨z, hz, hm⟩ := not_subset.mp hs
    exact ⟨U ∩ (T.check h n)ᶜ, inter_subset_left, hu.inter (T.closed h n).isOpen_compl,
      ⟨z, hz, hm⟩, Or.inl (disjoint_left.mpr fun _ hz ↦ hz.2)⟩
  let Fail (α) := ∃ m, ¬ U ⊆ closure (T.refutes (T.layer h α) n m)
  have before (α) (hα : ∀ β < α, ¬ Fail β) : U ⊆ T.layer h α n := by
    rw [layer_def]
    refine interior_maximal (subset_inter hs ?_) hu
    exact subset_iInter₂ fun β hb ↦ subset_iInter fun m ↦
      by_contra fun hn ↦ hα β hb ⟨m, hn⟩
  have hex : ∃ α, Fail α := by
    by_contra! hn
    obtain ⟨α, hα⟩ := T.stable_layer h
    exact (hne.mono (before α fun β _ ↦ hn β)).ne_empty (hempty _ hα n)
  obtain ⟨α, ⟨m, hm⟩, hmin⟩ := wellFounded_lt.has_min {a | Fail a} hex
  obtain ⟨z, hz, hn⟩ := not_subset.mp hm
  refine ⟨U ∩ (closure (T.refutes (T.layer h α) n m))ᶜ, inter_subset_left,
    hu.inter isClosed_closure.isOpen_compl, ⟨z, hz, hn⟩, Or.inr ⟨α,
      inter_subset_left.trans (before α (fun β hb hf ↦ hmin β hf hb)), ?_⟩⟩
  intro v hv
  exact ⟨m, fun k w hw ↦ by_contra fun he ↦
    hv.2 (subset_closure ⟨k, w, he, hw⟩)⟩

end Tests

end TopologyByExample.CoverGames.Hausdorff
