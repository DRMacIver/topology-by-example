/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Theorems.AdaptiveSelections
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Tactic.Linarith

/-!
# A partition relation for Luzin sets and families of closures

An ultrafilter gives a tree of choices homogeneous for a fixed colour. Keep
only countably many offers at each node, still covering by closures. On a
Luzin set the boundaries of these open sets are countable. Isolate them
all and apply Pawlikowski's theorem to obtain a homogeneous play covering
the space by closures. Under CH, a dense symmetric Luzin set shows that
this partition relation can hold even when a family covering finite sets
by closures admits no countable subfamily doing so.

W. Just proved that if there is a Luzin set then there is one failing this covering property, as
reported by M. Scheepers in *Open Problems in Topology II*, p. 76. The form of Pawlikowski's
theorem used here is `CoverGames.adaptive_selection`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.LuzinPartition

open CoverGames Opit2Ch01To17 SetTheory Set Filter TopologicalSpace

variable {L : Set ℝ}

/-- Boundaries of open sets are countable on a Luzin set. -/
private theorem boundary (hL : SetTheory.IsLuzinSet L) {V : Set L} (ho : IsOpen V) :
    (closure V \ V).Countable := by
  have hn : IsNowhereDense (closure V \ V) := by
    rw [IsNowhereDense, (isClosed_closure.sdiff ho).closure_eq]
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (interior_subset hx).1 _ isOpen_interior hx
    exact (interior_subset hy).2 hy'
  have hc := hL.2 _ hn.image_val.isMeagre
  refine (hc.preimage Subtype.val_injective).mono fun x hx ↦ ?_
  exact ⟨x.property, mem_image_of_mem Subtype.val hx⟩

/-- Declare the points of a set isolated while preserving the old
neighbourhoods at the remaining points. -/
@[instance_reducible] private def isolate {X : Type} [TopologicalSpace X] (D : Set X) :
    TopologicalSpace X where
  IsOpen V := ∀ x ∈ V, x ∉ D → x ∈ interior V
  isOpen_univ _ _ _ := by rw [interior_univ]; trivial
  isOpen_inter _ _ ha hb x hx hd := by
    rw [interior_inter]
    exact ⟨ha _ hx.1 hd, hb _ hx.2 hd⟩
  isOpen_sUnion S hs x hx hd := by
    obtain ⟨V, hv, hx⟩ := hx
    exact interior_mono (subset_sUnion_of_mem hv) (hs _ hv _ hx hd)

/-- Isolating countably many points of a Luzin set preserves Rothberger's property.
The even turns cover a relatively dense sequence outside the isolated set,
and the odd turns cover the countable remainder. -/
private theorem refined_rothberger (hL : SetTheory.IsLuzinSet L) {D : Set L} (hd : D.Countable) :
    @Wins .point .one .sequence L (isolate D) := by
  classical
  have hne : (Dᶜ : Set L).Nonempty := by
    by_contra! h
    have he : D = univ := eq_univ_of_forall fun x ↦ by_contra fun hx ↦
      notMem_empty x (h ▸ (show x ∈ Dᶜ from hx))
    exact hL.1 (countable_coe_iff.mp (countable_univ_iff.mp (he ▸ hd)))
  have : Nonempty ↥(Dᶜ : Set L) := hne.to_subtype
  have : Nonempty L := ⟨hne.choose⟩
  obtain ⟨d, hd'⟩ := exists_dense_seq ↥(Dᶜ : Set L)
  apply @of_choices L (isolate D)
  intro U hu
  choose f hf hfx using fun n (x : L) ↦ (hu n).2.2.2 {x} ⟨x, rfl⟩
  let V : Set L := ⋃ n, interior (f (2 * n) (d n))
  have hv : IsOpen V := isOpen_iUnion fun _ ↦ isOpen_interior
  have hsub : Dᶜ ⊆ closure V := by
    intro x hx
    have hm : (⟨x, hx⟩ : ↥(Dᶜ : Set L)) ∈ closure (range d) := hd' _
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image] at hm
    refine closure_mono ?_ (show x ∈ closure (Subtype.val '' range d) from hm)
    rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
    exact mem_iUnion.mpr ⟨n, (hu _).2.1 _ (hf _ _) _ (hfx _ _ (mem_singleton _))
      (d n).property⟩
  have hc : (Vᶜ : Set L).Countable := by
    refine (hd.union (boundary hL hv)).mono fun x hx ↦ ?_
    exact or_iff_not_imp_left.mpr fun h ↦ ⟨hsub h, hx⟩
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp hc
  refine ⟨fun n ↦ f n (if n % 2 = 0 then (d (n / 2)).val else g (n / 2)),
    fun n ↦ hf n _, fun x ↦ ?_⟩
  by_cases hx : x ∈ V
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact ⟨2 * n, by simpa using interior_subset hn⟩
  obtain ⟨n, rfl⟩ := hg hx
  refine ⟨2 * n + 1, ?_⟩
  dsimp only
  rw [ite_eq_right (by omega), show (2 * n + 1) / 2 = n by omega]
  exact hfx _ _ (mem_singleton _)

