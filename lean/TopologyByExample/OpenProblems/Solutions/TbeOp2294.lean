/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Solutions.TbeOp2737

/-!
# The Sokolov property of the ω-modification of a scattered compactum

Tkachuk's Problem 52 requires one map preserving closed sets in all finite powers.
The construction for Problem 51 (TBE-OP-2737) provides a retraction preserving
any prescribed countable family of closed sets in the space itself. It also
bounds the range by a countable set D that respects increasing countable unions.

For each tuple in D outside a prescribed closed set, choose a product neighborhood
missing the closed set. Add the complements of its coordinate neighborhoods to the
family. After countably many rounds every tuple in the final range was considered
at a finite stage. If it lies in one of the forbidden boxes, its preimage lies in
that box too, by preservation of the complements.

Antigravity (Gemini 4 Neon) proposed using Problem 51. Codex (GPT-6) developed
the finite-power argument and wrote this file under Evgenii Pavlov's direction.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2294

open Set QagtPartQ2

private def Family {X : Type} [TopologicalSpace X] (A : Set (Set X)) : Prop :=
  A.Countable ∧ ∀ s ∈ A, IsClosed s

/-- Countably many closed sets suffice to test preservation for images in D. -/
private theorem tests {X : Type} [TopologicalSpace X]
    (F : (n : ℕ) → Set (Fin (n + 1) → X)) (hF : ∀ n, IsClosed (F n))
    (D : Set X) (hD : D.Countable) :
    ∃ A : Set (Set X), Family A ∧ ∀ f : X → X, (∀ s ∈ A, ∀ x ∈ s, f x ∈ s) →
      ∀ n, ∀ p ∈ F n, (∀ i, f (p i) ∈ D) → f ∘ p ∈ F n := by
  classical
  have box (n : ℕ) (y : Fin (n + 1) → D) :
      ∃ U : Fin (n + 1) → Set X, (∀ i, IsOpen (U i) ∧ (y i).val ∈ U i) ∧
        ((fun i ↦ (y i).val) ∉ F n → univ.pi U ⊆ (F n)ᶜ) := by
    by_cases h : (fun i ↦ (y i).val) ∈ F n
    · exact ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, trivial⟩, fun hn ↦ (hn h).elim⟩
    obtain ⟨U, ho, hs⟩ := isOpen_pi_iff'.mp (hF n).isOpen_compl _ h
    exact ⟨U, ho, fun _ ↦ hs⟩
  choose U ho hs using box
  have : Countable D := hD.to_subtype
  refine ⟨⋃ n, ⋃ y, range (fun i ↦ (U n y i)ᶜ), ⟨countable_iUnion fun _ ↦
    countable_iUnion fun _ ↦ countable_range _, ?_⟩, ?_⟩
  · intro s h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    obtain ⟨y, i, rfl⟩ := mem_iUnion.mp hn
    exact (ho n y i).1.isClosed_compl
  intro f hf n p hp hd
  let y : Fin (n + 1) → D := fun i ↦ ⟨f (p i), hd i⟩
  by_contra h
  apply hs n y h (show p ∈ univ.pi (U n y) from ?_) hp
  intro i _
  by_contra hi
  exact hf _ (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨y, i, rfl⟩⟩) _ hi (ho n y i).2

/-- Close a countable family under the tests for every finite tuple in its range bound. -/
private theorem sokolov {X : Type} [TopologicalSpace X] (ht : T35Space X)
    (D : Set (Set X) → Set X)
    (hr : ∀ A, Family A → (D A).Countable ∧
      ∃ f : X → X, Continuous f ∧ range f ⊆ D A ∧ ∀ s ∈ A, ∀ x ∈ s, f x ∈ s)
    (hm : ∀ A B, Family A → Family B → A ⊆ B → D A ⊆ D B)
    (hc : ∀ A : ℕ → Set (Set X), Monotone A → (∀ n, Family (A n)) →
      D (⋃ n, A n) = ⋃ n, D (A n)) : IsSokolovSpace X := by
  classical
  refine ⟨ht, fun F hF ↦ ?_⟩
  choose T hT htst using fun A (h : Family A) ↦ tests F hF (D A) (hr A h).1
  let step (a : {A : Set (Set X) // Family A}) : {A : Set (Set X) // Family A} :=
    ⟨a.val ∪ T a.val a.property, a.property.1.union (hT _ a.property).1,
      fun s hs ↦ hs.elim (a.property.2 s) ((hT _ a.property).2 s)⟩
  let a : ℕ → {A : Set (Set X) // Family A} :=
    Nat.rec ⟨∅, countable_empty, by simp⟩ (fun _ ↦ step)
  let A := fun n ↦ (a n).val
  have hA : ∀ n, Family (A n) := fun n ↦ (a n).property
  have mono : Monotone A := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have h : Family (⋃ n, A n) := by
    refine ⟨countable_iUnion fun n ↦ (hA n).1, fun s hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hs
    exact (hA n).2 s hn
  obtain ⟨hd, f, hf, hfd, hpres⟩ := hr _ h
  refine ⟨f, hf, ?_, fun n p hp ↦ ?_⟩
  · have : Countable (range f) := (hd.mono hfd).to_subtype
    refine ⟨range (fun y : range f ↦ ({y} : Set (range f))), countable_range _, ?_⟩
    intro U _ x hx
    exact ⟨{x}, ⟨x, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
  have hout (i : Fin (n + 1)) : ∃ k, f (p i) ∈ D (A k) := by
    apply mem_iUnion.mp
    rw [← hc A mono hA]
    exact hfd (mem_range_self _)
  choose k hk using hout
  let m := Finset.univ.sup k
  refine htst (A m) (hA m) f (fun s hs ↦ hpres s ?_) n p hp ?_
  · exact mem_iUnion.mpr ⟨m + 1, Or.inr hs⟩
  · intro i
    exact hm _ _ (hA (k i)) (hA m) (mono (Finset.le_sup (f := k) (Finset.mem_univ i))) (hk i)

/-- TBE-OP-2294, Tkachuk, Sixteen years of Cₚ-theory, Problem 52. -/
public theorem proved : TkachukScatteredCompactOmegaModSokolov := by
  intro K t hK hT hS
  obtain ⟨r, D, hr, hm, hc⟩ := TbeOp2737.hasMonoSokolovData_of_isClopen
    (TbeOp2737.cbRank (univ : Set K)) univ isClopen_univ rfl
  refine @sokolov K (omegaModTopology K) TbeOp2737.t35Space_omegaMod D ?_ ?_ hc
  · intro A hA
    obtain ⟨hcont, _, _, hpres, hd, hfd⟩ := hr A hA.1 hA.2
    let : TopologicalSpace K := @omegaModTopology K t
    refine ⟨hd, r A, continuous_iff_continuousAt.mpr (fun x ↦ hcont x trivial), ?_, ?_⟩
    · rintro _ ⟨x, rfl⟩
      exact hfd x trivial
    · exact fun s hs x hx ↦ hpres s hs x ⟨hx, trivial⟩
  · exact fun A B hA hB ↦ hm A B hA.1 hB.1 hA.2 hB.2

end TopologyByExample.OpenProblems.Solutions.TbeOp2294
