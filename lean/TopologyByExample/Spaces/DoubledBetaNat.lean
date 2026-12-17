/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.UpperVietorisFinite
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Two copies of `βℕ` glued along the principal ultrafilters

Glue two copies of `βℕ` along the (open) set of principal ultrafilters; the result `DY` is a `T₁`
space that maps continuously onto `βℕ` with fibres of at most two points. Its hyperspace
`UV DY` of finite subsets with the upper Vietoris topology is ultraconnected. It has no injective
convergent sequence: such a sequence would give, through the projection to `βℕ`, an injective
convergent sequence in `βℕ`. It is not coherent: for each copy, the empty set together with the
singletons of that copy is compact and saturated, but the intersection of the two is the empty
set together with the singletons of principal ultrafilters, which is not compact.

The declarations are in the namespace `TopologyByExample.DoubledBetaNat`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.DoubledBetaNat

open TopologyByExample.UpperVietorisFinite

/-- The free ultrafilters on `ℕ`. -/
abbrev Free : Type := {p : Ultrafilter ℕ // p ∉ range (pure : ℕ → Ultrafilter ℕ)}

/-- Two copies of `βℕ` glued along the principal ultrafilters: `inl p` is the point `p` of the
first copy (shared with the second copy when `p` is principal), `inr p` is the free point `p` of
the second copy. -/
def DY : Type := Ultrafilter ℕ ⊕ Free

/-- The first copy of `βℕ`. -/
def first (p : Ultrafilter ℕ) : DY := Sum.inl p

open Classical in
/-- The second copy of `βℕ`. -/
noncomputable def second (p : Ultrafilter ℕ) : DY :=
  (if h : p ∈ range (pure : ℕ → Ultrafilter ℕ) then Sum.inl p else Sum.inr ⟨p, h⟩ :
    Ultrafilter ℕ ⊕ Free)

/-- The second copy at a principal ultrafilter. -/
theorem secondOfMem {p : Ultrafilter ℕ} (h : p ∈ range (pure : ℕ → Ultrafilter ℕ)) :
    second p = first p := by
  unfold second first
  simp only [h, dite_true]
  rfl

/-- The second copy at a free ultrafilter. -/
theorem secondOfNotMem {p : Ultrafilter ℕ} (h : p ∉ range (pure : ℕ → Ultrafilter ℕ)) :
    second p = (Sum.inr ⟨p, h⟩ : Ultrafilter ℕ ⊕ Free) := by
  unfold second
  simp only [h, dite_false]
  rfl

/-- A set is open when its traces on both copies are open. -/
noncomputable instance : TopologicalSpace DY :=
  TopologicalSpace.coinduced first inferInstance ⊔ TopologicalSpace.coinduced second inferInstance

/-- Openness in `DY`. -/
theorem isOpenIff {s : Set DY} : IsOpen s ↔ IsOpen (first ⁻¹' s) ∧ IsOpen (second ⁻¹' s) :=
  isOpen_sup

/-- The first copy is continuous. -/
theorem continuousFirst : Continuous first :=
  continuous_iff_coinduced_le.2 le_sup_left

/-- The second copy is continuous. -/
theorem continuousSecond : Continuous second :=
  continuous_iff_coinduced_le.2 le_sup_right

/-- The projection to `βℕ`. -/
def proj : DY → Ultrafilter ℕ
  | Sum.inl p => p
  | Sum.inr q => q.val

/-- The projection on the first copy. -/
theorem projFirst (p : Ultrafilter ℕ) : proj (first p) = p := rfl

/-- The projection on the second copy. -/
theorem projSecond (p : Ultrafilter ℕ) : proj (second p) = p := by
  by_cases h : p ∈ range (pure : ℕ → Ultrafilter ℕ)
  · rw [secondOfMem h]; rfl
  · rw [secondOfNotMem h]; rfl

/-- The second copy agrees with the first one at principal ultrafilters. -/
theorem secondPure (n : ℕ) : second (pure n) = first (pure n) :=
  secondOfMem ⟨n, rfl⟩

/-- A point of both copies is principal. -/
theorem existsPureOfSecondEqFirst {p q : Ultrafilter ℕ} (h : second q = first p) :
    ∃ n, p = pure n := by
  by_cases hq : q ∈ range (pure : ℕ → Ultrafilter ℕ)
  · rw [secondOfMem hq] at h
    obtain ⟨n, rfl⟩ := hq
    exact ⟨n, (Sum.inl_injective h).symm⟩
  · rw [secondOfNotMem hq] at h
    exact absurd h Sum.inr_ne_inl

/-- The projection is continuous. -/
theorem continuousProj : Continuous proj := by
  refine continuous_def.2 fun V hV ↦ isOpenIff.2 ⟨?_, ?_⟩
  · have : first ⁻¹' (proj ⁻¹' V) = V := by ext p; simp [projFirst]
    rw [this]; exact hV
  · have : second ⁻¹' (proj ⁻¹' V) = V := by ext p; simp [projSecond]
    rw [this]; exact hV

