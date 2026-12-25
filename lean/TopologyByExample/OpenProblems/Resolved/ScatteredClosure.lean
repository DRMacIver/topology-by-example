/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Closures in compact scattered spaces

Let `θ` be the least cardinal with `2 ^ θ > 𝔠`. The tree of all functions from initial segments of
`θ` to two points, together with its `2 ^ θ` branches, has a locally compact scattered topology
whose basic sets are the intervals of the tree. The nodes of the tree form a dense set of size `𝔠`.
So in the one-point compactification a set `A` of size `𝔠` has a closure of size larger than
`𝔠 = |A| ^ ℵ₀`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ScatteredClosure

variable {K : Type} [LinearOrder K]

/-- The functions from an initial segment `[0, a)` of `K` to two points, extended by `false`. -/
@[expose] def Node (K : Type) [LinearOrder K] : Type :=
  {t : WithTop K × (K → Bool) // ∀ x, t.2 x = true → (x : WithTop K) < t.1}

/-- The length of a node. -/
@[expose] def Node.len (t : Node K) : WithTop K := t.val.1

/-- The values of a node. -/
@[expose] def Node.fn (t : Node K) : K → Bool := t.val.2

theorem Node.ext {s t : Node K} (h : s.len = t.len) (h' : ∀ x : K, (x : WithTop K) < s.len →
    s.fn x = t.fn x) : s = t := by
  refine Subtype.ext (Prod.ext h (funext fun x => ?_))
  by_cases hx : (x : WithTop K) < s.len
  · exact h' x hx
  · have h1 : s.fn x = false := Bool.eq_false_iff.2 fun h2 => hx (s.property x h2)
    have h3 : t.fn x = false := Bool.eq_false_iff.2 fun h2 => hx (h ▸ t.property x h2)
    exact h1.trans h3.symm

/-- The restriction of a node. -/
@[expose] def Node.cut (t : Node K) (b : WithTop K) : Node K :=
  ⟨(min b t.len, fun x => decide ((x : WithTop K) < b) && t.fn x), fun x hx => by
    rw [Bool.and_eq_true, decide_eq_true_iff] at hx
    exact lt_min hx.1 (t.property x hx.2)⟩

theorem Node.len_cut (t : Node K) (b : WithTop K) : (t.cut b).len = min b t.len := rfl

theorem Node.fn_cut (t : Node K) {b : WithTop K} {x : K} (hx : (x : WithTop K) < b) :
    (t.cut b).fn x = t.fn x := by
  change (decide _ && _) = _
  rw [decide_eq_true hx, Bool.true_and]

theorem Node.cut_eq (t : Node K) {b : WithTop K} (h : t.len ≤ b) : t.cut b = t :=
  Node.ext (min_eq_right h) fun _ hx => t.fn_cut (hx.trans_le (min_le_left _ _))

theorem Node.cut_cut (t : Node K) (b c : WithTop K) : (t.cut b).cut c = t.cut (min c b) := by
  refine Node.ext (min_assoc c b _).symm fun x hx => ?_
  have h1 : (x : WithTop K) < c := hx.trans_le (min_le_left _ _)
  have h2 : (x : WithTop K) < b := hx.trans_le ((min_le_right _ _).trans (min_le_left _ _))
  rw [Node.fn_cut _ h1, Node.fn_cut _ h2, Node.fn_cut _ (lt_min h1 h2)]

/-- The restrictions of `t` to lengths in `(c, len t]`. -/
@[expose] def tail (t : Node K) (c : WithTop K) : Set (Node K) :=
  {s | ∃ b, c < b ∧ b ≤ t.len ∧ s = t.cut b}

theorem tail_anti (t : Node K) {c d : WithTop K} (h : c ≤ d) : tail t d ⊆ tail t c := by
  rintro _ ⟨b, hb, hbt, rfl⟩
  exact ⟨b, h.trans_lt hb, hbt, rfl⟩

theorem self_mem_tail {t : Node K} {c : WithTop K} (h : c < t.len) : t ∈ tail t c :=
  ⟨t.len, h, le_rfl, (t.cut_eq le_rfl).symm⟩

instance : TopologicalSpace (Node K) where
  IsOpen U := ∀ t ∈ U, (∃ c, c < t.len) → ∃ c < t.len, tail t c ⊆ U
  isOpen_univ t _ := fun ⟨c, hc⟩ => ⟨c, hc, subset_univ _⟩
  isOpen_inter U V hU hV t ht h := by
    obtain ⟨c, hc, h1⟩ := hU t ht.1 h
    obtain ⟨d, hd, h2⟩ := hV t ht.2 h
    exact ⟨max c d, max_lt hc hd, subset_inter ((tail_anti t (le_max_left _ _)).trans h1)
      ((tail_anti t (le_max_right _ _)).trans h2)⟩
  isOpen_sUnion 𝒰 h𝒰 t ht h := by
    obtain ⟨U, hU, htU⟩ := ht
    obtain ⟨c, hc, h1⟩ := h𝒰 U hU t htU h
    exact ⟨c, hc, h1.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set (Node K)} :
    IsOpen U ↔ ∀ t ∈ U, (∃ c, c < t.len) → ∃ c < t.len, tail t c ⊆ U := Iff.rfl

