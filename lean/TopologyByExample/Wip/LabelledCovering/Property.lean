/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LabelledCovering.Joint
public import TopologyByExample.Forcing.QSetIteration.Escape
import all TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# The covering property with labels

Labels are elements of a set `Z` of subsets of `ω`, with the topology in which the sets of labels
disjoint from a given finite set are open. A relation `L` between countable ordinals and labels is
stationary if its domain is. The covering property with labels says that for each such `L` there are
a finite set `F` and a pair `(γ, y)` in `L` such that for each neighbourhood of `y` the ordinals
with a label in this neighbourhood form a joint set for `F`.

* `LabelledCoveringIn.stationaryCoveringIn`: the labels may be forgotten;
* `LabelledCoveringIn.good`: there are stationarily many good `γ`;
* `Forces`: a condition forces this property for a relation given by a table;
* `labelledCoveringIn_of_dense`, `exists_good_of_supports`: the property in generic extensions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting.Labelled

open Forcing Forcing.TransitiveModel CccPrecaliber

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {P R σ Y Z U e h L O V p q γ y F : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- The set `Z` of labels and the set `U` of finite sets which give the neighbourhoods. -/
structure IsLabels (N : Set ZFSet.{u}) [TransitiveModel N] (Z U : ZFSet.{u}) : Prop where
  mem : Z ∈ N
  nbhd_mem : U ∈ N
  countable : IsCountableIn N U
  small : HasInjectionIn N Z (aleph1In N)
  zero : ∅ ∈ Z
  empty : ∅ ∈ U
  union : ∀ O ∈ U, ∀ V ∈ U, O ∪ V ∈ U

theorem IsLabels.up (hZ : IsLabels N Z U) (hN : N ⊆ N') (h1 : aleph1In N' = aleph1In N) :
    IsLabels N' Z U :=
  ⟨hN hZ.mem, hN hZ.nbhd_mem, hZ.countable.in_larger_model hN,
    h1.symm ▸ hZ.small.in_larger_model hN, hZ.zero, hZ.empty, hZ.union⟩

theorem avoids_union : Avoids (O ∪ V) y ↔ Avoids O y ∧ Avoids V y := by
  simp only [Avoids, ZFSet.mem_union, or_imp, forall_and]

theorem avoids_empty : Avoids ∅ y := fun _ h ↦ (ZFSet.notMem_empty _ h).elim

/-- The ordinals with a label in the neighbourhood given by `O`. -/
noncomputable def near (N : Set ZFSet.{u}) [TransitiveModel N] (Z L O : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun γ ↦ ∃ y ∈ Z, ZFSet.pair γ y ∈ L ∧ ∀ n ∈ O, n ∉ y) (aleph1In N)

theorem mem_near : γ ∈ near N Z L O ↔ γ ∈ aleph1In N ∧ ∃ y ∈ Z, ZFSet.pair γ y ∈ L ∧ Avoids O y :=
  ZFSet.mem_sep

theorem near_subset : near N Z L O ⊆ aleph1In N := ZFSet.sep_subset

theorem near_mem (hZ : Z ∈ N) (hL : L ∈ N) (hO : O ∈ N) : near N Z L O ∈ N := by
  have h1 := aleph1In_mem (M := N)
  exact sep_mem_of_definable (by tvdef) h1

theorem near_mono {L' : ZFSet.{u}} (h : L ⊆ L') : near N Z L O ⊆ near N Z L' O := fun _ hγ ↦
  let ⟨h1, y, h2, h3, h4⟩ := mem_near.mp hγ; mem_near.mpr ⟨h1, y, h2, h h3, h4⟩

theorem near_eq (h1 : aleph1In N' = aleph1In N) : near N' Z L O = near N Z L O := by
  unfold near
  rw [h1]

/-- The covering property with labels. -/
def LabelledCoveringIn (N : Set ZFSet.{u}) [TransitiveModel N] (Z U e h : ZFSet.{u}) : Prop :=
  ∀ L ∈ N, L ⊆ ZFSet.prod (aleph1In N) Z → IsStationaryIn N (near N Z L ∅) →
    ∃ F ∈ b3FinSubsetsIn N (aleph1In N), ∃ γ y, ZFSet.pair γ y ∈ L ∧
      ∀ O ∈ U, Avoids O y → Joint (aleph1In N) e h (near N Z L O) F

/-- The labels may be forgotten. -/
theorem LabelledCoveringIn.stationaryCoveringIn (hc : LabelledCoveringIn N Z U e h)
    (hZ : IsLabels N Z U) (hi : IsIndexing (aleph1In N) e) : StationaryCoveringIn N e h := by
  intro S hS hSs
  have h0 : ({∅} : ZFSet.{u}) ⊆ Z := fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hZ.zero
  have hm : near N Z (ZFSet.prod S {∅}) ∅ = S := by
    ext γ
    refine mem_near.trans ⟨fun ⟨_, y, _, h, _⟩ ↦ (ZFSet.pair_mem_prod.mp h).1, fun h ↦
      ⟨hSs.1 h, ∅, hZ.zero, ZFSet.pair_mem_prod.mpr ⟨h, ZFSet.mem_singleton.mpr rfl⟩,
        avoids_empty⟩⟩
  obtain ⟨F, hF, γ, y, -, hj⟩ := hc _ (prod_mem hS (singleton_mem (empty_mem N)))
    (fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hSs.1 ha, h0 hb⟩) (hm.symm ▸ hSs)
  have h1 := hj ∅ hZ.empty avoids_empty
  rw [hm] at h1
  exact ⟨F, hF, h1.works hi hSs.1⟩

/-- The set `T` is joint for `F`, expressed in the model. -/
def JointIn (N : Set ZFSet.{u}) [TransitiveModel N] (Z e h L O F : ZFSet.{u}) : Prop :=
  ∀ D ∈ b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N)),
    ∃ T ∈ b3FinSubsetsIn N (aleph1In N), (∀ δ ∈ T, ∃ y ∈ Z, ZFSet.pair δ y ∈ L ∧ ∀ n ∈ O, n ∉ y) ∧
      JointFor N e h D F T

