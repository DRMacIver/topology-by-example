/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DendriteCut
import TopologyByExample.OpenProblems.Resolved.DendriteGluing

/-!
# Splitting a component of a forest without changing the fibres of a map

Let `f` be a continuous map of a forest `F` with finite fibres which have at least two points, and
let `u ≠ v` lie in the same component of `F`. We cut the arc from `u` to `v` along the sequence of
`DendriteCut` and attach the pieces between the cuts at other points with the same values.
This gives a forest `F'` with one component more, and a bijection `q : F' → F` such that `f ∘ q` is
continuous (`exists_split`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DendriteWedge

variable {F : Type} [TopologicalSpace F]

/-- The piece of the forest between two cuts, with the lower cut point. -/
def piece {u v : F} (H : Height u v) (a b : ℝ) : Set F := {H.γ a} ∪ {s | a < H.h s ∧ H.h s ≤ b}

/-- The part of the forest outside all pieces. -/
def rest {u v : F} (H : Height u v) (a b : ℝ) : Set F := {s | H.h s ≤ a ∨ b ≤ H.h s}

theorem isClosed_rest {u v : F} (H : Height u v) (a b : ℝ) : IsClosed (rest H a b) :=
  (isClosed_le H.cont continuous_const).union (isClosed_le continuous_const H.cont)

theorem isClosed_piece {u v : F} (H : Height u v) {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1)
    (hab : a < b) : IsClosed (piece H a b) := by
  have : piece H a b = {s | a ≤ H.h s ∧ H.h s ≤ b} \ (H.h ⁻¹' {a} \ {H.γ a}) := by
    ext s
    constructor
    · rintro (h | h)
      · rw [mem_singleton_iff.1 h]
        exact ⟨⟨(H.h_γ a ha).ge, (H.h_γ a ha).le.trans hab.le⟩, fun h' ↦ h'.2 rfl⟩
      · exact ⟨⟨h.1.le, h.2⟩, fun h' ↦ h.1.ne' h'.1⟩
    · rintro ⟨⟨h1, h2⟩, h3⟩
      rcases h1.eq_or_lt with h4 | h4
      · left
        by_contra h5
        exact h3 ⟨h4.symm, h5⟩
      · exact Or.inr ⟨h4, h2⟩
  rw [this]
  exact ((isClosed_le continuous_const H.cont).inter (isClosed_le H.cont continuous_const)).sdiff
    (H.opn a ha)

theorem isConnected_piece {u v : F} (H : Height u v) {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1)
    (hab : a < b) : IsConnected (piece H a b) := by
  have hS : IsPreconnected (H.h ⁻¹' Ioc a b) :=
    H.conn _ (fun s hs ↦ ⟨ha.trans hs.1.le, hs.2.trans hb⟩) isPreconnected_Ioc
  refine ⟨⟨H.γ a, Or.inl rfl⟩, hS.subset_closure (fun s hs ↦ Or.inr hs) ?_⟩
  rintro s (h | h)
  · rw [mem_singleton_iff.1 h]
    have h1 : a ∈ closure (Ioc a b) := by
      rw [closure_Ioc hab.ne]
      exact ⟨le_rfl, hab.le⟩
    refine map_mem_closure H.contγ h1 fun s hs ↦ ?_
    rw [mem_preimage, H.h_γ s ⟨ha.trans hs.1.le, hs.2.trans hb⟩]
    exact hs
  · exact subset_closure h

/-- A subspace is locally connected if every point has a neighbourhood in it which is a locally
connected subspace. -/
theorem locallyConnectedSpace_of_cover {B : Set F}
    (h : ∀ b ∈ B, ∃ S O : Set F, b ∈ S ∧ S ⊆ B ∧ IsOpen O ∧ B ∩ O = S ∧ LocallyConnectedSpace S) :
    LocallyConnectedSpace B := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun b U hU ↦ ?_
  obtain ⟨S, O, hbS, hSB, hO, hBO, hS⟩ := h b b.property
  have hi : IsOpenEmbedding (inclusion hSB) := by
    refine ⟨IsEmbedding.inclusion hSB, ?_⟩
    rw [range_inclusion]
    refine ⟨O, hO, ?_⟩
    ext x
    constructor
    · exact fun hx ↦ hBO ▸ ⟨x.property, hx⟩
    · exact fun hx ↦ (hBO.symm ▸ (show x.val ∈ S from hx) : x.val ∈ B ∩ O).2
  obtain ⟨V, hVU, hV, hbV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hS
    ⟨b, hbS⟩ _ (hi.continuous.continuousAt.preimage_mem_nhds hU)
  exact ⟨inclusion hSB '' V, image_subset_iff.2 hVU, hi.isOpenMap _ hV, ⟨⟨b, hbS⟩, hbV, rfl⟩,
    hVc.image _ hi.continuous.continuousOn⟩

theorem locallyConnectedSpace_rest (hF : Forest F) {u v : F} (H : Height u v) {a b : ℝ}
    (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) : LocallyConnectedSpace (rest H a b) := by
  have := hF.locallyConnected
  have h01 : ∀ {s c d}, 0 ≤ c → d ≤ 1 → s ∈ Icc c d → s ∈ Icc (0 : ℝ) 1 := fun h1 h2 h3 ↦
    ⟨h1.trans h3.1, h3.2.trans h2⟩
  have hsub : ∀ c d : ℝ, 0 ≤ c → c ≤ d → d ≤ 1 → LocallyConnectedSpace (H.h ⁻¹' Icc c d) := by
    intro c d hc hcd hd
    refine (hF.dendrite_subset (isClosed_Icc.preimage H.cont) ⟨⟨H.γ c, ?_⟩,
      H.conn _ (fun s hs ↦ h01 hc hd hs) isPreconnected_Icc⟩).2.2.2.1
    rw [mem_preimage, H.h_γ c ⟨hc, hcd.trans hd⟩]
    exact ⟨le_rfl, hcd⟩
  refine locallyConnectedSpace_of_cover fun x hx ↦ ?_
  by_cases hE : x ∈ connectedComponent u
  · obtain ⟨h0, h1⟩ := H.mem x hE
    rcases hx with hx | hx
    · refine ⟨H.h ⁻¹' Icc 0 a, {s | H.h s < b}, ⟨h0, hx⟩, fun s hs ↦ Or.inl hs.2,
        isOpen_lt H.cont continuous_const, ?_, hsub 0 a le_rfl ha (hab.le.trans hb)⟩
      ext s
      constructor
      · rintro ⟨h2 | h2, h3⟩
        · refine ⟨?_, h2⟩
          by_contra h4
          have h5 : s ∉ connectedComponent u := fun h ↦ h4 (H.mem s h).1
          rw [H.out s h5] at h4
          norm_num at h4
        · exact absurd h3 (not_lt.2 h2)
      · exact fun hs ↦ ⟨Or.inl hs.2, hs.2.trans_lt hab⟩
    · refine ⟨H.h ⁻¹' Icc b 1, connectedComponent u ∩ {s | a < H.h s}, ⟨hx, h1⟩,
        fun s hs ↦ Or.inr hs.1, isOpen_connectedComponent.inter
          (isOpen_lt continuous_const H.cont), ?_, hsub b 1 (ha.trans hab.le) hb le_rfl⟩
      ext s
      constructor
      · rintro ⟨h2 | h2, h3, h4⟩
        · exact absurd h4 (not_lt.2 h2)
        · exact ⟨h2, (H.mem s h3).2⟩
      · rintro ⟨h2, h3⟩
        refine ⟨Or.inr h2, ?_, hab.trans_le h2⟩
        by_contra h4
        rw [H.out s h4] at h3
        norm_num at h3
  · refine ⟨(connectedComponent u)ᶜ, (connectedComponent u)ᶜ, hE, fun s hs ↦ Or.inr ?_,
      isClosed_connectedComponent.isOpen_compl, ?_,
      isClosed_connectedComponent.isOpen_compl.locallyConnectedSpace⟩
    · rw [H.out s hs]
      linarith
    · refine inter_eq_right.2 fun s hs ↦ Or.inr ?_
      rw [H.out s hs]
      linarith

/-- A forest with a map with small fibres can be split between two points of one component. The
map `ρ` tells where the pieces have been attached. -/
public theorem exists_split (hF : Forest F) {Y : Type*} [MetricSpace Y] {f : F → Y}
    (hf : Continuous f) (hfin : ∀ x, (f ⁻¹' {f x}).Finite) (hne : ∀ x, ∃ y, y ≠ x ∧ f y = f x)
    {u v : F} (huv : u ≠ v) (hv : v ∈ connectedComponent u) :
    ∃ (F' : Type) (_ : TopologicalSpace F') (q ρ : F' → F) (C : Set F'),
      Function.Bijective q ∧ Forest F' ∧ Continuous (f ∘ q) ∧ Continuous ρ ∧ IsClopen C ∧
      (∀ w, q w ∉ connectedComponent u ∨ q w = u ∨ q w = v → ρ w = q w) ∧
      (∀ w, q w = u → w ∈ C) ∧ (∀ w, q w = v → w ∉ C) ∧
      ∀ w, (∃ w' ∈ connectedComponent w, q w' = u) ∨ (∃ w' ∈ connectedComponent w, q w' = v) ∨
        (ρ w ∉ connectedComponent u ∧
          ∀ w', q w' ∈ connectedComponent (ρ w) → w' ∈ connectedComponent w) := by
  have := hF.compact
  have := hF.metrizable
  obtain ⟨H⟩ := exists_height hF huv hv
  obtain ⟨τ, b, z, hτ, hτ0, hτb, hb1, hτt, hzf, hzB, hsmall⟩ := exists_cuts hf hfin hne H
  have hτ1 : ∀ n, τ n ≤ 1 := fun n ↦ (hτb n).le.trans hb1
  have hlt : ∀ n, τ n < τ (n + 1) := fun n ↦ hτ n.lt_succ_self
  let B : Set F := rest H (τ 0) b
  let K : ℕ → Set F := fun n ↦ piece H (τ n) (τ (n + 1))
  let t : ∀ n, K n := fun n ↦ ⟨H.γ (τ n), Or.inl rfl⟩
  let x : ℕ → B := fun n ↦ ⟨z n, hzB n⟩
  have hKd : ∀ n, DendriteSpace (K n) := fun n ↦ hF.dendrite_subset
    (isClosed_piece H ⟨hτ0 n, hτ1 n⟩ (hlt n)) (isConnected_piece H (hτ0 n) (hτ1 _) (hlt n))
  have : CompactSpace B := isCompact_iff_compactSpace.1 (isClosed_rest H _ _).isCompact
  have : LocallyConnectedSpace B := locallyConnectedSpace_rest hF H (hτ0 0) (hτb 0) hb1
  have : ∀ n, CompactSpace (K n) := fun n ↦ (hKd n).1
  have : ∀ n, ConnectedSpace (K n) := fun n ↦ (hKd n).2.2.1
  have : ∀ n, LocallyConnectedSpace (K n) := fun n ↦ (hKd n).2.2.2.1
  -- points of the pieces
  have hKt : ∀ n (y : K n), y ≠ t n → τ n < H.h y ∧ H.h y ≤ τ (n + 1) := by
    rintro n ⟨y, hy | hy⟩ hne'
    · exact absurd (Subtype.ext (mem_singleton_iff.1 hy)) hne'
    · exact hy
  have hKh : ∀ n (y : K n), τ n ≤ H.h y ∧ H.h y ≤ τ (n + 1) := by
    intro n y
    by_cases h : y = t n
    · have h1 : H.h y = τ n := by
        rw [h]
        exact H.h_γ _ ⟨hτ0 n, hτ1 n⟩
      exact ⟨h1.ge, h1.le.trans (hlt n).le⟩
    · exact ⟨(hKt n y h).1.le, (hKt n y h).2⟩
  let q : Glued x t → F := glue Subtype.val fun _ ↦ Subtype.val
  have hqb : ∀ c, q (base x t c) = c := fun c ↦ glue_base _ _ c
  have hqa : ∀ n (y : K n), y ≠ t n → q (arm x t n y) = y := fun n y hy ↦ glue_arm_of_ne _ _ hy
  -- a point of a piece is not in the rest and in no other piece
  have hKB : ∀ n (y : K n), y ≠ t n → y.val ∉ B := by
    rintro n y hy (h | h)
    · exact absurd ((hτ.monotone n.zero_le).trans_lt (hKt n y hy).1) (not_lt.2 h)
    · exact absurd (hKt n y hy).2 (not_le.2 ((hτb _).trans_le h))
  have hKK : ∀ n m (y : K n) (y' : K m), y ≠ t n → y' ≠ t m → y.val = y'.val → n = m := by
    have key : ∀ n m (y : K n) (y' : K m), y ≠ t n → y' ≠ t m → y.val = y'.val → ¬ n < m := by
      intro n m y y' hy hy' h hnm
      have h1 := (hKt n y hy).2
      have h2 := (hKt m y' hy').1
      have h3 := hτ.monotone (Nat.succ_le_of_lt hnm)
      rw [h] at h1
      exact absurd (h1.trans h3) (not_le.2 h2)
    intro n m y y' hy hy' h
    exact le_antisymm (not_lt.1 (key m n y' y hy' hy h.symm)) (not_lt.1 (key n m y y' hy hy' h))
  have hqinj : Function.Injective q := by
    intro w w' h
    rcases base_or_arm w with ⟨c, rfl⟩ | ⟨n, y, hy, rfl⟩ <;>
      rcases base_or_arm w' with ⟨c', rfl⟩ | ⟨m, y', hy', rfl⟩
    · rw [hqb, hqb] at h
      rw [Subtype.ext h]
    · rw [hqb, hqa m y' hy'] at h
      exact absurd (h ▸ c.property) (hKB m y' hy')
    · rw [hqb, hqa n y hy] at h
      exact absurd (h ▸ c'.property) (hKB n y hy)
    · rw [hqa n y hy, hqa m y' hy'] at h
      obtain rfl := hKK n m y y' hy hy' h
      rw [Subtype.ext h]
  have hqsurj : Function.Surjective q := by
    intro s
    by_cases hs : s ∈ B
    · exact ⟨base x t ⟨s, hs⟩, hqb _⟩
    · have h1 : τ 0 < H.h s ∧ H.h s < b := by
        constructor
        · by_contra! h
          exact hs (Or.inl h)
        · by_contra! h
          exact hs (Or.inr h)
      -- the first cut above `s`
      have hex : ∃ n, H.h s ≤ τ n := by
        obtain ⟨n, hn⟩ := (hτt.eventually (lt_mem_nhds h1.2)).exists
        exact ⟨n, hn.le⟩
      classical
      obtain ⟨n, hn⟩ : ∃ n, Nat.find hex = n + 1 := by
        refine Nat.exists_eq_succ_of_ne_zero fun h ↦ ?_
        have := Nat.find_spec hex
        rw [h] at this
        exact absurd h1.1 (not_lt.2 this)
      have h2 : H.h s ≤ τ (n + 1) := hn ▸ Nat.find_spec hex
      have h3 : τ n < H.h s := not_le.1 (Nat.find_min hex (by omega))
      have h4 : (⟨s, Or.inr ⟨h3, h2⟩⟩ : K n) ≠ t n := by
        intro h
        have h5 : s = H.γ (τ n) := congrArg Subtype.val h
        rw [h5, H.h_γ _ ⟨hτ0 n, hτ1 n⟩] at h3
        exact lt_irrefl _ h3
      exact ⟨arm x t n ⟨s, Or.inr ⟨h3, h2⟩⟩, hqa n _ h4⟩
  have hfq : f ∘ q = glue (x := x) (t := t) (fun c ↦ f c) fun _ y ↦ f y := by
    funext w
    rcases base_or_arm w with ⟨c, rfl⟩ | ⟨n, y, hy, rfl⟩
    · rw [Function.comp_apply, hqb, glue_base]
    · rw [Function.comp_apply, hqa n y hy, glue_arm_of_ne _ _ hy]
  have hfqc : Continuous (f ∘ q) := by
    rw [hfq]
    refine continuous_glue (hf.comp continuous_subtypeVal)
      (fun n ↦ hf.comp continuous_subtypeVal) (fun n ↦ (hzf n).symm) fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := hsmall (ε / 2) (half_pos hε)
    rw [Nat.cofinite_eq_atTop]
    filter_upwards [eventually_ge_atTop N] with n hn y
    have h1 := hN n hn y (hKh n y).1 ((hKh n y).2.trans_lt (hτb _))
    have h2 := hN n hn (t n) (hKh n (t n)).1 ((hKh n (t n)).2.trans_lt (hτb _))
    linarith [dist_triangle_right (f y) (f (t n)) (f (H.γ b))]
  let ρ : Glued x t → F := fun w ↦ w.val.1
  have hρ : Continuous ρ := continuous_subtypeVal.comp continuous_fst_glued
  have hρq : ∀ w, q w ∈ B → ρ w = q w := by
    intro w hw
    rcases base_or_arm w with ⟨c, rfl⟩ | ⟨n, y, hy, rfl⟩
    · rw [hqb]
      rfl
    · rw [hqa n y hy] at hw
      exact absurd hw (hKB n y hy)
  have hqbase : ∀ w (hw : q w ∈ B), w = base x t ⟨q w, hw⟩ := fun w hw ↦ hqinj (hqb ⟨q w, hw⟩).symm
  have h0 : H.h u = 0 := by
    have := H.h_γ 0 ⟨le_rfl, zero_le_one⟩
    rwa [H.zero] at this
  have h1 : H.h v = 1 := by
    have := H.h_γ 1 ⟨zero_le_one, le_rfl⟩
    rwa [H.one] at this
  have huB : u ∈ B := Or.inl (h0 ▸ hτ0 0)
  have hvB : v ∈ B := Or.inr (h1 ▸ hb1)
  have hEB : ∀ s ∉ connectedComponent u, s ∈ B := fun s hs ↦ Or.inr (by rw [H.out s hs]; linarith)
  -- every point is connected with the point where its piece is attached
  have hconn : ∀ w, ∀ S ⊆ B, IsPreconnected S → ρ w ∈ S → ∀ w', q w' ∈ S →
      w' ∈ connectedComponent w := by
    intro w S hS hSc hw w' hw'
    have hb' : IsPreconnected (base x t '' (Subtype.val ⁻¹' S)) := by
      refine IsPreconnected.image ?_ _ continuous_base.continuousOn
      refine IsInducing.subtypeVal.isPreconnected_image.1 ?_
      rw [Subtype.image_preimage_coe]
      exact (inter_eq_right.2 hS).symm ▸ hSc
    have h2 : w' ∈ base x t '' (Subtype.val ⁻¹' S) :=
      ⟨⟨q w', hS hw'⟩, hw', (hqbase w' (hS hw')).symm⟩
    have h3 : base x t w.val.1 ∈ base x t '' (Subtype.val ⁻¹' S) := ⟨_, hw, rfl⟩
    have h4 : base x t w.val.1 ∈ connectedComponent w := by
      rcases base_or_arm w with ⟨c, rfl⟩ | ⟨n, y, hy, rfl⟩
      · exact mem_connectedComponent
      · exact (isPreconnected_range_arm (x := x) (t := t) n).subset_connectedComponent ⟨y, rfl⟩
          ⟨t n, arm_self x t n⟩
    rw [connectedComponent_eq h4]
    exact hb'.subset_connectedComponent h3 h2
  refine ⟨Glued x t, inferInstance, q, ρ, {w | H.h (ρ w) ≤ τ 0}, ⟨hqinj, hqsurj⟩,
    ⟨compactSpace_glued, inferInstance, locallyConnectedSpace_glued,
      noSimpleClosedCurve_glued (noSimpleClosedCurve_subtype hF.noCircle _)
        fun n ↦ (hKd n).2.2.2.2⟩, hfqc, hρ, ⟨?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · exact isClosed_le (H.cont.comp hρ) continuous_const
  · have : {w : Glued x t | H.h (ρ w) ≤ τ 0} = {w | H.h (ρ w) < b} := by
      ext w
      refine ⟨fun h ↦ lt_of_le_of_lt h (hτb 0), fun h ↦ ?_⟩
      exact w.val.1.property.resolve_right (not_le.2 h)
    rw [this]
    exact isOpen_lt (H.cont.comp hρ) continuous_const
  · rintro w (h | h | h)
    · exact hρq w (hEB _ h)
    · exact hρq w (h ▸ huB)
    · exact hρq w (h ▸ hvB)
  · intro w hw
    change H.h (ρ w) ≤ τ 0
    rw [hρq w (hw ▸ huB), hw, h0]
    exact hτ0 0
  · intro w hw h
    change H.h (ρ w) ≤ τ 0 at h
    rw [hρq w (hw ▸ hvB), hw, h1] at h
    exact absurd ((hτb 0).trans_le hb1) (not_lt.2 h)
  · intro w
    by_cases hE : ρ w ∈ connectedComponent u
    · obtain ⟨h2, h3⟩ := H.mem _ hE
      rcases w.val.1.property with h | h
      · left
        obtain ⟨w', hw'⟩ := hqsurj u
        refine ⟨w', hconn w (H.h ⁻¹' Icc 0 (τ 0)) (fun s hs ↦ Or.inl hs.2)
          (H.conn _ (Icc_subset_Icc le_rfl (hτ1 0)) isPreconnected_Icc) ⟨h2, h⟩ w' ?_, hw'⟩
        rw [hw', mem_preimage, h0]
        exact ⟨le_rfl, hτ0 0⟩
      · right; left
        obtain ⟨w', hw'⟩ := hqsurj v
        refine ⟨w', hconn w (H.h ⁻¹' Icc b 1) (fun s hs ↦ Or.inr hs.1)
          (H.conn _ (Icc_subset_Icc ((hτ0 0).trans (hτb 0).le) le_rfl) isPreconnected_Icc)
          ⟨h, h3⟩ w' ?_, hw'⟩
        rw [hw', mem_preimage, h1]
        exact ⟨hb1, le_rfl⟩
    · refine Or.inr (Or.inr ⟨hE, hconn w _ (fun s hs ↦ hEB s fun h ↦ hE ?_)
        isPreconnected_connectedComponent mem_connectedComponent⟩)
      rw [connectedComponent_eq h, ← connectedComponent_eq hs]
      exact mem_connectedComponent

end TopologyByExample.OpenProblems.Resolved.DendriteWedge
