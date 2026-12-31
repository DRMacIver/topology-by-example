/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinSets
import TopologyByExample.OpenProblems.Resolved.AlmostExtensions

/-!
# Preserving diagonal selections through a recursion of length ω₁

In addition to covering the finite subsets of the points chosen so far, each
diagonal must continue to pass arbitrary finite lists of tests. This permits
adjoining new points by a Baire category argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClosedSelection

@[expose] public noncomputable section

variable {X T : Type} {Q : T → Set X → Prop}

/-- A diagonal can still meet each finite request. -/
def Viable (Q : T → Set X → Prop) (S : Set X) (D : ℕ → Set X) : Prop :=
  ∀ E : Set X, E.Finite → E ⊆ S → ∀ (L : Finset T) (k : ℕ),
    ∃ n ≥ k, E ⊆ D n ∧ ∀ t ∈ L, Q t (D n)

/-- A countable approximation consisting of points and diagonals. -/
structure Stage (Q : T → Set X → Prop) where
  /-- The points chosen so far. -/
  pts : Set X
  /-- The diagonals that all future extensions must preserve. -/
  diag : Set (ℕ → Set X)
  cpts : pts.Countable
  cdiag : diag.Countable
  ok : ∀ D ∈ diag, Viable Q pts D

instance : Preorder (Stage Q) where
  le p q := p.pts ⊆ q.pts ∧ p.diag ⊆ q.diag
  le_refl _ := ⟨Subset.rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.trans k.2⟩

instance : Nonempty (Stage Q) :=
  ⟨⟨∅, ∅, countable_empty, countable_empty, by simp⟩⟩

private abbrev Need (p : Stage Q) :=
  {E : Set X // E.Finite ∧ E ⊆ p.pts} × Finset T × ℕ

private instance [Countable T] (p : Stage Q) : Countable (Need p) := by
  have := (countable_ofPred_finite_subset p.cpts).to_subtype
  unfold Need
  infer_instance

/-- A countable collection of additional dense open constraints may be
met when adjoining a pair parametrized by a Baire space. -/
theorem Stage.adjoin [Countable T] (p : Stage Q) {Y : Type} [TopologicalSpace Y]
    [BaireSpace Y] [Nonempty Y] (a b : Y → X)
    (probe : ∀ U : Set Y, IsOpen U → U.Nonempty → ∃ t, ∀ C, Q t C →
      ∃ y ∈ U, y ∈ interior {z | a z ∈ C ∧ b z ∈ C})
    (W : ℕ → Set Y) (ho : ∀ i, IsOpen (W i)) (hd : ∀ i, Dense (W i)) :
    ∃ q ≥ p, ∃ y ∈ ⋂ i, W i, a y ∈ q.pts ∧ b y ∈ q.pts := by
  classical
  have := p.cdiag.to_subtype
  let V (h : p.diag × Need p) : Set Y :=
    ⋃ n : ℕ, if h.2.2.2 ≤ n ∧ h.2.1.val ⊆ h.1.val n ∧
      ∀ t ∈ h.2.2.1, Q t (h.1.val n) then
        interior {z | a z ∈ h.1.val n ∧ b z ∈ h.1.val n} else ∅
  have hvo (h) : IsOpen (V h) :=
    isOpen_iUnion fun _ ↦ by split <;> [exact isOpen_interior; exact isOpen_empty]
  have hvd (h) : Dense (V h) := by
    apply dense_iff_inter_open.mpr
    intro U hu hnu
    obtain ⟨t, ht⟩ := probe U hu hnu
    obtain ⟨n, hn, he, hl⟩ := p.ok _ h.1.property _ h.2.1.property.1 h.2.1.property.2
      (insert t h.2.2.1) h.2.2.2
    obtain ⟨y, hy, hy'⟩ := ht _ (hl t (Finset.mem_insert_self _ _))
    exact ⟨y, hy, mem_iUnion.mpr ⟨n, by
      rw [ite_eq_left ⟨hn, he, fun r hr ↦ hl r (Finset.mem_insert_of_mem hr)⟩]
      exact hy'⟩⟩
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen
    (fun i : ℕ ⊕ (p.diag × Need p) ↦ show IsOpen (Sum.elim W V i) from by
      cases i with
      | inl i => exact ho i
      | inr h => exact hvo h)
    (fun i ↦ by cases i with
      | inl i => exact hd i
      | inr h => exact hvd h)).nonempty
  let S := insert (a y) (insert (b y) p.pts)
  have hs : ∀ D ∈ p.diag, Viable Q S D := by
    intro D hD E hE he L k
    let h : p.diag × Need p :=
      (⟨D, hD⟩, ⟨E ∩ p.pts, hE.inter_of_left _, inter_subset_right⟩, L, k)
    have he' : y ∈ V h := mem_iInter.mp hy (.inr h)
    obtain ⟨n, hn⟩ := mem_iUnion.mp he'
    split at hn
    · rename_i hc
      obtain ⟨ha, hb⟩ := interior_subset hn
      refine ⟨n, hc.1, fun x hx ↦ ?_, hc.2.2⟩
      rcases he hx with rfl | rfl | hp
      exacts [ha, hb, hc.2.1 ⟨hx, hp⟩]
    exact hn.elim
  exact ⟨⟨S, p.diag, (p.cpts.insert _).insert _, p.cdiag, hs⟩,
    ⟨fun x hx ↦ .inr (.inr hx), Subset.rfl⟩, y,
    mem_iInter.mpr fun i ↦ mem_iInter.mp hy (.inl i), .inl rfl, .inr (.inl rfl)⟩

