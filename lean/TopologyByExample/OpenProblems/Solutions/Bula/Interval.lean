/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bula.IntervalOpen
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Analysis.Complex.Tietze

/-!
# Lifting an open map to the product with the unit interval

Iterate the splitting of an open set meeting every fiber as in Gutev and Valov,
*Open maps having the Bula property*, Theorem 5.1 and Corollary 5.4.
On a closed subset of the domain each point follows one branch of a binary tree.
Compactness of a fiber makes every branch occur in that fiber. Mapping binary
sequences onto the interval and applying the Tietze extension theorem gives a
single continuous interval coordinate on the domain.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Bula

private def Word : ℕ → Type
  | 0 => Unit
  | n+1 => Word n × Bool

private instance wordFinite (n : ℕ) : Finite (Word n) := by
  induction n with
  | zero => exact inferInstanceAs (Finite Unit)
  | succ n ih => exact inferInstanceAs (Finite (Word n × Bool))

private def level {A : Type} (a : A) (fork : A → Bool → A) : (n : ℕ) → Word n → A
  | 0, _ => a
  | n+1, (s,b) => fork (level a fork n s) b

private def prefixWord (b : ℕ → Bool) : (n : ℕ) → Word n
  | 0 => ()
  | n+1 => (prefixWord b n, b n)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- For compact crowded fibers, a single interval coordinate is surjective on every fiber. -/