theorem definable_jointIn (hZ : Z ∈ N) (he : e ∈ N) (hh : h ∈ N) :
    Definable3 N (JointIn N Z e h) := by
  have h1 := b3FinSubsetsIn_mem (aleph1In_mem (M := N))
  have h2 := b3FinSubsetsIn_mem (prod_mem (omega_mem (M := N)) (aleph1In_mem (M := N)))
  have h3 := definable_jointFor he hh
  unfold JointIn
  tvdef [h3]

theorem jointIn_iff (hi : IsIndexing (aleph1In N) e) :
    JointIn N Z e h L O F ↔ Joint (aleph1In N) e h (near N Z L O) F := by
  have hO := aleph1In_mem (M := N)
  refine ⟨fun hj ↦ joint_of_jointFor hi fun D hD ↦ ?_, fun hj D hD ↦ ?_⟩
  · obtain ⟨T, hT, h1, h2⟩ := hj D hD
    exact ⟨T, hT, fun δ hδ ↦ mem_near.mpr ⟨fin_subset hO hT hδ, h1 δ hδ⟩, h2⟩
  · obtain ⟨T, hT, h1, h2⟩ := hj.exists_jointFor hi near_subset hD
    exact ⟨T, hT, fun δ hδ ↦ (mem_near.mp (h1 hδ)).2, h2⟩

/-- The label `y` is good for `L`. -/
def Good (N : Set ZFSet.{u}) [TransitiveModel N] (Z U e h L y : ZFSet.{u}) : Prop :=
  ∃ F ∈ b3FinSubsetsIn N (aleph1In N), ∀ O ∈ U, (∀ n ∈ O, n ∉ y) → JointIn N Z e h L O F

theorem definable_good (hZ : IsLabels N Z U) (he : e ∈ N) (hh : h ∈ N) (hL : L ∈ N) :
    Definable1 N (Good N Z U e h L) := by
  have h1 := b3FinSubsetsIn_mem (aleph1In_mem (M := N))
  have h2 := hZ.nbhd_mem
  have h3 := definable_jointIn hZ.mem he hh
  unfold Good
  tvdef [h3]

