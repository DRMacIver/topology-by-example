/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ContractibleCurveFixedPoints
import TopologyByExample.Theorems.PathToArc

/-!
# Hulls of two points in a dendroid

In a dendroid the intersection of all subcontinua containing two points `a` and `b` is the arc from
`a` to `b`. The relation "`x` belongs to the hull of `a` and `b`" has the properties of the
betweenness relation of a tree. Every chain for the order given by the arcs from a fixed point has
an upper bound, since an arcwise connected nondegenerate continuum is decomposable. So every point
lies on an arc from the fixed point to an end point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. It was moved into the library and extended by Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter unitInterval

namespace TopologyByExample.Dendroids

/-- A nondegenerate compact connected Hausdorff space. -/
@[expose] public def Continuum (X : Type*) [TopologicalSpace X] : Prop :=
  Nontrivial X ∧ CompactSpace X ∧ ConnectedSpace X ∧ T2Space X

/-- A continuum in which any two subcontinua have preconnected intersection. -/
@[expose] public def HereditarilyUnicoherent (X : Type*) [TopologicalSpace X] : Prop :=
  Continuum X ∧ ∀ A B : Set X, IsCompact A ∧ IsConnected A → IsCompact B ∧ IsConnected B →
    IsPreconnected (A ∩ B)

/-- A hereditarily unicoherent, arcwise connected, metrizable continuum. -/
@[expose] public def Dendroid (X : Type*) [TopologicalSpace X] : Prop :=
  (Continuum X ∧ MetrizableSpace X) ∧ ArcConnectedSpace X ∧ HereditarilyUnicoherent X

/-- Every contractible nondegenerate compact metric space of dimension at most one
is a dendroid. -/
public theorem of_contractible {X : Type} [MetricSpace X] [CompactSpace X] [Nontrivial X]
    [ContractibleSpace X] [DimAtMostOneSpace X] : Dendroid X := by
  have hc : Continuum X := ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  exact ⟨⟨hc, inferInstance⟩, arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
    injectivelyPathConnectedSpace_of_t2_pathPreconnected,
    hc, fun _ _ h k ↦ ContractibleCurveFixedPoints.overlap h.1 h.2 k.1 k.2⟩

variable {Y : Type} [TopologicalSpace Y]

/-- The intersection of all subcontinua that contain two points. -/
@[expose] public def hull (a b : Y) : Set Y :=
  {x | ∀ C : Set Y, IsClosed C → IsPreconnected C → a ∈ C → b ∈ C → x ∈ C}

/-- A point that is not strictly between two points. -/
@[expose] public def IsEnd (e : Y) : Prop := ∀ a b, e ∈ hull a b → e = a ∨ e = b

public theorem left_mem (a b : Y) : a ∈ hull a b := fun _ _ _ h _ ↦ h

public theorem right_mem (a b : Y) : b ∈ hull a b := fun _ _ _ _ h ↦ h

public theorem hull_comm (a b : Y) : hull a b = hull b a := by
  ext x
  exact ⟨fun h C h1 h2 h3 h4 ↦ h C h1 h2 h4 h3, fun h C h1 h2 h3 h4 ↦ h C h1 h2 h4 h3⟩

public theorem isClosed_hull (a b : Y) : IsClosed (hull a b) := by
  have : hull a b = ⋂ (C : Set Y) (_ : IsClosed C) (_ : IsPreconnected C) (_ : a ∈ C)
      (_ : b ∈ C), C := by ext; simp [hull]
  rw [this]
  exact isClosed_iInter fun C ↦ isClosed_iInter fun h ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ h

public theorem hull_subset {a b : Y} {C : Set Y} (hC : IsClosed C) (hCc : IsPreconnected C)
    (ha : a ∈ C) (hb : b ∈ C) : hull a b ⊆ C := fun _ h ↦ h C hC hCc ha hb

public theorem hull_self [T1Space Y] (a : Y) : hull a a = {a} :=
  subset_antisymm (hull_subset isClosed_singleton isPreconnected_singleton rfl rfl)
    (singleton_subset_iff.2 (left_mem a a))

