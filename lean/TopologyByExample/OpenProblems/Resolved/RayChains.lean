/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Field
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Order.IntermediateValue

/-!
# Chainable compactifications of a ray

For a path `p` on `[0, ∞)` with values in a compact metric space, let `C` be the closure of the set
of points `(t / (1 + t), p t)`. If the values `p t` with `t ≥ T` lie in closed sets which have maps
to the line with small fibres, and these maps are nonnegative and vanish at `p T`, then `C` has maps
to the line with small fibres as well: follow the first coordinate up to `T`, and then add the
given map. A continuum with such maps is chainable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.RayChains

open OpenProblems

variable {E : Type*} [MetricSpace E]

/-- The set `C` has continuous nonnegative functions with small fibres which vanish at `p`. -/
@[expose] def Thin (C : Set E) (p : E) : Prop :=
  ∀ ε > 0, ∃ φ : E → ℝ, Continuous φ ∧ (∀ a ∈ C, 0 ≤ φ a) ∧ φ p = 0 ∧
    ∀ a ∈ C, ∀ b ∈ C, φ a = φ b → dist a b < ε

/-- The closure of the graph of a path over a bounded interval. -/
@[expose] def chain (p : ℝ → E) : Set (ℝ × E) := closure ((fun t ↦ (t / (1 + t), p t)) '' Ici 0)

variable {p : ℝ → E}

theorem mem_chain {t : ℝ} (ht : 0 ≤ t) : (t / (1 + t), p t) ∈ chain p :=
  subset_closure ⟨t, ht, rfl⟩

theorem fst_mem {z : ℝ × E} (hz : z ∈ chain p) : z.1 ∈ Icc (0 : ℝ) 1 := by
  refine closure_minimal ?_ (isClosed_Icc.preimage continuous_fst) hz
  rintro _ ⟨t, ht, rfl⟩
  have ht : 0 ≤ t := ht
  exact ⟨by positivity, by rw [div_le_one (by linarith)]; linarith⟩

private theorem exists_seq {z : ℝ × E} (hz : z ∈ chain p) : ∃ t : ℕ → ℝ, (∀ n, 0 ≤ t n) ∧
    Tendsto (fun n ↦ t n / (1 + t n)) atTop (𝓝 z.1) ∧ Tendsto (fun n ↦ p (t n)) atTop (𝓝 z.2) := by
  obtain ⟨v, hv, hvz⟩ := mem_closure_iff_seq_limit.mp hz
  choose t ht htv using hv
  obtain rfl : (fun n ↦ (t n / (1 + t n), p (t n))) = v := funext htv
  exact ⟨t, ht, (continuous_fst.tendsto z).comp hvz, (continuous_snd.tendsto z).comp hvz⟩

/-- Before the end, the closure is the graph itself. -/
theorem snd_eq (hp : Continuous p) {z : ℝ × E} (hz : z ∈ chain p) (h1 : z.1 < 1) :
    z.2 = p (z.1 / (1 - z.1)) := by
  obtain ⟨t, ht, h2, h3⟩ := exists_seq hz
  refine tendsto_nhds_unique h3 (((hp.tendsto _).comp
    (h2.div (tendsto_const_nhds.sub h2) (by linarith))).congr fun n ↦ ?_)
  have := ht n
  rw [Function.comp_apply]
  congr 1
  simp only [Pi.div_apply]
  field

private theorem snd_mem (hp : Continuous p) {T : ℝ} (hT : 0 ≤ T) {P : Set E} (hP : IsClosed P)
    (h : ∀ t ≥ T, p t ∈ P) {z : ℝ × E} (hz : z ∈ chain p) (hzT : T / (1 + T) ≤ z.1) : z.2 ∈ P := by
  rcases hzT.eq_or_lt with h1 | h1
  · have h2 : T / (1 + T) < 1 := by rw [div_lt_one (by linarith)]; linarith
    rw [snd_eq hp hz (h1 ▸ h2), ← h1]
    refine h _ (le_of_eq ?_)
    field
  · obtain ⟨t, ht, h2, h3⟩ := exists_seq hz
    refine hP.mem_of_tendsto h3 ?_
    filter_upwards [h2.eventually (lt_mem_nhds h1)] with n hn
    refine h _ ?_
    have := ht n
    rw [div_lt_div_iff₀ (by linarith) (by linarith)] at hn
    nlinarith

