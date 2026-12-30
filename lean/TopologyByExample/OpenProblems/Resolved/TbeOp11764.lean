/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ProfileSplittingSubtree
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
import TopologyByExample.Theorems.Separation

/-!
# A perfectly normal compactum in the `ω₁`-cube whose splitting tree has an Aronszajn subtree

TBE-OP-11764 asks whether it is consistent that the splitting tree of every nonmetrizable perfectly
normal compactum in `[0,1]^{ω₁}` has no downward closed Aronszajn subtree. A binary Souslin tree
refutes the universal statement.

Let `X` be a compact dense linear order which is perfectly normal and not separable, such as a
compact interval of a Souslin line. Countably many real functions on `X` are all constant on some
nonempty open set: the endpoints of the order components of the preimages of basic open sets form a
countable set, which is not dense. So one can choose maps `c β : X → [0,1]` and nonempty open sets
`U β`, `β < ω₁`, such that each `c γ` with `γ < β` is constant on `U β` and `c β` is not. The image
`K` of `X` in the cube is compact and perfectly normal. The restrictions to `α` of the constant
values on the sets `U β`, `β > α`, form a subtree of the splitting tree. Its levels are countable
by the countable chain condition, and every level is inhabited. An uncountable chain would give a
point of `K` through all of its members, and that point is determined among the points of `K` by
countably many coordinates, contradicting splitting at later levels.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp11764

open Set Topology TopologicalSpace
open TopologyByExample TopologyByExample.SuslinProductCone TopologyByExample.SuslinLine
open TopologyByExample.OpenProblems.Opit2Ch01To17

section Order

variable {X : Type} [LinearOrder X] [TopologicalSpace X] [OrderTopology X] [DenselyOrdered X]
    [CompactSpace X] [PerfectlyNormalSpace X]

omit [DenselyOrdered X] [CompactSpace X] [PerfectlyNormalSpace X] in
/-- The order components of an open set form a countable family. -/
private theorem countable_components [HereditarilyLindelofSpace X] {O : Set X} (hO : IsOpen O) :
    (ordConnectedComponent O '' O).Countable := by
  apply countableChainCondition_of_hereditarilyLindelofSpace
  · rintro _ ⟨z, hz, rfl⟩
    refine ⟨isOpen_iff_mem_nhds.mpr fun w hw ↦ ?_, z, self_mem_ordConnectedComponent.mpr hz⟩
    rw [ordConnectedComponent_eq (mem_ordConnectedComponent.mp hw)]
    exact ordConnectedComponent_mem_nhds.mpr
      (hO.mem_nhds (ordConnectedComponent_subset hw))
  · rintro _ ⟨a, _, rfl⟩ _ ⟨b, _, rfl⟩ hne
    refine disjoint_left.mpr fun w ha hb ↦ hne ?_
    exact (ordConnectedComponent_eq (mem_ordConnectedComponent.mp ha)).trans
      (ordConnectedComponent_eq (mem_ordConnectedComponent.mp hb)).symm

