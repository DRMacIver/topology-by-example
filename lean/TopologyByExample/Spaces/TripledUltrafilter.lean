/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# A normal space that is not coherent and has no nontrivial convergent sequence

The space `TopologyByExample.TripledUltrafilter`.

Fix a free ultrafilter `p ∈ βℕ`. Add to `βℕ` two points `a` and `b` lying above `p`: a set `V`
is open when its trace on `βℕ` is open, it contains `a` and `b` if it contains `p`, and if it
contains `a` (or `b`) then its trace together with `p` is a neighbourhood of `p`.

* The projection `π` to `βℕ` (sending `a, b` to `p`) is continuous and at most three-to-one.
  Convergent sequences in `βℕ` are eventually constant, so no injective sequence converges.
* A closed set containing `a` or `b` contains `p`. Hence two disjoint closed sets have disjoint
  closed traces on `βℕ`, which are separated by disjoint open sets of `βℕ`; their preimages under
  `π` separate the closed sets. So the space is normal.
* `βℕ \ {p}` with `a` (respectively `b`) added is an open copy of `βℕ`, hence compact and
  saturated, but the intersection of the two copies is `βℕ \ {p}`, which is not compact because
  `p` is not isolated. So the space is not coherent.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- `βℕ` with two extra points above `pt`. -/
inductive TripledUltrafilter : Type
  /-- A point of `βℕ`. -/
  | base (u : Ultrafilter ℕ) : TripledUltrafilter
  /-- The first extra point. -/
  | ta : TripledUltrafilter
  /-- The second extra point. -/
  | tb : TripledUltrafilter

namespace TripledUltrafilter

/-- The fixed free ultrafilter. -/
noncomputable abbrev pt : Ultrafilter ℕ := DoubleUltrafilter.point

/-- The trace of a set on `βℕ`. -/
def tr (V : Set TripledUltrafilter) : Set (Ultrafilter ℕ) := {u | base u ∈ V}

/-- Open sets have open trace, contain the extra points when they contain `pt`, and their trace
together with `pt` is a neighbourhood of `pt` when they contain an extra point. -/
instance instTopologicalSpace : TopologicalSpace TripledUltrafilter where
  IsOpen V := IsOpen (tr V) ∧ (base pt ∈ V → ta ∈ V ∧ tb ∈ V) ∧
    (ta ∈ V → insert pt (tr V) ∈ 𝓝 pt) ∧ (tb ∈ V → insert pt (tr V) ∈ 𝓝 pt)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨mem_univ _, mem_univ _⟩,
    fun _ ↦ Filter.mem_of_superset univ_mem fun _ _ ↦ Or.inr trivial,
    fun _ ↦ Filter.mem_of_superset univ_mem fun _ _ ↦ Or.inr trivial⟩
  isOpen_inter V W hV hW := by
    refine ⟨hV.1.inter hW.1, fun h ↦ ⟨⟨(hV.2.1 h.1).1, (hW.2.1 h.2).1⟩,
      ⟨(hV.2.1 h.1).2, (hW.2.1 h.2).2⟩⟩, fun h ↦ ?_, fun h ↦ ?_⟩
    · exact Filter.mem_of_superset (inter_mem (hV.2.2.1 h.1) (hW.2.2.1 h.2))
        fun u ⟨h₁, h₂⟩ ↦ by
          rcases h₁ with rfl | h₁
          · exact Or.inl rfl
          rcases h₂ with rfl | h₂
          · exact Or.inl rfl
          exact Or.inr ⟨h₁, h₂⟩
    · exact Filter.mem_of_superset (inter_mem (hV.2.2.2 h.1) (hW.2.2.2 h.2))
        fun u ⟨h₁, h₂⟩ ↦ by
          rcases h₁ with rfl | h₁
          · exact Or.inl rfl
          rcases h₂ with rfl | h₂
          · exact Or.inl rfl
          exact Or.inr ⟨h₁, h₂⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨V, hVS, hV⟩ ↦
      ⟨⟨V, hVS, ((hS V hVS).2.1 hV).1⟩, ⟨V, hVS, ((hS V hVS).2.1 hV).2⟩⟩,
      fun ⟨V, hVS, hV⟩ ↦ ?_, fun ⟨V, hVS, hV⟩ ↦ ?_⟩
    · have : tr (⋃₀ S) = ⋃ V ∈ S, tr V := by ext u; simp [tr]
      rw [this]; exact isOpen_biUnion fun V hV ↦ (hS V hV).1
    · exact Filter.mem_of_superset ((hS V hVS).2.2.1 hV)
        (insert_subset_insert fun u hu ↦ ⟨V, hVS, hu⟩)
    · exact Filter.mem_of_superset ((hS V hVS).2.2.2 hV)
        (insert_subset_insert fun u hu ↦ ⟨V, hVS, hu⟩)

