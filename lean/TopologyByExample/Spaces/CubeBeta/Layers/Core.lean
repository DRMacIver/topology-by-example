/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Pieces

/-!
# Layered spaces of partial assignments

Both constructions use horizontal restrictions and an upper space
of total assignments. They differ in the condition on the higher
levels at each point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Two topologies on levels of partial assignments

Each level has the topology of horizontal cones of restrictions. A
neighbourhood of a top point uses a finite coordinate test and a lower
bound on the levels. In the crossing version it can impose additional
level-dependent tests on compatible restrictions. In the fibre version
the top point need only see the full points passing its test.
-/

section

open Set Filter Topology Function

open Piece

/-- A space of levels indexed by the integers and a top copy of the given space. -/
inductive Core (P : Setup) where
  /-- A copy of a partial or total assignment at the given level. -/
  | node (n : ℤ) (p : Piece P)
  /-- A point of the top space. -/
  | tip (t : P.T)

namespace Core

variable {P : Setup}

/-- The assignment attached to a point. -/
def piece : Core P → Piece P
  | node _ p => p
  | tip t => full t

/-- The part at levels strictly above the specified one, including the top. -/
def Above (n : ℤ) : Core P → Prop
  | node m _ => n < m
  | tip _ => True

/-- The distinguished subspace of points with small domains. -/
def joints (P : Setup) : Set (Core P) := {x | x.piece.dom ∈ P.d.family}

theorem tip_not_joint (t : P.T) : tip t ∉ joints P := full_not_small t

theorem full_not_joint (n : ℤ) (t : P.T) : node n (full t) ∉ joints P := full_not_small t

theorem cut_joint (n : ℤ) (t : P.T) (D : P.d.family) : node n (cut t D) ∈ joints P :=
  D.property

theorem joint_form {x : Core P} (hx : x ∈ joints P) :
    ∃ n t D, x = node n (cut t D) := by
  cases x with
  | tip t => exact (tip_not_joint t hx).elim
  | node n p =>
    obtain ⟨t, ht⟩ := p.choose_full
    exact ⟨n, _, _, congrArg (node n) (eq_cut hx ht)⟩

/-- The condition on restrictions in a neighbourhood of a level point. -/
def Horizontal (U : Set (Core P)) : Prop :=
  ∀ n p, node n p ∈ U → ∃ F : Finset P.B, (F : Set P.B) ⊆ p.dom ∧
    ∀ q ≤ p, (F : Set P.B) ⊆ q.dom → node n q ∈ U

/-- The condition at level points when higher points can cross the given piece. -/
def CrossRule (U : Set (Core P)) : Prop :=
  ∀ n p, node n p ∈ U → ∃ F : Finset P.B, (F : Set P.B) ⊆ p.dom ∧
    ∀ y : Core P, Above n y → y.piece.Match p F → y.piece.Clash p → y ∈ U

/-- In the fibre case the top part must contain all full extensions. -/
def FiberRule (U : Set (Core P)) : Prop :=
  ∀ n p, node n p ∈ U → ∀ t : P.T, p ≤ full t → tip t ∈ U

/-- Which restrictions passing the main test are mandatory at a high level. -/
def Admit (p : Piece P) (t : P.T) (H : Finset P.B) : Prop :=
  p.dom = Set.univ ∨
    (P.style = .cross ∧ (p.Clash (full t) ∨ (H : Set P.B) ⊆ p.dom))

theorem Admit.down {p : Piece P} {t : P.T} {F G : Finset P.B} (h : Admit p t G)
    (hs : F ⊆ G) : Admit p t F :=
  h.imp_right fun hh ↦ ⟨hh.1, hh.2.imp_right fun hk ↦ (Finset.coe_subset.mpr hs).trans hk⟩

/-- Upper neighbourhoods are controlled by an initial test, a level threshold
and a family of additional tests. -/
def TipRule (U : Set (Core P)) : Prop :=
  ∀ t, tip t ∈ U → ∃ (F : Finset P.B) (k : ℤ) (φ : ℤ → Finset P.B),
    (∀ u, (full u).Match (full t) F → tip u ∈ U) ∧
    ∀ m ≥ k, ∀ p : Piece P, p.Match (full t) F → Admit p t (φ m) → node m p ∈ U

