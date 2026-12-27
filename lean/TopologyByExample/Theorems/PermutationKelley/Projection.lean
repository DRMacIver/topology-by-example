/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin017
public import Mathlib.Topology.Sets.VietorisTopology

/-!
# Finite-stage control of compact sets in an inverse limit

A Vietoris neighborhood of a compact set in a sequential compact Hausdorff inverse
limit can be reached by containing its projection in a high coordinate while staying
inside a prescribed open neighborhood in that coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable [∀ n, T2Space (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- Disjoint compact sets have disjoint coordinate images from some stage on. -/
theorem eventually_disjoint_projections {A B : Set (Limit f)} (ha : IsCompact A)
    (hb : IsCompact B) (hd : Disjoint A B) :
    ∃ m, ∀ n ≥ m, Disjoint (projection f n '' A) (projection f n '' B) := by
  let F : ℕ → Set (Limit f × Limit f) := fun n ↦
    (A ×ˢ B) ∩ {p | projection f n p.1 = projection f n p.2}
  have he (n : ℕ) : IsClosed {p : Limit f × Limit f |
      projection f n p.1 = projection f n p.2} :=
    isClosed_eq ((projection f n).continuous.comp continuous_fst)
      ((projection f n).continuous.comp continuous_snd)
  have hc (n : ℕ) : IsCompact (F n) := (ha.prod hb).inter_right (he n)
  have hmono : Antitone F := fun _ _ h _ hp ↦ ⟨hp.1, projection_eq_of_le f h hp.2⟩
  by_contra! h
  have hne (n : ℕ) : (F n).Nonempty := by
    obtain ⟨m, hm, hdis⟩ := h n
    obtain ⟨_, ⟨a, ha, rfl⟩, b, hb, hba⟩ := Set.not_disjoint_iff.mp hdis
    exact ⟨(a, b), ⟨ha, hb⟩, projection_eq_of_le f hm hba.symm⟩
  obtain ⟨⟨a, b⟩, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hmono.directed_ge hne hc (fun n ↦ (hc n).isClosed)
  have hab : a = b := Subtype.ext (funext fun n ↦ (mem_iInter.mp hp n).2)
  obtain ⟨ha', hb'⟩ := (mem_iInter.mp hp 0).1
  exact Set.disjoint_left.mp hd ha' (hab.symm ▸ hb')

attribute [local instance] TopologicalSpace.vietoris

variable [∀ n, CompactSpace (X n)]

/-- A single coordinate controls all the lower hit conditions of a Vietoris
neighborhood, and a single open set suffices for upper containment. -/
theorem vietoris_neighborhood {K : Set (Limit f)} {𝒰 : Set (Set (Limit f))}
    (hu : IsOpen 𝒰) (hk : K ∈ 𝒰) :
    ∃ (U : Set (Limit f)) (m : ℕ), IsOpen U ∧ K ⊆ U ∧
      ∀ n ≥ m, ∀ L : Set (Limit f), L ⊆ U → projection f n '' K ⊆ projection f n '' L →
        L ∈ 𝒰 := by
  classical
  obtain ⟨_, ⟨s, ⟨hfin, ho⟩, rfl⟩, hks, hs⟩ :=
    TopologicalSpace.vietoris.isTopologicalBasis.exists_subset_of_mem_open hk hu
  have : Finite s := hfin.to_subtype
  have hhit (V : s) : ∃ (x : Limit f) (i : ℕ), x ∈ K ∧
      ∀ y : Limit f, projection f i y = projection f i x → y ∈ V.val := by
    obtain ⟨x, hx, hv⟩ := hks.2 V.val V.property
    obtain ⟨i, _, _, ht, hsub⟩ := exists_coordinate_neighborhood f x
      ((ho V.val V.property).mem_nhds hv)
    exact ⟨x, i, hx, fun y h ↦ hsub (by rw [mem_preimage, h]; exact ht)⟩
  choose x i hx hxy using hhit
  obtain ⟨m, hm⟩ := (finite_range i).bddAbove
  refine ⟨⋃₀ s, m, isOpen_sUnion ho, hks.1, fun n hn L hl hproj ↦ hs ⟨hl, ?_⟩⟩
  intro V hv
  let v : s := ⟨V, hv⟩
  obtain ⟨y, hy, he⟩ := hproj (mem_image_of_mem _ (hx v))
  exact ⟨y, hy, hxy v y (projection_eq_of_le f ((hm (mem_range_self v)).trans hn) he)⟩

/-- Arbitrarily late coordinate neighborhoods suffice for Vietoris approximation.
It is enough that the approximating set project onto a superset of the original
projection inside a small open neighborhood. -/
theorem vietoris_projection_neighborhood {K : Set (Limit f)} (hc : IsCompact K)
    {𝒰 : Set (Set (Limit f))} (hu : IsOpen 𝒰) (hk : K ∈ 𝒰) (m : ℕ) :
    ∃ n ≥ m, ∃ V : Set (X n), IsOpen V ∧ projection f n '' K ⊆ V ∧
      ∀ L : Set (Limit f), projection f n '' K ⊆ projection f n '' L →
        projection f n '' L ⊆ V → L ∈ 𝒰 := by
  obtain ⟨U, i, ho, hsub, hctrl⟩ := vietoris_neighborhood f hu hk
  obtain ⟨j, hj⟩ := eventually_disjoint_projections f hc ho.isClosed_compl.isCompact
    (Set.disjoint_left.mpr fun _ hz hn ↦ hn (hsub hz))
  let n := max m (max i j)
  have hd := hj n (by unfold n; omega)
  refine ⟨n, le_max_left .., (projection f n '' Uᶜ)ᶜ,
    (ho.isClosed_compl.isCompact.image (projection f n).continuous).isClosed.isOpen_compl,
    fun _ hz h ↦ Set.disjoint_left.mp hd hz h, fun L h₁ h₂ ↦
      hctrl n (by unfold n; omega) L ?_ h₁⟩
  intro y hy
  by_contra hy'
  exact h₂ (mem_image_of_mem _ hy) (mem_image_of_mem _ hy')

end TopologyByExample.SequentialInverseLimit
