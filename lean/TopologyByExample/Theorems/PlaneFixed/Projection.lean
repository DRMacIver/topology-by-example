/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle043
public import TopologyByExample.Theorems.PlaneFixed.Comparison
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Normed.Affine.AddTorsor
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.UrysohnsLemma

/-!
# Lifting maps on the graph closures

Obtain hereditary unicoherence of both graph closures by lifting circle maps on
their closed subsets. Lift each continuous self-map of the plane continuum to a
continuous self-map of the canonical graph closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Lifting over a finite tree

Above a finite tree the canonical real representatives are continuous.
In a finite projection only the offsets zero, one and minus one can occur,
so each circle map lifts there by splitting off one coordinate at a time.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} {A : Arms (Option ι)} {K : Set (Point ι)}
  {F : Finset ι} {f : Point ι → Turn}

/-- Each coordinate differs from the canonical value by at most a single
integral turn. -/
def Three (A : Arms (Option ι)) (K : Set (Point ι)) : Prop :=
  ∀ y ∈ K, ∀ i, y.2 i - A.canonical y.1 i = -1 ∨ y.2 i - A.canonical y.1 i = 0 ∨
    y.2 i - A.canonical y.1 i = 1

theorem three_Z (A : Arms (Option ι)) : A.Three A.Z :=
  fun _ h i ↦ .inr ((allowed_Z h).bit i)