/-- Countably many maps to `[0,1]` are all constant on a nonempty open set on which some further
map is not constant. -/
private theorem exists_step [HereditarilyLindelofSpace X] (hX : ¬ SeparableSpace X) {ι : Type}
    [Countable ι] (g : ι → C(X, Icc (0 : ℝ) 1)) :
    ∃ q : C(X, Icc (0 : ℝ) 1) × Set X, IsOpen q.2 ∧ q.2.Nonempty ∧
      (∀ j, ∀ y ∈ q.2, ∀ z ∈ q.2, g j y = g j z) ∧ ∃ a ∈ q.2, ∃ b ∈ q.2, q.1 a ≠ q.1 b := by
  obtain ⟨B, hb, _, hB⟩ := exists_countable_basis (Icc (0 : ℝ) 1)
  have := hb.to_subtype
  let O : ι → B → Set X := fun j V ↦ g j ⁻¹' V.val
  have hO (j : ι) (V : B) : IsOpen (O j V) := (hB.isOpen V.property).preimage (g j).continuous
  let D : Set X := ⋃ j, ⋃ V : B, ⋃ C ∈ ordConnectedComponent (O j V) '' O j V,
    {a | IsLUB C a} ∪ {a | IsGLB C a}
  have hD : D.Countable := by
    refine countable_iUnion fun j ↦ countable_iUnion fun V ↦
      (countable_components (hO j V)).biUnion fun C _ ↦ ?_
    have h1 : {a | IsLUB C a}.Subsingleton := fun a ha b hb ↦ IsLUB.unique ha hb
    have h2 : {a | IsGLB C a}.Subsingleton := fun a ha b hb ↦ IsGLB.unique ha hb
    exact h1.countable.union h2.countable
  have const (j : ι) (y z : X) (h : uIcc y z ⊆ (closure D)ᶜ) : g j y = g j z := by
    by_contra hne
    obtain ⟨V, hV, hy, hz⟩ := hB.exists_subset_of_mem_open (a := g j y) (u := {g j z}ᶜ) hne
      isOpen_compl_singleton
    let W : B := ⟨V, hV⟩
    have hyO : y ∈ O j W := hy
    have hzO : z ∉ O j W := fun hm ↦ hz hm rfl
    let C := ordConnectedComponent (O j W) y
    have hyC : y ∈ C := self_mem_ordConnectedComponent.mpr hyO
    have hzC (w : X) (hw : w ∈ C) : z ∉ uIcc y w := fun hm ↦
      hzO (mem_ordConnectedComponent.mp hw hm)
    have hmemD (a : X) (ha : IsLUB C a ∨ IsGLB C a) : a ∈ D :=
      mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨W, mem_iUnion₂.mpr ⟨C, mem_image_of_mem _ hyO, ha⟩⟩⟩
    have hcl : IsCompact (closure C) := isClosed_closure.isCompact
    have hcn : (closure C).Nonempty := ⟨y, subset_closure hyC⟩
    have bad (a : X) (ha : IsLUB C a ∨ IsGLB C a) (hm : a ∈ uIcc y z) : False :=
      h hm (subset_closure (hmemD a ha))
    rcases le_total y z with hle | hle
    · obtain ⟨a, _, ha⟩ := hcl.exists_isLUB hcn
      replace ha := (isLUB_iff_of_subset_of_subset_closure subset_closure Subset.rfl).mpr ha
      have hub : z ∈ upperBounds C := by
        intro w hw
        by_contra hlt
        exact hzC w hw (mem_uIcc_of_le hle (le_of_not_ge hlt))
      exact bad a (Or.inl ha) (mem_uIcc_of_le (ha.1 hyC) (ha.2 hub))
    · obtain ⟨a, _, ha⟩ := hcl.exists_isGLB hcn
      replace ha := (isGLB_iff_of_subset_of_subset_closure subset_closure Subset.rfl).mpr ha
      have hlb : z ∈ lowerBounds C := by
        intro w hw
        by_contra hlt
        exact hzC w hw (mem_uIcc_of_ge (le_of_not_ge hlt) hle)
      exact bad a (Or.inr ha) (mem_uIcc_of_ge (ha.2 hlb) (ha.1 hyC))
  have hne : ∃ w, w ∉ closure D := by
    by_contra h
    push Not at h
    exact hX ⟨⟨D, hD, h⟩⟩
  obtain ⟨w, hw⟩ := hne
  let U := ordConnectedComponent (closure D)ᶜ w
  have hwU : w ∈ U := self_mem_ordConnectedComponent.mpr hw
  have hU : IsOpen U := by
    refine isOpen_iff_mem_nhds.mpr fun v hv ↦ ?_
    change ordConnectedComponent (closure D)ᶜ w ∈ 𝓝 v
    rw [ordConnectedComponent_eq (mem_ordConnectedComponent.mp hv)]
    exact ordConnectedComponent_mem_nhds.mpr
      (isClosed_closure.isOpen_compl.mem_nhds (ordConnectedComponent_subset hv))
  have : Nontrivial X := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    exact hX inferInstance
  have htwo : ∃ v ∈ U, v ≠ w := by
    obtain ⟨b, hb⟩ := exists_ne w
    have hn : U ∈ 𝓝 w := hU.mem_nhds hwU
    rcases lt_or_gt_of_ne hb with h | h
    · obtain ⟨l, hl, hsub⟩ := exists_Ioc_subset_of_mem_nhds hn ⟨b, h⟩
      obtain ⟨v, h1, h2⟩ := exists_between hl
      exact ⟨v, hsub ⟨h1, h2.le⟩, h2.ne⟩
    · obtain ⟨u, hu, hsub⟩ := exists_Ico_subset_of_mem_nhds hn ⟨b, h⟩
      obtain ⟨v, h1, h2⟩ := exists_between hu
      exact ⟨v, hsub ⟨h1.le, h2⟩, h1.ne'⟩
  obtain ⟨v, hvU, hvw⟩ := htwo
  obtain ⟨f, h0, h1, hf⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := v))
    (isClosed_singleton (x := w)) (disjoint_singleton.mpr hvw)
  refine ⟨(⟨fun x ↦ ⟨f x, hf x⟩, f.continuous.subtype_mk _⟩, U), hU, ⟨w, hwU⟩,
    fun j y hy z hz ↦ ?_, v, hvU, w, hwU, fun e ↦ ?_⟩
  · exact const j y z (mem_ordConnectedComponent.mp
      (mem_ordConnectedComponent_trans (mem_ordConnectedComponent_comm.mp hy) hz))
  · have e' : f v = f w := congrArg Subtype.val e
    rw [h0 (mem_singleton v), h1 (mem_singleton w)] at e'
    exact zero_ne_one e'

