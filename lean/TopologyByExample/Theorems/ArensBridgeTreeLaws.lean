/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArensBridgeTree
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.WedgeOfCopiesTransfers
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Connectedness, coverings and sequences in trees of Arens bridges

Let `T` be the tree of Arens bridges over a space `B` for an ultrafilter `𝒰` on `I` without finite
members. We show which properties `T` has, and which of them it inherits from `B`.

## Main results

* `TopologyByExample.ArensTree.Space.stronglyConnectedSpace`, `biconnectedSpace`: `T` is strongly
  connected, and biconnected if `B` is totally disconnected.
* `not_isTotallyDisconnected_compl`: a set whose roots are few is not a dispersion set of `T`.
* `metacompactSpace_iff`, `countablyMetacompactSpace_iff`, `anticompactSpace_iff`,
  `sequentiallyDiscreteSpace_iff`, `countablyTightSpace_iff`: `T` has these properties if and only
  if `B` has them, for countable `I` in the last case.
* `isMeagre_univ`: `T` is meagre.
* `countable_of_ccc`, `countable_of_lindelofSpace`: chains of open sets and closed discrete sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ArensTree.Space

open ArensBridge.Space (left right lim iso mid)

variable {I : Type} {𝒰 : Ultrafilter I} {bare : Bool} {B : Type*} [TopologicalSpace B]

/-! ### Connectedness -/

/-- A clopen set of the bridge contains both corners or none. -/
theorem left_mem_iff {A : Set Z} (hA : IsClopen A) : left ∈ A ↔ right ∈ A := by
  classical
  have hf : Continuous fun z ↦ if z ∈ A then (1 : ℝ) else 0 := continuous_const.if (fun z hz ↦ by
    have : z ∈ frontier A := hz
    rw [hA.frontier_eq] at this
    exact this.elim) continuous_const
  have h := ArensBridge.Space.apply_left_eq_apply_right hf
  by_cases h₁ : left ∈ A <;> by_cases h₂ : right ∈ A <;> simp_all

omit [TopologicalSpace B] in
/-- The isolated points of the copies are not bare. -/
theorem not_bare_iso (w : Space 𝒰 bare B) (i : I) (t : Fin 5) (n k j : ℕ) :
    ¬Bare 𝒰 bare B (row 𝒰 bare B w i (iso t n k j)) := by
  rintro ⟨-, v, i', n', k', h⟩
  cases (row_match (fun h ↦ by cases h) h).2.2

/-- A property that is closed in the values along the copies holds at every vertex if it holds at
all vertices that are not bare. -/
theorem mem_of_not_bare {F : Set (Space 𝒰 bare B)} (hF : IsClosed F)
    (h : ∀ w, ¬Bare 𝒰 bare B w → w ∈ F) (w : Space 𝒰 bare B) : w ∈ F := by
  by_cases hw : Bare 𝒰 bare B w
  · obtain ⟨-, v, i, n, k, rfl⟩ := hw
    by_contra hn
    obtain ⟨j, hj⟩ := (ArensBridge.Space.isClosed_iff.mp (hF.preimage (continuous_row v i))
      (lim 2 n k) hn).exists
    exact hj 4 (by decide) (h _ (not_bare_iso _ _ _ _ _ _))
  · exact h w hw

/-- The tree is strongly connected. -/
instance stronglyConnectedSpace : StronglyConnectedSpace (Space 𝒰 bare B) where
  apply_eq_apply f := by
    have hlim (w : Space 𝒰 bare B) (hw : ¬Bare 𝒰 bare B w) :
        Tendsto (fun i ↦ f (apex 𝒰 bare B i)) 𝒰 (𝓝 (f w)) := by
      have h : Tendsto (fun i ↦ f (row 𝒰 bare B w i left)) 𝒰 (𝓝 (f w)) := by
        refine tendsto_nhds.mpr fun O hO hx ↦ ?_
        exact (isOpen_iff.mp (hO.preimage f.continuous)).2.2 w hx hw
      refine h.congr fun i ↦ ?_
      have := ArensBridge.Space.apply_left_eq_apply_right
        (f.continuous.comp (continuous_row w i))
      simpa only [Function.comp_apply, row_right] using this
    obtain ⟨i⟩ : Nonempty I := 𝒰.neBot.nonempty
    have hb : ¬Bare 𝒰 bare B (apex 𝒰 bare B i) := by
      rintro ⟨-, v, j, n, k, h⟩
      rw [row_ne _ _ _ _ _ fun h ↦ by cases h] at h
      exact apex_ne_child _ _ _ _ _ _ _ h
    have key (w : Space 𝒰 bare B) : f w = f (apex 𝒰 bare B i) :=
      mem_of_not_bare (F := {w | f w = f (apex 𝒰 bare B i)})
        (isClosed_eq f.continuous continuous_const)
        (fun w hw ↦ tendsto_nhds_unique (hlim w hw) (hlim _ hb)) w
    exact fun x y ↦ (key x).trans (key y).symm

instance : PreconnectedSpace (Space 𝒰 bare B) := StronglyConnectedSpace.preconnectedSpace

/-- The index of the apex below a vertex, if there is one. -/
noncomputable def root (x : Space 𝒰 bare B) : Option I :=
  vertexRec (motive := fun _ ↦ Option I) some (fun _ ↦ none) (fun _ _ _ r ↦ r) x

omit [TopologicalSpace B] in
theorem root_row (w : Space 𝒰 bare B) (i : I) {z : Z} (h : z ≠ right) :
    root (row 𝒰 bare B w i z) = root w := by
  rw [row_ne _ _ _ _ _ h]
  rfl

/-- The vertices above almost all apexes form a connected set. -/
theorem isPreconnected_root {J : Set I} (hJ : J ∈ 𝒰) :
    IsPreconnected {x : Space 𝒰 bare B | ∃ i ∈ J, root x = some i} := by
  set S := {x : Space 𝒰 bare B | ∃ i ∈ J, root x = some i}
  rw [isPreconnected_iff_preconnectedSpace]
  have hsub {w : Space 𝒰 bare B} (hw : w ∈ S) {i : I} (hi : i ∈ J) (z : Z) :
      row 𝒰 bare B w i z ∈ S := by
    by_cases h : z = right
    · subst h
      rw [row_right]
      exact ⟨i, hi, rfl⟩
    · change ∃ _, _
      rw [root_row _ _ h]
      exact hw
  have visit {V : Set S} (hV : IsClopen V) (w : S) (hw : w ∈ V) (hb : ¬Bare 𝒰 bare B w.val) :
      {i | ∃ hi : apex 𝒰 bare B i ∈ S, (⟨_, hi⟩ : S) ∈ V} ∈ 𝒰 := by
    obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp hV.isOpen
    have hwO : w.val ∈ O := show w ∈ Subtype.val ⁻¹' O by rwa [he]
    refine mem_of_superset (𝒰.inter_mem hJ (hO.2.2 w.val hwO hb)) ?_
    rintro i ⟨hi, hp⟩
    let f (z : Z) : S := ⟨row 𝒰 bare B w.val i z, hsub w.property hi z⟩
    have hf : Continuous f := (continuous_row w.val i).subtype_mk _
    have hfl : f left ∈ V := by rw [← he]; exact hp
    have hfr : f right ∈ V := (left_mem_iff (hV.preimage hf)).mp hfl
    have e : f right = ⟨apex 𝒰 bare B i, ⟨i, hi, rfl⟩⟩ := Subtype.ext (row_right _ _ _ w.val _)
    exact ⟨⟨i, hi, rfl⟩, e ▸ hfr⟩
  have visit' {V : Set S} (hV : IsClopen V) (hne : V.Nonempty) :
      {i | ∃ hi : apex 𝒰 bare B i ∈ S, (⟨_, hi⟩ : S) ∈ V} ∈ 𝒰 := by
    obtain ⟨w, hw⟩ := hne
    by_cases hb : Bare 𝒰 bare B w.val
    · obtain ⟨-, v, i, n, k, e⟩ := hb
      obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp hV.isOpen
      have hwO : row 𝒰 bare B v i (lim 2 n k) ∈ O := by
        rw [← e]
        exact show w ∈ Subtype.val ⁻¹' O by rwa [he]
      have hroot (z : Z) (hz : z ≠ right) : row 𝒰 bare B v i z ∈ S := by
        change ∃ _, _
        rw [root_row _ _ hz, ← root_row v i (z := lim 2 n k) fun h ↦ (by cases h), ← e]
        exact w.property
      obtain ⟨j, hj⟩ := (ArensBridge.Space.isOpen_iff.mp (hO.preimage (continuous_row v i))
        (lim 2 n k) hwO).exists
      refine visit hV ⟨_, hroot (iso 4 n k j) fun h ↦ by cases h⟩ ?_ (not_bare_iso _ _ _ _ _ _)
      rw [← he]
      exact hj 4 (by decide)
    · exact visit hV w hw hb
  apply preconnectedSpace_iff_clopen.mpr
  intro V hV
  by_contra! hn
  obtain ⟨i, ⟨_, hi⟩, ⟨_, hi'⟩⟩ := 𝒰.nonempty_of_mem
    (𝒰.inter_mem (visit' hV hn.1) (visit' hV.compl (Set.nonempty_compl.mpr hn.2)))
  exact hi' hi