/-- A stationary relation has good pairs for stationarily many ordinals. -/
theorem LabelledCoveringIn.good (hc : LabelledCoveringIn N Z U e h) (hZ : IsLabels N Z U)
    (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N) (hL : L ∈ N)
    (hLs : L ⊆ ZFSet.prod (aleph1In N) Z) (hS : IsStationaryIn N (near N Z L ∅)) :
    IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ y ∈ Z, ZFSet.pair γ y ∈ L ∧ Good N Z U e h L y)
      (aleph1In N)) := by
  refine ⟨ZFSet.sep_subset, fun C hC hCc ↦ ?_⟩
  have hO := aleph1In_mem (M := N)
  have hg := definable_good hZ he hh hL
  have hZN := hZ.mem
  by_contra! hno
  let L' := ZFSet.pairSep (fun γ y ↦ ZFSet.pair γ y ∈ L ∧ γ ∈ C) (aleph1In N) Z
  have hL' : L' ∈ N := pairSep_mem (by tvdef) hO hZN
  have hm {γ y : ZFSet.{u}} : ZFSet.pair γ y ∈ L' ↔ ZFSet.pair γ y ∈ L ∧ γ ∈ C :=
    Filling.pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦
      ⟨(ZFSet.pair_mem_prod.mp (hLs h.1)).1, (ZFSet.pair_mem_prod.mp (hLs h.1)).2, h⟩⟩
  obtain ⟨F, hF, γ, y, hγ, hj⟩ := hc L' hL' (fun z hz ↦ by
    obtain ⟨γ, hγ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hγ, hy⟩) ((hS.inter_club hC hCc).mono (fun γ hγ ↦ by
      obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hγ
      obtain ⟨h3, y, hy, h4, h5⟩ := mem_near.mp h1
      exact mem_near.mpr ⟨h3, y, hy, hm.mpr ⟨h4, h2⟩, h5⟩) near_subset)
  obtain ⟨h1, h2⟩ := hm.mp hγ
  obtain ⟨h3, h4⟩ := ZFSet.pair_mem_prod.mp (hLs h1)
  refine hno γ (ZFSet.mem_sep.mpr ⟨h3, y, h4, h1, F, hF, fun O hO ha ↦
    (jointIn_iff hi).mpr ((hj O hO ha).mono (near_mono fun z hz ↦ ?_))⟩) h2
  obtain ⟨γ, hγ, y, hy, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
  exact h.1

/-- All neighbourhoods of the label `y` are stationary. -/
def Dense (N : Set ZFSet.{u}) [TransitiveModel N] (Z U L y : ZFSet.{u}) : Prop :=
  ∀ O ∈ U, (∀ n ∈ O, n ∉ y) → ∀ C ∈ powersetIn N (aleph1In N), IsClubIn N C →
    ∃ δ ∈ C, ∃ y' ∈ Z, ZFSet.pair δ y' ∈ L ∧ ∀ n ∈ O, n ∉ y'

theorem definable_dense (hZ : IsLabels N Z U) (hL : L ∈ N) : Definable1 N (Dense N Z U L) := by
  have h1 := powersetIn_mem (aleph1In_mem (M := N))
  have h2 := hZ.nbhd_mem
  have h3 := hZ.mem
  have h4 := definable_club (M := N)
  unfold Dense
  tvdef [h4]

theorem Dense.stationary (hd : Dense N Z U L y) (hO : O ∈ U) (ha : Avoids O y) :
    IsStationaryIn N (near N Z L O) := by
  refine ⟨near_subset, fun C hC hCc ↦ ?_⟩
  obtain ⟨δ, hδ, y', hy', h1, h2⟩ := hd O hO ha C ((mem_powersetIn aleph1In_mem).mpr
    ⟨hC, hCc.1⟩) hCc
  exact ⟨δ, mem_near.mpr ⟨hCc.1 hδ, y', hy', h1, h2⟩, hδ⟩

