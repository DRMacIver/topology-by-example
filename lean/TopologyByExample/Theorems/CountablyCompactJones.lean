/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
public import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
public import TopologyByExample.Theorems.DoubleJonesConnected
public import Mathlib.Topology.Separation.Connected
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Tactic.TypeStar

/-!
# Double Jones spaces with countably compact levels

Let `Y` be a countably compact space and let `H` and `K` be disjoint closed subsets of `Y` such that
any open sets `U ⊇ H` and `V ⊇ K` have closures that meet. The values of a continuous real
function at all levels of the double Jones space give a continuous map from `Y` to a countable
product of lines. The images of `H` and `K` under it are compact, so they meet, and the function
takes the same value at both ends. So the double Jones space is not completely regular, and neither
is its half above a level.

The argument for the double Jones space is by Deklan Webster.

## Main statements

* `TopologyByExample.DoubleJones.Data.ofGraph`, `entangled_ofGraph`: two such sets in a
  product of a countably compact space with another space.
* `TopologyByExample.DoubleJones.Data.not_completelyRegularSpace`,
  `TopologyByExample.DoubleJones.Data.not_completelyRegularSpace_half`.
* `TopologyByExample.DoubleJones.Data.Half`: the levels from `0` on, with the upper end.
* `TopologyByExample.DoubleJones.Data.totallySeparatedSpace_half`,
  `TopologyByExample.DoubleJones.Data.totallyDisconnectedSpace`: levels that are locally compact,
  totally disconnected and Hausdorff.
* `TopologyByExample.DoubleJones.Data.separableSpace`, `exists_countable_of_separableSpace`,
  `completelyNormalSpace`, `not_weaklyLocallyCompactSpace`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster,
and by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Let `R` be countably compact, let `φ : R → S` and `j : R → T` be continuous, and let `q` be in
the closure of the range of `j`. Then two open subsets of `S × T` that contain all the points
`(φ r, q)` and all the points `(φ r, j r)`, respectively, meet. -/
theorem not_disjoint_of_mem_closure {R S T : Type*} [TopologicalSpace R] [TopologicalSpace S]
    [TopologicalSpace T] [CountablyCompactSpace R] {φ : R → S} (hφ : Continuous φ) {j : R → T}
    (hj : Continuous j) {q : T} (hq : q ∈ closure (range j)) {U V : Set (S × T)} (hU : IsOpen U)
    (hV : IsOpen V) (hUq : ∀ r, (φ r, q) ∈ U) (hVj : ∀ r, (φ r, j r) ∈ V) : ¬ Disjoint U V := by
  obtain ⟨u, -, hu⟩ := exists_seq_of_forall_finset_exists (fun _ : R ↦ True)
    (fun a b ↦ (φ a, j b) ∈ U) (fun s _ ↦ by
      have hO : (⋂ a ∈ s, {t | (φ a, t) ∈ U}) ∈ 𝓝 q :=
        (biInter_finset_mem s).2 fun a _ ↦ (hU.preimage (by fun_prop)).mem_nhds (hUq a)
      obtain ⟨_, ht, r, rfl⟩ := mem_closure_iff_nhds.1 hq _ hO
      exact ⟨r, trivial, fun a ha ↦ mem_iInter₂.1 ht a ha⟩)
  obtain ⟨r, -, hr⟩ := CountablyCompactSpace.isCountablyCompact_univ (E := R)
    (f := map u atTop) (by simp)
  obtain ⟨W, hW, hWr⟩ := mapClusterPt_iff_ultrafilter.1 (hr : MapClusterPt r atTop u)
  have h1 (m : ℕ) : (φ (u m), j r) ∈ closure U :=
    mem_closure_of_tendsto (tendsto_const_nhds.prodMk_nhds ((hj.tendsto r).comp hWr))
      (hW ((eventually_gt_atTop m).mono fun n hn ↦ hu m n hn))
  have h2 : (φ r, j r) ∈ closure U :=
    isClosed_closure.mem_of_tendsto (((hφ.tendsto r).comp hWr).prodMk_nhds tendsto_const_nhds)
      (.of_forall h1)
  exact fun hd ↦ disjoint_left.1 (hd.closure_left hV) h2 (hVj r)

