/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Resolved.CosetSpace
public import TopologyByExample.OpenProblems.Resolved.PerfectPiBase
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.PiCharacterTransfers
import Mathlib.Tactic.Group

/-!
# TBE-OP-2376. Lindelöf quotients of ω-balanced groups

A Lindelöf coset space of an ω-balanced group is second countable
provided it has countable π-character at the identity coset. For each
π-basic set B choose a translate aU mapping into B. Use ω-balance to
choose countably many neighbourhoods V such that every conjugation
takes one of them into U. Doing this for each B gives a countable
family for which the sets q(Vg) form a local base at q(g), for every g.

The Lindelöf property turns this common family into a countable base.
For Arhangel'skii and Tkachenko's problem the π-character hypothesis
follows by lifting the compact tightness bound from the fibres of
a perfect map to a metrizable space.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BalancedCosets

open ArhangelskiiTkachenkoGroups2

variable {G Q : Type} [Group G] {H : Subgroup G} {q : G → Q}
    (hcos : ∀ x y : G, q x = q y ↔ x⁻¹ * y ∈ H)

include hcos in
private theorem left {x y : G} (h : q x = q y) (g : G) : q (g * x) = q (g * y) := by
  rw [hcos] at h ⊢
  simpa [mul_assoc] using h

variable [TopologicalSpace G] [TopologicalSpace Q] (hbal : IsOmegaBalancedGroup G)
    (hq : IsQuotientMap q)

