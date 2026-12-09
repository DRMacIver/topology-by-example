/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# TBE-OP-4412: `G_δ`-dense subgroups of `ℝ`-factorizable paratopological groups

We prove
`ArhangelskiiTkachenkoGroups2.GDeltaDenseSubgroupRFactorizableParatopologicalGroupCEmbedded`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open Problem 8.3.1): if `H`
is a `G_δ`-dense subgroup of a Tychonoff paratopological group `G` in which every continuous
real-valued function factors through a continuous homomorphism onto a Tychonoff second-countable
paratopological group, then `H` has the same factorization property if and only if `H` is
`C`-embedded in `G`.

M. Tkachenko answered the problem affirmatively in *Report on solutions to open problems from the
book "Topological groups and related structures"*, Questions Answers Gen. Topology 37 (2019)
47–64, Theorem 3.3 (with Lemmas 3.1 and 3.2), which we read in full.

## The proof

* `C`-embedded implies factorizable (Tkachenko: "standard", as in the book's Proposition 8.2.3).
  Extend `f` to `G`, factor the extension as `k ∘ π`, and corestrict `π` restricted to `H` onto the
  subgroup `π(H)` with the subspace topology. `G_δ`-density is not used.
* Factorizable implies `C`-embedded (Tkachenko, Theorem 3.3). Factor `f = h ∘ φ` with
  `φ : H → K` onto a second-countable group, and extend `φ` continuously to `G`.

For the second direction Tkachenko embeds `G` into a product of second-countable groups (via
Sánchez's embedding theorem for regular totally `ω`-narrow groups, after proving in his
Lemma 3.2 that `G` is totally `ω`-narrow) and shows that `φ` depends on countably many
coordinates (the book's Lemma 8.5.4). We follow the same idea in a reduced form, which is our own
rearrangement of his argument. The proof of his Lemma 3.2 already supplies, for each open
neighbourhood `U` of the identity of `G`, a continuous homomorphism `p : G → K_U` onto a
second-countable group and an open neighbourhood `V` of the identity of `K_U` with
`p⁻¹(V) ⊆ U` (`exists_hom_preimage_subset`). Taking a countable neighbourhood base `(Wₙ)` at the
identity of `K` and such homomorphisms `pₙ` for neighbourhoods `Uₙ` with `Uₙ ∩ H ⊆ φ⁻¹(Wₙ)`:

* the fibre `{x | ∀ n, pₙ x = pₙ g}` of each `g ∈ G` is a `G_δ`-set, so it meets `H`
  (here `G_δ`-density is used), at a point `s g`;
* `F g = φ (s g)` does not depend on the choice and extends `φ`;
* `F` is continuous at `g`, because `pₙ(g⁻¹x) ∈ Vₙ` forces `F(g)⁻¹F(x) ∈ Wₙ`.

So neither the product of the `K_U`, nor total `ω`-narrowness, nor Sánchez's theorem is needed.
The Lean statement asks for Tychonoff targets, so the Banakh–Ravsky theorem (regular
paratopological groups are Tychonoff), which Tkachenko uses to pass between `ℝ₃` and Tychonoff
targets, is not needed either.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4412

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

variable {G : Type} [Group G] [TopologicalSpace G]

/-- In a Tychonoff `ℝ`-factorizable group, every open neighbourhood `U` of the identity contains
the preimage of an open neighbourhood of the identity under a continuous homomorphism to a
second-countable `T₁` group (from the proof of Tkachenko's Lemma 3.2). -/
theorem exists_hom_preimage_subset [T35Space G] (hR : IsTychRFactorizableParatop G)
    {U : Set G} (hU : IsOpen U) (h1 : (1 : G) ∈ U) :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (p : G →* K) (V : Set K),
      T1Space K ∧ SecondCountableTopology K ∧ Continuous p ∧ IsOpen V ∧ (1 : K) ∈ V ∧
        p ⁻¹' V ⊆ U := by
  obtain ⟨f, hf, hf1, hfU⟩ :=
    CompletelyRegularSpace.completely_regular (1 : G) Uᶜ hU.isClosed_compl (by simpa using h1)
  obtain ⟨K, _, _, π, g, _, _, _, hπ, -, hg, hfac⟩ :=
    hR (fun x => (f x : ℝ)) (continuous_subtypeVal.comp hf)
  refine ⟨K, inferInstance, inferInstance, π, g ⁻¹' Iio (1 / 2), inferInstance, inferInstance,
    hπ, isOpen_Iio.preimage hg, ?_, ?_⟩
  · have := hfac 1
    simp only [map_one, hf1, Set.Icc.coe_zero] at this
    simp [← this]
  · intro x hx
    by_contra hxU
    have h := hfac x
    simp only [mem_preimage, mem_Iio] at hx
    rw [← h, hfU hxU] at hx
    norm_num at hx

/-- **Tkachenko, Theorem 3.3, (1) ⇒ (2).** A `G_δ`-dense `ℝ`-factorizable subgroup of a Tychonoff
`ℝ`-factorizable paratopological group is `C`-embedded. -/
theorem isCEmbedded_of_isTychRFactorizableParatop (hG : IsParatopologicalGroup G) [T35Space G]
    (hR : IsTychRFactorizableParatop G) (H : Subgroup G) (hdense : IsGDeltaDense (H : Set G))
    (hH : IsTychRFactorizableParatop H) : IsCEmbedded (H : Set G) := by
  intro f
  obtain ⟨K, _, _, φ, h, hK, _, _, hφ, -, hh, hfac⟩ := hH f f.continuous
  -- a countable neighbourhood base at the identity of `K`
  obtain ⟨W, hW⟩ := (𝓝 (1 : K)).exists_antitone_basis
  -- neighbourhoods `Uₙ` of the identity of `G` pulling back into `φ⁻¹ Wₙ`
  have hU : ∀ n, ∃ U : Set G, IsOpen U ∧ (1 : G) ∈ U ∧
      ∀ a : H, (a : G) ∈ U → φ a ∈ W n := by
    intro n
    have hmem : φ ⁻¹' W n ∈ 𝓝 (1 : H) :=
      hφ.continuousAt.preimage_mem_nhds (by simpa using hW.mem n)
    rw [Topology.IsInducing.subtypeVal.nhds_eq_comap, Filter.mem_comap] at hmem
    obtain ⟨u, hu, hus⟩ := hmem
    obtain ⟨U, hUu, hUo, hU1⟩ := mem_nhds_iff.mp hu
    exact ⟨U, hUo, hU1, fun a ha => hus (hUu ha)⟩
  choose U hUo hU1 hUW using hU
  have hp : ∀ n, ∃ (L : Type) (_ : Group L) (_ : TopologicalSpace L) (p : G →* L) (V : Set L),
      T1Space L ∧ SecondCountableTopology L ∧ Continuous p ∧ IsOpen V ∧ (1 : L) ∈ V ∧
        p ⁻¹' V ⊆ U n := fun n => exists_hom_preimage_subset hR (hUo n) (hU1 n)
  choose L instG instT p V hT1 hSC hpc hVo hV1 hVU using hp
  -- key estimate
  have key : ∀ (n : ℕ) (a b : H), p n ((a : G)⁻¹ * b) ∈ V n → (φ a)⁻¹ * φ b ∈ W n := by
    intro n a b hab
    have := hUW n (a⁻¹ * b) (hVU n hab)
    simpa using this
  -- `φ` is trivial on the common kernel of the `pₙ`
  have triv : ∀ a b : H, (∀ n, p n a = p n b) → φ a = φ b := by
    intro a b hab
    have hall : ∀ n, (φ a)⁻¹ * φ b ∈ W n := fun n =>
      key n a b (by rw [map_mul, map_inv, hab n, inv_mul_cancel]; exact hV1 n)
    by_contra hne
    have hne' : (φ a)⁻¹ * φ b ≠ 1 := by
      intro h; apply hne; rw [inv_mul_eq_one] at h; exact h
    have hc : ({(φ a)⁻¹ * φ b}ᶜ : Set K) ∈ 𝓝 (1 : K) :=
      isOpen_compl_singleton.mem_nhds (by simpa [eq_comm] using hne')
    obtain ⟨n, -, hn⟩ := hW.toHasBasis.mem_iff.mp hc
    exact hn (hall n) rfl
  -- every fibre meets `H`
  have fibre : ∀ g : G, ∃ a : H, ∀ n, p n a = p n g := by
    intro g
    have hδ : IsGδ (⋂ n, p n ⁻¹' {p n g}) :=
      IsGδ.iInter fun n => (IsGδ.singleton _).preimage (hpc n)
    obtain ⟨x, hx, hxH⟩ := hdense _ hδ ⟨g, by simp⟩
    exact ⟨⟨x, hxH⟩, fun n => by simpa using mem_iInter.mp hx n⟩
  choose s hs using fibre
  set F : G → K := fun g => φ (s g) with hFdef
  have hFH : ∀ a : H, F a = φ a := fun a => triv _ _ (hs a)
  -- continuity of `F`
  have hFc : Continuous F := by
    rw [continuous_iff_continuousAt]
    intro g O hO
    have hmul : Continuous fun y : K => F g * y := hK.comp (continuous_const.prodMk continuous_id)
    have hO' : (fun y => F g * y) ⁻¹' O ∈ 𝓝 (1 : K) :=
      hmul.continuousAt.preimage_mem_nhds (by simpa using hO)
    obtain ⟨n, -, hn⟩ := hW.toHasBasis.mem_iff.mp hO'
    have hcont : Continuous fun x : G => p n (g⁻¹ * x) :=
      (hpc n).comp (hG.comp (continuous_const.prodMk continuous_id))
    have hnb : (fun x : G => p n (g⁻¹ * x)) ⁻¹' V n ∈ 𝓝 g :=
      hcont.continuousAt.preimage_mem_nhds
        ((hVo n).mem_nhds (by simpa using hV1 n))
    refine Filter.mem_map.mpr (Filter.mem_of_superset hnb fun x hx => ?_)
    have hx' : p n ((s g : G)⁻¹ * s x) ∈ V n := by
      simpa [map_mul, map_inv, hs g n, hs x n] using hx
    have := hn (key n (s g) (s x) hx')
    simpa [hFdef] using this
  refine ⟨⟨fun x => h (F x), hh.comp hFc⟩, fun a => ?_⟩
  change h (F a) = f a
  rw [hFH a, hfac a]

/-- **Book, Proposition 8.2.3 pattern, (2) ⇒ (1).** A `C`-embedded subgroup of a Tychonoff
`ℝ`-factorizable paratopological group is Tychonoff `ℝ`-factorizable. -/
theorem isTychRFactorizableParatop_of_isCEmbedded (hR : IsTychRFactorizableParatop G)
    (H : Subgroup G) (hC : IsCEmbedded (H : Set G)) : IsTychRFactorizableParatop H := by
  intro f hf
  obtain ⟨g, hg⟩ := hC ⟨f, hf⟩
  obtain ⟨K, _, _, π, k, hK, _, _, hπ, -, hk, hfac⟩ := hR g g.continuous
  refine ⟨H.map π, inferInstance, inferInstance, π.subgroupMap H, fun y => k y, ?_,
    inferInstance, TopologicalSpace.Subtype.secondCountableTopology _, ?_,
    π.subgroupMap_surjective H, hk.comp continuous_subtypeVal, ?_⟩
  · exact Continuous.subtype_mk (hK.comp (continuous_subtypeVal.prodMap
      continuous_subtypeVal)) _
  · exact Continuous.subtype_mk (hπ.comp continuous_subtypeVal) _
  · intro x
    change f x = k (π x)
    rw [← hfac]
    exact (hg x).symm

/-- **TBE-OP-4412** holds: for a `G_δ`-dense subgroup `H` of a Tychonoff `ℝ`-factorizable
paratopological group, `H` is `ℝ`-factorizable if and only if it is `C`-embedded (Tkachenko,
2019, Theorem 3.3). -/
theorem proved : GDeltaDenseSubgroupRFactorizableParatopologicalGroupCEmbedded := by
  intro G _ _ H hG _ hR hdense
  exact ⟨isCEmbedded_of_isTychRFactorizableParatop hG hR H hdense,
    isTychRFactorizableParatop_of_isCEmbedded hR H⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4412