theorem isOpen_iff {V : Set TripledUltrafilter} :
    IsOpen V ↔ IsOpen (tr V) ∧ (base pt ∈ V → ta ∈ V ∧ tb ∈ V) ∧
    (ta ∈ V → insert pt (tr V) ∈ 𝓝 pt) ∧ (tb ∈ V → insert pt (tr V) ∈ 𝓝 pt) := Iff.rfl

/-- The projection to `βℕ`. -/
noncomputable def proj : TripledUltrafilter → Ultrafilter ℕ
  | base u => u
  | ta => pt
  | tb => pt

theorem continuous_proj : Continuous proj := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff.mpr ⟨hW, fun h ↦ ⟨h, h⟩, fun h ↦ ?_, fun h ↦ ?_⟩
  · exact Filter.mem_of_superset (hW.mem_nhds h) (subset_insert _ _)
  · exact Filter.mem_of_superset (hW.mem_nhds h) (subset_insert _ _)

/-- `pt` is not an isolated point of `βℕ`. -/
theorem nhdsNE_neBot : (𝓝[≠] pt).NeBot := by
  apply mem_closure_iff_nhdsWithin_neBot.mp
  refine closure_mono ?_ (denseRange_pure pt)
  intro x hx he
  have h := mem_singleton_iff.mp he
  subst h
  exact DoubleUltrafilter.point_notMem_range_pure hx

theorem not_isOpen_singleton : ¬ IsOpen ({pt} : Set (Ultrafilter ℕ)) := by
  intro h
  have := nhdsNE_neBot
  have h2 : ({pt}ᶜ : Set (Ultrafilter ℕ)) ∈ 𝓝[≠] pt := self_mem_nhdsWithin
  have h3 : ({pt} : Set (Ultrafilter ℕ)) ∈ 𝓝[≠] pt := mem_nhdsWithin_of_mem_nhds (h.mem_nhds rfl)
  simpa using (inter_mem h2 h3)

