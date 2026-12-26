/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PullBridge

/-!
# Centredness at successor and limit levels

The maximum rank of an earlier level in a finite list is attained.
After factoring through this level the disjoint classes of coordinates
can be treated in turn.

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

variable {γ c : ZFSet.{u}}

/-- A finite family of inherited tests can be met above any source on the cone. -/
theorem inherited_frequent (hm : Merging D.T) (he : D.Earlier γ c f)
    (ha : a ∈ level D.T γ) (hy : y ∈ D.Y)
    (hj : Set.Finite {x | x ∈ J}) (hi : ∀ x ∈ J, D.Inherited γ c f x) :
    D.Frequent (level D.T γ) a J := by
  classical
  intro t ht hat
  rcases ZFSet.eq_empty_or_nonempty J with rfl | ⟨X, hx⟩
  · obtain ⟨z, hz, -⟩ := D.constant_row (D.ht_level ha) hy
    exact ⟨t, ht, fun _ h ↦ h, z, hz, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  let I := {x | x ∈ J}
  have : Finite I := hj.to_subtype
  choose l hl w hw F hf hF using fun i : I ↦ hi i i.property
  have hs : (Set.univ : Set I).Finite := Set.finite_univ
  obtain ⟨k, -, hmax⟩ := hs.toFinset.exists_max_image (fun i ↦ (l i).rank)
    ⟨⟨X, hx⟩, hs.mem_toFinset.mpr (Set.mem_univ _)⟩
  have ho := isOrdinal_aleph1In.mem (D.ht_level ha)
  have hle (i : I) : l i ∈ l k ∨ l i = l k := by
    rcases (ho.mem (hl i)).mem_trichotomous (ho.mem (hl k)) with h | h | h
    · exact .inl h
    · exact .inr h
    exact (not_lt.mpr (hmax i (hs.mem_toFinset.mpr (Set.mem_univ _)))
      (ZFSet.rank_lt_of_mem h)).elim
  choose g hg hu using fun i ↦ D.bridge hm he (hl k) (hle i) (hw i) (hf i)
  obtain ⟨d, hd, htd, z, hz, h⟩ := D.many_groups hm (ho.isTransitive _ (hl k)) ha
    (he.node _ (hl k)) (he.full _ (hl k)) hy ht hat hg hw
  have hd' : γ ⊆ dom d := by
    rw [← (ZFSet.mem_sep.mp ha).2]
    exact dom_sub (fun _ h ↦ htd (hat h))
  refine ⟨d, hd, htd, z, hz, fun x hx ↦ ?_⟩
  let i : I := ⟨x, hx⟩
  change ZFSet.pair d z ∈ i.val
  rw [hF i]
  exact hu i d hd hd' z hz (h i)

/-- The next family exists whenever the inherited requirements form a ground set. -/
theorem extend_earlier (hm : Merging D.T) (he : D.Earlier γ c f)
    (ha : a ∈ level D.T γ) (hy : y ∈ D.Y)
    (hx : X ∈ V) (hs : ∀ x, x ∈ X ↔ D.Inherited γ c f x) :
    ∃ H, D.Full (level D.T γ) a H ∧
      ∀ α ∈ γ, ∀ w ∈ level D.T γ, ∀ F ∈ apply f α, D.pull α γ (apply c α) w F ∈ H := by
  have hl := level_mem D.tree (D.ht_level ha)
  have hv := trans hl ha
  obtain ⟨H, hsub, hh⟩ := D.full_exists hl hv hx
    (fun x h ↦ D.inherited_test hm he ha ((hs x).mp h)) (by
      intro J hj h
      exact D.inherited_frequent hm he ha hy
        ((mem_finSubsetsIn_iff (D.tests_mem hl hv)).mp hj).2
        fun x h' ↦ (hs x).mp (h h'))
  exact ⟨H, hh, fun α hα w hw F hf ↦ hsub ((hs _).mpr ⟨α, hα, w, hw, F, hf, rfl⟩)⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
