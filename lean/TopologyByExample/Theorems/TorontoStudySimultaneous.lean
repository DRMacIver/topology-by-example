/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoStudySelection
import TopologyByExample.Theorems.TorontoStudyClasses

/-!
# Simultaneous selection for a sequence of topologies

Thin repeatedly by the Ginsburg–Sands theorem. A diagonal sequence
then has Toronto tails for each topology. The tails are necessary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample

universe u

namespace TorontoStudy

variable {X : Type u}

/-- The subspace on a set for a specified topology is Toronto. -/
@[expose] public def IsTorontoFor (t : TopologicalSpace X) (S : Set X) : Prop :=
  letI := t
  TorontoSpace S

private theorem select_inside (t : TopologicalSpace X) (S : Set X) (hs : S.Infinite) :
    ∃ B : Set X, B ⊆ S ∧ B.Countable ∧ B.Infinite ∧ IsTorontoFor t B := by
  let := t
  have : Infinite S := infinite_coe_iff.mpr hs
  obtain ⟨A, ha, hi, ht⟩ := exists_countable_toronto S
  have : Countable A := ha.to_subtype
  have : Infinite A := infinite_coe_iff.mpr hi
  let f : A → X := Subtype.val ∘ Subtype.val
  have he : IsEmbedding f := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  refine ⟨range f, ?_, countable_range _, infinite_range_of_injective he.injective,
    (TorontoSpace.invariant he.toHomeomorph).mp ht⟩
  rintro _ ⟨x, rfl⟩
  exact x.val.property

private theorem restrict {t : TopologicalSpace X} {S B : Set X} (h : IsTorontoFor t S)
    (hc : S.Countable) (hi : B.Infinite) (hs : B ⊆ S) : IsTorontoFor t B := by
  let := t
  have : Countable S := hc.to_subtype
  have : Infinite B := infinite_coe_iff.mpr hi
  have : TorontoSpace S := h
  exact TorontoSpace.of_embedding_of_mk (IsEmbedding.inclusion hs)
    (mk_le_aleph0.trans (aleph0_le_mk B))

/-- A sequence of topologies on an infinite set admits a single
one-to-one sequence whose nth tail is Toronto with respect to
each topology with index at most n. -/
public theorem simultaneous [Infinite X] (t : ℕ → TopologicalSpace X) :
    ∃ f : ℕ → X, Function.Injective f ∧
      ∀ n i : ℕ, i ≤ n → IsTorontoFor (t i) (f '' Ici n) := by
  let P := {S : Set X // S.Infinite}
  choose v hv hc hi ht using fun (n : ℕ) (S : P) ↦ select_inside (t n) S.val S.property
  let A : ℕ → P := Nat.rec ⟨Set.univ, infinite_univ⟩ (fun n S ↦ ⟨v n S, hi n S⟩)
  have hstep (n : ℕ) : (A (n + 1)).val = v n (A n) := rfl
  have hdec : Antitone fun n ↦ (A n).val :=
    antitone_nat_of_succ_le fun n ↦ (hstep n).subset.trans (hv n _)
  let F (n : ULift.{u} ℕ) := v n.down (A n.down)
  have hF (n : ULift.{u} ℕ) : #(ULift.{u} ℕ) ≤ #(F n) := by
    have : Infinite (F n) := infinite_coe_iff.mpr (hi _ _)
    exact mk_le_aleph0.trans (aleph0_le_mk _)
  obtain ⟨g, hg, hm⟩ := distinct_choices F hF
  let f : ℕ → X := g ∘ ULift.up
  have hf : Function.Injective f := hg.comp ULift.up_injective
  refine ⟨f, hf, fun n i hin ↦ restrict (ht i (A i)) (hc _ _) ?_ ?_⟩
  · exact (Set.Ici_infinite n).image hf.injOn
  · rintro _ ⟨m, hm', rfl⟩
    exact hdec (Nat.succ_le_succ (hin.trans hm')) (hm ⟨m⟩)

/-- For any finite initial segment there is a common countably
infinite Toronto subspace. -/
public theorem simultaneous_finite [Infinite X] (t : ℕ → TopologicalSpace X) (n : ℕ) :
    ∃ S : Set X, S.Countable ∧ S.Infinite ∧ ∀ i ≤ n, IsTorontoFor (t i) S := by
  obtain ⟨f, hf, ht⟩ := simultaneous t
  exact ⟨_, (to_countable _).image f, (Set.Ici_infinite n).image hf.injOn, ht n⟩

/-- The singleton-versus-complement partitions prevent any common
infinite Toronto subspace for countably many topologies. -/
public theorem no_common_toronto :
    ∃ t : ℕ → TopologicalSpace ℕ, ∀ S : Set ℕ, S.Infinite → ∃ n, ¬ IsTorontoFor (t n) S := by
  let t (n : ℕ) := TopologicalSpace.induced (fun m : ℕ ↦ m = n) (⊥ : TopologicalSpace Prop)
  refine ⟨t, fun S hi ↦ ?_⟩
  obtain ⟨n, hn⟩ := hi.nonempty
  refine ⟨n, fun h ↦ ?_⟩
  let := t n
  let : TopologicalSpace Prop := ⊥
  let : DiscreteTopology Prop := ⟨rfl⟩
  have : Infinite S := infinite_coe_iff.mpr hi
  have : TorontoSpace S := h
  let p : S → Prop := fun m ↦ m.val = n
  have he : IsInducing (fun m : ℕ ↦ m = n) := ⟨rfl⟩
  have hp : IsInducing p := he.comp IsEmbedding.subtypeVal.isInducing
  have hiff (a b : S) : Inseparable a b ↔ p a = p b :=
    ⟨fun h ↦ (hp.inseparable_iff.mpr h).eq, fun h ↦ hp.inseparable_iff.mp (.of_eq h)⟩
  let x : S := ⟨n, hn⟩
  have hd : ¬ IndiscreteTopology S := by
    intro hd
    obtain ⟨y, hy⟩ := exists_ne x
    have eq := (hiff y x).mp ((TopologicalSpace.indiscrete_iff_forall_inseparable.mp hd) y x)
    exact hy (Subtype.ext (eq.symm ▸ (show p x from rfl) : p y))
  have hlt := TorontoSpace.weaklyQuasiMinimal.small_class hd hiff False
  have heq : {y | p y = False} = ({x} : Set S)ᶜ := by
    ext y
    simp [p, x, Subtype.ext_iff]
  have hcard : #({x} : Set S) < #S := by
    rw [mk_singleton]
    exact one_lt_aleph0.trans_le (aleph0_le_mk S)
  rw [heq, mk_compl_of_infinite _ hcard] at hlt
  exact (lt_irrefl _) hlt

end TorontoStudy
end TopologyByExample
