/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingStripBounds
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Single selections for compact covers of the descending strip

Choose height thresholds increasing to one. For each cover member take the
ordinals whose fibres it misses above the threshold. The simultaneous
selection property chooses one such set per inning, avoiding any given
finite set of generators arbitrarily late.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Escaping.Base

open CoverGames

variable (b : Base)

private def omitted (r : ℝ) (u : Set b.Strip) : Set I :=
  {x | ∀ p ∈ u, b.proj p = x → b.ht p ≤ r}

private theorem available {U : Set (Set b.Strip)} (hu : Legal .compact U)
    {r : ℝ} (hr : r ∈ Ioo (0 : ℝ) 1) (F : Finset I) :
    ∃ C ∈ b.omitted r '' U, (∃ P : Finset I, C ⊆ ⋃ i ∈ P, b.D i) ∧
      ∀ i ∈ F, Disjoint C (b.D i ∪ b.E i) := by
  classical
  let := b.t
  have := b.t2
  let a := Classical.arbitrary I
  let G := insert a F
  let T := ⋃ i ∈ G, b.D i ∪ b.E i
  have ht : IsClosed T :=
    G.finite_toSet.isClosed_biUnion fun i _ ↦ (b.cpt i).isClosed.union (b.closedE i)
  have hc : T.Countable := G.countable_toSet.biUnion fun i _ ↦ (b.cnt i).union (b.cntE i)
  obtain ⟨s, hs, _, he⟩ := b.common hc hr.1.le le_rfl hr.2
  obtain ⟨u, hv, hu'⟩ := hu.2.2.2 _ (b.compact_level ht he)
  have ha : a ∈ T := mem_iUnion₂.mpr ⟨a, Finset.mem_insert_self .., Or.inl (b.mem a)⟩
  let p := b.pair a s (he a ha)
  obtain ⟨L, v, hl, _, hv', _, hsub⟩ :=
    b.box (hu.2.1 _ hv) (hu' (show p ∈ b.level T s from ⟨ha, rfl⟩))
  obtain ⟨P, hp⟩ := b.finite_bound hl
  refine ⟨_, mem_image_of_mem _ hv, ⟨P, ?_⟩, fun i hi ↦ Set.disjoint_left.mpr ?_⟩
  · intro x hx
    apply hp
    by_contra hn
    obtain ⟨q, hq, hq', hqs⟩ := b.between x hr.1.le s.property.2.le hs
    exact hq'.not_ge (hx q (hsub q (hq.symm ▸ hn) (hqs.trans hv')) hq)
  intro x hx hx'
  have hm : x ∈ T := mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hx'⟩
  exact hs.not_ge (hx (b.pair x s (he x hm)) (hu' ⟨hm, rfl⟩) rfl)

private theorem select_one (U : ℕ → Set (Set b.Strip)) (hu : ∀ m, Legal .compact (U m)) :
    ∃ W : ℕ → Set b.Strip, (∀ m, W m ∈ U m) ∧
      ∀ K, IsCompact K → ∃ m, K ⊆ W m := by
  classical
  obtain ⟨r, _, hr, ht⟩ := exists_seq_strictMono_tendsto' (show (0 : ℝ) < 1 by norm_num)
  obtain ⟨S, hs, hg⟩ := b.select _ (fun m ↦ b.available (hu m) (hr m))
  choose W hw he using hs
  refine ⟨W, hw, fun K hk ↦ ?_⟩
  rcases K.eq_empty_or_nonempty with rfl | hn
  · exact ⟨0, empty_subset _⟩
  obtain ⟨p, _, hp⟩ := b.maximum hk hn
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (ht.eventually (lt_mem_nhds (show b.ht p < 1 from p.val.2.val.property.2)))
  obtain ⟨F, hf⟩ := b.bound _ (b.closed_proj hk) (b.countable_projection hk)
  obtain ⟨m, hm, hd⟩ := hg F N
  refine ⟨m, fun y hy ↦ ?_⟩
  obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp (hf (mem_image_of_mem _ hy))
  have ha : b.proj y ∉ b.omitted (r m) (W m) := by
    rw [he m]
    exact fun h ↦ Set.disjoint_left.mp (hd i hi) h hiy
  change ¬∀ z ∈ W m, b.proj z = b.proj y → b.ht z ≤ r m at ha
  push Not at ha
  obtain ⟨z, hz, heq, hz'⟩ := ha
  exact b.down ((hu m).2.1 _ (hw m)) hz heq.symm ((hp y hy).trans ((hN m hm).trans hz').le)

/-- Each sequence of compact covers admits a single choice per cover that
collectively covers every compact set in a single member. -/
theorem kRothberger : Wins .compact .one .sequence b.Strip := by
  classical
  choose! W hw hc using b.select_one
  refine ⟨fun U m ↦ {W U m}, ?_, ?_⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  intro U hu
  refine ⟨fun m ↦ ⟨singleton_subset_iff.mpr (hw U hu m), _, rfl⟩, fun K hk ↦ ?_⟩
  obtain ⟨m, hs⟩ := hc U hu K hk
  exact ⟨_, mem_iUnion.mpr ⟨m, rfl⟩, hs⟩

end TopologyByExample.Escaping.Base