/-- The open sets, given by their local conditions. -/
structure OpenData (U : Set (Core P)) : Prop where
  /-- The horizontal cones. -/
  hor : Horizontal U
  /-- The crossing condition when present. -/
  cross : P.style = .cross → CrossRule U
  /-- The fibre condition when present. -/
  fiber : P.style = .fiber → FiberRule U
  /-- The upper tails. -/
  top : TipRule U

instance : TopologicalSpace (Core P) where
  IsOpen := OpenData
  isOpen_univ := {
    hor := fun _ _ _ ↦ ⟨∅, by simp, fun _ _ _ ↦ trivial⟩
    cross := fun _ _ _ _ ↦ ⟨∅, by simp, fun _ _ _ _ ↦ trivial⟩
    fiber := fun _ _ _ _ _ _ ↦ trivial
    top := fun _ _ ↦ ⟨∅, 0, fun _ ↦ ∅, fun _ _ ↦ trivial, fun _ _ _ _ _ ↦ trivial⟩
  }
  isOpen_inter U V h k := by
    classical
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro n p hp
      obtain ⟨F, hf, hh⟩ := h.hor n p hp.1
      obtain ⟨G, hg, hk⟩ := k.hor n p hp.2
      refine ⟨F ∪ G, by rw [Finset.coe_union]; exact union_subset hf hg, fun q hq hr ↦ ?_⟩
      rw [Finset.coe_union, union_subset_iff] at hr
      exact ⟨hh _ hq hr.1, hk _ hq hr.2⟩
    · intro hs n p hp
      obtain ⟨F, hf, hh⟩ := h.cross hs n p hp.1
      obtain ⟨G, hg, hk⟩ := k.cross hs n p hp.2
      refine ⟨F ∪ G, by rw [Finset.coe_union]; exact union_subset hf hg, fun y hy hm hc ↦ ?_⟩
      exact ⟨hh _ hy (hm.down Finset.subset_union_left) hc,
        hk _ hy (hm.down Finset.subset_union_right) hc⟩
    · exact fun hs n p hp t ht ↦ ⟨h.fiber hs _ _ hp.1 _ ht, k.fiber hs _ _ hp.2 _ ht⟩
    intro t ht
    obtain ⟨F, i, f, hu, hp⟩ := h.top _ ht.1
    obtain ⟨G, j, g, hv, hq⟩ := k.top _ ht.2
    refine ⟨F ∪ G, max i j, fun n ↦ f n ∪ g n, fun u h' ↦ ?_, fun m hm p h' ha ↦ ?_⟩
    · exact ⟨hu _ (h'.down Finset.subset_union_left), hv _ (h'.down Finset.subset_union_right)⟩
    exact ⟨hp _ ((le_max_left ..).trans hm) _ (h'.down Finset.subset_union_left)
      (ha.down Finset.subset_union_left), hq _ ((le_max_right ..).trans hm) _
      (h'.down Finset.subset_union_right) (ha.down Finset.subset_union_right)⟩
  isOpen_sUnion A h := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · rintro n p ⟨U, hu, hp⟩
      obtain ⟨F, hf, hr⟩ := (h _ hu).hor _ _ hp
      exact ⟨F, hf, fun q hq hc ↦ ⟨U, hu, hr q hq hc⟩⟩
    · rintro hs n p ⟨U, hu, hp⟩
      obtain ⟨F, hf, hr⟩ := (h _ hu).cross hs _ _ hp
      exact ⟨F, hf, fun y hy hm hc ↦ ⟨U, hu, hr y hy hm hc⟩⟩
    · rintro hs n p ⟨U, hu, hp⟩ t ht
      exact ⟨U, hu, (h _ hu).fiber hs _ _ hp _ ht⟩
    rintro t ⟨U, hu, ht⟩
    obtain ⟨F, k, φ, hf, hg⟩ := (h _ hu).top _ ht
    exact ⟨F, k, φ, fun u h' ↦ ⟨U, hu, hf _ h'⟩, fun m hm p h' ha ↦
      ⟨U, hu, hg m hm p h' ha⟩⟩

/-- The defining conditions are available for any open set. -/
theorem rules {U : Set (Core P)} (h : IsOpen U) : OpenData U := h

/-- Full points above the threshold cannot be omitted, even when compatible. -/
theorem admit_full (s t : P.T) (F : Finset P.B) : Admit (full s) t F := Or.inl rfl

theorem admit_cross (hs : P.style = .cross) {p : Piece P} {t : P.T} (F : Finset P.B)
    (h : p.Clash (full t)) : Admit p t F := .inr ⟨hs, .inl h⟩

theorem admit_fiber (hs : P.style = .fiber) {p : Piece P} {t : P.T} {F : Finset P.B}
    (h : Admit p t F) : p.dom = Set.univ :=
  h.resolve_right fun h' ↦ by cases hs.symm.trans h'.1

end Core

end

/-! ## Coordinate tests and the top subspace

A finite coordinate test specifies an open cylinder in both examples.
At the top, these cylinders induce the ordinary subspace topology of the
cube. The full copies of a point converge to it as their levels increase.
-/

section

open Set Filter Topology Function

open Piece

variable {P : Setup} {t : P.T}

/-- Upper points agreeing with a given partial assignment on a test. -/
def band (p : Piece P) (F : Finset P.B) : Set P.T :=
  {u | (full u).Match p F}

theorem band_open (p : Piece P) (F : Finset P.B) : IsOpen (band p F) := by
  refine isOpen_iff_mem_nhds.mpr fun u hu ↦ ?_
  have hc (b : P.B) : ∀ᶠ v : P.T in 𝓝 u, v.val b = u.val b := by
    have h := ((continuous_apply b).comp
      (continuous_subtypeVal (p := fun f ↦ f ∈ P.T))).tendsto u
    exact h ((isOpen_discrete {u.val b}).mem_nhds rfl)
  filter_upwards [(eventually_all_finset F).mpr fun b _ ↦ hc b] with v hv
  exact fun b hb ↦ ⟨trivial, (hu b hb).2.1, (hv b hb).trans (hu b hb).2.2⟩

theorem band_closed (p : Piece P) (F : Finset P.B) : IsClosed (band p F) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun u hu ↦ ?_)
  exact mem_of_superset ((band_open (full u) F).mem_nhds (match_full u F)) fun v hv hv' ↦
    hu (Match.trans (Match.symm hv) hv')

theorem band_basis {U : Set P.T} (hu : U ∈ 𝓝 t) :
    ∃ F, band (full t) F ⊆ U := by
  rw [nhds_subtype_eq_comap] at hu
  obtain ⟨V, hv, he⟩ := mem_comap.mp hu
  rw [nhds_pi, Filter.mem_pi'] at hv
  obtain ⟨F, S, hs, h⟩ := hv
  refine ⟨F, fun u hu ↦ he (h fun b hb ↦ ?_)⟩
  change u.val b ∈ S b
  rw [show u.val b = t.val b from (hu b hb).2.2]
  exact mem_of_mem_nhds (hs b)

namespace Core

/-- Points in any level that pass a given finite test. -/
def cyl (p : Piece P) (F : Finset P.B) : Set (Core P) :=
  {y | y.piece.Match p F}

theorem cyl_open (p : Piece P) (F : Finset P.B) : IsOpen (cyl p F) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n q h
    have hm : q.Match p F := h
    exact ⟨F, hm.left, fun r hq hr ↦ (match_of_le hq hr).trans hm⟩
  · intro _ n q h
    have hm : q.Match p F := h
    exact ⟨F, hm.left, fun y _ hy _ ↦ hy.trans hm⟩
  · intro _ n q h u hu
    exact Match.up (show q.Match p F from h) hu
  intro u h
  have hm : (full u).Match p F := h
  exact ⟨F, 0, fun _ ↦ ∅, fun _ hv ↦ hv.trans hm, fun _ _ _ hr _ ↦ hr.trans hm⟩

theorem above_open (k : ℤ) : IsOpen {x : Core P | Above k x} := by
  refine ⟨fun _ _ h ↦ ⟨∅, by simp, fun _ _ _ ↦ h⟩, ?_, fun _ _ _ _ _ _ ↦ trivial, ?_⟩
  · intro _ n p (h : k < n)
    refine ⟨∅, by simp, fun y hy _ _ ↦ ?_⟩
    cases y with
    | tip _ => trivial
    | node m q => exact lt_trans h (show n < m from hy)
  exact fun _ _ ↦ ⟨∅, k + 1, fun _ ↦ ∅, fun _ _ ↦ trivial, fun m hm _ _ _ ↦
    show k < m by omega⟩

theorem continuous_tip : Continuous (tip (P := P)) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
  obtain ⟨F, _, _, h, _⟩ := (rules hu).top t ht
  exact mem_of_superset ((band_open (full t) F).mem_nhds (match_full t F)) fun _ hh ↦ h _ hh

theorem tip_embedding : IsEmbedding (tip (P := P)) := by
  refine ⟨isInducing_iff_nhds.mpr fun t ↦ le_antisymm
    (map_le_iff_le_comap.mp (continuous_tip.tendsto t)) ?_, fun _ _ h ↦ tip.inj h⟩
  intro U hu
  obtain ⟨F, hF⟩ := band_basis hu
  exact mem_comap.mpr ⟨_, (cyl_open _ F).mem_nhds (x := tip t) (match_full t F), hF⟩

theorem copies_tendsto (t : P.T) :
    Tendsto (fun n : ℤ ↦ node n (full t)) atTop (𝓝 (tip t)) := by
  refine tendsto_nhds.mpr fun U hu ht ↦ ?_
  obtain ⟨F, k, φ, _, h⟩ := (rules hu).top _ ht
  exact (eventually_ge_atTop k).mono fun _ hm ↦ h _ hm _ (match_full t F) (admit_full ..)

theorem joints_dense : Dense (joints P) := by
  have hn (n : ℤ) (p : Piece P) : node n p ∈ closure (joints P) := by
    rcases p.forms with ⟨t, D, rfl⟩ | ⟨t, rfl⟩
    · exact subset_closure (cut_joint n t D)
    refine mem_closure_iff.mpr fun U hu ht ↦ ?_
    obtain ⟨F, _, h⟩ := (rules hu).hor n _ ht
    obtain ⟨D, hd, hf⟩ := P.d.extend _ F.countable_toSet
    exact ⟨_, h _ (cut_le t ⟨D, hd⟩) hf, cut_joint ..⟩
  rintro (⟨n, p⟩ | t)
  · exact hn n p
  exact isClosed_closure.mem_of_tendsto (copies_tendsto t) (Eventually.of_forall fun _ ↦ hn _ _)

end Core

end

/-! ## Horizontal cones and incompatible upper assignments

The set of all restrictions of an assignment is relatively open in its
level. In the crossing topology it is accompanied by just the higher
points disagreeing somewhere with the assignment. In the fibre topology
one may include the entirety of every higher level.
-/

section

open Set Filter Topology Function

namespace Piece

variable {P : Setup} {p q r : Piece P}

/-- A single coordinate witnesses disagreement. -/
theorem Clash.test (h : p.Clash q) :
    ∃ F : Finset P.B, (F : Set P.B) ⊆ p.dom ∧ ∀ r : Piece P, r.Match p F → r.Clash q := by
  obtain ⟨b, hb, hq, hn⟩ := h
  refine ⟨{b}, by simpa, fun r hr ↦ ?_⟩
  obtain ⟨h, _, he⟩ := hr b (Finset.mem_singleton_self _)
  exact ⟨b, h, hq, fun hk ↦ hn (he.symm.trans hk)⟩

theorem test_not_le (h : ¬p ≤ q) :
    ∃ F : Finset P.B, (F : Set P.B) ⊆ p.dom ∧ ∀ r : Piece P, r.Match p F → ¬r ≤ q := by
  by_cases he : p.dom ⊆ q.dom
  · have hc : p.Clash q := by_contra fun hn ↦ h (le_of_compatible hn he)
    obtain ⟨F, hf, hm⟩ := hc.test
    exact ⟨F, hf, fun r hr ↦ (hm r hr).not_le⟩
  obtain ⟨b, hb, hn⟩ := not_subset.mp he
  exact ⟨{b}, by simpa, fun r hr hq ↦ hn (dom_mono hq (hr b (Finset.mem_singleton_self _)).1)⟩

end Piece

namespace Core

open Piece

variable {P : Setup} {n m : ℤ} {p q : Piece P} {x : Core P}

theorem clash_open (p : Piece P) : IsOpen {y : Core P | y.piece.Clash p} := by
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨F, hf, hm⟩ := Clash.test hy
  exact mem_of_superset ((cyl_open y.piece F).mem_nhds (x := y) (match_self hf))
    fun z hz ↦ hm _ hz

/-- Higher points required by a lower cone. -/
def beyond (n : ℤ) (p : Piece P) : Set (Core P) :=
  {y | Above n y ∧ (P.style = .cross → y.piece.Clash p)}

theorem beyond_open (n : ℤ) (p : Piece P) : IsOpen (beyond n p) := by
  by_cases hs : P.style = .cross
  · convert (above_open (P := P) n).inter (clash_open p) using 1
    ext y
    simp [beyond, hs]
  convert above_open (P := P) n using 1
  ext y
  simp [beyond, hs]

/-- A horizontal cone together with a suitable upper part. -/
def cone (n : ℤ) (p : Piece P) : Set (Core P) :=
  {y | (∃ q ≤ p, y = node n q) ∨ y ∈ beyond n p}

theorem in_cone (h : q ≤ p) : node n q ∈ cone n p := .inl ⟨q, h, rfl⟩

theorem self_cone (n : ℤ) (p : Piece P) : node n p ∈ cone n p := in_cone le_rfl

theorem level_cone : node n q ∈ cone n p ↔ q ≤ p := by
  refine ⟨fun h ↦ ?_, in_cone⟩
  rcases h with ⟨r, hr, he⟩ | ⟨h, _⟩
  · exact (node.inj he).2.symm ▸ hr
  exact (lt_irrefl n h).elim

theorem above_cone (h : x ∈ cone n p) (ha : Above n x) : x ∈ beyond n p := by
  rcases h with ⟨q, _, rfl⟩ | h
  · exact (lt_irrefl n ha).elim
  exact h

theorem cone_open (n : ℤ) (p : Piece P) : IsOpen (cone n p) := by
  have hb := rules (beyond_open n p)
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro m q h
    rcases h with ⟨r, hr, he⟩ | h
    · obtain ⟨rfl, rfl⟩ := node.inj he
      exact ⟨∅, by simp, fun _ hq _ ↦ in_cone (hq.trans hr)⟩
    obtain ⟨F, hf, hs⟩ := hb.hor _ _ h
    exact ⟨F, hf, fun _ hq hk ↦ .inr (hs _ hq hk)⟩
  · intro hstyle m q h
    rcases h with ⟨r, hr, he⟩ | h
    · obtain ⟨rfl, rfl⟩ := node.inj he
      exact ⟨∅, by simp, fun _ hy _ hc ↦ .inr ⟨hy, fun _ ↦ (hc.symm.mono hr).symm⟩⟩
    obtain ⟨F, hf, hs⟩ := hb.cross hstyle _ _ h
    exact ⟨F, hf, fun _ hy hk hc ↦ .inr (hs _ hy hk hc)⟩
  · exact fun hs _ _ _ _ _ ↦ .inr ⟨trivial, fun h ↦ by cases hs.symm.trans h⟩
  intro t ht
  obtain ⟨F, k, φ, hf, hg⟩ := hb.top _ (above_cone ht trivial)
  exact ⟨F, k, φ, fun _ h ↦ .inr (hf _ h), fun _ h _ h' ha ↦ .inr (hg _ h _ h' ha)⟩

theorem cone_cross (hs : P.style = .cross) (h : x ∈ cone n p)
    (hc : ¬x.piece.Clash p) : ∃ q ≤ p, x = node n q :=
  h.resolve_right fun h' ↦ hc (h'.2 hs)

theorem cone_avoid {F : Finset P.B} (h : ¬(F : Set P.B) ⊆ q.dom) (x : Core P)
    (hx : x ∈ cone n q) (hy : x ∈ cone n p ∩ cyl p F) (hn : ¬Above n x) : False := by
  obtain ⟨r, hr, rfl⟩ := hx.resolve_right fun h' ↦ hn h'.1
  exact h ((Match.left hy.2).trans (dom_mono hr))

end Core

end

/-! ## Uniform upper tails over a compact fibre

Every open neighbourhood of a level point in the fibre construction
contains the full extensions passing just a finite part of the point's
test, together with their copies above some uniform level. Cover the
compact top space by local upper tails and by single-coordinate witnesses
of incompatibility.
-/

section

open Set Filter Topology Function

namespace Core

open Piece

variable {P : Setup} {n : ℤ} {p : Piece P} {U : Set (Core P)}

/-- A fixed finite band of top points and all their sufficiently high full copies. -/
def Tail (U : Set (Core P)) (p : Piece P) (F : Finset P.B) (k : ℤ) : Prop :=
  ∀ t, (full t).Match p F → tip t ∈ U ∧ ∀ m ≥ k, node m (full t) ∈ U

theorem tip_tail {t : P.T} (ho : IsOpen U) (ht : tip t ∈ U) :
    ∃ F k, Tail U (full t) F k := by
  obtain ⟨F, k, φ, hh, hg⟩ := (rules ho).top _ ht
  exact ⟨F, k, fun u hu ↦ ⟨hh _ hu, fun m hm ↦ hg _ hm _ hu (admit_full ..)⟩⟩

theorem tip_rule_of_tails (hs : P.style = .fiber)
    (h : ∀ t, tip t ∈ U → ∃ F k, Tail U (full t) F k) : TipRule U := by
  intro t ht
  obtain ⟨F, k, hh⟩ := h t ht
  refine ⟨F, k, fun _ ↦ ∅, fun u h' ↦ (hh u h').1, fun m hm p hp ha ↦ ?_⟩
  obtain ⟨u, hu⟩ := choose_full p
  rw [eq_full (admit_fiber hs ha) hu] at hp ⊢
  exact (hh u hp).2 _ hm