theorem not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence TripledUltrafilter := by
  rintro ⟨u, z, hu, hz⟩
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) := by
    have := StoneCechNaturals.extremallyDisconnected
    exact SequentiallyDiscreteSpace.of_extremallyDisconnected
  have hev := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    ((continuous_proj.tendsto z).comp hz)
  have hfin : (proj ⁻¹' {proj z}).Finite :=
    (Set.toFinite ({base (proj z), ta, tb} : Set TripledUltrafilter)).subset fun x hx ↦ by
      cases x with
      | base v =>
        have hv : v = proj z := hx
        simp [hv]
      | ta => simp
      | tb => simp
  have hinf : {n | u n ∈ proj ⁻¹' {proj z}}.Infinite :=
    Nat.frequently_atTop_iff_infinite.mp hev.frequently
  exact hinf (hfin.preimage hu.injOn)

/-- A closed set containing an extra point contains `pt`. -/
theorem base_mem_of_isClosed {A : Set TripledUltrafilter} (hA : IsClosed A) {x : TripledUltrafilter}
    (hx : x ∈ A)
    (hxt : proj x = pt) : base pt ∈ A := by
  by_contra h
  have hO := isOpen_iff.mp hA.isOpen_compl
  cases x with
  | base v =>
    have hv : v = pt := hxt
    exact h (hv ▸ hx)
  | ta => exact (hO.2.1 h).1 hx
  | tb => exact (hO.2.1 h).2 hx

instance : NormalSpace TripledUltrafilter := by
  refine ⟨fun A B hA hB hAB ↦ ?_⟩
  have hA' : IsClosed (tr A) := ⟨(isOpen_iff.mp hA.isOpen_compl).1⟩
  have hB' : IsClosed (tr B) := ⟨(isOpen_iff.mp hB.isOpen_compl).1⟩
  have hdisj : Disjoint (tr A) (tr B) :=
    disjoint_left.mpr fun u huA huB ↦ disjoint_left.mp hAB huA huB
  obtain ⟨W₁, W₂, hW₁, hW₂, hAW, hBW, hW⟩ := normal_separation hA' hB' hdisj
  have hsub : ∀ {C : Set TripledUltrafilter} {W : Set (Ultrafilter ℕ)}, IsClosed C → tr C ⊆ W →
      C ⊆ proj ⁻¹' W := by
    intro C W hC hCW x hx
    cases x with
    | base v => exact hCW hx
    | ta => exact hCW (base_mem_of_isClosed hC hx rfl)
    | tb => exact hCW (base_mem_of_isClosed hC hx rfl)
  exact ⟨proj ⁻¹' W₁, proj ⁻¹' W₂, hW₁.preimage continuous_proj, hW₂.preimage continuous_proj,
    hsub hA hAW, hsub hB hBW, hW.preimage proj⟩

/-- The copy of `βℕ` in which `pt` is replaced by `ta`. -/
def sheetA : Set TripledUltrafilter := {x | x ≠ base pt ∧ x ≠ tb}

/-- The copy of `βℕ` in which `pt` is replaced by `tb`. -/
def sheetB : Set TripledUltrafilter := {x | x ≠ base pt ∧ x ≠ ta}

theorem isOpen_insert_pt {B : Set (Ultrafilter ℕ)} (hB : IsOpen B) (h : insert pt B ∈ 𝓝 pt) :
    IsOpen (insert pt B) := by
  refine isOpen_iff_mem_nhds.mpr fun u hu ↦ ?_
  rcases hu with rfl | hu
  · exact h
  · exact Filter.mem_of_superset (hB.mem_nhds hu) (subset_insert _ _)

/-- The map `βℕ → TripledUltrafilter` sending `pt` to an extra point `e` and other points to
themselves. -/
noncomputable def sheetMap (e : TripledUltrafilter) (u : Ultrafilter ℕ) : TripledUltrafilter :=
  open Classical in if u = pt then e else base u

theorem continuous_sheetMap_ta : Continuous (sheetMap ta) := by
  classical
  refine continuous_def.mpr fun V hV ↦ ?_
  have hV := isOpen_iff.mp hV
  by_cases hta : ta ∈ V
  · have : sheetMap ta ⁻¹' V = insert pt (tr V) := by
      ext u
      by_cases hu : u = pt
      · subst hu; simp [sheetMap, hta]
      · simp [sheetMap, hu, tr]
    rw [this]
    exact isOpen_insert_pt hV.1 (hV.2.2.1 hta)
  · have : sheetMap ta ⁻¹' V = tr V ∩ {pt}ᶜ := by
      ext u
      by_cases hu : u = pt
      · subst hu; simp [sheetMap, hta]
      · simp [sheetMap, hu, tr]
    rw [this]
    exact hV.1.inter isOpen_compl_singleton

theorem continuous_sheetMap_tb : Continuous (sheetMap tb) := by
  classical
  refine continuous_def.mpr fun V hV ↦ ?_
  have hV := isOpen_iff.mp hV
  by_cases htb : tb ∈ V
  · have : sheetMap tb ⁻¹' V = insert pt (tr V) := by
      ext u
      by_cases hu : u = pt
      · subst hu; simp [sheetMap, htb]
      · simp [sheetMap, hu, tr]
    rw [this]
    exact isOpen_insert_pt hV.1 (hV.2.2.2 htb)
  · have : sheetMap tb ⁻¹' V = tr V ∩ {pt}ᶜ := by
      ext u
      by_cases hu : u = pt
      · subst hu; simp [sheetMap, htb]
      · simp [sheetMap, hu, tr]
    rw [this]
    exact hV.1.inter isOpen_compl_singleton

theorem sheetMap_ne_base_pt (e : TripledUltrafilter) (he : e ≠ base pt) (u : Ultrafilter ℕ) :
    sheetMap e u ≠ base pt := by
  classical
  unfold sheetMap
  split_ifs with hu
  · exact he
  · exact fun h ↦ hu (by cases h; rfl)

theorem sheetMap_ne (e f : TripledUltrafilter) (hef : e ≠ f) (hf : ∀ v, f ≠ base v)
    (u : Ultrafilter ℕ) :
    sheetMap e u ≠ f := by
  classical
  unfold sheetMap
  split_ifs with hu
  · exact hef
  · exact (hf u).symm

theorem sheetMap_of_ne (e : TripledUltrafilter) {u : Ultrafilter ℕ} (hu : u ≠ pt) :
    sheetMap e u = base u := by
  classical
  simp [sheetMap, hu]

theorem sheetMap_pt (e : TripledUltrafilter) : sheetMap e pt = e := by
  classical
  simp [sheetMap]

theorem sheetA_eq_range : sheetA = range (sheetMap ta) := by
  ext x
  constructor
  · rintro ⟨h₁, h₂⟩
    cases x with
    | base v => exact ⟨v, sheetMap_of_ne ta fun hv ↦ h₁ (hv ▸ rfl)⟩
    | ta => exact ⟨pt, sheetMap_pt ta⟩
    | tb => exact absurd rfl h₂
  · rintro ⟨u, rfl⟩
    exact ⟨sheetMap_ne_base_pt ta (by simp) u, sheetMap_ne ta tb (by simp) (by simp) u⟩

theorem sheetB_eq_range : sheetB = range (sheetMap tb) := by
  ext x
  constructor
  · rintro ⟨h₁, h₂⟩
    cases x with
    | base v => exact ⟨v, sheetMap_of_ne tb fun hv ↦ h₁ (hv ▸ rfl)⟩
    | ta => exact absurd rfl h₂
    | tb => exact ⟨pt, sheetMap_pt tb⟩
  · rintro ⟨u, rfl⟩
    exact ⟨sheetMap_ne_base_pt tb (by simp) u, sheetMap_ne tb ta (by simp) (by simp) u⟩

theorem isOpen_sheetA : IsOpen sheetA := by
  refine isOpen_iff.mpr ⟨?_, fun h ↦ absurd rfl h.1, fun _ ↦ ?_, fun h ↦ absurd rfl h.2⟩
  · have : tr sheetA = {pt}ᶜ := by ext u; simp [tr, sheetA]
    rw [this]; exact isOpen_compl_singleton
  · have : insert pt (tr sheetA) = univ := by
      ext u; by_cases hu : u = pt <;> simp [tr, sheetA, hu]
    rw [this]; exact univ_mem

theorem isOpen_sheetB : IsOpen sheetB := by
  refine isOpen_iff.mpr ⟨?_, fun h ↦ absurd rfl h.1, fun h ↦ absurd rfl h.2, fun _ ↦ ?_⟩
  · have : tr sheetB = {pt}ᶜ := by ext u; simp [tr, sheetB]
    rw [this]; exact isOpen_compl_singleton
  · have : insert pt (tr sheetB) = univ := by
      ext u; by_cases hu : u = pt <;> simp [tr, sheetB, hu]
    rw [this]; exact univ_mem

/-- Open sets are saturated. -/
theorem isSaturated_of_isOpen {S : Set TripledUltrafilter} (hS : IsOpen S) : IsSaturated S :=
  Subset.antisymm (fun _ hx ↦ hx S ⟨hS, subset_rfl⟩) (subset_saturation S)

theorem not_coherentSpace : ¬ CoherentSpace TripledUltrafilter := by
  intro h
  have hK := h.isCompact_inter sheetA sheetB
    (sheetA_eq_range ▸ isCompact_range continuous_sheetMap_ta) (isSaturated_of_isOpen isOpen_sheetA)
    (sheetB_eq_range ▸ isCompact_range continuous_sheetMap_tb) (isSaturated_of_isOpen isOpen_sheetB)
  have himg : proj '' (sheetA ∩ sheetB) = {pt}ᶜ := by
    ext u
    constructor
    · rintro ⟨x, ⟨hxA, hxB⟩, rfl⟩
      cases x with
      | base v =>
        intro hv
        have hv' : v = pt := hv
        exact hxA.1 (hv' ▸ rfl)
      | ta => exact absurd rfl hxB.2
      | tb => exact absurd rfl hxA.2
    · intro hu
      exact ⟨base u, ⟨⟨fun h ↦ hu (by cases h; rfl), by simp⟩, ⟨fun h ↦ hu (by cases h; rfl),
        by simp⟩⟩, rfl⟩
  have hc := hK.image continuous_proj
  rw [himg] at hc
  exact not_isOpen_singleton (isClosed_compl_iff.mp hc.isClosed)

end TripledUltrafilter

end TopologyByExample
