/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bohr.Label
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Tactic.Linarith

/-!
# Colouring a level in each prefix graph

This follows Sections 6.3 and 6.4 of *A Bohr recurrent set of integers with
a finitely colorable distance graph*, Hexagon 2612.01885v1 (Ryan Alweiss,
submitting contributor). Take the union of all prefix balls about centres
in one auxiliary component. Two such unions containing adjacent vertices
of the same positive level coincide. We may therefore choose a colouring
separately on each of these small sets. One further bit records a sign to
separate the suffix edges.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

private abbrev Bits := Bool × Bool × Bool × Bool

variable {X : Type} {E : X → X → Prop} {p T : ℕ}

private def patch (A P : X → X → Prop) (n : ℕ) (x : X) : Set X :=
  ⋃ u : {u // ∃ r, Reach A r x u}, {y | Reach P n u.val y}

private theorem patch_mem {A P : X → X → Prop} {n : ℕ} {x y : X} (h : Reach P n y x) :
    y ∈ patch A P n x :=
  Set.mem_iUnion.mpr ⟨⟨x,0,rfl⟩, h.symm⟩

private theorem patch_eq {A P : X → X → Prop} {n : ℕ} {x y : X} (h : A x y) :
    patch A P n x = patch A P n y := by
  have he : Reach A 1 x y := ⟨x,rfl,Or.inr (Or.inl h)⟩
  ext z
  simp only [patch, Set.mem_iUnion]
  constructor
  · rintro ⟨⟨a,r,ha⟩,hz⟩
    exact ⟨⟨a,1 + r,he.symm.trans ha⟩,hz⟩
  · rintro ⟨⟨a,r,ha⟩,hz⟩
    exact ⟨⟨a,1 + r,he.trans ha⟩,hz⟩

private theorem patch_small [Finite X] {A P : X → X → Prop} {n : ℕ} {x : X}
    (ha : Nat.card {u // ∃ r, Reach A r x u} ≤ T)
    (hb : ∀ u, Nat.card {y // Reach P n u y} ≤ T) :
    (patch A P n x).ncard ≤ T * T := by
  classical
  let S := {u // ∃ r, Reach A r x u}
  let _ := Fintype.ofFinite S
  have hS : Fintype.card S ≤ T := by rwa [← Nat.card_eq_fintype_card]
  refine (Set.ncard_iUnion_le_of_fintype (fun u : S ↦ {y | Reach P n u.val y})).trans ?_
  refine (Finset.sum_le_sum (g := fun _ ↦ T) (fun i _ ↦ hb i.val)).trans ?_
  simpa using Nat.mul_le_mul_right T hS

private theorem restrict_lift (h : LocalLift E p) (S : Set X) :
    LocalLift (fun x y : S ↦ E x.val y.val) p := by
  have proj (x y : S) (m : ℕ) (hxy : Reach (fun a b : S ↦ E a.val b.val) m x y) :
      Reach E m x.val y.val := by
    induction m generalizing y with
    | zero => exact congrArg Subtype.val (show x = y from hxy)
    | succ m ih =>
      obtain ⟨a,ha,he⟩ := hxy
      refine ⟨_,ih a ha,?_⟩
      exact he.imp (congrArg Subtype.val) id
  intro x
  obtain ⟨f,hf⟩ := h x.val
  exact ⟨fun y ↦ f y.val, fun y z hy hz ↦ hf _ _ (proj _ _ _ hy) (proj _ _ _ hz)⟩

private theorem on_patches [Finite X] (hl : LocalLift E (p ^ 3))
    (hsmall : ∀ (Y : Type) [Fintype Y] (r : Y → Y → Prop), Fintype.card Y ≤ T * T →
      LocalLift r (p ^ 3) → ∃ c : Y → Bits, ∀ x y, r x y → c x ≠ c y) (S : Set X) :
    ∃ c : X → Bits, S.ncard ≤ T * T → ∀ x ∈ S, ∀ y ∈ S, E x y → c x ≠ c y := by
  classical
  by_cases h : S.ncard ≤ T * T
  · let _ := Fintype.ofFinite S
    have hs : Fintype.card S ≤ T * T := by rw [← Nat.card_eq_fintype_card]; exact h
    obtain ⟨g,hg⟩ := hsmall S _ hs (restrict_lift hl S)
    refine ⟨fun x ↦ if hx : x ∈ S then g ⟨x,hx⟩ else default, fun _ x hx y hy he ↦ ?_⟩
    simpa only [dite_eq_left hx,dite_eq_left hy] using hg ⟨x,hx⟩ ⟨y,hy⟩ he
  exact ⟨fun _ ↦ default, fun hh ↦ (h hh).elim⟩


variable {n : ℕ} {V : Fin n → Type} [∀ i, AddCommGroup (V i)] [∀ i, Finite (V i)]

/-- The auxiliary components and their prefix balls may both be as large as T.
It suffices to colour graphs of size at most T squared. -/
public theorem colour_slices (hn : 0 < n) (B : ∀ i, Finset (V i))
    (F : Fin n → ((i : Fin n) → V i) → ℝ) (R : ℝ) (hr : 0 < R)
    (hs : ∀ i : Fin n, ∀ v w, IntervalEdge B (i.val + 1) n v w → |F i v + F i w| < R)
    (ha : ∀ k : Fin n, 0 < k.val → ∀ u,
      Nat.card {v // ∃ r, Reach (Aux B F R k) r u v} ≤ T)
    (hb : ∀ u, ∀ k : Fin n, Nat.card {v // Reach (IntervalEdge B 0 k.val) n u v} ≤ T)
    (hl : LocalLift (IntervalEdge B 0 n) (p ^ 3))
    (hsmall : ∀ (Y : Type) [Fintype Y] (r : Y → Y → Prop), Fintype.card Y ≤ T * T →
      LocalLift r (p ^ 3) → ∃ c : Y → Bool × Bool × Bool × Bool, ∀ x y, r x y → c x ≠ c y) :
    ∃ (t : ((i : Fin n) → V i) → Fin n) (h : ((i : Fin n) → V i) → Fin 32),
      ∀ i, ∀ s ∈ B i, ∀ v : (j : Fin n) → V j,
        let w := v + Pi.single i s
        (t v).val ≤ (t w).val + 1 ∧ (t w).val ≤ (t v).val + 1 ∧
        (t v = t w → t v ≠ i → h v ≠ h w) := by
  classical
  obtain ⟨t,ht,hsgn,hnear⟩ := levels hn hr hs
  have hcent (v : (j : Fin n) → V j) : ∃ u, 0 < (t v).val →
      Center B F R (t v) u ∧ Reach (IntervalEdge B 0 (t v).val) n v u := by
    by_cases h : 0 < (t v).val
    · obtain ⟨u,hu⟩ := hnear v h
      exact ⟨u,fun _ ↦ hu⟩
    exact ⟨v,fun hh ↦ (h hh).elim⟩
  choose u hu using hcent
  let P (v : (j : Fin n) → V j) :=
    patch (Aux B F R (t v)) (IntervalEdge B 0 (t v).val) n (u v)
  choose c hc using on_patches hl hsmall
  let a : Bits × Bool ≃ Fin 32 := Fintype.equivFinOfCardEq (by simp [Bits])
  refine ⟨t,fun v ↦ a (c (P v) v, decide (0 ≤ F (t v) v)), ?_⟩
  intro i s hsi v w
  have he : IntervalEdge B 0 n v w := ⟨i,Nat.zero_le _,i.isLt,s,hsi,rfl⟩
  refine ⟨(ht v w he).1,(ht v w he).2,?_⟩
  intro heq hne hec
  obtain ⟨hc',hbit⟩ := Prod.mk.inj (a.injective hec)
  rcases lt_or_gt_of_ne hne with hi | hi
  · apply hsgn v w heq ⟨i,hi,i.isLt,s,hsi,rfl⟩
    rw [← heq] at hbit
    simpa using hbit
  have hk : 0 < (t v).val := by omega
  obtain ⟨h1,h2⟩ := hu v hk
  obtain ⟨h3,h4⟩ := hu w (heq ▸ hk)
  rw [← heq] at h3 h4
  have hadj : Reach (IntervalEdge B 0 (t v).val) 1 v w :=
    ⟨v,rfl,Or.inr (Or.inl ⟨i,Nat.zero_le _,hi,s,hsi,rfl⟩)⟩
  have huvw : Aux B F R (t v) (u v) (u w) :=
    ⟨h1,h3,((h2.symm.trans hadj).trans h4).mono (by omega)⟩
  have hP : P v = P w := by
    unfold P
    rw [← heq]
    exact patch_eq huvw
  have hw : w ∈ P w := patch_mem (hu w (heq ▸ hk)).2
  rw [← hP] at hc' hw
  exact hc _ (patch_small (ha _ hk (u v)) (fun z ↦ hb z (t v)))
    v (patch_mem h2) w hw he hc'

end
end TopologyByExample.OpenProblems.Solutions.Bohr