theorem three_Y (A : Arms (Option ι)) : A.Three A.Y := by
  intro y h i
  obtain ⟨a, ha, he⟩ := shift_exists h
  have hb : isBit (y.2 i + a i - A.canonical y.1 i) := (allowed_Z he).bit i
  rcases ha.bit i with h' | h'
  · rw [h', add_zero] at hb
    exact .inr hb
  rcases hb with e | e
  · exact .inl (by linarith)
  exact .inr (.inl (by linarith))

theorem Three.mono {L : Set (Point ι)} (h : A.Three K) (hs : L ⊆ K) : A.Three L :=
  fun _ hy ↦ h _ (hs hy)

private theorem split_lift (hk : IsCompact K) {u : Point ι → ℝ} (hu : ContinuousOn u K)
    (hm : ∀ y ∈ K, u y = -1 ∨ u y = 0 ∨ u y = 1)
    (h : ∀ r : ℝ, ∀ S ⊆ K, IsCompact S → (∀ y ∈ S, u y = r) → LiftsOn f S) :
    LiftsOn f K := by
  let D (r : ℝ) := {y ∈ K | u y = r}
  have hc (r : ℝ) : IsClosed (D r) := hk.isClosed.isClosed_eq hu continuousOn_const
  have hs (r : ℝ) : D r ⊆ K := fun _ hy ↦ hy.1
  have hl (r : ℝ) : LiftsOn f (D r) := h r _ (hs r)
    (hk.of_isClosed_subset (hc r) (hs r)) (fun _ hy ↦ hy.2)
  have e₀ : D (-1) ∩ D 0 = ∅ := eq_empty_iff_forall_notMem.mpr fun _ hy ↦ by
    have e := hy.1.2.symm.trans hy.2.2
    norm_num at e
  have e₁ : (D (-1) ∪ D 0) ∩ D 1 = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    rintro x ⟨h | h, h'⟩
    · have e := h.2.symm.trans h'.2
      norm_num at e
    exact zero_ne_one (h.2.symm.trans h'.2)
  have h₀ := (hl (-1)).union (hc _) (hc _) (e₀.symm ▸ isPreconnected_empty) (hl 0)
  have h₁ := h₀.union ((hc _).union (hc _)) (hc _) (e₁.symm ▸ isPreconnected_empty) (hl 1)
  apply h₁.mono
  intro x hx
  rcases hm _ hx with e | e | e
  · exact .inl (.inl ⟨hx, e⟩)
  · exact .inl (.inr ⟨hx, e⟩)
  exact .inr ⟨hx, e⟩

theorem lift_on_spine {G : Finset ι} (hk : IsCompact K) (hp : MapsTo Prod.fst K (A.spine G))
    (hm : ∀ y ∈ K, ∀ i ∈ F, y.2 i - A.canonical y.1 i = -1 ∨
      y.2 i - A.canonical y.1 i = 0 ∨ y.2 i - A.canonical y.1 i = 1)
    (hf : ContinuousOn f K) (hd : Uses F f K) : LiftsOn f K := by
  classical
  induction F using Finset.induction_on generalizing K with
  | empty =>
    obtain ⟨g, hg, he⟩ := descend hk continuous_fst.continuousOn hf
      (fun x hx y hy h ↦ hd x hx y hy h (fun i hi ↦ (Finset.notMem_empty i hi).elim))
    have hl := A.spine_lifts G (hk.image continuous_fst).isClosed
      (image_subset_iff.mpr hp) hg
    exact (hl.comp continuous_fst.continuousOn (mapsTo_image _ _)).congr fun _ h ↦ he _ h
  | @insert i F _ ih =>
    have h := (A.canonical_spine G).comp continuous_fst.continuousOn hp
    have hc : ContinuousOn (fun y : Point ι ↦ y.2 i - A.canonical y.1 i) K :=
      ((continuous_apply i).comp continuous_snd).continuousOn.sub
        ((continuous_apply i).comp_continuousOn h)
    apply split_lift hk hc (fun y hy ↦ hm y hy i (Finset.mem_insert_self _ _))
    intro r S hs hS hu
    refine ih hS (hp.mono_left hs) (fun y hy j hj ↦ hm y (hs hy) j
      (Finset.mem_insert_of_mem hj)) (hf.mono hs) ?_
    intro x hx y hy he he'
    refine hd _ (hs hx) _ (hs hy) he (fun j hj ↦ ?_)
    rcases Finset.mem_insert.mp hj with rfl | hj'
    · have e := (hu _ hx).trans (hu _ hy).symm
      rw [he] at e
      exact sub_left_inj.mp e
    exact he' _ hj'

theorem lift_frozen_spine (hk : IsCompact K) (hp : MapsTo Prod.fst K (A.spine F))
    (hm : A.Three K) (hf : ContinuousOn f K) (hd : Uses F f K) :
    ∃ u : Point ι → ℝ, ContinuousOn u (freeze F '' K) ∧
      ∀ x ∈ K, (u (freeze F x) : Turn) = f x := by
  obtain ⟨g, hg, he⟩ := descend hk (continuous_freeze F).continuousOn hf (by
    intro x hx y hy h
    refine hd _ hx _ hy (show (freeze F x).1 = (freeze F y).1 from
      congrArg Prod.fst h) fun i hi ↦ ?_
    exact (freeze_of_mem hi x).symm.trans
      ((congrArg (fun w : Point ι ↦ w.2 i) h).trans (freeze_of_mem hi y)))
  have h : LiftsOn g (freeze F '' K) := by
    refine lift_on_spine (F := F) (G := F) (A := A)
      (hk.image (continuous_freeze F)) ?_ ?_ hg ?_
    · rintro _ ⟨x, hx, rfl⟩
      exact hp (x := x) hx
    · rintro _ ⟨x, hx, rfl⟩ i hi
      rw [freeze_of_mem hi]
      exact hm x hx i
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ h h'
    rw [he _ hx, he _ hy]
    refine hd _ hx _ hy h (fun i hi ↦ ?_)
    simpa only [freeze_of_mem hi] using h' _ hi
  obtain ⟨u, hu, e⟩ := h
  exact ⟨u, hu, fun x hx ↦ (e _ (mem_image_of_mem _ hx)).trans (he x hx)⟩

/-- Remove a real correction so the remaining map vanishes over the finite
tree without increasing the family of coordinates it uses. -/
theorem lift_of_zero_spine [Countable ι] (hk : IsCompact K) (hm : A.Three K)
    (hf : ContinuousOn f K)
    (h : ∀ (G : Finset ι) (g : Point ι → Turn), ContinuousOn g K → Uses G g K →
      (∀ x ∈ K, x.1 ∈ A.spine G → g x = 0) → LiftsOn g K) : LiftsOn f K := by
  apply lift_of_finite hk hf
  intro G g hg hd
  have hl := hk.inter_right ((A.spine_compact G).isClosed.preimage continuous_fst)
  obtain ⟨v, hv, he⟩ := lift_frozen_spine hl (fun _ hx ↦ hx.2)
    (hm.mono inter_subset_left) (hg.mono inter_subset_left) (hd.mono inter_subset_left)
  obtain ⟨u, hu, huv⟩ := extend_real (hl.image (continuous_freeze G)).isClosed hv
  let k (x : Point ι) := (u (freeze G x) : Turn)
  have hc : LiftsOn k K := ⟨_, (hu.comp (continuous_freeze G)).continuousOn,
    fun _ _ ↦ rfl⟩
  have hz : LiftsOn (fun x ↦ g x - k x) K := by
    refine h G _ (hg.sub hc.continuousOn) ?_ ?_
    · intro x hx y hy h₁ h₂
      dsimp only [k]
      rw [hd x hx y hy h₁ h₂, freeze_eq h₁ h₂]
    intro x hx hx'
    dsimp only [k]
    rw [huv (mem_image_of_mem _ ⟨hx, hx'⟩), he _ ⟨hx, hx'⟩, sub_self]
  exact (hz.add hc).congr fun _ _ ↦ sub_add_cancel _ _

end Arms

end

/-! ## Maps lifted from the base

If the chosen exterior points represent all complementary domains, then every
circle map defined on a compact part of the base lifts after composition with
the projection from either of the two graph closures.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- The anchor has an argument on the base and the tips represent every
path component outside the base. -/
structure Punctures : Prop where
  /-- The argument at the anchor lifts. -/
  anchor : LiftsOn (bearing (A.tip none)) A.base
  /-- Every exterior point can be reached from a tip. -/
  cover : ∀ x ∉ A.base, ∃ i, x ∈ A.cell i

variable {A} {S : Set (Point ι)} {K : Set ℂ} {f : ℂ → Turn}

theorem proj_union (A : Arms (Option ι)) : MapsTo Prod.fst (A.Y ∪ A.Z) A.base :=
  fun _ h ↦ h.elim A.proj_Y A.proj_Z

theorem Punctures.tip_lift (h : A.Punctures) (i : Option ι) :
    LiftsOn (fun y : Point ι ↦ bearing (A.tip i) y.1) (A.Y ∪ A.Z) := by
  have h₀ := h.anchor.comp continuous_fst.continuousOn A.proj_union
  cases i with
  | none => exact h₀
  | some i =>
    have h₁ : LiftsOn (fun y : Point ι ↦ bearing (A.tip (some i)) y.1 -
        bearing (A.tip none) y.1) (A.Y ∪ A.Z) :=
      ⟨fun y ↦ y.2 i, ((continuous_apply i).comp continuous_snd).continuousOn,
        fun _ hy ↦ hy.elim (fun hy ↦ coe_Y hy i) (fun hy ↦ coe_Z hy i)⟩
    exact (h₁.add h₀).congr fun _ _ ↦ sub_add_cancel _ _

theorem Punctures.exterior_lift (h : A.Punctures) {p : ℂ} (hp : p ∉ A.base) :
    LiftsOn (fun y : Point ι ↦ bearing p y.1) (A.Y ∪ A.Z) := by
  obtain ⟨i, hi⟩ := h.cover _ hp
  exact move_lift continuous_fst.continuousOn A.proj_union (h.tip_lift i) hi

theorem Punctures.base_lift (h : A.Punctures) (hs : S ⊆ A.Y ∪ A.Z)
    (hk : IsCompact K) (hp : MapsTo Prod.fst S K) (hf : ContinuousOn f K) :
    LiftsOn (fun y : Point ι ↦ f y.1) S :=
  planar_lift_of_dense A.tree.dense_compl hk hf continuous_fst.continuousOn hp
    (fun _ he ↦ (h.exterior_lift he).mono hs)

theorem Punctures.lift_Z [Countable ι] (h : A.Punctures) : HasLifts A.Z := by
  intro K hk hs f hf
  have hc := A.compact_Z.of_isClosed_subset hk hs
  apply lift_of_zero_spine hc (A.three_Z.mono hs) hf
  intro F g hg hd hz
  obtain ⟨u, hu, he⟩ := descend hc continuous_fst.continuousOn hg (by
    intro x hx y hy e
    by_cases ht : x.1 ∈ A.cuts F
    · exact (hz x hx ⟨A.proj_Z (hs hx), ht⟩).trans
        (hz y hy ⟨A.proj_Z (hs hy), e ▸ ht⟩).symm
    apply hd _ hx _ hy e
    intro i hi
    have h' : x.1 ∉ A.trace i := fun h ↦ ht (A.trace_cuts hi h)
    have h'' : y.1 ∉ A.trace i := e ▸ h'
    rw [Z_off (hs hx) h', Z_off (hs hy) h'', e])
  exact (h.base_lift (hs.trans subset_union_right) (hc.image continuous_fst)
    (mapsTo_image _ _) hu).congr fun _ hx ↦ he _ hx

private theorem lift_over_tree {J : Type*} {F : Finset ι} {s : J → Set (Point ι)}
    {g : Point ι → Turn} {R : Set J} (hr : R.Finite)
    (h : ∀ i ∈ R, IsClosed (s i) ∧ LiftsOn g (s i ∪ A.upperSpine F))
    (hp : ∀ i ∈ R, ∀ j ∈ R, i ≠ j → s i ∩ s j ⊆ A.upperSpine F)
    (hz : ∀ x ∈ A.upperSpine F, g x = 0) :
    LiftsOn g ((⋃ i ∈ R, s i) ∪ A.upperSpine F) := by
  classical
  induction R, hr using Set.Finite.induction_on with
  | empty =>
    simp only [biUnion_empty, empty_union]
    exact ⟨fun _ ↦ 0, continuousOn_const, fun _ hx ↦ by simp [hz _ hx]⟩
  | @insert i R hi hr ih =>
    have ht := h i (mem_insert _ _)
    have h' (j) (hj : j ∈ R) := h _ (mem_insert_of_mem i hj)
    have h'' := ih h' (fun _ hj _ hk ↦ hp _ (mem_insert_of_mem _ hj) _ (mem_insert_of_mem _ hk))
    have hc := (A.upperSpine_compact F).isClosed
    have he : (s i ∪ A.upperSpine F) ∩ ((⋃ j ∈ R, s j) ∪ A.upperSpine F) =
        A.upperSpine F := by
      refine Subset.antisymm ?_ (fun x hx ↦ ⟨.inr hx, .inr hx⟩)
      rintro x ⟨hx | hx, hy | hy⟩
      · obtain ⟨j, hj, h'j⟩ := mem_iUnion₂.mp hy
        exact hp i (mem_insert _ _) _ (mem_insert_of_mem _ hj) (fun e ↦ hi (e ▸ hj)) ⟨hx, h'j⟩
      · exact hy
      · exact hx
      · exact hx
    have hl := ht.2.union (ht.1.union hc)
      ((hr.isClosed_biUnion fun j hj ↦ (h' j hj).1).union hc)
      (he.symm ▸ (A.upperSpine_connected F).isPreconnected) h''
    apply hl.mono
    rw [biUnion_insert]
    grind

private theorem Punctures.lift_piece (h : A.Punctures) {F : Finset ι}
    {g : Point ι → Turn} {L : Set (Point ι)} {b : ι → ℝ}
    (hk : IsCompact L) (hs : L ⊆ A.piece F b) (hg : ContinuousOn g L) (hd : Uses F g L)
    (hz : ∀ x ∈ L, x.1 ∈ A.spine F → g x = 0) (hz' : ∀ x ∈ A.upperSpine F, g x = 0) :
    LiftsOn g (L ∪ A.upperSpine F) := by
  have hy := hs.trans (A.piece_subset F b)
  have ht := (A.upperSpine_compact F).isClosed
  have hg' : ContinuousOn g (L ∪ A.upperSpine F) :=
    hg.union_of_isClosed (continuousOn_const.congr (fun _ hx ↦ hz' _ hx)) hk.isClosed ht
  have hv (y) (hy : y ∈ L ∪ A.upperSpine F) (he : y.1 ∈ A.cuts F) : g y = 0 := by
    rcases hy with hy | hy
    · exact hz y hy ⟨A.proj_Y (A.piece_subset _ _ (hs hy)), he⟩
    exact hz' _ hy
  have hc := hk.union (A.upperSpine_compact F)
  obtain ⟨u, hu, he⟩ := descend hc continuous_fst.continuousOn hg' (by
    intro x hx y hy e
    by_cases h' : x.1 ∈ A.cuts F
    · exact (hv x hx h').trans (hv y hy (e ▸ h')).symm
    have hₓ : x ∈ L := hx.resolve_right (by rintro ⟨_, h, rfl⟩; exact h' h.2)
    have hᵧ : y ∈ L := hy.resolve_right (by rintro ⟨_, h, rfl⟩; exact h' (e.symm ▸ h.2))
    apply hd _ hₓ _ hᵧ e
    intro i hi
    have h'' : x.1 ∉ A.trace i := fun h ↦ h' (A.trace_cuts hi h)
    have h''' : y.1 ∉ A.trace i := e ▸ h''
    exact add_right_cancel ((piece_off (hs hₓ) hi h'').trans
      ((congrArg (fun z ↦ A.raw z i) e).trans (piece_off (hs hᵧ) hi h''').symm)))
  exact (h.base_lift ((union_subset hy (A.upperSpine_Y F)).trans subset_union_left)
    (hc.image continuous_fst) (mapsTo_image _ _) hu).congr fun _ hx ↦ he _ hx

theorem Punctures.lift_Y [Countable ι] (h : A.Punctures) : HasLifts A.Y := by
  intro L hk hs f hf
  have hc := A.compact_Y.of_isClosed_subset hk hs
  apply lift_of_zero_spine hc (A.three_Y.mono hs) hf
  intro F g hg hd hz
  obtain ⟨v, -, hv, he⟩ := glue hk (A.upperSpine_compact F).isClosed hg
    (continuousOn_const (c := (0 : Turn))) (by
      rintro _ ⟨hy, x, hx, rfl⟩
      exact hz _ hy hx)
  obtain ⟨R, hr⟩ := A.representatives F
  have hm : LiftsOn v ((⋃ i ∈ R, L ∩ A.piece F i) ∪ A.upperSpine F) := by
    refine lift_over_tree hr.finite ?_ ?_ (fun _ h ↦ he h)
    · intro i _
      have hq := hc.inter_right (A.compact_piece F i).isClosed
      refine ⟨hq.isClosed, h.lift_piece hq inter_subset_right
        ((hg.congr hv).mono inter_subset_left) ?_ ?_ (fun _ h ↦ he h)⟩
      · intro x hx y hy e e'
        exact (hv hx.1).trans ((hd _ hx.1 _ hy.1 e e').trans (hv hy.1).symm)
      intro x hx h'
      exact (hv hx.1).trans (hz _ hx.1 h')
    intro i hi j hj hne y hy
    exact piece_overlap hy.1.2 hy.2.2 (fun e ↦ hne (hr.inj _ hi _ hj e))
  refine (hm.mono ?_).congr hv
  intro x hx
  obtain ⟨i, hi, h'⟩ := mem_iUnion₂.mp (hr.cover (hs hx))
  exact .inl (mem_biUnion hi ⟨hx, h'⟩)

end Arms

end

/-! ## Choosing the exterior punctures and arms

One exterior point can be taken far enough away for its argument to lift.
Choose one representative in each of the remaining complementary domains.
Joining all the chosen points to nearest points of the compactum realizes
the required system of arms.
-/

section

open Set Function Filter Topology unitInterval

variable {X : Set ℂ}

theorem far_anchor (hk : IsCompact X) (hn : X.Nonempty) :
    ∃ p ∉ X, LiftsOn (bearing p) X := by
  obtain ⟨z, _, hz⟩ := hk.exists_isMaxOn hn continuous_norm.continuousOn
  let p := ((‖z‖ + 1 : ℝ) : ℂ)
  have hp : ‖p‖ = ‖z‖ + 1 := by
    rw [show p = ((‖z‖ + 1 : ℝ) : ℂ) from rfl, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos (by positivity)]
  have h (x) (hx : x ∈ X) : ‖x‖ < ‖p‖ :=
    (hz hx).trans_lt (hp.symm ▸ lt_add_one _)
  have he : p ∉ X := fun hx ↦ lt_irrefl _ (h _ hx)
  have h₀ : -p ≠ 0 := neg_ne_zero.mpr (norm_pos_iff.mp (by rw [hp]; positivity))
  have hc : ContinuousOn (bearing p) X :=
    fun x hx ↦ (bearing_at (show x ≠ p from fun e ↦ he (e ▸ hx))).continuousWithinAt
  have hl (x) (hx : x ∈ X) : |principal (bearing p x - direction (-p))| < 1 / 4 := by
    have hn : x - p ≠ 0 := sub_ne_zero.mpr fun e ↦ he (e ▸ hx)
    apply acute hn h₀
    right
    rw [sub_neg_eq_add, sub_add_cancel, norm_neg]
    exact (h x hx).le
  exact ⟨p, he, _, (principal_continuousOn hl (hc.sub continuousOn_const)).add
    (continuousOn_const (c := principal (direction (-p)))), fun _ _ ↦ by simp⟩

theorem exterior_points (hk : IsCompact X) {o : ℂ} (ho : o ∉ X) :
    ∃ (ι : Type) (_ : Countable ι) (p : Option ι → ℂ), p none = o ∧
      (∀ i, p i ∉ X) ∧ (∀ i j, JoinedIn Xᶜ (p i) (p j) → i = j) ∧
        ∀ z ∉ X, ∃ i, JoinedIn Xᶜ (p i) z := by
  let C (z : ℂ) := pathComponentIn Xᶜ z
  have eq {x y : ℂ} (h : JoinedIn Xᶜ x y) : C x = C y := by
    ext z
    exact ⟨fun e ↦ h.symm.trans e, fun e ↦ h.trans e⟩
  let D := {V : Set ℂ // (∃ z ∉ X, C z = V) ∧ V ≠ C o}
  choose u hu hC using fun i : D ↦ i.property.1
  have hi {i j : D} (h : JoinedIn Xᶜ (u i) (u j)) : i = j :=
    Subtype.ext ((hC i).symm.trans ((eq h).trans (hC j)))
  have hd : Pairwise (fun i j : D ↦ Disjoint (C (u i)) (C (u j))) :=
    fun _ _ he ↦ disjoint_left.mpr fun _ hx hy ↦ he (hi
      ((show JoinedIn Xᶜ _ _ from hx).trans (show JoinedIn Xᶜ _ _ from hy).symm))
  have hc : Countable D := hd.countable_of_isOpen_disjoint
    (fun _ ↦ hk.isClosed.isOpen_compl.pathComponentIn _)
    (fun i ↦ ⟨u i, JoinedIn.refl (hu i)⟩)
  let p : Option D → ℂ := fun i ↦ i.elim o u
  refine ⟨D, hc, p, rfl, ?_, ?_, ?_⟩
  · rintro (_ | i)
    · exact ho
    exact hu i
  · rintro (_ | i) (_ | j) h
    · rfl
    · exact (j.property.2 ((hC j).symm.trans (eq h.symm))).elim
    · exact (i.property.2 ((hC i).symm.trans (eq h))).elim
    exact congrArg some (hi h)
  intro z hz
  have h : z ∈ C z := JoinedIn.refl hz
  by_cases e : C z = C o
  · exact ⟨none, show z ∈ C o from e ▸ h⟩
  let i : D := ⟨C z, ⟨z, hz, rfl⟩, e⟩
  exact ⟨some i, show z ∈ C (u i) from (hC i).symm ▸ h⟩

theorem nearest_arm (hk : IsCompact X) (hn : X.Nonempty) {p : ℂ} (hp : p ∉ X) :
    ∃ a : I → ℂ, Continuous a ∧ Injective a ∧ a 0 ∈ X ∧
      (∀ t : I, 0 < t → a t ∉ X) ∧ a 1 = p := by
  obtain ⟨x, hx, he⟩ := hk.exists_isMinOn hn
    (continuous_id.dist (continuous_const (y := p))).continuousOn
  have h : x ≠ p := fun e ↦ hp (e ▸ hx)
  let a := Path.segment x p
  refine ⟨a, a.continuous, Path.segment_injective_of_ne h, a.source.symm ▸ hx,
    fun t ht h' ↦ ?_, a.target⟩
  have hm : dist x p ≤ dist (AffineMap.lineMap x p t.val) p := he h'
  rw [dist_lineMap_right, Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr t.property.2)] at hm
  exact (mul_lt_of_lt_one_left (dist_pos.mpr h)
    (sub_lt_self _ (show 0 < t.val from ht))).not_ge hm

theorem ArcTree.arms (h : ArcTree X) (hk : IsCompact X) :
    ∃ (ι : Type) (_ : Countable ι) (A : Arms (Option ι)), A.base = X ∧ A.Punctures := by
  obtain ⟨o, ho, hl⟩ := far_anchor hk h.path.nonempty
  obtain ⟨ι, hc, p, hp, hout, hi, he⟩ := exterior_points hk ho
  choose a ha hj h₀ hpos h₁ using fun i ↦ nearest_arm hk h.path.nonempty (hout i)
  let A : Arms (Option ι) :=
    ⟨X, hk, h, a, ha, hj, h₀, hpos, fun {i j} h ↦ hi i j (by rwa [← h₁ i, ← h₁ j])⟩
  refine ⟨ι, hc, A, rfl, ?_, fun z hz ↦ ?_⟩
  · change LiftsOn (bearing (a none 1)) X
    rwa [h₁, hp]
  obtain ⟨i, hi⟩ := he z hz
  exact ⟨i, show JoinedIn Xᶜ (a i 1) z from (h₁ i).symm ▸ hi⟩

end

/-! ## Lifting a self-map

Projecting a self-map of the base to the angles yields continuous circle maps,
which lift over the canonical graph closure. Normalize these lifts on the
canonical root. Arcwise uniqueness then determines the lift on the dense graph.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} {A : Arms (Option ι)} {f : ℂ → ℂ}

theorem bearing_base (A : Arms (Option ι)) (i : Option ι) :
    ContinuousOn (bearing (A.tip i)) A.base := by
  intro x hx
  exact (bearing_at (show x ≠ A.tip i from fun e ↦ A.tip_out i (e ▸ hx))).continuousWithinAt

theorem Punctures.map_coordinate (h : A.Punctures) (hf : ContinuousOn f A.base)
    (hm : MapsTo f A.base A.base) (i : ι) :
    ∃ v : Point ι → ℝ, ContinuousOn v A.Y ∧
      ∀ x ∈ A.base, v (A.lift x) = A.canonical (f x) i := by
  have hg := ((A.bearing_base (some i)).comp hf hm).sub ((A.bearing_base none).comp hf hm)
  obtain ⟨u, hu, he⟩ := h.base_lift (S := A.Y) subset_union_left A.compact
    (fun _ hy ↦ A.proj_Y hy) hg
  have h₁ : Along A.base (fun x ↦ u (A.lift x)) := by
    intro p hp hs
    exact hu.comp (A.lift_along p hp (hs.trans A.base_core))
      (fun _ hx ↦ A.lift_base (hs hx))
  have h₂ : Along A.base (fun x ↦ A.canonical (f x) i) := by
    intro p hp hs
    have hc : Continuous (fun t ↦ f (p t)) :=
      hf.comp_continuous hp (fun _ ↦ hs (mem_range_self _))
    have hs' : range (fun t ↦ f (p t)) ⊆ A.core :=
      range_subset_iff.mpr fun _ ↦ A.base_core (hm (hs (mem_range_self _)))
    exact (A.value_along none (some i) _ hc hs').comp (hf.mono hs)
      (by rintro _ ⟨t, rfl⟩; exact mem_range_self t)
  let k := u (A.lift A.root) - A.canonical (f A.root) i
  refine ⟨fun y ↦ u y - k, hu.sub continuousOn_const, fun x hx ↦ ?_⟩
  have e : u (A.lift x) - A.canonical (f x) i = k :=
    h₁.const h₂ Subset.rfl A.tree.path (fun z hz ↦
      (he _ (A.lift_base hz)).trans (A.value_coe anchor_ne (A.base_core (hm hz))).symm)
      hx A.root_base
  change u (A.lift x) - k = _
  rw [← e, sub_sub_cancel]

theorem Punctures.map_lift (h : A.Punctures) (hf : ContinuousOn f A.base)
    (hm : MapsTo f A.base A.base) :
    ∃ g : Point ι → Point ι, ContinuousOn g A.Y ∧ MapsTo g A.Y A.Y ∧
      ∀ y ∈ A.Y, (g y).1 = f y.1 := by
  choose u hu he using h.map_coordinate hf hm
  let g (y : Point ι) : Point ι := (f y.1, fun i ↦ u i y)
  have hg : ContinuousOn g A.Y :=
    (hf.comp continuous_fst.continuousOn (fun _ h ↦ A.proj_Y h)).prodMk
      (continuousOn_pi.mpr hu)
  have hs : MapsTo g (A.lift '' A.base) (A.lift '' A.base) := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨f x, hm hx, Prod.ext rfl (funext fun i ↦ (he i x hx).symm)⟩
  exact ⟨g, hg, hs.closure_of_continuousOn hg, fun _ _ ↦ rfl⟩

end Arms

end

/-! ## Real lifts imply hereditary unicoherence

If two compact connected sets meet in two separated closed parts, prescribing
a real value of zero and one on the two parts and reducing modulo a turn gives
a circle map on the union that cannot lift.
-/

section

open Set Function Filter Topology unitInterval

variable {X : Type*} [TopologicalSpace X] [T2Space X] [NormalSpace X] {S K L : Set X}

/-- Compact preconnected sets in a set admitting lifts on closed subsets
intersect in a preconnected set. -/
theorem HasLifts.inter (h : HasLifts S) (hk : K ⊆ S) (hcp : IsCompact K)
    (hp : IsPreconnected K) (hl : L ⊆ S) (hlc : IsCompact L) (hlp : IsPreconnected L) :
    IsPreconnected (K ∩ L) := by
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (hcp.isClosed.inter hlc.isClosed)]
  intro U V hu hv hs hd
  obtain ⟨f, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed hu hv hd
  have he : EqOn (fun _ ↦ (0 : Turn)) (fun x ↦ (f x : Turn)) (K ∩ L) := by
    intro x hx
    change 0 = (f x : Turn)
    rcases hs hx with hx | hx
    · rw [h₀ hx]
      simp
    rw [h₁ hx]
    exact turn_one.symm
  obtain ⟨g, hg, hgk, hgl⟩ := glue hcp.isClosed hlc.isClosed continuousOn_const
    (turn_cover.continuous.comp f.continuous).continuousOn he
  obtain ⟨u, hc, hu⟩ := h (hcp.union hlc).isClosed (union_subset hk hl) hg
  have e₀ {x y} (hx : x ∈ K) (hy : y ∈ K) := turn_const hp (hc.mono subset_union_left)
    (fun _ hx ↦ (hu _ (.inl hx)).trans (hgk hx)) hx hy
  have e₁ {x y} (hx : x ∈ L) (hy : y ∈ L) :=
    turn_sub_const hlp (hc.mono subset_union_right) f.continuous.continuousOn
      (fun _ hx ↦ (hu _ (.inr hx)).trans (hgl hx)) hx hy
  by_cases h' : K ∩ L ⊆ U
  · exact .inl h'
  obtain ⟨x, hx, hn⟩ := not_subset.mp h'
  refine .inr fun y hy ↦ (hs hy).resolve_left fun h ↦ ?_
  have e := e₁ hx.2 hy.2
  rw [e₀ hx.1 hy.1, h₀ h, h₁ ((hs hx).resolve_left hn)] at e
  exact one_ne_zero (sub_right_inj.mp e)

theorem HasLifts.unicoherent (h : HasLifts S) : HereditarilyUnicoherentSpace S := by
  intro K L hc hp hd hq
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  rw [Set.image_inter Subtype.val_injective]
  exact h.inter (Subtype.coe_image_subset _ _) (hc.image continuous_subtypeVal)
    (hp.image _ continuous_subtypeVal.continuousOn)
    (Subtype.coe_image_subset _ _) (hd.image continuous_subtypeVal)
    (hq.image _ continuous_subtypeVal.continuousOn)

end

end TopologyByExample.PlaneFixed
