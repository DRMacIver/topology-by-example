/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SameOpens
public import TopologyByExample.Theorems.SeparationMore
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Local homotopy conditions on the Kolmogorov quotient

The local homotopy conditions, openness of components and path components, and connectedness
of quasicomponents are unchanged by passing to the Kolmogorov quotient. A neighbourhood is
moved across the quotient by taking all points indistinguishable from its image, which is
homotopy equivalent to the neighbourhood we started from.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function ContinuousMap unitInterval

universe u

namespace TopologyByExample.KolmogorovQuotient

open LocalHomotopy

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {f : X → Y} {g : Y → X}

/-- A map which is pointwise indistinguishable from a continuous map is continuous. -/
private theorem continuous_of_inseparable {F G : Z → Y} (hF : Continuous F)
    (h : ∀ z, Inseparable (G z) (F z)) : Continuous G :=
  (continuous_congr_of_inseparable h).mpr hF

/-- Pointwise indistinguishable maps are homotopic. -/
private theorem homotopic_of_inseparable {F G : C(Z, Y)} (h : ∀ z, Inseparable (F z) (G z)) :
    F.Homotopic G := by
  classical
  refine ⟨{
    toFun := fun p ↦ if p.1 = 0 then F p.2 else G p.2
    continuous_toFun := continuous_of_inseparable (F := fun p : I × Z ↦ G p.2)
      (G.continuous.comp continuous_snd) fun p ↦ ?_
    map_zero_left := fun _ ↦ ite_eq_left rfl
    map_one_left := fun _ ↦ ite_eq_right one_ne_zero }⟩
  split
  · exact h _
  · exact Inseparable.rfl

