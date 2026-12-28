/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import Mathlib.LinearAlgebra.Dimension.ErdosKaplansky
import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.TinyBundle012
import TopologyByExample.OpenProblems.Resolved.GenericCube

/-!
# A perfectly normal separable group which is not Lindelöf

Under the Continuum Hypothesis we construct a subgroup `G` of the power of the two-element group
with exponent `ω₁` which is hereditarily finally dense in the sense of Hajnal and Juhász, and whose
points are determined by countably many coordinates. So `G` is hereditarily separable and
completely normal, and its points are `G_δ` sets. A closed subset of a hereditarily finally dense
set differs only by finite sets from sets which depend on countably many coordinates, so `G` is
perfectly normal.

For every countable ordinal `γ` infinitely many elements of `G` vanish on the interval between a
fixed countable ordinal and `γ`, while only finitely many elements vanish at all large coordinates.
So `G` is not Lindelöf. Since `G` is separable, it is neither metacompact nor fully T₄.

## References

* A. Hajnal, I. Juhász, *A separable normal topological group need not be Lindelöf*, General
  Topology Appl. 6 (1976), 199–205.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PerfectGroup

open FinallyDense GenericCube

/-- The closure of a set which has a good ordinal is a `G_δ` set if the points are. -/
private theorem isGδ_of_good {X : Set Cube} (hp : ∀ x : X, IsGδ ({x} : Set X)) {S : Set Cube}
    {β : OmegaOne} (hβ : Good S β) :
    IsGδ ((↑) ⁻¹' closure S : Set X) := by
  let c (t : Finset OmegaOne) : Cube := fun ν ↦ if ν ∈ t then 1 else 0
  let I : Set (Finset OmegaOne × Finset OmegaOne) :=
    {p | (∀ ν ∈ p.1, ν < β) ∧ (∀ ν ∈ p.2, ν < β) ∧ (S ∩ cyl p.1 (c p.2)).Finite}
  have hI : I.Countable := ((countable_below β).prod (countable_below β)).mono
    fun p (hp : p ∈ I) ↦ mem_prod.mpr ⟨hp.1, hp.2.1⟩
  have hfin (T : Set Cube) (hT : T.Finite) : IsGδ ((↑) ⁻¹' T : Set X) := by
    have h1 : ((↑) ⁻¹' T : Set X).Finite := hT.preimage Subtype.val_injective.injOn
    have h2 : ((↑) ⁻¹' T : Set X) = ⋃ x ∈ ((↑) ⁻¹' T : Set X), {x} :=
      (biUnion_of_singleton _).symm
    rw [h2]
    exact IsGδ.biUnion h1 fun x _ ↦ hp x
  have key : ((↑) ⁻¹' closure S : Set X) = ⋂ p ∈ I,
      ((↑) ⁻¹' (cyl p.1 (c p.2))ᶜ ∪ (↑) ⁻¹' (S ∩ cyl p.1 (c p.2)) : Set X) := by
    ext x
    simp only [mem_iInter, mem_union, mem_preimage, mem_compl_iff, mem_inter_iff]
    constructor
    · rintro hx p ⟨-, -, hf⟩
      by_cases h : x.val ∈ cyl p.1 (c p.2)
      · right
        have h1 := (isClopen_cyl p.1 (c p.2)).isOpen.inter_closure ⟨h, hx⟩
        rw [inter_comm] at h1
        exact hf.isClosed.closure_subset h1
      · exact Or.inl h
    · intro h
      by_cases h1 : ∀ a : Finset OmegaOne, (∀ ν ∈ a, ν < β) → (S ∩ cyl a x.val).Infinite
      · exact mem_closure_of_cyl fun a ↦ (hβ.infinite h1 a).nonempty
      push Not at h1
      obtain ⟨a, ha, hf⟩ := h1
      have hc : cyl a (c (a.filter (x.val · = 1))) = cyl a x.val := by
        have h2 : ∀ ν ∈ a, c (a.filter (x.val · = 1)) ν = x.val ν := fun ν hν ↦ by
          have h3 : ∀ u : ZMod 2, (if u = 1 then (1 : ZMod 2) else 0) = u := by decide
          simpa [c, hν] using h3 (x.val ν)
        ext y
        exact forall₂_congr fun ν hν ↦ by rw [h2 ν hν]
      have h2 := h (a, a.filter (x.val · = 1))
        ⟨ha, fun ν hν ↦ ha ν (Finset.mem_filter.mp hν).1, by rw [hc]; exact hf⟩
      rw [hc] at h2
      exact subset_closure (h2.resolve_left fun h3 ↦ h3 (mem_cyl_self _ _)).1
  rw [key]
  exact IsGδ.biInter hI fun p hpI ↦
    (((isClopen_cyl p.1 (c p.2)).compl.isOpen.preimage continuous_subtypeVal).isGδ).union
      (hfin _ hpI.2.2)

/-- A hereditarily finally dense set is perfectly normal if its points are `G_δ` sets. -/
theorem perfectlyNormal {X : Set Cube} (hX : FinallyDense.HFD X)
    (hp : ∀ x : X, IsGδ ({x} : Set X)) : PerfectlyNormalSpace X := by
  have := hX.completelyNormal
  refine { closed_gdelta := fun A hA ↦ ?_ }
  obtain ⟨S, hSA, hc, hd⟩ := hX.exists_countable_dense (A := Subtype.val '' A)
    (image_subset_iff.mpr fun x _ ↦ x.property)
  have hSX : S ⊆ X := fun y hy ↦ by
    obtain ⟨x, -, rfl⟩ := hSA hy
    exact x.property
  obtain ⟨β, -, hβ⟩ := hX.exists_good (fun _ : Unit ↦ S) (fun _ ↦ hSX) ⊥
  convert isGδ_of_good hp (hβ ()) using 1
  ext x
  refine ⟨fun hx ↦ hd ⟨x, hx, rfl⟩, fun hx ↦ hA.closure_subset ?_⟩
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  exact closure_mono hSA hx

/-- A hereditarily finally dense perfectly normal set is not Lindelöf if for every `γ` it has
infinitely many members which vanish between a fixed ordinal and `γ`. -/
theorem not_lindelof {X : Set Cube} (hX : FinallyDense.HFD X) [PerfectlyNormalSpace X]
    (β : OmegaOne)
    (h : ∀ γ, {x | x ∈ X ∧ ∀ ν, β ≤ ν → ν < γ → x ν = 0}.Infinite) : ¬ LindelofSpace X := by
  intro hL
  have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace (X := X)
  let K : Set Cube := {x | x ∈ X ∧ ∀ ν, β ≤ ν → x ν = 0}
  have hK : K.Finite := by
    by_contra hK
    obtain ⟨δ, hδ⟩ := hX K (fun x hx ↦ hx.1) hK
    obtain ⟨y, hy, hy1⟩ := (hδ {max β δ} (by simp) fun _ ↦ 1).nonempty
    have h1 := hy1 (max β δ) (by simp)
    rw [hy.2 _ (le_max_left _ _)] at h1
    exact zero_ne_one h1
  have hc : (⋃ ν : Ici β, {x : X | x.val ν.val ≠ 0}) = ((↑) ⁻¹' K : Set X)ᶜ := by
    ext x
    simp [K]
  obtain ⟨T, hT, hTc⟩ := (HereditarilyLindelofSpace.isLindelof ((↑) ⁻¹' K : Set X)ᶜ
    ).elim_countable_subcover (fun ν : Ici β ↦ {x : X | x.val ν.val ≠ 0})
    (fun ν ↦ isOpen_ne_fun ((continuous_apply ν.val).comp continuous_subtypeVal) continuous_const)
    hc.ge
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hT.image Subtype.val)
  obtain ⟨δ, hδ⟩ := exists_gt γ
  obtain ⟨x, ⟨hxX, hx⟩, hxK⟩ := ((h δ).sdiff hK).nonempty
  have h1 := hTc (show (⟨x, hxX⟩ : X) ∈ ((↑) ⁻¹' K : Set X)ᶜ from hxK)
  simp only [mem_iUnion] at h1
  obtain ⟨ν, hν, h2⟩ := h1
  exact h2 (hx ν.val ν.property ((hγ ⟨ν, hν, rfl⟩).trans_lt hδ))

/-- Under the Continuum Hypothesis there are `ℵ₁` linearly independent sequences. -/
private theorem exists_independent (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ u : OmegaOne → ℕ → ZMod 2, LinearIndependent (ZMod 2) u := by
  let b := Module.Basis.ofVectorSpace (ZMod 2) (ℕ → ZMod 2)
  have h1 : #OmegaOne ≤ #(Module.Basis.ofVectorSpaceIndex (ZMod 2) (ℕ → ZMod 2)) := by
    rw [b.mk_eq_rank'', rank_fun_infinite, mk_omegaOne, ← hCH]
    simp
  obtain ⟨f⟩ := h1
  exact ⟨fun ξ ↦ b (f ξ), b.linearIndependent.comp f f.injective⟩

/-- The generic subgroup under the Continuum Hypothesis. -/
theorem exists_subgroup (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ G : AddSubgroup Cube, FinallyDense.HFD (G : Set Cube) ∧ (∀ x : G, IsGδ ({x} : Set G)) ∧
      ∃ β : OmegaOne, ∀ γ, {x | x ∈ (G : Set Cube) ∧ ∀ ν, β ≤ ν → ν < γ → x ν = 0}.Infinite := by
  classical
  obtain ⟨u, hu⟩ := exists_independent hCH
  have hinf : Infinite OmegaOne := by
    rw [Cardinal.infinite_iff, mk_omegaOne]
    exact aleph0_le_aleph 1
  let e : ℕ ↪ OmegaOne := Infinite.natEmbedding OmegaOne
  obtain ⟨β₀, hβ₀⟩ := OmegaOne.bddAbove_of_countable (countable_range e)
  obtain ⟨β, hβ⟩ := exists_gt β₀
  have heβ (n : ℕ) : e n < β := (hβ₀ ⟨n, rfl⟩).trans_lt hβ
  have hample : Ample (univ : Set (Unit → ZMod 2)) := by
    refine ⟨univ_nonempty, ?_⟩
    simp only [mem_univ, true_and]
    decide
  obtain ⟨x, hx, -, hH⟩ := exists_generic hCH hample.splits
    fun ξ ν _ ↦ if h : ∃ n, e n = ν then u ξ h.choose else 0
  have hxe (ξ : OmegaOne) (hξ : β ≤ ξ) (n : ℕ) (j : Unit) : x ξ (e n) j = u ξ n := by
    rw [hx ξ _ ((heβ n).le.trans hξ)]
    have h : ∃ m, e m = e n := ⟨n, rfl⟩
    rw [dite_eq_left h, e.injective h.choose_spec]
  have hx0 (ξ ν : OmegaOne) (hν : β ≤ ν) (h : ν ≤ ξ) (j : Unit) : x ξ ν j = 0 := by
    rw [hx ξ ν h, dite_eq_right]
    rintro ⟨n, rfl⟩
    exact absurd (heβ n) hν.not_gt
  let D : AddSubgroup (Word Unit) :=
    { carrier := {c | ∀ ξ < β, c ξ = 0}
      zero_mem' := fun _ _ ↦ rfl
      add_mem' := fun {c d} hc hd ξ hξ ↦ by
        rw [Finsupp.add_apply, hc ξ hξ, hd ξ hξ, add_zero]
      neg_mem' := fun {c} hc ξ hξ ↦ by rw [Finsupp.neg_apply, hc ξ hξ, neg_zero] }
  have hinj (c : Word Unit) (hc : c ∈ D) (h : ∀ n, total x c (e n) = 0) : c = 0 := by
    have h1 : ∑ ξ ∈ c.support, c ξ () • u ξ = 0 := by
      ext n
      rw [Finset.sum_apply]
      refine Eq.trans ?_ (h n)
      refine Finset.sum_congr rfl fun ξ hξ ↦ ?_
      have h2 : β ≤ ξ := by
        by_contra h2
        exact Finsupp.mem_support_iff.mp hξ (hc ξ (not_le.mp h2))
      simp [hxe ξ h2]
    ext ξ j
    by_cases h2 : ξ ∈ c.support
    · exact linearIndependent_iff'.mp hu c.support (fun ξ ↦ c ξ ()) h1 ξ h2
    · rw [Finsupp.notMem_support_iff.mp h2]
      rfl
  have hinj' (c d : Word Unit) (hc : c ∈ D) (hd : d ∈ D)
      (h : ∀ n, total x c (e n) = total x d (e n)) : c = d := by
    refine sub_eq_zero.mp (hinj _ (D.sub_mem hc hd) fun n ↦ ?_)
    have := congrFun (map_sub (totalHom x) c d) (e n)
    exact this.trans (sub_eq_zero.mpr (h n))
  refine ⟨D.map (totalHom x), ?_, ?_, β, fun γ ↦ ?_⟩
  · refine (hfd_range fun w hw ↦ hH 1 w ⟨rfl, hw⟩).mono ?_
    rintro _ ⟨c, -, rfl⟩
    exact ⟨c, rfl⟩
  · intro z
    have h1 : ({z} : Set (D.map (totalHom x))) =
        ⋂ n : ℕ, {y | y.val (e n) = z.val (e n)} := by
      ext y
      simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
      refine ⟨fun h n ↦ by rw [h], fun h ↦ ?_⟩
      obtain ⟨_, c, hc, rfl⟩ := y
      obtain ⟨_, d, hd, rfl⟩ := z
      have := hinj' c d hc hd h
      subst this
      rfl
    rw [h1]
    exact .iInter_of_isOpen fun n ↦ (isOpen_discrete {z.val (e n)}).preimage
      (f := fun y : D.map (totalHom x) ↦ y.val (e n))
      ((continuous_apply (e n)).comp continuous_subtypeVal)
  · let g (ξ : Ici (max β γ)) : Cube := total x (Finsupp.single ξ.val (Pi.single () 1))
    have hD (ξ : Ici (max β γ)) : Finsupp.single ξ.val (Pi.single () 1) ∈ D := fun η hη ↦
      Finsupp.single_eq_of_ne (hη.trans_le ((le_max_left _ _).trans ξ.property)).ne
    have hg : Function.Injective g := fun ξ η h ↦ by
      have h1 := hinj' _ _ (hD ξ) (hD η) fun n ↦ congrFun h (e n)
      refine Subtype.ext ((Finsupp.single_left_inj
        (b := (Pi.single () 1 : Unit → ZMod 2)) ?_).mp h1)
      exact fun h ↦ one_ne_zero (α := ZMod 2) (by simpa using congrFun h ())
    have : Infinite (Ici (max β γ)) := by
      by_contra hfin
      rw [not_infinite_iff_finite] at hfin
      obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (toFinite (Ici (max β γ))).countable
      obtain ⟨ε, hε⟩ := exists_gt (max δ (max β γ))
      exact ((hδ (show ε ∈ Ici (max β γ) from (le_max_right _ _).trans hε.le)).trans_lt
        ((le_max_left _ _).trans_lt hε)).false
    refine (infinite_range_of_injective hg).mono ?_
    rintro _ ⟨ξ, rfl⟩
    refine ⟨⟨_, hD ξ, rfl⟩, fun ν hν hγ ↦ ?_⟩
    change total x _ ν = 0
    rw [total_single]
    exact hx0 _ _ hν (hγ.le.trans ((le_max_right _ _).trans ξ.property)) ()

/-- Under the Continuum Hypothesis there is a perfectly normal separable group which is not
Lindelöf. -/
theorem exists_group (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (G : Type) (_ : TopologicalSpace G), AdmitsTopologicalGroupStructure G ∧
      PerfectlyNormalSpace G ∧ SeparableSpace G ∧ ¬ LindelofSpace G := by
  obtain ⟨G, hG, hp, β, hβ⟩ := exists_subgroup hCH
  have h1 := perfectlyNormal hG hp
  have h2 := hG.hereditarilySeparable
  exact ⟨G, inferInstance, PolishSpaces.admitsTopologicalGroupStructure_of_addGroup, h1,
    CompactHausdorff.hereditarilySeparable_separable, not_lindelof hG β hβ⟩

/-- Under the Continuum Hypothesis there is a perfectly normal topological group which is not
metacompact. -/
public theorem op8994 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier8994 := by
  obtain ⟨G, _, hg, hp, hs, hn⟩ := exists_group hCH
  exact ⟨G, inferInstance, hg, hp, fun h ↦ hn lindelofSpace_of_separableSpace_of_metacompactSpace⟩

/-- Under the Continuum Hypothesis there is a perfectly normal topological group which is not fully
T₄. -/
public theorem op8595 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier8595 := by
  obtain ⟨G, _, hg, hp, hs, hn⟩ := exists_group hCH
  exact ⟨G, inferInstance, hg, hp, fun h ↦ hn lindelofSpace_of_separableSpace_of_fullyT4Space⟩

/-- Under the Continuum Hypothesis there is a completely normal topological group which is not fully
T₄. -/
public theorem op8410 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier8410 := by
  obtain ⟨G, _, hg, hp, hs, hn⟩ := exists_group hCH
  exact ⟨G, inferInstance, hg, inferInstance,
    fun h ↦ hn lindelofSpace_of_separableSpace_of_fullyT4Space⟩

/-- Under the Continuum Hypothesis there is a completely normal topological group which is not
metacompact. -/
public theorem op9143 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier9143 := by
  obtain ⟨G, _, hg, hp, hs, hn⟩ := exists_group hCH
  exact ⟨G, inferInstance, hg, inferInstance,
    fun h ↦ hn lindelofSpace_of_separableSpace_of_metacompactSpace⟩

/-- Under the Continuum Hypothesis there is a completely normal topological group which is not
hereditarily paracompact. -/
public theorem op8992 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier8992 := by
  obtain ⟨G, _, hg, hp, hs, hn⟩ := exists_group hCH
  refine ⟨G, inferInstance, hg, inferInstance, fun h ↦ hn ?_⟩
  have h1 : ParacompactSpace (univ : Set G) := h.out univ
  have : ParacompactSpace G := (Homeomorph.Set.univ G).paracompactSpace_iff.mp h1
  exact lindelofSpace_of_separableSpace_of_metacompactSpace

end TopologyByExample.OpenProblems.Resolved.PerfectGroup