variable (hY : Dendroid Y)

include hY

/-- The hull of the ends of an arc is the arc. -/
public theorem hull_eq_range {γ : I → Y} (hγ : Continuous γ) (hi : Function.Injective γ) :
    hull (γ 0) (γ 1) = range γ := by
  obtain ⟨⟨⟨-, _, -, _⟩, -⟩, -, -, hu⟩ := hY
  refine subset_antisymm (hull_subset (isCompact_range hγ).isClosed (isPreconnected_range hγ)
    ⟨0, rfl⟩ ⟨1, rfl⟩) ?_
  rintro _ ⟨t, rfl⟩ C hC hCc h0 h1
  have h2 := hu (range γ) C ⟨isCompact_range hγ, isConnected_range hγ⟩
    ⟨hC.isCompact, ⟨_, h0⟩, hCc⟩
  have h3 := h2.preimage_of_isClosedMap hi hγ.isClosedMap inter_subset_left
  exact (h3.ordConnected.out (x := 0) ⟨⟨0, rfl⟩, h0⟩ (y := 1) ⟨⟨1, rfl⟩, h1⟩
    ⟨t.property.1, t.property.2⟩).2

/-- Two different points are the ends of an arc. -/
public theorem exists_arc {a b : Y} (hab : a ≠ b) :
    ∃ γ : I → Y, Continuous γ ∧ Function.Injective γ ∧ γ 0 = a ∧ γ 1 = b := by
  have := hY.2.1
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_arc a b hab
  exact ⟨p, p.continuous, hp.injective, p.source, p.target⟩

public theorem isPreconnected_hull (a b : Y) : IsPreconnected (hull a b) := by
  have : T2Space Y := hY.1.1.2.2.2
  by_cases hab : a = b
  · rw [hab, hull_self]
    exact isPreconnected_singleton
  · obtain ⟨γ, h1, h2, rfl, rfl⟩ := exists_arc hY hab
    rw [hull_eq_range hY h1 h2]
    exact isPreconnected_range h1

/-- Hulls are convex. -/
public theorem hull_sub {a b x y : Y} (hx : x ∈ hull a b) (hy : y ∈ hull a b) :
    hull x y ⊆ hull a b := hull_subset (isClosed_hull a b) (isPreconnected_hull hY a b) hx hy

public theorem triangle {a b c x : Y} (hx : x ∈ hull a c) : x ∈ hull a b ∨ x ∈ hull b c :=
  hx (hull a b ∪ hull b c) ((isClosed_hull a b).union (isClosed_hull b c))
    ((isPreconnected_hull hY a b).union b (right_mem a b) (left_mem b c)
      (isPreconnected_hull hY b c)) (Or.inl (left_mem a b)) (Or.inr (right_mem b c))

public theorem eq_of_mem {a b w v : Y} (hw : w ∈ hull a b) (h1 : v ∈ hull a w)
    (h2 : v ∈ hull w b) : v = w := by
  have : T2Space Y := hY.1.1.2.2.2
  by_cases hab : a = b
  · have h3 := hull_sub hY hw (right_mem a b) h2
    rw [hab, hull_self] at h3 hw
    exact h3.trans hw.symm
  · obtain ⟨γ, hγ, hi, rfl, rfl⟩ := exists_arc hY hab
    rw [hull_eq_range hY hγ hi] at hw
    obtain ⟨s, rfl⟩ := hw
    obtain ⟨t, ht, rfl⟩ := hull_subset (isClosed_Iic.isCompact.image hγ).isClosed
      ((isPreconnected_Iic (a := s)).image γ hγ.continuousOn)
      ⟨0, s.property.1, rfl⟩ ⟨s, le_rfl, rfl⟩ h1
    obtain ⟨t', ht', h⟩ := hull_subset (isClosed_Ici.isCompact.image hγ).isClosed
      ((isPreconnected_Ici (a := s)).image γ hγ.continuousOn)
      ⟨s, le_rfl, rfl⟩ ⟨1, s.property.2, rfl⟩ h2
    have h3 : s ≤ t := hi h ▸ ht'
    exact congrArg γ (le_antisymm ht h3)

