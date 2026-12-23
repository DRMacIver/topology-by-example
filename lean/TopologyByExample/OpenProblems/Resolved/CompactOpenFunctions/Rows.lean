/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import Mathlib.Data.Finset.Range
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Logic.Relation
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Tactic.Choose
public import Mathlib.Topology.Closure
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.WithTopology

/-!
# Closed-set stratifications and closure-preserving families

Use one neighbourhood of each point to control every subfamily in a row. Closed rows
produce a stratification by removing the closures which fit in a prescribed complement.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

namespace M1M3

open Set

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- Closure preservation for every indexed subfamily, without cardinal bounds. -/
def IndexedCP (F : ι → Set X) : Prop :=
  ∀ J : Set ι, closure (⋃ i ∈ J, F i) = ⋃ i ∈ J, closure (F i)

/-- One open neighborhood simultaneously avoids every individually bad member. -/
def CPCertificate (F : ι → Set X) : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
    ∀ i : ι, x ∉ closure (F i) → Disjoint U (F i)

theorem indexedCP_iff_certificate (F : ι → Set X) :
    IndexedCP F ↔ CPCertificate F := by
  classical
  constructor
  · intro h x
    let J : Set ι := {i | x ∉ closure (F i)}
    let U : Set X := (closure (⋃ i ∈ J, F i))ᶜ
    refine ⟨U, isClosed_closure.isOpen_compl, ?_, ?_⟩
    · change x ∉ closure (⋃ i ∈ J, F i)
      rw [h J]
      simp only [mem_iUnion, exists_prop]
      rintro ⟨i, hi, hxi⟩
      exact hi hxi
    · intro i hi
      apply Set.disjoint_left.mpr
      intro y hyU hyF
      exact hyU (subset_closure (mem_iUnion.mpr ⟨i,
        mem_iUnion.mpr ⟨hi, hyF⟩⟩))
  · intro h J
    apply Set.Subset.antisymm
    · intro x hx
      by_contra hn
      obtain ⟨U, hU, hxU, hav⟩ := h x
      obtain ⟨y, hyU, hyUnion⟩ := mem_closure_iff.mp hx U hU hxU
      rcases mem_iUnion.mp hyUnion with ⟨i, hyi⟩
      rcases mem_iUnion.mp hyi with ⟨hiJ, hyF⟩
      have hxi : x ∉ closure (F i) := by
        intro hxi
        exact hn (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hiJ, hxi⟩⟩)
      exact Set.disjoint_left.mp (hav i hxi) hyU hyF
    · intro x hx
      rcases mem_iUnion.mp hx with ⟨i, hxi⟩
      rcases mem_iUnion.mp hxi with ⟨hiJ, hxcl⟩
      apply closure_mono (s := F i) (t := ⋃ i ∈ J, F i) ?_ hxcl
      intro y hy
      exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hiJ, hy⟩⟩

/-- The assigned neighbourhood misses the set at every point outside its closure. -/
def Admissible (W : X → Set X) (E : Set X) : Prop :=
  ∀ x : X, x ∉ closure E → Disjoint (W x) E

theorem indexedCP_of_admissible (W : X → Set X)
    (hW : ∀ x, IsOpen (W x) ∧ x ∈ W x)
    (F : ι → Set X) (hF : ∀ i, Admissible W (F i)) : IndexedCP F := by
  apply (indexedCP_iff_certificate F).mpr
  intro x
  exact ⟨W x, (hW x).1, (hW x).2, fun i => hF i x⟩

/-- The usual open-base property, with arbitrary-size CP layers. -/
def HasSigmaCPBase : Prop :=
  ∃ B : ℕ → Set (Set X),
    (∀ n, IndexedCP (fun E : B n => (E : Set X))) ∧
    (∀ n E, E ∈ B n → IsOpen E) ∧
    ∀ x O, IsOpen O → x ∈ O →
      ∃ n E, E ∈ B n ∧ x ∈ E ∧ E ⊆ O