/-- Every countably branching tree of countable covers by closures of
open sets has a branch covering the Luzin set by these closures. -/
private theorem branch (hL : SetTheory.IsLuzinSet L) (A : List ℕ → ℕ → Set L)
    (ho : ∀ s j, IsOpen (A s j)) (hc : ∀ s x, ∃ j, x ∈ closure (A s j)) :
    ∃ (s : ℕ → List ℕ) (j : ℕ → ℕ), (∀ n, s (n + 1) = j n :: s n) ∧
      ∀ x, ∃ n, x ∈ closure (A (s n) (j n)) := by
  let D := ⋃ s, ⋃ j, closure (A s j) \ A s j
  have hd : D.Countable := countable_iUnion fun s ↦ countable_iUnion fun j ↦ boundary hL (ho s j)
  have hu (s j) : @IsOpen _ (isolate D) (closure (A s j)) := by
    intro x hx hx'
    refine interior_mono subset_closure ?_
    rw [(ho s j).interior_eq]
    exact by_contra fun hn ↦ hx' (mem_iUnion₂.mpr ⟨s, j, hx, hn⟩)
  have hn : Nonempty L := by
    by_contra h
    exact hL.1 (countable_empty.mono fun x hx ↦ (h ⟨⟨x, hx⟩⟩).elim)
  obtain ⟨s, j, -, hs, hj⟩ := @adaptive_selection L (List ℕ) (isolate D) _
    (refined_rothberger hL hd) hn
    (fun s j ↦ closure (A s j)) hu hc (by simp) [] fun s j ↦ j :: s
  exact ⟨s, j, hs, hj⟩

/-- Every cover by closures of open sets has a countable such subcover. -/
private theorem enumerate (hL : SetTheory.IsLuzinSet L) {U : Set (Set L)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ∀ x, ∃ u ∈ U, x ∈ closure u) :
    ∃ A : ℕ → Set L, (∀ j, A j ∈ U) ∧ ∀ x, ∃ j, x ∈ closure (A j) := by
  have : Nonempty L := by
    by_contra h
    exact hL.1 (countable_empty.mono fun x hx ↦ (h ⟨⟨x, hx⟩⟩).elim)
  choose f hf hfx using hc
  obtain ⟨d, hd⟩ := exists_dense_seq L
  let V := ⋃ i, f (d i)
  have hv : IsOpen V := isOpen_iUnion fun i ↦ ho _ (hf (d i))
  have hdv : Dense V := by
    rw [← dense_closure]
    refine hd.mono ?_
    rintro _ ⟨i, rfl⟩
    exact closure_mono (subset_iUnion (fun i ↦ f (d i)) i) (hfx _)
  have hrem : (Vᶜ : Set L).Countable := by
    refine (boundary hL hv).mono ?_
    exact fun x hx ↦ ⟨hdv x, hx⟩
  obtain ⟨A, ha⟩ := ((countable_range (f ∘ d)).union (hrem.image f)).exists_eq_range
    ((range_nonempty _).mono subset_union_left)
  refine ⟨A, fun j ↦ ?_, fun x ↦ ?_⟩
  · have h : A j ∈ range (f ∘ d) ∪ (f '' Vᶜ) := ha ▸ mem_range_self j
    rcases h with ⟨i, hi⟩ | ⟨y, -, hy⟩
    · rw [← hi]
      exact hf _
    exact hy ▸ hf y
  by_cases hx : x ∈ V
  · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ : f (d i) ∈ range A := ha ▸ Or.inl (mem_range_self i)
    exact ⟨j, hj.symm ▸ subset_closure hi⟩
  obtain ⟨j, hj⟩ : f x ∈ range A := ha ▸ Or.inr (mem_image_of_mem f hx)
  exact ⟨j, hj.symm ▸ hfx x⟩

