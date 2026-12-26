/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReachTag

/-!
# One step of reflection along a finite list of tuples

Read a decisive test backwards at a high entry. Given positivity,
read the test forwards at the model entry. The new tuple and a
witnessing prefix can both be chosen in the model, even when the
open test for insertion uses parameters outside it.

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

open PPointLimit ProperIteration ENS PartitionTight

namespace Filters

variable {D : Chart V} (S : D.Filters) {γ c : ZFSet.{u}}

/-- A section which contains the actual high entry on an extension
must already be positive at that entry. -/
theorem backwards (hm : Merging D.T) (hz : z ∈ D.rows δ) (ha : α ∈ δ)
    (hw : w ∈ level D.T δ) (hf : F ∈ apply S.f α) (hs : S.Satisfied K δ α w F z)
    (hd : D.Decides (level D.T α) (apply S.c α) (apply S.f α) A F)
    (ht : t ∈ D.T) (hwt : replacePrefix (apply S.c α) w ⊆ t)
    (he : ZFSet.pair t (D.view (level D.T α) w z) ∈ A) :
    D.Positive (level D.T α) (apply S.f α) A (replacePrefix (apply S.c α) w) := by
  have hδ := D.ht_level hw
  have hα := isOrdinal_aleph1In.isTransitive _ hδ ha
  have hle := (isOrdinal_aleph1In.mem hδ).isTransitive _ ha
  have hu := D.change_level hm (S.node hα) hw hle
  exact ((hd _ (ZFSet.mem_sep.mp hu).1 (prefix_sub _ _) _
    (D.view_row hm hα hle hw hz) (S.accepted hm hz ha hw hf hs)).resolve_right
      fun hn ↦ (hn t ht hwt).2 he).1

/-- A positive section on the source path has an earlier successful
tuple meeting all the open requirements passed by the model entry. -/
theorem forwards (hm : Merging D.T) (P : S.Prepared K) (N : Model V θ K)
    (hK : D.Supported K) (hz : z ∈ D.rows (Model.height V K))
    (ha : α ∈ Model.height V K) (hw : w ∈ level D.T (Model.height V K))
    (hs : S.Satisfied K (Model.height V K) α w F z)
    (hd : D.Decides (level D.T α) (apply S.c α) (apply S.f α) A F)
    (hA : A ∈ D.relations) (hak : A ∈ K)
    (ht : t ∈ D.T) (hwt : replacePrefix (apply S.c α) w ⊆ t)
    (htp : D.Positive (level D.T α) (apply S.f α) A t)
    {Q : ZFSet.{u} → Prop} (hq : D.Near (level D.T α) Q)
    (he : Q (D.view (level D.T α) w z)) :
    ∃ x ∈ D.rows α, x ∈ K ∧ Q x ∧ S.Before (Model.height V K) α w A x := by
  have hα := (ZFSet.mem_inter.mp ha).2
  have hle := (isOrdinal_aleph1In.mem N.height_mem).isTransitive _ ha
  obtain ⟨g, hg, B, hb, h, hh⟩ := hs
  obtain ⟨k, hk, hqk, hxk, d, hdt, hdd, had, hdw, hp⟩ :=
    D.near_term hq hg hb (D.view_row hm hα hle hw hz) h he
      (Q := fun x ↦ x ∈ K ∧ S.Before (Model.height V K) α w F x) hh
  have hG := ((mem_funsIn omega_mem (D.rows_mem hα)).mp hg).2
  have hx := apply_mem_codomain hG ((Indices.mem_pool.mp hb).2.1 hk)
  have hh := (hd d hdt had _ hx hp).resolve_right
    fun hn ↦ (hn t ht (fun _ h ↦ hwt (hdw h))).1 htp
  obtain ⟨x, hx, hk, hpx, hqx⟩ := D.supported_term N hK ha hA hak hdt
    (P.early N hdt hdd) hx hxk hh.2 hq hqk
  exact ⟨x, hx, hk, hqx, d, hdt, hdd, had, hdw, hpx⟩

/-- Reading a whole row satisfying every earlier test. -/
def Master (K z : ZFSet.{u}) :=
  z ∈ D.rows (Model.height V K) ∧
  ∀ α ∈ Model.height V K, ∀ w ∈ level D.T (Model.height V K),
    ∀ F ∈ apply S.f α, F ∈ K → S.Satisfied K (Model.height V K) α w F z

/-- One row meets all the tests in the countable model. -/
theorem master (hm : Merging D.T) (hy : y ∈ D.Y) (hcompact : D.Compact)
    (P : S.Prepared K) (N : Model V θ K) : ∃ z, S.Master K z := by
  obtain ⟨f, hf, B, hb, z, hz, hl, he⟩ := S.master_row hm hy hcompact P N
  exact ⟨z, hz, fun _ ha _ hw _ hF hk ↦ S.satisfied hm hf hb hz hl he ha hw hF hk⟩

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