private theorem fibre_local (hs : P.style = .fiber) (ho : IsOpen U) (hx : node n p ∈ U)
    (t : P.T) : ∃ (F : Finset P.B) (_ : (F : Set P.B) ⊆ p.dom) (V : Set P.T)
      (_ : IsOpen V) (_ : t ∈ V) (k : ℤ), ∀ u ∈ V, (full u).Match p F →
      tip u ∈ U ∧ ∀ m ≥ k, node m (full u) ∈ U := by
  by_cases h : p ≤ full t
  · obtain ⟨F, k, hk⟩ := tip_tail ho ((rules ho).fiber hs _ _ hx _ h)
    exact ⟨∅, by simp, _, band_open (full t) F, match_full t F, k, fun u hu _ ↦ hk u hu⟩
  have hc : (full t).Clash p := (not_not.mp (mt compatible_full.mp h)).symm
  obtain ⟨b, hb, hbp, hn⟩ := hc
  refine ⟨{b}, by simpa, _, band_open (full t) {b}, match_full t {b}, 0, fun u hu hp ↦ ?_⟩
  exact (hn ((Match.symm hu).trans hp b (Finset.mem_singleton_self _)).2.2).elim

theorem fibre_tail (hs : P.style = .fiber) (ho : IsOpen U) (hx : node n p ∈ U) :
    ∃ (F : Finset P.B) (k : ℤ), (F : Set P.B) ⊆ p.dom ∧ Tail U p F k := by
  classical
  have := P.compact hs
  choose F hf V hv ht k h using fibre_local hs ho hx
  obtain ⟨s, hcov⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun u _ ↦ mem_iUnion.mpr ⟨u, ht u⟩)
  obtain ⟨m, hm⟩ := (s.image k).bddAbove
  refine ⟨s.biUnion F, m, ?_, fun u hu ↦ ?_⟩
  · intro b hb
    obtain ⟨t, _, hbt⟩ := Finset.mem_biUnion.mp hb
    exact hf t hbt
  obtain ⟨t, hts, hut⟩ := mem_iUnion₂.mp (hcov (mem_univ u))
  have hh := h t u hut (hu.down (Finset.subset_biUnion_of_mem F hts))
  exact ⟨hh.1, fun i hi ↦ hh.2 _ ((hm (Finset.mem_image_of_mem _ hts)).trans hi)⟩

