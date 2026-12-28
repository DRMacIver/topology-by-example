/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
import TopologyByExample.Theorems.CoreCompactBaire

/-!
# Sequences in Katětov extensions of T₁ spaces

A sequence converging to a new point eventually avoids a neighbourhood
of each original point. Its original terms thus form a closed discrete
set. A free open trace cannot support convergence of two disjoint
subsequences of these terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X] [T1Space X]

omit [T1Space X] in
private theorem avoid {v : ℕ → X} {p : KatetovTrace X}
    (ht : Tendsto (base ∘ v) atTop (𝓝 (added p))) (x : X) :
    ∃ U ∈ 𝓝 x, ∀ᶠ n in atTop, v n ∉ U := by
  obtain ⟨U, ho, hx, hn⟩ := p.free x
  refine ⟨U, ho.mem_nhds hx, ?_⟩
  have hw := (open_insert (p.exterior ho hn)).mem_nhds (mem_insert _ _)
  exact (ht.eventually hw).mono fun n he h ↦
    (show v n ∉ closure U by simpa using he) (subset_closure h)

private theorem closed_range {v : ℕ → X} {p : KatetovTrace X}
    (ht : Tendsto (base ∘ v) atTop (𝓝 (added p))) : IsClosed (range v) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  obtain ⟨U, hu, he⟩ := avoid ht x
  obtain ⟨N, hn⟩ := eventually_atTop.mp he
  have hs : x ∈ (v '' Iio N)ᶜ := fun h ↦ hx (image_subset_range _ _ h)
  refine mem_of_superset
    (inter_mem hu (((finite_Iio N).image v).isClosed.isOpen_compl.mem_nhds hs)) ?_
  rintro y hy ⟨n, rfl⟩
  exact (lt_or_ge n N).elim (fun h ↦ hy.2 (mem_image_of_mem v h)) (fun h ↦ hn n h hy.1)

private theorem no_limit {v : ℕ → X} {p : KatetovTrace X}
    (ht : Tendsto (base ∘ v) atTop (𝓝 (added p))) (hi : Function.Injective v) : False := by
  let w (n : ℕ) := v (2 * n)
  have he : Tendsto (base ∘ w) atTop (𝓝 (added p)) :=
    ht.comp (tendsto_atTop_mono (fun n ↦ show n ≤ 2 * n by omega) tendsto_id)
  have ho : IsOpen (range w)ᶜ := (closed_range he).isOpen_compl
  by_cases h : (range w)ᶜ ∈ p.sets
  · obtain ⟨n, hn⟩ := (he.eventually ((open_insert h).mem_nhds (mem_insert _ _))).exists
    have hm : base (w n) ∈ base '' (range w)ᶜ := hn.resolve_left (by simp)
    exact embedding.injective.mem_set_image.mp hm (mem_range_self n)
  have ht' : Tendsto (base ∘ fun n ↦ v (2 * n + 1)) atTop (𝓝 (added p)) :=
    ht.comp (tendsto_atTop_mono (fun n ↦ show n ≤ 2 * n + 1 by omega) tendsto_id)
  have hw := (open_insert (p.exterior ho h)).mem_nhds (mem_insert _ _)
  obtain ⟨n, hn⟩ := (ht'.eventually hw).exists
  apply (show v (2 * n + 1) ∉ closure (range w)ᶜ by simpa using hn)
  refine subset_closure (show v (2 * n + 1) ∉ range w from ?_)
  rintro ⟨m, hm⟩
  have : 2 * m = 2 * n + 1 := hi hm
  omega

/-- The original space is sequentially closed even when it has isolated points. -/
theorem range_seqClosed_of_t1 : IsSeqClosed (range (base : X → KatetovExtension X)) := by
  rintro u (x | p) hu ht
  · exact mem_range_self _
  choose v hv using hu
  rw [show u = base ∘ v from (funext hv).symm] at ht
  have he (m : ℕ) : ∀ᶠ n in atTop, v n ≠ v m := by
    obtain ⟨U, hu, he⟩ := avoid ht (v m)
    exact he.mono fun n hn h ↦ hn (h.symm ▸ mem_of_mem_nhds hu)
  obtain ⟨f, hf, hi⟩ := CoreCompactBaire.exists_strictMono_injective he
  exact (no_limit (v := v ∘ f) (ht.comp hf.tendsto_atTop) hi).elim

/-- A sequential extension contains no added point. -/
theorem quasiHClosed_of_sequential_t1 [SequentialSpace (KatetovExtension X)] :
    QuasiHClosedSpace X := by
  have hs : Function.Surjective (base : X → KatetovExtension X) :=
    range_eq_univ.mp (range_seqClosed_of_t1.isClosed.dense_iff.mp dense)
  exact (QuasiHClosedSpace.invariant (embedding.toHomeomorphOfSurjective hs)).mpr quasiHClosed

end TopologyByExample.KatetovExtension
