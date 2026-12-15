/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.NonseparableRigidCW
import all TopologyByExample.Spaces.RigidCW
import TopologyByExample.Spaces.RigidCWComponent
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.CWSubmetrizable
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# The skeleta of the rigid CW complex

In Deklan Webster's construction for TBE-OP-6698 each point of level
`n` lies in the closure of level `n+1`. Thus the skeleta are closed and
nowhere dense. Moreover vertices are in the closure of level two, yet
no sequence of points of level two converges to a vertex. Indeed, it
would eventually leave every closed cell that it meets, making its
range closed in the weak topology.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Metric
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.RigidLevels

open FrontierMined RigidCW RigidCW.Data NonseparableRigidCW

variable (D : Data)

private theorem next_level (x : D.X) :
    x ∈ closure {y : D.X | y.level = x.level + 1} := by
  have : Uncountable (D.label x).out := Cardinal.aleph0_lt_mk_iff.mp (D.index_large x)
  obtain ⟨i⟩ := (inferInstance : Nonempty (D.label x).out)
  let c := D.child x i
  let n := x.level + 1
  obtain ⟨u,hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E n))).mpr
    (show (0 : ℝ) ≤ 1 from zero_le_one)
  have h : u ∈ closure (B n) := by
    rw [B, closure_ball _ one_ne_zero]
    exact sphere_subset_closedBall hu
  have he : D.chart n c u = x :=
    (D.chart_out n c (Set.disjoint_left.mp sphere_disjoint_ball hu)).trans (D.parent_child x i)
  have hi : D.chart n c '' B n ⊆ {y : D.X | y.level = x.level + 1} := by
    rintro _ ⟨v,hv,rfl⟩
    rw [D.chart_in _ _ hv]
    rfl
  exact closure_mono hi (image_closure_subset_closure_image
    (D.continuous_chart n c) ⟨u,h,he⟩)

private theorem dense_tail (n : ℕ) :
    Dense {x : D.X | n < x.level} := by
  induction n with
  | zero =>
    intro x
    refine closure_mono ?_ (next_level D x)
    intro y hy
    change y.level = x.level + 1 at hy
    exact show 0 < y.level by omega
  | succ n ih =>
    intro x
    apply closure_minimal _ isClosed_closure (ih x)
    intro y hy
    change n < y.level at hy
    refine closure_mono ?_ (next_level D y)
    intro z hz
    change z.level = y.level + 1 at hz
    exact show n + 1 < z.level by omega

private theorem meagre : IsMeagre (univ : Set D.X) := by
  have ho (n : ℕ) : IsOpen {x : D.X | n < x.level} := by
    rw [D.open_iff]
    intro m c
    by_cases h : m ≤ n
    · rw [show D.chart m c ⁻¹' {x | n < x.level} = ∅ from
        eq_empty_iff_forall_notMem.mpr fun v ↦ ((D.chart_dim m c v).trans h).not_gt]
      exact isOpen_empty
    by_cases hn : n < (D.parent m c).level
    · rw [show D.chart m c ⁻¹' {x | n < x.level} = univ from by
        apply eq_univ_of_forall
        intro v
        change n < (D.chart m c v).level
        by_cases hv : v ∈ B m
        · rw [D.chart_in _ _ hv]; exact lt_of_not_ge h
        rw [D.chart_out _ _ hv]; exact hn]
      exact isOpen_univ
    rw [show D.chart m c ⁻¹' {x | n < x.level} = B m from by
      ext v
      change n < (D.chart m c v).level ↔ _
      by_cases hv : v ∈ B m
      · rw [D.chart_in _ _ hv]; exact iff_of_true (lt_of_not_ge h) hv
      rw [D.chart_out _ _ hv]; exact iff_of_false hn hv]
    exact isOpen_ball
  have hm (n : ℕ) : IsNowhereDense {x : D.X | n < x.level}ᶜ := by
    rw [IsNowhereDense, (ho n).isClosed_compl.closure_eq, interior_compl,
      (dense_tail D n).closure_eq, compl_univ]
  exact (isMeagre_iUnion fun n ↦ (hm n).isMeagre).mono fun x _ ↦
    mem_iUnion.mpr ⟨x.level, lt_irrefl x.level⟩

