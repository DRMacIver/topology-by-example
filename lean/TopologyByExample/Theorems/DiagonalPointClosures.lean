/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.SparseTwin059

/-!
# Diagonal neighbourhoods and compactness of point closures

In a strongly collectionwise normal space a point closure meeting every member
of a decreasing sequence of closed sets with empty intersection imposes a
restriction on all the points sharing a specialisation with its generator.
They form a closed set whose complement cannot approach it along a countable
family of closed sets. This yields countable paracompactness in several
classes of connected Lindelöf spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.DiagonalPointClosures

variable {X : Type*} [TopologicalSpace X]

private def linked (x : X) : Set X :=
  {y | (closure {x} ∩ closure {y}).Nonempty}

private theorem mem_linked (x : X) : x ∈ linked x :=
  ⟨x, subset_closure (mem_singleton x), subset_closure (mem_singleton x)⟩

private theorem outside [NormalSpace X] {x y : X} (hy : y ∉ linked x) :
    ∃ V : Set X, IsOpen V ∧ y ∈ V ∧ Disjoint (closure {x}) (closure V) := by
  obtain ⟨V, ho, hv, hc⟩ := normal_exists_closure_subset
    (isClosed_closure (s := ({y} : Set X))) (isClosed_closure (s := ({x} : Set X))).isOpen_compl
    (fun z hzy hzx ↦ hy ⟨z, hzx, hzy⟩)
  exact ⟨V, ho, hv (subset_closure (mem_singleton _)), disjoint_left.mpr fun _ hx hv ↦ hc hv hx⟩

private theorem closed_linked [NormalSpace X] (x : X) : IsClosed (linked x) := by
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  by_contra h
  obtain ⟨V, ho, hv, hd⟩ := outside h
  obtain ⟨z, hz, w, hw, hwz⟩ := mem_closure_iff.mp hy V ho hv
  exact disjoint_left.mp hd hw (closure_mono (singleton_subset_iff.mpr hz) hwz)

private theorem ultra_of_linked [NormalSpace X] {x : X} (h : linked x = univ) :
    UltraconnectedSpace X := by
  have hx {a : X} {U : Set X} (ho : IsOpen U) (hs : closure {a} ⊆ U) : x ∈ U := by
    obtain ⟨z, hz, ha⟩ : a ∈ linked x := h.symm ▸ mem_univ _
    exact (specializes_iff_mem_closure.mpr hz).mem_open ho (hs ha)
  constructor
  intro a b
  by_contra hd
  obtain ⟨U, V, hu, hv, ha, hb, hd'⟩ := normal_separation
    isClosed_closure isClosed_closure (disjoint_left.mpr fun z ha hb ↦ hd ⟨z, ha, hb⟩)
  exact disjoint_left.mp hd' (hx hu ha) (hx hv hb)

private theorem linked_pair {x y : X} (hy : y ∈ linked x) {T : X → X → Prop}
    (ht : DiagonalNeighbourhood T) : T x y := by
  obtain ⟨p, hpx, hpy⟩ := hy
  obtain ⟨U, ho, hp, hu⟩ := ht p
  exact hu _ ((specializes_iff_mem_closure.mpr hpx).mem_open ho hp)
    _ ((specializes_iff_mem_closure.mpr hpy).mem_open ho hp)

