/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.GlasnerStudyLimits
public import Mathlib.Topology.Algebra.Group.Subgroup
import TopologyByExample.Theorems.Consolidated.Glasner
import TopologyByExample.Theorems.Consolidated.GeneralLayer012

/-!
# Characterlessness and simultaneous approximation in monothetic groups

A closed subgroup of a product with compact vertical factor maps onto the
first group when the projection is dense. If every continuous character of
that group is trivial, the subgroup contains the entire horizontal factor,
provided the compact factor is abelian. Applied to a sequence of angles,
this characterizes simultaneous approximation in first countable groups.

The Bohr argument was written by Codex (OpenAI's AI model) working under the
direction of Lucas Wiman. It was consolidated by Antigravity (Google's AI
model) working under the direction of David R. MacIver. It was extracted
and generalized here by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GlasnerStudy

variable {G : Type} [Group G] [TopologicalSpace G]
  {K : Type} [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]

/-- A compact abelian factor cannot obstruct the horizontal section when
the first projection is dense and the first group has trivial characters. -/
theorem horizontal_section (L : Subgroup (G × K)) (hl : IsClosed (L : Set (G × K)))
    (hd : Dense (Prod.fst '' (L : Set (G × K))))
    (hc : ∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1) (g : G) :
    (g, 1) ∈ L := by
  let H := L.comap (MonoidHom.inr G K)
  have hH : IsClosed (H : Set K) := hl.preimage (continuous_const.prodMk continuous_id)
  have hclosed : IsClosedMap (Prod.fst : G × K → G) := isClosedMap_fst_of_compactSpace
  have hg := (hclosed _ hl).closure_eq ▸ hd g
  obtain ⟨⟨_, k⟩, hk, rfl⟩ := hg
  have h : k ∈ H := by
    by_contra hn
    obtain ⟨χ, ht, hne⟩ :=
      OpenProblems.Solutions.TbeOp0898.exists_char_of_notMem H hH hn
    obtain ⟨ψ, hψ, he⟩ := Glasner.graph_lift L hl hd χ.toMonoidHom χ.continuous ht
    exact hne ((he _ hk).symm.trans (hc ψ hψ _))
  simpa only [Prod.inv_mk, Prod.mk_mul_mk, inv_one, mul_one, mul_inv_cancel] using
    L.mul_mem hk (L.inv_mem (show (1, k) ∈ L from h))

variable [IsTopologicalGroup G] {t : G}

/-- Pair successive powers with any homomorphism into a compact abelian group.
The closure of the pairs contains every element over the identity. -/
theorem closure_pairs (hd : DenseRange (fun n : ℤ ↦ t ^ n))
    (hc : ∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1)
    (b : ℤ → K) (hb : ∀ n m, b (n + m) = b n * b m) (g : G) :
    (g, (1 : K)) ∈ closure (range (fun n : ℤ ↦ (t ^ n, b n))) := by
  let f : Multiplicative ℤ →* G × K :=
    MonoidHom.mk' (fun n ↦ (t ^ n.toAdd, b n.toAdd)) (fun m n ↦
      Prod.ext (zpow_add t m.toAdd n.toAdd) (hb _ _))
  have h : Dense (Prod.fst '' (f.range.topologicalClosure : Set (G × K))) := by
    apply hd.mono
    rintro _ ⟨k, rfl⟩
    exact ⟨f (.ofAdd k), f.range.le_topologicalClosure ⟨.ofAdd k, rfl⟩, rfl⟩
  exact horizontal_section _ f.range.isClosed_topologicalClosure h hc g

/-- The powers at return times to any identity neighbourhood in a compact
abelian group are dense. -/
theorem dense_return_powers (hd : DenseRange (fun n : ℤ ↦ t ^ n))
    (hc : ∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1)
    (b : ℤ → K) (hb : ∀ n m, b (n + m) = b n * b m) {V : Set K} (hv : V ∈ 𝓝 1) :
    Dense ((fun n : ℤ ↦ t ^ n) '' (b ⁻¹' V)) := by
  intro g
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨_, ⟨hu', hv'⟩, n, rfl⟩ :=
    mem_closure_iff_nhds.mp (closure_pairs hd hc b hb g) (U ×ˢ V) (prod_mem_nhds hu hv)
  exact ⟨_, hu', n, hv', rfl⟩

/-- For a dense generator in a first countable group, the simultaneous
approximation property is equivalent to triviality of every character. -/
theorem simultaneous_iff [FirstCountableTopology G] (hd : DenseRange (fun n : ℤ ↦ t ^ n)) :
    Simultaneous t ↔ ∀ χ : G →* Circle, Continuous χ → χ = 1 := by
  refine ⟨fun hs ↦ hs.trivial_characters hd, ?_⟩
  intro hc α
  let b (n : ℤ) (j : ℕ) := AddCircle.toCircle (n • α j)
  have hb (n m : ℤ) : b (n + m) = b n * b m := by
    funext j
    simp only [b, add_zsmul, AddCircle.toCircle_add, Pi.mul_apply]
  have hp := closure_pairs hd (fun χ h g ↦ DFunLike.congr_fun (hc χ h) g) b hb t
  obtain ⟨p, h, ht⟩ := mem_closure_iff_seq_limit.mp hp
  choose u hu using h
  have he : p = fun k ↦ (t ^ u k, b (u k)) := (funext hu).symm
  rw [he] at ht
  refine ⟨u, ht.fst_nhds, fun j ↦ ?_⟩
  apply (AddCircle.homeomorphCircle (T := 1) one_ne_zero).isEmbedding.tendsto_nhds_iff.mpr
  have hlim : Tendsto (fun k ↦ b (u k) j) atTop (𝓝 1) :=
    tendsto_pi_nhds.mp ht.snd_nhds j
  simpa only [Function.comp_def, AddCircle.homeomorphCircle_apply, AddCircle.toCircle_zero]
    using hlim

end TopologyByExample.GlasnerStudy
