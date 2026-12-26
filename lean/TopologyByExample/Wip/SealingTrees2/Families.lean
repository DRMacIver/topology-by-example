/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees.Obstacles

/-!
# Traces for a hitting relation and coherent families of boxes

A hitting relation `H` consists of triples `(δ, (η, F))` where `δ` and `η` are countable ordinals
and `F` is a finite set of countable ordinals. A nonempty set `z` of countable ordinals is a trace
if `δ ∈ z` for all triples in `H` with `η ∈ z` and `F` disjoint from `z`. The boxes which contain a
member of a set of traces accumulating at the empty set form a coherent family. Coherence has only
bounded quantifiers over the set of boxes, and each box of a coherent family contains a trace all of
whose boxes belong to the family.

* `HitRel`, `IsTr`, `traces`, `traceSet_traces`: the traces form a compact set;
* `Coherent`, `Coherent.exists_trace`: coherent families of boxes;
* `Catches`, `Catches.selects`: the property of an elementary submodel in terms of families.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {B F G H K M R R' S S' f x z β δ η θ 𝒜 : ZFSet.{u}}

section Defs

variable (V)

/-- The set of all boxes. -/
abbrev boxes : ZFSet.{u} := ZFSet.prod (fins V (aleph1In V)) (fins V (aleph1In V))

/-- A set of triples of two countable ordinals and a finite set of countable ordinals. -/
structure HitRel (H : ZFSet.{u}) : Prop where
  /-- The relation belongs to the model. -/
  mem : H ∈ V
  /-- The components of the triples. -/
  parts : ∀ {δ η F}, ZFSet.pair δ (ZFSet.pair η F) ∈ H → δ ∈ aleph1In V ∧ η ∈ aleph1In V ∧
    F ∈ fins V (aleph1In V)

/-- The set `z` is a trace. -/
structure IsTr (H z : ZFSet.{u}) : Prop where
  /-- A trace consists of countable ordinals. -/
  sub : z ⊆ aleph1In V
  /-- A trace is not empty. -/
  nonempty : ∃ x, x ∈ z
  /-- A trace contains the ordinals which it hits. -/
  hit : ∀ δ η F, ZFSet.pair δ (ZFSet.pair η F) ∈ H → η ∈ z → (∀ x ∈ F, x ∉ z) → δ ∈ z

