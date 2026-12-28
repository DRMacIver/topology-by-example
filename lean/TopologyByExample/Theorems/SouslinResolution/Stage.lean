/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ENat.Lattice
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.T5

/-!
# Resolving all points at all stages

Let `Ω` be a well-ordered set. We consider the functions from `Ω` to `ℕ∞`, and for each `d` in `Ω`
and each function `x` a map `F d x` with values in `ℕ∞`, which is to be used at those `y` that
differ from `x` below `d`. The coordinate of `y` at `x` and `d` is `y d` if `y` agrees with `x`
below `d`, and `F d x y` otherwise. For a lower set `S` of `Ω` the coordinates at the members of
`S` induce a topology, the stage `S`, which does not distinguish functions that agree on `S`. In
other words, the stages are obtained by resolving, at each `d`, each point `x` into a copy of `ℕ∞`
by means of the map `F d x`.

If each `F d x` is continuous at the points that differ from `x` below `d`, then all stages are
compact, functions that differ on `S` are separated by the stage `S`, the clopen sets form a base,
and a countable stage is first countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SouslinResolution

variable {Ω : Type*} [LinearOrder Ω]

/-- The coordinate of `y` at the stage `d` and the point `x`. -/
@[expose] noncomputable def coord (F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞) (d : Ω) (x y : Ω → ℕ∞) :
    ℕ∞ :=
  open Classical in if EqOn x y (Iio d) then y d else F d x y

/-- The topology given by the coordinates at the members of `S`. -/
@[expose, instance_reducible]
noncomputable def stage (F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞) (S : Set Ω) :
    TopologicalSpace (Ω → ℕ∞) :=
  ⨅ d ∈ S, ⨅ x, .induced (coord F d x) inferInstance

/-- The neighbourhood filter of a point at a stage. -/
@[expose] noncomputable def nhdsAt (F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞) (S : Set Ω) (z : Ω → ℕ∞) :
    Filter (Ω → ℕ∞) :=
  @nhds _ (stage F S) z

