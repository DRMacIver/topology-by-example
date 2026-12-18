/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
import Mathlib.Tactic.TypeStar

/-!
# The strong Choquet game on open pieces

An open subspace inherits a winning strategy. Conversely, once the first player
marks a point of an open piece, the second player can keep the play in that piece.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Topology Set Filter

namespace TopologyByExample.StronglyChoquetSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A winning strategy restricts to any open subspace. -/
theorem of_openEmbedding {f : X → Y} (hf : IsOpenEmbedding f) (h : StronglyChoquetSpace Y) :
    StronglyChoquetSpace X := by
  obtain ⟨V, hv, hw⟩ := h.out
  let F (p : X × Set X) := (f p.1, f '' p.2)
  have hm (p) (hp : p.2 ∈ 𝓝 p.1) : (F p).2 ∈ 𝓝 (F p).1 := hf.image_mem_nhds.mpr hp
  refine ⟨fun n t p ↦ f ⁻¹' V n (F ∘ t) (F p), fun n t p hp ↦
    ⟨hf.continuous.continuousAt.preimage_mem_nhds (hv _ _ _ (hm p hp)).1, fun _ hx ↦
      hf.injective.mem_set_image.mp ((hv _ _ _ (hm p hp)).2 hx)⟩, fun p hp hr ↦ ?_⟩
  obtain ⟨y, hy⟩ := hw (F ∘ p) (fun n ↦ hm _ (hp n))
    (fun n ↦ image_subset_iff.mpr (hr n))
  obtain ⟨x, _, rfl⟩ := hy 0
  exact ⟨x, fun n ↦ hf.injective.mem_set_image.mp (hy n)⟩

