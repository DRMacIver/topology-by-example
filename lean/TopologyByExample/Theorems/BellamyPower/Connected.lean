/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.BellamyPower.Rules
import TopologyByExample.Theorems.IrreducibleBetween

/-!
# The tower is a continuum

Erase coordinate `n + 1` to compare stages `n` and `n + 1`. This gives
the same image at either stage. In the smaller set the erased coordinate
is either determined or can run freely around the circle, so the
fibres cannot cross a separation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

theorem continuous_gap (n : ℕ) : Continuous (gap n) := by
  refine continuous_finsetSum (f := fun i z ↦ Complex.normSq (values z i - (target n i).val))
    (Finset.range (n + 1)) ?_
  intro i _
  exact Complex.continuous_normSq.comp
    ((continuous_subtypeVal.comp (continuous_apply i)).sub continuous_const)

theorem closed_rule (n : ℕ) : IsClosed {z | rule n z} := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
  intro z hz
  change ¬rule n z at hz
  unfold rule at hz
  obtain ⟨hn, he⟩ := not_imp.mp hz
  have hc : ContinuousAt (fun x ↦ Circle.exp (gap n x)⁻¹) z :=
    Circle.exp.continuous.continuousAt.comp ((continuous_gap n).continuousAt.inv₀ hn)
  filter_upwards [(continuous_gap n).continuousAt.eventually_ne hn,
    ((continuous_apply (A := fun _ : ℕ ↦ Circle) (n + 1)).continuousAt.ne_iff_eventually_ne
      hc).mp he] with y hy hne
  exact fun h ↦ hne (h hy)

theorem stage_succ (n : ℕ) : stage (n + 1) = stage n ∩ {z | rule n z} := by
  ext z
  exact ⟨fun hz ↦ ⟨fun i hi ↦ hz i (Nat.lt_succ_of_lt hi), hz n n.lt_succ_self⟩,
    fun ⟨hz, hn⟩ i hi ↦ (Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi)).elim (hz i)
      (fun he ↦ he.symm ▸ (show rule n z from hn))⟩

theorem closed_stage (n : ℕ) : IsClosed (stage n) := by
  induction n with
  | zero => simp [stage]
  | succ n ih => rw [stage_succ]; exact ih.inter (closed_rule _)

/-- Forget the coordinate introduced by rule number `n`. -/
def erase (n : ℕ) (z : Stream) : Stream := update z (n + 1) 1

theorem continuous_erase (n : ℕ) : Continuous (erase n) :=
  continuous_id.update _ continuous_const

theorem update_stage {n : ℕ} {z : Stream} (hz : z ∈ stage n) {u : Circle}
    (hu : gap n z ≠ 0 → u = Circle.exp (gap n z)⁻¹) :
    update z (n + 1) u ∈ stage (n + 1) := by
  have h (i : ℕ) (hi : i ≤ n) : update z (n + 1) u i = z i :=
    update_of_ne (Nat.lt_succ_of_le hi).ne _ _
  rw [stage_succ]
  refine ⟨fun i hi ↦ (rule_congr fun k hk ↦ h k (hk.trans hi)).mpr (hz i hi), ?_⟩
  change rule n _
  unfold rule
  rwa [update_self, gap_congr h]

theorem erase_succ (n : ℕ) : erase n '' stage (n + 1) = erase n '' stage n := by
  refine Subset.antisymm (image_mono (by rw [stage_succ]; exact inter_subset_left)) ?_
  rintro _ ⟨z, hz, rfl⟩
  exact ⟨_, update_stage hz (fun _ ↦ rfl), by simp [erase]⟩

