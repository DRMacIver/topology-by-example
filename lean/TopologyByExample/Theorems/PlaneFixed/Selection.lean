/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Theorems.PlaneFixed.Contact
public import TopologyByExample.Theorems.PlaneFixed.Projection

/-!
# Choosing disjoint tracks with alternating labels

In a putative nondegenerate indecomposable subcontinuum of the canonical graph
closure, translation gives an embedding into the exterior compactum. Four strictly
ordered labels of contacts let us choose disjoint compact tracks whose middle sets
lie in different composants. Their end labels alternate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Indecomposable subcontinua in a single block

A finite bank cover must put any indecomposable subcontinuum entirely inside
one of its pieces. Compactness of the label space gives a simultaneous choice
for all the covers. Translation by this label puts the continuum into the
arrival compactum without identifying any points.
-/

section

open Set Function Filter Topology unitInterval TopologicalSpace

namespace Arms

variable {ι D : Type} [TopologicalSpace D] [CompactSpace D] [ConnectedSpace D]
  {A : Arms (Option ι)} {e : D → Point ι}

theorem pulled_preconnected [Countable ι] {S K : Set (Point ι)} (h : HasLifts S)
    (he : IsEmbedding e) (hs : range e ⊆ S)
    (hk : IsCompact K) (hp : IsPreconnected K) (hm : K ⊆ S) :
    IsPreconnected (e ⁻¹' K) := by
  apply he.isInducing.isPreconnected_image.mp
  rw [image_preimage_eq_inter_range]
  exact h.inter hm hk hp hs (isCompact_range he.continuous)
    (isPreconnected_range he.continuous)

variable [T2Space D]

theorem Punctures.common_piece [Countable ι] (h : A.Punctures) (hi : IndecomposableSpace D)
    (he : IsEmbedding e) (hy : range e ⊆ A.Y) (F : Finset ι) :
    ∃ b, A.Label b ∧ range e ⊆ A.piece F b := by
  obtain ⟨R, hr⟩ := A.representatives F
  by_contra hn
  have hm : IsMeagre (⋃ b ∈ R, e ⁻¹' A.piece F b) := by
    refine isMeagre_biUnion hr.finite.countable fun b hb ↦ ?_
    have hl : A.Label b := hr.allowed hb
    have hc := A.compact_piece F b
    apply IsNowhereDense.isMeagre
    refine hi.isNowhereDense (hc.isClosed.preimage he.continuous).isCompact
      (pulled_preconnected h.lift_Y he hy hc (hl.preconnected_piece F) (A.piece_subset F b)) ?_
    intro ht
    exact hn ⟨b, hl, range_subset_iff.mpr fun x ↦
      (show x ∈ e ⁻¹' A.piece F b from ht ▸ mem_univ x)⟩
  apply not_isMeagre_of_isOpen isOpen_univ univ_nonempty (hm.mono ?_)
  intro x _
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (hr.cover (hy (mem_range_self x)))
  exact mem_biUnion hi he

theorem Punctures.common_block [Countable ι] (h : A.Punctures) (hi : IndecomposableSpace D)
    (he : IsEmbedding e) (hy : range e ⊆ A.Y) :
    ∃ b, A.Label b ∧ range e ⊆ A.block b := by
  classical
  let S (F : Finset ι) := {b | A.Label b ∧ range e ⊆ A.piece F b}
  have hc (F) : IsClosed (S F) :=
    closed_patterns (P := fun _ b ↦ range e ⊆ A.piece F b) continuous_id F
      (fun b ↦ isClosed_const) (fun _ _ _ h ↦ by rw [piece_congr h])
  have hd : Directed (· ⊇ ·) S := fun F G ↦ ⟨F ∪ G,
    fun _ hb ↦ ⟨hb.1, hb.2.trans (piece_mono Finset.subset_union_left)⟩,
    fun _ hb ↦ ⟨hb.1, hb.2.trans (piece_mono Finset.subset_union_right)⟩⟩
  obtain ⟨b, hb⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed S hd
    (h.common_piece hi he hy)
    (fun F ↦ A.compact_labels.of_isClosed_subset (hc F) (fun _ h ↦ h.1)) hc
  exact ⟨b, (mem_iInter.mp hb ∅).1, subset_iInter fun F ↦ (mem_iInter.mp hb F).2⟩

theorem Punctures.embed_Z [Countable ι] (h : A.Punctures) (hi : IndecomposableSpace D)
    (he : IsEmbedding e) (hy : range e ⊆ A.Y) :
    ∃ z : D → Point ι, IsEmbedding z ∧ range z ⊆ A.Z := by
  obtain ⟨b, -, hb⟩ := h.common_block hi he hy
  exact ⟨shift b ∘ e, (((continuous_shift b).comp he.continuous).isClosedEmbedding
    ((shift_injective b).comp he.injective)).isEmbedding,
    range_subset_iff.mpr fun x ↦ shift_block (hb (mem_range_self x))⟩

omit [T2Space D] [CompactSpace D] in
theorem large_projection [Nontrivial D] (he : IsEmbedding e) (hz : range e ⊆ A.Z) :
    ∃ ε > 0, ∃ x y, ε < dist (e x).1 (e y).1 := by
  by_contra! h
  obtain ⟨x, y, hn⟩ := exists_pair_ne D
  have eq (s t : D) : (e s).1 = (e t).1 := by
    by_contra hn
    have hpos := dist_pos.mpr hn
    exact (half_lt_self hpos).not_ge (h _ (_root_.half_pos hpos) s t)
  refine hn (he.injective (Prod.ext (eq x y) (funext fun i ↦ ?_)))
  have hc : Continuous (fun s ↦ (e s).2 i) := (continuous_apply i).comp he.continuous.snd
  apply eq_of_sub_eq_zero
  refine (turn_sub_const isPreconnected_univ hc.continuousOn continuousOn_const
    (g := fun _ ↦ (e y).2 i) ?_ (mem_univ x) (mem_univ y)).trans (sub_self _)
  intro s _
  rw [coe_Z (hz (mem_range_self s)), coe_Z (hz (mem_range_self y)), eq s y]

end Arms

end

/-! ## Contacts at points of different composants

A contact determines a continuum in the arrival closure by translating one
closed part of its witness. Its intersection with an indecomposable continuum
of sufficiently large projected diameter is proper, since each short piece
covers a nowhere dense subset. Hereditary unicoherence controls intersections
and unions of these translated continua.
-/

section

open Set Function Filter Topology unitInterval TopologicalSpace

namespace Arms

variable {ι D : Type} [TopologicalSpace D] (A : Arms (Option ι))

/-- A putative indecomposable subcontinuum of the arrival closure. -/
structure Candidate (e : D → Point ι) (ε : ℝ) : Prop where
  /-- Representatives of every complementary component have been chosen. -/
  punctures : A.Punctures
  /-- The domain cannot split into two proper subcontinua. -/
  indecomp : IndecomposableSpace D
  /-- The inclusion of the subcontinuum. -/
  embedding : IsEmbedding e
  /-- Its image is in the arrival closure. -/
  subset : range e ⊆ A.Z
  /-- The projected size bound for pieces is positive. -/
  pos : 0 < ε
  /-- Two points of the subcontinuum violate the size bound. -/
  large : ∃ x y, ε < dist (e x).1 (e y).1

variable {A} {e : D → Point ι} {ε : ℝ} {n m : ℕ} {x y : D} {b c : ι → ℝ}
  {K L : Set (Point ι)}

theorem Short.bound (h : A.Short ε K) {u v : Point ι} (hu : u ∈ A.band b K)
    (hv : v ∈ A.band b K) : dist u.1 v.1 ≤ ε := by
  obtain ⟨x, hx, rfl⟩ := hu
  obtain ⟨y, hy, rfl⟩ := hv
  exact h.2.2.2 x hx.1 y hy.1

variable [Countable ι]

theorem Punctures.preconnected_band (h : A.Punctures) (hb : A.Label b)
    (hs : K ⊆ A.Y) (hk : IsCompact K) (hp : IsPreconnected K) :
    IsPreconnected (A.band b K) :=
  (HasLifts.inter h.lift_Y hs hk hp (A.block_subset b) (A.compact_block b)
    hb.preconnected_block).image _ (continuous_shift b).continuousOn

theorem Contact.band_connected {z : Point ι} (h : A.Contact ε n z b K) (p : A.Punctures) :
    IsConnected (A.band b K) :=
  ⟨⟨_, h.band_mem⟩, p.preconnected_band h.label h.small.subset h.small.compact h.preconnected⟩

namespace Candidate

variable [CompactSpace D] [T2Space D] [ConnectedSpace D]

theorem band_nowhere (h : A.Candidate e ε) (hb : A.Label b) (hk : A.Small ε n K) :
    IsNowhereDense (e ⁻¹' A.band b K) := by
  induction n generalizing K with
  | zero =>
    rw [Small] at hk
    rw [hk, band, empty_inter, image_empty, preimage_empty]
    exact isNowhereDense_empty
  | succ n ih =>
    obtain ⟨S, T, hs, ht, rfl⟩ := hk
    rw [A.band_union, preimage_union]
    refine (ih hs).union ?_
    have hc := A.compact_band b ht.2.1
    refine h.indecomp.isNowhereDense (hc.isClosed.preimage h.embedding.continuous).isCompact
      (pulled_preconnected h.punctures.lift_Z h.embedding h.subset hc
        (h.punctures.preconnected_band hb ht.1 ht.2.1 ht.2.2.1) (A.band_subset _ _)) ?_
    intro he
    have hh (x : D) : e x ∈ A.band b T :=
      (show x ∈ e ⁻¹' A.band b T from he ▸ mem_univ x)
    obtain ⟨x, y, hxy⟩ := h.large
    exact hxy.not_ge (ht.bound (hh x) (hh y))

omit [T2Space D] in
theorem shared (h : A.Candidate e ε) {S : Set (Point ι)} (hs : S ⊆ A.Z)
    (hc : IsCompact S) (hp : IsPreconnected S) (hn : IsNowhereDense (e ⁻¹' S))
    (hx : e x ∈ S) (hy : e y ∈ S) : y ∈ composant x := by
  refine ⟨e ⁻¹' S, (hc.isClosed.preimage h.embedding.continuous).isCompact,
    pulled_preconnected h.punctures.lift_Z h.embedding h.subset hc hp hs, ?_, hx, hy⟩
  intro he
  simp [he, IsNowhereDense] at hn

theorem shared_band (h : A.Candidate e ε) (hx : A.Contact ε n (e x) b K)
    (hy : e y ∈ A.band b K) : y ∈ composant x :=
  h.shared (A.band_subset b K) (A.compact_band b hx.small.compact)
    (hx.band_connected h.punctures).isPreconnected (h.band_nowhere hx.label hx.small)
    hx.band_mem hy

theorem shared_union (h : A.Candidate e ε) (hx : A.Contact ε n (e x) b K)
    (hy : A.Contact ε m (e y) c L) (hp : IsPreconnected (A.band b K ∪ A.band c L)) :
    y ∈ composant x := by
  refine h.shared (union_subset (A.band_subset _ _) (A.band_subset _ _))
    ((A.compact_band _ hx.small.compact).union (A.compact_band _ hy.small.compact))
    hp ?_ (.inl hx.band_mem) (.inr hy.band_mem)
  rw [preimage_union]
  exact (h.band_nowhere hx.label hx.small).union (h.band_nowhere hy.label hy.small)

theorem shared_label (h : A.Candidate e ε) (hx : A.Contact ε n (e x) b K)
    (hy : A.Contact ε m (e y) b L) : y ∈ composant x := by
  apply h.shared_union hx hy
  rw [← A.band_union]
  exact h.punctures.preconnected_band hx.label (union_subset hx.small.subset hy.small.subset)
    (hx.small.compact.union hy.small.compact)
    (hx.preconnected.union _ hx.root_mem hy.root_mem hy.preconnected)

theorem bands_disjoint (h : A.Candidate e ε) (hx : A.Contact ε n (e x) b K)
    (hy : A.Contact ε m (e y) c L) (hn : y ∉ composant x) :
    Disjoint (A.band b K) (A.band c L) := by
  refine disjoint_left.mpr fun z hz hz' ↦ hn (h.shared_union hx hy ?_)
  exact (hx.band_connected h.punctures).isPreconnected.union z hz hz'
    (hy.band_connected h.punctures).isPreconnected

end Candidate

end Arms

end

/-! ## Finite contact patterns in each composant

Each fixed finite pattern at a fixed subdivision bound cuts out a closed set.
Discard all such sets with empty interior. Only countably many patterns occur.
At every remaining point a contact can be matched, coordinate by coordinate
on any finite family, in every composant.
-/

section

open Set Function Filter Topology unitInterval TopologicalSpace

namespace Arms

variable {ι D : Type} [TopologicalSpace D] (A : Arms (Option ι))

/-- Points admitting a contact with the prescribed finite pattern. -/
def hit (e : D → Point ι) (ε : ℝ) (n : ℕ) (F : Finset ι) (b : ι → ℝ) :=
  {x | ∃ c K, A.Contact ε n (e x) c K ∧ ∀ i ∈ F, c i = b i}

/-- A contact pattern whose every finite part can be realized in every
composant. -/
def Available (e : D → Point ι) (ε : ℝ) (b : ι → ℝ) : Prop :=
  A.Label b ∧ ∀ (F : Finset ι) (p : D), ∃ x ∈ composant p, ∃ n, x ∈ A.hit e ε n F b

variable {A} {e : D → Point ι} {ε : ℝ} {n : ℕ} {F : Finset ι} {a b : ι → ℝ}

omit [TopologicalSpace D] in
theorem hit_congr (h : ∀ i ∈ F, a i = b i) :
    A.hit e ε n F a = A.hit e ε n F b := by
  ext x
  exact exists_congr fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
    forall_congr' fun i ↦ forall_congr' fun hi ↦ by rw [h i hi]

theorem closed_hit [Countable ι] (A : Arms (Option ι)) (he : Continuous e)
    (ε : ℝ) (n : ℕ) (F : Finset ι) (b : ι → ℝ) : IsClosed (A.hit e ε n F b) := by
  let S := A.contacts ε n ∩ {q | ∀ i ∈ F, q.2 i = b i}
  have hs : IsCompact S := (A.compact_contacts ε n).inter_right
    (agreement_closed continuous_snd continuous_const F)
  have h : A.hit e ε n F b = e ⁻¹' (Prod.fst '' S) := by
    ext x
    constructor
    · rintro ⟨c, K, h, h'⟩
      exact ⟨(e x, c), ⟨⟨K, h⟩, h'⟩, rfl⟩
    rintro ⟨⟨z, c⟩, ⟨⟨K, h⟩, h'⟩, eq⟩
    change z = e x at eq
    subst z
    exact ⟨c, K, h, h'⟩
  rw [h]
  exact (hs.image continuous_fst).isClosed.preimage he

/-- Points admitting some contact pattern whose entire closed set has
empty interior, for a fixed number of pieces and finite family. -/
def exceptional (A : Arms (Option ι)) (e : D → Point ι) (ε : ℝ) (n : ℕ) (F : Finset ι) :=
  {x | ∃ b, A.Label b ∧ x ∈ A.hit e ε n F b ∧ interior (A.hit e ε n F b) = ∅}

theorem meagre_exceptional [Countable ι] (A : Arms (Option ι)) (he : Continuous e)
    (ε : ℝ) (n : ℕ) (F : Finset ι) : IsMeagre (A.exceptional e ε n F) := by
  obtain ⟨R, hr⟩ := A.representatives F
  let S := {b ∈ R | interior (A.hit e ε n F b) = ∅}
  have hm : IsMeagre (⋃ b ∈ S, A.hit e ε n F b) := by
    have hs : S ⊆ R := fun _ h ↦ h.1
    refine isMeagre_biUnion (hr.finite.countable.mono hs) fun b hb ↦ ?_
    exact (show IsNowhereDense (A.hit e ε n F b) by
      rw [IsNowhereDense, (A.closed_hit he ε n F b).closure_eq, hb.2]).isMeagre
  apply hm.mono
  rintro x ⟨b, hb, hx, hi⟩
  obtain ⟨c, hc, eq⟩ := hr.rep b hb
  rw [← hit_congr eq] at hx hi
  exact mem_biUnion (show c ∈ S from ⟨hc, hi⟩) hx

namespace Candidate

variable [Countable ι] [CompactSpace D] [T2Space D] [ConnectedSpace D]
  [SecondCountableTopology D]

theorem label_meagre (h : A.Candidate e ε) (b : ι → ℝ) :
    IsMeagre {x | ∃ n K, A.Contact ε n (e x) b K} := by
  rcases eq_empty_or_nonempty {x | ∃ n K, A.Contact ε n (e x) b K} with h' | h'
  · rw [h']
    exact isNowhereDense_empty.isMeagre
  obtain ⟨x, n, K, hx⟩ := h'
  apply (h.indecomp.isMeagre_composant x).mono
  rintro y ⟨m, L, hy⟩
  exact h.shared_label hx hy

/-- Available labels remain after discarding any countable collection. -/
theorem available_outside [Nontrivial D] (h : A.Candidate e ε) {T : Set (ι → ℝ)}
    (ht : T.Countable) : ∃ b, A.Available e ε b ∧ b ∉ T := by
  have hm := (isMeagre_biUnion ht (fun b _ ↦ h.label_meagre b)).union
    (isMeagre_iUnion fun n ↦ isMeagre_iUnion fun F ↦
      A.meagre_exceptional h.embedding.continuous ε n F)
  obtain ⟨x, hx⟩ := (dense_of_mem_residual hm).nonempty
  obtain ⟨n, b, K, hc⟩ := contact_exists (h.subset (mem_range_self x)) h.pos
  refine ⟨b, ⟨hc.label, ?_⟩, fun hb ↦ hx (.inl (mem_biUnion hb ⟨n, K, hc⟩))⟩
  intro F p
  have hn : (interior (A.hit e ε n F b)).Nonempty := by
    apply ne_empty_iff_nonempty.mp
    intro he
    have hh : x ∈ A.exceptional e ε n F :=
      ⟨b, hc.label, ⟨b, K, hc, fun _ _ ↦ rfl⟩, he⟩
    exact hx (.inr (mem_iUnion₂.mpr ⟨n, F, hh⟩))
  obtain ⟨y, hy, hy'⟩ := (dense_composant p).exists_mem_open isOpen_interior hn
  exact ⟨y, hy, n, interior_subset hy'⟩

end Candidate

end Arms

end

/-! ## Tracks in two composants

Choose contacts with two prescribed finite patterns in one composant.
Join their points by a proper subcontinuum and include both translated contact
sets. Two such tracks in different composants are disjoint.
-/

section

open Set Function Filter Topology unitInterval TopologicalSpace

namespace Arms

variable {ι D : Type} [TopologicalSpace D] (A : Arms (Option ι))

variable {A} {e : D → Point ι} {ε : ℝ} {p q : D}

theorem Available.mark {b : ι → ℝ} (h : A.Available e ε b) (F : Finset ι) (p : D) :
    ∃ w : A.Mark ε, w.point ∈ e '' composant p ∧ ∀ i ∈ F, w.label i = b i := by
  obtain ⟨x, hx, n, c, K, hc, he⟩ := h.2 F p
  exact ⟨⟨_, _, _, _, hc⟩, ⟨x, hx, rfl⟩, he⟩

theorem Mark.origin {w : A.Mark ε} (h : w.point ∈ e '' composant p) :
    ∃ x ∈ composant p, A.Contact ε w.count (e x) w.label w.witness := by
  obtain ⟨x, hx, he⟩ := h
  exact ⟨x, hx, he.symm ▸ w.contact⟩

namespace Candidate

variable {w v : A.Mark ε}

theorem track (h : A.Candidate e ε) {a b : ι → ℝ} (ha : A.Available e ε a)
    (hb : A.Available e ε b) (F : Finset ι) (p : D) :
    ∃ U : A.Track ε, U.middle ⊆ e '' composant p ∧
      (∀ i ∈ F, U.first.label i = a i) ∧ (∀ i ∈ F, U.second.label i = b i) := by
  obtain ⟨w, ⟨x, hx, h'⟩, he⟩ := ha.mark F p
  obtain ⟨v, ⟨y, hy, h''⟩, he'⟩ := hb.mark F p
  obtain ⟨S, hs, hp, hS, hx', hy'⟩ := h.indecomp.mem_composant_trans (mem_composant_symm hx) hy
  have hc := h.embedding.continuous
  have hm : S ⊆ composant p :=
    fun _ hz ↦ h.indecomp.mem_composant_trans hx ⟨S, hs, hp, hS, hx', hz⟩
  exact ⟨⟨w, v, e '' S, hs.image hc, hp.image _ hc.continuousOn, (image_subset_range _ _).trans
    h.subset, ⟨_, hx', h'⟩, ⟨_, hy', h''⟩⟩, image_mono hm, he, he'⟩

variable [CompactSpace D] [ConnectedSpace D] [T2Space D] [Countable ι]

theorem mark_pull (h : A.Candidate e ε) (hw : w.point ∈ e '' composant p) {z : D}
    (hz : e z ∈ w.extent) : z ∈ composant p := by
  obtain ⟨_, hx, he⟩ := Mark.origin hw
  exact h.indecomp.mem_composant_trans hx (h.shared_band he hz)

theorem track_pull (h : A.Candidate e ε) {U : A.Track ε} (hu : U.middle ⊆ e '' composant p)
    {z : D} (hz : e z ∈ U.extent) : z ∈ composant p := by
  rcases hz with (hz | hz) | hz
  · obtain ⟨_, hx, he⟩ := hu hz
    exact h.embedding.injective he ▸ hx
  · exact h.mark_pull (hu U.left) hz
  exact h.mark_pull (hu U.right) hz

theorem marks_disjoint (h : A.Candidate e ε) (hw : w.point ∈ e '' composant p)
    (hv : v.point ∈ e '' composant q) (hpq : q ∉ composant p) : Disjoint w.extent v.extent := by
  obtain ⟨x, hx, he⟩ := Mark.origin hw
  obtain ⟨y, hy, he'⟩ := Mark.origin hv
  exact h.bands_disjoint he he' (fun e ↦ hpq (h.indecomp.mem_composant_trans
    (h.indecomp.mem_composant_trans hx e) (mem_composant_symm hy)))

theorem tracks_disjoint (h : A.Candidate e ε) {U V : A.Track ε}
    (hu : U.middle ⊆ e '' composant p) (hv : V.middle ⊆ e '' composant q) (hpq : q ∉ composant p) :
    Disjoint U.extent V.extent := by
  have hn {z : D} (hz : z ∈ composant p) (hz' : z ∈ composant q) :=
    hpq (h.indecomp.mem_composant_trans hz (mem_composant_symm hz'))
  apply disjoint_left.mpr
  intro z hz hz'
  by_cases h' : z ∈ range e
  · obtain ⟨x, rfl⟩ := h'
    exact hn (h.track_pull hu hz) (h.track_pull hv hz')
  have hu' : z ∉ U.middle := fun h ↦ h' (image_subset_range _ _ (hu h))
  have hv' : z ∉ V.middle := fun h ↦ h' (image_subset_range _ _ (hv h))
  rcases hz with (hz | hz) | hz
  · exact hu' hz
  · rcases hz' with (hz' | hz') | hz'
    · exact hv' hz'
    · exact disjoint_left.mp (h.marks_disjoint (hu U.left) (hv V.left) hpq) hz hz'
    exact disjoint_left.mp (h.marks_disjoint (hu U.left) (hv V.right) hpq) hz hz'
  rcases hz' with (hz' | hz') | hz'
  · exact hv' hz'
  · exact disjoint_left.mp (h.marks_disjoint (hu U.right) (hv V.left) hpq) hz hz'
  exact disjoint_left.mp (h.marks_disjoint (hu U.right) (hv V.right) hpq) hz hz'

end Candidate

end Arms

end

/-! ## Disjoint tracks with alternating labels

Four available labels can be taken in their total order. Finitely many
coordinates witness the strict increases. Realize the odd and even pairs
in two different composants to produce disjoint tracks.
-/

section

open Set Function Filter Topology unitInterval TopologicalSpace

namespace Arms

variable {ι D : Type} [TopologicalSpace D] {A : Arms (Option ι)} {e : D → Point ι}
  {ε : ℝ}

private theorem four_in_order {X : Type} [PartialOrder X] {P : X → Prop}
    (ht : ∀ {x y}, P x → P y → x ≤ y ∨ y ≤ x)
    (h : ∀ T : Set X, T.Countable → ∃ x, P x ∧ x ∉ T) :
    ∃ a b c d, P a ∧ P b ∧ P c ∧ P d ∧ a < b ∧ b < c ∧ c < d := by
  have h' {x y} (hx : P x) (hy : P y) (he : y ≠ x) : x < y ∨ y < x :=
    (ht hx hy).imp (fun h ↦ h.lt_of_ne he.symm) (fun h ↦ h.lt_of_ne he)
  have two : ∃ a b, P a ∧ P b ∧ a < b := by
    obtain ⟨a, ha, _⟩ := h ∅ countable_empty
    obtain ⟨b, hb, e⟩ := h {a} (countable_singleton _)
    exact (h' ha hb e).elim (fun e ↦ ⟨a, b, ha, hb, e⟩) fun e ↦ ⟨b, a, hb, ha, e⟩
  have three : ∃ a b c, P a ∧ P b ∧ P c ∧ a < b ∧ b < c := by
    obtain ⟨a, b, ha, hb, hab⟩ := two
    obtain ⟨c, hc, he⟩ := h {a, b} ((countable_singleton _).insert _)
    rcases h' ha hc (fun e ↦ he (.inl e)) with e | e
    · rcases h' hb hc (fun e ↦ he (.inr e)) with e' | e'
      · exact ⟨a, b, c, ha, hb, hc, hab, e'⟩
      exact ⟨a, c, b, ha, hc, hb, e, e'⟩
    exact ⟨c, a, b, hc, ha, hb, e, hab⟩
  obtain ⟨a, b, c, ha, hb, hc, hab, hbc⟩ := three
  obtain ⟨d, hd, he⟩ := h {a, b, c} (((countable_singleton _).insert _).insert _)
  rcases h' hb hd (fun e ↦ he (.inr (.inl e))) with e | e
  · rcases h' hc hd (fun e ↦ he (.inr (.inr e))) with e' | e'
    · exact ⟨a, b, c, d, ha, hb, hc, hd, hab, hbc, e'⟩
    exact ⟨a, b, d, c, ha, hb, hd, hc, hab, e, e'⟩
  rcases h' ha hd (fun e ↦ he (.inl e)) with e' | e'
  · exact ⟨a, d, b, c, ha, hd, hb, hc, e', e, hbc⟩
  exact ⟨d, a, b, c, hd, ha, hb, hc, e', hab, hbc⟩

private theorem coordinate_lt {a b : ι → ℝ} (h : a < b) : ∃ i, a i < b i := by
  by_contra! h'
  exact h.not_ge h'

theorem Candidate.alternating [Countable ι] [CompactSpace D] [T2Space D] [ConnectedSpace D]
    [SecondCountableTopology D] [Nontrivial D] (h : A.Candidate e ε) :
    ∃ (U V : A.Track ε) (F : Finset ι), Alternating F U V ∧ Disjoint U.extent V.extent := by
  classical
  obtain ⟨a, b, c, d, ha, hb, hc, hd, hab, hbc, hcd⟩ :=
    four_in_order (P := A.Available e ε) (fun ha hb ↦ ha.1.chain hb.1)
      (fun _ ↦ h.available_outside)
  obtain ⟨i, hi⟩ := coordinate_lt hab
  obtain ⟨j, hj⟩ := coordinate_lt hbc
  obtain ⟨k, hk⟩ := coordinate_lt hcd
  let F : Finset ι := {i, j, k}
  have hi' : i ∈ F := by simp [F]
  have hj' : j ∈ F := by simp [F]
  have hk' : k ∈ F := by simp [F]
  let p : D := Classical.arbitrary _
  obtain ⟨q, hq⟩ := (ne_univ_iff_exists_notMem _).mp (h.indecomp.composant_ne_univ p)
  obtain ⟨U, hu, hua, huc⟩ := h.track ha hc F p
  obtain ⟨V, hv, hvb, hvd⟩ := h.track hb hd F q
  exact ⟨U, V, F, ⟨⟨i, hi', by rw [hua i hi', hvb i hi']; exact hi⟩,
    ⟨j, hj', by rw [hvb j hj', huc j hj']; exact hj⟩,
    ⟨k, hk', by rw [huc k hk', hvd k hk']; exact hk⟩⟩,
    h.tracks_disjoint hu hv hq⟩

end Arms

end

end TopologyByExample.PlaneFixed
