/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OkunevProduct.Space

/-!
# Lifting a group to one with `G_δ` points by an open homomorphism

For a topological abelian group `K`, let `E(K)` be the subgroup of `K × K_d^ℕ` (where `K_d` is
`K` with the discrete topology) of the pairs `(k, s)` with `s` eventually equal to `k`. The
projection `E(K) → K` is a continuous open surjective homomorphism (`isOpenMap_proj`), every
point of `E(K)` is a `G_δ`-set (its second coordinate determines it), and `E(K)` has countable
tightness whenever `K` does, because a countably tight space times a first-countable space is
countably tight (`countablyTightSpace_prod_of_firstCountable`). Open continuous surjections
preserve countable tightness (`CountablyTightSpace.of_isOpenMap`).

This construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.OkunevProduct

/-- A countably tight space times a first-countable space is countably tight. -/
theorem countablyTightSpace_prod_of_firstCountable {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [hX : CountablyTightSpace X] [FirstCountableTopology Y] :
    CountablyTightSpace (X × Y) := by
  refine ⟨fun A p hp ↦ ?_⟩
  obtain ⟨V, hV⟩ := (𝓝 p.2).exists_antitone_basis
  have hcl (n : ℕ) : p.1 ∈ closure (Prod.fst '' {a ∈ A | a.2 ∈ V n}) := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨a, haUV, haA⟩ := mem_closure_iff_nhds.mp hp _
      (prod_mem_nhds hU (hV.mem n))
    exact ⟨a.1, haUV.1, a, ⟨haA, haUV.2⟩, rfl⟩
  choose C hCA hCc hC using fun n ↦ hX.out _ _ (hcl n)
  choose lift hlift hlift1 using fun n (c : X) (hc : c ∈ C n) ↦ hCA n hc
  have hcount (n : ℕ) : Countable (C n) := (hCc n).to_subtype
  refine ⟨⋃ n, range fun c : C n ↦ lift n c.val c.property, ?_,
    countable_iUnion fun n ↦ countable_range _, ?_⟩
  · simp only [iUnion_subset_iff]
    rintro n _ ⟨c, rfl⟩
    exact (hlift n c.val c.property).1
  · rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, W', hW', hUW⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨m, -, hm⟩ := hV.toHasBasis.mem_iff.mp hW'
    obtain ⟨c, hcU, hcC⟩ := mem_closure_iff_nhds.mp (hC m) U hU
    refine ⟨lift m c hcC, hUW ⟨?_, hm (hlift m c hcC).2⟩, mem_iUnion.mpr ⟨m, ⟨c, hcC⟩, rfl⟩⟩
    rw [hlift1 m c hcC]
    exact hcU

/-- Continuous open surjections preserve countable tightness. -/
theorem CountablyTightSpace.of_isOpenMap {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [hY : CountablyTightSpace Y] {f : Y → Z} (hc : Continuous f) (ho : IsOpenMap f)
    (hs : Surjective f) : CountablyTightSpace Z := by
  refine ⟨fun A z hz ↦ ?_⟩
  obtain ⟨y, rfl⟩ := hs z
  obtain ⟨C, hCA, hCc, hC⟩ := hY.out _ _ (ho.preimage_closure_subset_closure_preimage hz)
  exact ⟨f '' C, image_subset_iff.mpr hCA, hCc.image f, mem_closure_image hc.continuousAt hC⟩

/-- A type with the discrete topology. -/
def Disc (K : Type) : Type := K

instance (K : Type) [AddCommGroup K] : AddCommGroup (Disc K) := inferInstanceAs (AddCommGroup K)

instance (K : Type) : TopologicalSpace (Disc K) := ⊥

instance (K : Type) : DiscreteTopology (Disc K) := ⟨rfl⟩

variable {K : Type} [AddCommGroup K] [TopologicalSpace K]

/-- The identity map to the discrete copy. -/
def toDisc (k : K) : Disc K := k

/-- The identity map from the discrete copy. -/
def ofDisc (k : Disc K) : K := k

variable (K) in
/-- The group `E(K)`: pairs `(k, s)` with `s` eventually equal to `k`. -/
def Egrp : AddSubgroup (K × (ℕ → Disc K)) where
  carrier := {p | ∃ m, ∀ k, m ≤ k → ofDisc (p.2 k) = p.1}
  zero_mem' := ⟨0, fun _ _ ↦ rfl⟩
  add_mem' := by
    rintro p q ⟨m, hm⟩ ⟨m', hm'⟩
    refine ⟨max m m', fun k hk ↦ ?_⟩
    change ofDisc (p.2 k) + ofDisc (q.2 k) = p.1 + q.1
    rw [hm k (le_of_max_le_left hk), hm' k (le_of_max_le_right hk)]
  neg_mem' := by
    rintro p ⟨m, hm⟩
    refine ⟨m, fun k hk ↦ ?_⟩
    change -ofDisc (p.2 k) = -p.1
    rw [hm k hk]

/-- The projection `E(K) → K`. -/
def proj (e : Egrp K) : K := (e : K × (ℕ → Disc K)).1

theorem continuous_proj : Continuous (proj (K := K)) :=
  continuous_fst.comp continuous_subtypeVal

omit [TopologicalSpace K] in
theorem surjective_proj : Surjective (proj (K := K)) :=
  fun k ↦ ⟨⟨(k, fun _ ↦ toDisc k), 0, fun _ _ ↦ rfl⟩, rfl⟩

theorem isOpenMap_proj : IsOpenMap (proj (K := K)) := by
  classical
  intro O hO
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨e, he, rfl⟩
  have h := hO.mem_nhds he
  rw [nhds_subtype, mem_comap] at h
  obtain ⟨N, hN, hNO⟩ := h
  rw [nhds_prod_eq, mem_prod_iff] at hN
  obtain ⟨N₁, hN₁, N₂, hN₂, hN⟩ := hN
  obtain ⟨I, hI⟩ := exists_finset_of_mem_nhds hN₂
  refine mem_of_superset hN₁ fun k hk ↦ ?_
  let s : ℕ → Disc K := fun j ↦ if j ∈ I then (e : K × (ℕ → Disc K)).2 j else toDisc k
  have hsE : ((k, s) : K × (ℕ → Disc K)) ∈ Egrp K := by
    refine ⟨I.sup id + 1, fun j hj ↦ ?_⟩
    have hjI : j ∉ I := fun hjI ↦ by
      have := Finset.le_sup (f := id) hjI
      simp only [id] at this
      omega
    simp only [s, hjI, ↓reduceIte]
    rfl
  refine ⟨⟨(k, s), hsE⟩, hNO (hN ⟨hk, hI _ fun j hj ↦ ?_⟩), rfl⟩
  simp only [s, hj, ↓reduceIte]

omit [TopologicalSpace K] in
/-- The second coordinate determines a point of `E(K)`. -/
theorem injective_snd : Injective fun e : Egrp K ↦ (e : K × (ℕ → Disc K)).2 := by
  rintro ⟨⟨k, s⟩, m, hm⟩ ⟨⟨k', s'⟩, m', hm'⟩ he
  simp only at he
  subst he
  have h1 := hm (max m m') (le_max_left _ _)
  have h2 := hm' (max m m') (le_max_right _ _)
  simp only at h1 h2
  exact Subtype.ext (Prod.ext (h1.symm.trans h2) rfl)

/-- Every point of `E(K)` is a `G_δ`-set. -/
theorem isGδ_singleton_E (e : Egrp K) : IsGδ ({e} : Set (Egrp K)) := by
  set s := (e : K × (ℕ → Disc K)).2
  have hs : IsGδ ({s} : Set (ℕ → Disc K)) := by
    have : ({s} : Set (ℕ → Disc K)) = ⋂ j, {t | t j = s j} := by
      ext t
      simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
      exact ⟨fun h j ↦ h ▸ rfl, fun h ↦ funext h⟩
    rw [this]
    exact IsGδ.iInter_of_isOpen fun j ↦
      (isOpen_discrete {s j}).preimage (continuous_apply (A := fun _ : ℕ ↦ Disc K) j)
  have hpre : ({e} : Set (Egrp K)) =
      (fun e : Egrp K ↦ (e : K × (ℕ → Disc K)).2) ⁻¹' {s} := by
    ext e'
    simp only [mem_singleton_iff, mem_preimage]
    exact ⟨fun h ↦ h ▸ rfl, fun h ↦ injective_snd h⟩
  rw [hpre]
  exact hs.preimage (continuous_snd.comp continuous_subtypeVal)

theorem countablyTightSpace_E [CountablyTightSpace K] : CountablyTightSpace (Egrp K) := by
  have : CountablyTightSpace (K × (ℕ → Disc K)) := countablyTightSpace_prod_of_firstCountable
  exact countablyTightSpace_subtype _

end TopologyByExample.OpenProblems.Solutions.OkunevProduct
