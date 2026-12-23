/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle024
import all TopologyByExample.Spaces.LeafBundle024
public import TopologyByExample.Theorems.DiscreteFamilyExpansions

/-!
# Further properties of the layered Moore space

The edge points are isolated, the vertices have clopen neighbourhoods whose other points are edge
points, and only the two ends remain. This gives scatteredness and, since every edge point is
incident with at most two vertices, metacompactness. A countable dense set of labels on one level
shows by a category argument that the space is not countably paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

namespace TopologyByExample.LayeredMoore

open Space

/-- Edge points are isolated. -/
theorem edge_open (n : ℤ) (x y : Label) : IsOpen ({edge n x y} : Set Space) :=
  basic_open 0 (edge n x y)

/-- The layered Moore space is scattered. -/
theorem scatteredSpace : ScatteredSpace Space := by
  refine ⟨fun s hs ↦ eq_empty_iff_forall_notMem.mpr ?_⟩
  have key (z : Space) (hz : z ∈ s) (k : ℕ) (h : ∀ w ∈ U k z, w ∈ s → w = z) : False := by
    obtain ⟨w, hw, hne⟩ := accPt_iff_nhds.mp (hs z hz) _ ((basic_open k z).mem_nhds (self z k))
    exact hne (h w hw.1 hw.2)
  have he (n x y) : edge n x y ∉ s := fun h ↦ key _ h 0 fun w hw _ ↦ hw
  have hv (n x) : vertex n x ∉ s := fun h ↦ key _ h 0 fun w hw hs ↦ by
    match w with
    | vertex m y => rw [hw.1, hw.2]
    | edge m y z => exact (he _ _ _ hs).elim
    | pole e => exact hw.elim
  rintro (⟨n, x⟩ | ⟨n, x, y⟩ | e) h
  · exact hv _ _ h
  · exact he _ _ _ h
  · refine key _ h 0 fun w hw hs ↦ ?_
    match w with
    | vertex m y => exact (hv _ _ hs).elim
    | edge m y z => exact (he _ _ _ hs).elim
    | pole d => exact congrArg pole (show d = e from hw)

