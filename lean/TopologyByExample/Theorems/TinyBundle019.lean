/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Maps.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle012
import Mathlib.SetTheory.Cardinal.Order

/-!
# `TopologyByExample.Theorems.TinyBundle019`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.FullParacompact
section _Consolidated_001

/-!
# Paracompactness from point-star refinements

Iterate point-star refinements. Colour each point by the least original cover member
which contains some star about it. Group sufficiently small stars of the same colour
at each level, then apply countable paracompactness to the level unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology

namespace TopologyByExample.FullyT4Space

universe u
variable {X : Type u} [TopologicalSpace X]

private def Cov (X : Type u) [TopologicalSpace X] :=
  {V : Set (Set X) // (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ}

private def star (V : Cov X) (x : X) : Set X :=
  ⋃₀ {v ∈ V.val | x ∈ v}

private theorem open_star (V : Cov X) (x : X) : IsOpen (star V x) :=
  isOpen_sUnion fun v hv ↦ V.property.1 v hv.1

private theorem self_star (V : Cov X) (x : X) : x ∈ star V x := by
  obtain ⟨v,hv,hx⟩ := mem_sUnion.mp (V.property.2.symm ▸ mem_univ x : x ∈ ⋃₀ V.val)
  exact mem_sUnion.mpr ⟨v,⟨hv,hx⟩,hx⟩

private theorem symm_star {V : Cov X} {x y : X} (h : x ∈ star V y) : y ∈ star V x := by
  obtain ⟨v,⟨hv,hy⟩,hx⟩ := mem_sUnion.mp h
  exact mem_sUnion.mpr ⟨v,⟨hv,hx⟩,hy⟩

variable [FullyT4Space X]

private theorem levels (U : Cov X) :
    ∃ V : ℕ → Cov X, (∀ x, ∃ v ∈ U.val, star (V 1) x ⊆ v) ∧ ∀ n x y z, y ∈ star (V (n+1)) x →
      z ∈ star (V (n+1)) y → z ∈ star (V n) x := by
  have step (W : Cov X) : ∃ T : Cov X, ∀ x, ∃ v ∈ W.val, star T x ⊆ v := by
    obtain ⟨T,ho,hc,hs⟩ := pointStar_refinement W.val W.property.1 W.property.2
    refine ⟨⟨T,ho,hc⟩, fun x ↦ ?_⟩
    obtain ⟨v,hv,h⟩ := hs x
    exact ⟨v,hv,sUnion_subset fun w hw ↦ h w hw.1 hw.2⟩
  choose f hf using step
  let V : ℕ → Cov X := Nat.rec U (fun _ ↦ f)
  refine ⟨V,hf U,fun n x y z hy hz ↦ ?_⟩
  obtain ⟨v,hv,h⟩ := hf (V n) y
  exact mem_sUnion.mpr ⟨v,⟨hv,h (symm_star hy)⟩,h hz⟩

private theorem refine_levels {ι : Type u} (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ W : ℕ → ι → Set X, (∀ n i, IsOpen (W n i)) ∧ (∀ n i, W n i ⊆ U i) ∧
      (⋃ n, ⋃ i, W n i) = univ ∧ ∀ n, LocallyFinite (W n) := by
  classical
  let _ : LinearOrder ι := linearOrderOfSTO WellOrderingRel
  have wf : WellFounded ((· < ·) : ι → ι → Prop) :=
    IsWellOrder.wf (r := WellOrderingRel)
  obtain ⟨V,h₀,step⟩ := levels (X := X)
    ⟨range U,forall_mem_range.mpr ho,by rw [sUnion_range,hc]⟩
  let A (x : X) : Set ι := {i | ∃ n, star (V n) x ⊆ U i}
  have ha (x : X) : (A x).Nonempty := by
    obtain ⟨_,⟨i,rfl⟩,hs⟩ := h₀ x
    exact ⟨i,1,hs⟩
  let col (x : X) := wf.min (A x) (ha x)
  let W (n : ℕ) (i : ι) := ⋃ x : X, ⋃ (_ : col x = i), ⋃ (_ : star (V n) x ⊆ U i),
    star (V (n+3)) x
  refine ⟨W,fun n i ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
    isOpen_iUnion fun _ ↦ open_star _ _, ?_, ?_, ?_⟩
  · intro n i y hy
    obtain ⟨x,_,h⟩ := mem_iUnion₂.mp hy
    obtain ⟨hs,hy⟩ := mem_iUnion.mp h
    exact hs (step n x x y (self_star _ _)
      (step (n+1) x x y (self_star _ _) (step (n+2) x x y (self_star _ _) hy)))
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n,hn⟩ := (show col x ∈ A x from wf.min_mem _ _)
    exact mem_iUnion₂.mpr ⟨n,col x,mem_iUnion₂.mpr ⟨x,rfl,mem_iUnion.mpr ⟨hn,self_star _ _⟩⟩⟩
  · intro n x
    refine ⟨star (V (n+3)) x,(open_star _ _).mem_nhds (self_star _ _),
      Set.Subsingleton.finite ?_⟩
    have key (i j : ι) (hi : (W n i ∩ star (V (n+3)) x).Nonempty)
        (hj : (W n j ∩ star (V (n+3)) x).Nonempty) : i ≤ j := by
      obtain ⟨a,ha',hxa⟩ := hi
      obtain ⟨b,hb,hxb⟩ := hj
      obtain ⟨y,hy,h⟩ := mem_iUnion₂.mp ha'
      obtain ⟨_,hya⟩ := mem_iUnion.mp h
      obtain ⟨z,_,h⟩ := mem_iUnion₂.mp hb
      obtain ⟨hz,hzb⟩ := mem_iUnion.mp h
      have hyx := step (n+2) y a x hya (symm_star hxa)
      have hxz := step (n+2) x b z hxb (symm_star hzb)
      have hzy := symm_star (step (n+1) y x z hyx hxz)
      rw [← hy]
      exact le_of_not_gt (wf.not_lt_min (A y)
        ⟨n+1, fun t ht ↦ hz (step n z y t hzy ht)⟩)
    exact fun i hi j hj ↦ le_antisymm (key i j hi hj) (key j i hj hi)

/-- Every fully T₄ space is paracompact, without a separation hypothesis. -/
public theorem paracompactSpace : ParacompactSpace X := by
  classical
  constructor
  intro ι U ho hc
  obtain ⟨W,hwo,hw,hwc,hwf⟩ := refine_levels U ho hc
  let L (n : ℕ) := ⋃ i, W n i
  have := countablyParacompactSpace (X := X)
  obtain ⟨T,hto,htc,htf,ht⟩ := CountablyParacompactSpace.locallyFinite_refinement (range L)
    (countable_range _) (forall_mem_range.mpr fun n ↦ isOpen_iUnion (hwo n))
    (by rw [sUnion_range]; exact hwc)
  have sub (t : T) : ∃ n, t.val ⊆ L n := by
    obtain ⟨_,⟨n,rfl⟩,hs⟩ := ht _ t.property
    exact ⟨n,hs⟩
  choose n hn using sub
  let G (p : T × ι) := p.1.val ∩ W (n p.1) p.2
  refine ⟨T × ι,G,fun p ↦ (hto _ p.1.property).inter (hwo _ _), ?_, ?_,
    fun p ↦ ⟨p.2,inter_subset_right.trans (hw _ _)⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨t,ht,hx⟩ := mem_sUnion.mp (htc.symm ▸ mem_univ x : x ∈ ⋃₀ T)
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hn ⟨t,ht⟩ hx)
    exact mem_iUnion.mpr ⟨(⟨t,ht⟩,i),hx,hi⟩
  · intro x
    obtain ⟨A,hA,hf⟩ := htf x
    let F := {t : T | (t.val ∩ A).Nonempty}
    choose B hB hfin using fun t : T ↦ hwf (n t) x
    let I := ⋃ t ∈ F, {i | (W (n t) i ∩ B t).Nonempty}
    have hi : I.Finite := hf.biUnion fun t _ ↦ hfin t
    refine ⟨A ∩ ⋂ t ∈ F, B t, Filter.inter_mem hA
      ((Filter.biInter_mem hf).mpr fun t _ ↦ hB t), (hf.prod hi).subset ?_⟩
    rintro ⟨t,i⟩ ⟨y,⟨hyt,hyi⟩,hyA,hyB⟩
    have ht : t ∈ F := ⟨y,hyt,hyA⟩
    exact ⟨ht,mem_iUnion₂.mpr ⟨t,ht,y,hyi,mem_iInter₂.mp hyB t ht⟩⟩

end TopologyByExample.FullyT4Space

end _Consolidated_001

-- Source: TopologyByExample.Theorems.Katetov
section _Consolidated_002

/-!
# Katětov's theorem on completely normal products

If `X × Y` is completely normal and `Y` is a T₁ space with a convergent sequence of points
`y n → y₀`, none equal to its limit, then every closed set of `X` is a $G_\delta$ set, so `X` is
perfectly normal. This is one half of a theorem of Katětov. It shows, for instance, that the
product of a normal space that is not perfectly normal with the unit interval is not completely
normal.

The proof: let `F` be closed in `X`. The sets `A = Fᶜ × {y₀}` and `B = F × {y n | n}` are
separated (each is disjoint from the closure of the other), so they have disjoint open
neighbourhoods `U` and `V`. Let `G m` be the set of `x` with `(x, y n) ∈ V` for some `n ≥ m`;
it is open and contains `F`. A point `x ∉ F` has `(x, y₀) ∈ U`, so `(x, y n) ∈ U` for all large
`n`, and then `x ∉ G m` for large `m`. Hence `F` is the intersection of the `G m`.

## Main statements

* `TopologyByExample.isGδ_of_completelyNormalSpace_prod`: closed sets of `X` are $G_\delta$.
* `TopologyByExample.perfectlyNormalSpace_of_completelyNormalSpace_prod`: `X` is perfectly
  normal.
* `TopologyByExample.not_completelyNormalSpace_prod`: if `X` is not perfectly normal, then
  `X × Y` is not completely normal.

## References

M. Katětov, *Complete normality of Cartesian products*, Fund. Math. 35 (1948), 271–274.

## Tags

completely normal, perfectly normal, product, Katětov

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- **Katětov's theorem** (one half). If `X × Y` is completely normal and the T₁ space `Y` has a
sequence `y n → y₀` with no term equal to `y₀`, then every closed set of `X` is a $G_\delta$
set. -/
theorem isGδ_of_completelyNormalSpace_prod [CompletelyNormalSpace (X × Y)] [T1Space Y]
    {y : ℕ → Y} {y₀ : Y} (hy : Tendsto y atTop (𝓝 y₀)) (hne : ∀ n, y n ≠ y₀) {F : Set X}
    (hF : IsClosed F) : IsGδ F := by
  have h₁ : Disjoint (closure (Fᶜ ×ˢ {y₀})) (F ×ˢ range y) := by
    rw [closure_prod_eq, closure_singleton]
    exact disjoint_left.2 fun p hpA hpB ↦ by
      obtain ⟨n, hn⟩ := hpB.2
      exact hne n (hn.trans hpA.2)
  have h₂ : Disjoint (Fᶜ ×ˢ {y₀}) (closure (F ×ˢ range y)) := by
    rw [closure_prod_eq, hF.closure_eq]
    exact disjoint_left.2 fun p hpA hpB ↦ hpA.1 hpB.1
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal h₁ h₂)
  have hG (m : ℕ) : IsOpen (⋃ n ≥ m, {x : X | (x, y n) ∈ V}) :=
    isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦
      hV.preimage (continuous_id.prodMk (continuous_const (y := y n)))
  have hF' : F = ⋂ m : ℕ, ⋃ n ≥ m, {x : X | (x, y n) ∈ V} := by
    ext x
    simp only [mem_iInter, mem_iUnion, mem_ofPred_eq, exists_prop]
    refine ⟨fun hx m ↦ ⟨m, le_rfl, hBV ⟨hx, mem_range_self m⟩⟩, fun h ↦ by_contra fun hx ↦ ?_⟩
    have hxU : U ∈ 𝓝 (x, y₀) := hU.mem_nhds (hAU ⟨hx, rfl⟩)
    obtain ⟨m, hm⟩ := mem_atTop_sets.1
      ((((continuous_const (y := x)).prodMk continuous_id).tendsto y₀).comp hy hxU)
    obtain ⟨n, hn, hnV⟩ := h m
    exact hUV.ne_of_mem (hm n hn) hnV rfl
  rw [hF']
  exact .iInter_of_isOpen hG

/-- If `X × Y` is completely normal and the T₁ space `Y` has a sequence `y n → y₀` with no term
equal to `y₀`, then `X` is perfectly normal. -/
theorem perfectlyNormalSpace_of_completelyNormalSpace_prod [CompletelyNormalSpace (X × Y)]
    [T1Space Y] {y : ℕ → Y} {y₀ : Y} (hy : Tendsto y atTop (𝓝 y₀)) (hne : ∀ n, y n ≠ y₀) :
    PerfectlyNormalSpace X :=
  have : Nonempty Y := ⟨y₀⟩
  have := completelyNormalSpace_of_completelyNormalSpace_prod_left (X := X) (Y := Y)
  { closed_gdelta := fun _ hF ↦ isGδ_of_completelyNormalSpace_prod hy hne hF }

/-- If `X` is not perfectly normal and the T₁ space `Y` has a sequence `y n → y₀` with no term
equal to `y₀`, then `X × Y` is not completely normal. -/
theorem not_completelyNormalSpace_prod [T1Space Y] (hX : ¬PerfectlyNormalSpace X) {y : ℕ → Y}
    {y₀ : Y} (hy : Tendsto y atTop (𝓝 y₀)) (hne : ∀ n, y n ≠ y₀) :
    ¬CompletelyNormalSpace (X × Y) :=
  fun _ ↦ hX (perfectlyNormalSpace_of_completelyNormalSpace_prod hy hne)

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PathlessCone
section _Consolidated_003

/-!
# A uniform cone with pathless height

The height interval is the lexicographically ordered Hilbert cube. The positive
cylinder has its product topology; apex neighbourhoods contain a uniform initial strip.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- The strictly positive part of the lexicographic Hilbert cube. -/
abbrev PathlessConeHeight := ↥(Ioi (⊥ : LexicographicHilbertCube))

/-- A product of positive-height spines with one extra apex. -/
def PathlessCone (X : Type*) : Type _ := Option (X × PathlessConeHeight)

namespace PathlessCone

variable {X : Type*}

/-- The common endpoint of the cone's spines. -/
def apex : PathlessCone X := none

/-- An ordinary point of positive height. -/
def of (p : X × PathlessConeHeight) : PathlessCone X := some p

/-- The height is bottom at the apex. -/
def height : PathlessCone X → LexicographicHilbertCube
  | none => ⊥
  | some p => p.2.val

@[simp] theorem height_apex : height (apex : PathlessCone X) = ⊥ := rfl

@[simp] theorem height_of (p : X × PathlessConeHeight) : height (of p) = p.2.val := rfl

/-- The positive-part parametrization is injective. -/
theorem of_injective : Function.Injective (of : X × PathlessConeHeight → PathlessCone X) :=
  Option.some_injective _

/-- An ordinary point differs from the apex. -/
theorem of_ne_apex (p : X × PathlessConeHeight) : of p ≠ apex := Option.some_ne_none p

variable [TopologicalSpace X]

instance : TopologicalSpace (PathlessCone X) where
  IsOpen s := IsOpen ((of : X × PathlessConeHeight → PathlessCone X) ⁻¹' s) ∧
    (apex ∈ s → ∃ ε : LexicographicHilbertCube, ⊥ < ε ∧
      ∀ p : X × PathlessConeHeight, p.2.val < ε → of p ∈ s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨⊤, bot_lt_top, fun _ _ ↦ trivial⟩⟩
  isOpen_inter := by
    rintro s t ⟨hs, hsa⟩ ⟨ht, hta⟩
    refine ⟨hs.inter ht, ?_⟩
    intro ha
    obtain ⟨ε, hε, hsε⟩ := hsa ha.1
    obtain ⟨δ, hδ, htδ⟩ := hta ha.2
    exact ⟨min ε δ, lt_min hε hδ, fun p hp ↦
      ⟨hsε p (hp.trans_le (min_le_left _ _)), htδ p (hp.trans_le (min_le_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion (fun s hs ↦ (hS s hs).1)
    · rintro ⟨s, hs, ha⟩
      obtain ⟨ε, hε, hstrip⟩ := (hS s hs).2 ha
      exact ⟨ε, hε, fun p hp ↦ mem_sUnion_of_mem (hstrip p hp) hs⟩

/-- Open sets have an open trace and contain a uniform strip whenever they contain the apex. -/
theorem isOpen_iff (s : Set (PathlessCone X)) :
    IsOpen s ↔ IsOpen ((of : X × PathlessConeHeight → PathlessCone X) ⁻¹' s) ∧
      (apex ∈ s → ∃ ε : LexicographicHilbertCube, ⊥ < ε ∧
        ∀ p : X × PathlessConeHeight, p.2.val < ε → of p ∈ s) := Iff.rfl

/-- The inclusion of the positive part is continuous. -/
theorem continuous_of : Continuous (of : X × PathlessConeHeight → PathlessCone X) :=
  continuous_def.mpr fun s hs ↦ (isOpen_iff s).mp hs |>.1

/-- An open set of the positive part is open in the cone. -/
theorem isOpen_image_of {U : Set (X × PathlessConeHeight)} (hU : IsOpen U) : IsOpen (of '' U) := by
  apply (isOpen_iff _).mpr
  refine ⟨?_, ?_⟩
  · simpa only [of_injective.preimage_image] using hU
  · rintro ⟨p, _, hp⟩
    exact False.elim (of_ne_apex p hp)

/-- The positive part is an open subspace with its original product topology. -/
theorem isOpenEmbedding_of : IsOpenEmbedding (of : X × PathlessConeHeight → PathlessCone X) :=
  .of_continuous_injective_isOpenMap continuous_of of_injective (fun _ ↦ isOpen_image_of)

/-- The cone's height function is continuous, including at the apex. -/
theorem continuous_height : Continuous (height : PathlessCone X → LexicographicHilbertCube) := by
  rw [continuous_def]
  intro U hU
  apply (isOpen_iff _).mpr
  refine ⟨?_, ?_⟩
  · exact hU.preimage (continuous_subtypeVal.comp continuous_snd)
  · intro hzero
    change (⊥ : LexicographicHilbertCube) ∈ U at hzero
    obtain ⟨ε, hε, hεU⟩ := (nhds_bot_basis (α := LexicographicHilbertCube)).mem_iff.mp
      (hU.mem_nhds hzero)
    exact ⟨ε, hε, fun p hp ↦ hεU hp⟩

/-- Uniform strips are open neighbourhoods of the apex. -/
theorem strip_mem_nhds {ε : LexicographicHilbertCube} (hε : ⊥ < ε) :
    {z : PathlessCone X | height z < ε} ∈ 𝓝 apex :=
  (isOpen_lt continuous_height continuous_const).mem_nhds hε

/-- Every apex neighbourhood contains a uniform strip. -/
theorem exists_strip_subset {U : Set (PathlessCone X)} (hU : U ∈ 𝓝 apex) :
    ∃ ε : LexicographicHilbertCube, ⊥ < ε ∧ {z : PathlessCone X | height z < ε} ⊆ U := by
  obtain ⟨V, hVU, hVo, ha⟩ := mem_nhds_iff.mp hU
  obtain ⟨ε, hε, hstrip⟩ := ((isOpen_iff V).mp hVo).2 ha
  refine ⟨ε, hε, fun z hz ↦ hVU ?_⟩
  cases z with
  | none => exact ha
  | some p => exact hstrip p hz

/-- The base space is placed at top height. -/
def base (x : X) : PathlessCone X :=
  of (x, ⟨⊤, show (⊥ : LexicographicHilbertCube) < ⊤ from bot_lt_top⟩)

/-- The top-height copy is continuous. -/
theorem continuous_base : Continuous (base : X → PathlessCone X) :=
  continuous_of.comp (continuous_id.prodMk continuous_const)

/-- The top-height copy preserves the base topology. -/
theorem isEmbedding_base : IsEmbedding (base : X → PathlessCone X) :=
  isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft _)

omit [TopologicalSpace X] in
/-- The top-height copy is exactly the top height fibre. -/
theorem range_base : range (base : X → PathlessCone X) = height ⁻¹' {⊤} := by
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    rfl
  · intro hz
    cases z with
    | none =>
      exact (bot_ne_top (show (⊥ : LexicographicHilbertCube) = ⊤ from hz)).elim
    | some p =>
      refine ⟨p.1, ?_⟩
      have he : p.2.val = ⊤ := hz
      have hp : p.2 = (⟨⊤, show (⊥ : LexicographicHilbertCube) < ⊤ from bot_lt_top⟩ :
          PathlessConeHeight) := Subtype.ext he
      cases p with
      | mk x t =>
        dsimp only at hp
        subst t
        rfl

/-- The base is a closed subspace of the cone. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base : X → PathlessCone X) :=
  ⟨isEmbedding_base, by rw [range_base]; exact isClosed_singleton.preimage continuous_height⟩

/-- Different positive and bottom heights have disjoint open neighbourhoods. -/
theorem separate_apex (p : X × PathlessConeHeight) :
    ∃ U V : Set (PathlessCone X), IsOpen U ∧ IsOpen V ∧ apex ∈ U ∧ of p ∈ V ∧
      Disjoint U V := by
  obtain ⟨a, ha, hap⟩ := exists_between (show ⊥ < p.2.val from p.2.property)
  refine ⟨{z | height z < a}, {z | a < height z},
    isOpen_lt continuous_height continuous_const,
    isOpen_lt continuous_const continuous_height, ha, hap, ?_⟩
  exact disjoint_left.mpr fun z hx hy ↦
    lt_asymm (show height z < a from hx) (show a < height z from hy)

instance [T2Space X] : T2Space (PathlessCone X) where
  t2 x y hxy := by
    cases x with
    | none =>
      cases y with
      | none => exact False.elim (hxy rfl)
      | some q => exact separate_apex q
    | some p =>
      cases y with
      | none =>
        obtain ⟨U, V, hU, hV, ha, hp, hd⟩ := separate_apex p
        exact ⟨V, U, hV, hU, hp, ha, hd.symm⟩
      | some q =>
        obtain ⟨U, V, hU, hV, hp, hq, hd⟩ :=
          t2_separation (show p ≠ q from fun he ↦ hxy (congrArg of he))
        refine ⟨of '' U, of '' V, isOpen_image_of hU, isOpen_image_of hV,
          mem_image_of_mem of hp, mem_image_of_mem of hq, ?_⟩
        exact hd.image of_injective.injOn (subset_univ _) (subset_univ _)

/-- Closed cylinder subsets bounded away from bottom stay closed in the cone. -/
theorem isClosed_image_of {K : Set (X × PathlessConeHeight)} (hK : IsClosed K)
    {δ : LexicographicHilbertCube} (hδ : ⊥ < δ)
    (hbound : ∀ p ∈ K, δ ≤ p.2.val) : IsClosed (of '' K) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, fun _ ↦ ⟨δ, hδ, ?_⟩⟩
  · simpa only [preimage_compl, of_injective.preimage_image] using hK.isOpen_compl
  · intro p hp
    rintro ⟨q, hq, hqp⟩
    exact hp.not_ge (of_injective hqp ▸ hbound q hq)

end PathlessCone
end TopologyByExample
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PerfectlyNormalCompact
section _Consolidated_004

/-!
# Perfect normality of compact products and their closed images

A compact perfectly normal space has sigma-compact open subsets. A countable
base in one factor then makes all open subsets of its product with a compact
perfectly normal space sigma compact. Closed continuous images retain this
property and hence perfect normality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.SuslinCantorCone

variable {X : Type*} {Y : Type*} {Z : Type*}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Opens of a compact perfectly normal space are countable unions of compact sets. -/
theorem isSigmaCompact_open [CompactSpace X] [PerfectlyNormalSpace X]
    {U : Set X} (hU : IsOpen U) : IsSigmaCompact U := by
  obtain ⟨V, hV, he⟩ := hU.isClosed_compl.isGδ.eq_iInter_nat
  have he' : U = ⋃ n, (V n)ᶜ := by
    rw [← compl_compl U, he, compl_iInter]
  rw [he']
  exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦ (hV n).isClosed_compl.isCompact

/-- A product of sigma-compact subsets is sigma compact. -/
theorem isSigmaCompact_prod {s : Set X} {t : Set Y}
    (hs : IsSigmaCompact s) (ht : IsSigmaCompact t) : IsSigmaCompact (s ×ˢ t) := by
  obtain ⟨K, hK, rfl⟩ := hs
  obtain ⟨L, hL, rfl⟩ := ht
  rw [← iUnion_prod]
  exact isSigmaCompact_iUnion_of_isCompact _ fun p ↦ (hK p.1).prod (hL p.2)

/-- A countable base in one factor controls all open subsets of a compact product. -/
theorem isSigmaCompact_open_prod [CompactSpace X] [PerfectlyNormalSpace X]
    [SecondCountableTopology X] [CompactSpace Y] [PerfectlyNormalSpace Y]
    {U : Set (X × Y)} (hU : IsOpen U) : IsSigmaCompact U := by
  let B := countableBasis X
  let V (b : Set X) : Set Y := ⋃₀ {v : Set Y | IsOpen v ∧ b ×ˢ v ⊆ U}
  have hV (b : Set X) : IsOpen (V b) := isOpen_sUnion fun _ hv ↦ hv.1
  have hsub (b : Set X) : b ×ˢ V b ⊆ U := by
    rintro ⟨x, y⟩ ⟨hx, v, ⟨_, hv⟩, hy⟩
    exact hv ⟨hx, hy⟩
  have he : U = ⋃ b ∈ B, b ×ˢ V b := by
    apply Subset.antisymm
    · rintro ⟨x, y⟩ hxy
      obtain ⟨s, t, hs, ht, hx, hy, hst⟩ := isOpen_prod_iff.mp hU x y hxy
      obtain ⟨b, hb, hxb, hbs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hx hs
      exact mem_iUnion₂.mpr ⟨b, hb, hxb, t, ⟨ht, (prod_mono hbs Subset.rfl).trans hst⟩, hy⟩
    · exact iUnion₂_subset fun b _ ↦ hsub b
  rw [he]
  apply isSigmaCompact_biUnion (countable_countableBasis X)
  intro b hb
  exact isSigmaCompact_prod (isSigmaCompact_open
    ((isBasis_countableBasis X).isOpen hb)) (isSigmaCompact_open (hV b))

/-- In a normal Hausdorff space, sigma-compact opens give perfect normality. -/
theorem perfectlyNormalSpace_of_sigmaCompact_opens [NormalSpace X] [T2Space X]
    (h : ∀ U : Set X, IsOpen U → IsSigmaCompact U) : PerfectlyNormalSpace X where
  closed_gdelta F hF := by
    obtain ⟨K, hK, he⟩ := h Fᶜ hF.isOpen_compl
    have he' : F = ⋂ n, (K n)ᶜ := by
      rw [← compl_compl F, ← he, compl_iUnion]
    rw [he']
    exact .iInter fun n ↦ (hK n).isClosed.isOpen_compl.isGδ

/-- Compact products are perfectly normal when one factor has a countable base. -/
theorem perfectlyNormalSpace_prod [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    [SecondCountableTopology X] [CompactSpace Y] [T2Space Y] [PerfectlyNormalSpace Y] :
    PerfectlyNormalSpace (X × Y) :=
  perfectlyNormalSpace_of_sigmaCompact_opens fun _ hU ↦ isSigmaCompact_open_prod hU

/-- A continuous surjection from a compact perfectly normal space onto a Hausdorff
space has a perfectly normal target. -/
theorem perfectlyNormalSpace_image [CompactSpace X] [PerfectlyNormalSpace X] [T2Space Y]
    {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f) : PerfectlyNormalSpace Y := by
  let : CompactSpace Y := hs.compactSpace hf
  apply perfectlyNormalSpace_of_sigmaCompact_opens
  intro U hU
  simpa only [image_preimage_eq U hs] using
    (isSigmaCompact_open (hU.preimage hf)).image hf

end TopologyByExample.SuslinCantorCone
end

end _Consolidated_004