/-- The assigned neighbourhood misses the set at each point of its complement. -/
def ClosedAdmissible (W : X → Set X) (F : Set X) : Prop :=
  ∀ x : X, x ∉ F → Disjoint (W x) F

theorem admissible_iff_closedAdmissible (W : X → Set X) (F : Set X)
    (hF : IsClosed F) : Admissible W F ↔ ClosedAdmissible W F := by
  unfold Admissible ClosedAdmissible
  rw [hF.closure_eq]

/-- A closed quasi-base in countably many closure-preserving rows. -/
def HasSigmaCPClosedQuasiBase : Prop :=
  ∃ Q : ℕ → Set (Set X),
    (∀ n, IndexedCP (fun F : Q n => (F : Set X))) ∧
    (∀ n F, F ∈ Q n → IsClosed F) ∧
    ∀ x O, IsOpen O → x ∈ O →
      ∃ n F N, F ∈ Q n ∧ IsOpen N ∧ x ∈ N ∧ N ⊆ F ∧ F ⊆ O

/-- A closed quasi-base specified by neighbourhood assignments. -/
def HasCompressedClosedQuasiBase : Prop :=
  ∃ W : ℕ → X → Set X,
    (∀ n x, IsOpen (W n x) ∧ x ∈ W n x) ∧
    ∀ x O, IsOpen O → x ∈ O →
      ∃ n F N, IsClosed F ∧ IsOpen N ∧ x ∈ N ∧ N ⊆ F ∧ F ⊆ O ∧
        ClosedAdmissible (W n) F

theorem sigmaCPClosedQuasiBase_iff_compressed :
    HasSigmaCPClosedQuasiBase (X := X) ↔ HasCompressedClosedQuasiBase (X := X) := by
  classical
  constructor
  · rintro ⟨Q, hCP, hClosed, hQuasi⟩
    have hCert : ∀ n : ℕ, ∀ x : X, ∃ U : Set X,
        IsOpen U ∧ x ∈ U ∧
          ∀ F : Q n, x ∉ closure (F : Set X) → Disjoint U (F : Set X) := by
      intro n
      exact (indexedCP_iff_certificate _).mp (hCP n)
    choose W hWOpen hWMem hWAvoid using hCert
    refine ⟨W, fun n x => ⟨hWOpen n x, hWMem n x⟩, ?_⟩
    intro x O hO hxO
    obtain ⟨n, F, N, hFQ, hNOpen, hxN, hNF, hFO⟩ := hQuasi x O hO hxO
    refine ⟨n, F, N, hClosed n F hFQ, hNOpen, hxN, hNF, hFO, ?_⟩
    apply (admissible_iff_closedAdmissible (W n) F (hClosed n F hFQ)).mp
    intro y hy
    exact hWAvoid n y ⟨F, hFQ⟩ hy
  · rintro ⟨W, hW, hQuasi⟩
    let Q : ℕ → Set (Set X) :=
      fun n => {F | IsClosed F ∧ ClosedAdmissible (W n) F}
    refine ⟨Q, ?_, ?_, ?_⟩
    · intro n
      apply indexedCP_of_admissible (W n) (hW n)
      intro F
      exact (admissible_iff_closedAdmissible (W n) F.val F.property.1).mpr F.property.2
    · intro n F hF
      exact hF.1
    · intro x O hO hxO
      obtain ⟨n, F, N, hFClosed, hNOpen, hxN, hNF, hFO, hFAd⟩ := hQuasi x O hO hxO
      exact ⟨n, F, N, ⟨hFClosed, hFAd⟩, hNOpen, hxN, hNF, hFO⟩

end M1M3

namespace M1M3

open Set Cardinal

variable {X : Type}

