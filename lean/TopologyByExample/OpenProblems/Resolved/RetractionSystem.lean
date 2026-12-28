/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.OpenProblems.Resolved.CpMonolithicNetwork
import TopologyByExample.Theorems.CpCountability
import TopologyByExample.OpenProblems.Resolved.LindelofTightness

/-!
# Systems of retractions of length `ω₁`

We consider spaces `T` with continuous maps `r ξ : T → T`, `ξ < ω₁`, such that
`r ξ ∘ r η = r (min ξ η)` and `r ξ t → r λ t` for `ξ → λ` if `λ` is a limit. Such maps induce maps
of the same kind on `C_p(T)`.

If `K` is a compact set which is mapped into itself by each `r ξ` and `λ` is a limit, then
`f ∘ r ξ` converges to `f ∘ r λ` uniformly on `K` for each continuous real function `f`.

A structure of a Lindelöf `Σ`-space on `T` which is compatible with the maps is a continuous map of
a closed subset `F` of a product `A × M` onto `T`, where `A` is compact and `M` is second countable,
such that the images of the sections of `F` over the points of `M` are mapped into themselves. If
each point of `T` is fixed by some `r ξ`, then the same holds for the points of `C_p(T)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Order

public section

namespace TopologyByExample.OpenProblems.Resolved.RetractionSystem

variable {T : Type} [TopologicalSpace T]

/-- A system of retractions of length `ω₁`, each of whose images has a countable network. -/
structure IsSystem (r : OmegaOne → T → T) : Prop where
  /-- The maps are continuous. -/
  continuous : ∀ ξ, Continuous (r ξ)
  /-- The maps commute. -/
  comp : ∀ ξ η t, r ξ (r η t) = r (min ξ η) t
  /-- The maps are continuous in the index. -/
  tendsto : ∀ l, IsSuccLimit l → ∀ t, Tendsto (fun ξ ↦ r ξ t) (𝓝[<] l) (𝓝 (r l t))
  /-- The images have countable networks. -/
  network : ∀ ξ, HasCountableNetwork (range (r ξ))

/-- A structure of a Lindelöf `Σ`-space which is compatible with a system of retractions. -/
structure Sigma (r : OmegaOne → T → T) where
  /-- The compact space. -/
  A : Type
  /-- The second countable space. -/
  M : Type
  /-- The topology of the compact space. -/
  topA : TopologicalSpace A
  /-- The topology of the second countable space. -/
  topM : TopologicalSpace M
  /-- The first space is compact. -/
  compact : CompactSpace A
  /-- The second space is second countable. -/
  secondCountable : SecondCountableTopology M
  /-- The closed subset of the product. -/
  F : Set (A × M)
  /-- The map onto the space. -/
  p : F → T
  /-- The subset is closed. -/
  isClosed : IsClosed F
  /-- The map is continuous. -/
  continuous : Continuous p
  /-- The map is surjective. -/
  surjective : Surjective p
  /-- The images of the sections are mapped into themselves. -/
  invariant : ∀ ξ q, ∃ q', q'.val.2 = q.val.2 ∧ p q' = r ξ (p q)

/-- The induced maps of the function space. -/
@[expose] def dual (r : OmegaOne → T → T) (hr : ∀ ξ, Continuous (r ξ)) (ξ : OmegaOne)
    (f : CpSpace T) : CpSpace T := ⟨f.val ∘ r ξ, f.property.comp (hr ξ)⟩

/-- Values of the induced maps. -/
theorem dual_apply (r : OmegaOne → T → T) (hr : ∀ ξ, Continuous (r ξ)) (ξ : OmegaOne)
    (f : CpSpace T) (t : T) : (dual r hr ξ f).val t = f.val (r ξ t) := rfl

/-- Evaluation at a point is continuous. -/
theorem continuous_eval (t : T) : Continuous fun f : CpSpace T ↦ f.val t :=
  (continuous_apply t).comp continuous_subtypeVal

/-- A map into the function space is continuous if its evaluations are. -/
theorem continuous_of_eval {S : Type} [TopologicalSpace S] {g : S → CpSpace T}
    (h : ∀ t, Continuous fun s ↦ (g s).val t) : Continuous g :=
  Continuous.subtype_mk (continuous_pi h) _

/-- The function space is a Hausdorff space. -/
theorem t2Space : T2Space (CpSpace T) :=
  inferInstanceAs (T2Space {f : T → ℝ // Continuous f})

/-- A limit ordinal is approached from below. -/
theorem neBot_of_isSuccLimit {l : OmegaOne} (hl : IsSuccLimit l) : NeBot (𝓝[<] l) := by
  refine ⟨fun h ↦ ?_⟩
  rcases nhdsLT_eq_bot_iff.mp h with h | ⟨b, hb⟩
  · exact hl.not_isMin h.isMin
  · exact hl.isSuccPrelimit b hb

namespace IsSystem

variable {r : OmegaOne → T → T} (h : IsSystem r)
include h

/-- The maps are idempotent, and the later ones do not change the image of an earlier one. -/
theorem comp_of_le {ξ η : OmegaOne} (hle : η ≤ ξ) (t : T) : r ξ (r η t) = r η t := by
  rw [h.comp, min_eq_right hle]

/-- The later maps do not change the values of an earlier one. -/
theorem comp_of_ge {ξ η : OmegaOne} (hle : ξ ≤ η) (t : T) : r ξ (r η t) = r ξ t := by
  rw [h.comp, min_eq_left hle]

/-- The induced maps form a system. -/
theorem dual : IsSystem (dual r h.continuous) where
  continuous ξ := continuous_of_eval fun t ↦ continuous_eval (r ξ t)
  comp ξ η f := Subtype.ext (funext fun t ↦ by
    change f.val (r η (r ξ t)) = f.val (r (min ξ η) t)
    rw [h.comp, min_comm])
  tendsto l hl f := by
    refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun t ↦ ?_)
    exact (f.property.tendsto _).comp (h.tendsto l hl t)
  network ξ := by
    have h1 : HasCountableNetwork (CpSpace (range (r ξ))) := by
      obtain ⟨N, hN, hn⟩ := h.network ξ
      have hK : CountableNetwork (range (r ξ)) := ⟨⟨N, hN, fun x U ho hx ↦ hn U ho x hx⟩⟩
      obtain ⟨N', hN', hn'⟩ := ((CountableNetwork.invariant
        PointwiseFunctionSpace.homeomorphSubtype).mp
          (PointwiseFunctionSpace.countableNetwork (Y := ℝ) hK inferInstance)).out
      exact ⟨N', hN', fun U ho x hx ↦ hn' x U ho hx⟩
    let j (f : range (RetractionSystem.dual r h.continuous ξ)) : CpSpace (range (r ξ)) :=
      ⟨fun t ↦ f.val.val t.val, f.val.property.comp continuous_subtypeVal⟩
    have hj : Continuous j := continuous_of_eval fun t ↦
      (continuous_eval t.val).comp continuous_subtypeVal
    let e (g : CpSpace (range (r ξ))) (t : T) : ℝ := g.val ⟨r ξ t, mem_range_self t⟩
    have he : Continuous e := continuous_pi fun t ↦ continuous_eval _
    have hej : e ∘ j = fun f ↦ f.val.val := by
      funext f t
      obtain ⟨_, g, rfl⟩ := f
      change g.val (r ξ (r ξ t)) = g.val (r ξ t)
      rw [h.comp_of_le le_rfl]
    have hi : IsInducing (e ∘ j) := by
      have h1 : IsInducing (Subtype.val : CpSpace T → T → ℝ) := ⟨rfl⟩
      have h2 : IsInducing (Subtype.val : range (RetractionSystem.dual r h.continuous ξ) →
        CpSpace T) := ⟨rfl⟩
      rw [hej]
      exact h1.comp h2
    have := t2Space (T := T)
    exact CpMonolithic.subnetwork (IsInducing.of_comp hj he hi).isEmbedding h1

/-- **Uniform convergence.** If `λ` is a limit, then `f ∘ r ξ` converges to `f ∘ r λ` uniformly on
invariant compact sets. -/
theorem uniform [T2Space T] {K : Set T} (hK : IsCompact K) (hKr : ∀ ξ, MapsTo (r ξ) K K)
    {f : T → ℝ} (hf : Continuous f) {l : OmegaOne} (hl : IsSuccLimit l) {ε : ℝ} (hε : 0 < ε) :
    ∃ η < l, ∀ ξ, η ≤ ξ → ξ < l → ∀ t ∈ K, |f (r ξ t) - f (r l t)| < ε := by
  by_contra! hn
  obtain ⟨_, _, _, t₀, _⟩ := hn ⊥ hl.bot_lt
  have : Nonempty T := ⟨t₀⟩
  choose! ξ hξ hξl t ht hf' using hn
  have := neBot_of_isSuccLimit hl
  let V : Ultrafilter OmegaOne := Ultrafilter.of (𝓝[<] l)
  have hV : (V : Filter OmegaOne) ≤ 𝓝[<] l := Ultrafilter.of_le _
  have hVl : ∀ᶠ η in V, η < l := hV self_mem_nhdsWithin
  obtain ⟨x, -, hx⟩ := hK.ultrafilter_le_nhds (V.map t)
    (le_principal_iff.mpr (hVl.mono fun η hη ↦ ht η hη))
  obtain ⟨y, -, hy⟩ := hK.ultrafilter_le_nhds (V.map fun η ↦ r (ξ η) (t η))
    (le_principal_iff.mpr (hVl.mono fun η hη ↦ hKr _ (ht η hη)))
  have hx' : Tendsto t V (𝓝 x) := hx
  have hy' : Tendsto (fun η ↦ r (ξ η) (t η)) V (𝓝 y) := hy
  have hxy (ζ) (hζ : ζ < l) : r ζ x = r ζ y := by
    refine tendsto_nhds_unique (((h.continuous ζ).tendsto _).comp hx')
      ((((h.continuous ζ).tendsto _).comp hy').congr' ?_)
    filter_upwards [hVl, hV (Ioo_mem_nhdsLT hζ)] with η hη hη'
    exact h.comp_of_ge (hη'.1.le.trans (hξ η hη)) _
  have hlxy : r l x = r l y := by
    refine tendsto_nhds_unique (h.tendsto l hl x) ((h.tendsto l hl y).congr' ?_)
    filter_upwards [self_mem_nhdsWithin] with ζ hζ
    exact (hxy ζ hζ).symm
  have hlim : Tendsto (fun η ↦ |f (r l (r (ξ η) (t η))) - f (r l (t η))|) V
      (𝓝 |f (r l y) - f (r l x)|) :=
    (((hf.comp (h.continuous l)).tendsto _).comp hy' |>.sub
      (((hf.comp (h.continuous l)).tendsto _).comp hx')).abs
  have hge : ε ≤ |f (r l y) - f (r l x)| := by
    refine ge_of_tendsto hlim (hVl.mono fun η hη ↦ ?_)
    rw [h.comp_of_le (hξl η hη).le]
    exact hf' η hη
  rw [hlxy, sub_self, abs_zero] at hge
  exact hge.not_gt hε

end IsSystem

/-- A countable family of invariant sets such that each point lies in an invariant compact set each
of whose neighbourhoods contains a member of the family to which the point belongs. -/
structure IsFamily (r : OmegaOne → T → T) (N : ℕ → Set T) : Prop where
  /-- The sets are invariant. -/
  invariant : ∀ i ξ, MapsTo (r ξ) (N i) (N i)
  /-- The compact sets. -/
  exists_compact : ∀ t, ∃ C : Set T, IsCompact C ∧ t ∈ C ∧ (∀ ξ, MapsTo (r ξ) C C) ∧
    ∀ U, IsOpen U → C ⊆ U → ∃ i, t ∈ N i ∧ N i ⊆ U

/-- The countable family given by a compatible structure of a Lindelöf `Σ`-space. -/
theorem Sigma.exists_isFamily {r : OmegaOne → T → T} (S : Sigma r) : ∃ N, IsFamily r N := by
  obtain ⟨A, M, _, _, _, _, F, p, hF, hp, hps, hinv⟩ := S
  obtain ⟨b, hbo, hb⟩ : ∃ b : ℕ → Set M, (∀ i, IsOpen (b i)) ∧
      ∀ (m : M) (W : Set M), IsOpen W → m ∈ W → ∃ i, m ∈ b i ∧ b i ⊆ W := by
    obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis M
    obtain ⟨b, hb⟩ := (hBc.insert ∅).exists_eq_range (insert_nonempty _ _)
    refine ⟨b, fun i ↦ ?_, fun m W hW hm ↦ ?_⟩
    · rcases (hb ▸ mem_range_self i : b i ∈ insert ∅ B) with h | h
      · exact h ▸ isOpen_empty
      · exact hB.isOpen h
    · obtain ⟨V, hV, hmV, hVW⟩ := hB.exists_subset_of_mem_open hm hW
      obtain ⟨i, rfl⟩ := (hb ▸ mem_insert_of_mem ∅ hV : V ∈ range b)
      exact ⟨i, hmV, hVW⟩
  refine ⟨fun i ↦ p '' {q | q.val.2 ∈ b i}, fun i ξ ↦ ?_, fun t ↦ ?_⟩
  · rintro _ ⟨q, hq, rfl⟩
    obtain ⟨q', hq', h⟩ := hinv ξ q
    exact ⟨q', by rwa [mem_ofPred_eq, hq'], h⟩
  obtain ⟨q₀, rfl⟩ := hps t
  have hC : IsCompact {q : F | q.val.2 = q₀.val.2} := by
    rw [IsInducing.subtypeVal.isCompact_iff]
    have h : Subtype.val '' {q : F | q.val.2 = q₀.val.2} = F ∩ (univ ×ˢ {q₀.val.2}) := by
      ext q
      exact ⟨by rintro ⟨q, h, rfl⟩; exact ⟨q.property, mem_univ _, h⟩,
        fun h ↦ ⟨⟨q, h.1⟩, h.2.2, rfl⟩⟩
    rw [h]
    exact (isCompact_univ.prod isCompact_singleton).inter_left hF
  refine ⟨p '' {q | q.val.2 = q₀.val.2}, hC.image hp, mem_image_of_mem p rfl, fun ξ ↦ ?_,
    fun U hU hCU ↦ ?_⟩
  · rintro _ ⟨q, hq, rfl⟩
    obtain ⟨q', hq', h⟩ := hinv ξ q
    exact ⟨q', hq'.trans hq, h⟩
  let D : Set (A × M) := Subtype.val '' (p ⁻¹' U)ᶜ
  have hD : IsClosed (Prod.snd '' D) := isClosedMap_snd_of_compactSpace _
    (hF.isClosedEmbedding_subtypeVal.isClosedMap _ (hU.preimage hp).isClosed_compl)
  have hmD : q₀.val.2 ∉ Prod.snd '' D := by
    rintro ⟨_, ⟨q, hq, rfl⟩, hqm⟩
    exact hq (hCU (mem_image_of_mem p hqm))
  obtain ⟨i, hmi, hi⟩ := hb _ _ hD.isOpen_compl hmD
  refine ⟨i, mem_image_of_mem p hmi, ?_⟩
  rintro _ ⟨q, hq, rfl⟩
  by_contra h
  exact hi hq ⟨q.val, ⟨q, h, rfl⟩, rfl⟩

/-- The square of the space is Lindelöf. -/
theorem IsFamily.lindelofSpace {r : OmegaOne → T → T} {N : ℕ → Set T} (h : IsFamily r N) :
    LindelofSpace (T × T) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_⟩
  have key (x : T × T) : ∃ (q : ℕ × ℕ) (s : Finset ι), x ∈ N q.1 ×ˢ N q.2 ∧
      N q.1 ×ˢ N q.2 ⊆ ⋃ i ∈ s, U i := by
    obtain ⟨C, hC, hxC, -, hCN⟩ := h.exists_compact x.1
    obtain ⟨C', hC', hxC', -, hCN'⟩ := h.exists_compact x.2
    obtain ⟨s, hs⟩ := (hC.prod hC').elim_finite_subcover U hU ((subset_univ _).trans hcov)
    obtain ⟨V, V', hV, hV', hCV, hCV', hVs⟩ := generalized_tube_lemma hC hC'
      (isOpen_biUnion fun i (_ : i ∈ s) ↦ hU i) hs
    obtain ⟨i, hi, hiV⟩ := hCN V hV hCV
    obtain ⟨j, hj, hjV⟩ := hCN' V' hV' hCV'
    exact ⟨(i, j), s, ⟨hi, hj⟩, (prod_mono hiV hjV).trans hVs⟩
  choose q s hq hs using key
  choose x hx using fun p : range q ↦ p.property
  refine ⟨⋃ p, (s (x p) : Set ι), countable_iUnion fun p ↦ (s (x p)).countable_toSet,
    fun y _ ↦ ?_⟩
  have h1 : y ∈ N (q (x ⟨q y, mem_range_self y⟩)).1 ×ˢ N (q (x ⟨q y, mem_range_self y⟩)).2 := by
    rw [hx ⟨q y, mem_range_self y⟩]
    exact hq y
  obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp (hs _ h1)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨_, hi⟩, hy⟩

/-- If each point is fixed by some map of the system, then so is each continuous function. -/
theorem IsSystem.fixed_dual [T2Space T] {r : OmegaOne → T → T} (h : IsSystem r) {N : ℕ → Set T}
    (hN : IsFamily r N) (hr : ∀ t, ∃ ξ, r ξ t = t) (f : CpSpace T) :
    ∃ ξ, RetractionSystem.dual r h.continuous ξ f = f := by
  by_contra! hn
  have hne (ξ) : ∃ t, f.val (r ξ t) ≠ f.val t := by
    by_contra! h'
    exact hn ξ (Subtype.ext (funext h'))
  choose t ht using hne
  have hd (ξ) : 0 < |f.val (r ξ (t ξ)) - f.val (t ξ)| := abs_pos.mpr (sub_ne_zero.mpr (ht ξ))
  obtain ⟨n, hW⟩ : ∃ n : ℕ, ∀ γ,
      ∃ ξ ∈ {ξ | 1 / ((n : ℝ) + 1) < |f.val (r ξ (t ξ)) - f.val (t ξ)|}, γ < ξ := by
    by_contra! h'
    choose γ hγ using h'
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range γ)
    obtain ⟨ξ, hξ⟩ := exists_gt β
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hd ξ)
    exact (hγ n ξ hn).not_gt ((hβ (mem_range_self n)).trans_lt hξ)
  have := hN.lindelofSpace
  obtain ⟨⟨x, y⟩, hxy⟩ := LindelofTightness.exists_mem_of_tail
    (fun s hs ↦ OmegaOne.bddAbove_of_countable hs) hW fun ξ ↦ (r ξ (t ξ), t ξ)
  have hr' (ζ) : r ζ x = r ζ y := hxy {z | r ζ z.1 = r ζ z.2}
    (isClosed_eq ((h.continuous ζ).comp continuous_fst) ((h.continuous ζ).comp continuous_snd))
    ⟨ζ, fun ξ _ hξ ↦ h.comp_of_ge hξ.le _⟩
  obtain ⟨ξ, hξ⟩ := hr x
  obtain ⟨η, hη⟩ := hr y
  have hfix {z : T} {a b : OmegaOne} (hab : a ≤ b) (hz : r a z = z) : r b z = z := by
    rw [← hz, h.comp_of_le hab]
  have hEq : x = y := by
    rw [← hfix (le_max_left ξ η) hξ, hr', hfix (le_max_right ξ η) hη]
  have hfar : 1 / ((n : ℝ) + 1) ≤ |f.val x - f.val y| :=
    hxy {z | 1 / ((n : ℝ) + 1) ≤ |f.val z.1 - f.val z.2|}
      (isClosed_le continuous_const ((f.property.comp continuous_fst).sub
        (f.property.comp continuous_snd)).abs)
        ⟨⊥, fun ξ hξ _ ↦ (show 1 / ((n : ℝ) + 1) < _ from hξ).le⟩
  rw [hEq, sub_self, abs_zero] at hfar
  exact hfar.not_gt Nat.one_div_pos_of_nat

end TopologyByExample.OpenProblems.Resolved.RetractionSystem
