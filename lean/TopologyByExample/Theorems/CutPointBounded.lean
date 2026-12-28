/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecBoundedRows
public import TopologyByExample.Theorems.QuasiHClosedCutPoints

/-!
# Compact-bounded nodec spaces cannot consist of cut points

Compact-boundedness forces a strict lower bound in the chain of closed
sides for every countable subfamily. Thus we can repeatedly fit a
disjoint sequence of open bands above a further closed side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem chain_misses {c : Set (Set X)} (hc : IsChain (· ⊆ ·) c)
    (hn : c.Nonempty) (hf : ∀ F ∈ c, IsClosed F) (he : ⋂₀ c = ∅)
    {K : Set X} (hk : IsCompact K) : ∃ G : c, Disjoint G.val K := by
  classical
  have hcov : K ⊆ ⋃ F : c, F.valᶜ := by
    intro x _
    have h : x ∉ ⋂₀ c := he ▸ notMem_empty _
    rw [mem_sInter] at h
    push Not at h
    obtain ⟨F, hf, hx⟩ := h
    exact mem_iUnion.mpr ⟨⟨F, hf⟩, hx⟩
  obtain ⟨S, hs⟩ := hk.elim_finite_subcover (fun F : c ↦ F.valᶜ)
    (fun F ↦ (hf _ F.property).isOpen_compl) hcov
  obtain ⟨G, hg⟩ : ∃ G : c, ∀ F ∈ S, G.val ⊆ F.val := by
    clear hs
    induction S using Finset.induction_on with
    | empty => exact ⟨⟨_, hn.choose_spec⟩, by simp⟩
    | @insert F S _ ih =>
      obtain ⟨G, hg⟩ := ih
      rcases hc.total G.property F.property with h | h
      · refine ⟨G, fun T ht ↦ ?_⟩
        rcases Finset.mem_insert.mp ht with rfl | ht
        · exact h
        exact hg T ht
      refine ⟨F, fun T ht ↦ ?_⟩
      rcases Finset.mem_insert.mp ht with rfl | ht
      · exact Subset.rfl
      exact h.trans (hg T ht)
  refine ⟨G, disjoint_left.mpr fun x hx hxk ↦ ?_⟩
  obtain ⟨F, hF, hm⟩ := mem_iUnion₂.mp (hs hxk)
  exact hm (hg F hF hx)

/-- In a compact-bounded cut-point space, countably many disjoint closed sets
can each contain a sequence of pairwise disjoint nonempty open sets. -/
theorem CutPointSpace.disjoint_array [CutPointSpace X] (hb : CompactBoundedSpace X) :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ Pairwise (Disjoint on F) ∧
      ∀ n, ∃ U : ℕ → Set X, (∀ i, IsOpen (U i) ∧ (U i).Nonempty ∧ U i ⊆ F n) ∧
        Pairwise (Disjoint on U) := by
  classical
  obtain ⟨c, hc, hn, hf, hi, he⟩ := ForbiddenTriples.cutPointSpace_chain (X := X)
  have lower (A : ℕ → c) : ∃ G : c, ∀ n, G.val ⊂ (A n).val := by
    obtain ⟨K, hk, hm⟩ := hb (fun n ↦ interior (A n).val) (fun _ ↦ isOpen_interior)
      fun n ↦ (hf _ (A n).property).2
    obtain ⟨G, hg⟩ := chain_misses hc hn (fun _ h ↦ (hf _ h).1) he hk
    refine ⟨G, fun n ↦ ?_⟩
    obtain ⟨x, hx, hxk⟩ := hm n
    have hn : ¬ (A n).val ⊆ G.val := fun h ↦
      disjoint_left.mp hg (h (interior_subset hx)) hxk
    exact ⟨(hc.total G.property (A n).property).resolve_right hn, hn⟩
  choose next hnext using fun F : c ↦ lower (fun _ ↦ F)
  have step (F : c) : ∃ H : c, ∃ D : Set X, H.val ⊆ F.val ∧ D ⊆ F.val ∧
      IsClosed D ∧ Disjoint D H.val ∧ ∃ U : ℕ → Set X,
        (∀ i, IsOpen (U i) ∧ (U i).Nonempty ∧ U i ⊆ D) ∧ Pairwise (Disjoint on U) := by
    let A : ℕ → c := Nat.rec F fun _ ↦ next
    have dec (i : ℕ) : (A (i+1)).val ⊂ (A i).val := hnext (A i) 0
    have anti : Antitone fun i ↦ (A i).val := antitone_nat_of_succ_le fun i ↦ (dec i).1
    obtain ⟨G, hg⟩ := lower A
    let U (i : ℕ) := interior (A (2*i)).val \ (A (2*i+2)).val
    have disj {i j : ℕ} (h : i < j) : Disjoint (U i) (U j) :=
      disjoint_left.mpr fun _ hx hy ↦
        hx.2 (anti (show 2*i+2 ≤ 2*j by omega) (interior_subset hy.1))
    refine ⟨next G, F.val \ interior G.val, (hnext G 0).1.trans (hg 0).1, sdiff_subset,
      (hf _ F.property).1.sdiff isOpen_interior, disjoint_left.mpr fun _ hx hy ↦
        hx.2 (hi _ (next G).property _ G.property (hnext G 0) hy), U, fun i ↦ ?_,
      fun _ _ h ↦ h.lt_or_gt.elim disj fun e ↦ (disj e).symm⟩
    obtain ⟨x, hx, hx'⟩ := exists_of_ssubset (dec (2*i+1))
    refine ⟨isOpen_interior.sdiff (hf _ (A (2*i+2)).property).1, ⟨x, ?_, hx'⟩, ?_⟩
    · exact hi _ (A (2*i+1)).property _ (A (2*i)).property (dec _) hx
    exact fun _ hy ↦ ⟨anti (Nat.zero_le _) (interior_subset hy.1),
      fun h ↦ hy.2 ((hg (2*i+2)).1 (interior_subset h))⟩
  choose H D hH hD hd hsep hrow using step
  let A : ℕ → c := Nat.rec ⟨_, hn.choose_spec⟩ fun _ ↦ H
  have anti : Antitone fun i ↦ (A i).val := antitone_nat_of_succ_le fun i ↦ hH (A i)
  have disj {i j : ℕ} (h : i < j) : Disjoint (D (A i)) (D (A j)) :=
    (hsep _).mono_right ((hD _).trans (anti h))
  exact ⟨fun n ↦ D (A n), fun _ ↦ hd _, fun _ _ h ↦ h.lt_or_gt.elim disj fun e ↦
    (disj e).symm, fun _ ↦ hrow _⟩

/-- No compact-bounded nodec space can consist entirely of cut points. -/
theorem NodecSpace.not_cutPointSpace_of_compactBounded (h : NodecSpace X)
    (hb : CompactBoundedSpace X) : ¬ CutPointSpace X := by
  intro hc
  obtain ⟨F, hf, hd, hrow⟩ := CutPointSpace.disjoint_array hb
  exact h.no_disjoint_array hb F hf hd hrow

end TopologyByExample
