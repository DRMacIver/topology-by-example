/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DendroidTrees.Hulls
public import TopologyByExample.Theorems.SmallClosedCover
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# Induction on compact subsets of a dendroid

A minimal compact obstruction to a property that persists on a neighborhood
and glues over connected intersections must be indecomposable. A nondegenerate
subcontinuum of a dendroid cannot be indecomposable, since it is arc connected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
It was integrated into the library by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.DendroidTrees

variable {X : Type} [MetricSpace X]

private theorem split_connected (hX : Dendroids.Dendroid X) {K : Set X} (hk : IsCompact K)
    (hc : IsConnected K) (hne : K.Nontrivial) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∪ B = K ∧ A ≠ K ∧ B ≠ K ∧
      IsPreconnected (A ∩ B) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hc
  let : Nontrivial K := by
    obtain ⟨x, hx, y, hy, hxy⟩ := hne
    exact ⟨⟨⟨x, hx⟩, ⟨y, hy⟩, fun e ↦ hxy (congrArg Subtype.val e)⟩⟩
  have hpath (x y : K) : Joined x y := by
    by_cases he : x.val = y.val
    · rw [Subtype.ext he]
    obtain ⟨p, hp⟩ := hX.2.1.exists_arc x.val y.val he
    have hs := arc_subset (hereditary hX) hk hc hp
      (p.source.symm ▸ x.property) (p.target.symm ▸ y.property)
    exact ⟨⟨⟨fun t ↦ ⟨p t, hs (mem_range_self t)⟩, p.continuous.subtype_mk _⟩,
      Subtype.ext p.source, Subtype.ext p.target⟩⟩
  have h := not_indecomposableSpace_of_joined hpath
  unfold IndecomposableSpace at h
  push Not at h
  obtain ⟨A, B, ha, hpa, hb, hpb, hu, hna, hnb⟩ := h
  have hA := ha.image continuous_subtypeVal
  have hB := hb.image continuous_subtypeVal
  have hne' (U : Set K) (hn : U ≠ univ) : Subtype.val '' U ≠ K := by
    intro he
    apply hn
    apply eq_univ_of_forall
    intro x
    obtain ⟨y, hy, e⟩ := (show x.val ∈ Subtype.val '' U from he.symm ▸ x.property)
    exact (Subtype.ext e : y = x) ▸ hy
  exact ⟨_, _, hA.isClosed, hB.isClosed, by rw [← image_union, hu, image_univ, Subtype.range_val],
    hne' A hna, hne' B hnb, hereditary hX _ _ hA
      (hpa.image _ continuous_subtypeVal.continuousOn) hB
      (hpb.image _ continuous_subtypeVal.continuousOn)⟩

private theorem split_disconnected {K : Set X} (hk : IsClosed K) (hn : ¬ IsPreconnected K) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∪ B = K ∧ A ≠ K ∧ B ≠ K ∧
      IsPreconnected (A ∩ B) := by
  rw [isPreconnected_closed_iff] at hn
  push Not at hn
  obtain ⟨U, V, hu, hv, hs, ⟨x, hx, hxu⟩, ⟨y, hy, hyv⟩, he⟩ := hn
  have he := not_nonempty_iff_eq_empty.mpr he
  refine ⟨K ∩ U, K ∩ V, hk.inter hu, hk.inter hv, ?_, ?_, ?_, ?_⟩
  · rw [← inter_union_distrib_left, inter_eq_self_of_subset_left hs]
  · intro e
    exact he ⟨y, hy, (show y ∈ K ∩ U from e.symm ▸ hy).2, hyv⟩
  · intro e
    exact he ⟨x, hx, hxu, (show x ∈ K ∩ V from e.symm ▸ hx).2⟩
  · apply Set.Subsingleton.isPreconnected
    exact fun _ h ↦ (he ⟨_, h.1.1, h.1.2, h.2.2⟩).elim