private theorem avoid_sequence [StronglyCollectionwiseNormalSpace X]
    {F : ℕ → Set X} (hc : ∀ n, IsClosed (F n)) (hm : Antitone F) (he : ⋂ n, F n = ∅)
    {x : X} (hit : ∀ n, (closure {x} ∩ F n).Nonempty)
    {H : ℕ → Set X} (hH : ∀ n, IsClosed (H n)) (hd : ∀ n, Disjoint (closure {x}) (H n)) :
    ∀ y ∈ linked x, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ ∀ n, Disjoint U (H n) := by
  let V (n : ℕ) := (F n)ᶜ ∩ ⋂ j ∈ Iic n, (H j)ᶜ
  let R (a b : X) := (a ∉ closure {x} ∧ b ∉ closure {x}) ∨ ∃ n, a ∈ V n ∧ b ∈ V n
  have hr : DiagonalNeighbourhood R := by
    intro a
    by_cases ha : a ∈ closure {x}
    · have : ∃ n, a ∉ F n := by
        by_contra! h
        exact eq_empty_iff_forall_notMem.mp he a (mem_iInter.mpr h)
      obtain ⟨n, hn⟩ := this
      refine ⟨V n, (hc n).isOpen_compl.inter ((finite_Iic _).isOpen_biInter
        fun j _ ↦ (hH j).isOpen_compl), ⟨hn, ?_⟩, fun _ hu _ hv ↦ Or.inr ⟨n, hu, hv⟩⟩
      exact mem_iInter₂.mpr fun j _ ↦ disjoint_left.mp (hd j) ha
    · exact ⟨_, isClosed_closure.isOpen_compl, ha, fun _ hu _ hv ↦ Or.inl ⟨hu, hv⟩⟩
  obtain ⟨S, hs, hs2⟩ := StronglyCollectionwiseNormalSpace.root R hr
  obtain ⟨T, ht, ht2⟩ := StronglyCollectionwiseNormalSpace.root S hs
  intro y hy
  obtain ⟨U, ho, huy, hu⟩ := hs y
  refine ⟨U, ho, huy, fun n ↦ disjoint_left.mpr fun z hz hzn ↦ ?_⟩
  obtain ⟨p, hp, hpn⟩ := hit n
  have hpx : x ∈ linked p := ⟨p, subset_closure (mem_singleton p), hp⟩
  have hpy : S p y := ht2 p x y (linked_pair hpx ht) (linked_pair hy ht)
  obtain (h | ⟨m, hpm, hzm⟩) := hs2 p y z hpy (hu _ huy _ hz)
  · exact h.1 hp
  have hle : n ≤ m := le_of_not_ge fun h ↦ hpm.1 (hm h hpn)
  exact mem_iInter₂.mp hzm.2 n hle hzn

private def Avoids (x : X) : Prop :=
  ∀ A : Set (Set X), A.Countable → (∀ s ∈ A, IsClosed s ∧ Disjoint (closure {x}) s) →
    ∀ y ∈ linked x, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ ∀ s ∈ A, Disjoint U s

private theorem avoids_of_hit [StronglyCollectionwiseNormalSpace X]
    {F : ℕ → Set X} (hc : ∀ n, IsClosed (F n)) (hm : Antitone F) (he : ⋂ n, F n = ∅)
    {x : X} (hit : ∀ n, (closure {x} ∩ F n).Nonempty) : Avoids x := by
  intro A hA ha y hy
  rcases A.eq_empty_or_nonempty with rfl | hn
  · exact ⟨univ, isOpen_univ, mem_univ y, fun _ h ↦ h.elim⟩
  obtain ⟨H, rfl⟩ := hA.exists_eq_range hn
  obtain ⟨U, hu, h, hd⟩ := avoid_sequence hc hm he hit
    (fun n ↦ (ha _ (mem_range_self n)).1) (fun n ↦ (ha _ (mem_range_self n)).2) y hy
  exact ⟨U, hu, h, forall_mem_range.mpr hd⟩

private theorem avoid_points {x : X} (hx : Avoids x) {A : Set X}
    (ha : A.Countable) (hd : A ⊆ (linked x)ᶜ) : closure A ⊆ (linked x)ᶜ := by
  let f (z : X) := closure ({z} : Set X)
  have h (s : Set X) (hs : s ∈ f '' A) : IsClosed s ∧ Disjoint (closure {x}) s := by
    obtain ⟨z, hz, rfl⟩ := hs
    exact ⟨isClosed_closure, disjoint_left.mpr fun _ hw hz' ↦ hd hz ⟨_, hw, hz'⟩⟩
  intro y hy hyl
  obtain ⟨U, ho, hu, hU⟩ := hx _ (ha.image f) h y hyl
  obtain ⟨z, hz, hza⟩ := mem_closure_iff.mp hy U ho hu
  exact disjoint_left.mp (hU _ (mem_image_of_mem f hza)) hz (subset_closure (mem_singleton z))

