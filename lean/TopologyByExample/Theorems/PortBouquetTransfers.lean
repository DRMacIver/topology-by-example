/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Theorems.SharpBouquetLaws
public import TopologyByExample.Theorems.SharpBouquetSeparation
public import TopologyByExample.Theorems.PortBouquetLaws
public import TopologyByExample.Theorems.PortBouquetSeparation
public import TopologyByExample.Theorems.WedgeOfCopiesTransfers

/-!
# Further transfer theorems for bouquets along ports

`SharpBouquet.Space B p₀ p₁ loose` and `PortBouquet.Space B p` are bouquets of copies of a model
`Y` indexed by the points of a base `B`. In the first the copies are attached to `B` with product
collars, in the second with the final topology. Here the separation axioms, countable tightness and
countable paracompactness of the bouquet are read off from the base.

## Main results

* `TopologyByExample.SharpBouquet.t25Space'`, `functionallyHausdorffSpace'`, `regularSpace'`,
  `completelyRegularSpace'`: separation axioms, for sharp and for loose bouquets.
* `TopologyByExample.SharpBouquet.countablyTightSpace`: countable tightness over a first
  countable model.
* `TopologyByExample.PortBouquet.t25Space`, `functionallyHausdorffSpace`,
  `countablyTightSpace`, `countablyParacompactSpace`: the same for the final topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-- Points with different images under a continuous map into a Urysohn space have