theorem isOpen_tail (t : Node K) (c : WithTop K) : IsOpen (tail t c) := by
  rintro _ ⟨b, hb, hbt, rfl⟩ -
  have hlen : (t.cut b).len = b := min_eq_left hbt
  refine ⟨c, by rwa [hlen], ?_⟩
  rintro _ ⟨d, hd, hdb, rfl⟩
  rw [hlen] at hdb
  exact ⟨d, hd, hdb.trans hbt, by rw [Node.cut_cut, min_eq_left hdb]⟩

/-- All restrictions of `t`. -/
@[expose] def below (t : Node K) : Set (Node K) := {s | ∃ b ≤ t.len, s = t.cut b}

theorem self_mem_below (t : Node K) : t ∈ below t := ⟨t.len, le_rfl, (t.cut_eq le_rfl).symm⟩

theorem isOpen_below (t : Node K) : IsOpen (below t) := by
  rintro _ ⟨b, hbt, rfl⟩ ⟨c, hc⟩
  refine ⟨c, hc, ?_⟩
  have hlen : (t.cut b).len = b := min_eq_left hbt
  rintro _ ⟨d, hd, hdb, rfl⟩
  rw [hlen] at hdb
  exact ⟨d, hdb.trans hbt, by rw [Node.cut_cut, min_eq_left hdb]⟩

theorem below_cut (t : Node K) {b : WithTop K} (h : b ≤ t.len) :
    below (t.cut b) = {s | ∃ c ≤ b, s = t.cut c} := by
  have hlen : (t.cut b).len = b := min_eq_left h
  ext s
  constructor
  · rintro ⟨c, hc, rfl⟩
    rw [hlen] at hc
    exact ⟨c, hc, by rw [Node.cut_cut, min_eq_left hc]⟩
  · rintro ⟨c, hc, rfl⟩
    exact ⟨c, by rwa [hlen], by rw [Node.cut_cut, min_eq_left hc]⟩

theorem isCompact_below [WellFoundedLT K] (t : Node K) : IsCompact (below t) := by
  suffices h : ∀ b ≤ t.len, IsCompact (below (t.cut b)) by
    simpa [t.cut_eq le_rfl] using h t.len le_rfl
  intro b
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    intro hb
    refine isCompact_of_finite_subcover fun {ι} U hU hcov => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (self_mem_below _))
    have hlen : (t.cut b).len = b := min_eq_left hb
    by_cases hc : ∃ c, c < b
    · obtain ⟨c, hcb, hsub⟩ := hU i _ hi (by rwa [hlen])
      rw [hlen] at hcb
      obtain ⟨F, hF⟩ := (ih c hcb (hcb.le.trans hb)).elim_finite_subcover U hU (by
        refine Subset.trans ?_ hcov
        rw [below_cut t (hcb.le.trans hb), below_cut t hb]
        rintro _ ⟨d, hd, rfl⟩
        exact ⟨d, hd.trans hcb.le, rfl⟩)
      classical
      refine ⟨insert i F, ?_⟩
      rw [below_cut t hb]
      rintro _ ⟨d, hd, rfl⟩
      rw [Finset.set_biUnion_insert]
      rcases le_or_gt d c with h | h
      · refine Or.inr (hF ?_)
        rw [below_cut t (hcb.le.trans hb)]
        exact ⟨d, h, rfl⟩
      · exact Or.inl (hsub ⟨d, h, by rwa [hlen], by rw [Node.cut_cut, min_eq_left hd]⟩)
    · refine ⟨{i}, ?_⟩
      rw [below_cut t hb]
      rintro _ ⟨d, hd, rfl⟩
      have : d = b := hd.antisymm (not_lt.1 fun h => hc ⟨d, h⟩)
      simpa [this] using hi

instance [WellFoundedLT K] : WeaklyLocallyCompactSpace (Node K) :=
  ⟨fun t => ⟨_, isCompact_below t, (isOpen_below t).mem_nhds (self_mem_below t)⟩⟩

