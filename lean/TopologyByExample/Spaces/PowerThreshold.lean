/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.FreeBoolean
public import TopologyByExample.Theorems.LindelofPowers
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.CompletelyBairePieces
public import TopologyByExample.Theorems.BasisMultiplicity
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# A sum of Michael lines with a prescribed first non-Lindelöf power

Use the disjoint sets of Okunev and Tamano from the free Boolean group
construction. A pattern of labels missing one of the summands is covered
by a Lindelöf finite power. Using all the labels gives an uncountable
closed discrete diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.PowerThreshold

open FreeBoolean FreeBoolean.IsolatedOutside

variable {J : Type} [Countable J]

/-- Disjoint sets of reals meeting every fat closed set in every finite power. -/
theorem exists_blocks (J : Type) [Countable J] :
    ∃ E : J → Set ℝ, Pairwise (fun i j ↦ Disjoint (E i) (E j)) ∧ ∀ j, MeetsFat (E j) := by
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat J
  obtain ⟨M, hd, hm⟩ := exists_pairwiseDisjoint_meetsFat
  exact ⟨fun i ↦ M (f i), fun _ _ h ↦ hd (Nat.cast_injective.ne (hf.ne h)), fun _ ↦ hm _⟩

/-- One choice of blocks indexed by the summands. -/
def block : J → Set ℝ := (exists_blocks J).choose

/-- The ordinary points in the summand indexed by i. -/
def ordinary (i : J) : Set ℝ := {r | ∃ j ≠ i, r ∈ block j}

/-- Sum of the real lines isolated outside their respective ordinary sets. -/
abbrev Space (J : Type) [Countable J] := Σ i : J, IsolatedOutside (ordinary i)

/-- Changing to a larger set of ordinary points is continuous. -/
theorem continuous_change {A B : Set ℝ} (h : A ⊆ B) :
    Continuous (fun x : IsolatedOutside A ↦ (toReal (M := B)).symm (toReal x)) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : toReal x ∈ A
  · have hy : toReal ((toReal (M := B)).symm (toReal x)) ∈ B := by
      rw [Equiv.apply_symm_apply]
      exact h hx
    rw [ContinuousAt, nhds_of_mem hy]
    apply tendsto_comap_iff.mpr
    simpa only [comp_def, Equiv.apply_symm_apply] using
      (continuous_toReal.continuousAt (x := x)).tendsto
  rw [ContinuousAt, nhds_of_notMem hx, tendsto_pure_left]
  exact fun _ hs ↦ mem_of_mem_nhds hs

/-- A finite product with a fixed pattern of labels is Lindelöf if some label is missing. -/
theorem lindelof_pattern {I : Type} [Finite I] (a : I → J) {j : J}
    (hj : j ∉ range a) : IsLindelof {z : I → Space J | ∀ i, (z i).1 = a i} := by
  let f (t : I → IsolatedOutside (block j)) (i : I) : Space J :=
    ⟨a i, toReal.symm (toReal (t i))⟩
  have : LindelofSpace (I → IsolatedOutside (block j)) :=
    lindelofSpace_pi ((exists_blocks J).choose_spec.2 j) I
  have hf : Continuous f := by
    refine continuous_pi fun i ↦ continuous_sigmaMk.comp
      ((continuous_change (A := block j) (B := ordinary (a i)) ?_).comp (continuous_apply i))
    exact fun _ hx ↦ ⟨j, fun h ↦ hj ⟨i, h.symm⟩, hx⟩
  have he : {z : I → Space J | ∀ i, (z i).1 = a i} = range f := by
    refine Subset.antisymm (fun z hz ↦ ?_) ?_
    · refine ⟨fun i ↦ toReal.symm (toReal (z i).2), funext fun i ↦ ?_⟩
      exact Sigma.ext (hz i).symm HEq.rfl
    rintro _ ⟨z, rfl⟩ i
    rfl
  rw [he]
  exact isLindelof_range hf

