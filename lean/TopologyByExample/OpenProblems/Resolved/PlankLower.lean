/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Plank
public import TopologyByExample.OpenProblems.Resolved.Circle
import TopologyByExample.OpenProblems.Resolved.TestSpace
import Mathlib.Topology.DenseEmbedding
import Mathlib.Order.Filter.AtTopBot.ModEq
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# Extending maps off a closed set in a space with attached blocks

Let `L` be a compact Hausdorff space and let `f` be a map of a closed subset of the square to `L`
which does not extend to the square. Attach to the square copies of the product of a convergent
sequence and the square along the convergent sequences. If `f` extends to an open subset `U` of the
resulting space, then the complement of `U` contains a copy of the square. So `L` is not an absolute
extensor for this complement.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Attach

open QagtPartQ1

/-- The square. -/
abbrev Sqr : Type := unitInterval × unitInterval

/-- Every nonempty open subset of the square contains a copy of the square. -/
theorem exists_small_copy {G : Set Sqr} (hG : IsOpen G) (hne : G.Nonempty) :
    ∃ e : Sqr → Sqr, IsClosedEmbedding e ∧ ∀ y, e y ∈ G := by
  obtain ⟨c, hc⟩ := hne
  let m : unitInterval → unitInterval → unitInterval → unitInterval := fun δ a s ↦
    ⟨(1 - (δ : ℝ)) * a + δ * s, by
      have h1 := δ.property.1
      have h2 := δ.property.2
      have h3 := a.property.1
      have h4 := a.property.2
      have h5 := s.property.1
      have h6 := s.property.2
      exact ⟨by nlinarith, by nlinarith⟩⟩
  let Φ : unitInterval × Sqr → Sqr := fun x ↦ (m x.1 c.1 x.2.1, m x.1 c.2 x.2.2)
  have hΦ : Continuous Φ := by
    refine Continuous.prodMk (Continuous.subtype_mk ?_ _) (Continuous.subtype_mk ?_ _) <;> fun_prop
  have h0 : ({0} : Set unitInterval) ×ˢ (univ : Set Sqr) ⊆ Φ ⁻¹' G := by
    rintro ⟨δ, y⟩ ⟨hδ, -⟩
    obtain rfl : δ = 0 := hδ
    have : Φ (0, y) = c := Prod.ext (Subtype.ext (by simp [Φ, m])) (Subtype.ext (by simp [Φ, m]))
    rw [mem_preimage, this]
    exact hc
  obtain ⟨u, v, hu, -, h0u, huv, h⟩ := generalized_tube_lemma isCompact_singleton isCompact_univ
    (hG.preimage hΦ) h0
  obtain ⟨δ, hδu, hδ⟩ : ∃ δ ∈ u, δ ≠ 0 := by
    by_contra! hcon
    have h1 : u = {0} := Subset.antisymm hcon h0u
    have h2 : IsClopen ({0} : Set unitInterval) := ⟨isClosed_singleton, h1 ▸ hu⟩
    rcases isClopen_iff.1 h2 with h3 | h3
    · exact (singleton_nonempty _).ne_empty h3
    · exact one_ne_zero (show (1 : unitInterval) ∈ ({0} : Set unitInterval) from h3 ▸ mem_univ _)
  have hδ' : (δ : ℝ) ≠ 0 := fun h ↦ hδ (Subtype.ext h)
  have hm : ∀ a s t, m δ a s = m δ a t → s = t := by
    intro a s t hst
    have := congrArg Subtype.val hst
    simp only [m, add_right_inj] at this
    exact Subtype.ext (mul_left_cancel₀ hδ' this)
  refine ⟨fun y ↦ Φ (δ, y), (hΦ.comp (by fun_prop)).isClosedEmbedding fun y z h ↦ ?_,
    fun y ↦ h ⟨hδu, huv (mem_univ y)⟩⟩
  exact Prod.ext (hm _ _ _ (congrArg Prod.fst h)) (hm _ _ _ (congrArg Prod.snd h))

/-- A map of a dense subset of a metrizable space to a compact Hausdorff space extends, or else its
values accumulate at two points along sequences with a common limit. -/
theorem extends_or_oscillates {B L : Type} [TopologicalSpace B] [FirstCountableTopology B]
    [TopologicalSpace L] [CompactSpace L] [T2Space L] {O : Set B} (hO : Dense O) {g : O → L}
    (hg : Continuous g) : (∃ G : B → L, Continuous G ∧ ∀ x : O, G x = g x) ∨
      ∃ (x : B) (N N' : Set L) (a b : ℕ → O), IsOpen N ∧ IsOpen N' ∧
        Disjoint (closure N) (closure N') ∧ (∀ n, g (a n) ∈ N) ∧ (∀ n, g (b n) ∈ N') ∧
        Tendsto (fun n ↦ (a n : B)) atTop (𝓝 x) ∧ Tendsto (fun n ↦ (b n : B)) atTop (𝓝 x) := by
  have hi : IsDenseInducing ((↑) : O → B) := hO.isDenseEmbedding_val.isDenseInducing
  by_cases h : ∀ x, ∃ y, Tendsto g (comap ((↑) : O → B) (𝓝 x)) (𝓝 y)
  · exact Or.inl ⟨hi.extend g, hi.continuous_extend h, fun x ↦ hi.extend_eq hg x⟩
  push Not at h
  obtain ⟨x, hx⟩ := h
  have hne : (comap ((↑) : O → B) (𝓝 x)).NeBot := hi.comap_nhds_neBot x
  obtain ⟨p, hp⟩ := exists_clusterPt_of_compactSpace (map g (comap ((↑) : O → B) (𝓝 x)))
  obtain ⟨P, hP, hP'⟩ := not_tendsto_iff_exists_frequently_notMem.1 (hx p)
  obtain ⟨P', hP'P, hP'o, hpP'⟩ := mem_nhds_iff.1 hP
  have hfr : ∃ᶠ y in map g (comap ((↑) : O → B) (𝓝 x)), y ∈ P'ᶜ :=
    frequently_map.2 (hP'.mono fun y hy h ↦ hy (hP'P h))
  obtain ⟨q, hq⟩ := @exists_clusterPt_of_compactSpace L _ _
    (map g (comap ((↑) : O → B) (𝓝 x)) ⊓ 𝓟 P'ᶜ) (frequently_mem_iff_neBot.1 hfr)
  have hqP : q ∈ P'ᶜ :=
    hP'o.isClosed_compl.closure_subset (mem_closure_iff_clusterPt.2 (hq.mono inf_le_right))
  have hpq : p ≠ q := fun h ↦ hqP (h ▸ hpP')
  obtain ⟨N, hpN, hN, N', hqN', hN', hd⟩ := exists_open_nhds_disjoint_closure hpq
  obtain ⟨a, ha, haN⟩ := exists_seq_forall_of_frequently
    (frequently_map.1 (clusterPt_iff_frequently.1 hp N (hN.mem_nhds hpN)))
  obtain ⟨b, hb, hbN⟩ := exists_seq_forall_of_frequently
    (frequently_map.1 (clusterPt_iff_frequently.1 (hq.mono inf_le_left) N' (hN'.mem_nhds hqN')))
  exact Or.inr ⟨x, N, N', a, b, hN, hN', hd, haN, hbN, tendsto_comap_iff.1 ha,
    tendsto_comap_iff.1 hb⟩

/-- If a map of a closed subset of the square to `L` does not extend to the square, then `L` is not
an absolute extensor for the complement of any open subset of the attached space to which the map
extends. -/
theorem not_isAbsExtensor_compl {L : Type} [TopologicalSpace L] [CompactSpace L] [T2Space L]
    {F : Set Sqr} (hF : IsClosed F) {f : F → L} (hf : Continuous f)
    (hfe : ¬ ∃ g : Sqr → L, Continuous g ∧ ∀ x : F, g x = f x) {U : Set (Plank Sqr Sqr)}
    (hU : IsOpen U) (hFU : ∀ x ∈ F, base _ x ∈ U) {g : U → L} (hg : Continuous g)
    (hgf : ∀ x : F, g ⟨base _ x.val, hFU x x.property⟩ = f x) : ¬ IsAbsExtensor ↥Uᶜ L := by
  classical
  have := compactSpace (continuous_plankMap Sqr Sqr)
  intro hL
  -- the complement does not contain a copy of the square
  have hno : ∀ e : Sqr → Plank Sqr Sqr, IsClosedEmbedding e → ¬ ∀ y, e y ∈ Uᶜ := fun e he h ↦
    hfe (CircleExtensor.isAbsExtensor_of_isClosedEmbedding
      (isClosedEmbedding_codRestrict he hU.isClosed_compl h) hL F hF f hf)
  let O : Set Sqr := base (plankMap Sqr Sqr) ⁻¹' U
  have hO : Dense O := by
    by_contra hO
    obtain ⟨x, hx⟩ := not_forall.1 hO
    obtain ⟨e, he, heO⟩ := exists_small_copy (isClosed_closure (s := O)).isOpen_compl ⟨x, hx⟩
    exact hno _ (isClosedEmbedding_base.comp he) fun y hy ↦ heO y (subset_closure hy)
  let g' : O → L := fun x ↦ g ⟨base _ x.val, x.property⟩
  have hg' : Continuous g' :=
    hg.comp (((continuous_base _).comp continuous_subtypeVal).subtype_mk _)
  rcases extends_or_oscillates hO hg' with ⟨G, hG, hGg⟩ |
    ⟨x, N, N', a, b, hN, hN', hd, ha, hb, hax, hbx⟩
  · exact hfe ⟨G, hG, fun x ↦ (hGg ⟨x, hFU x x.property⟩).trans (hgf x)⟩
  let W : Set L → Set (Plank Sqr Sqr) := fun N ↦ (↑) '' (g ⁻¹' N)
  have hW : ∀ N, IsOpen N → IsOpen (W N) := fun N hN ↦
    hU.isOpenEmbedding_subtypeVal.isOpenMap _ (hN.preimage hg)
  let c : ℕ → Sqr := fun n ↦ if Even n then a n else b n
  have hc : Tendsto c atTop (𝓝 x) := hax.if' hbx
  obtain ⟨ξ, hξ⟩ := exists_copy (S := Sqr) hc (W := fun n ↦ if Even n then W N else W N')
    (fun n ↦ by split_ifs; exacts [hW _ hN, hW _ hN']) (fun n ↦ by
      by_cases h : Even n <;> simp only [c, h, ite_true, ite_false]
      · exact ⟨_, ha n, rfl⟩
      · exact ⟨_, hb n, rfl⟩)
  let i : Seqs Sqr := (⟨(c, x), hc⟩, ξ)
  refine hno _ (isClosedEmbedding_limit i) fun y hy ↦ ?_
  have hlim : Tendsto (fun n : ℕ ↦ block (plankMap Sqr Sqr) i ((n : OnePoint ℕ), y)) atTop
      (𝓝 (block (plankMap Sqr Sqr) i (OnePoint.infty, y))) := by
    have h : Continuous fun n : OnePoint ℕ ↦ block (plankMap Sqr Sqr) i (n, y) :=
      (continuous_block (continuous_plankMap _ _) i).comp (by fun_prop)
    exact (OnePoint.continuous_iff_from_nat _).1 h
  have key : ∀ (M : Set L) (p : ℕ → Prop), (∃ᶠ n in atTop, p n) →
      (∀ n, p n → block (plankMap Sqr Sqr) i ((n : OnePoint ℕ), y) ∈ W M) →
      g ⟨_, hy⟩ ∈ closure M := by
    intro M p hp h
    rw [mem_closure_iff]
    intro o ho hgo
    obtain ⟨n, ⟨z, hz, hzn⟩, hn⟩ := ((hlim.eventually ((hW o ho).mem_nhds
      ⟨⟨_, hy⟩, hgo, rfl⟩)).and_frequently hp).exists
    obtain ⟨z', hz', hzn'⟩ := h n hn
    obtain rfl : z = z' := Subtype.ext (hzn.trans hzn'.symm)
    exact ⟨_, hz, hz'⟩
  refine disjoint_left.1 hd (key N Even Nat.frequently_even fun n hn ↦ ?_)
    (key N' Odd Nat.frequently_odd fun n hn ↦ ?_)
  · have := hξ n y
    rwa [ite_eq_left hn] at this
  · have := hξ n y
    rwa [ite_eq_right (Nat.not_even_iff_odd.2 hn)] at this

end TopologyByExample.OpenProblems.Resolved.Attach