end Core

end

/-! ## Testing local conditions at a level point

The horizontal and crossing requirements can be combined into one
relation, independent of the finite coordinate test. For a total piece,
any other point in this relation remains in it on restricting to a
sufficiently large countable domain.
-/

section

open Set Filter Topology Function

open Piece

variable {P : Setup}

/-- A sequence of finite tests eventually including any prescribed finite
part of a countable domain. -/
theorem exhaust {B : Type} {D : Set B} (hd : D.Countable) :
    ∃ f : ℕ → Finset B, (∀ n, (f n : Set B) ⊆ D) ∧
      ∀ F : Finset B, (F : Set B) ⊆ D → ∀ᶠ n in atTop, F ⊆ f n := by
  classical
  obtain ⟨u, hu⟩ := (Domains.countable_tests hd).exists_eq_range ⟨∅, by simp⟩
  refine ⟨fun n ↦ (Finset.range n).biUnion u, ?_, ?_⟩
  · intro n b hb
    obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.mp hb
    exact (show (u i : Set B) ⊆ D from hu.symm.subset (mem_range_self i)) hi
  intro F hF
  obtain ⟨i, rfl⟩ := hu.subset hF
  filter_upwards [eventually_gt_atTop i] with n hn
  exact fun b hb ↦ Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr hn, hb⟩

