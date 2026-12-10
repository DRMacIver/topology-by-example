/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# `{L₁, L₂}-wid = S-wid` for two ordinary ANR-compacta

Problem TBE-OP-4707 (Fedorchuk, Question 3.5) asks: if `L₁` and `L₂` are ordinary
ANR-compacta, that is `Lᵢ-wid = S-wid`, is `{L₁, L₂}-wid = S-wid`? With the notions as defined in
the library (a sequence of partial maps is inessential when each map extends over an open set
and these open sets cover the space), the answer is yes.

A `{L₁, L₂}`-wid space is `L₁`-wid (colour every map with `L₁`), hence S-wid. Conversely, let `X`
be S-wid, so `L₁`-wid and `L₂`-wid. Given a sequence of partial maps, each into `L₁` or `L₂`, one
of the two colours occurs infinitely often; the subsequence of maps of that colour has a finite
inessential subsequence, which is also a finite inessential subsequence of the whole sequence.
More generally `classLWid_of_forall` shows that a normal `T₁` space is `ℒ`-wid for a finite family
`ℒ` as soon as it is `L`-wid for each member.

## References and sources

* V. V. Fedorchuk, "Questions on dimensions modulo simplicial complexes. II.
  Infinite-dimensional spaces", *Questions Answers Gen. Topology* 28 (2010), 27–53,
  Question 3.5, Definition 3.1, Theorem 2.15 and Proposition 2.25 (read). Fedorchuk defines
  inessentiality through maps into cones and joins (Definitions 2.9–2.11); the library's
  formulation is the one described above, and the equivalence of the two formulations was not
  checked here. In Fedorchuk's setting the answer also follows from
  Theorem 2.15 (`S-wid ⊂ ℒ-wid` for every class `ℒ`) and Proposition 2.25 (a larger class gives
  a smaller `ℒ-wid`) of the same paper. The answer is elementary for the question as printed.

The pigeonhole argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help
on this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4707

open TopologyByExample.OpenProblems.QagtPartQ1

variable {ι : Type} (L : ι → Type) (tL : ∀ i, TopologicalSpace (L i))

/-- Transport along an equality of indices preserves continuity. -/
theorem continuous_cast {i j : ι} (h : i = j) {A : Type} [TopologicalSpace A] (φ : A → L i)
    (hφ : @Continuous A (L i) _ (tL i) φ) :
    @Continuous A (L j) _ (tL j) (fun a => cast (congrArg L h) (φ a)) := by
  subst h
  exact hφ

/-- A normal `T₁` space that is `L`-wid for each member of a finite family `ℒ` is `ℒ`-wid. -/
theorem classLWid_of_forall [Finite ι] (X : Type) [TopologicalSpace X] [NormalSpace X]
    [T1Space X] (h : ∀ i, @IsLWid (L i) (tL i) X _) : IsClassLWid L tL X := by
  refine ⟨inferInstance, inferInstance, fun c F f hf => ?_⟩
  obtain ⟨i, hi⟩ := Finite.exists_infinite_fiber c
  have hinf : {n | c n = i}.Infinite := Set.infinite_coe_iff.1 hi
  set e := Nat.nth fun n => c n = i
  have he : ∀ m, c (e m) = i := fun m => Nat.nth_mem_of_infinite hinf m
  obtain ⟨k, idx, hidx, U, hU, hcov, hg⟩ := (h i).2.2 (fun m => F (e m))
    (fun m x => cast (congrArg L (he m)) (f (e m) x))
    (fun m => ⟨(hf (e m)).1, continuous_cast L tL (he m) _ (hf (e m)).2⟩)
  refine ⟨k, e ∘ idx, (Nat.nth_injective hinf).comp hidx, U, hU, hcov, fun j => ?_⟩
  obtain ⟨g, hgc, hgf⟩ := hg j
  refine ⟨fun u => cast (congrArg L (he (idx j))).symm (g u),
    continuous_cast L tL (he (idx j)).symm _ hgc, fun x hx hu => ?_⟩
  simp only [hgf x hx hu, cast_cast, cast_eq, Function.comp]

/-- The answer to Fedorchuk's question is positive. -/
theorem proved : QagtPartQ1.FedorchukPairOfOrdinaryANRsHasSWid := by
  intro L₁ L₂ X t₁ t₂ _ _ _ o₁ o₂
  constructor
  · intro hC
    exact (o₁ X).1 ⟨hC.1, hC.2.1, fun F f hf => hC.2.2 (fun _ => true) F f hf⟩
  · intro hS
    have : NormalSpace X := hS.1
    have : T1Space X := hS.2.1
    refine classLWid_of_forall _ _ X ?_
    rintro (_ | _)
    · exact (o₂ X).2 hS
    · exact (o₁ X).2 hS

end TopologyByExample.OpenProblems.Solutions.TbeOp4707