/-- Two different nodes of which the first is not longer than the second have disjoint
neighbourhoods. -/
private theorem separate {s t : Node K} (hst : s ≠ t) (hle : s.len ≤ t.len) :
    ∃ U V : Set (Node K), IsOpen U ∧ IsOpen V ∧ s ∈ U ∧ t ∈ V ∧ Disjoint U V := by
  by_cases hcut : t.cut s.len = s
  · -- `t` extends `s`
    have hlt : s.len < t.len := hle.lt_of_ne fun h => hst (by rw [← hcut, h, t.cut_eq le_rfl])
    refine ⟨_, _, isOpen_below s, isOpen_tail t s.len, self_mem_below s, self_mem_tail hlt,
      disjoint_left.2 ?_⟩
    rintro _ ⟨b, hb, rfl⟩ ⟨c, hc, hct, h⟩
    have h1 := congrArg Node.len h
    rw [Node.len_cut, Node.len_cut, min_eq_left hb, min_eq_left hct] at h1
    exact (hb.trans_lt hc).ne h1
  · -- they differ at some `x`
    have hx : ∃ x : K, (x : WithTop K) < s.len ∧ s.fn x ≠ t.fn x := by
      by_contra hne
      push Not at hne
      refine hcut (Node.ext (min_eq_left hle) fun x hx => ?_)
      have hx' : (x : WithTop K) < s.len := hx.trans_le (min_le_left _ _)
      rw [Node.fn_cut _ hx', hne x hx']
    obtain ⟨x, hxs, hx⟩ := hx
    refine ⟨_, _, isOpen_tail s x, isOpen_tail t x, self_mem_tail hxs,
      self_mem_tail (hxs.trans_le hle), disjoint_left.2 ?_⟩
    rintro _ ⟨b, hb, -, rfl⟩ ⟨c, hc, -, h⟩
    have h1 := congrArg (fun r : Node K => r.fn x) h
    simp only [Node.fn_cut _ hb, Node.fn_cut _ hc] at h1
    exact hx h1

instance : T2Space (Node K) := by
  refine ⟨fun s t hst => ?_⟩
  rcases le_total s.len t.len with h | h
  · exact separate hst h
  · obtain ⟨U, V, hU, hV, ht, hs, hd⟩ := separate hst.symm h
    exact ⟨V, U, hV, hU, hs, ht, hd.symm⟩

instance [WellFoundedLT K] : ScatteredSpace (OnePoint (Node K)) := by
  refine ⟨fun S hS => ?_⟩
  by_contra hne
  have hacc : ∀ x ∈ S, ∀ U ∈ 𝓝 x, ∃ y ∈ U ∩ S, y ≠ x := fun x hx =>
    accPt_iff_nhds.1 (hS x hx)
  by_cases h : ∃ t : Node K, (t : OnePoint (Node K)) ∈ S
  · obtain ⟨t, ht, hmin⟩ := WellFounded.has_min (InvImage.wf (Node.len (K := K))
      (wellFounded_lt (α := WithTop K))) {t : Node K | (t : OnePoint (Node K)) ∈ S} h
    have hopen : IsOpen ((↑) '' below t : Set (OnePoint (Node K))) :=
      OnePoint.isOpen_image_coe.2 (isOpen_below t)
    obtain ⟨_, ⟨⟨_, ⟨b, hb, rfl⟩, rfl⟩, hyS⟩, hy⟩ :=
      hacc _ ht _ (hopen.mem_nhds (mem_image_of_mem _ (self_mem_below t)))
    refine hy (congrArg _ (t.cut_eq ?_))
    have h1 : ¬ (t.cut b).len < t.len := hmin _ hyS
    rw [Node.len_cut, min_eq_left hb] at h1
    exact not_lt.1 h1
  · obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.1 hne
    have hinf : ∀ y ∈ S, y = OnePoint.infty := fun y hy => by
      induction y using OnePoint.rec with
      | infty => rfl
      | coe y => exact absurd ⟨y, hy⟩ h
    obtain ⟨y, hy, hyx⟩ := hacc x hx _ univ_mem
    exact hyx ((hinf y hy.2).trans (hinf x hx).symm)

/-- The proper nodes are dense among all nodes. -/
theorem mem_closure_proper [NoMaxOrder K] [Nonempty K] (t : Node K) :
    t ∈ closure {s : Node K | s.len ≠ ⊤} := by
  by_cases ht : t.len = ⊤
  · refine mem_closure_iff.2 fun U hU htU => ?_
    obtain ⟨c, hc, hsub⟩ := hU t htU
      ⟨(Classical.arbitrary K : K), by rw [ht]; exact WithTop.coe_lt_top _⟩
    rw [ht] at hc
    obtain ⟨k, rfl⟩ := WithTop.ne_top_iff_exists.1 hc.ne
    obtain ⟨l, hl⟩ := exists_gt k
    refine ⟨t.cut l, hsub ⟨l, WithTop.coe_lt_coe.2 hl, by rw [ht]; exact le_top, rfl⟩, ?_⟩
    change (t.cut l).len ≠ ⊤
    rw [Node.len_cut, ht, min_eq_left le_top]
    exact WithTop.coe_ne_top
  · exact subset_closure ht

