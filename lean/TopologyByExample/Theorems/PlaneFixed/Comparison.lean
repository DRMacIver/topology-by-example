/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Basic
public import TopologyByExample.Theorems.PlaneFixed.Spine
import Mathlib.Tactic.Linarith
import TopologyByExample.Theorems.IrreducibleBetween

/-!
# Decompositions of the canonical and exterior graphs

Finite patterns of bank choices give finite covers by connected sets. Intersecting
the corresponding closed pieces yields the comparison of the two graph closures.
Continuous circle maps can be reduced, up to small error, to finitely many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Finite connected covers by banks

For finitely many cuts the allowed labels can be represented by finitely many
patterns. The corresponding pieces of the canonical graph closure are connected
whenever nonempty. They decrease to connected sets for fixed labels.
-/

section

open Set Function Filter Topology unitInterval

theorem Along.preconnected_image {D : Type*} [TopologicalSpace D] {f : ℂ → D}
    {S T : Set ℂ} (h : Along S f) (hs : T ⊆ S)
    (hp : ∀ x ∈ T, ∀ y ∈ T, JoinedIn T x y) : IsPreconnected (f '' T) := by
  apply isPreconnected_of_forall_pair
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  obtain ⟨p, hm⟩ := hp x hx y hy
  have h' := range_subset_iff.mpr hm
  exact ⟨f '' range p, image_mono h', mem_image_of_mem _ ⟨0, p.source⟩,
    mem_image_of_mem _ ⟨1, p.target⟩, (isPreconnected_range p.continuous).image f
      (h p p.continuous (h'.trans hs))⟩

theorem preconnected_directed {X J : Type*} [TopologicalSpace X] [T2Space X] [Nonempty J]
    {s : J → Set X} {K : Set X} (hk : IsCompact K) (hs : ∀ i, s i ⊆ K)
    (hc : ∀ i, IsClosed (s i)) (hp : ∀ i, IsPreconnected (s i))
    (hd : Directed (· ⊇ ·) s) : IsPreconnected (⋂ i, s i) := by
  let := isCompact_iff_compactSpace.mp hk
  let p : K → X := Subtype.val
  have eq {S : Set X} (h : S ⊆ K) : p '' (p ⁻¹' S) = S :=
    image_preimage_eq_of_subset (by rwa [show range p = K from Subtype.range_coe])
  have h (i) : IsPreconnected (p ⁻¹' s i) :=
    IsInducing.subtypeVal.isPreconnected_image.mp ((eq (hs i)).symm ▸ hp i)
  have h' : Directed (· ⊇ ·) (fun i ↦ p ⁻¹' s i) := by
    intro i j
    obtain ⟨k, hi, hj⟩ := hd i j
    exact ⟨k, preimage_mono hi, preimage_mono hj⟩
  have hh := isPreconnected_iInter_of_directed
    (fun i ↦ (hc i).preimage (continuous_subtypeVal (p := (· ∈ K)))) h h'
  have hS : (⋂ i, s i) ⊆ K := (iInter_subset _ (Classical.arbitrary J)).trans (hs _)
  rw [← eq hS, preimage_iInter]
  exact hh.image p continuous_subtypeVal.continuousOn

namespace Arms

variable {ι : Type} {A : Arms (Option ι)} {x : ℂ} {b c : ι → ℝ} {F G : Finset ι}
  {y : Point ι}

theorem connected_Y (A : Arms (Option ι)) : IsConnected A.Y :=
  ⟨⟨_, A.lift_base A.root_base⟩,
    (A.lift_along.preconnected_image A.base_core A.tree.path.joinedIn).closure⟩

theorem piece_subset (A : Arms (Option ι)) (F : Finset ι) (b : ι → ℝ) :
    A.piece F b ⊆ A.Y := closure_mono (image_mono inter_subset_left)

theorem block_piece (A : Arms (Option ι)) (b : ι → ℝ) (F : Finset ι) :
    A.block b ⊆ A.piece F b := iInter_subset _ F

theorem block_subset (A : Arms (Option ι)) (b : ι → ℝ) : A.block b ⊆ A.Y :=
  (A.block_piece b ∅).trans (A.piece_subset ∅ b)

theorem compact_piece (A : Arms (Option ι)) (F : Finset ι) (b : ι → ℝ) :
    IsCompact (A.piece F b) :=
  A.compact_Y.of_isClosed_subset isClosed_closure (A.piece_subset F b)

theorem compact_block (A : Arms (Option ι)) (b : ι → ℝ) : IsCompact (A.block b) :=
  A.compact_Y.of_isClosed_subset (isClosed_iInter fun _ ↦ isClosed_closure)
    (A.block_subset b)

theorem piece_mono (h : F ⊆ G) : A.piece G b ⊆ A.piece F b :=
  closure_mono (image_mono (inter_subset_inter_right _ (compatible_mono h)))

theorem piece_congr (h : ∀ i ∈ F, b i = c i) : A.piece F b = A.piece F c := by
  rw [piece, piece, compatible_congr h]

theorem Arrives.mem_piece (h : A.Arrives x b) (hx : x ∈ A.base) (F : Finset ι) :
    A.lift x ∈ A.piece F b :=
  subset_closure (mem_image_of_mem _ ⟨hx, h.compatible (A.base_core hx) F⟩)

theorem Arrives.mem_block (h : A.Arrives x b) (hx : x ∈ A.base) :
    A.lift x ∈ A.block b := mem_iInter.mpr (h.mem_piece hx)

theorem Label.preconnected_piece (h : A.Label b) (F : Finset ι) :
    IsPreconnected (A.piece F b) := by
  apply IsPreconnected.closure
  apply A.lift_along.preconnected_image (inter_subset_left.trans A.base_core)
  exact fun _ hx _ hy ↦ compatible_join h A.base_core
    (A.tree.path.joinedIn _ hx.1 _ hy.1) hx.2 hy.2

theorem Label.preconnected_block (h : A.Label b) : IsPreconnected (A.block b) := by
  classical
  exact preconnected_directed A.compact_Y (fun F ↦ A.piece_subset F b)
    (fun F ↦ (A.compact_piece F b).isClosed) h.preconnected_piece
    (fun F G ↦ ⟨F ∪ G, piece_mono Finset.subset_union_left, piece_mono Finset.subset_union_right⟩)

/-- One representative of each realized finite pattern. -/
structure Representatives (A : Arms (Option ι)) (F : Finset ι) (R : Set (ι → ℝ)) : Prop where
  /-- The finite pattern set is finite. -/
  finite : R.Finite
  /-- Representatives are restricted to labels. -/
  allowed : R ⊆ A.labels
  /-- Two representatives cannot agree on the finite family. -/
  inj : ∀ b ∈ R, ∀ c ∈ R, (∀ i ∈ F, b i = c i) → b = c
  /-- All labels are represented. -/
  rep : ∀ b, A.Label b → ∃ c ∈ R, ∀ i ∈ F, c i = b i

theorem representatives (A : Arms (Option ι)) (F : Finset ι) :
    ∃ R, A.Representatives F R := by
  classical
  let f (b : ι → ℝ) (i : F) := decide (b i.val = 1)
  obtain ⟨R, hs, hi, he⟩ :=
    (show SurjOn f A.labels (f '' A.labels) from Subset.rfl).exists_subset_injOn_image_eq
  refine ⟨R, (toFinite (f '' R)).of_finite_image hi, hs, fun b hb c hc h ↦
    hi hb hc (funext fun i ↦ by simp only [f, h _ i.property]), fun b hb ↦ ?_⟩
  obtain ⟨c, hc, eq⟩ := he.symm ▸ (mem_image_of_mem f (show b ∈ A.labels from hb))
  refine ⟨c, hc, fun i hi ↦ ?_⟩
  have h := congrFun eq ⟨i, hi⟩
  have hk : A.Label c := hs hc
  have hi : c i = 1 ↔ b i = 1 := decide_eq_decide.mp h
  by_cases he : b i = 1
  · exact (hi.mpr he).trans he.symm
  exact ((hk.bit i).resolve_right (mt hi.mp he)).trans ((hb.bit i).resolve_right he).symm

theorem Representatives.cover {R : Set (ι → ℝ)} (hr : A.Representatives F R) :
    A.Y ⊆ ⋃ b ∈ R, A.piece F b := by
  refine closure_minimal ?_
    (hr.finite.isClosed_biUnion fun _ _ ↦ isClosed_closure)
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨b, hb⟩ := arrival_exists (A.base_core hx)
  obtain ⟨c, hc, he⟩ := hr.rep b (hb.label (A.base_core hx))
  exact mem_biUnion hc (piece_congr he ▸ hb.mem_piece hx F)

theorem exists_piece (hy : y ∈ A.Y) (F : Finset ι) :
    ∃ b, A.Label b ∧ y ∈ A.piece F b := by
  obtain ⟨_, hr⟩ := A.representatives F
  obtain ⟨b, hb, he⟩ := mem_iUnion₂.mp (hr.cover hy)
  exact ⟨b, hr.allowed hb, he⟩

end Arms

end

/-! ## Comparing the two graph closures

A noncanonical point in the closure over the compactum can be translated to
an arrival point with only one allowed label. At a canonical point the possible
translations are exactly its arrival labels.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} {A : Arms (Option ι)} {x : ℂ} {a b c : ι → ℝ} {F : Finset ι}
  {y z : Point ι}

theorem agreement_closed {X : Type*} [TopologicalSpace X] {f g : X → ι → ℝ}
    (hf : Continuous f) (hg : Continuous g) (F : Finset ι) :
    IsClosed {w | ∀ i ∈ F, f w i = g w i} := by
  simp only [ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply i).comp hf) ((continuous_apply i).comp hg)

/-- Any finite piece gives a translation into the arrival closure, with
an allowed label having the required finite pattern. -/
theorem piece_shift (h : y ∈ A.piece F b) :
    ∃ a, A.Label a ∧ (∀ i ∈ F, a i = b i) ∧ shift a y ∈ A.Z := by
  let D := {q : Point ι × (ι → ℝ) | (∀ i ∈ F, q.2 i = b i) ∧ shift q.2 q.1 ∈ A.Z}
  have hd : IsClosed D := (agreement_closed continuous_snd continuous_const F).inter
    (A.closed_Z.preimage (shift_cont continuous_snd continuous_fst))
  have hc := ((A.compact_Y.prod A.compact_labels).inter_right hd).image continuous_fst
  have hs : A.piece F b ⊆ Prod.fst '' ((A.Y ×ˢ A.labels) ∩ D) := by
    refine closure_minimal ?_ hc.isClosed
    rintro _ ⟨x, ⟨hx, hx', a, ha, he⟩, rfl⟩
    exact ⟨(A.lift x, a), ⟨⟨A.lift_base hx, ha.label hx'⟩, he, ha.mem_Z hx⟩, rfl⟩
  obtain ⟨⟨y, a⟩, ⟨⟨-, ha⟩, he⟩, rfl⟩ := hs h
  exact ⟨a, ha, he⟩

theorem shift_exists (h : y ∈ A.Y) : ∃ a, A.Label a ∧ shift a y ∈ A.Z := by
  obtain ⟨b, -, hb⟩ := exists_piece h ∅
  obtain ⟨a, ha, -, e⟩ := piece_shift hb
  exact ⟨a, ha, e⟩

theorem shift_unique (hne : y ≠ A.lift y.1) (hb : A.Label b) (hc : A.Label c)
    (hy : shift b y ∈ A.Z) (hz : shift c y ∈ A.Z) : b = c := by
  let u := A.canonical y.1
  have hd : A.Label (y.2 + b - u) := allowed_Z hy
  have he : A.Label (y.2 + c - u) := allowed_Z hz
  have h : ¬ ∀ i, y.2 i = u i := fun h ↦ hne (Prod.ext rfl (funext h))
  obtain ⟨j, hj⟩ := not_forall.mp h
  have e (i : ι) : (y.2 + b - u) i - b i = (y.2 + c - u) i - c i := by
    simp only [Pi.sub_apply, Pi.add_apply]
    ring
  exact funext fun i ↦ (hd.difference hb he hc
    (show (y.2 + b - u) j ≠ b j by
      simp only [Pi.sub_apply, Pi.add_apply]
      intro hh
      apply hj
      linarith) (e j) (e i)).2

theorem shift_block (hy : y ∈ A.block b) : shift b y ∈ A.Z := by
  classical
  have hh (F : Finset ι) := piece_shift (A.block_piece b F hy)
  choose a _ he hz using hh
  have ht : Tendsto a atTop (𝓝 b) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ({i} : Finset ι)] with F hF
    exact (he _ i (hF (Finset.mem_singleton_self _))).symm
  have hc : Continuous fun c ↦ shift c y := shift_cont continuous_id continuous_const
  exact A.closed_Z.mem_of_tendsto ((hc.tendsto b).comp ht) (Eventually.of_forall hz)