/-- A square whose sides are indistinguishable from two paths gives a homotopy between them. -/
private theorem path_homotopic_of_inseparable {a b : Z} (p q : Path a b) (F : C(I × I, Z))
    (h₀ : ∀ t, Inseparable (F (0, t)) (p t)) (h₁ : ∀ t, Inseparable (F (1, t)) (q t))
    (ha : ∀ s, Inseparable (F (s, 0)) a) (hb : ∀ s, Inseparable (F (s, 1)) b) :
    p.Homotopic q := by
  classical
  let K : I × I → Z := fun x ↦
    if x.2 = 0 then a else if x.2 = 1 then b else
    if x.1 = 0 then p x.2 else if x.1 = 1 then q x.2 else F x
  have hK : Continuous K := by
    refine continuous_of_inseparable F.continuous fun x ↦ ?_
    obtain ⟨s, t⟩ := x
    simp only [K]
    split_ifs with h0 h1 h2 h3
    · subst h0
      exact (ha s).symm
    · subst h1
      exact (hb s).symm
    · subst h2
      exact (h₀ t).symm
    · subst h3
      exact (h₁ t).symm
    · rfl
  refine ⟨{
    toFun := K
    continuous_toFun := hK
    map_zero_left := fun t ↦ ?_
    map_one_left := fun t ↦ ?_
    prop' := fun s t ht ↦ ?_ }⟩
  · change K (0, t) = p t
    simp only [K]
    split_ifs with h0 h1
    · rw [h0, p.source]
    · rw [h1, p.target]
    · rfl
  · change K (1, t) = q t
    simp only [K]
    split_ifs with h0 h1 h2
    · rw [h0, q.source]
    · rw [h1, q.target]
    · exact (one_ne_zero h2).elim
    · rfl
  · change K (s, t) = p t
    rcases ht with rfl | rfl
    · simp [K]
    · simp [K]

/-- The points indistinguishable from the image of `s`. -/
private def hull (f : X → Y) (s : Set X) : Set Y := {y | ∃ a ∈ s, Inseparable (f a) y}

omit [TopologicalSpace X] in
private theorem mapsTo_hull (s : Set X) : MapsTo f s (hull f s) :=
  fun a ha ↦ ⟨a, ha, Inseparable.rfl⟩

private theorem preimage_subset_hull (h : SameOpens f g) (s : Set X) : g ⁻¹' s ⊆ hull f s :=
  fun y hy ↦ ⟨g y, hy, h.inseparable y⟩

private theorem hull_mem_nhds (h : SameOpens f g) {s : Set X} {y : Y} (hs : s ∈ 𝓝 (g y)) :
    hull f s ∈ 𝓝 y :=
  Filter.mem_of_superset (h.right.continuousAt.preimage_mem_nhds hs) (preimage_subset_hull h s)

omit [TopologicalSpace X] in
private theorem hull_subset {s : Set X} {u : Set Y} (hu : IsOpen u) (hs : MapsTo f s u) :
    hull f s ⊆ u :=
  fun _ ⟨_, ha, hi⟩ ↦ (hi.mem_open_iff hu).mp (hs ha)

private def restrict (h : SameOpens f g) {s : Set X} {t : Set Y} (hst : MapsTo f s t) : C(s, t) :=
  ⟨fun a ↦ ⟨f a, hst a.property⟩, (h.left.comp continuous_subtypeVal).subtype_mk _⟩

/-- A chosen point of `s` over each point of `t` is a continuous map, and together with the
restriction of `f` it is a homotopy equivalence. -/
private theorem exists_equiv (h : SameOpens f g) {s : Set X} {t : Set Y} (hst : MapsTo f s t)
    (hts : t ⊆ hull f s) :
    ∃ e : HomotopyEquiv t s, ∀ y : t, Inseparable (f (e y)) (y : Y) := by
  choose a ha hi using fun y : t ↦ hts y.property
  have hg (y : t) : Inseparable (a y) (g y) :=
    h.isInducing.inseparable_iff.mp ((hi y).trans (h.inseparable y).symm)
  have hc : Continuous fun y : t ↦ (⟨a y, ha y⟩ : s) := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_of_inseparable (h.right.comp continuous_subtypeVal) hg
  let G : C(t, s) := ⟨fun y ↦ ⟨a y, ha y⟩, hc⟩
  refine ⟨⟨G, restrict h hst, homotopic_of_inseparable fun y ↦ ?_,
    homotopic_of_inseparable fun x ↦ ?_⟩, hi⟩
  · exact IsInducing.subtypeVal.inseparable_iff.mp (hi y)
  · refine IsInducing.subtypeVal.inseparable_iff.mp ?_
    exact h.isInducing.inseparable_iff.mp (hi (restrict h hst x))

private theorem exists_equiv_hull (h : SameOpens f g) (s : Set X) :
    Nonempty (HomotopyEquiv (hull f s) s) :=
  let ⟨e, _⟩ := exists_equiv h (mapsTo_hull s) Subset.rfl
  ⟨e⟩

private theorem around_of {p : Set X → Prop} {q : Set Y → Prop} (h : SameOpens f g)
    (hpq : ∀ s, p s → q (hull f s)) (hp : Around p) : Around q := by
  intro y
  obtain ⟨s, hs, hps⟩ := hp (g y)
  exact ⟨_, hull_mem_nhds h hs, hpq s hps⟩

private theorem basis_of {p : Set X → Prop} {q : Set Y → Prop} (h : SameOpens f g)
    (hpq : ∀ (s : Set X) (t : Set Y), Nonempty (HomotopyEquiv t s) → p s → q t)
    (hp : Basis p) : Basis q := by
  intro y u hu
  obtain ⟨v, hvu, hv, hyv⟩ := mem_nhds_iff.mp hu
  have hgy : g y ∈ f ⁻¹' v := ((h.inseparable y).mem_open_iff hv).mpr hyv
  obtain ⟨s, hs, ho, hsv, hps⟩ := hp (g y) _ ((hv.preimage h.left).mem_nhds hgy)
  have hst : MapsTo f s (g ⁻¹' s) := fun a ha ↦ (Set.ext_iff.mp (h.preimage_left s ho) a).mpr ha
  refine ⟨g ⁻¹' s, h.right.continuousAt.preimage_mem_nhds hs, ho.preimage h.right, ?_, ?_⟩
  · refine fun z hz ↦ hvu ?_
    exact ((h.inseparable z).mem_open_iff hv).mp (hsv hz)
  · obtain ⟨e, -⟩ := exists_equiv h hst (preimage_subset_hull h s)
    exact hpq s _ ⟨e⟩ hps

private theorem localContractible_of (h : SameOpens f g) (hX : LocalContractible X) :
    LocalContractible Y :=
  basis_of h (fun _ _ ⟨e⟩ (_ : ContractibleSpace _) ↦ e.contractibleSpace) hX

private theorem weakLocalContractible_of (h : SameOpens f g) (hX : WeakLocalContractible X) :
    WeakLocalContractible Y :=
  around_of h (fun s (_ : ContractibleSpace s) ↦
    let ⟨e⟩ := exists_equiv_hull h s
    e.contractibleSpace) hX

private theorem localSimple_of (h : SameOpens f g) (hX : LocalSimple X) : LocalSimple Y :=
  basis_of h (fun _ _ ⟨e⟩ (_ : SimplyConnectedSpace _) ↦
    e.simplyConnectedSpace_iff.mpr inferInstance) hX

private theorem weakLocalSimple_of (h : SameOpens f g) (hX : WeakLocalSimple X) :
    WeakLocalSimple Y :=
  around_of h (fun s (_ : SimplyConnectedSpace s) ↦
    let ⟨e⟩ := exists_equiv_hull h s
    e.simplyConnectedSpace_iff.mpr inferInstance) hX

private theorem semiContractible_of (h : SameOpens f g) (hX : SemiContractible X) :
    SemiContractible Y := by
  refine around_of h (fun s hs ↦ ?_) hX
  obtain ⟨e, he⟩ := exists_equiv h (mapsTo_hull s) Subset.rfl
  obtain ⟨x, hx⟩ := (hs.comp_right ⟨f, h.left⟩).comp_left e.toFun
  exact ⟨x, (homotopic_of_inseparable fun y ↦ (he y).symm).trans hx⟩

private theorem semiSimple_of (h : SameOpens f g) (hX : SemiSimple X) : SemiSimple Y := by
  intro y
  obtain ⟨s, hs, hc⟩ := hX (g y)
  refine ⟨_, h.right.continuousAt.preimage_mem_nhds hs, fun p hp ↦ ?_⟩
  obtain ⟨H⟩ := hc (p.map h.right) hp
  refine path_homotopic_of_inseparable p _ ⟨fun x ↦ f (H x), h.left.comp H.continuous⟩
    (fun t ↦ ?_) (fun t ↦ ?_) (fun a ↦ ?_) (fun a ↦ ?_)
  · change Inseparable (f (H (0, t))) (p t)
    rw [H.apply_zero]
    exact h.inseparable (p t)
  · change Inseparable (f (H (1, t))) y
    rw [H.apply_one]
    exact h.inseparable y
  · change Inseparable (f (H (a, 0))) y
    rw [show H (a, 0) = g y from H.source a]
    exact h.inseparable y
  · change Inseparable (f (H (a, 1))) y
    rw [show H (a, 1) = g y from H.target a]
    exact h.inseparable y

private theorem isConnected_hull (h : SameOpens f g) {s : Set X} (hs : IsConnected s) :
    IsConnected (hull f s) :=
  (hs.image f h.left.continuousOn).subset_closure (mapsTo_hull s).image_subset
    fun _ ⟨_, ha, hi⟩ ↦ (hi.mem_closed_iff isClosed_closure).mp
      (subset_closure (mem_image_of_mem f ha))

private theorem isPathConnected_hull (h : SameOpens f g) {s : Set X} (hs : IsPathConnected s) :
    IsPathConnected (hull f s) := by
  have : PathConnectedSpace s := isPathConnected_iff_pathConnectedSpace.mp hs
  obtain ⟨e, he⟩ := exists_equiv h (mapsTo_hull s) Subset.rfl
  refine isPathConnected_iff_pathConnectedSpace.mpr ?_
  have hj (y : hull f s) : Joined y (restrict h (mapsTo_hull s) (e y)) := by
    have hi : Inseparable y (restrict h (mapsTo_hull s) (e y)) :=
      IsInducing.subtypeVal.inseparable_iff.mp (he y).symm
    obtain ⟨H⟩ := homotopic_of_inseparable (Z := Unit) (F := .const _ y)
      (G := .const _ (restrict h (mapsTo_hull s) (e y))) fun _ ↦ hi
    exact ⟨⟨⟨fun t ↦ H (t, ()), by fun_prop⟩, H.apply_zero (), H.apply_one ()⟩⟩
  refine ⟨?_, fun x y ↦ ?_⟩
  · obtain ⟨a⟩ := PathConnectedSpace.nonempty (X := s)
    exact ⟨restrict h (mapsTo_hull s) a⟩
  · exact (hj x).trans (((PathConnectedSpace.joined (e x) (e y)).map
      (restrict h (mapsTo_hull s)).continuous).trans (hj y).symm)

private theorem openComponents_of (h : SameOpens f g) (hX : OpenComponents X) :
    OpenComponents Y :=
  around_of h (fun _ ↦ isConnected_hull h) hX

private theorem openPathComponents_of (h : SameOpens f g) (hX : OpenPathComponents X) :
    OpenPathComponents Y :=
  around_of h (fun _ ↦ isPathConnected_hull h) hX

private theorem lc_of (h : SameOpens f g) (hX : LocallyContractibleSpace X) :
    LocallyContractibleSpace Y := by
  intro y u hu
  obtain ⟨v, hvu, hv, hyv⟩ := mem_nhds_iff.mp hu
  have hgy : g y ∈ f ⁻¹' v := ((h.inseparable y).mem_open_iff hv).mpr hyv
  obtain ⟨s, hsv, hs, hc⟩ := hX (g y) _ ((hv.preimage h.left).mem_nhds hgy)
  have htu : hull f s ⊆ u := (hull_subset hv fun a ha ↦ hsv ha).trans hvu
  refine ⟨_, htu, hull_mem_nhds h hs, ?_⟩
  obtain ⟨e, he⟩ := exists_equiv h (mapsTo_hull s) Subset.rfl
  let F : C(f ⁻¹' v, u) := ⟨fun a ↦ ⟨f a, hvu a.property⟩,
    (h.left.comp continuous_subtypeVal).subtype_mk _⟩
  obtain ⟨x, hx⟩ := (hc.comp_right F).comp_left e.toFun
  refine ⟨x, (homotopic_of_inseparable fun z ↦ ?_).trans hx⟩
  exact IsInducing.subtypeVal.inseparable_iff.mp (he z).symm

private theorem lcOne_of (h : SameOpens f g) (hX : LCOne X) : LCOne Y := by
  intro y u hu
  obtain ⟨v, hvu, hv, hyv⟩ := mem_nhds_iff.mp hu
  have hgy : g y ∈ f ⁻¹' v := ((h.inseparable y).mem_open_iff hv).mpr hyv
  obtain ⟨s, hsv, hs, hp, hc⟩ := hX (g y) _ ((hv.preimage h.left).mem_nhds hgy)
  have htu : hull f s ⊆ u := (hull_subset hv fun a ha ↦ hsv ha).trans hvu
  refine ⟨_, htu, hull_mem_nhds h hs, isPathConnected_hull h hp, fun a b p q ↦ ?_⟩
  obtain ⟨e, he⟩ := exists_equiv h (mapsTo_hull s) Subset.rfl
  obtain ⟨H⟩ := hc (p.map e.toFun.continuous) (q.map e.toFun.continuous)
  let F : C(f ⁻¹' v, u) := ⟨fun c ↦ ⟨f c, hvu c.property⟩,
    (h.left.comp continuous_subtypeVal).subtype_mk _⟩
  have hi (z : hull f s) : Inseparable (F (ContinuousMap.inclusion hsv (e z)))
      (ContinuousMap.inclusion htu z) :=
    IsInducing.subtypeVal.inseparable_iff.mp (he z)
  refine path_homotopic_of_inseparable _ _ (F.comp H.toContinuousMap)
    (fun t ↦ ?_) (fun t ↦ ?_) (fun c ↦ ?_) (fun c ↦ ?_)
  · change Inseparable (F (H (0, t))) _
    rw [H.apply_zero]
    exact hi (p t)
  · change Inseparable (F (H (1, t))) _
    rw [H.apply_one]
    exact hi (q t)
  · change Inseparable (F (H (c, 0))) _
    rw [H.source c]
    exact hi a
  · change Inseparable (F (H (c, 1))) _
    rw [H.target c]
    exact hi b

private theorem connectedQuasicomponents_of (h : SameOpens f g)
    (hX : ConnectedQuasicomponents X) : ConnectedQuasicomponents Y := by
  refine ⟨fun x y hy ↦ ?_⟩
  have hn : g y ∉ connectedComponent (g x) := fun hm ↦ hy <| by
    have hc : f (g y) ∈ connectedComponent (f (g x)) :=
      h.left.image_connectedComponent_subset _ (mem_image_of_mem f hm)
    rw [connectedComponent_eq (((h.inseparable x).mem_closed_iff
      isClosed_connectedComponent).mp mem_connectedComponent)] at hc
    exact ((h.inseparable y).mem_closed_iff isClosed_connectedComponent).mp hc
  obtain ⟨s, hs, hx, hys⟩ := hX.out hn
  refine ⟨g ⁻¹' s, hs.preimage h.right, hx, hys⟩

variable (X : Type u) [TopologicalSpace X]

/-- The Kolmogorov quotient preserves and reflects local contractibility in the classical sense. -/
theorem lc_iff : LocallyContractibleSpace (SeparationQuotient X) ↔ LocallyContractibleSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ LocallyContractibleSpace Z) lc_of X

/-- The Kolmogorov quotient preserves and reflects the `LC¹` condition. -/
theorem lcOne_iff : LCOne (SeparationQuotient X) ↔ LCOne X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ LCOne Z) lcOne_of X

/-- The Kolmogorov quotient preserves and reflects having a base of open contractible sets. -/
theorem localContractible_iff :
    LocalContractible (SeparationQuotient X) ↔ LocalContractible X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ LocalContractible Z) localContractible_of X

/-- The Kolmogorov quotient preserves and reflects weak local contractibility. -/
theorem weakLocalContractible_iff :
    WeakLocalContractible (SeparationQuotient X) ↔ WeakLocalContractible X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ WeakLocalContractible Z) weakLocalContractible_of X