private theorem closed_cover_filter {U : Set (Set L)} (hu : U ∈ kOmegaOpenFamilies L) :
    ∃ p : Ultrafilter (Set L), U ∈ p ∧ ∀ x, {u | x ∈ closure u} ∈ p := by
  choose r hr hsub using hu.2
  let q := Ultrafilter.of (atTop : Filter (Finset L))
  refine ⟨q.map r, Ultrafilter.mem_map.mpr (Ultrafilter.of_le _ ?_), fun x ↦
    Ultrafilter.mem_map.mpr (Ultrafilter.of_le _ ?_)⟩
  · exact Eventually.of_forall hr
  exact eventually_atTop.mpr ⟨{x}, fun s hs ↦ hsub s (hs (Finset.mem_singleton_self _))⟩

private theorem colour (p : Ultrafilter (Set L)) (c : Set L → Set L → Bool) :
    ∃ b, {u | {v | c u v = b} ∈ p} ∈ p := by
  rcases p.mem_or_compl_mem {u | {v | c u v = true} ∈ p} with h | h
  · exact ⟨true, h⟩
  refine ⟨false, mem_of_superset (f := (p : Filter (Set L))) h fun u hu ↦ ?_⟩
  have hv := (p.mem_or_compl_mem {v | c u v = true}).resolve_left hu
  exact mem_of_superset (f := (p : Filter (Set L))) hv fun v hv ↦ Bool.eq_false_iff.mpr hv

/-- The partition relation for covers by closures holds on every Luzin set of reals. -/
public theorem partition (hL : SetTheory.IsLuzinSet L) :
    ∀ U ∈ kOmegaOpenFamilies L, ∀ c : Set L → Set L → Bool, (∀ u v, c u v = c v u) →
      ∃ b : Bool, ∃ V ⊆ U, V ∈ kOpenFamilies L ∧
        ∀ u ∈ V, ∀ v ∈ V, u ≠ v → c u v = b := by
  intro U hu c hsymm
  obtain ⟨p, hp, hpx⟩ := closed_cover_filter hu
  obtain ⟨b, hb⟩ := colour p c
  let G := U ∩ {u | {v | c u v = b} ∈ p}
  let S := {Q : Set (Set L) // Q ⊆ G ∧ Q ∈ p}
  let s₀ : S := ⟨G, subset_rfl, inter_mem (f := (p : Filter (Set L))) hp hb⟩
  have hcov (s : S) (x : L) : ∃ u ∈ s.val, x ∈ closure u := by
    obtain ⟨u, hs, hx⟩ := Filter.nonempty_of_mem
      (inter_mem (f := (p : Filter (Set L))) s.property.2 (hpx x))
    exact ⟨u, hs, hx⟩
  choose A ha hac using fun s : S ↦ enumerate hL (fun u h ↦
    (hu.1.1.1 u (s.property.1 h).1).1) (hcov s)
  have hgood (s : S) (j : ℕ) : A s j ∈ G := s.property.1 (ha s j)
  let next (s : S) (j : ℕ) : S :=
    ⟨s.val ∩ {v | c (A s j) v = b}, inter_subset_left.trans s.property.1,
      inter_mem (f := (p : Filter (Set L))) s.property.2 (hgood s j).2⟩
  let q : List ℕ → S := List.rec s₀ fun j _ s ↦ next s j
  obtain ⟨s, j, hs, hj⟩ := branch hL (fun t ↦ A (q t)) (fun t i ↦
    (hu.1.1.1 _ (hgood (q t) i).1).1) (fun t ↦ hac (q t))
  let f (i : ℕ) := A (q (s i)) (j i)
  have hf (i) : f i ∈ U := (hgood _ _).1
  have hm : Antitone fun i ↦ (q (s i)).val := by
    apply antitone_nat_of_succ_le
    intro i
    rw [hs]
    exact inter_subset_left
  have hcol {i k : ℕ} (h : i < k) : c (f i) (f k) = b := by
    have hk : f k ∈ (q (s (i + 1))).val := hm h (ha _ _)
    rw [hs] at hk
    exact hk.2
  refine ⟨b, range f, range_subset_iff.mpr hf, ⟨⟨?_, ?_⟩, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact hu.1.1.1 _ (hf i)
  · intro x
    obtain ⟨i, hi⟩ := hj x
    exact closure_mono (subset_sUnion_of_mem (mem_range_self i)) hi
  · apply eq_univ_of_forall
    intro x
    obtain ⟨i, hi⟩ := hj x
    exact mem_iUnion₂.mpr ⟨f i, mem_range_self i, hi⟩
  rintro _ ⟨i, rfl⟩ _ ⟨k, rfl⟩ hne
  rcases lt_or_gt_of_ne (show i ≠ k from fun h ↦ hne (congrArg f h)) with h | h
  · exact hcol h
  exact (hsymm _ _).trans (hcol h)

/-- TBE-OP-3018 has a negative answer in ZFC. -/
public theorem op3018 : ¬ ScheepersLuzinSetWithoutKOmegaPartition := by
  rintro ⟨L, hl, hn⟩
  exact hn (partition hl)

open Topology

/-- Around a finite set use short right-hand intervals. A point and its negative
can both belong to the closure only at prescribed endpoints. -/
private theorem intervals (F : Finset ℝ) :
    ∃ V : Set ℝ, IsOpen V ∧ (F : Set ℝ) ⊆ closure V ∧
      ∀ x ∈ closure V, -x ∈ closure V → x ∈ F := by
  have hi : ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ a ∈ F, ∀ b ∈ F, a + b < 0 → a + b + δ + δ < 0 := by
    refine (eventually_all_finite F.finite_toSet).mpr fun a _ ↦
      (eventually_all_finite F.finite_toSet).mpr fun b _ ↦ ?_
    by_cases h : a + b < 0
    · have ho : IsOpen {δ : ℝ | a + b + δ + δ < 0} := isOpen_lt (by fun_prop) continuous_const
      have hz : ∀ᶠ δ : ℝ in 𝓝[>] 0, a + b + δ + δ < 0 :=
        nhdsWithin_le_nhds (ho.mem_nhds (by simpa using h))
      exact hz.mono fun _ hh _ ↦ hh
    exact Eventually.of_forall fun _ h' ↦ (h h').elim
  obtain ⟨δ, hd, hδ⟩ := (hi.and self_mem_nhdsWithin).exists
  have hp : 0 < δ := hδ
  let V := ⋃ a ∈ F, Ioo a (a + δ)
  have he : closure V = ⋃ a ∈ F, Icc a (a + δ) := by
    unfold V
    rw [Finset.closure_biUnion]
    exact iUnion_congr fun a ↦ iUnion_congr fun _ ↦ closure_Ioo (lt_add_of_pos_right a hp).ne
  refine ⟨V, isOpen_biUnion fun _ _ ↦ isOpen_Ioo, ?_, ?_⟩
  · rw [he]
    exact fun a ha ↦ mem_iUnion₂.mpr ⟨a, ha, le_rfl, le_add_of_nonneg_right hp.le⟩
  rw [he]
  intro x hx hy
  obtain ⟨a, ha, hal, har⟩ := mem_iUnion₂.mp hx
  obtain ⟨b, hb, hbl, hbr⟩ := mem_iUnion₂.mp hy
  have h : 0 ≤ a + b := le_of_not_gt fun h ↦ by linarith [hd a ha b hb h]
  exact (show a = x by linarith) ▸ ha