private theorem not_frechet : ¬FrechetUrysohnSpace D.X := by
  intro h
  let x : D.X := ⟨0,D.a₀⟩
  obtain ⟨f,hf,ht⟩ := mem_closure_iff_seq_limit.mp (dense_tail D 1 x)
  have hc : IsClosed (range f) := by
    rw [D.closed_iff]
    intro n c
    by_cases hn : n ≤ 1
    · rw [show D.chart n c ⁻¹' range f = ∅ from by
        apply eq_empty_iff_forall_notMem.mpr
        rintro v ⟨k,hk⟩
        have hdim : (f k).level ≤ 1 := hk.symm ▸ (D.chart_dim n c v).trans hn
        exact hdim.not_gt (hf k)]
      exact isClosed_empty
    let K := D.chart n c '' closedBall 0 1
    have hk : IsClosed K := ((isCompact_closedBall _ _).image (D.continuous_chart n c)).isClosed
    have hx : x ∉ K := by
      rintro ⟨v,_,hv⟩
      have hd : (D.chart n c v).level = 0 := congrArg X.level hv
      by_cases h' : v ∈ B n
      · rw [D.chart_in _ _ h'] at hd
        change n = 0 at hd
        omega
      rw [D.chart_out _ _ h'] at hd
      cases n with
      | zero => omega
      | succ n =>
        change n = 0 at hd
        omega
    obtain ⟨N,hN⟩ := eventually_atTop.1 (ht.eventually (hk.isOpen_compl.eventually_mem hx))
    have fin : (K ∩ range f).Finite := by
      refine ((finite_Iio N).image f).subset ?_
      rintro _ ⟨hk',k,rfl⟩
      exact ⟨k,lt_of_not_ge fun hge ↦ hN k hge hk',rfl⟩
    rw [show D.chart n c ⁻¹' range f = D.chart n c ⁻¹' (K ∩ range f) from
      Set.ext fun v ↦ ⟨fun h' ↦ ⟨D.chart_mem_closed n c v,h'⟩,fun h' ↦ h'.2⟩]
    exact fin.isClosed.preimage (D.continuous_chart n c)
  obtain ⟨k,hk⟩ := hc.mem_of_tendsto ht (Eventually.of_forall (fun n ↦ mem_range_self n))
  have h' : 1 < (f k).level := hf k
  rw [hk] at h'
  exact Nat.not_lt_zero _ h'


private theorem no_dispersion : ¬HasCountableDispersionSet D.X := by
  intro h
  obtain ⟨S,hs,hd⟩ := h.exists_set
  apply D.not_separable
  refine ⟨S,hs,fun x ↦ ?_⟩
  rw [_root_.mem_closure_iff]
  intro U hu hx
  by_contra hne
  obtain ⟨V,hv,hopen,hxV,hc⟩ :=
    let := CWComplexes.cw_locallyConnected (X := D.X)
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      inferInstance x U (hu.mem_nhds hx)
  have sub : V ⊆ Sᶜ := fun y hy hyS ↦ hne ⟨y,hv hy,hyS⟩
  have ht := hd _ sub hc.isPreconnected
  obtain ⟨y,hy,he⟩ := _root_.mem_closure_iff.mp (next_level D x) V hopen hxV
  change y.level = x.level + 1 at he
  rw [ht hy hxV] at he
  omega

private theorem no_path : ¬PathPreconnectedSpace D.X := by
  intro h
  have hc (c : D.A) : IsClopen (D.piece c) :=
    ⟨D.sector_closed 0 c isClosed_univ (fun v _ ↦ mem_zero_ball v),D.piece_open c⟩
  have hr (c : D.A) := (hc c).eq_univ (D.piece_ne c)
  apply D.not_countable
  have : Subsingleton D.A := by
    constructor
    intro i j
    obtain ⟨x,hx⟩ := D.piece_ne i
    exact D.piece_eq hx (by rw [hr j]; exact mem_univ x)
  infer_instance

private theorem no_baire : ¬BaireSpace D.X :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty (meagre D)

private theorem no_homogeneous : ¬HomogeneousSpace D.X := by
  intro h
  obtain ⟨x,y,hne⟩ := exists_pair_ne D.X
  obtain ⟨f,hf⟩ := h.out x y
  rw [RigidSpace.out f] at hf
  exact hne hf

private theorem no_baire_component (x : D.X) : ¬BaireSpace (D.Component x) := by
  intro h
  have hm := (meagre D).preimage_of_isOpenMap continuous_subtypeVal
    (D.component_clopen x).isOpen.isOpenMap_subtypeVal
  exact not_isMeagre_of_isOpen isOpen_univ ⟨⟨x,mem_connectedComponent⟩,trivial⟩ hm

private abbrev Z := cellData.X

/-- TBE-OP-7330. Rigid CW complex failing Fréchet–Urysohn. -/
public theorem op7330 : Curated100Frontier7330 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,not_frechet cellData⟩

/-- TBE-OP-7461. Rigid meagre CW complex. -/
public theorem op7461 : Curated100Frontier7461 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,no_baire cellData⟩

/-- TBE-OP-7964. Rigid CW complex with distinct clopen components. -/
public theorem op7964 : Curated100Frontier7964 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,no_path cellData⟩

/-- TBE-OP-8503. Rigid CW complex without countable dispersion set. -/
public theorem op8503 : Curated100Frontier8503 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,no_dispersion cellData⟩

/-- TBE-OP-8894. Rigid sequential space failing Fréchet–Urysohn. -/
public theorem op8894 : Curated100Frontier8894 :=
  ⟨Z,inferInstance,inferInstance,CWComplexes.cw_sequential,not_frechet cellData⟩

/-- TBE-OP-10842. Submetrizable CW complex failing Fréchet–Urysohn. -/
public theorem op10842 : Curated100Frontier10842 :=
  ⟨Z,inferInstance,inferInstance,cw_submetrizable,not_frechet cellData⟩

/-- TBE-OP-11024. Locally arc-connected rigid meagre space. -/
public theorem op11024 : Curated100Frontier11024 :=
  let x : Z := ⟨0,cellData.a₀⟩
  ⟨cellData.Component x,inferInstance,(@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (cellData.component_locallyInjectivelyPathConnected x) _),
    cellData.component_rigid x,no_baire_component cellData x⟩

/-- TBE-OP-11060. Meagre rigid space with no countable dispersion set. -/
public theorem op11060 : Curated100Frontier11060 :=
  ⟨Z,inferInstance,inferInstance,no_dispersion cellData,not_not.mpr (meagre cellData)⟩

/-- TBE-OP-11093. Arc-connected rigid meagre space. -/
public theorem op11093 : Curated100Frontier11093 :=
  let x : Z := ⟨0,cellData.a₀⟩
  ⟨cellData.Component x,inferInstance,(@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (cellData.component_injectivelyPathConnected x) _),
    cellData.component_rigid x,no_baire_component cellData x⟩

/-- TBE-OP-11112. Meagre inhomogeneous CW complex. -/
public theorem op11112 : Curated100Frontier11112 :=
  ⟨Z,inferInstance,inferInstance,no_homogeneous cellData,not_not.mpr (meagre cellData)⟩

/-- TBE-OP-11134. Meagre submetrizable CW complex. -/
public theorem op11134 : Curated100Frontier11134 :=
  ⟨Z,inferInstance,inferInstance,cw_submetrizable,no_baire cellData⟩

end TopologyByExample.OpenProblems.Solutions.RigidLevels