/-- A monotone open approximation to closed sets, exact after taking closures. -/
structure ClosedStratification (t : TopologicalSpace X) where
  /-- The stagewise neighbourhood of a closed set. -/
  neigh : ℕ → Set X → Set X
  open_neigh : ∀ n F, @IsClosed X t F → @IsOpen X t (neigh n F)
  contains : ∀ n F, @IsClosed X t F → F ⊆ neigh n F
  mono : ∀ n F H, @IsClosed X t F → @IsClosed X t H →
    F ⊆ H → neigh n F ⊆ neigh n H
  decreasing : ∀ n F, @IsClosed X t F → neigh (n + 1) F ⊆ neigh n F
  separates : ∀ F, @IsClosed X t F →
    (⋂ n : ℕ, @closure X t (neigh n F)) = F

end M1M3

namespace M1M3

open Set

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

theorem isClosed_subunion_of_indexedCP (F : ι → Set X)
    (hClosed : ∀ i, IsClosed (F i)) (hCP : IndexedCP F) (J : Set ι) :
    IsClosed (⋃ i ∈ J, F i) := by
  have hEq : ∀ i, closure (F i) = F i := fun i => (hClosed i).closure_eq
  have hUnion : closure (⋃ i ∈ J, F i) = ⋃ i ∈ J, F i := by
    simpa only [hEq] using hCP J
  rw [← hUnion]
  exact isClosed_closure

end M1M3

namespace M1M3

open Set

variable {X : Type} [t : TopologicalSpace X] {ι σ : Type*}

/-- Indexed CP allows any reindexing, including repeated members. -/
theorem indexedCP_reindex (F : ι → Set X) (hF : IndexedCP F) (r : σ → ι) :
    IndexedCP fun a => F (r a) := by
  apply (indexedCP_iff_certificate _).mpr
  intro x
  obtain ⟨V, hV, hx, hav⟩ := (indexedCP_iff_certificate _).mp hF x
  exact ⟨V, hV, hx, fun a ha => hav (r a) ha⟩

