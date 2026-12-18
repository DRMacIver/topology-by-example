/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Theorems.CozeroComplements
import Mathlib.Tactic.TypeStar

/-!
# The punctured fan cap is not cozero complemented

For a cap `UltrafilterCap K` over a base `D`, all continuous real functions agree on the attached
points. Hence a continuous function `g` on the base vanishing on `K`, with a point of `K` in the
closure of `{g ≠ 0}`, yields a cozero set (the extension of `g` by zero) with no cozero
complement.

* `UltrafilterCap.not_cozeroComplementedSpace_of_mem_closure`: the general statement.
* `UltrafilterCap.fanCap_not_cozeroComplemented`: the fan caps `FanCap R`, via the truncated
  height `max 0 (1/4 - y)`.
* `UltrafilterCap.fanPoint_not_cozeroComplemented` and
  `UltrafilterCap.fanPower_not_cozeroComplemented`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UltrafilterCap

variable {D : Type*} [TopologicalSpace D] {K : Set D}

/-- A continuous real function takes the same value at any two attached points of a cap. -/
theorem attached_eq {h : UltrafilterCap K → ℝ} (hh : Continuous h) {x y : UltrafilterCap K}
    (hx : attached x) (hy : attached y) : h x = h y := by
  by_contra hne
  obtain ⟨O₁, O₂, h₁, h₂, hx', hy', hd⟩ := t2_separation hne
  have a := (isOpen_iff.mp (h₁.preimage hh)).2 x hx' hx
  have b := (isOpen_iff.mp (h₂.preimage hh)).2 y hy' hy
  obtain ⟨n, hn₁, hn₂⟩ := Ultrafilter.nonempty_of_mem (inter_mem a b)
  exact disjoint_left.mp hd hn₁ hn₂

/-- If a continuous function on the base vanishes on the attachment set and a point of the
attachment set lies in the closure of its support, then the cap is not cozero complemented. -/
theorem not_cozeroComplementedSpace_of_mem_closure {g : D → ℝ} (hg : Continuous g)
    (hK : ∀ d ∈ K, g d = 0) {k : D} (hk : k ∈ K) (hcl : k ∈ closure {d | g d ≠ 0}) :
    ¬ CozeroComplementedSpace (UltrafilterCap K) := by
  intro hcc
  have hf := continuous_zeroExtension hg hK
  have hU : IsCozero {x : UltrafilterCap K | extendZero g x ≠ 0} := by
    refine ⟨extendZero g, hf, ?_⟩
    ext x
    simp
  obtain ⟨V, hV, hd, hdense⟩ := hcc.out _ hU
  obtain ⟨h, hh, hVe⟩ := hV
  have hVo : IsOpen V := IsCozero.isOpen ⟨h, hh, hVe⟩
  have hW : IsOpen (range (natPt (K := K))) := by
    apply isOpen_of_large
    · have : basePt ⁻¹' range (natPt (K := K)) = ∅ := by
        ext d
        refine iff_of_false ?_ (notMem_empty d)
        rintro ⟨n, hn⟩
        exact Sum.inl_ne_inr hn
      rw [this]
      exact isOpen_empty
    · have : natPt ⁻¹' range (natPt (K := K)) = univ := by
        ext n
        simp
      rw [this]
      exact univ_mem
  obtain ⟨z, hzW, hz⟩ := hdense.inter_open_nonempty _ hW ⟨natPt 0, mem_range_self 0⟩
  obtain ⟨n, rfl⟩ := hzW
  have hzV : natPt n ∈ V := hz.resolve_left (fun hu ↦ hu rfl)
  have hc : h (natPt n) ≠ 0 := by
    intro h0
    have : natPt n ∈ h ⁻¹' {0} := h0
    rw [hVe] at this
    exact this hzV
  have hkV : basePt k ∈ V := by
    by_contra hn
    have h1 : basePt k ∈ Vᶜ := hn
    rw [← hVe] at h1
    exact hc ((attached_eq hh (x := natPt n) (y := basePt k) trivial hk).trans h1)
  obtain ⟨d, hdV, hdg⟩ := mem_closure_iff.mp hcl _ (isOpen_iff.mp hVo).1 hkV
  exact disjoint_left.mp hd (show basePt d ∈ {x : UltrafilterCap K | extendZero g x ≠ 0} from hdg)
    hdV