/-- Viability passes to the union of an increasing chain. -/
theorem viable_union {ι : Type} [LinearOrder ι] [Nonempty ι]
    (f : ι → Stage Q) (hf : Monotone f) :
    ∀ D ∈ ⋃ i, (f i).diag, Viable Q (⋃ i, (f i).pts) D := by
  intro D hd E hE he L k
  obtain ⟨i, hi⟩ := mem_iUnion.mp hd
  have hm : Monotone (fun i ↦ (f i).pts) := fun _ _ h ↦ (hf h).1
  obtain ⟨j, hj⟩ := hm.directed_le.exists_mem_subset_of_finset_subset_biUnion
    (s := hE.toFinset) (by simpa using he)
  exact (f (max i j)).ok _ ((hf (le_max_left i j)).2 hi) _ hE
    ((by simpa using hj : E ⊆ (f j).pts).trans (hm (le_max_right i j))) L k

/-- Under CH meet continuum many cofinal requirements on approximations. -/
theorem chain (hCH : continuum.{0} = ℵ₁) {ι : Type} [Nonempty ι] (hc : #ι ≤ 𝔠)
    (A : ι → Set (Stage Q)) (ha : ∀ i p, ∃ q ∈ A i, p ≤ q) :
    ∃ f : OmegaOne → Stage Q, Monotone f ∧ ∀ i, ∃ j, f j ∈ A i := by
  have hu (f : ℕ → Stage Q) (hf : Monotone f) : ∃ q, ∀ n, f n ≤ q :=
    ⟨⟨_, _, countable_iUnion (fun i ↦ (f i).cpts), countable_iUnion (fun i ↦ (f i).cdiag),
      viable_union f hf⟩, fun i ↦ ⟨subset_iUnion (fun j ↦ (f j).pts) i,
        subset_iUnion (fun j ↦ (f j).diag) i⟩⟩
  have he : #ι ≤ #OmegaOne := by rwa [OrdinalCardinalities.omegaOne, ← hCH]
  obtain ⟨e⟩ := he
  obtain ⟨f, hf, h⟩ := AlmostExtensions.exists_monotone hu
    (fun i ↦ A (Function.invFun e i)) (fun _ ↦ ha _)
  exact ⟨f, hf, fun i ↦ ⟨e i, by simpa [Function.leftInverse_invFun e.injective i] using h (e i)⟩⟩

/-- A row of sets containing each point eventually can be diagonalized if
its members also eventually pass each of the countably many tests. -/
theorem Stage.choose [Countable T] (p : Stage Q) (C : ℕ → ℕ → Set X)
    (h₁ : ∀ n, ∀ x ∈ p.pts, ∀ᶠ m in atTop, x ∈ C n m)
    (h₂ : ∀ n t, ∀ᶠ m in atTop, Q t (C n m)) :
    ∃ q ≥ p, ∃ k : ℕ → ℕ, (fun n ↦ C n (k n)) ∈ q.diag := by
  classical
  have : Nonempty (Need p) := ⟨⟨∅, finite_empty, empty_subset _⟩, ∅, 0⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Need p)
  let r (j : ℕ) := Nat.pair j (e j).2.2
  have hr (j) : (e j).2.2 ≤ r j := Nat.right_le_pair _ _
  have hi : Function.Injective r := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).1
  have hev (j : ℕ) : ∃ m, (e j).1.val ⊆ C (r j) m ∧
      ∀ t ∈ (e j).2.1, Q t (C (r j) m) := by
    have hE := (e j).1.property
    exact ((eventually_all_finite hE.1).mpr (fun x hx ↦ h₁ (r j) x (hE.2 hx)) |>.and
      ((eventually_all_finite (e j).2.1.finite_toSet).mpr fun t _ ↦ h₂ (r j) t)).exists
  choose m hm using hev
  let k := m ∘ Function.invFun r
  have hv : Viable Q p.pts (fun n ↦ C n (k n)) := by
    intro E hE he' L n
    obtain ⟨j, hj⟩ := he (⟨E, hE, he'⟩, L, n)
    have h := hm j
    have hn := hr j
    rw [hj] at h hn
    exact ⟨r j, hn, by simpa [k, Function.leftInverse_invFun hi j] using h⟩
  exact ⟨⟨p.pts, insert _ p.diag, p.cpts, p.cdiag.insert _,
    fun D hD ↦ (mem_insert_iff.mp hD).elim (fun h ↦ h ▸ hv) (p.ok _)⟩,
    ⟨Subset.rfl, subset_insert _ _⟩, k, mem_insert _ _⟩

end

end TopologyByExample.OpenProblems.Resolved.ClosedSelection
