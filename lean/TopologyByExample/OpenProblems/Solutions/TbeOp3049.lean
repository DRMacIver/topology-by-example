/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.GroupTheory.FreeGroup.Reduce

/-!
# Homogeneous spaces as quotients of left-topological groups

We answer the left-topological part of Arhangel'skii and van Mill's Problem 13.13
in *Topological Homogeneity* (TBE-OP-3049). The argument works under the Hausdorff
separation axiom. Take a free group acting transitively by homeomorphisms, and
give it a topology using the orbit map and the first letters of translated words.
This makes the generators a continuous section of the open orbit map.

For a related representation with a discrete stabilizer, see the introduction
to T. Banakh, *A homogeneous first-countable zero-dimensional compactum failing
to be a left-topological group*, citing Protasov and Vasil'eva. The construction
here is independent and uses a free group.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Topology TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress3Part1

namespace TopologyByExample.OpenProblems.LeftCosetRepresentation

variable {X : Type}

section Words

open FreeGroup

variable [DecidableEq X]

/-- Read the label if the first letter is positive. The empty word and words
starting with an inverse receive the same extra value. -/
private def firstLabel : List (X × Bool) → X ⊕ Unit
  | a :: _ => if a.2 then .inl a.1 else .inr ()
  | [] => .inr ()

/-- The first-letter observable on reduced words. -/
private def readWord (g : FreeGroup X) : X ⊕ Unit :=
  firstLabel g.toWord

/-- Appending one generator can cancel the entire word only if it consists of
a single negative letter. In that case both values are the extra point. -/
private theorem readWord_mul_of {g : FreeGroup X} (hg : g ≠ 1) (x : X) :
    readWord (g * of x) = readWord g := by
  unfold readWord
  rw [of, toWord_mul_mk_eq]
  cases hw : g.toWord with
  | nil => exact (hg (toWord_eq_nil_iff.mp hw)).elim
  | cons a w =>
    split_ifs with h
    · cases w with
      | nil =>
        rw [List.getLast?_singleton, Option.some.injEq] at h
        subst a
        rfl
      | cons b w =>
        rw [List.dropLast_cons_cons]
        rfl
    · rw [List.concat_eq_append, List.cons_append]
      rfl

/-- Multiplying by the inverse of the first letter detects a negative start. -/
private theorem separate_one {g : FreeGroup X} (hg : g ≠ 1) :
    ∃ k : FreeGroup X, readWord k ≠ readWord (k * g) := by
  cases hw : g.toWord with
  | nil => exact (hg (toWord_eq_nil_iff.mp hw)).elim
  | cons a w =>
    rcases a with ⟨x, _ | _⟩
    · refine ⟨of x, ?_⟩
      have hr := isReduced_toWord (x := g)
      rw [hw] at hr
      unfold readWord
      rw [toWord_of, of, toWord_mk_mul_eq, hw, ite_eq_left (by rfl), List.tail_cons]
      cases w with
      | nil => simp [firstLabel]
      | cons b w =>
        rcases b with ⟨y, _ | _⟩
        · simp [firstLabel]
        · have hxy : x ≠ y := fun h => Bool.false_ne_true ((List.isChain_cons_cons.mp hr).1 h)
          simp [firstLabel, hxy]
    · refine ⟨1, ?_⟩
      simp [readWord, hw, firstLabel]

/-- All left translates of the observable together distinguish group elements. -/
private theorem reads_injective :
    Function.Injective (fun g : FreeGroup X => fun k => readWord (k * g)) := by
  intro a b h
  by_contra hab
  obtain ⟨k, hk⟩ := separate_one (g := a⁻¹ * b) (mt inv_mul_eq_one.mp hab)
  exact hk (by simpa only [mul_assoc, inv_mul_cancel, mul_one] using congrFun h (k * a⁻¹))

end Words

variable [TopologicalSpace X]

/-- A continuous section of an orbit map moves by left translations to give
a section through every group element. In particular the orbit map is open. -/
private theorem orbit_isOpenMap {G : Type} [Group G] [TopologicalSpace G]
    (hl : IsLeftTopologicalGroup G) (o : X) (ρ : G →* (X ≃ₜ X))
    (s : X → G) (hs : Continuous s) (hso : ∀ x, ρ (s x) o = x) :
    IsOpenMap (fun g => ρ g o) := by
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨u, hu, rfl⟩
  let g := u * (s o)⁻¹
  let V := (fun x => g * s x) ⁻¹' U
  have hv : IsOpen V := hU.preimage ((hl g).comp hs)
  have hgo : g * s o = u := inv_mul_cancel_right _ _
  refine ⟨ρ g '' V, ?_, (ρ g).isOpenMap _ hv, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨g * s x, hx, by simp only [map_mul, Homeomorph.mul_apply, hso]⟩
  · refine ⟨o, show g * s o ∈ U from hgo.symm ▸ hu, ?_⟩
    simpa only [map_mul, Homeomorph.mul_apply, hso] using congrArg (fun a => ρ a o) hgo