/-- The Kolmogorov quotient preserves and reflects semilocal contractibility. -/
theorem semiContractible_iff :
    SemiContractible (SeparationQuotient X) ↔ SemiContractible X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ SemiContractible Z) semiContractible_of X

/-- The Kolmogorov quotient preserves and reflects local simple connectedness. -/
theorem localSimple_iff : LocalSimple (SeparationQuotient X) ↔ LocalSimple X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ LocalSimple Z) localSimple_of X

/-- The Kolmogorov quotient preserves and reflects weak local simple connectedness. -/
theorem weakLocalSimple_iff : WeakLocalSimple (SeparationQuotient X) ↔ WeakLocalSimple X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ WeakLocalSimple Z) weakLocalSimple_of X

/-- The Kolmogorov quotient preserves and reflects semilocal simple connectedness. -/
theorem semiSimple_iff : SemiSimple (SeparationQuotient X) ↔ SemiSimple X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ SemiSimple Z) semiSimple_of X

/-- The Kolmogorov quotient preserves and reflects openness of components. -/
theorem openComponents_iff : OpenComponents (SeparationQuotient X) ↔ OpenComponents X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ OpenComponents Z) openComponents_of X

/-- The Kolmogorov quotient preserves and reflects openness of path components. -/
theorem openPathComponents_iff :
    OpenPathComponents (SeparationQuotient X) ↔ OpenPathComponents X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ OpenPathComponents Z) openPathComponents_of X

/-- The Kolmogorov quotient preserves and reflects connectedness of quasicomponents. -/
theorem connectedQuasicomponents_iff :
    ConnectedQuasicomponents (SeparationQuotient X) ↔ ConnectedQuasicomponents X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ ConnectedQuasicomponents Z) connectedQuasicomponents_of X

end TopologyByExample.KolmogorovQuotient
