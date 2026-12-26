/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Spaces.RigidAttachments
import TopologyByExample.Theorems.EmbeddedArcs
import TopologyByExample.Theorems.TinyBundle012
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# A rigid arc-connected space that is not coherent

Let `Y` be a rigid, locally connected and arc-connected Hausdorff space with a continuous
surjection `h` onto the real line. Choose points `x n` with `h (x n) = n + 1/2` and two points `u`
and `v` at which `h` is negative. Take the coarser topology in which a set is open if it is open in
`Y` and, whenever it contains `u` or `v`, contains almost all `x n`. An arc of `Y` contains only
finitely many `x n`, and it is still an arc. The sets `{u} ∪ {x n}` and `{v} ∪ {x n}` are
compact, but their intersection is not compact. The points `u` and `v` are the only pair without
disjoint neighbourhoods, and since `Y` is locally connected, every homeomorphism of the new space
is a homeomorphism of `Y`. So the new space is rigid. For `Y` we take the countable power of the
real line with small rigid dendrites attached at the points of a countable dense set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RigidLimitPair

/-- The points of the coarser space. -/
@[nolint unusedArguments]
def Pair {Y : Type} (_ : ℕ → Y) (_ _ : Y) : Type := Y

variable {Y : Type} [TopologicalSpace Y] {x : ℕ → Y} {u v : Y}

instance : TopologicalSpace (Pair x u v) where
  IsOpen U := IsOpen (X := Y) U ∧ (u ∈ (U : Set Y) ∨ v ∈ (U : Set Y) →
    ∀ᶠ n in atTop, x n ∈ (U : Set Y))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    have h1 : ∀ᶠ n in atTop, x n ∈ (U : Set Y) := hU.2 (h.imp And.left And.left)
    have h2 : ∀ᶠ n in atTop, x n ∈ (V : Set Y) := hV.2 (h.imp And.right And.right)
    exact h1.and h2
  isOpen_sUnion S hS := by
    refine ⟨isOpen_sUnion fun U hU ↦ (hS U hU).1, ?_⟩
    rintro (⟨U, hU, h⟩ | ⟨U, hU, h⟩)
    · exact ((hS U hU).2 (Or.inl h)).mono fun n hn ↦ ⟨U, hU, hn⟩
    · exact ((hS U hU).2 (Or.inr h)).mono fun n hn ↦ ⟨U, hU, hn⟩

/-- The identity map to the coarser space. -/
def inj : Y → Pair x u v := id

theorem continuous_inj : Continuous (inj : Y → Pair x u v) :=
  continuous_def.mpr fun _ h ↦ h.1

theorem isOpen_of_notMem {U : Set Y} (hU : IsOpen U) (hu : u ∉ U) (hv : v ∉ U) :
    IsOpen (X := Pair x u v) U :=
  ⟨hU, fun h ↦ (h.elim hu hv).elim⟩

theorem isOpen_of_tail {U : Set Y} (hU : IsOpen U) (h : ∀ᶠ n in atTop, x n ∈ U) :
    IsOpen (X := Pair x u v) U :=
  ⟨hU, fun _ ↦ h⟩

variable {h : Y → ℝ} (hh : Continuous h) (hx : ∀ n, h (x n) = n + 1 / 2)

omit [TopologicalSpace Y] in
include hx in
theorem tail (M : ℝ) : ∀ᶠ n in atTop, M < h (x n) := by
  obtain ⟨N, hN⟩ := exists_nat_gt M
  filter_upwards [eventually_ge_atTop N] with n hn
  have : (N : ℝ) ≤ n := by exact_mod_cast hn
  rw [hx]
  linarith