private def pairs (U : Set L) : Set ℝ :=
  {x | x ∈ Subtype.val '' closure U ∧ -x ∈ Subtype.val '' closure U}

private theorem few_pairs (hL : Dense L) (hn : ¬ L.Countable)
    (hs : ∀ x ∈ L, -x ∈ L) (F : Finset L) :
    ∃ U : Set L, (IsOpen U ∧ U.Nonempty ∧ ¬ Dense U) ∧
      (pairs U).Finite ∧ (F : Set L) ⊆ closure U := by
  classical
  obtain ⟨x₀, hx₀⟩ := hL.nonempty
  let T := insert x₀ (F.image Subtype.val)
  obtain ⟨V, hv, ht, hp⟩ := intervals T
  let U := (Subtype.val : L → ℝ) ⁻¹' V
  have he : closure (Subtype.val '' U : Set ℝ) = closure V := by
    apply le_antisymm (closure_mono (image_preimage_subset _ _))
    apply closure_minimal _ isClosed_closure
    exact (hL.open_subset_closure_inter hv).trans (closure_mono fun x h ↦
      ⟨⟨x, h.2⟩, h.1, rfl⟩)
  have he' (x : L) : x ∈ closure U ↔ x.val ∈ closure V := by
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, he]
    rfl
  have hfin : (pairs U).Finite := by
    refine T.finite_toSet.subset ?_
    intro x hx
    have hs' : Subtype.val '' closure U ⊆ closure V := by
      rintro _ ⟨y, hy, rfl⟩
      exact (he' y).mp hy
    exact hp x (hs' hx.1) (hs' hx.2)
  refine ⟨U, ⟨hv.preimage continuous_subtypeVal, ?_, ?_⟩, hfin, fun x hx ↦ ?_⟩
  · exact closure_nonempty_iff.mp ⟨⟨x₀, hx₀⟩, (he' _).mpr (ht (Finset.mem_insert_self _ _))⟩
  · intro hd
    apply hn
    refine hfin.countable.mono fun x hx ↦ ?_
    exact ⟨⟨⟨x, hx⟩, hd _, rfl⟩, ⟨⟨-x, hs x hx⟩, hd _, rfl⟩⟩
  exact (he' x).mpr (ht (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hx)))

/-- On a dense uncountable symmetric set, the open sets whose closures contain
only finitely many symmetric pairs obstruct the countable subcover property. -/
private theorem no_countable (hL : Dense L) (hn : ¬ L.Countable)
    (hs : ∀ x ∈ L, -x ∈ L) :
    ¬ ∀ U ∈ kOmegaOpenFamilies L, ∃ V ⊆ U, V.Countable ∧ V ∈ kOmegaOpenFamilies L := by
  classical
  let U := {u : Set L | (IsOpen u ∧ u.Nonempty ∧ ¬ Dense u) ∧ (pairs u).Finite}
  have hf (F : Finset L) : ∃ u ∈ U, (F : Set L) ⊆ closure u := by
    obtain ⟨u, hu, hp, hc⟩ := few_pairs hL hn hs F
    exact ⟨u, ⟨hu, hp⟩, hc⟩
  have hc (x : L) : ∃ u ∈ U, x ∈ closure u := by
    obtain ⟨u, hu, hx⟩ := hf {x}
    exact ⟨u, hu, hx (Finset.mem_singleton_self x)⟩
  have hu : U ∈ kOmegaOpenFamilies L := by
    refine ⟨⟨⟨fun _ h ↦ h.1, fun x ↦ ?_⟩, eq_univ_of_forall fun x ↦ ?_⟩, hf⟩
    · obtain ⟨u, h, hx⟩ := hc x
      exact closure_mono (subset_sUnion_of_mem h) hx
    obtain ⟨u, h, hx⟩ := hc x
    exact mem_iUnion₂.mpr ⟨u, h, hx⟩
  intro h
  obtain ⟨V, hv, hvc, hv'⟩ := h U hu
  apply hn
  refine (hvc.biUnion fun v hvv ↦ (hv hvv).2.countable).mono ?_
  intro x hx
  let y : L := ⟨x, hx⟩
  let z : L := ⟨-x, hs x hx⟩
  obtain ⟨v, hvv, hpair⟩ := hv'.2 {y, z}
  exact mem_iUnion₂.mpr ⟨v, hvv, ⟨y, hpair (by simp), rfl⟩, ⟨z, hpair (by simp), rfl⟩⟩

/-- Add a countable dense subset and the reflections of all points. -/
private theorem symmetric (hL : SetTheory.IsLuzinSet L) :
    ∃ X : Set ℝ, SetTheory.IsLuzinSet X ∧ Dense X ∧ ∀ x ∈ X, -x ∈ X := by
  let D := range (denseSeq ℝ)
  let K := L ∪ D
  let X := K ∪ (Neg.neg '' K)
  have hk (M : Set ℝ) (hm : IsMeagre M) : (K ∩ M).Countable := by
    rw [show K = L ∪ D from rfl, union_inter_distrib_right]
    exact (hL.2 _ hm).union ((countable_range _).mono inter_subset_left)
  refine ⟨X, ⟨fun h ↦ hL.1 (h.mono (subset_union_left.trans subset_union_left)),
    fun M hm ↦ ?_⟩, (denseRange_denseSeq ℝ).mono (subset_union_right.trans subset_union_left), ?_⟩
  · have hh : IsMeagre (Neg.neg ⁻¹' M) :=
      IsMeagre.preimage_of_isOpenMap continuous_neg (Homeomorph.neg ℝ).isOpenMap hm
    rw [show X = K ∪ (Neg.neg '' K) from rfl, union_inter_distrib_right]
    refine (hk M hm).union (((hk _ hh).image Neg.neg).mono ?_)
    rintro _ ⟨⟨x, hx, rfl⟩, hm'⟩
    exact ⟨x, ⟨hx, hm'⟩, rfl⟩
  rintro x (hx | ⟨y, hy, rfl⟩)
  · exact Or.inr (mem_image_of_mem Neg.neg hx)
  exact Or.inl (by simpa only [neg_neg] using hy)

/-- The positive side of TBE-OP-3017 under CH. -/
public theorem op3017 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ScheepersLuzinSetKOmegaPartitionNotKOmegaLindelof := by
  obtain ⟨L, hL⟩ := exists_luzinSet_real_of_ch h
  obtain ⟨X, hx, hd, hs⟩ := symmetric hL
  exact ⟨X, hx, partition hx, no_countable hd hx.1 hs⟩

end TopologyByExample.OpenProblems.Resolved.LuzinPartition