/-- The transfinite sequence of coordinates and open sets. -/
private theorem exists_coords [HereditarilyLindelofSpace X] (hX : ¬ SeparableSpace X) :
    ∃ (c : TopologyByExample.OmegaOne → C(X, Icc (0 : ℝ) 1))
      (U : TopologyByExample.OmegaOne → Set X), (∀ i, IsOpen (U i)) ∧ (∀ i, (U i).Nonempty) ∧
      (∀ i j, j < i → ∀ y ∈ U i, ∀ z ∈ U i, c j y = c j z) ∧
      ∀ i, ∃ a ∈ U i, ∃ b ∈ U i, c i a ≠ c i b := by
  have hex (i : TopologyByExample.OmegaOne) (g : Iio i → C(X, Icc (0 : ℝ) 1)) :
      ∃ q : C(X, Icc (0 : ℝ) 1) × Set X, IsOpen q.2 ∧ q.2.Nonempty ∧
        (∀ j, ∀ y ∈ q.2, ∀ z ∈ q.2, g j y = g j z) ∧ ∃ a ∈ q.2, ∃ b ∈ q.2, q.1 a ≠ q.1 b := by
    have := (TopologyByExample.OmegaOne.countable_Iio i).to_subtype
    exact exists_step hX g
  let F : TopologyByExample.OmegaOne → C(X, Icc (0 : ℝ) 1) × Set X :=
    wellFounded_lt.fix fun i g ↦ (hex i fun j ↦ (g j.val j.property).1).choose
  have hF (i : TopologyByExample.OmegaOne) : F i = (hex i fun j ↦ (F j.val).1).choose :=
    wellFounded_lt.fix_eq _ i
  have spec (i : TopologyByExample.OmegaOne) :
      IsOpen (F i).2 ∧ (F i).2.Nonempty ∧
        (∀ j : Iio i, ∀ y ∈ (F i).2, ∀ z ∈ (F i).2, (F j.val).1 y = (F j.val).1 z) ∧
        ∃ a ∈ (F i).2, ∃ b ∈ (F i).2, (F i).1 a ≠ (F i).1 b := by
    have h := (hex i fun j ↦ (F j.val).1).choose_spec
    rwa [← hF i] at h
  exact ⟨fun i ↦ (F i).1, fun i ↦ (F i).2, fun i ↦ (spec i).1, fun i ↦ (spec i).2.1,
    fun i j hj ↦ (spec i).2.2.1 ⟨j, hj⟩, fun i ↦ (spec i).2.2.2⟩

end Order

