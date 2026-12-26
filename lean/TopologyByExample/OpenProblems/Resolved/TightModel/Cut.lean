/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Display

/-!
# Selecting the common cut for insertion

Use coherence only on the level of the model. The node of
each relevant label then extends a prescribed change of the
source prefix.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

variable {A₀ : Deck V} {S : D.Filters} {u₀ : ZFSet.{u}}

/-- The lower entries and the common tail of the upper nodes. -/
structure Cut (A₀ : Deck V) (q e α w : ZFSet.{u}) : Prop where
  /-- The list being extended. -/
  list : q ∈ A₀.lists
  /-- The entry at the height of the model. -/
  centre : e ∈ q
  /-- The level is within the cut. -/
  low : α ∈ A₀.ht e
  /-- The source on the model level. -/
  node : w ∈ level D.T (A₀.ht e)
  /-- Every entry is low or high. -/
  gap : A₀.Gap q e α
  /-- Every high label node agrees with the source on the interval. -/
  common : ∀ a ∈ q, A₀.ht e ⊆ A₀.ht a → ∃ v ∈ level D.T α,
    replacePrefix v w ⊆ point (A₀.label a)

/-- There is one cut that works for every upper node. -/
theorem cut_exists (hm : Merging D.T) (hd : D.Display A₀)
    (N : Model V θ K) (hp : S.Prepared K)
    (hq : q ∈ A₀.lists) (he : e ∈ q) (hδ : A₀.ht e = Model.height V K)
    (hw : w ∈ level D.T (Model.height V K)) : ∃ α, D.Cut A₀ q e α w := by
  let δ := Model.height V K
  let U := {a | a ∈ q ∧ δ ⊆ A₀.ht a}
  let L := {a | a ∈ q ∧ A₀.ht a ∈ δ}
  let p (a : ZFSet.{u}) := restrict (point (A₀.label a)) δ
  have hf := (A₀.mem_lists.mp hq).2.1
  have hl : L.Finite := hf.subset fun _ h ↦ h.1
  have hu : U.Finite := hf.subset fun _ h ↦ h.1
  have hnode (a) (ha : a ∈ U) : p a ∈ level D.T δ := by
    have hx := A₀.entry hq ha.1
    exact D.prefix_level (hd.node _ hx) N.height_mem fun _ h ↦ hd.long _ hx (ha.2 h)
  obtain ⟨α, hα, hlo, hhi⟩ := hp.common_cut N hm (hl.image A₀.ht) (hu.image p)
    (by rintro _ ⟨a, ha, rfl⟩; exact ha.2)
    (by rintro _ ⟨a, ha, rfl⟩; exact hnode a ha) hw
  refine ⟨α, hq, he, hδ.symm ▸ hα, hδ.symm ▸ hw, ?_, ?_⟩
  · intro a ha
    rcases (A₀.ordinal (A₀.entry hq ha)).mem_trichotomous (isOrdinal_aleph1In.mem N.height_mem)
      with h | h | h
    · exact .inl ((isOrdinal_aleph1In.mem (ZFSet.mem_inter.mp hα).2).isTransitive _
        (hlo _ ⟨a, ⟨ha, h⟩, rfl⟩))
    · exact .inr (by rw [hδ, h])
    exact .inr (A₀.ht_sub (A₀.entry hq ha) (hδ.symm ▸ h))
  intro a ha h
  obtain ⟨v, hv, _, he⟩ := hhi _ ⟨a, ⟨ha, by rw [hδ] at h; exact h⟩, rfl⟩
  exact ⟨v, hv, by rw [← he]; exact ZFSet.sep_subset⟩

namespace Cut

variable {D} (C₀ : D.Cut A₀ q e α w)
include C₀

/-- At a new height, reading the projection at the prescribed
coordinate gives exactly the point seen from the upper node. -/
theorem evaluation (hm : Merging D.T) (hd : D.Display A₀)
    (hi : i ∈ A₀.X) (hl : α ⊆ A₀.ht i) (ht : t ∈ D.T)
    (hv : v ∈ level D.T α) (hvt : replacePrefix v w ⊆ t)
    (hu : u₀ ∈ level D.T (A₀.ht i)) (huw : u₀ ⊆ w) :
    apply (D.view (level D.T α) u₀ (line (A₀.label i))) v = value (A₀.label i) t := by
  have hle : dom v ⊆ dom u₀ := by
    rw [(ZFSet.mem_sep.mp hv).2, (ZFSet.mem_sep.mp hu).2]
    exact hl
  have h := (D.bare hm).shift_mono (ZFSet.mem_sep.mp hu).1 (ZFSet.mem_sep.mp C₀.node).1
    huw (ZFSet.mem_sep.mp hv).1 hle
  rw [D.view_spec hm hl hu (hd.row _ hi) hv, value, ← hd.height _ hi,
    D.restrict_eq ht (D.change_level hm hv hu hl) (fun _ h' ↦ hvt (h h'))]

end Cut

end Chart

end TopologyByExample.Forcing.LevelSelection
