/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeGeneric

/-!
# Control of the discrete coordinates at generic points

If a discrete coordinate had a new label, two distinct labels at earlier-stage
neighbourhoods would have to agree with it.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces.System

variable {c : Config} (s : System c)

/-- Assignments that include the guard neighbourhoods for all discrete coordinates. -/
structure Guards (F : Family) (P : Set Pt) : Prop extends s.Ready F P where
  /-- The assignment is made on the whole designated part. -/
  all : ∀ i, F.A i = P
  /-- At discrete coordinates the neighbourhood is earlier and respects labels. -/
  sep : ∀ i f, s.rule i = .sep f → ∀ x, dom (F.g i x) ⊆ Iio i ∧
    cell s.k (F.g i x) ⊆ {y | agrees f x y} ∧ F.label i x = (f x).getD x

/-- Combine guard neighbourhoods with a prescribed labelled neighbourhood assignment. -/
theorem guards (hn : ¬c.cuts) (P : Set Pt) (U : Pt → Set Pt)
    (ho : ∀ x, IsOpen[s.space] (U x)) (hm : ∀ x, x ∈ U x) (l : Pt → Pt) :
    ∃ F : Family, s.Guards F P ∧
      ∀ y x, F.label (b y) x = l x ∧ cell s.k (F.g (b y) x) ⊆ U x := by
  classical
  have aux (i : Idx) (x : Pt) :
      ∃ R : Box, R.Finite ∧ x ∈ cell s.k R ∧ s.Safe R ∧
        (∀ f, s.rule i = .sep f → dom R ⊆ Iio i ∧ cell s.k R ⊆ {y | agrees f x y}) ∧
        (∀ y, s.rule i = .base y → cell s.k R ⊆ U x) := by
    by_cases he : ∃ f, s.rule i = .sep f
    · obtain ⟨f, hf⟩ := he
      have hv := s.valid i
      rw [hf] at hv
      obtain ⟨W, hw, hx, hh⟩ := hv.2 x
      obtain ⟨R, hr, hd, hm, ha, hR⟩ :=
        s.refine_open hn (D := Iio i) (fun _ ht _ hj => lt_trans hj ht) hw hx
      refine ⟨R, hr, hm, ha, fun g hg => ?_, fun _ e => by rw [hf] at e; contradiction⟩
      cases hf.symm.trans hg
      exact ⟨hd, hR.trans hh⟩
    · obtain ⟨R, hr, _, hx, ha, hR⟩ :=
        s.refine_open hn (D := univ) (fun _ _ _ _ => mem_univ _) (ho x) (hm x)
      exact ⟨R, hr, hx, ha, fun f hf => (he ⟨f, hf⟩).elim, fun _ _ => hR⟩
  choose g hg hcen hsafe hsep hbase using aux
  let lab (i : Idx) (x : Pt) :=
    match s.rule i with
    | .sep f => (f x).getD x
    | _ => l x
  let F : Family := ⟨fun _ => P, g, lab, hg⟩
  refine ⟨F, ⟨⟨fun _ => Subset.rfl, hcen, hsafe⟩, fun _ => rfl, ?_⟩, fun y x => ?_⟩
  · intro i f hf x
    exact ⟨(hsep i x f hf).1, (hsep i x f hf).2, by simp [F, lab, hf]⟩
  · exact ⟨by simp [F, lab, s.base], hbase _ _ y (s.base y)⟩

variable {s} {F : Family} {P : Set Pt}

/-- The new discrete labels cannot occur on model coordinates. -/
theorem Guards.small (h : s.Guards F P) (d : s.Scheme F P) {z : Pt}
    (hz : d.Generic z) (hp : z ∈ P) (he : ∀ i ∈ d.M, (free i z).2 = none) :
    ∀ i ∈ d.M, ∀ u, (s.k i z).2 = some u → b u ∈ d.M := by
  intro i
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    intro hi u hu
    rw [s.value] at hu
    cases e : s.rule i <;> simp only [e, evaluate, he i hi, Option.or_none] at hu
    case base => contradiction
    case pos => contradiction
    case cut => contradiction
    case sep f =>
      by_contra hn
      have hg := h.sep i f e
      have hm : z ∈ F.A i := (h.all i).symm ▸ hp
      have hl : b (F.label i z) ∉ d.M := by simpa [(hg z).2.2, hu] using hn
      obtain ⟨y, hy, hy'⟩ := d.repeatAt h.toReady hi hz hm hl
        (fun j hj => ih j ((hg z).1 hj))
      have eq (n : ℕ) : (F.label i ∘ y) n = u := by
        have hh := (hg (y n)).2.1 (hy' n).2 u hu
        simp [(hg (y n)).2.2, hh]
      exact Nat.zero_ne_one (hy ((eq 0).trans (eq 1).symm))

/-- Prescribe zero throughout the model while meeting all petal prescriptions. -/
theorem Scheme.zero (d : s.Scheme F P) (t : Option Pt) (S : Set Pt) (hs : S.Countable) :
    ∃ z, tag z = t ∧ (∀ x ∈ S, x < z) ∧
      (∀ i ∈ d.C, i ∉ d.M → free i z = d.v i) ∧ (∀ i ∈ d.M, free i z = (0, none)) := by
  classical
  obtain ⟨z, ht, hz, he⟩ := realize d.C d.count
    (fun i => if i ∈ d.M then (0, none) else d.v i) t S hs
  exact ⟨z, ht, hz, fun i hi hn => (he i hi).trans (ite_eq_right hn),
    fun i hi => (he i (d.sub hi)).trans (ite_eq_left hi)⟩

end TopologyByExample.OpenProblems.Resolved.CodedSpaces.System