/-- Stationarily many ordinals of a stationary relation have a label all of whose neighbourhoods
are stationary. -/
theorem exists_dense (hZ : IsLabels N Z U) (hL : L ∈ N)
    (hS : IsStationaryIn N (near N Z L ∅)) :
    IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ y ∈ Z, ZFSet.pair γ y ∈ L ∧ Dense N Z U L y)
      (aleph1In N)) := by
  refine ⟨ZFSet.sep_subset, fun C hC hCc ↦ ?_⟩
  have hO := aleph1In_mem (M := N)
  have hP := powersetIn_mem hO
  have hcl := definable_club (M := N)
  have hZN := hZ.mem
  have hUN := hZ.nbhd_mem
  by_contra! hno
  have hR : Definable2 N (fun O γ ↦ ∃ y ∈ Z, ZFSet.pair γ y ∈ L ∧ (∀ n ∈ O, n ∉ y) ∧
      ∃ C ∈ powersetIn N (aleph1In N), IsClubIn N C ∧
        ∀ δ ∈ C, ∀ y' ∈ Z, ZFSet.pair δ y' ∈ L → ¬ ∀ n ∈ O, n ∉ y') := by
    tvdef [hcl]
  obtain ⟨O, hOU, hs⟩ := (hS.inter_club hC hCc).press_countable
    (inter_mem (near_mem hZN hL (empty_mem N)) hC) hUN hZ.countable hR fun γ hγ ↦ by
      obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hγ
      obtain ⟨h3, y, hy, h4, -⟩ := mem_near.mp h1
      have h5 : ¬ Dense N Z U L y := fun h ↦
        hno γ (ZFSet.mem_sep.mpr ⟨h3, y, hy, h4, h⟩) h2
      unfold Dense at h5
      push Not at h5
      obtain ⟨O, hO, ha, C', hC', hCc', h6⟩ := h5
      refine ⟨O, hO, y, hy, h4, ha, C', hC', hCc', fun δ hδ y' hy' h7 h8 ↦ ?_⟩
      obtain ⟨n, hn, hn'⟩ := h6 δ hδ y' hy' h7
      exact h8 n hn hn'
  obtain ⟨γ, hγ, -⟩ := hs.2 _ (isClubIn_above zero_mem_aleph1).1 (isClubIn_above zero_mem_aleph1).2
  obtain ⟨-, y, hy, h4, ha, C', hC', hCc', h6⟩ := ZFSet.mem_sep.mp hγ
  obtain ⟨δ, hδ, hδC⟩ := hs.2 C' ((mem_powersetIn hO).mp hC').1 hCc'
  obtain ⟨-, y', hy', h7, h8, -⟩ := ZFSet.mem_sep.mp hδ
  exact h6 δ hδC y' hy' h7 h8

/-! ### Generic extensions -/

/-- The condition `q` forces that the relation given by the table `Y` has a good pair. -/
def Forces (N : Set ZFSet.{u}) [TransitiveModel N] (Z U e h P R Y q : ZFSet.{u}) : Prop :=
  ∃ γ ∈ aleph1In N, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair γ y) ∈ Y ∧
    ∃ F ∈ b3FinSubsetsIn N (aleph1In N), ∀ O ∈ U, (∀ n ∈ O, n ∉ y) →
      ∀ D ∈ b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N)), ∀ q' ∈ P, ZFSet.pair q' q ∈ R →
        ∃ r ∈ P, ZFSet.pair r q' ∈ R ∧ ∃ T ∈ b3FinSubsetsIn N (aleph1In N),
          (∀ δ ∈ T, ∃ y' ∈ Z, (∀ n ∈ O, n ∉ y') ∧ ZFSet.pair r (ZFSet.pair δ y') ∈ Y) ∧
            JointFor N e h D F T

theorem definable_forces (hZ : IsLabels N Z U) (he : e ∈ N) (hh : h ∈ N) (hP : P ∈ N) (hR : R ∈ N)
    (hY : Y ∈ N) : Definable1 N (Forces N Z U e h P R Y) := by
  have h1 := b3FinSubsetsIn_mem (aleph1In_mem (M := N))
  have h2 := hZ.nbhd_mem
  have h3 := definable_jointFor he hh
  have h4 := b3FinSubsetsIn_mem (prod_mem (omega_mem (M := N)) (aleph1In_mem (M := N)))
  have h5 := hZ.mem
  have h6 := aleph1In_mem (M := N)
  unfold Forces
  generalize b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N)) = Q,
    b3FinSubsetsIn N (aleph1In N) = Q', aleph1In N = Ω at h1 h4 h6 ⊢
  tvdef [h3]

