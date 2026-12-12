/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Gluing
public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.TateDescent
public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.TateSingle
public import Mathlib.Data.Finset.Card

/-!
# A uniform filtration bound for a finite union of squares

Induct on the size of the cover. At each step solve the problem separately
on the last patch and on the union of the others. Then solve it once more on
the overlap, with the cover by the pairwise intersections. This gives one
bound for all degrees and all input cocycles.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} {C : Complex I} {Q R : Finset (Set I)} {r u : ℕ}
  {Φ K L : I → I → F} {f g : I → F}

private theorem Fits.local_eq (h : C.Fits Q r Φ f K) {s : Set I} (hs : s ∈ Q)
    (hc : C.Closed s) (hf : ∀ i ∈ s, g i = f i)
    (hk : ∀ i ∈ s, ∀ j ∈ s, L i j = K i j) :
    (∀ i ∈ s, C.d g i = 0) ∧
    (∀ i ∈ s, ∀ j ∈ s, Φ i j = g i * g j + C.delta L i j) := by
  constructor
  · intro i hi
    exact (C.d_congr (fun j hj ↦ hf j (hc _ hi j hj))).trans (h.cycle s hs i hi)
  · intro i hi j hj
    rw [hf i hi, hf j hj, C.delta_congr hc hk hi hj, h.eq s hs i hi j hj]

