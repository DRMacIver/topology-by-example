/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer015
public import TopologyByExample.Theorems.Consolidated.GeneralLayer016
public import TopologyByExample.Theorems.Consolidated.GeneralLayer017
public import TopologyByExample.Theorems.Consolidated.GeneralLayer019
public import TopologyByExample.Theorems.Consolidated.GeneralLayer020
public import TopologyByExample.Theorems.Consolidated.GeneralLayer021

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer022`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SeparateContinuity/Powers.lean
section _Consolidated_001

/-!
# Paratopological groups homeomorphic to products of complete metric spaces

A paratopological group whose underlying space is homeomorphic to a product of complete metric
spaces is a topological group. In particular this holds for spaces homeomorphic to `ℝ^I` or to
`ℤ^I` (with `ℤ` discrete), for any index type `I`; no cardinality assumption on `I` is needed.

The proof combines three facts proved in this directory: products of complete metric spaces are
`Δ`-nonmeager (`deltaNonmeager_pi`), being `Δ`-nonmeager and being regular are preserved by
homeomorphisms, and regular `Δ`-nonmeager paratopological groups are topological groups
(`isTopologicalGroup_of_deltaNonmeager_of_continuousMul`).

The theorem is a special case of W. B. Moors, *Any semitopological group that is homeomorphic to
a product of Čech-complete spaces is a topological group*, Set-Valued Var. Anal. 21 (2013)
627–633 (read directly), and of E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math.
Bull. 77 (2022) 199–203, Theorems 1 and 3 (read directly). Our route follows Reznichenko's (via
`Δ`-nonmeager spaces) rather than Moors's (via the `G(D)`-game); the proof that products are
`Δ`-nonmeager is a direct argument written for this development.

## Main results

* `isTopologicalGroup_of_homeomorph_pi`: the general statement for products of complete metric
  spaces.
* `isTopologicalGroup_of_homeomorph_pi_real`, `isTopologicalGroup_of_homeomorph_pi_int`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

/-- A paratopological group homeomorphic to a regular `Δ`-nonmeager space is a topological
group. -/
theorem isTopologicalGroup_of_homeomorph {G X : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] [TopologicalSpace X] [RegularSpace X] (hX : DeltaNonmeager X)
    (e : G ≃ₜ X) : IsTopologicalGroup G := by
  have : RegularSpace G := e.isEmbedding.isInducing.regularSpace
  exact isTopologicalGroup_of_deltaNonmeager_of_continuousMul (hX.of_homeomorph e.symm)

/-- **Moors; Reznichenko.** A paratopological group homeomorphic to a product of complete metric
spaces is a topological group. -/
theorem isTopologicalGroup_of_homeomorph_pi {G : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] {ι : Type*} {M : ι → Type*} [∀ i, MetricSpace (M i)]
    [∀ i, CompleteSpace (M i)] [∀ i, Nonempty (M i)] (e : G ≃ₜ ∀ i, M i) :
    IsTopologicalGroup G :=
  isTopologicalGroup_of_homeomorph deltaNonmeager_pi e

/-- A paratopological group homeomorphic to `ℝ^I` is a topological group. -/
theorem isTopologicalGroup_of_homeomorph_pi_real {G : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] {I : Type*} (e : G ≃ₜ (I → ℝ)) : IsTopologicalGroup G :=
  isTopologicalGroup_of_homeomorph_pi e

/-- A paratopological group homeomorphic to `ℤ^I` (with `ℤ` discrete) is a topological group. -/
theorem isTopologicalGroup_of_homeomorph_pi_int {G : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] {I : Type*} (e : G ≃ₜ (I → ℤ)) : IsTopologicalGroup G :=
  isTopologicalGroup_of_homeomorph_pi e

end TopologyByExample.SeparateContinuity

end

end _Consolidated_001

-- Source: TbeOp0375/WeakP.lean
section _Consolidated_002

/-!
# Pair-good ultrafilters are weak `P_κ`-points

Let `p` be an ultrafilter on `K` that is pair-good for every index type of cardinality at most
`|K|`. Then `p` is not in the closure of any set `S` of fewer than `|K|` other ultrafilters on
`K`: some member of `p` belongs to no member of `S`. This is the conclusion of Kunen's Lemma 4
(*Locally compact linearly Lindelöf spaces*, Comment. Math. Univ. Carolinae 43 (2002)), stated
there for good ultrafilters with a reference to Baker–Kunen and to Dow. The argument here is our
own: strong induction on `|S| = λ`. Enumerate `S` in order type `λ`; by induction each initial
segment is avoided by a member `A γ` of `p`. Index a pair-good refinement by the successor
cardinal `λ⁺`, attaching to the pair `x < y` the member `A (e_y x)` for an injection
`e_y` of the predecessors of `y` into `λ`. Each member of `S` then contains at most `λ` of the
refining sets, so one of the `λ⁺` refining sets lies in no member of `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

variable {K : Type}

/-- Two distinct ultrafilters are separated by a member of the first. -/
theorem exists_mem_notMem_of_ne {p u : Ultrafilter K} (h : u ≠ p) : ∃ D ∈ p, D ∉ u := by
  by_contra hc
  push Not at hc
  exact h (Ultrafilter.coe_le_coe.mp fun D hD ↦ hc D hD)