/-- A finite power is Lindelöf if it has fewer coordinates than there are summands. -/
theorem lindelof_power (I : Type) [Finite I] (h : ∀ a : I → J, ¬Surjective a) :
    LindelofSpace (I → Space J) := by
  let D (a : I → J) := {z : I → Space J | ∀ i, (z i).1 = a i}
  have hd (a) : IsLindelof (D a) := by
    obtain ⟨j, hj⟩ := not_forall.mp (h a)
    exact lindelof_pattern a (j := j) hj
  have hu : ⋃ a, D a = univ := eq_univ_of_forall fun z ↦
    mem_iUnion.mpr ⟨fun i ↦ (z i).1, fun _ ↦ rfl⟩
  exact ⟨hu ▸ isLindelof_iUnion hd⟩

/-- The real coordinate of a labelled point. -/
def real (x : Space J) : ℝ := toReal x.2

/-- The real coordinate is continuous on each open summand. -/
theorem continuous_real : Continuous (real : Space J → ℝ) :=
  continuous_sigma_iff.mpr fun _ ↦ continuous_toReal

/-- Sending a point to its label and real coordinate gives a continuous injection into a
metrizable space. -/
theorem submetrizable (J : Type) [Countable J] : SubmetrizableSpace (Space J) := by
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat J
  let g (x : Space J) := (f x.1, real x)
  have hc : Continuous g := Continuous.prodMk
    (continuous_sigma_iff.mpr fun i ↦ continuous_const (y := f i)) continuous_real
  have hi : Injective g := by
    rintro ⟨i, x⟩ ⟨j, y⟩ h
    have he : i = j := hf (congrArg Prod.fst h)
    subst j
    exact congrArg (Sigma.mk i) (toReal.injective (congrArg Prod.snd h))
  refine ⟨⟨induced g inferInstance, continuous_iff_le_induced.mp hc, ?_⟩⟩
  let _ : TopologicalSpace (Space J) := induced g inferInstance
  exact (IsEmbedding.mk ⟨rfl⟩ hi).metrizableSpace

/-- The ordinary sets have empty intersection. -/
theorem isolated_somewhere [Nonempty J] (r : ℝ) : ∃ j : J, r ∉ ordinary j := by
  by_contra! h
  obtain ⟨i⟩ := ‹Nonempty J›
  obtain ⟨j, -, hj⟩ := h i
  obtain ⟨k, hk, hr⟩ := h j
  exact disjoint_left.mp ((exists_blocks J).choose_spec.1 hk) hr hj

/-- One copy of a real in each summand. -/
def full (r : ℝ) (i : J) : Space J := ⟨i, toReal.symm r⟩

/-- The diagonal with the prescribed labels is closed. -/
theorem isClosed_full [Nonempty J] : IsClosed (range (full (J := J))) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat J
  have he : range (full (J := J)) = ⋂ i : J,
      {z : J → Space J | f (z i).1 = f i} ∩ {z | real (z i) = real (z j)} := by
    refine Subset.antisymm ?_ fun z hz ↦ ?_
    · rintro _ ⟨r, rfl⟩
      exact mem_iInter.mpr fun _ ↦ ⟨rfl, rfl⟩
    refine ⟨real (z j), funext fun i ↦ ?_⟩
    have hi : (z i).1 = i := hf (mem_iInter.mp hz i).1
    have hr : real (z i) = real (z j) := (mem_iInter.mp hz i).2
    rw [← hr]
    exact Sigma.ext hi.symm HEq.rfl
  rw [he]
  have hc : Continuous (fun x : Space J ↦ f x.1) :=
    continuous_sigma_iff.mpr fun i ↦ continuous_const (y := f i)
  exact isClosed_iInter fun i ↦ (isClosed_eq (hc.comp (continuous_apply i)) continuous_const).inter
    (isClosed_eq (continuous_real.comp (continuous_apply i))
      (continuous_real.comp (continuous_apply j)))