/-- The closure of the graph of a path has functions with small fibres if the tails of the path
do. -/
theorem thin_chain (hp : Continuous p)
    (h : ∀ ε > 0, ∀ T₀, ∃ T ≥ T₀, ∃ P : Set E, IsClosed P ∧ (∀ t ≥ T, p t ∈ P) ∧
      ∃ ψ : E → ℝ, Continuous ψ ∧ (∀ a ∈ P, 0 ≤ ψ a) ∧ ψ (p T) = 0 ∧
        ∀ a ∈ P, ∀ b ∈ P, ψ a = ψ b → dist a b < ε) : Thin (chain p) (0, p 0) := by
  intro ε hε
  obtain ⟨T, hT, P, hP, hpP, ψ, hψ, hψ0, hψT, hψε⟩ := h ε hε ε⁻¹
  have hT0 : 0 < T := (inv_pos.mpr hε).trans_le hT
  set c := T / (1 + T) with hc
  have hc0 : 0 ≤ c := by positivity
  have hc1 : c < 1 := by rw [hc, div_lt_one (by linarith)]; linarith
  have hcε : 1 - c < ε := by
    have h1 : 1 - c = (1 + T)⁻¹ := by rw [hc]; field
    rw [h1, inv_lt_comm₀ (by linarith) hε]
    linarith
  have hcT {z : ℝ × E} (hz : z ∈ chain p) (h : z.1 = c) : z.2 = p T := by
    rw [snd_eq hp hz (h ▸ hc1), h]
    congr 1
    rw [hc]
    field
  have hPz {z : ℝ × E} (hz : z ∈ chain p) (h : c ≤ z.1) : z.2 ∈ P := snd_mem hp hT0.le hP hpP hz h
  let g (z : chain p) : ℝ := if z.val.1 ≤ c then z.val.1 else c + ψ z.val.2
  have hg : Continuous g := Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop)
    continuous_const fun z hz ↦ by rw [hcT z.property hz, hψT, add_zero, hz]
  obtain ⟨φ, hφ⟩ := ContinuousMap.exists_restrict_eq (isClosed_closure : IsClosed (chain p)) ⟨g, hg⟩
  have hφ (z : ℝ × E) (hz : z ∈ chain p) : φ z = if z.1 ≤ c then z.1 else c + ψ z.2 :=
    DFunLike.congr_fun hφ ⟨z, hz⟩
  have h0 : ((0 : ℝ), p 0) ∈ chain p := by simpa using mem_chain (p := p) le_rfl
  have hle {z : ℝ × E} (hz : z ∈ chain p) (h : c < z.1) : c ≤ φ z := by
    rw [hφ z hz, ite_eq_right h.not_ge]
    linarith [hψ0 _ (hPz hz h.le)]
  have hfar {a b : ℝ × E} (ha : a ∈ chain p) (hb : b ∈ chain p) (h1 : c ≤ a.1) (h2 : c ≤ b.1)
      (h : ψ a.2 = ψ b.2) : dist a b < ε := by
    refine max_lt ?_ (hψε _ (hPz ha h1) _ (hPz hb h2) h)
    rw [Real.dist_eq, abs_sub_lt_iff]
    constructor <;> linarith [(fst_mem ha).2, (fst_mem hb).2]
  have hmix {a b : ℝ × E} (ha : a ∈ chain p) (hb : b ∈ chain p) (h1 : a.1 ≤ c) (h2 : c < b.1)
      (h : φ a = φ b) : dist a b < ε := by
    have h3 := hle hb h2
    rw [← h, hφ a ha, ite_eq_left h1] at h3
    have h4 : a.1 = c := le_antisymm h1 h3
    refine hfar ha hb h4.ge h2.le ?_
    rw [hφ a ha, ite_eq_left h1, hφ b hb, ite_eq_right h2.not_ge, h4] at h
    rw [hcT ha h4, hψT]
    linarith
  refine ⟨φ, φ.continuous, fun a ha ↦ ?_, ?_, fun a ha b hb hab ↦ ?_⟩
  · rcases le_or_gt a.1 c with h | h
    · rw [hφ a ha, ite_eq_left h]
      exact (fst_mem ha).1
    · exact hc0.trans (hle ha h)
  · rw [hφ _ h0, ite_eq_left hc0]
  · rcases le_or_gt a.1 c with h1 | h1 <;> rcases le_or_gt b.1 c with h2 | h2
    · rw [hφ a ha, hφ b hb, ite_eq_left h1, ite_eq_left h2] at hab
      have h3 : a = b := Prod.ext hab (by
        rw [snd_eq hp ha (h1.trans_lt hc1), snd_eq hp hb (h2.trans_lt hc1), hab])
      rw [h3, dist_self]
      exact hε
    · exact hmix ha hb h1 h2 hab
    · rw [dist_comm]
      exact hmix hb ha h2 h1 hab.symm
    · rw [hφ a ha, hφ b hb, ite_eq_right h1.not_ge, ite_eq_right h2.not_ge] at hab
      exact hfar ha hb h1.le h2.le (by linarith)

