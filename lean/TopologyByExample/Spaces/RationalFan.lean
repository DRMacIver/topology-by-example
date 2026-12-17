/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.Spaces.PointedCofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SparseTwin045
public import TopologyByExample.Spaces.SparseTwin053
public import TopologyByExample.Spaces.TreeIncidence
public import TopologyByExample.Spaces.UltrafilterLimitFan

/-!
# The rational fan

Replace each isolated point of the sequential fan by a rational line. Convergence to
the vertex is detected on the fan, since each fixed rational coordinate eventually vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open SequentialFan

/-- A point of the fan carrying a rational coordinate away from the vertex. -/
@[ext]
structure RationalFan where
  /-- Projection to the ordinary fan. -/
  base : SequentialFan
  /-- Position in the rational fibre. -/
  coord : ℚ
  /-- The vertex has a singleton fibre. -/
  zero : base = vertex → coord = 0

namespace RationalFan

instance : Countable RationalFan :=
  Function.Injective.countable (f := fun p : RationalFan ↦ (p.base, p.coord))
    fun _ _ h ↦ RationalFan.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

/-- Product coordinates recording a single nonzero entry at most. -/
def embed (p : RationalFan) : SequentialFan × (SequentialFan → ℚ) :=
  (p.base, fun i ↦ if i = p.base then p.coord else 0)

instance : TopologicalSpace RationalFan := induced embed inferInstance

/-- The product coordinates determine the topology and distinguish points. -/
theorem embedding : IsEmbedding embed := by
  refine ⟨IsInducing.induced _, fun p q h ↦ ?_⟩
  have hb : p.base = q.base := congrArg Prod.fst h
  refine RationalFan.ext hb ?_
  simpa [embed, hb] using congrArg (fun z ↦ z.2 q.base) h

instance : T3Space RationalFan := embedding.t3Space

/-- Projection onto the ordinary fan is continuous. -/
theorem continuous_base : Continuous base := embedding.continuous.fst

/-- Zero section of the projection to the fan. -/
def spine (x : SequentialFan) : RationalFan := ⟨x, 0, fun _ ↦ rfl⟩

instance : Inhabited RationalFan := ⟨spine vertex⟩

/-- The zero section is continuous. -/
theorem continuous_spine : Continuous spine := by
  rw [embedding.toIsInducing.continuous_iff]
  have e : embed ∘ spine = fun x ↦ (x, fun _ ↦ 0) := by
    funext x
    refine Prod.ext rfl (funext fun i ↦ ?_)
    by_cases h : i = x <;> simp [embed, spine, h]
  rw [e]
  exact continuous_id.prodMk continuous_const

/-- The embedded sequential fan prevents first countability. -/
theorem not_firstCountable : ¬FirstCountableTopology RationalFan := fun _ ↦
  not_firstCountableTopology (IsEmbedding.of_leftInverse (f := base) (g := spine)
    (fun _ ↦ rfl) continuous_base continuous_spine).firstCountableTopology

/-- Rational fibre over an isolated point. -/
def fiber {x : SequentialFan} (h : x ≠ vertex) (q : ℚ) : RationalFan :=
  ⟨x, q, fun hx ↦ (h hx).elim⟩

/-- Every rational parametrisation of a fibre is continuous. -/
theorem continuous_fiber {x : SequentialFan} (h : x ≠ vertex) : Continuous (fiber h) := by
  rw [embedding.toIsInducing.continuous_iff]
  refine continuous_const.prodMk (continuous_pi fun i ↦ ?_)
  by_cases hi : i = x
  · simp only [fiber, hi, ite_true]
    exact continuous_id (X := ℚ)
  · simpa [embed, fiber, hi] using (continuous_const (y := (0 : ℚ)) (X := ℚ))