private theorem open_of_tight [CountablyTightSpace X] {x : X} (hx : Avoids x) :
    IsOpen (linked x) := by
  refine isClosed_compl_iff.mp (isClosed_of_closure_subset fun y hy ↦ ?_)
  obtain ⟨A, ha, hc, hy'⟩ := CountablyTightSpace.out _ _ hy
  exact avoid_points hx hc ha hy'

private theorem open_preimage {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y]
    {x : X} (hx : Avoids x) {f : Y → X} (hf : Continuous f) : IsOpen (f ⁻¹' linked x) := by
  refine isClosed_compl_iff.mp (isClosed_of_closure_subset fun y hy ↦ ?_)
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hy
  have hd : range (f ∘ u) ⊆ (linked x)ᶜ := range_subset_iff.mpr hu
  exact avoid_points hx (countable_range _) hd
    (mem_closure_of_tendsto (hf.continuousAt.tendsto.comp ht)
      (Eventually.of_forall fun n ↦ mem_range_self n))

private theorem open_of_ccc [NormalSpace X] {x : X} (hx : Avoids x)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : IsOpen (linked x) := by
  let G : Set (Set X) := {V | IsOpen V ∧ V.Nonempty ∧ Disjoint (closure {x}) (closure V)}
  obtain ⟨D, hD⟩ := zorn_subset {D : Set (Set X) | D ⊆ G ∧ D.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1,
      (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun _ h ↦ (hc h).2⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
  have hcount := hccc D (fun _ h ↦ ⟨(hD.prop.1 h).1, (hD.prop.1 h).2.1⟩) hD.prop.2
  have h (s : Set X) (hs : s ∈ closure '' D) : IsClosed s ∧ Disjoint (closure {x}) s := by
    obtain ⟨V, hv, rfl⟩ := hs
    exact ⟨isClosed_closure, (hD.prop.1 hv).2.2⟩
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨U, ho, hu, hU⟩ := hx _ (hcount.image closure) h y hy
  refine mem_of_superset (ho.mem_nhds hu) fun z hz ↦ ?_
  by_contra hzl
  obtain ⟨V, hv, hzv, hd⟩ := outside hzl
  have hv' : U ∩ V ∈ G := ⟨ho.inter hv, ⟨z, hz, hzv⟩,
    hd.mono_right (closure_mono inter_subset_right)⟩
  have hd' (d : Set X) (h : d ∈ D) : Disjoint (U ∩ V) d :=
    (hU _ (mem_image_of_mem closure h)).mono inter_subset_left subset_closure
  have hi : insert (U ∩ V) D ⊆ G ∧ (insert (U ∩ V) D).PairwiseDisjoint id :=
    ⟨insert_subset hv' hD.prop.1, hD.prop.2.insert fun d h _ ↦ hd' d h⟩
  have hm := hD.2 hi (subset_insert _ _) (mem_insert (U ∩ V) D)
  exact hv'.2.1.ne_empty (disjoint_self.mp (hd' _ hm))

variable [StronglyCollectionwiseNormalSpace X] [LindelofSpace X]

/-- In the absence of countable paracompactness, some point closure has the following
property. Every point sharing a specialisation with the given point admits a neighbourhood
missing any prescribed countable family of closed sets disjoint from this closure. -/
theorem obstruction (hu : ¬ UltraconnectedSpace X) (hn : ¬ CountablyParacompactSpace X) :
    ∃ (x : X) (C : Set X), C = {y | (closure {x} ∩ closure {y}).Nonempty} ∧
      IsClosed C ∧ C ≠ univ ∧
      ∀ A : Set (Set X), A.Countable → (∀ s ∈ A, IsClosed s ∧ Disjoint (closure {x}) s) →
        ∀ y ∈ C, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ ∀ s ∈ A, Disjoint U s := by
  have := collectionwise_of_strongCollectionwise (X := X)
  suffices ∃ x : X, Avoids x by
    obtain ⟨x, hx⟩ := this
    exact ⟨x, linked x, rfl, closed_linked x, fun h ↦ hu (ultra_of_linked h), hx⟩
  by_contra! h
  apply hn
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc hm he
  have locate (x : X) : ∃ i : ℕ, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ (F i)ᶜ := by
    have : ∃ i, ¬ (closure {x} ∩ F i).Nonempty := by
      by_contra! hh
      exact h x (avoids_of_hit hc hm he hh)
    obtain ⟨i, hi⟩ := this
    obtain ⟨V, ho, hv, hcl⟩ := normal_exists_closure_subset
      (isClosed_closure (s := ({x} : Set X))) (hc i).isOpen_compl (fun z hz hf ↦ hi ⟨z, hz, hf⟩)
    exact ⟨i, V, ho, hv (subset_closure (mem_singleton x)), hcl⟩
  cases isEmpty_or_nonempty X with
  | inl he' =>
    exact ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ subset_univ _,
      eq_empty_iff_forall_notMem.mpr fun x ↦ isEmptyElim x⟩
  | inr hn =>
    choose i V ho hv hs using locate
    obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover V ho
      (fun x _ ↦ mem_iUnion.mpr ⟨x, hv x⟩)
    let J (n : ℕ) := {j | j ≤ n ∧ i (f j) ≤ n}
    let G (n : ℕ) := ⋂ j ∈ J n, (closure (V (f j)))ᶜ
    refine ⟨G, fun n ↦ ?_, fun n z hz ↦ ?_, eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
    · have hj : (J n).Finite := (finite_Iic n).subset fun _ h ↦ h.1
      exact hj.isOpen_biInter fun _ _ ↦ isClosed_closure.isOpen_compl
    · exact mem_iInter₂.mpr fun j hj h' ↦ hs _ h' (hm hj.2 hz)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hf (mem_univ x))
    let n := max j (i (f j))
    have hjn : j ∈ J n := ⟨le_max_left _ _, le_max_right _ _⟩
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (mem_iInter.mp hx n) _ (ho _) hj
    exact mem_iInter₂.mp hz' j hjn (subset_closure hz)

