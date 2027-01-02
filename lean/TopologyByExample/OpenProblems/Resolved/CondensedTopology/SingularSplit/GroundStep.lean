/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.GroundPartial
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Extending partial isomorphisms by one index or label

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}

variable {f g x y a b : ZFSet.{u}}

/-- Restrictions on new images. All requested rows must still be outside the index range. -/
structure Plan (D : Memory V) where
  /-- Rows required to contain the new images. -/
  W : ZFSet.{u}
  /-- Indices forbidden as new images. -/
  Z : ZFSet.{u}
  /-- Labels forbidden as new images. -/
  T : ZFSet.{u}
  /-- The requested rows form an internal countable set. -/
  rows : W ∈ cntSubsetsIn V D.I
  /-- The forbidden indices form an internal countable set. -/
  indices : Z ∈ cntSubsetsIn V D.I
  /-- The forbidden labels form an internal countable set. -/
  labels : T ∈ cntSubsetsIn V D.L
  /-- Every requested row is forbidden. -/
  sub : W ⊆ Z

/-- The requests can be imposed on any new images. -/
def Plan.Free (P : Plan D) (f : ZFSet.{u}) : Prop := ∀ x ∈ P.W, x ∉ ran f

/-- The new index is fresh and remembered by every requested row. -/
def Plan.Index (P : Plan D) (y : ZFSet.{u}) : Prop :=
  y ∉ P.Z ∧ ∀ w ∈ P.W, D.rem w y

/-- The new label is fresh and active for every requested row. -/
def Plan.Label (P : Plan D) (b : ZFSet.{u}) : Prop :=
  b ∉ P.T ∧ ∀ w ∈ P.W, D.label w b

theorem Match.pattern {X : ZFSet.{u}} (h : Match V X f) (hX : X ∈ V)
    {Q : ZFSet.{u} → Prop} (hq : Definable1 V Q) :
    ∃ p ∈ V, p ⊆ ran f ∧ ∀ {i j}, ZFSet.pair i j ∈ f → (j ∈ p ↔ Q i) := by
  have hf := h.mem
  let p := ZFSet.sep (fun j ↦ ∃ i ∈ X, ZFSet.pair i j ∈ f ∧ Q i) (ran f)
  have hp : p ∈ V := sep_mem_of_definable (by zfdef [hq]) (ran_mem hf)
  refine ⟨p, hp, ZFSet.sep_subset, fun {i j} hi ↦ ⟨fun he ↦ ?_, fun he ↦
    ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨i, hi⟩, i, (h.bounds hi).1, hi, he⟩⟩⟩
  obtain ⟨-, k, -, hk, he'⟩ := ZFSet.mem_sep.mp he
  exact (h.eq hk hi).mpr rfl ▸ he'

namespace Part

theorem addIndex (h : Part D f g) (hx : x ∈ D.I) (hn : x ∉ dom f)
    (hy : y ∈ D.I) (hm : y ∉ ran f)
    (hf : ∀ {i j}, ZFSet.pair i j ∈ f → (D.rem y j ↔ D.rem x i))
    (hb : ∀ {i j}, ZFSet.pair i j ∈ f → (D.rem j y ↔ D.rem i x))
    (ha : ∀ {i j}, ZFSet.pair i j ∈ g → (D.label y j ↔ D.label x i)) :
    Part D (insert (ZFSet.pair x y) f) g := by
  refine ⟨h.i.adjoin D.memI hx hy hn hm, h.b, ?_, ?_⟩
  · intro i j k l hi hk
    rcases ZFSet.mem_insert_iff.mp hi with hi' | hi' <;>
      rcases ZFSet.mem_insert_iff.mp hk with hk' | hk'
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hi'.trans hk'.symm)
      exact iff_of_false (D.irrefl _) (D.irrefl _)
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi'
      exact hf hk'
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hk'
      exact hb hi'
    · exact h.rem hi' hk'
  intro i j k l hi hk
  rcases ZFSet.mem_insert_iff.mp hi with hi' | hi'
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi'
    exact ha hk
  · exact h.label hi' hk

theorem addLabel (h : Part D f g) (ha : a ∈ D.L) (hn : a ∉ dom g)
    (hb : b ∈ D.L) (hm : b ∉ ran g)
    (hl : ∀ {i j}, ZFSet.pair i j ∈ f → (D.label j b ↔ D.label i a)) :
    Part D f (insert (ZFSet.pair a b) g) := by
  refine ⟨h.i, h.b.adjoin D.memL ha hb hn hm, h.rem, ?_⟩
  intro i j k l hi hk
  rcases ZFSet.mem_insert_iff.mp hk with hk' | hk'
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hk'
    exact hl hi
  · exact h.label hi hk'
end Part


/-- Enlarge the range by the forbidden points to obtain a countable test set. -/
theorem Match.enlarge {X Z : ZFSet.{u}} (h : Match V X f) (hX : X ∈ V)
    (hZ : Z ∈ cntSubsetsIn V X) :
    ran f ∪ Z ∈ V ∧ ran f ∪ Z ⊆ X ∧ IsCountableIn V (ran f ∪ Z) := by
  obtain ⟨hv, hs, hc⟩ := (mem_cntSubsetsIn hX).mp hZ
  exact ⟨union_mem (ran_mem h.mem) hv, fun _ he ↦
    (ZFSet.mem_union.mp he).elim (fun hi ↦ h.ran_sub hi) (fun hi ↦ hs hi),
    isCountableIn_union (ran_mem h.mem) hv h.ran_cnt hc⟩

