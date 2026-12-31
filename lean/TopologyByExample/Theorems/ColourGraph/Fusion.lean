/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Support

/-!
# Countable fusion of prescriptions

An extension step that can be carried out on every good prescription
can be iterated countably often. A second iteration handles requirements
introduced by earlier extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

variable [LinearOrder J]

namespace Plan

variable (D : Plan I J X)

variable {D} {L : Set J} {P : Pattern I J}

/-- Iterate a sequence of extension instructions and take a good union. -/
theorem fusion (hp : D.Good L P) (R : ℕ → Pattern I J → Pattern I J → Prop)
    (step : ∀ n Q, D.Good L Q → ∃ T, D.Good L T ∧ Q ⊆ T ∧ R n Q T) :
    ∃ F : ℕ → Pattern I J, F 0 = P ∧ Monotone F ∧ D.Good L (⋃ n, F n) ∧
      ∀ n, R n (F n) (F (n+1)) := by
  let A := {Q : Pattern I J // D.Good L Q}
  choose T ht hs hr using fun n (Q : A) ↦ step n Q Q.property
  let f (n : ℕ) : A := Nat.rec (motive := fun _ ↦ A) ⟨P,hp⟩
    (fun i Q ↦ ⟨T i Q,ht i Q⟩) n
  let F (n : ℕ) := (f n).val
  have hm : Monotone F := monotone_nat_of_le_succ fun n ↦ hs n (f n)
  exact ⟨F,rfl,hm,good_union (fun n ↦ (f n).property) hm, fun n ↦ hr n (f n)⟩

/-- Meet a countable set of requirements, each preserved by extension. -/
theorem meet_countable {K : Type} {A : Set K} (ha : A.Countable)
    (hp : D.Good L P) (R : K → Pattern I J → Prop)
    (mono : ∀ k Q T, Q ⊆ T → R k Q → R k T)
    (step : ∀ k ∈ A, ∀ Q, D.Good L Q → ∃ T, D.Good L T ∧ Q ⊆ T ∧ R k T) :
    ∃ T, D.Good L T ∧ P ⊆ T ∧ ∀ k ∈ A, R k T := by
  rcases A.eq_empty_or_nonempty with rfl | hn
  · exact ⟨P,hp,Subset.rfl,fun _ h ↦ h.elim⟩
  obtain ⟨a,he⟩ := ha.exists_eq_range hn
  obtain ⟨F,hf,-,hg,hr⟩ := fusion hp (fun n _ T ↦ R (a n) T)
    fun n ↦ step (a n) (he.symm.subset (mem_range_self n))
  refine ⟨_,hg,hf.symm.subset.trans (subset_iUnion F 0),fun k hk ↦ ?_⟩
  obtain ⟨n,rfl⟩ := he.subset hk
  exact mono _ _ _ (subset_iUnion F (n+1)) (hr n)

/-- Meet each requirement corresponding to any site in the final
prescription, including sites added during the construction. -/
theorem meet_sites (hp : D.Good L P) (R : J → Pattern I J → Prop)
    (mono : ∀ j Q T, Q ⊆ T → R j Q → R j T)
    (step : ∀ j ∈ L, ∀ Q, D.Good L Q → ∃ T, D.Good L T ∧ Q ⊆ T ∧ R j T) :
    ∃ T, D.Good L T ∧ P ⊆ T ∧ ∀ j ∈ sites T, R j T := by
  have extend (Q : Pattern I J) (hq : D.Good L Q) :
      ∃ T, D.Good L T ∧ Q ⊆ T ∧ ∀ j ∈ sites Q, R j T :=
    meet_countable (sites_countable hq.countable) hq R mono
      (fun j hj ↦ step j (hq.uses.sites hj))
  obtain ⟨F,hf,-,hg,hr⟩ := fusion hp (fun _ Q T ↦ ∀ j ∈ sites Q, R j T)
    (fun _ ↦ extend)
  refine ⟨_,hg,hf.symm.subset.trans (subset_iUnion F 0),?_⟩
  rintro j ⟨q,hq,he⟩
  obtain ⟨n,hn⟩ := mem_iUnion.mp hq
  exact mono j _ _ (subset_iUnion F (n+1)) (hr n j ⟨q,hn,he⟩)

end Plan

end TopologyByExample.ColourGraph
