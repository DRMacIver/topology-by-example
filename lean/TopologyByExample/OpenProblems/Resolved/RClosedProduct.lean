/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.SuccLine
import TopologyByExample.OpenProblems.Resolved.RClosedFilters

/-!
# Products of `R`-closed spaces embed in `R`-closed spaces

Let `X` and `Y` be `R`-closed spaces. We embed `X × Y` as a closed subspace in an `R`-closed space
`Z`. Let `O` be the well-ordered set of a large successor cardinal. The space `Z` is the union of
the open subspace `Ultrafilter X × Y × O`, where `Ultrafilter X` is the Stone–Čech compactification
of the discrete set `X`, and of the set `X × Y`. For open sets `A ⊆ X` and `B ⊆ Y` the points
`(a, b)`, `a ∈ A`, `b ∈ B`, and the points `(p, b, α)` with `A ∈ p`, `b ∈ B` and `β < α` form a
basic open set.

Let `ℱ` be a regular filter on `Z` without an adherent point. The set of all points with `α ≤ β` is
the product of a compact space and `Y`, so the members of `ℱ` contain points with arbitrarily
large `α`. It follows that they contain sets `W × (β, ∞)`, and such sets `W` form a regular filter
on `Ultrafilter X × Y`. It has an adherent point `(p, y)`, and so the members of `ℱ` contain points
`(a, y)` of `X × Y`. The traces on `X × {y}` have an adherent point, as `X` is `R`-closed.

The question of L. Friedler, M. Girou, D. Pettey and J. Porter is whether `X × Y` can be embedded
as a dense subspace in an `R`-closed space; this is not answered here. According to their survey (*A
survey of R-, U-, and CH-closed spaces*, Topology Proc. 17 (1992)) A. Dow and J. Porter proved that
every regular `T₁` space is a subspace of an `R`-closed space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RClosedProduct

open SuccLine RClosedFilters

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {μ : Cardinal.{0}}

variable (X Y μ) in
/-- The open part and the copy of `X × Y`. -/
private inductive Pt
  | low (p : Ultrafilter X) (y : Y) (α : Line μ)
  | top (x : X) (y : Y)

namespace Pt

private def InBox (A : Set X) (B : Set Y) (β : Line μ) : Pt X Y μ → Prop
  | low p y α => A ∈ p ∧ y ∈ B ∧ β < α
  | top x y => x ∈ A ∧ y ∈ B

/-- A basic neighbourhood of the points `(a, b)` with `a ∈ A` and `b ∈ B`. -/
private def box (A : Set X) (B : Set Y) (β : Line μ) : Set (Pt X Y μ) := {z | InBox A B β z}

