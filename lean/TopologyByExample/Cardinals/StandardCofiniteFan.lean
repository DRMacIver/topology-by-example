/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardFanTightness
public import TopologyByExample.Cardinals.StandardFanProducts
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Sequential fans inside the real cofinite fan

An injection of the spoke labels into the reals gives a closed embedding
of each sequential fan into the real cofinite fan, using natural numbers
as positions. Thus the product giving 𝔟* as its tightness embeds in the
countable power of the real cofinite fan.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace FanProduct

open CorePowerTransfers RealCofiniteFan

private theorem embeds {X I : Type} [TopologicalSpace X]
    (v : X) (p : I → ℕ → X) (hc : ∀ x, x = v ∨ ∃ i n, x = p i n)
    (ho : ∀ U : Set X, IsOpen U ↔ (v ∈ U → ∀ i, {n | p i n ∉ U}.Finite))
    (e : I ↪ ℝ) (f : X → RealCofiniteFan) (hv : f v = vertex)
    (hp : ∀ i n, f (p i n) = pt (n : ℝ) (e i)) : IsEmbedding f := by
  suffices IsClosedEmbedding f from this.isEmbedding
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · rw [continuous_def]
    intro U hu
    rw [ho]
    intro hx i
    have hf : {x | pt x (e i) ∉ U}.Finite := hu (hv ▸ (show f v ∈ U from hx)) (e i)
    refine (hf.preimage (Nat.cast_injective (R := ℝ)).injOn).subset ?_
    intro n hn
    exact fun h ↦ hn (show f (p i n) ∈ U by rw [hp]; exact h)
  · intro x y h
    rcases hc x with rfl | ⟨i, n, rfl⟩ <;> rcases hc y with rfl | ⟨j, m, rfl⟩
    · rfl
    · rw [hv, hp] at h
      cases h
    · rw [hp, hv] at h
      cases h
    rw [hp, hp] at h
    obtain ⟨hn, he⟩ := pt.inj h
    rw [e.injective he, Nat.cast_injective (R := ℝ) hn]
  intro D hd
  rw [← isOpen_compl_iff] at hd ⊢
  intro hx r
  have hdis : v ∈ Dᶜ := fun hv' ↦ hx ⟨v, hv', hv⟩
  have hf := (ho _).mp hd hdis
  by_cases he : r ∈ range e
  · obtain ⟨i, rfl⟩ := he
    refine ((hf i).image (Nat.cast : ℕ → ℝ)).subset ?_
    intro a ha
    obtain ⟨x, hD, he⟩ : pt a (e i) ∈ f '' D := of_not_not ha
    rcases hc x with rfl | ⟨j, n, rfl⟩
    · exact (hdis hD).elim
    rw [hp] at he
    obtain ⟨ha', he'⟩ := pt.inj he
    obtain rfl := e.injective he'
    exact ⟨n, fun h ↦ h hD, ha'⟩
  refine (finite_empty (α := ℝ)).subset ?_
  intro a ha
  obtain ⟨x, hD, he'⟩ : pt a r ∈ f '' D := of_not_not ha
  rcases hc x with rfl | ⟨j, n, rfl⟩
  · exact (hdis hD).elim
  rw [hp] at he'
  exact (he ⟨j, (pt.inj he').2⟩).elim

private theorem embeds_countable : ∃ f : SequentialFan → RealCofiniteFan, IsEmbedding f := by
  let f : SequentialFan → RealCofiniteFan
    | none => vertex
    | some (i, n) => pt n i
  exact ⟨f, embeds SequentialFan.vertex SequentialFan.pt SequentialFan.eq_vertex_or_exists_pt
    (fun _ ↦ SequentialFan.isOpen_iff) ⟨Nat.cast, Nat.cast_injective⟩ f rfl (fun _ _ ↦ rfl)⟩

/-- The sequential fan of size continuum embeds in the real cofinite fan. -/
theorem exists_embedding_continuumSequentialFan :
    ∃ f : CoreProductTransfers.ContinuumSequentialFan → RealCofiniteFan, IsEmbedding f := by
  obtain ⟨e⟩ : #(ℕ → ℕ) ≤ #ℝ := by
    rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0, mk_real]
  let f : CoreProductTransfers.ContinuumSequentialFan → RealCofiniteFan
    | none => vertex
    | some (i, n) => pt n (e i)
  refine ⟨f, embeds CoreProductTransfers.ContinuumSequentialFan.vertex
    CoreProductTransfers.ContinuumSequentialFan.pt ?_
    (fun _ ↦ CoreProductTransfers.ContinuumSequentialFan.isOpen_iff) e f rfl (fun _ _ ↦ rfl)⟩
  rintro (_ | ⟨i, n⟩)
  · exact Or.inl rfl
  exact Or.inr ⟨i, n, rfl⟩

theorem tightness_power : boundingStar ≤ tightness (ℕ → RealCofiniteFan) := by
  obtain ⟨_, he⟩ := embeds_countable
  obtain ⟨_, hf⟩ := exists_embedding_continuumSequentialFan
  let g (p : RealCofiniteFan × RealCofiniteFan) (n : ℕ) := if n = 0 then p.1 else p.2
  have hg : IsEmbedding g := by
    apply Function.LeftInverse.isEmbedding (f := fun x ↦ (x 0, x 1))
      (fun ⟨_, _⟩ ↦ by simp [g]) ((continuous_apply 0).prodMk (continuous_apply 1))
    apply continuous_pi
    intro n
    by_cases h : n = 0
    · simpa [g, h] using continuous_fst
    simpa [g, h] using continuous_snd
  exact tightness_eq.ge.trans (tightness_le_of_isEmbedding (hg.comp (he.prodMap hf)))

assert_standard_axioms tightness_power

end FanProduct

end TopologyByExample.Cardinals.Standard
