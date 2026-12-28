/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OverlappingSequences
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Spaces.OverlappingSequences

/-!
# Shifts of overlapping convergent sequences

Each shift takes one point from a private sequence into the common
sequence. These homeomorphisms converge to the identity in the
compact-open topology, but their inverses do not.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OverlappingSequences

open Space

private def line (N : ℕ) : ℤ → Space
  | .ofNat k => dot none (N + k)
  | .negSucc k => dot (some true) (N + k)

private theorem inj (N : ℕ) : Function.Injective (line N) := by
  rintro (m | m) (n | n) h <;> simp_all [line]

open scoped Classical in
private def shift (N : ℕ) : Equiv.Perm Space :=
  (Equiv.addRight (1 : ℤ)).extendDomain (Equiv.ofInjective (line N) (inj N))

private theorem apply_line (N : ℕ) (n : ℤ) :
    shift N (line N n) = line N (n + 1) := by
  classical
  exact (Equiv.addRight (1 : ℤ)).extendDomain_apply_image
    (Equiv.ofInjective (line N) (inj N)) n

private theorem apply_off (N : ℕ) (x : Space) (h : x ∉ range (line N)) :
    shift N x = x := by
  classical
  exact (Equiv.addRight (1 : ℤ)).extendDomain_apply_not_subtype
    (Equiv.ofInjective (line N) (inj N)) h

private theorem apply_pole (N : ℕ) (b : Bool) : shift N (pole b) = pole b := by
  refine apply_off N _ ?_
  rintro ⟨n | n, h⟩ <;> simp [line] at h

private theorem shift_iff (N : ℕ) (x : Space) (b : Bool) (hne : x ≠ dot (some true) N) :
    shift N x ∈ patch (pole b) ↔ x ∈ patch (pole b) := by
  by_cases hr : x ∈ range (line N)
  · obtain ⟨n | (_ | n), rfl⟩ := hr
    · rw [apply_line]
      change dot none (N + (n + 1)) ∈ patch (pole b) ↔ dot none (N + n) ∈ _
      simp
    · exact (hne rfl).elim
    · rw [apply_line]
      change dot (some true) (N + n) ∈ patch (pole b) ↔ dot (some true) (N + (n + 1)) ∈ _
      simp
  rw [apply_off N x hr]

private theorem continuous_perm (g : Equiv.Perm Space) (e : Space)
    (fix : ∀ b, g (pole b) = pole b)
    (h : ∀ b x, x ≠ e → x ∈ patch (pole b) → g x ∈ patch (pole b)) : Continuous g := by
  refine continuous_def.mpr fun U hu x hx ↦ ?_
  cases x with
  | dot c n =>
    rw [patch_dot]
    exact (finite_singleton _).subset sdiff_subset
  | pole b =>
    have hb : pole b ∈ U := by simpa [fix] using (show g (pole b) ∈ U from hx)
    refine (((hu _ hb).preimage g.injective.injOn).insert e).subset ?_
    intro x hx
    exact or_iff_not_imp_left.mpr fun hn ↦ ⟨h b x hn hx.1, hx.2⟩

private def f (N : ℕ) : Space ≃ₜ Space where
  toEquiv := shift N
  continuous_toFun := continuous_perm _ (dot (some true) N) (apply_pole N)
    fun b x he ↦ (shift_iff N x b he).mpr
  continuous_invFun := continuous_perm (shift N).symm (shift N (dot (some true) N))
    (fun b ↦ (shift N).symm_apply_eq.mpr (apply_pole N b).symm)
    fun b x he hx ↦ by
      have hn : (shift N).symm x ≠ dot (some true) N :=
        fun h ↦ he ((shift N).symm_apply_eq.mp h)
      exact (shift_iff N _ b hn).mp (by simpa using hx)

private theorem tail {c d : Option Bool} (hc : ∀ b : Bool, c ≠ some !b → d ≠ some !b)
    {K U : Set Space} (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ m : ℕ, ∀ i ≥ m, ∀ j ≥ m, dot c i ∈ K → dot d j ∈ U := by
  have hi (e : Option Bool) : Function.Injective (dot e) := fun _ _ h ↦ (dot.inj h).2
  by_cases ho : ∃ b : Bool, pole b ∈ U ∧ c ≠ some !b
  · obtain ⟨b, hb, he⟩ := ho
    obtain ⟨M, hM⟩ := ((hU _ hb).preimage (hi d).injOn).bddAbove
    refine ⟨M + 1, fun _ _ j hj _ ↦ ?_⟩
    exact by_contra fun hn ↦ Nat.not_le.mpr hj (hM (show j ∈ dot d ⁻¹' (patch (pole b) \ U)
      from ⟨dot_mem_pole.mpr (hc b he), hn⟩))
  let W := ⋃ b : Bool, ⋃ _ : c = some !b, patch (pole b)
  have hw : IsOpen W := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ open_patch _
  have hf : (K \ W).Finite := by
    refine (hK.diff hw).finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
    rintro (b | ⟨e, n⟩) hx
    · have he : c = some !b := by_contra fun hn ↦ ho ⟨b, hKU hx.1, hn⟩
      exact (hx.2 (mem_iUnion₂.mpr ⟨b, he, self_patch _⟩)).elim
    · exact ⟨_, open_dot e n, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  obtain ⟨M, hM⟩ := (hf.preimage (hi c).injOn).bddAbove
  refine ⟨M + 1, fun i hi _ _ hx ↦ ?_⟩
  have hw' : dot c i ∉ W := by
    intro hy
    obtain ⟨b, he, hp⟩ := mem_iUnion₂.mp hy
    exact dot_mem_pole.mp hp he
  exact (Nat.not_le.mpr hi (hM (show i ∈ dot c ⁻¹' (K \ W) from ⟨hx, hw'⟩))).elim

/-- Inversion fails to be continuous in the compact-open topology. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space := by
  intro h
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  have hlim : Tendsto f atTop (𝓝 (Homeomorph.refl Space)) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hU hKU
    have hs : K ⊆ U := hKU
    obtain ⟨i, hi⟩ := tail (c := none) (d := none) (by simp) hK hU hs
    obtain ⟨j, hj⟩ := tail (c := some true) (d := some true) (by simp) hK hU hs
    obtain ⟨k, hk⟩ := tail (c := some true) (d := none) (by simp) hK hU hs
    filter_upwards [eventually_ge_atTop i, eventually_ge_atTop j, eventually_ge_atTop k]
      with N h₁ h₂ h₃ x hx
    change shift N x ∈ U
    by_cases hr : x ∈ range (line N)
    · obtain ⟨n | (_ | n), rfl⟩ := hr
      · rw [apply_line]
        exact hi (N + n) (by omega) (N + (n + 1)) (by omega) hx
      · rw [apply_line]
        exact hk N h₃ N h₃ hx
      · rw [apply_line]
        exact hj (N + (n + 1)) (by omega) (N + n) (by omega) hx
    rw [apply_off N x hr]
    exact hs hx
  have hinv := (h.continuous_symm.tendsto (Homeomorph.refl Space)).comp hlim
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hinv
  obtain ⟨N, hN⟩ := (hinv _ (compact_patch (pole false)) _ (open_patch (pole false))
    (fun _ hx ↦ hx)).exists
  have h0 : (f N).symm (dot none N) = dot (some true) N := by
    rw [Homeomorph.symm_apply_eq]
    exact (apply_line N (-1)).symm
  have hx : (f N).symm (dot none N) ∈ patch (pole false) :=
    hN (show dot none N ∈ patch (pole false) by simp)
  rw [h0] at hx
  simp at hx

end TopologyByExample.OverlappingSequences