namespace Part

variable {P : Plan D}

/-- Realise the pattern of a new index over both graphs. -/
theorem index (h : Part D f g) (hP : P.Free f)
    (hx : x ∈ D.I) (hn : x ∉ dom f) :
    ∃ y, P.Index y ∧ Part D (insert (ZFSet.pair x y) f) g := by
  have hW := ((mem_cntSubsetsIn D.memI).mp P.rows).1
  obtain ⟨hv, hs, hc⟩ := h.i.enlarge D.memI P.indices
  have hR := D.memR
  have hA := D.memA
  have hxV := trans D.memI hx
  obtain ⟨p, hp, hps, hp'⟩ := h.i.pattern D.memI (Q := D.rem x) (by unfold Memory.rem; zfdef)
  obtain ⟨q, hq, hqs, hq'⟩ := h.i.pattern D.memI (Q := fun i ↦ D.rem i x)
    (by unfold Memory.rem; zfdef)
  obtain ⟨t, ht, hts, ht'⟩ := h.b.pattern D.memL (Q := D.label x) (by unfold Memory.label; zfdef)
  have hdisj : ∀ j ∈ p, j ∉ q ∪ P.W := by
    intro j hj he
    obtain ⟨i, hi⟩ := mem_ran.mp (hps hj)
    rcases ZFSet.mem_union.mp he with hqj | hw
    · exact D.asymm _ _ ((hp' hi).mp hj) ((hq' hi).mp hqj)
    · exact hP _ hw (hps hj)
  have hr : ran f ⊆ ran f ∪ P.Z := fun _ he ↦ ZFSet.mem_union.mpr (.inl he)
  obtain ⟨y, hy, hn', h1, h2, h3⟩ := D.vertex (ran f ∪ P.Z) (ran g) p (q ∪ P.W) t
    hv hs hc (ran_mem h.b.mem) h.b.ran_sub h.b.ran_cnt hp (fun _ he ↦ hr (hps he))
    (union_mem hq hW) (fun _ he ↦ (ZFSet.mem_union.mp he).elim
      (fun hi ↦ hr (hqs hi)) (fun hi ↦ ZFSet.mem_union.mpr (.inr (P.sub hi)))) hdisj ht hts
  refine ⟨y, ⟨fun he ↦ hn' (ZFSet.mem_union.mpr (.inr he)), fun w hw ↦
    (h2 w (ZFSet.mem_union.mpr (.inr (P.sub hw)))).mpr (ZFSet.mem_union.mpr (.inr hw))⟩,
    h.addIndex hx hn hy (fun he ↦ hn' (hr he)) ?_ ?_ ?_⟩
  · exact fun hi ↦ (h1 _ (hr (mem_ran.mpr ⟨_, hi⟩))).trans (hp' hi)
  · intro i j hi
    have hj := mem_ran.mpr ⟨i, hi⟩
    exact (h2 j (hr hj)).trans ((ZFSet.mem_union.trans
      (or_iff_left (fun hw ↦ hP j hw hj))).trans (hq' hi))
  · exact fun hi ↦ (h3 _ (mem_ran.mpr ⟨_, hi⟩)).trans (ht' hi)

/-- Realise the pattern of a new label over the indices. -/
theorem point (h : Part D f g) (hP : P.Free f)
    (ha : a ∈ D.L) (hn : a ∉ dom g) :
    ∃ b, P.Label b ∧ Part D f (insert (ZFSet.pair a b) g) := by
  have hW := ((mem_cntSubsetsIn D.memI).mp P.rows).1
  obtain ⟨hv, hs, hc⟩ := h.i.enlarge D.memI P.indices
  obtain ⟨hu, ht, hd⟩ := h.b.enlarge D.memL P.labels
  have hA := D.memA
  have haV := trans D.memL ha
  obtain ⟨u, hum, hus, hu'⟩ := h.i.pattern D.memI (Q := fun i ↦ D.label i a)
    (by unfold Memory.label; zfdef)
  obtain ⟨b, hb, hn', he⟩ := D.point _ _ (u ∪ P.W) hv hs hc hu ht hd
    (union_mem hum hW) (fun _ hi ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hi).imp
      (fun hj ↦ hus hj) (fun hj ↦ P.sub hj)))
  refine ⟨b, ⟨fun hi ↦ hn' (ZFSet.mem_union.mpr (.inr hi)), fun w hw ↦
    (he w (ZFSet.mem_union.mpr (.inr (P.sub hw)))).mpr (ZFSet.mem_union.mpr (.inr hw))⟩,
    h.addLabel ha hn hb (fun hi ↦ hn' (ZFSet.mem_union.mpr (.inl hi))) ?_⟩
  intro i j hi
  have hj := mem_ran.mpr ⟨i, hi⟩
  exact (he j (ZFSet.mem_union.mpr (.inl hj))).trans ((ZFSet.mem_union.trans
    (or_iff_left (fun hw ↦ hP j hw hj))).trans (hu' hi))

end Part

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory
