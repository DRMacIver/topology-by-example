/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.PontryaginDual
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.SparseTwin024
import Mathlib.Algebra.Category.Grp.Injective
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Algebra.GroupCompletion
import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
import TopologyByExample.Theorems.SparseTwin013

/-!
# Precompact abelian groups and their characters

We prove the theorem of Comfort and Ross on the topologies that are induced by groups of
characters. A precompact Hausdorff topology on an abelian group is the initial topology of its
continuous characters. Conversely, a group of characters that separates points induces a precompact
Hausdorff topology, and it contains all characters that are continuous for this topology.

Further, a subgroup that is not dense is in the kernel of a nontrivial continuous character, and
the number of continuous characters is at most the weight of an infinite group.

The source is W. W. Comfort and K. A. Ross, *Topologies induced by groups of characters*,
Fund. Math. 55 (1964).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal
open TopologyByExample.OpenProblems
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.Characters

/-- Characters extend along injective homomorphisms. -/
theorem exists_extension {A B : Type*} [CommGroup A] [CommGroup B] {i : A →* B}
    (hi : Injective i) (θ : A →* Circle) : ∃ χ : B →* Circle, ∀ a, χ (i a) = θ a := by
  have hs {n : ℤ} (hn : n ≠ 0) : Surjective fun z : Additive Circle ↦ n • z := fun z ↦ by
    refine ⟨Additive.ofMul (Circle.exp (Complex.arg (z.toMul : ℂ) / n)), ?_⟩
    refine Additive.toMul.injective ?_
    change Circle.exp (Complex.arg (z.toMul : ℂ) / n) ^ n = z.toMul
    rw [← Circle.exp_zsmul, zsmul_eq_mul, mul_div_cancel₀ _ (Int.cast_ne_zero.2 hn),
      Circle.exp_arg]
  let _ : DivisibleBy (Additive Circle) ℤ := divisibleByOfSMulRightSurj _ _ hs
  obtain ⟨g, hg⟩ := (Module.Baer.of_divisible (Additive Circle)).extension_property_addMonoidHom
    i.toAdditive hi θ.toAdditive
  exact ⟨AddMonoidHom.toMultiplicative g, fun a ↦ DFunLike.congr_fun hg (Additive.ofMul a)⟩

/-- A precompact abelian group is a dense subgroup of a compact group. -/
theorem exists_compact {G : Type} [CommGroup G] [TopologicalSpace G] [T2Space G]
    (h : IsPrecompactGroup G) :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (ι : G →* K), IsEmbedding ι ∧ DenseRange ι := by
  have := h.1
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsUniformGroup G := isUniformGroup_of_commGroup
  have htbG : TotallyBounded (univ : Set G) := by
    intro d hd
    rw [uniformity_eq_comap_nhds_one' G, Filter.mem_comap] at hd
    obtain ⟨U, hU, hUd⟩ := hd
    obtain ⟨V, hVU, hV, h1⟩ := mem_nhds_iff.1 hU
    obtain ⟨F, hF⟩ := h.2 V⁻¹ hV.inv (by simpa using h1)
    refine ⟨F, F.finite_toSet, fun x _ ↦ ?_⟩
    have hx : x ∈ ⋃ g ∈ F, (fun x ↦ g * x) '' V⁻¹ := hF ▸ mem_univ x
    obtain ⟨g, hg, v, hv, rfl⟩ := mem_iUnion₂.1 hx
    refine mem_iUnion₂.2 ⟨g, hg, hUd (hVU ?_)⟩
    change g * (g * v)⁻¹ ∈ V
    rw [mul_inv_rev, mul_inv_cancel_comm_assoc]
    exact hv
  have _ : IsUniformAddGroup (Additive G) :=
    ⟨(uniformContinuous_div : UniformContinuous fun p : G × G ↦ p.1 / p.2)⟩
  have _ : T0Space (Additive G) := inferInstanceAs (T0Space G)
  let C := UniformSpace.Completion (Additive G)
  have htb : TotallyBounded (univ : Set C) := by
    have h0 : TotallyBounded (univ : Set (Additive G)) := htbG
    have h1 := (h0.image (UniformSpace.Completion.uniformContinuous_coe (Additive G))).closure
    rwa [image_univ, (UniformSpace.Completion.denseRange_coe).closure_range] at h1
  have _ : CompactSpace C :=
    ⟨isCompact_iff_totallyBounded_isComplete.mpr ⟨htb, isComplete_univ⟩⟩
  have _ : T2Space (Multiplicative C) := inferInstanceAs (T2Space C)
  let ι : G →* Multiplicative C :=
    { toFun := fun g ↦ Multiplicative.ofAdd ((Additive.ofMul g : Additive G) : C)
      map_one' := congrArg Multiplicative.ofAdd (UniformSpace.Completion.coe_zero)
      map_mul' := fun a b ↦ congrArg Multiplicative.ofAdd
        (UniformSpace.Completion.coe_add (Additive.ofMul a) (Additive.ofMul b)) }
  exact ⟨Multiplicative C, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ι, (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).isEmbedding,
    UniformSpace.Completion.denseRange_coe⟩

/-- In a compact group the characters separate points and closed subgroups. -/
theorem exists_char_of_notMem {K : Type*} [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K]
    [CompactSpace K] {S : Subgroup K} (hS : IsClosed (S : Set K)) {x : K} (hx : x ∉ S) :
    ∃ χ : K →* Circle, Continuous χ ∧ (∀ s ∈ S, χ s = 1) ∧ χ x ≠ 1 := by
  have := hS
  have hq : (x : K ⧸ S) ≠ 1 := mt (QuotientGroup.eq_one_iff _).mp hx
  obtain ⟨ψ, hψ⟩ := Solutions.CompactAbelian.charsSeparate_of_compact _ _ hq
  refine ⟨(ψ : (K ⧸ S) →* Circle).comp (QuotientGroup.mk' S), ψ.continuous.comp continuous_quot_mk,
    fun s hs ↦ ?_, hψ⟩
  change ψ (s : K ⧸ S) = 1
  rw [(QuotientGroup.eq_one_iff s).2 hs, map_one]

variable {G : Type} [CommGroup G]

/-- A subgroup that is not dense is in the kernel of a nontrivial continuous character. -/
theorem exists_char_of_not_dense [TopologicalSpace G] [T2Space G] (h : IsPrecompactGroup G)
    {H : Subgroup G} (hH : ¬ Dense (H : Set G)) :
    ∃ χ : G →* Circle, Continuous χ ∧ (∀ s ∈ H, χ s = 1) ∧ χ ≠ 1 := by
  obtain ⟨K, _, _, _, _, _, ι, hι, hd⟩ := exists_compact h
  let S := (H.map ι).topologicalClosure
  obtain ⟨g, hg⟩ := not_forall.1 hH
  have hgS : ι g ∉ S := fun hgS ↦ hg (by
    rw [hι.isInducing.closure_eq_preimage_closure_image]
    exact hgS)
  obtain ⟨χ, hχ, hS, hne⟩ := exists_char_of_notMem (H.map ι).isClosed_topologicalClosure hgS
  exact ⟨χ.comp ι, hχ.comp hι.continuous,
    fun s hs ↦ hS _ (subset_closure ⟨s, hs, rfl⟩), fun he ↦ hne (DFunLike.congr_fun he g)⟩

/-- The initial topology of a group of characters. -/
@[reducible] noncomputable def topology (Γ : Subgroup (G →* Circle)) : TopologicalSpace G :=
  .induced (fun g (γ : Γ) ↦ γ.val g) Pi.topologicalSpace

theorem continuous_of_mem (Γ : Subgroup (G →* Circle)) {γ : G →* Circle} (hγ : γ ∈ Γ) :
    @Continuous G Circle (topology Γ) _ γ := by
  let _ := topology Γ
  have h1 : Continuous fun g (γ : Γ) ↦ γ.val g := continuous_induced_dom
  exact (continuous_apply (A := fun _ : Γ ↦ Circle) ⟨γ, hγ⟩).comp h1

/-- The continuous characters. -/
def chars (G : Type) [CommGroup G] [t : TopologicalSpace G] : Subgroup (G →* Circle) where
  carrier := {χ | Continuous χ}
  one_mem' := continuous_const
  mul_mem' hχ hψ := hχ.mul hψ
  inv_mem' hχ := hχ.inv

/-- A precompact topology is the initial topology of the continuous characters. -/
theorem topology_chars [t : TopologicalSpace G] [T2Space G] (h : IsPrecompactGroup G) :
    topology (chars G) = t := by
  obtain ⟨K, _, _, _, _, _, ι, hι, hd⟩ := exists_compact h
  refine le_antisymm ?_ (continuous_pi fun γ : chars G ↦ γ.property).le_induced
  let D := {χ : K →* Circle // Continuous χ}
  let e : K → D → Circle := fun x χ ↦ χ.val x
  have he : IsClosedEmbedding e := by
    refine (continuous_pi fun χ : D ↦ χ.property).isClosedEmbedding fun x y hxy ↦ ?_
    by_contra hne
    obtain ⟨χ, hχ⟩ := Solutions.CompactAbelian.charsSeparate_of_compact K _ (div_ne_one.2 hne)
    refine hχ ?_
    rw [map_div, div_eq_one]
    exact congrFun hxy ⟨χ, χ.continuous⟩
  have h1 := (he.isEmbedding.comp hι).eq_induced
  refine le_of_le_of_eq ?_ h1.symm
  refine continuous_iff_le_induced.1 (@continuous_pi G D (fun _ ↦ Circle) (_) _ _ fun χ ↦ ?_)
  exact continuous_of_mem (chars G) (γ := χ.val.comp ι) (χ.property.comp hι.continuous)

theorem isTopologicalGroup_topology (Γ : Subgroup (G →* Circle)) :
    @IsTopologicalGroup G (topology Γ) _ :=
  isTopologicalGroup_induced (MonoidHom.mk' (fun g (γ : Γ) ↦ γ.val g) fun a b ↦
    funext fun γ ↦ map_mul γ.val a b)

/-- The topology of a group of characters is precompact. -/
theorem isPrecompactGroup_topology (Γ : Subgroup (G →* Circle)) :
    @IsPrecompactGroup G _ (topology Γ) := by
  let _ := topology Γ
  refine ⟨isTopologicalGroup_topology Γ, fun U hU h1 ↦ ?_⟩
  let e : G →* (Γ → Circle) := MonoidHom.mk' (fun g γ ↦ γ.val g) fun a b ↦
    funext fun γ ↦ map_mul γ.val a b
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  have hV1 : (1 : Γ → Circle) ∈ V := by
    have : e 1 ∈ V := h1
    rwa [map_one] at this
  let S : Set (Γ → Circle) := closure (range e)
  have hc : S ⊆ ⋃ g : G, (fun x ↦ (e g)⁻¹ * x) ⁻¹' V := by
    intro x hx
    have ho : IsOpen {y | y⁻¹ * x ∈ V} := hV.preimage (continuous_inv.mul continuous_const)
    obtain ⟨_, hy, g, rfl⟩ := mem_closure_iff.1 hx _ ho (by simpa using hV1)
    exact mem_iUnion.2 ⟨g, hy⟩
  obtain ⟨F, hF⟩ := isClosed_closure.isCompact.elim_finite_subcover _
    (fun g ↦ hV.preimage (continuous_const_mul _)) hc
  refine ⟨F, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨g, hg, hx⟩ := mem_iUnion₂.1 (hF (subset_closure (mem_range_self x)))
  refine mem_iUnion₂.2 ⟨g, hg, g⁻¹ * x, ?_, mul_inv_cancel_left g x⟩
  change e (g⁻¹ * x) ∈ V
  rw [map_mul, map_inv]
  exact hx

theorem t2Space_topology {Γ : Subgroup (G →* Circle)}
    (h : ∀ g : G, (∀ γ ∈ Γ, γ g = 1) → g = 1) : @T2Space G (topology Γ) := by
  let _ := topology Γ
  refine T2Space.of_injective_continuous (f := fun g (γ : Γ) ↦ γ.val g) (fun a b hab ↦ ?_)
    continuous_induced_dom
  refine div_eq_one.1 (h _ fun γ hγ ↦ ?_)
  rw [map_div, div_eq_one]
  exact congrFun hab ⟨γ, hγ⟩

theorem eq_one_of_forall_chars [TopologicalSpace G] [T2Space G] (h : IsPrecompactGroup G) (g : G)
    (hg : ∀ γ ∈ chars G, γ g = 1) : g = 1 := by
  by_contra hne
  obtain ⟨K, _, _, _, _, _, ι, hι, hd⟩ := exists_compact h
  obtain ⟨χ, hχ⟩ := Solutions.CompactAbelian.charsSeparate_of_compact K (ι g) fun h ↦
    hne (hι.injective (h.trans (map_one ι).symm))
  exact hχ (hg ((χ : K →* Circle).comp ι) (χ.continuous.comp hι.continuous))

theorem dist_eq (x y : Circle) : dist x y = ‖(x : ℂ) - y‖ := by
  rw [← dist_eq_norm]
  rfl

theorem dist_div_one (x y : Circle) : dist (x / y) 1 = dist x y := by
  have h : ((x / y : Circle) : ℂ) - 1 = ((x : ℂ) - y) / y := by
    rw [Circle.coe_div, sub_div, div_self (Circle.coe_ne_zero y)]
  rw [dist_eq, dist_eq, Circle.coe_one, h, norm_div, Circle.norm_coe, div_one]

theorem dist_mul_one_le (x y : Circle) : dist (x * y) 1 ≤ dist x 1 + dist y 1 := by
  have h : ((x * y : Circle) : ℂ) - 1 = x * ((y : ℂ) - 1) + ((x : ℂ) - 1) := by
    rw [Circle.coe_mul]
    ring
  rw [dist_eq, dist_eq, dist_eq, Circle.coe_one, h, add_comm ‖(x : ℂ) - 1‖]
  refine (norm_add_le _ _).trans_eq ?_
  rw [norm_mul, Circle.norm_coe, one_mul]

/-- A character is trivial if its values are near to `1`. -/
theorem eq_one_of_dist_le (χ : G →* Circle) (h : ∀ g, dist (χ g) 1 ≤ 3 / 4) : χ = 1 := by
  have key (g : G) (n : ℕ) : dist (χ g) 1 * (5 / 4) ^ n ≤ 3 / 4 := by
    induction n generalizing g with
    | zero => simpa using h g
    | succ n ih =>
      refine le_trans ?_ (ih (g ^ 2))
      rw [pow_succ', ← mul_assoc]
      refine mul_le_mul_of_nonneg_right ?_ (by positivity)
      have h1 : dist (χ (g ^ 2)) 1 = dist (χ g) 1 * ‖(χ g : ℂ) + 1‖ := by
        rw [dist_eq, dist_eq, ← norm_mul, map_pow]
        congr 1
        push_cast
        ring
      have h2 : 5 / 4 ≤ ‖(χ g : ℂ) + 1‖ := by
        have h3 : ‖(χ g : ℂ) - 1‖ ≤ 3 / 4 := by
          have := h g
          rwa [dist_eq] at this
        have h4 : ‖(2 : ℂ)‖ ≤ ‖(χ g : ℂ) + 1‖ + ‖(χ g : ℂ) - 1‖ := by
          refine le_of_eq_of_le ?_ (norm_sub_le _ _)
          congr 1
          ring
        rw [Complex.norm_ofNat] at h4
        linarith
      rw [h1]
      exact mul_le_mul_of_nonneg_left h2 dist_nonneg
  ext g
  refine congrArg Subtype.val (dist_le_zero.1 (not_lt.1 fun hpos ↦ ?_))
  have hpos : 0 < dist (χ g) 1 := hpos
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / dist (χ g) 1) (show (1 : ℝ) < 5 / 4 by norm_num)
  rw [div_lt_iff₀' hpos] at hn
  linarith [key g n]

/-- The number of continuous characters is bounded by the weight. -/
theorem mk_chars_le [TopologicalSpace G] (h : IsPrecompactGroup G) :
    #(chars G) ≤ topWeight G * ℵ₀ := by
  obtain ⟨B, hB, hBw⟩ := csInf_mem (s := {κ : Cardinal | ∃ B : Set (Set G),
    IsTopologicalBasis B ∧ #B = κ}) ⟨_, _, isTopologicalBasis_opens, rfl⟩
  have h1 (γ : chars G) : ∃ b : B, 1 ∈ b.val ∧ ∀ g ∈ b.val, dist (γ.val g) 1 < 1 / 4 := by
    have ho : IsOpen {g | dist (γ.val g) 1 < 1 / 4} :=
      isOpen_lt ((show Continuous γ.val from γ.property).dist continuous_const) continuous_const
    obtain ⟨b, hb, h1, h2⟩ := hB.exists_subset_of_mem_open
      (show (1 : G) ∈ {g | dist (γ.val g) 1 < 1 / 4} by simp) ho
    exact ⟨⟨b, hb⟩, h1, h2⟩
  choose b hb1 hb using h1
  have hF (U : B) : ∃ F : Finset G, 1 ∈ U.val → ⋃ g ∈ F, (fun x ↦ g * x) '' U.val = Set.univ := by
    by_cases hU : 1 ∈ U.val
    · obtain ⟨F, hF⟩ := h.2 _ (hB.isOpen U.property) hU
      exact ⟨F, fun _ ↦ hF⟩
    · exact ⟨∅, fun h ↦ (hU h).elim⟩
  choose F hF using hF
  let d (U : B) : ℕ → F U → Circle := denseSeq _
  have h2 (γ : chars G) : ∃ n, dist (fun f : F (b γ) ↦ γ.val f) (d (b γ) n) < 1 / 8 :=
    (denseRange_denseSeq _).exists_dist_lt _ (by norm_num)
  choose n hn using h2
  have hi : Injective fun γ : chars G ↦ (b γ, n γ) := by
    intro γ δ hγδ
    obtain ⟨hbe, hne⟩ := Prod.mk.inj hγδ
    have h3 (f : F (b γ)) : dist (γ.val f) (δ.val f) < 1 / 4 := by
      have h4 := (dist_le_pi_dist _ _ f).trans_lt (hn γ)
      have h5 : dist (δ.val f) (d (b γ) (n γ) f) < 1 / 8 := by
        have h6 := hn δ
        rw [← hne] at h6
        revert h6
        generalize b δ = c at hbe
        subst hbe
        exact fun h6 ↦ (dist_le_pi_dist _ _ f).trans_lt h6
      linarith [dist_triangle_right (γ.val f) (δ.val f) (d (b γ) (n γ) f)]
    have h4 : γ.val / δ.val = 1 := by
      refine eq_one_of_dist_le _ fun g ↦ ?_
      have hg : g ∈ ⋃ g ∈ F (b γ), (fun x ↦ g * x) '' (b γ).val := hF _ (hb1 γ) ▸ Set.mem_univ g
      obtain ⟨f, hf, u, hu, rfl⟩ := mem_iUnion₂.1 hg
      have h5 := h3 ⟨f, hf⟩
      have h6 := hb γ u hu
      have h7 := hb δ u (hbe ▸ hu)
      rw [MonoidHom.div_apply, map_mul, map_mul, mul_div_mul_comm]
      have h9 := dist_mul_one_le (γ.val f / δ.val f) (γ.val u / δ.val u)
      rw [dist_div_one, dist_div_one] at h9
      simp only at h5
      linarith [dist_triangle_right (γ.val u) (δ.val u) 1]
    exact Subtype.ext (div_eq_one.1 h4)
  calc #(chars G) ≤ #(B × ℕ) := mk_le_of_injective hi
    _ = topWeight G * ℵ₀ := by rw [mk_prod, lift_id, lift_id, mk_nat, hBw, topWeight]

/-- A character is in the group if it is continuous for the topology of the group. -/
theorem chars_topology (Γ : Subgroup (G →* Circle)) : @chars G _ (topology Γ) = Γ := by
  classical
  let _ := topology Γ
  refine le_antisymm (fun χ hχ ↦ ?_) fun γ hγ ↦ continuous_of_mem Γ hγ
  have hχ : Continuous χ := hχ
  let E := Option Γ → Circle
  let c (i : Option Γ) : G →* Circle := i.elim χ Subtype.val
  let e : G →* E := MonoidHom.mk' (fun g i ↦ c i g) fun a b ↦ funext fun i ↦ map_mul (c i) a b
  let S := e.range.topologicalClosure
  have key (z : Circle) (hz : z ≠ 1) : ∃ m : ℤ, χ ^ m ∈ Γ ∧ z ^ m ≠ 1 := by
    let x : E := Pi.mulSingle none z
    have hx : x ∉ S := by
      intro hx
      obtain ⟨A, B, hA, hB, h1A, hzB, hAB⟩ := t2_separation (Ne.symm hz)
      have h1 : IsOpen (χ ⁻¹' A) := hA.preimage hχ
      obtain ⟨V, hV, hVA⟩ := isOpen_induced_iff.1 h1
      have ho : IsOpen {y : E | (fun γ : Γ ↦ y (some γ)) ∈ V ∧ y none ∈ B} :=
        (hV.preimage (continuous_pi fun γ : Γ ↦
          continuous_apply (A := fun _ : Option Γ ↦ Circle) (some γ))).inter
          (hB.preimage (continuous_apply (A := fun _ : Option Γ ↦ Circle) none))
      have h1V : (fun γ : Γ ↦ x (some γ)) ∈ V := by
        have h2 : (1 : G) ∈ χ ⁻¹' A := by simpa using h1A
        rw [← hVA] at h2
        have h3 : (fun γ : Γ ↦ x (some γ)) = fun γ : Γ ↦ γ.val 1 := by
          funext γ
          simp [x]
        rw [h3]
        exact h2
      obtain ⟨_, ⟨hyV, hyB⟩, g, rfl⟩ := mem_closure_iff.1 hx _ ho ⟨h1V, by simpa [x] using hzB⟩
      have h3 : g ∈ χ ⁻¹' A := by
        rw [← hVA]
        exact hyV
      exact disjoint_left.1 hAB h3 hyB
    obtain ⟨ψ, hψ, hψS, hψx⟩ := exists_char_of_notMem e.range.isClosed_topologicalClosure hx
    obtain ⟨F, n, hF⟩ := Solutions.CompactAbelian.exists_finset_zpow_char_pi
      (ContinuousMonoidHom.id Circle)
      Solutions.CompactAbelian.exists_zpow_of_circle_char ⟨ψ, hψ⟩
    have hF' (y : E) : ψ y = ∏ i ∈ F, y i ^ n i := hF y
    have h4 : ∏ i ∈ F, c i ^ n i = 1 := by
      ext g
      rw [MonoidHom.finsetProd_apply]
      have := hψS (e g) (subset_closure ⟨g, rfl⟩)
      rw [hF'] at this
      exact congrArg Subtype.val this
    have hx1 (i : Option Γ) (hi : i ≠ none) : x i = 1 :=
      Pi.mulSingle_eq_of_ne (M := fun _ : Option Γ ↦ Circle) hi z
    have hnone : none ∈ F := by
      by_contra hn
      refine hψx ?_
      rw [hF']
      refine Finset.prod_eq_one fun i hi ↦ ?_
      rw [hx1 i (by rintro rfl; exact hn hi), one_zpow]
    refine ⟨n none, ?_, ?_⟩
    · rw [← Finset.mul_prod_erase F _ hnone] at h4
      rw [show χ ^ n none = c none ^ n none from rfl, eq_inv_of_mul_eq_one_left h4]
      refine Γ.inv_mem (Γ.prod_mem fun i hi ↦ ?_)
      obtain ⟨γ, rfl⟩ := Option.ne_none_iff_exists'.1 (Finset.ne_of_mem_erase hi)
      exact Γ.zpow_mem γ.property _
    · rw [hF', Finset.prod_eq_single none] at hψx
      · simpa [x] using hψx
      · intro i _ hi
        rw [hx1 i hi, one_zpow]
      · exact fun h ↦ (h hnone).elim
  let I : AddSubgroup ℤ :=
    { carrier := {m | χ ^ m ∈ Γ}
      zero_mem' := by simp [Γ.one_mem]
      add_mem' := fun {a b} ha hb ↦ by
        rw [mem_ofPred_eq, zpow_add]
        exact Γ.mul_mem ha hb
      neg_mem' := fun {a} ha ↦ by
        rw [mem_ofPred_eq, zpow_neg]
        exact Γ.inv_mem ha }
  obtain ⟨a, ha⟩ := (AddSubgroup.isAddCyclic I).exists_zsmul_surjective
  have hI (m : ℤ) (hm : χ ^ m ∈ Γ) : a.val ∣ m := by
    obtain ⟨n, hn⟩ := ha ⟨m, hm⟩
    exact ⟨n, by rw [mul_comm]; exact (congrArg Subtype.val hn).symm⟩
  by_cases h1 : IsUnit a.val
  · have h2 : χ ^ a.val ∈ Γ := a.property
    rcases Int.isUnit_iff.1 h1 with h3 | h3 <;> rw [h3] at h2
    · simpa using h2
    · simpa using h2
  have hz : ∃ z : Circle, z ≠ 1 ∧ z ^ a.val = 1 := by
    rcases eq_or_ne a.val 0 with h0 | h0
    · exact ⟨Circle.exp Real.pi, Circle.exp_pi_ne_one, by rw [h0, zpow_zero]⟩
    · refine ⟨Circle.exp (2 * Real.pi / a.val), fun h2 ↦ h1 ?_, ?_⟩
      · obtain ⟨n, hn⟩ := Circle.exp_eq_one.1 h2
        have hπ := Real.pi_pos
        have ha0 : (a.val : ℝ) ≠ 0 := Int.cast_ne_zero.2 h0
        rw [div_eq_iff ha0] at hn
        have h3 : (n * a.val : ℝ) = 1 := by
          have : 2 * Real.pi * (n * a.val) = 2 * Real.pi * 1 := by linarith
          exact mul_left_cancel₀ (by positivity) this
        exact IsUnit.of_mul_eq_one n (by rw [mul_comm]; exact_mod_cast h3)
      · rw [← Circle.exp_zsmul, zsmul_eq_mul, mul_div_cancel₀ _ (Int.cast_ne_zero.2 h0),
          Circle.exp_two_pi]
  obtain ⟨z, hz1, hza⟩ := hz
  obtain ⟨m, hm, hzm⟩ := key z hz1
  obtain ⟨k, rfl⟩ := hI m hm
  exact (hzm (by rw [zpow_mul, hza, one_zpow])).elim

end TopologyByExample.OpenProblems.Resolved.Characters
