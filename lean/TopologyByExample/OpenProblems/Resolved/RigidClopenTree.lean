/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.Resolved.ClopenTreeSpace

/-!
# A rigid totally separated Polish space of positive dimension

At each point there is at most one reached coordinate that is not ordinary.
All other coordinates converge in the ordinary topology when tested against
clopens. Thus a family of escaping codes converging clopenly to the root of
a marker must eventually project to its endpoints. An endpoint occurs on
no later attachment, so this projection is injective there.

The rank of codes detected at each marker root therefore survives all the
attachments. It uniquely identifies that point. The roots are dense, and
every homeomorphism fixes the whole tree.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.ClopenTree

open Fan

/-- At most one reached coordinate can fail to be ordinary. -/
def Special (x : Tree) (i : ℕ) := Reaches x.val i ∧ coord i x ∉ ordinary i

theorem special_unique {x : Tree} {i j : ℕ} (hi : Special x i) (hj : Special x j) :
    i = j := by
  rcases lt_trichotomy i j with h | h | h
  · exact (hi.2 (earlier hi.1 hj.1 h)).elim
  · exact h
  · exact (hj.2 (earlier hj.1 hi.1 h)).elim

theorem located {x : Tree} {i : ℕ} (hx : Special x i) : x = place i (coord i x) := by
  apply Subtype.ext
  change x.val = update (stem i) i (coord i x)
  funext j
  rcases lt_trichotomy j i with h | rfl | h
  · rw [update_of_ne h.ne]
    exact hx.1 _ h
  · exact (update_self _ _ _).symm
  rw [update_of_ne h.ne', stem_above h.le]
  exact (reaches_or x j).resolve_right fun hj ↦ hx.2 (earlier hx.1 hj h)

theorem coord_node (i : ℕ) : coord i (node i) = origin i := stem_above le_rfl

theorem special_node (i : ℕ) : Special (node i) i := by
  refine ⟨fun _ _ ↦ rfl, ?_⟩
  rw [coord_node]
  exact fun h ↦ no_test_of_detects (detect_ordinary h) i (root_carries i)

theorem special_endpoint {x : Tree} {i : ℕ} (he : coord i x ∈ range endpoint) :
    Special x i := by
  obtain ⟨w, hw⟩ := he
  have h := endpoint_carries w (i + 1)
  rw [hw] at h
  refine ⟨(reaches_or x i).resolve_left ?_, fun ho ↦ no_test_of_detects (detect_ordinary ho) _ h⟩
  intro hz
  rw [hz] at h
  exact (Nat.not_succ_le_self i) (root_upper i _ h)

theorem coordinate_limit {I : Type} {l : Filter I} [l.IsCountablyGenerated]
    {f : I → Tree} {x : Tree} (hf : ClTendsto f l x) {i : ℕ} (hi : ¬Special x i) :
    Tendsto (coord i ∘ f) l (𝓝 (coord i x)) := by
  by_cases h : Reaches x.val i
  · have ho : coord i x ∈ ordinary i := Classical.byContradiction fun h' ↦ hi ⟨h, h'⟩
    exact detect_ordinary ho l _ (hf.map (coord_cont i))
  have he := (reaches_or x i).resolve_right h
  unfold Reaches at h
  push Not at h
  obtain ⟨j, hj, hne⟩ := h
  obtain ⟨U, hu, hx, hs⟩ := exists_isClopen_of_totally_separated hne
  apply tendsto_const_nhds.congr'
  filter_upwards [hf _ (hu.preimage (coord_cont j)) hx] with z hz
  rw [he]
  exact ((reaches_or (f z) i).resolve_right fun hr ↦ hs ((hr j hj) ▸
    (show (f z).val j ∈ U from hz))).symm

theorem special_of_carries {x : Tree} {r : ℕ} (h : Carries x r) : ∃ i, Special x i := by
  by_contra! hn
  apply no_test_of_detects _ _ h
  intro I l _ f hf
  exact tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun i ↦ coordinate_limit hf (hn i))

