/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LoopLifting
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Small loops lifted by a local section

Loops which are distinguishable by integer homomorphisms remain
distinguishable after lifting through a local section. Only the
projection has to exist on the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- At any scale there are loops indexed by binary sequences whose
classes in the abelianised fundamental group of the whole space
are distinguished by integer-valued homomorphisms. -/
def HasSmallSeparatedLoopsAt (x : X) : Prop :=
  ∀ U ∈ 𝓝 x, ∃ p : (ℕ → Bool) → Path x x, (∀ a t, p a t ∈ U) ∧
    ∀ a b, a ≠ b → ∃ χ : Group.Abelianization (FundamentalGroup X x) →* Multiplicative ℤ,
      χ (Group.Abelianization.of (loopClass (p a))) ≠
        χ (Group.Abelianization.of (loopClass (p b)))

namespace HasSmallSeparatedLoopsAt

variable {x : X}

/-- A continuous local section transfers the small loops property
to its value at the base point. -/
theorem lift (h : HasSmallSeparatedLoopsAt x) {V : Set X} (hv : V ∈ 𝓝 x)
    (s : C(↥V, Y)) (r : C(Y, X)) (hs : ∀ v, r (s v) = v.val) :
    HasSmallSeparatedLoopsAt (s ⟨x, mem_of_mem_nhds hv⟩) := by
  let v : V := ⟨x, mem_of_mem_nhds hv⟩
  intro U hu
  have hm : s ⁻¹' U ∈ 𝓝 v := s.continuous.continuousAt.preimage_mem_nhds hu
  have hw : Subtype.val '' (s ⁻¹' U) ∈ 𝓝 x :=
    by
      rw [← nhdsWithin_eq_nhds.mpr hv]
      change _ ∈ 𝓝[V] v.val
      rw [← map_nhds_subtypeVal]
      exact image_mem_map hm
  obtain ⟨p, hp, hi⟩ := h _ hw
  have ht (a t) : p a t ∈ V := by
    obtain ⟨z, -, he⟩ := hp a t
    exact he ▸ z.property
  let q (a : ℕ → Bool) : Path v v :=
    ⟨⟨fun t ↦ ⟨p a t, ht a t⟩, (p a).continuous.subtype_mk _⟩,
      Subtype.ext (p a).source, Subtype.ext (p a).target⟩
  let f := FundamentalGroup.mapOfEq r (show r (s v) = x from hs v)
  have he (a) : f (loopClass ((q a).map s.continuous)) = loopClass (p a) := by
    unfold f
    rw [FundamentalGroup.mapOfEq_apply]
    apply congrArg CategoryTheory.End.of
    apply congrArg Path.Homotopic.Quotient.mk
    exact Path.ext (funext fun t ↦ hs (q a t))
  refine ⟨fun a ↦ (q a).map s.continuous, ?_, fun a b hab ↦ ?_⟩
  · intro a t
    obtain ⟨z, hz, he'⟩ := hp a t
    change s (q a t) ∈ U
    rwa [show q a t = z by exact Subtype.ext he'.symm]
  · obtain ⟨χ, hχ⟩ := hi a b hab
    refine ⟨χ.comp (Group.Abelianization.map f), ?_⟩
    simpa only [MonoidHom.comp_apply, Group.Abelianization.map_of, he] using hχ

/-- The property persists on restriction to any neighbourhood. -/
theorem subtype (h : HasSmallSeparatedLoopsAt x) {U : Set X} (hu : U ∈ 𝓝 x) :
    HasSmallSeparatedLoopsAt (⟨x, mem_of_mem_nhds hu⟩ : U) :=
  h.lift hu (ContinuousMap.id _) ⟨Subtype.val, continuous_subtypeVal⟩ (fun _ ↦ rfl)

/-- In particular every neighbourhood contains an essential loop. -/
theorem exists_essential (h : HasSmallSeparatedLoopsAt x) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ p : Path x x, (∀ t, p t ∈ U) ∧ ¬p.Homotopic (Path.refl x) := by
  obtain ⟨p, hp, hi⟩ := h U hu
  obtain ⟨χ, hχ⟩ := hi (fun _ ↦ true) (fun _ ↦ false)
    (fun he ↦ (by decide : true ≠ false) (congrFun he 0))
  by_contra! hn
  have he (a) : loopClass (p a) = loopClass (Path.refl x) :=
    congrArg FundamentalGroup.fromPath (Path.Homotopic.Quotient.eq.mpr (hn (p a) (hp a)))
  exact hχ (by rw [he, he])

/-- The homomorphisms give an injection into the abelianised
fundamental group, so it is uncountable. -/
theorem uncountable_abelianization (h : HasSmallSeparatedLoopsAt x) :
    Uncountable (Group.Abelianization (FundamentalGroup X x)) := by
  obtain ⟨p, -, hi⟩ := h univ univ_mem
  have : Uncountable (ℕ → Bool) := by
    constructor
    intro hc
    obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
    obtain ⟨i, hi⟩ := hf (fun j ↦ !(f j j))
    exact (by decide : ∀ b : Bool, b ≠ !b) (f i i) (congrFun hi i)
  refine Function.Injective.uncountable (f := fun a ↦
    Group.Abelianization.of (loopClass (p a))) ?_
  intro a b hab
  by_contra hn
  obtain ⟨χ, hχ⟩ := hi a b hn
  exact hχ (congrArg χ hab)

end HasSmallSeparatedLoopsAt

/-- A local selection for a relation gives small loops in its
graph over a subspace, whenever that subspace has small loops. -/
theorem HasSmallSeparatedLoopsAt.graph {A : Set X} (a : A)
    (h : HasSmallSeparatedLoopsAt a) {G : Set (X × Y)}
    {s : X → Y} {U : Set X} (hu : U ∈ 𝓝 a.val)
    (hc : ContinuousOn s U) (hs : ∀ x ∈ U, (x, s x) ∈ G) :
    HasSmallSeparatedLoopsAt
      (⟨(a.val, s a.val), hs _ (mem_of_mem_nhds hu), a.property⟩ : ↥(G ∩ Prod.fst ⁻¹' A)) := by
  let V : Set A := Subtype.val ⁻¹' U
  have hv : V ∈ 𝓝 a := continuous_subtypeVal.continuousAt.preimage_mem_nhds hu
  let r : C(↥(G ∩ Prod.fst ⁻¹' A), A) :=
    ⟨fun p ↦ ⟨p.val.1, p.property.2⟩, continuous_subtypeVal.fst.subtype_mk _⟩
  have hb : Continuous (fun b : V ↦ b.val.val) :=
    continuous_subtypeVal.comp continuous_subtypeVal
  let i : C(↥V, ↥(G ∩ Prod.fst ⁻¹' A)) :=
    ⟨fun b ↦ ⟨(b.val.val, s b.val.val), hs _ b.property, b.val.property⟩,
      (hb.prodMk (hc.comp_continuous hb (fun b ↦ b.property))).subtype_mk _⟩
  exact h.lift hv i r (fun _ ↦ rfl)

/-- Dense points with small loops exclude semilocal simple
connectivity on every nonempty open subspace. -/
theorem not_semiSimple_of_dense_smallSeparatedLoops
    (hd : Dense {x : X | HasSmallSeparatedLoopsAt x})
    {U : Set X} (hu : IsOpen U) (hn : U.Nonempty) : ¬LocalHomotopy.SemiSimple U := by
  obtain ⟨x, hx, h⟩ := dense_iff_inter_open.mp hd U hu hn
  have ht := HasSmallSeparatedLoopsAt.subtype h (hu.mem_nhds hx)
  intro hs
  obtain ⟨V, hv, hv'⟩ := hs ⟨x, hx⟩
  obtain ⟨p, hp, he⟩ := ht.exists_essential hv
  exact he (hv' _ hp)

end TopologyByExample