/-- A set that has points above only few apexes does not disconnect the tree totally. -/
theorem not_isTotallyDisconnected_compl (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) {D : Set (Space 𝒰 bare B)}
    (hD : {i | ∀ x ∈ D, root x ≠ some i} ∈ 𝒰) : ¬IsTotallyDisconnected Dᶜ := by
  intro h
  obtain ⟨i, hi⟩ := 𝒰.nonempty_of_mem hD
  obtain ⟨j, hj, hji⟩ := 𝒰.nonempty_of_mem (𝒰.inter_mem hD (h𝒰 i))
  refine hji (apex_injective 𝒰 bare B (h _ ?_ (isPreconnected_root hD) ⟨j, hj, rfl⟩ ⟨i, hi, rfl⟩))
  rintro x ⟨k, hk, hx⟩ hxD
  exact hk x hxD hx

/-- The tree has no dispersion point. -/
theorem not_hasDispersionPoint (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) :
    ¬HasDispersionPoint (Space 𝒰 bare B) := fun h ↦ by
  obtain ⟨p, hp⟩ := h.exists_point
  refine not_isTotallyDisconnected_compl h𝒰 ?_ hp
  by_cases hr : ∃ i, root p = some i
  · obtain ⟨i, hi⟩ := hr
    refine mem_of_superset (h𝒰 i) fun j hj x hx e ↦ hj ?_
    obtain rfl : x = p := hx
    exact Option.some.inj (e.symm.trans hi)
  · exact univ_mem' fun i x hx e ↦ hr ⟨i, (show x = p from hx) ▸ e⟩

/-! ### Totally disconnected parts -/

/-- The function that hands on the value of a vertex to the copies whose apex is removed, and is
given by the rule `g` on the other copies. -/
noncomputable def read {T : Type*} (D : Set I) (φ : B → T) (a : I → T)
    (g : Space 𝒰 bare B → I → Z → T) : Space 𝒰 bare B → T := by
  classical
  exact lift φ a fun w i v z ↦ if i ∈ D then v else g w i z

omit [TopologicalSpace B] in
theorem read_row {T : Type*} {D : Set I} {φ : B → T} {a : I → T}
    {g : Space 𝒰 bare B → I → Z → T} (w : Space 𝒰 bare B) {i : I} (hi : i ∈ D) {z : Z}
    (hz : z ≠ right) : read D φ a g (row 𝒰 bare B w i z) = read D φ a g w := by
  rw [row_ne _ _ _ _ _ hz]
  exact ite_eq_left hi

omit [TopologicalSpace B] in
theorem read_row' {T : Type*} {D : Set I} {φ : B → T} {a : I → T}
    {g : Space 𝒰 bare B → I → Z → T} (hq : ∀ w i, g w i right = a i)
    (w : Space 𝒰 bare B) {i : I} (hi : i ∉ D) (z : Z) :
    read D φ a g (row 𝒰 bare B w i z) = g w i z := by
  by_cases hz : z = right
  · subst hz
    rw [row_right, hq]
    rfl
  · rw [row_ne _ _ _ _ _ hz]
    exact ite_eq_right hi