neighbourhoods with disjoint closures. -/
private theorem disjoint_closure_of_map {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T25Space Y] {f : X → Y} (hf : Continuous f) {x y : X} (h : f x ≠ f y) :
    Disjoint ((𝓝 x).lift' closure) ((𝓝 y).lift' closure) :=
  (tendsto_lift'_closure_nhds hf x).disjoint (disjoint_lift'_closure_nhds.mpr h)
    (tendsto_lift'_closure_nhds hf y)

/-- A space with a continuous injection into a Urysohn space is a Urysohn space. -/
private theorem t25_of_injective {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T25Space Y] {f : X → Y} (hi : Injective f) (hf : Continuous f) : T25Space X :=
  ⟨fun _ _ h ↦ disjoint_closure_of_map hf (hi.ne h)⟩

namespace SharpBouquet

open PortBouquet (Other)

variable {Y : Type} {P : Set Y} (B : Type*) (p₀ : P) (p₁ : Other p₀)

/-- The bouquet contains the shared ports, also over the empty base. -/
instance (loose : Bool) : Nonempty (Space B p₀ p₁ loose) := ⟨shared B p₀ p₁ loose p₁⟩

variable [TopologicalSpace Y] [TopologicalSpace B]

/-- The closed copy of a closed set without ports. -/
private theorem isClosed_copy_image {K : Set Y} (hK : IsClosed K)
    (hKP : ∀ y ∈ K, y ∉ P) (b : B) : IsClosed (copy B p₀ p₁ false b '' K) := by
  refine isClosed_of_subset_preimage_project B p₀ p₁ hK ?_ (fun h ↦ hKP _ h p₀.property)
    (fun r _ h ↦ hKP _ h r.point.property) fun d ↦ ?_
  · rintro _ ⟨z, hz, rfl⟩
    simpa using hz
  · have : copy B p₀ p₁ false d ⁻¹' (copy B p₀ p₁ false b '' K) = {z | d = b ∧ z ∈ K} := by
      ext z
      constructor
      · rintro ⟨k, hk, he⟩
        obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ false he (hKP k hk)
        exact ⟨rfl, hk⟩
      · rintro ⟨rfl, hz⟩
        exact ⟨z, hz, rfl⟩
    rw [this]
    exact isClosed_setOf_and hK

/-- The sharp bouquet over a Urysohn space is a Urysohn space. -/
private theorem t25_sharp [T25Space B] [T2Space Y] [RegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    T25Space (Space B p₀ p₁ false) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hproj : project B p₀ p₁ false x = project B p₀ p₁ false y
  swap
  · exact disjoint_closure_of_map (continuous_project B p₀ p₁ false) hproj
  have key {U V : Set (Space B p₀ p₁ false)} (hU : IsOpen U) (hV : IsOpen V) (hx : x ∈ U)
      (hy : y ∈ V) (h : Disjoint (closure U) (closure V)) :
      Disjoint ((𝓝 x).lift' closure) ((𝓝 y).lift' closure) :=
    disjoint_of_disjoint_of_mem h (mem_lift' (hU.mem_nhds hx)) (mem_lift' (hV.mem_nhds hy))
  rcases cases_point B p₀ p₁ false x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, z, hzP, rfl⟩
  · rcases cases_point B p₀ p₁ false y with ⟨c, rfl⟩ | ⟨r, rfl⟩ | ⟨c, w, hwP, rfl⟩
    · have hbc : b ≠ c := fun h ↦ hxy (h ▸ rfl)
      obtain ⟨U, hbU, hU, V, hcV, hV, hUV⟩ := exists_open_nhds_disjoint_closure hbc
      obtain ⟨K, hKo, hpK, hK⟩ := regular_shrink (hP (P \ {p₀.val}) sdiff_subset).isOpen_compl
        (show p₀.val ∈ (P \ {p₀.val})ᶜ from fun h ↦ h.2 rfl)
      have hKP : closure K ∩ P ⊆ {p₀.val} := fun u hu ↦ by_contra fun h ↦ hK hu.1 ⟨hu.2, h⟩
      have hKP' : K ∩ P ⊆ {p₀.val} := fun u hu ↦ hKP ⟨subset_closure hu.1, hu.2⟩
      refine key (isOpen_collar B p₀ p₁ false hKo hU hKP')
        (isOpen_collar B p₀ p₁ false hKo hV hKP')
        ⟨b, hbU, _, hpK, (copy_base _ _ _ _ _).symm⟩ ⟨c, hcV, _, hpK, (copy_base _ _ _ _ _).symm⟩
        (disjoint_left.mpr fun w hw hw' ↦ ?_)
      obtain ⟨d, hd, u, hu, rfl⟩ := closure_collar_subset B p₀ p₁ false hKP hP hw
      exact disjoint_left.mp hUV hd ((mem_collar_iff B p₀ p₁ false hKP).mp
        (closure_collar_subset B p₀ p₁ false hKP hP hw')).1
    · exact (r.ne (Subtype.ext (by simpa using hproj.symm))).elim
    · exact (hwP (by
        have : p₀.val = w := by simpa using hproj
        exact this ▸ p₀.property)).elim
  · exact (hxy (eq_shared_of_project_eq B p₀ p₁ false q (by simpa using hproj.symm)).symm).elim
  · have hy : ∃ c, y = copy B p₀ p₁ false c z := by
      rcases cases_point B p₀ p₁ false y with ⟨c, rfl⟩ | ⟨r, rfl⟩ | ⟨c, w, -, rfl⟩
      · exact ⟨c, by rw [show z = p₀.val by simpa using hproj, copy_base]⟩
      · exact (hzP (by
          rw [show z = r.point.val by simpa using hproj]
          exact r.point.property)).elim
      · exact ⟨c, by rw [show z = w by simpa using hproj]⟩
    obtain ⟨c, rfl⟩ := hy
    obtain ⟨K, hKo, hzK, hK⟩ := regular_shrink (hP P Subset.rfl).isOpen_compl
      (show z ∈ Pᶜ from hzP)
    have hKP : ∀ u ∈ K, u ∉ P := fun u hu ↦ hK (subset_closure hu)
    refine key (open_copy B p₀ p₁ false b hKo hKP) (open_copy B p₀ p₁ false c hKo hKP)
      ⟨z, hzK, rfl⟩ ⟨z, hzK, rfl⟩ (disjoint_left.mpr fun w hw hw' ↦ ?_)
    obtain ⟨u, hu, rfl⟩ := closure_minimal (image_mono subset_closure)
      (isClosed_copy_image B p₀ p₁ isClosed_closure (fun u hu ↦ hK hu) b) hw
    obtain ⟨v, -, he⟩ := closure_minimal (image_mono subset_closure)
      (isClosed_copy_image B p₀ p₁ isClosed_closure (fun u hu ↦ hK hu) c) hw'
    obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ false he.symm (hK hu)
    exact hxy rfl

/-- The identity from the loose bouquet to the sharp one. -/
private def tighten (x : Space B p₀ p₁ true) : Space B p₀ p₁ false := ⟨x.val⟩

/-- The sharp topology is coarser than the loose one. -/
private theorem continuous_tighten : Continuous (tighten B p₀ p₁) :=
  continuous_def.mpr fun _ hW ↦ ⟨hW.1, hW.2.1, fun q hq ↦ Or.inr
    ((hW.2.2 q hq).resolve_left fun h ↦ Bool.false_ne_true h.1)⟩

omit [TopologicalSpace Y] [TopologicalSpace B] in
private theorem injective_tighten : Injective (tighten B p₀ p₁) := fun x y h ↦ by
  cases x
  cases y
  cases h
  rfl

/-- The bouquet, sharp or loose, over a Urysohn space is a Urysohn space. -/
theorem t25Space' [T25Space B] [T2Space Y] [RegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s)
    (loose : Bool) : T25Space (Space B p₀ p₁ loose) := by
  have := t25_sharp B p₀ p₁ hP
  cases loose with
  | false => exact this
  | true => exact t25_of_injective (injective_tighten B p₀ p₁) (continuous_tighten B p₀ p₁)

/-- The bouquet, sharp or loose, over a functionally Hausdorff space is functionally Hausdorff. -/
theorem functionallyHausdorffSpace' [T35Space Y] [FunctionallyHausdorffSpace B]
    (hP : ∀ s ⊆ P, IsClosed s) (loose : Bool) :
    FunctionallyHausdorffSpace (Space B p₀ p₁ loose) := by
  have := functionallyHausdorffSpace B p₀ p₁ hP
  cases loose with
  | false => exact this
  | true => exact .of_injective_continuous (injective_tighten B p₀ p₁) (continuous_tighten B p₀ p₁)

/-- If the base is not functionally Hausdorff, neither is the bouquet. -/
theorem not_functionallyHausdorffSpace (loose : Bool) (h : ¬FunctionallyHausdorffSpace B) :
    ¬FunctionallyHausdorffSpace (Space B p₀ p₁ loose) := fun _ ↦
  h (.of_injective_continuous (injective_base B p₀ p₁ loose) (continuous_base B p₀ p₁ loose))

/-- A set which is open in the loose bouquet and misses the loose port is open in the sharp
bouquet. -/
private theorem isOpen_of_notMem {W : Set (Space B p₀ p₁ true)} (hW : IsOpen W)
    (h : shared B p₀ p₁ true p₁ ∉ W) : IsOpen (tighten B p₀ p₁ '' W) := by
  have he (x : Space B p₀ p₁ true) : tighten B p₀ p₁ x ∈ tighten B p₀ p₁ '' W ↔ x ∈ W :=
    (injective_tighten B p₀ p₁).mem_set_image
  refine ⟨fun b ↦ ?_, fun b hb ↦ ?_, fun q hq ↦ ?_⟩
  · convert hW.1 b using 1
    ext y
    exact he (copy B p₀ p₁ true b y)
  · obtain ⟨U, V, hU, hV, hp, hbV, hs⟩ := hW.2.1 b ((he (base B p₀ p₁ true b)).mp hb)
    exact ⟨U, V, hU, hV, hp, hbV, fun d hd y hy ↦ ⟨_, hs d hd y hy, rfl⟩⟩
  · have hq' := (he (shared B p₀ p₁ true q)).mp hq
    rcases hW.2.2 q hq' with ⟨-, rfl⟩ | ⟨U, hU, hqU, hs⟩
    · exact (h hq').elim
    · exact Or.inr ⟨U, hU, hqU, fun d y hy ↦ ⟨_, hs d y hy, rfl⟩⟩

/-- Open stars at the loose port, together with bounds for them. -/
private theorem exists_star_shrink [RegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s)
    {W : Set (Space B p₀ p₁ true)} (hW : IsOpen W) (h : shared B p₀ p₁ true p₁ ∈ W) :
    ∃ D : Set Y, IsClosed D ∧ D ∩ P ⊆ {p₁.point.val} ∧ ∃ U : B → Set Y,
      (∀ b, IsOpen (U b)) ∧ (∀ b, p₁.point.val ∈ U b) ∧ (∀ b, U b ⊆ D) ∧
      ∀ b, ∀ y ∈ U b, copy B p₀ p₁ true b y ∈ W := by
  obtain ⟨E, hEo, hpE, hE⟩ := regular_shrink (hP (P \ {p₁.point.val}) sdiff_subset).isOpen_compl
    (show p₁.point.val ∈ (P \ {p₁.point.val})ᶜ from fun h ↦ h.2 rfl)
  refine ⟨closure E, isClosed_closure, fun u hu ↦ by_contra fun h ↦ hE hu.1 ⟨hu.2, h⟩,
    fun b ↦ E ∩ copy B p₀ p₁ true b ⁻¹' W, fun b ↦ hEo.inter (hW.1 b), fun b ↦ ⟨hpE, ?_⟩,
    fun b ↦ inter_subset_left.trans subset_closure, fun b y hy ↦ hy.2⟩
  simpa using h

/-- A label function which vanishes off a closed set around the loose port is continuous on the
loose bouquet if it is continuous on every copy. -/
private theorem continuous_star_label {T : Type*} [TopologicalSpace T] {t : T} {s : T}
    {D : Set Y} (hD : IsClosed D) (hDP : D ∩ P ⊆ {p₁.point.val}) {φ : B → Y → T}
    (hφ : ∀ e, Continuous (φ e)) (hs : ∀ e, φ e p₁.point.val = s) (ht : ∀ e, ∀ y ∉ D, φ e y = t) :
    ∃ f : Space B p₀ p₁ true → T, Continuous f ∧ f (shared B p₀ p₁ true p₁) = s ∧
      ∀ e y, f (copy B p₀ p₁ true e y) = φ e y := by
  classical
  have hp₀ : p₀.val ∉ D := fun h ↦ p₁.ne (Subtype.ext (hDP ⟨h, p₀.property⟩).symm)
  have hq (q : Other p₀) (hne : q ≠ p₁) : q.point.val ∉ D := fun h ↦
    hne (PortBouquet.Other.ext_val p₀ (hDP ⟨h, q.point.property⟩))
  let c : Other p₀ → T := fun q ↦ if q = p₁ then s else t
  have h₁ : ∀ e, φ e p₀.val = (fun _ : B ↦ t) e := fun e ↦ ht e _ hp₀
  have h₂ : ∀ e q, φ e q.point.val = c q := fun e q ↦ by
    by_cases h : q = p₁
    · simp only [c, h, ↓reduceIte, hs]
    · simp only [c, h, ↓reduceIte, ht e _ (hq q h)]
  have hc := labelFun_copy B p₀ p₁ true h₁ h₂
  have hsh (q : Other p₀) : labelFun B p₀ p₁ true (fun _ ↦ t) c φ (shared B p₀ p₁ true q) =
      c q := rfl
  refine ⟨labelFun B p₀ p₁ true (fun _ ↦ t) c φ, continuous_def.mpr fun O hO ↦
    ⟨fun b ↦ ?_, fun b hb ↦ ?_, fun q hqO ↦ ?_⟩, by simp [hsh, c], hc⟩
  · convert hO.preimage (hφ b) using 1
    ext y
    rw [mem_preimage, mem_preimage, hc, mem_preimage]
  · refine ⟨Dᶜ, univ, hD.isOpen_compl, isOpen_univ, hp₀, trivial, fun d _ y hy ↦ ?_⟩
    rw [mem_preimage, hc, ht d y hy]
    rwa [← copy_base, mem_preimage, hc, h₁] at hb
  · by_cases h : q = p₁
    · exact Or.inl ⟨rfl, h⟩
    · refine Or.inr ⟨Dᶜ, hD.isOpen_compl, hq q h, fun d y hy ↦ ?_⟩
      rw [mem_preimage, hc, ht d y hy]
      rw [mem_preimage, hsh] at hqO
      simpa only [c, h, ↓reduceIte] using hqO

/-- Every neighbourhood of the loose port contains a closed neighbourhood. -/
private theorem exists_closed_star [Nonempty B] [RegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s)
    {W : Set (Space B p₀ p₁ true)} (hW : IsOpen W) (h : shared B p₀ p₁ true p₁ ∈ W) :
    ∃ O C, IsOpen O ∧ IsClosed C ∧ shared B p₀ p₁ true p₁ ∈ O ∧ O ⊆ C ∧ C ⊆ W := by
  obtain ⟨D, hD, hDP, U, hUo, hpU, hUD, hUW⟩ := exists_star_shrink B p₀ p₁ hP hW h
  choose V hVo hpV hV using fun b ↦ regular_shrink (hUo b) (hpU b)
  have hVD (b : B) : closure (V b) ⊆ D := (hV b).trans (hUD b)
  obtain ⟨f, hf, hfp, hfc⟩ := continuous_star_label B p₀ p₁ (t := False) (s := True) hD hDP
    (φ := fun b y ↦ y ∈ V b) (fun b ↦ continuous_Prop.mpr (hVo b))
    (fun b ↦ eq_true (hpV b)) fun b y hy ↦ eq_false fun h ↦ hy (hVD b (subset_closure h))
  obtain ⟨g, hg, hgp, hgc⟩ := continuous_star_label B p₀ p₁ (t := True) (s := False) hD hDP
    (φ := fun b y ↦ y ∉ closure (V b)) (fun b ↦ continuous_Prop.mpr isClosed_closure.isOpen_compl)
    (fun b ↦ eq_false (not_not.mpr (subset_closure (hpV b))))
    fun b y hy ↦ eq_true fun h ↦ hy (hVD b h)
  refine ⟨{x | f x}, {x | ¬g x}, continuous_Prop.mp hf,
    ⟨by convert continuous_Prop.mp hg using 1; ext x; simp⟩, by simp [hfp], fun x hx ↦ ?_,
    fun x hx ↦ ?_⟩ <;>
  · obtain ⟨b, y, rfl⟩ := exists_copy B p₀ p₁ true x
    rw [mem_ofPred_eq] at hx
    simp only [hfc, hgc, not_not] at hx
    first
      | exact hUW b _ (hV b hx)
      | exact mem_ofPred_eq ▸ (hgc b y).symm ▸ not_not.mpr (subset_closure hx)

/-- Over the empty base the bouquet is discrete. -/
private theorem discrete_of_isEmpty [IsEmpty B] (loose : Bool) :
    DiscreteTopology (Space B p₀ p₁ loose) :=
  discreteTopology_iff_forall_isOpen.mpr fun _ ↦ ⟨isEmptyElim, isEmptyElim,
    fun _ _ ↦ Or.inr ⟨univ, isOpen_univ, trivial, isEmptyElim⟩⟩

/-- Outside the loose port, neighbourhoods may be taken in the sharp topology. -/
private theorem exists_sharp_nhd (hP : ∀ s ⊆ P, IsClosed s) {W : Set (Space B p₀ p₁ true)}
    (hW : IsOpen W) {x : Space B p₀ p₁ true} (hx : x ∈ W) (hxp : x ≠ shared B p₀ p₁ true p₁) :
    ∃ O, IsOpen O ∧ tighten B p₀ p₁ x ∈ O ∧ tighten B p₀ p₁ ⁻¹' O ⊆ W := by
  have hc : IsClosed ({shared B p₀ p₁ true p₁} : Set (Space B p₀ p₁ true)) := by
    convert (hP {p₁.point.val} (singleton_subset_iff.mpr p₁.point.property)).preimage
      (continuous_project B p₀ p₁ true) using 1
    ext y
    exact ⟨fun h ↦ by simp [mem_singleton_iff.mp h],
      fun h ↦ eq_shared_of_project_eq B p₀ p₁ true p₁ h⟩
  refine ⟨_, isOpen_of_notMem B p₀ p₁ (hW.inter hc.isOpen_compl) fun h ↦ h.2 rfl,
    ⟨x, ⟨hx, hxp⟩, rfl⟩, ?_⟩
  rw [(injective_tighten B p₀ p₁).preimage_image]
  exact inter_subset_left

/-- The bouquet, sharp or loose, over a regular space is regular. -/
theorem regularSpace' [RegularSpace B] [RegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s)
    (loose : Bool) : RegularSpace (Space B p₀ p₁ loose) := by
  have := regularSpace B p₀ p₁ hP
  rcases isEmpty_or_nonempty B with _ | _
  · have := discrete_of_isEmpty B p₀ p₁ loose
    infer_instance
  cases loose with
  | false => exact this
  | true =>
    refine .of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
    obtain ⟨W, hWs, hW, hxW⟩ := mem_nhds_iff.mp hs
    by_cases hx : x = shared B p₀ p₁ true p₁
    · subst hx
      obtain ⟨O, C, hO, hC, hpO, hOC, hCW⟩ := exists_closed_star B p₀ p₁ hP hW hxW
      exact ⟨C, mem_of_superset (hO.mem_nhds hpO) hOC, hC, hCW.trans hWs⟩
    · obtain ⟨O, hO, hxO, hOW⟩ := exists_sharp_nhd B p₀ p₁ hP hW hxW hx
      obtain ⟨K, hK, hKc, hKO⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hxO)
      have ht := continuous_tighten B p₀ p₁
      exact ⟨_, ht.continuousAt.preimage_mem_nhds hK, hKc.preimage ht,
        (preimage_mono hKO).trans (hOW.trans hWs)⟩

/-- The bouquet, sharp or loose, over a completely regular space is completely regular. -/
theorem completelyRegularSpace' [CompletelyRegularSpace B] [CompletelyRegularSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) (loose : Bool) :
    CompletelyRegularSpace (Space B p₀ p₁ loose) := by
  rcases isEmpty_or_nonempty B with _ | _
  · have := discrete_of_isEmpty B p₀ p₁ loose
    infer_instance
  have := completelyRegularSpace B p₀ p₁ hP
  cases loose with
  | false => exact this
  | true =>
    refine ⟨fun x F hF hxF ↦ ?_⟩
    by_cases hx : x = shared B p₀ p₁ true p₁
    · subst hx
      obtain ⟨D, hD, hDP, U, hUo, hpU, hUD, hUW⟩ :=
        exists_star_shrink B p₀ p₁ hP hF.isOpen_compl hxF
      choose ψ hψ hψp hψ1 using fun b ↦ CompletelyRegularSpace.completely_regular p₁.point.val
        (U b)ᶜ (hUo b).isClosed_compl (not_not.mpr (hpU b))
      obtain ⟨f, hf, hfp, hfc⟩ := continuous_star_label B p₀ p₁ hD hDP hψ hψp
        fun b y hy ↦ hψ1 b fun h ↦ hy (hUD b h)
      refine ⟨f, hf, hfp, fun y hy ↦ ?_⟩
      obtain ⟨b, z, rfl⟩ := exists_copy B p₀ p₁ true y
      exact (hfc b z).trans (hψ1 b fun h ↦ hUW b z h hy)
    · obtain ⟨O, hO, hxO, hOW⟩ := exists_sharp_nhd B p₀ p₁ hP hF.isOpen_compl hxF hx
      obtain ⟨f, hf, hfx, hf1⟩ := CompletelyRegularSpace.completely_regular
        (tighten B p₀ p₁ x) Oᶜ hO.isClosed_compl (not_not.mpr hxO)
      exact ⟨_, hf.comp (continuous_tighten B p₀ p₁), hfx, fun y hy ↦ hf1 fun h ↦ hOW h hy⟩

/-- Over a regular model in which the attaching port is not isolated, the bouquet, sharp or loose,
is semiregular, whatever its base. -/
theorem semiregularSpace' [RegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s)
    (hp₀ : (𝓝[≠] p₀.val).NeBot) (loose : Bool) : SemiregularSpace (Space B p₀ p₁ loose) := by
  have := semiregularSpace B p₀ p₁ hP hp₀
  rcases isEmpty_or_nonempty B with _ | _
  · have := discrete_of_isEmpty B p₀ p₁ loose
    exact semiregularSpace_of_interior_closure fun x W hW hx ↦
      ⟨W, hW, hx, interior_subset.trans (isClosed_discrete W).closure_eq.subset⟩
  cases loose with
  | false => exact this
  | true =>
    refine semiregularSpace_of_interior_closure fun x W hW hxW ↦ ?_
    by_cases hx : x = shared B p₀ p₁ true p₁
    · subst hx
      obtain ⟨O, C, hO, hC, hpO, hOC, hCW⟩ := exists_closed_star B p₀ p₁ hP hW hxW
      exact ⟨O, hO, hpO, interior_subset.trans ((closure_minimal hOC hC).trans hCW)⟩
    · obtain ⟨O, hO, hxO, hOW⟩ := exists_sharp_nhd B p₀ p₁ hP hW hxW hx
      have hxY : project B p₀ p₁ true x ≠ p₁.point.val := fun h ↦
        hx (eq_shared_of_project_eq B p₀ p₁ true p₁ h)
      obtain ⟨E, hEo, hpE, hE⟩ : ∃ E : Set Y, IsOpen E ∧ p₁.point.val ∈ E ∧
          project B p₀ p₁ true x ∉ closure E := by
        have hc : IsClosed ({p₁.point.val} : Set Y) :=
          hP _ (singleton_subset_iff.mpr p₁.point.property)
        obtain ⟨G, hG, hxG, hGE⟩ := regular_shrink hc.isOpen_compl hxY
        refine ⟨(closure G)ᶜ, isClosed_closure.isOpen_compl, fun h ↦ hGE h rfl, fun h ↦ ?_⟩
        rw [closure_compl] at h
        exact h (interior_mono subset_closure (hG.interior_eq.symm ▸ hxG))
      have hπ := continuous_project B p₀ p₁ false
      have hG : IsOpen (O ∩ project B p₀ p₁ false ⁻¹' (closure E)ᶜ) :=
        hO.inter (isClosed_closure.isOpen_compl.preimage hπ)
      obtain ⟨V, hV, hxV, hVG⟩ :=
        SemiregularSpace.isTopologicalBasis.mem_nhds_iff.mp (hG.mem_nhds ⟨hxO, hE⟩)
      have ht := continuous_tighten B p₀ p₁
      have hVo : IsOpen V := hV ▸ isOpen_interior
      refine ⟨tighten B p₀ p₁ ⁻¹' V, hVo.preimage ht, hxV, fun w hw ↦ hOW (hVG ?_).1⟩
      have hsub : interior (closure (tighten B p₀ p₁ ⁻¹' V)) ⊆ tighten B p₀ p₁ ⁻¹' closure V :=
        interior_subset.trans (ht.closure_preimage_subset V)
      have hcl : closure V ⊆ project B p₀ p₁ false ⁻¹' Eᶜ :=
        closure_minimal (fun v hv h ↦ (hVG hv).2 (subset_closure h))
          (hEo.isClosed_compl.preimage hπ)
      rw [← hV]
      refine interior_maximal (image_subset_iff.mpr hsub)
        (isOpen_of_notMem B p₀ p₁ isOpen_interior fun h ↦ hcl (hsub h) ?_) ⟨w, hw, rfl⟩
      exact (project_shared B p₀ p₁ true p₁).symm ▸ hpE

/-- A closure point of the trace on one copy is in the closure of countably many points. -/
private theorem exists_countable_copy {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CountablyTightSpace Y] {f : Y → X} (hf : Continuous f) {A : Set X} {y : Y}
    (hy : y ∈ closure (f ⁻¹' A)) : ∃ C ⊆ A, C.Countable ∧ f y ∈ closure C := by
  obtain ⟨C, hCA, hC, hyC⟩ := CountablyTightSpace.out _ _ hy
  exact ⟨f '' C, image_subset_iff.mpr hCA, hC.image f,
    image_closure_subset_closure_image hf (mem_image_of_mem f hyC)⟩

/-- A first countable space is countably tight. -/
private theorem tight_of_firstCountable (X : Type*) [TopologicalSpace X]
    [FirstCountableTopology X] : CountablyTightSpace X where
  out A x hx := by
    obtain ⟨u, hu, hux⟩ := mem_closure_iff_seq_limit.mp hx
    exact ⟨range u, range_subset_iff.mpr hu, countable_range u,
      mem_closure_of_tendsto hux (.of_forall mem_range_self)⟩

/-- Countable tightness of the bouquet, sharp or loose, over a first countable model. -/
theorem countablyTightSpace [CountablyTightSpace B] [FirstCountableTopology Y]
    (hP : ∀ s ⊆ P, IsClosed s) (loose : Bool) :
    CountablyTightSpace (Space B p₀ p₁ loose) := by
  have := tight_of_firstCountable Y
  rcases isEmpty_or_nonempty B with _ | _
  · have := discrete_of_isEmpty B p₀ p₁ loose
    exact tight_of_firstCountable _
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hcopy : ∃ b y, x = copy B p₀ p₁ loose b y ∧ y ∈ closure (copy B p₀ p₁ loose b ⁻¹' A)
  · obtain ⟨b, y, rfl, hy⟩ := hcopy
    exact exists_countable_copy (continuous_copy B p₀ p₁ loose b) hy
  rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
  · obtain ⟨U, hU⟩ := (𝓝 p₀.val).exists_antitone_basis
    let T : ℕ → Set B := fun n ↦ {d | ∃ y ∈ U n, copy B p₀ p₁ loose d y ∈ A}
    have hT (n : ℕ) : b ∈ closure (T n) := by
      refine mem_closure_iff.mpr fun V hV hbV ↦ ?_
      have hO := isOpen_collar B p₀ p₁ loose (U := interior (U n) ∩ (P \ {p₀.val})ᶜ)
        (isOpen_interior.inter (hP _ sdiff_subset).isOpen_compl) hV
        fun z hz ↦ by_contra fun h ↦ hz.1.2 ⟨hz.2, h⟩
      obtain ⟨_, ⟨d, hd, y, hy, rfl⟩, hA⟩ := mem_closure_iff.mp hx _ hO
        ⟨b, hbV, p₀.val, ⟨mem_interior_iff_mem_nhds.mpr (hU.mem n), fun h ↦ h.2 rfl⟩,
          (copy_base _ _ _ _ _).symm⟩
      exact ⟨d, hd, y, interior_subset hy.1, hA⟩
    choose C hCT hC hbC using fun n ↦ CountablyTightSpace.out _ _ (hT n)
    choose y hyU hyA using fun n (d : C n) ↦ hCT n d.property
    have (n : ℕ) : Countable (C n) := (hC n).to_subtype
    refine ⟨range fun z : Σ n, C n ↦ copy B p₀ p₁ loose z.2.val (y z.1 z.2),
      range_subset_iff.mpr fun z ↦ hyA z.1 z.2, countable_range _, ?_⟩
    refine mem_closure_iff.mpr fun W hW hbW ↦ ?_
    obtain ⟨O, V, hO, hV, hpO, hbV, hs⟩ := hW.2.1 b hbW
    obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.mp (hO.mem_nhds hpO)
    obtain ⟨d, hdV, hd⟩ := mem_closure_iff.mp (hbC n) V hV hbV
    exact ⟨_, hs d hdV _ (hn (hyU n ⟨d, hd⟩)), ⟨n, d, hd⟩, rfl⟩
  · have hno (b : B) : q.point.val ∉ closure (copy B p₀ p₁ loose b ⁻¹' A) := fun h ↦
      hcopy ⟨b, _, (copy_shared B p₀ p₁ loose b q).symm, h⟩
    by_cases hl : loose = true ∧ q = p₁
    · obtain ⟨rfl, rfl⟩ := hl
      have hO := isOpen_star B p₀ q
        (U := fun b ↦ (closure (copy B p₀ q true b ⁻¹' A))ᶜ ∩ (P \ {q.point.val})ᶜ)
        (fun b ↦ isClosed_closure.isOpen_compl.inter (hP _ sdiff_subset).isOpen_compl)
        (fun b ↦ ⟨hno b, fun h ↦ h.2 rfl⟩)
        fun b z hz ↦ by_contra fun h ↦ hz.1.2 ⟨hz.2, h⟩
      obtain ⟨w, hw, hA⟩ := mem_closure_iff.mp hx _ hO (mem_insert _ _)
      obtain ⟨b⟩ := ‹Nonempty B›
      rcases hw with rfl | ⟨d, y, hy, rfl⟩
      · exact (hno b (subset_closure (by simpa using hA))).elim
      · exact (hy.1 (subset_closure hA)).elim
    · obtain ⟨U, hU⟩ := (𝓝 q.point.val).exists_antitone_basis
      have (n : ℕ) : ∃ a ∈ A, project B p₀ p₁ loose a ∈ U n := by
        obtain ⟨a, ha, hA⟩ := mem_closure_iff.mp hx _
          (isOpen_interior.preimage (continuous_project B p₀ p₁ loose))
          (show project B p₀ p₁ loose _ ∈ interior (U n) by
            simpa using mem_interior_iff_mem_nhds.mpr (hU.mem n))
        exact ⟨a, hA, interior_subset ha⟩
      choose a haA haU using this
      refine ⟨range a, range_subset_iff.mpr haA, countable_range a,
        mem_closure_iff.mpr fun W hW hqW ↦ ?_⟩
      obtain ⟨O, hO, hqO, hs⟩ := (hW.2.2 q hqW).resolve_left hl
      obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.mp (hO.mem_nhds hqO)
      refine ⟨a n, ?_, mem_range_self n⟩
      obtain ⟨d, y, he⟩ := exists_copy B p₀ p₁ loose (a n)
      have h := haU n
      rw [← he, project_copy] at h
      exact he ▸ hs d y (hn h)
  · refine (hcopy ⟨b, y, rfl, mem_closure_iff.mpr fun O hO hyO ↦ ?_⟩).elim
    obtain ⟨_, ⟨z, hz, rfl⟩, hA⟩ := mem_closure_iff.mp hx _ (open_copy B p₀ p₁ loose b
      (hO.inter (hP P Subset.rfl).isOpen_compl) fun _ h ↦ h.2) ⟨y, ⟨hyO, hyP⟩, rfl⟩
    exact ⟨z, hz.1, hA⟩

/-- Three separation axioms hold in a bouquet, sharp or loose, exactly when they hold in its
base. -/
theorem separation_transfers [T35Space Y] (hP : ∀ s ⊆ P, IsClosed s) (loose : Bool) :
    (T25Space B → T25Space (Space B p₀ p₁ loose)) ∧
    (T25Space (Space B p₀ p₁ loose) → T25Space B) ∧
    (RegularSpace B → RegularSpace (Space B p₀ p₁ loose)) ∧
    (RegularSpace (Space B p₀ p₁ loose) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Space B p₀ p₁ loose)) ∧
    (CompletelyRegularSpace (Space B p₀ p₁ loose) → CompletelyRegularSpace B) :=
  have he := (isClosedEmbedding_base B p₀ p₁ loose hP).isEmbedding
  ⟨fun _ ↦ t25Space' B p₀ p₁ hP loose, fun _ ↦ he.t25Space,
    fun _ ↦ regularSpace' B p₀ p₁ hP loose, fun _ ↦ he.isInducing.regularSpace,
    fun _ ↦ completelyRegularSpace' B p₀ p₁ hP loose, fun _ ↦ he.isInducing.completelyRegularSpace⟩

/-- Countable tightness holds in a bouquet, sharp or loose, exactly when it holds in its base, and
the base of a sequential or Fréchet–Urysohn bouquet has the same property. -/
theorem convergence_transfers [FirstCountableTopology Y] (hP : ∀ s ⊆ P, IsClosed s)
    (loose : Bool) :
    (CountablyTightSpace B → CountablyTightSpace (Space B p₀ p₁ loose)) ∧
    (CountablyTightSpace (Space B p₀ p₁ loose) → CountablyTightSpace B) ∧
    (FrechetUrysohnSpace (Space B p₀ p₁ loose) → FrechetUrysohnSpace B) ∧
    (SequentialSpace (Space B p₀ p₁ loose) → SequentialSpace B) :=
  have he := isClosedEmbedding_base B p₀ p₁ loose hP
  ⟨fun _ ↦ countablyTightSpace B p₀ p₁ hP loose,
    fun h ↦ by_contra fun hn ↦ TailCleanupMainClosures.not_countablyTightSpace_of_isInducing
      he.isInducing hn h,
    fun _ ↦ CorePowerTransfers.frechetUrysohnSpace_of_isInducing he.isInducing,
    fun _ ↦ he.sequentialSpace_domain⟩

/-- Functional separation, normality and paracompactness of a loose bouquet, and its
semiregularity. -/
theorem loose_transfers [T35Space Y] (hP : ∀ s ⊆ P, IsClosed s) (hp₀ : (𝓝[≠] p₀.val).NeBot) :
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Space B p₀ p₁ true)) ∧
    (FunctionallyHausdorffSpace (Space B p₀ p₁ true) → FunctionallyHausdorffSpace B) ∧
    (NormalSpace (Space B p₀ p₁ true) → NormalSpace B) ∧
    (ParacompactSpace (Space B p₀ p₁ true) → ParacompactSpace B) ∧
    SemiregularSpace (Space B p₀ p₁ true) :=
  have he := isClosedEmbedding_base B p₀ p₁ true hP
  ⟨fun _ ↦ functionallyHausdorffSpace' B p₀ p₁ hP true,
    fun h ↦ by_contra fun hn ↦ not_functionallyHausdorffSpace B p₀ p₁ true hn h,
    fun _ ↦ he.normalSpace, fun _ ↦ he.paracompactSpace, semiregularSpace' B p₀ p₁ hP hp₀ true⟩

end SharpBouquet

namespace PortAdjunction

variable {B Z : Type*} {Y : Type} {P : Set Y} {attach : B → P → Z}
  [TopologicalSpace Z] [TopologicalSpace Y]

local notation "W" => PortAdjunction B Z P attach

/-- The extension of a set of the spine by neighbourhoods of the ports attached to it. -/
private def fatten (D : P → Set Y) (s : Set Z) : Set W :=
  glueSet s fun b ↦ ⋃ p : P, ⋃ (_ : attach b p ∈ s), D p

private theorem isOpen_fatten {D : P → Set Y} (hDo : ∀ p, IsOpen (D p)) (hpD : ∀ p, p.val ∈ D p)
    (hD : ∀ p q y, y ∈ D p → y ∈ D q → p = q) {s : Set Z} (hs : IsOpen s) :
    IsOpen (fatten (attach := attach) D s) := by
  refine isOpen_glueSet hs (fun b ↦ isOpen_iUnion fun p ↦ isOpen_iUnion fun _ ↦ hDo p)
    fun b p ↦ ⟨fun h ↦ ?_, fun h ↦ mem_iUnion₂.mpr ⟨p, h, hpD p⟩⟩
  obtain ⟨q, hq, hpq⟩ := mem_iUnion₂.mp h
  exact hD _ _ _ (hpD p) hpq ▸ hq

omit [TopologicalSpace Z] [TopologicalSpace Y] in
private theorem inter_of_fatten {D E : P → Set Y} (hED : ∀ p, E p ⊆ D p)
    (hD : ∀ p q y, y ∈ D p → y ∈ D q → p = q) {s t : Set Z}
    (h : (fatten (attach := attach) E s ∩ fatten D t).Nonempty) : (s ∩ t).Nonempty := by
  obtain ⟨x, hs, ht⟩ := h
  cases x with
  | spine z => exact ⟨z, hs, ht⟩
  | bulk b y =>
    obtain ⟨p, hp, hyp⟩ := mem_iUnion₂.mp hs
    obtain ⟨q, hq, hyq⟩ := mem_iUnion₂.mp ht
    exact ⟨_, hp, hD _ _ _ (hED p hyp) hyq ▸ hq⟩

/-- Attaching paracompact Hausdorff copies along a closed discrete set preserves countable
paracompactness. -/
theorem countablyParacompactSpace [ParacompactSpace Y] [T2Space Y] [CountablyParacompactSpace Z]
    (hP : ∀ s ⊆ P, IsClosed s) : CountablyParacompactSpace W := by
  refine ⟨fun 𝒰 h𝒰c h𝒰 hcov ↦ ?_⟩
  obtain ⟨D, hDo, hpD, -, hDd⟩ := SharpBouquet.shrink_port_expansion (P := P) hP
  have hD (p q : P) (y : Y) (hp : y ∈ D p) (hq : y ∈ D q) : p = q := by
    by_contra h
    exact disjoint_left.mp (hDd.pairwiseDisjoint h) (subset_closure hp) (subset_closure hq)
  choose E hEo hpE hED using fun p ↦ SharpBouquet.regular_shrink (hDo p) (hpD p)
  have hED' (p : P) : E p ⊆ D p := subset_closure.trans (hED p)
  have hE (p q : P) (y : Y) (hp : y ∈ E p) (hq : y ∈ E q) : p = q :=
    hD p q y (hED' p hp) (hED' q hq)
  have hEc : IsClosed (⋃ p, closure (E p)) := by
    refine LocallyFinite.isClosed_iUnion (fun y ↦ ?_) fun p ↦ isClosed_closure
    obtain ⟨T, hT, hyT, hTd⟩ := hDd y
    refine ⟨T, hT.mem_nhds hyT, Subsingleton.finite fun p hp q hq ↦ hTd p q ?_ ?_⟩
    · obtain ⟨w, hw, hwT⟩ := hp
      exact ⟨w, hwT, subset_closure (hED p hw)⟩
    · obtain ⟨w, hw, hwT⟩ := hq
      exact ⟨w, hwT, subset_closure (hED q hw)⟩
  have hPo : IsOpen Pᶜ := (hP P Subset.rfl).isOpen_compl
  obtain ⟨𝒱, h𝒱o, h𝒱, h𝒱f, h𝒱𝒰⟩ := CountablyParacompactSpace.locallyFinite_refinement
    ((spine (attach := attach) ⁻¹' ·) '' 𝒰) (h𝒰c.image _)
    (forall_mem_image.mpr fun u hu ↦ (h𝒰 u hu).preimage continuous_spine)
    (eq_univ_of_forall fun z ↦ by
      obtain ⟨u, hu, hz⟩ := mem_sUnion.mp (hcov ▸ mem_univ (spine z))
      exact ⟨_, ⟨u, hu, rfl⟩, hz⟩)
  have hs (v : 𝒱) : ∃ u ∈ 𝒰, (v : Set Z) ⊆ spine (attach := attach) ⁻¹' u := by
    obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := h𝒱𝒰 v v.property
    exact ⟨u, hu, h⟩
  choose s hs𝒰 hs using hs
  let A : 𝒱 → Set W := fun v ↦ fatten E v ∩ s v
  have hAo (v : 𝒱) : IsOpen (A v) :=
    (isOpen_fatten hEo hpE hE (h𝒱o v v.property)).inter (h𝒰 _ (hs𝒰 v))
  have hnear (z : Z) : ∃ T, IsOpen T ∧ z ∈ T ∧ {v | (A v ∩ fatten D T).Nonempty}.Finite := by
    obtain ⟨T, hT, hf⟩ := h𝒱f z
    refine ⟨interior T, isOpen_interior, mem_interior_iff_mem_nhds.mpr hT, hf.subset fun v hv ↦ ?_⟩
    exact (inter_of_fatten hED' hD (hv.mono (inter_subset_inter_left _ inter_subset_left))).mono
      (inter_subset_inter_right _ interior_subset)
  have hAf : LocallyFinite A := fun x ↦ by
    cases x with
    | spine z =>
      obtain ⟨T, hT, hz, hf⟩ := hnear z
      exact ⟨_, (isOpen_fatten hDo hpD hD hT).mem_nhds hz, hf⟩
    | bulk b y =>
      by_cases hy : ∃ p, y.val ∈ D p
      · obtain ⟨p, hp⟩ := hy
        obtain ⟨T, hT, hz, hf⟩ := hnear (attach b p)
        exact ⟨_, (isOpen_fatten hDo hpD hD hT).mem_nhds (mem_iUnion₂.mpr ⟨p, hz, hp⟩), hf⟩
      · have hO := open_copy (attach := attach) b (hEc.isOpen_compl.inter hPo) fun _ h ↦ h.2
        refine ⟨_, hO.mem_nhds ⟨y, ⟨fun h ↦ hy ?_, y.property⟩, copy_nonport b y⟩,
          finite_empty.subset fun v hv ↦ ?_⟩
        · obtain ⟨p, hp⟩ := mem_iUnion.mp h
          exact ⟨p, hED p hp⟩
        · obtain ⟨_, ⟨hw, -⟩, w, hwE, rfl⟩ := hv
          rw [copy_nonport b (⟨w, hwE.2⟩ : ↥Pᶜ)] at hw
          obtain ⟨p, -, hp⟩ := mem_iUnion₂.mp hw
          exact hwE.1 (mem_iUnion.mpr ⟨p, subset_closure hp⟩)
  have := normalSpace_of_paracompactSpace_of_t2Space (X := Y)
  have hG (b : B) : ∃ G : Set Y, IsOpen G ∧ P ⊆ G ∧
      closure G ⊆ copy (attach := attach) b ⁻¹' ⋃ v, A v := by
    refine normal_exists_closure_subset (hP P Subset.rfl)
      ((isOpen_iUnion hAo).preimage (continuous_copy b)) fun p hp ↦ ?_
    rw [mem_preimage, copy_port b (⟨p, hp⟩ : P)]
    obtain ⟨v, hv, hz⟩ := mem_sUnion.mp (h𝒱 ▸ mem_univ (attach b ⟨p, hp⟩))
    exact mem_iUnion.mpr ⟨⟨v, hv⟩, hz, hs ⟨v, hv⟩ hz⟩
  choose G hGo hPG hGA using hG
  choose R hRo hRc hRf hRU using fun b ↦ precise_refinement
    (fun u : 𝒰 ↦ copy (attach := attach) b ⁻¹' u.val)
    (fun u ↦ (h𝒰 _ u.property).preimage (continuous_copy b))
    (by rw [← preimage_iUnion, ← sUnion_eq_iUnion, hcov, preimage_univ])
  let F : B × 𝒰 → Set W := fun i ↦ copy i.1 '' (R i.1 i.2 \ closure (G i.1))
  have hFP (i : B × 𝒰) : ∀ y ∈ R i.1 i.2 \ closure (G i.1), y ∉ P := fun y hy h ↦
    hy.2 (subset_closure (hPG _ h))
  have hFo (i : B × 𝒰) : IsOpen (F i) :=
    open_copy _ ((hRo _ _).sdiff isClosed_closure) (hFP i)
  have hFf : LocallyFinite F := fun x ↦ by
    cases x with
    | spine z =>
      refine ⟨glueSet univ G, (isOpen_glueSet isOpen_univ hGo fun b p ↦
        ⟨fun _ ↦ trivial, fun _ ↦ hPG b p.property⟩).mem_nhds trivial,
        finite_empty.subset fun i hi ↦ ?_⟩
      obtain ⟨_, ⟨y, hy, rfl⟩, hyG⟩ := hi
      rw [copy_nonport i.1 (⟨y, hFP i y hy⟩ : ↥Pᶜ)] at hyG
      exact hy.2 (subset_closure hyG)
    | bulk b y =>
      obtain ⟨T, hT, hf⟩ := hRf b y.val
      refine ⟨_, (open_copy (attach := attach) b (isOpen_interior.inter hPo)
        fun _ h ↦ h.2).mem_nhds ⟨y, ⟨mem_interior_iff_mem_nhds.mpr hT, y.property⟩,
          copy_nonport b y⟩, (hf.image (Prod.mk b)).subset ?_⟩
      rintro ⟨d, u⟩ ⟨_, ⟨w, hw, rfl⟩, t, ht, he⟩
      rw [copy_nonport b (⟨t, ht.2⟩ : ↥Pᶜ), copy_nonport d (⟨w, hFP (d, u) w hw⟩ : ↥Pᶜ)] at he
      cases he
      exact ⟨u, ⟨_, hw.1, interior_subset ht.1⟩, rfl⟩
  refine ⟨range (Sum.elim A F), ?_, ?_, (hAf.sumElim hFf).on_range, ?_⟩
  · rintro _ ⟨v | i, rfl⟩
    exacts [hAo v, hFo i]
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ ⋃ v, A v
    · obtain ⟨v, hv⟩ := mem_iUnion.mp hx
      exact ⟨_, ⟨Sum.inl v, rfl⟩, hv⟩
    · cases x with
      | spine z =>
        obtain ⟨v, hv, hz⟩ := mem_sUnion.mp (h𝒱 ▸ mem_univ z)
        exact (hx (mem_iUnion.mpr ⟨⟨v, hv⟩, hz, hs ⟨v, hv⟩ hz⟩)).elim
      | bulk b y =>
        obtain ⟨u, hu⟩ := mem_iUnion.mp (hRc b ▸ mem_univ y.val)
        refine ⟨_, ⟨Sum.inr (b, u), rfl⟩, y, ⟨hu, fun h ↦ hx ?_⟩, copy_nonport b y⟩
        have := hGA b h
        rwa [mem_preimage, copy_nonport b y] at this
  · rintro _ ⟨v | ⟨b, u⟩, rfl⟩
    · exact ⟨_, hs𝒰 v, inter_subset_right⟩
    · exact ⟨u, u.property, image_subset_iff.mpr fun y hy ↦ hRU b u hy.1⟩

end PortAdjunction

namespace PortBouquet

variable {Y : Type} {P : Set Y} (B : Type*) (p : P) [TopologicalSpace Y] [TopologicalSpace B]

/-- The identity from the bouquet with the final topology to the sharp one. -/
def toSharp (q : Other p) (x : Space B p) : SharpBouquet.Space B p q false := ⟨x⟩

omit [TopologicalSpace Y] [TopologicalSpace B] in
/-- The identity to the sharp bouquet does not change the underlying point. -/
theorem toSharp_val (q : Other p) (x : Space B p) : (toSharp B p q x).val = x := by
  rfl

/-- The identity to the sharp bouquet is continuous. -/
theorem continuous_toSharp (q : Other p) : Continuous (toSharp B p q) := by
  refine continuous_def.mpr fun W hW ↦ ⟨?_, hW.1⟩
  refine isOpen_sum_iff.mpr ⟨isOpen_iff_forall_mem_open.mpr fun b hb ↦ ?_, isOpen_discrete _⟩
  obtain ⟨U, V, -, hV, hpU, hbV, hs⟩ := hW.2.1 b hb
  refine ⟨V, fun d hd ↦ ?_, hV, hbV⟩
  have := hs d hd p.val hpU
  rwa [SharpBouquet.copy_base] at this

omit [TopologicalSpace Y] [TopologicalSpace B] in
/-- The identity to the sharp bouquet is injective. -/
theorem injective_toSharp (q : Other p) : Injective (toSharp B p q) := fun _ _ h ↦
  congrArg SharpBouquet.Space.val h

omit [TopologicalSpace Y] [TopologicalSpace B] in
/-- The identity to the sharp bouquet is surjective. -/
theorem surjective_toSharp (q : Other p) : Surjective (toSharp B p q) := fun x ↦ ⟨x.val, rfl⟩

/-- The bouquet with the final topology over a Urysohn space is a Urysohn space. -/
theorem t25Space [T25Space B] [T2Space Y] [RegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s)
    (q : Other p) : T25Space (Space B p) :=
  have := SharpBouquet.t25Space' B p q hP false
  t25_of_injective (injective_toSharp B p q) (continuous_toSharp B p q)

/-- The bouquet with the final topology over a functionally Hausdorff space is functionally
Hausdorff. -/
theorem functionallyHausdorffSpace [T35Space Y] [FunctionallyHausdorffSpace B]
    (hP : ∀ s ⊆ P, IsClosed s) (q : Other p) : FunctionallyHausdorffSpace (Space B p) :=
  have := SharpBouquet.functionallyHausdorffSpace' B p q hP false
  .of_injective_continuous (injective_toSharp B p q) (continuous_toSharp B p q)

/-- A set given by open sets of the copies around the attaching port is open. -/
private theorem isOpen_fan {V : Set B} (hV : IsOpen V) {K : B → Set Y} (hKo : ∀ e, IsOpen (K e))
    (hKP : ∀ e, K e ∩ P ⊆ {p.val}) (hpK : ∀ e ∈ V, p.val ∈ K e) :
    IsOpen (⋃ e ∈ V, copy B p e '' K e) := by
  refine ⟨?_, fun d ↦ ?_⟩
  · rw [preimage_spine_biUnion B p V K hKP]
    convert (IsOpenEmbedding.inl (Y := Other p)).isOpenMap V hV using 2
    ext e
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, hpK e h⟩⟩
  · rw [show PortAdjunction.copy d = copy B p d from rfl, preimage_copy_biUnion B p V K hKP]
    exact isOpen_setOf_and (hKo d)

/-- A set given by open sets of the copies around a shared port is open. -/
private theorem isOpen_star [Nonempty B] (q : Other p) {K : B → Set Y} (hKo : ∀ e, IsOpen (K e))
    (hKP : ∀ e, K e ∩ P ⊆ {q.point.val}) (hqK : ∀ e, q.point.val ∈ K e) :
    IsOpen (⋃ e, copy B p e '' K e) := by
  refine ⟨?_, fun d ↦ ?_⟩
  · rw [preimage_spine_iUnion B p q K hKP hqK]
    rw [← image_singleton]
    exact IsOpenEmbedding.inr.isOpenMap _ (isOpen_discrete {q})
  · rw [show PortAdjunction.copy d = copy B p d from rfl, preimage_copy_iUnion B p q K hKP hqK]
    exact hKo d

/-- Countable tightness of the bouquet with the final topology. -/
theorem countablyTightSpace [Nonempty B] [CountablyTightSpace B] [CountablyTightSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) : CountablyTightSpace (Space B p) := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hcopy : ∃ b y, x = copy B p b y ∧ y ∈ closure (copy B p b ⁻¹' A)
  · obtain ⟨b, y, rfl, hy⟩ := hcopy
    exact SharpBouquet.exists_countable_copy (PortAdjunction.continuous_copy b) hy
  have hO (r : P) (b : B) : IsOpen ((closure (copy B p b ⁻¹' A))ᶜ ∩ (P \ {r.val})ᶜ) :=
    isClosed_closure.isOpen_compl.inter (hP _ sdiff_subset).isOpen_compl
  have hOP (r : P) (b : B) : (closure (copy B p b ⁻¹' A))ᶜ ∩ (P \ {r.val})ᶜ ∩ P ⊆ {r.val} :=
    fun z hz ↦ by_contra fun h ↦ hz.1.2 ⟨hz.2, h⟩
  obtain ⟨b, y, rfl⟩ := exists_copy B p x
  rcases copy_cases B p b y with ⟨rfl, he⟩ | ⟨q, rfl, he⟩ | ⟨hy, -⟩
  · let T : Set B := {d | p.val ∈ closure (copy B p d ⁻¹' A)}
    have hbT : b ∈ closure T := by
      refine mem_closure_iff.mpr fun V hV hbV ↦ ?_
      by_contra hne
      have hVT : ∀ d ∈ V, p.val ∉ closure (copy B p d ⁻¹' A) := fun d hd h ↦ hne ⟨d, hd, h⟩
      obtain ⟨w, hw, hA⟩ := mem_closure_iff.mp hx _ (isOpen_fan B p hV (hO p) (hOP p)
        fun d hd ↦ ⟨hVT d hd, fun h ↦ h.2 rfl⟩)
        (mem_iUnion₂.mpr ⟨b, hbV, _, ⟨hVT b hbV, fun h ↦ h.2 rfl⟩, rfl⟩)
      obtain ⟨d, -, z, hz, rfl⟩ := mem_iUnion₂.mp hw
      exact hz.1 (subset_closure hA)
    obtain ⟨C, hCT, hC, hbC⟩ := CountablyTightSpace.out _ _ hbT
    choose D hDA hD hdD using fun d : C ↦ SharpBouquet.exists_countable_copy
      (PortAdjunction.continuous_copy (attach := attach B p) d.val) (hCT d.property)
    have := hC.to_subtype
    refine ⟨⋃ d, D d, iUnion_subset hDA, countable_iUnion hD, ?_⟩
    have hsub : base B p '' C ⊆ closure (⋃ d, D d) := by
      rintro _ ⟨d, hd, rfl⟩
      rw [← copy_base]
      exact closure_mono (subset_iUnion D ⟨d, hd⟩) (hdD ⟨d, hd⟩)
    rw [he]
    exact closure_minimal hsub isClosed_closure (image_closure_subset_closure_image
      (isClosedEmbedding_base B p hP).continuous (mem_image_of_mem _ hbC))
  · have hno (d : B) : q.point.val ∉ closure (copy B p d ⁻¹' A) := fun h ↦
      hcopy ⟨d, _, he.trans (copy_shared B p d q).symm, h⟩
    obtain ⟨w, hw, hA⟩ := mem_closure_iff.mp hx _ (isOpen_star B p q (hO q.point) (hOP q.point)
      fun d ↦ ⟨hno d, fun h ↦ h.2 rfl⟩) (mem_iUnion.mpr ⟨b, _, ⟨hno b, fun h ↦ h.2 rfl⟩, rfl⟩)
    obtain ⟨d, z, hz, rfl⟩ := mem_iUnion.mp hw
    exact (hz.1 (subset_closure hA)).elim
  · refine (hcopy ⟨b, y, rfl, mem_closure_iff.mpr fun O hO hyO ↦ ?_⟩).elim
    obtain ⟨_, ⟨z, hz, rfl⟩, hA⟩ := mem_closure_iff.mp hx _ (PortAdjunction.open_copy b
      (hO.inter (hP P Subset.rfl).isOpen_compl) fun _ h ↦ h.2) ⟨y, ⟨hyO, hy⟩, rfl⟩
    exact ⟨z, hz.1, hA⟩

/-- Over a base which is not discrete the bouquet with the final topology is not a
Fréchet–Urysohn space. -/
theorem not_frechetUrysohnSpace_of_not_discrete [T1Space B] [T1Space Y]
    (hP : ∀ s ⊆ P, IsClosed s) (hn : (𝓝[≠] p.val).NeBot) (h : ¬DiscreteTopology B) :
    ¬FrechetUrysohnSpace (Space B p) := fun hF ↦ by
  have := (isClosedEmbedding_base B p hP).isInducing.frechetUrysohnSpace
  obtain ⟨b, hb⟩ : ∃ b : B, ¬IsOpen {b} := by
    by_contra! h'
    exact h (discreteTopology_iff_isOpen_singleton.mpr h')
  have hc : b ∈ closure ({b}ᶜ : Set B) := by
    by_contra h'
    rw [closure_compl, mem_compl_iff, not_not] at h'
    exact hb (subset_interior_iff_isOpen.mp (singleton_subset_iff.mpr h'))
  obtain ⟨u, hu, hub⟩ := mem_closure_iff_seq_limit.mp hc
  exact not_frechetUrysohnSpace B p hP hn hub hu hF

/-- The bouquet with the final topology over paracompact Hausdorff copies is countably
paracompact exactly when its base is. -/
theorem countablyParacompactSpace_iff [ParacompactSpace Y] [T2Space Y]
    (hP : ∀ s ⊆ P, IsClosed s) :
    CountablyParacompactSpace (Space B p) ↔ CountablyParacompactSpace B := by
  refine ⟨fun _ ↦ (isClosedEmbedding_base B p hP).countablyParacompactSpace, fun _ ↦ ?_⟩
  have : CountablyParacompactSpace (B ⊕ Other p) :=
    countablyParacompactSpace_sum_iff.mpr ⟨‹_›, inferInstance⟩
  exact PortAdjunction.countablyParacompactSpace hP

/-- Separation axioms of a bouquet with the final topology are those of its base, and the bouquet
is semiregular. -/
theorem separation_transfers [Nonempty B] [T35Space Y] [ParacompactSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) (q : Other p) (hn : ∀ r : P, (𝓝[≠] r.val).NeBot) :
    (T2Space B → T2Space (Space B p)) ∧
    (T25Space B → T25Space (Space B p)) ∧ (T25Space (Space B p) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Space B p)) ∧
    (FunctionallyHausdorffSpace (Space B p) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (Space B p)) ∧ (RegularSpace (Space B p) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Space B p)) ∧
    (CompletelyRegularSpace (Space B p) → CompletelyRegularSpace B) ∧
    (NormalSpace (Space B p) → NormalSpace B) ∧
    (ParacompactSpace (Space B p) → ParacompactSpace B) ∧ SemiregularSpace (Space B p) :=
  have he := isClosedEmbedding_base B p hP
  ⟨fun _ ↦ t2Space B p hP, fun _ ↦ t25Space B p hP q, fun _ ↦ he.isEmbedding.t25Space,
    fun _ ↦ functionallyHausdorffSpace B p hP q,
    fun h ↦ by_contra fun hn ↦ not_functionallyHausdorffSpace B p hP hn h,
    fun _ ↦ regularSpace B p hP, fun _ ↦ he.isInducing.regularSpace,
    fun _ ↦ completelyRegularSpace B p hP, fun _ ↦ he.isInducing.completelyRegularSpace,
    fun _ ↦ he.normalSpace, fun _ ↦ he.paracompactSpace, semiregularSpace B p hP hn⟩

/-- Convergence in a bouquet with the final topology. -/
theorem convergence_transfers [Nonempty B] [T1Space Y] [FirstCountableTopology Y]
    (hP : ∀ s ⊆ P, IsClosed s) (hn : (𝓝[≠] p.val).NeBot) :
    (CountablyTightSpace B → CountablyTightSpace (Space B p)) ∧
    (CountablyTightSpace (Space B p) → CountablyTightSpace B) ∧
    (SequentialSpace B → SequentialSpace (Space B p)) ∧
    (SequentialSpace (Space B p) → SequentialSpace B) ∧
    (T1Space B → FrechetUrysohnSpace (Space B p) → DiscreteTopology B) :=
  have he := isClosedEmbedding_base B p hP
  have := SharpBouquet.tight_of_firstCountable Y
  ⟨fun _ ↦ countablyTightSpace B p hP,
    fun h ↦ by_contra fun hn ↦ TailCleanupMainClosures.not_countablyTightSpace_of_isInducing
      he.isInducing hn h, fun _ ↦ sequentialSpace B p, fun _ ↦ he.sequentialSpace_domain,
    fun _ h ↦ by_contra fun hd ↦ not_frechetUrysohnSpace_of_not_discrete B p hP hn hd h⟩

/-- Covering properties of a bouquet with the final topology are those of its base. -/
theorem covering_transfers [Nonempty B] [MetrizableSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    (MetacompactSpace B → MetacompactSpace (Space B p)) ∧
    (MetacompactSpace (Space B p) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Space B p)) ∧
    (CountablyMetacompactSpace (Space B p) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace B → CountablyParacompactSpace (Space B p)) ∧
    (CountablyParacompactSpace (Space B p) → CountablyParacompactSpace B) :=
  have : ParacompactSpace Y := paracompactSpace_of_pseudoMetrizableSpace
  ⟨(metacompactSpace_iff B p hP).mpr, (metacompactSpace_iff B p hP).mp,
    (countablyMetacompactSpace_iff B p hP).mpr, (countablyMetacompactSpace_iff B p hP).mp,
    (countablyParacompactSpace_iff B p hP).mpr, (countablyParacompactSpace_iff B p hP).mp⟩

end PortBouquet

end TopologyByExample
