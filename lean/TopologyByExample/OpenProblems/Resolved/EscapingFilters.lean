/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.EscapingRemainder
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Ultrafilter
import Mathlib.Tactic.Choose

/-!
# Bringing simultaneous compactification limits back into the group

Choose a group point aₙ in each ambient open set Oₙ escaping the remainder.
Take the identity neighbourhood Vₙ consisting of the y with aₙ y in Oₙ.

For any proper filter containing all Vₙ, couple its values y with n tending
to infinity subject to y ∈ Vₙ. Take simultaneous ultrafilter limits of aₙ
and aₙ y in the compactification. Both limits belong to the group because
the Oₙ escape its remainder. Taking their quotient in the group gives a
cluster point of the original filter. No multiplication or inversion is
required on the compactification itself.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.GroupRemainders

open QagtPartQ2

variable {G Y : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [TopologicalSpace Y]

/-- A sequence of identity neighbourhoods capturing a cluster point
of every proper filter which contains them. -/
def CompleteAtOne (V : ℕ → Set G) : Prop :=
  (∀ n, V n ∈ 𝓝 (1 : G)) ∧
    ∀ F : Filter G, F.NeBot → (∀ n, V n ∈ F) → ∃ g, ClusterPt g F

private theorem couple {A : Type} {V : ℕ → Set A} {F : Filter A} [F.NeBot] (h : ∀ n, V n ∈ F) :
    ∃ u : Ultrafilter (ℕ × A), Tendsto Prod.fst u.toFilter atTop ∧
      Tendsto Prod.snd u.toFilter F ∧
      ∀ᶠ p in (u : Filter (ℕ × A)), p.2 ∈ V p.1 := by
  let D := {p : ℕ × A | p.2 ∈ V p.1}
  have hne : ((atTop ×ˢ F) ⊓ 𝓟 D : Filter (ℕ × A)).NeBot := by
    rw [inf_principal_neBot_iff]
    intro U hU
    obtain ⟨A, hA, B, hB, hs⟩ := mem_prod_iff.mp hU
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hA
    obtain ⟨g, hg, hv⟩ := Filter.nonempty_of_mem (inter_mem hB (h n))
    exact ⟨(n, g), hs ⟨hn, hg⟩, hv⟩
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le ((atTop ×ˢ F) ⊓ 𝓟 D)
  have hp := hu.trans inf_le_left
  exact ⟨u, tendsto_fst.mono_left hp, tendsto_snd.mono_left hp,
    le_principal_iff.mp (hu.trans inf_le_right)⟩

omit [Group G] [IsTopologicalGroup G] [TopologicalSpace Y] in
private theorem internal_limit {K : Type} [TopologicalSpace K] [CompactSpace K]
    {e : G → K} (he : IsEmbedding e)
    {b : Y → K} (hb : ∀ x, x ∉ range e → x ∈ range b)
    {O : ℕ → Set K} (ho : Escapes b O) {u : Ultrafilter (ℕ × G)}
    (hn : Tendsto Prod.fst u.toFilter atTop) (f : ℕ × G → G)
    (hf : ∀ᶠ p in (u : Filter (ℕ × G)), e (f p) ∈ O p.1) :
    ∃ a, Tendsto f u (𝓝 a) := by
  obtain ⟨z, _, hz⟩ := isCompact_univ.ultrafilter_le_nhds (u.map (e ∘ f)) (by simp)
  have ht : Tendsto (e ∘ f) u (𝓝 z) := hz
  have hm : z ∈ range e := by
    by_contra h
    obtain ⟨y, rfl⟩ := hb z h
    obtain ⟨W, hw, hy, hW⟩ := ho.2 y
    obtain ⟨p, hp, hp', hs⟩ := (hf.and ((ht.eventually (hw.eventually_mem hy)).and
      (hn.eventually hW))).exists
    exact disjoint_left.mp hs hp' hp
  obtain ⟨a, rfl⟩ := hm
  exact ⟨a, he.tendsto_nhds_iff.mpr ht⟩

/-- A σ-para-Lindelöf remainder supplies a complete sequence in the group. -/
theorem complete_neighbourhoods (hr : IsCompactificationRemainder G Y)
    (h : IsSigmaParaLindelof Y) : ∃ V : ℕ → Set G, CompleteAtOne V := by
  obtain ⟨K, t, e, hK, h₂, he, hd, ⟨a⟩⟩ := hr
  let b (y : Y) : K := (a y).val
  have hb : IsEmbedding b := IsEmbedding.subtypeVal.comp a.isEmbedding
  have hv (x : K) (hx : x ∉ range e) : x ∈ range b := by
    obtain ⟨y, hy⟩ := a.surjective ⟨x, hx⟩
    exact ⟨y, congrArg Subtype.val hy⟩
  have hz : e 1 ∉ range b := by
    rintro ⟨y, hy⟩
    exact (a y).property ⟨1, hy.symm⟩
  obtain ⟨O, ho⟩ := escaping hb hz h
  choose g hg using fun n ↦ show ∃ x, e x ∈ O n from by
    obtain ⟨_, hx, x, rfl⟩ := hd.inter_open_nonempty _ (ho.1 n).1 (ho.1 n).2
    exact ⟨x, hx⟩
  let V n := {y : G | e (g n * y) ∈ O n}
  refine ⟨V, fun n ↦ ?_, fun F hF hV ↦ ?_⟩
  · exact ((ho.1 n).1.preimage (he.continuous.comp (continuous_const_mul (g n)))).mem_nhds
      (by simpa using hg n)
  obtain ⟨u, hn, hf, hu⟩ := couple hV
  obtain ⟨x, hx⟩ := internal_limit he hv ho hn (fun p ↦ g p.1)
    (Eventually.of_forall fun p ↦ hg p.1)
  obtain ⟨y, hy⟩ := internal_limit he hv ho hn (fun p ↦ g p.1 * p.2) hu
  have hs : Tendsto Prod.snd u.toFilter (𝓝 (x⁻¹ * y)) := by
    simpa only [inv_mul_cancel_left] using hx.inv.mul hy
  exact ⟨_, (ClusterPt.of_le_nhds hs).mono hf⟩

end TopologyByExample.OpenProblems.Resolved.GroupRemainders