/-- At least one coordinate isolates each diagonal point. -/
theorem isDiscrete_full [Nonempty J] : IsDiscrete (range (full (J := J))) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨r, rfl⟩
  obtain ⟨j, hj⟩ := isolated_somewhere (J := J) r
  have ho : IsOpen ({full r j} : Set (Space J)) := by
    change IsOpen ({Sigma.mk j (toReal.symm r)} : Set (Space J))
    rw [← image_singleton]
    exact isOpenMap_sigmaMk _ (isOpen_singleton hj)
  refine ⟨_, ho.preimage (continuous_apply (A := fun _ : J ↦ Space J) j),
    Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨rfl, mem_range_self r⟩)⟩
  rintro _ ⟨h, t, rfl⟩
  have he : t = r := congrArg real (show full t j = full r j from h)
  exact congrArg (full (J := J)) he

/-- The power indexed by all summands is not Lindelöf. -/
theorem not_lindelof [Nonempty J] : ¬LindelofSpace (J → Space J) := by
  intro h
  obtain ⟨j⟩ := ‹Nonempty J›
  have hc := (isClosed_full (J := J)).isLindelof.countable_of_isDiscrete isDiscrete_full
  refine not_countable_univ (α := ℝ) ((hc.image fun z ↦ real (z j)).mono ?_)
  exact fun x _ ↦ ⟨full x, mem_range_self x, rfl⟩

/-- Three labels give a Lindelöf square. -/
theorem square : LindelofSquare (Space (Fin 3)) := by
  have : LindelofSpace (Fin 2 → Space (Fin 3)) := lindelof_power _ fun a ha ↦ by
    have h := Fintype.card_le_of_surjective a ha
    simp only [Fintype.card_fin] at h
    exact (by decide : ¬3 ≤ 2) h
  let e := Homeomorph.finTwoArrow (X := Space (Fin 3))
  exact LindelofSpace.of_continuous_surjective e.continuous e.surjective

/-- The obstruction in the cube rules out the ω-Lindelöf property. -/
theorem not_omega : ¬CoverGames.CountableSubcover .omega (Space (Fin 3)) :=
  fun h ↦ not_lindelof (h.lindelof_pi (Fin 3))

/-- With infinitely many labels all finite powers are Lindelöf. -/
theorem omega : CoverGames.CountableSubcover .omega (Space ℕ) := by
  refine CoverGames.countableSubcover_omega_iff_lindelof_fin.mpr fun n ↦ lindelof_power _ ?_
  intro a ha
  have := Finite.of_surjective a ha
  exact _root_.not_finite ℕ

/-- Using every natural number as a label separates finite powers from the countable one. -/
theorem not_powerfully : ¬PowerfullyLindelof (Space ℕ) := not_lindelof

/-- A single summand contains two distinct real points. -/
theorem nontrivial [Nonempty J] : Nontrivial (Space J) := by
  obtain ⟨i⟩ := ‹Nonempty J›
  refine ⟨⟨⟨i, toReal.symm 0⟩, ⟨i, toReal.symm 1⟩, fun h ↦ ?_⟩⟩
  exact zero_ne_one (α := ℝ) (congrArg real h)

/-- Each point has either its ordinary countable basis or a singleton basis. -/
theorem first_countable (J : Type) [Countable J] : FirstCountableTopology (Space J) := by
  constructor
  rintro ⟨j, x⟩
  rw [Sigma.nhds_mk]
  by_cases hx : toReal x ∈ ordinary j
  · rw [nhds_of_mem hx]
    infer_instance
  rw [nhds_of_notMem hx]
  infer_instance

/-- Every closed set of reals containing a Cantor copy meets each block. -/
theorem block_meets {S : Set ℝ} (hc : IsClosed S) (hs : ContainsCantorSet S) (i : J) :
    ∃ r ∈ S, r ∈ block i := by
  have hfat : IsFat {p : Fin 1 → ℝ | p 0 ∈ S} := by
    intro U hU
    obtain ⟨x, hx, hxU⟩ := not_subset.mp (show ¬ S ⊆ U from
      fun h ↦ hs.not_small ((Cardinal.mk_le_mk_of_subset h).trans_lt hU))
    exact ⟨fun _ ↦ x, hx, fun _ ↦ hxU⟩
  obtain ⟨p, hp, he⟩ := (exists_blocks J).choose_spec.2 i 1 _
    (hc.preimage (continuous_apply 0)) hfat
  exact ⟨p 0, hp, he 0⟩