theorem indexedCP_antitone_closed (C : ℕ → Set X) (hC : ∀ n, IsClosed (C n))
    (hdec : Antitone C) : IndexedCP C := by
  classical
  intro J
  by_cases hJ : J.Nonempty
  · let n := Nat.find hJ
    have hn : n ∈ J := Nat.find_spec hJ
    have heq : (⋃ i ∈ J, C i) = C n := by
      apply Subset.antisymm
      · intro x hx
        obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
        exact hdec (Nat.find_min' hJ hi) hxi
      · exact fun _ hx => mem_iUnion₂.mpr ⟨n, hn, hx⟩
    simp only [(hC _).closure_eq]
    rw [heq, (hC n).closure_eq]
  · have hzero := Set.not_nonempty_iff_eq_empty.mp hJ
    simp [hzero]

end M1M3

namespace M1M3

open Set
open scoped Topology

variable {X Y : Type} [tX : TopologicalSpace X] [tY : TopologicalSpace Y]
variable {ι σ : Type*}

/-- A closed quasi-base gives a shrinking stratification by deleting the
first finitely many rows of all closed members disjoint from the target. -/
theorem closedStratification_of_closedQuasiBase (hQ : HasSigmaCPClosedQuasiBase (X := X)) :
    Nonempty (ClosedStratification tX) := by
  classical
  obtain ⟨Q, hcp, hclosed, hbase⟩ := hQ
  let bad (n : ℕ) (F : Set X) := ⋃ k ∈ {k : Q n | Disjoint (k.val : Set X) F}, k.val
  have badClosed (n : ℕ) (F : Set X) : IsClosed (bad n F) := by
    apply closure_eq_iff_isClosed.mp
    change closure (⋃ k ∈ {k : Q n | Disjoint (k.val : Set X) F}, k.val) = _
    rw [hcp n]
    have h (k : Q n) : closure k.val = k.val := (hclosed n _ k.property).closure_eq
    simp only [h, bad]
  let N (n : ℕ) (F : Set X) := (⋃ j : Fin (n + 1), bad j.val F)ᶜ
  have contains (n : ℕ) (F : Set X) : F ⊆ N n F := by
    intro x hx hbad
    obtain ⟨j, hj⟩ := mem_iUnion.mp hbad
    obtain ⟨k, hdis, hk⟩ := mem_iUnion₂.mp hj
    exact Set.disjoint_left.mp hdis hk hx
  refine ⟨{
    neigh := N
    open_neigh := fun n F _ =>
      (isClosed_iUnion_of_finite fun j : Fin (n + 1) => badClosed j.val F).isOpen_compl
    contains := fun n F _ => contains n F
    mono := ?_
    decreasing := ?_
    separates := ?_ }⟩
  · intro n F H _ _ hFH x hx hbad
    obtain ⟨j, hj⟩ := mem_iUnion.mp hbad
    obtain ⟨k, hdis, hk⟩ := mem_iUnion₂.mp hj
    exact hx (mem_iUnion.mpr ⟨j, mem_iUnion₂.mpr ⟨k, Disjoint.mono_right hFH hdis, hk⟩⟩)
  · intro n F _ x hx hbad
    obtain ⟨j, hj⟩ := mem_iUnion.mp hbad
    exact hx (mem_iUnion.mpr ⟨j.castSucc, hj⟩)
  · intro F hF
    apply Subset.antisymm
    · intro x hx
      by_contra hnot
      obtain ⟨n, K, V, hK, hV, hxV, hVK, hKF⟩ := hbase x Fᶜ hF.isOpen_compl hnot
      obtain ⟨z, hzV, hzN⟩ := mem_closure_iff.mp (mem_iInter.mp hx n) V hV hxV
      have hd : Disjoint K F := Set.disjoint_left.mpr fun w hw => hKF hw
      exact hzN (mem_iUnion.mpr ⟨Fin.last n, mem_iUnion₂.mpr ⟨⟨K, hK⟩, hd, hVK hzV⟩⟩)
    · exact fun _ hx => mem_iInter.mpr fun n => subset_closure (contains n F hx)

theorem indexedCP_range (F : ι → Set X) (h : IndexedCP F) :
    IndexedCP (fun E : Set.range F => E.val) := by
  classical
  let idx (E : Set.range F) := Classical.choose E.property
  have eqn (E : Set.range F) : F (idx E) = E.val := Classical.choose_spec E.property
  simpa only [eqn] using indexedCP_reindex F h idx

theorem indexedCP_closures (F : ι → Set X) (h : IndexedCP F) :
    IndexedCP (fun i => closure (F i)) := by
  intro J
  have closedU : IsClosed (⋃ i ∈ J, closure (F i)) := by
    rw [← h J]
    exact isClosed_closure
  simp only [closure_closure, closedU.closure_eq]

end M1M3

namespace M1M3

open Set

variable {X : Type*} [TopologicalSpace X]

/-- Open rows containing their points make every invariant set closed automatically. -/
theorem isClosed_of_closedAdmissible (W : X → Set X)
    (hW : ∀ x, IsOpen (W x) ∧ x ∈ W x) {F : Set X}
    (hF : ClosedAdmissible W F) : IsClosed F := by
  have heq : (⋃ y ∈ Fᶜ, W y) = Fᶜ := by
    apply Set.Subset.antisymm
    · intro z hz
      rcases mem_iUnion.mp hz with ⟨y, hz⟩
      rcases mem_iUnion.mp hz with ⟨hy, hzW⟩
      intro hzF
      exact Set.disjoint_left.mp (hF y hy) hzW hzF
    · intro z hz
      exact mem_iUnion.mpr ⟨z, mem_iUnion.mpr ⟨hz, (hW z).2⟩⟩
  apply isOpen_compl_iff.mp
  rw [← heq]
  exact isOpen_iUnion fun y => isOpen_iUnion fun _ => (hW y).1

end M1M3

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
