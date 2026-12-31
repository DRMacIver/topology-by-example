/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Predict
import all TopologyByExample.Forcing.ThinSets.Proper
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# The ideal order protects reflection

Work in a larger countable model containing both submodels and the height
at which reflection is required. This includes every auxiliary promise
needed to rule out an unattainable row. At the limit the two sequences
of points agree because the points are hereditarily countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit ProperIteration TreePoset ThinSets ThinSets.IsPIdeal
open FarRelationRows (fst fst_pair)

namespace Ideal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K L h W X I a z p q : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

private theorem fixed (S : IsPIdeal V X I) (hX : X ⊆ heredCardLtIn V (aleph1In V))
    (H : IsoPair V θ K L h) (hp : p ∈ conds V X I) (hpK : p ∈ K) :
    apply h (fst p) = fst p := by
  have ha := (mem_conds hp).1
  have hm := mem_heredCardLtIn_of_subset aleph1In_mem isRegularCardinalIn_aleph1In
    omega_mem_aleph1In (trans S.mem ha) (fun _ hx ↦ hX (S.sub ha hx))
    ⟨_, omega_mem_aleph1In, S.countable ha⟩
  exact H.fix (components H.model₁ hp hpK).1 hm

private theorem join_eq (S : IsPIdeal V X I) (hX : X ⊆ heredCardLtIn V (aleph1In V))
    (H : IsoPair V θ K L h) (hp : p ∈ conds V X I) (hpK : p ∈ K) :
    joined h p = fst p := by
  rw [joined, fixed S hX H hp hpK]
  ext i
  rw [ZFSet.mem_union, or_self]

private theorem promise_mem (S : IsPIdeal V X I) (ha : a ∈ I)
    (hq : ∀ p ∈ conds V X I, fst p ⊆ a → promises p ⊆ W →
      (∀ z ∈ promises p, ThinSets.Keeps I 𝒯 z a ∅) → S.poset.Le q p)
    (hz : z ∈ W) (hzb : z ∈ base V I) (hk : ThinSets.Keeps I 𝒯 z a ∅) :
    z ∈ promises q := by
  have hzv := trans S.base_mem hzb
  have hy : {z} ∈ ctbl V (base V I) :=
    (mem_ctbl S.base_mem).mpr ⟨singleton_mem hzv,
      fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hzb, isCountableIn_singleton hzv⟩
  have hp := cond_mem.mpr ⟨ha, hy, fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hk⟩
  have hle := hq _ hp (by rw [fst_cond]) (by
      rw [promises_cond]
      exact fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hz)
    (by rw [promises_cond]; exact fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hk)
  exact (S.le_iff.mp hle).2.2.2 (by rw [promises_cond]; exact ZFSet.mem_singleton.mpr rfl)

/-- A P-ideal on a set of hereditarily countable points supplies protecting
paired masters. -/
theorem protects (S : IsPIdeal V X I) (hX : X ⊆ heredCardLtIn V (aleph1In V)) :
    Protected V S.poset := by
  intro θ K L h H hP hh hl hhl δ hδ A hA ha hrel p hp hpK
  have hU := union_mem H.left.1 H.right.1
  have hc := isCountableIn_union H.left.1 H.right.1 H.left.2.1 H.right.2.1
  obtain ⟨θ', W, hm, hw⟩ := exists_model (insert_mem hδ hU) (isCountableIn_insert hδ hU hc)
  have h₁ : K ⊆ W := fun _ h ↦ hw (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inl h)))
  have h₂ : L ⊆ W := fun _ h ↦ hw (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inr h)))
  have hδW := hw (ZFSet.mem_insert _ _)
  have hi := (map_cond H hP hh hp hpK).2.2
  obtain ⟨a, hai, P, hPK, hP0, hle, hd, hs, hk, hg⟩ := S.pairedFusionWith H hi hl hp hpK
    hm.elem.1 h₁ h₂ hm.elem.2.1
    (demand_def S H.left.1 hm.elem.1 hδ hA) fun D _ p hp hpK c hc hb ↦ by
      obtain ⟨q, hq, d, hd, hqp, hb, hs, hnew, ht⟩ :=
        exists_demand (D := D) S H.model₁ hm h₁ hP hl hp hpK hδW ha hrel hc hb
      refine ⟨q, hq, d, hd, hqp, hb, hs, ?_, ht⟩
      rw [join_eq S hX H hqp.mem_left hq, join_eq S hX H hp hpK]
      exact hnew
  obtain ⟨q, -, hq⟩ := S.exists_limit hai hm.elem.1 hm.elem.2.1
  have hm' (n) := map_cond H hP hh (hPK n).1 (hPK n).2
  have he (n) : joined h (P n) = fst (P n) := join_eq S hX H (hPK n).1 (hPK n).2
  have he' (n) : joined h (P n) = fst (apply h (P n)) := by
    rw [he, (hm' n).2.1, fixed S hX H (hPK n).1 (hPK n).2]
  have hle' (m n : ℕ) (hmn : m ≤ n) : S.poset.Le (apply h (P n)) (apply h (P m)) := by
    have ht := (H.mem_iff (H.model₁.pair (hPK n).2 (hPK m).2) hl).mp (hle m n hmn)
    rw [hhl, H.map_pair (hPK n).2 (hPK m).2] at ht
    exact ht
  have hb (n) : S.poset.Le q (P n) ∧ S.poset.Le q (apply h (P n)) := by
    have hy := S.promises_subset H.model₁ (hPK n).1 (hPK n).2
    have hy' := S.promises_subset H.model₂ (hm' n).1 (H.image (hPK n).2)
    refine ⟨hq _ (hPK n).1 (by rw [← he]; exact hs n)
      (fun _ h ↦ h₁ (hy h)) fun z hz ↦ hk z (h₁ (hy hz)) ⟨n, fun m hnm ↦ ?_⟩,
      hq _ (hm' n).1 (by rw [← he']; exact hs n) (fun _ h ↦ h₂ (hy' h)) fun z hz ↦
        hk z (h₂ (hy' hz)) ⟨n, fun m hnm ↦ ?_⟩⟩
    · rw [he]
      exact (mem_conds (hPK m).1).2.2 z ((S.le_iff.mp (hle n m hnm)).2.2.2 hz)
    · rw [he']
      exact (mem_conds (hm' m).1).2.2 z ((S.le_iff.mp (hle' n m hnm)).2.2.2 hz)
  refine ⟨q, hP0 ▸ (hb 0).1, ?_, ?_⟩
  · intro D hD _ h
    obtain ⟨n, hn⟩ := hd D hD h
    exact ⟨_, hn, (hPK n).2, hb n⟩
  · intro D hD u hu hud v hv hvq hvu
    obtain ⟨n, r, hrk, d, -, hpr, hnew, ht⟩ := hg _ (h₁ hD)
    have hvr := (hvq.trans (hb n).1).trans hpr
    rcases ht hD with ⟨b, hb, t, ht, htb, hrt⟩ | ⟨z, hz, hzb, hkeep, hno⟩
    · exact ⟨b, hb, t, ht, htb, .of_le (hvr.trans hrt)⟩
    rw [join_eq S hX H hpr.mem_right hrk] at hnew
    have hzq := promise_mem S hai hq hz hzb (hkeep.mono hnew (ZFSet.empty_subset _))
    exact (hno v hv hvr ⟨u, hu, hud, hvu⟩ ((S.le_iff.mp hvq).2.2.2 hzq)).elim

end Ideal

end TopologyByExample.Forcing.MarkedTree
