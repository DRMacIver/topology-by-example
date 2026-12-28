/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.StrongFrechetCompactFibres
public import TopologyByExample.Spaces.PsiExamples

/-!
# A continuous injection for an arbitrary family of binary branches

Label each finite string by an infinite extension and record the isolated
points in an extra Cantor coordinate. The injection gives strong Fréchet
selection in the one-point compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.PsiPartitions.FullTree

open Ellentuck PsiSpace

/-- Choose a representation for each prefix code. For numbers which code
no string, choose distinct labels. -/
@[expose] def repr (n : ℕ) : Bits × ℕ := by
  classical
  exact if h : ∃ p : Bits × ℕ, prefixCode p.1 p.2 = n then h.choose
    else (fun i ↦ decide (i = n), 0)

/-- A canonical representative reproduces the code it represents. -/
theorem repr_code (x : Bits) (k : ℕ) :
    prefixCode (repr (prefixCode x k)).1 (repr (prefixCode x k)).2 = prefixCode x k := by
  have h : ∃ p : Bits × ℕ, prefixCode p.1 p.2 = prefixCode x k := ⟨(x, k), rfl⟩
  simpa only [repr, dite_eq_left h] using h.choose_spec

/-- The representative has the specified length. -/
theorem repr_length (x : Bits) (k : ℕ) : (repr (prefixCode x k)).2 = k :=
  prefixCode_length (repr_code x k)

end TopologyByExample.PsiPartitions.FullTree

namespace TopologyByExample.PsiPartitions.branches

open Ellentuck PsiSpace

variable {X : Set Bits}

private def label : (branches X).Space → Bits
  | nat n => (FullTree.repr n).1
  | point B => B.property.choose.val

private theorem label_tip (x : X) : label ((branches X).tip x) = x.val := by
  let t : range (branches X).trace := ⟨_, mem_range_self x⟩
  exact congrArg Subtype.val ((branches X).injective t.property.choose_spec)

private theorem continuous_label : Continuous (label (X := X)) := by
  refine continuous_pi fun i ↦ continuous_def.mpr fun U _ ↦ ?_
  refine (branches X).isOpen_iff.mpr fun x hx ↦ ?_
  change label ((branches X).tip x) i ∈ U at hx
  rw [label_tip] at hx
  refine ((finite_Iic i).image (prefixCode x.val)).subset ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  refine mem_image_of_mem _ (show m ≤ i from le_of_not_gt fun hi ↦ hm ?_)
  change (FullTree.repr (prefixCode x.val m)).1 i ∈ U
  rwa [prefixCode_agree (k := i) (FullTree.repr_code x.val m) (by
    rw [FullTree.repr_length]
    exact hi)]

private def tag (z : (branches X).Space) (n : ℕ) :=
  ({nat n} : Set (branches X).Space).boolIndicator z

private theorem continuous_tag : Continuous (tag (X := X)) :=
  continuous_pi fun n ↦ (continuous_boolIndicator_iff_isClopen _).mpr
    ⟨isClosed_singleton, isOpen_singleton_nat n⟩

private theorem eq_nat_of_tag {z : (branches X).Space} {n : ℕ}
    (h : tag z = tag (X := X) (nat n)) : z = nat n := by
  have he : tag (X := X) (nat n) n = true := (mem_iff_boolIndicator _ _).mp (mem_singleton _)
  exact (mem_iff_boolIndicator _ _).mpr ((congrFun h n).trans he)

/-- Every branch space admits a continuous injection into two copies of Cantor space. -/
theorem continuous_injection (X : Set Bits) :
    ∃ f : (branches X).Space → Bits × Bits, Continuous f ∧ Injective f := by
  refine ⟨fun z ↦ (label z, tag z), continuous_label.prodMk continuous_tag, ?_⟩
  intro u v he
  obtain ⟨hl, ht⟩ := Prod.mk.inj he
  rcases (branches X).cases_space v with ⟨n, rfl⟩ | ⟨b, rfl⟩
  · exact eq_nat_of_tag ht
  rcases (branches X).cases_space u with ⟨n, rfl⟩ | ⟨a, rfl⟩
  · exact (eq_nat_of_tag ht.symm).symm
  rw [label_tip, label_tip] at hl
  exact congrArg _ (Subtype.ext hl)

/-- The compactified branch space is strongly Fréchet for every choice of branches. -/
theorem compact_strong (X : Set Bits) :
    StronglyFrechetUrysohn (OnePoint (branches X).Space) := by
  have : T2Space (branches X).Space := (branches X).t2Space
  obtain ⟨f, hf, hi⟩ := continuous_injection X
  exact StrictlyFrechetUrysohn.of_firstCountable.strong.onePoint_of_compact_fibres hf
    (fun _ ↦ (subsingleton_singleton.preimage hi).finite.isCompact)

end TopologyByExample.PsiPartitions.branches