/-- A compact metrizable subset of a product has countably many coordinates which separate its
points. -/
private theorem exists_countable_separating {ι Z : Type} [TopologicalSpace Z] (K : Set (ι → Z))
    [CompactSpace K] [MetrizableSpace K] :
    ∃ J : Set ι, J.Countable ∧ ∀ y z : K, (∀ i ∈ J, y.val i = z.val i) → y = z := by
  let := TopologicalSpace.metrizableSpaceMetric K
  have box (n : ℕ) (y : K) : ∃ (I : Finset ι) (u : ι → Set Z),
      (∀ i ∈ I, IsOpen (u i) ∧ y.val i ∈ u i) ∧
      ∀ z : K, z.val ∈ (I : Set ι).pi u → dist z y < 1 / (n + 1 : ℝ) := by
    obtain ⟨W, hW, he⟩ := isOpen_induced_iff.mp
      (Metric.isOpen_ball (x := y) (ε := 1 / (n + 1 : ℝ)))
    have hy : y.val ∈ W := by
      have : y ∈ Subtype.val ⁻¹' W := by
        rw [he]
        exact Metric.mem_ball_self (by positivity)
      exact this
    obtain ⟨I, u, hu, hs⟩ := isOpen_pi_iff.mp hW y.val hy
    refine ⟨I, u, hu, fun z hz ↦ ?_⟩
    have : z ∈ Subtype.val ⁻¹' W := hs hz
    rwa [he] at this
  choose I u hu hd using box
  have cover (n : ℕ) : ∃ t : Finset K, ∀ z : K, ∃ y ∈ t, z.val ∈ (I n y : Set ι).pi (u n y) := by
    obtain ⟨t, ht⟩ := CompactSpace.elim_nhds_subcover
      (fun y : K ↦ Subtype.val ⁻¹' (I n y : Set ι).pi (u n y)) fun y ↦
        ((isOpen_set_pi (I n y).finite_toSet fun i hi ↦ (hu n y i hi).1).preimage
          continuous_subtypeVal).mem_nhds fun i hi ↦ (hu n y i hi).2
    refine ⟨t, fun z ↦ ?_⟩
    have : z ∈ ⋃ y ∈ t, Subtype.val ⁻¹' (I n y : Set ι).pi (u n y) := by
      rw [ht]
      trivial
    simpa only [mem_iUnion, exists_prop, mem_preimage] using this
  choose t ht using cover
  refine ⟨⋃ n, ⋃ y ∈ t n, (I n y : Set ι), ?_, fun y z h ↦ ?_⟩
  · exact countable_iUnion fun n ↦
      (t n).countable_toSet.biUnion fun y _ ↦ (I n y).countable_toSet
  refine eq_of_forall_dist_le fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨w, hw, hyw⟩ := ht n y
  have hzw : z.val ∈ (I n w : Set ι).pi (u n w) := fun i hi ↦ by
    rw [← h i (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨w, hw, hi⟩⟩)]
    exact hyw i hi
  have h1 := hd n w y hyw
  have h2 := hd n w z hzw
  have h3 := dist_triangle_right y z w
  linarith

/-- A Gδ point of a subset of a product is determined, within that subset, by countably many
coordinates. -/
private theorem exists_countable_determining {ι Z : Type} [TopologicalSpace Z] (K : Set (ι → Z))
    (y : K) (hy : IsGδ ({y} : Set K)) :
    ∃ J : Set ι, J.Countable ∧ ∀ z : K, (∀ i ∈ J, z.val i = y.val i) → z = y := by
  obtain ⟨G, hG, he⟩ := isGδ_iff_eq_iInter_nat.mp hy
  have box (n : ℕ) : ∃ I : Finset ι, ∀ z : K, (∀ i ∈ I, z.val i = y.val i) → z ∈ G n := by
    obtain ⟨W, hW, hWe⟩ := isOpen_induced_iff.mp (hG n)
    have hyG : y ∈ G n := by
      have : y ∈ ⋂ n, G n := he ▸ mem_singleton y
      exact mem_iInter.mp this n
    rw [← hWe] at hyG
    obtain ⟨I, u, hu, hs⟩ := isOpen_pi_iff.mp hW y.val hyG
    refine ⟨I, fun z hz ↦ ?_⟩
    rw [← hWe]
    exact hs fun i hi ↦ by
      rw [hz i hi]
      exact (hu i hi).2
  choose I hI using box
  refine ⟨⋃ n, (I n : Set ι), countable_iUnion fun n ↦ (I n).countable_toSet, fun z hz ↦ ?_⟩
  have : z ∈ ⋂ n, G n :=
    mem_iInter.mpr fun n ↦ hI n z fun i hi ↦ hz i (mem_iUnion.mpr ⟨n, hi⟩)
  rwa [← he] at this

/-- If there is a binary Souslin tree, then some nonmetrizable perfectly normal compactum in the
`ω₁`-cube has a downward closed Aronszajn subtree in its splitting tree. -/
theorem disproved (h : ExistsBinarySouslinTree) :
    ¬ GruenhageMoorePerfectCompactumNoAronszajnSubtree := by
  intro H
  have : HereditarilyLindelofSpace (Interval h) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  obtain ⟨c, U, hUo, hUn, hconst, hsplit⟩ := exists_coords (interval_not_separable h)
  let Φ : Interval h → TopologyByExample.OmegaOne → Icc (0 : ℝ) 1 := fun x i ↦ c i x
  have hΦ : Continuous Φ := continuous_pi fun i ↦ (c i).continuous
  let K := range Φ
  have hK : IsCompact K := isCompact_range hΦ
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : HereditarilyLindelofSpace K := by
    refine .of_forall_isOpen fun V hV ↦ ?_
    let π : Interval h → K := rangeFactorization Φ
    have hπ : Continuous π := hΦ.subtype_mk _
    have hL : IsLindelof (π ⁻¹' V) := HereditarilyLindelofSpace.isLindelof _
    have := hL.image hπ
    rwa [image_preimage_eq V rangeFactorization_surjective] at this
  have hP : PerfectlyNormalSpace K :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have hM : ¬ MetrizableSpace K := by
    intro hm
    obtain ⟨J, hJ, hsep⟩ := exists_countable_separating K
    obtain ⟨δ, hδ⟩ := TopologyByExample.OmegaOne.bddAbove_of_countable hJ
    obtain ⟨β, hβ⟩ := exists_gt δ
    obtain ⟨a, ha, b, hb, hne⟩ := hsplit β
    have e : (⟨Φ a, a, rfl⟩ : K) = ⟨Φ b, b, rfl⟩ :=
      hsep _ _ fun i hi ↦ hconst β i ((hδ hi).trans_lt hβ) a ha b hb
    exact hne (congrFun (congrArg Subtype.val e) β)
  apply H K hK hP hM
  let Node := Σ α : TopologyByExample.OmegaOne, Iio α → Icc (0 : ℝ) 1
  let S : Set Node :=
    {p | ∃ β, p.1 < β ∧ ∃ x ∈ U β, ∀ γ : Iio p.1, c γ.val x = p.2 γ}
  have hlevel (α : TopologyByExample.OmegaOne) : {p ∈ S | p.1 = α}.Countable := by
    have key (p : {p ∈ S | p.1 = α}) :
        ∃ β, p.val.1 < β ∧ ∃ x ∈ U β, ∀ γ : Iio p.val.1, c γ.val x = p.val.2 γ := p.property.1
    choose β hβ x hx hxp using key
    have inj (p q : {p ∈ S | p.1 = α}) (z : Interval h) (hzp : z ∈ U (β p))
        (hzq : z ∈ U (β q)) : p = q := by
      apply Subtype.ext
      have hp := p.property.2
      have hq := q.property.2
      have hpz (γ : Iio p.val.1) : p.val.2 γ = c γ.val z :=
        (hxp p γ).symm.trans (hconst _ _ (lt_trans γ.property (hβ p)) _ (hx p) z hzp)
      have hqz (γ : Iio q.val.1) : q.val.2 γ = c γ.val z :=
        (hxp q γ).symm.trans (hconst _ _ (lt_trans γ.property (hβ q)) _ (hx q) z hzq)
      obtain ⟨⟨a, f⟩, _⟩ := p
      obtain ⟨⟨b, g⟩, _⟩ := q
      dsimp only at hp hq hpz hqz ⊢
      subst a b
      congr 1
      funext γ
      rw [hpz, hqz]
    have hfam : (range fun p ↦ U (β p)).Countable := by
      apply countableChainCondition_of_hereditarilyLindelofSpace
      · rintro _ ⟨p, rfl⟩
        exact ⟨hUo _, hUn _⟩
      · rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ hne
        refine disjoint_left.mpr fun z hzp hzq ↦ hne ?_
        rw [inj p q z hzp hzq]
    have := hfam.to_subtype
    have hinj : Function.Injective (rangeFactorization fun p ↦ U (β p)) := by
      intro p q e
      have e' : U (β p) = U (β q) := congrArg Subtype.val e
      obtain ⟨z, hz⟩ := hUn (β p)
      exact inj p q z hz (e' ▸ hz)
    exact countable_coe_iff.mp hinj.countable
  refine ⟨S, ?_, ?_, ?_, hlevel, ?_⟩
  · rintro p ⟨β, hβ, x, hx, hxp⟩
    obtain ⟨a, ha, b, hb, hne⟩ := hsplit β
    refine ⟨Φ a, ⟨a, rfl⟩, Φ b, ⟨b, rfl⟩, fun γ ↦ ?_,
      hconst β p.1 hβ a ha b hb, β, hβ, hne⟩
    have hγ : γ.val < β := lt_trans γ.property hβ
    exact ⟨(hconst β _ hγ a ha x hx).trans (hxp γ), (hconst β _ hγ b hb x hx).trans (hxp γ)⟩
  · intro hS
    refine not_countable_univ ((hS.image Sigma.fst).mono fun α _ ↦ ?_)
    obtain ⟨β, hβ⟩ := exists_gt α
    obtain ⟨x, hx⟩ := hUn β
    exact ⟨⟨α, fun γ ↦ c γ.val x⟩, ⟨β, hβ, x, hx, fun _ ↦ rfl⟩, rfl⟩
  · rintro p ⟨β, hβ, x, hx, hxp⟩ α hα
    exact ⟨β, lt_trans hα hβ, x, hx, fun γ ↦ hxp ⟨γ.val, lt_trans γ.property hα⟩⟩
  · intro C hCS hC
    by_contra hcount
    have unbounded (δ : TopologyByExample.OmegaOne) : ∃ p ∈ C, δ < p.1 := by
      by_contra! hb
      refine hcount (((TopologyByExample.OmegaOne.countable_Iic δ).biUnion
        fun α _ ↦ hlevel α).mono fun p hp ↦ ?_)
      exact mem_iUnion₂.mpr ⟨p.1, hb p hp, hCS hp, rfl⟩
    let F : C → Set (Interval h) := fun p ↦ {x | ∀ γ : Iio p.val.1, c γ.val x = p.val.2 γ}
    have hFc (p : C) : IsClosed (F p) := by
      simp only [F, ofPred_forall]
      exact isClosed_iInter fun γ ↦ isClosed_eq (c γ.val).continuous continuous_const
    have hFn (p : C) : (F p).Nonempty := by
      obtain ⟨β, _, x, _, hxp⟩ := hCS p.property
      exact ⟨x, hxp⟩
    have mono (p q : C) (hpq : p.val.1 ≤ q.val.1) : F q ⊆ F p := fun x hx γ ↦
      (hx ⟨γ.val, lt_of_lt_of_le γ.property hpq⟩).trans
        (hC _ p.property _ q.property hpq γ).symm
    have hdir : Directed (· ⊇ ·) F := fun p q ↦ by
      rcases le_total p.val.1 q.val.1 with hpq | hpq
      · exact ⟨q, mono p q hpq, subset_rfl⟩
      · exact ⟨p, subset_rfl, mono q p hpq⟩
    have : Nonempty C := by
      obtain ⟨p, hp, _⟩ := unbounded (Classical.choice inferInstance)
      exact ⟨⟨p, hp⟩⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F hdir
      hFn (fun p ↦ (hFc p).isCompact) hFc
    let y : K := ⟨Φ x, x, rfl⟩
    obtain ⟨J, hJ, hdet⟩ := exists_countable_determining K y isClosed_singleton.isGδ
    obtain ⟨δ, hδ⟩ := TopologyByExample.OmegaOne.bddAbove_of_countable hJ
    obtain ⟨p, hp, hδp⟩ := unbounded δ
    obtain ⟨β, hβ, x', hx', hxp⟩ := hCS hp
    have eq (a : Interval h) (ha : a ∈ U β) : (⟨Φ a, a, rfl⟩ : K) = y := by
      refine hdet _ fun i hi ↦ ?_
      have hip : i < p.1 := (hδ hi).trans_lt hδp
      exact (hconst β i (hip.trans hβ) a ha x' hx').trans
        ((hxp ⟨i, hip⟩).trans (mem_iInter.mp hx ⟨p, hp⟩ ⟨i, hip⟩).symm)
    obtain ⟨a, ha, b, hb, hne⟩ := hsplit β
    exact hne (congrFun (congrArg Subtype.val ((eq a ha).trans (eq b hb).symm)) β)

end TopologyByExample.OpenProblems.Resolved.TbeOp11764