/-- A strategy on an open piece can play in the ambient space when all marks
are in the piece. Every reply stays inside the piece. -/
private theorem play {f : X → Y} (hf : IsOpenEmbedding f) (h : StronglyChoquetSpace X) :
    ∃ V : (n : ℕ) → (Fin n → Y × Set Y) → Y × Set Y → Set Y,
      (∀ n t p, p.1 ∈ range f → p.2 ∈ 𝓝 p.1 →
        V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2 ∧ V n t p ⊆ range f) ∧
      ∀ p : ℕ → Y × Set Y, (∀ n, (p n).1 ∈ range f) → (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
        (∀ n, (p (n+1)).2 ⊆ V n (past p n) (p n)) → ∃ y, ∀ n, y ∈ (p n).2 := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · refine ⟨fun _ _ _ ↦ ∅, ?_, ?_⟩
    · rintro n t p ⟨x, _⟩
      exact isEmptyElim x
    intro p hp
    obtain ⟨x, _⟩ := hp 0
    exact isEmptyElim x
  obtain ⟨V, hv, hw⟩ := h.out
  let F (p : Y × Set Y) := (Function.invFun f p.1, f ⁻¹' p.2)
  have he (p : Y × Set Y) (hp : p.1 ∈ range f) : f (F p).1 = p.1 :=
    Function.invFun_eq hp
  have hm (p) (hp : p.1 ∈ range f) (hu : p.2 ∈ 𝓝 p.1) : (F p).2 ∈ 𝓝 (F p).1 :=
    hf.continuous.continuousAt.preimage_mem_nhds ((he p hp).symm ▸ hu)
  refine ⟨fun n t p ↦ f '' V n (F ∘ t) (F p), fun n t p hp hu ↦ ?_, fun p hp hu hr ↦ ?_⟩
  · obtain ⟨ha, hb⟩ := hv n (F ∘ t) (F p) (hm p hp hu)
    exact ⟨he p hp ▸ hf.image_mem_nhds.mpr ha, image_subset_iff.mpr hb, image_subset_range _ _⟩
  obtain ⟨x, hx⟩ := hw (F ∘ p) (fun n ↦ hm _ (hp n) (hu n))
    (fun n _ hz ↦ hf.injective.mem_set_image.mp (hr n hz))
  exact ⟨f x, fun n ↦ hx n⟩

/-- A disjoint sum is strongly Choquet exactly when both summands are. -/
theorem sum_iff :
    StronglyChoquetSpace (X ⊕ Y) ↔ StronglyChoquetSpace X ∧ StronglyChoquetSpace Y := by
  classical
  constructor
  · exact fun h ↦ ⟨of_openEmbedding .inl h, of_openEmbedding .inr h⟩
  rintro ⟨hx, hy⟩
  obtain ⟨V, hv, hw⟩ := play (IsOpenEmbedding.inl (Y := Y)) hx
  obtain ⟨W, hw', hz⟩ := play (IsOpenEmbedding.inr (X := X)) hy
  have other (z : X ⊕ Y) : z ∉ range Sum.inl ↔ z ∈ range Sum.inr := by
    rw [← compl_range_inl]; rfl
  let H (n) t (p : (X ⊕ Y) × Set (X ⊕ Y)) :=
    if p.1 ∈ range Sum.inl then V n t p else W n t p
  refine ⟨H, fun n t p hp ↦ ?_, fun p hp hr ↦ ?_⟩
  · unfold H
    split
    · have h := hv n t p (by assumption) hp
      exact ⟨h.1, h.2.1⟩
    have h := hw' n t p ((other _).mp (by assumption)) hp
    exact ⟨h.1, h.2.1⟩
  by_cases h : (p 0).1 ∈ range Sum.inl
  · have hall (n) : (p n).1 ∈ range Sum.inl := by
      induction n with
      | zero => exact h
      | succ n ih =>
        have ht := hr n (mem_of_mem_nhds (hp _))
        simp only [H, ite_eq_left ih] at ht
        exact (hv n _ _ ih (hp n)).2.2 ht
    exact hw p hall hp fun n ↦ by simpa only [H, ite_eq_left (hall n)] using hr n
  have hall (n) : (p n).1 ∉ range Sum.inl := by
    induction n with
    | zero => exact h
    | succ n ih =>
      have ht := hr n (mem_of_mem_nhds (hp _))
      simp only [H, ite_eq_right ih] at ht
      exact (other _).mpr ((hw' n _ _ ((other _).mp ih) (hp n)).2.2 ht)
  exact hz p (fun n ↦ (other _).mp (hall n)) hp fun n ↦ by
    simpa only [H, ite_eq_right (hall n)] using hr n

/-- When at most one point lies outside an open piece, wait until a mark
is in that piece and start the strategy with that mark. -/
theorem of_one_exception {f : X → Y} (hf : IsOpenEmbedding f) (b : Y)
    (hb : ∀ y, y ∉ range f → y = b) (h : StronglyChoquetSpace X) :
    StronglyChoquetSpace Y := by
  classical
  obtain ⟨V, hv, hw⟩ := play hf h
  let first (n : ℕ) (t : Fin n → Y × Set Y) :=
    Nat.find (show ∃ i, i = n ∨ ∃ hi : i < n, (t ⟨i, hi⟩).1 ∈ range f from
      ⟨n, Or.inl rfl⟩)
  let H (n : ℕ) (t : Fin n → Y × Set Y) (p : Y × Set Y) :=
    if p.1 ∈ range f then
      V (n - first n t) (fun i ↦ t ⟨first n t + i, by omega⟩) p
    else p.2
  have legal (n t p) (hp : p.2 ∈ 𝓝 p.1) :
      H n t p ∈ 𝓝 p.1 ∧ H n t p ⊆ p.2 ∧ (p.1 ∈ range f → H n t p ⊆ range f) := by
    unfold H
    split
    · obtain ⟨ha, hs, hr⟩ := hv (n - first n t) (fun i ↦ t ⟨first n t + i, by omega⟩)
        p (by assumption) hp
      exact ⟨ha, hs, fun _ ↦ hr⟩
    exact ⟨hp, Subset.rfl, fun h ↦ by contradiction⟩
  refine ⟨H, fun n t p hp ↦ ⟨(legal n t p hp).1, (legal n t p hp).2.1⟩,
    fun p hp hr ↦ ?_⟩
  by_cases hex : ∃ n, (p n).1 ∈ range f
  · let m := Nat.find hex
    have hm : (p m).1 ∈ range f := Nat.find_spec hex
    have hs (n : ℕ) : (p (m + n)).1 ∈ range f := by
      induction n with
      | zero => exact hm
      | succ n ih =>
        exact (legal (m+n) (past p (m+n)) _ (hp (m+n))).2.2 ih
          (hr _ (mem_of_mem_nhds (hp _)))
    have hfirst (n : ℕ) : first (m + n) (past p (m + n)) = m := by
      unfold first
      apply le_antisymm
      · apply Nat.find_min'
        by_cases h : m = m + n
        · exact Or.inl h
        exact Or.inr ⟨by omega, hm⟩
      · by_contra! hlt
        rcases Nat.find_spec (show ∃ i, i = m+n ∨ ∃ hi : i < m+n,
            (past p (m+n) ⟨i, hi⟩).1 ∈ range f from ⟨m+n, Or.inl rfl⟩) with h | ⟨hi, hh⟩
        · omega
        exact Nat.find_min hex hlt hh
    let q := fun n ↦ p (m+n)
    have follow (n) : (q (n+1)).2 ⊆ V n (past q n) (q n) := by
      have he := hr (m+n)
      simp only [H, ite_eq_left (hs n)] at he
      have shift (a : ℕ) (ha : a = m) :
          V (m+n-a) (fun i ↦ past p (m+n) ⟨a+i, by omega⟩) (p (m+n)) =
            V n (past q n) (q n) := by
        subst a
        change V (m+n-m) (past q (m+n-m)) (q n) = _
        rw [Nat.add_sub_cancel_left]
      rw [shift _ (hfirst n)] at he
      exact he
    obtain ⟨y, hy⟩ := hw q hs (fun n ↦ hp _) follow
    have hd : Antitone (fun n ↦ (p n).2) :=
      antitone_nat_of_succ_le fun n ↦ (hr n).trans (legal n _ _ (hp n)).2.1
    exact ⟨y, fun n ↦ hd (Nat.le_add_left n m) (hy n)⟩
  push Not at hex
  exact ⟨b, fun n ↦ hb _ (hex n) ▸ mem_of_mem_nhds (hp n)⟩

/-- The open extension adds one exception to the open copy of the original space. -/
theorem openExtension_iff :
    StronglyChoquetSpace (OpenExtension X) ↔ StronglyChoquetSpace X := by
  refine ⟨of_openEmbedding OpenExtension.isOpenEmbedding_some,
    of_one_exception OpenExtension.isOpenEmbedding_some OpenExtension.point ?_⟩
  rintro (_ | x) h
  · rfl
  exact (h ⟨x, rfl⟩).elim

/-- In a Hausdorff space, compact neighbourhoods everywhere except at one point suffice. -/
theorem of_compact_neighbourhoods_off [T2Space X] (b : X)
    (h : ∀ x, x ≠ b → ∃ K ∈ 𝓝 x, IsCompact K) : StronglyChoquetSpace X := by
  let D := ({b} : Set X)ᶜ
  refine compact_part D id Function.injective_id.injOn ?_ ?_
  · intro x hx
    have he : x = b := by simpa [D] using hx
    subst x
    exact mem_of_superset univ_mem fun y _ ↦ Classical.em (y = b)
  intro x hx U hu
  obtain ⟨K, hk, hc⟩ := h x hx
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  let z : K := ⟨x, mem_of_mem_nhds hk⟩
  have hd : D ∈ 𝓝 x := isClosed_singleton.isOpen_compl.mem_nhds hx
  have hp : (Subtype.val : K → X) ⁻¹' (U ∩ D) ∈ 𝓝 z :=
    continuous_subtypeVal.continuousAt.preimage_mem_nhds (inter_mem hu hd)
  obtain ⟨L, hl, hs, hL⟩ := local_compact_nhds hp
  have hV : (Subtype.val : K → X) '' L ∈ 𝓝 x := by
    have hw := mem_nhds_subtype_iff_nhdsWithin.mp hl
    rwa [show (z : X) = x from rfl, nhdsWithin_eq_nhds.mpr hk] at hw
  have hi := image_subset_iff.mpr hs
  exact ⟨_, hV, hi.trans inter_subset_left, hi.trans inter_subset_right,
    by rw [image_id]; exact hL.image continuous_subtypeVal⟩

open CWStar in
/-- Off its central vertex, a CW-star has compact neighbourhoods along the spokes. -/
theorem cwStar {ι : Type*} : StronglyChoquetSpace (CWStar ι) := by
  apply of_compact_neighbourhoods_off CWStar.center
  intro x hx
  cases x with
  | center => exact (hx rfl).elim
  | pt i r =>
    refine ⟨range (spoke i), ?_, isCompact_range (continuous_spoke i)⟩
    refine mem_of_superset ((isOpen_openSpoke i).mem_nhds ⟨r, rfl⟩) ?_
    rintro _ ⟨s, rfl⟩
    exact ⟨⟨s.val, s.property.1.le, s.property.2⟩, spoke_of_pos i s.property.1⟩

/-- All nonempty open sets in a hyperconnected space are dense. -/
theorem hyperconnected_baire [PreirreducibleSpace X] [BaireSpace X] :
    StronglyChoquetSpace X := by
  refine intersection fun U ho hn ↦ ?_
  have hd := dense_iInter_of_isOpen_nat ho (fun n ↦ (ho n).dense (hn n))
  obtain ⟨y, _, hy⟩ := dense_iff_inter_open.mp hd _ (ho 0) (hn 0)
  exact ⟨y, mem_iInter.mp hy⟩

open TopologicalSpace in
/-- The closures of the interiors of the successive moves stabilize.
Baire then gives a point in all the interiors. -/
theorem noetherian_baire [NoetherianSpace X] [BaireSpace X] :
    StronglyChoquetSpace X := by
  refine tactic (fun _ _ _ _ ↦ True) (fun _ _ _ hu ↦ ⟨_, hu, Subset.rfl, trivial⟩)
    fun x U hu ha _ ↦ ?_
  let O (n : ℕ) := interior (U n)
  let C (n : ℕ) : Closeds X := ⟨closure (O n), isClosed_closure⟩
  have hc : Antitone C := fun _ _ h ↦ closure_mono (interior_mono (ha h))
  obtain ⟨_, ⟨m, rfl⟩, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Closeds X))
    (range C) ⟨C 0, mem_range_self 0⟩
  have hle (n) : C m ≤ C n := by
    rcases le_total n m with he | he
    · exact hc he
    by_contra h
    exact hmin _ (mem_range_self n) (lt_of_le_not_ge (hc he) h)
  let D (n : ℕ) := O n ∪ (closure (O n))ᶜ
  have hd (n) : Dense (D n) := by
    intro y
    by_cases hy : y ∈ closure (O n)
    · exact closure_mono subset_union_left hy
    exact subset_closure (Or.inr hy)
  have ht := dense_iInter_of_isOpen_nat
    (fun n ↦ isOpen_interior.union isClosed_closure.isOpen_compl) hd
  obtain ⟨y, hy, hy'⟩ := dense_iff_inter_open.mp ht (O m) isOpen_interior
    ⟨x m, mem_interior_iff_mem_nhds.mpr (hu m)⟩
  exact ⟨y, fun n ↦ interior_subset ((mem_iInter.mp hy' n).resolve_right fun h ↦
    h (hle n (subset_closure hy)))⟩

end TopologyByExample.StronglyChoquetSpace
