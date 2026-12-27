/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sets.VietorisTopology
public import TopologyByExample.Theorems.PlaneFixed.Comparison
public import TopologyByExample.Theorems.PlaneFixed.Terminal
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Connected.Clopen

/-!
# Compact witnesses for contact with the finite trees

A connected union of finitely many short continua in the canonical compactum witnesses contact
with a bank. Such contacts persist on passing to limits with a fixed bound on
the number of pieces. Record also the data for a pair of marked tracks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Finite covers by small continua

The compact sets formed by at most a fixed number of unions of small
subcontinua form a compact family in the Vietoris topology. The size bound
is measured on the projection to the plane. Every lifted path belongs to
one such family by finite subdivision.
-/

section

open Set Function Filter Topology unitInterval TopologicalSpace

/-- Closedness of preconnectedness in the hyperspace of compact sets. -/
theorem closed_preconnected {X : Type*} [TopologicalSpace X] [T2Space X] [NormalSpace X] :
    IsClosed {K : Compacts X | IsPreconnected (K : Set X)} := by
  rw [← isOpen_compl_iff]
  apply isOpen_iff_forall_mem_open.mpr
  intro K h
  change ¬ IsPreconnected (K : Set X) at h
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed K.isCompact.isClosed] at h
  push Not at h
  obtain ⟨u, v, hu, hv, hs, hd, hu', hv'⟩ := h
  obtain ⟨U, V, hU, hV, hU', hV', hUV⟩ := normal_separation hu hv hd
  have ho := (Compacts.isOpen_subsets_of_isOpen (hU.union hV)).inter
    ((Compacts.isOpen_inter_nonempty_of_isOpen hU).inter
      (Compacts.isOpen_inter_nonempty_of_isOpen hV))
  refine ⟨_, ?_, ho, hs.trans (union_subset_union hU' hV'), ?_, ?_⟩
  · rintro L ⟨hL, hL', hL''⟩
    intro h'
    obtain ⟨_, _, h₁, h₂⟩ := (show IsPreconnected (L : Set X) from h') _ _ hU hV hL hL' hL''
    exact disjoint_left.mp hUV h₁ h₂
  · obtain ⟨x, hx, hn⟩ := not_subset.mp hv'
    exact ⟨x, hx, hU' ((hs hx).resolve_right hn)⟩
  obtain ⟨x, hx, hn⟩ := not_subset.mp hu'
  exact ⟨x, hx, hV' ((hs hx).resolve_left hn)⟩

namespace Arms

variable {ι : Type} (A : Arms (Option ι)) (ε : ℝ)

/-- A closed connected piece of the canonical compactum of small projected
diameter. The empty piece is also permitted. -/
def Short (K : Set (Point ι)) : Prop :=
  K ⊆ A.Y ∧ IsCompact K ∧ IsPreconnected K ∧ ∀ x ∈ K, ∀ y ∈ K, dist x.1 y.1 ≤ ε

/-- A finite union of short pieces. -/
def Small : ℕ → Set (Point ι) → Prop
  | 0, K => K = ∅
  | n + 1, K => ∃ S T, Small n S ∧ A.Short ε T ∧ S ∪ T = K

variable {A ε} {K L : Set (Point ι)} {n : ℕ}

theorem Small.compact (h : A.Small ε n K) : IsCompact K := by
  induction n generalizing K with
  | zero => rw [Small] at h; rw [h]; exact isCompact_empty
  | succ n ih =>
    obtain ⟨S, T, hs, ht, rfl⟩ := h
    exact (ih hs).union ht.2.1

theorem Small.subset (h : A.Small ε n K) : K ⊆ A.Y := by
  induction n generalizing K with
  | zero => rw [Small] at h; rw [h]; exact empty_subset _
  | succ n ih =>
    obtain ⟨S, T, hs, ht, rfl⟩ := h
    exact union_subset (ih hs) ht.1

theorem compact_short [Countable ι] (A : Arms (Option ι)) (ε : ℝ) :
    IsCompact {K : Compacts (Point ι) | A.Short ε (K : Set (Point ι))} := by
  let D := {p : Point ι × Point ι | dist p.1.1 p.2.1 ≤ ε}
  have hd : IsClosed D := isClosed_le (continuous_fst.fst.dist continuous_snd.fst) continuous_const
  have hc := (Compacts.isClosed_subsets_of_isClosed hd).preimage
    (Compacts.continuous_prod.comp (continuous_id.prodMk continuous_id))
  have he : {K : Compacts (Point ι) | A.Short ε (K : Set (Point ι))} =
      {K : Compacts (Point ι) | ↑K ⊆ A.Y} ∩
      {K : Compacts (Point ι) | IsPreconnected (K : Set (Point ι))} ∩
        {K : Compacts (Point ι) | (K : Set (Point ι)) ×ˢ (K : Set (Point ι)) ⊆ D} := by
    ext K
    exact ⟨fun h ↦ ⟨⟨h.1, h.2.2.1⟩, fun _ hp ↦ h.2.2.2 _ hp.1 _ hp.2⟩,
      fun h ↦ ⟨h.1.1, K.isCompact, h.1.2, fun x hx y hy ↦ show (x, y) ∈ D from
        h.2 ⟨hx, hy⟩⟩⟩
  rw [he]
  exact ((Compacts.isCompact_subsets_of_isCompact A.compact_Y).inter_right
    closed_preconnected).inter_right hc

theorem compact_small [Countable ι] (A : Arms (Option ι)) (ε : ℝ) (n : ℕ) :
    IsCompact {K : Compacts (Point ι) | A.Small ε n (K : Set (Point ι))} := by
  induction n with
  | zero =>
    rw [show {K : Compacts (Point ι) | A.Small ε 0 (K : Set (Point ι))} = {⊥} by
      ext K
      exact (SetLike.coe_set_eq (p := K) (q := ⊥))]
    exact isCompact_singleton
  | succ n ih =>
    let g (p : Compacts (Point ι) × Compacts (Point ι)) := p.1 ⊔ p.2
    have hg : Continuous g := continuous_fst.sup continuous_snd
    convert (ih.prod (A.compact_short ε) |>.image hg) using 1
    symm
    ext K
    constructor
    · rintro ⟨⟨S, T⟩, ⟨hs, ht⟩, rfl⟩
      exact ⟨S, T, hs, ht, rfl⟩
    rintro ⟨S, T, hs, ht, he⟩
    exact ⟨(⟨S, hs.compact⟩, ⟨T, ht.2.1⟩), ⟨hs, ht⟩, SetLike.coe_injective he⟩

theorem short_subdivision (A : Arms (Option ι)) {p : I → Point ι}
    (hp : Continuous p) (hs : range p ⊆ A.Y) (he : 0 < ε) :
    ∃ n, A.Small ε n (range p) := by
  let U (t : I) := {s | dist (p s).1 (p t).1 < ε / 2}
  have ho (t : I) : IsOpen (U t) := isOpen_lt (hp.fst.dist continuous_const) continuous_const
  obtain ⟨t, h0, ht, ⟨n, hn⟩, h⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval ho
      (fun x _ ↦ mem_iUnion.mpr ⟨x, by simp [U, he]⟩)
  have hi (m : ℕ) : A.Small ε (m + 1) (p '' Iic (t m)) := by
    induction m with
    | zero =>
      have e : p '' Iic (t 0) = {p 0} := by
        rw [h0, show Iic (0 : I) = {0} from Iic_bot, image_singleton]
      rw [e]
      refine ⟨∅, {p 0}, rfl, ⟨singleton_subset_iff.mpr (hs (mem_range_self _)),
        isCompact_singleton, isPreconnected_singleton, ?_⟩, empty_union _⟩
      simpa using he.le
    | succ m ih =>
      obtain ⟨i, hi⟩ := h m
      refine ⟨_, p '' Icc (t m) (t (m + 1)), ih, ⟨(image_subset_range _ _).trans hs,
        isCompact_Icc.image hp, isPreconnected_Icc.image _ hp.continuousOn, ?_⟩, ?_⟩
      · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
        have hx' : dist (p x).1 (p i).1 < ε / 2 := hi hx
        have hy' : dist (p y).1 (p i).1 < ε / 2 := hi hy
        linarith [dist_triangle_right (p x).1 (p y).1 (p i).1]
      rw [← image_union, Iic_union_Icc_eq_Iic (ht (Nat.le_succ m))]
  have ha := hi n
  rw [hn n le_rfl, show Iic (1 : I) = univ from Iic_top, image_univ] at ha
  exact ⟨_, ha⟩

end Arms

end

/-! ## Compact relations of contacts

A contact records a continuum in the space of canonical lifts which joins
the root to a translate of a given arrival. Require that it meet each lifted
finite tree in the prescribed bank. These conditions are closed when the
number and projected size of pieces are bounded.
-/

section

open Set Function Filter Topology unitInterval TopologicalSpace

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- A bank contact witnessed by a finite union of short pieces. -/
structure Contact (ε : ℝ) (n : ℕ) (y : Point ι) (b : ι → ℝ) (K : Set (Point ι)) : Prop where
  /-- The point belongs to the arrival closure. -/
  point : y ∈ A.Z
  /-- The prescribed label is allowed. -/
  label : A.Label b
  /-- A uniform finite bound for the pieces of the witness. -/
  small : A.Small ε n K
  /-- The witness need not be a path but is connected. -/
  preconnected : IsPreconnected K
  /-- All witnesses contain the lifted root. -/
  root_mem : A.lift A.root ∈ K
  /-- The translated point lies on the witness. -/
  mem : shift (-b) y ∈ K
  /-- The correct bank is met on every lifted finite tree. -/
  touches : ∀ F, (K ∩ (A.upperSpine F ∩ A.piece F b)).Nonempty

/-- The relation without a chosen witness. -/
def contacts (ε : ℝ) (n : ℕ) :=
  {p : Point ι × (ι → ℝ) | ∃ K, A.Contact ε n p.1 p.2 K}

variable {A} {ε : ℝ} {n : ℕ} {y : Point ι} {b : ι → ℝ} {K : Set (Point ι)}

theorem Contact.block_mem (h : A.Contact ε n y b K) :
    shift (-b) y ∈ A.block b :=
  block_of_shift (h.small.subset h.mem) h.label (by rw [shift_cancel']; exact h.point)

theorem Contact.touch (h : A.Contact ε n y b K) (F : Finset ι) :
    ∃ x ∈ A.spine F, x ∈ A.compatible F b ∧ A.lift x ∈ K ∩ A.piece F b := by
  obtain ⟨_, hk, ⟨x, hx, rfl⟩, h'⟩ := h.touches F
  exact ⟨x, hx, canonical_piece h', hk, h'⟩

theorem contact_exists (hy : y ∈ A.Z) (he : 0 < ε) :
    ∃ n b K, A.Contact ε n y b K := by
  have hx := A.proj_Z hy
  obtain ⟨b, hb, hv⟩ := repr_Z hy
  have hl := hb.label (A.base_core hx)
  obtain ⟨p, hp⟩ := A.tree.path.joinedIn _ hx _ A.root_base
  have hs := range_subset_iff.mpr hp
  let q (t : I) := A.lift (p t)
  have hq : Continuous q := A.lift_along.comp p.continuous (hs.trans A.base_core)
  have hq' : range q ⊆ A.Y := range_subset_iff.mpr fun _ ↦ A.lift_base (hp _)
  obtain ⟨n, hn⟩ := A.short_subdivision hq hq' he
  refine ⟨n, b, range q, hy, hl, hn, isPreconnected_range hq,
    ⟨1, congrArg A.lift p.target⟩, ⟨0, ?_⟩, fun F ↦ ?_⟩
  · exact (congrArg A.lift p.source).trans
      ((shift_cancel b _).symm.trans (congrArg (shift (-b)) hv.symm))
  have h₀ : p 0 ∈ A.compatible F b := p.source.symm ▸ hb.compatible (A.base_core hx) F
  obtain ⟨t, ht, ht'⟩ := first_contact p.continuous hs h₀ hl (p.target.symm ▸ A.root_cuts F)
  exact ⟨_, mem_range_self t, mem_image_of_mem _ ht,
    subset_closure (mem_image_of_mem _ ⟨ht.1, ht'⟩)⟩

/-- A closed condition depending on finitely many coordinates of a label
remains closed when the label varies. -/
theorem closed_patterns {D : Type*} [TopologicalSpace D] {b : D → ι → ℝ}
    (hb : Continuous b) (F : Finset ι) {P : D → (ι → ℝ) → Prop}
    (hc : ∀ c, IsClosed {x | P x c})
    (h : ∀ x c d, (∀ i ∈ F, c i = d i) → (P x c ↔ P x d)) :
    IsClosed {x | A.Label (b x) ∧ P x (b x)} := by
  obtain ⟨R, hr⟩ := A.representatives F
  have he : {x | A.Label (b x) ∧ P x (b x)} = b ⁻¹' A.labels ∩
      ⋃ c ∈ R, {x | ∀ i ∈ F, c i = b x i} ∩ {x | P x c} := by
    ext x
    constructor
    · rintro ⟨h₁, h₂⟩
      obtain ⟨c, hc, hh⟩ := hr.rep _ h₁
      exact ⟨h₁, mem_biUnion hc ⟨hh, (h _ _ _ hh).mpr h₂⟩⟩
    rintro ⟨h₁, h₂⟩
    obtain ⟨c, _, hh, hp⟩ := mem_iUnion₂.mp h₂
    exact ⟨h₁, (h _ _ _ hh).mp hp⟩
  rw [he]
  exact (A.compact_labels.isClosed.preimage hb).inter (hr.finite.isClosed_biUnion
    fun _ _ ↦ (agreement_closed continuous_const hb F).inter (hc _))

theorem compact_contacts [Countable ι] (A : Arms (Option ι)) (ε : ℝ) (n : ℕ) :
    IsCompact (A.contacts ε n) := by
  let D := (Point ι × (ι → ℝ)) × Compacts (Point ι)
  let W : Set D := ((A.Z ×ˢ A.labels) ×ˢ
    {K : Compacts (Point ι) | A.Small ε n (K : Set (Point ι))})
  have hw : IsCompact W := (A.compact_Z.prod A.compact_labels).prod (A.compact_small ε n)
  let C := {q : D | IsPreconnected (q.2 : Set (Point ι)) ∧ A.lift A.root ∈ q.2 ∧
    shift (-q.1.2) q.1.1 ∈ q.2}
  have hc : IsClosed C :=
    (closed_preconnected.preimage continuous_snd).inter
      ((Compacts.isClosed_setOfPred_mem.preimage (continuous_const.prodMk continuous_snd)).inter
        (Compacts.isClosed_setOfPred_mem.preimage
          ((shift_cont continuous_fst.snd.neg continuous_fst.fst).prodMk continuous_snd)))
  let B (F : Finset ι) := {q : D | A.Label q.1.2 ∧
    ((q.2 : Set (Point ι)) ∩ (A.upperSpine F ∩ A.piece F q.1.2)).Nonempty}
  have hb (F : Finset ι) : IsClosed (B F) := by
    refine closed_patterns (P := fun q : D ↦ fun b ↦
      ((q.2 : Set (Point ι)) ∩ (A.upperSpine F ∩ A.piece F b)).Nonempty)
      continuous_fst.snd F ?_ ?_
    · exact fun b ↦ (Compacts.isClosed_inter_nonempty_of_isClosed
        ((A.upperSpine_compact F).isClosed.inter (A.compact_piece F b).isClosed)).preimage
          continuous_snd
    intro x c d e
    rw [piece_congr e]
  have he : A.contacts ε n = Prod.fst '' ((W ∩ C) ∩ ⋂ F, B F) := by
    ext p
    constructor
    · rintro ⟨K, h⟩
      exact ⟨(p, ⟨K, h.small.compact⟩), ⟨⟨⟨⟨h.point, h.label⟩, h.small⟩,
        h.preconnected, h.root_mem, h.mem⟩, mem_iInter.mpr fun F ↦ ⟨h.label, h.touches F⟩⟩, rfl⟩
    rintro ⟨⟨p, K⟩, ⟨⟨⟨⟨hy, hl⟩, hs⟩, hp, hr, hm⟩, ht⟩, rfl⟩
    exact ⟨K, hy, hl, hs, hp, hr, hm, fun F ↦ (mem_iInter.mp ht F).2⟩
  rw [he]
  exact ((hw.inter_right hc).inter_right (isClosed_iInter hb)).image continuous_fst

end Arms

/-! ## Translated contact sets and marked tracks -/

section

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- Translate the part meeting the prescribed block. -/
def band (b : ι → ℝ) (K : Set (Point ι)) := shift b '' (K ∩ A.block b)

theorem band_subset (b : ι → ℝ) (K : Set (Point ι)) : A.band b K ⊆ A.Z := by
  rintro _ ⟨_, hx, rfl⟩
  exact shift_block hx.2

theorem band_union (b : ι → ℝ) (K L : Set (Point ι)) :
    A.band b (K ∪ L) = A.band b K ∪ A.band b L := by
  rw [band, union_inter_distrib_right, image_union]
  rfl

theorem compact_band (b : ι → ℝ) {K : Set (Point ι)} (hk : IsCompact K) :
    IsCompact (A.band b K) :=
  (hk.inter_right (A.compact_block b).isClosed).image (continuous_shift b)

variable {A} {ε : ℝ} {n : ℕ} {b : ι → ℝ} {K : Set (Point ι)}

theorem Contact.band_mem {z : Point ι} (h : A.Contact ε n z b K) : z ∈ A.band b K :=
  ⟨_, ⟨h.mem, h.block_mem⟩, shift_cancel' _ _⟩

end Arms

end

section

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- A marked endpoint of a track. -/
structure Mark (ε : ℝ) where
  /-- The point of contact. -/
  point : Point ι
  /-- The contact label. -/
  label : ι → ℝ
  /-- The original continuum through the canonical root. -/
  witness : Set (Point ι)
  /-- A bound for its size in short pieces. -/
  count : ℕ
  /-- The contact conditions. -/
  contact : A.Contact ε count point label witness

/-- A compact connected set of arrivals with two marked contacts. -/
structure Track (ε : ℝ) where
  /-- The first contact. -/
  first : A.Mark ε
  /-- The second contact. -/
  second : A.Mark ε
  /-- A continuum joining the two points of contact. -/
  middle : Set (Point ι)
  /-- Compactness of the joining continuum. -/
  compact : IsCompact middle
  /-- Connectedness of the joining continuum. -/
  connected : IsPreconnected middle
  /-- The set consists of arrivals. -/
  subset : middle ⊆ A.Z
  /-- The set contains the first contact point. -/
  left : first.point ∈ middle
  /-- The set contains the second contact point. -/
  right : second.point ∈ middle

variable {A} {ε : ℝ}

/-- Include the translated part of a contact witness in its track. -/
def Mark.extent (w : A.Mark ε) := A.band w.label w.witness

/-- The union of a joining continuum and the translated contact sets. -/
def Track.extent (U : A.Track ε) := U.middle ∪ U.first.extent ∪ U.second.extent

theorem Mark.allowed (w : A.Mark ε) : A.Label w.label := w.contact.label

theorem Mark.in_extent (w : A.Mark ε) : w.point ∈ w.extent := w.contact.band_mem

theorem Mark.compact (w : A.Mark ε) : IsCompact w.extent :=
  A.compact_band _ w.contact.small.compact

theorem Track.compact_extent (U : A.Track ε) : IsCompact U.extent :=
  (U.compact.union U.first.compact).union U.second.compact

theorem Track.extent_subset (U : A.Track ε) : U.extent ⊆ A.Z :=
  union_subset (union_subset U.subset (A.band_subset _ _)) (A.band_subset _ _)

/-- The four endpoints in the order of their labels on a finite family of cuts. -/
def Alternating (F : Finset ι) (U V : A.Track ε) : Prop :=
  Before F U.first.label V.first.label ∧ Before F V.first.label U.second.label ∧
    Before F U.second.label V.second.label

theorem Alternating.mono {F G : Finset ι} {U V : A.Track ε} (h : Alternating F U V)
    (hs : F ⊆ G) : Alternating G U V :=
  ⟨h.1.mono hs, h.2.1.mono hs, h.2.2.mono hs⟩

end Arms

end

end

end TopologyByExample.PlaneFixed
