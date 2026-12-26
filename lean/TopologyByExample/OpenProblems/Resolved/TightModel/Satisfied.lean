/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.RowRequests

/-!
# A single request on a token

Success can be checked using only the trace of a test below the
cut. The projection is a simultaneous limit of earlier successful
rows. Closedness then gives actual membership at the cut.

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

/-- Success witnessed by a sequence of earlier rows. -/
def Satisfied (K δ α w F z : ZFSet.{u}) :=
  ∃ g ∈ D.strings (level D.T α), ∃ B ∈ Indices.pool V,
    D.Joint (level D.T α) g B (D.view (level D.T α) w z) ∧
    ∃ n ∈ ZFSet.omega, ∀ k ∈ B, n ∈ k → apply g k ∈ K ∧ S.Before δ α w F (apply g k)

/-- The master witness sequence supplies each individual test. -/
theorem satisfied (hm : Merging D.T) (hf : f ∈ D.strings (level D.T δ))
    (hb : B ∈ Indices.pool V) (hz : z ∈ D.rows δ) (hl : D.Joint (level D.T δ) f B z)
    (h : S.Approximates K δ f B) (ha : α ∈ δ) (hw : w ∈ level D.T δ)
    (hF : F ∈ apply S.f α) (hk : F ∈ K) : S.Satisfied K δ α w F z := by
  have hδ := D.ht_level hw
  have hα := isOrdinal_aleph1In.isTransitive _ hδ ha
  have hle := (isOrdinal_aleph1In.mem hδ).isTransitive _ ha
  obtain ⟨g, hg, he⟩ := D.view_sequence hm hα hle hw hf
  obtain ⟨n, hn, hu⟩ := h α ha w hw F hF hk
  refine ⟨g, hg, B, hb, D.joint_view hm hle hw hf hz he hl, n, hn, fun k h' hnk ↦ ?_⟩
  rw [he _ ((Indices.mem_pool.mp hb).2.1 h')]
  exact hu k h' hnk

/-- The limit belongs to the closed test on the translated cone. -/
theorem accepted (hm : Merging D.T) (hz : z ∈ D.rows δ) (ha : α ∈ δ)
    (hw : w ∈ level D.T δ) (hf : F ∈ apply S.f α) (hs : S.Satisfied K δ α w F z) :
    ZFSet.pair (replacePrefix (apply S.c α) w) (D.view (level D.T α) w z) ∈ F := by
  have hδ := D.ht_level hw
  have hα := isOrdinal_aleph1In.isTransitive _ hδ ha
  have hle := (isOrdinal_aleph1In.mem hδ).isTransitive _ ha
  have hu := D.change_level hm (S.node hα) hw hle
  have hc := (ZFSet.mem_sep.mp ((S.full hα).sub hf)).2.2 _
    (ZFSet.mem_sep.mp hu).1 (prefix_sub _ _)
  obtain ⟨g, hg, B, hb, h, n, hn, he⟩ := hs
  have hG := ((mem_funsIn omega_mem (D.rows_mem hα)).mp hg).2
  refine (ZFSet.mem_sep.mp (hc g hg B hb _ (D.view_row hm hα hle hw hz) h
    ⟨n, hn, fun k hk hnk ↦ ?_⟩)).2
  have hx := apply_mem_codomain hG ((Indices.mem_pool.mp hb).2.1 hk)
  exact ZFSet.mem_sep.mpr ⟨hx, S.before_up hm ha hw hf hx (he k hk hnk).2⟩

/-- A positive answer persists to the source of any later extension. -/
theorem accepted_above (hm : Merging D.T) (hz : z ∈ D.rows δ) (ha : α ∈ δ)
    (hw : w ∈ level D.T δ) (hf : F ∈ apply S.f α) (hs : S.Satisfied K δ α w F z)
    (ht : t ∈ D.T) (hwt : w ⊆ t) :
    ZFSet.pair (replacePrefix (apply S.c α) t) (D.view (level D.T α) w z) ∈ F := by
  have hδ := D.ht_level hw
  have hα := isOrdinal_aleph1In.isTransitive _ hδ ha
  have hle := (isOrdinal_aleph1In.mem hδ).isTransitive _ ha
  obtain ⟨hc, he⟩ := ZFSet.mem_sep.mp (S.node hα)
  have hl : dom (apply S.c α) ⊆ dom w := by rw [he, (ZFSet.mem_sep.mp hw).2]; exact hle
  have hw' := (ZFSet.mem_sep.mp hw).1
  exact (ZFSet.mem_sep.mp ((S.full hα).sub hf)).2.1 _
    ((D.bare hm).shifted hc hw' hl) (prefix_sub _ _)
    _ ((D.bare hm).shifted hc ht (fun _ h ↦ dom_sub hwt (hl h)))
    ((D.bare hm).shift_mono hw' ht hwt hc hl) _ (D.view_row hm hα hle hw hz)
    (S.accepted hm hz ha hw hf hs)

/-- Avoidance of a basic open follows from its level-zero requirement. -/
theorem avoids (hm : Merging D.T) (hz : z ∈ D.rows δ) (hδ : ∅ ∈ δ)
    (hw : w ∈ level D.T δ) (hi : i ∈ D.I) (hs : S.Satisfied K δ ∅ w (D.avoid i) z) :
    D.Miss w (apply z w) i := by
  have h := S.accepted hm hz hδ hw (S.escapes i hi) hs
  have he : apply S.c ∅ = ∅ := by
    have hc := S.node (D.ht_level D.root)
    exact (TreePoset.eq_of_dom (TreePoset.tree_isFunction D.souslin (ZFSet.mem_sep.mp hc).1)
      (ZFSet.empty_subset _) (fun _ h ↦ h)
      ((ZFSet.mem_sep.mp D.root).2.trans (ZFSet.mem_sep.mp hc).2.symm)).symm
  have he' := D.change_self hm (ZFSet.mem_sep.mp D.root).1 (ZFSet.mem_sep.mp hw).1
    (ZFSet.empty_subset _)
  have h' := (mem_relation.mp h).2.2
  rw [he, he', D.view_spec hm (ZFSet.empty_subset _) hw hz D.root, he'] at h'
  exact h'

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