theorem read_continuousOn {T : Type*} [TopologicalSpace T] {D : Set I} (hD : D ∈ 𝒰)
    {φ : B → T} (hφ : Continuous φ) (a : I → T) (g : Space 𝒰 bare B → I → Z → T)
    (hg : ∀ w i, Continuous (g w i)) (hq : ∀ w i, g w i right = a i) :
    ContinuousOn (read D φ a g) (apex 𝒰 bare B '' D)ᶜ := by
  classical
  apply (continuousOn_open_iff (isClosed_apex D).isOpen_compl).mpr
  intro V hV
  have hchild (w : Space 𝒰 bare B) (i : I) {z : Z} (hz : z ≠ right) :
      row 𝒰 bare B w i z ∈ (apex 𝒰 bare B '' D)ᶜ := by
    rintro ⟨j, _, h⟩
    rw [row_ne _ _ _ _ _ hz] at h
    exact apex_ne_child _ _ _ _ _ _ _ h
  refine isOpen_iff.mpr ⟨?_, fun w i ↦ ?_, fun w hw _ ↦ ?_⟩
  · convert hV.preimage hφ using 1
    ext b
    exact and_iff_right fun ⟨j, _, h⟩ ↦ apex_ne_base _ _ _ _ _ h
  · by_cases hi : i ∈ D
    · have hpre : row 𝒰 bare B w i ⁻¹' ((apex 𝒰 bare B '' D)ᶜ ∩ read D φ a g ⁻¹' V) =
          if read D φ a g w ∈ V then {right}ᶜ else ∅ := by
        ext z
        by_cases hz : z = right
        · subst hz
          refine iff_of_false (fun h ↦ h.1 ?_) ?_
          · rw [row_right]
            exact mem_image_of_mem _ hi
          · split <;> simp
        · rw [mem_preimage, mem_inter_iff, and_iff_right (hchild w i hz), mem_preimage,
            read_row w hi hz]
          split <;> simp_all
      rw [hpre]
      split
      · exact isOpen_compl_singleton
      · exact isOpen_empty
    · convert hV.preimage (hg w i) using 1
      ext z
      have hz : row 𝒰 bare B w i z ∈ (apex 𝒰 bare B '' D)ᶜ := by
        by_cases hz : z = right
        · subst hz
          rw [row_right]
          exact fun h ↦ hi ((apex_injective _ _ _).mem_set_image.mp h)
        · exact hchild w i hz
      rw [mem_preimage, mem_inter_iff, and_iff_right hz, mem_preimage, read_row' hq w hi]
      rfl
  · refine mem_of_superset hD fun i hi ↦ ⟨hchild w i left_ne_right, ?_⟩
    rw [mem_preimage, read_row w hi left_ne_right]
    exact hw.2

private theorem lift_eq_of_isPreconnected {T : Type*} [TopologicalSpace T]
    [TotallyDisconnectedSpace T] {D : Set I} (hD : D ∈ 𝒰) {C : Set (Space 𝒰 bare B)}
    (hsub : C ⊆ (apex 𝒰 bare B '' D)ᶜ) (hc : IsPreconnected C) {φ : B → T} (hφ : Continuous φ)
    (a : I → T) {x y : Space 𝒰 bare B} (hx : x ∈ C) (hy : y ∈ C) :
    read D φ a (fun _ i _ ↦ a i) x = read D φ a (fun _ i _ ↦ a i) y := by
  have hcont := read_continuousOn (bare := bare) hD hφ a (fun _ i _ ↦ a i)
    (fun _ _ ↦ continuous_const) (fun _ _ ↦ rfl)
  exact (hc.image _ (hcont.mono hsub)).subsingleton (mem_image_of_mem _ hx)
    (mem_image_of_mem _ hy)

/-- Without almost all apexes the tree over a totally disconnected space is totally
disconnected. -/
theorem isTotallyDisconnected_compl_apex (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) [TotallyDisconnectedSpace B]
    {D : Set I} (hD : D ∈ 𝒰) : IsTotallyDisconnected (apex 𝒰 bare B '' D)ᶜ := by
  classical
  intro C hsub hc
  have zero {φ : B → Z} (hφ : Continuous φ) (a : I → Z) {x y : Space 𝒰 bare B} (hx : x ∈ C)
      (hy : y ∈ C) := lift_eq_of_isPreconnected hD hsub hc hφ a hx hy
  suffices ∀ x ∈ C, ∀ y ∈ C, depth y ≤ depth x → x = y by
    intro x hx y hy
    rcases le_total (depth y) (depth x) with h | h
    · exact this x hx y hy h
    · exact (this y hy x hx h).symm
  intro x hx y hy hd
  rcases cases_vertex x with ⟨j, rfl⟩ | ⟨b, rfl⟩ | ⟨v, j, u, hu, rfl⟩
  · have h := zero (φ := fun _ : B ↦ right) continuous_const
      (fun i ↦ if i = j then left else right) hx hy
    change (if j = j then left else right) = _ at h
    rw [ite_eq_left rfl] at h
    rcases cases_vertex y with ⟨k, rfl⟩ | ⟨b, rfl⟩ | ⟨w, i, z, hz, rfl⟩
    · change left = if k = j then left else right at h
      by_cases hk : k = j
      · rw [hk]
      · rw [ite_eq_right hk] at h
        exact (left_ne_right h).elim
    · exact (left_ne_right h).elim
    · rw [depth_row _ _ hz] at hd
      exact (Nat.not_succ_le_zero _ hd).elim
  · rcases cases_vertex y with ⟨k, rfl⟩ | ⟨c, rfl⟩ | ⟨w, i, z, hz, rfl⟩
    · have h := zero (φ := fun _ : B ↦ left) continuous_const (fun _ ↦ right) hx hy
      exact (left_ne_right h).elim
    · exact congrArg _
        (lift_eq_of_isPreconnected hD hsub hc (continuous_id : Continuous (id : B → B))
          (fun _ ↦ b) hx hy)
    · rw [depth_row _ _ hz] at hd
      exact (Nat.not_succ_le_zero _ hd).elim
  · let D' := D ∩ {j}ᶜ
    have hD' : D' ∈ 𝒰 := 𝒰.inter_mem hD (h𝒰 j)
    have hjD : j ∉ D' := fun h ↦ h.2 rfl
    let g (w : Space 𝒰 bare B) (i : I) (z : Z) := if w = v ∧ i = j then z else right
    let f := read D' (fun _ : B ↦ right) (fun _ ↦ right) g
    have hgr (w i) : g w i right = right := by simp only [g, ite_self]
    have hcont : ContinuousOn f (apex 𝒰 bare B '' D')ᶜ := by
      refine read_continuousOn hD' continuous_const _ _ (fun w i ↦ ?_) hgr
      by_cases h : w = v ∧ i = j
      · simp only [g, ite_eq_left h]
        exact continuous_id
      · simp only [g, ite_eq_right h]
        exact continuous_const
    have step (w : Space 𝒰 bare B) (i : I) {z : Z} (hz : z ≠ right) :
        f (row 𝒰 bare B w i z) = if i ∈ D' then f w else g w i z := by
      by_cases h : i ∈ D'
      · rw [ite_eq_left h]
        exact read_row w h hz
      · rw [ite_eq_right h]
        exact read_row' hgr w h z
    have hsmall (w : Space 𝒰 bare B) (h : depth w ≤ depth v) : f w = right := by
      induction w with
      | apex _ => rfl
      | base _ => rfl
      | child w i z ih =>
        rw [depth_child] at h
        have hw : ¬(w = v ∧ i = j) := fun he ↦ by rw [he.1] at h; omega
        rw [← row_ne _ _ _ _ _ z.property, step _ _ z.property, ih (by omega)]
        simp only [g, ite_eq_right hw, ite_self]
    have hsub' : C ⊆ (apex 𝒰 bare B '' D')ᶜ :=
      hsub.trans (compl_subset_compl.mpr (image_mono inter_subset_left))
    have he : f y = u := by
      have he' : f y = f (row 𝒰 bare B v j u) := (hc.image f (hcont.mono hsub')).subsingleton
        (mem_image_of_mem f hy) (mem_image_of_mem f hx)
      rw [he', step _ _ hu, ite_eq_right hjD]
      simp only [g, and_self, ite_true]
    rcases cases_vertex y with ⟨k, rfl⟩ | ⟨c, rfl⟩ | ⟨w, i, z, hz, rfl⟩
    · exact (hu he.symm).elim
    · exact (hu he.symm).elim
    · rw [depth_row _ _ hz, depth_row _ _ hu] at hd
      rw [step _ _ hz, hsmall w (by omega)] at he
      by_cases h : w = v ∧ i = j
      · obtain ⟨rfl, rfl⟩ := h
        simp only [ite_eq_right hjD, g, and_self, ite_true] at he
        rw [he]
      · simp only [g, ite_eq_right h, ite_self] at he
        exact (hu he.symm).elim

/-- The tree over a totally disconnected space is biconnected. -/
theorem biconnectedSpace (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) [TotallyDisconnectedSpace B] :
    BiconnectedSpace (Space 𝒰 bare B) where
  partition_subsingleton S T hS hT hd _ := by
    have large {C : Set (Space 𝒰 bare B)} (hc : IsPreconnected C) (hn : ¬C.Subsingleton) :
        {i | apex 𝒰 bare B i ∈ C} ∈ 𝒰 := by
      by_contra h
      refine hn (isTotallyDisconnected_compl_apex h𝒰 (Ultrafilter.compl_mem_iff_notMem.mpr h) C
        ?_ hc)
      rintro _ ha ⟨i, hi, rfl⟩
      exact hi ha
    by_contra! h
    obtain ⟨i, hi, hi'⟩ := 𝒰.nonempty_of_mem (𝒰.inter_mem
      (large hS h.1.not_subsingleton) (large hT h.2.not_subsingleton))
    exact disjoint_left.mp hd hi hi'

/-- If there are countably many apexes, they form a dispersion set of the tree over a totally
disconnected space. -/
theorem hasCountableDispersionSet [Countable I] (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰)
    [TotallyDisconnectedSpace B] : HasCountableDispersionSet (Space 𝒰 bare B) :=
  ⟨_, (to_countable univ).image _, isTotallyDisconnected_compl_apex h𝒰 univ_mem⟩

/-! ### Covers -/