/-- Neither the vertex nor a point of a rational fibre is isolated. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint RationalFan := by
  rintro ⟨p, hp⟩
  by_cases h : p.base = vertex
  · have he : p = spine vertex := RationalFan.ext h (p.zero h)
    rw [he] at hp
    apply not_isOpen_singleton_vertex
    have hi : Function.Injective spine := fun _ _ e ↦ congrArg base e
    have e : spine ⁻¹' {spine vertex} = {vertex} := Set.ext fun _ ↦ hi.eq_iff
    rw [← e]
    exact hp.preimage continuous_spine
  · have he : p = fiber h p.coord := RationalFan.ext rfl rfl
    refine Rationals.not_hasIsolatedPoint ⟨p.coord, ?_⟩
    have e : fiber h ⁻¹' {p} = {p.coord} := Set.ext fun x ↦ by
      change fiber h x = p ↔ x = p.coord
      exact ⟨fun h' ↦ congrArg coord h', fun h' ↦ h' ▸ he.symm⟩
    rw [← e]
    exact hp.preimage (continuous_fiber h)

/-- Convergence to the vertex follows from convergence of the projections. -/
theorem tendsto_vertex {u : ℕ → RationalFan} (h : Tendsto (base ∘ u) atTop (𝓝 vertex)) :
    Tendsto u atTop (𝓝 (spine vertex)) := by
  rw [embedding.toIsInducing.tendsto_nhds_iff]
  refine h.prodMk_nhds (tendsto_pi_nhds.mpr fun i ↦ ?_)
  have he : ∀ᶠ n in atTop, (embed (u n)).2 i = 0 := by
    by_cases hi : i = vertex
    · exact Eventually.of_forall fun n ↦ by
        by_cases hn : i = (u n).base
        · simp [embed, hn, (u n).zero (hn.symm.trans hi)]
        · simp [embed, hn]
    · have hm : ({i}ᶜ : Set SequentialFan) ∈ 𝓝 vertex :=
        isOpen_compl_singleton.mem_nhds (Ne.symm hi)
      filter_upwards [h.eventually hm] with n hn
      have hn' : (u n).base ≠ i := hn
      simp [embed, Ne.symm hn']
  have hz : (embed (spine vertex)).2 i = 0 := by
    by_cases hi : i = vertex <;> simp [embed, spine, hi]
  change Tendsto _ _ (𝓝 ((embed (spine vertex)).2 i))
  rw [hz]
  exact tendsto_const_nhds.congr' (he.mono fun _ e ↦ e.symm)

instance : FrechetUrysohnSpace RationalFan := by
  refine ⟨fun s p hp ↦ ?_⟩
  by_cases h : p.base = vertex
  · have hv : vertex ∈ closure (base '' s) :=
      h ▸ continuous_base.continuousWithinAt.mem_closure_image hp
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hv
    choose v hvs hvu using hu
    have he : p = spine vertex := RationalFan.ext h (p.zero h)
    rw [he]
    exact ⟨v, hvs, tendsto_vertex (show Tendsto (base ∘ v) atTop (𝓝 vertex) from
      (funext hvu : base ∘ v = u).symm ▸ ht)⟩
  · have hq : p.coord ∈ closure (fiber h ⁻¹' s) := by
      refine mem_closure_iff.mpr fun t ht hpt ↦ ?_
      have ho := (isOpen_singleton_of_ne h).preimage continuous_base
      have hc : Continuous (fun y ↦ (embed y).2 p.base) :=
        (continuous_apply _).comp embedding.continuous.snd
      obtain ⟨y, ⟨hy, hyt⟩, hys⟩ := mem_closure_iff.mp hp _ (ho.inter (ht.preimage hc))
        ⟨rfl, by simpa [embed] using hpt⟩
      have hy' : y.base = p.base := hy
      have he : fiber h y.coord = y := RationalFan.ext hy'.symm rfl
      refine ⟨y.coord, ?_, show fiber h y.coord ∈ s from he.symm ▸ hys⟩
      simpa [embed, hy'] using hyt
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hq
    have he : fiber h p.coord = p := RationalFan.ext rfl rfl
    have hc := ((continuous_fiber h).tendsto p.coord).comp ht
    rw [he] at hc
    exact ⟨fiber h ∘ u, hu, hc⟩

end RationalFan

end TopologyByExample
