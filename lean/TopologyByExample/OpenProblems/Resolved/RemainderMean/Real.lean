/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.RemainderMean.Nat
import TopologyByExample.OpenProblems.Resolved.RemainderMean.Intervals
import TopologyByExample.OpenProblems.Resolved.RemainderStars

/-!
# There is no continuous mean on the real remainder

A mean on ℝ* would send the square of a small neighbourhood of any
point of the chosen copy of ℕ* into the part on which rounding is
defined. Compose with rounding to obtain a local mean on ℕ*.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.RemainderMean

open Set Filter Topology

open RemainderStars PearlTopologyProceedings2

/-- Negative answer to Rudin's question on means on ℝ*, TBE-OP-4277. -/
theorem no_real_mean : ¬ RudinD8RealRemainderAdmitsMean := by
  classical
  rintro ⟨m, hm, hd, hs⟩
  obtain ⟨p, _⟩ := star_nonempty infinite_univ
  let f (z : BetaNatRemainder × BetaNatRemainder) := m (includeNat z.1, includeNat z.2)
  have hf : Continuous f := hm.comp
    ((continuous_includeNat.comp continuous_fst).prodMk (continuous_includeNat.comp continuous_snd))
  have ht : {z | (f z).val ∈ hull univ} ∈ 𝓝 (p, p) :=
    hf.continuousAt (show {y : RealStar | y.val ∈ hull univ} ∈ 𝓝 (f (p, p)) by
      change _ ∈ 𝓝 (m (includeNat p, includeNat p))
      rw [hd]
      exact includeNat_nhds p)
  rw [nhds_prod_eq] at ht
  obtain ⟨U, hu, V, hv, h⟩ := mem_prod_iff.mp ht
  obtain ⟨C, hC, hp, hc⟩ :=
    exists_isClopen_subset isOpen_interior (mem_interior_iff_mem_nhds.mpr (inter_mem hu hv))
  let r (q : BetaNatRemainder) := if q ∈ C then q else p
  have hr (q) : r q ∈ U ∩ V := by
    apply hc.trans interior_subset
    unfold r
    split
    · assumption
    · exact hp
  have hr' : Continuous r := by
    rw [continuous_iff_continuousAt]
    intro q
    by_cases hq : q ∈ C
    · apply continuousAt_id.congr
      filter_upwards [hC.isOpen.mem_nhds hq] with x hx
      exact (ite_eq_left hx).symm
    · apply (continuousAt_const (y := p)).congr
      filter_upwards [hC.compl.isOpen.mem_nhds hq] with x hx
      exact (ite_eq_right hx).symm
  let g (z : BetaNatRemainder × BetaNatRemainder) : {y : RealStar // y.val ∈ hull univ} :=
    ⟨f (r z.1, r z.2), h ⟨(hr _).1, (hr _).2⟩⟩
  have hg : Continuous g := (hf.comp ((hr'.comp continuous_fst).prodMk
    (hr'.comp continuous_snd))).subtype_mk _
  let k (y : {y : RealStar // y.val ∈ hull univ}) := snap y.val y.prop
  refine no_local_mean (m := k ∘ g) (continuous_snap.comp hg) ?_ p ?_
  · intro x y
    exact congrArg k (show g (x, y) = g (y, x) from Subtype.ext (hs _ _))
  · filter_upwards [hC.isOpen.mem_nhds hp] with x hx
    have hu := mem_of_mem_nhds (includeNat_nhds x)
    let u : {y : RealStar // y.val ∈ hull univ} := ⟨includeNat x, hu⟩
    have he : g (x, x) = u := by
      apply Subtype.ext
      change m (includeNat (r x), includeNat (r x)) = includeNat x
      rw [hd, show r x = x from ite_eq_left hx]
    exact (congrArg k he).trans (snap_includeNat x _)

end TopologyByExample.OpenProblems.Resolved.RemainderMean