/-- The set of traces. -/
def traces (H : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (IsTr V H) (powersetIn V (aleph1In V))

/-- A family of boxes which is determined by a set of traces accumulating at the empty set. -/
structure Coherent (H f : ZFSet.{u}) : Prop where
  /-- The family consists of boxes. -/
  sub : f ⊆ boxes V
  /-- The two parts of a box are disjoint. -/
  disj : ∀ {S R}, ZFSet.pair S R ∈ f → ∀ x ∈ S, x ∉ R
  /-- The family contains larger boxes. -/
  mono : ∀ {S R S' R'}, ZFSet.pair S R ∈ f → S' ⊆ S → R' ⊆ R → ZFSet.pair S' R' ∈ f
  /-- The family contains one of the two halves of each of its boxes. -/
  split : ∀ {S R}, ZFSet.pair S R ∈ f → ∀ x ∈ aleph1In V,
    ZFSet.pair (insert x S) R ∈ f ∨ ZFSet.pair S (insert x R) ∈ f
  /-- The boxes are compatible with the hitting relation. -/
  hit : ∀ {S R δ η F}, ZFSet.pair S R ∈ f → ZFSet.pair δ (ZFSet.pair η F) ∈ H → η ∈ S → F ⊆ R →
    δ ∉ R
  /-- The family accumulates at the empty set. -/
  near : ∀ G ∈ fins V (aleph1In V), ∃ β ∈ aleph1In V, ZFSet.pair {β} G ∈ f

/-- Each coherent family in `K` contains a box of `B` whose parts are in `K`. -/
def Catches (H K B : ZFSet.{u}) : Prop :=
  ∀ f ∈ K, Coherent V H f → ∃ S R, S ∈ K ∧ R ∈ K ∧ ZFSet.pair S R ∈ B ∧ ZFSet.pair S R ∈ f

end Defs

theorem boxes_mem : boxes V ∈ V := prod_mem (fin_mem aleph1In_mem) (fin_mem aleph1In_mem)

theorem sing_mem (hβ : β ∈ aleph1In V) : ({β} : ZFSet.{u}) ∈ fins V (aleph1In V) :=
  (mem_fin aleph1In_mem).mpr ⟨fun _ hy ↦ ZFSet.mem_singleton.mp hy ▸ hβ,
    (Set.finite_singleton β).subset fun _ hy ↦ ZFSet.mem_singleton.mp hy⟩

theorem fins_of_subset (hS : S ∈ fins V (aleph1In V)) (h : S' ⊆ S) : S' ∈ fins V (aleph1In V) := by
  obtain ⟨h1, h2⟩ := (mem_fin aleph1In_mem).mp hS
  exact (mem_fin aleph1In_mem).mpr ⟨fun _ hx ↦ h1 (h hx), h2.subset fun _ hx ↦ h hx⟩

theorem insert_fins (hS : S ∈ fins V (aleph1In V)) (hx : x ∈ aleph1In V) :
    insert x S ∈ fins V (aleph1In V) := by
  obtain ⟨h1, h2⟩ := (mem_fin aleph1In_mem).mp hS
  refine (mem_fin aleph1In_mem).mpr ⟨fun y hy ↦ ?_, (h2.insert x).subset fun y hy ↦
    ZFSet.mem_insert_iff.mp hy⟩
  rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
  exacts [hx, h1 hy]

/-! ### Traces -/

theorem definable_isTr (hH : HitRel V H) : Definable1 V (IsTr V H) := by
  have hm := hH.mem
  have hF := fin_mem (aleph1In_mem (M := V))
  have h : Definable1 V fun z ↦ z ⊆ aleph1In V ∧ (∃ x ∈ aleph1In V, x ∈ z) ∧
      ∀ δ ∈ aleph1In V, ∀ η ∈ aleph1In V, ∀ F ∈ fins V (aleph1In V),
        ZFSet.pair δ (ZFSet.pair η F) ∈ H → η ∈ z → (∀ x ∈ F, x ∉ z) → δ ∈ z := by tvdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, ⟨x, _, hx⟩, h3⟩ ↦ ⟨h1, ⟨x, hx⟩, fun δ η F h ↦ ?_⟩,
    fun h ↦ ⟨h.sub, ?_, fun δ _ η _ F _ ↦ h.hit δ η F⟩⟩
  · obtain ⟨h4, h5, h6⟩ := hH.parts h
    exact h3 δ h4 η h5 F h6 h
  · obtain ⟨x, hx⟩ := h.nonempty
    exact ⟨x, h.sub hx, hx⟩

theorem mem_traces : z ∈ traces V H ↔ z ∈ V ∧ IsTr V H z := by
  rw [traces, ZFSet.mem_sep, mem_powersetIn aleph1In_mem]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, h.2.sub⟩, h.2⟩⟩

/-- The set of traces is compact. -/
theorem traceSet_traces (hH : HitRel V H) : TraceSet V (traces V H) where
  mem := sep_mem_of_definable (definable_isTr hH) (powersetIn_mem aleph1In_mem)
  sub z hz := (mem_traces.mp hz).2.sub
  nonempty z hz := (mem_traces.mp hz).2.nonempty
  compact z hz hzs hn h := by
    refine mem_traces.mpr ⟨hz, hzs, hn, fun δ η F hF hη hFz ↦ ?_⟩
    by_contra hδ
    obtain ⟨h1, h2, h3⟩ := hH.parts hF
    obtain ⟨w, hw, h4, h5⟩ := h {η} (sing_mem h2) (insert δ F) (insert_fins h3 h1)
      (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hη) fun x hx ↦ by
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        exacts [hδ, hFz x hx]
    exact h5 δ (ZFSet.mem_insert _ _) ((mem_traces.mp hw).2.hit δ η F hF
      (h4 (ZFSet.mem_singleton.mpr rfl)) fun x hx ↦ h5 x (ZFSet.mem_insert_of_mem _ hx))

/-! ### Coherent families -/

/-- Each box of a coherent family contains a trace all of whose boxes belong to the family. -/
theorem Coherent.exists_trace (h : Coherent V H f) (hH : HitRel V H) (hf : f ∈ V)
    (hSR : ZFSet.pair S R ∈ f) : ∃ z ∈ traces V H, S ⊆ z ∧ (∀ x ∈ R, x ∉ z) ∧
      ∀ S' ∈ fins V (aleph1In V), ∀ R' ∈ fins V (aleph1In V), S' ⊆ z → (∀ x ∈ R', x ∉ z) →
        ZFSet.pair S' R' ∈ f := by
  obtain ⟨hS, hR⟩ := ZFSet.pair_mem_prod.mp (h.sub hSR)
  obtain ⟨S₀, hS₀, hS₀R, x, hx⟩ : ∃ S₀, S ⊆ S₀ ∧ ZFSet.pair S₀ R ∈ f ∧ ∃ x, x ∈ S₀ := by
    rcases ZFSet.eq_empty_or_nonempty S with rfl | hn
    · obtain ⟨β, -, hβ⟩ := h.near R hR
      exact ⟨{β}, ZFSet.empty_subset _, hβ, β, ZFSet.mem_singleton.mpr rfl⟩
    · exact ⟨S, fun _ h ↦ h, hSR, hn⟩
  obtain ⟨hS₀f, -⟩ := ZFSet.pair_mem_prod.mp (h.sub hS₀R)
  obtain ⟨z, hz, hzs, h1, h2, h3⟩ := exists_branch (G := fun S R ↦ ZFSet.pair S R ∈ f)
    (by zfdef) (fun S R S' R' h1 h2 h3 ↦ h.mono h1 h2 h3) (fun S R h1 ↦ h.disj h1)
    (fun S _ R _ x hx h1 ↦ h.split h1 x hx) hS₀f hR hS₀R
  refine ⟨z, mem_traces.mpr ⟨hz, hzs, ⟨x, h1 hx⟩, fun δ η F hF hη hFz ↦ ?_⟩,
    fun y hy ↦ h1 (hS₀ hy), h2, h3⟩
  by_contra hδ
  obtain ⟨h4, h5, h6⟩ := hH.parts hF
  refine h.hit (h3 {η} (sing_mem h5) (insert δ F) (insert_fins h6 h4)
    (fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hη) fun y hy ↦ ?_) hF (ZFSet.mem_singleton.mpr rfl)
      (fun y hy ↦ ZFSet.mem_insert_of_mem _ hy) (ZFSet.mem_insert _ _)
  rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
  exacts [hδ, hFz y hy]

/-- The boxes which contain a member of `𝒜`. -/
def boxSet (V : Set ZFSet.{u}) [TransitiveModel V] (𝒜 : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ S ∈ fins V (aleph1In V), ∃ R ∈ fins V (aleph1In V), x = ZFSet.pair S R ∧
    ∃ z ∈ 𝒜, S ⊆ z ∧ ∀ x ∈ R, x ∉ z) (boxes V)

theorem pair_mem_boxSet : ZFSet.pair S R ∈ boxSet V 𝒜 ↔ S ∈ fins V (aleph1In V) ∧
    R ∈ fins V (aleph1In V) ∧ ∃ z ∈ 𝒜, S ⊆ z ∧ ∀ x ∈ R, x ∉ z := by
  rw [boxSet, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, S', hS, R', hR, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hS, hR, h⟩
  · exact fun ⟨hS, hR, h⟩ ↦ ⟨⟨hS, hR⟩, S, hS, R, hR, rfl, h⟩

/-- The boxes which meet a set of traces accumulating at the empty set form a coherent family. -/
theorem coherent_boxSet (hs : 𝒜 ⊆ traces V H) (ha : Accumulates V 𝒜) :
    Coherent V H (boxSet V 𝒜) where
  sub := ZFSet.sep_subset
  disj h x hx hxR := by
    obtain ⟨-, -, z, -, h1, h2⟩ := pair_mem_boxSet.mp h
    exact h2 x hxR (h1 hx)
  mono h h1 h2 := by
    obtain ⟨hS, hR, z, hz, h3, h4⟩ := pair_mem_boxSet.mp h
    exact pair_mem_boxSet.mpr ⟨fins_of_subset hS h1, fins_of_subset hR h2, z, hz,
      fun x hx ↦ h3 (h1 hx), fun x hx ↦ h4 x (h2 hx)⟩
  split h x hx := by
    obtain ⟨hS, hR, z, hz, h3, h4⟩ := pair_mem_boxSet.mp h
    by_cases hxz : x ∈ z
    · refine .inl (pair_mem_boxSet.mpr ⟨insert_fins hS hx, hR, z, hz, fun y hy ↦ ?_, h4⟩)
      rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
      exacts [hxz, h3 hy]
    · refine .inr (pair_mem_boxSet.mpr ⟨hS, insert_fins hR hx, z, hz, h3, fun y hy ↦ ?_⟩)
      rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
      exacts [hxz, h4 y hy]
  hit h hF hη hFR hδ := by
    obtain ⟨-, -, z, hz, h3, h4⟩ := pair_mem_boxSet.mp h
    exact h4 _ hδ ((mem_traces.mp (hs hz)).2.hit _ _ _ hF (h3 hη) fun x hx ↦ h4 x (hFR hx))
  near G hG := by
    obtain ⟨z, hz, h⟩ := ha G hG
    obtain ⟨-, htr⟩ := mem_traces.mp (hs hz)
    obtain ⟨β, hβ⟩ := htr.nonempty
    exact ⟨β, htr.sub hβ, pair_mem_boxSet.mpr ⟨sing_mem (htr.sub hβ), hG, z, hz,
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hβ, h⟩⟩

/-! ### Elementary submodels -/

/-- For a definable relation with parameters in a fixed set, the sections at elements of an
elementary submodel which contains a certain set belong to the submodel. -/
theorem exists_section_code {X Y : ZFSet.{u}} (hX : X ∈ V) (hY : Y ∈ V)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P) :
    ∃ M ∈ V, ∀ θ K, Model V θ K → M ∈ K → ∀ x ∈ K, x ∈ X → ZFSet.sep (P x) Y ∈ K := by
  have h : Definable2 V fun x A ↦ ∀ y ∈ V, y ∈ A ↔ y ∈ Y ∧ P x y := by tvdef [hP]
  have hPY := powersetIn_mem hY
  refine ⟨ZFSet.pair (powersetIn V Y) (ZFSet.pairSep (fun x A ↦ ∀ y ∈ V, y ∈ A ↔ y ∈ Y ∧ P x y) X
    (powersetIn V Y)), pair_mem hPY (pairSep_mem h hX hPY), fun θ K hK hM x hx hxX ↦ ?_⟩
  obtain ⟨h1, h2⟩ := hK.unpair hM
  have hxV := hK.trans hx
  have hs : ZFSet.sep (P x) Y ∈ V := sep_mem_of_definable (by tvdef [hP]) hY
  obtain ⟨A, hA, -, hAx⟩ := hK.pick_rel h1 h2 hx hxX ⟨_, (mem_powersetIn hY).mpr
    ⟨hs, ZFSet.sep_subset⟩, fun y _ ↦ ZFSet.mem_sep⟩
  have he : ZFSet.sep (P x) Y = A := by
    ext y
    refine ⟨fun hy ↦ (hAx y (TransitiveModel.trans hs hy)).mpr (ZFSet.mem_sep.mp hy),
      fun hy ↦ ZFSet.mem_sep.mpr ((hAx y (TransitiveModel.trans (hK.trans hA) hy)).mp hy)⟩
  exact he ▸ hA

/-- A submodel which catches coherent families selects members of sets of traces. -/
theorem exists_catches_selects : ∃ M ∈ V, ∀ θ K, Model V θ K → M ∈ K → ∀ H B, HitRel V H →
    Catches V H K B → Selects V (traces V H) K B := by
  have hΩ := aleph1In_mem (M := V)
  have hF := fin_mem hΩ
  have hPP := powersetIn_mem (powersetIn_mem hΩ)
  obtain ⟨M, hM, hMK⟩ := exists_section_code hPP (boxes_mem (V := V))
    (P := fun 𝒜 x ↦ ∃ S ∈ fins V (aleph1In V), ∃ R ∈ fins V (aleph1In V), x = ZFSet.pair S R ∧
      ∃ z ∈ 𝒜, S ⊆ z ∧ ∀ x ∈ R, x ∉ z) (by tvdef)
  refine ⟨M, hM, fun θ K hK hMK' H B hH hc 𝒜 h𝒜 hs ha ↦ ?_⟩
  have hP : 𝒜 ∈ powersetIn V (powersetIn V (aleph1In V)) :=
    (mem_powersetIn (powersetIn_mem hΩ)).mpr ⟨hK.trans h𝒜, fun z hz ↦
      (ZFSet.mem_sep.mp (hs hz)).1⟩
  obtain ⟨S, R, hSK, hRK, hSR, h⟩ := hc _ (hMK θ K hK hMK' 𝒜 h𝒜 hP) (coherent_boxSet hs ha)
  obtain ⟨hS, hR, z, hz, h1, h2⟩ := pair_mem_boxSet.mp h
  exact ⟨z, hz, S, hS, R, hR, hSK, hRK, hSR, h1, h2⟩

end TopologyByExample.Forcing.SealingTree
