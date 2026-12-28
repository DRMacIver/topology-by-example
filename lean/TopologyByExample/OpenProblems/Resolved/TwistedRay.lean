/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.RayChains
import TopologyByExample.OpenProblems.Resolved.RayFoldings

/-!
# A chainable continuum without small folded maps onto dendroids

Minc asked whether a chainable continuum is hereditarily decomposable if and only if it has a
continuous map onto a dendroid such that each point has at most two preimages. We show that the
answer is no: a ray which approaches an arc along a wave with asymmetric double peaks of all sizes
gives a hereditarily decomposable chainable continuum without such a map.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Metric
open TopologyByExample.RayChains TopologyByExample.RestlessWaves TopologyByExample.RayFoldings

namespace TopologyByExample.OpenProblems.Resolved.TwistedRay

section Cut

variable {W : Type*} [TopologicalSpace W] [ConnectedSpace W]

private theorem isPreconnected_half {s u : Set W} {z : W} (hs : IsClosed s) (hu : IsClosed u)
    (hsu : s ∪ u = univ) (hz : z ∈ s) (hsz : ∀ v ∈ s, v ∈ u → v = z) : IsPreconnected s := by
  have key {t t' : Set W} (ht : IsClosed t) (ht' : IsClosed t') (hst : s ⊆ t ∪ t') (hzt : z ∈ t)
      (hst' : (s ∩ t').Nonempty) : (s ∩ (t ∩ t')).Nonempty := by
    have hcov : univ ⊆ (t ∪ u) ∪ (s ∩ t') := by
      intro v _
      rcases hsu.ge (mem_univ v) with hv | hv
      · rcases hst hv with h | h
        · exact .inl (.inl h)
        · exact .inr ⟨hv, h⟩
      · exact .inl (.inr hv)
    obtain ⟨v, -, hv, hvs, hvt'⟩ := isPreconnected_closed_iff.mp isPreconnected_univ (t ∪ u)
      (s ∩ t') (ht.union hu) (hs.inter ht') hcov ⟨z, trivial, .inl hzt⟩ (by rwa [univ_inter])
    rcases hv with hv | hv
    · exact ⟨v, hvs, hv, hvt'⟩
    · obtain rfl := hsz v hvs hv
      exact ⟨v, hvs, hzt, hvt'⟩
  refine isPreconnected_closed_iff.mpr fun t t' ht ht' hst h h' ↦ ?_
  rcases hst hz with hzt | hzt
  · exact key ht ht' hst hzt h'
  · rw [inter_comm t]
    exact key ht' ht (hst.trans (union_comm _ _).subset) hzt h

/-- A continuum with a cut point is decomposable. -/
private theorem isDecomposableContinuum_of_level [CompactSpace W] [T2Space W] {g : W → ℝ}
    (hg : Continuous g) {x y z : W} (hx : g x < g z) (hy : g z < g y)
    (hz : ∀ v, g v = g z → v = z) : IsDecomposableContinuum W := by
  have h1 : IsClosed {v | g v ≤ g z} := isClosed_le hg continuous_const
  have h2 : IsClosed {v | g z ≤ g v} := isClosed_le continuous_const hg
  have h3 : {v | g v ≤ g z} ∪ {v | g z ≤ g v} = univ :=
    eq_univ_of_forall fun v ↦ le_total (g v) (g z)
  refine ⟨⟨⟨x, y, fun h ↦ (hx.trans hy).ne (congrArg g h)⟩, inferInstance, inferInstance,
    inferInstance⟩, _, _, h1.isCompact, ⟨⟨z, le_refl (g z)⟩, isPreconnected_half h1 h2 h3
      (le_refl (g z)) fun v hv hv' ↦ hz v (le_antisymm hv hv')⟩, fun h ↦ ?_, h2.isCompact,
    ⟨⟨z, le_refl (g z)⟩, isPreconnected_half h2 h1 (by rwa [union_comm]) (le_refl (g z))
      fun v hv hv' ↦ hz v (le_antisymm hv' hv)⟩, fun h ↦ ?_, h3⟩
  · exact hy.not_ge (h.ge (mem_univ y))
  · exact hx.not_ge (h.ge (mem_univ x))

end Cut

variable {w : ℝ → ℝ}

private theorem isHereditarilyDecomposable_chain (hw : Continuous w)
    (hc : IsContinuum (chain w)) : IsHereditarilyDecomposable (chain w) := by
  refine ⟨hc, fun K hK hKc hKn ↦ ?_⟩
  have := hc.2.2.2
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp hKc
  have : Nontrivial K := hKn.coe_sort
  have key {g : K → ℝ} (hg : Continuous g) {x y : K} (hxy : g x < g y)
      (h : ∀ u v, g u = g v → g u < g y → u = v) : IsDecomposableContinuum K := by
    obtain ⟨c, hxc, hcy⟩ := exists_between hxy
    obtain ⟨z, rfl⟩ := mem_range_of_exists_le_of_exists_ge hg ⟨x, hxc.le⟩ ⟨y, hcy.le⟩
    exact isDecomposableContinuum_of_level hg hxc hcy fun v hv ↦ h v z hv (hv ▸ hcy)
  by_cases h : ∃ k : K, k.val.val.1 < 1
  · obtain ⟨k, hk⟩ := h
    have hinj {u v : K} (huv : u.val.val.1 = v.val.val.1) (hu : u.val.val.1 < 1) : u = v := by
      refine Subtype.ext (Subtype.ext (Prod.ext huv ?_))
      rw [snd_eq hw u.val.property hu, snd_eq hw v.val.property (huv ▸ hu), huv]
    have hg : Continuous fun u : K ↦ u.val.val.1 := by fun_prop
    have hle (u : K) : u.val.val.1 ≤ 1 := (fst_mem u.val.property).2
    obtain ⟨k', hkk⟩ := exists_ne k
    rcases lt_trichotomy k.val.val.1 k'.val.val.1 with h1 | h1 | h1
    · exact key hg h1 fun u v huv hu ↦ hinj huv (hu.trans_le (hle _))
    · exact absurd (hinj h1 hk).symm hkk
    · exact key hg h1 fun u v huv hu ↦ hinj huv (hu.trans_le (hle _))
  · push Not at h
    have hg : Continuous fun u : K ↦ u.val.val.2 := by fun_prop
    have hinj {u v : K} (huv : u.val.val.2 = v.val.val.2) : u = v := by
      refine Subtype.ext (Subtype.ext (Prod.ext ?_ huv))
      rw [le_antisymm (fst_mem u.val.property).2 (h u),
        le_antisymm (fst_mem v.val.property).2 (h v)]
    obtain ⟨u, v, huv⟩ := exists_pair_ne K
    rcases lt_trichotomy u.val.val.2 v.val.val.2 with h1 | h1 | h1
    · exact key hg h1 fun _ _ h2 _ ↦ hinj h2
    · exact absurd (hinj h1) huv
    · exact key hg h1 fun _ _ h2 _ ↦ hinj h2

private theorem isChainableContinuum_chain (hw : Restless w) :
    IsChainableContinuum (chain w) := by
  refine isChainableContinuum_of_maps (isCompact_chain isCompact_Icc fun t _ ↦ hw.mem t)
    (isConnected_chain hw.continuous) nontrivial_chain fun ε hε ↦ ?_
  obtain ⟨φ, hφ, -, -, h⟩ := thin_chain hw.continuous (fun ε hε T₀ ↦ ⟨⌈T₀⌉₊, Nat.le_ceil _,
    Icc 0 1, isClosed_Icc, fun t _ ↦ hw.mem t, id, continuous_id, fun a ha ↦ ha.1, hw.zero _,
    fun a _ b _ hab ↦ by rwa [show a = b from hab, dist_self]⟩) ε hε
  exact ⟨φ, hφ, h⟩

private theorem limit_mem (hw : Restless w) {y : ℝ} (hy : y ∈ Icc (0 : ℝ) 1) :
    ((1 : ℝ), y) ∈ chain w := by
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨s, hs, hsy⟩ := hw.exists_near hy hε (ε⁻¹)
  have hs0 : 0 < s := (inv_pos.mpr hε).trans_le hs
  refine ⟨_, ⟨s, hs0.le, rfl⟩, max_lt ?_ (by rwa [dist_comm])⟩
  have h1 : 1 - s / (1 + s) = (1 + s)⁻¹ := by field
  rw [Real.dist_eq, h1, abs_of_pos (by positivity), inv_lt_comm₀ (by positivity) hε]
  linarith

/-- The ray in the continuum. -/
private noncomputable def rayPoint (w : ℝ → ℝ) (t : ℝ) : chain w :=
  ⟨_, mem_chain (p := w) (le_max_right t 0)⟩

/-- The limit arc in the continuum. -/
private noncomputable def limitPoint (hw : Restless w) (y : ℝ) : chain w :=
  ⟨_, limit_mem hw (projIcc 0 1 zero_le_one y).property⟩

private theorem rayMap (hw : Restless w) {Y : Type*} [MetricSpace Y] {f : chain w → Y}
    (hf : Continuous f)
    (h2 : ∀ y : Y, ∀ a b c : chain w, f a = y → f b = y → f c = y → a = b ∨ a = c ∨ b = c) :
    RayMap w (fun t ↦ f (rayPoint w t)) fun y ↦ f (limitPoint hw y) := by
  have : CompactSpace (chain w) :=
    isCompact_iff_compactSpace.mp (isCompact_chain isCompact_Icc fun t _ ↦ hw.mem t)
  have hR {s t : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) (h : rayPoint w s = rayPoint w t) : s = t := by
    have h1 : max s 0 / (1 + max s 0) = max t 0 / (1 + max t 0) :=
      congrArg (fun z : chain w ↦ z.val.1) h
    rw [max_eq_left hs, max_eq_left ht, div_eq_div_iff (by positivity) (by positivity)] at h1
    linarith
  have hL {x y : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) (hy : y ∈ Icc (0 : ℝ) 1)
      (h : limitPoint hw x = limitPoint hw y) : x = y := by
    have h1 : (projIcc (0 : ℝ) 1 zero_le_one x : ℝ) = projIcc (0 : ℝ) 1 zero_le_one y :=
      congrArg (fun z : chain w ↦ z.val.2) h
    rwa [projIcc_of_mem _ hx, projIcc_of_mem _ hy] at h1
  have hRL {s y : ℝ} (h : rayPoint w s = limitPoint hw y) : False := by
    have h1 : max s 0 / (1 + max s 0) = 1 := congrArg (fun z : chain w ↦ z.val.1) h
    have h3 : 0 ≤ max s 0 := le_max_right _ _
    rw [div_eq_one_iff_eq (by positivity)] at h1
    linarith
  have hc := hw.continuous
  have hcR : Continuous (rayPoint w) := by
    refine Continuous.subtype_mk (.prodMk (.div (by fun_prop) (by fun_prop) fun t ↦ ?_)
      (by fun_prop)) _
    have := le_max_right t 0
    positivity
  have hcL : Continuous (limitPoint hw) := Continuous.subtype_mk (by fun_prop) _
  refine ⟨hf.comp hcR, hf.comp hcL, fun {ε} hε ↦ ?_, fun h₁ h₂ h₃ h12 h23 ↦ ?_,
    fun h₁ h₂ h₃ h12 h23 ↦ ?_, fun hs hs' _ h h' ↦ ?_⟩
  · obtain ⟨δ, hδ, hδf⟩ := Metric.uniformContinuous_iff.mp
      (CompactSpace.uniformContinuous_of_continuous hf) ε hε
    refine ⟨δ⁻¹, fun t ht ↦ hδf ?_⟩
    have ht0 : 0 < t := (inv_pos.mpr hδ).trans_le ht
    change max (dist (max t 0 / (1 + max t 0)) 1)
      (dist (w (max t 0)) (projIcc (0 : ℝ) 1 zero_le_one (w t))) < δ
    rw [max_eq_left ht0.le, projIcc_of_mem _ (hw.mem t), dist_self]
    refine max_lt ?_ hδ
    have h1 : 1 - t / (1 + t) = (1 + t)⁻¹ := by field
    rw [dist_comm, Real.dist_eq, h1, abs_of_pos (by positivity), inv_lt_comm₀ (by positivity) hδ]
    linarith
  · rcases h2 _ _ _ _ (h12.trans h23) h23 rfl with h | h | h
    · exact .inl (hR h₁ h₂ h)
    · exact .inr (.inl (hR h₁ h₃ h))
    · exact .inr (.inr (hR h₂ h₃ h))
  · rcases h2 _ _ _ _ (h12.trans h23) h23 rfl with h | h | h
    · exact .inl (hL h₁ h₂ h)
    · exact .inr (.inl (hL h₁ h₃ h))
    · exact .inr (.inr (hL h₂ h₃ h))
  · rcases h2 _ _ _ _ h h' rfl with h1 | h1 | h1
    · exact hR hs hs' h1
    · exact (hRL h1).elim
    · exact (hRL h1).elim

/-- A hereditarily decomposable chainable continuum need not have a continuous map onto a dendroid
such that each point has at most two preimages. -/
theorem op1214 : ¬ Opit2Ch18To37.MincChainableHereditarilyDecomposableIffTwoOrOneToOneDendroid := by
  intro h
  obtain ⟨w, hw⟩ := exists_restless
  have hc := isChainableContinuum_chain hw
  obtain ⟨Y, _, f, hY, hf, -, h2⟩ :=
    (h (chain w) hc).mp (isHereditarilyDecomposable_chain hw.continuous hc.1.1)
  have := hY.1.2
  let := TopologicalSpace.metrizableSpaceMetric Y
  exact not_rayMap hY hw (rayMap hw hf h2)

end TopologyByExample.OpenProblems.Resolved.TwistedRay