theorem block_of_shift (hy : y ∈ A.Y) (hb : A.Label b) (hz : shift b y ∈ A.Z) :
    y ∈ A.block b := by
  by_cases h : y = A.lift y.1
  · rw [h] at hz ⊢
    exact (arrival_shift hz).mem_block (A.proj_Y hy)
  apply mem_iInter.mpr
  intro F
  obtain ⟨c, -, hc⟩ := exists_piece hy F
  obtain ⟨a, ha, he, hm⟩ := piece_shift hc
  rw [← shift_unique h ha hb hm hz, piece_congr he]
  exact hc

theorem canonical_piece (h : A.lift x ∈ A.piece F b) : x ∈ A.compatible F b := by
  obtain ⟨a, -, he, hm⟩ := piece_shift h
  exact ⟨A.base_core (A.proj_Y (A.piece_subset _ _ h)), a, arrival_shift hm, he⟩

theorem piece_off (h : y ∈ A.piece F b) {i : ι} (hi : i ∈ F) (hx : y.1 ∉ A.trace i) :
    y.2 i + b i = A.raw y.1 i := by
  obtain ⟨a, -, he, hm⟩ := piece_shift h
  obtain ⟨c, hc, eq⟩ := repr_Z hm
  rw [← he _ hi]
  exact (congrArg (fun p : Point ι ↦ p.2 i) eq).trans (hc.away hx)