include hcos hbal hq in
private theorem scales [CountablePiCharacter Q] :
    ∃ V : ℕ × ℕ → Set G, (∀ i, IsOpen (V i) ∧ (1 : G) ∈ V i) ∧
      ∀ g : G, ∀ U : Set Q, IsOpen U → q g ∈ U → ∃ i, ∀ v ∈ V i, q (v * g) ∈ U := by
  have := hbal.1
  obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiCharacter.out (q 1)
  obtain ⟨b₀, hb₀, -⟩ := hb _ isOpen_univ (mem_univ _)
  obtain ⟨b, rfl⟩ := hc.exists_eq_range ⟨b₀, hb₀⟩
  have pick (n : ℕ) : ∃ a : G, q a ∈ b n := by
    obtain ⟨x, hx⟩ := (ho _ (mem_range_self n)).2
    obtain ⟨a, rfl⟩ := hq.surjective x
    exact ⟨a, hx⟩
  choose a ha using pick
  let T (n : ℕ) := {v | q (a n * v) ∈ b n}
  have ht (n : ℕ) : IsOpen (T n) :=
    (ho _ (mem_range_self n)).1.preimage (hq.continuous.comp (continuous_const_mul _))
  choose V hv hV using fun n ↦ hbal.2 (T n) (ht n) (by simpa [T] using ha n)
  refine ⟨fun i ↦ V i.1 i.2, fun i ↦ hv i.1 i.2, fun g U hu hg ↦ ?_⟩
  have h : {p : G × G | q (p.1⁻¹ * p.2 * g) ∈ U} ∈ 𝓝 (1, 1) :=
    (hu.preimage (hq.continuous.comp
      ((continuous_fst.inv.mul continuous_snd).mul continuous_const))).mem_nhds (by simpa)
  obtain ⟨D, hd, h1, hmul⟩ := exists_nhds_square h
  let O := {x : G | g * x * g⁻¹ ∈ D}
  have hO : IsOpen O := hd.preimage
    ((continuous_const.mul continuous_id).mul continuous_const)
  have he : q 1 ∈ q '' O := mem_image_of_mem _ (by simpa [O] using h1)
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hb _ (CompactCosets.isOpenMap hq hcos _ hO) he
  obtain ⟨x, hx, heq⟩ := hn (ha n)
  let s := (a n)⁻¹ * x * g⁻¹
  obtain ⟨k, hk⟩ := hV n s
  refine ⟨(n, k), fun v hv ↦ ?_⟩
  have hs : q (s⁻¹) = q g := by
    have h' := left hcos heq.symm (g * x⁻¹)
    simpa [s, mul_assoc] using h'
  have hqv : q (x * g⁻¹ * v * g) ∈ b n := by
    rw [← left hcos hs (x * g⁻¹ * v)]
    rw [show x * g⁻¹ * v * s⁻¹ = a n * (s * v * s⁻¹) by dsimp [s]; group]
    exact hk _ hv
  obtain ⟨y, hy, hy'⟩ := hn hqv
  have hxy : q ((g * x * g⁻¹)⁻¹ * (g * y * g⁻¹) * g) ∈ U :=
    hmul (show (g * x * g⁻¹, g * y * g⁻¹) ∈ D ×ˢ D from ⟨hx, hy⟩)
  have eq : q ((g * x * g⁻¹)⁻¹ * (g * y * g⁻¹) * g) = q (v * g) := by
    rw [show (g * x * g⁻¹)⁻¹ * (g * y * g⁻¹) * g = g * x⁻¹ * y by group,
      left hcos hy' (g * x⁻¹), show g * x⁻¹ * (x * g⁻¹ * v * g) = v * g by group]
  exact eq ▸ hxy

include hcos hbal hq in
/-- For Lindelöf coset spaces of ω-balanced groups, countable
π-character already implies second countability. -/
public theorem second [LindelofSpace Q] [CountablePiCharacter Q] :
    SecondCountableTopology Q := by
  have := hbal.1
  obtain ⟨V, hv, hV⟩ := scales hcos hbal hq
  have small (i : ℕ × ℕ) : ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧
      ∀ x ∈ W, ∀ y ∈ W, x * y⁻¹ ∈ V i := by
    have h : {p : G × G | p.1 * p.2⁻¹ ∈ V i} ∈ 𝓝 (1, 1) :=
      ((hv i).1.preimage (continuous_fst.mul continuous_snd.inv)).mem_nhds
        (by simpa using (hv i).2)
    obtain ⟨D, hd, h1, hm⟩ := exists_nhds_square h
    exact ⟨D, hd, h1, fun x hx y hy ↦ hm (show (x, y) ∈ D ×ˢ D from ⟨hx, hy⟩)⟩
  choose W hw h1 hm using small
  let P (i : ℕ × ℕ) (a : G) := q '' ((fun w ↦ w * a) '' W i)
  have ho (i : ℕ × ℕ) (a : G) : IsOpen (P i a) :=
    CompactCosets.isOpenMap hq hcos _ ((Homeomorph.mulRight a).isOpenMap _ (hw i))
  have cover (i : ℕ × ℕ) : (univ : Set Q) ⊆ ⋃ a, P i a := by
    intro x _
    obtain ⟨g, rfl⟩ := hq.surjective x
    exact mem_iUnion.mpr ⟨g, mem_image_of_mem q ⟨1, h1 i, one_mul g⟩⟩
  choose R hc hR using fun i ↦ isLindelof_univ.elim_countable_subcover _ (ho i) (cover i)
  let B := ⋃ i, P i '' R i
  have hb : B.Countable := countable_iUnion fun i ↦ (hc i).image _
  refine IsTopologicalBasis.secondCountableTopology
    (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_) hb
  · intro b h
    obtain ⟨i, a, -, rfl⟩ := mem_iUnion.mp h
    exact ho i a
  intro x U hx hu
  obtain ⟨g, rfl⟩ := hq.surjective x
  obtain ⟨i, hi⟩ := hV g U hu hx
  obtain ⟨a, ha, hga⟩ := mem_iUnion₂.mp (hR i (mem_univ (q g)))
  refine ⟨P i a, mem_iUnion.mpr ⟨i, mem_image_of_mem _ ha⟩, hga, ?_⟩
  obtain ⟨_, ⟨w, hw, rfl⟩, he⟩ := hga
  rintro _ ⟨_, ⟨v, hv, rfl⟩, rfl⟩
  have h := hi _ (hm i v hv w hw)
  rw [← left hcos he] at h
  simpa [mul_assoc] using h

/-- Arhangel'skii and Tkachenko, Open Problem 10.3.5. -/
public theorem op2376 :
    OmegaBalancedGroupQuotientLindelofPSpaceCountablyTightSecondCountable := by
  intro G _ _ H hbal _ _ Q _ q hq hcos _ hp ht
  obtain ⟨hreg, M, _, f, hM, hf, hc, -, hk⟩ := hp
  have : CountablePiCharacter Q := by
    apply PerfectPiBase.of_fibres f hf hc
    intro y
    have : CompactSpace (f ⁻¹' {y}) := isCompact_iff_compactSpace.mp (hk y)
    have : CountablyTightSpace (f ⁻¹' {y}) := PointExtension.tightness IsEmbedding.subtypeVal
    exact CountablePiCharacter.of_compact
  exact second hcos hbal hq

end TopologyByExample.OpenProblems.Resolved.BalancedCosets