/-- The centres of the basic neighbourhoods containing a given point. -/
theorem finite_centres (y : Space) : {x | y ∈ U 0 x}.Finite := by
  refine ((finite_range pole).union (?_ : {x | x ∉ range pole ∧ y ∈ U 0 x}.Finite)).subset ?_
  · match y with
    | vertex n x =>
      refine (finite_singleton (vertex n x)).subset ?_
      rintro (⟨m, y⟩ | _ | e) ⟨h, h'⟩
      · exact congrArg₂ vertex h'.1.symm h'.2.symm
      · exact (show vertex n x = _ from h').symm
      · exact (h ⟨e, rfl⟩).elim
    | edge n x y =>
      refine (toFinite {edge n x y, vertex n x, vertex (n + 1) y}).subset ?_
      rintro (⟨m, z⟩ | _ | e) ⟨h, h'⟩
      · rcases h'.2.2 with ⟨h, h'⟩ | ⟨h, h'⟩
        · exact Or.inr (Or.inl (congrArg₂ vertex h.symm h'.symm))
        · exact Or.inr (Or.inr (congrArg₂ vertex h.symm h'.symm))
      · exact Or.inl (show edge n x y = _ from h').symm
      · exact (h ⟨e, rfl⟩).elim
    | pole d =>
      refine finite_empty.subset ?_
      rintro (⟨m, y⟩ | ⟨m, y, z⟩ | e) ⟨h, h'⟩
      · exact h'
      · exact Space.noConfusion (show pole d = edge m y z from h')
      · exact h ⟨e, rfl⟩
  · exact fun x hx ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨h, hx⟩

/-- The layered Moore space is metacompact. -/
theorem metacompactSpace : MetacompactSpace Space :=
  metacompactSpace_of_pointFinite_nhds (fun x ↦ ⟨basic_open 0 x, self x 0⟩) finite_centres

/-- There are continuum many labels. -/
theorem mk_label : #Label = 𝔠 := by simp [Label]

/-- The layered Moore space has the cardinality of the continuum. -/
theorem mk_space : #Space = 𝔠 := by
  apply le_antisymm
  · let f : (ℤ × Label) ⊕ (ℤ × Label × Label) ⊕ Bool → Space :=
      Sum.elim (fun p ↦ vertex p.1 p.2) (Sum.elim (fun p ↦ edge p.1 p.2.1 p.2.2) pole)
    have hf : Function.Surjective f := by
      rintro (⟨n, x⟩ | ⟨n, x, y⟩ | e)
      · exact ⟨.inl (n, x), rfl⟩
      · exact ⟨.inr (.inl (n, x, y)), rfl⟩
      · exact ⟨.inr (.inr e), rfl⟩
    refine (mk_le_of_surjective hf).trans ?_
    simp
  · rw [← mk_label]
    exact mk_le_of_injective (f := vertex 0) fun x y h ↦ (vertex.inj h).2

/-- The isolated points without incident vertices on one level form an infinite clopen discrete
subspace, so there are unbounded continuous functions. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Space := by
  classical
  intro h
  let f : ℕ → Label := fun n i ↦ decide (i = n)
  have hf : Function.Injective f := fun m n h ↦ by simpa [f] using congrFun h m
  let g : Space → ℝ
    | edge 0 x y => if h : x = y ∧ ∃ n, f n = x then (h.2.choose : ℝ) else 0
    | _ => 0
  have hg : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro z
    refine (continuousAt_const (y := g z)).congr ?_
    refine mem_of_superset ((basic_open 1 z).mem_nhds (self z 1)) fun w hw ↦ ?_
    match z, w with
    | edge n x y, _ => rw [show _ = _ from hw]; rfl
    | vertex n x, vertex m y => rfl
    | vertex n x, edge m y w =>
      change g (vertex n x) = g (edge m y w)
      match m with
      | 0 => simp [g, show y ≠ w from hw.1]
      | .ofNat (m + 1) => rfl
      | .negSucc m => rfl
    | pole e, vertex m y => rfl
    | pole e, edge m y w =>
      match m with
      | 0 => cases e <;> simp [U, tail, ht] at hw
      | .ofNat (m + 1) => rfl
      | .negSucc m => rfl
    | pole e, pole d => rfl
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range ⟨g, hg⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hgn : g (edge 0 (f n) (f n)) = n := by
    have he : ∃ m, f m = f n := ⟨n, rfl⟩
    simp only [g, he, and_self, dite_true]
    exact congrArg _ (hf he.choose_spec)
  exact (hM ⟨edge 0 (f n) (f n), hgn⟩).not_gt hn

/-- A countable dense set of labels on one level is tangled with the next level. -/
theorem tangled : ∃ q : ℕ → Label, Function.Injective q ∧
    ∀ W : ℕ → Set Space, (∀ n, IsOpen (W n) ∧ vertex 0 (q n) ∈ W n) →
      ∃ y, ∀ V ∈ 𝓝 y, ∃ᶠ n in atTop, (W n ∩ V).Nonempty := by
  obtain ⟨D, hD, hd⟩ := TopologicalSpace.exists_countable_dense Label
  have hi : D.Infinite := fun hf ↦ labels_large
    (by rw [← hd.closure_eq, hf.isClosed.closure_eq]; exact hf.countable)
  have := hi.to_subtype
  have := hD.to_subtype
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := D)
  refine ⟨fun n ↦ e n, Subtype.val_injective.comp e.injective, fun W hW ↦ ?_⟩
  choose k hk using fun n ↦ op.mp (hW n).1 _ (hW n).2
  let O (m : ℕ) : Set Label := ⋃ n ≥ m, {y | y ≠ e n ∧ ∀ i < max m (k n), y i = (e n).val i}
  have ho (m) : IsOpen (O m) := by
    have h (n) : IsOpen ({(e n).val}ᶜ ∩ ⋂ i ∈ {i | i < max m (k n)},
        (fun y : Label ↦ y i) ⁻¹' {(e n).val i}) :=
      isOpen_compl_singleton.inter ((finite_lt_nat _).isOpen_biInter fun i _ ↦
        (isOpen_discrete _).preimage (continuous_apply i))
    refine isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ?_
    convert h n using 1
    ext y
    simp
  have hflip (x : Label) :
      Tendsto (fun j ↦ Function.update x j (!x j)) atTop (𝓝[≠] x) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨tendsto_pi_nhds.mpr fun i ↦ ?_, .of_forall fun j h ↦ ?_⟩
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_gt_atTop i] with j hj
      rw [Function.update_of_ne hj.ne]
    · simpa using congrFun (show Function.update x j (!x j) = x from h) j
  have hp (x : Label) : (𝓝[≠] x).NeBot := (hflip x).neBot
  have hden (m) : Dense (O m) := by
    refine dense_iff_inter_open.mpr fun G hG hne ↦ ?_
    have hf := (finite_lt_nat m).image fun n ↦ (e n).val
    obtain ⟨x, hxG, hxD, hx⟩ := (hd.sdiff_finite hf).inter_open_nonempty G hG hne
    obtain ⟨n, hn⟩ := e.surjective ⟨x, hxD⟩
    have hn' : (e n).val = x := congrArg Subtype.val hn
    have hm : m ≤ n := not_lt.mp fun h ↦ hx ⟨n, h, hn'⟩
    have h1 := (hflip x).eventually (mem_nhdsWithin_of_mem_nhds (hG.mem_nhds hxG))
    obtain ⟨j, hj, hj'⟩ := (h1.and (eventually_ge_atTop (max m (k n)))).exists
    refine ⟨_, hj, mem_iUnion₂.mpr ⟨n, hm, ?_, fun i hi ↦ ?_⟩⟩
    · rw [hn']
      intro h
      simpa using congrFun h j
    · rw [hn', Function.update_of_ne (hi.trans_le hj').ne]
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen ho hden).nonempty
  refine ⟨vertex 1 y, fun V hV ↦ frequently_atTop.mpr fun N ↦ ?_⟩
  obtain ⟨l, hl⟩ := basis hV
  obtain ⟨n, hn, hne, ha⟩ := mem_iUnion₂.mp (mem_iInter.mp hy (max N l))
  refine ⟨n, (le_max_left _ _).trans hn, edge 0 (e n) y, hk n ⟨hne.symm, ?_, .inl ⟨rfl, rfl⟩⟩,
    hl ⟨hne.symm, ?_, .inr ⟨rfl, rfl⟩⟩⟩ <;> refine funext fun i ↦ (ha i ?_).symm
  · exact i.isLt.trans_le (le_max_right _ _)
  · exact i.isLt.trans_le ((le_max_right _ _).trans (le_max_left _ _))

/-- Every set of vertices on one level is closed. -/
theorem isClosed_of_subset_level {n : ℤ} {S : Set Space} (hS : S ⊆ range (vertex n)) :
    IsClosed S := by
  apply isOpen_compl_iff.mp
  apply op.mpr
  rintro (⟨m, x⟩ | _ | e) h
  · refine ⟨0, fun w hw hs ↦ ?_⟩
    obtain ⟨y, rfl⟩ := hS hs
    exact h (congrArg₂ vertex hw.1 hw.2 ▸ hs)
  · exact ⟨0, singleton_subset_iff.mpr h⟩
  · refine ⟨(ht e n).toNat, fun w hw hs ↦ ?_⟩
    obtain ⟨y, rfl⟩ := hS hs
    change ((ht e n).toNat : ℤ) + 1 ≤ ht e n at hw
    omega

/-- The layered Moore space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := by
  obtain ⟨q, hq, h⟩ := tangled
  exact not_countablyParacompactSpace_of_tangled continuous_id h
    (fun m n h ↦ hq (vertex.inj h).2)
    fun S hS ↦ isClosed_of_subset_level (hS.trans (range_subset_iff.mpr fun n ↦ ⟨q n, rfl⟩))

end TopologyByExample.LayeredMoore