open scoped Classical in
/-- Representatives agreeing on each overlap glue without a further degree cost. -/
theorem Fits.join (h : C.Fits Q r Φ f K) {s : Set I} (h' : C.Fits {s} r Φ g L)
    (hQ : ∀ t ∈ Q, C.Closed t) (hc : C.Closed s)
    (hf : ∀ t ∈ Q, ∀ i ∈ t ∩ s, f i = g i)
    (hk : ∀ t ∈ Q, ∀ i ∈ t ∩ s, ∀ j ∈ t ∩ s, K i j = L i j) :
    ∃ F' M, C.Fits (insert s Q) r Φ F' M := by
  let F' := fun i ↦ if i ∈ s then g i else f i
  let M := fun i j ↦ if i ∈ s ∧ j ∈ s then L i j else K i j
  have he (t) (ht : t ∈ insert s Q) :
      (∀ i ∈ t, C.d F' i = 0) ∧
      (∀ i ∈ t, ∀ j ∈ t, Φ i j = F' i * F' j + C.delta M i j) := by
    rcases Finset.mem_insert.mp ht with rfl | ht'
    · exact h'.local_eq (Finset.mem_singleton_self _) hc
        (fun _ hi ↦ ite_eq_left hi) (fun _ hi _ hj ↦ ite_eq_left ⟨hi, hj⟩)
    refine h.local_eq ht' (hQ t ht') ?_ ?_
    · intro i hi
      unfold F'
      split
      · rename_i his
        exact (hf t ht' i ⟨hi, his⟩).symm
      rfl
    · intro i hi j hj
      unfold M
      split
      · rename_i his
        exact (hk t ht' i ⟨hi, his.1⟩ j ⟨hj, his.2⟩).symm
      rfl
  refine ⟨F', M, ?_, ?_, fun t ht ↦ (he t ht).1, fun t ht ↦ (he t ht).2⟩
  · intro i hi
    simp [F', h.f_bound i hi, h'.f_bound i hi]
  · intro i j hij
    simp [M, h.k_bound i j hij, h'.k_bound i j hij]

private theorem splits_fit (h : C.Splits Q r) (q : ℕ)
    (hb : ∀ i j, q < C.deg i + C.deg j → Φ i j = 0)
    (hd : ∀ t ∈ Q, ∀ i ∈ t, ∀ j ∈ t, C.delta Φ i j = 0) :
    ∃ f K, C.Fits Q (q + r) Φ f K := by
  obtain ⟨f, K, h₁, h₂, h₃, h₄⟩ := h Φ q hb hd
  exact ⟨f, K, h₁, h₂, h₃, h₄⟩

open scoped Classical in
/-- One induction step for the cover. -/
theorem splits_insert {Good : Set I → Prop} (hc : ∀ s, Good s → C.Closed s)
    (hinter : ∀ s t, Good s → Good t → Good (s ∩ t)) (hinj : C.Detects Good)
    {s : Set I} (hs : Good s) (hQ : ∀ t ∈ Q, Good t)
    (h₁ : C.Splits Q r) (h₂ : C.Splits {s} 0)
    (h₃ : C.Splits (Q.image (fun t ↦ t ∩ s)) u) :
    C.Splits (insert s Q) (r + u + 2) := by
  let P := Q.image (fun t ↦ t ∩ s)
  have hP (t) (ht : t ∈ P) : Good t := by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp ht
    exact hinter _ _ (hQ _ ha) hs
  have hsub (t) (ht : t ∈ P) : ∃ a ∈ Q, ∃ b ∈ ({s} : Finset _), t ⊆ a ∩ b := by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp ht
    exact ⟨a, ha, s, Finset.mem_singleton_self _, Set.Subset.rfl⟩
  intro Φ q hb hd
  obtain ⟨f, K, hA⟩ := splits_fit h₁ q hb
    (fun t ht ↦ hd t (Finset.mem_insert_of_mem ht))
  obtain ⟨g, L, hB⟩ := splits_fit h₂ q hb (by
    intro t ht
    obtain rfl := Finset.mem_singleton.mp ht
    exact hd _ (Finset.mem_insert_self _ _))
  have hB' := hB.mono (show q + 0 ≤ q + r from by omega)
  obtain ⟨f', K', hA', he⟩ := hA.match_cocycles hB' hinj P hP hsub
  obtain ⟨f'', K'', hA'', he', hk⟩ := hA'.match_primitives hB' h₃ hsub he
  have hm (t) (ht : t ∈ Q) : t ∩ s ∈ P := Finset.mem_image_of_mem _ ht
  obtain ⟨F', M, h⟩ := hA''.join (hB'.mono (by omega)) (fun t ht ↦ hc t (hQ t ht))
    (hc _ hs) (fun t ht ↦ he' _ (hm t ht)) (fun t ht ↦ hk _ (hm t ht))
  rw [show q + r + u + 2 = q + (r + u + 2) by omega] at h
  exact ⟨F', M, h.f_bound, h.k_bound, h.cycle, h.eq⟩

/-- Split a bounded cocycle over finitely many patches, with a degree cost
depending only on the family. -/
theorem exists_splits_of_singleton (C : Complex I)
    (hsingle : ∀ s : Set I, C.Closed s → C.Splits {s} 0)
    (Good : Set I → Prop) (hc : ∀ s, Good s → C.Closed s)
    (hinter : ∀ s t, Good s → Good t → Good (s ∩ t)) (hinj : C.Detects Good)
    (Q : Finset (Set I)) (hQ : ∀ s ∈ Q, Good s) : ∃ b : ℕ, C.Splits Q b := by
  classical
  induction Q using WellFounded.induction (measure Finset.card).wf with
  | h Q ih =>
    rcases Q.eq_empty_or_nonempty with rfl | hne
    · exact ⟨0, fun _ _ _ _ ↦ ⟨0, 0, by simp⟩⟩
    obtain ⟨s, hs⟩ := hne
    let A := Q.erase s
    have ha : A.card < Q.card := Finset.card_erase_lt_of_mem hs
    have hA (t) (ht : t ∈ A) : Good t := hQ t (Finset.mem_of_mem_erase ht)
    obtain ⟨r, hr⟩ := ih A ha hA
    let P := A.image (fun t ↦ t ∩ s)
    have hp : P.card < Q.card := Finset.card_image_le.trans_lt ha
    have hP (t) (ht : t ∈ P) : Good t := by
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp ht
      exact hinter _ _ (hA _ ha) (hQ _ hs)
    obtain ⟨u, hu⟩ := ih P hp hP
    have h := splits_insert hc hinter hinj (hQ _ hs) hA hr (hsingle _ (hc _ (hQ _ hs))) hu
    rw [show insert s A = Q from Finset.insert_erase hs] at h
    exact ⟨_, h⟩


/-- A single square requires no filtration allowance. -/
theorem splits_singleton (C : Complex I) (s : Set I) (hs : C.Closed s) :
    C.Splits {s} 0 := by
  obtain ⟨H⟩ := C.exists_lift s
  exact H.splits_of_pp hs (H.split_pp hs)

/-- The bounded external square splitting for finite families of patches. -/
theorem exists_splits (C : Complex I) (Good : Set I → Prop)
    (hc : ∀ s, Good s → C.Closed s) (hinter : ∀ s t, Good s → Good t → Good (s ∩ t))
    (hinj : C.Detects Good) (Q : Finset (Set I)) (hQ : ∀ s ∈ Q, Good s) :
    ∃ b : ℕ, C.Splits Q b :=
  C.exists_splits_of_singleton C.splits_singleton Good hc hinter hinj Q hQ

end TopologyByExample.OpenProblems.Schauder.Tate.Complex