private theorem common_set {n : ℕ} {z w : Stream} (hz : z ∈ stage (n + 1))
    (hw : w ∈ stage (n + 1)) (he : erase n z = erase n w) :
    ∃ C ⊆ stage (n + 1), IsPreconnected C ∧ z ∈ C ∧ w ∈ C := by
  have hag (i : ℕ) (hi : i ≠ n + 1) : z i = w i := by
    simpa only [erase, update_of_ne hi] using congrFun he i
  by_cases hn : gap n z = 0
  · let f (u : Circle) := update z (n + 1) u
    have hf : Continuous f := continuous_const.update _ continuous_id
    refine ⟨range f, ?_, isPreconnected_range hf, ⟨z (n + 1), by simp [f]⟩, w (n + 1), ?_⟩
    · rintro _ ⟨u, rfl⟩
      rw [stage_succ] at hz
      exact update_stage hz.1 fun h ↦ (h hn).elim
    · funext i
      by_cases hi : i = n + 1
      · simp [f, hi]
      · exact (update_of_ne hi _ _).trans (hag i hi)
  · have hg : gap n z = gap n w := gap_congr fun i hi ↦ hag i (Nat.lt_succ_of_le hi).ne
    have heq : z = w := by
      funext i
      by_cases hi : i = n + 1
      · rw [hi, hz n n.lt_succ_self hn, hw n n.lt_succ_self (hg ▸ hn), hg]
      exact hag i hi
    exact ⟨{z}, singleton_subset_iff.mpr hz, isPreconnected_singleton,
      mem_singleton z, heq ▸ mem_singleton w⟩

theorem preconnected_stage (n : ℕ) : IsPreconnected (stage n) := by
  induction n with
  | zero => simpa [stage] using (isPreconnected_univ (α := Stream))
  | succ n ih =>
    have h := ih.image (erase n) (continuous_erase n).continuousOn
    rw [← erase_succ] at h
    apply isPreconnected_closed_iff.mpr
    rintro U V hu hv hcov ⟨z, hz, hzu⟩ ⟨w, hw, hwv⟩
    have hcl (A : Set Stream) (ha : IsClosed A) :
        IsClosed (erase n '' (stage (n + 1) ∩ A)) :=
      (((closed_stage _).inter ha).isCompact.image (continuous_erase n)).isClosed
    obtain ⟨_, _, ⟨x, ⟨hx, hxu⟩, rfl⟩, y, ⟨hy, hyv⟩, he⟩ :=
      isPreconnected_closed_iff.mp h _ _ (hcl _ hu) (hcl _ hv)
        (by
          rintro _ ⟨a, ha, rfl⟩
          exact (hcov ha).imp (fun h ↦ ⟨a, ⟨ha, h⟩, rfl⟩) (fun h ↦ ⟨a, ⟨ha, h⟩, rfl⟩))
        ⟨_, ⟨z, hz, rfl⟩, z, ⟨hz, hzu⟩, rfl⟩ ⟨_, ⟨w, hw, rfl⟩, w, ⟨hw, hwv⟩, rfl⟩
    obtain ⟨C, hc, hp, hx', hy'⟩ := common_set hx hy he.symm
    obtain ⟨t, ht, ht'⟩ := isPreconnected_closed_iff.mp hp U V hu hv (hc.trans hcov)
      ⟨x, hx', hxu⟩ ⟨y, hy', hyv⟩
    exact ⟨t, hc ht, ht'⟩

theorem closed_tower : IsClosed tower := by
  rw [tower_eq]
  exact isClosed_iInter closed_stage

instance : CompactSpace Tower := isCompact_iff_compactSpace.mp closed_tower.isCompact

theorem connected_tower : IsConnected tower := by
  refine ⟨⟨_, fill_mem (fun _ ↦ 1)⟩, ?_⟩
  rw [tower_eq]
  apply isPreconnected_iInter_of_directed closed_stage preconnected_stage
  exact fun i j ↦ ⟨max i j, fun _ h k hk ↦ h k (hk.trans_le (le_max_left _ _)),
    fun _ h k hk ↦ h k (hk.trans_le (le_max_right _ _))⟩

instance : ConnectedSpace Tower := isConnected_iff_connectedSpace.mp connected_tower

end TopologyByExample.BellamyPower