/-- The image of a Cantor copy in a summand would meet its isolated block. -/
theorem no_cantor_summand (i : J) : ¬ ContainsCantorSet (IsolatedOutside (ordinary i)) := by
  rintro ⟨g, hg⟩
  have he := ((continuous_toReal.comp hg.continuous).isClosedEmbedding
    (toReal.injective.comp hg.injective))
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := block_meets he.isClosed_range
    ⟨_, he.isEmbedding.toHomeomorph.isEmbedding⟩ i
  have hn : toReal (g x) ∉ ordinary i := by
    rintro ⟨j, hj, hy⟩
    exact disjoint_left.mp ((exists_blocks J).choose_spec.1 hj) hy hx
  apply not_isOpen_singleton x
  rw [← preimage_image_eq {x} hg.injective, image_singleton]
  exact (isOpen_singleton hn).preimage hg.continuous

/-- Each compact subset of the sum is countable. -/
theorem compact_countable (J : Type) [Countable J] : CompactSetsCountable (Space J) := by
  have := submetrizable J
  apply CompactSetsCountable.of_no_cantor
  rintro ⟨g, hg⟩
  let x : ℕ → Bool := fun _ ↦ true
  apply no_cantor_summand (g x).1
  exact ContainsCantorSet.of_open_trace
    (f := @Sigma.mk J (fun i ↦ IsolatedOutside (ordinary i)) (g x).1)
    IsOpenEmbedding.sigmaMk hg ⟨x, (g x).2, rfl⟩