/-- Paths cannot cross the closed set determined by a point with noncompact closure. -/
theorem countablyParacompact_of_paths [PathPreconnectedSpace X] (hu : ¬ UltraconnectedSpace X) :
    CountablyParacompactSpace X := by
  by_contra hn
  obtain ⟨x, _, rfl, hc, hne, hx⟩ := obstruction hu hn
  apply hne
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  have h : IsClopen (p ⁻¹' linked x) :=
    ⟨hc.preimage p.continuous, open_preimage (x := x) hx p.continuous⟩
  have hn : (p ⁻¹' linked x).Nonempty := ⟨0, by
    change p 0 ∈ linked x
    rw [p.source]
    exact mem_linked x⟩
  have hy : p 1 ∈ linked x := show (1 : unitInterval) ∈ p ⁻¹' linked x from
    (h.eq_univ hn).symm ▸ mem_univ _
  rwa [p.target] at hy

/-- In countable tightness the closed set determined by a point with noncompact closure
is also open. -/
theorem countablyParacompact_of_tight [PreconnectedSpace X] [CountablyTightSpace X]
    (hu : ¬ UltraconnectedSpace X) : CountablyParacompactSpace X := by
  by_contra hn
  obtain ⟨x, _, rfl, hc, hne, hx⟩ := obstruction hu hn
  apply hne
  have h : IsClopen (linked x) := ⟨hc, open_of_tight hx⟩
  exact h.eq_univ ⟨x, mem_linked x⟩

/-- Under the countable chain condition a maximal disjoint family of open sets witnesses
the same obstruction. -/
theorem countablyParacompact_of_ccc [PreconnectedSpace X] (hu : ¬ UltraconnectedSpace X)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CountablyParacompactSpace X := by
  by_contra hn
  obtain ⟨x, _, rfl, hc, hne, hx⟩ := obstruction hu hn
  apply hne
  have := collectionwise_of_strongCollectionwise (X := X)
  have h : IsClopen (linked x) := ⟨hc, open_of_ccc hx hccc⟩
  exact h.eq_univ ⟨x, mem_linked x⟩

end TopologyByExample.DiagonalPointClosures