theorem intervalLift [MetrizableSpace X] [MetrizableSpace Y] (hC : Opit2Ch57To70.IsCSpace Y)
    (hf : Continuous f) (ho : IsOpenMap f) (hs : Surjective f) (hc : CrowdedFibers f)
    (hk : ∀ y : Y, IsCompact (f ⁻¹' {y})) :
    ∃ g : X → Y × unitInterval, Continuous g ∧ Surjective g ∧ ∀ x, (g x).1 = f x := by
  classical
  let Ω := {U : Set X // IsOpen U ∧ f '' U = univ}
  let root : Ω := ⟨univ,isOpen_univ,by simpa only [image_univ] using hs.range_eq⟩
  have ex (s : Ω) : ∃ v : Bool → Ω, (∀ b, closure (v b).val ⊆ s.val) ∧
      Disjoint (closure (v false).val) (closure (v true).val) := by
    obtain ⟨V,hV,hdis⟩ := split_open_onto hC hf ho hc s.property.1 s.property.2
    exact ⟨fun b ↦ ⟨V b,(hV b).1,(hV b).2.1⟩,fun b ↦ (hV b).2.2,hdis⟩
  choose fork below apart using ex
  let tree (n : ℕ) (s : Word n) := level root fork n s
  let cell (n : ℕ) (s : Word n) := closure (tree n s).val
  have child (n : ℕ) (s : Word n) (b : Bool) :
      cell (n+1) (s,b) ⊆ cell n s := (below (tree n s) b).trans subset_closure
  have sep (n : ℕ) (s t : Word n) (hne : s ≠ t) : Disjoint (cell n s) (cell n t) := by
    induction n with
    | zero => exact (hne (Subsingleton.elim (α := Unit) _ _)).elim
    | succ n ih =>
      obtain ⟨s,a⟩ := s
      obtain ⟨t,b⟩ := t
      by_cases hst : s = t
      · subst t
        cases a <;> cases b
        · exact (hne rfl).elim
        · exact apart _
        · exact (apart _).symm
        · exact (hne rfl).elim
      · exact (ih s t hst).mono (child n s a) (child n t b)
  let digit (n : ℕ) (b : Bool) := ⋃ s : Word n, cell (n+1) (s,b)
  have hdigit (n : ℕ) (b : Bool) : IsClosed (digit n b) :=
    isClosed_iUnion_of_finite (fun _ ↦ isClosed_closure)
  have dd (n : ℕ) : Disjoint (digit n false) (digit n true) := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨s,hs⟩ := mem_iUnion.mp hx
    obtain ⟨t,ht⟩ := mem_iUnion.mp hy
    have hne : (s,false) ≠ (t,true) := fun h ↦ Bool.false_ne_true (congrArg Prod.snd h)
    exact disjoint_left.mp (sep (n+1) (s,false) (t,true) hne) hs ht
  let P := ⋂ n, digit n false ∪ digit n true
  have hP : IsClosed P := isClosed_iInter fun n ↦ (hdigit n false).union (hdigit n true)
  let D (n : ℕ) := (Subtype.val : P → X) ⁻¹' digit n true
  have hD (n : ℕ) : IsClopen (D n) := by
    refine ⟨(hdigit n true).preimage continuous_subtypeVal, ?_⟩
    have he : D n = ((Subtype.val : P → X) ⁻¹' digit n false)ᶜ := by
      ext x
      have hboth := mem_iInter.mp x.property n
      exact ⟨fun h1 h0 ↦ disjoint_left.mp (dd n) h0 h1,fun hn ↦ hboth.resolve_left hn⟩
    rw [he]
    exact ((hdigit n false).preimage continuous_subtypeVal).isOpen_compl
  let code (x : P) (n : ℕ) := (D n).boolIndicator x
  have hcode : Continuous code := continuous_pi fun n ↦
    (continuous_boolIndicator_iff_isClopen _).mpr (hD n)
  have branch (y : Y) (b : ℕ → Bool) : ∃ x : P, f x.val = y ∧ code x = b := by
    let K (n : ℕ) := (f ⁻¹' {y}) ∩ cell n (prefixWord b n)
    have hseq (n : ℕ) : K (n+1) ⊆ K n :=
      inter_subset_inter_right _ (child n (prefixWord b n) (b n))
    have hne (n : ℕ) : (K n).Nonempty := by
      obtain ⟨x,hx,hxy⟩ := (tree n (prefixWord b n)).property.2 ▸ mem_univ y
      exact ⟨x,hxy,subset_closure hx⟩
    obtain ⟨x,hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K hseq hne
      ((hk y).inter_right isClosed_closure)
      (fun _ ↦ (isClosed_singleton.preimage hf).inter isClosed_closure)
    have hxd (n : ℕ) : x ∈ digit n (b n) :=
      mem_iUnion.mpr ⟨prefixWord b n,(mem_iInter.mp hx (n+1)).2⟩
    have hxp : x ∈ P := by
      apply mem_iInter.mpr
      intro n
      cases h : b n
      · exact Or.inl (h ▸ hxd n)
      · exact Or.inr (h ▸ hxd n)
    refine ⟨⟨x,hxp⟩,(mem_iInter.mp hx 0).1,?_⟩
    funext n
    cases h : b n
    · apply (D n).notMem_iff_boolIndicator _ |>.mp
      exact fun h1 ↦ disjoint_left.mp (dd n) (h ▸ hxd n) h1
    · exact ((D n).mem_iff_boolIndicator _).mp (show x ∈ digit n true from h ▸ hxd n)
  let u : C(P,unitInterval) := ⟨Real.fromBinary ∘ code, Real.fromBinary_continuous.comp hcode⟩
  let _ := metrizableSpaceMetric X
  obtain ⟨v,hv⟩ := u.exists_restrict_eq hP
  refine ⟨fun x ↦ (f x,v x),hf.prodMk v.continuous,?_,fun _ ↦ rfl⟩
  rintro ⟨y,t⟩
  obtain ⟨b,hb⟩ := Real.fromBinary_surjective t
  obtain ⟨x,hxy,hxb⟩ := branch y b
  refine ⟨x.val, Prod.ext hxy ?_⟩
  have hvx : v x.val = u x := congrArg (fun w : C(P,unitInterval) ↦ w x) hv
  exact hvx.trans ((congrArg Real.fromBinary hxb).trans hb)

end TopologyByExample.OpenProblems.Solutions.Bula