/-- Every point lies on one of the two copies over its projection. -/
theorem eqFirstOrSecond (z : DY) : z = first (proj z) ∨ z = second (proj z) := by
  rcases z with p | ⟨q, hq⟩
  · exact Or.inl rfl
  · refine Or.inr ?_
    exact (secondOfNotMem hq).symm

/-- The glued space is `T₁`. -/
instance : T1Space DY := by
  refine ⟨fun z ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpenIff]
  have hf : (first ⁻¹' {z}).Subsingleton := fun a ha b hb ↦ by
    rw [← projFirst a, ← projFirst b, show first a = z from ha, show first b = z from hb]
  have hs : (second ⁻¹' {z}).Subsingleton := fun a ha b hb ↦ by
    rw [← projSecond a, ← projSecond b, show second a = z from ha, show second b = z from hb]
  exact ⟨hf.finite.isClosed.isOpen_compl, hs.finite.isClosed.isOpen_compl⟩

/-- A principal ultrafilter is an isolated point of the glued space. -/
theorem isOpenSingletonFirstPure (n : ℕ) : IsOpen ({first (pure n)} : Set DY) := by
  have hpure : ({pure n} : Set (Ultrafilter ℕ)) = {u | {n} ∈ u} := by
    ext u
    simp only [mem_singleton_iff, mem_ofPred_eq]
    constructor
    · rintro rfl; exact Ultrafilter.mem_pure.2 rfl
    · intro h
      exact Ultrafilter.coe_le_coe.1 (Filter.le_pure_iff.2 h)
  refine isOpenIff.2 ⟨?_, ?_⟩
  · have : first ⁻¹' {first (pure n)} = {pure n} := by
      ext u; simp only [mem_preimage, mem_singleton_iff]
      exact ⟨fun h ↦ by rw [← projFirst u, h, projFirst], fun h ↦ h ▸ rfl⟩
    rw [this, hpure]; exact ultrafilter_isOpen_basic _
  · have : second ⁻¹' {first (pure n)} = {pure n} := by
      ext u; simp only [mem_preimage, mem_singleton_iff]
      exact ⟨fun h ↦ by rw [← projSecond u, h, projFirst], fun h ↦ h ▸ secondPure n⟩
    rw [this, hpure]; exact ultrafilter_isOpen_basic _

/-! ### The hyperspace -/

/-- The singleton of a point, as a point of the hyperspace. -/
def sing (z : DY) : UV DY := ⟨{z}⟩

/-- The empty set together with the singletons of the range of `f`. -/
def copySet (f : Ultrafilter ℕ → DY) : Set (UV DY) := insert ⟨∅⟩ (sing '' range f)

/-- The singletons of a copy, with the empty set, form a compact set. -/
theorem isCompactCopySet {f : Ultrafilter ℕ → DY} (hf : Continuous f) :
    IsCompact (copySet f) :=
  ((isCompact_range hf).image continuous_singleton).insert _

/-- The singletons of a copy, with the empty set, form a saturated set. -/
theorem isSaturatedCopySet (f : Ultrafilter ℕ → DY) : IsSaturated (copySet f) := by
  classical
  refine isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_
  have hopen := specLE_iff_forall_isOpen.1 hxy
  rcases hx with rfl | ⟨a, ha, rfl⟩
  · have hy := hopen (box ∅) (isOpen_box isOpen_empty) (by simp [box])
    refine Or.inl ?_
    rcases y with ⟨s⟩
    simp only [box, mem_ofPred_eq, subset_empty_iff, Finset.coe_eq_empty] at hy
    rw [hy]
  · have hsub : y.fs ⊆ {a} := by
      intro b hb
      by_contra hba
      rw [Finset.mem_singleton] at hba
      have hy := hopen (box {b}ᶜ) (isOpen_box isOpen_compl_singleton)
        (by simpa [box, sing] using hba)
      exact hy hb rfl
    rcases y with ⟨s⟩
    rcases Finset.subset_singleton_iff.1 hsub with h | h
    · exact Or.inl (by simp only at h; rw [h])
    · exact Or.inr ⟨a, ha, by simp only at h; rw [h]; rfl⟩

/-- The intersection of the two copies is not compact. -/
theorem notIsCompactInter : ¬ IsCompact (copySet first ∩ copySet second) := by
  intro hc
  have hcov : copySet first ∩ copySet second ⊆ ⋃ n : ℕ, box {first (pure n)} := by
    rintro x ⟨hx1, hx2⟩
    rcases hx1 with rfl | ⟨a, ⟨p, rfl⟩, rfl⟩
    · exact mem_iUnion.2 ⟨0, by simp [box]⟩
    · rcases hx2 with h | ⟨b, ⟨q, rfl⟩, hq⟩
      · exact absurd (congrArg UV.fs h) (by simp [sing])
      · have hqp : second q = first p := by
          simpa [sing] using congrArg UV.fs hq
        obtain ⟨n, rfl⟩ := existsPureOfSecondEqFirst hqp
        exact mem_iUnion.2 ⟨n, by simp [box, sing]⟩
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover _
    (fun n ↦ isOpen_box (isOpenSingletonFirstPure n)) hcov
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset t
  have hmem : sing (first (pure n)) ∈ copySet first ∩ copySet second :=
    ⟨Or.inr ⟨_, ⟨_, rfl⟩, rfl⟩, Or.inr ⟨_, ⟨pure n, rfl⟩, by rw [secondPure]⟩⟩
  obtain ⟨m, hm, hbox⟩ := mem_iUnion₂.1 (ht hmem)
  have hnm : first (pure n) = first (pure m) := by simpa [box, sing] using hbox
  have : n = m := Ultrafilter.pure_injective (Sum.inl_injective hnm)
  exact hn (this ▸ hm)

/-- The hyperspace is not coherent. -/
theorem notCoherentSpace : ¬ CoherentSpace (UV DY) := fun h ↦
  notIsCompactInter (h.isCompact_inter _ _ (isCompactCopySet continuousFirst)
    (isSaturatedCopySet _) (isCompactCopySet continuousSecond) (isSaturatedCopySet _))

/-- The hyperspace has no injective convergent sequence. -/
theorem notHasNontrivialConvergentSequence : ¬ HasNontrivialConvergentSequence (UV DY) := by
  classical
  rintro ⟨⟨F, G, hinj, hF⟩⟩
  obtain ⟨y, hy, hyU⟩ := exists_seq_of_tendsto hinj hF
  set G' : Finset (Ultrafilter ℕ) := G.fs.image proj
  obtain ⟨V, hV, hdisj⟩ := (G'.finite_toSet : (G' : Set (Ultrafilter ℕ)).Finite).t2_separation
  have hW : IsOpen (proj ⁻¹' ⋃ g ∈ G', V g) :=
    (isOpen_biUnion fun g _ ↦ (hV g).2).preimage continuousProj
  have hGW : (G.fs : Set DY) ⊆ proj ⁻¹' ⋃ g ∈ G', V g := fun x hx ↦
    mem_biUnion (Finset.mem_image_of_mem proj hx) (hV _).1
  have hfreq : ∃ g ∈ G', ∃ᶠ k in atTop, proj (y k) ∈ V g := by
    by_contra hcon
    push Not at hcon
    have h1 := (eventually_all_finset G').2 hcon
    obtain ⟨k, hk1, hk2⟩ := (h1.and (hyU _ hW hGW)).exists
    obtain ⟨g, hg, hkg⟩ := mem_iUnion₂.1 hk2
    exact hk1 g hg hkg
  obtain ⟨g, hg, hgf⟩ := hfreq
  set S : Set ℕ := {k | proj (y k) ∈ V g}
  have hS : S.Infinite := Nat.frequently_atTop_iff_infinite.1 hgf
  set A : Set (Ultrafilter ℕ) := proj '' (y '' S)
  have hA : A.Infinite := by
    intro hAf
    refine (hS.image hy.injOn) ((hAf.biUnion fun a _ ↦
      (toFinite ({first a, second a} : Set DY))).subset ?_)
    intro z hz
    refine mem_biUnion (mem_image_of_mem proj hz) ?_
    rcases eqFirstOrSecond z with h | h
    · exact Or.inl h
    · exact Or.inr h
  have hfin : ∀ W : Set (Ultrafilter ℕ), IsOpen W → g ∈ W → (A \ W).Finite := by
    intro W hWo hgW
    set U : Set DY := proj ⁻¹' ((W ∩ V g) ∪ ⋃ g' ∈ G'.erase g, V g')
    have hUo : IsOpen U :=
      ((hWo.inter (hV g).2).union (isOpen_biUnion fun g' _ ↦ (hV g').2)).preimage continuousProj
    have hGU : (G.fs : Set DY) ⊆ U := by
      intro x hx
      have hxG' : proj x ∈ G' := Finset.mem_image_of_mem proj hx
      by_cases hgg : proj x = g
      · exact Or.inl ⟨hgg ▸ hgW, hgg ▸ (hV _).1⟩
      · exact Or.inr (mem_biUnion (Finset.mem_erase.2 ⟨hgg, hxG'⟩) (hV _).1)
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hyU U hUo hGU)
    refine ((finite_lt_nat N).image (proj ∘ y)).subset ?_
    rintro _ ⟨⟨_, ⟨k, hkS, rfl⟩, rfl⟩, haW⟩
    refine ⟨k, ?_, rfl⟩
    by_contra hle
    rcases hN k (not_lt.1 hle) with h | h
    · exact haW h.1
    · obtain ⟨g', hg', hkg'⟩ := mem_iUnion₂.1 h
      obtain ⟨hne, hg'G⟩ := Finset.mem_erase.1 hg'
      exact Set.disjoint_left.1 (hdisj (Finset.mem_coe.2 hg) (Finset.mem_coe.2 hg'G)
        (Ne.symm hne)) hkS hkg'
  let z : ℕ → Ultrafilter ℕ := fun k ↦ (hA.natEmbedding A k : Ultrafilter ℕ)
  have hz : Injective z := Subtype.val_injective.comp (hA.natEmbedding A).injective
  refine not_hasNontrivialConvergentSequence_betaNat
    ⟨⟨z, g, hz, tendsto_nhds.2 fun W hWo hgW ↦ ?_⟩⟩
  have hT := ((hfin W hWo hgW).preimage hz.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at hT
  filter_upwards [hT] with k hk
  by_contra hkW
  exact hk ⟨(hA.natEmbedding A k).prop, hkW⟩

end TopologyByExample.DoubledBetaNat