/-- Put all isolated singletons in one layer, and the copies of each ordinary
basis element in a layer of their own. -/
theorem sigma_disjoint (J : Type) [Countable J] : HasSigmaDisjointBase (Space J) := by
  obtain ⟨V, hv, -, -⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
    (mem_univ (0 : ℝ)) isOpen_univ
  obtain ⟨B, hb⟩ := (countable_countableBasis ℝ).exists_eq_range ⟨V, hv⟩
  have ht : IsTopologicalBasis (range B) := hb ▸ isBasis_countableBasis ℝ
  let T (n : ℕ) (i : J) : Set (Space J) :=
    (@Sigma.mk J (fun j ↦ IsolatedOutside (ordinary j)) i) '' (toReal ⁻¹' B n)
  let L : ℕ → Set (Set (Space J))
    | 0 => {S | ∃ x : Space J, IsOpen ({x} : Set (Space J)) ∧ {x} = S}
    | n + 1 => range (T n)
  refine ⟨L, ?_, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · rintro (_ | n)
    · rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ h
      exact disjoint_left.mpr fun z hx hy ↦ h (congrArg singleton
        ((mem_singleton_iff.mp hx).symm.trans (mem_singleton_iff.mp hy)))
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    refine disjoint_left.mpr ?_
    rintro z ⟨x, -, rfl⟩ ⟨y, -, he⟩
    exact h (congrArg (T n) (congrArg Sigma.fst he.symm))
  · intro U hu
    obtain ⟨_ | n, h⟩ := mem_iUnion.mp hu
    · obtain ⟨x, hx, rfl⟩ := h
      exact hx
    obtain ⟨i, rfl⟩ := h
    exact isOpenMap_sigmaMk _ ((ht.isOpen (mem_range_self n)).preimage continuous_toReal)
  rintro ⟨i, x⟩ U hx hu
  by_cases hm : toReal x ∈ ordinary i
  · have h := (hu.preimage (continuous_sigmaMk (i := i))).mem_nhds hx
    rw [nhds_of_mem hm] at h
    obtain ⟨W, hw, hs⟩ := mem_comap.mp h
    obtain ⟨_, ⟨n, rfl⟩, hn, hl⟩ := ht.mem_nhds_iff.mp hw
    exact ⟨T n i, mem_iUnion.mpr ⟨n+1, i, rfl⟩, ⟨x, hn, rfl⟩,
      image_subset_iff.mpr ((preimage_mono hl).trans hs)⟩
  have ho := isOpenMap_sigmaMk (σ := fun j ↦ IsolatedOutside (ordinary j)) _
    (isOpen_singleton hm)
  rw [image_singleton] at ho
  exact ⟨{⟨i, x⟩}, mem_iUnion.mpr ⟨0, _, ho, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩


/-- A block consists of isolated points in its own summand. -/
theorem not_ordinary {i : J} {r : ℝ} (hr : r ∈ block i) : r ∉ ordinary i := by
  rintro ⟨j, hj, hy⟩
  exact disjoint_left.mp ((exists_blocks J).choose_spec.1 hj) hy hr

/-- Basic intervals with both endpoints in the isolated block are clopen. -/
theorem clopen_interval {i : J} {a b : ℝ} (ha : a ∈ block i) (hb : b ∈ block i) :
    IsClopen (toReal ⁻¹' Ioo a b : Set (IsolatedOutside (ordinary i))) := by
  refine ⟨?_, isOpen_Ioo.preimage continuous_toReal⟩
  rw [← Icc_sdiff_both, preimage_sdiff]
  refine (isClosed_Icc.preimage continuous_toReal).sdiff (isOpen_of_forall_notMem ?_)
  intro x hx
  apply not_ordinary
  rcases (show toReal x = a ∨ toReal x = b from hx) with h | h
  · rwa [h]
  rwa [h]

/-- There is a clopen neighbourhood base, using isolated endpoints. -/
theorem zero_dimensional (J : Type) [Countable J] : ZeroDimensionalSpace (Space J) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) ?_
  rintro ⟨i, x⟩ U hx hu
  let f := @Sigma.mk J (fun j ↦ IsolatedOutside (ordinary j)) i
  have h : f ⁻¹' U ∈ 𝓝 x := (hu.preimage continuous_sigmaMk).mem_nhds hx
  suffices ∃ V : Set (IsolatedOutside (ordinary i)), IsClopen V ∧ x ∈ V ∧ V ⊆ f ⁻¹' U by
    obtain ⟨V, hv, hxv, hs⟩ := this
    exact ⟨f '' V, ⟨isClosedMap_sigmaMk _ hv.1, isOpenMap_sigmaMk _ hv.2⟩,
      mem_image_of_mem _ hxv, image_subset_iff.mpr hs⟩
  by_cases hm : toReal x ∈ ordinary i
  · rw [nhds_of_mem hm] at h
    obtain ⟨W, hw, hs⟩ := mem_comap.mp h
    obtain ⟨a, b, ⟨ha, hb⟩, hs'⟩ := mem_nhds_iff_exists_Ioo_subset.mp hw
    have hd := ((exists_blocks J).choose_spec.2 i).dense
    obtain ⟨l, hl, hl', hlx⟩ := hd.exists_between ha
    obtain ⟨r, hr, hrx, hr'⟩ := hd.exists_between hb
    exact ⟨_, clopen_interval hl hr, ⟨hlx, hrx⟩,
      (preimage_mono ((Ioo_subset_Ioo hl'.le hr'.le).trans hs')).trans hs⟩
  have hc : IsClosed ({x} : Set (IsolatedOutside (ordinary i))) := by
    rw [← preimage_image_eq ({x} : Set (IsolatedOutside (ordinary i))) toReal.injective,
      image_singleton]
    exact isClosed_singleton.preimage continuous_toReal
  exact ⟨_, ⟨hc, isOpen_singleton hm⟩, rfl, singleton_subset_iff.mpr hx⟩

end TopologyByExample.PowerThreshold

