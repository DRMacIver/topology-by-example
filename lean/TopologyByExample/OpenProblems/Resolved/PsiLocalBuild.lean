/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiLocal
import TopologyByExample.OpenProblems.Resolved.PsiCover
import TopologyByExample.OpenProblems.Resolved.PsiPacking
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Choose

/-!
# Local families on a compact piece relative to an old piece

Map the union of the two compact pieces into a product by evaluating
all functions vanishing on the old piece. Include the zero vector even
if the old piece is empty. This compact image realizes the quotient we need.
Pull back uniform approximants after subtracting their values at zero,
record these values in the auxiliary real, and extend by Tietze.

This file was written by Codex (OpenAI’s GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem compare {a b c d δ : ℝ} (h₁ : |a - b| ≤ δ / 2)
    (h₂ : |c - d| ≤ δ / 2) : |a - c - (b - d)| ≤ δ := by
  rw [abs_le] at h₁ h₂ ⊢
  constructor <;> linarith

private theorem pull [NormalSpace X] {H K : Set X} (hc : IsClosed (H ∪ K))
    (q : (H ∪ K : Set X) → Y) (hq : Continuous q) (o : Y)
    (ho : ∀ x : (H ∪ K : Set X), x.val ∈ H → q x = o)
    (hs : ∀ y, y = o ∨ y ∈ range q)
    (hf : ∀ r : CpSpace X, (∀ x ∈ H, r.val x = 0) →
      ∃ g : CpSpace Y, g.val o = 0 ∧ ∀ x : (H ∪ K : Set X), g.val (q x) = r.val x.val)
    (P : Family Y Unit) (hu : P.H () = univ) (hp : Packed P) :
    Nonempty (Local H K) := by
  let f := P.eval ()
  let code (d : P.D ()) := (f d).val o
  have ext (d : P.D ()) : ∃ e : CpSpace X, ∀ x : (H ∪ K : Set X),
      e.val x.val = (f d).val (q x) - code d := by
    let v : C(↥(H ∪ K : Set X), ℝ) :=
      ⟨fun x ↦ (f d).val (q x) - code d,
        ((f d).property.comp hq).sub continuous_const⟩
    obtain ⟨g, hg⟩ := v.exists_restrict_eq hc
    exact ⟨⟨g, g.continuous⟩, fun x ↦ DFunLike.congr_fun hg x⟩
  choose e he using ext
  choose s hs' using fun y : range q ↦ (show ∃ x, q x = y.val from y.property)
  let V (d : P.D ()) := (Subtype.val : range q → Y) ⁻¹' P.tests () d
  let T (d : P.D ()) := (fun y ↦ (s y).val) '' V d
  have all (y : Y) : y ∈ P.H () := hu.symm ▸ mem_univ y
  refine ⟨⟨P.D (), e, ?_, T, ?_, ?_, code, ?_, ?_, ?_⟩⟩
  · intro d x hx
    let z : (H ∪ K : Set X) := ⟨x, Or.inl hx⟩
    exact (he d z).trans (by rw [ho z hx]; exact sub_self _)
  · intro d
    have hv : (V d).Countable :=
      (P.tests_countable () d).preimage Subtype.val_injective
    exact hv.image _
  · rintro d x ⟨y, _, rfl⟩
    exact (s y).property
  · intro d d' hc' ht
    apply P.detect
    intro y hy
    rcases hs y with rfl | h
    · exact hc'
    let z : range q := ⟨y, h⟩
    have ez : (e d).val (s z).val = (e d').val (s z).val :=
      ht (mem_image_of_mem _ (show z ∈ V d from hy))
    rw [he d (s z), he d' (s z), hc', hs' z] at ez
    exact sub_left_inj.mp ez
  · intro r hr δ hδ
    obtain ⟨g, hg, hr'⟩ := hf r hr
    obtain ⟨v, hv⟩ := P.approx () g _ (half_pos hδ)
    refine ⟨v, fun x hx ↦ ?_⟩
    let z : (H ∪ K : Set X) := ⟨x, Or.inr hx⟩
    have h := compare (hv (q z) (all _)) (hv o (all _))
    rw [hg, sub_zero, hr' z] at h
    change |r.val z.val - (e v).val z.val| ≤ δ
    rw [he v z]
    exact h
  intro d δ hδ
  let B := {v : P.D () // ∀ x ∈ P.H (), |(f d).val x - (f v).val x| ≤ δ / 2}
  let C := {v : P.D () // ∀ x ∈ K, |(e d).val x - (e v).val x| ≤ δ}
  have bc (v : B) : ∀ x ∈ K, |(e d).val x - (e v.val).val x| ≤ δ := by
    intro x hx
    let z : (H ∪ K : Set X) := ⟨x, Or.inr hx⟩
    change |(e d).val z.val - (e v.val).val z.val| ≤ δ
    rw [he d z, he v.val z]
    exact compare (v.property (q z) (all _)) (v.property o (all _))
  refine (hp () (f d) _ (half_pos hδ)).trans (mk_le_of_injective
    (f := fun z : ℕ × B ↦ (z.1, (⟨z.2.val, bc z.2⟩ : C))) ?_)
  exact fun _ _ h ↦ Prod.ext (congrArg (fun z : ℕ × C ↦ z.1) h)
    (Subtype.ext (congrArg (fun z : ℕ × C ↦ z.2.val) h))

/-- Obtain the local family from the uniform ψ-separability of compact domains. -/
public theorem local_exists [NormalSpace X] [T2Space X] (h : TkachukCpCompactUniformlyPsiSeparable)
    (H K : Set X) (hh : IsCompact H) (hk : IsCompact K) : Nonempty (Local H K) := by
  let G := {r : CpSpace X // ∀ x ∈ H, r.val x = 0}
  let q (x : (H ∪ K : Set X)) (g : G) := g.val.val x.val
  have hq : Continuous q := continuous_pi fun g ↦ g.val.property.comp continuous_subtypeVal
  let Y : Set (G → ℝ) := insert 0 (range q)
  have hu := hh.union hk
  have : CompactSpace ↥(H ∪ K : Set X) := isCompact_iff_compactSpace.mp hu
  have hc : IsCompact Y := (isCompact_range hq).insert _
  have : CompactSpace Y := isCompact_iff_compactSpace.mp hc
  let t (x) : Y := ⟨q x, mem_insert_of_mem _ (mem_range_self x)⟩
  let o : Y := ⟨0, mem_insert _ _⟩
  obtain ⟨R, hr⟩ := local_data (fun _ : Unit ↦ (univ : Set Y)) (fun _ ↦ isCompact_univ) h
  obtain ⟨P, hp, hP⟩ := makePacked R (by rw [hr]; exact fun _ ↦ isCompact_univ)
  refine pull hu.isClosed t (hq.subtype_mk _) o ?_ ?_ ?_ P (congrFun (hp.trans hr) ()) hP
  · intro x hx
    exact Subtype.ext (funext fun g ↦ g.property _ hx)
  · intro y
    rcases y.property with hy | ⟨x, hx⟩
    · exact Or.inl (Subtype.ext hy)
    exact Or.inr ⟨x, Subtype.ext hx⟩
  intro r hr'
  let g : G := ⟨r, hr'⟩
  exact ⟨⟨fun y ↦ y.val g, (continuous_apply g).comp continuous_subtypeVal⟩,
    rfl, fun _ ↦ rfl⟩

end TopologyByExample.OpenProblems.Resolved.PsiLift