/-- In a normal space, disjoint closed sets have open neighbourhoods with disjoint closures. -/
theorem exists_open_disjoint_closure {Y : Type*} [TopologicalSpace Y] [NormalSpace Y] {A B : Set Y}
    (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    ∃ U V : Set Y, (IsOpen U ∧ A ⊆ U) ∧ (IsOpen V ∧ B ⊆ V) ∧ Disjoint (closure U) (closure V) := by
  obtain ⟨U, hU, hAU, hUB⟩ :=
    normal_exists_closure_subset hA hB.isOpen_compl hd.subset_compl_right
  obtain ⟨V, hV, hBV, hVU⟩ := normal_exists_closure_subset hB isClosed_closure.isOpen_compl
    (disjoint_left.2 fun x hx hx' ↦ hUB hx' hx).subset_compl_right
  exact ⟨U, V, ⟨hU, hAU⟩, ⟨hV, hBV⟩, disjoint_left.2 fun x hx hx' ↦ hVU hx' hx⟩

namespace DoubleJones.Data

/-- Any open neighbourhoods of the two glued sets have closures that meet. -/
def Entangled {Y : Type*} [TopologicalSpace Y] (d : Data Y) : Prop :=
  ∀ U V : Set Y, IsOpen U → IsOpen V → d.H ⊆ U → d.K ⊆ V → (closure U ∩ closure V).Nonempty

/-- The closed sets `S × {q}` and `{(φ r, j r) : r ∈ R}` of the product `S × T`, for a closed
embedding `φ : R → S` and a continuous map `j : R → T` that omits the point `q`. -/
def ofGraph {R S T : Type*} [TopologicalSpace R] [TopologicalSpace S] [TopologicalSpace T]
    [T2Space T] {φ : R → S} (hφ : IsClosedEmbedding φ) {j : R → T} (hj : Continuous j) {q : T}
    (hne : ∀ r, j r ≠ q) : Data (S × T) where
  H := {p | p.2 = q}
  K := range fun r ↦ (φ r, j r)
  closedH := isClosed_singleton.preimage continuous_snd
  closedK := by
    have h : IsClosed {p : R × T | j p.1 = p.2} :=
      isClosed_eq (hj.comp continuous_fst) continuous_snd
    convert (hφ.prodMap (.id : IsClosedEmbedding (id : T → T))).isClosedMap _ h
    ext ⟨x, t⟩
    constructor
    · rintro ⟨r, hr⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hr
      exact ⟨(r, j r), rfl, rfl⟩
    · rintro ⟨⟨r, t'⟩, h, hr⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hr
      exact ⟨r, Prod.ext rfl h⟩
  disjoint := by
    rw [disjoint_left]
    rintro _ h ⟨r, rfl⟩
    exact hne r h

/-- Any open neighbourhoods of the sets `S × {q}` and `{(φ r, j r) : r ∈ R}` meet, if `R` is
countably compact and `q` is in the closure of the range of `j`. -/
theorem nonempty_inter_ofGraph {R S T : Type*} [TopologicalSpace R] [TopologicalSpace S]
    [TopologicalSpace T] [T2Space T] [CountablyCompactSpace R] {φ : R → S}
    (hφ : IsClosedEmbedding φ) {j : R → T} (hj : Continuous j) {q : T}
    (hq : q ∈ closure (range j)) (hne : ∀ r, j r ≠ q) {U V : Set (S × T)} (hU : IsOpen U)
    (hV : IsOpen V) (hHU : (ofGraph hφ hj hne).H ⊆ U) (hKV : (ofGraph hφ hj hne).K ⊆ V) :
    (U ∩ V).Nonempty :=
  not_disjoint_iff_nonempty_inter.1 (not_disjoint_of_mem_closure hφ.continuous hj hq hU hV
    (fun _ ↦ hHU rfl) (fun r ↦ hKV ⟨r, rfl⟩))

/-- Any open neighbourhoods of the sets `S × {q}` and `{(φ r, j r) : r ∈ R}` have closures that
meet, if `R` is countably compact and `q` is in the closure of the range of `j`. -/
theorem entangled_ofGraph {R S T : Type*} [TopologicalSpace R] [TopologicalSpace S]
    [TopologicalSpace T] [T2Space T] [CountablyCompactSpace R] {φ : R → S}
    (hφ : IsClosedEmbedding φ) {j : R → T} (hj : Continuous j) {q : T}
    (hq : q ∈ closure (range j)) (hne : ∀ r, j r ≠ q) :
    (ofGraph hφ hj hne).Entangled := fun _ _ hU hV hHU hKV ↦
  (nonempty_inter_ofGraph hφ hj hq hne hU hV hHU hKV).mono
    (inter_subset_inter subset_closure subset_closure)

/-- A space with such a pair of closed sets is not normal. -/
theorem Entangled.not_normalSpace {Y : Type*} [TopologicalSpace Y] {d : Data Y}
    (h : d.Entangled) : ¬ NormalSpace Y := by
  intro _
  obtain ⟨U, V, hU, hV, hd⟩ := exists_open_disjoint_closure d.closedH d.closedK d.disjoint
  exact (h U V hU.1 hV.1 hU.2 hV.2).ne_empty hd.inter_eq

end DoubleJones.Data

namespace DoubleJones.Data

variable {Y : Type*} [TopologicalSpace Y] (d : Data Y)

/-! ### The half above a level -/

/-- The levels from `0` on, together with the upper end. -/
def half : Set (Space d) := d.quotient '' Raw.upper 0

/-- The half is closed. -/
theorem isClosed_half : IsClosed d.half := d.isClosedMap _ (Raw.isClopen_upper 0).1

/-- The half of a sequentially compact double Jones space is sequentially compact. -/
instance instSeqCompactSpaceHalf [SeqCompactSpace Y] : SeqCompactSpace d.half :=
  isSeqCompact_iff_seqCompactSpace.1 fun u hu ↦ by
    obtain ⟨a, φ, hφ, ha⟩ := SeqCompactSpace.tendsto_subseq u
    exact ⟨a, d.isClosed_half.mem_of_tendsto ha (.of_forall fun _ ↦ hu _), φ, hφ, ha⟩

/-- The upper end belongs to the half. -/
theorem pos_mem_half : (Space.pos : Space d) ∈ d.half := ⟨.pos, trivial, rfl⟩

/-- The levels from `0` on belong to the half. -/
theorem chart_mem_half {n : ℤ} (hn : 0 ≤ n) (y : Y) : d.chart n y ∈ d.half :=
  ⟨.layer n y, hn, rfl⟩

/-- The lower end does not belong to the half. -/
theorem neg_notMem_half : (Space.neg : Space d) ∉ d.half := by
  rintro ⟨_ | _ | ⟨n, y⟩, h, h'⟩
  · exact h
  · cases h'
  · cases h'

/-- The levels from `0` on of the double Jones space, together with the upper end. -/
abbrev Half : Type _ := d.half

/-! ### Complete regularity -/

variable {d}

/-- If neighbourhoods of the two sets always have closures that meet, then the first set is not
empty. -/
theorem Entangled.nonempty_H (h : d.Entangled) : d.H.Nonempty := by
  by_contra! h'
  simpa using h ∅ univ isOpen_empty isOpen_univ h'.subset (subset_univ _)

/-- If neighbourhoods of the two sets always have closures that meet, then the second set is not
empty. -/
theorem Entangled.nonempty_K (h : d.Entangled) : d.K.Nonempty := by
  by_contra! h'
  simpa using h univ ∅ isOpen_univ isOpen_empty (subset_univ _) h'.subset

/-- A continuous map from a countably compact space to a metrizable space identifies a point of `H`
with a point of `K`, if neighbourhoods of these two sets always have closures that meet. -/
theorem exists_apply_eq [CountablyCompactSpace Y] (h : d.Entangled) {M : Type*}
    [TopologicalSpace M] [MetrizableSpace M] {F : Y → M} (hF : Continuous F) :
    ∃ u ∈ d.H, ∃ v ∈ d.K, F u = F v := by
  have closed (A : Set Y) (hA : IsClosed A) : IsClosed (F '' A) := by
    let _ := metrizableSpaceMetric M
    exact (hA.isCountablyCompact.image hF).isSeqCompact.isCompact.isClosed
  by_cases hd : Disjoint (F '' d.H) (F '' d.K)
  · let _ := metrizableSpaceMetric M
    obtain ⟨U, V, ⟨hU, hU'⟩, ⟨hV, hV'⟩, hUV⟩ :=
      exists_open_disjoint_closure (closed _ d.closedH) (closed _ d.closedK) hd
    obtain ⟨y, hy, hy'⟩ := h _ _ (hU.preimage hF) (hV.preimage hF)
      (fun u hu ↦ hU' (mem_image_of_mem _ hu)) (fun v hv ↦ hV' (mem_image_of_mem _ hv))
    exact (disjoint_left.1 hUV (hF.closure_preimage_subset _ hy)
      (hF.closure_preimage_subset _ hy')).elim
  · obtain ⟨_, ⟨u, hu, rfl⟩, v, hv, he⟩ := not_disjoint_iff.1 hd
    exact ⟨u, hu, v, hv, he.symm⟩

/-- For continuous maps on the levels that agree at glued points, there is a point of `H` at which
they take the same value from one level on. -/
theorem exists_forall_ge_apply_eq [CountablyCompactSpace Y] (h : d.Entangled)
    {M : Type*} [TopologicalSpace M] [MetrizableSpace M] {f : ℤ → Y → M}
    (hf : ∀ n, Continuous (f n)) {I : Set ℤ}
    (hI : ∀ n ∈ I, n + 1 ∈ I)
    (hglue : ∀ n ∈ I, ∀ x, d.chart n x = d.chart (n + 1) x → f n x = f (n + 1) x) :
    ∃ u ∈ d.H, ∀ m ∈ I, ∀ n ≥ m, f n u = f m u := by
  obtain ⟨u, hu, v, hv, he⟩ := exists_apply_eq h (continuous_pi hf : Continuous fun y n ↦ f n y)
  have he' (n : ℤ) : f n u = f n v := congrFun he n
  have hstep (n : ℤ) (hn : n ∈ I) : f n u = f (n + 1) u := by
    by_cases hn' : n % 2 = 0
    · exact hglue _ hn _ (d.chart_add_one_of_even hn' hu)
    · rw [he', he']
      exact hglue _ hn _ (d.chart_add_one_of_odd hn' hv)
  refine ⟨u, hu, fun m hm n hmn ↦ ?_⟩
  have : n ∈ I ∧ f n u = f m u := by
    obtain ⟨k, rfl⟩ := Int.le.dest hmn
    clear hmn
    induction k with
    | zero => simpa using hm
    | succ k ih =>
      rw [Nat.cast_succ, ← add_assoc]
      exact ⟨hI _ ih.1, (hstep _ ih.1).symm.trans ih.2⟩
  exact this.2

/-- Every continuous map from the double Jones space to a metrizable space takes the same value at
both ends, if the levels are countably compact and neighbourhoods of the two glued sets always have
closures that meet. -/
theorem apply_neg_eq_apply_pos [CountablyCompactSpace Y] (h : d.Entangled)
    {M : Type*} [TopologicalSpace M] [MetrizableSpace M] {f : Space d → M} (hf : Continuous f) :
    f .neg = f .pos := by
  obtain ⟨u, -, hu⟩ := exists_forall_ge_apply_eq h (I := univ)
    (fun n ↦ hf.comp (d.continuous_chart n)) (fun _ _ ↦ trivial) (fun n _ x h ↦ congrArg f h)
  have hc (n : ℤ) : f (d.chart n u) = f (d.chart 0 u) := by
    rcases le_total 0 n with hn | hn
    · exact hu 0 trivial n hn
    · exact (hu n trivial 0 hn).symm
  have hneg := (hf.tendsto _).comp (d.tendsto_neg fun _ ↦ u)
  have hpos := (hf.tendsto _).comp (d.tendsto_pos fun _ ↦ u)
  exact (tendsto_nhds_unique (hneg.congr hc) tendsto_const_nhds).trans
    (tendsto_nhds_unique (hpos.congr hc) tendsto_const_nhds).symm

/-- The double Jones space is not completely regular, if the levels are countably compact and
neighbourhoods of the two glued sets always have closures that meet. -/
theorem not_completelyRegularSpace [CountablyCompactSpace Y] (h : d.Entangled) :
    ¬ CompletelyRegularSpace (Space d) := by
  intro hr
  obtain ⟨f, hf, hf0, hf1⟩ := hr.completely_regular .pos {.neg} d.isClosed_singleton_neg (by simp)
  have := apply_neg_eq_apply_pos h hf
  rw [hf0, hf1 rfl] at this
  exact one_ne_zero this

/-- The double Jones space is not totally separated, if the levels are countably compact and
neighbourhoods of the two glued sets always have closures that meet. -/
theorem not_totallySeparatedSpace [CountablyCompactSpace Y] (h : d.Entangled) :
    ¬ TotallySeparatedSpace (Space d) := by
  classical
  intro ht
  obtain ⟨G, hG, h1, h2⟩ := (totallySeparatedSpace_iff_exists_isClopen.1 ht)
    (show (Space.neg : Space d) ≠ Space.pos by simp)
  have := apply_neg_eq_apply_pos h ((continuous_boolIndicator_iff_isClopen G).2 hG)
  rw [(mem_iff_boolIndicator _ _).1 h1, (notMem_iff_boolIndicator _ _).1 h2] at this
  cases this

/-- The double Jones space is not functionally Hausdorff, if the levels are countably compact and
neighbourhoods of the two glued sets always have closures that meet. -/
theorem not_functionallyHausdorffSpace [CountablyCompactSpace Y] (h : d.Entangled) :
    ¬ FunctionallyHausdorffSpace (Space d) := fun ht ↦ by
  obtain ⟨f, h0, h1⟩ := ht.exists_continuousMap Space.neg Space.pos (by simp)
  exact zero_ne_one (h0.symm.trans ((apply_neg_eq_apply_pos h f.continuous).trans h1))

/-- The half of the double Jones space is not completely regular either: the upper end cannot be
separated from the copy of `H` on level `0`. -/
theorem not_completelyRegularSpace_half [CountablyCompactSpace Y]
    (h : d.Entangled) : ¬ CompletelyRegularSpace d.Half := by
  intro hr
  let C : Set d.Half := Subtype.val ⁻¹' (d.chart 0 '' d.H)
  have hC : IsClosed C :=
    ((d.closedEmbedding_chart 0).isClosedMap _ d.closedH).preimage continuous_subtypeVal
  obtain ⟨f, hf, hf0, hf1⟩ := hr.completely_regular ⟨.pos, d.pos_mem_half⟩ C hC (by
    rintro ⟨y, -, h⟩
    cases h)
  let g (n : ℤ) (y : Y) : unitInterval :=
    f ⟨d.chart (max n 0) y, d.chart_mem_half (le_max_right _ _) y⟩
  obtain ⟨u, hu, hc⟩ := exists_forall_ge_apply_eq h (f := g) (I := Ici 0)
    (fun n ↦ hf.comp ((d.continuous_chart _).subtype_mk _))
    (fun n hn ↦ mem_Ici.2 (by have := mem_Ici.1 hn; omega))
    (fun n hn y he ↦ by
      refine congrArg f (Subtype.ext ?_)
      change d.chart (max n 0) y = d.chart (max (n + 1) 0) y
      have := mem_Ici.1 hn
      rw [max_eq_left this, max_eq_left (by omega), he])
  have h1 : g 0 u = 1 := hf1 (show _ ∈ C from ⟨u, hu, by simp⟩)
  have ht : Tendsto (fun n : ℤ ↦ g n u) atTop (𝓝 0) := by
    rw [← hf0]
    refine (hf.tendsto _).comp (tendsto_subtype_rng.2 ?_)
    refine (d.tendsto_pos fun _ ↦ u).congr' ?_
    filter_upwards [eventually_ge_atTop 0] with n hn
    rw [max_eq_left hn]
  have h0 : Tendsto (fun _ : ℤ ↦ (1 : unitInterval)) atTop (𝓝 0) := by
    refine ht.congr' ?_
    filter_upwards [eventually_ge_atTop 0] with n hn
    rw [← h1]
    exact hc 0 (mem_Ici.2 le_rfl) n hn
  exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds h0)

variable (d)

/-! ### Separation of points by clopen sets -/

/-- Every point other than the two ends has arbitrarily small compact open neighbourhoods, if the
levels are locally compact, totally disconnected and Hausdorff. -/
theorem exists_isClopen_chart [T2Space Y] [LocallyCompactSpace Y] [TotallyDisconnectedSpace Y]
    (n : ℤ) (y : Y) {x : Space d} (hx : d.chart n y ≠ x) :
    ∃ G : Set (Space d), IsClopen G ∧ d.chart n y ∈ G ∧ x ∉ G := by
  classical
  -- the part of the level near `y` that is glued in the same way as `y`
  let A : Set Y := (if y ∈ d.H then univ else d.Hᶜ) ∩ (if y ∈ d.K then univ else d.Kᶜ) ∩
    (match x with | .point _ z => if z = y then univ else {z}ᶜ | _ => univ)
  have hA : IsOpen A := by
    refine IsOpen.inter (IsOpen.inter ?_ ?_) ?_
    · split_ifs
      exacts [isOpen_univ, d.closedH.isOpen_compl]
    · split_ifs
      exacts [isOpen_univ, d.closedK.isOpen_compl]
    · rcases x with _ | _ | ⟨m, z⟩
      · exact isOpen_univ
      · exact isOpen_univ
      · change IsOpen (if z = y then univ else {z}ᶜ)
        split_ifs
        exacts [isOpen_univ, isOpen_compl_singleton]
  have hyA : y ∈ A := by
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · split_ifs with h
      exacts [trivial, h]
    · split_ifs with h
      exacts [trivial, h]
    · rcases x with _ | _ | ⟨m, z⟩
      · trivial
      · trivial
      · change y ∈ (if z = y then univ else {z}ᶜ : Set Y)
        split_ifs with h
        exacts [trivial, fun h' ↦ h h'.symm]
  obtain ⟨C, hC, hyC, hCA⟩ := exists_compact_subset hA hyA
  obtain ⟨W, hW, hyW, hWC⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 inferInstance).mem_nhds_iff.1
      (isOpen_interior.mem_nhds hyC)
  have hWA : W ⊆ A := hWC.trans (interior_subset.trans hCA)
  have hWK : IsCompact W := hC.of_isClosed_subset hW.isClosed (hWC.trans interior_subset)
  have hslot (z : Y) (hz : z ∈ W) (k m : ℤ) (h1 : d.slot k z = d.slot m z)
      (h2 : d.slot m y = d.slot n y) : d.slot k y = d.slot n y := by
    have hz1 := (hWA hz).1.1
    have hz2 := (hWA hz).1.2
    by_cases hH : y ∈ d.H
    · have hK : y ∉ d.K := fun h ↦ disjoint_left.1 d.disjoint hH h
      simp only [hK, ↓reduceIte, mem_compl_iff] at hz2
      simp only [slot, hH, ↓reduceIte] at h2 ⊢
      by_cases hzH : z ∈ d.H
      · simp only [slot, hzH, ↓reduceIte] at h1
        omega
      · simp only [slot, hzH, hz2, ↓reduceIte] at h1
        omega
    · simp only [hH, ↓reduceIte, mem_compl_iff] at hz1
      by_cases hK : y ∈ d.K
      · simp only [slot, hH, hK, ↓reduceIte] at h2 ⊢
        by_cases hzK : z ∈ d.K
        · simp only [slot, hz1, hzK, ↓reduceIte] at h1
          omega
        · simp only [slot, hz1, hzK, ↓reduceIte] at h1
          omega
      · simp only [hK, ↓reduceIte, mem_compl_iff] at hz2
        simp only [slot, hH, hK, hz1, hz2, ↓reduceIte] at h1 h2 ⊢
        omega
  let J : Finset ℤ := (Finset.Icc (n - 1) (n + 1)).filter fun m ↦ d.slot m y = d.slot n y
  have hJ (m : ℤ) : m ∈ J ↔ d.slot m y = d.slot n y := by
    refine ⟨fun h ↦ (Finset.mem_filter.1 h).2, fun h ↦ Finset.mem_filter.2 ⟨?_, h⟩⟩
    have := d.nearby h
    exact Finset.mem_Icc.2 (by omega)
  let G : Set (Space d) := ⋃ m ∈ J, d.chart m '' W
  have hpre (k : ℤ) : d.chart k ⁻¹' G = if k ∈ J then W else ∅ := by
    ext z
    constructor
    · intro hz
      obtain ⟨m, hm, w, hw, he⟩ := mem_iUnion₂.1 hz
      obtain ⟨h1, rfl⟩ := Space.point.inj he
      have : k ∈ J := (hJ k).2 (hslot w hw k m h1.symm ((hJ m).1 hm))
      simpa only [this, ↓reduceIte] using hw
    · intro hz
      split_ifs at hz with h
      · exact mem_iUnion₂.2 ⟨k, h, z, hz, rfl⟩
      · exact hz.elim
  have hGo : IsOpen G := by
    refine d.isOpen_iff.2 ⟨fun k ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
    · rw [hpre]
      split_ifs
      exacts [hW.isOpen, isOpen_empty]
    · obtain ⟨m, _, w, _, he⟩ := mem_iUnion₂.1 h
      cases he
    · obtain ⟨m, _, w, _, he⟩ := mem_iUnion₂.1 h
      cases he
  have hGc : IsCompact G := J.isCompact_biUnion fun m _ ↦ hWK.image (d.continuous_chart m)
  refine ⟨G, ⟨hGc.isClosed, hGo⟩, mem_iUnion₂.2 ⟨n, (hJ n).2 rfl, y, hyW, rfl⟩, fun hxG ↦ ?_⟩
  obtain ⟨m, hm, w, hw, rfl⟩ := mem_iUnion₂.1 hxG
  have hw' := (hWA hw).2
  by_cases hwy : w = y
  · subst hwy
    exact hx (congrArg (Space.point · w) ((hJ m).1 hm).symm)
  · change w ∈ (if w = y then univ else {w}ᶜ : Set Y) at hw'
    simp only [hwy, ↓reduceIte, mem_compl_iff, mem_singleton_iff, not_true_eq_false] at hw'

/-- The half of the double Jones space over a locally compact, totally disconnected Hausdorff space
is totally separated. -/
theorem totallySeparatedSpace_half [T2Space Y] [LocallyCompactSpace Y]
    [TotallyDisconnectedSpace Y] : TotallySeparatedSpace d.Half := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun a b hab ↦ ?_
  have hchart (a : d.Half) : a.val = .pos ∨ ∃ n y, a.val = d.chart n y := by
    obtain ⟨_, ⟨_ | _ | ⟨n, y⟩, h, rfl⟩⟩ := a
    · exact h.elim
    · exact .inl rfl
    · exact .inr ⟨n, y, rfl⟩
  have hab' : a.val ≠ b.val := fun h ↦ hab (Subtype.ext h)
  rcases hchart a with ha | ⟨n, y, ha⟩
  · rcases hchart b with hb | ⟨n, y, hb⟩
    · exact (hab' (ha.trans hb.symm)).elim
    · obtain ⟨G, hG, hbG, haG⟩ := d.exists_isClopen_chart n y (x := a) (hb ▸ hab'.symm)
      exact ⟨(Subtype.val ⁻¹' G)ᶜ, (hG.preimage continuous_subtypeVal).compl, haG,
        fun h ↦ h (hb ▸ hbG : b.val ∈ G)⟩
  · obtain ⟨G, hG, haG, hbG⟩ := d.exists_isClopen_chart n y (x := b) (ha ▸ hab')
    exact ⟨Subtype.val ⁻¹' G, hG.preimage continuous_subtypeVal, (ha ▸ haG : a.val ∈ G), hbG⟩

/-- The double Jones space over a locally compact, totally disconnected Hausdorff space is totally
disconnected. -/
theorem totallyDisconnectedSpace [T2Space Y] [LocallyCompactSpace Y]
    [TotallyDisconnectedSpace Y] : TotallyDisconnectedSpace (Space d) := by
  refine ⟨fun C _ hC a ha b hb ↦ ?_⟩
  by_contra hab
  have key (n : ℤ) (y : Y) (x : Space d) (hx : x ∈ C) (hy : d.chart n y ∈ C) :
      d.chart n y = x := by
    by_contra h
    obtain ⟨G, hG, h1, h2⟩ := d.exists_isClopen_chart n y h
    exact h2 (hC.subset_isClopen hG ⟨_, hy, h1⟩ hx)
  have hends : C ⊆ {.neg, .pos} := by
    intro x hx
    obtain ⟨_ | _ | ⟨n, y⟩, rfl⟩ := d.surjective_quotient x
    · exact .inl rfl
    · exact .inr rfl
    · exact (hab ((key n y a ha hx).symm.trans (key n y b hb hx))).elim
  exact hC.infinite_of_nontrivial ⟨a, ha, b, hb, hab⟩
    ((toFinite ({.neg, .pos} : Set (Space d))).subset hends)

/-! ### Countability -/

/-- If the level space is separable, every level is contained in the closure of a countable subset
of that level. -/
theorem exists_countable_subset_closure [SeparableSpace Y] :
    ∃ D : ℤ → Set (Space d), (∀ n, (D n).Countable) ∧ (∀ n, D n ⊆ range (d.chart n)) ∧
      ∀ n, range (d.chart n) ⊆ closure (D n) := by
  obtain ⟨D, hD, hDd⟩ := exists_countable_dense Y
  refine ⟨fun n ↦ d.chart n '' D, fun n ↦ hD.image _, fun n ↦ image_subset_range _ _, fun n ↦ ?_⟩
  rw [← image_univ, ← hDd.closure_eq]
  exact image_closure_subset_closure_image (d.continuous_chart n)

/-- The double Jones space over a nonempty separable space is separable. -/
theorem separableSpace [SeparableSpace Y] [Nonempty Y] : SeparableSpace (Space d) := by
  obtain ⟨D, hD, -, hDc⟩ := d.exists_countable_subset_closure
  have hch (n : ℤ) (y : Y) : d.chart n y ∈ closure (⋃ n, D n) :=
    closure_mono (subset_iUnion D n) (hDc n (mem_range_self y))
  refine ⟨⋃ n, D n, countable_iUnion hD, fun x ↦ ?_⟩
  obtain ⟨_ | _ | ⟨n, y⟩, rfl⟩ := d.surjective_quotient x
  · exact isClosed_closure.mem_of_tendsto (d.tendsto_neg fun _ ↦ Classical.arbitrary Y)
      (.of_forall fun n ↦ hch n _)
  · exact isClosed_closure.mem_of_tendsto (d.tendsto_pos fun _ ↦ Classical.arbitrary Y)
      (.of_forall fun n ↦ hch n _)
  · exact hch n y

/-- The half over a nonempty separable space is separable. -/
theorem separableSpace_half [SeparableSpace Y] [Nonempty Y] : SeparableSpace d.Half := by
  obtain ⟨D, hD, hDr, hDc⟩ := d.exists_countable_subset_closure
  let E : Set (Space d) := ⋃ n ∈ Ici (0 : ℤ), D n
  have hE : E.Countable := (to_countable _).biUnion fun n _ ↦ hD n
  have hEh : E ⊆ d.half := iUnion₂_subset fun n hn x hx ↦ by
    obtain ⟨y, rfl⟩ := hDr n hx
    exact d.chart_mem_half hn y
  have hch (n : ℤ) (hn : 0 ≤ n) (y : Y) : d.chart n y ∈ closure E :=
    closure_mono (subset_iUnion₂_of_subset n hn Subset.rfl) (hDc n (mem_range_self y))
  have hcl : d.half ⊆ closure E := by
    rintro _ ⟨_ | _ | ⟨n, y⟩, h, rfl⟩
    · exact h.elim
    · exact isClosed_closure.mem_of_tendsto (d.tendsto_pos fun _ ↦ Classical.arbitrary Y)
        ((eventually_ge_atTop 0).mono fun n hn ↦ hch n hn _)
    · exact hch n h y
  refine ⟨Subtype.val ⁻¹' E, hE.preimage Subtype.val_injective, fun x ↦ ?_⟩
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, Subtype.image_preimage_coe,
    inter_eq_right.2 hEh]
  exact hcl x.property

/-- If a countable set is dense in the part of level `0` outside the glued sets, then a countable
subset of a level is dense in the complement of these sets. -/
theorem exists_countable_compl_subset_closure {E : Set (Space d)} (hE : E.Countable)
    (h : d.chart 0 '' (d.H ∪ d.K)ᶜ ⊆ closure E) :
    ∃ D : Set Y, D.Countable ∧ (d.H ∪ d.K)ᶜ ⊆ closure D := by
  refine ⟨d.chart 0 ⁻¹' E, hE.preimage (d.closedEmbedding_chart 0).injective, fun y hy ↦ ?_⟩
  refine mem_closure_iff.2 fun O hO hyO ↦ ?_
  have hO' : IsOpen (O ∩ (d.H ∪ d.K)ᶜ) := hO.inter (d.closedH.union d.closedK).isOpen_compl
  have ho := d.isOpen_chart_image hO'
    (disjoint_left.2 fun z hz hz' ↦ hz.2 (.inl hz'))
    (disjoint_left.2 fun z hz hz' ↦ hz.2 (.inr hz')) 0
  obtain ⟨_, ⟨z, hz, rfl⟩, hzE⟩ := mem_closure_iff.1 (h (mem_image_of_mem _ hy)) _ ho
    (mem_image_of_mem _ ⟨hyO, hy⟩)
  exact ⟨z, hz.1, hzE⟩

/-- If the double Jones space is separable, then a countable subset of a level is dense in the
complement of the glued sets. -/
theorem exists_countable_of_separableSpace (h : SeparableSpace (Space d)) :
    ∃ D : Set Y, D.Countable ∧ (d.H ∪ d.K)ᶜ ⊆ closure D := by
  obtain ⟨E, hE, hEd⟩ := h.exists_countable_dense
  exact d.exists_countable_compl_subset_closure hE fun x _ ↦ hEd x

/-- If the half is separable, then a countable subset of a level is dense in the complement of the
glued sets. -/
theorem exists_countable_of_separableSpace_half (h : SeparableSpace d.Half) :
    ∃ D : Set Y, D.Countable ∧ (d.H ∪ d.K)ᶜ ⊆ closure D := by
  obtain ⟨E, hE, hEd⟩ := h.exists_countable_dense
  refine d.exists_countable_compl_subset_closure (hE.image Subtype.val) ?_
  rintro _ ⟨y, -, rfl⟩
  exact image_closure_subset_closure_image continuous_subtypeVal
    ⟨⟨d.chart 0 y, d.chart_mem_half le_rfl y⟩, hEd _, rfl⟩

/-! ### Regularity and countable compactness -/

/-- The double Jones space over a regular space is regular. -/
theorem regularSpace [RegularSpace Y] : RegularSpace (Space d) := inferInstance

/-- A Jones chain of a sequentially compact space is sequentially compact. -/
theorem seqCompactSpace [SeqCompactSpace Y] : SeqCompactSpace (Space d) := inferInstance

/-- The double Jones space over a countably compact space is countably compact. -/
theorem countablyCompactSpace [CountablyCompactSpace Y] : CountablyCompactSpace (Space d) := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hU hc ↦ ?_⟩
  obtain ⟨a, ha⟩ := mem_iUnion.1 (hc (mem_univ Space.neg))
  obtain ⟨b, hb⟩ := mem_iUnion.1 (hc (mem_univ Space.pos))
  obtain ⟨M, hM⟩ := (d.isOpen_iff.1 (hU a)).2.1 ha
  obtain ⟨N, hN⟩ := (d.isOpen_iff.1 (hU b)).2.2 hb
  have hlev (n : ℤ) : ∃ t : Set ℕ, t.Finite ∧ range (d.chart n) ⊆ ⋃ i ∈ t, U i := by
    have h : IsCountablyCompact (range (d.chart n)) := by
      rw [← image_univ]
      exact CountablyCompactSpace.isCountablyCompact_univ.image (d.continuous_chart n)
    exact isCountablyCompact_iff_countable_open_cover'.1 h U hU ((subset_univ _).trans hc)
  choose t ht htU using hlev
  refine ⟨{a, b} ∪ ⋃ n ∈ Icc M N, t n,
    (toFinite _).union ((finite_Icc M N).biUnion fun n _ ↦ ht n), fun x _ ↦ ?_⟩
  obtain ⟨_ | _ | ⟨n, y⟩, rfl⟩ := d.surjective_quotient x
  · exact mem_iUnion₂.2 ⟨a, .inl (.inl rfl), ha⟩
  · exact mem_iUnion₂.2 ⟨b, .inl (.inr rfl), hb⟩
  · rcases le_total n M with h | h
    · exact mem_iUnion₂.2 ⟨a, .inl (.inl rfl), hM n h y⟩
    rcases le_total N n with h' | h'
    · exact mem_iUnion₂.2 ⟨b, .inl (.inr rfl), hN n h' y⟩
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 (htU n (mem_range_self y))
    exact mem_iUnion₂.2 ⟨i, .inr (mem_iUnion₂.2 ⟨n, ⟨h, h'⟩, hi⟩), hx⟩

/-! ### Complete normality and local compactness -/

/-- The double Jones space over a noncompact space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace (hY : ¬ CompactSpace Y) :
    ¬ WeaklyLocallyCompactSpace (Space d) := by
  intro h
  obtain ⟨C, hC, hCp⟩ := exists_compact_mem_nhds (Space.pos : Space d)
  obtain ⟨O, hOC, hO, hp⟩ := mem_nhds_iff.1 hCp
  obtain ⟨N, hN⟩ := (d.isOpen_iff.1 hO).2.2 hp
  refine hY ⟨((d.closedEmbedding_chart N).isCompact_preimage hC).of_isClosed_subset
    isClosed_univ fun y _ ↦ hOC (hN N le_rfl y)⟩

/-- The two-ended sum of completely normal spaces is completely normal. -/
theorem completelyNormalSpace_raw [CompletelyNormalSpace Y] : CompletelyNormalSpace (Raw Y) := by
  classical
  refine ⟨fun s t hst hts ↦ ?_⟩
  have hlev (n : ℤ) : ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ Raw.layer n ⁻¹' s ⊆ U ∧
      Raw.layer n ⁻¹' t ⊆ V ∧ Disjoint U V := by
    have h1 : Disjoint (closure (Raw.layer n ⁻¹' s)) (Raw.layer n ⁻¹' t) :=
      (hst.preimage (Raw.layer n)).mono_left ((Raw.continuous_layer n).closure_preimage_subset s)
    have h2 : Disjoint (Raw.layer n ⁻¹' s) (closure (Raw.layer n ⁻¹' t)) :=
      (hts.preimage (Raw.layer n)).mono_right ((Raw.continuous_layer n).closure_preimage_subset t)
    obtain ⟨U, V, hU, hV, hsU, htV, hd⟩ :=
      separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal h1 h2)
    exact ⟨U, V, hU, hV, hsU, htV, hd⟩
  -- levels on which one of the two sets is empty are given to the other one
  have hlev' (n : ℤ) (b : Bool) : ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ Raw.layer n ⁻¹' s ⊆ U ∧
      Raw.layer n ⁻¹' t ⊆ V ∧ Disjoint U V ∧ (b = true → Raw.layer n ⁻¹' t = ∅ → U = univ) ∧
      (b = false → Raw.layer n ⁻¹' s = ∅ → V = univ) := by
    by_cases h : b = true ∧ Raw.layer n ⁻¹' t = ∅
    · exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, h.2.subset, disjoint_empty _,
        fun _ _ ↦ rfl, fun h' ↦ by simp [h.1] at h'⟩
    by_cases h' : b = false ∧ Raw.layer n ⁻¹' s = ∅
    · exact ⟨∅, univ, isOpen_empty, isOpen_univ, h'.2.subset, subset_univ _, empty_disjoint _,
        fun h ↦ by simp [h'.1] at h, fun _ _ ↦ rfl⟩
    obtain ⟨U, V, hU, hV, hsU, htV, hd⟩ := hlev n
    exact ⟨U, V, hU, hV, hsU, htV, hd, fun h1 h2 ↦ (h ⟨h1, h2⟩).elim,
      fun h1 h2 ↦ (h' ⟨h1, h2⟩).elim⟩
  let b (n : ℤ) : Bool := if 0 ≤ n then decide (Raw.pos ∈ s) else decide (Raw.neg ∈ s)
  choose U V hU hV hsU htV hd hUu hVu using fun n ↦ hlev' n (b n)
  let P (W : ℤ → Set Y) (a : Set (Raw Y)) : Set (Raw Y) := {x | match x with
    | .neg => Raw.neg ∈ a
    | .pos => Raw.pos ∈ a
    | .layer n y => y ∈ W n}
  -- the end `pos` has a tail that misses a separated set
  have hposTail {a a' : Set (Raw Y)} (h : Disjoint a (closure a')) (ha : Raw.pos ∈ a) :
      ∃ N : ℤ, ∀ n ≥ N, Raw.layer n ⁻¹' a' = ∅ := by
    obtain ⟨N, hN⟩ := (Raw.isOpen_iff.1 isClosed_closure.isOpen_compl).2.2
      (disjoint_left.1 h ha : Raw.pos ∈ (closure a')ᶜ)
    exact ⟨N, fun n hn ↦ eq_empty_of_forall_notMem fun y hy ↦ hN n hn y (subset_closure hy)⟩
  have hnegTail {a a' : Set (Raw Y)} (h : Disjoint a (closure a')) (ha : Raw.neg ∈ a) :
      ∃ N : ℤ, ∀ n ≤ N, Raw.layer n ⁻¹' a' = ∅ := by
    obtain ⟨N, hN⟩ := (Raw.isOpen_iff.1 isClosed_closure.isOpen_compl).2.1
      (disjoint_left.1 h ha : Raw.neg ∈ (closure a')ᶜ)
    exact ⟨N, fun n hn ↦ eq_empty_of_forall_notMem fun y hy ↦ hN n hn y (subset_closure hy)⟩
  have hdst : Disjoint s t := hst.mono_left subset_closure
  refine separatedNhds_iff_disjoint.1 ⟨P U s, P V t, ?_, ?_, ?_, ?_, ?_⟩
  · refine Raw.isOpen_iff.2 ⟨hU, fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨N, hN⟩ := hnegTail hts h
      refine ⟨min N (-1), fun n hn y ↦ ?_⟩
      have hbn : b n = true := by
        simp only [b, show ¬ 0 ≤ n by omega, ↓reduceIte, decide_eq_true_eq]
        exact h
      change y ∈ U n
      rw [hUu n hbn (hN n (by omega))]
      trivial
    · obtain ⟨N, hN⟩ := hposTail hts h
      refine ⟨max N 0, fun n hn y ↦ ?_⟩
      have hbn : b n = true := by
        simp only [b, show 0 ≤ n by omega, ↓reduceIte, decide_eq_true_eq]
        exact h
      change y ∈ U n
      rw [hUu n hbn (hN n (by omega))]
      trivial
  · refine Raw.isOpen_iff.2 ⟨hV, fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨N, hN⟩ := hnegTail hst.symm h
      refine ⟨min N (-1), fun n hn y ↦ ?_⟩
      have hbn : b n = false := by
        simp only [b, show ¬ 0 ≤ n by omega, ↓reduceIte, decide_eq_false_iff_not]
        exact fun h' ↦ disjoint_left.1 hdst h' h
      change y ∈ V n
      rw [hVu n hbn (hN n (by omega))]
      trivial
    · obtain ⟨N, hN⟩ := hposTail hst.symm h
      refine ⟨max N 0, fun n hn y ↦ ?_⟩
      have hbn : b n = false := by
        simp only [b, show 0 ≤ n by omega, ↓reduceIte, decide_eq_false_iff_not]
        exact fun h' ↦ disjoint_left.1 hdst h' h
      change y ∈ V n
      rw [hVu n hbn (hN n (by omega))]
      trivial
  · rintro (_ | _ | ⟨n, y⟩) h
    exacts [h, h, hsU n h]
  · rintro (_ | _ | ⟨n, y⟩) h
    exacts [h, h, htV n h]
  · rw [disjoint_left]
    rintro (_ | _ | ⟨n, y⟩) h h'
    exacts [disjoint_left.1 hdst h h', disjoint_left.1 hdst h h', disjoint_left.1 (hd n) h h']

/-- The double Jones space over a completely normal space is completely normal. -/
theorem completelyNormalSpace [CompletelyNormalSpace Y] : CompletelyNormalSpace (Space d) :=
  have := completelyNormalSpace_raw (Y := Y)
  CompactHausdorff.completelyNormalSpace_of_isClosedMap_surjective
    d.isQuotientMap.continuous d.isClosedMap
    d.surjective_quotient

end DoubleJones.Data

end TopologyByExample