namespace Core

variable {n : ℤ} {p : Piece P} {y : Core P}

/-- Which points occur with a level point, before imposing the finite test. -/
def AtRow (n : ℤ) (p : Piece P) (y : Core P) : Prop :=
  (∃ q ≤ p, y = node n q) ∨ (P.style = .cross ∧ Above n y ∧ y.piece.Clash p)

theorem AtRow.cone_mem (h : AtRow n p y) : y ∈ cone n p :=
  h.imp_right fun h' ↦ ⟨h'.2.1, fun _ ↦ h'.2.2⟩

theorem atRow_of_cone (hs : P.style = .cross) (h : y ∈ cone n p) : AtRow n p y :=
  h.imp_right fun k ↦ ⟨hs, k.1, k.2 hs⟩

theorem row_test {U : Set (Core P)} (hu : IsOpen U) (hx : node n p ∈ U) :
    ∃ F : Finset P.B, (F : Set P.B) ⊆ p.dom ∧
      ∀ y : Core P, AtRow n p y → y.piece.Match p F → y ∈ U := by
  classical
  obtain ⟨F, hf, hh⟩ := (rules hu).hor n p hx
  by_cases hs : P.style = .cross
  · obtain ⟨G, hg, hv⟩ := (rules hu).cross hs _ _ hx
    refine ⟨F ∪ G, by rw [Finset.coe_union]; exact union_subset hf hg, ?_⟩
    rintro _ (⟨q, hq, rfl⟩ | ⟨_, hy, hc⟩) hm
    · exact hh q hq (hm.down Finset.subset_union_left).left
    exact hv _ hy (hm.down Finset.subset_union_right) hc
  refine ⟨F, hf, ?_⟩
  rintro _ (⟨q, hq, rfl⟩ | ⟨h, _⟩) hm
  · exact hh q hq hm.left
  exact (hs h).elim