include hh hx in
theorem arcConnected [ArcConnectedSpace Y] : ArcConnectedSpace (Pair x u v) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  let p' : Y := p
  let q' : Y := q
  obtain ⟨γ, hγ⟩ := ArcConnectedSpace.exists_arc p' q' hpq
  let γ' : Path (X := Pair x u v) p q :=
    { toFun := fun t ↦ inj (γ t)
      continuous_toFun := continuous_inj.comp γ.continuous
      source' := γ.source
      target' := γ.target }
  refine ⟨γ', ⟨⟨le_antisymm γ'.continuous.le_induced fun s hs ↦ ?_⟩,
    fun a b hab ↦ hγ.injective hab⟩⟩
  obtain ⟨O, hO, rfl⟩ := hγ.isOpen_iff.mp hs
  have hJ : IsCompact (range fun t ↦ h (γ t)) := isCompact_range (hh.comp γ.continuous)
  obtain ⟨M, hM⟩ := hJ.bddAbove
  have hc : IsOpen (h ⁻¹' Ioi M) := isOpen_Ioi.preimage hh
  refine ⟨(O ∪ h ⁻¹' Ioi M : Set Y), isOpen_of_tail (hO.union hc)
    ((tail hx M).mono fun n hn ↦ Or.inr hn), ?_⟩
  ext t
  exact ⟨fun ht ↦ ht.resolve_right fun h' ↦ absurd (hM ⟨t, rfl⟩) (not_le.mpr h'), Or.inl⟩

variable (hu : h u < 0) (hv : h v < 0) (huv : u ≠ v)

include hx in
theorem t1Space [T1Space Y] : T1Space (Pair x u v) := by
  refine ⟨fun p ↦ isOpen_compl_iff.mp ?_⟩
  refine isOpen_of_tail (U := ({(p : Y)}ᶜ : Set Y)) isOpen_compl_singleton ?_
  filter_upwards [tail hx (h p)] with n hn hp
  exact hn.ne (congrArg h hp).symm

theorem compact_tail {w : Y} (hw : w = u ∨ w = v) :
    IsCompact (insert (inj w) (range fun n ↦ inj (x n)) : Set (Pair x u v)) := by
  refine Tendsto.isCompact_insert_range (tendsto_nhds.mpr fun U hU hwU ↦ ?_)
  exact hU.2 (by rcases hw with rfl | rfl; exacts [Or.inl hwU, Or.inr hwU])

/-- The disjoint open sets around the points of the sequence. -/
def box (h : Y → ℝ) (n : ℕ) : Set Y := h ⁻¹' Ioo n (n + 1)

omit [TopologicalSpace Y] in
theorem box_unique {m n : ℕ} {y : Y} (hm : y ∈ box h m) (hn : y ∈ box h n) : m = n := by
  have h1 : (m : ℝ) < n + 1 := hm.1.trans hn.2
  have h2 : (n : ℝ) < m + 1 := hn.1.trans hm.2
  have h3 : m < n + 1 := by exact_mod_cast h1
  have h4 : n < m + 1 := by exact_mod_cast h2
  omega

omit [TopologicalSpace Y] in
theorem box_nonneg {n : ℕ} {y : Y} (hy : y ∈ box h n) : 0 < h y :=
  (Nat.cast_nonneg n).trans_lt hy.1

omit [TopologicalSpace Y] in
include hx in
theorem mem_box (n : ℕ) : x n ∈ box h n := by
  rw [box, mem_preimage, hx]
  constructor <;> linarith

include hh hx hu hv huv in
theorem not_coherent [T1Space Y] : ¬CoherentSpace (Pair x u v) := by
  intro hc
  have := t1Space (u := u) (v := v) hx
  have h1 := hc.isCompact_inter _ _ (compact_tail (x := x) (u := u) (v := v) (Or.inl rfl))
    (SpaceProperties.CofinitePowerCoherent.isSaturated_of_t1 _)
    (compact_tail (x := x) (u := u) (v := v) (Or.inr rfl))
    (SpaceProperties.CofinitePowerCoherent.isSaturated_of_t1 _)
  have h2 : (insert (inj u) (range fun n ↦ inj (x n)) ∩ insert (inj v) (range fun n ↦ inj (x n)) :
      Set (Pair x u v)) = range fun n ↦ inj (x n) := by
    refine Set.ext fun a ↦ ⟨?_, fun h' ↦ ⟨Or.inr h', Or.inr h'⟩⟩
    rintro ⟨ha | ha, hb | hb⟩
    · exact absurd (ha.symm.trans hb) huv
    · exact hb
    · exact ha
    · exact ha
  rw [h2] at h1
  obtain ⟨t, ht⟩ := h1.elim_finite_subcover (fun n ↦ (box h n : Set (Pair x u v)))
    (fun n ↦ isOpen_of_notMem (U := box h n) (isOpen_Ioo.preimage hh)
      (fun h' ↦ (box_nonneg h').not_gt hu) (fun h' ↦ (box_nonneg h').not_gt hv))
    (range_subset_iff.mpr fun n ↦ mem_iUnion.mpr ⟨n, mem_box hx n⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  obtain ⟨n, hn, hn'⟩ := mem_iUnion₂.mp (ht ⟨m, rfl⟩)
  exact hm (box_unique (mem_box hx m) hn' ▸ hn)

/-- Two points have disjoint open neighbourhoods. -/
def Sep {X : Type} [TopologicalSpace X] (p q : X) : Prop :=
  ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧ Disjoint U V

theorem not_sep : ¬Sep (inj u : Pair x u v) (inj v) := by
  rintro ⟨U, V, hU, hV, hu, hv, hd⟩
  obtain ⟨n, h1, h2⟩ := ((hU.2 (Or.inl hu)).and (hV.2 (Or.inr hv))).exists
  exact disjoint_left.mp hd h1 h2

include hh hx in
theorem sep [T2Space Y] {p q : Y} (hpu : p ≠ u) (hpv : p ≠ v) (hpq : p ≠ q) :
    Sep (inj p : Pair x u v) (inj q) := by
  obtain ⟨P, Q, hP, hQ, hp, hq, hd⟩ := t2_separation hpq
  refine ⟨((P ∩ h ⁻¹' Iio (h p + 1)) \ {u, v} : Set Y), (Q ∪ h ⁻¹' Ioi (h p + 1) : Set Y),
    isOpen_of_notMem ((hP.inter (isOpen_Iio.preimage hh)).sdiff (toFinite _).isClosed)
      (fun h' ↦ h'.2 (by simp)) (fun h' ↦ h'.2 (by simp)),
    isOpen_of_tail (hQ.union (isOpen_Ioi.preimage hh)) ((tail hx _).mono fun n hn ↦ Or.inr hn),
    ⟨⟨hp, lt_add_one (h p)⟩, fun h' ↦ h'.elim hpu hpv⟩, Or.inl hq, disjoint_left.mpr ?_⟩
  rintro y ⟨⟨hy1, hy2⟩, -⟩ (hy | hy)
  · exact disjoint_left.mp hd hy1 hy
  · exact lt_asymm (show h y < h p + 1 from hy2) hy

theorem Sep.map {X : Type} [TopologicalSpace X] (f : X ≃ₜ X) {p q : X} (hs : Sep (f p) (f q)) :
    Sep p q := by
  obtain ⟨U, V, hU, hV, hp, hq, hd⟩ := hs
  exact ⟨f ⁻¹' U, f ⁻¹' V, hU.preimage f.continuous, hV.preimage f.continuous, hp, hq,
    hd.preimage f⟩

theorem Sep.symm {X : Type} [TopologicalSpace X] {p q : X} (hs : Sep p q) : Sep q p := by
  obtain ⟨U, V, hU, hV, hp, hq, hd⟩ := hs
  exact ⟨V, U, hV, hU, hq, hp, hd.symm⟩

include hh hx huv in
theorem special [T2Space Y] (f : Pair x u v ≃ₜ Pair x u v) {w : Y} (hw : w = u ∨ w = v) :
    f (inj w) = inj u ∨ f (inj w) = inj v := by
  by_contra! hn
  rcases hw with rfl | rfl
  · exact not_sep ((sep hh hx hn.1 hn.2 fun he ↦ huv (f.injective he)).map f)
  · exact not_sep ((sep hh hx hn.1 hn.2 fun he ↦ huv (f.injective he).symm).map f).symm

include hh hx hu hv huv in
theorem continuous_homeo [T2Space Y] [LocallyConnectedSpace Y] (f : Pair x u v ≃ₜ Pair x u v) :
    Continuous (X := Y) (Y := Y) f := by
  refine continuous_iff_continuousAt.mpr fun y ↦ ?_
  refine tendsto_nhds.mpr fun O hO hyO ↦ ?_
  let g : Y → Y := f
  let w : Y := g y
  by_cases hy : y = u ∨ y = v
  · have hw : w = u ∨ w = v := special hh hx huv f hy
    let W₀ : Set Y := (O ∩ h ⁻¹' Iio 0) \ ({u, v} \ {w})
    have hW₀ : IsOpen W₀ := (hO.inter (isOpen_Iio.preimage hh)).sdiff
      ((toFinite _).subset sdiff_subset).isClosed
    have hwW : w ∈ W₀ := ⟨⟨hyO, by rcases hw with h' | h' <;> simp [h', hu, hv]⟩, by simp⟩
    let R (T : Set ℕ) : Set Y := W₀ ∪ ⋃ n ∈ T, box h n
    have hR (T : Set ℕ) (hT : T ∈ atTop) : IsOpen (X := Pair x u v) (R T) :=
      isOpen_of_tail (hW₀.union (isOpen_biUnion fun n _ ↦ isOpen_Ioo.preimage hh))
        (mem_of_superset hT fun n hn ↦ Or.inr (mem_biUnion hn (mem_box hx n)))
    have hopen {U : Set Y} (hU : IsOpen (X := Pair x u v) U) : IsOpen (X := Y) (g ⁻¹' U) :=
      (hU.preimage f.continuous).1
    let C : Set Y := connectedComponentIn (g ⁻¹' R univ) y
    have hCo : IsOpen C := (hopen (hR univ univ_mem)).connectedComponentIn
    have hyC : y ∈ C := mem_connectedComponentIn (show w ∈ R univ from Or.inl hwW)
    refine mem_of_superset (hCo.mem_nhds hyC) fun z hz ↦ ?_
    have hzR : g z ∈ R univ := connectedComponentIn_subset (g ⁻¹' R univ) y hz
    rcases hzR with hzW | hzB
    · exact hzW.1.1
    · obtain ⟨n, -, hzn⟩ := mem_iUnion₂.mp hzB
      have hb : IsOpen (X := Pair x u v) (box h n) := isOpen_of_notMem (U := box h n)
        (isOpen_Ioo.preimage hh) (fun h' ↦ (box_nonneg h').not_gt hu)
        (fun h' ↦ (box_nonneg h').not_gt hv)
      have hd : Disjoint (R {n}ᶜ) (box h n) := by
        refine disjoint_left.mpr fun a ha hab ↦ ?_
        rcases ha with ha | ha
        · exact lt_asymm (show h a < 0 from ha.1.2) (box_nonneg hab)
        · obtain ⟨m, hm, ham⟩ := mem_iUnion₂.mp ha
          exact hm (box_unique ham hab)
      have hsub : C ⊆ g ⁻¹' R {n}ᶜ := by
        refine isPreconnected_connectedComponentIn.subset_left_of_subset_union
          (hopen (hR _ ?_)) (hopen hb) (hd.preimage g) (fun a ha ↦ ?_) ⟨y, hyC, Or.inl hwW⟩
        · exact mem_of_superset (Ioi_mem_atTop n) fun m hm ↦ (show n < m from hm).ne'
        · rcases connectedComponentIn_subset _ _ ha with ha | ha
          · exact Or.inl (Or.inl ha)
          · obtain ⟨m, -, ham⟩ := mem_iUnion₂.mp ha
            by_cases hmn : m = n
            · exact Or.inr (hmn ▸ ham)
            · exact Or.inl (Or.inr (mem_biUnion (show m ∈ ({n}ᶜ : Set ℕ) from hmn) ham))
      exact (disjoint_left.mp hd (hsub hz) hzn).elim
  · have hw : ¬(w = u ∨ w = v) := fun h' ↦ hy (by
      have := special hh hx huv f.symm h'
      rwa [show f.symm (inj w) = inj y from f.symm_apply_apply _] at this)
    push Not at hw
    have hU : IsOpen (X := Pair x u v) (O \ {u, v} : Set Y) :=
      isOpen_of_notMem (hO.sdiff (toFinite _).isClosed) (fun h' ↦ h'.2 (by simp))
        (fun h' ↦ h'.2 (by simp))
    refine mem_of_superset ((hU.preimage f.continuous).1.mem_nhds
      (show w ∈ O \ {u, v} from ⟨hyO, by simp [hw.1, hw.2]⟩)) fun z hz ↦ hz.1

include hh hx hu hv huv in
theorem rigid [T2Space Y] [LocallyConnectedSpace Y] [hr : RigidSpace Y] :
    RigidSpace (Pair x u v) := by
  refine ⟨fun f ↦ ?_⟩
  let g : Y ≃ₜ Y :=
    { toEquiv := f.toEquiv
      continuous_toFun := continuous_homeo hh hx hu hv huv f
      continuous_invFun := continuous_homeo hh hx hu hv huv f.symm }
  have hg := hr.out g
  ext y
  exact congrArg (fun e : Y ≃ₜ Y ↦ e y) hg

/-- There is a rigid arc-connected space with two compact saturated sets whose intersection is not
compact. -/
public theorem op8971 : FrontierMined.Curated100Frontier8971 := by
  have : T2Space RigidRealPower := RigidRealPower.t2Space
  have : LocallyConnectedSpace RigidRealPower := RigidRealPower.locallyConnectedSpace
  have : RigidSpace RigidRealPower := RigidRealPower.rigidSpace
  have : MetrizableSpace RigidRealPower := RigidRealPower.metrizableSpace
  have : PathPreconnectedSpace RigidRealPower := RigidRealPower.pathPreconnectedSpace
  have : KCSpace RigidRealPower := kcSpace_of_t2Space
  have : WeakHausdorffSpace RigidRealPower := weakHausdorff_of_kc
  have : ArcConnectedSpace RigidRealPower := embedded_of_weak
  let h (y : RigidRealPower) : ℝ := y.val.1 0
  have hh : Continuous h :=
    (continuous_apply 0).comp (continuous_fst.comp continuous_subtypeVal)
  let i (t : ℝ) : RigidRealPower := RigidAttachment.baseIncl fun _ ↦ t
  have hi (t : ℝ) : h (i t) = t := rfl
  have h1 : h (i (-1)) < 0 := by rw [hi]; norm_num
  have h2 : h (i (-2)) < 0 := by rw [hi]; norm_num
  have h3 : i (-1) ≠ i (-2) := fun he ↦ by
    have := congrArg h he
    rw [hi, hi] at this
    norm_num at this
  exact ⟨Pair (fun n : ℕ ↦ i (n + 1 / 2)) (i (-1)) (i (-2)), inferInstance,
    arcConnected hh fun n ↦ hi _, rigid hh (fun n ↦ hi _) h1 h2 h3,
    not_coherent hh (fun n ↦ hi _) h1 h2 h3⟩

end TopologyByExample.OpenProblems.Resolved.RigidLimitPair