theorem Z_off (h : y ∈ A.Z) {i : ι} (hx : y.1 ∉ A.trace i) : y.2 i = A.raw y.1 i := by
  obtain ⟨b, hb, he⟩ := repr_Z h
  exact (congrArg (fun p : Point ι ↦ p.2 i) he).trans (hb.away hx)

/-- Pieces for different finite patterns meet only on the actual lifted tree. -/
theorem piece_overlap (h : y ∈ A.piece F b) (h' : y ∈ A.piece F c)
    (hne : ¬ ∀ i ∈ F, b i = c i) : y ∈ A.lift '' A.spine F := by
  have hx : y.1 ∈ A.base := A.proj_Y (A.piece_subset _ _ h)
  have ht : y.1 ∈ A.cuts F := by
    by_contra hn
    exact hne fun i hi ↦ add_left_cancel ((piece_off h hi (fun h ↦ hn (A.trace_cuts hi h))).trans
      (piece_off h' hi (fun h ↦ hn (A.trace_cuts hi h))).symm)
  refine ⟨y.1, ⟨hx, ht⟩, ?_⟩
  by_contra hm
  obtain ⟨a, ha, he, hy⟩ := piece_shift h
  obtain ⟨d, hd, he', hz⟩ := piece_shift h'
  have e := shift_unique (Ne.symm hm) ha hd hy hz
  exact hne fun i hi ↦ (he i hi).symm.trans ((congrFun e i).trans (he' i hi))

theorem coe_Z (h : y ∈ A.Z) (i : ι) :
    (y.2 i : Turn) = bearing (A.tip (some i)) y.1 - bearing (A.tip none) y.1 := by
  obtain ⟨b, hb, he⟩ := repr_Z h
  have hx := A.base_core (A.proj_Z h)
  have e : y.2 i = A.canonical y.1 i + b i := congrArg (fun p : Point ι ↦ p.2 i) he
  rw [e, AddCircle.coe_add, (hb.bit hx _).turn, add_zero]
  exact A.value_coe anchor_ne hx

theorem coe_Y (h : y ∈ A.Y) (i : ι) :
    (y.2 i : Turn) = bearing (A.tip (some i)) y.1 - bearing (A.tip none) y.1 := by
  obtain ⟨a, ha, hz⟩ := shift_exists h
  simpa only [shift, Pi.add_apply, AddCircle.coe_add, (ha.bit i).turn, add_zero] using coe_Z hz i

end Arms

end

/-! ## Reduction to finitely many coordinates

On a compact part of the space of lifts a circle map can be approximated,
up to a real correction, by one that only uses the plane coordinate and
a finite number of the real coordinates.
-/

section

open Set Function Filter Topology unitInterval

variable {ι : Type} {K : Set (Point ι)} {F : Finset ι}

open Classical in
/-- Retain the plane coordinate and set the unused real coordinates to zero. -/
def freeze (F : Finset ι) (y : Point ι) : Point ι :=
  (y.1, fun i ↦ if i ∈ F then y.2 i else 0)

theorem continuous_freeze (F : Finset ι) : Continuous (freeze F) := by
  refine continuous_fst.prodMk (continuous_pi fun i ↦ ?_)
  by_cases hi : i ∈ F
  · simp only [ite_eq_left hi]
    exact (continuous_apply i).comp continuous_snd
  simp only [ite_eq_right hi]
  exact continuous_const

theorem freeze_of_mem {i : ι} (hi : i ∈ F) (y : Point ι) : (freeze F y).2 i = y.2 i :=
  ite_eq_left hi

theorem freeze_eq {y z : Point ι} (h : y.1 = z.1) (he : ∀ i ∈ F, y.2 i = z.2 i) :
    freeze F y = freeze F z := by
  refine Prod.ext h (funext fun i ↦ ?_)
  by_cases hi : i ∈ F
  · exact (freeze_of_mem hi y).trans ((he _ hi).trans (freeze_of_mem hi z).symm)
  simp [freeze, hi]

theorem tendsto_freeze {U : Filter (Finset ι)} (hu : U ≤ atTop)
    {p : Finset ι → Point ι} {y : Point ι} (hp : Tendsto p U (𝓝 y)) :
    Tendsto (fun F ↦ freeze F (p F)) U (𝓝 y) := by
  refine hp.fst_nhds.prodMk_nhds (tendsto_pi_nhds.mpr fun i ↦ ?_)
  refine (tendsto_pi_nhds.mp hp.snd_nhds i).congr' ?_
  filter_upwards [(eventually_ge_atTop ({i} : Finset ι)).filter_mono hu] with F hF
  exact (freeze_of_mem (hF (Finset.mem_singleton_self _)) (p F)).symm

theorem exists_close_freeze (hk : IsCompact K) {g : Point ι → ℂ} (hg : Continuous g) :
    ∃ F, ∀ y ∈ K, ‖g y - g (freeze F y)‖ < 1 := by
  by_contra! h
  choose p hp hd using h
  let U := Ultrafilter.of (atTop : Filter (Finset ι))
  obtain ⟨y, _, hy⟩ := hk.ultrafilter_le_nhds' (U.map p)
    (Ultrafilter.mem_map.mpr (show ∀ᶠ F in U, p F ∈ K from Eventually.of_forall hp))
  have ht : Tendsto p U (𝓝 y) := hy
  have h' := tendsto_freeze (Ultrafilter.of_le _) ht
  have hc := (((hg.tendsto y).comp ht).sub ((hg.tendsto y).comp h')).norm
  have hn := ge_of_tendsto hc (Eventually.of_forall hd)
  exact not_le_of_gt (zero_lt_one' ℝ) (by simpa only [sub_self, norm_zero] using hn)

/-- A map on a compact set which ignores all but finitely many real coordinates. -/
def Uses (F : Finset ι) (f : Point ι → Turn) (K : Set (Point ι)) : Prop :=
  ∀ x ∈ K, ∀ y ∈ K, x.1 = y.1 → (∀ i ∈ F, x.2 i = y.2 i) → f x = f y

theorem Uses.mono {f : Point ι → Turn} {L : Set (Point ι)} (h : Uses F f K)
    (hs : L ⊆ K) : Uses F f L :=
  fun _ hx _ hy ↦ h _ (hs hx) _ (hs hy)

/-- It suffices to construct lifts for the finitely dependent circle maps. -/
theorem lift_of_finite [Countable ι] (hk : IsCompact K)
    {f : Point ι → Turn} (hf : ContinuousOn f K)
    (h : ∀ (F : Finset ι) (g : Point ι → Turn), ContinuousOn g K → Uses F g K → LiftsOn g K) :
    LiftsOn f K := by
  obtain ⟨u, hu, he⟩ := extend_ray hk.isClosed hf
  obtain ⟨F, hF⟩ := exists_close_freeze hk hu
  let g (x : Point ι) := direction (u (freeze F x))
  have hn (x) (hx : x ∈ K) : u (freeze F x) ≠ 0 := by
    intro hn
    have hlt := hF x hx
    rw [hn, sub_zero, he x hx, ray_norm] at hlt
    exact hlt.false
  have hg : ContinuousOn g K :=
    fun x hx ↦ ((direction_continuousAt (hn x hx)).comp
      (f := u ∘ freeze F) (hu.comp (continuous_freeze F)).continuousAt).continuousWithinAt
  have hl := h F g hg (fun _ _ _ _ h h' ↦ congrArg (direction ∘ u) (freeze_eq h h'))
  have he' (x) (hx : x ∈ K) : |principal (f x - g x)| < 1 / 4 := by
    have hm : ‖u x‖ = 1 := by rw [he x hx, ray_norm]
    have hz := norm_pos_iff.mp (show 0 < ‖u x‖ by rw [hm]; exact zero_lt_one)
    have hd := acute hz (hn x hx) (.inl ((hF x hx).le.trans hm.ge))
    rwa [he x hx, direction_ray] at hd
  have hd : LiftsOn (fun x ↦ f x - g x) K :=
    ⟨_, principal_continuousOn he' (hf.sub hg), fun _ _ ↦ principal_coe _⟩
  exact (hd.add hl).congr fun _ _ ↦ sub_add_cancel _ _

end

end TopologyByExample.PlaneFixed
