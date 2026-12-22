/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedBalogh
public import TopologyByExample.Spaces.PointStar
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.WeakSphere

/-!
# An interval fan over a totally path disconnected space

The original topology on the initial points of the intervals need not be discrete.
A continuous map into the fan from a locally path connected source locally stays
in one interval wherever it misses the apex. We use this to prove weak
contractibility and the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- Intervals from every point of the original space to a common apex. -/
inductive IntervalFan (X : Type*) where
  /-- The common endpoint. -/
  | apex
  /-- A point strictly below the apex. -/
  | point (x : X) (t : I) (ht : t ≠ 1)

namespace IntervalFan

variable {X Y : Type*}

instance : Nonempty (IntervalFan X) := ⟨apex⟩

/-- The original space sits at height zero. -/
def vertex (x : X) : IntervalFan X := point x 0 zero_ne_one

instance [Nonempty X] : Nontrivial (IntervalFan X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨apex, vertex x, by simp [vertex]⟩

/-- The point on an interval at the given height. -/
def edge (x : X) (t : I) : IntervalFan X := if h : t = 1 then apex else point x t h

@[simp] theorem edge_one (x : X) : edge x 1 = apex := by simp [edge]
@[simp] theorem edge_zero (x : X) : edge x 0 = vertex x := by simp [edge, vertex]

/-- Distance along an interval, counted from the base. -/
def height : IntervalFan X → I
  | apex => 1
  | point _ t _ => t

@[simp] theorem height_edge (x : X) (t : I) : height (edge x t) = t := by
  by_cases ht : t = 1 <;> simp [edge, ht, height]

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (IntervalFan X) :=
  coinduced vertex inferInstance ⊔ ⨆ x : X, coinduced (edge x) inferInstance

private theorem open_iff {U : Set (IntervalFan X)} :
    IsOpen U ↔ IsOpen (vertex ⁻¹' U) ∧ ∀ x : X, IsOpen (edge x ⁻¹' U) := by
  refine (isOpen_sup (t₁ := coinduced vertex inferInstance)
    (t₂ := ⨆ x : X, coinduced (edge x) inferInstance)).trans ?_
  exact and_congr isOpen_coinduced (isOpen_iSup_iff.trans (forall_congr' fun _ ↦ isOpen_coinduced))

private theorem closed_iff {U : Set (IntervalFan X)} :
    IsClosed U ↔ IsClosed (vertex ⁻¹' U) ∧ ∀ x : X, IsClosed (edge x ⁻¹' U) := by
  simp only [← isOpen_compl_iff, open_iff, preimage_compl]

private theorem continuous_iff {f : IntervalFan X → Y} :
    Continuous f ↔ Continuous (f ∘ vertex) ∧ ∀ x, Continuous (f ∘ edge x) := by
  refine (continuous_sup_dom (t₁ := coinduced vertex inferInstance)
    (t₂ := ⨆ x : X, coinduced (edge x) inferInstance)).trans ?_
  exact and_congr continuous_coinduced_dom
    (continuous_iSup_dom.trans (forall_congr' fun _ ↦ continuous_coinduced_dom))

/-- Continuity of the inclusion of the original space. -/
theorem continuous_vertex : Continuous (vertex (X := X)) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

/-- Each interval maps continuously into the fan. -/
theorem continuous_edge (x : X) : Continuous (edge x) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).2 x

/-- Height is continuous throughout the fan. -/
theorem continuous_height : Continuous (height (X := X)) := by
  refine continuous_iff.mpr ⟨continuous_const, fun x ↦ ?_⟩
  simpa only [Function.comp_def, height_edge] using (continuous_id' (X := I))

/-- Send every interval to the interval with the new label. -/
def relabel (e : X ≃ₜ Y) : IntervalFan X → IntervalFan Y
  | apex => apex
  | point x t h => point (e x) t h

/-- Relabelling by a homeomorphism is continuous. -/
theorem continuous_relabel (e : X ≃ₜ Y) : Continuous (relabel e) := by
  refine continuous_iff.mpr ⟨continuous_vertex.comp e.continuous, fun x ↦ ?_⟩
  convert continuous_edge (e x) using 1
  ext t
  by_cases h : t = 1 <;> simp [relabel, edge, h]

/-- Relabel intervals by a homeomorphism of the bases. -/
def congr (e : X ≃ₜ Y) : IntervalFan X ≃ₜ IntervalFan Y where
  toFun := relabel e
  invFun := relabel e.symm
  left_inv p := by cases p <;> simp [relabel]
  right_inv p := by cases p <;> simp [relabel]
  continuous_toFun := continuous_relabel e
  continuous_invFun := continuous_relabel e.symm

omit [TopologicalSpace X] in
private theorem vertex_injective : Injective (vertex (X := X)) := by
  intro x y h
  simpa only [vertex, point.injEq, and_true] using h

/-- The base embeds as a closed subspace. -/
theorem closedEmbedding : IsClosedEmbedding (vertex (X := X)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_vertex vertex_injective ?_
  intro s hs
  refine closed_iff.mpr ⟨by rwa [preimage_image_eq _ vertex_injective], fun x ↦ ?_⟩
  apply Set.Finite.isClosed
  apply (finite_singleton (0 : I)).subset
  intro t ht
  obtain ⟨y, -, hy⟩ := ht
  exact (height_edge x t).symm.trans (congrArg height hy).symm

/-- Countable metacompactness descends to the base. -/
theorem base_countablyMetacompact [CountablyMetacompactSpace (IntervalFan X)] :
    CountablyMetacompactSpace X :=
  closedEmbedding.countablyMetacompactSpace

/-- Any two points are joined via the apex. -/
theorem pathConnected : PathConnectedSpace (IntervalFan X) := by
  have hj (z : IntervalFan X) : Joined z apex := by
    cases z with
    | apex => exact .refl _
    | point x t ht =>
      let p : Path (point x t ht) apex := {
        toFun s := edge x (max s t)
        continuous_toFun := (continuous_edge x).comp (continuous_id.max continuous_const)
        source' := by
          rw [max_eq_right (show 0 ≤ t from unitInterval.nonneg t)]
          simp only [edge, ht, ↓reduceDIte]
        target' := by
          rw [max_eq_left (show t ≤ 1 from unitInterval.le_one t), edge_one] }
      exact ⟨p⟩
  exact ⟨inferInstance, fun x y ↦ (hj x).trans (hj y).symm⟩

private theorem closed_apex : IsClosed ({apex} : Set (IntervalFan X)) := by
  have he : ({apex} : Set (IntervalFan X)) = height ⁻¹' {1} := by
    ext p
    cases p with
    | apex => simp only [mem_singleton_iff, mem_preimage, height]
    | point x t h => simp only [mem_singleton_iff, reduceCtorEq, mem_preimage, height, h]
  rw [he]
  exact isClosed_singleton.preimage continuous_height

/-- Closed points are preserved by passage to the fan. -/
theorem t1 [T1Space X] : T1Space (IntervalFan X) := by
  constructor
  intro p
  cases p with
  | apex => exact closed_apex
  | point y t h =>
    refine closed_iff.mpr ⟨?_, fun x ↦ ?_⟩
    · apply Set.Finite.isClosed
      apply (finite_singleton y).subset
      intro x hx
      exact (point.inj (show point x 0 zero_ne_one = point y t h from hx)).1
    · apply Set.Finite.isClosed
      apply (finite_singleton t).subset
      intro s hs
      exact (height_edge x s).symm.trans
        (congrArg height (show edge x s = point y t h from hs))


private theorem prescribed {a b : Set I} (ha : IsClosed a) (hb : IsClosed b)
    (hd : Disjoint a b) {P Q : Prop} (hp : 0 ∈ a → P) (hq : 0 ∈ b → Q) (hpq : P → Q → False) :
    ∃ u v : Set I, IsOpen u ∧ IsOpen v ∧ a ⊆ u ∧ b ⊆ v ∧ Disjoint u v ∧
      (0 ∈ u ↔ P) ∧ (0 ∈ v ↔ Q) ∧ (1 ∈ u ↔ 1 ∈ a) ∧ (1 ∈ v ↔ 1 ∈ b) := by
  let c (p : Prop) := {t : I | t = 0 ∧ p}
  have hc (p) : IsClosed (c p) :=
    ((finite_singleton (0 : I)).subset (show c p ⊆ {0} from fun _ h ↦ h.1)).isClosed
  have h : Disjoint (a ∪ c P) (b ∪ c Q) := by
    apply disjoint_left.mpr
    rintro t (hat | ⟨rfl, hpt⟩) (hbt | ⟨ht, hqt⟩)
    · exact disjoint_left.mp hd hat hbt
    · exact hpq (hp (ht ▸ hat)) hqt
    · exact hpq hpt (hq hbt)
    · exact hpq hpt hqt
  obtain ⟨u, v, hu, hv, au, bv, duv⟩ := normal_separation (ha.union (hc P)) (hb.union (hc Q)) h
  have adjust {s w : Set I} {p : Prop} (hw : IsOpen w) (hs : s ∪ c p ⊆ w) (hsp : 0 ∈ s → p) :
      ∃ r ⊆ w, IsOpen r ∧ s ⊆ r ∧ (0 ∈ r ↔ p) ∧ (1 ∈ r ↔ 1 ∈ s) := by
    let D : Set I := {0, 1} \ (s ∪ c p)
    have hf : D.Finite := ((finite_singleton (1 : I)).insert 0).subset sdiff_subset
    refine ⟨w \ D, sdiff_subset, hw.sdiff hf.isClosed, ?_, ?_, ?_⟩
    · exact fun _ ht ↦ ⟨hs (.inl ht), fun he ↦ he.2 (.inl ht)⟩
    · have he : 0 ∈ s ∪ c p ↔ p :=
        ⟨fun h ↦ h.elim hsp And.right, fun h ↦ .inr ⟨rfl, h⟩⟩
      simp only [Set.mem_sdiff, mem_insert_iff, mem_singleton_iff, zero_ne_one, or_false, he,
          true_and, not_not, and_iff_right_of_imp (fun h ↦ hs (he.mpr h)), D]
    · have he : 1 ∈ s ∪ c p ↔ 1 ∈ s := by simp only [mem_union, mem_ofPred_eq, one_ne_zero,
        false_and, or_false, c]
      simp only [Set.mem_sdiff, mem_insert_iff, one_ne_zero, mem_singleton_iff, or_true, he,
          true_and, not_not, and_iff_right_of_imp (fun h ↦ hs (he.mpr h)), D]
  obtain ⟨r, hr, hro, har, hrp, hr1⟩ := adjust hu au hp
  obtain ⟨s, hs, hso, hbs, hsq, hs1⟩ := adjust hv bv hq
  exact ⟨r, s, hro, hso, har, hbs, duv.mono hr hs, hrp, hsq, hr1, hs1⟩

private def assemble (P : Prop) (u : X → Set I) : Set (IntervalFan X) :=
  {z | match z with
    | apex => P
    | point x t _ => t ∈ u x}

private theorem assemble_open {P : Prop} {u : X → Set I} {U : Set X} (hu : IsOpen U)
    (ho : ∀ x, IsOpen (u x)) (h₀ : ∀ x, 0 ∈ u x ↔ x ∈ U) (h₁ : ∀ x, 1 ∈ u x ↔ P) :
    IsOpen (assemble P u) := by
  refine open_iff.mpr ⟨?_, fun x ↦ ?_⟩
  · rwa [show vertex ⁻¹' assemble P u = U from Set.ext h₀]
  · suffices edge x ⁻¹' assemble P u = u x by rw [this]; exact ho x
    ext t
    by_cases ht : t = 1
    · subst t
      rw [mem_preimage, edge_one]
      exact (h₁ x).symm
    simp only [assemble, ne_eq, preimage_ofPred_eq, edge, mem_ofPred_eq, ht, ↓reduceDIte]

omit [TopologicalSpace X] in
private theorem assemble_sub {A : Set (IntervalFan X)} {u : X → Set I}
    (h : ∀ x, edge x ⁻¹' A ⊆ u x) : A ⊆ assemble (apex ∈ A) u := by
  rintro (_ | ⟨x, t, ht⟩) hz
  · exact hz
  exact h x (a := t) (by simpa [edge, ht] using hz)

/-- A normal base gives a normal interval fan. -/
theorem normal [NormalSpace X] : NormalSpace (IntervalFan X) := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, V, hu, hv, au, bv, duv⟩ := normal_separation (ha.preimage continuous_vertex)
    (hb.preimage continuous_vertex) (hd.preimage vertex)
  choose u v ou ov su sv duv' u₀ v₀ u₁ v₁ using fun x ↦ prescribed
    (ha.preimage (continuous_edge x)) (hb.preimage (continuous_edge x)) (hd.preimage (edge x))
    (show 0 ∈ edge x ⁻¹' A → x ∈ U from fun h ↦ au (by simpa using h))
    (show 0 ∈ edge x ⁻¹' B → x ∈ V from fun h ↦ bv (by simpa using h))
    (fun hx hy ↦ disjoint_left.mp duv hx hy)
  refine ⟨assemble (apex ∈ A) u, assemble (apex ∈ B) v,
    assemble_open hu ou u₀ (by simpa using u₁),
    assemble_open hv ov v₀ (by simpa using v₁), assemble_sub su, assemble_sub sv, ?_⟩
  apply disjoint_left.mpr
  rintro (_ | ⟨x, t, ht⟩) ha' hb'
  · exact disjoint_left.mp hd ha' hb'
  exact disjoint_left.mp (duv' x) (show t ∈ u x from ha') hb'


private def label (x : X) : IntervalFan X → X
  | apex => x
  | point y _ _ => y

private theorem label_cont (x : X) : ContinuousOn (label x) ({apex}ᶜ) := by
  rw [continuousOn_open_iff closed_apex.isOpen_compl]
  intro U hu
  refine open_iff.mpr ⟨?_, fun y ↦ ?_⟩
  · convert hu using 1
    ext y
    simp only [preimage_inter, preimage_compl, mem_inter_iff, mem_compl_iff, mem_preimage, vertex,
        mem_singleton_iff, reduceCtorEq, not_false_eq_true, label, true_and]
  · by_cases h : y ∈ U
    · convert (isClosed_singleton (x := (1 : I))).isOpen_compl using 1
      ext t
      by_cases ht : t = 1 <;> simp [edge, ht, label, h]
    convert (isOpen_empty (X := I)) using 1
    ext t
    by_cases ht : t = 1 <;> simp [edge, ht, label, h]

variable [TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace Y]

/-- Maps from locally path connected sources stay locally on one interval off the apex. -/
theorem local_edge {f : Y → IntervalFan X} (hf : Continuous f) {z : Y} {x : X}
    {t : I} {ht : t ≠ 1} (he : f z = point x t ht) :
    ∀ᶠ w in 𝓝 z, f w = edge x (height (f w)) := by
  let W := f ⁻¹' ({apex}ᶜ)
  have ho : IsOpen W := closed_apex.isOpen_compl.preimage hf
  have hz : z ∈ W := by simp only [preimage_compl, mem_compl_iff, mem_preimage, he,
      mem_singleton_iff, reduceCtorEq, not_false_eq_true, W]
  filter_upwards [(ho.pathComponentIn z).mem_nhds (mem_pathComponentIn_self hz)] with w hw
  have hj : JoinedIn W z w := hw
  have hl : ContinuousOn (label x ∘ f) W :=
    (label_cont x).comp hf.continuousOn (fun _ h ↦ h)
  have h := TotallyPathDisconnectedSpace.eq_of_joined _ _ (hj.map hl).joined
  simp only [comp_apply, he, label] at h
  cases e : f w with
  | apex => simp only [height, edge_one]
  | point y s hs =>
    rw [e] at h
    have : x = y := h
    subst y
    simp only [edge, height, hs, ↓reduceDIte]

/-- Project to one interval by sending the rest of the fan to its terminal point. -/
def project (x : X) : IntervalFan X → I := by
  classical
  exact fun p ↦ match p with
    | apex => 1
    | point y t _ => if y = x then t else 1

omit [TopologicalSpace X] [TotallyPathDisconnectedSpace X] in
private theorem project_edge (x y : X) (t : I) [Decidable (y = x)] :
    project x (edge y t) = if y = x then t else 1 := by
  by_cases h : y = x <;> by_cases ht : t = 1 <;> simp [project, edge, h, ht]

/-- Projecting to an interval preserves continuity for locally path connected domains. -/
theorem project_cont (x : X) {f : Y → IntervalFan X} (hf : Continuous f) :
    Continuous (project x ∘ f) := by
  classical
  rw [continuous_iff_continuousAt]
  intro z
  cases e : f z with
  | apex =>
    have h : Tendsto (height ∘ f) (𝓝 z) (𝓝 1) := by
      simpa only [comp_apply, height, e] using ((continuous_height.comp hf).tendsto z)
    have hu : Tendsto (project x ∘ f) (𝓝 z) (𝓝 1) := by
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le h tendsto_const_nhds ?_
        (fun w ↦ unitInterval.le_one _)
      intro w
      simp only [comp_apply]
      cases f w with
      | apex => exact le_rfl
      | point y t ht =>
        by_cases he : y = x
        · simp only [height, project, he, ↓reduceIte, Std.le_refl]
        simp only [project, height, ite_eq_right he]
        exact unitInterval.le_one t
    simpa only [ContinuousAt, comp_apply, project, e] using hu
  | point y t ht =>
    have hp : Continuous (fun s : I ↦ project x (edge y s)) := by
      by_cases he : y = x
      · simpa only [he, project_edge, ↓reduceIte] using (continuous_id' (X := I))
      simp only [project_edge, he, ↓reduceIte, continuous_const]
    refine (hp.comp (continuous_height.comp hf)).continuousAt.congr_of_eventuallyEq ?_
    filter_upwards [local_edge hf e] with w hw
    exact congrArg (project x) hw

/-- A self-map moving the apex must have a fixed point on the interval containing its image. -/
theorem fixedPointProperty : FixedPointProperty (IntervalFan X) := by
  classical
  have : CWComplexSpace I := CWManifolds.unitInterval_cwComplexSpace
  have : LocallyPathConnectedSpace I := CWComplexes.cw_locallyPathConnected
  constructor
  intro f hf
  cases he : f apex with
  | apex => exact ⟨apex, he⟩
  | point x t ht =>
    obtain ⟨s, hs⟩ := PolishSpaces.unitInterval_fixedPointProperty.out _
      (project_cont x (hf.comp (continuous_edge x)))
    change project x (f (edge x s)) = s at hs
    have hne : s ≠ 1 := by
      intro h
      subst s
      simp only [project, edge_one, he, ↓reduceIte, ht] at hs
    refine ⟨edge x s, ?_⟩
    cases h : f (edge x s) with
    | apex => simp only [project, h, Ne.symm hne] at hs
    | point y r hr =>
      by_cases hy : y = x
      · subst y
        simp only [project, h, ↓reduceIte] at hs
        subst r
        simp only [edge, hne, ↓reduceDIte]
      simp only [project, h, hy, ↓reduceIte, Ne.symm hne] at hs


private def slide (s : I) : IntervalFan X → IntervalFan X
  | apex => apex
  | point x t _ => edge x (max s t)

omit [TopologicalSpace X] [TotallyPathDisconnectedSpace X] in
private theorem slide_edge (s : I) (x : X) (t : I) :
    slide s (edge x t) = edge x (max s t) := by
  by_cases h : t = 1
  · subst t
    rw [max_eq_right (show s ≤ 1 from unitInterval.le_one s), edge_one]
    rfl
  simp only [edge, dite_eq_right h, slide]

omit [TotallyPathDisconnectedSpace X] in
private theorem invariant {U : Set (IntervalFan X)} (hu : IsOpen U) (ha : apex ∈ U) :
    ∀ᶠ z in 𝓝 apex, ∀ s, slide s z ∈ U := by
  let V := {z : IntervalFan X | height z ≠ 0 ∧ ∀ s, slide s z ∈ U}
  have ho : IsOpen V := by
    refine open_iff.mpr ⟨?_, fun x ↦ ?_⟩
    · convert (isOpen_empty (X := X)) using 1
      ext y
      simp only [height, ne_eq, Subtype.forall, mem_Icc, forall_and_index, preimage_ofPred_eq,
          vertex, not_true_eq_false, false_and, ofPred_false, mem_empty_iff_false, V]
    · have hr : Continuous (fun p : I × I ↦ edge x (max p.2 p.1)) :=
        (continuous_edge x).comp (continuous_snd.max continuous_fst)
      convert (isClosed_singleton (x := (0 : I))).isOpen_compl.inter
        (isClosedMap_fst_of_compactSpace _ (hu.isClosed_compl.preimage hr)).isOpen_compl using 1
      ext t
      simp only [ne_eq, Subtype.forall, mem_Icc, forall_and_index, preimage_ofPred_eq, height_edge,
          slide_edge, mem_ofPred_eq, preimage_compl, mem_inter_iff, mem_compl_iff,
          mem_singleton_iff, mem_image, mem_preimage, Prod.exists, exists_and_right,
          Subtype.exists, exists_eq_right, not_exists, not_not, V]
  filter_upwards [ho.mem_nhds (show apex ∈ V from ⟨one_ne_zero, fun _ ↦ ha⟩)] with p hp
  exact hp.2

private theorem slide_cont {f : Y → IntervalFan X} (hf : Continuous f) :
    Continuous (fun p : I × Y ↦ slide p.1 (f p.2)) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨s, z⟩
  cases he : f z with
  | apex =>
    rw [ContinuousAt, tendsto_def]
    intro U hu
    change U ∈ 𝓝 (slide s (f z)) at hu
    rw [he] at hu
    obtain ⟨V, hv, ho, ha⟩ := mem_nhds_iff.mp hu
    have ht : Tendsto (f ∘ Prod.snd) (𝓝 (s, z)) (𝓝 apex) := by
      simpa only [comp_apply, he] using (hf.comp (continuous_snd (X := I))).tendsto (s, z)
    filter_upwards [ht.eventually (invariant ho ha)] with p hp
    exact hv (hp p.1)
  | point x t ht =>
    have hs := (continuous_edge x).comp
      (continuous_fst.max (continuous_height.comp (hf.comp (continuous_snd (X := I)))))
    refine hs.continuousAt.congr_of_eventuallyEq ?_
    filter_upwards [(continuous_snd.tendsto (s, z)).eventually (local_edge hf he)] with p hp
    exact (congrArg (slide p.1) hp).trans (slide_edge _ _ _)

/-- Maps from locally path connected spaces contract by sliding towards the apex. -/
theorem nullhomotopic (f : C(Y, IntervalFan X)) : f.Nullhomotopic := by
  refine ⟨apex, ⟨⟨⟨_, slide_cont f.continuous⟩, ?_, ?_⟩⟩⟩
  · intro z
    change slide 0 (f z) = f z
    cases f z with
    | apex => rfl
    | point x t h =>
      rw [slide, max_eq_right (show 0 ≤ t from unitInterval.nonneg t)]
      simp only [edge, h, ↓reduceDIte]
  intro z
  change slide 1 (f z) = apex
  cases f z with
  | apex => rfl
  | point x t h =>
    rw [slide, max_eq_left (show t ≤ 1 from unitInterval.le_one t), edge_one]

private theorem sphere_lpc (n : ℕ) : LocallyPathConnectedSpace (EuclSphere n) := by
  let E := EuclideanSpace ℝ (Fin (n + 1))
  let D := ({(0 : E)}ᶜ : Set E)
  have ho : IsOpen D := isClosed_singleton.isOpen_compl
  have : LocallyPathConnectedSpace D := ho.locallyPathConnectedSpace
  have hn (z : D) : ‖z.val‖ ≠ 0 := norm_ne_zero_iff.mpr z.property
  let f : D → EuclSphere n := fun z ↦ ⟨‖z.val‖⁻¹ • z.val, by
    rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs, abs_inv,
      abs_of_nonneg (norm_nonneg _), inv_mul_cancel₀ (hn z)]⟩
  let g : EuclSphere n → D := fun z ↦ ⟨z.val, ne_zero_of_mem_unit_sphere z⟩
  have hf : Continuous f := ((continuous_subtypeVal.norm.inv₀ hn).smul
    continuous_subtypeVal).subtype_mk _
  have hg : Continuous g := continuous_subtypeVal.subtype_mk _
  have hi : LeftInverse f g := by
    intro z
    apply Subtype.ext
    simp only [mem_sphere_zero_iff_norm.mp z.property, inv_one, one_smul, g, f]
  have hq : IsQuotientMap f := by
    refine ⟨isCoinducing_iff.mpr ?_, hi.surjective⟩
    intro S
    refine ⟨fun h ↦ ?_, fun h ↦ h.preimage hf⟩
    simpa only [preimage_preimage, hi _, preimage_id'] using h.preimage hg
  exact hq.locallyPathConnectedSpace

/-- The fan over a totally path disconnected space is weakly contractible. -/
theorem weaklyContractible : LocalHomotopy.WeakContractible (IntervalFan X) := by
  refine ⟨inferInstance, fun n f ↦ ?_⟩
  have := sphere_lpc n
  exact nullhomotopic f

/-- The marked Balogh fan and a figure-eight have cancelling Euler characteristics. -/
theorem marked_sum : EulerCharacteristicZeroSpace
    (IntervalFan MarkedBalogh.Space ⊕ FigureEight) := by
  have : AcyclicSpace (IntervalFan MarkedBalogh.Space) :=
    LocalHomotopy.acyclic_of_weak weaklyContractible
  have : RationallyAcyclicSpace (IntervalFan MarkedBalogh.Space) :=
    CWComplexes.acyclic_rationallyAcyclic
  exact PointStar.figureEight_sum

end IntervalFan

end TopologyByExample