public theorem exists_median (a b c : Y) :
    ∃ m, m ∈ hull a b ∧ m ∈ hull b c ∧ m ∈ hull a c := by
  obtain ⟨m, h1, h2, h3⟩ := isPreconnected_closed_iff.1 (isPreconnected_hull hY a b)
    (hull a c) (hull b c) (isClosed_hull a c) (isClosed_hull b c)
    (fun x hx ↦ by rw [hull_comm b c]; exact triangle hY hx)
    ⟨a, left_mem a b, left_mem a c⟩ ⟨b, right_mem a b, left_mem b c⟩
  exact ⟨m, h1, h3, h2⟩

/-! ### The order given by the arcs from a point -/

public theorem antisymm {p x y : Y} (h : x ∈ hull p y) (h' : y ∈ hull p x) : x = y :=
  (eq_of_mem hY h h' (right_mem x y)).symm

public theorem trans {p x y z : Y} (h : x ∈ hull p y) (h' : y ∈ hull p z) : x ∈ hull p z :=
  hull_sub hY (left_mem p z) h' h

/-- The points on an arc are comparable. -/
public theorem total {p x y z : Y} (h : x ∈ hull p z) (h' : y ∈ hull p z) :
    x ∈ hull p y ∨ y ∈ hull p x ∧ x ∈ hull y z := by
  rcases triangle hY (b := y) h with h1 | h1
  · exact Or.inl h1
  · rcases triangle hY (b := x) h' with h2 | h2
    · exact Or.inr ⟨h2, h1⟩
    · left
      have : x = y := (eq_of_mem hY h1 (left_mem y x) h2).symm
      rw [this]
      exact right_mem p y

/-- If `x < y ≤ z` then `x` does not lie between `y` and `z`. -/
public theorem notMem_of_lt {p x y z : Y} (h : x ∈ hull p y) (hne : x ≠ y) (h' : y ∈ hull p z) :
    x ∉ hull y z := fun h1 ↦ hne (eq_of_mem hY h' h h1)

/-- If `x ≤ y ≤ z` then `y` lies between `x` and `z`. -/
public theorem mem_of_le {p x y z : Y} (h : x ∈ hull p y) (h' : y ∈ hull p z) : y ∈ hull x z := by
  rcases triangle hY (b := x) h' with h1 | h1
  · rw [antisymm hY h h1]
    exact left_mem y z
  · exact h1

/-! ### Upper bounds of chains -/

/-- The closure of the part of a chain of arcs after a point. -/
private def tail (V : Set Y) (p v : Y) : Set Y := closure (⋃ w ∈ {w ∈ V | v ∈ hull p w}, hull v w)

omit hY in
private theorem hull_subset_tail {V : Set Y} {p v w : Y} (hw : w ∈ V) (h : v ∈ hull p w) :
    hull v w ⊆ tail V p v :=
  (subset_biUnion_of_mem (u := fun w ↦ hull v w) (show w ∈ {w ∈ V | v ∈ hull p w} from
    ⟨hw, h⟩)).trans subset_closure

private theorem isPreconnected_tail (V : Set Y) (p v : Y) : IsPreconnected (tail V p v) := by
  refine IsPreconnected.closure ?_
  rw [biUnion_eq_iUnion]
  exact isPreconnected_iUnion ⟨v, mem_iInter.2 fun _ ↦ left_mem v _⟩
    fun w ↦ isPreconnected_hull hY v w

omit hY in
private theorem tail_subset {V : Set Y} {p v : Y} {C : Set Y} (hC : IsClosed C)
    (hCc : IsPreconnected C) (hv : v ∈ C) (h : ∀ w ∈ V, v ∈ hull p w → w ∈ C) :
    tail V p v ⊆ C :=
  closure_minimal (iUnion₂_subset fun w hw ↦ hull_subset hC hCc hv (h w hw.1 hw.2)) hC

/-- A chain for the order given by the arcs from a point has an upper bound. -/
public theorem exists_upper {V : Set Y} (hV : V.Nonempty) {p : Y}
    (hc : ∀ v ∈ V, ∀ w ∈ V, v ∈ hull p w ∨ w ∈ hull p v) : ∃ b, ∀ v ∈ V, v ∈ hull p b := by
  obtain ⟨⟨⟨-, _, -, _⟩, _⟩, -, -⟩ := id hY
  have hmem {v : Y} (hv : v ∈ V) : v ∈ tail V p v :=
    hull_subset_tail hv (right_mem p v) (left_mem v v)
  have hanti {v w : Y} (h : v ∈ hull p w) : tail V p w ⊆ tail V p v := by
    refine closure_mono (iUnion₂_subset fun x hx ↦ ?_)
    have h1 := trans hY h hx.2
    exact (hull_sub hY (mem_of_le hY h hx.2) (right_mem v x)).trans
      (subset_biUnion_of_mem (u := fun w ↦ hull v w) (show x ∈ {w ∈ V | v ∈ hull p w} from
        ⟨hx.1, h1⟩))
  have : Nonempty V := hV.to_subtype
  obtain ⟨b, hb⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun v : V ↦ tail V p v) (fun v w ↦ by
      rcases hc v v.property w w.property with h | h
      · exact ⟨w, hanti h, subset_rfl⟩
      · exact ⟨v, subset_rfl, hanti h⟩)
    (fun v ↦ ⟨v, hmem v.property⟩) (fun v ↦ isClosed_closure.isCompact) fun v ↦ isClosed_closure
  have hb (v) (hv : v ∈ V) : b ∈ tail V p v := mem_iInter.1 hb ⟨v, hv⟩
  refine ⟨b, fun v₀ hv₀ ↦ by_contra fun hb₀ ↦ ?_⟩
  have key {v w : Y} (hv : v ∈ V) (hw : w ∈ V) (h : v₀ ∈ hull p v) : v ∈ tail V p w := by
    rcases hc w hw v hv with h1 | h1
    · exact hull_subset_tail hv h1 (right_mem w v)
    · rcases triangle hY (b := b) h1 with h2 | h2
      · exact (hb₀ (trans hY h h2)).elim
      · exact hull_subset isClosed_closure (isPreconnected_tail hY V p w) (hb w hw) (hmem hw) h2
  have hK {w : Y} (hw : w ∈ V) : tail V p v₀ ⊆ tail V p w :=
    tail_subset isClosed_closure (isPreconnected_tail hY V p w) (key hv₀ hw (right_mem p v₀))
      fun v hv h ↦ key hv hw h
  let _ : MetricSpace Y := TopologicalSpace.metrizableSpaceMetric Y
  let K := tail V p v₀
  have hKc : IsPreconnected K := isPreconnected_tail hY V p v₀
  have hKn : K.Nontrivial := ⟨v₀, hmem hv₀, b, hb v₀ hv₀, fun h ↦ hb₀ (h ▸ right_mem p v₀)⟩
  have : CompactSpace K := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  have : ConnectedSpace K := isConnected_iff_connectedSpace.1 ⟨⟨v₀, hmem hv₀⟩, hKc⟩
  have : Nontrivial K := hKn.coe_sort
  refine not_indecomposableSpace_of_joined (X := K) (fun x y ↦ ?_) fun A B hA hAc hB hBc hAB ↦ ?_
  · by_cases hxy : x = y
    · rw [hxy]; exact Joined.refl y
    · obtain ⟨γ, h1, h2, h3, h4⟩ := exists_arc hY fun h ↦ hxy (Subtype.ext h)
      have h5 : range γ ⊆ K := by
        rw [← hull_eq_range hY h1 h2, h3, h4]
        exact hull_subset isClosed_closure hKc x.property y.property
      exact ⟨⟨⟨fun t ↦ ⟨γ t, h5 ⟨t, rfl⟩⟩, h1.subtype_mk _⟩, Subtype.ext h3, Subtype.ext h4⟩⟩
  · have main {A B : Set K} (hA : IsCompact A) (hAc : IsPreconnected A) (hB : IsCompact B)
        (hBc : IsPreconnected B) (hAB : A ∪ B = univ) (hv : v₀ ∈ Subtype.val '' A) :
        A = univ ∨ B = univ := by
      by_cases h : ∀ w ∈ V, v₀ ∈ hull p w → w ∈ Subtype.val '' A
      · left
        have h1 := tail_subset (hA.image continuous_subtypeVal).isClosed
          (hAc.image _ continuous_subtypeVal.continuousOn) hv h
        refine eq_univ_of_forall fun x ↦ ?_
        obtain ⟨y, hy, hxy⟩ := h1 x.property
        rwa [← Subtype.ext hxy]
      · right
        push Not at h
        obtain ⟨v₁, hv₁, h01, h1⟩ := h
        have h2 (w) (hw : w ∈ V) (h1w : v₁ ∈ hull p w) : w ∈ Subtype.val '' B := by
          have h3 : w ∈ K := key hw hv₀ (trans hY h01 h1w)
          rcases hAB.symm.subset (mem_univ (⟨w, h3⟩ : K)) with h4 | h4
          · exact (h1 (hull_subset (hA.image continuous_subtypeVal).isClosed
              (hAc.image _ continuous_subtypeVal.continuousOn) hv ⟨_, h4, rfl⟩
              (mem_of_le hY h01 h1w))).elim
          · exact ⟨_, h4, rfl⟩
        have h3 := tail_subset (hB.image continuous_subtypeVal).isClosed
          (hBc.image _ continuous_subtypeVal.continuousOn) (h2 v₁ hv₁ (right_mem p v₁)) h2
        refine eq_univ_of_forall fun x ↦ ?_
        obtain ⟨y, hy, hxy⟩ := h3 (hK hv₁ x.property)
        rwa [← Subtype.ext hxy]
    rcases hAB.symm.subset (mem_univ (⟨v₀, hmem hv₀⟩ : K)) with h | h
    · exact main hA hAc hB hBc hAB ⟨_, h, rfl⟩
    · exact (main hB hBc hA hAc (by rwa [union_comm]) ⟨_, h, rfl⟩).symm

/-- Every point lies on an arc from a given point to an end point. -/
public theorem exists_isEnd (p b : Y) : ∃ e, IsEnd e ∧ b ∈ hull p e := by
  obtain ⟨m, hm⟩ := exists_maximal_of_chains_bounded (α := {y : Y // b ∈ hull p y})
    (r := fun x y ↦ x.val ∈ hull p y.val) (fun c hc ↦ by
      rcases c.eq_empty_or_nonempty with rfl | hne
      · exact ⟨⟨b, right_mem p b⟩, fun a ha ↦ (ha : False).elim⟩
      · obtain ⟨u, hu⟩ := exists_upper hY (hne.image Subtype.val) (p := p) (by
          rintro _ ⟨v, hv, rfl⟩ _ ⟨w, hw, rfl⟩
          by_cases h : v = w
          · rw [h]; exact Or.inl (right_mem p _)
          · exact hc hv hw h)
        obtain ⟨v, hv⟩ := hne
        exact ⟨⟨u, trans hY v.property (hu _ ⟨v, hv, rfl⟩)⟩, fun a ha ↦ hu _ ⟨a, ha, rfl⟩⟩)
    fun h h' ↦ trans hY h h'
  have hmax {a : Y} (h : m.val ∈ hull p a) : m.val = a :=
    antisymm hY h (hm ⟨a, trans hY m.property h⟩ h)
  refine ⟨m, fun a c h ↦ ?_, m.property⟩
  rcases triangle hY (b := p) h with h1 | h1
  · exact Or.inl (hmax (by rwa [hull_comm]))
  · exact Or.inr (hmax h1)

end TopologyByExample.Dendroids