/-- Every fan cap is not cozero complemented. -/
theorem fanCap_not_cozeroComplemented {R : Type*} [TopologicalSpace R] :
    ¬ CozeroComplementedSpace (FanCap R) := by
  let h : KnasterKuratowski.params → ℝ := fun q ↦ max 0 (1/4 - q.val.2)
  have hh : Continuous h := continuous_const.max (continuous_const.sub
    (continuous_snd.comp continuous_subtypeVal))
  let g : KnasterKuratowski.params ⊕ R → ℝ := Sum.elim h (fun _ ↦ 0)
  have hg : Continuous g := continuous_sum_dom.mpr ⟨hh, continuous_const⟩
  set k₀ : KnasterKuratowski.params :=
    ⟨(KnasterKuratowski.someEndpoint, 1/4), KnasterKuratowski.someEndpoint_mem.1,
      ⟨by norm_num, by norm_num⟩, iff_of_true KnasterKuratowski.someEndpoint_mem
        ⟨1/4, by norm_num⟩⟩ with hk₀
  refine not_cozeroComplementedSpace_of_mem_closure hg (k := Sum.inl k₀) ?_ ?_ ?_
  · rintro (q|r) hq
    · exact max_eq_left (sub_nonpos.mpr hq)
    · rfl
  · exact (le_refl ((1:ℝ) / 4) : _)
  · have hcl : k₀ ∈ closure {q : KnasterKuratowski.params | h q ≠ 0} := by
      rw [Metric.mem_closure_iff]
      intro ε hε
      obtain ⟨e, he0, he2, he8⟩ : ∃ e : ℝ, 0 < e ∧ e ≤ ε / 2 ∧ e ≤ 1 / 8 :=
        ⟨min (ε / 2) (1 / 8), lt_min (by linarith) (by norm_num), min_le_left _ _,
          min_le_right _ _⟩
      obtain ⟨y', hr, h1, h2, h3⟩ := KnasterKuratowski.exists_height_gt
        (KnasterKuratowski.someEndpoint ∈ KnasterKuratowski.endpoints)
        (y := 1/4 - e) (by linarith) he0
      have hy' : y' < 1/4 := by linarith
      have hy0 : 0 < y' := by linarith
      have hrat : y' ∈ range ((↑) : ℚ → ℝ) := hr.mpr KnasterKuratowski.someEndpoint_mem
      refine ⟨⟨(KnasterKuratowski.someEndpoint, y'), KnasterKuratowski.someEndpoint_mem.1,
        ⟨hy0.le, h2⟩, iff_of_true KnasterKuratowski.someEndpoint_mem hrat⟩, ?_, ?_⟩
      · change max 0 (1/4 - y') ≠ 0
        rw [max_eq_right (by linarith)]
        exact (by linarith : (0:ℝ) < 1/4 - y').ne'
      · rw [Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        simp only [hk₀, sub_self, abs_zero]
        rw [max_eq_right (abs_nonneg _), abs_of_pos (by linarith)]
        linarith
    have := map_mem_closure (f := Sum.inl) continuous_inl hcl
      (t := {d : KnasterKuratowski.params ⊕ R | g d ≠ 0}) (fun q hq ↦ hq)
    exact this

/-- The fan attachment with an extra marked point is not cozero complemented. -/
theorem fanPoint_not_cozeroComplemented : ¬ CozeroComplementedSpace fanPoint :=
  fanCap_not_cozeroComplemented

/-- The fan attachment with the continuum power of the naturals attached is not cozero
complemented. -/
theorem fanPower_not_cozeroComplemented : ¬ CozeroComplementedSpace fanPower :=
  fanCap_not_cozeroComplemented

end TopologyByExample.UltrafilterCap