theorem AtRow.keep {t : P.T} (h : AtRow n (full t) y) (hne : y ≠ node n (full t)) :
    ∃ Q : Set P.B, Q.Countable ∧ ∀ D : P.d.family, Q ⊆ D.val → AtRow n (cut t D) y := by
  rcases h with ⟨q, hq, rfl⟩ | ⟨hs, ha, b, hb, _, hn⟩
  · have hd := q.valid.resolve_right fun h ↦ hne (congrArg _ (eq_full h hq))
    refine ⟨q.dom, P.d.small _ hd, fun D hD ↦ .inl ⟨q, ⟨hD, ?_⟩, rfl⟩⟩
    exact fun _ hb ↦ (val_eq hq hb).trans (cut_val t D (hD hb)).symm
  refine ⟨{b}, countable_singleton _, fun D hD ↦ .inr ⟨hs, ha, b, hb,
    hD (mem_singleton _), ?_⟩⟩
  exact fun he ↦ hn (he.trans (cut_val t D (hD (mem_singleton _))))

theorem tendsto_row {I : Type*} {l : Filter I} {u : I → Core P}
    (hr : ∀ᶠ i in l, AtRow n p (u i))
    (hm : ∀ F : Finset P.B, (F : Set P.B) ⊆ p.dom →
      ∀ᶠ i in l, (u i).piece.Match p F) : Tendsto u l (𝓝 (node n p)) := by
  refine tendsto_nhds.mpr fun U hu hx ↦ ?_
  obtain ⟨F, hf, h⟩ := row_test hu hx
  exact (hr.and (hm F hf)).mono fun _ h' ↦ h _ h'.1 h'.2

end Core

end

end TopologyByExample.CubeBeta.Layers