/-- A nonempty homogeneous Hausdorff space is an open coset quotient of a
Hausdorff left-topological free group. The generator map is a continuous section. -/
public theorem exists_open_presentation [Nonempty X] [T2Space X] (h : IsHomogeneousSpace X) :
    ∃ _ : TopologicalSpace (FreeGroup X), T2Space (FreeGroup X) ∧
      IsLeftTopologicalGroup (FreeGroup X) ∧
      ∃ (H : Subgroup (FreeGroup X)) (q : FreeGroup X → X),
        IsClosed (H : Set (FreeGroup X)) ∧ IsOpenMap q ∧ IsQuotientMap q ∧
        Continuous (FreeGroup.of : X → FreeGroup X) ∧ Function.RightInverse FreeGroup.of q ∧
        ∀ a b, q a = q b ↔ a⁻¹ * b ∈ H := by
  classical
  obtain ⟨o⟩ := ‹Nonempty X›
  choose f hf using h o
  let ρ := FreeGroup.lift f
  let q : FreeGroup X → X := fun g => ρ g o
  have hq (x) : q (FreeGroup.of x) = x := by
    simp only [q, ρ, FreeGroup.lift_apply_of, hf]
  let e : FreeGroup X → X × (FreeGroup X → X ⊕ Unit) :=
    fun g => (q g, fun k => readWord (k * g))
  have he : Function.Injective e := fun _ _ hab => reads_injective (congrArg Prod.snd hab)
  let _ : TopologicalSpace (FreeGroup X) := induced e inferInstance
  have hem : IsEmbedding e := .induced he
  have hc : Continuous q := hem.continuous.fst
  have hl : IsLeftTopologicalGroup (FreeGroup X) := by
    intro g
    apply hem.continuous_iff.mpr
    change Continuous (fun u => (ρ (g * u) o, fun k => readWord (k * (g * u))))
    simp only [map_mul, Homeomorph.mul_apply, ← mul_assoc]
    exact ((ρ g).continuous.comp hc).prodMk
      (continuous_pi fun k => (continuous_apply (k * g)).comp hem.continuous.snd)
  have hs : Continuous (FreeGroup.of : X → FreeGroup X) := by
    apply hem.continuous_iff.mpr
    change Continuous (fun x => (q (FreeGroup.of x), fun k => readWord (k * FreeGroup.of x)))
    simp only [hq]
    refine continuous_id.prodMk (continuous_pi fun k => ?_)
    by_cases hk : k = 1
    · subst k
      simp only [one_mul]
      exact continuous_inl
    · simp only [readWord_mul_of hk]
      exact continuous_const
  have ho : IsOpenMap q := orbit_isOpenMap hl o ρ _ hs hq
  have hcos (a b) : q a = q b ↔ q (a⁻¹ * b) = o := by
    simp only [q, map_mul, map_inv, Homeomorph.mul_apply, Homeomorph.inv_apply,
      Homeomorph.symm_apply_eq]
    exact eq_comm
  let H : Subgroup (FreeGroup X) :=
    { carrier := q ⁻¹' {o}
      mul_mem' := by
        intro a b ha hb
        change q b = o at hb
        change ρ (a * b) o = o
        rw [map_mul, Homeomorph.mul_apply, show ρ b o = o from hb]
        exact ha
      one_mem' := by simp [q]
      inv_mem' := by
        intro a ha
        change ρ a⁻¹ o = o
        rw [map_inv, Homeomorph.inv_apply, Homeomorph.symm_apply_eq]
        exact Eq.symm ha }
  exact ⟨_, hem.t2Space, hl, H, q, isClosed_singleton.preimage hc, ho,
    ho.isQuotientMap hc (fun x => ⟨_, hq x⟩), hs, hq, hcos⟩

/-- The left-topological part of Arhangel'skii and van Mill's Problem 13.13. -/
public theorem homogeneousTychonoffCosetOfLeftTopologicalGroup :
    HomogeneousTychonoffCosetOfLeftTopologicalGroup := by
  intro X _ _ _ h
  obtain ⟨t, h₂, hl, H, q, hH, _, hq, _, _, hf⟩ := exists_open_presentation h
  exact ⟨FreeGroup X, inferInstance, t, h₂, hl, H, q, hH, hq, hf⟩

end TopologyByExample.OpenProblems.LeftCosetRepresentation