/-- The open part. -/
private def lo (q : (Ultrafilter X × Y) × Line μ) : Pt X Y μ := low q.1.1 q.1.2 q.2

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem box_mono {A A' : Set X} {B B' : Set Y} {β β' : Line μ} (hA : A ⊆ A') (hB : B ⊆ B')
    (hβ : β' ≤ β) : box A B β ⊆ box A' B' β' := by
  rintro (⟨p, y, α⟩ | ⟨x, y⟩) h
  · exact ⟨mem_of_superset h.1 hA, hB h.2.1, hβ.trans_lt h.2.2⟩
  · exact ⟨hA h.1, hB h.2⟩

private instance : TopologicalSpace (Pt X Y μ) where
  IsOpen U := IsOpen (lo ⁻¹' U) ∧ ∀ x y, top x y ∈ U →
    ∃ A B β, IsOpen A ∧ IsOpen B ∧ x ∈ A ∧ y ∈ B ∧ box A B β ⊆ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ ⟨univ, univ, SuccLine.nonempty.some, isOpen_univ,
    isOpen_univ, trivial, trivial, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun x y h ↦ ?_⟩
    obtain ⟨A, B, β, hA, hB, hx, hy, h1⟩ := hU.2 x y h.1
    obtain ⟨A', B', β', hA', hB', hx', hy', h1'⟩ := hV.2 x y h.2
    exact ⟨A ∩ A', B ∩ B', max β β', hA.inter hA', hB.inter hB', ⟨hx, hx'⟩, ⟨hy, hy'⟩,
      subset_inter ((box_mono inter_subset_left inter_subset_left (le_max_left _ _)).trans h1)
        ((box_mono inter_subset_right inter_subset_right (le_max_right _ _)).trans h1')⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun x y ⟨U, hU, h⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨A, B, β, hA, hB, hx, hy, h1⟩ := (hS U hU).2 x y h
      exact ⟨A, B, β, hA, hB, hx, hy, h1.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_iff {U : Set (Pt X Y μ)} : IsOpen U ↔ IsOpen (lo ⁻¹' U) ∧
    ∀ x y, top x y ∈ U → ∃ A B β, IsOpen A ∧ IsOpen B ∧ x ∈ A ∧ y ∈ B ∧ box A B β ⊆ U := Iff.rfl

private theorem isOpen_box {A : Set X} {B : Set Y} (hA : IsOpen A) (hB : IsOpen B) (β : Line μ) :
    IsOpen (box A B β) := by
  refine isOpen_iff.2 ⟨?_, fun x y h ↦ ⟨A, B, β, hA, hB, h.1, h.2, Subset.rfl⟩⟩
  have : lo ⁻¹' box A B β = ({p | A ∈ p} ×ˢ B) ×ˢ Ioi β := by
    ext ⟨⟨p, y⟩, α⟩
    exact (and_assoc (a := A ∈ p) (b := y ∈ B) (c := β < α)).symm
  rw [this]
  exact ((ultrafilter_isOpen_basic A).prod hB).prod isOpen_Ioi

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem lo_injective : Function.Injective (lo : _ → Pt X Y μ) := by
  rintro ⟨⟨p, y⟩, α⟩ ⟨⟨p', y'⟩, α'⟩ h
  cases h
  rfl

private theorem isOpenEmbedding_lo : IsOpenEmbedding (lo : _ → Pt X Y μ) := by
  refine .of_continuous_injective_isOpenMap ⟨fun U hU ↦ (isOpen_iff.1 hU).1⟩ lo_injective
    fun U hU ↦ isOpen_iff.2 ⟨by rwa [preimage_image_eq _ lo_injective], ?_⟩
  rintro x y ⟨q, -, h⟩
  cases h

/-- A closed set of the open part which is bounded in the last coordinate is closed. -/
private theorem isClosed_lo {T : Set ((Ultrafilter X × Y) × Line μ)} (hT : IsClosed T) {β : Line μ}
    (h : ∀ q ∈ T, q.2 ≤ β) : IsClosed (lo '' T : Set (Pt X Y μ)) := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨?_, fun x y _ ↦ ⟨univ, univ, β, isOpen_univ, isOpen_univ,
    trivial, trivial, ?_⟩⟩)
  · rw [preimage_compl, preimage_image_eq _ lo_injective]
    exact hT.isOpen_compl
  · rintro _ hz ⟨q, hq, rfl⟩
    exact (h q hq).not_gt hz.2.2

private theorem closure_box (A : Set X) (B : Set Y) {β β' : Line μ} (hβ : β' < β) :
    closure (box A B β) ⊆ box (closure A) (closure B) β' := by
  have h1 : IsClosed (box (closure A) (closure B) β' ∩
      {z | ∀ p y α, z = low p y α → A ∈ p ∧ β ≤ α} : Set (Pt X Y μ)) := by
    refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨?_, fun x y hxy ↦ ?_⟩)
    · have : lo ⁻¹' (box (closure A) (closure B) β' ∩
          {z | ∀ p y α, z = low p y α → A ∈ p ∧ β ≤ α} : Set (Pt X Y μ))ᶜ =
          (({p | A ∈ p} ×ˢ closure B) ×ˢ Ici β)ᶜ := by
        ext ⟨⟨p, y⟩, α⟩
        refine not_congr ⟨fun h ↦ ?_, fun h ↦
          ⟨⟨mem_of_superset h.1.1 subset_closure, h.1.2, ?_⟩, ?_⟩⟩
        · obtain ⟨h2, h3⟩ := h.2 p y α rfl
          exact ⟨⟨h2, h.1.2.1⟩, h3⟩
        · exact lt_of_lt_of_le hβ h.2
        · rintro _ _ _ ⟨⟩
          exact ⟨h.1.1, h.2⟩
      rw [this]
      exact (((ultrafilter_isClosed_basic A).prod isClosed_closure).prod isClosed_Ici).isOpen_compl
    · have h2 : ¬ (x ∈ closure A ∧ y ∈ closure B) := fun h2 ↦ hxy ⟨h2, by rintro _ _ _ ⟨⟩⟩
      by_cases hx : x ∈ closure A
      · refine ⟨univ, (closure B)ᶜ, β, isOpen_univ, isClosed_closure.isOpen_compl, trivial,
          fun hy ↦ h2 ⟨hx, hy⟩, ?_⟩
        rintro (⟨p, y, α⟩ | ⟨x, y⟩) h3 h4
        · exact h3.2.1 h4.1.2.1
        · exact h3.2 h4.1.2
      · refine ⟨(closure A)ᶜ, univ, β, isClosed_closure.isOpen_compl, isOpen_univ, hx, trivial, ?_⟩
        rintro (⟨p, y, α⟩ | ⟨x, y⟩) h3 h4
        · exact Ultrafilter.compl_mem_iff_notMem.1 h3.1 h4.1.1
        · exact h3.1 h4.1.1
  refine (closure_minimal ?_ h1).trans inter_subset_left
  refine subset_inter (box_mono subset_closure subset_closure hβ.le) ?_
  rintro _ hz p y α rfl
  exact ⟨hz.1, hz.2.2.le⟩

private theorem regularSpace (hμ : ℵ₀ ≤ μ) [RegularSpace X] [RegularSpace Y] :
    RegularSpace (Pt X Y μ) := by
  refine .of_exists_mem_nhds_isClosed_subset fun z s hs ↦ ?_
  obtain ⟨U, hUs, hU, hzU⟩ := mem_nhds_iff.1 hs
  obtain ⟨p, y, α⟩ | ⟨x, y⟩ := z
  · have h1 : lo ⁻¹' U ∩ Set.univ ×ˢ Iic α ∈ 𝓝 ((p, y), α) :=
      ((isOpen_iff.1 hU).1.inter (isOpen_univ.prod (isOpen_Iic hμ α))).mem_nhds
        ⟨hzU, trivial, mem_Iic.2 le_rfl⟩
    obtain ⟨T, hT, hTc, hTU⟩ := exists_mem_nhds_isClosed_subset h1
    refine ⟨lo '' T, isOpenEmbedding_lo.isOpenMap.image_mem_nhds hT,
      isClosed_lo hTc fun q hq ↦ (hTU hq).2.2, ?_⟩
    rintro _ ⟨q, hq, rfl⟩
    exact hUs (hTU hq).1
  · obtain ⟨A, B, β, hA, hB, hx, hy, h⟩ := (isOpen_iff.1 hU).2 x y hzU
    obtain ⟨A', ⟨hxA, hA'⟩, hAA⟩ := (nhds_basis_opens x).nhds_closure.mem_iff.1 (hA.mem_nhds hx)
    obtain ⟨B', ⟨hyB, hB'⟩, hBB⟩ := (nhds_basis_opens y).nhds_closure.mem_iff.1 (hB.mem_nhds hy)
    obtain ⟨β', hβ⟩ := SuccLine.exists_gt' hμ β
    refine ⟨closure (box A' B' β'), mem_of_superset ((isOpen_box hA' hB' β').mem_nhds ⟨hxA, hyB⟩)
      subset_closure, isClosed_closure, ?_⟩
    exact ((closure_box A' B' hβ).trans (box_mono hAA hBB le_rfl)).trans (h.trans hUs)

private theorem t1Space [T1Space X] [T1Space Y] : T1Space (Pt X Y μ) := by
  refine ⟨fun z ↦ ?_⟩
  obtain ⟨p, y, α⟩ | ⟨x, y⟩ := z
  · have := isClosed_lo (X := X) (isClosed_singleton (x := ((p, y), α))) (β := α) (by simp)
    rwa [image_singleton] at this
  · refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨?_, fun x' y' h ↦ ?_⟩)
    · convert isOpen_univ
      refine eq_univ_of_forall fun q ↦ ?_
      rintro ⟨⟩
    · by_cases hx : x' = x
      · refine ⟨univ, {y}ᶜ, SuccLine.nonempty.some, isOpen_univ, isOpen_compl_singleton, trivial,
          fun hy ↦ h (by rw [hx, show y' = y from hy]; rfl), ?_⟩
        rintro _ hz rfl
        exact hz.2 rfl
      · refine ⟨{x}ᶜ, univ, SuccLine.nonempty.some, isOpen_compl_singleton, isOpen_univ, hx,
          trivial, ?_⟩
        rintro _ hz rfl
        exact hz.1 rfl

private theorem isEmbedding_top : IsEmbedding fun q : X × Y ↦ (top q.1 q.2 : Pt X Y μ) := by
  refine ⟨⟨le_antisymm (continuous_iff_le_induced.1 ?_) fun U hU ↦ ?_⟩, ?_⟩
  · refine continuous_def.2 fun U hU ↦ isOpen_iff_mem_nhds.2 fun ⟨x, y⟩ h ↦ ?_
    obtain ⟨A, B, β, hA, hB, hx, hy, h⟩ := (isOpen_iff.1 hU).2 x y h
    exact mem_of_superset ((hA.prod hB).mem_nhds ⟨hx, hy⟩) fun q hq ↦ h hq
  · refine ⟨⋃ (A : Set X) (B : Set Y) (β) (_ : IsOpen A ∧ IsOpen B ∧ A ×ˢ B ⊆ U), box A B β, ?_, ?_⟩
    · exact isOpen_iUnion fun A ↦ isOpen_iUnion fun B ↦ isOpen_iUnion fun β ↦
        isOpen_iUnion fun h ↦ isOpen_box h.1 h.2.1 β
    · ext ⟨x, y⟩
      simp only [mem_preimage, mem_iUnion]
      constructor
      · rintro ⟨A, B, β, h, hxy⟩
        exact h.2.2 hxy
      · intro h
        obtain ⟨A, B, hA, hB, hx, hy, h1⟩ := isOpen_prod_iff.1 hU x y h
        exact ⟨A, B, SuccLine.nonempty.some, ⟨hA, hB, h1⟩, hx, hy⟩
  · rintro ⟨x, y⟩ ⟨x', y'⟩ h
    cases h
    rfl

/-! ### Regular filters -/

/-- The points of `Ultrafilter X × Y` with a neighbourhood `O` such that `O × (β, ∞) ⊆ F`. -/
private def hat (F : Set (Pt X Y μ)) : Set (Ultrafilter X × Y) :=
  {q | ∃ O, IsOpen O ∧ q ∈ O ∧ ∃ β, ∀ q' ∈ O, ∀ α, β < α → lo (q', α) ∈ F}

/-- The points `q` such that `F` contains `(q, α)` for arbitrarily large `α`. -/
private def unb (F : Set (Pt X Y μ)) : Set (Ultrafilter X × Y) :=
  {q | ∀ β, ∃ α, β < α ∧ lo (q, α) ∈ F}

omit [TopologicalSpace X] in
private theorem isOpen_hat (F : Set (Pt X Y μ)) : IsOpen (hat F) := by
  refine isOpen_iff_mem_nhds.2 fun q ⟨O, hO, hq, β, h⟩ ↦ ?_
  exact mem_of_superset (hO.mem_nhds hq) fun q' hq' ↦ ⟨O, hO, hq', β, h⟩

omit [TopologicalSpace X] in
private theorem hat_mono {F G : Set (Pt X Y μ)} (h : F ⊆ G) : hat F ⊆ hat G :=
  fun _ ⟨O, hO, hq, β, h1⟩ ↦ ⟨O, hO, hq, β, fun q' hq' α hα ↦ h (h1 q' hq' α hα)⟩

omit [TopologicalSpace X] in
private theorem mk_nhds_le (hc : #(Set (Ultrafilter X × Y)) ≤ μ) (q : Ultrafilter X × Y) :
    #{O : Set (Ultrafilter X × Y) // IsOpen O ∧ q ∈ O} ≤ μ :=
  (mk_subtype_le _).trans hc

private theorem unb_subset_hat (hμ : ℵ₀ ≤ μ) (hc : #(Set (Ultrafilter X × Y)) ≤ μ)
    {F G : Set (Pt X Y μ)} (hF : IsOpen F) (h : closure G ⊆ F) : unb G ⊆ hat F := by
  intro q hq
  by_contra hn
  choose a ha haG using hq
  have h1 (O : {O : Set (Ultrafilter X × Y) // IsOpen O ∧ q ∈ O}) (β : Line μ) :
      ∃ α, β < α ∧ ∃ q' ∈ O.val, lo (q', α) ∉ F := by
    by_contra! h2
    exact hn ⟨O.val, O.property.1, O.property.2, β, fun q' hq' α hα ↦ h2 α hα q' hq'⟩
  choose b hb hbF using h1
  have h2 (β : Line μ) : ∃ γ, a β < γ ∧ ∀ O, b O β < γ := by
    obtain ⟨γ, hγ⟩ := SuccLine.exists_bound hμ (mk_nhds_le hc q) fun O ↦ b O β
    obtain ⟨γ', hγ'⟩ := SuccLine.exists_gt' hμ (max γ (a β))
    exact ⟨γ', (le_max_right _ _).trans_lt hγ',
      fun O ↦ (hγ O).trans ((le_max_left _ _).trans_lt hγ')⟩
  choose g hga hgb using h2
  let s (n : ℕ) : Line μ := g^[n] SuccLine.nonempty.some
  have hs (n) : s (n + 1) = g (s n) := Function.iterate_succ_apply' _ _ _
  obtain ⟨δ, hδ, hmin⟩ := wellFounded_lt.has_min {δ | ∀ n, s n < δ}
    (SuccLine.exists_bound hμ (by simpa using hμ) s)
  have hlt {γ : Line μ} (hγ : γ < δ) : ∃ n, γ ≤ s n := by
    by_contra! h3
    exact hmin γ h3 hγ
  have hδF : lo (q, δ) ∈ F := by
    refine h (mem_closure_iff.2 fun W hW hδW ↦ ?_)
    have hW' : (fun α ↦ lo (q, α)) ⁻¹' W ∈ 𝓝 δ :=
      (hW.preimage (isOpenEmbedding_lo.continuous.comp (Continuous.prodMk_right q))).mem_nhds hδW
    obtain ⟨γ, hγ, h3⟩ := exists_Ioc_subset_of_mem_nhds hW' ⟨s 0, hδ 0⟩
    obtain ⟨n, hn⟩ := hlt hγ
    exact ⟨_, h3 ⟨hn.trans_lt (ha _), ((hga _).trans (hs n ▸ hδ (n + 1))).le⟩, haG _⟩
  have h3 : lo ⁻¹' F ∈ 𝓝 (q, δ) := (isOpen_iff.1 hF).1.mem_nhds hδF
  obtain ⟨O, hO, V, hV, hOV⟩ := mem_nhds_prod_iff.1 h3
  obtain ⟨O', hO', hOo, hqO⟩ := mem_nhds_iff.1 hO
  obtain ⟨γ, hγ, h4⟩ := exists_Ioc_subset_of_mem_nhds hV ⟨s 0, hδ 0⟩
  obtain ⟨n, hn⟩ := hlt hγ
  obtain ⟨q', hq', h5⟩ := hbF ⟨O', hOo, hqO⟩ (s n)
  exact h5 (hOV (mk_mem_prod (hO' hq')
    (h4 ⟨hn.trans_lt (hb _ _), ((hgb _ _).trans (hs n ▸ hδ (n + 1))).le⟩)))

private theorem closure_hat_subset (hμ : ℵ₀ ≤ μ) (hc : #(Set (Ultrafilter X × Y)) ≤ μ)
    (F : Set (Pt X Y μ)) : closure (hat F) ⊆ unb (closure F) := by
  intro q hq β
  have h1 (O : {O : Set (Ultrafilter X × Y) // IsOpen O ∧ q ∈ O}) :
      ∃ β, ∃ q' ∈ O.val, ∀ α, β < α → lo (q', α) ∈ F := by
    obtain ⟨q', hq', O', -, hqO', β, h⟩ := mem_closure_iff.1 hq _ O.property.1 O.property.2
    exact ⟨β, q', hq', h q' hqO'⟩
  choose b q' hq' h using h1
  obtain ⟨γ, hγ⟩ := SuccLine.exists_bound hμ (mk_nhds_le hc q) b
  obtain ⟨α, hα⟩ := SuccLine.exists_gt' hμ (max β γ)
  refine ⟨α, (le_max_left _ _).trans_lt hα, mem_closure_iff.2 fun W hW hqW ↦ ?_⟩
  have hW' : IsOpen ((fun q ↦ lo (q, α)) ⁻¹' W) :=
    hW.preimage (isOpenEmbedding_lo.continuous.comp (Continuous.prodMk_left α))
  exact ⟨_, hq' ⟨_, hW', hqW⟩, h _ α ((hγ _).trans ((le_max_right _ _).trans_lt hα))⟩

private theorem exists_adherent (hμ : ℵ₀ ≤ μ) (hc : #(Set (Ultrafilter X × Y)) ≤ μ)
    (hX : PearlTopologyProceedings1.IsRClosedSpace X)
    (hY : PearlTopologyProceedings1.IsRClosedSpace Y) {ℱ : Filter (Pt X Y μ)} (hne : NeBot ℱ)
    (hℱ : RegularFilter ℱ) : ∃ z, ∀ F ∈ ℱ, z ∈ closure F := by
  by_contra! hn
  -- the members are not bounded
  have h1 (β : Line μ) : ∃ F ∈ ℱ, ∀ q α, lo (q, α) ∈ F → β < α := by
    by_contra! h
    let j (z : (Ultrafilter X × Iic β) × Y) : Pt X Y μ := lo ((z.1.1, z.2), z.1.2.val)
    have hj : Continuous j := isOpenEmbedding_lo.continuous.comp (by fun_prop)
    have : CompactSpace (Iic β) := isCompact_iff_compactSpace.1 (isCompact_Iic β)
    have : NeBot (ℱ.comap j) := comap_neBot_iff.2 fun F hF ↦ by
      obtain ⟨q, α, hq, hα⟩ := h F hF
      exact ⟨((q.1, ⟨α, hα⟩), q.2), hq⟩
    obtain ⟨z, hz⟩ := exists_adherent_prod hY (hℱ.comap hj)
    obtain ⟨F, hF, hzF⟩ := hn (j z)
    exact hzF (hj.closure_preimage_subset F (hz _ (preimage_mem_comap hF)))
  have h2 {F : Set (Pt X Y μ)} (hF : F ∈ ℱ) (β : Line μ) : ∃ q α, β < α ∧ lo (q, α) ∈ F := by
    obtain ⟨G, hG, hGβ⟩ := h1 β
    obtain ⟨U, hU, hUo, hUF⟩ := hℱ _ (inter_mem hF hG)
    replace hUF := subset_closure.trans hUF
    obtain ⟨⟨p, y, α⟩ | ⟨x, y⟩, hz⟩ := hne.nonempty_of_mem hU
    · exact ⟨(p, y), α, hGβ (p, y) α (hUF hz).2, (hUF hz).1⟩
    · obtain ⟨A, B, β', -, -, hx, hy, h⟩ := (isOpen_iff.1 hUo).2 x y hz
      obtain ⟨α, hα⟩ := SuccLine.exists_gt' hμ (max β β')
      refine ⟨(pure x, y), α, (le_max_left _ _).trans_lt hα, (hUF (h ?_)).1⟩
      exact ⟨hx, hy, (le_max_right _ _).trans_lt hα⟩
  have h3 {F : Set (Pt X Y μ)} (hF : F ∈ ℱ) : (hat F).Nonempty := by
    obtain ⟨U, hU, hUo, hUF⟩ := hℱ F hF
    obtain ⟨V, hV, hVo, hVU⟩ := hℱ U hU
    suffices h : (unb V).Nonempty from
      h.mono ((unb_subset_hat hμ hc hUo hVU).trans (hat_mono (subset_closure.trans hUF)))
    by_contra! h
    have h4 (q) : ∃ β, ∀ α, β < α → lo (q, α) ∉ V := by
      by_contra! h5
      exact (h ▸ h5 : q ∈ (∅ : Set _))
    choose b hb using h4
    obtain ⟨β, hβ⟩ := SuccLine.exists_bound hμ ((mk_le_of_injective singleton_injective).trans hc) b
    obtain ⟨q, α, hα, hq⟩ := h2 hV β
    exact hb q α ((hβ q).trans hα) hq
  -- the sets `hat F` form a regular filter
  have hmono : Monotone (hat : Set (Pt X Y μ) → _) := fun _ _ h ↦ hat_mono h
  have : NeBot (ℱ.lift' hat) := (lift'_neBot_iff hmono).2 fun F hF ↦ h3 hF
  have h4 {F : Set (Pt X Y μ)} (hF : F ∈ ℱ) : ∃ U ∈ ℱ, closure (hat U) ⊆ hat F := by
    obtain ⟨U, hU, hUo, hUF⟩ := hℱ F hF
    obtain ⟨V, hV, hVo, hVU⟩ := hℱ U hU
    obtain ⟨W, hW, hWo, hWV⟩ := hℱ V hV
    refine ⟨W, hW, (closure_hat_subset hμ hc W).trans ?_⟩
    refine Subset.trans ?_ ((unb_subset_hat hμ hc hUo hVU).trans
      (hat_mono (subset_closure.trans hUF)))
    exact fun q hq β ↦ (hq β).imp fun α h ↦ ⟨h.1, hWV h.2⟩
  obtain ⟨⟨p, y⟩, hp⟩ := exists_adherent_prod (K := Ultrafilter X) hY (ℱ := ℱ.lift' hat)
    fun S hS ↦ by
      obtain ⟨F, hF, hFS⟩ := (mem_lift'_sets hmono).1 hS
      obtain ⟨U, hU, hUF⟩ := h4 hF
      exact ⟨hat U, mem_lift' hU, isOpen_hat U, hUF.trans hFS⟩
  -- the traces on `X × {y}`
  let i (x : X) : Pt X Y μ := top x y
  have hi : Continuous i := isEmbedding_top.continuous.comp (Continuous.prodMk_left y)
  have : NeBot (ℱ.comap i) := comap_neBot_iff.2 fun F hF ↦ by
    obtain ⟨U, hU, hUo, hUF⟩ := hℱ F hF
    obtain ⟨V, hV, hVU⟩ := h4 hU
    obtain ⟨O, hO, hpO, β, h⟩ := hVU (hp _ (mem_lift' hV))
    obtain ⟨O₁, hO₁, O₂, hO₂, hOO⟩ := mem_nhds_prod_iff.1 (hO.mem_nhds hpO)
    obtain ⟨_, ⟨A, rfl⟩, hpA, hA⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hO₁
    obtain ⟨a, ha⟩ := p.nonempty_of_mem hpA
    refine ⟨a, hUF (mem_closure_iff.2 fun W hW haW ↦ ?_)⟩
    obtain ⟨A', B', β', -, -, hx, hy, h5⟩ := (isOpen_iff.1 hW).2 a y haW
    obtain ⟨α, hα⟩ := SuccLine.exists_gt' hμ (max β β')
    refine ⟨lo ((pure a, y), α), h5 ⟨hx, hy, (le_max_right _ _).trans_lt hα⟩, ?_⟩
    exact h _ (hOO (mk_mem_prod (hA ha) (mem_of_mem_nhds hO₂))) α ((le_max_left _ _).trans_lt hα)
  obtain ⟨x, hx⟩ := RClosedFilters.exists_adherent hX (hℱ.comap hi)
  obtain ⟨F, hF, hxF⟩ := hn (i x)
  exact hxF (hi.closure_preimage_subset F (hx _ (preimage_mem_comap hF)))

end Pt

/-- TBE-OP-3705: the product of two `R`-closed spaces embeds in an `R`-closed space. -/
public theorem op3705 : PearlTopologyProceedings1.PearlC62ProductOfRClosedSpacesIsRcRegular := by
  intro X Y _ _ hX hY
  have := hX.1
  have := hX.2.1
  have := hY.1
  have := hY.2.1
  let μ : Cardinal.{0} := max ℵ₀ #(Set (Ultrafilter X × Y))
  have hμ : ℵ₀ ≤ μ := le_max_left _ _
  have := Pt.regularSpace (X := X) (Y := Y) hμ
  have := Pt.t1Space (X := X) (Y := Y) (μ := μ)
  exact ⟨inferInstance, inferInstance, Pt X Y μ, inferInstance, _,
    isRClosedSpace_of_forall fun ℱ hne hℱ ↦
      Pt.exists_adherent hμ (le_max_right _ _) hX hY hne hℱ, Pt.isEmbedding_top⟩

end TopologyByExample.OpenProblems.Resolved.RClosedProduct
