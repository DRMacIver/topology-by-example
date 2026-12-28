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

When the union of a condition's points and their images under a submodel
isomorphism still keeps the promises of the condition, fusion gives a
common lower bound for the descending sequence and its image. This applies
in particular when the points are hereditarily countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets.IsPIdeal

open TransitiveModel TreePoset PPointLimit ProperIteration
open FarRelationRows (fst snd fst_pair snd_pair definable_fst definable_snd fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I a p W K K₁ K₂ h θ : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

variable (S : IsPIdeal V X I)

include S

omit S in
private theorem map_cond (H : IsoPair V θ K₁ K₂ h)
    (hP : conds V X I ∈ K₁) (hh : apply h (conds V X I) = conds V X I)
    (hp : p ∈ conds V X I) (hpK : p ∈ K₁) :
    apply h p ∈ conds V X I ∧ fst (apply h p) = apply h (fst p) ∧ apply h I = I := by
  have hp' : apply h p ∈ conds V X I := hh ▸ (H.mem_iff hpK hP).mp hp
  obtain ⟨ha, hY, hI, ht⟩ := components H.model₁ hp hpK
  have hm : apply h p =
      cond (apply h I) (apply h 𝒯) (apply h (fst p)) (apply h (promises p)) := by
    conv_lhs => rw [eq_cond hp]
    have hT := H.model₁.pair hI ht
    rw [cond, H.map_pair ha (H.model₁.pair hY hT), H.map_pair hY hT, H.map_pair hI ht, cond]
  refine ⟨hp', by rw [hm, fst_cond], ?_⟩
  have he := congrArg (fun x ↦ fst (snd (snd x))) (hm.symm.trans (eq_cond hp'))
  simpa only [cond, snd_pair, fst_pair] using he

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

theorem promises_subset (hK : Model V θ K) (hp : p ∈ conds V X I) (hpK : p ∈ K) :
    promises p ⊆ K :=
  hK.countable_subset (components hK hp hpK).2.1
    ((mem_ctbl S.base_mem).mp (mem_conds hp).2.1).2.2

/-- If adding the images of the points keeps all promises, the order has paired masters. -/
theorem hasPairedMasters_of_keeps
    (hkeep : ∀ ⦃θ K L h p⦄, IsoPair V θ K L h → apply h I = I →
      p ∈ conds V X I → p ∈ K → ∀ z ∈ promises p, Keeps I 𝒯 z (joined h p) ∅) :
    HasPairedMasters V S.poset := by
  intro θ K₁ K₂ h H hP hh hl hhl p hp hpK
  have hW := union_mem H.left.1 H.right.1
  have hw := isCountableIn_union H.left.1 H.right.1 H.left.2.1 H.right.2.1
  have h₁ : K₁ ⊆ K₁ ∪ K₂ := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have h₂ : K₂ ⊆ K₁ ∪ K₂ := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hi := (map_cond H hP hh hp hpK).2.2
  obtain ⟨g, G, hg⟩ := H.symm
  have hgi : apply g I = I := by
    have he := hg _ (components H.model₁ hp hpK).2.2.1
    rwa [hi] at he
  obtain ⟨a, ha, P, hPK, hP0, hle, hd, hs, hk⟩ :=
    S.pairedFusion H hi hl hp hpK hW h₁ h₂ hw
  obtain ⟨q, -, hq⟩ := S.exists_limit ha hW hw
  have hm (n) := map_cond H hP hh (hPK n).1 (hPK n).2
  have hle' (m n : ℕ) (hmn : m ≤ n) : S.poset.Le (apply h (P n))
      (apply h (P m)) := by
    have h' := (H.mem_iff (H.model₁.pair (hPK n).2 (hPK m).2) hl).mp (hle m n hmn)
    rw [hhl, H.map_pair (hPK n).2 (hPK m).2] at h'
    exact h'
  have hb (n) : S.poset.Le q (P n) ∧ S.poset.Le q (apply h (P n)) := by
    have hy := S.promises_subset H.model₁ (hPK n).1 (hPK n).2
    have hy' := S.promises_subset H.model₂ (hm n).1 (H.image (hPK n).2)
    refine ⟨hq _ (hPK n).1 (fun _ h ↦ hs n (ZFSet.mem_union.mpr (.inl h)))
      (fun _ h ↦ h₁ (hy h)) fun z hz ↦
      hk z (h₁ (hy hz)) ⟨n, fun m hnm ↦ ?_⟩,
      hq _ (hm n).1 (by rw [(hm n).2.1]; exact fun _ h ↦ hs n (ZFSet.mem_union.mpr (.inr h)))
        (fun _ h ↦ h₂ (hy' h)) fun z hz ↦
        hk z (h₂ (hy' hz)) ⟨n, fun m hnm ↦ ?_⟩⟩
    · exact hkeep H hi (hPK m).1 (hPK m).2 z ((S.le_iff.mp (hle n m hnm)).2.2.2 hz)
    · have he : joined h (P m) = joined g (apply h (P m)) := by
        rw [joined, joined, (hm m).2.1, hg _ (components H.model₁ (hPK m).1 (hPK m).2).1]
        exact ZFSet.ext fun _ ↦ ZFSet.mem_union.trans (or_comm.trans ZFSet.mem_union.symm)
      rw [he]
      exact hkeep G hgi (hm m).1 (H.image (hPK m).2) z ((S.le_iff.mp (hle' n m hnm)).2.2.2 hz)
  refine ⟨q, hP0 ▸ (hb 0).1, fun D hD _ h ↦ ?_⟩
  obtain ⟨n, hn⟩ := hd D hD h
  exact ⟨_, hn, (hPK n).2, hb n⟩

/-- **Paired masters and hence total properness and the isomorphism condition.** -/
theorem hasPairedMasters (hX : X ⊆ heredCardLtIn V (aleph1In V)) :
    HasPairedMasters V S.poset := by
  apply S.hasPairedMasters_of_keeps
  intro θ K L h p H _ hp hpK z hz
  have ha := (mem_conds hp).1
  have hm := mem_heredCardLtIn_of_subset aleph1In_mem isRegularCardinalIn_aleph1In
    omega_mem_aleph1In (trans S.mem ha) (fun _ hx ↦ hX (S.sub ha hx))
    ⟨_, omega_mem_aleph1In, S.countable ha⟩
  rw [joined, H.fix (components H.model₁ hp hpK).1 hm]
  exact ((mem_conds hp).2.2 z hz).mono
    (fun _ hx hn ↦ (hn ((ZFSet.mem_union.mp hx).elim id id)).elim) (ZFSet.empty_subset _)

end TopologyByExample.Forcing.ThinSets.IsPIdeal
