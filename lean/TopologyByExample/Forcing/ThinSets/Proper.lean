/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Masters
public import TopologyByExample.Forcing.ThinSets.Fusion
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Paired master conditions for the P-ideal forcing

An isomorphism between countable submodels fixes the points of each condition
when the underlying space consists of hereditarily countable sets. In the fusion
we keep all promises from both models which are still possible at the limit.
This gives a single lower bound for the descending sequence and its image.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets.IsPIdeal

open TransitiveModel TreePoset PPointLimit ProperIteration
open FarRelationRows (fst fst_pair definable_fst definable_snd fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I a p W K K₁ K₂ h θ : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

variable (S : IsPIdeal V X I)

include S

private theorem map_cond (hX : X ⊆ heredCardLtIn V (aleph1In V)) (H : IsoPair V θ K₁ K₂ h)
    (hP : conds V X I ∈ K₁) (hh : apply h (conds V X I) = conds V X I)
    (hp : p ∈ conds V X I) (hpK : p ∈ K₁) :
    apply h p ∈ conds V X I ∧ fst (apply h p) = fst p := by
  have ha := (mem_conds hp).1
  have hm := mem_heredCardLtIn_of_subset aleph1In_mem isRegularCardinalIn_aleph1In
    omega_mem_aleph1In (trans S.mem ha) (fun _ hx ↦ hX (S.sub ha hx))
    ⟨_, omega_mem_aleph1In, S.countable ha⟩
  refine ⟨hh ▸ (H.mem_iff hpK hP).mp hp, ?_⟩
  have hpair := eq_cond hp
  rw [hpair] at hpK
  obtain ⟨h₁, h₂⟩ := H.model₁.unpair hpK
  conv_lhs => rw [hpair, cond, H.map_pair h₁ h₂, fst_pair, H.fix h₁ hm]

/-- Keep every promise in the countable set `W` which is compatible with `a`. -/
private theorem exists_limit (ha : a ∈ I) (hW : W ∈ V) (hw : IsCountableIn V W) :
    ∃ q ∈ conds V X I, ∀ p ∈ conds V X I, fst p ⊆ a → promises p ⊆ W →
      (∀ z ∈ promises p, Keeps I 𝒯 z a ∅) → S.poset.Le q p := by
  let Y := ZFSet.sep (fun z ↦ Keeps I 𝒯 z a ∅) (W ∩ base V I)
  have hY : Y ∈ V := by
    have hI := S.mem
    have ht := finSubsetsIn_mem S.space
    have haV := trans S.mem ha
    have he := empty_mem V
    refine sep_mem_of_definable ?_ (inter_mem hW S.base_mem)
    unfold Keeps Almost
    zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  have hy : Y ∈ ctbl V (base V I) :=
    (mem_ctbl S.base_mem).mpr ⟨hY, fun _ h ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp h).1).2,
      isCountableIn_of_subset hY hW
        (fun _ h ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp h).1).1) hw⟩
  have hq := cond_mem.mpr ⟨ha, hy, fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
  refine ⟨_, hq, fun p hp hsub hs hk ↦ S.le_iff.mpr ⟨hq, hp, ?_⟩⟩
  rw [CondLe, fst_cond, promises_cond]
  exact ⟨hsub, fun _ h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.mem_inter.mpr ⟨hs h,
    ((mem_ctbl S.base_mem).mp (mem_conds hp).2.1).2.1 h⟩, hk _ h⟩⟩

private theorem promises_subset (hK : Model V θ K) (hp : p ∈ conds V X I) (hpK : p ∈ K) :
    promises p ⊆ K :=
  hK.countable_subset (components hK hp hpK).2.1
    ((mem_ctbl S.base_mem).mp (mem_conds hp).2.1).2.2

/-- **Paired masters and hence total properness and the isomorphism condition.** -/
theorem hasPairedMasters (hX : X ⊆ heredCardLtIn V (aleph1In V)) :
    HasPairedMasters V S.poset := by
  intro θ K₁ K₂ h H hP hh hl hhl p hp hpK
  have hW := union_mem H.left.1 H.right.1
  have hw := isCountableIn_union H.left.1 H.right.1 H.left.2.1 H.right.2.1
  have h₁ : K₁ ⊆ K₁ ∪ K₂ := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have h₂ : K₂ ⊆ K₁ ∪ K₂ := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨a, ha, P, hPK, hP0, hle, hd, hs, hk⟩ :=
    S.fusion H.model₁ hl hp hpK hW h₁ hw
  obtain ⟨q, -, hq⟩ := S.exists_limit ha hW hw
  have hm (n) := S.map_cond hX H hP hh (hPK n).1 (hPK n).2
  have hle' (m n : ℕ) (hmn : m ≤ n) : S.poset.Le (apply h (P n))
      (apply h (P m)) := by
    have h' := (H.mem_iff (H.model₁.pair (hPK n).2 (hPK m).2) hl).mp (hle m n hmn)
    rw [hhl, H.map_pair (hPK n).2 (hPK m).2] at h'
    exact h'
  have hb (n) : S.poset.Le q (P n) ∧ S.poset.Le q (apply h (P n)) := by
    have hy := S.promises_subset H.model₁ (hPK n).1 (hPK n).2
    have hy' := S.promises_subset H.model₂ (hm n).1 (H.image (hPK n).2)
    refine ⟨hq _ (hPK n).1 (hs n) (fun _ h ↦ h₁ (hy h)) fun z hz ↦
      hk z (h₁ (hy hz)) ⟨n, fun m hnm ↦ ?_⟩,
      hq _ (hm n).1 (by rw [(hm n).2]; exact hs n) (fun _ h ↦ h₂ (hy' h)) fun z hz ↦
        hk z (h₂ (hy' hz)) ⟨n, fun m hnm ↦ ?_⟩⟩
    · exact (mem_conds (hPK m).1).2.2 z ((S.le_iff.mp (hle n m hnm)).2.2.2 hz)
    · rw [← (hm m).2]
      exact (mem_conds (hm m).1).2.2 z ((S.le_iff.mp (hle' n m hnm)).2.2.2 hz)
  refine ⟨q, hP0 ▸ (hb 0).1, fun D hD _ h ↦ ?_⟩
  obtain ⟨n, hn⟩ := hd D hD h
  exact ⟨_, hn, (hPK n).2, hb n⟩

end TopologyByExample.Forcing.ThinSets.IsPIdeal