/-- Open covers of the tree have point-finite refinements with the same index set, if this is true
for their traces on the base. -/
theorem exists_refinement {J : Type*} {P : J → Set (Space 𝒰 bare B)} (hP : ∀ j, IsOpen (P j))
    (hcov : ∀ x, ∃ j, x ∈ P j) {ψ : J → Set B} (hψ : ∀ j, IsOpen (ψ j))
    (hψP : ∀ j, ψ j ⊆ base 𝒰 bare B ⁻¹' P j) (hψf : ∀ b, {j | b ∈ ψ j}.Finite)
    (hψc : ∀ b, ∃ j, b ∈ ψ j) :
    ∃ V : J → Set (Space 𝒰 bare B), (∀ j, IsOpen (V j)) ∧ (∀ x, ∃ j, x ∈ V j) ∧
      (∀ j, V j ⊆ P j) ∧ ∀ x, {j | x ∈ V j}.Finite := by
  classical
  choose e he using hcov
  let Good (w : Space 𝒰 bare B) (i : I) (s : Set J) : Prop :=
    s.Finite ∧ s.Nonempty ∧ ∀ j ∈ s, row 𝒰 bare B w i left ∈ P j
  let cl (w : Space 𝒰 bare B) (i : I) (s : Set J) : Set J :=
    if Good w i s then s else {e (row 𝒰 bare B w i left)}
  have hcl (w i s) : Good w i (cl w i s) := by
    by_cases h : Good w i s
    · simp only [cl, ite_eq_left h]
      exact h
    · simp only [cl, ite_eq_right h]
      exact ⟨Set.finite_singleton _, singleton_nonempty _, fun j hj ↦ (show j = _ from hj) ▸ he _⟩
  have hcolour (w : Space 𝒰 bare B) (i : I) (s : Set J) :=
    ArensBridge.Space.exists_colour (P := fun j ↦ row 𝒰 bare B w i ⁻¹' P j)
      (fun j ↦ (hP j).preimage (continuous_row w i)) (fun z ↦ ⟨_, he (row 𝒰 bare B w i z)⟩)
      (hcl w i s).1 (hcl w i s).2.1 (hcl w i s).2.2
      (Set.finite_singleton (e (apex 𝒰 bare B i))) (singleton_nonempty _)
      (fun j hj ↦ by
        rw [show j = _ from hj, mem_preimage, row_right]
        exact he _)
  choose κ hκo hκf hκn hκP hκl hκr using hcolour
  let c := lift (𝒰 := 𝒰) (bare := bare) (fun b ↦ {j | b ∈ ψ j}) (fun i ↦ {e (apex 𝒰 bare B i)}) κ
  have hrow (w i z) : c (row 𝒰 bare B w i z) = κ w i (c w) z := lift_row _ _ _ hκr w i z
  have hall (x : Space 𝒰 bare B) : (c x).Finite ∧ (c x).Nonempty ∧ ∀ j ∈ c x, x ∈ P j := by
    rcases cases_vertex x with ⟨i, rfl⟩ | ⟨b, rfl⟩ | ⟨w, i, z, _, rfl⟩
    · exact ⟨Set.finite_singleton _, singleton_nonempty _, fun j hj ↦
        (show j = _ from hj) ▸ he _⟩
    · exact ⟨hψf b, hψc b, fun j hj ↦ hψP j hj⟩
    · rw [hrow]
      exact ⟨hκf _ _ _ _, hκn _ _ _ _, hκP _ _ _ _⟩
  refine ⟨fun j ↦ {x | j ∈ c x}, fun j ↦ isOpen_iff.mpr ⟨hψ j, fun w i ↦ ?_, fun w hw hb ↦ ?_⟩,
    fun x ↦ (hall x).2.1, fun j x hx ↦ (hall x).2.2 j hx, fun x ↦ (hall x).1⟩
  · convert hκo w i (c w) j using 1
    ext z
    change j ∈ c (row 𝒰 bare B w i z) ↔ _
    rw [hrow]
    rfl
  · have hgood : ∀ᶠ i in 𝒰, ∀ j ∈ c w, row 𝒰 bare B w i left ∈ P j :=
      (eventually_all_finite (hall w).1).mpr fun j hj ↦
        (isOpen_iff.mp (hP j)).2.2 w ((hall w).2.2 j hj) hb
    filter_upwards [hgood] with i hi
    rw [hrow, hκl]
    simp only [cl, ite_eq_left (show Good w i (c w) from ⟨(hall w).1, (hall w).2.1, hi⟩)]
    exact hw

omit [TopologicalSpace B] in
/-- A point-finite open refinement of an indexed cover can be indexed by the same set. -/
private theorem index_refinement {X : Type*} [TopologicalSpace X] {ι : Type*} {u : ι → Set X}
    (h : ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ w ∈ range u, v ⊆ w) :
    ∃ v : ι → Set X, (∀ i, IsOpen (v i)) ∧ (∀ i, v i ⊆ u i) ∧ (∀ x, {i | x ∈ v i}.Finite) ∧
      ∀ x, ∃ i, x ∈ v i := by
  obtain ⟨𝒱, ho, hcov, hf, hr⟩ := h
  have hi (v : 𝒱) : ∃ i, v.val ⊆ u i := by
    obtain ⟨_, ⟨i, rfl⟩, h⟩ := hr _ v.property
    exact ⟨i, h⟩
  choose i hi using hi
  refine ⟨fun j ↦ ⋃ (v : 𝒱) (_ : i v = j), v.val,
    fun j ↦ isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ ho _ v.property,
    fun j ↦ iUnion₂_subset fun v h ↦ h ▸ hi v, fun x ↦ ?_, fun x ↦ ?_⟩
  · refine ((hf x).image i).subset fun j hj ↦ ?_
    obtain ⟨v, hv, hx⟩ := mem_iUnion₂.mp hj
    exact ⟨v, hx, hv⟩
  · obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x)
    exact ⟨i ⟨v, hv⟩, mem_iUnion₂.mpr ⟨⟨v, hv⟩, rfl, hx⟩⟩

private theorem refine_cover {P : Set (Set (Space 𝒰 bare B))} (hP : ∀ u ∈ P, IsOpen u)
    (hcov : ⋃₀ P = univ)
    (h : ∃ V : Set (Set B), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set B)}.Finite) ∧
        ∀ v ∈ V, ∃ w ∈ range fun u : P ↦ base 𝒰 bare B ⁻¹' u.val, v ⊆ w) :
    ∃ V : Set (Set (Space 𝒰 bare B)), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set (Space 𝒰 bare B))}.Finite) ∧
        ∀ v ∈ V, ∃ u ∈ P, v ⊆ u := by
  obtain ⟨ψ, h₁, h₂, h₃, h₄⟩ := index_refinement h
  obtain ⟨V, hVo, hVc, hVP, hVf⟩ := exists_refinement (P := fun u : P ↦ u.val)
    (fun u ↦ hP _ u.property) (fun x ↦ by
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x)
      exact ⟨⟨u, hu⟩, hx⟩) h₁ h₂ h₃ h₄
  refine ⟨range V, forall_mem_range.mpr hVo, ?_, fun x ↦ ?_, forall_mem_range.mpr fun u ↦
    ⟨u.val, u.property, hVP u⟩⟩
  · rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hVc x)
  · refine ((hVf x).image fun u ↦ (⟨V u, mem_range_self u⟩ : range V)).subset ?_
    rintro ⟨_, u, rfl⟩ hu
    exact ⟨u, hu, rfl⟩

/-- The tree is metacompact if and only if the base is. -/
theorem metacompactSpace_iff : MetacompactSpace (Space 𝒰 bare B) ↔ MetacompactSpace B := by
  refine ⟨fun _ ↦ (isClosedEmbedding_base (𝒰 := 𝒰) (bare := bare)).metacompactSpace,
    fun _ ↦ ⟨fun P hP hcov ↦ ?_⟩⟩
  refine refine_cover hP hcov (MetacompactSpace.pointFinite_refinement _
    (forall_mem_range.mpr fun u ↦ (hP _ u.property).preimage continuous_base) ?_)
  rw [sUnion_range, ← preimage_iUnion, ← sUnion_eq_iUnion, hcov, preimage_univ]

/-- The tree is countably metacompact if and only if the base is. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (Space 𝒰 bare B) ↔ CountablyMetacompactSpace B := by
  refine ⟨fun _ ↦ (isClosedEmbedding_base (𝒰 := 𝒰) (bare := bare)).countablyMetacompactSpace,
    fun _ ↦ ⟨fun P hPc hP hcov ↦ ?_⟩⟩
  have := hPc.to_subtype
  refine refine_cover hP hcov (CountablyMetacompactSpace.pointFinite_refinement _
    (countable_range _)
    (forall_mem_range.mpr fun u ↦ (hP _ u.property).preimage continuous_base) ?_)
  rw [sUnion_range, ← preimage_iUnion, ← sUnion_eq_iUnion, hcov, preimage_univ]

/-! ### Closed discrete sets -/

omit [TopologicalSpace B] in
theorem row_eq_row_left {v w : Space 𝒰 bare B} {i j : I} {z : Z}
    (h : row 𝒰 bare B v i left = row 𝒰 bare B w j z) : v = w ∧ i = j :=
  ⟨(row_match left_ne_right h).1, (row_match left_ne_right h).2.1⟩

theorem finite_notMem (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) {s : Set I} (hs : s.Finite) : s ∉ 𝒰 := by
  refine Ultrafilter.compl_mem_iff_notMem.mp ?_
  have : sᶜ = ⋂ i ∈ s, {i}ᶜ := by
    ext i
    simp only [mem_compl_iff, mem_iInter, mem_singleton_iff]
    exact ⟨fun h j hj e ↦ h (e ▸ hj), fun h hi ↦ h i hi rfl⟩
  rw [this]
  exact (Filter.biInter_mem hs).mpr fun i _ ↦ h𝒰 i