/-- The conclusion of the covering property with labels, for one relation. -/
def HasGood (N : Set ZFSet.{u}) [TransitiveModel N] (Z U e h L : ZFSet.{u}) : Prop :=
  ∃ F ∈ b3FinSubsetsIn N (aleph1In N), ∃ γ y, ZFSet.pair γ y ∈ L ∧
    ∀ O ∈ U, Avoids O y → Joint (aleph1In N) e h (near N Z L O) F

theorem hasGood_of_forces (hX : IsGenExt N N' P R H) (hZ : IsLabels N Z U)
    (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N) (hY : Y ∈ N)
    (hT : IsTable P R H (ZFSet.prod (aleph1In N) Z) L Y) (hq : q ∈ H)
    (hf : Forces N Z U e h P R Y q) : HasGood N' Z U e h L := by
  obtain ⟨γ, hγ, y, hy, hqY, F, hF, hf⟩ := hf
  have hO := aleph1In_mem (M := N)
  have h1 := hX.aleph1_eq
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hZN := hZ.mem
  have hFin := b3FinSubsetsIn_mem hO
  have hjf := definable_jointFor he hh
  refine ⟨F, h1.symm ▸ fin_up hX.subset_model hO hF, γ, y,
    (hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hγ, hy⟩)).mpr ⟨q, hq, hqY⟩, fun O hOU ha ↦ ?_⟩
  rw [near_eq h1, h1]
  refine joint_of_jointFor hi fun D hD ↦ ?_
  have hON := trans hZ.nbhd_mem hOU
  have hDN := fin_mem (prod_mem (omega_mem (M := N)) hO) hD
  have hFN := fin_mem hO hF
  obtain ⟨r, hr, -, T, hT', h2, h3⟩ := hX.meets_below (Φ := fun r ↦
    ∃ T ∈ b3FinSubsetsIn N (aleph1In N), (∀ δ ∈ T, ∃ y' ∈ Z, (∀ n ∈ O, n ∉ y') ∧
      ZFSet.pair r (ZFSet.pair δ y') ∈ Y) ∧ JointFor N e h D F T) (by tvdef [hjf]) hq
      (hf O hOU ha D hD)
  refine ⟨T, hT', fun δ hδ ↦ ?_, h3⟩
  obtain ⟨y', hy', h4, h5⟩ := h2 δ hδ
  have hδ1 := fin_subset hO hT' hδ
  exact mem_near.mpr ⟨hδ1, y', hy',
    (hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hδ1, hy'⟩)).mpr ⟨r, hr, h5⟩, h4⟩

/-- The relations between ordinals and labels in the extension are given by tables. -/
theorem exists_label_table (hX : IsGenExt N N' P R H) (hZ : IsLabels N Z U) (hL : L ∈ N') :
    ∃ Y ∈ N, IsTable P R H (ZFSet.prod (aleph1In N) Z) L Y := by
  have hO := aleph1In_mem (M := N)
  exact hX.exists_table_of_injection (prod_mem hO hZ.mem) (hasInjectionIn_prod_of_bounds hO
    isCardinalIn_aleph1In omega_subset_aleph1In hO hZ.mem (hasInjectionIn_refl hO) hZ.small) hL

/-- The covering property with labels holds in the extension if densely many conditions force it for
each table which gives a stationary relation. -/
theorem labelledCoveringIn_of_dense (hX : IsGenExt N N' P R H) (hZ : IsLabels N Z U)
    (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N)
    (hd : ∀ Y ∈ N, (∀ p ∈ P, ∀ q ∈ P, ∀ i, ZFSet.pair q p ∈ R → ZFSet.pair p i ∈ Y →
        ZFSet.pair q i ∈ Y) → ∀ p ∈ P, IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ q ∈ P,
          ZFSet.pair q p ∈ R ∧ ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair γ y) ∈ Y) (aleph1In N)) →
        ∃ q ∈ P, ZFSet.pair q p ∈ R ∧ Forces N Z U e h P R Y q) :
    LabelledCoveringIn N' Z U e h := by
  intro L hL hLs hS
  obtain ⟨Y, hY, hT⟩ := exists_label_table hX hZ hL
  have hO := aleph1In_mem (M := N)
  have h1 := hX.aleph1_eq
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hZN := hZ.mem
  have hcl := definable_club (M := N)
  have hpw := powersetIn_mem hO
  have hfo := definable_forces hZ he hh hP hR hY
  obtain ⟨q, hq, hf | ⟨C, hC, hCc, hno⟩⟩ := hX.meets_dense (Φ := fun p ↦ Forces N Z U e h P R Y p ∨
    ∃ C ∈ powersetIn N (aleph1In N), IsClubIn N C ∧ ∀ γ ∈ C, ¬ ∃ q ∈ P, ZFSet.pair q p ∈ R ∧
      ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair γ y) ∈ Y) (by tvdef [hfo, hcl]) fun p hp ↦ by
        by_cases h : IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ q ∈ P, ZFSet.pair q p ∈ R ∧
          ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair γ y) ∈ Y) (aleph1In N))
        · obtain ⟨q, hq, h1, h2⟩ := hd Y hY hT.mono p hp h
          exact ⟨q, hq, h1, .inl h2⟩
        · simp only [IsStationaryIn, not_and, not_forall, not_exists] at h
          obtain ⟨C, hC, hCc, h1⟩ := h ZFSet.sep_subset
          exact ⟨p, hp, hX.le_refl p hp, .inr ⟨C, (mem_powersetIn hO).mpr ⟨hC, hCc.1⟩, hCc,
            fun γ hγ h2 ↦ h1 γ (ZFSet.mem_sep.mpr ⟨hCc.1 hγ, h2⟩) hγ⟩⟩
  · exact hasGood_of_forces hX hZ hi he hh hY hT hq hf
  · obtain ⟨γ, hγ, hγC⟩ := hS.2 C (hX.subset_model ((mem_powersetIn hO).mp hC).1)
      ((isClubIn_congr h1).mpr hCc)
    obtain ⟨hγ1, y, hy, hγL, -⟩ := mem_near.mp hγ
    obtain ⟨q', hq', h2⟩ := (hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨h1 ▸ hγ1, hy⟩)).mp hγL
    obtain ⟨r, hr, h3, h4⟩ := hX.directed q hq q' hq'
    exact (hno γ hγC ⟨r, hX.subset r hr, h3, y, hy,
      hT.mono q' (hX.subset q' hq') r (hX.subset r hr) _ h4 h2⟩).elim

/-- If conditions with late supports force pairs into the relation `L` for stationarily many
ordinals, then `L` has a good pair in the extension. -/
theorem hasGood_of_supports (hX : IsGenExt N N' P R H) (hs : HasSupports N P R σ)
    (hZ : IsLabels N Z U) (hc : LabelledCoveringIn N Z U e h) (hi : IsIndexing (aleph1In N) e)
    (he : e ∈ N) (hh : h ∈ N) (hY : Y ∈ N) (hT : IsTable P R H (ZFSet.prod (aleph1In N) Z) L Y)
    (hS : IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ p ∈ P, (∃ y ∈ Z, ZFSet.pair p (ZFSet.pair γ y) ∈ Y)
      ∧ ∀ η ∈ γ, ZFSet.pair p η ∉ σ) (aleph1In N))) : HasGood N' Z U e h L := by
  have hO := aleph1In_mem (M := N)
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hZN := hZ.mem
  obtain ⟨T, f, hf, hd⟩ := hs.exists_spread (Φ := fun p γ ↦ ∃ y ∈ Z, ZFSet.pair p (ZFSet.pair γ y)
    ∈ Y) hP (by tvdef) hS
  have hTN := hf.mem
  have hfN := hf.fun_mem
  let L₀ := ZFSet.pairSep (fun γ y ↦ γ ∈ T ∧ ∃ p ∈ P, ZFSet.pair γ p ∈ f ∧
    ZFSet.pair p (ZFSet.pair γ y) ∈ Y) (aleph1In N) Z
  have hL₀ : L₀ ∈ N := pairSep_mem (by tvdef) hO hZN
  have hm {γ y : ZFSet.{u}} : ZFSet.pair γ y ∈ L₀ ↔ y ∈ Z ∧ γ ∈ T ∧
      ZFSet.pair (apply f γ) (ZFSet.pair γ y) ∈ Y := by
    refine Filling.pair_mem_pairSep.trans ⟨fun ⟨_, h1, h2, p, _, h3, h4⟩ ↦
      ⟨h1, h2, (hf.pair_iff γ h2 p).mp h3 ▸ h4⟩, fun ⟨h1, h2, h3⟩ ↦ ⟨hf.stat.1 h2, h1, h2, _,
        hf.apply_mem γ h2, (hf.pair_iff γ h2 _).mpr rfl, h3⟩⟩
  have hg := hc.good hZ hi he hh hL₀ (fun z hz ↦ by
    obtain ⟨γ, hγ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hγ, hy⟩) (hf.stat.mono (fun γ hγ ↦ by
      obtain ⟨y, hy, h1⟩ := hd γ hγ
      exact mem_near.mpr ⟨hf.stat.1 hγ, y, hy, hm.mpr ⟨hy, hγ, h1⟩, avoids_empty⟩) near_subset)
  have hgd := definable_good hZ he hh hL₀
  have hf' : Spread N P σ (ZFSet.sep (fun γ ↦ ∃ y ∈ Z, ZFSet.pair γ y ∈ L₀ ∧
      Good N Z U e h L₀ y) (aleph1In N)) f := by
    have hs {γ : ZFSet.{u}} (h : γ ∈ ZFSet.sep (fun γ ↦ ∃ y ∈ Z, ZFSet.pair γ y ∈ L₀ ∧
      Good N Z U e h L₀ y) (aleph1In N)) : γ ∈ T :=
        let ⟨_, _, _, h1, _⟩ := ZFSet.mem_sep.mp h; (hm.mp h1).2.1
    exact ⟨sep_mem_of_definable (by tvdef [hgd]) hO, hg, hfN, fun γ h ↦ hf.apply_mem γ (hs h),
      fun γ h ↦ hf.pair_iff γ (hs h), fun γ h ↦ hf.above γ (hs h),
        fun γ h δ h' ↦ hf.below γ (hs h) δ (hs h')⟩
  obtain ⟨γ, hγ, -, hγH⟩ := hs.exists_late hX hf' (zero_mem_aleph1 (M := N))
  obtain ⟨hγ1, y, hy, hγL, F, hF, hj⟩ := ZFSet.mem_sep.mp hγ
  refine hasGood_of_forces hX hZ hi he hh hY hT hγH ⟨γ, hγ1, y, hy, (hm.mp hγL).2.2, F, hF,
    fun O hOU ha D hD q hq _ ↦ ?_⟩
  obtain ⟨α, hα, hb⟩ := hs.exists_bound hq
  obtain ⟨A, hA, hAs, hAj⟩ := (((jointIn_iff hi).mp (hj O hOU ha)).above hF hα
    near_subset).exists_jointFor hi (fun x hx ↦ near_subset (ZFSet.mem_sep.mp hx).1) hD
  have hAm {δ : ZFSet.{u}} (hδ : δ ∈ A) := ZFSet.mem_sep.mp (hAs hδ)
  have hAT {δ : ZFSet.{u}} (hδ : δ ∈ A) : ∃ y' ∈ Z, Avoids O y' ∧ δ ∈ T ∧
      ZFSet.pair (apply f δ) (ZFSet.pair δ y') ∈ Y :=
    let ⟨_, y', h1, h2, h3⟩ := mem_near.mp (hAm hδ).1
    ⟨y', h1, h3, (hm.mp h2).2⟩
  obtain ⟨r, hr, h1, h2⟩ := hs.exists_amalg hX hf hq (finite_of_mem_fin hO hA) fun δ hδ ↦
    ⟨let ⟨_, _, _, h, _⟩ := hAT hδ; h, fun η hη ↦
      mem_trans_aleph1 (near_subset (hAm hδ).1) (hb η hη) (hAm hδ).2⟩
  refine ⟨r, hr, h1, A, hA, fun δ hδ ↦ ?_, hAj⟩
  obtain ⟨y', hy', h3, h4, h5⟩ := hAT hδ
  exact ⟨y', hy', h3, hT.mono _ (hf.apply_mem δ h4) r hr _ (h2 δ hδ) h5⟩

end TopologyByExample.IndependentSplitting.Labelled