theorem mk_proper_le {κ : Cardinal.{0}} (hK : #K ≤ κ) (hκ : ℵ₀ ≤ κ)
    (h : ∀ k : K, 2 ^ #(Iio k) ≤ κ) : #{s : Node K | s.len ≠ ⊤} ≤ κ := by
  have hsub : {s : Node K | s.len ≠ ⊤} ⊆ ⋃ k : K, {s | s.len = k} := fun s hs => by
    obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.1 hs
    exact mem_iUnion.2 ⟨k, hk.symm⟩
  have hfib : ∀ k : K, #{s : Node K | s.len = k} ≤ κ := fun k => by
    refine le_trans ?_ (h k)
    rw [← mk_bool, power_def]
    refine mk_le_of_injective (f := fun s x => s.val.fn x.val) fun s t hst => ?_
    refine Subtype.ext (Node.ext (s.property.trans t.property.symm) fun x hx => ?_)
    have hx' : x < k := WithTop.coe_lt_coe.1 (hx.trans_eq s.property)
    exact congrFun hst ⟨x, hx'⟩
  refine (mk_le_mk_of_subset hsub).trans (mk_iUnion_le _ |>.trans ?_)
  exact (mul_le_mul' hK (ciSup_le' hfib)).trans (mul_eq_self hκ).le

theorem le_mk : 2 ^ #K ≤ #(Node K) := by
  rw [← mk_bool, power_def]
  refine mk_le_of_injective
    (f := fun f => (⟨(⊤, f), fun x _ => WithTop.coe_lt_top x⟩ : Node K)) fun f g h => ?_
  exact congrArg Node.fn h

/-- The closure of a set in a compact scattered space can be larger than the set of its
sequences. -/
theorem op2545 :
    ¬ PearlTopologyProceedings2.ArhangelskiiS13P6CompactScatteredClosureCardLePowOmega := by
  intro hyp
  obtain ⟨θ, hθ, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Cardinal.{0}))
    {κ | 𝔠 < 2 ^ κ} ⟨𝔠, cantor _⟩
  have hmin' : ∀ κ < θ, 2 ^ κ ≤ 𝔠 := fun κ hκ => not_lt.1 fun h => hmin κ h hκ
  have hθ0 : ℵ₀ ≤ θ := by
    by_contra h
    obtain ⟨n, rfl⟩ := lt_aleph0.1 (not_le.1 h)
    have h1 : (2 : Cardinal.{0}) ^ (n : Cardinal.{0}) < 𝔠 :=
      (power_lt_aleph0 natCast_lt_aleph0 natCast_lt_aleph0).trans aleph0_lt_continuum
    exact lt_asymm h1 hθ
  have hθc : θ ≤ 𝔠 := not_lt.1 fun h => (cantor 𝔠).not_ge (hmin' _ h)
  let K := θ.ord.ToType
  have hK : #K = θ := mk_ord_toType θ
  have : NoMaxOrder K := Cardinal.noMaxOrder hθ0
  have : Nonempty K := mk_ne_zero_iff.1 (by rw [hK]; exact (aleph0_pos.trans_le hθ0).ne')
  let A : Set (OnePoint (Node K)) := (↑) '' {s : Node K | s.len ≠ ⊤}
  have hA : #A ≤ 𝔠 := mk_image_le.trans
    (mk_proper_le (hK.le.trans hθc) aleph0_le_continuum fun k =>
      hmin' _ ((mk_Iio_lt k (by rw [hK, Ordinal.type_toType])).trans_eq hK))
  have hcl : 2 ^ #K ≤ #(closure A) := by
    refine le_mk.trans (mk_le_of_injective (f := fun t : Node K =>
      (⟨(t : OnePoint (Node K)), ?_⟩ : closure A)) fun s t h => ?_)
    · exact map_mem_closure OnePoint.continuous_coe (mem_closure_proper t)
        fun s hs => mem_image_of_mem _ hs
    · exact OnePoint.coe_injective (Subtype.mk.inj h)
  have h := hyp (OnePoint (Node K)) inferInstance inferInstance inferInstance A
  have h1 : #A ^ (ℵ₀ : Cardinal.{0}) ≤ 𝔠 :=
    (power_le_power_right hA).trans continuum_power_aleph0.le
  rw [hK] at hcl
  exact hθ.not_ge (hcl.trans (h.trans h1))

end TopologyByExample.OpenProblems.Resolved.ScatteredClosure
