/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Reflect

/-!
# Recovering the forcing data from a condition

The simultaneous forcings in *Gently killing S-spaces* have ordinal
coordinate labels and ordinal points. This distinguishes a positive
entry from a promise by a bounded formula. The isomorphism must send
a promise to a promise, so it fixes the common parameter tag.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit PartitionTight

variable {D : Scheme V} {I θ K L h t x y p : ZFSet.{u}}

/-- A promise has a component which fails transitivity. -/
def Marked (t : ZFSet.{u}) : Prop := ∃ u ∈ t, ∃ y ∈ u, ∃ a ∈ y, ∃ b ∈ a, b ∉ y

/-- The first member of the singleton in a Kuratowski pair cannot lie in the pair. -/
theorem fst_notMem_pair (x y : ZFSet.{u}) : x ∉ ZFSet.pair x y := by
  intro h
  rcases ZFSet.mem_pair.mp h with e | e
  · have hx : x ∈ ({x} : ZFSet) := by simp
    exact ZFSet.mem_irrefl x (by rwa [← e] at hx)
  · have hx : x ∈ ({x, y} : ZFSet) := ZFSet.mem_pair.mpr (.inl rfl)
    exact ZFSet.mem_irrefl x (by rwa [← e] at hx)

/-- A nested pair has the distinguishing property. -/
theorem marked_nested (x y z : ZFSet.{u}) : Marked (ZFSet.pair x (ZFSet.pair y z)) :=
  ⟨_, ZFSet.mem_pair.mpr (.inr rfl), _, ZFSet.mem_pair.mpr (.inr rfl),
    _, ZFSet.mem_pair.mpr (.inl rfl), y, by simp, fst_notMem_pair _ _⟩

/-- A pair of ordinals has no mark. -/
theorem unmarked (hx : ZFSet.IsOrdinal x) (hy : ZFSet.IsOrdinal y) :
    ¬ Marked (ZFSet.pair x y) := by
  rintro ⟨u, hu, z, hz, a, ha, b, hb, h⟩
  have ho : ZFSet.IsOrdinal z := by
    rcases ZFSet.mem_pair.mp hu with rfl | rfl
    · exact (ZFSet.mem_singleton.mp hz).symm ▸ hx
    rcases ZFSet.mem_pair.mp hz with rfl | rfl
    exacts [hx, hy]
  exact h (ho.isTransitive.mem_trans hb ha)

/-- The positive entries are pairs of ordinals. At least one promise is issuable. -/
structure Coordinates (D : Scheme V) (I : ZFSet.{u}) : Prop where
  /-- The first component ranges over ordinal labels. -/
  labels : ∀ i ∈ I, ZFSet.IsOrdinal i
  /-- The second component ranges over the countable ordinals. -/
  points : D.X = ZFSet.prod I (aleph1In V)
  /-- One allowed promise suffices to retrieve the tag. -/
  witness : ∃ u ∈ D.U, ∃ f ∈ D.lists, D.Legal u f ∧ D.Cofinal f

namespace Coordinates

variable (C : Coordinates D I)

include C

/-- Positive entries carry no mark. -/
theorem plain (ht : t ∈ D.X) : ¬ Marked t := by
  rw [C.points] at ht
  obtain ⟨i, hi, β, hβ, rfl⟩ := ZFSet.mem_prod.mp ht
  exact unmarked (C.labels i hi) (isOrdinal_aleph1In.mem hβ)

/-- Any marked entry in a condition is a promise. -/
theorem decode (hp : p ∈ D.system.poset.P) (ht : t ∈ p) (hm : Marked t) :
    ∃ u f a, t = D.promise u f a := by
  rcases show D.Test t p from (D.system.mem_conds.mp hp).2.2.2 t ht with
    ⟨hx, -⟩ | ⟨u, -, f, -, a, -, he, -⟩
  · exact (C.plain hx hm).elim
  exact ⟨_, _, _, he⟩

/-- Some condition in the submodel contains a promise. -/
theorem internal (H : Model V θ K) (hp : D.system.poset.P ∈ K) :
    ∃ p ∈ side D.system K, ∃ u f a, D.promise u f a ∈ p := by
  obtain ⟨u, hu, f, hf, hl, hc⟩ := C.witness
  have h := D.issue D.system.poset.one_mem_P hu hf hl hc
  have hn : ∃ x, x ∈ K := ⟨_, hp⟩
  obtain ⟨p, hk, hpc, t, ht, hm⟩ := pick_bounded H hp
    (R := fun p ↦ ∃ t ∈ p, Marked t) (by unfold Marked; bdef hn)
    ⟨_, h.mem_left, _, ZFSet.mem_insert _ _, marked_nested _ _ _⟩
  obtain ⟨v, g, a, rfl⟩ := C.decode hpc ht hm
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hk, hpc⟩, v, g, a, ht⟩

/-- The set of points and the parameter tag are in the first submodel and fixed. -/
theorem fixed (H : IsoPair V θ K L h) (hp : D.system.poset.P ∈ K)
    (he : apply h D.system.poset.P = D.system.poset.P) :
    D.X ∈ K ∧ D.tag ∈ K ∧ apply h D.X = D.X ∧ apply h D.tag = D.tag := by
  obtain ⟨p, hpk, u, f, a, ht⟩ := C.internal H.model₁ hp
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hpk
  have ht' := H.model₁.countable_subset hk (D.system.mem_conds.mp hc).2.2.1 ht
  obtain ⟨hx, hy⟩ := H.model₁.unpair ht'
  obtain ⟨hd, hz⟩ := H.model₁.unpair hy
  have hi := (H.mem_iff ht' hk).mp ht
  rw [Scheme.promise, H.map_pair hx hy, H.map_pair hd hz] at hi
  have hpc : apply h p ∈ D.system.poset.P := he ▸ (H.mem_iff hk hp).mp hc
  obtain ⟨v, g, b, e⟩ := C.decode hpc hi (marked_nested _ _ _)
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp e
  exact ⟨hx, hd, h₁, (ZFSet.pair_inj.mp h₂).1⟩

end Coordinates

end TopologyByExample.Forcing.ENS