/-- Induction by gluing compact pieces along preconnected intersections, for
properties persistent under small enlargement of a closed subset. -/
theorem compact_induction (hX : Dendroids.Dendroid X) (D : Set X) (hD : IsClosed D)
    (P : Set X → Prop) (hsmall : ∀ K ⊆ D, K.Subsingleton → P K)
    (hpaste : ∀ A B : Set X, A ⊆ D → B ⊆ D → IsClosed A → IsClosed B →
      IsPreconnected (A ∩ B) → P A → P B → P (A ∪ B))
    (hopen : ∀ K ⊆ D, P K → ∃ U, IsOpen U ∧ K ⊆ U ∧ ∀ A ⊆ U, A ⊆ D → P A) : P D := by
  let : CompactSpace X := hX.1.1.2.1
  by_contra hn
  let S := {K | K ⊆ D ∧ IsClosed K ∧ ¬ P K}
  have chain (C : Set (Set X)) (hc : C ⊆ S) (hch : IsChain (· ⊆ ·) C) (hne : C.Nonempty) :
      ∃ L ∈ S, ∀ K ∈ C, L ⊆ K := by
    obtain ⟨K, hk⟩ := hne
    have hs : ⋂₀ C ⊆ D := (sInter_subset_of_mem hk).trans (hc hk).1
    refine ⟨⋂₀ C, ⟨hs, isClosed_sInter (fun _ h ↦ (hc h).2.1), ?_⟩,
      fun _ h ↦ sInter_subset_of_mem h⟩
    intro h
    obtain ⟨U, hu, hsu, hall⟩ := hopen _ hs h
    let : Nonempty C := ⟨⟨K, hk⟩⟩
    let T (A : C) := A.val \ U
    have ht (A : C) : IsClosed (T A) := (hc A.property).2.1.sdiff hu
    have hd : Directed (· ⊇ ·) T := by
      intro A B
      rcases hch.total A.property B.property with e | e
      · exact ⟨A, Subset.rfl, fun _ hx ↦ ⟨e hx.1, hx.2⟩⟩
      · exact ⟨B, fun _ hx ↦ ⟨e hx.1, hx.2⟩, Subset.rfl⟩
    have hne (A : C) : (T A).Nonempty := by
      have hA := hc A.property
      exact not_subset.mp (fun e ↦ hA.2.2 (hall _ e hA.1))
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      T hd hne (fun A ↦ (ht A).isCompact) ht
    exact (mem_iInter.mp hx ⟨K, hk⟩).2
      (hsu (mem_sInter.mpr fun L hl ↦ (mem_iInter.mp hx ⟨L, hl⟩).1))
  obtain ⟨K, hkd, hmin⟩ := zorn_superset_nonempty S chain D ⟨Subset.rfl, hD, hn⟩
  have hk := hmin.1.2.1
  have hnt : K.Nontrivial := not_subsingleton_iff.mp (fun h ↦ hmin.1.2.2 (hsmall _ hkd h))
  obtain ⟨A, B, ha, hb, he, hna, hnb, hpre⟩ :
      ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∪ B = K ∧ A ≠ K ∧ B ≠ K ∧
        IsPreconnected (A ∩ B) := by
    by_cases hc : IsPreconnected K
    · exact split_connected hX hk.isCompact ⟨hnt.nonempty, hc⟩ hnt
    exact split_disconnected hk hc
  have good (L : Set X) (hl : IsClosed L) (hs : L ⊆ K) (hne : L ≠ K) : P L := by
    by_contra hn'
    exact hne (hs.antisymm (hmin.2 (show L ∈ S from ⟨hs.trans hkd, hl, hn'⟩) hs))
  have hak : A ⊆ K := he ▸ subset_union_left
  have hbk : B ⊆ K := he ▸ subset_union_right
  exact hmin.1.2.2 (he ▸ hpaste A B (hak.trans hkd) (hbk.trans hkd) ha hb hpre
    (good A ha hak hna) (good B hb hbk hnb))

end TopologyByExample.DendroidTrees

end

/-!
# Selecting periodic intervals on a dendroid

The allowed real values at a point form translates of a short open interval
by multiples of a fixed period. Two selections on compact pieces can be
aligned by a single period shift on their connected overlap. An open
neighborhood of that overlap then permits interpolation by Urysohn's lemma.
The period is normalized to thirty for the three-set cover construction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.DendroidTrees

/-- The union of the integer translates of `(a,b)` with period thirty. -/
def Band (a b t : ℝ) : Prop :=
  ∃ n : ℤ, a + 30 * n < t ∧ t < b + 30 * n

variable {a b s t : ℝ}

/-- Adding a multiple of the period preserves a band. -/
theorem Band.shift (h : Band a b t) (k : ℤ) : Band a b (t + 30 * k) := by
  obtain ⟨n, hn, hn'⟩ := h
  exact ⟨n+k, by push_cast; linarith, by push_cast; linarith⟩

/-- Inclusion for intervals nested within one period. -/
theorem Band.mono {a' b' : ℝ} (h : Band a b t) (hl : a' ≤ a) (hr : b ≤ b') :
    Band a' b' t := by
  obtain ⟨n, hn, hn'⟩ := h
  exact ⟨n, by linarith, by linarith⟩

private theorem align (hw : b - a < 15) (hs : Band a b s) (ht : Band a b t) :
    ∃ k : ℤ, |s - (t + 30 * k)| < 15 := by
  obtain ⟨m, hm, hm'⟩ := hs
  obtain ⟨n, hn, hn'⟩ := ht
  refine ⟨m - n, ?_⟩
  push_cast
  rw [abs_lt]
  constructor <;> linarith

private theorem unique_shift {k l : ℤ} (hk : |s - (t + 30 * k)| < 15)
    (hl : |s - (t + 30 * l)| < 15) : k = l := by
  rw [abs_lt] at hk hl
  rcases lt_trichotomy k l with h | h | h
  · have h' : (k : ℝ) + 1 ≤ l := by exact_mod_cast h
    linarith
  · exact h
  · have h' : (l : ℝ) + 1 ≤ k := by exact_mod_cast h
    linarith

private theorem interpolate (hw : b - a < 15) (hs : Band a b s) (ht : Band a b t)
    (hne : |s - t| < 15) {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    Band a b ((1 - u) * s + u * t) := by
  obtain ⟨m, hm, hm'⟩ := hs
  obtain ⟨n, hn, hn'⟩ := ht
  have he : m - n = 0 := unique_shift (s := s) (t := t)
    (by push_cast; rw [abs_lt]; constructor <;> linarith) (by simpa using hne)
  obtain rfl := sub_eq_zero.mp he
  have aux (x y : ℝ) (hx : x < s) (hy : x < t) (hs' : s < y) (ht' : t < y) :
      x < (1 - u) * s + u * t ∧ (1 - u) * s + u * t < y := by
    rcases le_total s t with h | h
    · constructor <;> nlinarith [hu.1, hu.2]
    · constructor <;> nlinarith [hu.1, hu.2]
  exact ⟨_, aux _ _ hm hn hm' hn'⟩

variable {X : Type} [MetricSpace X] {D : Set X} {R : X → ℝ → Prop}

/-- Membership of a continuous real map in a band is an open condition. -/
theorem open_band (a b : ℝ) {f : X → ℝ} (hf : Continuous f) : IsOpen {x | Band a b (f x)} := by
  rw [isOpen_iff_forall_mem_open]
  rintro x ⟨n, hn, hn'⟩
  exact ⟨f ⁻¹' Ioo (a + 30*n) (b + 30*n), fun _ hy ↦ ⟨n, hy⟩, isOpen_Ioo.preimage hf,
    hn, hn'⟩

private theorem common_shift {E : Set X} (he : IsPreconnected E) {f g : X → ℝ}
    (hf : Continuous f) (hg : Continuous g)
    (h : ∀ x ∈ E, ∃ k : ℤ, |f x - (g x + 30 * k)| < 15) :
    ∃ k : ℤ, ∀ x ∈ E, |f x - (g x + 30 * k)| < 15 := by
  rcases E.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨0, by simp⟩
  obtain ⟨k, hk⟩ := h x hx
  let U (n : ℤ) := {y | |f y - (g y + 30 * n)| < 15}
  have hu (n : ℤ) : IsOpen (U n) :=
    isOpen_lt (hf.sub (hg.add continuous_const)).abs continuous_const
  let W := ⋃ n ∈ ({k} : Set ℤ)ᶜ, U n
  have hd : Disjoint (U k) W := by
    apply disjoint_left.mpr
    intro y hy hyw
    obtain ⟨n, hn, he'⟩ := mem_iUnion₂.mp hyw
    exact hn (unique_shift he' hy)
  have hs : E ⊆ U k ∪ W := by
    intro y hy
    obtain ⟨n, hn⟩ := h y hy
    by_cases e : n = k
    · exact .inl (e ▸ hn)
    · exact .inr (mem_iUnion₂.mpr ⟨n, e, hn⟩)
  have hsub := he.subset_left_of_subset_union (hu k)
    (isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hu n) hd hs ⟨x, hx, hk⟩
  exact ⟨k, fun _ hy ↦ hsub hy⟩

/-- Every open constraint on a closed subset of a dendroid whose allowed values
are copies of one nonempty interval of width less than half the period admits a
continuous selection on that subset, defined on the whole ambient space. -/
theorem periodic_selection (hX : Dendroids.Dendroid X) (hD : IsClosed D)
    (hopen : ∀ f : X → ℝ, Continuous f → IsOpen {x | R x (f x)})
    (hspec : ∀ x ∈ D, ∃ a b : ℝ, a < b ∧ b - a < 15 ∧ ∀ t, R x t ↔ Band a b t) :
    ∃ f : X → ℝ, Continuous f ∧ ∀ x ∈ D, R x (f x) := by
  let P (K : Set X) := ∃ f : X → ℝ, Continuous f ∧ ∀ x ∈ K, R x (f x)
  apply compact_induction hX D hD P
  · intro K hs hk
    rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact ⟨fun _ ↦ 0, continuous_const, by simp⟩
    obtain ⟨a, b, hab, _, he⟩ := hspec x (hs hx)
    refine ⟨fun _ ↦ (a+b)/2, continuous_const, ?_⟩
    intro y hy
    rw [hk hy hx]
    exact (he _).mpr ⟨0, by norm_num; linarith, by norm_num; linarith⟩
  · rintro A B ha hb hA hB hc ⟨f, hf, hfa⟩ ⟨g, hg, hgb⟩
    obtain ⟨k, hk⟩ := common_shift hc hf hg (by
      intro x hx
      obtain ⟨a, b, _, hw, he⟩ := hspec x (ha hx.1)
      exact align hw ((he _).mp (hfa x hx.1)) ((he _).mp (hgb x hx.2)))
    let w := fun x ↦ g x + 30 * (k : ℝ)
    have hw : Continuous w := hg.add continuous_const
    have hwb : ∀ x ∈ B, R x (w x) := by
      intro x hx
      obtain ⟨a, b, _, _, he⟩ := hspec x (hb hx)
      exact (he _).mpr (((he _).mp (hgb x hx)).shift k)
    let U := {x | R x (f x)} ∩ {x | R x (w x)} ∩ {x | |f x - w x| < 15}
    have hu : IsOpen U := ((hopen _ hf).inter (hopen _ hw)).inter
      (isOpen_lt (hf.sub hw).abs continuous_const)
    have hd : Disjoint (A \ U) (B \ U) := disjoint_left.mpr fun x h₁ h₂ ↦
      h₁.2 ⟨⟨hfa x h₁.1, hwb x h₂.1⟩, hk x ⟨h₁.1, h₂.1⟩⟩
    obtain ⟨u, hu₀, hu₁, hub⟩ := exists_continuous_zero_one_of_isClosed
      (hA.sdiff hu) (hB.sdiff hu) hd
    refine ⟨fun x ↦ (1 - u x) * f x + u x * w x,
      ((continuous_const.sub u.continuous).mul hf).add (u.continuous.mul hw), ?_⟩
    intro x hx
    by_cases hxu : x ∈ U
    · obtain ⟨a, b, _, hw', he⟩ := hspec x (union_subset ha hb hx)
      exact (he _).mpr (interpolate hw' ((he _).mp hxu.1.1)
        ((he _).mp hxu.1.2) hxu.2 (hub x))
    rcases hx with hx | hx
    · simpa only [show u x = 0 from hu₀ ⟨hx, hxu⟩, sub_zero, one_mul, zero_mul, add_zero]
        using hfa x hx
    · simpa only [show u x = 1 from hu₁ ⟨hx, hxu⟩, sub_self, zero_mul, one_mul, zero_add]
        using hwb x hx
  · rintro K _ ⟨f, hf, h⟩
    exact ⟨_, hopen f hf, fun x hx ↦ h x hx, fun _ hs _ ↦ ⟨f, hf, fun _ hx ↦ hs hx⟩⟩

end TopologyByExample.DendroidTrees

end

/-!
# Removing triple intersections

Place three overlapping arcs evenly around a circle, represented by periodic
bands in the real line. To shrink an open triple covering a closed set, select
values on the part where at most two choices are available. Tight bands around
the corresponding centers and the intervening arcs express these constraints.
The selection extends over the remainder where all three choices are available.
Pulling back the three larger bands gives the desired shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.DendroidTrees

variable {X : Type} [MetricSpace X] {U V W Z : Set X}

private def Allowed (U V W : Set X) (x : X) (t : ℝ) : Prop :=
  (x ∈ U ∧ Band (-1) 1 t) ∨ (x ∈ V ∧ Band 9 11 t) ∨ (x ∈ W ∧ Band 19 21 t) ∨
  (x ∈ U ∧ x ∈ V ∧ Band (-1) 11 t) ∨ (x ∈ V ∧ x ∈ W ∧ Band 9 21 t) ∨
  (x ∈ W ∧ x ∈ U ∧ Band 19 31 t)

private theorem open_allowed (hu : IsOpen U) (hv : IsOpen V) (hw : IsOpen W)
    (f : X → ℝ) (hf : Continuous f) : IsOpen {x | Allowed U V W x (f x)} :=
  (hu.inter (open_band (-1) 1 hf)).union <|
    (hv.inter (open_band 9 11 hf)).union <|
    (hw.inter (open_band 19 21 hf)).union <|
    (hu.inter (hv.inter (open_band (-1) 11 hf))).union <|
    (hv.inter (hw.inter (open_band 9 21 hf))).union <|
    hw.inter (hu.inter (open_band 19 31 hf))

omit [MetricSpace X] in
private theorem allowed_spec {x : X} (hx : x ∈ U ∪ V ∪ W) (ht : x ∉ U ∩ V ∩ W) :
    ∃ a b : ℝ, a < b ∧ b - a < 15 ∧ ∀ t, Allowed U V W x t ↔ Band a b t := by
  by_cases hu : x ∈ U <;> by_cases hv : x ∈ V <;> by_cases hw : x ∈ W
  · exact (ht ⟨⟨hu, hv⟩, hw⟩).elim
  · refine ⟨-1, 11, by norm_num, by norm_num, fun t ↦ ?_⟩
    simp only [Allowed, hu, hv, hw, true_and, false_and, false_or, or_false]
    exact ⟨fun h ↦ h.elim (fun h ↦ h.mono le_rfl (by norm_num))
      (fun h ↦ h.elim (fun h ↦ h.mono (by norm_num) le_rfl) id), fun h ↦ .inr (.inr h)⟩
  · refine ⟨19, 31, by norm_num, by norm_num, fun t ↦ ?_⟩
    simp only [Allowed, hu, hv, hw, true_and, false_and, false_or]
    refine ⟨?_, fun h ↦ .inr (.inr h)⟩
    rintro (⟨n, hn, hn'⟩ | h | h)
    · exact ⟨n - 1, by push_cast; linarith, by push_cast; linarith⟩
    · exact h.mono le_rfl (by norm_num)
    · exact h
  · exact ⟨-1, 1, by norm_num, by norm_num, by simp [Allowed, hu, hv, hw]⟩
  · refine ⟨9, 21, by norm_num, by norm_num, fun t ↦ ?_⟩
    simp only [Allowed, hu, hv, hw, true_and, false_and, false_or, or_false]
    exact ⟨fun h ↦ h.elim (fun h ↦ h.mono le_rfl (by norm_num))
      (fun h ↦ h.elim (fun h ↦ h.mono (by norm_num) le_rfl) id), fun h ↦ .inr (.inr h)⟩
  · exact ⟨9, 11, by norm_num, by norm_num, by simp [Allowed, hu, hv, hw]⟩
  · exact ⟨19, 21, by norm_num, by norm_num, by simp [Allowed, hu, hv, hw]⟩
  · simp only [mem_union, hu, hv, or_self, hw] at hx

private theorem band_cover (t : ℝ) : Band (-6) 6 t ∨ Band 4 16 t ∨ Band 14 26 t := by
  let n := ⌊(t + 5) / 30⌋
  have hlo : (n : ℝ) ≤ (t + 5) / 30 := Int.floor_le _
  have hhi : (t + 5) / 30 < n + 1 := Int.lt_floor_add_one _
  by_cases ht : t < 6 + 30 * n
  · exact .inl ⟨n, by linarith, ht⟩
  by_cases ht' : t < 16 + 30 * n
  · exact .inr (.inl ⟨n, by linarith, ht'⟩)
  exact .inr (.inr ⟨n, by linarith, by linarith⟩)

private theorem band_order {t : ℝ} (hu : Band (-6) 6 t) (hv : Band 4 16 t)
    (hw : Band 14 26 t) : False := by
  obtain ⟨i, hi, hi'⟩ := hu
  obtain ⟨j, hj, hj'⟩ := hv
  obtain ⟨k, hk, hk'⟩ := hw
  have hij : i = j := by
    rcases lt_trichotomy i j with h | h | h
    · have : (i : ℝ) + 1 ≤ j := by exact_mod_cast h
      linarith
    · exact h
    · have : (j : ℝ) + 1 ≤ i := by exact_mod_cast h
      linarith
  subst j
  rcases lt_trichotomy i k with h | h | h
  · have : (i : ℝ) + 1 ≤ k := by exact_mod_cast h
    linarith
  · subst k
    linarith
  · have : (k : ℝ) + 1 ≤ i := by exact_mod_cast h
    linarith

omit [MetricSpace X] in
private theorem allowed_cover {x : X} {t : ℝ} (h : Allowed U V W x t) :
    (x ∈ U ∧ Band (-6) 6 t) ∨ (x ∈ V ∧ Band 4 16 t) ∨ (x ∈ W ∧ Band 14 26 t) := by
  rcases h with ⟨hu, h⟩ | ⟨hv, h⟩ | ⟨hw, h⟩ | ⟨hu, hv, n, hn, hn'⟩ |
    ⟨hv, hw, n, hn, hn'⟩ | ⟨hw, hu, n, hn, hn'⟩
  · exact .inl ⟨hu, h.mono (by norm_num) (by norm_num)⟩
  · exact .inr (.inl ⟨hv, h.mono (by norm_num) (by norm_num)⟩)
  · exact .inr (.inr ⟨hw, h.mono (by norm_num) (by norm_num)⟩)
  · by_cases ht : t < 6 + 30 * n
    · exact .inl ⟨hu, n, by linarith, ht⟩
    exact .inr (.inl ⟨hv, n, by linarith, by linarith⟩)
  · by_cases ht : t < 16 + 30 * n
    · exact .inr (.inl ⟨hv, n, by linarith, ht⟩)
    exact .inr (.inr ⟨hw, n, by linarith, by linarith⟩)
  · by_cases ht : t < 26 + 30 * n
    · exact .inr (.inr ⟨hw, n, by linarith, ht⟩)
    exact .inl ⟨hu, n + 1, by push_cast; linarith, by push_cast; linarith⟩

/-- A triple of open sets covering a closed subset of a dendroid can be
shrunk to an open triple still covering that subset and meeting nowhere. -/
theorem shrink_triple (hX : Dendroids.Dendroid X) (hu : IsOpen U) (hv : IsOpen V)
    (hw : IsOpen W) (hz : IsClosed Z) (hcov : Z ⊆ U ∪ V ∪ W) :
    ∃ A B C : Set X, IsOpen A ∧ IsOpen B ∧ IsOpen C ∧ A ⊆ U ∧ B ⊆ V ∧ C ⊆ W ∧
      Z ⊆ A ∪ B ∪ C ∧ ∀ x ∈ A, x ∈ B → x ∉ C := by
  obtain ⟨f, hf, hs⟩ := periodic_selection hX (hz.sdiff ((hu.inter hv).inter hw))
    (open_allowed hu hv hw) (fun _ hx ↦ allowed_spec (hcov hx.1) hx.2)
  refine ⟨_, _, _, hu.inter (open_band (-6) 6 hf), hv.inter (open_band 4 16 hf),
    hw.inter (open_band 14 26 hf), inter_subset_left, inter_subset_left, inter_subset_left,
    ?_, fun x ha hb hc ↦ band_order ha.2 hb.2 hc.2⟩
  intro x hx
  rw [union_assoc]
  by_cases ht : x ∈ U ∩ V ∩ W
  · rcases band_cover (f x) with h | h | h
    · exact .inl ⟨ht.1.1, h⟩
    · exact .inr (.inl ⟨ht.1.2, h⟩)
    · exact .inr (.inr ⟨ht.2, h⟩)
  exact allowed_cover (hs x ⟨hx, ht⟩)

end TopologyByExample.DendroidTrees

end

/-!
# Arbitrarily fine closed covers of a dendroid with no triple intersections

Remove each triple intersection in turn, shrinking the three sets over the
closed part left uncovered by all other members. A final shrinking gives a
closed cover whose interiors still cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample.DendroidTrees

variable {X ι : Type} [MetricSpace X] {u : ι → Set X}

/-- No point belongs to three distinct members. -/
def OrderTwo (F : ι → Set X) : Prop :=
  ∀ x i j k, x ∈ F i → x ∈ F j → x ∈ F k → i ≠ j → i ≠ k → j = k

private theorem remove_triple (hX : Dendroids.Dendroid X) (hu : ∀ i, IsOpen (u i))
    (hcov : ∀ x, ∃ i, x ∈ u i) {a b c : ι} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ v : ι → Set X, (∀ i, IsOpen (v i)) ∧ (∀ i, v i ⊆ u i) ∧
      (∀ x, ∃ i, x ∈ v i) ∧ ∀ x ∈ v a, x ∈ v b → x ∉ v c := by
  classical
  let Z := (⋃ i ∈ ({a, b, c} : Set ι)ᶜ, u i)ᶜ
  have hz : IsClosed Z := (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hu i).isClosed_compl
  have hsub : Z ⊆ u a ∪ u b ∪ u c := by
    intro x hx
    obtain ⟨i, hi⟩ := hcov x
    have : i ∈ ({a, b, c} : Set ι) := by
      by_contra hn
      exact hx (mem_iUnion₂.mpr ⟨i, hn, hi⟩)
    simp only [mem_insert_iff, mem_singleton_iff] at this
    rcases this with rfl | rfl | rfl
    · exact .inl (.inl hi)
    · exact .inl (.inr hi)
    · exact .inr hi
  obtain ⟨A, B, C, hA, hB, hC, ha, hb, hc, hcov', hdis⟩ :=
    shrink_triple hX (hu a) (hu b) (hu c) hz hsub
  let v (i : ι) := if i = a then A else if i = b then B else if i = c then C else u i
  have va : v a = A := by simp only [↓reduceIte, v]
  have vb : v b = B := by simp only [hab.symm, ↓reduceIte, v]
  have vc : v c = C := by simp only [hac.symm, ↓reduceIte, hbc.symm, v]
  refine ⟨v, ?_, ?_, ?_, by rw [va, vb, vc]; exact hdis⟩
  · intro i
    dsimp only [v]
    split_ifs <;> first | assumption | exact hu i
  · intro i
    dsimp only [v]
    split_ifs with hi hi' hi''
    · exact hi.symm ▸ ha
    · exact hi'.symm ▸ hb
    · exact hi''.symm ▸ hc
    · exact Subset.rfl
  · intro x
    by_cases hx : x ∈ Z
    · rcases hcov' hx with (hx | hx) | hx
      · exact ⟨a, va.symm ▸ hx⟩
      · exact ⟨b, vb.symm ▸ hx⟩
      · exact ⟨c, vc.symm ▸ hx⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (not_not.mp hx)
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hi
    exact ⟨i, by simpa only [hi.1, ↓reduceIte, hi.2.1, hi.2.2, v] using hxi⟩

private theorem remove_triples (hX : Dendroids.Dendroid X) (hu : ∀ i, IsOpen (u i))
    (hcov : ∀ x, ∃ i, x ∈ u i) (s : Finset (ι × ι × ι)) :
    ∃ v : ι → Set X, (∀ i, IsOpen (v i)) ∧ (∀ i, v i ⊆ u i) ∧ (∀ x, ∃ i, x ∈ v i) ∧
      ∀ t ∈ s, ∀ x, x ∈ v t.1 → x ∈ v t.2.1 → x ∈ v t.2.2 →
        t.1 ≠ t.2.1 → t.1 ≠ t.2.2 → t.2.1 = t.2.2 := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨u, hu, fun _ ↦ Subset.rfl, hcov, by simp⟩
  | @insert t s _ ih =>
    obtain ⟨v, hv, hs, hc, horder⟩ := ih
    by_cases h : t.1 ≠ t.2.1 ∧ t.1 ≠ t.2.2 ∧ t.2.1 ≠ t.2.2
    · obtain ⟨w, hw, hwv, hwc, hd⟩ := remove_triple hX hv hc h.1 h.2.1 h.2.2
      refine ⟨w, hw, fun i ↦ (hwv i).trans (hs i), hwc, ?_⟩
      intro r hr x hx hy hz
      rcases Finset.mem_insert.mp hr with rfl | hr
      · exact (hd x hx hy hz).elim
      exact horder r hr x (hwv _ hx) (hwv _ hy) (hwv _ hz)
    · refine ⟨v, hv, hs, hc, ?_⟩
      intro r hr x hx hy hz
      rcases Finset.mem_insert.mp hr with rfl | hr
      · intro hab hac
        exact by_contra (fun hbc ↦ h ⟨hab, hac, hbc⟩)
      exact horder r hr x hx hy hz

/-- Every finite open cover of a dendroid has a pointwise shrinking of
multiplicity at most two. -/
theorem shrink_orderTwo [Finite ι] (hX : Dendroids.Dendroid X) (hu : ∀ i, IsOpen (u i))
    (hcov : ∀ x, ∃ i, x ∈ u i) :
    ∃ v : ι → Set X, (∀ i, IsOpen (v i)) ∧ (∀ i, v i ⊆ u i) ∧
      (∀ x, ∃ i, x ∈ v i) ∧ OrderTwo v := by
  let : Fintype ι := Fintype.ofFinite ι
  obtain ⟨v, hv, hs, hc, horder⟩ := remove_triples hX hu hcov Finset.univ
  exact ⟨v, hv, hs, hc, fun x a b c ↦ horder (a, b, c) (Finset.mem_univ _) x⟩

/-- Every dendroid has covering dimension at most one. -/
theorem dimension (hX : Dendroids.Dendroid X) : DimAtMostOneSpace X := by
  refine ⟨fun m U hu hc ↦ ?_⟩
  obtain ⟨V, ho, hs, hv, h⟩ := shrink_orderTwo hX hu
    (fun x ↦ mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, U i))
  refine ⟨V, ho, hs, eq_univ_of_forall (fun x ↦ mem_iUnion.mpr (hv x)), fun x ↦ ?_⟩
  apply le_of_not_gt
  intro hcard
  obtain ⟨i, j, k, hi, hj, hk, hij, hik, hjk⟩ := (two_lt_ncard_iff (toFinite _)).mp hcard
  exact hjk (h x i j k hi hj hk hij hik)

/-- Dendroids have arbitrarily fine finite closed covers of multiplicity
at most two with interiors covering the space. -/
theorem fine_orderTwo (hX : Dendroids.Dendroid X) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (ι : Type) (_ : Finite ι) (F : ι → Set X), (∀ i, IsClosed (F i)) ∧
      (∀ x, ∃ i, x ∈ interior (F i)) ∧ (∀ i, ∀ x ∈ F i, ∀ y ∈ F i, dist x y < δ) ∧
      OrderTwo F := by
  let : CompactSpace X := hX.1.1.2.1
  obtain ⟨m, F, hf, hc, hm, hd⟩ := (dimension hX).out.small_closed_cover hδ
  refine ⟨Fin m, inferInstance, F, hf, fun x ↦ mem_iUnion.mp
    (hc.symm ▸ mem_univ x : x ∈ ⋃ i, interior (F i)), hd, ?_⟩
  intro x i j k hi hj hk hij hik
  exact by_contra fun hjk ↦ (hm x).not_gt
    ((two_lt_ncard_iff (toFinite _)).mpr ⟨i, j, k, hi, hj, hk, hij, hik, hjk⟩)

end TopologyByExample.DendroidTrees

end