/-- Every infinite set of vertices contains an infinite set that lies in the base or has only
closed subsets. -/
theorem exists_closed_discrete (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) {S : Set (Space 𝒰 bare B)}
    (hS : S.Infinite) :
    (S ∩ range (base 𝒰 bare B)).Infinite ∨ ∃ S' ⊆ S, S'.Infinite ∧ ∀ s ⊆ S', IsClosed s := by
  by_cases hb : (S ∩ range (base 𝒰 bare B)).Infinite
  · exact Or.inl hb
  refine Or.inr ?_
  by_cases ha : (S ∩ range (apex 𝒰 bare B)).Infinite
  · refine ⟨_, inter_subset_left, ha, fun s hs ↦ ?_⟩
    exact image_preimage_eq_of_subset (fun x hx ↦ (hs hx).2) ▸
      isClosed_apex (apex 𝒰 bare B ⁻¹' s)
  by_cases hr : ∃ w i, (row 𝒰 bare B w i ⁻¹' S).Infinite
  · obtain ⟨w, i, h⟩ := hr
    obtain ⟨S', hS', hi, hc⟩ := ArensBridge.Space.exists_closed_discrete h
    refine ⟨row 𝒰 bare B w i '' S', image_subset_iff.mpr hS',
      hi.image (row_injective w i).injOn, fun s hs ↦ ?_⟩
    rw [← image_preimage_eq_of_subset (hs.trans (image_subset_range _ _))]
    refine (isClosedEmbedding_row h𝒰 w i).isClosedMap _ (hc _ fun z hz ↦ ?_)
    exact (row_injective w i).mem_set_image.mp (hs hz)
  let S₀ := {x ∈ S | x ∉ range (base 𝒰 bare B) ∧ x ∉ range (apex 𝒰 bare B)}
  have hS₀ : S₀.Infinite := fun h ↦ hS ((h.union ((not_infinite.mp hb).union
    (not_infinite.mp ha))).subset fun x hx ↦ by
      by_cases h₁ : x ∈ range (base 𝒰 bare B)
      · exact Or.inr (Or.inl ⟨hx, h₁⟩)
      by_cases h₂ : x ∈ range (apex 𝒰 bare B)
      · exact Or.inr (Or.inr ⟨hx, h₂⟩)
      · exact Or.inl ⟨hx, h₁, h₂⟩)
  -- a subset that contains only few left corners at each vertex has closed subsets
  have key {S' : Set (Space 𝒰 bare B)} (hS' : S' ⊆ S₀)
      (hl : ∀ w, {i | row 𝒰 bare B w i left ∈ S'} ∉ 𝒰) (s) (hs : s ⊆ S') : IsClosed s := by
    refine isClosed_of_rows (fun b h ↦ (hS' (hs h)).2.1 ⟨b, rfl⟩) (fun w i ↦ ?_)
      fun w h ↦ hl w (mem_of_superset h fun i hi ↦ hs hi)
    have hf : (row 𝒰 bare B w i ⁻¹' S).Finite := not_infinite.mp fun h ↦ hr ⟨w, i, h⟩
    exact (hf.subset fun z hz ↦ (hS' (hs hz)).1).isClosed
  by_cases hw : ∃ w, {i | row 𝒰 bare B w i left ∈ S₀}.Infinite
  · obtain ⟨w, hw⟩ := hw
    obtain ⟨K, hK, hKi, hKU⟩ := 𝒰.exists_infinite_notMem hw
    have hsub : (fun i ↦ row 𝒰 bare B w i left) '' K ⊆ S₀ := image_subset_iff.mpr hK
    refine ⟨_, hsub.trans (sep_subset _ _), hKi.image fun i _ j _ h ↦ (row_eq_row_left h).2,
      key hsub fun v hv ↦ ?_⟩
    refine hKU (mem_of_superset hv ?_)
    rintro i ⟨j, hj, h⟩
    exact (row_eq_row_left h).2 ▸ hj
  · refine ⟨S₀, sep_subset _ _, hS₀, key Subset.rfl fun w ↦ ?_⟩
    exact finite_notMem h𝒰 (not_infinite.mp fun h ↦ hw ⟨w, h⟩)

omit [TopologicalSpace B] in
private theorem isDiscrete_of_closed {X : Type*} [TopologicalSpace X] {S : Set X}
    (h : ∀ s ⊆ S, IsClosed s) : IsDiscrete S :=
  isDiscrete_iff_forall_mem_exists_isClosed.mpr fun s hs ↦
    ⟨s, h s hs, inter_eq_left.mpr hs⟩

/-- The tree over a `T₁` space is a `T₁` space. -/
theorem t1Space (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) [T1Space B] : T1Space (Space 𝒰 bare B) where
  t1 x := by
    rcases cases_vertex x with ⟨i, rfl⟩ | ⟨b, rfl⟩ | ⟨w, i, z, _, rfl⟩
    · rw [← image_singleton]
      exact isClosed_apex _
    · rw [← image_singleton]
      exact isClosedEmbedding_base.isClosedMap _ isClosed_singleton
    · rw [← image_singleton]
      exact (isClosedEmbedding_row h𝒰 w i).isClosedMap _ isClosed_singleton

/-- The tree is anticompact if and only if the base is. -/
theorem anticompactSpace_iff (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) :
    AnticompactSpace (Space 𝒰 bare B) ↔ AnticompactSpace B := by
  have hbase : IsClosedEmbedding (base 𝒰 bare B) := isClosedEmbedding_base
  constructor
  · refine fun _ ↦ ⟨fun s hs ↦ ?_⟩
    exact (AnticompactSpace.finite_of_isCompact _ (hs.image continuous_base)).of_finite_image
      hbase.injective.injOn
  · refine fun _ ↦ ⟨fun K hK ↦ not_infinite.mp fun h ↦ ?_⟩
    rcases exists_closed_discrete h𝒰 h with h | ⟨S', hS', hi, hc⟩
    · refine h ?_
      rw [← image_preimage_eq_inter_range]
      exact (AnticompactSpace.finite_of_isCompact _ (hbase.isCompact_preimage hK)).image _
    · exact hi ((hK.of_isClosed_subset (hc _ Subset.rfl) hS').finite (isDiscrete_of_closed hc))

/-- The tree has only trivial convergent sequences if and only if this is true for the base. -/
theorem sequentiallyDiscreteSpace_iff (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) :
    SequentiallyDiscreteSpace (Space 𝒰 bare B) ↔ SequentiallyDiscreteSpace B := by
  have hbase : IsClosedEmbedding (base 𝒰 bare B) := isClosedEmbedding_base
  constructor
  · refine fun _ ↦ ⟨fun u x hu ↦ ?_⟩
    filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((hbase.continuous.tendsto x).comp hu)] with n hn using hbase.injective hn
  · refine fun _ ↦ ⟨fun u x hu ↦ ?_⟩
    have : T1Space B := ⟨fun b ↦ isClosed_of_closure_subset fun c hc ↦ by
      have h : Tendsto (fun _ : ℕ ↦ b) atTop (𝓝 c) := tendsto_nhds.mpr fun O hO hx ↦ by
        obtain ⟨_, ha, rfl⟩ := mem_closure_iff.mp hc O hO hx
        exact Eventually.of_forall fun _ ↦ ha
      obtain ⟨_, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ h).exists
      exact hn.symm⟩
    have := t1Space (𝒰 := 𝒰) (bare := bare) (B := B) h𝒰
    by_contra hne
    have hfreq : ∃ᶠ n in atTop, u n ≠ x := not_eventually.mp hne
    -- a closed set without the limit contains only finitely many terms
    have hfew {s : Set (Space 𝒰 bare B)} (hs : IsClosed s) (hx : x ∉ s) :
        {n | u n ∈ s}.Finite := by
      have h : ∀ᶠ n in atTop, u n ∉ s := hu.eventually (hs.isOpen_compl.mem_nhds hx)
      obtain ⟨N, hN⟩ := eventually_atTop.mp h
      exact (Set.finite_Iio N).subset fun n hn ↦ not_le.mp fun h ↦ hN n h hn
    have hinf : (u '' {n | u n ≠ x}).Infinite := fun hf ↦ by
      refine (Nat.frequently_atTop_iff_infinite.mp hfreq) ?_
      refine (hfew hf.isClosed fun ⟨n, hn, e⟩ ↦ hn e).subset fun n hn ↦ mem_image_of_mem u hn
    rcases exists_closed_discrete h𝒰 hinf with h | ⟨S', hS', hi, hc⟩
    · have hN : {n | u n ∈ range (base 𝒰 bare B) ∧ u n ≠ x}.Infinite := fun hf ↦
        h ((hf.image u).subset fun y ⟨⟨n, hn, e⟩, hy⟩ ↦ ⟨n, ⟨e ▸ hy, hn⟩, e⟩)
      obtain ⟨b, rfl⟩ : x ∈ range (base 𝒰 bare B) := by
        by_contra hx
        exact hN ((hfew hbase.isClosed_range hx).subset fun n hn ↦ hn.1)
      obtain ⟨φ, hφ, hφN⟩ := extraction_of_frequently_atTop
        (Nat.frequently_atTop_iff_infinite.mpr hN)
      choose v hv using fun n ↦ (hφN n).1
      have hlim : Tendsto v atTop (𝓝 b) := by
        rw [hbase.isInducing.tendsto_nhds_iff]
        exact (hu.comp hφ.tendsto_atTop).congr fun n ↦ (hv n).symm
      obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hlim).exists
      exact (hφN n).2 ((hv n).symm.trans (congrArg _ hn))
    · have hx : x ∉ S' := fun h ↦ by
        obtain ⟨n, hn, e⟩ := hS' h
        exact hn e
      refine hi (((hfew (hc _ Subset.rfl) hx).image u).subset fun y hy ↦ ?_)
      obtain ⟨n, _, rfl⟩ := hS' hy
      exact ⟨n, hy, rfl⟩

/-- The tree is not sequential. -/
theorem not_sequentialSpace (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) :
    ¬SequentialSpace (Space 𝒰 bare B) := fun _ ↦ by
  obtain ⟨i⟩ : Nonempty I := 𝒰.neBot.nonempty
  have : SequentialSpace Z :=
    (isClosedEmbedding_row h𝒰 (apex 𝒰 bare B i) i).sequentialSpace_domain
  have hc : IsClosed ({left}ᶜ : Set Z) := by
    refine IsSeqClosed.isClosed fun u x hu hx e ↦ ?_
    obtain rfl : x = left := e
    have hfew {s : Set Z} (hs : IsClosed s) (hx' : left ∉ s) : {n | u n ∈ s}.Finite := by
      have h : ∀ᶠ n in atTop, u n ∉ s := hx.eventually (hs.isOpen_compl.mem_nhds hx')
      obtain ⟨N, hN⟩ := eventually_atTop.mp h
      exact (Set.finite_Iio N).subset fun n hn ↦ not_le.mp fun h ↦ hN n h hn
    have hinf : (range u).Infinite := fun hf ↦ Set.infinite_univ
      ((hfew hf.isClosed fun ⟨n, e⟩ ↦ hu n e).subset fun n _ ↦ mem_range_self n)
    obtain ⟨S', hS', hi, hcl⟩ := ArensBridge.Space.exists_closed_discrete hinf
    refine hi (((hfew (hcl _ Subset.rfl) fun h ↦ ?_).image u).subset fun y hy ↦ ?_)
    · obtain ⟨n, e⟩ := hS' h
      exact hu n e
    · obtain ⟨n, rfl⟩ := hS' hy
      exact ⟨n, hy, rfl⟩
  obtain ⟨n, hn⟩ := (ArensBridge.Space.isOpen_iff.mp
    (compl_compl ({left} : Set Z) ▸ hc.isOpen_compl)
    left rfl).exists
  obtain ⟨k, hk⟩ := hn.exists
  obtain ⟨j, hj⟩ := hk.exists
  cases (show iso 0 n k j = left from hj)

/-- The tree is not countably compact. -/
theorem not_countablyCompactSpace (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) :
    ¬CountablyCompactSpace (Space 𝒰 bare B) := fun _ ↦ by
  have hI : (univ : Set I).Infinite := fun h ↦ finite_notMem h𝒰 h univ_mem
  have hinf := hI.image (apex_injective 𝒰 bare B).injOn
  obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ _) hinf
  have hc : IsClosed (apex 𝒰 bare B '' univ \ {a}) :=
    image_preimage_eq_of_subset (sdiff_subset.trans (image_subset_range _ _)) ▸ isClosed_apex _
  obtain ⟨y, ⟨hy, hys⟩, hya⟩ := accPt_iff_nhds.mp ha _
    (hc.isOpen_compl.mem_nhds fun h' ↦ h'.2 rfl)
  exact hy ⟨hys, hya⟩

/-! ### Countable subsets -/

/-- The tree with countably many apexes is countably tight if and only if the base is. -/
theorem countablyTightSpace_iff [Countable I] :
    CountablyTightSpace (Space 𝒰 bare B) ↔ CountablyTightSpace B := by
  refine ⟨fun _ ↦ Copies.countablyTightSpace_of_isInducing
    (isClosedEmbedding_base (𝒰 := 𝒰) (bare := bare)).isInducing, fun _ ↦ ⟨fun A x hx ↦ ?_⟩⟩
  let A' : Set (Space 𝒰 bare B) := {x | ∃ C ⊆ A, C.Countable ∧ x ∈ closure C}
  -- countable subsets of `A'` have a common witness
  have wit (s : Set (Space 𝒰 bare B)) (hs : s.Countable) (hsA : s ⊆ A') :
      ∃ C ⊆ A, C.Countable ∧ s ⊆ closure C := by
    choose C hCA hC hk using fun x : s ↦ hsA x.property
    have := hs.to_subtype
    exact ⟨⋃ k, C k, iUnion_subset hCA, countable_iUnion hC, fun x hx ↦
      closure_mono (subset_iUnion C ⟨x, hx⟩) (hk ⟨x, hx⟩)⟩
  have partB {f : B → Space 𝒰 bare B} (hf : Continuous f) {D : Set B} (hD : D ⊆ f ⁻¹' A')
      (hDc : D.Countable) {y : B} (hy : y ∈ closure D) : f y ∈ A' := by
    obtain ⟨C, hCA, hC, hs⟩ := wit _ (hDc.image f) (image_subset_iff.mpr hD)
    exact ⟨C, hCA, hC, closure_minimal hs isClosed_closure
      (image_closure_subset_closure_image hf (mem_image_of_mem f hy))⟩
  have partZ {f : Z → Space 𝒰 bare B} (hf : Continuous f) {z : Z} (hz : z ∈ closure (f ⁻¹' A')) :
      f z ∈ A' := by
    obtain ⟨C, hCA, hC, hs⟩ := wit _ ((to_countable (f ⁻¹' A')).image f)
      (image_preimage_subset _ _)
    exact ⟨C, hCA, hC, closure_minimal hs isClosed_closure
      (image_closure_subset_closure_image hf (mem_image_of_mem f hz))⟩
  have hclosed : IsClosed A' := by
    refine isClosed_iff.mpr ⟨isClosed_of_closure_subset fun b hb ↦ ?_, fun w i ↦
      isClosed_of_closure_subset fun z hz ↦ partZ (continuous_row w i) hz, fun w hw hb ↦ ?_⟩
    · obtain ⟨D, hD, hDc, hbD⟩ := CountablyTightSpace.out _ b hb
      exact partB continuous_base hD hDc hbD
    · by_contra hn
      obtain ⟨C, hCA, hC, hs⟩ := wit ((fun i ↦ row 𝒰 bare B w i left) ''
        {i | row 𝒰 bare B w i left ∈ A'}) ((to_countable _).image _)
        (image_subset_iff.mpr Subset.rfl)
      have hwC : w ∉ closure C := fun h ↦ hw ⟨C, hCA, hC, h⟩
      refine hn (mem_of_superset ((isClosed_iff.mp isClosed_closure).2.2 w hwC hb) fun i hi h ↦ ?_)
      exact hi (hs (mem_image_of_mem _ h))
  exact closure_minimal (show A ⊆ A' from fun a ha ↦ ⟨{a}, singleton_subset_iff.mpr ha,
    countable_singleton a, subset_closure rfl⟩) hclosed hx

/-- The tree with uncountably many apexes over which every countable set is small is not countably
tight. -/
theorem not_countablyTightSpace (h𝒰 : ∀ s : Set I, s.Countable → s ∉ 𝒰) :
    ¬CountablyTightSpace (Space 𝒰 bare B) := fun _ ↦ by
  obtain ⟨i₀⟩ : Nonempty I := 𝒰.neBot.nonempty
  let w := apex 𝒰 bare B i₀
  have hb : ¬Bare 𝒰 bare B w := by
    rintro ⟨-, v, j, n, k, h⟩
    rw [row_ne _ _ _ _ _ fun h ↦ by cases h] at h
    exact apex_ne_child _ _ _ _ _ _ _ h
  have hw : w ∈ closure (range fun i ↦ row 𝒰 bare B w i left) := by
    by_contra h
    obtain ⟨i, hi⟩ := 𝒰.nonempty_of_mem ((isClosed_iff.mp isClosed_closure).2.2 w h hb)
    exact hi (subset_closure ⟨i, rfl⟩)
  obtain ⟨C, hC, hCc, hwC⟩ := CountablyTightSpace.out _ _ hw
  have hcl : IsClosed C := by
    refine isClosed_of_rows (fun b h ↦ ?_) (fun v j ↦ ?_) fun v ↦ h𝒰 _ ?_
    · obtain ⟨i, h⟩ := hC h
      exact row_ne_base _ _ _ _ h
    · refine ((Set.finite_singleton left).subset fun z hz ↦ ?_).isClosed
      obtain ⟨i, h⟩ := hC hz
      exact (row_match left_ne_right h).2.2.symm
    · exact hCc.preimage fun i j h ↦ (row_eq_row_left h).2
  obtain ⟨i, h⟩ := hC (hcl.closure_eq ▸ hwC)
  have := congrArg depth h
  rw [depth_row _ _ left_ne_right] at this
  exact absurd this (Nat.succ_ne_zero _)

/-- The tree is meagre. -/
theorem isMeagre_univ : IsMeagre (univ : Set (Space 𝒰 bare B)) := by
  have huniv : (univ : Set (Space 𝒰 bare B)) = ⋃ n : ℕ, {x | depth x ≤ n} :=
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨depth x, le_refl (depth x)⟩).symm
  rw [huniv]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  have hcl : IsClosed {x : Space 𝒰 bare B | depth x ≤ n} := by
    refine isClosed_iff.mpr ⟨?_, fun w i ↦ ?_, fun w hw _ ↦ univ_mem' fun i ↦ ?_⟩
    · convert isClosed_univ
      exact eq_univ_of_forall fun _ ↦ Nat.zero_le _
    · by_cases h : depth w < n
      · convert isClosed_univ
        refine eq_univ_of_forall fun z ↦ ?_
        change depth _ ≤ n
        by_cases hz : z = right
        · subst hz
          rw [row_right]
          exact Nat.zero_le _
        · rw [depth_row _ _ hz]
          exact h
      · refine ((Set.finite_singleton right).subset fun z hz ↦ ?_).isClosed
        by_contra hne
        have : depth (row 𝒰 bare B w i z) ≤ n := hz
        rw [depth_row _ _ hne] at this
        omega
    · change ¬depth _ ≤ n
      have : ¬depth w ≤ n := hw
      rw [depth_row _ _ left_ne_right]
      omega
  rw [hcl.isNowhereDense_iff]
  set O := interior {x : Space 𝒰 bare B | depth x ≤ n}
  have hO : IsOpen O := isOpen_interior
  have hstep : ∀ w ∈ O, ∃ y ∈ O, depth w < depth y := by
    intro w hw
    obtain ⟨v, hv, hd, hb⟩ : ∃ v ∈ O, depth v = depth w ∧ ¬Bare 𝒰 bare B v := by
      by_cases hb : Bare 𝒰 bare B w
      · obtain ⟨-, v, i, m, k, rfl⟩ := hb
        obtain ⟨j, hj⟩ := (ArensBridge.Space.isOpen_iff.mp (hO.preimage (continuous_row v i))
          (lim 2 m k) hw).exists
        refine ⟨_, hj 4 (by decide), ?_, not_bare_iso _ _ _ _ _ _⟩
        rw [depth_row _ _ (by rintro ⟨⟩), depth_row _ _ (by rintro ⟨⟩)]
      · exact ⟨w, hw, rfl, hb⟩
    obtain ⟨i, hi⟩ := 𝒰.nonempty_of_mem ((isOpen_iff.mp hO).2.2 v hv hb)
    refine ⟨_, hi, ?_⟩
    rw [depth_row _ _ left_ne_right, hd]
    exact Nat.lt_succ_self _
  have hbig : ∀ k, ∀ w ∈ O, ∃ y ∈ O, depth w + k ≤ depth y := by
    intro k
    induction k with
    | zero => exact fun w hw ↦ ⟨w, hw, le_refl (depth w)⟩
    | succ k ih =>
      intro w hw
      obtain ⟨y, hy, h⟩ := hstep w hw
      obtain ⟨v, hv, h'⟩ := ih y hy
      exact ⟨v, hv, by omega⟩
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨y, hy, h⟩ := hbig (n + 1) x hx
  have : depth y ≤ n := interior_subset hy
  omega

/-! ### Chains and closed discrete sets -/

/-- The first isolated point of the first family of the first copy below a vertex. -/
private noncomputable def stem (x : Space 𝒰 bare B) : Option (Space 𝒰 bare B × I) := by
  classical
  exact vertexRec (motive := fun _ ↦ Option (Space 𝒰 bare B × I)) (fun _ ↦ none) (fun _ ↦ none)
    (fun w i z s ↦ if depth w = 0 then if z.val = iso 0 0 0 0 then some (w, i) else none else s) x

omit [TopologicalSpace B] in
private theorem stem_row_zero {w : Space 𝒰 bare B} (hw : depth w = 0) (i : I) {z : Z}
    (hz : z ≠ right) [Decidable (z = iso 0 0 0 0)] : stem (row 𝒰 bare B w i z) =
      if z = iso 0 0 0 0 then some (w, i) else none := by
  rw [row_ne _ _ _ _ _ hz]
  refine (ite_eq_left hw).trans ?_
  split <;> rfl

omit [TopologicalSpace B] in
private theorem stem_row {w : Space 𝒰 bare B} (hw : depth w ≠ 0) (i : I) {z : Z}
    (hz : z ≠ right) : stem (row 𝒰 bare B w i z) = stem w := by
  rw [row_ne _ _ _ _ _ hz]
  exact ite_eq_right hw

private theorem isOpen_stem (w : Space 𝒰 bare B) (i : I) :
    IsOpen {x : Space 𝒰 bare B | stem x = some (w, i)} := by
  classical
  refine isOpen_iff.mpr ⟨?_, fun v j ↦ ?_, fun v hv _ ↦ ?_⟩
  · convert isOpen_empty
    exact eq_empty_of_forall_notMem fun b h ↦ by cases h
  · have hr : right ∉ row 𝒰 bare B v j ⁻¹' {x | stem x = some (w, i)} := fun h ↦ by
      rw [mem_preimage, row_right] at h
      cases h
    by_cases hv : depth v = 0
    · intro z hz
      have hne : z ≠ right := fun h ↦ hr (h ▸ hz)
      have : stem (row 𝒰 bare B v j z) = some (w, i) := hz
      rw [stem_row_zero hv j hne] at this
      split at this
      · subst z
        trivial
      · cases this
    · by_cases h : stem v = some (w, i)
      · convert isOpen_compl_singleton (x := (right : Z))
        ext z
        refine ⟨fun hz e ↦ hr (e ▸ hz), fun hz ↦ ?_⟩
        exact (stem_row hv j hz).trans h
      · convert isOpen_empty
        refine eq_empty_of_forall_notMem fun z hz ↦ ?_
        have hne : z ≠ right := fun h ↦ hr (h ▸ hz)
        exact h ((stem_row hv j hne).symm.trans hz)
  · have hd : depth v ≠ 0 := fun h ↦ by
      rcases cases_vertex v with ⟨i, rfl⟩ | ⟨b, rfl⟩ | ⟨u, i, z, hz, rfl⟩
      · cases hv
      · cases hv
      · rw [depth_row _ _ hz] at h
        exact Nat.succ_ne_zero _ h
    exact univ_mem' fun j ↦ (stem_row hd j left_ne_right).trans hv

omit [TopologicalSpace B] in
private theorem countable_of_range {X Y : Type*} {f : X → Y} (hf : Function.Injective f)
    (h : (range f).Countable) : Countable X :=
  have := h.to_subtype
  (rangeFactorization_injective.mpr hf).countable

/-- If the tree has the countable chain condition, the base and the set of apexes are
countable. -/
theorem countable_of_ccc (h : ∀ S : Set (Set (Space 𝒰 bare B)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Countable B ∧ Countable I := by
  classical
  obtain ⟨i₀⟩ : Nonempty I := 𝒰.neBot.nonempty
  let T := {w : Space 𝒰 bare B // depth w = 0} × I
  let G (t : T) : Set (Space 𝒰 bare B) := {x | stem x = some (t.1.val, t.2)}
  have hne (t : T) : (G t).Nonempty :=
    ⟨row 𝒰 bare B t.1.val t.2 (iso 0 0 0 0), by
      change stem _ = _
      rw [stem_row_zero t.1.property _ fun h ↦ (by cases h), ite_eq_left rfl]⟩
  have hG {s t : T} {x} (hs : x ∈ G s) (ht : x ∈ G t) : s = t := by
    have e : (s.1.val, s.2) = (t.1.val, t.2) :=
      Option.some.inj ((show stem x = _ from hs).symm.trans ht)
    exact Prod.ext (Subtype.ext (congrArg Prod.fst e))
      (congrArg (fun p : Space 𝒰 bare B × I ↦ p.2) e)
  have hc := h (range G) (forall_mem_range.mpr fun t ↦ ⟨isOpen_stem _ _, hne t⟩) (by
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hst
    exact disjoint_left.mpr fun x hs ht ↦ hst (congrArg G (hG hs ht)))
  have hinj : Function.Injective G := fun s t e ↦ by
    obtain ⟨x, hx⟩ := hne s
    exact hG hx (e ▸ hx)
  have : Countable T := countable_of_range hinj hc
  constructor
  · refine Function.Injective.countable (f := fun b ↦ ((⟨base 𝒰 bare B b, rfl⟩, i₀) : T)) ?_
    intro b c e
    exact base_injective _ _ _ (congrArg (fun t : T ↦ t.1.val) e)
  · refine Function.Injective.countable (f := fun i ↦ ((⟨apex 𝒰 bare B i₀, rfl⟩, i) : T)) ?_
    exact fun i j e ↦ congrArg Prod.snd e

omit [TopologicalSpace B] in
private theorem countable_of_closed_subsets {X : Type*} [TopologicalSpace X] [LindelofSpace X]
    {S : Set X} (h : ∀ s ⊆ S, IsClosed s) : S.Countable :=
  (h S Subset.rfl).isLindelof.countable_of_isDiscrete (isDiscrete_of_closed h)

/-- If the tree is Lindelöf, the base and the set of apexes are countable. -/
theorem countable_of_lindelofSpace (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰)
    (h : LindelofSpace (Space 𝒰 bare B)) : Countable B ∧ Countable I := by
  obtain ⟨i₀⟩ : Nonempty I := 𝒰.neBot.nonempty
  constructor
  · have h : (range fun b ↦ row 𝒰 bare B (base 𝒰 bare B b) i₀ left).Countable := by
      refine countable_of_closed_subsets fun s hs ↦ isClosed_of_rows (fun b h ↦ ?_) (fun v j ↦ ?_)
        fun v hv ↦ ?_
      · obtain ⟨c, h⟩ := hs h
        exact row_ne_base _ _ _ _ h
      · refine ((Set.finite_singleton left).subset fun z hz ↦ ?_).isClosed
        obtain ⟨i, h⟩ := hs hz
        exact (row_match left_ne_right h).2.2.symm
      · obtain ⟨i, hi, hne⟩ := 𝒰.nonempty_of_mem (𝒰.inter_mem hv (h𝒰 i₀))
        obtain ⟨b, h⟩ := hs hi
        exact hne (row_eq_row_left h).2.symm
    have hinj : Function.Injective fun b ↦ row 𝒰 bare B (base 𝒰 bare B b) i₀ left :=
      fun b c e ↦ base_injective _ _ _ (row_eq_row_left e).1
    exact countable_of_range hinj h
  · have h : (range (apex 𝒰 bare B)).Countable := countable_of_closed_subsets fun s hs ↦
      image_preimage_eq_of_subset hs ▸ isClosed_apex (apex 𝒰 bare B ⁻¹' s)
    exact countable_of_range (apex_injective 𝒰 bare B) h

/-! ### Cardinality -/

section Cardinality

universe u

open Cardinal hiding univ

/-- The number of vertices is at most the largest of the numbers of apexes and of points of the
base and of `ℵ₀`. -/
theorem mk_le (𝒰 : Ultrafilter I) (bare : Bool) (B : Type u) :
    #(Space 𝒰 bare B) ≤ max (max (Cardinal.lift.{u} #I) #B) ℵ₀ := by
  let code (x : Space 𝒰 bare B) : (I ⊕ B) × List (I × Z) :=
    vertexRec (motive := fun _ ↦ (I ⊕ B) × List (I × Z)) (fun i ↦ (.inl i, []))
      (fun b ↦ (.inr b, [])) (fun _ i z s ↦ (s.1, (i, z.val) :: s.2)) x
  have hcode : Function.Injective code := by
    intro x
    induction x with
    | apex i =>
      intro y h
      cases y with
      | apex j => exact congrArg _ (Sum.inl.inj (congrArg Prod.fst h))
      | base b => cases congrArg Prod.fst h
      | child w j z => cases congrArg Prod.snd h
    | base b =>
      intro y h
      cases y with
      | apex j => cases congrArg Prod.fst h
      | base c => exact congrArg _ (Sum.inr.inj (congrArg Prod.fst h))
      | child w j z => cases congrArg Prod.snd h
    | child v i z ih =>
      intro y h
      cases y with
      | apex j => cases congrArg Prod.snd h
      | base c => cases congrArg Prod.snd h
      | child w j y =>
        have h' : ((code v).1, (i, z.val) :: (code v).2) = ((code w).1, (j, y.val) :: (code w).2) :=
          h
        obtain ⟨h₀, h''⟩ := Prod.mk.inj h'
        obtain ⟨h₁, h₂⟩ := List.cons.inj h''
        obtain rfl : v = w := ih (Prod.ext h₀ h₂)
        obtain ⟨rfl, h₃⟩ := Prod.mk.inj h₁
        obtain rfl : z = y := Subtype.ext h₃
        rfl
  set κ := max (max (Cardinal.lift.{u} #I) #B) ℵ₀
  have hκ : ℵ₀ ≤ κ := le_max_right _ _
  have hI : Cardinal.lift.{u} #I ≤ κ := (le_max_left _ _).trans (le_max_left _ _)
  have hB : #B ≤ κ := (le_max_right _ _).trans (le_max_left _ _)
  have hlist : Cardinal.lift.{u} #(List (I × Z)) ≤ κ := by
    refine (Cardinal.lift_le.mpr (mk_list_le_max _)).trans ?_
    rw [Cardinal.lift_max, Cardinal.lift_aleph0, mk_prod, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.lift_mul]
    refine max_le hκ ((mul_le_mul' hI ?_).trans (mul_eq_self hκ).le)
    exact (Cardinal.lift_le_aleph0.mpr mk_le_aleph0).trans hκ
  refine (mk_le_of_injective hcode).trans ?_
  rw [mk_prod, mk_sum, Cardinal.lift_uzero, Cardinal.lift_uzero]
  exact (mul_le_mul' (add_le_of_le hκ hI hB) hlist).trans (mul_eq_self hκ).le

end Cardinality

end TopologyByExample.ArensTree.Space
