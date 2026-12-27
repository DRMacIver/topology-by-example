/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsModel
import Mathlib.Tactic

/-!
# Sections near the tagged interval

The labels in the second row are chosen first, simultaneously for every sequence
of ordinary labels in the first row. Compactness of the passive tail then allows
the first row to be filled in using only a countable dense set. This uses the
section method of Lucas Wiman's dimension gap construction.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Tagged

variable {s r : Row} {A B : Alphabet} {d : ℕ → C} {F : Set (Box × Box)}

private theorem ordinary (hB : Avoids B) : ∃ c, B.read c = none := by
  obtain ⟨c, hc, -⟩ := hB (fun _ : Unit ↦ (0, default, default)) (fun _ ↦ ∅)
    (fun _ ↦ isClosed_empty) (by simp)
  exact ⟨c, hc⟩

private theorem second_step
    (sep : ∀ n m, Disjoint (frontier (s.U n)) (frontier (r.U m)))
    (hd : ∀ i, A.read (d i) = none) (hB : Avoids B)
    (hf : IsClosed F) (hm : Disjoint F (model s r A B))
    (n : ℕ) (b : Seq) (hb : ∀ j, B.read (b j) = none) :
    ∃ c, B.read c = none ∧ ∀ t ∈ frontier (r.U n), ∀ (u : ℕ → ℕ) (k : Seq),
      (s.atHeight t (d ∘ u), r.atHeight t (fill b n c k)) ∉ F := by
  classical
  rcases (frontier (r.U n)).eq_empty_or_nonempty with he | he
  · obtain ⟨c, hc⟩ := ordinary hB
    exact ⟨c, hc, by simp [he]⟩
  let I := ↥(frontier (r.U n)) × (Fin (n + 1) → ℕ)
  have := (r.fin n).to_subtype
  have := he.to_subtype
  let v (i : I) (w : ℕ → ℕ) (j : ℕ) := if h : j < n + 1 then i.2 ⟨j, h⟩ else w j
  let p (i : I) := tag n i.1.val b (d ∘ v i 0)
  have hp (i : I) (w : ℕ → ℕ) : p i = tag n i.1.val b (d ∘ v i w) := by
    have h : take (n + 1) (d ∘ v i 0) = take (n + 1) (d ∘ v i w) := by
      funext j
      by_cases h : j < n + 1 <;>
        simp only [take, v, Function.comp_apply, h, dite_true, ite_true, ite_false]
    simp only [p, tag, h]
  let g (i : I) (x : C × Tail) :=
    (s.atHeight i.1.val (d ∘ v i x.2.1), r.atHeight i.1.val (fill b n x.1 x.2.2))
  have hg (i : I) : Continuous (g i) := by
    refine ((s.continuous_list i.1.val d).comp ?_).prodMk
      ((r.continuous_fill i.1.property b).comp (continuous_fst.prodMk continuous_snd.snd))
    refine continuous_pi fun j ↦ ?_
    unfold v
    split_ifs
    · exact continuous_const
    · exact (continuous_apply j).comp continuous_snd.fst
  obtain ⟨c, hc, hx⟩ := hB p (fun i ↦ g i ⁻¹' F) (fun i ↦ hf.preimage (hg i)) (by
    rintro i c ⟨w, k⟩ h h'
    rw [hp i w] at h'
    exact disjoint_left.mp hm h ⟨_, _, _,
      s.legal_of_off _ (fun j ↦ hd (v i w j))
        (fun j hj ↦ disjoint_left.mp (sep j n) hj i.1.property),
      r.legal_fill _ k hb i.1.property h', rfl⟩)
  refine ⟨c, hc, fun t ht u k ↦ ?_⟩
  let i : I := (⟨t, ht⟩, fun j ↦ u j)
  have heq : v i u = u := by
    funext j
    unfold v
    split <;> rfl
  have h := hx i (u, k)
  change (s.atHeight t (d ∘ v i u), r.atHeight t (fill b n c k)) ∉ F at h
  rwa [heq] at h

private theorem first_step
    (sep : ∀ n m, Disjoint (frontier (s.U n)) (frontier (r.U m)))
    (hd : ∀ i, A.read (d i) = none) (hd' : DenseRange d)
    (he : ∀ p, Dense {c | A.read c = some p})
    (hf : IsClosed F) (hm : Disjoint F (model s r A B))
    (b : Seq) (hb : ∀ j, B.read (b j) = none) (n : ℕ) (u : ℕ → ℕ) :
    ∃ i, ∀ t ∈ frontier (s.U n), ∀ k : Seq,
      (s.atHeight t (fill (d ∘ u) n (d i) k), r.atHeight t b) ∉ F := by
  let I := ↥(frontier (s.U n))
  have := (s.fin n).to_subtype
  let g (t : I) (x : C × Seq) :=
    (s.atHeight t.val (fill (d ∘ u) n x.1 x.2), r.atHeight t.val b)
  let U (t : I) := (Prod.fst '' (g t ⁻¹' F))ᶜ
  have ho (t : I) : IsOpen (U t) :=
    (isClosedMap_fst_of_compactSpace _ (hf.preimage
      ((s.continuous_fill t.property (d ∘ u)).prodMk continuous_const))).isOpen_compl
  have hden (t : I) : Dense (U t) := by
    refine (he (tag n t.val (d ∘ u) b)).mono ?_
    rintro c hc ⟨⟨_, k⟩, hk, rfl⟩
    exact disjoint_left.mp hm hk ⟨_, _, _,
      s.legal_fill _ k (fun j ↦ hd (u j)) t.property hc,
      r.legal_of_off _ hb (fun j ↦ disjoint_left.mp (sep n j) t.property), rfl⟩
  obtain ⟨_, hi, ⟨i, rfl⟩⟩ :=
    (show Dense (range d) from hd').inter_open_nonempty _
      (isOpen_iInter_of_finite ho) (dense_iInter_of_isOpen ho hden).nonempty
  exact ⟨i, fun t ht k hk ↦ mem_iInter.mp hi ⟨t, ht⟩ ⟨(d i, k), hk, rfl⟩⟩

/-- Every open set containing the model contains a section with constant labels. -/
theorem section_exists
    (sep : ∀ n m, Disjoint (frontier (s.U n)) (frontier (r.U m)))
    (hd : ∀ i, A.read (d i) = none) (hd' : DenseRange d)
    (he : ∀ p, Dense {c | A.read c = some p}) (hB : Avoids B)
    (hf : IsClosed F) (hm : Disjoint F (model s r A B)) :
    ∃ a b : Seq, ∀ t, (s.atHeight t a, r.atHeight t b) ∉ F := by
  classical
  let D := {c // B.read c = none}
  have : Nonempty D := nonempty_subtype.mpr (ordinary hB)
  obtain ⟨v, hv⟩ := choose_seq (D := D) (fun n v c ↦
    ∀ t ∈ frontier (r.U n), ∀ (u : ℕ → ℕ) (k : Seq),
      (s.atHeight t (d ∘ u), r.atHeight t (fill (fun j ↦ (v j).val) n c.val k)) ∉ F)
    (fun n v ↦ by
      obtain ⟨c, hc, hx⟩ := second_step sep hd hB hf hm n (fun j ↦ (v j).val)
        (fun j ↦ (v j).property)
      exact ⟨⟨c, hc⟩, hx⟩)
  let b : Seq := fun j ↦ (v j).val
  have hb (j : ℕ) : B.read (b j) = none := (v j).property
  obtain ⟨u, hu⟩ := choose_seq _ (first_step sep hd hd' he hf hm b hb)
  refine ⟨d ∘ u, b, fun t ↦ ?_⟩
  by_cases ht : ∃ n, t ∈ frontier (r.U n)
  · obtain ⟨n, hn⟩ := ht
    obtain ⟨w, hw, h⟩ := hv n
    have e : fill (fun j ↦ (w j).val) n (v n).val b = b :=
      fill_eq (a := b) (fun j hj ↦ congrArg Subtype.val (hw j hj))
    have hx := h t hn u b
    rwa [e] at hx
  by_cases ht' : ∃ n, t ∈ frontier (s.U n)
  · obtain ⟨n, hn⟩ := ht'
    obtain ⟨w, hw, h⟩ := hu n
    have e : fill (d ∘ w) n (d (u n)) (d ∘ u) = d ∘ u :=
      fill_eq (a := d ∘ u) (fun j hj ↦ congrArg d (hw j hj))
    have hx := h t hn (d ∘ u)
    rwa [e] at hx
  exact fun h ↦ disjoint_left.mp hm h ⟨t, _, _, s.legal_of_off _ (fun j ↦ hd (u j))
    (fun j hj ↦ ht' ⟨j, hj⟩), r.legal_of_off _ hb (fun j hj ↦ ht ⟨j, hj⟩), rfl⟩

end TopologyByExample.OpenProblems.Resolved.Tagged