/-- Escape outside a neighbourhood of the node eventually occurs in the
node's own coordinate. -/
theorem node_escape {I : Type} {l : Filter I} [l.IsCountablyGenerated]
    {f : I → Tree} {i : ℕ} (hf : ClTendsto f l (node i))
    {U : Set Tree} (hu : U ∈ 𝓝 (node i)) (he : ∀ᶠ z in l, f z ∉ U) :
    ∀ᶠ z in l, coord i (f z) ∈ range endpoint := by
  -- If the remaining coordinate also converged, we would enter U.
  let l' := l ⊓ comap (coord i ∘ f) (𝓝 (coord i (node i)))
  have ht : Tendsto f l' (𝓝 (node i)) := by
    refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun j ↦ ?_)
    by_cases hij : j = i
    · subst j
      exact (show Tendsto (coord i ∘ f) _ (𝓝 (coord i (node i))) from
        tendsto_comap).mono_left inf_le_right
    exact (coordinate_limit hf (fun hh ↦
      hij (special_unique hh (special_node i)))).mono_left inf_le_left
  have hb : l' = ⊥ := by
    have he' : ∀ᶠ z in l', f z ∉ U := he.filter_mono inf_le_left
    have hu' : ∀ᶠ z in l', f z ∈ U := ht hu
    exact empty_mem_iff_bot.mp (mem_of_superset (he'.and hu') fun _ h ↦ (h.1 h.2).elim)
  obtain ⟨S, hs, T, hT, hST⟩ := Filter.inf_eq_bot_iff.mp hb
  obtain ⟨V, hv, hsub⟩ := mem_comap.mp hT
  have ht' := hf.map (coord_cont i)
  rw [coord_node] at ht' hv
  refine escaping_endpoints ht' hv ?_
  filter_upwards [hs] with z hz
  exact fun hz' ↦ Set.disjoint_left.mp (Set.disjoint_iff_inter_eq_empty.mpr hST) hz (hsub hz')

theorem node_carries (i : ℕ) : Carries (node i) i := by
  rw [← place_origin i]
  exact (root_carries i).map (place_embedding i)

theorem node_upper {i r : ℕ} (h : Carries (node i) r) : r ≤ i := by
  obtain ⟨f, hc, hi, hf, _, hu, he⟩ := h
  obtain ⟨n, hn⟩ := (eventually_rows.mp (node_escape hf hu he)).exists
  refine read_codes _ ((coord_cont i).comp (hc n)) (fun a b hab ↦ hi n ?_) hn
  change coord i (f (n, a)) = coord i (f (n, b)) at hab
  exact (located (special_endpoint (hn a))).trans
    ((congrArg (place i) hab).trans (located (special_endpoint (hn b))).symm)

theorem fixed_nodes (g : Tree ≃ₜ Tree) (i : ℕ) : g (node i) = node i := by
  have h := (node_carries i).map g.isEmbedding
  have hu (r : ℕ) (hr : Carries (g (node i)) r) : r ≤ i := by
    have h' := hr.map g.symm.isEmbedding
    rw [g.symm_apply_apply] at h'
    exact node_upper h'
  obtain ⟨j, hj⟩ := special_of_carries h
  have he := located hj
  rcases cases_piece (coord j (g (node i))) with ht | ⟨w, hw⟩ | ho
  · rw [ht] at he
    have hnode : g (node i) = node j := he.trans (place_origin j)
    have hji := hu j (hnode.symm ▸ node_carries j)
    rw [hnode] at h
    exact hnode.trans (congrArg node (le_antisymm hji (node_upper h)))
  · apply (Nat.not_succ_le_self i (hu (i + 1) ?_)).elim
    rw [← hw] at he
    rw [he]
    exact (endpoint_carries w _).map (place_embedding j)
  exact (hj.2 ho).elim

theorem rigid : RigidSpace Tree := by
  refine ⟨fun g ↦ ?_⟩
  have h := dense_nodes.equalizer g.continuous continuous_id (funext (fixed_nodes g))
  exact Homeomorph.ext fun x ↦ congrFun h x

/-- The tree is a rigid totally separated Polish space of positive dimension. -/
theorem op11613 : FrontierMined.PolishObstructionRowMUA11613 :=
  ⟨Tree, inferInstance, inferInstance, inferInstance, inferInstance,
    fun _ ↦ no_test_of_detects (detects_zero (node 0)) 0 (node_carries 0), rigid⟩

end TopologyByExample.OpenProblems.Resolved.ClopenTree