/-- The maps `f x` may be used to resolve the points of the stage below `d`. -/
structure IsResolving (F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞) (d : Ω)
    (f : (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞) : Prop where
  /-- The map depends only on the values of the point below `d`. -/
  congr : ∀ x x', EqOn x x' (Iio d) → f x = f x'
  /-- The map is continuous at the other points of the stage. -/
  continuousAt : ∀ x z, ¬ EqOn x z (Iio d) → Tendsto (f x) (nhdsAt F (Iio d) z) (𝓝 (f x z))

/-- The functions `x` and `y` differ at `c` for the first time. -/
@[expose] def SplitAt (x y : Ω → ℕ∞) (c : Ω) : Prop := EqOn x y (Iio c) ∧ x c ≠ y c

variable {F F' : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞} {S : Set Ω} {c d : Ω} {x y z : Ω → ℕ∞}

theorem coord_of_eqOn (h : EqOn x y (Iio d)) : coord F d x y = y d := ite_eq_left h

theorem coord_of_not_eqOn (h : ¬ EqOn x y (Iio d)) : coord F d x y = F d x y := ite_eq_right h

/-- The coordinates at a point depend only on its earlier values. -/
theorem coord_congr_left (hF : IsResolving F d (F d)) (h : EqOn x z (Iio d)) :
    coord F d x = coord F d z := by
  funext y
  by_cases hy : EqOn x y (Iio d)
  · rw [coord_of_eqOn hy, coord_of_eqOn (h.symm.trans hy)]
  · rw [coord_of_not_eqOn hy, coord_of_not_eqOn fun h' ↦ hy (h.trans h'), hF.congr x z h]

theorem SplitAt.unique (h : SplitAt x y c) (h' : SplitAt x y d) : c = d := by
  rcases lt_trichotomy c d with hlt | rfl | hlt
  exacts [(h.2 (h'.1 hlt)).elim, rfl, (h'.2 (h.1 hlt)).elim]

theorem SplitAt.not_eqOn (h : SplitAt x y c) (hc : c ∈ S) : ¬ EqOn x y S := fun he ↦ h.2 (he hc)

/-- Functions that differ on a set differ somewhere in it for the first time. -/
theorem exists_splitAt [WellFoundedLT Ω] (hS : IsLowerSet S) (h : ¬ EqOn x y S) :
    ∃ c ∈ S, SplitAt x y c := by
  obtain ⟨a, ha, hxy⟩ : ∃ a ∈ S, x a ≠ y a := by
    by_contra! hn
    exact h hn
  have hne : {a | x a ≠ y a}.Nonempty := ⟨a, hxy⟩
  refine ⟨wellFounded_lt.min _ hne, hS (WellFoundedLT.min_le hxy) ha, fun e he ↦ ?_,
    wellFounded_lt.min_mem _ hne⟩
  by_contra hxe
  exact wellFounded_lt.not_lt_min _ hxe he

theorem nhdsAt_eq (F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞) (S : Set Ω) (z : Ω → ℕ∞) :
    nhdsAt F S z = ⨅ d ∈ S, ⨅ x, comap (coord F d x) (𝓝 (coord F d x z)) := by
  change @nhds _ (⨅ d ∈ S, ⨅ x, .induced (coord F d x) inferInstance) z = _
  simp only [nhds_iInf, nhds_induced]

theorem tendsto_coord (hd : d ∈ S) (x z : Ω → ℕ∞) :
    Tendsto (coord F d x) (nhdsAt F S z) (𝓝 (coord F d x z)) := by
  rw [nhdsAt_eq]
  exact tendsto_iff_comap.mpr ((iInf₂_le d hd).trans (iInf_le _ x))

theorem continuous_coord (hd : d ∈ S) (x : Ω → ℕ∞) :
    @Continuous _ _ (stage F S) _ (coord F d x) :=
  letI := stage F S
  continuous_iff_continuousAt.mpr fun z ↦ tendsto_coord hd x z

theorem stage_mono {T : Set Ω} (h : S ⊆ T) : stage F T ≤ stage F S :=
  biInf_mono h

theorem nhdsAt_mono {T : Set Ω} (h : S ⊆ T) (z : Ω → ℕ∞) : nhdsAt F T z ≤ nhdsAt F S z :=
  nhds_mono (stage_mono h)

theorem stage_congr (h : ∀ d ∈ S, F d = F' d) : stage F S = stage F' S :=
  iInf_congr fun d ↦ iInf_congr fun hd ↦ iInf_congr fun x ↦ by
    have : coord F d x = coord F' d x := by
      funext y
      simp only [coord, h d hd]
    rw [this]

theorem mem_of_mem_nhdsAt {O : Set (Ω → ℕ∞)} (h : O ∈ nhdsAt F S z) : z ∈ O :=
  letI := stage F S
  mem_of_mem_nhds h

variable [WellFoundedLT Ω]

theorem eqOn_iff_coord (hS : IsLowerSet S) :
    EqOn x y S ↔ ∀ d ∈ S, coord F d x y = x d := by
  refine ⟨fun h d hd ↦ (coord_of_eqOn (h.mono fun e he ↦ hS (le_of_lt he) hd)).trans (h hd).symm,
    fun h ↦ ?_⟩
  by_contra hn
  obtain ⟨c, hc, he, hne⟩ := exists_splitAt hS hn
  exact hne ((h c hc).symm.trans (coord_of_eqOn he))

/-- The set of the functions that agree with `x` on a lower set of stages is closed. -/
theorem isClosed_eqOn (hS : IsLowerSet S) (x : Ω → ℕ∞) : IsClosed[stage F S] {y | EqOn x y S} := by
  let _ := stage F S
  have : {y | EqOn x y S} = ⋂ d ∈ S, coord F d x ⁻¹' {x d} := by
    ext y
    simpa using eqOn_iff_coord hS
  rw [this]
  exact isClosed_biInter fun d hd ↦ isClosed_singleton.preimage (continuous_coord hd x)

theorem isClosed_eqOn_of_subset {T : Set Ω} (hS : IsLowerSet S) (hST : S ⊆ T) (x : Ω → ℕ∞) :
    IsClosed[stage F T] {y | EqOn x y S} :=
  (isClosed_eqOn hS x).mono (stage_mono hST)

/-- The functions which agree with `x` below `d` and take the value `t` at `d`. -/
@[expose] def cell (x : Ω → ℕ∞) (d : Ω) (t : ℕ∞) : Set (Ω → ℕ∞) := {y | EqOn x y (Iio d) ∧ y d = t}

theorem isClosed_cell (hS : IsLowerSet S) (hd : d ∈ S) (x : Ω → ℕ∞) (t : ℕ∞) :
    IsClosed[stage F S] (cell x d t) := by
  let _ := stage F S
  have : cell x d t = {y | EqOn x y (Iio d)} ∩ coord F d x ⁻¹' {t} := by
    ext y
    exact and_congr_right fun h ↦ by rw [mem_preimage, coord_of_eqOn h, mem_singleton_iff]
  rw [this]
  exact (isClosed_eqOn_of_subset (IsLowerSet.Iio d) (fun e he ↦ hS (le_of_lt he) hd) x).inter
    (isClosed_singleton.preimage (continuous_coord hd x))

section Resolving

variable (hS : IsLowerSet S) (hF : ∀ d ∈ S, IsResolving F d (F d))

include hS hF

/-- Only the coordinates at the point itself matter for its neighbourhoods. -/
theorem nhdsAt_eq_iInf (z : Ω → ℕ∞) :
    nhdsAt F S z = ⨅ d ∈ S, comap (coord F d z) (𝓝 (z d)) := by
  refine le_antisymm (le_iInf₂ fun d hd ↦ ?_) ?_
  · have h := tendsto_iff_comap.mp (tendsto_coord (F := F) hd z z)
    rwa [coord_of_eqOn (eqOn_refl z _)] at h
  rw [nhdsAt_eq]
  refine le_iInf₂ fun d ↦ ?_
  induction d using WellFoundedLT.induction with
  | ind d ih =>
    refine fun hd ↦ le_iInf fun x ↦ tendsto_iff_comap.mp ?_
    by_cases h : EqOn x z (Iio d)
    · have hx := coord_congr_left (hF d hd) h
      rw [coord_of_eqOn h, hx]
      exact tendsto_iff_comap.mpr (iInf₂_le d hd)
    · have hle : (⨅ d ∈ S, comap (coord F d z) (𝓝 (z d))) ≤ nhdsAt F (Iio d) z := by
        rw [nhdsAt_eq]
        exact le_iInf₂ fun e he ↦ ih e he (hS (le_of_lt he) hd)
      have hev : ∀ᶠ y in nhdsAt F (Iio d) z, ¬ EqOn x y (Iio d) := by
        let _ := stage F (Iio d)
        exact (isClosed_eqOn (F := F) (IsLowerSet.Iio d) x).isOpen_compl.mem_nhds h
      rw [coord_of_not_eqOn h]
      refine (((hF d hd).continuousAt x z h).congr' ?_).mono_left hle
      filter_upwards [hev] with y hy using (coord_of_not_eqOn hy).symm

theorem nhdsAt_Iic (hd : d ∈ S) (z : Ω → ℕ∞) :
    nhdsAt F (Iic d) z = nhdsAt F (Iio d) z ⊓ comap (coord F d z) (𝓝 (z d)) := by
  have h1 : Iic d ⊆ S := fun e he ↦ hS he hd
  rw [nhdsAt_eq_iInf (IsLowerSet.Iic d) (fun e he ↦ hF e (h1 he)),
    nhdsAt_eq_iInf (IsLowerSet.Iio d) (fun e he ↦ hF e (h1 (le_of_lt he))),
    ← insert_Iio, iInf_insert, inf_comm]

/-- A neighbourhood is given by one stage. -/
theorem exists_mem_nhdsAt_Iic (hne : S.Nonempty) {O : Set (Ω → ℕ∞)} (hO : O ∈ nhdsAt F S z) :
    ∃ d ∈ S, O ∈ nhdsAt F (Iic d) z := by
  have hle : (⨅ d ∈ S, nhdsAt F (Iic d) z) ≤ nhdsAt F S z := by
    rw [nhdsAt_eq_iInf hS hF]
    refine le_iInf₂ fun d hd ↦ (iInf₂_le d hd).trans ?_
    rw [nhdsAt_Iic hS hF hd]
    exact inf_le_right
  refine (mem_biInf_of_directed (fun a ha b hb ↦ ?_) hne).mp (hle hO)
  rcases le_total a b with h | h
  · exact ⟨b, hb, nhdsAt_mono (Iic_subset_Iic.mpr h) z, le_rfl⟩
  · exact ⟨a, ha, le_rfl, nhdsAt_mono (Iic_subset_Iic.mpr h) z⟩

/-- A neighbourhood contains all functions which agree with the point at sufficiently many
stages. -/
theorem mem_of_eqOn {O : Set (Ω → ℕ∞)} (hO : O ∈ nhdsAt F S z) (h : EqOn z y S) : y ∈ O := by
  refine mem_of_mem_nhdsAt (F := F) (S := S) (z := y) ?_
  convert hO using 1
  rw [nhdsAt_eq_iInf hS hF, nhdsAt_eq_iInf hS hF]
  refine iInf_congr fun d ↦ iInf_congr fun hd ↦ ?_
  have h' : EqOn z y (Iio d) := h.mono fun e he ↦ hS (le_of_lt he) hd
  have hx := coord_congr_left (hF d hd) h'
  rw [hx, h hd]

theorem exists_forall_eqOn_mem (hne : S.Nonempty) {O : Set (Ω → ℕ∞)} (hO : O ∈ nhdsAt F S z) :
    ∃ d ∈ S, ∀ y, EqOn z y (Iic d) → y ∈ O := by
  obtain ⟨d, hd, h⟩ := exists_mem_nhdsAt_Iic hS hF hne hO
  exact ⟨d, hd, fun y hy ↦
    mem_of_eqOn (IsLowerSet.Iic d) (fun e he ↦ hF e (hS he hd)) h hy⟩

omit hF in
/-- The limits of an ultrafilter agree on the lower set of the stages. -/
theorem eqOn_of_le_nhdsAt {𝓕 : Ultrafilter (Ω → ℕ∞)} (hz : ↑𝓕 ≤ nhdsAt F S z)
    (hy : ↑𝓕 ≤ nhdsAt F S y) : EqOn z y S := by
  by_contra h
  obtain ⟨c, hc, he, hne⟩ := exists_splitAt hS h
  have h1 := (tendsto_coord (F := F) hc z z).mono_left hz
  have h2 := (tendsto_coord (F := F) hc z y).mono_left hy
  rw [coord_of_eqOn (eqOn_refl z _)] at h1
  rw [coord_of_eqOn he] at h2
  exact hne (tendsto_nhds_unique h1 h2)

end Resolving

/-- **Recursion with a requirement.** -/
theorem exists_forall_of_step {A : Type*} [Nonempty A] (P : Ω → (Ω → A) → A → Prop)
    (hc : ∀ d G G' a, EqOn G G' (Iio d) → P d G a → P d G' a)
    (h : ∀ d G, (∀ e < d, P e G (G e)) → ∃ a, P d G a) : ∃ G : Ω → A, ∀ d, P d G (G d) := by
  classical
  let a₀ : A := Classical.arbitrary A
  let E (d : Ω) (ih : ∀ e, e < d → A) : Ω → A := fun e ↦ if h : e < d then ih e h else a₀
  let R (d : Ω) (ih : ∀ e, e < d → A) : A :=
    if h : ∃ a, P d (E d ih) a then h.choose else a₀
  let G : Ω → A := wellFounded_lt.fix R
  have hG (d : Ω) : G d = R d fun e _ ↦ G e := wellFounded_lt.fix_eq R d
  refine ⟨G, fun d ↦ ?_⟩
  induction d using WellFoundedLT.induction with
  | ind d ih =>
    have he : EqOn (E d fun e _ ↦ G e) G (Iio d) := fun e he ↦ dite_eq_left he
    obtain ⟨a, ha⟩ := h d G ih
    have hex : ∃ a, P d (E d fun e _ ↦ G e) a := ⟨a, hc d _ _ a he.symm ha⟩
    refine hc d _ _ _ he ?_
    rw [hG d]
    change P d _ (if h : _ then _ else _)
    rw [dite_eq_left hex]
    exact hex.choose_spec

/-- All stages are compact. -/
theorem compactSpace_stage (hS : IsLowerSet S) (hF : ∀ d ∈ S, IsResolving F d (F d)) :
    @CompactSpace _ (stage F S) := by
  let _ := stage F S
  refine ⟨isCompact_iff_ultrafilter_le_nhds.mpr fun 𝓕 _ ↦ ?_⟩
  obtain ⟨z, hz⟩ := exists_forall_of_step (Ω := Ω) (A := ℕ∞)
    (fun d z a ↦ d ∈ S → Tendsto (coord F d z) 𝓕 (𝓝 a)) (fun d z z' a h ht hd ↦ by
      rw [← coord_congr_left (hF d hd) h]
      exact ht hd) fun d z _ ↦ by
      obtain ⟨a, -, ha⟩ := isCompact_univ.ultrafilter_le_nhds (𝓕.map (coord F d z)) (by simp)
      exact ⟨a, fun _ ↦ ha⟩
  refine ⟨z, mem_univ _, ?_⟩
  change ↑𝓕 ≤ nhdsAt F S z
  rw [nhdsAt_eq_iInf hS hF]
  exact le_iInf₂ fun d hd ↦ tendsto_iff_comap.mp (hz d hd)

/-- The clopen neighbourhoods of a point of `ℕ∞` form a base. -/
theorem exists_isClopen_enat {a : ℕ∞} {V : Set ℕ∞} (hV : V ∈ 𝓝 a) :
    ∃ K, IsClopen K ∧ a ∈ K ∧ K ⊆ V := by
  by_cases ha : a = ⊤
  · subst ha
    obtain ⟨b, hb, h⟩ := (nhds_top_basis (α := ℕ∞)).mem_iff.mp hV
    refine ⟨Ioi b, ⟨⟨?_⟩, isOpen_Ioi⟩, hb, h⟩
    rw [compl_Ioi, isOpen_iff_mem_nhds]
    exact fun c hc ↦ (ENat.mem_nhds_iff (lt_of_le_of_lt hc hb).ne).mpr hc
  · exact ⟨{a}, ⟨isClosed_singleton, ENat.isOpen_singleton ha⟩, rfl,
      singleton_subset_iff.mpr (mem_of_mem_nhds hV)⟩

/-- The clopen sets form a base of each stage. -/
theorem exists_isClopen_stage (hS : IsLowerSet S) (hF : ∀ d ∈ S, IsResolving F d (F d))
    {O : Set (Ω → ℕ∞)} (hO : O ∈ nhdsAt F S z) :
    ∃ K, IsClopen[stage F S] K ∧ z ∈ K ∧ K ⊆ O := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · have : O = univ := eq_univ_of_forall fun y ↦ mem_of_eqOn hS hF hO (eqOn_empty _ _)
    exact ⟨univ, @isClopen_univ _ (stage F ∅), mem_univ _, this.symm.subset⟩
  obtain ⟨d, hd, h⟩ := exists_mem_nhdsAt_Iic hS hF hne hO
  have key (d : Ω) : d ∈ S → ∀ O ∈ nhdsAt F (Iic d) z,
      ∃ K, IsClopen[stage F S] K ∧ z ∈ K ∧ K ⊆ O := by
    induction d using WellFoundedLT.induction with
    | ind d ih =>
      intro hd O hO
      rw [nhdsAt_Iic hS hF hd] at hO
      obtain ⟨O₁, h1, O₂, ⟨V, hV, h2⟩, rfl⟩ := mem_inf_iff.mp hO
      obtain ⟨K₁, hK1, hz1, hs1⟩ : ∃ K, IsClopen[stage F S] K ∧ z ∈ K ∧ K ⊆ O₁ := by
        have hF' : ∀ e ∈ Iio d, IsResolving F e (F e) := fun e he ↦ hF e (hS (le_of_lt he) hd)
        rcases (Iio d).eq_empty_or_nonempty with he | hne
        · exact ⟨univ, @isClopen_univ _ (stage F S), mem_univ _, fun y _ ↦
            mem_of_eqOn (IsLowerSet.Iio d) hF' h1 (he ▸ eqOn_empty _ _)⟩
        · obtain ⟨e, he, h⟩ := exists_mem_nhdsAt_Iic (IsLowerSet.Iio d) hF' hne h1
          exact ih e he (hS (le_of_lt he) hd) _ h
      obtain ⟨K₂, hK2, hz2, hs2⟩ := exists_isClopen_enat hV
      refine ⟨K₁ ∩ coord F d z ⁻¹' K₂, ?_, ⟨hz1, ?_⟩,
        inter_subset_inter hs1 ((preimage_mono hs2).trans h2)⟩
      · let _ := stage F S
        exact hK1.inter (hK2.preimage (continuous_coord hd z))
      · rwa [mem_preimage, coord_of_eqOn (eqOn_refl z _)]
  exact key d hd O h

/-- Countable stages are first countable. -/
theorem isCountablyGenerated_nhdsAt (hS : IsLowerSet S) (hF : ∀ d ∈ S, IsResolving F d (F d))
    (hc : S.Countable) (z : Ω → ℕ∞) : (nhdsAt F S z).IsCountablyGenerated := by
  have := hc.to_subtype
  rw [nhdsAt_eq_iInf hS hF, iInf_subtype']
  infer_instance

/-- A point of a countable stage has a decreasing sequence of clopen neighbourhoods which form a
base. -/
theorem exists_antitone_isClopen (hS : IsLowerSet S) (hF : ∀ d ∈ S, IsResolving F d (F d))
    (hc : S.Countable) (z : Ω → ℕ∞) :
    ∃ O : ℕ → Set (Ω → ℕ∞), Antitone O ∧ O 0 = univ ∧ (∀ k, IsClopen[stage F S] (O k)) ∧
      (∀ k, O k ∈ nhdsAt F S z) ∧ ∀ U ∈ nhdsAt F S z, ∃ k, O k ⊆ U := by
  let _ := stage F S
  have := isCountablyGenerated_nhdsAt hS hF hc z
  obtain ⟨B, hB⟩ := (nhdsAt F S z).exists_antitone_basis
  choose K hK hz hs using fun k ↦
    exists_isClopen_stage hS hF (hB.toHasBasis.mem_of_mem (i := k) trivial)
  refine ⟨fun k ↦ ⋂ i ∈ Iio k, K i, fun k m h ↦ biInter_subset_biInter_left
    (Iio_subset_Iio h), by simp, fun k ↦ (finite_Iio k).isClopen_biInter fun i _ ↦ hK i,
    fun k ↦ (biInter_mem (finite_Iio k)).mpr fun i _ ↦ (hK i).isOpen.mem_nhds (hz i),
    fun U hU ↦ ?_⟩
  obtain ⟨k, -, hk⟩ := hB.toHasBasis.mem_iff.mp hU
  exact ⟨k + 1, (biInter_subset_of_mem (mem_Iio.mpr (Nat.lt_succ_self k))).trans
    ((hs k).trans hk)⟩

end TopologyByExample.SouslinResolution