theorem isCompact_chain {Q : Set E} (hQ : IsCompact Q) (h : ∀ t ≥ 0, p t ∈ Q) :
    IsCompact (chain p) :=
  (isCompact_Icc.prod hQ).of_isClosed_subset isClosed_closure fun _ hz ↦
    ⟨fst_mem hz, closure_minimal (by rintro _ ⟨t, ht, rfl⟩; exact h t ht)
      (hQ.isClosed.preimage continuous_snd) hz⟩

theorem isConnected_chain (hp : Continuous p) : IsConnected (chain p) := by
  refine (IsConnected.image isConnected_Ici _ ?_).closure
  refine ContinuousOn.prodMk ?_ hp.continuousOn
  exact continuousOn_id.div (by fun_prop) fun t ht ↦ by linarith [mem_Ici.mp ht]

theorem nontrivial_chain : (chain p).Nontrivial :=
  ⟨_, mem_chain le_rfl, _, mem_chain zero_le_one, fun h ↦ by
    have := congrArg Prod.fst h
    norm_num at this⟩

/-- A continuum with functions with arbitrarily small fibres is chainable. -/
theorem isChainableContinuum_of_maps {E : Type} [MetricSpace E] {C : Set E} (hc : IsCompact C)
    (hC : IsConnected C) (hn : C.Nontrivial)
    (h : ∀ ε > 0, ∃ φ : E → ℝ, Continuous φ ∧ ∀ a ∈ C, ∀ b ∈ C, φ a = φ b → dist a b < ε) :
    IsChainableContinuum C := by
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have : ConnectedSpace C := isConnected_iff_connectedSpace.mp hC
  have : Nontrivial C := hn.coe_sort
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    fun ε hε ↦ ?_⟩
  obtain ⟨a, ha, b, hb, hab⟩ := hn
  obtain ⟨φ, hφ, hφε⟩ := h (min ε (dist a b)) (lt_min hε (dist_pos.mpr hab))
  obtain ⟨m, M, hmM⟩ : ∃ m M, φ '' C = Icc m M :=
    ⟨_, _, eq_Icc_of_connected_compact (hC.image _ hφ.continuousOn) (hc.image hφ)⟩
  have hmem {z : E} (hz : z ∈ C) : φ z ∈ Icc m M := hmM ▸ mem_image_of_mem φ hz
  have hlt : m < M := by
    by_contra hle
    have h1 := hmem ha
    have h2 := hmem hb
    refine (hφε a ha b hb ?_).not_ge (min_le_right _ _)
    linarith [h1.1, h1.2, h2.1, h2.2]
  have hpos : 0 < M - m := by linarith
  refine ⟨fun z ↦ ⟨(φ z - m) / (M - m), ?_, ?_⟩, ?_, ?_, ?_⟩
  · exact div_nonneg (by linarith [(hmem z.property).1]) hpos.le
  · rw [div_le_one hpos]
    linarith [(hmem z.property).2]
  · fun_prop
  · intro y
    obtain ⟨z, hz, hzy⟩ : m + y * (M - m) ∈ φ '' C := by
      rw [hmM]
      constructor <;> nlinarith [y.property.1, y.property.2]
    refine ⟨⟨z, hz⟩, Subtype.ext ?_⟩
    change (φ z - m) / (M - m) = y
    rw [hzy, add_sub_cancel_left, mul_div_cancel_right₀ _ hpos.ne']
  · rintro y x₁ x₂ rfl h
    refine (hφε _ x₁.property _ x₂.property ?_).trans_le (min_le_left _ _)
    have h1 := congrArg Subtype.val h
    change (φ x₂ - m) / (M - m) = (φ x₁ - m) / (M - m) at h1
    rw [div_left_inj₀ hpos.ne'] at h1
    linarith

/-- Two copies of a continuum joined at a point. -/
theorem isChainableContinuum_wedge {E : Type} [MetricSpace E] {C : Set E} {p : E}
    (hc : IsCompact C) (hC : IsConnected C) (hn : C.Nontrivial) (hp : p ∈ C) (h : Thin C p) :
    IsChainableContinuum ↥(C ×ˢ {p} ∪ {p} ×ˢ C) := by
  refine isChainableContinuum_of_maps ((hc.prod isCompact_singleton).union
    (isCompact_singleton.prod hc)) ?_ ?_ fun ε hε ↦ ?_
  · exact (hC.prod isConnected_singleton).union ⟨(p, p), ⟨hp, rfl⟩, rfl, hp⟩
      (isConnected_singleton.prod hC)
  · obtain ⟨a, ha, b, hb, hab⟩ := hn
    exact ⟨(a, p), .inl ⟨ha, rfl⟩, (b, p), .inl ⟨hb, rfl⟩, fun h ↦ hab (congrArg Prod.fst h)⟩
  obtain ⟨φ, hφ, h0, hpφ, hφε⟩ := h ε hε
  have hmix {a b : E} (ha : a ∈ C) (hb : b ∈ C) (h : φ a - φ p = φ p - φ b) :
      dist (a, p) (p, b) < ε := by
    rw [hpφ] at h
    have h1 := h0 a ha
    have h2 := h0 b hb
    exact max_lt (hφε a ha p hp (by linarith)) (hφε p hp b hb (by linarith))
  refine ⟨fun z ↦ φ z.1 - φ z.2, by fun_prop, ?_⟩
  rintro ⟨a, a'⟩ (⟨ha, rfl⟩ | ⟨rfl, ha⟩) ⟨b, b'⟩ (⟨hb, hb'⟩ | ⟨hb', hb⟩) hab
  · obtain rfl : b' = a' := hb'
    refine max_lt (hφε a ha b hb (by simpa using hab)) ?_
    rwa [dist_self]
  · obtain rfl : b = a' := hb'
    exact hmix ha hb hab
  · obtain rfl : b' = a := hb'
    rw [dist_comm]
    exact hmix hb ha hab.symm
  · obtain rfl : b = a := hb'
    refine max_lt ?_ (hφε a' ha b' hb (by simpa using hab))
    rwa [dist_self]

end TopologyByExample.RayChains