/-- In a well-ordered type, a set all of whose proper initial segments have fewer than `λ`
elements has at most `λ` elements. -/
theorem card_le_of_card_Iio_lt {I : Type} [LinearOrder I] [WellFoundedLT I] {Z : Set I}
    {c : Cardinal} (h : ∀ y ∈ Z, #↥(Z ∩ Iio y) < c) : #Z ≤ c := by
  by_contra hlt
  push Not at hlt
  have hlt' : c.ord < Ordinal.type (α := Z) (· < ·) := by
    refine lt_of_le_of_ne ?_ fun heq ↦ ?_
    · rw [Cardinal.ord_le, Ordinal.card_type]; exact hlt.le
    · have := congrArg Ordinal.card heq
      rw [Cardinal.card_ord, Ordinal.card_type] at this
      exact hlt.ne this
  let z : Z := Ordinal.enum (α := Z) (· < ·) ⟨c.ord, hlt'⟩
  have hz : Ordinal.typein (α := Z) (· < ·) z = c.ord := by
    simp only [Ordinal.typein_enum, z]
  have hcard : #{w : Z // w < z} = c := by
    have := Ordinal.card_typein (r := ((· < ·) : Z → Z → Prop)) z
    rw [hz, Cardinal.card_ord] at this
    exact this.symm
  have hequiv : #{w : Z // w < z} = #↥(Z ∩ Iio (z : I)) := by
    refine Cardinal.mk_congr ⟨fun w ↦ ⟨w.val.val, w.val.property, w.property⟩,
      fun w ↦ ⟨⟨w.val, w.property.1⟩, w.property.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact (h z z.property).ne (hequiv.symm.trans hcard)

/-- A finite set of other ultrafilters is avoided by a member of `p`. -/
theorem exists_avoid_of_finite {p : Ultrafilter K} {S : Set (Ultrafilter K)} (hpS : p ∉ S)
    (hS : S.Finite) : ∃ A ∈ p, ∀ u ∈ S, A ∉ u := by
  have hD : ∀ u ∈ S, ∃ D ∈ p, D ∉ u := fun u hu ↦
    exists_mem_notMem_of_ne fun h ↦ hpS (h ▸ hu)
  choose D hDp hDu using hD
  classical
  let D' : Ultrafilter K → Set K := fun u ↦ if hu : u ∈ S then D u hu else univ
  refine ⟨⋂ u ∈ S, D' u, (Filter.biInter_mem hS).mpr fun u hu ↦ ?_, fun u hu hA ↦ hDu u hu ?_⟩
  · simpa [D', hu] using hDp u hu
  · refine mem_of_superset hA (fun x hx ↦ ?_)
    simp only [mem_iInter] at hx
    simpa [D', hu] using hx u hu

/-- **Weak `P_κ` property of pair-good ultrafilters.** If `p` is pair-good for every index type of
cardinality at most `|K|`, then every set of fewer than `|K|` ultrafilters other than `p` is
avoided by some member of `p`. -/
theorem exists_avoid {p : Ultrafilter K} (hp : ∀ ι : Type, #ι ≤ #K → PairGood p ι)
    (S : Set (Ultrafilter K)) (hpS : p ∉ S) (hS : #S < #K) : ∃ A ∈ p, ∀ u ∈ S, A ∉ u := by
  classical
  suffices H : ∀ c : Cardinal, c < #K → ∀ S : Set (Ultrafilter K), #S = c → p ∉ S →
      ∃ A ∈ p, ∀ u ∈ S, A ∉ u from H _ hS S rfl hpS
  intro c
  induction c using WellFoundedLT.induction with
  | ind c ih =>
  intro hcK S hSc hpS
  rcases lt_or_ge c ℵ₀ with hfin | hinf
  · exact exists_avoid_of_finite hpS (lt_aleph0_iff_set_finite.mp (hSc ▸ hfin))
  -- Enumerate `S` in order type `c`.
  let O := c.ord.ToType
  have hO : #O = c := mk_ord_toType c
  obtain ⟨en⟩ : Nonempty (O ≃ S) := Cardinal.eq.mp (hO.trans hSc.symm)
  have hIio : ∀ γ : O, #(Iio γ) < c := by
    intro γ
    have h : Cardinal.ord #O = Ordinal.type (α := O) (· < ·) := by
      rw [hO, Ordinal.type_toType]
    simpa only [hO] using Cardinal.mk_Iio_lt γ h
  -- A member of `p` avoiding every member enumerated up to `γ`.
  have hA : ∀ γ : O, ∃ A ∈ p, ∀ δ ≤ γ, A ∉ (en δ : Ultrafilter K) := by
    intro γ
    let Sγ : Set (Ultrafilter K) := (fun δ ↦ (en δ : Ultrafilter K)) '' Iio γ
    have hcard : #Sγ < c := mk_image_le.trans_lt (hIio γ)
    obtain ⟨A', hA'p, hA'⟩ := ih _ hcard (hcard.trans hcK) Sγ rfl
      (fun ⟨δ, _, hδ⟩ ↦ hpS (hδ ▸ (en δ).property))
    obtain ⟨D, hDp, hDu⟩ := exists_mem_notMem_of_ne (u := en γ) (p := p)
      fun h ↦ hpS (h ▸ (en γ).property)
    refine ⟨A' ∩ D, inter_mem hA'p hDp, fun δ hδ hmem ↦ ?_⟩
    rcases lt_or_eq_of_le hδ with hlt | rfl
    · exact hA' _ ⟨δ, hlt, rfl⟩ (mem_of_superset hmem inter_subset_left)
    · exact hDu (mem_of_superset hmem inter_subset_right)
  choose A hAp hAavoid using hA
  -- The index type of the refinement: the successor cardinal.
  let I := (Order.succ c).ord.ToType
  have hI : #I = Order.succ c := mk_ord_toType _
  have hIio' : ∀ y : I, #(Iio y) ≤ #O := by
    intro y
    have h : Cardinal.ord #I = Ordinal.type (α := I) (· < ·) := by
      rw [hI, Ordinal.type_toType]
    have := Cardinal.mk_Iio_lt y h
    rw [hI, Order.lt_succ_iff] at this
    rwa [hO]
  have he : ∀ y : I, Nonempty (Iio y ↪ O) := fun y ↦ (Cardinal.le_def _ _).mp (hIio' y)
  let e : ∀ y : I, Iio y ↪ O := fun y ↦ (he y).some
  let g : I → I → Set K := fun x y ↦
    if hxy : x < y then A (e y ⟨x, hxy⟩) else if hyx : y < x then A (e x ⟨y, hyx⟩) else univ
  have hg : ∀ x y, g x y ∈ p := by
    intro x y
    simp only [g]
    split_ifs
    · exact hAp _
    · exact hAp _
    · exact univ_mem
  obtain ⟨V, hVp, hVg⟩ := hp I (hI ▸ Order.succ_le_of_lt hcK) g hg
  let Z : O → Set I := fun γ ↦ {x | V x ∈ (en γ : Ultrafilter K)}
  have hkey : ∀ γ, ∀ y ∈ Z γ, ∀ x ∈ Z γ, ∀ hxy : x < y, e y ⟨x, hxy⟩ < γ := by
    intro γ y hy x hx hxy
    have hmem : g x y ∈ (en γ : Ultrafilter K) :=
      mem_of_superset (inter_mem hx hy) (hVg x y hxy.ne)
    simp only [g, dite_eq_left hxy] at hmem
    by_contra hge
    exact hAavoid _ γ (le_of_not_gt hge) hmem
  have hZ : ∀ γ, #(Z γ) ≤ c := by
    intro γ
    apply card_le_of_card_Iio_lt
    intro y hy
    refine lt_of_le_of_lt ?_ (hIio γ)
    refine mk_le_of_injective (f := fun x : ↥(Z γ ∩ Iio y) ↦
      (⟨e y ⟨x.val, x.property.2⟩, hkey γ y hy x.val x.property.1 x.property.2⟩ : Iio γ)) ?_
    intro x x' hxx'
    have := (e y).injective (congrArg Subtype.val hxx')
    exact Subtype.ext (by simpa only [Subtype.mk.injEq] using this)
  have hU : #(⋃ γ, Z γ) < #I := by
    refine (mk_iUnion_le _).trans_lt ?_
    rw [hO, hI]
    exact (mul_le_mul' le_rfl (ciSup_le' hZ)).trans_lt
      ((mul_eq_self hinf).trans_lt (Order.lt_succ_of_not_isMax (not_isMax c)))
  obtain ⟨x, hx⟩ : (⋃ γ, Z γ)ᶜ.Nonempty := by
    by_contra hn
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hn
    rw [hn, mk_univ] at hU
    exact hU.false
  refine ⟨V x, hVp x, fun u hu hVu ↦ hx (mem_iUnion.mpr ⟨en.symm ⟨u, hu⟩, ?_⟩)⟩
  simp only [Z, mem_ofPred_eq, Equiv.apply_symm_apply]
  exact hVu

end TopologyByExample.OpenProblems.Solutions.TbeOp0375

end

end _Consolidated_002

-- Source: TbeOp0532/Charts.lean
section _Consolidated_003

/-!
# Compact charts for the graph space

Keep the points with at least one false bit. On the chart where bit α is false, the time, marker
sequence and first α+1 bits recover the point. This makes each chart compact and first
countable. Every countable set misses a common bit and therefore has compact closure.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function TopologyByExample
open scoped Topology OnePoint

noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
variable {D : Type} [TopologicalSpace D] [CompactSpace D] [T2Space D]
variable (m : OmegaOne → D) (hm : ∀ a, IsClopen ({m a} : Set D))

/-- The clopen part of the compactification on which a chosen bit vanishes. -/
def chart (a : OmegaOne) : Set (Z m) := {p | p.val.2.2 a = false}

omit [CompactSpace D] [T2Space D] in
/-- A single bit defines a clopen chart. -/
theorem clopen_chart (a : OmegaOne) : IsClopen (chart m a) :=
  (isClopen_discrete ({false} : Set Bool)).preimage
    ((continuous_apply a).comp (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))

instance z_compact : CompactSpace (Z m) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
instance chart_compact (a : OmegaOne) : CompactSpace (chart m a) :=
  isCompact_iff_compactSpace.mp (clopen_chart m a).isClosed.isCompact

/-- Projection to time, sequence, and bits up to the chart index. -/
def proj (a : OmegaOne) (p : chart m a) : OnePoint ℕ × Seq D × (Iic a → Bool) :=
  (p.val.val.1,p.val.val.2.1,fun i ↦ p.val.val.2.2 i)

omit [CompactSpace D] [T2Space D] in
/-- The coordinate projection of a chart is continuous. -/
theorem cont_proj (a : OmegaOne) : Continuous (proj m a) := by unfold proj; fun_prop

include hm in
/-- The retained countably many bits suffice to recover any point of this chart. -/
theorem inj_proj (a : OmegaOne) : Injective (proj m a) := by
  intro p q eqn
  have htime := congrArg Prod.fst eqn
  have hz := congrArg (fun x ↦ x.2.1) eqn
  have htime' : p.val.val.1 = q.val.val.1 := htime
  have hi (i : Iic a) := congrArg (fun x ↦ x.2.2 i) eqn
  apply Subtype.ext
  apply Subtype.ext
  apply Prod.ext htime'
  change p.val.val.2.1 = q.val.val.2.1 at hz
  apply Prod.ext hz
  funext i
  by_cases ia : i ≤ a
  · exact hi ⟨i,ia⟩
  by_cases hp : p.val.val.1 = ∞
  · have p0 : p.val.val.2.2 i = false := by
      by_contra! h
      have h1 := remainder_order m p.val.property hp (lt_of_not_ge ia)
        (Bool.eq_true_of_not_eq_false h)
      exact nomatch (h1.symm.trans p.property : true = false)
    have q0 : q.val.val.2.2 i = false := by
      by_contra! h
      have h1 := remainder_order m q.val.property (htime'.symm.trans hp) (lt_of_not_ge ia)
        (Bool.eq_true_of_not_eq_false h)
      exact nomatch (h1.symm.trans q.property : true = false)
    exact p0.trans q0.symm
  · obtain ⟨n,hn⟩ : p.val.val.1 ∈ range ((↑) : ℕ → OnePoint ℕ) := by
      by_contra hn
      have hh : p.val.val.1 ∈ (range ((↑) : ℕ → OnePoint ℕ))ᶜ := hn
      rw [OnePoint.compl_range_coe] at hh
      exact hp hh
    obtain ⟨z,hp⟩ := finite_slice m hm p.val.property hn.symm
    obtain ⟨z',hq⟩ := finite_slice m hm q.val.property (htime'.symm.trans hn.symm)
    have hzz : z = z' := by
      simpa only [←hp,←hq,graph] using hz
    rw [←hp,←hq,hzz]

include hm in
/-- A chart inherits first countability from its smaller ambient product. -/
theorem chart_fc [FirstCountableTopology D] (a : OmegaOne) :
    FirstCountableTopology (chart m a) := by
  let : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  exact ((cont_proj m a).isClosedEmbedding (inj_proj m hm a)).isEmbedding.firstCountableTopology

omit [CompactSpace D] [T2Space D] in
/-- Every point of a chart belongs to the example. -/
theorem chart_sub (a : OmegaOne) : chart m a ⊆ Xset m := fun _ hp ↦ ⟨a,hp⟩

include hm in
/-- The open chart neighborhoods give countable local bases. -/
theorem space_fc [FirstCountableTopology D] : FirstCountableTopology (X m) := by
  constructor
  intro x
  obtain ⟨a,ha⟩ := x.property
  let y : chart m a := ⟨x.val,ha⟩
  let : FirstCountableTopology (chart m a) := chart_fc m hm a
  have e := Topology.IsOpenEmbedding.inclusion (chart_sub m a)
    ((clopen_chart m a).isOpen.preimage continuous_subtypeVal)
  change (𝓝 (inclusion (chart_sub m a) y)).IsCountablyGenerated
  rw [← e.map_nhds_eq]
  infer_instance

include hm in
/-- Each point of the example has countably many true bits. -/
theorem countable_bits (hi : Injective m) (x : X m) :
    {i | x.val.val.2.2 i = true}.Countable := by
  by_cases h : x.val.val.1 = ∞
  · obtain ⟨a,ha⟩ := x.property
    refine (OmegaOne.countable_Iic a).mono ?_
    intro i hx
    change i ≤ a
    by_contra! hh
    have h1 := remainder_order m x.val.property h hh hx
    exact nomatch (h1.symm.trans ha : true = false)
  · obtain ⟨n,hn⟩ : x.val.val.1 ∈ range ((↑) : ℕ → OnePoint ℕ) := by
      by_contra hn
      have hh : x.val.val.1 ∈ (range ((↑) : ℕ → OnePoint ℕ))ᶜ := hn
      rw [OnePoint.compl_range_coe] at hh
      exact h hh
    obtain ⟨z,hz⟩ := finite_slice m hm x.val.property hn.symm
    simpa only [←hz,graph] using small_code m hi n z

/-- The chart as a subset of the example. -/
def inChart (a : OmegaOne) : Set (X m) := Subtype.val ⁻¹' chart m a

omit [T2Space D] in
/-- The false-bit chart is compact in the example. -/
theorem compact_inChart (a : OmegaOne) : IsCompact (inChart m a) := by
  have eqn : range (inclusion (chart_sub m a)) = inChart m a := Set.range_inclusion _
  exact eqn ▸ isCompact_range (continuous_inclusion (chart_sub m a))

include hm in
/-- Every countable set is contained in a compact chart and has compact closure. -/
theorem omega_bounded (hi : Injective m) (C : Set (X m)) (hc : C.Countable) :
    IsCompact (closure C) := by
  let S := ⋃ x ∈ C, {i | x.val.val.2.2 i = true}
  have hs : S.Countable := hc.biUnion fun x _ ↦ countable_bits m hm hi x
  obtain ⟨a,ha⟩ := (Set.ne_univ_iff_exists_notMem S).mp (fun e ↦ not_countable_univ (e ▸ hs))
  have sub : C ⊆ inChart m a := by
    intro x hx
    change x.val.val.2.2 a = false
    by_contra! h
    exact ha (mem_iUnion.mpr ⟨x,mem_iUnion.mpr ⟨hx,Bool.eq_true_of_not_eq_false h⟩⟩)
  exact (compact_inChart m a).of_isClosed_subset isClosed_closure
    (closure_minimal sub (compact_inChart m a).isClosed)

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph

end
end

end _Consolidated_003

-- Source: TbeOp1142/Operators.lean
section _Consolidated_004

/-!
# Cutoff reflections on a separable Lebesgue function space

An area-preserving bijection acts isometrically by pullback. Vertical reflections on half-planes
give the curve of operators, and the motions matching strips conjugate the cutoff reflections.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set MeasureTheory Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

/-- The separable space of integrable real functions on the plane modulo a.e. equality. -/
abbrev L := Lp ℝ 1 (volume : Measure Plane)

/-- Pullback by an area-preserving bijection as a surjective isometry. -/
def Motion.pull (M : Motion) : L ≃ᵢ L where
  toFun := Lp.compMeasurePreserving M.e M.mp
  invFun := Lp.compMeasurePreserving M.e.symm (M.mp.symm M.e)
  left_inv z := by
    rw [← Lp.compMeasurePreserving_comp_apply]
    simpa only [MeasurableEquiv.self_comp_symm] using
      Lp.compMeasurePreserving_id_apply z
  right_inv z := by
    rw [← Lp.compMeasurePreserving_comp_apply]
    simpa only [MeasurableEquiv.symm_comp_self] using
      Lp.compMeasurePreserving_id_apply z
  isometry_toFun := Lp.isometry_compMeasurePreserving M.mp

/-- Reflect the vertical coordinate precisely in the half-plane to the left of the cutoff. -/
def reflect (t : ℝ) (p : Plane) : Plane :=
  (p.1, if p.1 < t then -p.2 else p.2)

/-- Each half-plane reflection is measurable. -/
theorem measurable_reflect (t : ℝ) : Measurable (reflect t) :=
  measurable_fst.prodMk (Measurable.ite (measurableSet_lt measurable_fst measurable_const)
    measurable_snd.neg measurable_snd)

/-- The half-plane reflection as an area-preserving bijection. -/
def cutoff (t : ℝ) : Motion where
  e := {
    toFun := reflect t
    invFun := reflect t
    left_inv := by rintro ⟨x, y⟩; by_cases h : x < t <;> simp [reflect, h]
    right_inv := by rintro ⟨x, y⟩; by_cases h : x < t <;> simp [reflect, h]
    measurable_toFun := measurable_reflect t
    measurable_invFun := measurable_reflect t }
  mp := by
    apply (MeasurePreserving.id (volume : Measure ℝ)).skew_product
      (g := fun x y : ℝ ↦ if x < t then -y else y)
    · exact Measurable.ite (measurableSet_lt measurable_fst measurable_const)
        measurable_snd.neg measurable_snd
    · apply Eventually.of_forall
      intro x
      by_cases hx : x < t
      · simp only [hx, ↓reduceIte, Measure.map_neg_eq_self]
      · simp only [ite_eq_right hx]
        exact Measure.map_id

/-- The pullback operator reflecting the plane vertically to the left of the given cutoff. -/
def curve (t : ℝ) : L ≃ᵢ L := (cutoff t).pull

private theorem conjugate {M : Motion} {a b : ℝ}
    (href : ∀ p : Plane, M.e (p.1, -p.2) = ((M.e p).1, -(M.e p).2))
    (hcut : ∀ p : Plane, p.1 < a ↔ (M.e p).1 < b) :
    curve b = M.pull⁻¹ * curve a * M.pull := by
  rw [mul_assoc, eq_inv_mul_iff_mul_eq]
  have hcomp : (cutoff b).e ∘ M.e = M.e ∘ (cutoff a).e := by
    funext p
    change reflect b (M.e p) = M.e (reflect a p)
    by_cases h : p.1 < a
    · simpa only [reflect, (hcut p).mp h, ↓reduceIte, h] using (href p).symm
    · simp only [reflect, (hcut p).not.mp h, ↓reduceIte, Prod.mk.eta, h]
  apply IsometryEquiv.ext
  intro z
  change Lp.compMeasurePreserving M.e M.mp
    (Lp.compMeasurePreserving (cutoff b).e (cutoff b).mp z) =
    Lp.compMeasurePreserving (cutoff a).e (cutoff a).mp (Lp.compMeasurePreserving M.e M.mp z)
  simp only [← Lp.compMeasurePreserving_comp_apply]
  congr 2

/-- A single operator conjugates every cutoff in one increasing sequence and its limit to the
corresponding cutoffs of another sequence. -/
theorem curve_transport {u v : ℕ → ℝ} {a b : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) (hv : StrictMono v) (hb : Tendsto v atTop (𝓝 b)) :
    ∃ g : L ≃ᵢ L, curve b = g⁻¹ * curve a * g ∧
      ∀ n, curve (v n) = g⁻¹ * curve (u n) * g := by
  obtain ⟨M, href, hterms, hlim⟩ := exists_match_strips hu ha hv hb
  exact ⟨M.pull, conjugate href hlim, fun n ↦ conjugate href fun p ↦ hterms p n⟩

/-- Translations of the parameter act by conjugation on the whole curve. -/
theorem curve_translate (d : ℝ) :
    ∃ g : L ≃ᵢ L, ∀ a, curve (a + d) = g⁻¹ * curve a * g := by
  let M := stretch 1 d zero_lt_one
  refine ⟨M.pull, fun a ↦ conjugate (M := M) ?_ ?_⟩
  · intro p
    simp only [stretch, one_mul, inv_one, MeasurableEquiv.coe_mk, Equiv.coe_fn_mk, M]
  · intro p
    change p.1 < a ↔ 1 * p.1 + d < a + d
    simp only [one_mul, add_lt_add_iff_right]

/-- The two endpoint operators differ on the indicator of the unit square. -/
theorem curve_zero_ne_one : curve 0 ≠ curve 1 := by
  let S : Set Plane := Ioo 0 1 ×ˢ Ioo 0 1
  have hS : MeasurableSet S := measurableSet_Ioo.prod measurableSet_Ioo
  have hvol : volume S = 1 := by simp only [Measure.volume_eq_prod, Measure.prod_prod,
      Real.volume_Ioo, sub_zero, ENNReal.ofReal_one, mul_one, S]
  let z : L := indicatorConstLp 1 hS (hvol ▸ ENNReal.one_ne_top) (1 : ℝ)
  intro heq
  have he : (curve 0) z = (curve 1) z := congrArg (fun g : L ≃ᵢ L ↦ g z) heq
  have ident (t : ℝ) : (curve t) z =ᵐ[volume]
      (fun p ↦ S.indicator (fun _ ↦ (1 : ℝ)) (reflect t p)) :=
    (Lp.coeFn_compMeasurePreserving z (cutoff t).mp).trans
      ((cutoff t).mp.quasiMeasurePreserving.ae_eq_comp indicatorConstLp_coeFn)
  have h := (ident 0).symm.trans (he ▸ ident 1)
  obtain ⟨p, hp, hval⟩ := Measure.exists_mem_of_measure_ne_zero_of_ae
    (hvol ▸ one_ne_zero) (ae_restrict_of_ae h)
  obtain ⟨⟨hx, hx'⟩, hy, hy'⟩ := hp
  have hnot : (p.1, -p.2) ∉ S := fun hh ↦ (not_lt_of_ge (neg_nonpos.mpr hy.le)) hh.2.1
  simp [reflect, hx.not_gt, hx', hnot, show p ∈ S from ⟨⟨hx, hx'⟩, hy, hy'⟩] at hval

end TopologyByExample.OpenProblems.Solutions.TbeOp1142

end

end _Consolidated_004

-- Source: TbeOp1487/Norm.lean
section _Consolidated_005

/-!
# A group norm on `ℝ` for which every nonzero cyclic subgroup is dense

With the atoms `atom n j` of `TbeOp1487.Construction`, let
`D n y = 2⁻ⁿ ∑ⱼ ‖y * atom n j‖`, where `‖x‖` is the distance from `x` to the nearest integer.
This is the average of `‖y c‖` over the atoms of stage `n`, each with weight `2⁻ⁿ`.

## Main results

* `dist_D_succ_le`: `|D (n + 1) y - D n y| ≤ 3 |y| η (n + 1)`, since each child is within
  `3 η (n + 1)` of its parent. Hence `D n y` converges to a limit `normN y`, and
  `|normN y - D n y| ≤ 4 |y| η (n + 1)` (`abs_normN_sub_D_le`).
* `normN` is a group norm on `ℝ` (`normN_add_le`, `normN_neg`, `normN_pos`), bounded by a
  multiple of `|y|` (`normN_le`). Positivity uses the two children of each atom: their
  distance `d` lies in `(η, 3 η)`, and `‖y c‖ + ‖y c'‖ ≥ ‖y d‖ = |y| d`.
* `exists_normN_zsmul_sub_lt`: for `t ≠ 0`, every real `s` and `ε > 0` there is an integer
  `k` with `normN (k t - s) < ε`. One reduces to `t > 0` and `s ∈ [0, t)`, chooses a stage
  `n` with `t ∈ [T n⁻¹, T n]` and `ε n ≤ ε`, takes `k ≤ K n` from the uniform bound (all atoms
  but one are approximated to within `ε n / 4`; the discarded atom has weight `2⁻ⁿ`), and the
  choice of `η (n + 1)` makes the error from the later stages at most `ε n / 3`.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

/-- The average of `‖y c‖` over the atoms `c` of stage `n`. -/
def D (n : ℕ) (y : ℝ) : ℝ := ((2 : ℝ) ^ n)⁻¹ * ∑ j, circNorm (y * atom n j)

/-- The averages are nonnegative. -/
theorem D_nonneg (n : ℕ) (y : ℝ) : 0 ≤ D n y :=
  mul_nonneg (by positivity) (Finset.sum_nonneg fun j _ ↦ circNorm_nonneg _)

/-- The averages vanish at `0`. -/
theorem D_zero (n : ℕ) : D n 0 = 0 := by simp only [D, zero_mul, circNorm_zero,
    Finset.sum_const_zero, mul_zero]

/-- The averages are even. -/
theorem D_neg (n : ℕ) (y : ℝ) : D n (-y) = D n y := by
  simp only [D, neg_mul, circNorm_neg]

/-- The averages are subadditive. -/
theorem D_add_le (n : ℕ) (y z : ℝ) : D n (y + z) ≤ D n y + D n z := by
  simp only [D, ← mul_add, ← Finset.sum_add_distrib]
  gcongr with j
  rw [add_mul]
  exact circNorm_add_le _ _

/-- The averages are bounded by a multiple of `|y|`. -/
theorem D_le (n : ℕ) (y : ℝ) : D n y ≤ |y| * (((2 : ℝ) ^ n)⁻¹ * ∑ j, |atom n j|) := by
  rw [D, mul_left_comm]
  gcongr
  rw [Finset.mul_sum]
  gcongr with j
  calc circNorm (y * atom n j) ≤ |y * atom n j| := circNorm_le_abs _
    _ = |y| * |atom n j| := abs_mul _ _

/-- `D n` written as a sum over the indices of stage `n + 1`, each through its parent. -/
theorem D_eq_sum_parent (n : ℕ) (y : ℝ) :
    D n y = ((2 : ℝ) ^ (n + 1))⁻¹ * ∑ j, circNorm (y * atom n (split n j).1) := by
  have hsum : ∑ j, circNorm (y * atom n (split n j).1) = 2 * ∑ p, circNorm (y * atom n p) := by
    rw [Fintype.sum_equiv (split n) _ (fun x ↦ circNorm (y * atom n x.1)) (fun _ ↦ rfl),
      Fintype.sum_prod_type]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat,
        two_mul, Finset.mul_sum]
  rw [hsum, D, pow_succ]
  field_simp

/-- Consecutive averages differ by at most `3 |y| η (n + 1)`. -/
theorem dist_D_succ_le (n : ℕ) (y : ℝ) : |D (n + 1) y - D n y| ≤ 3 * |y| * scale (n + 1) := by
  rw [D_eq_sum_parent n y, D, ← mul_sub, ← Finset.sum_sub_distrib, abs_mul,
    abs_of_pos (by positivity)]
  have hb : ∀ j, |circNorm (y * atom (n + 1) j) - circNorm (y * atom n (split n j).1)| ≤
      |y| * (3 * scale (n + 1)) := by
    intro j
    refine (abs_circNorm_sub_circNorm_le _ _).trans ?_
    rw [← mul_sub, abs_mul]
    exact mul_le_mul_of_nonneg_left (abs_atom_succ_sub_parent n j) (abs_nonneg y)
  calc ((2 : ℝ) ^ (n + 1))⁻¹ * |∑ j, (circNorm (y * atom (n + 1) j) -
        circNorm (y * atom n (split n j).1))|
      ≤ ((2 : ℝ) ^ (n + 1))⁻¹ * ∑ _j : Fin (2 ^ (n + 1)), |y| * (3 * scale (n + 1)) := by
        gcongr
        exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ ↦ hb j)
    _ = 3 * |y| * scale (n + 1) := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        push_cast
        field_simp

/-- Geometric bound on the differences of the averages from stage `n` on. -/
theorem dist_D_succ_le_geometric (n : ℕ) (y : ℝ) (i : ℕ) :
    dist (D (n + i) y) (D (n + i + 1) y) ≤ 3 * |y| * scale (n + 1) * (1 / 16) ^ i := by
  rw [Real.dist_eq, abs_sub_comm]
  refine (dist_D_succ_le (n + i) y).trans ?_
  have h := scale_add_le (n + 1) i
  rw [show n + 1 + i = n + i + 1 by omega] at h
  calc 3 * |y| * scale (n + i + 1) ≤ 3 * |y| * (scale (n + 1) * (1 / 16) ^ i) := by gcongr
    _ = _ := by ring

/-- The averages form a Cauchy sequence. -/
theorem cauchySeq_D (y : ℝ) : CauchySeq fun n ↦ D n y := by
  refine cauchySeq_of_le_geometric (1 / 16) (3 * |y| * scale 1) (by norm_num) fun i ↦ ?_
  simpa only [one_div, inv_pow, zero_add] using dist_D_succ_le_geometric 0 y i

/-- The group norm: the limit of the averages `D n y`. -/
def normN (y : ℝ) : ℝ := limUnder atTop fun n ↦ D n y

/-- The averages converge to `normN y`. -/
theorem tendsto_D (y : ℝ) : Tendsto (fun n ↦ D n y) atTop (𝓝 (normN y)) :=
  (cauchySeq_D y).tendsto_limUnder

/-- The error of the stage-`n` average: `|normN y - D n y| ≤ 4 |y| η (n + 1)`. -/
theorem abs_normN_sub_D_le (n : ℕ) (y : ℝ) : |normN y - D n y| ≤ 4 * |y| * scale (n + 1) := by
  have ht : Tendsto (fun i ↦ D (n + i) y) atTop (𝓝 (normN y)) :=
    (tendsto_D y).comp (tendsto_atTop_atTop_of_monotone (fun _ _ h ↦ by omega)
      fun b ↦ ⟨b, by omega⟩)
  have h := dist_le_of_le_geometric_of_tendsto₀ (f := fun i ↦ D (n + i) y) (1 / 16)
    (3 * |y| * scale (n + 1)) (by norm_num) (fun i ↦ dist_D_succ_le_geometric n y i) ht
  rw [Real.dist_eq, abs_sub_comm] at h
  simp only [Nat.add_zero] at h
  refine h.trans ?_
  have : 0 ≤ |y| * scale (n + 1) := mul_nonneg (abs_nonneg y) (scale_pos _).le
  rw [div_le_iff₀ (by norm_num)]
  nlinarith

/-- `normN` is nonnegative. -/
theorem normN_nonneg (y : ℝ) : 0 ≤ normN y :=
  ge_of_tendsto' (tendsto_D y) fun n ↦ D_nonneg n y

/-- `normN 0 = 0`. -/
theorem normN_zero : normN 0 = 0 :=
  tendsto_nhds_unique (tendsto_D 0) (by simp only [D_zero, tendsto_const_nhds_iff])

/-- `normN` is even. -/
theorem normN_neg (y : ℝ) : normN (-y) = normN y :=
  tendsto_nhds_unique (tendsto_D (-y)) (by simpa only [D_neg] using tendsto_D y)

/-- `normN` is subadditive. -/
theorem normN_add_le (y z : ℝ) : normN (y + z) ≤ normN y + normN z :=
  le_of_tendsto_of_tendsto' (tendsto_D (y + z)) ((tendsto_D y).add (tendsto_D z))
    fun n ↦ D_add_le n y z

/-- `normN y` is bounded by a constant times `|y|`. -/
theorem normN_le (y : ℝ) : normN y ≤ |y| * (((2 : ℝ) ^ 0)⁻¹ * ∑ j, |atom 0 j| + 4) := by
  have h1 := abs_normN_sub_D_le 0 y
  have h2 := D_le 0 y
  have h3 := scale_le 1
  have : |y| * scale (0 + 1) ≤ |y| := by
    refine mul_le_of_le_one_right (abs_nonneg y) (h3.trans ?_)
    norm_num
  rw [abs_le] at h1
  nlinarith

/-- `normN` is positive away from `0`. -/
theorem normN_pos {y : ℝ} (hy : y ≠ 0) : 0 < normN y := by
  have hy' : 0 < |y| := abs_pos.mpr hy
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < 1 / (6 * |y|) by positivity)
    (show (1 / 16 : ℝ) < 1 by norm_num)
  have hs : 3 * |y| * scale (n + 1) ≤ 1 / 2 := by
    have h := (scale_le (n + 1)).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num)
      (Nat.le_succ n))
    have : scale (n + 1) ≤ 1 / (6 * |y|) := h.trans hn.le
    rw [le_div_iff₀ (by positivity)] at this
    linarith
  -- lower bound for `D (n + 1) y` from the pairs of children
  have hpair : ∀ p : Fin (2 ^ n), |y| * scale (n + 1) <
      circNorm (y * atom (n + 1) ((split n).symm (p, 0))) +
        circNorm (y * atom (n + 1) ((split n).symm (p, 1))) := by
    intro p
    obtain ⟨g1, g2⟩ := children_gap n p
    set d := atom (n + 1) ((split n).symm (p, 1)) - atom (n + 1) ((split n).symm (p, 0))
    have hsub := circNorm_sub_le (y * atom (n + 1) ((split n).symm (p, 1)))
      (y * atom (n + 1) ((split n).symm (p, 0)))
    rw [← mul_sub] at hsub
    have hd0 : 0 < d := (scale_pos _).trans g1
    have habs : |y * d| ≤ 1 / 2 := by
      rw [abs_mul, abs_of_pos hd0]
      nlinarith
    rw [circNorm_eq_abs habs, abs_mul, abs_of_pos hd0] at hsub
    have : |y| * scale (n + 1) < |y| * d := mul_lt_mul_of_pos_left g1 hy'
    linarith
  have hDlow : |y| * scale (n + 1) / 2 < D (n + 1) y := by
    have hsum : ∑ j, circNorm (y * atom (n + 1) j) = ∑ p : Fin (2 ^ n),
        (circNorm (y * atom (n + 1) ((split n).symm (p, 0))) +
          circNorm (y * atom (n + 1) ((split n).symm (p, 1)))) := by
      rw [Fintype.sum_equiv (split n) _
        (fun x ↦ circNorm (y * atom (n + 1) ((split n).symm x))) (fun j ↦ by simp),
        Fintype.sum_prod_type]
      simp only [Fin.sum_univ_two, Fin.isValue]
    have hlt : ∑ _p : Fin (2 ^ n), |y| * scale (n + 1) < ∑ p : Fin (2 ^ n),
        (circNorm (y * atom (n + 1) ((split n).symm (p, 0))) +
          circNorm (y * atom (n + 1) ((split n).symm (p, 1)))) :=
      Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty fun p _ ↦ hpair p
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hlt
    rw [D, hsum]
    have h2 : (0 : ℝ) < 2 ^ n := by positivity
    push_cast at hlt
    rw [pow_succ, mul_inv]
    calc |y| * scale (n + 1) / 2 = ((2 : ℝ) ^ n)⁻¹ * 2⁻¹ * (2 ^ n * (|y| * scale (n + 1))) := by
          field_simp
      _ < _ := by gcongr
  have htail := abs_normN_sub_D_le (n + 1) y
  have hsc := scale_succ_le (n + 1)
  rw [abs_le] at htail
  have : 4 * |y| * scale (n + 1 + 1) ≤ |y| * scale (n + 1) / 4 := by
    have : 0 ≤ |y| := hy'.le
    nlinarith
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1487

end

end _Consolidated_005

-- Source: TbeOp2446/Step.lean
section _Consolidated_006

/-!
# One block of the block-sum construction

Let `S` be the subgroup of `ℕ →ᵇ UnitAddCircle` attached to `u`, assume `S` uncountable and
`|u n|` unbounded, and let `0 < e < η / 2`, `η ≤ 1 / 8`. Given an index `b`, we produce
`g ∈ S` and `b' > b` with `‖g‖ ≤ 2η`, all coordinates of index `< b` or `≥ b'` of norm `< e`,
and some coordinate of index in `[b, b')` of norm `> η / 2`.

Take `M = ∑_{k < b} |coef u k|` and `n'` with `L = |u n'| > max(1, 2η(M + 1) / e)`, and a
nonzero `z ∈ S` with `‖z‖ = ν < min(η, 1 / (2L))`. Then `L‖z 0‖ = ‖z (n' + 1)‖ ≤ ν`. With
`K = ⌈η / ν⌉`, the element `g = K • z` has `η ≤ Kν < 2η` and every coordinate multiplied
exactly by `K`, so `‖g 0‖ < 2η / L < e / (M + 1)`, which bounds the first `b` coordinates by
`e`; a coordinate of `z` of norm `> ν / 2` gives a coordinate of `g` of norm `> η / 2`; and the
tail bound holds since `g k → 0`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology BoundedContinuousFunction

namespace TopologyByExample.CharacterizedFSigma

/-- One block of the construction. -/
theorem exists_step {u : ℕ → ℤ}
    (hS : ¬ (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)).Countable)
    (hunb : ∀ B : ℝ, ∃ n, B < |(u n : ℝ)|) {η e : ℝ} (hη : 0 < η) (hη8 : η ≤ 1 / 8)
    (he : 0 < e) (heη : e < η / 2) (b : ℕ) :
    ∃ g ∈ seqSubgroup u, ∃ b', b < b' ∧ ‖g‖ ≤ 2 * η ∧ (∀ k < b, ‖g k‖ < e) ∧
      (∀ k, b' ≤ k → ‖g k‖ < e) ∧ ∃ k, b ≤ k ∧ k < b' ∧ η / 2 < ‖g k‖ := by
  set M : ℝ := ∑ k ∈ Finset.range b, |(coef u k : ℝ)| with hMdef
  have hM0 : 0 ≤ M := Finset.sum_nonneg fun _ _ => abs_nonneg _
  obtain ⟨n', hn'⟩ := hunb (max 1 (2 * η * (M + 1) / e))
  set L : ℝ := |(u n' : ℝ)| with hLdef
  have hL1 : 1 < L := (le_max_left _ _).trans_lt hn'
  have hL0 : 0 < L := one_pos.trans hL1
  have hLbig : 2 * η * (M + 1) < L * e := (div_lt_iff₀ he).1 ((le_max_right _ _).trans_lt hn')
  obtain ⟨z, hzS, hz0, hzρ⟩ := exists_small_ne_zero hS (ρ := min η (1 / (2 * L))) (by positivity)
  set ν : ℝ := ‖z‖ with hνdef
  have hν : 0 < ν := norm_pos_iff.2 hz0
  have hνη : ν < η := hzρ.trans_le (min_le_left _ _)
  have hνL : L * ν < 1 / 2 := by
    have h := hzρ.trans_le (min_le_right _ _)
    rw [lt_div_iff₀ (by positivity)] at h
    linarith
  have hz0le : L * ‖z 0‖ ≤ ν := by
    have h1 : ‖z 0‖ ≤ ν := norm_coe_le_norm z 0
    have h2 : |(u n' : ℝ)| * ‖z 0‖ ≤ 1 / 2 := by
      have := mul_le_mul_of_nonneg_left h1 hL0.le
      linarith
    rw [hLdef, ← norm_zsmul_eq_of_le h2]
    have h3 : z (n' + 1) = u n' • z 0 := (mem_seqSubgroup.1 hzS).1 (n' + 1)
    rw [← h3]
    exact norm_coe_le_norm z _
  set K : ℕ := ⌈η / ν⌉₊ with hKdef
  have hKν1 : η ≤ K * ν := (div_le_iff₀ hν).1 (Nat.le_ceil _)
  have hKν2 : K * ν < 2 * η := by
    have h := Nat.ceil_lt_add_one (div_nonneg hη.le hν.le) (R := ℝ)
    rw [← hKdef] at h
    have h' : (K : ℝ) * ν < (η / ν + 1) * ν := mul_lt_mul_of_pos_right h hν
    rw [add_mul, div_mul_cancel₀ _ hν.ne', one_mul] at h'
    linarith
  have hKpos : (0 : ℝ) < K := by
    by_contra! h
    have : (K : ℝ) * ν ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h hν.le
    linarith
  set g := K • z with hgdef
  have hgS : g ∈ seqSubgroup u := AddSubgroup.nsmul_mem _ hzS K
  have hg_apply : ∀ k, g k = K • z k := fun k => by simp only [hgdef, smul_apply]
  have hg_coord : ∀ k, ‖g k‖ = K * ‖z k‖ := fun k => by
    rw [hg_apply]
    refine norm_nsmul_eq_of_le ?_
    have := mul_le_mul_of_nonneg_left (norm_coe_le_norm z k) hKpos.le
    linarith
  have hg_norm : ‖g‖ ≤ 2 * η := (norm_nsmul_le (n := K) (a := z)).trans hKν2.le
  have hg0 : (M + 1) * ‖g 0‖ < e := by
    rw [hg_coord]
    have hB : (M + 1) * (K * ‖z 0‖) * L ≤ (M + 1) * (K * ν) := by
      have := mul_le_mul_of_nonneg_left hz0le (by positivity : (0 : ℝ) ≤ (M + 1) * K)
      nlinarith
    have hC : (M + 1) * (K * ν) < (M + 1) * (2 * η) :=
      mul_lt_mul_of_pos_left hKν2 (by positivity)
    have hD : (M + 1) * (K * ‖z 0‖) * L < e * L := by nlinarith
    exact lt_of_mul_lt_mul_right hD hL0.le
  have hhead : ∀ k < b, ‖g k‖ < e := by
    intro k hk
    rw [(mem_seqSubgroup.1 hgS).1 k]
    have hcoef : |(coef u k : ℝ)| ≤ M :=
      Finset.single_le_sum (f := fun k => |(coef u k : ℝ)|) (fun _ _ => abs_nonneg _)
        (Finset.mem_range.2 hk)
    have := norm_zsmul_le_abs (coef u k) (g 0)
    have := mul_le_mul_of_nonneg_right hcoef (norm_nonneg (g 0))
    nlinarith [norm_nonneg (g 0)]
  obtain ⟨k0, hk0⟩ := exists_lt_norm_apply (f := z) (c := ν / 2) (by positivity) (by linarith)
  have hgk0 : η / 2 < ‖g k0‖ := by
    rw [hg_coord]
    have := mul_lt_mul_of_pos_left hk0 hKpos
    linarith
  have hk0b : b ≤ k0 := by
    by_contra! h
    linarith [hhead k0 h]
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 (mem_seqSubgroup.1 hgS).2 e he
  refine ⟨g, hgS, max N (max (b + 1) (k0 + 1)), by omega, hg_norm, hhead, fun k hk => ?_,
    k0, hk0b, by omega, hgk0⟩
  simpa only [dist_zero_right] using hN k (le_trans (le_max_left _ _) hk)

end TopologyByExample.CharacterizedFSigma

end

end _Consolidated_006

-- Source: TbeOp3190/Construction.lean
section _Consolidated_007

/-!
# The construction of `X`

`exists_kernel` gives a set `K ⊆ ℝ` containing the rationals that meets every compact set of
size continuum and whose complement has size continuum, a modification of a Bernstein set.
Every `G_δ` set containing `K` then has countable complement (`compl_countable_of_kernel`).

`exists_construction` is the transfinite recursion of length continuum: at stage `a` it adds to
`K` and the points chosen so far one new point outside `K` lying in all `G_δ` sets and avoiding
all countable forbidden sets prescribed so far. The `G_δ` sets contain `K`, so they miss only
countably many points, and fewer than continuum many points are excluded at each stage.

`exists_space` combines this with `stage`: the resulting `X ⊇ ℚ` has no good code `c` with
`ℚ ⊆ range c.d ⊆ X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

open TopologyByExample.BernsteinRecursion

/-- A set meeting every compact set of size continuum misses only countably many points of
the complement of any `G_δ` superset. -/
theorem compl_countable_of_kernel {K : Set ℝ} (hK : TbeOp4000.HitsCompact K) {G : Set ℝ}
    (hG : IsGδ G) (hKG : K ⊆ G) : Gᶜ.Countable := by
  obtain ⟨T, hTo, hTc, rfl⟩ := hG
  rw [compl_sInter]
  refine hTc.image _ |>.sUnion ?_
  rintro _ ⟨t, ht, rfl⟩
  have hcl : IsClosed tᶜ := (hTo t ht).isClosed_compl
  let := hcl.polishSpace
  have hc : Countable (tᶜ : Set ℝ) := by
    refine TbeOp4000.countable_of_hitsCompact hK continuous_subtypeVal
      Subtype.val_injective ?_
    convert countable_empty
    ext ⟨y, hy⟩
    simp only [mem_preimage, mem_empty_iff_false, iff_false]
    exact fun hyK ↦ hy (hKG hyK t ht)
  exact countable_coe_iff.mp hc

/-- The second coordinate sequence of the paired recursion is injective. -/
theorem second_injective {X : Type} (C : Index → Set X) (hC : ∀ a, #(C a) = continuum) :
    Function.Injective (fun a ↦ (pairs C hC a).2) := by
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim (((pairs_spec C hC b).2.2.2 a h).2.2.2 he.symm)
  · exact h
  · exact False.elim (((pairs_spec C hC a).2.2.2 b h).2.2.2 he)

/-- A modified Bernstein set: it contains the rationals, meets every compact set of size
continuum, and its complement has size continuum. -/
theorem exists_kernel : ∃ K : Set ℝ, range ((↑) : ℚ → ℝ) ⊆ K ∧ TbeOp4000.HitsCompact K ∧
    #(Kᶜ : Set ℝ) = continuum := by
  classical
  let F := {L : NonemptyCompacts ℝ // continuum ≤ #(L : Set ℝ)}
  have hne : Nonempty F := by
    refine ⟨⟨⟨⟨Icc 0 1, isCompact_Icc⟩, nonempty_Icc.mpr zero_le_one⟩, ?_⟩⟩
    change continuum ≤ #(Icc (0 : ℝ) 1)
    rw [Cardinal.mk_Icc_real zero_lt_one]
  have hcard : #F ≤ #Index := by
    rw [cardinal_index]
    exact (mk_subtype_le _).trans cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨e⟩ := hcard
  let enum := Function.invFun e
  have hon : Function.Surjective enum := (Function.leftInverse_invFun e.injective).surjective
  let C (a : Index) : Set ℝ := ((enum a).val : Set ℝ)
  have hC (a : Index) : #(C a) = continuum :=
    le_antisymm ((mk_set_le _).trans Cardinal.mk_real.le) (enum a).property
  let p := pairs C hC
  refine ⟨range (fun a ↦ (p a).1) ∪ range ((↑) : ℚ → ℝ), subset_union_right, ?_, ?_⟩
  · intro L hL
    obtain ⟨a, ha⟩ := hon ⟨L, hL⟩
    have he : C a = L := congrArg (fun t : F ↦ ((t.val : NonemptyCompacts ℝ) : Set ℝ)) ha
    exact ⟨(p a).1, Or.inl ⟨a, rfl⟩, he ▸ (pairs_spec C hC a).1⟩
  · refine le_antisymm ((mk_set_le _).trans Cardinal.mk_real.le) ?_
    let R := range (fun a ↦ (p a).2)
    have hR : #R = continuum := by
      rw [mk_range_eq _ (second_injective C hC), cardinal_index]
    have hsub : R \ range ((↑) : ℚ → ℝ) ⊆ (range (fun a ↦ (p a).1) ∪ range ((↑) : ℚ → ℝ))ᶜ := by
      rintro y ⟨hyR, hyQ⟩ (hy | hy)
      · exact disjoint_left.mp (disjoint_ranges C hC) hy hyR
      · exact hyQ hy
    refine le_trans ?_ (mk_le_mk_of_subset hsub)
    by_contra hlt
    push Not at hlt
    have hQ : #(range ((↑) : ℚ → ℝ)) < continuum :=
      mk_range_le.trans_lt (by simp only [mk_eq_aleph0, aleph0_lt_continuum])
    have : #R < continuum := by
      calc #R ≤ #((R \ range ((↑) : ℚ → ℝ)) ∪ range ((↑) : ℚ → ℝ) : Set ℝ) :=
            mk_le_mk_of_subset (fun y hy ↦ by
              by_cases h : y ∈ range ((↑) : ℚ → ℝ)
              · exact Or.inr h
              · exact Or.inl ⟨hy, h⟩)
        _ ≤ #(R \ range ((↑) : ℚ → ℝ) : Set ℝ) + #(range ((↑) : ℚ → ℝ)) := mk_union_le _ _
        _ < continuum := add_lt_of_lt aleph0_le_continuum hlt hQ
    exact this.ne hR

/-- Every initial segment `Iic a` has fewer than continuum many elements. -/
theorem cardinal_Iic_lt (a : Index) : #(Iic a) < continuum := by
  rw [← insert_Iio]
  exact mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_le_continuum (cardinal_initial a))

/-- The points available at a stage: those of the earlier stages, below a given stage. -/
def prevSet (K : Set ℝ) {a : Index} (old : ∀ b, b < a → ℝ) (b : Index) : Set ℝ :=
  K ∪ {y | ∃ c, ∃ hc : c < a, c < b ∧ old c hc = y}

section Recursion

variable (K : Set ℝ) (st : Index → Set ℝ → Set ℝ × Set ℝ)

/-- The step of the recursion: a point outside `K` and outside a set of size below continuum. -/
theorem exists_step (hK : ∀ G, IsGδ G → K ⊆ G → Gᶜ.Countable) (hKc : #(Kᶜ : Set ℝ) = continuum)
    (hst : ∀ a A, K ⊆ A → IsGδ (st a A).1 ∧ A ⊆ (st a A).1 ∧ (st a A).2.Countable)
    (a : Index) (old : ∀ b, b < a → ℝ) :
    ∃ x, x ∉ K ∧ (∀ b ≤ a, x ∈ (st b (prevSet K old b)).1 ∧ x ∉ (st b (prevSet K old b)).2) ∧
      ∀ c (hc : c < a), x ≠ old c hc := by
  let M : Set ℝ := (⋃ b : Iic a, ((st b (prevSet K old b)).1ᶜ ∪ (st b (prevSet K old b)).2)) ∪
    range (fun c : Iio a ↦ old c c.property)
  have hKp (b : Index) : K ⊆ prevSet K old b := subset_union_left
  have hcount (b : Index) :
      #(((st b (prevSet K old b)).1ᶜ ∪ (st b (prevSet K old b)).2 : Set ℝ)) ≤ ℵ₀ := by
    obtain ⟨hG, hAG, hT⟩ := hst b _ (hKp b)
    exact mk_le_aleph0_iff.mpr ((hK _ hG ((hKp b).trans hAG)).union hT).to_subtype
  have hM : #M < continuum := by
    refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum ?_
      (mk_range_le.trans_lt (cardinal_initial a)))
    calc _ ≤ Cardinal.sum (fun b : Iic a ↦
          #(((st b (prevSet K old b)).1ᶜ ∪ (st b (prevSet K old b)).2 : Set ℝ))) :=
          mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Iic a ↦ ℵ₀) := sum_le_sum _ _ fun b ↦ hcount b
      _ = #(Iic a) * ℵ₀ := by rw [sum_const, lift_id, lift_aleph0]
      _ < continuum := mul_lt_of_lt aleph0_le_continuum (cardinal_Iic_lt a)
          aleph0_lt_continuum
  obtain ⟨x, hxK, hxM⟩ := exists_outside hKc hM
  refine ⟨x, hxK, fun b hb ↦ ?_, fun c hc he ↦ hxM (Or.inr ⟨⟨c, hc⟩, he.symm⟩)⟩
  have h := fun h' ↦ hxM (Or.inl (mem_iUnion.mpr ⟨⟨b, hb⟩, h'⟩))
  simp only [mem_union, mem_compl_iff] at h
  tauto

/-- The transfinite construction: a set `X ⊇ K` that, for each stage `a`, is a proper
enlargement of some `A ⊇ K` inside the prescribed `G_δ` set and avoiding the prescribed
countable set. -/
theorem exists_construction (hK : ∀ G, IsGδ G → K ⊆ G → Gᶜ.Countable)
    (hKc : #(Kᶜ : Set ℝ) = continuum)
    (hst : ∀ a A, K ⊆ A → IsGδ (st a A).1 ∧ A ⊆ (st a A).1 ∧ (st a A).2.Countable ∧
      Disjoint A (st a A).2) :
    ∃ X : Set ℝ, K ⊆ X ∧ ∀ a, ∃ A, K ⊆ A ∧ A ⊆ X ∧ (∃ x ∈ X, x ∉ A) ∧ X ⊆ (st a A).1 ∧
      Disjoint X (st a A).2 := by
  have hst' : ∀ a A, K ⊆ A → IsGδ (st a A).1 ∧ A ⊆ (st a A).1 ∧ (st a A).2.Countable :=
    fun a A h ↦ ⟨(hst a A h).1, (hst a A h).2.1, (hst a A h).2.2.1⟩
  let x : Index → ℝ := wellFounded_lt.fix fun a old ↦ (exists_step K st hK hKc hst' a old).choose
  have hx (a : Index) : x a = (exists_step K st hK hKc hst' a (fun b _ ↦ x b)).choose := by
    simp only [x]; rw [WellFounded.fix_eq]
  let A (b : Index) : Set ℝ := K ∪ x '' Iio b
  have hprev {a b : Index} (hb : b ≤ a) : prevSet K (fun c (_ : c < a) ↦ x c) b = A b := by
    ext y
    simp only [prevSet, A, mem_union, mem_ofPred_eq, mem_image, mem_Iio]
    constructor
    · rintro (h | ⟨c, _, hcb, rfl⟩)
      · exact Or.inl h
      · exact Or.inr ⟨c, hcb, rfl⟩
    · rintro (h | ⟨c, hcb, rfl⟩)
      · exact Or.inl h
      · exact Or.inr ⟨c, hcb.trans_le hb, hcb, rfl⟩
  have hspec (a : Index) : x a ∉ K ∧ (∀ b ≤ a, x a ∈ (st b (A b)).1 ∧ x a ∉ (st b (A b)).2) ∧
      ∀ c < a, x a ≠ x c := by
    have h := (exists_step K st hK hKc hst' a (fun b _ ↦ x b)).choose_spec
    rw [← hx] at h
    refine ⟨h.1, fun b hb ↦ ?_, fun c hc ↦ h.2.2 c hc⟩
    rw [← hprev hb]
    exact h.2.1 b hb
  refine ⟨K ∪ range x, subset_union_left, fun a ↦ ⟨A a, subset_union_left, ?_, ?_, ?_, ?_⟩⟩
  · exact union_subset_union_right _ (image_subset_range _ _)
  · refine ⟨x a, Or.inr ⟨a, rfl⟩, ?_⟩
    rintro (h | ⟨c, hc, he⟩)
    · exact (hspec a).1 h
    · exact (hspec a).2.2 c hc he.symm
  · obtain ⟨_, hAG, _, _⟩ := hst a (A a) subset_union_left
    rintro y (hy | ⟨b, rfl⟩)
    · exact hAG (Or.inl hy)
    · rcases lt_or_ge b a with hba | hab
      · exact hAG (Or.inr ⟨b, hba, rfl⟩)
      · exact ((hspec b).2.1 a hab).1
  · obtain ⟨_, _, _, hAT⟩ := hst a (A a) subset_union_left
    rw [disjoint_left]
    rintro y (hy | ⟨b, rfl⟩)
    · exact disjoint_left.mp hAT (Or.inl hy)
    · rcases lt_or_ge b a with hba | hab
      · exact disjoint_left.mp hAT (Or.inr ⟨b, hba, rfl⟩)
      · exact ((hspec b).2.1 a hab).2

end Recursion

/-- There is a set `X ⊆ ℝ` containing the rationals for which no code `c` with
`ℚ ⊆ range c.d ⊆ X` is good. -/
theorem exists_space : ∃ X : Set ℝ, range ((↑) : ℚ → ℝ) ⊆ X ∧ ∀ c : Code,
    range c.d ⊆ X → range ((↑) : ℚ → ℝ) ⊆ range c.d → ¬ Good c X := by
  classical
  obtain ⟨K, hQK, hK, hKc⟩ := exists_kernel
  have hKd : ∀ A, K ⊆ A → Dense A := fun A hA ↦
    Rat.denseRange_cast.mono (hQK.trans hA)
  have hcode : Nonempty Code :=
    ⟨⟨fun _ ↦ 0, fun _ ↦ ∅, ∅, MeasurableSet.empty⟩⟩
  have hcard : #Code ≤ #Index := by rw [cardinal_index]; exact cardinal_code_le
  obtain ⟨e⟩ := hcard
  let enum := Function.invFun e
  have hon : Function.Surjective enum := (Function.leftInverse_invFun e.injective).surjective
  let st (a : Index) (A : Set ℝ) : Set ℝ × Set ℝ :=
    if h : Dense A then ((stage (enum a) h).choose, (stage (enum a) h).choose_spec.choose)
    else (univ, ∅)
  have hst (a : Index) (A : Set ℝ) (hA : K ⊆ A) : st a A =
      ((stage (enum a) (hKd A hA)).choose, (stage (enum a) (hKd A hA)).choose_spec.choose) := by
    simp only [st, hKd A hA, dite_true]
  obtain ⟨X, hKX, hX⟩ := exists_construction K st (fun G hG hKG ↦
    compl_countable_of_kernel hK hG hKG) hKc (fun a A hA ↦ by
      rw [hst a A hA]
      exact ⟨(stage (enum a) (hKd A hA)).choose_spec.choose_spec.1,
        (stage (enum a) (hKd A hA)).choose_spec.choose_spec.2.1,
        (stage (enum a) (hKd A hA)).choose_spec.choose_spec.2.2.1,
        (stage (enum a) (hKd A hA)).choose_spec.choose_spec.2.2.2.1⟩)
  refine ⟨X, hQK.trans hKX, fun c hdX hQd ↦ ?_⟩
  obtain ⟨a, rfl⟩ := hon c
  obtain ⟨A, hKA, hAX, hnew, hXG, hXT⟩ := hX a
  rw [hst a A hKA] at hXG hXT
  exact (stage (enum a) (hKd A hKA)).choose_spec.choose_spec.2.2.2.2 X hAX hXG hXT hnew hdX hQd

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

end

end _Consolidated_007

-- Source: TbeOp3453/Fusion.lean
section _Consolidated_008

/-!
# A back-and-forth construction in `ℕ → ℕ → Bool`

Let `P ⊆ Z = ℕ → ℕ → Bool` be closed under moves and *countably controlled*: for every countable
`D ⊆ P` there are countably many closed sets, each disjoint from `D`, covering the complement of
`P`. Then for any two countable dense subsets `A`, `B` of `Z` contained in `P` there is a
homeomorphism `h` of `Z` with `h '' P = P` and `h '' A = B`.

This is the statement of Medini's Theorem 7.3 for the h-homogeneous embedding given by moves; the
proof here replaces his Knaster–Reichbach systems by a sequence of homeomorphisms converging
coordinatewise. At each stage we keep a homeomorphism `e` and a closed set `L` on which `e` is
final, with `x ∈ P ↔ e x ∈ P` and `x ∈ A ↔ e x ∈ B` on `L`. Closed sets of the control family are
added to `L` after refitting `e` off `L` (so that near the new points `e` is a move, which
preserves `P` and the countable move-closure of `A ∪ B`); points of `A` are matched with points of
`B` by a flip of finitely many entries inside a small uniform neighbourhood; both steps are
applied to the inverse as well. Points never frozen are sent into the complement of every
control set, hence into `P`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

/-! ### Flipping entries inside a uniform neighbourhood -/

/-- Add the pattern `p + b` (entrywise exclusive or) to the points of `U N p`. -/
def flipOn (N : ℕ) (p b : Z) (z : Z) : Z :=
  fun i j ↦ xor (z i j) ((U N p).boolIndicator z && xor (p i j) (b i j))

theorem flipOn_of_not_mem {N : ℕ} {p b z : Z} (hz : z ∉ U N p) : flipOn N p b z = z := by
  funext i j
  simp only [flipOn, boolIndicator, hz, ↓reduceIte, Bool.false_and, Bool.bne_false]

theorem flipOn_mem {N : ℕ} {p b z : Z} (hb : b ∈ U N p) (hz : z ∈ U N p) :
    flipOn N p b z ∈ U N p := by
  intro i hi j hj
  simp only [flipOn, hz i hi j hj, boolIndicator, hz, ↓reduceIte, hb i hi j hj, bne_self_eq_false,
      Bool.and_false, Bool.bne_false]

theorem flipOn_flipOn {N : ℕ} {p b : Z} (hb : b ∈ U N p) (z : Z) :
    flipOn N p b (flipOn N p b z) = z := by
  by_cases hz : z ∈ U N p
  · funext i j
    simp only [flipOn, boolIndicator, hz, ↓reduceIte, Bool.true_and, flipOn_mem hb hz,
        Bool.bne_self_right]
  · rw [flipOn_of_not_mem hz, flipOn_of_not_mem hz]

theorem flipOn_self (N : ℕ) (p b : Z) : flipOn N p b p = b := by
  funext i j
  simp only [flipOn, boolIndicator, mem_U_self, ↓reduceIte, Bool.true_and, Bool.bne_self_left]

theorem continuous_flipOn (N : ℕ) (p b : Z) : Continuous (flipOn N p b) := by
  have hI : Continuous (U N p).boolIndicator :=
    (continuous_boolIndicator_iff_isClopen _).2 (isClopen_U N p)
  refine continuous_pi fun i ↦ continuous_pi fun j ↦ ?_
  have hc : Continuous fun q : Bool × Bool ↦ xor q.1 (q.2 && xor (p i j) (b i j)) :=
    continuous_of_discreteTopology
  exact hc.comp (((continuous_apply j).comp (continuous_apply i)).prodMk hI)

/-- The flip as a homeomorphism. -/
def flipHomeo (N : ℕ) (p b : Z) (hb : b ∈ U N p) : Z ≃ₜ Z where
  toFun := flipOn N p b
  invFun := flipOn N p b
  left_inv := flipOn_flipOn hb
  right_inv := flipOn_flipOn hb
  continuous_toFun := continuous_flipOn N p b
  continuous_invFun := continuous_flipOn N p b

/-! ### Stages -/

variable {P A B : Set Z}

/-- A stage of the construction: a homeomorphism and a closed set on which it is final. -/
structure Stage (P A B : Set Z) where
  /-- The current homeomorphism. -/
  e : Z ≃ₜ Z
  /-- The frozen set. -/
  L : Set Z
  closed : IsClosed L
  hP : ∀ x ∈ L, (x ∈ P ↔ e x ∈ P)
  hAB : ∀ x ∈ L, (x ∈ A ↔ e x ∈ B)

/-- `t` extends `s` at depth `n`. -/
structure Extends (n : ℕ) (s t : Stage P A B) : Prop where
  sub : s.L ⊆ t.L
  eq : ∀ x ∈ s.L, t.e x = s.e x
  near : ∀ x, t.e x ∈ U n (s.e x)
  near_symm : ∀ y, t.e.symm y ∈ U n (s.e.symm y)

theorem Extends.refl (n : ℕ) (s : Stage P A B) : Extends n s s :=
  ⟨subset_rfl, fun _ _ ↦ rfl, fun _ ↦ mem_U_self _ _, fun _ ↦ mem_U_self _ _⟩

theorem Extends.trans {n : ℕ} {s t u : Stage P A B} (h₁ : Extends n s t) (h₂ : Extends n t u) :
    Extends n s u :=
  ⟨h₁.sub.trans h₂.sub, fun x hx ↦ (h₂.eq x (h₁.sub hx)).trans (h₁.eq x hx),
    fun x ↦ mem_U_trans (h₁.near x) (h₂.near x),
    fun y ↦ mem_U_trans (h₁.near_symm y) (h₂.near_symm y)⟩

theorem Extends.image_subset {n : ℕ} {s t : Stage P A B} (h : Extends n s t) :
    s.e '' s.L ⊆ t.e '' t.L := by
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨x, h.sub hx, h.eq x hx⟩

/-- The inverse stage. -/
def Stage.flip (s : Stage P A B) : Stage P B A where
  e := s.e.symm
  L := s.e '' s.L
  closed := s.e.isClosedMap _ s.closed
  hP := by
    rintro _ ⟨x, hx, rfl⟩
    rw [s.e.symm_apply_apply]
    exact (s.hP x hx).symm
  hAB := by
    rintro _ ⟨x, hx, rfl⟩
    rw [s.e.symm_apply_apply]
    exact (s.hAB x hx).symm

theorem Extends.flip {n : ℕ} {s t : Stage P A B} (h : Extends n s t) :
    Extends n s.flip t.flip := by
  refine ⟨h.image_subset, ?_, h.near_symm, h.near⟩
  rintro _ ⟨x, hx, rfl⟩
  change t.e.symm (s.e x) = s.e.symm (s.e x)
  have h' := t.e.symm_apply_apply x
  rw [h.eq x hx] at h'
  rw [h', s.e.symm_apply_apply]

theorem Extends.of_flip_flip {n : ℕ} {s : Stage P A B} {t : Stage P A B}
    (h : Extends n s.flip.flip t) : Extends n s t := by
  have hL : s.flip.flip.L = s.L := s.e.symm_image_image s.L
  have he : ∀ x, s.flip.flip.e x = s.e x := fun _ ↦ rfl
  refine ⟨hL ▸ h.sub, fun x hx ↦ ?_, fun x ↦ ?_, fun y ↦ ?_⟩
  · rw [h.eq x (hL ▸ hx), he]
  · rw [← he]; exact h.near x
  · exact h.near_symm y

/-! ### The steps -/

section Steps

variable {D : Set Z} (hPm : ∀ qs ps z, z ∈ P → move qs ps z ∈ P)
  (hDm : ∀ qs ps z, z ∈ D → move qs ps z ∈ D)

include hPm hDm

/-- Freeze a closed set disjoint from the move-closed set `D ⊇ A ∪ B`. -/
theorem exists_freeze (hAD : A ⊆ D) (hBD : B ⊆ D) (s : Stage P A B) (n : ℕ) {K : Set Z}
    (hK : IsClosed K) (hKD : Disjoint K D) : ∃ t, Extends n s t ∧ K ⊆ t.L := by
  obtain ⟨e', h₁, h₂, h₃, h₄⟩ := exists_refit s.e s.closed n
  have hnew : ∀ x ∈ K, x ∉ s.L → (x ∈ P ↔ e' x ∈ P) ∧ (x ∈ A ↔ e' x ∈ B) := by
    intro x hxK hxL
    obtain ⟨qs, ps, hx, hex⟩ := h₄ x hxL
    have hback : move ps qs (e' x) = x := by rw [hex, move_move hx]
    refine ⟨⟨fun h ↦ hex ▸ hPm qs ps x h, fun h ↦ hback ▸ hPm ps qs _ h⟩, ?_⟩
    have hxD : x ∉ D := disjoint_left.1 hKD hxK
    refine ⟨fun h ↦ absurd (hAD h) hxD, fun h ↦ ?_⟩
    exact absurd (hback ▸ hDm ps qs _ (hBD h)) hxD
  refine ⟨⟨e', s.L ∪ K, s.closed.union hK, ?_, ?_⟩, ⟨subset_union_left, h₁, h₂, h₃⟩,
    subset_union_right⟩
  · intro x hx
    by_cases hxL : x ∈ s.L
    · rw [h₁ x hxL]; exact s.hP x hxL
    · exact (hnew x (hx.resolve_left hxL) hxL).1
  · intro x hx
    by_cases hxL : x ∈ s.L
    · rw [h₁ x hxL]; exact s.hAB x hxL
    · exact (hnew x (hx.resolve_left hxL) hxL).2

/-- Freeze a closed set on the image side. -/
theorem exists_freeze_image (hAD : A ⊆ D) (hBD : B ⊆ D) (s : Stage P A B) (n : ℕ)
    {K : Set Z} (hK : IsClosed K) (hKD : Disjoint K D) :
    ∃ t, Extends n s t ∧ K ⊆ t.e '' t.L := by
  obtain ⟨t, ht, hKt⟩ := exists_freeze hPm hDm hBD hAD s.flip n hK hKD
  refine ⟨t.flip, ht.flip.of_flip_flip, ?_⟩
  change K ⊆ t.e.symm '' (t.e '' t.L)
  rw [show t.e.symm '' (t.e '' t.L) = t.L from t.e.symm_image_image t.L]
  exact hKt

end Steps

/-- Match a point of `A` with a point of `B`. -/
theorem exists_forth (hA : A ⊆ P) (hB : B ⊆ P) (hBd : Dense B) (s : Stage P A B) (n : ℕ)
    {a : Z} (ha : a ∈ A) : ∃ t, Extends n s t ∧ a ∈ t.L := by
  by_cases haL : a ∈ s.L
  · exact ⟨s, Extends.refl n s, haL⟩
  have hO : IsOpen ((s.e '' s.L)ᶜ ∩ s.e.symm ⁻¹' U n a) :=
    (s.e.isClosedMap _ s.closed).isOpen_compl.inter ((isOpen_U n a).preimage s.e.symm.continuous)
  have hea : s.e a ∈ (s.e '' s.L)ᶜ ∩ s.e.symm ⁻¹' U n a := by
    refine ⟨fun ⟨x, hx, hxa⟩ ↦ haL (s.e.injective hxa ▸ hx), ?_⟩
    rw [mem_preimage, s.e.symm_apply_apply]
    exact mem_U_self _ _
  obtain ⟨N, hN⟩ := exists_U_subset hO hea
  set N' := max N n
  have hW : U N' (s.e a) ⊆ (s.e '' s.L)ᶜ ∩ s.e.symm ⁻¹' U n a :=
    (U_mono (le_max_left _ _) _).trans hN
  obtain ⟨b, hbW, hbB⟩ := hBd.inter_open_nonempty _ (isOpen_U N' (s.e a))
    ⟨_, mem_U_self _ _⟩
  let τ := flipHomeo N' (s.e a) b hbW
  have hτ : ∀ z, τ z = flipOn N' (s.e a) b z := fun _ ↦ rfl
  have hτs : ∀ z, τ.symm z = flipOn N' (s.e a) b z := fun _ ↦ rfl
  have hfix : ∀ x ∈ s.L, τ (s.e x) = s.e x := fun x hx ↦
    flipOn_of_not_mem fun h ↦ (hW h).1 ⟨x, hx, rfl⟩
  have hab : τ (s.e a) = b := flipOn_self _ _ _
  have hcl : IsClosed (insert a s.L) := by
    rw [insert_eq]
    exact isClosed_singleton.union s.closed
  refine ⟨⟨s.e.trans τ, insert a s.L, hcl, ?_, ?_⟩, ⟨subset_insert _ _, ?_, ?_, ?_⟩,
    mem_insert _ _⟩
  · rintro x (rfl | hx)
    · change x ∈ P ↔ τ (s.e x) ∈ P
      rw [hab]
      exact ⟨fun _ ↦ hB hbB, fun _ ↦ hA ha⟩
    · change x ∈ P ↔ τ (s.e x) ∈ P
      rw [hfix x hx]
      exact s.hP x hx
  · rintro x (rfl | hx)
    · change x ∈ A ↔ τ (s.e x) ∈ B
      rw [hab]
      exact ⟨fun _ ↦ hbB, fun _ ↦ ha⟩
    · change x ∈ A ↔ τ (s.e x) ∈ B
      rw [hfix x hx]
      exact s.hAB x hx
  · exact fun x hx ↦ hfix x hx
  · intro x
    change τ (s.e x) ∈ U n (s.e x)
    rw [hτ]
    by_cases hx : s.e x ∈ U N' (s.e a)
    · have h₁ := U_mono (le_max_right N n) _ (flipOn_mem hbW hx)
      exact mem_U_trans (mem_U_comm.1 (U_mono (le_max_right N n) _ hx)) h₁
    · rw [flipOn_of_not_mem hx]
      exact mem_U_self _ _
  · intro y
    change s.e.symm (τ.symm y) ∈ U n (s.e.symm y)
    rw [hτs]
    by_cases hy : y ∈ U N' (s.e a)
    · have h₁ : s.e.symm (flipOn N' (s.e a) b y) ∈ U n a := (hW (flipOn_mem hbW hy)).2
      have h₂ : s.e.symm y ∈ U n a := (hW hy).2
      exact mem_U_trans (mem_U_comm.1 h₂) h₁
    · rw [flipOn_of_not_mem hy]
      exact mem_U_self _ _

/-- Match a point of `B` with a point of `A`. -/
theorem exists_back (hA : A ⊆ P) (hB : B ⊆ P) (hAd : Dense A) (s : Stage P A B) (n : ℕ)
    {b : Z} (hb : b ∈ B) : ∃ t, Extends n s t ∧ b ∈ t.e '' t.L := by
  obtain ⟨t, ht, hbt⟩ := exists_forth hB hA hAd s.flip n hb
  refine ⟨t.flip, ht.flip.of_flip_flip, ?_⟩
  change b ∈ t.e.symm '' (t.e '' t.L)
  rw [show t.e.symm '' (t.e '' t.L) = t.L from t.e.symm_image_image t.L]
  exact hbt

/-! ### Coordinatewise limits -/

theorem stable {f : ℕ → Z → Z} (hf : ∀ k x, f (k + 1) x ∈ U k (f k x)) (x : Z) (i j : ℕ) :
    ∀ m, max i j + 1 ≤ m → f m x i j = f (max i j + 1) x i j := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    rw [← ih]
    exact hf m x i (by omega) j (by omega)

/-- The coordinatewise limit of a sequence of homeomorphisms whose coordinates, and those of their
inverses, settle uniformly. -/
theorem exists_limit (f : ℕ → Z ≃ₜ Z) (hf : ∀ k x, f (k + 1) x ∈ U k (f k x))
    (hfs : ∀ k y, (f (k + 1)).symm y ∈ U k ((f k).symm y)) :
    ∃ h : Z ≃ₜ Z, ∀ x i j m, max i j + 1 ≤ m → h x i j = f m x i j := by
  let F (g : ℕ → Z ≃ₜ Z) (x : Z) : Z := fun i j ↦ g (max i j + 1) x i j
  have hcont (g : ℕ → Z ≃ₜ Z) : Continuous (F g) :=
    continuous_pi fun i ↦ continuous_pi fun j ↦
      (continuous_apply j).comp ((continuous_apply i).comp (g _).continuous)
  -- `F g` inverts `F (symm ∘ g)` when both settle
  have hinv : ∀ g : ℕ → Z ≃ₜ Z, (∀ k x, g (k + 1) x ∈ U k (g k x)) →
      (∀ k y, (g (k + 1)).symm y ∈ U k ((g k).symm y)) →
      ∀ y, F g (F (fun k ↦ (g k).symm) y) = y := by
    intro g hg hgs y
    funext i j
    set N := max i j + 1
    obtain ⟨M, hM⟩ := exists_U_subset
      ((isOpen_discrete {g N (F (fun k ↦ (g k).symm) y) i j}).preimage
        ((continuous_apply j).comp ((continuous_apply i).comp (g N).continuous)))
      (mem_singleton _)
    have hclose : (g (max M N)).symm y ∈ U M (F (fun k ↦ (g k).symm) y) := by
      intro i' hi' j' hj'
      exact stable (f := fun k ↦ (g k).symm) hgs y i' j' _ (by omega)
    have h₁ := hM hclose
    simp only [mem_preimage, mem_singleton_iff, Function.comp_apply] at h₁
    change g N (F (fun k ↦ (g k).symm) y) i j = y i j
    rw [← h₁, ← stable (f := fun k ↦ g k) hg _ i j (max M N) (le_max_right _ _),
      Homeomorph.apply_symm_apply]
  have hsymm : ∀ k, ((fun k ↦ (f k).symm) k).symm = f k := fun k ↦ Homeomorph.symm_symm _
  let h : Z ≃ₜ Z :=
    { toFun := F f
      invFun := F fun k ↦ (f k).symm
      left_inv := fun x ↦ by
        have := hinv (fun k ↦ (f k).symm) hfs (by simpa only [hsymm] using hf) x
        simpa only [hsymm] using this
      right_inv := hinv f hf hfs
      continuous_toFun := hcont f
      continuous_invFun := hcont fun k ↦ (f k).symm }
  exact ⟨h, fun x i j m hm ↦ (stable (f := fun k ↦ f k) hf x i j m hm).symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3453

end

end _Consolidated_008

-- Source: TbeOp5269/Space.lean
section _Consolidated_009

/-!
# A ray compactification with an ordinally ordered remainder

The closure of the ray graph is compact. Deleting its all-zero endpoint leaves a
locally compact, separable, connected space with a closed remainder whose
coordinate cuts run through the countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped NNReal OnePoint

namespace TopologyByExample.RayCompactification

/-- The product in which the ray graph is compactified. -/
abbrev Ambient := OnePoint ℝ≥0 × (OmegaOne → unitInterval)

private def ramps (t : ℝ≥0) : OmegaOne → unitInterval := fun a ↦ ramp a t

private theorem continuous_ramps : Continuous ramps :=
  continuous_pi fun a ↦ (lipschitz_ramp a).continuous

/-- The ray graph in the ambient product. -/
def graph (t : ℝ≥0) : Ambient := (t, ramps t)

private theorem continuous_graph : Continuous graph :=
  OnePoint.isOpenEmbedding_coe.continuous.prodMk continuous_ramps

/-- The compactification endpoint removed from the final space. -/
def omitted : Ambient := (∞, fun _ ↦ 0)

/-- The compact closure of the graph. -/
abbrev Compactification := closure (range graph)

/-- The graph compactification with the all-zero remainder point removed. -/
abbrev Space := {p : Compactification // p.val ≠ omitted}

/-- Inclusion of the punctured compactification into the ambient product. -/
def ambient (p : Space) : Ambient := p.val.val

private theorem ambient_embedding : IsEmbedding ambient :=
  IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal

private theorem ambient_continuous : Continuous ambient := ambient_embedding.continuous

instance : CompactSpace Compactification :=
  isCompact_iff_compactSpace.1 (isClosed_closure.isCompact)

private theorem open_puncture : IsOpen ({p : Compactification | p.val ≠ omitted}) :=
  (isClosed_singleton.preimage continuous_subtypeVal).isOpen_compl

instance : LocallyCompactSpace Space :=
  open_puncture.isOpenEmbedding_subtypeVal.locallyCompactSpace

/-- The dense ray in the punctured compactification. -/
def ray (t : ℝ≥0) : Space :=
  ⟨⟨graph t, subset_closure (mem_range_self t)⟩, fun h ↦
    OnePoint.coe_ne_infty t (congrArg Prod.fst h)⟩

private theorem ray_continuous : Continuous ray :=
  (continuous_graph.subtype_mk _).subtype_mk _

private theorem isEmbedding_graph_ray : IsEmbedding graph :=
  .of_comp continuous_graph continuous_fst OnePoint.isOpenEmbedding_coe.isEmbedding

private theorem ray_embedding : IsEmbedding ray :=
  (IsEmbedding.of_comp_iff ambient_embedding).1 isEmbedding_graph_ray

private theorem ray_dense : DenseRange ray := by
  intro p
  rw [ambient_embedding.isInducing.closure_eq_preimage_closure_image]
  have he : ambient '' range ray = range graph := by
    rw [← range_comp]
    rfl
  rw [he]
  exact p.val.property

private theorem coe_fst_mem_closure_range_graph {t : ℝ≥0} {v : OmegaOne → unitInterval}
    (h : ((t : OnePoint ℝ≥0), v) ∈ closure (range graph)) : v = ramps t := by
  let j : ℝ≥0 × (OmegaOne → unitInterval) → Ambient := Prod.map (↑) id
  have hj : IsOpenEmbedding j := OnePoint.isOpenEmbedding_coe.prodMap IsOpenEmbedding.id
  have hh : (t, v) ∈ j ⁻¹' closure (range graph) := h
  rw [hj.isOpenMap.preimage_closure_eq_closure_preimage hj.continuous] at hh
  have he : j ⁻¹' range graph = {p | p.2 = ramps p.1} := by
    ext p
    change (∃ a, graph a = j p) ↔ p.2 = ramps p.1
    constructor
    · rintro ⟨s, hs⟩
      have hs₁ : s = p.1 := OnePoint.coe_injective (congrArg Prod.fst hs)
      have hs₂ : p.2 = ramps s := (congrArg Prod.snd hs).symm
      rwa [hs₁] at hs₂
    · intro hp
      exact ⟨p.1, Prod.ext rfl hp.symm⟩
  have hclosed : IsClosed {p : ℝ≥0 × (OmegaOne → unitInterval) | p.2 = ramps p.1} :=
    isClosed_eq continuous_snd (continuous_ramps.comp continuous_fst)
  rwa [he, hclosed.closure_eq] at hh

private theorem range_ray_eq : range ray = {p : Space | (ambient p).1 ≠ ∞} := by
  ext p
  rcases p with ⟨⟨⟨x, v⟩, hp⟩, hne⟩
  induction x using OnePoint.rec with
  | infty =>
    exact ⟨by rintro ⟨s, h⟩; exact (OnePoint.coe_ne_infty s (congrArg (Prod.fst ∘ ambient) h)).elim,
      fun h ↦ (h rfl).elim⟩
  | coe t =>
    obtain rfl := coe_fst_mem_closure_range_graph hp
    exact ⟨fun _ ↦ OnePoint.coe_ne_infty t, fun _ ↦ ⟨t, rfl⟩⟩

private theorem open_range_ray : IsOpen (range ray) := by
  rw [range_ray_eq]
  exact (isClosed_singleton.preimage (continuous_fst.comp ambient_continuous)).isOpen_compl

private theorem ray_openEmbedding : IsOpenEmbedding ray :=
  ⟨ray_embedding, open_range_ray⟩

private theorem remainder_fst {p : Space} (hp : p ∉ range ray) : (ambient p).1 = ∞ := by
  by_contra h
  exact hp (range_ray_eq.symm ▸ h)

private theorem tail_tendsto :
    Tendsto ((↑) : ℝ≥0 → OnePoint ℝ≥0) atTop (𝓝 ∞) := by
  simpa only [coclosedCompact_eq_cocompact, cocompact_eq_atTop] using
    (OnePoint.tendsto_coe_infty (X := ℝ≥0))

private def cut (a : OmegaOne) : OmegaOne → unitInterval := fun b ↦ if a ≤ b then 1 else 0

private theorem tendsto_sample (a : OmegaOne) :
    Tendsto (graph ∘ rampSample a) atTop (𝓝 (∞, cut a)) := by
  refine (tail_tendsto.comp (tendsto_rampSample_atTop a)).prodMk_nhds (tendsto_pi_nhds.2 fun b ↦ ?_)
  apply tendsto_const_nhds.congr'
  rcases lt_trichotomy b a with h | h | h
  · simp only [cut, ite_eq_right (not_le.2 h)]
    exact (eventually_ramp_rampSample_before h).mono fun _ he ↦ he.symm
  · subst b
    simp only [cut, ite_eq_left le_rfl]
    exact (eventually_ramp_rampSample_self a).mono fun _ he ↦ he.symm
  · simp only [cut, ite_eq_left h.le]
    exact (eventually_ramp_rampSample_after h).mono fun _ he ↦ he.symm

/-- The remainder contains the cut beginning at every countable ordinal. -/
def cutPoint (a : OmegaOne) : Space :=
  ⟨⟨(∞, cut a), mem_closure_of_tendsto (tendsto_sample a)
      (.of_forall fun n ↦ mem_range_self (rampSample a n))⟩, by
    intro h
    have h' := congrArg (fun p : Ambient ↦ p.2 a) h
    change cut a a = 0 at h'
    simp only [cut, Std.le_refl, ↓reduceIte, one_ne_zero] at h'⟩

private theorem cutPoint_coord (a b : OmegaOne) :
    (ambient (cutPoint a)).2 b = if a ≤ b then 1 else 0 := rfl

private theorem ordered_remainder_coords {p : Space} (hp : p ∉ range ray)
    {a b : OmegaOne} (hab : a < b) : (ambient p).2 a = 0 ∨ (ambient p).2 b = 1 := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_ramp_eq_zero_or_eq_one hab)
  let F := graph '' Iic N
  let Q : Set Ambient := {q | q.2 a = 0 ∨ q.2 b = 1}
  have hNc : IsCompact (Iic N) := by
    simpa only [Icc_bot] using (isCompact_Icc (a := (⊥ : ℝ≥0)) (b := N))
  have hF : IsClosed F := (hNc.image continuous_graph).isClosed
  have hQ : IsClosed Q :=
    (isClosed_eq ((continuous_apply a).comp continuous_snd) continuous_const).union
      (isClosed_eq ((continuous_apply b).comp continuous_snd) continuous_const)
  have hcover : range graph ⊆ F ∪ Q := by
    rintro _ ⟨t, rfl⟩
    by_cases h : t ≤ N
    · exact Or.inl ⟨t, h, rfl⟩
    · exact Or.inr (hN t (le_of_not_ge h))
  have h := closure_minimal hcover (hF.union hQ) p.val.property
  refine h.resolve_left ?_
  rintro ⟨t, _, ht⟩
  exact OnePoint.coe_ne_infty t ((congrArg Prod.fst ht).trans (remainder_fst hp))

private theorem remainder_positive_coord {p : Space} (hp : p ∉ range ray) :
    ∃ a : OmegaOne, 0 < (ambient p).2 a := by
  by_contra! h
  apply p.property
  refine Prod.ext (remainder_fst hp) (funext fun a ↦ ?_)
  exact le_antisymm (h a) (unitInterval.nonneg _)

/-- The punctured compactification is connected in the sense of having no nontrivial
clopen sets. -/
theorem preconnectedSpace : PreconnectedSpace Space := ray_dense.preconnectedSpace ray_continuous

/-- The punctured compactification is separable. -/
theorem separableSpace : SeparableSpace Space := ray_dense.separableSpace ray_continuous

/-- No countable family of initial-coordinate neighbourhoods covers the remainder. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro hL
  let U : OmegaOne → Set Space := fun a ↦ range ray ∪ {p | 0 < (ambient p).2 a}
  have hU (a : OmegaOne) : IsOpen (U a) := open_range_ray.union
    (isOpen_lt continuous_const
      ((continuous_apply a).comp (continuous_snd.comp ambient_continuous)))
  have hcov : (univ : Set Space) ⊆ ⋃ a, U a := by
    intro p _
    by_cases hp : p ∈ range ray
    · exact mem_iUnion.2 ⟨⊥, Or.inl hp⟩
    · obtain ⟨a, ha⟩ := remainder_positive_coord hp
      exact mem_iUnion.2 ⟨a, Or.inr ha⟩
  obtain ⟨r, hr, hrcov⟩ := (isLindelof_univ_iff.2 hL).elim_countable_subcover U hU hcov
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hr
  obtain ⟨c, hbc⟩ := exists_gt b
  obtain ⟨a, har, ha⟩ := mem_iUnion₂.1 (hrcov (mem_univ (cutPoint c)))
  rcases ha with h | h
  · exact (range_ray_eq ▸ h) rfl
  · change 0 < (ambient (cutPoint c)).2 a at h
    rw [cutPoint_coord, ite_eq_right (not_le.2 ((hb har).trans_lt hbc))] at h
    exact lt_irrefl _ h

private def radius (x : ℝ≥0) : ℝ := 1 / ((x : ℝ) + 1)

private theorem radius_pos (x : ℝ≥0) : 0 < radius x := by unfold radius; positivity

private theorem radius_le_one (x : ℝ≥0) : radius x ≤ 1 := by
  unfold radius
  have hx : (0 : ℝ) ≤ x := x.property
  exact (div_le_iff₀ (by positivity)).2 (by linarith)

private theorem radius_tendsto {ι : Type*} {a : ι → ℝ≥0} {l : Filter ι} (ha : Tendsto a l atTop) :
    Tendsto (radius ∘ a) l (𝓝 0) := by
  apply Metric.tendsto_nhds.2
  intro ε hε
  let r : ℝ≥0 := ⟨1 / ε, by positivity⟩
  filter_upwards [ha.eventually (eventually_ge_atTop r)] with x hx
  change 1 / ε ≤ (a x : ℝ) at hx
  have h₁ := (div_le_iff₀ hε).1 hx
  rw [Function.comp_apply, Real.dist_0_eq_abs, abs_of_pos (radius_pos (a x))]
  unfold radius
  exact (div_lt_iff₀ (by positivity)).2 (by linarith [mul_add ε (a x : ℝ) 1])

private theorem shrink_inside_ray (A : Set Space) (hA : IsClosed A) (hAr : A ⊆ range ray) :
    ∃ U : Set Space, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ range ray := by
  classical
  let V := ⋃ a ∈ ray ⁻¹' A, Metric.ball a (radius a)
  let U := ray '' V
  have hVo : IsOpen V := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ Metric.isOpen_ball
  refine ⟨U, ray_openEmbedding.isOpenMap _ hVo, ?_, ?_⟩
  · intro p hp
    obtain ⟨t, rfl⟩ := hAr hp
    exact ⟨t, mem_iUnion₂.2 ⟨t, hp, Metric.mem_ball_self (radius_pos t)⟩, rfl⟩
  · intro p hp
    by_contra hpW
    let l := 𝓝[U] p
    let : NeBot l := mem_closure_iff_nhdsWithin_neBot.1 hp
    let t := Function.invFun ray
    have hR (x : U) : ray (t x.val) = x.val := by
      obtain ⟨y, _, hy⟩ := x.property
      exact Function.invFun_eq ⟨y, hy⟩
    have hC (x : U) : ∃ a : ℝ≥0, ray a ∈ A ∧ dist (t x.val) a < radius a := by
      obtain ⟨y, hy, hyx⟩ := x.property
      have hty := ray_embedding.injective ((hR x).trans hyx.symm)
      obtain ⟨a, ha, hya⟩ := mem_iUnion₂.1 hy
      exact ⟨a, ha, hty.symm ▸ hya⟩
    let a (x : Space) : ℝ≥0 := if h : x ∈ U then (hC ⟨x, h⟩).choose else 0
    have hEv : ∀ᶠ x in l, ray (t x) = x ∧ ray (a x) ∈ A ∧ dist (t x) (a x) < radius (a x) := by
      filter_upwards [self_mem_nhdsWithin (s := U) (a := p)] with x hx
      exact ⟨hR ⟨x, hx⟩, by simpa only [a, dite_eq_left hx] using (hC ⟨x, hx⟩).choose_spec⟩
    have hgt : Tendsto (graph ∘ t) l (𝓝 (ambient p)) :=
      ((ambient_continuous.tendsto p).mono_left nhdsWithin_le_nhds).congr'
        (hEv.mono fun x hx ↦ congrArg ambient hx.1.symm)
    have ht : Tendsto t l atTop := by
      rw [← cocompact_eq_atTop, ← coclosedCompact_eq_cocompact,
        ← OnePoint.comap_coe_nhds_infty, tendsto_comap_iff]
      exact remainder_fst hpW ▸ ((continuous_fst.tendsto (ambient p)).comp hgt)
    have ha : Tendsto a l atTop := by
      refine tendsto_atTop.2 fun r ↦ ?_
      filter_upwards [hEv, ht.eventually (eventually_ge_atTop (r + 1))] with x hx hxt
      have hdist := hx.2.2.trans_le (radius_le_one (a x))
      rw [NNReal.dist_eq] at hdist
      have hlt := (abs_lt.1 hdist).2
      have hr : (r : ℝ) + 1 ≤ t x := hxt
      change (r : ℝ) ≤ a x
      linarith
    have hdist : Tendsto (fun x ↦ dist (t x) (a x)) l (𝓝 0) :=
      squeeze_zero' (.of_forall fun _ ↦ dist_nonneg) (hEv.mono fun _ hx ↦ hx.2.2.le)
        (radius_tendsto ha)
    have hcoord (b : OmegaOne) : Tendsto (fun x ↦ ramp b (a x)) l (𝓝 ((ambient p).2 b)) := by
      have hct : Tendsto (fun x ↦ ramp b (t x)) l (𝓝 ((ambient p).2 b)) :=
        (((continuous_apply b).comp continuous_snd).tendsto (ambient p)).comp hgt
      apply hct.congr_dist
      apply squeeze_zero (fun _ ↦ dist_nonneg) _ hdist
      intro x
      simpa only [NNReal.coe_one, one_mul] using (lipschitz_ramp b).dist_le_mul (t x) (a x)
    have hga : Tendsto (graph ∘ a) l (𝓝 (ambient p)) := by
      have hp' : ambient p = (∞, (ambient p).2) := Prod.ext (remainder_fst hpW) rfl
      rw [hp']
      exact (tail_tendsto.comp ha).prodMk_nhds (tendsto_pi_nhds.2 hcoord)
    have hra : Tendsto (ray ∘ a) l (𝓝 p) := ambient_embedding.isInducing.tendsto_nhds_iff.2 hga
    exact hpW (hAr (hA.mem_of_tendsto hra (hEv.mono fun _ hx ↦ hx.2.1)))

private theorem unbounded_remainder_step {A : Set Space}
    (h : ∀ a : OmegaOne, ∃ p ∈ A \ range ray, (ambient p).2 a ≠ 1) (a : OmegaOne) :
    ∃ (b : OmegaOne) (p : Space), a < b ∧ p ∈ A \ range ray ∧
      (ambient p).2 a ≠ 1 ∧ (ambient p).2 b = 1 := by
  obtain ⟨p, hp, hpa⟩ := h a
  obtain ⟨c, hc⟩ := remainder_positive_coord hp.2
  obtain ⟨b, hb⟩ := exists_gt (max a c)
  refine ⟨b, p, (le_max_left _ _).trans_lt hb, hp, hpa, ?_⟩
  exact (ordered_remainder_coords hp.2 ((le_max_right _ _).trans_lt hb)).resolve_left hc.ne'

private theorem bounded_remainder (A B : Set Space) (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint A B) :
    (∃ a : OmegaOne, ∀ p ∈ A \ range ray, (ambient p).2 a = 1) ∨
      ∃ b : OmegaOne, ∀ p ∈ B \ range ray, (ambient p).2 b = 1 := by
  classical
  by_contra! h
  obtain ⟨hA', hB'⟩ := h
  let D (n : ℕ) := if Even n then A else B
  have hstep (n : ℕ) (a : OmegaOne) :
      ∃ (b : OmegaOne) (p : Space), a < b ∧ p ∈ D n \ range ray ∧
        (ambient p).2 a ≠ 1 ∧ (ambient p).2 b = 1 := by
    by_cases hn : Even n
    · simpa only [D, ite_eq_left hn] using unbounded_remainder_step hA' a
    · simpa only [D, ite_eq_right hn] using unbounded_remainder_step hB' a
  choose next pt hnext hpt hlow hhigh using hstep
  let b : ℕ → OmegaOne := Nat.rec ⊥ fun n a ↦ next n a
  let q (n : ℕ) := pt n (b n)
  have hmono : StrictMono b := strictMono_nat_of_lt_succ fun n ↦ hnext n (b n)
  have hq (n : ℕ) : q n ∈ D n \ range ray := hpt n (b n)
  have hbdd : BddAbove (range b) := OmegaOne.bddAbove_of_countable (countable_range b)
  let γ := ⨆ n, b n
  have hbLt (n : ℕ) : b n < γ :=
    (hmono (Nat.lt_succ_self n)).trans_le (le_ciSup hbdd (n + 1))
  have ht : Tendsto q atTop (𝓝 (cutPoint γ)) := by
    apply ambient_embedding.isInducing.tendsto_nhds_iff.2
    change Tendsto (ambient ∘ q) atTop (𝓝 (∞, cut γ))
    have hf : Tendsto (fun n ↦ (ambient (q n)).1) atTop (𝓝 ∞) :=
      tendsto_const_nhds.congr fun n ↦ (remainder_fst (hq n).2).symm
    refine hf.prodMk_nhds (tendsto_pi_nhds.2 fun a ↦ tendsto_const_nhds.congr' ?_)
    by_cases ha : γ ≤ a
    · simp only [cut, ite_eq_left ha]
      refine .of_forall fun n ↦ ?_
      have hn : (ambient (q n)).2 (b (n + 1)) = 1 := hhigh n (b n)
      have hn0 : (ambient (q n)).2 (b (n + 1)) ≠ 0 := by rw [hn]; exact one_ne_zero
      exact ((ordered_remainder_coords (hq n).2 ((hbLt (n + 1)).trans_le ha)).resolve_left hn0).symm
    · obtain ⟨N, hN⟩ := (lt_ciSup_iff hbdd).1 (lt_of_not_ge ha)
      simp only [cut, ite_eq_right ha]
      filter_upwards [eventually_ge_atTop N] with n hn
      have hna := hN.trans_le (hmono.monotone hn)
      exact ((ordered_remainder_coords (hq n).2 hna).resolve_right (hlow n (b n))).symm
  have hAγ : cutPoint γ ∈ A :=
    hA.mem_of_tendsto (ht.comp (StrictMono.tendsto_atTop (φ := fun n : ℕ ↦ 2 * n)
      (fun a b h ↦ by change 2 * a < 2 * b; omega))) (.of_forall fun n ↦ by
        simpa only [Function.comp_apply, D, even_two_mul, ite_eq_left]
          using (hq (2 * n)).1)
  have hBγ : cutPoint γ ∈ B :=
    hB.mem_of_tendsto (ht.comp (StrictMono.tendsto_atTop (φ := fun n : ℕ ↦ 2 * n + 1)
      (fun a b h ↦ by change 2 * a + 1 < 2 * b + 1; omega))) (.of_forall fun n ↦ by
        simpa only [Function.comp_apply, Nat.not_even_bit1, ↓reduceIte, D] using (hq (2 * n + 1)).1)
  exact Set.disjoint_left.1 hd hAγ hBγ

private theorem exists_compact_closed_of_coord_eq_one (a : OmegaOne) :
    ∃ K : Set Space, IsClosed K ∧ IsCompact K ∧ {p | (ambient p).2 a = 1} ⊆ interior K := by
  let T : Set Ambient := {p | (1 / 2 : ℝ) ≤ ((p.2 a : unitInterval) : ℝ)}
  have hcont : Continuous (fun p : Ambient ↦ ((p.2 a : unitInterval) : ℝ)) :=
    continuous_subtypeVal.comp ((continuous_apply a).comp continuous_snd)
  have hT : IsClosed T := isClosed_le continuous_const hcont
  let K := ambient ⁻¹' T
  refine ⟨K, hT.preimage ambient_continuous, ?_, ?_⟩
  · apply ambient_embedding.isInducing.isCompact_iff.2
    have he : ambient '' K = closure (range graph) ∩ T := by
      ext p
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨x.val.property, hx⟩
      · rintro ⟨hp, hpT⟩
        have hn : p ≠ omitted := by
          rintro rfl
          change (1 / 2 : ℝ) ≤ (0 : unitInterval).val at hpT
          norm_num at hpT
        exact ⟨⟨⟨p, hp⟩, hn⟩, hpT, rfl⟩
    rw [he]
    exact (isClosed_closure.inter hT).isCompact
  · let U : Set Space := {p | (1 / 2 : ℝ) < (((ambient p).2 a : unitInterval) : ℝ)}
    have hU : IsOpen U := isOpen_lt continuous_const (hcont.comp ambient_continuous)
    have hUK : U ⊆ K := fun p hp ↦
      show (1 / 2 : ℝ) ≤ (((ambient p).2 a : unitInterval) : ℝ) from
        le_of_lt (show (1 / 2 : ℝ) < (((ambient p).2 a : unitInterval) : ℝ) from hp)
    apply (hU.subset_interior_iff.2 hUK).trans'
    intro p hp
    change (ambient p).2 a = 1 at hp
    change (1 / 2 : ℝ) < (((ambient p).2 a : unitInterval) : ℝ)
    rw [hp]
    norm_num

/-- The punctured compactification is normal. -/
theorem normalSpace : NormalSpace Space := by
  let : NormalSpace (range ray) := ray_embedding.toHomeomorph.normalSpace
  apply normalSpace_of_open_core open_range_ray shrink_inside_ray
  intro A B hA hB hd
  rcases bounded_remainder A B hA hB hd with ⟨a, ha⟩ | ⟨b, hb⟩
  · obtain ⟨K, hK, hKc, hKi⟩ := exists_compact_closed_of_coord_eq_one a
    exact ⟨K, hK, hKc, Or.inl fun p hp ↦ hKi (ha p hp)⟩
  · obtain ⟨K, hK, hKc, hKi⟩ := exists_compact_closed_of_coord_eq_one b
    exact ⟨K, hK, hKc, Or.inr fun p hp ↦ hKi (hb p hp)⟩

end TopologyByExample.RayCompactification

end

end _Consolidated_009
